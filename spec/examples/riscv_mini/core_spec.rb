# frozen_string_literal: true

require 'spec_helper'
require 'fileutils'
require 'tmpdir'
require_relative '../../../examples/riscv_mini/project'

RSpec.describe 'riscv-mini raised Ruby' do
  let(:hardware) { RiscvMini::Project::HARDWARE }

  def component(dir, name)
    RHDL::Codegen::Source::ComponentTree.load(dir).const_get(name, false).to_circt_design(fresh: true)
  end

  def signed(word)
    word[31].zero? ? word : word - (1 << 32)
  end

  RiscvMini::Project::CONFIGS.each_key do |configuration|
    context configuration do
      let(:directory) { File.join(hardware, configuration) }

      it 'elaborates all eight modules with only the generated Ruby files present', timeout: 30 do
        Dir.mktmpdir do |dir|
          files = Dir.glob('*.rb', base: directory)
          expect(files.size).to eq(8)
          files.each { |file| FileUtils.cp(File.join(directory, file), dir) }
          design = RiscvMini.design(dir)
          expect_typed_ruby_design(design)
          expect(design.hierarchy_names).to contain_exactly(
            'Core', 'Datapath', 'Control', 'CSR', 'RegFile', 'ImmGenWire',
            "Alu#{configuration.capitalize}", "BrCond#{configuration.capitalize}"
          )
          expect(design.interface.map(&:name)).to include('io_host_tohost', 'io_dcache_req_bits_mask')
        end
      end

      it 'checks every ALU operation across signed, shift and overflow boundaries' do
        alu = component(directory, "Alu#{configuration.capitalize}")
        words = [0, 1, 5, 31, 32, 0x7fff_ffff, 0x8000_0000, 0xffff_ffff]
        CIRCT::Session.open(alu, backend: :interpreter) do |sim|
          words.product(words).each do |a, b|
            count = b & 31
            results = [a + b, a - b, a & b, a | b, a ^ b, signed(a) < signed(b) ? 1 : 0,
                       a << count, a < b ? 1 : 0, a >> count, signed(a) >> count, a, b]
            sim.poke(:io_A, a).poke(:io_B, b)
            results.each_with_index do |result, op|
              sim.poke(:io_alu_op, op).evaluate.expect(:io_out, result & 0xffff_ffff)
              sim.expect(:io_sum, (op.odd? ? a - b : a + b) & 0xffff_ffff)
            end
          end
        end
      end

      it 'preserves signed and unsigned branch comparisons' do
        branch = component(directory, "BrCond#{configuration.capitalize}")
        words = [0, 1, 0x7fff_ffff, 0x8000_0000, 0xffff_ffff]
        CIRCT::Session.open(branch, backend: :interpreter) do |sim|
          words.product(words).each do |a, b|
            sim.poke(:io_rs1, a).poke(:io_rs2, b)
            [false, a < b, signed(a) < signed(b), a == b, a >= b, signed(a) >= signed(b), a != b]
              .each_with_index { |taken, op| sim.poke(:io_br_type, op).evaluate.expect(:io_taken, taken ? 1 : 0) }
          end
        end
      end
    end
  end

  it 'reads two addresses asynchronously and writes on rising edges, except x0' do
    regs = component(File.join(hardware, 'area'), :RegFile)
    CIRCT::Session.open(regs, backend: :interpreter) do |sim|
      sim.poke(:io_wen, 1).poke(:io_wdata, 255).poke(:io_waddr, 0).step(:clock)
      sim.poke(:io_raddr1, 0).poke(:io_raddr2, 0).evaluate.expect(:io_rdata1, 0).expect(:io_rdata2, 0)
      sim.poke(:io_waddr, 7).poke(:io_wdata, 123).step(:clock)
      sim.poke(:io_waddr, 12).poke(:io_wdata, 456).step(:clock)
      sim.poke(:io_raddr1, 12).poke(:io_raddr2, 7).evaluate.expect(:io_rdata1, 456).expect(:io_rdata2, 123)
      sim.poke(:io_wdata, 789).poke(:clock, 0).evaluate.expect(:io_rdata1, 456)
      sim.poke(:clock, 1).commit.expect(:io_rdata1, 789)
      sim.poke(:io_wen, 0).poke(:io_wdata, 1).step(:clock).expect(:io_rdata1, 789)
    end
  end

  it 'invalidates a cached model and changes execution after a Ruby-only edit' do
    Dir.mktmpdir do |dir|
      source = File.join(dir, 'source')
      FileUtils.mkdir_p(source)
      file = File.join(source, 'reg_file.rb')
      FileUtils.cp(File.join(hardware, 'area', 'reg_file.rb'), file)
      models = [0, 19].map do |zero|
        if zero.positive?
          original = File.read(file)
          changed = original.sub(/io_rdata1 <= [^\n]+/, "io_rdata1 <= lit(#{zero}, width: 32)")
          expect(changed).not_to eq(original)
          File.write(file, changed)
        end
        design = component(source, :RegFile)
        model = CIRCT::Backends.default.build(design, backend: :interpreter, cache: File.join(dir, 'cache'))
        CIRCT::Session.open(model) { |sim| sim.poke(:io_raddr1, 0).evaluate.expect(:io_rdata1, zero) }
        model.manifest.fetch('model_id')
      end
      expect(models.uniq.size).to eq(2)
    end
  end
end

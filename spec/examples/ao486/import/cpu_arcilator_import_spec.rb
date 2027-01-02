# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'json'

require_relative '../../../../examples/ao486/utilities/runners/hdl_model'

RSpec.describe 'AO486 imported CPU Arcilator compile', slow: true do
  def require_tools!
    skip 'firtool not available' unless HdlToolchain.which('firtool')
    skip 'circt-opt not available' unless HdlToolchain.which('circt-opt')
    skip 'arcilator not available' unless HdlToolchain.which('arcilator')
  end

  it 'builds Arcilator artifacts from the Ruby CPU through FIRRTL', timeout: 600 do
    require_tools!
    package = AO486SpecSupport::ParityPackage.load
    expect(package.design.provenance.fetch('lowering')).to eq('firrtl')
    Dir.mktmpdir('ao486_cpu_arcilator_out') do |out_dir|
      tooling = RHDL::Codegen::CIRCT::Tooling
      prepared = tooling.prepare_arcilator_input_from_circt_mlir(
        mlir_path: package.mlir_path,
        work_dir: File.join(out_dir, 'arc'),
        base_name: 'ao486_cpu',
        top: 'ao486'
      )

      errors = %i[normalize flatten flatten_cleanup].filter_map { |stage| prepared.dig(stage, :stderr) }
      expect(prepared[:success]).to be(true), errors.join("\n")
      expect(prepared.dig(:flatten, :success)).to be(true), prepared.dig(:flatten, :stderr).to_s
      expect(prepared.dig(:flatten_cleanup, :success)).to be(true), prepared.dig(:flatten_cleanup, :stderr).to_s
      expect(File.exist?(prepared.fetch(:flattened_hwseq_mlir_path))).to be(true)
      expect(File.exist?(prepared.fetch(:flattened_cleaned_hwseq_mlir_path))).to be(true)

      # Reset is represented by one invalidate bit per address. Every
      # bit must be set on the asynchronous clear, including high entries.
      mlir_path = tooling.arcilator_input_path!(prepared)
      # Follow each module-local constant, independent of the temporary
      # names chosen for the register and its reset value.
      all_ones = {}
      clear_masks = File.foreach(mlir_path).filter_map do |line|
        all_ones.clear if line.match?(/^\s*hw\.module\b/)
        if (constant = line.match(/^\s*(%\S+) = hw\.constant -1 : i(\d+)\b/))
          all_ones[constant[1]] = constant[2].to_i
        end
        reset = line.match(/= seq\.firreg .* reset async %aclr0?, (%\S+)(?: \{[^}]*\})? : i(\d+)\b/)
        next unless reset && all_ones.key?(reset[1])

        width = reset[2].to_i
        expect(all_ones.fetch(reset[1])).to eq(width)
        width
      end
      expect(clear_masks).to contain_exactly(16, 16, 128, 128, 128, 1024)

      ll_path = File.join(out_dir, 'arc', 'ao486_cpu.ll')
      state_path = File.join(out_dir, 'arc', 'ao486_cpu.state.json')
      model = RHDL::Examples::AO486::HdlModel
      model.run!(*tooling.arcilator_command!(
        mlir_path: mlir_path, state_file: state_path, out_path: ll_path, extra_args: model::ARC_FLAGS
      ))

      expect(File.size(ll_path)).to be_positive
      cpu = JSON.parse(File.read(state_path)).find { |entry| entry.fetch('name') == 'ao486' }
      expect(cpu).not_to be_nil
      %w[clk rst_n].each do |name|
        expect(cpu.fetch('states')).to include(a_hash_including('name' => name, 'type' => 'input', 'numBits' => 1))
      end
    end
  end
end

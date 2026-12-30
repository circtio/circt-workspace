# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../support/icarus_trace'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/runners/runtime_design'

RSpec.describe 'ao486 editable arithmetic and memory', timeout: 60 do
  include IcarusTrace

  let(:package) { RHDL::Examples::AO486::RuntimeDesign.load }
  let(:rtl) { File.expand_path('../../../../examples/ao486/reference/rtl', __dir__) }
  let(:models) { File.expand_path('../../../../examples/common/memories', __dir__) }
  let(:random) { Random.new(486) }

  def compare(top, files, inputs, outputs, rows, params: {}, model: {}, clocks: [:clk], startup: 0)
    component = package.components.fetch(top)
    design = component.to_circt_design(top_name: top, parameters: params, fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'raised.mlir')
      output = File.join(dir, 'raised.sv')
      File.write(path, design.mlir)
      result = RHDL::Codegen::CIRCT::Tooling.circt_mlir_to_verilog(mlir_path: path, out_path: output)
      expect(result[:success]).to be(true), result[:stderr]
      original = sample(dir, top, files, [inputs, outputs], rows, parameters: params.merge(model), clocks: clocks,
                        include_dirs: [File.join(rtl, 'ao486')])
      raised = sample(dir, top, [output], [inputs, outputs], rows, clocks: clocks)
      expect(original.take(startup)).to all(match(/[xz]/))
      original.each_with_index do |expected, cycle|
        actual = raised[cycle]
        next if cycle >= startup && expected == actual && !expected.match?(/[xz]/)
        next if cycle < startup && expected.chars.each_with_index.all? { |b, i| b == 'x' || actual[i] == b }

        raise "#{top} cycle #{cycle} input #{rows[cycle]} reference #{expected} raised #{actual}"
      end
      original
    end
  end

  it 'preserves the signed pipeline at new unequal widths and with a truncated product' do
    info = package.metadata.fetch('modules').fetch('simple_mult')
    expect(info).to include('configuration' => 'reusable', 'signed_ports' => %w[a b])
    expect(info.fetch('startup_unknown')).to include('a_reg', 'b_reg', 'out_1')
    [[3, 5, 8], [7, 4, 6], [33, 33, 66]].each do |a, b, p|
      params = { widtha: a, widthb: b, widthp: p }
      rows = if a + b <= 12
               (0...(1 << a)).to_a.product((0...(1 << b)).to_a)
             else
               [[(1 << a) - 1, 2], [1 << (a - 1), 1 << (b - 1)]] +
                 Array.new(4096) { [random.rand(1 << a), random.rand(1 << b)] }
             end
      rows << [0, 0]
      result = compare('simple_mult', ["#{rtl}/common/simple_mult.v"], { a: a, b: b }, { out: p },
                       rows, params: params, startup: 1)
      # Also check the tool-free interpreter, including sign extension and truncation.
      multiplier = package.components.fetch('simple_mult').new(nil, **params)
      rows.first(100).each_with_index do |(x, y), i|
        multiplier.set_input(:clk, 0)
        multiplier.set_input(:a, x)
        multiplier.set_input(:b, y)
        multiplier.propagate
        multiplier.set_input(:clk, 1)
        multiplier.propagate
        expect(multiplier.get_output(:out)).to eq(result[i].to_i(2)) if i.positive?
      end
    end
  end

  it 'matches every pipeline phase for IMUL, MUL and AAD including busy and overflow' do
    rows = [[0, 0, 0, 0, 0, 1, 0, 0]] * 2
    [8, 16, 32].product([54, 59, 31]).each do |width, opcode|
      values = [[0xffff_ffff, 2], [0x8000_0000, 2], [0xff, 0xfe], [0x8000, 0xffff]]
      values += Array.new(124) { [random.rand(1 << 32), random.rand(1 << 32)] }
      values.each do |a, b|
        sizes = [8, 16, 32].map { |bits| width == bits ? 1 : 0 }
        rows.concat([[1, 0, opcode, *sizes, a, b]] * 3)
      end
      rows << [1, 1, 0, 0, 0, 1, 0, 0]
    end
    inputs = { rst_n: 1, exe_reset: 1, exe_cmd: 7, exe_is_8bit: 1, exe_operand_16bit: 1,
               exe_operand_32bit: 1, src: 32, dst: 32 }
    outputs = { mult_result: 66, mult_busy: 1, exe_mult_overflow: 1 }
    compare('execute_multiply', ["#{rtl}/common/simple_mult.v", "#{rtl}/ao486/pipeline/execute_multiply.v"],
            inputs, outputs, rows, startup: 1)
  end

  it 'checks registered write addresses, forwarding, stalls and both clears in the tag RAM' do
    ins = { data: 4, rdaddress: 7, wraddress: 7, wren: 1, aclr: 1, byteena: 1, inclocken: 1,
            outclocken: 1, rdaddressstall: 1, rden: 1, sclr: 1, wraddressstall: 1 }
    rows = [[0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0]]
    512.times do |i|
      address = i % 128
      rows << [random.rand(16), i.even? ? address : address - 1, address, (i / 2) % 2,
               i == 401 ? 1 : 0, 1, (i % 11).zero? ? 0 : 1, (i % 19).zero? ? 0 : 1,
               i % 7 == 2 ? 1 : 0, i % 23 == 8 ? 0 : 1, i == 218 ? 1 : 0, i % 13 == 7 ? 1 : 0]
    end
    compare('altdpram', ["#{models}/altdpram.v"], ins, { q: 4 }, rows, clocks: %i[inclock outclock],
            model: { width: 4, widthad: 7 })
  end

  it 'checks every byte mask, mixed-port collisions and stalled cache reads' do
    ins = { address_a: 10, address_b: 10, clocken0: 1, clocken1: 1, clocken2: 1, clocken3: 1,
            data_a: 32, data_b: 32, byteena_a: 4, byteena_b: 1, wren_a: 1, wren_b: 1,
            aclr0: 1, aclr1: 1, addressstall_a: 1, addressstall_b: 1, rden_a: 1, rden_b: 1 }
    params = { address_reg_b: 'CLOCK0', width_a: 32, width_b: 32, width_byteena_a: 4, width_byteena_b: 1,
               widthad_a: 10, widthad_b: 10, numwords_a: 1024, numwords_b: 1024 }
    rows = Array.new(1024) do |i|
      address = i % 31
      reset = i % 257 == 0 ? 1 : 0
      [address, i.even? ? address : random.rand(31), i % 11 == 3 ? 0 : 1, 1, 1, 1,
       random.rand(1 << 32), 0, i % 16, 1, i % 5 == 0 ? 0 : 1, 0, reset, reset,
       i % 7 == 3 ? 1 : 0, i % 17 == 7 ? 1 : 0, 1, 1]
    end
    compare('altsyncram', ["#{models}/altsyncram.v"], ins, { q_a: 32, q_b: 32, eccstatus: 1 }, rows,
            clocks: %i[clock0 clock1], model: params)
  end

  it 'matches all 512 condition codes and flag combinations' do
    rows = [0, 1].repeated_permutation(5).flat_map { |flags| Array.new(16) { |i| [*flags, i] } }
    compare('condition', ["#{rtl}/ao486/pipeline/condition.v"],
            { oflag: 1, cflag: 1, sflag: 1, zflag: 1, pflag: 1, index: 4 }, { condition: 1 }, rows, clocks: [])
  end
end

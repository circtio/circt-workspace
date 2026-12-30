# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../support/icarus_trace'
require_relative '../../../../examples/sparc64/utilities/integration/import_loader'

RSpec.describe 'SPARC64 W1 Wishbone interconnect', timeout: 120 do
  let(:path) { File.expand_path('../../../../examples/sparc64', __dir__) }
  let(:rtl) { File.join(path, 'reference', 'WB') }
  let(:inputs) { { rst_i: 1 } }
  let(:outputs) { {} }

  def add_ports
    8.times do |i|
      { dat: 64, adr: 64, sel: 8, we: 1, cyc: 1, stb: 1, cab: 1 }.each do |pin, width|
        inputs[:"m#{i}_#{pin}_i"] = width
        outputs[:"s#{i}_#{pin}_o"] = width
      end
      { dat: 64, ack: 1, err: 1, rty: 1 }.each do |pin, width|
        inputs[:"s#{i}_#{pin}_i"] = width
        outputs[:"m#{i}_#{pin}_o"] = width
      end
    end
  end

  def vectors
    random = Random.new(0x531)
    # The last three targets overlap the RAM range. Check the original
    # decoder's exact strobe pattern rather than assuming one-hot selection.
    addresses = [
      0x1240, 0x8000_00ff_f000_0040, 0x8000_00ff_f0c2_c100, 0x8000_00ff_f0c2_c000,
      0x8000_00ff_f800_0000, 0x4000_00f0_0000_0000, 0x5000_00f0_0000_0000, 0x6000_00f0_0000_0000
    ]
    idle = inputs.transform_values { 0 }
    rows = [idle.merge(rst_i: 1).values]
    8.times do |master|
      addresses.each_with_index do |addr, slave|
        vector = idle.merge(
          :"m#{master}_cyc_i" => 1, :"m#{master}_stb_i" => 1, :"m#{master}_we_i" => slave & 1,
          :"m#{master}_adr_i" => addr, :"m#{master}_dat_i" => random.rand(1 << 64),
          :"m#{master}_sel_i" => 1 << slave, :"s#{slave}_dat_i" => random.rand(1 << 64),
          :"s#{slave}_ack_i" => 1
        )
        rows << vector.values
      end
    end
    # Competing requests, backpressure, idle cycles, retries and mid-stream reset.
    256.times do |mask|
      vector = inputs.transform_values { |width| random.rand(1 << width) }
      vector[:rst_i] = mask == 127 ? 1 : 0
      8.times do |master|
        vector[:"m#{master}_cyc_i"] = mask[master]
        vector[:"m#{master}_adr_i"] = addresses.sample(random: random) | random.rand(16)
      end
      rows << vector.values
    end
    rows
  end

  it 'matches all eight masters and targets on both clock phases against the unpatched RTL' do
    add_ports
    rows = vectors
    tree = RHDL::Codegen::Source::ComponentTree.load(File.join(path, 'raised/W1/WB'))
    design = tree.const_get(:WbConbusTop).to_circt_design(top_name: 'wb_conbus_top', fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    Dir.mktmpdir('sparc-wishbone') do |dir|
      file = File.join(dir, 'raised.sv')
      File.write(file, RHDL::Codegen.verilog(design))
      sample = lambda do |files|
        IcarusTrace.sample(dir, 'wb_conbus_top', files, [inputs, outputs], rows,
                           include_dirs: [rtl], clocks: [:clk_i], both_phases: true)
      end
      original = sample.call(%w[wb_conbus_top.v wb_conbus_arb.v].map { |name| File.join(rtl, name) })
      raised = sample.call([file])
      expect(original.uniq.size).to be > 256
      original.each_with_index do |bits, index|
        raise "Unknown RTL output at sample #{index}" if bits.match?(/[xz]/)
        next if bits == raised[index]

        offset = 0
        pin = outputs.find do |_name, width|
          offset += width
          bits[offset - width, width] != raised[index][offset - width, width]
        end.first
        raise "Mismatch on #{pin} at cycle #{index / 2} clock #{index % 2}"
      end
    end
  end
end

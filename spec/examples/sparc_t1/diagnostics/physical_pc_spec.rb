# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'circt/raise'
require 'rhdl/codegen'
require_relative '../../../support/icarus_trace'
require_relative '../../../../examples/sparc_t1/utilities/stage'

RSpec.describe SparcT1::Processor::Controls, 'physical PC', timeout: 60 do
  let(:inputs) do
    { observe_imiss_paddr_s: 40, fcl_fdp_nextpcs_sel_pcf_f_l: 4, fcl_fdp_nextpcs_sel_pcs_f_l: 4,
      fcl_fdp_nextpcs_sel_pcd_f_l: 4, fcl_fdp_nextpcs_sel_pce_f_l: 4, fcl_fdp_thr_s2_l: 4 }
  end

  def wrapper(body)
    <<~SV
      module monitor_pc(rclk, #{inputs.keys.join(', ')}, retire_pa);
        input rclk;
        #{inputs.map { |key, bits| "input [#{bits - 1}:0] #{key};" }.join("\n")}
        output [39:0] retire_pa;
        #{body}
      endmodule
    SV
  end

  # Compile Sun's SPARC0 physical-PC block verbatim. Only the monitored
  # hierarchical nets are supplied by our independent input driver.
  def original
    file = 'verif/env/cmp/pc_cmp.v'
    SparcT1::Source.verify_files!(SparcT1::Source::ROOT, [file])
    lines = File.readlines(File.join(SparcT1::Source::ROOT, file))
    wrapper(<<~SV)
      `define RTL_SPARC0
      `define DTUPATH0 monitor_pc
      wire clk = rclk;
      wire sas_m0 = 1'b0;
      reg spc0_inst_done;
      reg [63:0] spc0_phy_pc_w;
      #{lines[372..385].join}
      assign spc0_imiss_paddr_s = observe_imiss_paddr_s;
      #{lines[564..604].join}
      `endif
      end
      assign retire_pa = spc0_phy_pc_w[39:0];
    SV
  end

  def generate(path)
    report = CIRCT::Import.from_source(path, frontend: :verilog, top: 'monitor_pc')
    expect(report).to be_success, report.diagnostics.map(&:message).join("\n")
    result = CIRCT::Raise.to_components(report, strict: true)
    expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
    design = result.components.fetch('monitor_pc').to_circt_design(top_name: 'monitor_pc', fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    RHDL::Codegen.verilog_from_mlir(design.mlir)
  end

  it 'agrees with Sun across all strands, translated fetches, holds and rollbacks' do
    rows = Array.new(12) { |i| [0x1000122000 + 4 * i, 0, 15, 15, 15, 15 ^ (1 << (i % 4))] }
    rng = Random.new(4540)
    512.times do |i|
      choices = Array.new(4) { rng.rand(4) }
      controls = Array.new(4) { |j| 15 ^ 4.times.sum { |t| (choices[t] == j ? 1 : 0) << t } }
      rows << [rng.rand(1 << 38) << 2, *controls, i % 7 == 0 ? 15 : 15 ^ (1 << (i % 4))]
    end
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'monitor.sv')
      sample = lambda do |rtl|
        File.write(path, rtl)
        IcarusTrace.sample(dir, 'monitor_pc', [path], [inputs, { retire_pa: 40 }], rows,
                           clocks: [:rclk], both_phases: true).drop(10)
      end
      expected = sample.call(original)
      expect(expected.first).to eq(format('%040b', 0x1000122004))
      expect(expected.join).not_to match(/[xz]/)
      expect(sample.call(wrapper(described_class.physical_pc))).to eq(expected)
      expect(sample.call(generate(path))).to eq(expected)
    end
  end

  it 'connects the translated IFQ address and all eight independent physical PCs' do
    source = SparcT1::Source.new
    receiver = ->(*) {}
    monitor = lambda do |suffix|
      path = "design/sys/iop/sparc/#{suffix}"
      described_class.prepare(path, source.read(path), receiver)
    end
    expect(monitor.call('ifu/rtl/sparc_ifu_ifqdp.v')).to include('assign observe_imiss_paddr_s = imiss_paddr_s;')
    ifu = monitor.call('ifu/rtl/sparc_ifu.v')
    expect(ifu).to include('.observe_imiss_paddr_s(observe_imiss_paddr_s)', described_class.physical_pc)
    expect(monitor.call('rtl/sparc.v')).to include('.retire_pa(retire_pa)')
    top = SparcT1::Fabric.observations(source.read(SparcT1::Source::IOP), receiver)
    expect(top).to include('output [319:0] retire_pa;')
    8.times { |i| expect(top).to include(".retire_pa(retire_pa[#{40 * i + 39}:#{40 * i}])") }
  end
end

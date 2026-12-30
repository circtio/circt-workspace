# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'clock boundary' do
  include T1PhysicalSupport

  %w[48x 64x].each do |strength|
    it "samples #{strength} local clock after the global repeater, like Sun's #10 gate" do
      cell = "bw_clk_cclk_hdr_#{strength}"
      path = "analog/bw_clk/rtl/#{cell}.v"
      original = sun(path).sub("module #{cell}", 'module sun_header')
      cells = File.read(File.join(T1PhysicalSupport::SOURCE, 'lib/u1/u1.behV'))
      dependencies = %w[bw_u1_soffasr_2x bw_u1_syncff_4x bw_u1_scanlg_2x bw_u1_scanl_2x zsoffasr_prim].map do |name|
        cells[/^module\s+#{name}\b.*?\bendmodule\b/m] or raise name
      end
      pins = <<~SV
        .gclk(gclk), .cluster_cken(cken), .arst_l(arst_l), .grst_l(grst_l),
        .adbginit_l(arst_l), .gdbginit_l(~grst_l), .si(1'b0), .se(1'b0)
      SV
      tb = <<~SV
        module tb;
          reg gclk=0, pulse=0, cken=0, arst_l=1, grst_l=0;
          integer i;
          wire sun_clk, dut_clk, r0, r1, d0, d1;
          sun_header orig(.rclk(sun_clk), .clk(sun_clk), .rst_l(r0), .dbginit_l(d0), #{pins});
          #{cell} dut(.phase_10ps(pulse), .rclk(dut_clk), .clk(dut_clk), .rst_l(r1), .dbginit_l(d1), #{pins});
          initial begin
            #2 arst_l=0;
            for (i=0; i<32; i=i+1) begin
              cken=(i%6)<4;
              arst_l=(i>1 && i!=15);
              grst_l=i[2];
              #50 gclk=~gclk;
              #9;
              if (i>1 && {dut_clk,r1,d1} !== {sun_clk,r0,d0}) $fatal(1,"early clock %d dut=%b sun=%b",i,{dut_clk,r1,d1},{sun_clk,r0,d0});
              #1 pulse=1;
              #1 pulse=0;
              if (i>1 && {dut_clk,r1,d1} !== {sun_clk,r0,d0}) $fatal(1,"late clock %d",i);
            end
            $display("ok");
          end
        endmodule
      SV
      expect(stage(path, profile: :reference)).to eq(sun(path))
      expect(run_icarus(*dependencies, sun('common/rtl/synchronizer_asr.v'), original, stage(path), tb)).to eq("ok\n")
    end
  end

  it 'reports when a DDR grid with two active drivers would resolve to X in Sun RTL' do
    path = 'pads/pad_ddr_common/rtl/bw_clk_cl_ddr_ddr.v'
    original = sun(path).sub('module bw_clk_cl_ddr_ddr', 'module sun_grid')
    cells = File.read(File.join(T1PhysicalSupport::SOURCE, 'lib/u1/u1.behV'))
    dependencies = %w[cluster_header_dup synchronizer_asr synchronizer_asr_dup].map { |name| sun("common/rtl/#{name}.v") }
    dependencies << sun('analog/bw_clk/rtl/bw_clk_cclk_scanlasr_2x.v')
    pins = <<~SV
      .gclk(clk), .cluster_cken(1'b1), .arst_l(rst_l), .arst2_l(rst_l), .grst_l(1'b1),
      .adbginit_l(rst_l), .gdbginit_l(1'b1), .si(1'b0), .se(1'b0), .ddr_rclk(1'b0)
    SV
    tb = <<~SV
      module tb;
        reg [1:0] clk=0;
        reg rst_l=1;
        wire reference, primary, disagree;
        sun_grid orig(.rclk(reference), #{pins});
        bw_clk_cl_ddr_ddr dut(.rclk(primary), .physical_clock_disagree(disagree), #{pins});
        task check(input [1:0] clocks);
          begin
            clk=clocks; #11;
            if (primary !== clocks[0] || disagree !== ^clocks ||
                (disagree ? reference !== 1'bx : reference !== primary))
              $fatal(1,"grid %b, primary %b, resolved %b, disagreement %b",clocks,primary,reference,disagree);
          end
        endtask
        initial begin
          #1 rst_l=0; #20 rst_l=1; #20 clk=3; #50 clk=0; #50;
          check(0); check(3); check(1); check(2); check(0);
          $display("ok");
        end
      endmodule
    SV
    expect(run_icarus(cells, *dependencies, original, stage(path), tb)).to eq("ok\n")
  end

  it 'keeps the PLL bypass, inverse, characterization, raw and feedback paths in raised hardware' do
    path = 'analog/bw_pll/rtl/bw_pll.v'
    tb = <<~SV
      module tb;
        integer v;
        wire clk, inv, bypassed, feedback, reset_n, raw, vco;
        wire [1:0] chars;
        bw_pll dut(.pll_vco_clock(v[0]), .pll_raw_clock(v[1]), .pll_sys_clk({~v[2],v[2]}),
                   .pll_bypass(v[3]), .pll_arst_l(v[4]), .l2clk(v[5]), .pll_char_in(v[6]),
                   .pll_clamp_fltr(1'b0), .pll_div1(6'b0), .pll_div2(6'b0), .pll_div3(6'b0),
                   .vdd_pll(1'b1), .testmode(1'b0), .vreg_seldb_l(1'b0),
                   .pll_clk_out(clk), .pll_clk_out_l(inv), .pll_char_out(chars),
                   .pll_raw_clk_out(raw), .pll_vco_out(vco), .pll_feedback(feedback),
                   .pll_reset_n(reset_n), .pll_bypassed(bypassed));
        initial begin
          for (v=0; v<128; v=v+1) begin
            #1;
            if (clk !== (v[3] ? v[2] : (v[0] & v[4])) || inv !== ~clk ||
                chars !== {~v[6],v[6]} || vco !== (v[0] & v[4]) || raw !== v[1] ||
                {feedback,reset_n,bypassed} !== v[5:3])
              $fatal(1,"PLL pin mismatch %0h",v);
          end
          $display("ok");
        end
      endmodule
    SV
    expect(run_icarus(raised_sv('bw_pll', stage(path)), tb)).to eq("ok\n")
  end

  it 'transports both edges and short pulses through the 1250 ps DDR slave delay' do
    path = 'analog/bw_iodll/rtl/bw_ioslave_dl.v'
    original = sun(path).sub('module bw_ioslave_dl', 'module sun_delay')
    tb = <<~SV
      module tb;
        reg d, delayed;
        wire expected, actual, launch;
        sun_delay orig(.dqs_in(d), .dqs_out(expected));
        bw_ioslave_dl dut(.dqs_in(d), .dqs_out(actual), .delay_src(launch), .delayed(delayed));
        always @(launch) delayed <= #1250 launch;
        initial begin
          d=0; #2000;
          d=1; #70; d=0; #90; d=1; #2800; d=0; #1400;
          $display("ok");
          $finish;
        end
        always @(expected or actual) begin
          #1;
          if ($time>1250 && expected !== actual) $fatal(1,"delay mismatch at %t",$time);
        end
      endmodule
    SV
    expect(run_icarus(original, raised_sv('bw_ioslave_dl', stage(path)), tb)).to start_with("ok\n")
  end

  it 'routes feedback, all clock enables and post-mux DQS through every channel' do
    top = stage('rtl/iop.v')
    expect(top).to include('assign physical_cmp_clock = cmp_gclk;', '.pll_vco_clock(pll_vco_clock)')
    enables = top[/assign physical_all_cken = (.*?);/m, 1]
    reference = File.read(File.join(T1PhysicalSupport::SOURCE, 'verif/env/cmp/cmp_clk.v'))
    expect(enables.scan(/ctu_\w+_cken/).sort).to eq(reference[/assign all_cken\s*=.*?;/m].scan(/ctu_\w+_cken/).sort)
    (0..3).each do |n|
      expect(top).to include("output [35:0] DRAM#{n}_DQS_delay_src;", "input [35:0] DRAM#{n}_DQS_delayed;")
    end
    expect(stage('ctu/rtl/ctu.v')).to include('.pll_vco_clock(pll_vco_clock)')
  end
end

# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'Sun chip8 reset profile' do
  include T1PhysicalSupport

  it 'retains the long reset and reproduces both pll counter force/release sequences from slam_init.v' do
    path = 'ctu/rtl/ctu_clsp_pllcnt.v'
    original = sun(path).sub('module ctu_clsp_pllcnt', 'module sun_pllcnt')
    cells = File.read(File.join(T1PhysicalSupport::SOURCE, 'lib/u1/u1.behV'))
    inputs = <<~SV
      .io_pwron_rst_l(por_n), .pll_raw_clk_out(clk), .testmode_l(1'b1), .wrm_rst_ref(1'b0),
      .wrm_rst_fc_ref(1'b0), .tst_rst_ref(1'b0), .bypclksel(1'b0)
    SV
    tb = <<~SV
      module tb;
        reg clk=0, por_n=1;
        integer i;
        wire [2:0] a, b, c, d;
        sun_pllcnt ref_slow(.pll_locked_jl(a[0]), .pll_reset_ref_l(a[1]), .pll_reset_ref_dly1_l(a[2]), #{inputs});
        sun_pllcnt ref_fast(.pll_locked_jl(b[0]), .pll_reset_ref_l(b[1]), .pll_reset_ref_dly1_l(b[2]), #{inputs});
        ctu_clsp_pllcnt dut_slow(.physical_accelerate(1'b0), .pll_locked_jl(c[0]),
          .pll_reset_ref_l(c[1]), .pll_reset_ref_dly1_l(c[2]), #{inputs});
        ctu_clsp_pllcnt dut_fast(.physical_accelerate(1'b1), .pll_locked_jl(d[0]),
          .pll_reset_ref_l(d[1]), .pll_reset_ref_dly1_l(d[2]), #{inputs});
        always @(posedge clk)
          if (ref_fast.pll_rst_cnt == 7'h02) begin
            force ref_fast.pll_rst_cnt = 7'h60;
            @(posedge clk);
            release ref_fast.pll_rst_cnt;
          end
        always @(posedge clk)
          if (ref_fast.pll_lck_cnt == 15'h7b00) begin
            force ref_fast.pll_lck_cnt = 15'h59;
            @(posedge clk);
            release ref_fast.pll_lck_cnt;
          end
        initial begin
          #1 por_n=0;
          for (i=0; i<32000; i=i+1) begin
            if (i==15) por_n=1;
            #20 clk=1;
            #20 clk=0;
            #1;
            if (a !== c || b !== d) $fatal(1,"PLL counter mismatched at %d normal %b/%b fast %b/%b",i,a,c,b,d);
            if (i==300 && {c[0],d[0]} !== 2'b01) $fatal(1,"accelerator was not selected");
          end
          if ({c[0],d[0]} !== 2'b11) $fatal(1,"timeout");
          $display("ok");
        end
      endmodule
    SV
    result = run_icarus(cells, sun('common/rtl/swrvr_clib.v'), sun('ctu/common/rtl/ctu_lib.v'),
                         original, stage(path), tb)
    expect(result).to include("ok\n")
  end

  it 'uses exactly the 35 power-up ratio overrides in the chip8 environment' do
    env = File.read(File.join(T1PhysicalSupport::SOURCE, 'verif/env/cmp/slam_init.v'))
    overrides = env.scan(/force cmp_top\.iop\.ctu\.ctu_clsp\.u_ctu_clsp_(?:creg|clkgn\.\w+)\.(\w+)\s*=\s*([^;\s]+)\s*;/)
    expect(overrides.size).to eq(35)
    rtl = stage('ctu/rtl/ctu_clsp_creg.v') + stage('ctu/rtl/ctu_clsp_clkgn_shadreg.v')
    overrides.each do |signal, value|
      expect(rtl).to include("assign #{signal} = physical_accelerate ? #{value} : normal_#{signal};")
    end
    top = stage('rtl/iop.v')
    expect(top.scan(/\.physical_dram_queue_empty\(dram_queue_idle\[\d\]\)/).size).to eq(2)
    expect(top).to include('assign physical_dram_queue_empty = &dram_queue_idle;')
  end
end

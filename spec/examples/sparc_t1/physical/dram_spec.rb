# frozen_string_literal: true

require_relative 'support'
require_relative '../../../../examples/sparc_t1/utilities/fabric'

RSpec.describe 'OpenSPARC T1 DRAM startup' do
  include T1PhysicalSupport

  it 'matches Sun chip8 DDR controller pin sequencing with and without the power-up forces' do
    raw = sun('dram/rtl/dram_que.v')
    records = []
    prepare = lambda do |profile|
      SparcT1::Fabric.prepare('design/sys/iop/dram/rtl/dram_que.v', raw,
                              ->(kind, reason) { records << [kind, reason] }, profile: profile)
    end
    adapted = prepare.call(:reference)
    expect(prepare.call(:raised)).to eq(adapted)
    expect(records.map(&:first).count(:dram)).to eq(2)
    original = raw.sub('module dram_que', 'module sun_que')
    cells = [sun('common/rtl/swrvr_clib.v'), sun('dram/rtl/dram_addr_gen.v'), sun('dram/rtl/dram_addr_gen_lo.v')]
    pins = raw.scan(/^input\s+(?:\[[^\]]+\]\s*)?(\w+)\s*;/).flatten.map do |name|
      driver = %w[clk rst_l arst_l].include?(name) ? name : "'0"
      ".#{name}(#{driver})"
    end.join(",\n")
    # cmp_dram.v:2779-2805, 2826-2839 and 2949-3044. The second
    # if/else on que_bank_idle_cnt takes priority at the same edge.
    stimulus = <<~SV
      module tb;
        reg clk=0, rst_l=0, arst_l=1;
        integer i;
        sun_que ref_slow(#{pins});
        sun_que ref_fast(#{pins});
        dram_que slow(.fast_boot(1'b0), #{pins});
        dram_que fast(.fast_boot(1'b1), #{pins});
        initial begin
          force ref_fast.que_data_del_cnt = 3'd2;
          force ref_fast.rtw_dly_reg = 4'd0;
          force ref_fast.que_rank1_present = 1'b1;
          force ref_fast.chip_config_reg[0] = 1'b1;
          force ref_fast.que_tot_ranks[2:0] = 3'h4;
        end
        always @(posedge clk) begin
          force ref_fast.dram_io_clk_enable = 1'b1;
          force ref_fast.que_cke_reg = 1'b1;
          if (ref_fast.que_pos==0 && !ref_fast.que_hw_selfrsh) begin
            force ref_fast.que_init = 1'b1;
            force ref_fast.que_bank_idle_cnt=5'h1c;
          end
          if (ref_fast.que_pos==1) begin
            release ref_fast.que_init;
            release ref_fast.que_bank_idle_cnt;
          end
          if (ref_fast.que_pos==5'he) force ref_fast.que_bank_idle_cnt=5'h1c;
          else release ref_fast.que_bank_idle_cnt;
        end
        `define STATUS(d) {d.que_pos,d.que_init_dram_done,d.que_rank1_present,d.chip_config_reg[0], \
          d.que_tot_ranks,d.que_data_del_cnt,d.que_tot_data_del_cnt,d.rtw_dly_reg,d.que_init,d.dram_io_clk_enable,d.dram_io_cke, \
          d.dram_io_bank,d.dram_io_addr,d.dram_io_cs_l,d.dram_io_ras_l,d.dram_io_cas_l,d.dram_io_write_en_l}
        initial begin
          #1 arst_l=0;
          for (i=0; i<850; i=i+1) begin
            if (i==3) arst_l=1;
            if (i==8) rst_l=1;
            #20 clk=1;
            #20 clk=0;
            #1;
            if (i>3 && `STATUS(fast)!==`STATUS(ref_fast)) $fatal(1,"fast DDR cycle %d: %h vs %h",i,`STATUS(fast),`STATUS(ref_fast));
            if (i>3 && `STATUS(slow)!==`STATUS(ref_slow)) $fatal(1,"slow DDR cycle %d",i);
          end
          if ({fast.que_init_dram_done,slow.que_init_dram_done}!==2'b10) $fatal(1,"DDR startup not selected");
          if (fast.que_tot_data_del_cnt!==4'd5) $fatal(1,"expected CL3 plus two cycles for SYSTEM_DV_MATCH");
          $display("ok");
        end
      endmodule
    SV
    expect(run_icarus(*cells, original, adapted, stimulus)).to include("ok\n")
  end
end

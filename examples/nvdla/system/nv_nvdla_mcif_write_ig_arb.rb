# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_arb.v:2 (fixed configuration)
class NvNvdlaMcifWriteIgArb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_arb"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  output :arb2spt_cmd_pd, width: 45
  output :arb2spt_cmd_valid
  input :arb2spt_cmd_ready
  output :arb2spt_dat_pd, width: 65
  output :arb2spt_dat_valid
  input :arb2spt_dat_ready
  input :bpt2arb_cmd0_pd, width: 45
  input :bpt2arb_cmd0_valid
  output :bpt2arb_cmd0_ready
  input :bpt2arb_dat0_pd, width: 65
  input :bpt2arb_dat0_valid
  output :bpt2arb_dat0_ready
  input :reg2dp_wr_weight0, width: 8
  input :bpt2arb_cmd1_pd, width: 45
  input :bpt2arb_cmd1_valid
  output :bpt2arb_cmd1_ready
  input :bpt2arb_dat1_pd, width: 65
  input :bpt2arb_dat1_valid
  output :bpt2arb_dat1_ready
  input :reg2dp_wr_weight1, width: 8
  input :bpt2arb_cmd2_pd, width: 45
  input :bpt2arb_cmd2_valid
  output :bpt2arb_cmd2_ready
  input :bpt2arb_dat2_pd, width: 65
  input :bpt2arb_dat2_valid
  output :bpt2arb_dat2_ready
  input :reg2dp_wr_weight2, width: 8

  wire :arb_cmd_pd, width: 45
  wire :arb_dat_pd, width: 65
  wire :sticky
  wire :any_arb_gnt
  wire :stick_gnts, width: 5
  wire :all_gnts, width: 5
  wire :arb_gnts, width: 5
  wire :arb_reqs, width: 5
  wire :gnt_busy
  wire :spt_is_busy
  wire :is_last_beat
  wire :gnt_count, width: 3
  wire :arb_cmd_size, width: 3
  wire :src_cmd0_beats, width: 3
  wire :src_cmd0_camp_vld
  wire :src_cmd0_pd, width: 45
  wire :src_cmd0_rdy
  wire :src_cmd0_size, width: 3
  wire :src_cmd0_vld
  wire :src_dat0_pd, width: 65
  wire :src_dat0_rdy
  wire :src_dat0_vld
  wire :dfifo0_wr_count, width: 3
  wire :src_cmd1_beats, width: 3
  wire :src_cmd1_camp_vld
  wire :src_cmd1_pd, width: 45
  wire :src_cmd1_rdy
  wire :src_cmd1_size, width: 3
  wire :src_cmd1_vld
  wire :src_dat1_pd, width: 65
  wire :src_dat1_rdy
  wire :src_dat1_vld
  wire :dfifo1_wr_count, width: 3
  wire :src_cmd2_beats, width: 3
  wire :src_cmd2_camp_vld
  wire :src_cmd2_pd, width: 45
  wire :src_cmd2_rdy
  wire :src_cmd2_size, width: 3
  wire :src_cmd2_vld
  wire :src_dat2_pd, width: 65
  wire :src_dat2_rdy
  wire :src_dat2_vld
  wire :dfifo2_wr_count, width: 3
  wire :src_cmd_vlds, width: 5
  wire :src_dat_gnts, width: 5
  wire :src_dat_vld
  wire :src_dat_rdy
  wire :src_dat_vlds, width: 5
  wire :wt0, width: 8
  wire :wt1, width: 8
  wire :wt2, width: 8
  wire :wt3, width: 8
  wire :wt4, width: 8
  wire :src_cmd3_camp_vld
  wire :src_dat3_vld
  wire :src_cmd3_pd, width: 45
  wire :src_dat3_pd, width: 65
  wire :src_cmd4_camp_vld
  wire :src_dat4_vld
  wire :src_cmd4_pd, width: 45
  wire :src_dat4_pd, width: 65
  wire :reg2dp_wr_weight3, width: 8
  wire :reg2dp_wr_weight4, width: 8
  wire :u_dfifo0_dfifo_wr_count, width: 3
  wire :u_dfifo1_dfifo_wr_count, width: 3
  wire :u_dfifo2_dfifo_wr_count, width: 3
  wire :u_write_ig_arb_req0
  wire :u_write_ig_arb_req1
  wire :u_write_ig_arb_req2
  wire :u_write_ig_arb_req3
  wire :u_write_ig_arb_req4
  wire :u_write_ig_arb_gnt0
  wire :u_write_ig_arb_gnt1
  wire :u_write_ig_arb_gnt2
  wire :u_write_ig_arb_gnt3
  wire :u_write_ig_arb_gnt4

  instance :pipe_0, NvNvdlaMcifWriteIgArbPipe
  port :nvdla_core_clk => [:pipe_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_0, :nvdla_core_rstn]
  port :bpt2arb_cmd0_pd => [:pipe_0, :bpt2arb_cmd_pd]
  port :bpt2arb_cmd0_valid => [:pipe_0, :bpt2arb_cmd_valid]
  port [:pipe_0, :bpt2arb_cmd_ready] => :bpt2arb_cmd0_ready
  port [:pipe_0, :src_cmd_pd] => :src_cmd0_pd
  port [:pipe_0, :src_cmd_vld] => :src_cmd0_vld
  port :src_cmd0_rdy => [:pipe_0, :src_cmd_rdy]

  instance :u_dfifo0, NvNvdlaMcifWriteIgArbDfifo
  port :nvdla_core_clk => [:u_dfifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo0, :nvdla_core_rstn]
  port [:u_dfifo0, :dfifo_wr_count] => :u_dfifo0_dfifo_wr_count
  port [:u_dfifo0, :dfifo_wr_prdy] => :bpt2arb_dat0_ready
  port :bpt2arb_dat0_valid => [:u_dfifo0, :dfifo_wr_pvld]
  port :bpt2arb_dat0_pd => [:u_dfifo0, :dfifo_wr_pd]
  port :src_dat0_rdy => [:u_dfifo0, :dfifo_rd_prdy]
  port [:u_dfifo0, :dfifo_rd_pvld] => :src_dat0_vld
  port [:u_dfifo0, :dfifo_rd_pd] => :src_dat0_pd
  port :pwrbus_ram_pd => [:u_dfifo0, :pwrbus_ram_pd]

  instance :pipe_1, NvNvdlaMcifWriteIgArbPipe
  port :nvdla_core_clk => [:pipe_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_1, :nvdla_core_rstn]
  port :bpt2arb_cmd1_pd => [:pipe_1, :bpt2arb_cmd_pd]
  port :bpt2arb_cmd1_valid => [:pipe_1, :bpt2arb_cmd_valid]
  port [:pipe_1, :bpt2arb_cmd_ready] => :bpt2arb_cmd1_ready
  port [:pipe_1, :src_cmd_pd] => :src_cmd1_pd
  port [:pipe_1, :src_cmd_vld] => :src_cmd1_vld
  port :src_cmd1_rdy => [:pipe_1, :src_cmd_rdy]

  instance :u_dfifo1, NvNvdlaMcifWriteIgArbDfifo
  port :nvdla_core_clk => [:u_dfifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo1, :nvdla_core_rstn]
  port [:u_dfifo1, :dfifo_wr_count] => :u_dfifo1_dfifo_wr_count
  port [:u_dfifo1, :dfifo_wr_prdy] => :bpt2arb_dat1_ready
  port :bpt2arb_dat1_valid => [:u_dfifo1, :dfifo_wr_pvld]
  port :bpt2arb_dat1_pd => [:u_dfifo1, :dfifo_wr_pd]
  port :src_dat1_rdy => [:u_dfifo1, :dfifo_rd_prdy]
  port [:u_dfifo1, :dfifo_rd_pvld] => :src_dat1_vld
  port [:u_dfifo1, :dfifo_rd_pd] => :src_dat1_pd
  port :pwrbus_ram_pd => [:u_dfifo1, :pwrbus_ram_pd]

  instance :pipe_2, NvNvdlaMcifWriteIgArbPipe
  port :nvdla_core_clk => [:pipe_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_2, :nvdla_core_rstn]
  port :bpt2arb_cmd2_pd => [:pipe_2, :bpt2arb_cmd_pd]
  port :bpt2arb_cmd2_valid => [:pipe_2, :bpt2arb_cmd_valid]
  port [:pipe_2, :bpt2arb_cmd_ready] => :bpt2arb_cmd2_ready
  port [:pipe_2, :src_cmd_pd] => :src_cmd2_pd
  port [:pipe_2, :src_cmd_vld] => :src_cmd2_vld
  port :src_cmd2_rdy => [:pipe_2, :src_cmd_rdy]

  instance :u_dfifo2, NvNvdlaMcifWriteIgArbDfifo
  port :nvdla_core_clk => [:u_dfifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo2, :nvdla_core_rstn]
  port [:u_dfifo2, :dfifo_wr_count] => :u_dfifo2_dfifo_wr_count
  port [:u_dfifo2, :dfifo_wr_prdy] => :bpt2arb_dat2_ready
  port :bpt2arb_dat2_valid => [:u_dfifo2, :dfifo_wr_pvld]
  port :bpt2arb_dat2_pd => [:u_dfifo2, :dfifo_wr_pd]
  port :src_dat2_rdy => [:u_dfifo2, :dfifo_rd_prdy]
  port [:u_dfifo2, :dfifo_rd_pvld] => :src_dat2_vld
  port [:u_dfifo2, :dfifo_rd_pd] => :src_dat2_pd
  port :pwrbus_ram_pd => [:u_dfifo2, :pwrbus_ram_pd]

  instance :u_write_ig_arb, WriteIgArb
  port :u_write_ig_arb_req0 => [:u_write_ig_arb, :req0]
  port :u_write_ig_arb_req1 => [:u_write_ig_arb, :req1]
  port :u_write_ig_arb_req2 => [:u_write_ig_arb, :req2]
  port :u_write_ig_arb_req3 => [:u_write_ig_arb, :req3]
  port :u_write_ig_arb_req4 => [:u_write_ig_arb, :req4]
  port :reg2dp_wr_weight0 => [:u_write_ig_arb, :wt0]
  port :reg2dp_wr_weight1 => [:u_write_ig_arb, :wt1]
  port :reg2dp_wr_weight2 => [:u_write_ig_arb, :wt2]
  port :reg2dp_wr_weight3 => [:u_write_ig_arb, :wt3]
  port :reg2dp_wr_weight4 => [:u_write_ig_arb, :wt4]
  port :gnt_busy => [:u_write_ig_arb, :gnt_busy]
  port :nvdla_core_clk => [:u_write_ig_arb, :clk]
  port :nvdla_core_rstn => [:u_write_ig_arb, :reset_]
  port [:u_write_ig_arb, :gnt0] => :u_write_ig_arb_gnt0
  port [:u_write_ig_arb, :gnt1] => :u_write_ig_arb_gnt1
  port [:u_write_ig_arb, :gnt2] => :u_write_ig_arb_gnt2
  port [:u_write_ig_arb, :gnt3] => :u_write_ig_arb_gnt3
  port [:u_write_ig_arb, :gnt4] => :u_write_ig_arb_gnt4

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stick_gnts: 0 } do
    stick_gnts <= mux((any_arb_gnt == lit(1, width: 1)), arb_gnts, stick_gnts)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sticky: 0 } do
    sticky <= mux(any_arb_gnt, (~((src_dat_vld & src_dat_rdy) & is_last_beat)), mux(((src_dat_vld & src_dat_rdy) & is_last_beat), lit(0, width: 1), sticky))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { gnt_count: 0 } do
    _gnt_count_1 = mux(is_last_beat, lit(0, width: 3), (gnt_count.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    gnt_count <= mux((src_dat_vld & src_dat_rdy), _gnt_count_1, gnt_count)
  end

  behavior do
    src_cmd0_size <= (src_cmd0_vld.replicate(3) & src_cmd0_pd[39..37])
    src_cmd0_rdy <= ((is_last_beat & src_dat_rdy) & src_dat_gnts[0])
    src_dat0_rdy <= (src_dat_rdy & all_gnts[0])
    src_cmd0_beats <= src_cmd0_size
    src_cmd0_camp_vld <= (src_cmd0_vld & (dfifo0_wr_count > src_cmd0_beats))
    src_cmd1_size <= (src_cmd1_vld.replicate(3) & src_cmd1_pd[39..37])
    src_cmd1_rdy <= ((is_last_beat & src_dat_rdy) & src_dat_gnts[1])
    src_dat1_rdy <= (src_dat_rdy & all_gnts[1])
    src_cmd1_beats <= src_cmd1_size
    src_cmd1_camp_vld <= (src_cmd1_vld & (dfifo1_wr_count > src_cmd1_beats))
    src_cmd2_size <= (src_cmd2_vld.replicate(3) & src_cmd2_pd[39..37])
    src_cmd2_rdy <= ((is_last_beat & src_dat_rdy) & src_dat_gnts[2])
    src_dat2_rdy <= (src_dat_rdy & all_gnts[2])
    src_cmd2_beats <= src_cmd2_size
    src_cmd2_camp_vld <= (src_cmd2_vld & (dfifo2_wr_count > src_cmd2_beats))
    src_cmd3_camp_vld <= lit(0, width: 1)
    src_dat3_vld <= lit(0, width: 1)
    src_cmd3_pd <= lit(0, width: 45)
    src_dat3_pd <= lit(0, width: 65)
    src_cmd4_camp_vld <= lit(0, width: 1)
    src_dat4_vld <= lit(0, width: 1)
    src_cmd4_pd <= lit(0, width: 45)
    src_dat4_pd <= lit(0, width: 65)
    src_cmd_vlds <= cat(
      src_cmd4_camp_vld, src_cmd3_camp_vld, src_cmd2_camp_vld, src_cmd1_camp_vld, src_cmd0_camp_vld
    )
    src_dat_vlds <= cat(src_dat4_vld, src_dat3_vld, src_dat2_vld, src_dat1_vld, src_dat0_vld)
    arb_reqs <= src_cmd_vlds
    reg2dp_wr_weight3 <= lit(0, width: 8)
    reg2dp_wr_weight4 <= lit(0, width: 8)
    any_arb_gnt <= reduce_or(arb_gnts)
    all_gnts <= mux(sticky, stick_gnts, arb_gnts)
    gnt_busy <= (sticky | spt_is_busy)
    src_dat_gnts <= (all_gnts & src_dat_vlds)
    src_dat_vld <= reduce_or(src_dat_gnts)
    is_last_beat <= (gnt_count == arb_cmd_size)
    _arb_cmd_pd_2 = mux((lit(1, width: 1) == all_gnts[3]), src_cmd3_pd, mux((lit(1, width: 1) == all_gnts[4]), src_cmd4_pd, lit(0, width: 45)))
    _arb_cmd_pd_3 = mux((lit(1, width: 1) == all_gnts[1]), src_cmd1_pd, mux((lit(1, width: 1) == all_gnts[2]), src_cmd2_pd, _arb_cmd_pd_2))
    arb_cmd_pd <= mux((lit(1, width: 1) == all_gnts[0]), src_cmd0_pd, _arb_cmd_pd_3)
    arb_cmd_size <= arb_cmd_pd[39..37]
    _arb_dat_pd_4 = mux((lit(1, width: 1) == all_gnts[3]), src_dat3_pd, mux((lit(1, width: 1) == all_gnts[4]), src_dat4_pd, lit(0, width: 65)))
    _arb_dat_pd_5 = mux((lit(1, width: 1) == all_gnts[1]), src_dat1_pd, mux((lit(1, width: 1) == all_gnts[2]), src_dat2_pd, _arb_dat_pd_4))
    arb_dat_pd <= mux((lit(1, width: 1) == all_gnts[0]), src_dat0_pd, _arb_dat_pd_5)
    arb2spt_cmd_pd <= arb_cmd_pd
    arb2spt_dat_pd <= arb_dat_pd
    arb2spt_cmd_valid <= any_arb_gnt
    arb2spt_dat_valid <= src_dat_vld
    src_dat_rdy <= arb2spt_dat_ready
    spt_is_busy <= (~(arb2spt_cmd_ready & arb2spt_dat_ready))
    dfifo0_wr_count <= u_dfifo0_dfifo_wr_count
    dfifo1_wr_count <= u_dfifo1_dfifo_wr_count
    dfifo2_wr_count <= u_dfifo2_dfifo_wr_count
    u_write_ig_arb_req0 <= arb_reqs[0]
    u_write_ig_arb_req1 <= arb_reqs[1]
    u_write_ig_arb_req2 <= arb_reqs[2]
    u_write_ig_arb_req3 <= arb_reqs[3]
    u_write_ig_arb_req4 <= arb_reqs[4]
    arb_gnts <= cat(
      u_write_ig_arb_gnt4, u_write_ig_arb_gnt3, u_write_ig_arb_gnt2, u_write_ig_arb_gnt1,
      u_write_ig_arb_gnt0
    )
  end
end

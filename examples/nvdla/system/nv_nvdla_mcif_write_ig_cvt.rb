# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_cvt.v:2 (fixed configuration)
class NvNvdlaMcifWriteIgCvt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_cvt"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :reg2dp_wr_os_cnt, width: 8
  output :cq_wr_pd, width: 3
  output :cq_wr_pvld
  input :cq_wr_prdy
  output :cq_wr_thread_id, width: 3
  input :eg2ig_axi_len, width: 2
  input :eg2ig_axi_vld
  input :spt2cvt_cmd_pd, width: 45
  input :spt2cvt_cmd_valid
  output :spt2cvt_cmd_ready
  input :spt2cvt_dat_pd, width: 65
  input :spt2cvt_dat_valid
  output :spt2cvt_dat_ready
  output :mcif2noc_axi_aw_awaddr, width: 32
  output :mcif2noc_axi_aw_awid, width: 8
  output :mcif2noc_axi_aw_awlen, width: 4
  output :mcif2noc_axi_aw_awvalid
  input :mcif2noc_axi_aw_awready
  output :mcif2noc_axi_w_wdata, width: 64
  output :mcif2noc_axi_w_wlast
  output :mcif2noc_axi_w_wstrb, width: 8
  output :mcif2noc_axi_w_wvalid
  input :mcif2noc_axi_w_wready

  wire :eg2ig_axi_len_d, width: 2
  wire :eg2ig_axi_vld_d
  wire :os_adv
  wire :os_cnt, width: 9
  wire :os_cnt_cur, width: 9
  wire :os_cnt_ext, width: 11
  wire :os_cnt_mod, width: 11
  wire :os_cnt_new, width: 11
  wire :os_cnt_nxt, width: 11
  wire :all_downs_rdy
  wire :axi_both_rdy
  wire :axi_addr, width: 32
  wire :axi_axid, width: 4
  wire :axi_aw_pd, width: 38
  wire :axi_cmd_pd, width: 38
  wire :axi_cmd_rdy
  wire :axi_cmd_vld
  wire :axi_dat_pd, width: 73
  wire :axi_dat_rdy
  wire :axi_dat_vld
  wire :axi_data, width: 64
  wire :axi_last
  wire :axi_len, width: 2
  wire :axi_strb, width: 8
  wire :axi_w_pd, width: 73
  wire :cfg_wr_os_cnt, width: 8
  wire :cmd_addr, width: 32
  wire :cmd_axid, width: 4
  wire :cmd_ftran
  wire :cmd_inc
  wire :cmd_ltran
  wire :cmd_odd
  wire :cmd_pd, width: 45
  wire :cmd_rdy
  wire :cmd_require_ack
  wire :cmd_size, width: 3
  wire :cmd_swizzle
  wire :cmd_user_size, width: 3
  wire :cmd_vld
  wire :cmd_vld_pd, width: 45
  wire :cq_wr_len, width: 2
  wire :cq_wr_require_ack
  wire :dat_data, width: 64
  wire :dat_mask
  wire :dat_pd, width: 65
  wire :dat_rdy
  wire :dat_vld
  wire :mon_thread_id_c
  wire :is_first_beat
  wire :is_single_beat
  wire :is_last_beat
  wire :beat_count, width: 2
  wire :is_first_cmd_dat_vld
  wire :opipe_axi_addr, width: 32
  wire :opipe_axi_axid, width: 4
  wire :opipe_axi_data, width: 64
  wire :opipe_axi_last
  wire :opipe_axi_len, width: 2
  wire :opipe_axi_strb, width: 8
  wire :os_cmd_vld
  wire :os_cnt_add, width: 3
  wire :os_cnt_add_en
  wire :os_cnt_cen
  wire :os_cnt_full
  wire :os_cnt_sub, width: 3
  wire :os_cnt_sub_en
  wire :os_inp_add_nxt, width: 3
  wire :os_inp_nxt, width: 10
  wire :os_inp_sub_nxt, width: 3
  wire :wr_os_cnt_ext, width: 9

  instance :pipe_p1, NvNvdlaMcifWriteIgCvtPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :spt2cvt_cmd_pd => [:pipe_p1, :spt2cvt_cmd_pd]
  port :spt2cvt_cmd_valid => [:pipe_p1, :spt2cvt_cmd_valid]
  port [:pipe_p1, :spt2cvt_cmd_ready] => :spt2cvt_cmd_ready
  port [:pipe_p1, :cmd_pd] => :cmd_pd
  port [:pipe_p1, :cmd_vld] => :cmd_vld
  port :cmd_rdy => [:pipe_p1, :cmd_rdy]

  instance :pipe_p2, NvNvdlaMcifWriteIgCvtPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :spt2cvt_dat_pd => [:pipe_p2, :spt2cvt_dat_pd]
  port :spt2cvt_dat_valid => [:pipe_p2, :spt2cvt_dat_valid]
  port [:pipe_p2, :spt2cvt_dat_ready] => :spt2cvt_dat_ready
  port [:pipe_p2, :dat_pd] => :dat_pd
  port [:pipe_p2, :dat_vld] => :dat_vld
  port :dat_rdy => [:pipe_p2, :dat_rdy]

  instance :pipe_p3, NvNvdlaMcifWriteIgCvtPipeP3
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :axi_cmd_pd => [:pipe_p3, :axi_cmd_pd]
  port :axi_cmd_vld => [:pipe_p3, :axi_cmd_vld]
  port [:pipe_p3, :axi_cmd_rdy] => :axi_cmd_rdy
  port [:pipe_p3, :axi_aw_pd] => :axi_aw_pd
  port [:pipe_p3, :mcif2noc_axi_aw_awvalid] => :mcif2noc_axi_aw_awvalid
  port :mcif2noc_axi_aw_awready => [:pipe_p3, :mcif2noc_axi_aw_awready]

  instance :pipe_p4, NvNvdlaMcifWriteIgCvtPipeP4
  port :nvdla_core_clk => [:pipe_p4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p4, :nvdla_core_rstn]
  port :axi_dat_pd => [:pipe_p4, :axi_dat_pd]
  port :axi_dat_vld => [:pipe_p4, :axi_dat_vld]
  port [:pipe_p4, :axi_dat_rdy] => :axi_dat_rdy
  port [:pipe_p4, :axi_w_pd] => :axi_w_pd
  port [:pipe_p4, :mcif2noc_axi_w_wvalid] => :mcif2noc_axi_w_wvalid
  port :mcif2noc_axi_w_wready => [:pipe_p4, :mcif2noc_axi_w_wready]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_count: 0 } do
    _beat_count_1 = mux((((beat_count.resize(32) != lit(0, width: 32)) & dat_vld) & axi_dat_rdy), (beat_count.resize(32) - lit(1, width: 32)).resize(2), beat_count)
    beat_count <= mux((is_first_cmd_dat_vld & all_downs_rdy), axi_len, _beat_count_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { eg2ig_axi_vld_d: 0 } do
    eg2ig_axi_vld_d <= eg2ig_axi_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { eg2ig_axi_len_d: 0 } do
    eg2ig_axi_len_d <= case_expr(eg2ig_axi_vld, {
      1 => eg2ig_axi_len,
      0 => eg2ig_axi_len_d
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { os_cnt_cur: 0 } do
    os_cnt_cur <= mux(os_cnt_cen, os_cnt_nxt[8..0], os_cnt_cur)
  end

  behavior do
    os_cmd_vld <= (cmd_vld & (~os_cnt_full))
    dat_rdy <= mux(is_first_beat, (os_cmd_vld & all_downs_rdy), axi_dat_rdy)
    cmd_rdy <= (((is_first_beat & dat_vld) & all_downs_rdy) & (~os_cnt_full))
    cmd_vld_pd <= (cmd_vld.replicate(45) & cmd_pd)
    cmd_axid <= cmd_vld_pd[3..0]
    cmd_require_ack <= cmd_vld_pd[4]
    cmd_addr <= cmd_vld_pd[36..5]
    cmd_size <= cmd_vld_pd[39..37]
    cmd_swizzle <= cmd_vld_pd[40]
    cmd_odd <= cmd_vld_pd[41]
    cmd_inc <= cmd_vld_pd[42]
    cmd_ltran <= cmd_vld_pd[43]
    cmd_ftran <= cmd_vld_pd[44]
    dat_data <= dat_pd[63..0]
    dat_mask <= dat_pd[64]
    axi_len <= cmd_size[1..0]
    is_first_cmd_dat_vld <= ((os_cmd_vld & dat_vld) & is_first_beat)
    is_first_beat <= (beat_count.resize(32) == lit(0, width: 32))
    is_single_beat <= (axi_len.resize(32) == lit(0, width: 32))
    is_last_beat <= ((beat_count.resize(32) == lit(1, width: 32)) | ((beat_count.resize(32) == lit(0, width: 32)) & is_single_beat))
    axi_axid <= cmd_axid
    axi_addr <= cmd_addr
    axi_data <= dat_data
    axi_last <= is_last_beat
    axi_strb <= dat_mask.replicate(8)
    os_inp_add_nxt <= mux(cmd_vld, (axi_len.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(3)
    _os_inp_sub_nxt_2 = mux(eg2ig_axi_vld_d, (eg2ig_axi_len_d.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32))
    os_inp_sub_nxt <= _os_inp_sub_nxt_2.resize(3)
    os_inp_nxt <= ((os_cnt.resize(10) + os_inp_add_nxt.resize(10)).resize(10) - os_inp_sub_nxt.resize(10))
    os_cnt_add_en <= (axi_cmd_vld & axi_cmd_rdy)
    os_cnt_sub_en <= eg2ig_axi_vld_d
    os_cnt_cen <= (os_cnt_add_en | os_cnt_sub_en)
    os_cnt_add <= mux(os_cnt_add_en, (axi_len.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(3)
    _os_cnt_sub_3 = mux(os_cnt_sub_en, (eg2ig_axi_len_d.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32))
    os_cnt_sub <= _os_cnt_sub_3.resize(3)
    cfg_wr_os_cnt <= reg2dp_wr_os_cnt
    wr_os_cnt_ext <= cat(lit(0, width: 1).replicate(1), cfg_wr_os_cnt)
    os_cnt_full <= (os_inp_nxt.resize(32) > (wr_os_cnt_ext.resize(32) + lit(1, width: 32)).resize(32))
    os_adv <= (os_cnt_add != os_cnt_sub)
    os_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur)
    os_cnt_mod <= ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11))
    os_cnt_new <= mux(os_adv, ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur))
    os_cnt_nxt <= mux(os_adv, ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur))
    os_cnt <= os_cnt_cur
    axi_cmd_vld <= ((is_first_cmd_dat_vld & cq_wr_prdy) & axi_dat_rdy)
    axi_dat_vld <= (dat_vld & ((~is_first_beat) | ((os_cmd_vld & cq_wr_prdy) & axi_cmd_rdy)))
    axi_cmd_pd <= cat(axi_axid, axi_addr, axi_len)
    opipe_axi_len <= axi_aw_pd[1..0]
    opipe_axi_addr <= axi_aw_pd[33..2]
    opipe_axi_axid <= axi_aw_pd[37..34]
    axi_dat_pd <= cat(axi_data, axi_strb, axi_last)
    opipe_axi_last <= axi_w_pd[0]
    opipe_axi_strb <= axi_w_pd[8..1]
    opipe_axi_data <= axi_w_pd[72..9]
    mcif2noc_axi_aw_awid <= cat(lit(0, width: 1).replicate(4), opipe_axi_axid)
    mcif2noc_axi_aw_awaddr <= opipe_axi_addr
    mcif2noc_axi_aw_awlen <= cat(lit(0, width: 1).replicate(2), opipe_axi_len)
    mcif2noc_axi_w_wlast <= opipe_axi_last
    mcif2noc_axi_w_wdata <= opipe_axi_data
    mcif2noc_axi_w_wstrb <= opipe_axi_strb
    axi_both_rdy <= (axi_cmd_rdy & axi_dat_rdy)
    all_downs_rdy <= (cq_wr_prdy & axi_both_rdy)
    cq_wr_pvld <= ((is_first_cmd_dat_vld & axi_both_rdy) & (~os_cnt_full))
    cq_wr_require_ack <= (cmd_ltran & cmd_require_ack)
    cq_wr_len <= axi_len
    cq_wr_thread_id <= cmd_axid[2..0]
    mon_thread_id_c <= cmd_axid[3]
    cq_wr_pd <= cat(cq_wr_len, cq_wr_require_ack)
  end
end

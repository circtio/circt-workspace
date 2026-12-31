# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_cvt.v:2 (fixed configuration)
class NvNvdlaMcifReadIgCvt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_cvt"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :reg2dp_rd_os_cnt, width: 8
  input :eg2ig_axi_vld
  input :spt2cvt_req_pd, width: 43
  input :spt2cvt_req_valid
  output :spt2cvt_req_ready
  output :mcif2noc_axi_ar_araddr, width: 32
  output :mcif2noc_axi_ar_arid, width: 8
  output :mcif2noc_axi_ar_arlen, width: 4
  output :mcif2noc_axi_ar_arvalid
  input :mcif2noc_axi_ar_arready

  wire :eg2ig_axi_vld_d
  wire :os_adv
  wire :os_cnt, width: 9
  wire :os_cnt_cur, width: 9
  wire :os_cnt_ext, width: 11
  wire :os_cnt_mod, width: 11
  wire :os_cnt_new, width: 11
  wire :os_cnt_nxt, width: 11
  wire :os_cnt_add, width: 3
  wire :os_cnt_add_en
  wire :os_cnt_cen
  wire :os_cnt_full
  wire :os_cnt_sub
  wire :os_cnt_sub_en
  wire :os_inp_add_nxt, width: 3
  wire :os_inp_nxt, width: 10
  wire :os_inp_sub_nxt
  wire :rd_os_cnt_ext, width: 9
  wire :cfg_rd_os_cnt, width: 8
  wire :axi_addr, width: 32
  wire :axi_axid, width: 4
  wire :axi_cmd_pd, width: 38
  wire :axi_cmd_rdy
  wire :axi_cmd_vld
  wire :axi_len, width: 2
  wire :cmd_addr, width: 32
  wire :cmd_axid, width: 4
  wire :cmd_ftran
  wire :cmd_ltran
  wire :cmd_odd
  wire :cmd_size, width: 3
  wire :cmd_swizzle
  wire :cmd_vld
  wire :cmd_rdy
  wire :opipe_axi_addr, width: 32
  wire :opipe_axi_axid, width: 4
  wire :opipe_axi_len, width: 2
  wire :opipe_axi_pd, width: 38
  wire :opipe_axi_rdy
  wire :opipe_axi_vld

  instance :pipe_p1, NvNvdlaMcifReadIgCvtPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :axi_cmd_pd => [:pipe_p1, :axi_cmd_pd]
  port :axi_cmd_vld => [:pipe_p1, :axi_cmd_vld]
  port [:pipe_p1, :axi_cmd_rdy] => :axi_cmd_rdy
  port [:pipe_p1, :opipe_axi_pd] => :opipe_axi_pd
  port [:pipe_p1, :opipe_axi_vld] => :opipe_axi_vld
  port :opipe_axi_rdy => [:pipe_p1, :opipe_axi_rdy]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { eg2ig_axi_vld_d: 0 } do
    eg2ig_axi_vld_d <= eg2ig_axi_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { os_cnt_cur: 0 } do
    os_cnt_cur <= mux(os_cnt_cen, os_cnt_nxt[8..0], os_cnt_cur)
  end

  behavior do
    cmd_vld <= spt2cvt_req_valid
    spt2cvt_req_ready <= cmd_rdy
    cmd_axid <= spt2cvt_req_pd[3..0]
    cmd_addr <= spt2cvt_req_pd[35..4]
    cmd_size <= spt2cvt_req_pd[38..36]
    cmd_swizzle <= spt2cvt_req_pd[39]
    cmd_odd <= spt2cvt_req_pd[40]
    cmd_ltran <= spt2cvt_req_pd[41]
    cmd_ftran <= spt2cvt_req_pd[42]
    axi_cmd_vld <= (cmd_vld & (~os_cnt_full))
    cmd_rdy <= (axi_cmd_rdy & (~os_cnt_full))
    axi_len <= cmd_size[1..0]
    axi_axid <= cmd_axid
    axi_addr <= cat(cmd_addr[31..3], lit(0, width: 1).replicate(3))
    os_inp_add_nxt <= mux(cmd_vld, (axi_len.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(3)
    os_inp_sub_nxt <= eg2ig_axi_vld_d
    os_inp_nxt <= ((os_cnt.resize(10) + os_inp_add_nxt.resize(10)).resize(10) - os_inp_sub_nxt.resize(10))
    os_cnt_add_en <= (axi_cmd_vld & axi_cmd_rdy)
    os_cnt_sub_en <= eg2ig_axi_vld_d
    os_cnt_cen <= (os_cnt_add_en | os_cnt_sub_en)
    os_cnt_add <= mux(os_cnt_add_en, (axi_len.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(3)
    os_cnt_sub <= os_cnt_sub_en
    cfg_rd_os_cnt <= reg2dp_rd_os_cnt
    rd_os_cnt_ext <= cat(lit(0, width: 1).replicate(1), cfg_rd_os_cnt)
    os_cnt_full <= (os_inp_nxt.resize(32) > (rd_os_cnt_ext.resize(32) + lit(1, width: 32)).resize(32))
    os_adv <= (os_cnt_add != cat(lit(0, width: 1).replicate(2), os_cnt_sub))
    os_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur)
    os_cnt_mod <= ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11))
    os_cnt_new <= mux(os_adv, ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur))
    os_cnt_nxt <= mux(os_adv, ((os_cnt_cur.resize(11) + os_cnt_add.resize(11)).resize(11) - os_cnt_sub.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), os_cnt_cur))
    os_cnt <= os_cnt_cur
    axi_cmd_pd <= cat(axi_axid, axi_addr, axi_len)
    opipe_axi_len <= opipe_axi_pd[1..0]
    opipe_axi_addr <= opipe_axi_pd[33..2]
    opipe_axi_axid <= opipe_axi_pd[37..34]
    mcif2noc_axi_ar_arid <= cat(lit(0, width: 1).replicate(4), opipe_axi_axid)
    mcif2noc_axi_ar_araddr <= opipe_axi_addr
    mcif2noc_axi_ar_arlen <= cat(lit(0, width: 1).replicate(2), opipe_axi_len)
    mcif2noc_axi_ar_arvalid <= opipe_axi_vld
    opipe_axi_rdy <= mcif2noc_axi_ar_arready
  end
end

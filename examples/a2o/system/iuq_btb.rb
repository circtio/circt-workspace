# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# // *********************************************************************
# //
# // This is the ENTITY for iuq_btb
# //
# // *********************************************************************

# dev/verilog/work/iuq_btb.v:39 (fixed configuration)
class IuqBtb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_btb"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_2
  input :pc_iu_sg_2
  input :pc_iu_fce_2
  input :tc_ac_ccflush_dc
  input :clkoff_b
  input :act_dis
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :r_act
  input :w_act
  input :r_addr, width: 6
  input :w_addr, width: 6
  input :data_in, width: 43
  output :data_out, width: 43
  input :pc_iu_init_reset

  wire :w_data_in, width: 72
  wire :r_data_out, width: 72
  wire :zeros, width: 6
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :pc_iu_fce_1
  wire :pc_iu_fce_0
  wire :force_t
  wire :siv, width: 106
  wire :sov, width: 106
  wire :tiup
  wire :tidn
  wire :write_thru
  wire :data_in_d, width: 43
  wire :data_in_q, width: 43
  wire :w_act_d
  wire :w_act_q
  wire :r_act_d
  wire :r_act_q
  wire :w_addr_d, width: 6
  wire :w_addr_q, width: 6
  wire :r_addr_d, width: 6
  wire :r_addr_q, width: 6
  wire :data_out_d, width: 43
  wire :data_out_q, width: 43
  wire :lat_wi_act
  wire :lat_ri_act
  wire :lat_ro_act
  wire :reset_act
  wire :reset_w_addr_d, width: 6
  wire :reset_w_addr_q, width: 6
  wire :w_act_in
  wire :w_addr_in, width: 6
  wire :abst_scan_out
  wire :time_scan_out
  wire :repr_scan_out
  wire :bo_pc_failout
  wire :bo_pc_diagloop
  wire :btb0_mpw1_dc_b, width: 5
  wire :btb0_delay_lclkr_dc, width: 5
  wire :btb0_abist_di, width: 4
  wire :btb0_obs0_abist_cmp, width: 4
  wire :data_in_reg_scin, width: 43
  wire :data_in_reg_scout, width: 43
  wire :w_act_reg_scin
  wire :w_act_reg_scout
  wire :r_act_reg_scin
  wire :r_act_reg_scout
  wire :w_addr_reg_scin, width: 6
  wire :w_addr_reg_scout, width: 6
  wire :r_addr_reg_scin, width: 6
  wire :r_addr_reg_scout, width: 6
  wire :data_out_reg_scin, width: 43
  wire :data_out_reg_scout, width: 43
  wire :reset_w_addr_reg_scin, width: 6
  wire :reset_w_addr_reg_scout, width: 6
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3

  instance :btb0, Tri64x721r1w
  port :vdd => [:btb0, :vdd]
  port :vcs => [:btb0, :vcs]
  port :gnd => [:btb0, :gnd]
  port :clk => [:btb0, :clk]
  port :rst => [:btb0, :rst]
  port :pc_iu_sg_0 => [:btb0, :sg_0]
  port :tidn => [:btb0, :abst_sl_thold_0]
  port :tidn => [:btb0, :ary_nsl_thold_0]
  port :tiup => [:btb0, :time_sl_thold_0]
  port :tiup => [:btb0, :repr_sl_thold_0]
  port :r_act => [:btb0, :rd0_act]
  port :r_addr => [:btb0, :rd0_adr]
  port [:btb0, :do0] => :r_data_out
  port :w_act_in => [:btb0, :wr_act]
  port :w_addr_in => [:btb0, :wr_adr]
  port :w_data_in => [:btb0, :di]
  port :tidn => [:btb0, :abst_scan_in]
  port [:btb0, :abst_scan_out] => :abst_scan_out
  port :tidn => [:btb0, :time_scan_in]
  port [:btb0, :time_scan_out] => :time_scan_out
  port :tidn => [:btb0, :repr_scan_in]
  port [:btb0, :repr_scan_out] => :repr_scan_out
  port :tidn => [:btb0, :scan_dis_dc_b]
  port :tidn => [:btb0, :scan_diag_dc]
  port :tc_ac_ccflush_dc => [:btb0, :ccflush_dc]
  port :clkoff_b => [:btb0, :clkoff_dc_b]
  port :d_mode => [:btb0, :d_mode_dc]
  port :btb0_mpw1_dc_b => [:btb0, :mpw1_dc_b]
  port :mpw2_b => [:btb0, :mpw2_dc_b]
  port :btb0_delay_lclkr_dc => [:btb0, :delay_lclkr_dc]
  port :tidn => [:btb0, :lcb_bolt_sl_thold_0]
  port :tidn => [:btb0, :pc_bo_enable_2]
  port :tidn => [:btb0, :pc_bo_reset]
  port :tidn => [:btb0, :pc_bo_unload]
  port :tidn => [:btb0, :pc_bo_repair]
  port :tidn => [:btb0, :pc_bo_shdata]
  port :tidn => [:btb0, :pc_bo_select]
  port [:btb0, :bo_pc_failout] => :bo_pc_failout
  port [:btb0, :bo_pc_diagloop] => :bo_pc_diagloop
  port :mpw1_b => [:btb0, :tri_lcb_mpw1_dc_b]
  port :mpw2_b => [:btb0, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr => [:btb0, :tri_lcb_delay_lclkr_dc]
  port :clkoff_b => [:btb0, :tri_lcb_clkoff_dc_b]
  port :act_dis => [:btb0, :tri_lcb_act_dis_dc]
  port :btb0_abist_di => [:btb0, :abist_di]
  port :tidn => [:btb0, :abist_bw_odd]
  port :tidn => [:btb0, :abist_bw_even]
  port :zeros => [:btb0, :abist_wr_adr]
  port :tidn => [:btb0, :wr_abst_act]
  port :zeros => [:btb0, :abist_rd0_adr]
  port :tidn => [:btb0, :rd0_abst_act]
  port :tidn => [:btb0, :tc_lbist_ary_wrt_thru_dc]
  port :tidn => [:btb0, :abist_ena_1]
  port :tidn => [:btb0, :abist_g8t_rd0_comp_ena]
  port :tidn => [:btb0, :abist_raw_dc_b]
  port :btb0_obs0_abist_cmp => [:btb0, :obs0_abist_cmp]

  instance :data_in_reg, TriRlmregP11
  port :vdd => [:data_in_reg, :vd]
  port :gnd => [:data_in_reg, :gd]
  port :clk => [:data_in_reg, :clk]
  port :rst => [:data_in_reg, :rst]
  port :lat_wi_act => [:data_in_reg, :act]
  port :force_t => [:data_in_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:data_in_reg, :thold_b]
  port :d_mode => [:data_in_reg, :d_mode]
  port :pc_iu_sg_0 => [:data_in_reg, :sg]
  port :delay_lclkr => [:data_in_reg, :delay_lclkr]
  port :mpw1_b => [:data_in_reg, :mpw1_b]
  port :mpw2_b => [:data_in_reg, :mpw2_b]
  port :data_in_reg_scin => [:data_in_reg, :scin]
  port :data_in_d => [:data_in_reg, :din]
  port [:data_in_reg, :scout] => :data_in_reg_scout
  port [:data_in_reg, :dout] => :data_in_q

  instance :w_act_reg, TriRlmlatchP
  port :vdd => [:w_act_reg, :vd]
  port :gnd => [:w_act_reg, :gd]
  port :clk => [:w_act_reg, :clk]
  port :rst => [:w_act_reg, :rst]
  port :tiup => [:w_act_reg, :act]
  port :force_t => [:w_act_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:w_act_reg, :thold_b]
  port :d_mode => [:w_act_reg, :d_mode]
  port :pc_iu_sg_0 => [:w_act_reg, :sg]
  port :delay_lclkr => [:w_act_reg, :delay_lclkr]
  port :mpw1_b => [:w_act_reg, :mpw1_b]
  port :mpw2_b => [:w_act_reg, :mpw2_b]
  port :w_act_reg_scin => [:w_act_reg, :scin]
  port :w_act_d => [:w_act_reg, :din]
  port [:w_act_reg, :scout] => :w_act_reg_scout
  port [:w_act_reg, :dout] => :w_act_q

  instance :r_act_reg, TriRlmlatchP
  port :vdd => [:r_act_reg, :vd]
  port :gnd => [:r_act_reg, :gd]
  port :clk => [:r_act_reg, :clk]
  port :rst => [:r_act_reg, :rst]
  port :tiup => [:r_act_reg, :act]
  port :force_t => [:r_act_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:r_act_reg, :thold_b]
  port :d_mode => [:r_act_reg, :d_mode]
  port :pc_iu_sg_0 => [:r_act_reg, :sg]
  port :delay_lclkr => [:r_act_reg, :delay_lclkr]
  port :mpw1_b => [:r_act_reg, :mpw1_b]
  port :mpw2_b => [:r_act_reg, :mpw2_b]
  port :r_act_reg_scin => [:r_act_reg, :scin]
  port :r_act_d => [:r_act_reg, :din]
  port [:r_act_reg, :scout] => :r_act_reg_scout
  port [:r_act_reg, :dout] => :r_act_q

  instance :w_addr_reg, TriRlmregP3
  port :vdd => [:w_addr_reg, :vd]
  port :gnd => [:w_addr_reg, :gd]
  port :clk => [:w_addr_reg, :clk]
  port :rst => [:w_addr_reg, :rst]
  port :lat_wi_act => [:w_addr_reg, :act]
  port :force_t => [:w_addr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:w_addr_reg, :thold_b]
  port :d_mode => [:w_addr_reg, :d_mode]
  port :pc_iu_sg_0 => [:w_addr_reg, :sg]
  port :delay_lclkr => [:w_addr_reg, :delay_lclkr]
  port :mpw1_b => [:w_addr_reg, :mpw1_b]
  port :mpw2_b => [:w_addr_reg, :mpw2_b]
  port :w_addr_reg_scin => [:w_addr_reg, :scin]
  port :w_addr_d => [:w_addr_reg, :din]
  port [:w_addr_reg, :scout] => :w_addr_reg_scout
  port [:w_addr_reg, :dout] => :w_addr_q

  instance :r_addr_reg, TriRlmregP3
  port :vdd => [:r_addr_reg, :vd]
  port :gnd => [:r_addr_reg, :gd]
  port :clk => [:r_addr_reg, :clk]
  port :rst => [:r_addr_reg, :rst]
  port :lat_ri_act => [:r_addr_reg, :act]
  port :force_t => [:r_addr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:r_addr_reg, :thold_b]
  port :d_mode => [:r_addr_reg, :d_mode]
  port :pc_iu_sg_0 => [:r_addr_reg, :sg]
  port :delay_lclkr => [:r_addr_reg, :delay_lclkr]
  port :mpw1_b => [:r_addr_reg, :mpw1_b]
  port :mpw2_b => [:r_addr_reg, :mpw2_b]
  port :r_addr_reg_scin => [:r_addr_reg, :scin]
  port :r_addr_d => [:r_addr_reg, :din]
  port [:r_addr_reg, :scout] => :r_addr_reg_scout
  port [:r_addr_reg, :dout] => :r_addr_q

  instance :data_out_reg, TriRlmregP11
  port :vdd => [:data_out_reg, :vd]
  port :gnd => [:data_out_reg, :gd]
  port :clk => [:data_out_reg, :clk]
  port :rst => [:data_out_reg, :rst]
  port :lat_ro_act => [:data_out_reg, :act]
  port :force_t => [:data_out_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:data_out_reg, :thold_b]
  port :d_mode => [:data_out_reg, :d_mode]
  port :pc_iu_sg_0 => [:data_out_reg, :sg]
  port :delay_lclkr => [:data_out_reg, :delay_lclkr]
  port :mpw1_b => [:data_out_reg, :mpw1_b]
  port :mpw2_b => [:data_out_reg, :mpw2_b]
  port :data_out_reg_scin => [:data_out_reg, :scin]
  port :data_out_d => [:data_out_reg, :din]
  port [:data_out_reg, :scout] => :data_out_reg_scout
  port [:data_out_reg, :dout] => :data_out_q

  instance :reset_w_addr_reg, TriRlmregP3
  port :vdd => [:reset_w_addr_reg, :vd]
  port :gnd => [:reset_w_addr_reg, :gd]
  port :clk => [:reset_w_addr_reg, :clk]
  port :rst => [:reset_w_addr_reg, :rst]
  port :reset_act => [:reset_w_addr_reg, :act]
  port :force_t => [:reset_w_addr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reset_w_addr_reg, :thold_b]
  port :d_mode => [:reset_w_addr_reg, :d_mode]
  port :pc_iu_sg_0 => [:reset_w_addr_reg, :sg]
  port :delay_lclkr => [:reset_w_addr_reg, :delay_lclkr]
  port :mpw1_b => [:reset_w_addr_reg, :mpw1_b]
  port :mpw2_b => [:reset_w_addr_reg, :mpw2_b]
  port :reset_w_addr_reg_scin => [:reset_w_addr_reg, :scin]
  port :reset_w_addr_d => [:reset_w_addr_reg, :din]
  port [:reset_w_addr_reg, :scout] => :reset_w_addr_reg_scout
  port [:reset_w_addr_reg, :dout] => :reset_w_addr_q

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    reset_act <= pc_iu_init_reset
    reset_w_addr_d <= (reset_w_addr_q + lit(1, width: 6)).resize(6)
    zeros <= lit(0, width: 6)
    w_act_in <= (reset_act | w_act)
    w_addr_in <= mux(reset_act, reset_w_addr_q, w_addr)
    w_data_in <= mux(reset_act, lit(0, width: 72), cat(data_in, lit(0, width: 1).replicate(29)))
    data_in_d <= data_in
    w_act_d <= w_act
    r_act_d <= r_act
    w_addr_d <= w_addr
    r_addr_d <= r_addr
    write_thru <= ((w_act_q & (w_addr_q == r_addr_q)) & r_act_q)
    data_out_d <= mux((write_thru == lit(1, width: 1)), data_in_q, r_data_out[71..29])
    data_out <= data_out_q
    lat_wi_act <= w_act
    lat_ri_act <= r_act
    lat_ro_act <= r_act_q
    _siv_1 = cat(
      data_in_reg_scout, w_act_reg_scout, r_act_reg_scout, w_addr_reg_scout, r_addr_reg_scout,
      reset_w_addr_reg_scout, data_out_reg_scout[42..1]
    )
    siv <= cat(scan_in, _siv_1)
    scan_out <= data_out_reg_scout[0]
    btb0_mpw1_dc_b <= mpw1_b.replicate(5)
    btb0_delay_lclkr_dc <= delay_lclkr.replicate(5)
    btb0_abist_di <= zeros[5..2]
    btb0_obs0_abist_cmp <= zeros[5..2]
    data_in_reg_scin <= cat(scan_in, data_in_reg_scout[42..1])
    w_act_reg_scin <= data_in_reg_scout[0]
    r_act_reg_scin <= w_act_reg_scout
    w_addr_reg_scin <= cat(r_act_reg_scout, w_addr_reg_scout[5..1])
    r_addr_reg_scin <= cat(w_addr_reg_scout[0], r_addr_reg_scout[5..1])
    data_out_reg_scin <= cat(reset_w_addr_reg_scout[0], data_out_reg_scout[42..1])
    reset_w_addr_reg_scin <= cat(r_addr_reg_scout[0], reset_w_addr_reg_scout[5..1])
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2, pc_iu_fce_2)
    pc_iu_fce_1 <= perv_2to1_reg_q[0]
    pc_iu_sg_1 <= perv_2to1_reg_q[1]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1, pc_iu_fce_1)
    pc_iu_fce_0 <= perv_1to0_reg_q[0]
    pc_iu_sg_0 <= perv_1to0_reg_q[1]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[2]
    sov <= cat(
      data_in_reg_scout, w_act_reg_scout, r_act_reg_scout, w_addr_reg_scout, r_addr_reg_scout,
      reset_w_addr_reg_scout, data_out_reg_scout
    )
  end
end

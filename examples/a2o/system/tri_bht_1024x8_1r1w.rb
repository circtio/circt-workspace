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
# // This is the ENTITY for tri_bht_1024x8_1r1w
# //
# // *********************************************************************

# dev/verilog/trilib/tri_bht_1024x8_1r1w.v:44 (fixed configuration)
class TriBht1024x81r1w < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_bht_1024x8_1r1w"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_2
  input :pc_iu_sg_2
  input :pc_iu_time_sl_thold_2
  input :pc_iu_abst_sl_thold_2
  input :pc_iu_ary_nsl_thold_2
  input :pc_iu_repr_sl_thold_2
  input :pc_iu_bolt_sl_thold_2
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_dis_dc_b
  input :clkoff_b
  input :scan_diag_dc
  input :act_dis
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :g8t_clkoff_b
  input :g8t_d_mode
  input :g8t_delay_lclkr, width: 5
  input :g8t_mpw1_b, width: 5
  input :g8t_mpw2_b
  input :func_scan_in
  input :time_scan_in
  input :abst_scan_in
  input :repr_scan_in
  output :func_scan_out
  output :time_scan_out
  output :abst_scan_out
  output :repr_scan_out
  input :pc_iu_abist_di_0, width: 4
  input :pc_iu_abist_g8t_bw_1
  input :pc_iu_abist_g8t_bw_0
  input :pc_iu_abist_waddr_0, width: 7
  input :pc_iu_abist_g8t_wenb
  input :pc_iu_abist_raddr_0, width: 7
  input :pc_iu_abist_g8t1p_renb_0
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_iu_abist_ena_dc
  input :pc_iu_abist_wl128_comp_ena
  input :pc_iu_abist_raw_dc_b
  input :pc_iu_abist_g8t_dcomp, width: 4
  input :pc_iu_bo_enable_2
  input :pc_iu_bo_reset
  input :pc_iu_bo_unload
  input :pc_iu_bo_repair
  input :pc_iu_bo_shdata
  input :pc_iu_bo_select
  output :iu_pc_bo_fail
  output :iu_pc_bo_diagout
  input :r_act
  input :w_act, width: 4
  input :r_addr, width: 10
  input :w_addr, width: 10
  input :data_in, width: 2
  output :data_out0, width: 2
  output :data_out1, width: 2
  output :data_out2, width: 2
  output :data_out3, width: 2
  input :pc_iu_init_reset

  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_time_sl_thold_1
  wire :pc_iu_time_sl_thold_0
  wire :pc_iu_ary_nsl_thold_1
  wire :pc_iu_ary_nsl_thold_0
  wire :pc_iu_abst_sl_thold_1
  wire :pc_iu_abst_sl_thold_0
  wire :pc_iu_repr_sl_thold_1
  wire :pc_iu_repr_sl_thold_0
  wire :pc_iu_bolt_sl_thold_1
  wire :pc_iu_bolt_sl_thold_0
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :siv, width: 45
  wire :sov, width: 45
  wire :tiup
  wire :data_out_d, width: 8
  wire :data_out_q, width: 8
  wire :ary_w_en
  wire :ary_w_addr, width: 9
  wire :ary_w_sel, width: 16
  wire :ary_w_data, width: 16
  wire :ary_r_en
  wire :ary_r_addr, width: 9
  wire :ary_r_data, width: 16
  wire :data_out, width: 8
  wire :write_thru, width: 4
  wire :data_in_d, width: 2
  wire :data_in_q, width: 2
  wire :w_act_d, width: 4
  wire :w_act_q, width: 4
  wire :r_act_d
  wire :r_act_q
  wire :w_addr_d, width: 10
  wire :w_addr_q, width: 10
  wire :r_addr_d, width: 10
  wire :r_addr_q, width: 10
  wire :lat_wi_act
  wire :lat_ri_act
  wire :lat_ro_act
  wire :reset_act
  wire :reset_w_addr_d, width: 9
  wire :reset_w_addr_q, width: 9
  wire :bht0_func_scan_in
  wire :bht0_func_scan_out
  wire :data_in_reg_scin, width: 2
  wire :data_in_reg_scout, width: 2
  wire :w_act_reg_scin, width: 4
  wire :w_act_reg_scout, width: 4
  wire :r_act_reg_scin
  wire :r_act_reg_scout
  wire :w_addr_reg_scin, width: 10
  wire :w_addr_reg_scout, width: 10
  wire :r_addr_reg_scin, width: 10
  wire :r_addr_reg_scout, width: 10
  wire :data_out_reg_scin, width: 8
  wire :data_out_reg_scout, width: 8
  wire :reset_w_addr_reg_scin, width: 9
  wire :reset_w_addr_reg_scout, width: 9
  wire :perv_2to1_reg_din, width: 7
  wire :perv_2to1_reg_q, width: 7
  wire :perv_1to0_reg_din, width: 7
  wire :perv_1to0_reg_q, width: 7
  wire :ary_w_sel_0_0
  wire :ary_w_sel_1_1
  wire :ary_w_sel_2_2
  wire :ary_w_sel_3_3
  wire :ary_w_sel_4_4
  wire :ary_w_sel_5_5
  wire :ary_w_sel_6_6
  wire :ary_w_sel_7_7
  wire :ary_w_sel_8_8
  wire :ary_w_sel_9_9
  wire :ary_w_sel_10_10
  wire :ary_w_sel_11_11
  wire :ary_w_sel_12_12
  wire :ary_w_sel_13_13
  wire :ary_w_sel_14_14
  wire :ary_w_sel_15_15
  wire :data_out_d_1_0, width: 2
  wire :data_out_d_3_2, width: 2
  wire :data_out_d_5_4, width: 2
  wire :data_out_d_7_6, width: 2

  instance :bht0, Tri512x161r1w1
  port :vdd => [:bht0, :vdd]
  port :vcs => [:bht0, :vcs]
  port :gnd => [:bht0, :gnd]
  port :clk => [:bht0, :clk]
  port :rst => [:bht0, :rst]
  port :ary_r_en => [:bht0, :rd_act]
  port :ary_w_en => [:bht0, :wr_act]
  port :g8t_d_mode => [:bht0, :lcb_d_mode_dc]
  port :g8t_clkoff_b => [:bht0, :lcb_clkoff_dc_b]
  port :g8t_mpw1_b => [:bht0, :lcb_mpw1_dc_b]
  port :g8t_mpw2_b => [:bht0, :lcb_mpw2_dc_b]
  port :g8t_delay_lclkr => [:bht0, :lcb_delay_lclkr_dc]
  port :tc_ac_ccflush_dc => [:bht0, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:bht0, :scan_dis_dc_b]
  port :scan_diag_dc => [:bht0, :scan_diag_dc]
  port :bht0_func_scan_in => [:bht0, :func_scan_in]
  port [:bht0, :func_scan_out] => :bht0_func_scan_out
  port :pc_iu_sg_0 => [:bht0, :lcb_sg_0]
  port :pc_iu_func_sl_thold_0_b => [:bht0, :lcb_sl_thold_0_b]
  port :pc_iu_time_sl_thold_0 => [:bht0, :lcb_time_sl_thold_0]
  port :pc_iu_abst_sl_thold_0 => [:bht0, :lcb_abst_sl_thold_0]
  port :pc_iu_ary_nsl_thold_0 => [:bht0, :lcb_ary_nsl_thold_0]
  port :pc_iu_repr_sl_thold_0 => [:bht0, :lcb_repr_sl_thold_0]
  port :time_scan_in => [:bht0, :time_scan_in]
  port [:bht0, :time_scan_out] => :time_scan_out
  port :abst_scan_in => [:bht0, :abst_scan_in]
  port [:bht0, :abst_scan_out] => :abst_scan_out
  port :repr_scan_in => [:bht0, :repr_scan_in]
  port [:bht0, :repr_scan_out] => :repr_scan_out
  port :pc_iu_abist_di_0 => [:bht0, :abist_di]
  port :pc_iu_abist_g8t_bw_1 => [:bht0, :abist_bw_odd]
  port :pc_iu_abist_g8t_bw_0 => [:bht0, :abist_bw_even]
  port :pc_iu_abist_waddr_0 => [:bht0, :abist_wr_adr]
  port :pc_iu_abist_g8t_wenb => [:bht0, :wr_abst_act]
  port :pc_iu_abist_raddr_0 => [:bht0, :abist_rd0_adr]
  port :pc_iu_abist_g8t1p_renb_0 => [:bht0, :rd0_abst_act]
  port :an_ac_lbist_ary_wrt_thru_dc => [:bht0, :tc_lbist_ary_wrt_thru_dc]
  port :pc_iu_abist_ena_dc => [:bht0, :abist_ena_1]
  port :pc_iu_abist_wl128_comp_ena => [:bht0, :abist_g8t_rd0_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:bht0, :abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:bht0, :obs0_abist_cmp]
  port :pc_iu_bolt_sl_thold_0 => [:bht0, :lcb_bolt_sl_thold_0]
  port :pc_iu_bo_enable_2 => [:bht0, :pc_bo_enable_2]
  port :pc_iu_bo_reset => [:bht0, :pc_bo_reset]
  port :pc_iu_bo_unload => [:bht0, :pc_bo_unload]
  port :pc_iu_bo_repair => [:bht0, :pc_bo_repair]
  port :pc_iu_bo_shdata => [:bht0, :pc_bo_shdata]
  port :pc_iu_bo_select => [:bht0, :pc_bo_select]
  port [:bht0, :bo_pc_failout] => :iu_pc_bo_fail
  port [:bht0, :bo_pc_diagloop] => :iu_pc_bo_diagout
  port :mpw1_b => [:bht0, :tri_lcb_mpw1_dc_b]
  port :mpw2_b => [:bht0, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr => [:bht0, :tri_lcb_delay_lclkr_dc]
  port :clkoff_b => [:bht0, :tri_lcb_clkoff_dc_b]
  port :act_dis => [:bht0, :tri_lcb_act_dis_dc]
  port :ary_w_sel => [:bht0, :bw]
  port :ary_w_addr => [:bht0, :wr_adr]
  port :ary_r_addr => [:bht0, :rd_adr]
  port :ary_w_data => [:bht0, :di]
  port [:bht0, :dout] => :ary_r_data

  instance :data_in_reg, TriRlmregP13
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

  instance :w_act_reg, TriRlmregP14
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

  instance :w_addr_reg, TriRlmregP15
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

  instance :r_addr_reg, TriRlmregP15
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

  instance :data_out_reg, TriRlmregP16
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

  instance :reset_w_addr_reg, TriRlmregP17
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

  instance :perv_2to1_reg, TriPlat18
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat18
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
    reset_act <= pc_iu_init_reset
    reset_w_addr_d <= (reset_w_addr_q + lit(1, width: 9)).resize(9)
    data_out0 <= data_out_q[7..6]
    data_out1 <= data_out_q[5..4]
    data_out2 <= data_out_q[3..2]
    data_out3 <= data_out_q[1..0]
    ary_w_en <= (reset_act | (reduce_or(w_act) & (~((w_addr[8..0] == r_addr[8..0]) & (r_act == lit(1, width: 1))))))
    ary_w_addr <= mux(reset_act, reset_w_addr_q, w_addr[8..0])
    _ary_w_data_1 = cat(
      (data_in ^ lit(2, width: 2)), (data_in ^ lit(2, width: 2)), (data_in ^ lit(2, width: 2)),
      (data_in ^ lit(2, width: 2)), (data_in ^ lit(2, width: 2)), (data_in ^ lit(2, width: 2)),
      (data_in ^ lit(2, width: 2)), (data_in ^ lit(2, width: 2))
    )
    ary_w_data <= mux(reset_act, lit(0, width: 16), _ary_w_data_1)
    ary_r_en <= r_act
    ary_r_addr <= r_addr[8..0]
    _data_out_2 = mux((r_addr_q[9] == lit(0, width: 1)), (ary_r_data[15..8] ^ lit(170, width: 8)), lit(0, width: 8))
    _data_out_3 = mux((r_addr_q[9] == lit(1, width: 1)), (ary_r_data[7..0] ^ lit(170, width: 8)), lit(0, width: 8))
    data_out <= (_data_out_2 | _data_out_3)
    data_in_d <= data_in
    w_act_d <= w_act
    r_act_d <= r_act
    w_addr_d <= w_addr
    r_addr_d <= r_addr
    write_thru <= mux(((w_addr_q == r_addr_q) & (r_act_q == lit(1, width: 1))), w_act_q, lit(0, width: 4))
    lat_wi_act <= reduce_or(w_act)
    lat_ri_act <= r_act
    lat_ro_act <= r_act_q
    _siv_4 = cat(
      data_in_reg_scout, w_act_reg_scout, r_act_reg_scout, w_addr_reg_scout, r_addr_reg_scout,
      data_out_reg_scout, reset_w_addr_reg_scout
    )
    siv <= cat(func_scan_in, _siv_4)
    func_scan_out <= bht0_func_scan_out
    bht0_func_scan_in <= reset_w_addr_reg_scout[0]
    data_in_reg_scin <= cat(func_scan_in, data_in_reg_scout[1])
    w_act_reg_scin <= cat(data_in_reg_scout[0], w_act_reg_scout[3..1])
    r_act_reg_scin <= w_act_reg_scout[0]
    w_addr_reg_scin <= cat(r_act_reg_scout, w_addr_reg_scout[9..1])
    r_addr_reg_scin <= cat(w_addr_reg_scout[0], r_addr_reg_scout[9..1])
    data_out_reg_scin <= cat(r_addr_reg_scout[0], data_out_reg_scout[7..1])
    reset_w_addr_reg_scin <= cat(data_out_reg_scout[0], reset_w_addr_reg_scout[8..1])
    perv_2to1_reg_din <= cat(
      pc_iu_func_sl_thold_2, pc_iu_sg_2, pc_iu_time_sl_thold_2, pc_iu_abst_sl_thold_2,
      pc_iu_ary_nsl_thold_2, pc_iu_repr_sl_thold_2, pc_iu_bolt_sl_thold_2
    )
    pc_iu_bolt_sl_thold_1 <= perv_2to1_reg_q[0]
    pc_iu_repr_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_iu_ary_nsl_thold_1 <= perv_2to1_reg_q[2]
    pc_iu_abst_sl_thold_1 <= perv_2to1_reg_q[3]
    pc_iu_time_sl_thold_1 <= perv_2to1_reg_q[4]
    pc_iu_sg_1 <= perv_2to1_reg_q[5]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[6]
    perv_1to0_reg_din <= cat(
      pc_iu_func_sl_thold_1, pc_iu_sg_1, pc_iu_time_sl_thold_1, pc_iu_abst_sl_thold_1,
      pc_iu_ary_nsl_thold_1, pc_iu_repr_sl_thold_1, pc_iu_bolt_sl_thold_1
    )
    pc_iu_bolt_sl_thold_0 <= perv_1to0_reg_q[0]
    pc_iu_repr_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_iu_ary_nsl_thold_0 <= perv_1to0_reg_q[2]
    pc_iu_abst_sl_thold_0 <= perv_1to0_reg_q[3]
    pc_iu_time_sl_thold_0 <= perv_1to0_reg_q[4]
    pc_iu_sg_0 <= perv_1to0_reg_q[5]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[6]
    ary_w_sel_0_0 <= mux(reset_act, lit(1, width: 1), (w_act[0] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_1_1 <= mux(reset_act, lit(1, width: 1), (w_act[0] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_2_2 <= mux(reset_act, lit(1, width: 1), (w_act[1] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_3_3 <= mux(reset_act, lit(1, width: 1), (w_act[1] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_4_4 <= mux(reset_act, lit(1, width: 1), (w_act[2] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_5_5 <= mux(reset_act, lit(1, width: 1), (w_act[2] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_6_6 <= mux(reset_act, lit(1, width: 1), (w_act[3] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_7_7 <= mux(reset_act, lit(1, width: 1), (w_act[3] & (w_addr[9] == lit(1, width: 1))))
    ary_w_sel_8_8 <= mux(reset_act, lit(1, width: 1), (w_act[0] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_9_9 <= mux(reset_act, lit(1, width: 1), (w_act[0] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_10_10 <= mux(reset_act, lit(1, width: 1), (w_act[1] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_11_11 <= mux(reset_act, lit(1, width: 1), (w_act[1] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_12_12 <= mux(reset_act, lit(1, width: 1), (w_act[2] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_13_13 <= mux(reset_act, lit(1, width: 1), (w_act[2] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_14_14 <= mux(reset_act, lit(1, width: 1), (w_act[3] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel_15_15 <= mux(reset_act, lit(1, width: 1), (w_act[3] & (w_addr[9] == lit(0, width: 1))))
    ary_w_sel <= cat(
      ary_w_sel_15_15, ary_w_sel_14_14, ary_w_sel_13_13, ary_w_sel_12_12, ary_w_sel_11_11,
      ary_w_sel_10_10, ary_w_sel_9_9, ary_w_sel_8_8, ary_w_sel_7_7, ary_w_sel_6_6, ary_w_sel_5_5,
      ary_w_sel_4_4, ary_w_sel_3_3, ary_w_sel_2_2, ary_w_sel_1_1, ary_w_sel_0_0
    )
    data_out_d_1_0 <= mux((write_thru[0] == lit(1, width: 1)), data_in_q, data_out[1..0])
    data_out_d_3_2 <= mux((write_thru[1] == lit(1, width: 1)), data_in_q, data_out[3..2])
    data_out_d_5_4 <= mux((write_thru[2] == lit(1, width: 1)), data_in_q, data_out[5..4])
    data_out_d_7_6 <= mux((write_thru[3] == lit(1, width: 1)), data_in_q, data_out[7..6])
    data_out_d <= cat(data_out_d_7_6, data_out_d_5_4, data_out_d_3_2, data_out_d_1_0)
    sov <= cat(
      data_in_reg_scout, w_act_reg_scout, r_act_reg_scout, w_addr_reg_scout, r_addr_reg_scout,
      data_out_reg_scout, reset_w_addr_reg_scout, bht0_func_scan_out
    )
  end
end

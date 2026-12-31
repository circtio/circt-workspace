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
# // *********************************************************************
# //
# // This is the ENTITY for mmq_perv (pervasive logic)
# //
# // *********************************************************************

# dev/verilog/work/mmq_perv.v:40 (fixed configuration)
class MmqPerv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_perv"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_mm_sg_3, width: 2
  input :pc_mm_func_sl_thold_3, width: 2
  input :pc_mm_func_slp_sl_thold_3, width: 2
  input :pc_mm_gptr_sl_thold_3
  input :pc_mm_fce_3
  input :pc_mm_time_sl_thold_3
  input :pc_mm_repr_sl_thold_3
  input :pc_mm_abst_sl_thold_3
  input :pc_mm_abst_slp_sl_thold_3
  input :pc_mm_cfg_sl_thold_3
  input :pc_mm_cfg_slp_sl_thold_3
  input :pc_mm_func_nsl_thold_3
  input :pc_mm_func_slp_nsl_thold_3
  input :pc_mm_ary_nsl_thold_3
  input :pc_mm_ary_slp_nsl_thold_3
  input :tc_ac_ccflush_dc
  input :tc_scan_diag_dc
  input :tc_ac_scan_dis_dc_b
  output :pc_sg_0, width: 2
  output :pc_sg_1, width: 2
  output :pc_sg_2, width: 2
  output :pc_func_sl_thold_2, width: 2
  output :pc_func_slp_sl_thold_2, width: 2
  output :pc_func_slp_nsl_thold_2
  output :pc_cfg_sl_thold_2
  output :pc_cfg_slp_sl_thold_2
  output :pc_fce_2
  output :pc_time_sl_thold_0
  output :pc_repr_sl_thold_0
  output :pc_abst_sl_thold_0
  output :pc_abst_slp_sl_thold_0
  output :pc_ary_nsl_thold_0
  output :pc_ary_slp_nsl_thold_0
  output :pc_func_sl_thold_0, width: 2
  output :pc_func_sl_thold_0_b, width: 2
  output :pc_func_slp_sl_thold_0, width: 2
  output :pc_func_slp_sl_thold_0_b, width: 2
  output :lcb_clkoff_dc_b
  output :lcb_act_dis_dc
  output :lcb_d_mode_dc
  output :lcb_delay_lclkr_dc, width: 5
  output :lcb_mpw1_dc_b, width: 5
  output :lcb_mpw2_dc_b
  output :g6t_gptr_lcb_clkoff_dc_b
  output :g6t_gptr_lcb_act_dis_dc
  output :g6t_gptr_lcb_d_mode_dc
  output :g6t_gptr_lcb_delay_lclkr_dc, width: 5
  output :g6t_gptr_lcb_mpw1_dc_b, width: 5
  output :g6t_gptr_lcb_mpw2_dc_b
  output :g8t_gptr_lcb_clkoff_dc_b
  output :g8t_gptr_lcb_act_dis_dc
  output :g8t_gptr_lcb_d_mode_dc
  output :g8t_gptr_lcb_delay_lclkr_dc, width: 5
  output :g8t_gptr_lcb_mpw1_dc_b, width: 5
  output :g8t_gptr_lcb_mpw2_dc_b
  input :pc_mm_abist_dcomp_g6t_2r, width: 4
  input :pc_mm_abist_di_0, width: 4
  input :pc_mm_abist_di_g6t_2r, width: 4
  input :pc_mm_abist_ena_dc
  input :pc_mm_abist_g6t_r_wb
  input :pc_mm_abist_g8t1p_renb_0
  input :pc_mm_abist_g8t_bw_0
  input :pc_mm_abist_g8t_bw_1
  input :pc_mm_abist_g8t_dcomp, width: 4
  input :pc_mm_abist_g8t_wenb
  input :pc_mm_abist_raddr_0, width: 10
  input :pc_mm_abist_waddr_0, width: 10
  input :pc_mm_abist_wl128_comp_ena
  output :pc_mm_abist_g8t_wenb_q
  output :pc_mm_abist_g8t1p_renb_0_q
  output :pc_mm_abist_di_0_q, width: 4
  output :pc_mm_abist_g8t_bw_1_q
  output :pc_mm_abist_g8t_bw_0_q
  output :pc_mm_abist_waddr_0_q, width: 10
  output :pc_mm_abist_raddr_0_q, width: 10
  output :pc_mm_abist_wl128_comp_ena_q
  output :pc_mm_abist_g8t_dcomp_q, width: 4
  output :pc_mm_abist_dcomp_g6t_2r_q, width: 4
  output :pc_mm_abist_di_g6t_2r_q, width: 4
  output :pc_mm_abist_g6t_r_wb_q
  input :pc_mm_bolt_sl_thold_3
  input :pc_mm_bo_enable_3
  output :pc_mm_bolt_sl_thold_0
  output :pc_mm_bo_enable_2
  input :gptr_scan_in
  output :gptr_scan_out
  input :time_scan_in
  output :time_scan_in_int
  input :time_scan_out_int
  output :time_scan_out
  input :func_scan_in, width: 10
  output :func_scan_in_int, width: 10
  input :func_scan_out_int, width: 10
  output :func_scan_out, width: 10
  input :repr_scan_in
  output :repr_scan_in_int
  input :repr_scan_out_int
  output :repr_scan_out
  input :abst_scan_in, width: 2
  output :abst_scan_in_int, width: 2
  input :abst_scan_out_int, width: 2
  output :abst_scan_out, width: 2
  input :bcfg_scan_in
  output :bcfg_scan_in_int
  input :bcfg_scan_out_int
  output :bcfg_scan_out
  input :ccfg_scan_in
  output :ccfg_scan_in_int
  input :ccfg_scan_out_int
  output :ccfg_scan_out
  input :dcfg_scan_in
  output :dcfg_scan_in_int
  input :dcfg_scan_out_int
  output :dcfg_scan_out

  wire :tidn
  wire :tiup
  wire :pc_func_sl_thold_2_int, width: 2
  wire :pc_func_slp_sl_thold_2_int, width: 2
  wire :pc_sg_2_int, width: 2
  wire :pc_gptr_sl_thold_2_int
  wire :pc_fce_2_int
  wire :pc_time_sl_thold_2_int
  wire :pc_repr_sl_thold_2_int
  wire :pc_abst_sl_thold_2_int
  wire :pc_abst_slp_sl_thold_2_int
  wire :pc_cfg_sl_thold_2_int
  wire :pc_cfg_slp_sl_thold_2_int
  wire :pc_func_nsl_thold_2_int
  wire :pc_func_slp_nsl_thold_2_int
  wire :pc_ary_nsl_thold_2_int
  wire :pc_ary_slp_nsl_thold_2_int
  wire :pc_mm_bolt_sl_thold_2_int
  wire :pc_func_sl_thold_1_int, width: 2
  wire :pc_func_slp_sl_thold_1_int, width: 2
  wire :pc_sg_1_int, width: 2
  wire :pc_gptr_sl_thold_1_int
  wire :pc_fce_1_int
  wire :pc_time_sl_thold_1_int
  wire :pc_repr_sl_thold_1_int
  wire :pc_abst_sl_thold_1_int
  wire :pc_abst_slp_sl_thold_1_int
  wire :pc_cfg_sl_thold_1_int
  wire :pc_cfg_slp_sl_thold_1_int
  wire :pc_func_nsl_thold_1_int
  wire :pc_func_slp_nsl_thold_1_int
  wire :pc_ary_nsl_thold_1_int
  wire :pc_ary_slp_nsl_thold_1_int
  wire :pc_mm_bolt_sl_thold_1_int
  wire :pc_func_sl_thold_0_int, width: 2
  wire :pc_func_slp_sl_thold_0_int, width: 2
  wire :pc_sg_0_int, width: 2
  wire :pc_gptr_sl_thold_0_int
  wire :pc_fce_0_int
  wire :pc_time_sl_thold_0_int
  wire :pc_repr_sl_thold_0_int
  wire :pc_abst_sl_thold_0_int
  wire :pc_abst_slp_sl_thold_0_int
  wire :pc_cfg_sl_thold_0_int
  wire :pc_cfg_slp_sl_thold_0_int
  wire :pc_func_nsl_thold_0_int
  wire :pc_func_slp_nsl_thold_0_int
  wire :pc_ary_nsl_thold_0_int
  wire :pc_ary_slp_nsl_thold_0_int
  wire :pc_func_sl_thold_0_b_int, width: 2
  wire :pc_func_slp_sl_thold_0_b_int, width: 2
  wire :pc_func_slp_sl_force_int, width: 2
  wire :pc_func_sl_force_int, width: 2
  wire :abst_scan_in_q, width: 2
  wire :abst_scan_out_q, width: 2
  wire :time_scan_in_q
  wire :time_scan_out_q
  wire :repr_scan_in_q
  wire :repr_scan_out_q
  wire :gptr_scan_in_q
  wire :gptr_scan_out_int
  wire :gptr_scan_out_q
  wire :gptr_scan_lcbctrl, width: 2
  wire :bcfg_scan_in_q
  wire :bcfg_scan_out_q
  wire :ccfg_scan_in_q
  wire :ccfg_scan_out_q
  wire :dcfg_scan_in_q
  wire :dcfg_scan_out_q
  wire :func_scan_in_q, width: 10
  wire :func_scan_out_q, width: 10
  wire :slat_force, width: 2
  wire :abst_slat_thold_b
  wire :abst_slat_d2clk
  wire :time_slat_thold_b
  wire :time_slat_d2clk
  wire :repr_slat_thold_b
  wire :repr_slat_d2clk
  wire :gptr_slat_thold_b
  wire :gptr_slat_d2clk
  wire :bcfg_slat_thold_b
  wire :bcfg_slat_d2clk
  wire :ccfg_slat_thold_b
  wire :ccfg_slat_d2clk
  wire :dcfg_slat_thold_b
  wire :dcfg_slat_d2clk
  wire :func_slat_thold_b
  wire :func_slat_d2clk
  wire :pc_abst_sl_thold_0_b
  wire :pc_abst_sl_force
  wire :lcb_delay_lclkr_dc_int, width: 5
  wire :lcb_d_mode_dc_int
  wire :lcb_mpw1_dc_b_int, width: 5
  wire :lcb_mpw2_dc_b_int
  wire :lcb_clkoff_dc_b_int
  wire :abist_siv, width: 42
  wire :abist_sov, width: 42
  wire :unused_dc, width: 9
  wire :perv_abst_stg_q, width: 4
  wire :perv_abst_stg_q_b, width: 4
  wire :perv_time_stg_q, width: 2
  wire :perv_time_stg_q_b, width: 2
  wire :perv_repr_stg_q, width: 2
  wire :perv_repr_stg_q_b, width: 2
  wire :perv_gptr_stg_q, width: 2
  wire :perv_gptr_stg_q_b, width: 2
  wire :perv_bcfg_stg_q, width: 2
  wire :perv_bcfg_stg_q_b, width: 2
  wire :perv_ccfg_stg_q, width: 2
  wire :perv_ccfg_stg_q_b, width: 2
  wire :perv_dcfg_stg_q, width: 2
  wire :perv_dcfg_stg_q_b, width: 2
  wire :perv_func_stg_q, width: 20
  wire :perv_func_stg_q_b, width: 20
  wire :abst_slat_lclk
  wire :time_slat_lclk
  wire :repr_slat_lclk
  wire :gptr_slat_lclk
  wire :bcfg_slat_lclk
  wire :ccfg_slat_lclk
  wire :dcfg_slat_lclk
  wire :func_slat_lclk
  wire :perv_3to2_reg_din, width: 20
  wire :perv_3to2_reg_q, width: 20
  wire :perv_2to1_reg_din, width: 19
  wire :perv_2to1_reg_q, width: 19
  wire :perv_1to0_reg_din, width: 19
  wire :perv_1to0_reg_q, width: 19
  wire :perv_lcbctrl_sg
  wire :perv_lcbctrl_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_act_dis_dc
  wire :perv_lcbctrl_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_scan_out
  wire :perv_g6t_gptr_lcbctrl_sg
  wire :perv_g6t_gptr_lcbctrl_scan_in
  wire :perv_g6t_gptr_lcbctrl_delay_lclkr_dc, width: 5
  wire :perv_g6t_gptr_lcbctrl_act_dis_dc
  wire :perv_g6t_gptr_lcbctrl_mpw1_dc_b, width: 5
  wire :perv_g6t_gptr_lcbctrl_scan_out
  wire :perv_g8t_gptr_lcbctrl_sg
  wire :perv_g8t_gptr_lcbctrl_scan_in
  wire :perv_g8t_gptr_lcbctrl_delay_lclkr_dc, width: 5
  wire :perv_g8t_gptr_lcbctrl_act_dis_dc
  wire :perv_g8t_gptr_lcbctrl_mpw1_dc_b, width: 5
  wire :perv_abst_stg_scan_in, width: 4
  wire :perv_abst_stg_scan_out, width: 4
  wire :perv_time_stg_scan_in, width: 2
  wire :perv_time_stg_scan_out, width: 2
  wire :perv_repr_stg_scan_in, width: 2
  wire :perv_repr_stg_scan_out, width: 2
  wire :perv_gptr_stg_scan_in, width: 2
  wire :perv_gptr_stg_scan_out, width: 2
  wire :perv_bcfg_stg_scan_in, width: 2
  wire :perv_bcfg_stg_scan_out, width: 2
  wire :perv_ccfg_stg_scan_in, width: 2
  wire :perv_ccfg_stg_scan_out, width: 2
  wire :perv_dcfg_stg_scan_in, width: 2
  wire :perv_dcfg_stg_scan_out, width: 2
  wire :perv_func_stg_scan_in, width: 20
  wire :perv_func_stg_scan_out, width: 20
  wire :perv_lcbor_func_sl_0_thold
  wire :perv_lcbor_func_sl_0_sg
  wire :perv_lcbor_func_sl_0_force_t
  wire :perv_lcbor_func_sl_0_thold_b
  wire :perv_lcbor_func_sl_1_thold
  wire :perv_lcbor_func_sl_1_sg
  wire :perv_lcbor_func_sl_1_force_t
  wire :perv_lcbor_func_sl_1_thold_b
  wire :perv_lcbor_func_slp_sl_0_thold
  wire :perv_lcbor_func_slp_sl_0_sg
  wire :perv_lcbor_func_slp_sl_0_force_t
  wire :perv_lcbor_func_slp_sl_0_thold_b
  wire :perv_lcbor_func_slp_sl_1_thold
  wire :perv_lcbor_func_slp_sl_1_sg
  wire :perv_lcbor_func_slp_sl_1_force_t
  wire :perv_lcbor_func_slp_sl_1_thold_b
  wire :perv_lcbor_abst_sl_sg
  wire :abist_reg_sg
  wire :abist_reg_delay_lclkr
  wire :abist_reg_mpw1_b
  wire :abist_reg_din, width: 42
  wire :abist_reg_scout, width: 42
  wire :abist_reg_dout, width: 42
  wire :abst_scan_in_int_0_0
  wire :abst_scan_in_int_1_1
  wire :unused_dc_3_3
  wire :unused_dc_4_4

  instance :perv_3to2_reg, TriPlat83
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  instance :perv_2to1_reg, TriPlat84
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat84
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbctrl, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl, :vdd]
  port :gnd => [:perv_lcbctrl, :gnd]
  port :perv_lcbctrl_sg => [:perv_lcbctrl, :sg]
  port :clk => [:perv_lcbctrl, :clk]
  port :rst => [:perv_lcbctrl, :rst]
  port :gptr_scan_in_q => [:perv_lcbctrl, :scan_in]
  port :tc_scan_diag_dc => [:perv_lcbctrl, :scan_diag_dc]
  port :pc_gptr_sl_thold_0_int => [:perv_lcbctrl, :thold]
  port [:perv_lcbctrl, :clkoff_dc_b] => :lcb_clkoff_dc_b_int
  port [:perv_lcbctrl, :delay_lclkr_dc] => :perv_lcbctrl_delay_lclkr_dc
  port [:perv_lcbctrl, :act_dis_dc] => :perv_lcbctrl_act_dis_dc
  port [:perv_lcbctrl, :d_mode_dc] => :lcb_d_mode_dc_int
  port [:perv_lcbctrl, :mpw1_dc_b] => :perv_lcbctrl_mpw1_dc_b
  port [:perv_lcbctrl, :mpw2_dc_b] => :lcb_mpw2_dc_b_int
  port [:perv_lcbctrl, :scan_out] => :perv_lcbctrl_scan_out

  instance :perv_g6t_gptr_lcbctrl, TriLcbcntlArrayMac
  port :vdd => [:perv_g6t_gptr_lcbctrl, :vdd]
  port :gnd => [:perv_g6t_gptr_lcbctrl, :gnd]
  port :perv_g6t_gptr_lcbctrl_sg => [:perv_g6t_gptr_lcbctrl, :sg]
  port :clk => [:perv_g6t_gptr_lcbctrl, :clk]
  port :rst => [:perv_g6t_gptr_lcbctrl, :rst]
  port :perv_g6t_gptr_lcbctrl_scan_in => [:perv_g6t_gptr_lcbctrl, :scan_in]
  port :tc_scan_diag_dc => [:perv_g6t_gptr_lcbctrl, :scan_diag_dc]
  port :pc_gptr_sl_thold_0_int => [:perv_g6t_gptr_lcbctrl, :thold]
  port [:perv_g6t_gptr_lcbctrl, :clkoff_dc_b] => :g6t_gptr_lcb_clkoff_dc_b
  port [:perv_g6t_gptr_lcbctrl, :delay_lclkr_dc] => :perv_g6t_gptr_lcbctrl_delay_lclkr_dc
  port [:perv_g6t_gptr_lcbctrl, :act_dis_dc] => :perv_g6t_gptr_lcbctrl_act_dis_dc
  port [:perv_g6t_gptr_lcbctrl, :d_mode_dc] => :g6t_gptr_lcb_d_mode_dc
  port [:perv_g6t_gptr_lcbctrl, :mpw1_dc_b] => :perv_g6t_gptr_lcbctrl_mpw1_dc_b
  port [:perv_g6t_gptr_lcbctrl, :mpw2_dc_b] => :g6t_gptr_lcb_mpw2_dc_b
  port [:perv_g6t_gptr_lcbctrl, :scan_out] => :perv_g6t_gptr_lcbctrl_scan_out

  instance :perv_g8t_gptr_lcbctrl, TriLcbcntlArrayMac
  port :vdd => [:perv_g8t_gptr_lcbctrl, :vdd]
  port :gnd => [:perv_g8t_gptr_lcbctrl, :gnd]
  port :perv_g8t_gptr_lcbctrl_sg => [:perv_g8t_gptr_lcbctrl, :sg]
  port :clk => [:perv_g8t_gptr_lcbctrl, :clk]
  port :rst => [:perv_g8t_gptr_lcbctrl, :rst]
  port :perv_g8t_gptr_lcbctrl_scan_in => [:perv_g8t_gptr_lcbctrl, :scan_in]
  port :tc_scan_diag_dc => [:perv_g8t_gptr_lcbctrl, :scan_diag_dc]
  port :pc_gptr_sl_thold_0_int => [:perv_g8t_gptr_lcbctrl, :thold]
  port [:perv_g8t_gptr_lcbctrl, :clkoff_dc_b] => :g8t_gptr_lcb_clkoff_dc_b
  port [:perv_g8t_gptr_lcbctrl, :delay_lclkr_dc] => :perv_g8t_gptr_lcbctrl_delay_lclkr_dc
  port [:perv_g8t_gptr_lcbctrl, :act_dis_dc] => :perv_g8t_gptr_lcbctrl_act_dis_dc
  port [:perv_g8t_gptr_lcbctrl, :d_mode_dc] => :g8t_gptr_lcb_d_mode_dc
  port [:perv_g8t_gptr_lcbctrl, :mpw1_dc_b] => :perv_g8t_gptr_lcbctrl_mpw1_dc_b
  port [:perv_g8t_gptr_lcbctrl, :mpw2_dc_b] => :g8t_gptr_lcb_mpw2_dc_b
  port [:perv_g8t_gptr_lcbctrl, :scan_out] => :gptr_scan_out_int

  instance :perv_abst_stg, TriSlatScan6
  port :vdd => [:perv_abst_stg, :vd]
  port :gnd => [:perv_abst_stg, :gd]
  port :abst_slat_d2clk => [:perv_abst_stg, :dclk]
  port :abst_slat_lclk => [:perv_abst_stg, :lclk]
  port :perv_abst_stg_scan_in => [:perv_abst_stg, :scan_in]
  port [:perv_abst_stg, :scan_out] => :perv_abst_stg_scan_out
  port [:perv_abst_stg, :q] => :perv_abst_stg_q
  port [:perv_abst_stg, :q_b] => :perv_abst_stg_q_b

  instance :perv_time_stg, TriSlatScan
  port :vdd => [:perv_time_stg, :vd]
  port :gnd => [:perv_time_stg, :gd]
  port :time_slat_d2clk => [:perv_time_stg, :dclk]
  port :time_slat_lclk => [:perv_time_stg, :lclk]
  port :perv_time_stg_scan_in => [:perv_time_stg, :scan_in]
  port [:perv_time_stg, :scan_out] => :perv_time_stg_scan_out
  port [:perv_time_stg, :q] => :perv_time_stg_q
  port [:perv_time_stg, :q_b] => :perv_time_stg_q_b

  instance :perv_repr_stg, TriSlatScan
  port :vdd => [:perv_repr_stg, :vd]
  port :gnd => [:perv_repr_stg, :gd]
  port :repr_slat_d2clk => [:perv_repr_stg, :dclk]
  port :repr_slat_lclk => [:perv_repr_stg, :lclk]
  port :perv_repr_stg_scan_in => [:perv_repr_stg, :scan_in]
  port [:perv_repr_stg, :scan_out] => :perv_repr_stg_scan_out
  port [:perv_repr_stg, :q] => :perv_repr_stg_q
  port [:perv_repr_stg, :q_b] => :perv_repr_stg_q_b

  instance :perv_gptr_stg, TriSlatScan
  port :vdd => [:perv_gptr_stg, :vd]
  port :gnd => [:perv_gptr_stg, :gd]
  port :gptr_slat_d2clk => [:perv_gptr_stg, :dclk]
  port :gptr_slat_lclk => [:perv_gptr_stg, :lclk]
  port :perv_gptr_stg_scan_in => [:perv_gptr_stg, :scan_in]
  port [:perv_gptr_stg, :scan_out] => :perv_gptr_stg_scan_out
  port [:perv_gptr_stg, :q] => :perv_gptr_stg_q
  port [:perv_gptr_stg, :q_b] => :perv_gptr_stg_q_b

  instance :perv_bcfg_stg, TriSlatScan
  port :vdd => [:perv_bcfg_stg, :vd]
  port :gnd => [:perv_bcfg_stg, :gd]
  port :bcfg_slat_d2clk => [:perv_bcfg_stg, :dclk]
  port :bcfg_slat_lclk => [:perv_bcfg_stg, :lclk]
  port :perv_bcfg_stg_scan_in => [:perv_bcfg_stg, :scan_in]
  port [:perv_bcfg_stg, :scan_out] => :perv_bcfg_stg_scan_out
  port [:perv_bcfg_stg, :q] => :perv_bcfg_stg_q
  port [:perv_bcfg_stg, :q_b] => :perv_bcfg_stg_q_b

  instance :perv_ccfg_stg, TriSlatScan
  port :vdd => [:perv_ccfg_stg, :vd]
  port :gnd => [:perv_ccfg_stg, :gd]
  port :ccfg_slat_d2clk => [:perv_ccfg_stg, :dclk]
  port :ccfg_slat_lclk => [:perv_ccfg_stg, :lclk]
  port :perv_ccfg_stg_scan_in => [:perv_ccfg_stg, :scan_in]
  port [:perv_ccfg_stg, :scan_out] => :perv_ccfg_stg_scan_out
  port [:perv_ccfg_stg, :q] => :perv_ccfg_stg_q
  port [:perv_ccfg_stg, :q_b] => :perv_ccfg_stg_q_b

  instance :perv_dcfg_stg, TriSlatScan
  port :vdd => [:perv_dcfg_stg, :vd]
  port :gnd => [:perv_dcfg_stg, :gd]
  port :dcfg_slat_d2clk => [:perv_dcfg_stg, :dclk]
  port :dcfg_slat_lclk => [:perv_dcfg_stg, :lclk]
  port :perv_dcfg_stg_scan_in => [:perv_dcfg_stg, :scan_in]
  port [:perv_dcfg_stg, :scan_out] => :perv_dcfg_stg_scan_out
  port [:perv_dcfg_stg, :q] => :perv_dcfg_stg_q
  port [:perv_dcfg_stg, :q_b] => :perv_dcfg_stg_q_b

  instance :perv_func_stg, TriSlatScan85
  port :vdd => [:perv_func_stg, :vd]
  port :gnd => [:perv_func_stg, :gd]
  port :func_slat_d2clk => [:perv_func_stg, :dclk]
  port :func_slat_lclk => [:perv_func_stg, :lclk]
  port :perv_func_stg_scan_in => [:perv_func_stg, :scan_in]
  port [:perv_func_stg, :scan_out] => :perv_func_stg_scan_out
  port [:perv_func_stg, :q] => :perv_func_stg_q
  port [:perv_func_stg, :q_b] => :perv_func_stg_q_b

  instance :perv_lcbor_func_sl_0, TriLcbor
  port :lcb_clkoff_dc_b_int => [:perv_lcbor_func_sl_0, :clkoff_b]
  port :perv_lcbor_func_sl_0_thold => [:perv_lcbor_func_sl_0, :thold]
  port :perv_lcbor_func_sl_0_sg => [:perv_lcbor_func_sl_0, :sg]
  port :tidn => [:perv_lcbor_func_sl_0, :act_dis]
  port [:perv_lcbor_func_sl_0, :force_t] => :perv_lcbor_func_sl_0_force_t
  port [:perv_lcbor_func_sl_0, :thold_b] => :perv_lcbor_func_sl_0_thold_b

  instance :perv_lcbor_func_sl_1, TriLcbor
  port :lcb_clkoff_dc_b_int => [:perv_lcbor_func_sl_1, :clkoff_b]
  port :perv_lcbor_func_sl_1_thold => [:perv_lcbor_func_sl_1, :thold]
  port :perv_lcbor_func_sl_1_sg => [:perv_lcbor_func_sl_1, :sg]
  port :tidn => [:perv_lcbor_func_sl_1, :act_dis]
  port [:perv_lcbor_func_sl_1, :force_t] => :perv_lcbor_func_sl_1_force_t
  port [:perv_lcbor_func_sl_1, :thold_b] => :perv_lcbor_func_sl_1_thold_b

  instance :perv_lcbor_func_slp_sl_0, TriLcbor
  port :lcb_clkoff_dc_b_int => [:perv_lcbor_func_slp_sl_0, :clkoff_b]
  port :perv_lcbor_func_slp_sl_0_thold => [:perv_lcbor_func_slp_sl_0, :thold]
  port :perv_lcbor_func_slp_sl_0_sg => [:perv_lcbor_func_slp_sl_0, :sg]
  port :tidn => [:perv_lcbor_func_slp_sl_0, :act_dis]
  port [:perv_lcbor_func_slp_sl_0, :force_t] => :perv_lcbor_func_slp_sl_0_force_t
  port [:perv_lcbor_func_slp_sl_0, :thold_b] => :perv_lcbor_func_slp_sl_0_thold_b

  instance :perv_lcbor_func_slp_sl_1, TriLcbor
  port :lcb_clkoff_dc_b_int => [:perv_lcbor_func_slp_sl_1, :clkoff_b]
  port :perv_lcbor_func_slp_sl_1_thold => [:perv_lcbor_func_slp_sl_1, :thold]
  port :perv_lcbor_func_slp_sl_1_sg => [:perv_lcbor_func_slp_sl_1, :sg]
  port :tidn => [:perv_lcbor_func_slp_sl_1, :act_dis]
  port [:perv_lcbor_func_slp_sl_1, :force_t] => :perv_lcbor_func_slp_sl_1_force_t
  port [:perv_lcbor_func_slp_sl_1, :thold_b] => :perv_lcbor_func_slp_sl_1_thold_b

  instance :perv_lcbor_abst_sl, TriLcbor
  port :lcb_clkoff_dc_b_int => [:perv_lcbor_abst_sl, :clkoff_b]
  port :pc_abst_sl_thold_0_int => [:perv_lcbor_abst_sl, :thold]
  port :perv_lcbor_abst_sl_sg => [:perv_lcbor_abst_sl, :sg]
  port :tidn => [:perv_lcbor_abst_sl, :act_dis]
  port [:perv_lcbor_abst_sl, :force_t] => :pc_abst_sl_force
  port [:perv_lcbor_abst_sl, :thold_b] => :pc_abst_sl_thold_0_b

  instance :abist_reg, TriRlmregP86
  port :vdd => [:abist_reg, :vd]
  port :gnd => [:abist_reg, :gd]
  port :clk => [:abist_reg, :clk]
  port :rst => [:abist_reg, :rst]
  port :pc_mm_abist_ena_dc => [:abist_reg, :act]
  port :pc_abst_sl_force => [:abist_reg, :force_t]
  port :pc_abst_sl_thold_0_b => [:abist_reg, :thold_b]
  port :lcb_d_mode_dc_int => [:abist_reg, :d_mode]
  port :abist_reg_sg => [:abist_reg, :sg]
  port :abist_reg_delay_lclkr => [:abist_reg, :delay_lclkr]
  port :abist_reg_mpw1_b => [:abist_reg, :mpw1_b]
  port :lcb_mpw2_dc_b_int => [:abist_reg, :mpw2_b]
  port :abist_siv => [:abist_reg, :scin]
  port :abist_reg_din => [:abist_reg, :din]
  port [:abist_reg, :scout] => :abist_reg_scout
  port [:abist_reg, :dout] => :abist_reg_dout

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    pc_time_sl_thold_0 <= pc_time_sl_thold_0_int
    pc_abst_sl_thold_0 <= pc_abst_sl_thold_0_int
    pc_abst_slp_sl_thold_0 <= pc_abst_slp_sl_thold_0_int
    pc_repr_sl_thold_0 <= pc_repr_sl_thold_0_int
    pc_ary_nsl_thold_0 <= pc_ary_nsl_thold_0_int
    pc_ary_slp_nsl_thold_0 <= pc_ary_slp_nsl_thold_0_int
    pc_func_sl_thold_0 <= pc_func_sl_thold_0_int
    pc_func_sl_thold_0_b <= pc_func_sl_thold_0_b_int
    pc_func_slp_sl_thold_0 <= pc_func_slp_sl_thold_0_int
    pc_func_slp_sl_thold_0_b <= pc_func_slp_sl_thold_0_b_int
    pc_sg_0 <= pc_sg_0_int
    pc_sg_1 <= pc_sg_1_int
    pc_sg_2 <= pc_sg_2_int
    pc_func_sl_thold_2 <= pc_func_sl_thold_2_int
    pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2_int
    pc_func_slp_nsl_thold_2 <= pc_func_slp_nsl_thold_2_int
    pc_cfg_sl_thold_2 <= pc_cfg_sl_thold_2_int
    pc_cfg_slp_sl_thold_2 <= pc_cfg_slp_sl_thold_2_int
    pc_fce_2 <= pc_fce_2_int
    lcb_clkoff_dc_b <= lcb_clkoff_dc_b_int
    lcb_d_mode_dc <= lcb_d_mode_dc_int
    lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc_int
    lcb_mpw1_dc_b <= lcb_mpw1_dc_b_int
    lcb_mpw2_dc_b <= lcb_mpw2_dc_b_int
    lcb_act_dis_dc <= lit(0, width: 1)
    g8t_gptr_lcb_act_dis_dc <= lit(0, width: 1)
    g6t_gptr_lcb_act_dis_dc <= lit(0, width: 1)
    time_scan_in_int <= time_scan_in_q
    repr_scan_in_int <= repr_scan_in_q
    func_scan_in_int <= func_scan_in_q
    bcfg_scan_in_int <= bcfg_scan_in_q
    ccfg_scan_in_int <= ccfg_scan_in_q
    dcfg_scan_in_int <= dcfg_scan_in_q
    time_scan_out <= (time_scan_out_q & tc_ac_scan_dis_dc_b)
    gptr_scan_out <= (gptr_scan_out_q & tc_ac_scan_dis_dc_b)
    repr_scan_out <= (repr_scan_out_q & tc_ac_scan_dis_dc_b)
    func_scan_out <= (func_scan_out_q & tc_ac_scan_dis_dc_b.replicate(10))
    abst_scan_out <= (abst_scan_out_q & tc_ac_scan_dis_dc_b.replicate(2))
    bcfg_scan_out <= (bcfg_scan_out_q & tc_ac_scan_dis_dc_b)
    ccfg_scan_out <= (ccfg_scan_out_q & tc_ac_scan_dis_dc_b)
    dcfg_scan_out <= (dcfg_scan_out_q & tc_ac_scan_dis_dc_b)
    slat_force <= pc_sg_0_int
    abst_slat_thold_b <= (~pc_abst_sl_thold_0_int)
    time_slat_thold_b <= (~pc_time_sl_thold_0_int)
    repr_slat_thold_b <= (~pc_repr_sl_thold_0_int)
    gptr_slat_thold_b <= (~pc_gptr_sl_thold_0_int)
    bcfg_slat_thold_b <= (~pc_cfg_sl_thold_0_int)
    ccfg_slat_thold_b <= (~pc_cfg_sl_thold_0_int)
    dcfg_slat_thold_b <= (~pc_cfg_sl_thold_0_int)
    func_slat_thold_b <= (~pc_func_sl_thold_0_int[1])
    abst_slat_lclk <= lit(0, width: 1)
    abst_slat_d2clk <= lit(0, width: 1)
    time_slat_lclk <= lit(0, width: 1)
    time_slat_d2clk <= lit(0, width: 1)
    repr_slat_lclk <= lit(0, width: 1)
    repr_slat_d2clk <= lit(0, width: 1)
    gptr_slat_lclk <= lit(0, width: 1)
    gptr_slat_d2clk <= lit(0, width: 1)
    bcfg_slat_lclk <= lit(0, width: 1)
    bcfg_slat_d2clk <= lit(0, width: 1)
    ccfg_slat_lclk <= lit(0, width: 1)
    ccfg_slat_d2clk <= lit(0, width: 1)
    dcfg_slat_lclk <= lit(0, width: 1)
    dcfg_slat_d2clk <= lit(0, width: 1)
    func_slat_lclk <= lit(0, width: 1)
    func_slat_d2clk <= lit(0, width: 1)
    abist_siv <= cat(abist_sov[40..0], abst_scan_in_q[1])
    perv_3to2_reg_din <= cat(
      pc_mm_sg_3, pc_mm_func_slp_sl_thold_3, pc_mm_func_sl_thold_3, pc_mm_gptr_sl_thold_3,
      pc_mm_fce_3, pc_mm_time_sl_thold_3, pc_mm_repr_sl_thold_3, pc_mm_abst_sl_thold_3,
      pc_mm_abst_slp_sl_thold_3, pc_mm_cfg_sl_thold_3, pc_mm_cfg_slp_sl_thold_3,
      pc_mm_func_nsl_thold_3, pc_mm_func_slp_nsl_thold_3, pc_mm_ary_nsl_thold_3,
      pc_mm_ary_slp_nsl_thold_3, pc_mm_bolt_sl_thold_3, pc_mm_bo_enable_3
    )
    pc_mm_bo_enable_2 <= perv_3to2_reg_q[0]
    pc_mm_bolt_sl_thold_2_int <= perv_3to2_reg_q[1]
    pc_ary_slp_nsl_thold_2_int <= perv_3to2_reg_q[2]
    pc_ary_nsl_thold_2_int <= perv_3to2_reg_q[3]
    pc_func_slp_nsl_thold_2_int <= perv_3to2_reg_q[4]
    pc_func_nsl_thold_2_int <= perv_3to2_reg_q[5]
    pc_cfg_slp_sl_thold_2_int <= perv_3to2_reg_q[6]
    pc_cfg_sl_thold_2_int <= perv_3to2_reg_q[7]
    pc_abst_slp_sl_thold_2_int <= perv_3to2_reg_q[8]
    pc_abst_sl_thold_2_int <= perv_3to2_reg_q[9]
    pc_repr_sl_thold_2_int <= perv_3to2_reg_q[10]
    pc_time_sl_thold_2_int <= perv_3to2_reg_q[11]
    pc_fce_2_int <= perv_3to2_reg_q[12]
    pc_gptr_sl_thold_2_int <= perv_3to2_reg_q[13]
    pc_func_sl_thold_2_int <= perv_3to2_reg_q[15..14]
    pc_func_slp_sl_thold_2_int <= perv_3to2_reg_q[17..16]
    pc_sg_2_int <= perv_3to2_reg_q[19..18]
    perv_2to1_reg_din <= cat(
      pc_sg_2_int, pc_func_slp_sl_thold_2_int, pc_func_sl_thold_2_int, pc_gptr_sl_thold_2_int,
      pc_fce_2_int, pc_time_sl_thold_2_int, pc_repr_sl_thold_2_int, pc_abst_sl_thold_2_int,
      pc_abst_slp_sl_thold_2_int, pc_cfg_sl_thold_2_int, pc_cfg_slp_sl_thold_2_int,
      pc_func_nsl_thold_2_int, pc_func_slp_nsl_thold_2_int, pc_ary_nsl_thold_2_int,
      pc_ary_slp_nsl_thold_2_int, pc_mm_bolt_sl_thold_2_int
    )
    pc_mm_bolt_sl_thold_1_int <= perv_2to1_reg_q[0]
    pc_ary_slp_nsl_thold_1_int <= perv_2to1_reg_q[1]
    pc_ary_nsl_thold_1_int <= perv_2to1_reg_q[2]
    pc_func_slp_nsl_thold_1_int <= perv_2to1_reg_q[3]
    pc_func_nsl_thold_1_int <= perv_2to1_reg_q[4]
    pc_cfg_slp_sl_thold_1_int <= perv_2to1_reg_q[5]
    pc_cfg_sl_thold_1_int <= perv_2to1_reg_q[6]
    pc_abst_slp_sl_thold_1_int <= perv_2to1_reg_q[7]
    pc_abst_sl_thold_1_int <= perv_2to1_reg_q[8]
    pc_repr_sl_thold_1_int <= perv_2to1_reg_q[9]
    pc_time_sl_thold_1_int <= perv_2to1_reg_q[10]
    pc_fce_1_int <= perv_2to1_reg_q[11]
    pc_gptr_sl_thold_1_int <= perv_2to1_reg_q[12]
    pc_func_sl_thold_1_int <= perv_2to1_reg_q[14..13]
    pc_func_slp_sl_thold_1_int <= perv_2to1_reg_q[16..15]
    pc_sg_1_int <= perv_2to1_reg_q[18..17]
    perv_1to0_reg_din <= cat(
      pc_sg_1_int, pc_func_slp_sl_thold_1_int, pc_func_sl_thold_1_int, pc_gptr_sl_thold_1_int,
      pc_fce_1_int, pc_time_sl_thold_1_int, pc_repr_sl_thold_1_int, pc_abst_sl_thold_1_int,
      pc_abst_slp_sl_thold_1_int, pc_cfg_sl_thold_1_int, pc_cfg_slp_sl_thold_1_int,
      pc_func_nsl_thold_1_int, pc_func_slp_nsl_thold_1_int, pc_ary_nsl_thold_1_int,
      pc_ary_slp_nsl_thold_1_int, pc_mm_bolt_sl_thold_1_int
    )
    pc_mm_bolt_sl_thold_0 <= perv_1to0_reg_q[0]
    pc_ary_slp_nsl_thold_0_int <= perv_1to0_reg_q[1]
    pc_ary_nsl_thold_0_int <= perv_1to0_reg_q[2]
    pc_func_slp_nsl_thold_0_int <= perv_1to0_reg_q[3]
    pc_func_nsl_thold_0_int <= perv_1to0_reg_q[4]
    pc_cfg_slp_sl_thold_0_int <= perv_1to0_reg_q[5]
    pc_cfg_sl_thold_0_int <= perv_1to0_reg_q[6]
    pc_abst_slp_sl_thold_0_int <= perv_1to0_reg_q[7]
    pc_abst_sl_thold_0_int <= perv_1to0_reg_q[8]
    pc_repr_sl_thold_0_int <= perv_1to0_reg_q[9]
    pc_time_sl_thold_0_int <= perv_1to0_reg_q[10]
    pc_fce_0_int <= perv_1to0_reg_q[11]
    pc_gptr_sl_thold_0_int <= perv_1to0_reg_q[12]
    pc_func_sl_thold_0_int <= perv_1to0_reg_q[14..13]
    pc_func_slp_sl_thold_0_int <= perv_1to0_reg_q[16..15]
    pc_sg_0_int <= perv_1to0_reg_q[18..17]
    perv_lcbctrl_sg <= pc_sg_0_int[1]
    lcb_delay_lclkr_dc_int <= perv_lcbctrl_delay_lclkr_dc
    lcb_mpw1_dc_b_int <= perv_lcbctrl_mpw1_dc_b
    perv_g6t_gptr_lcbctrl_sg <= pc_sg_0_int[0]
    perv_g6t_gptr_lcbctrl_scan_in <= perv_lcbctrl_scan_out
    g6t_gptr_lcb_delay_lclkr_dc <= perv_g6t_gptr_lcbctrl_delay_lclkr_dc
    g6t_gptr_lcb_mpw1_dc_b <= perv_g6t_gptr_lcbctrl_mpw1_dc_b
    perv_g8t_gptr_lcbctrl_sg <= pc_sg_0_int[0]
    perv_g8t_gptr_lcbctrl_scan_in <= perv_g6t_gptr_lcbctrl_scan_out
    g8t_gptr_lcb_delay_lclkr_dc <= perv_g8t_gptr_lcbctrl_delay_lclkr_dc
    g8t_gptr_lcb_mpw1_dc_b <= perv_g8t_gptr_lcbctrl_mpw1_dc_b
    perv_abst_stg_scan_in <= cat(abst_scan_out_int, abst_scan_in)
    abst_scan_in_q <= perv_abst_stg_scan_out[1..0]
    abst_scan_out_q <= perv_abst_stg_scan_out[3..2]
    perv_time_stg_scan_in <= cat(time_scan_in, time_scan_out_int)
    time_scan_out_q <= perv_time_stg_scan_out[0]
    time_scan_in_q <= perv_time_stg_scan_out[1]
    perv_repr_stg_scan_in <= cat(repr_scan_in, repr_scan_out_int)
    repr_scan_out_q <= perv_repr_stg_scan_out[0]
    repr_scan_in_q <= perv_repr_stg_scan_out[1]
    perv_gptr_stg_scan_in <= cat(gptr_scan_in, gptr_scan_out_int)
    gptr_scan_out_q <= perv_gptr_stg_scan_out[0]
    gptr_scan_in_q <= perv_gptr_stg_scan_out[1]
    perv_bcfg_stg_scan_in <= cat(bcfg_scan_in, bcfg_scan_out_int)
    bcfg_scan_out_q <= perv_bcfg_stg_scan_out[0]
    bcfg_scan_in_q <= perv_bcfg_stg_scan_out[1]
    perv_ccfg_stg_scan_in <= cat(ccfg_scan_in, ccfg_scan_out_int)
    ccfg_scan_out_q <= perv_ccfg_stg_scan_out[0]
    ccfg_scan_in_q <= perv_ccfg_stg_scan_out[1]
    perv_dcfg_stg_scan_in <= cat(dcfg_scan_in, dcfg_scan_out_int)
    dcfg_scan_out_q <= perv_dcfg_stg_scan_out[0]
    dcfg_scan_in_q <= perv_dcfg_stg_scan_out[1]
    perv_func_stg_scan_in <= cat(func_scan_out_int, func_scan_in)
    func_scan_in_q <= perv_func_stg_scan_out[9..0]
    func_scan_out_q <= perv_func_stg_scan_out[19..10]
    perv_lcbor_func_sl_0_thold <= pc_func_sl_thold_0_int[1]
    perv_lcbor_func_sl_0_sg <= pc_sg_0_int[1]
    perv_lcbor_func_sl_1_thold <= pc_func_sl_thold_0_int[0]
    perv_lcbor_func_sl_1_sg <= pc_sg_0_int[0]
    perv_lcbor_func_slp_sl_0_thold <= pc_func_slp_sl_thold_0_int[1]
    perv_lcbor_func_slp_sl_0_sg <= pc_sg_0_int[1]
    perv_lcbor_func_slp_sl_1_thold <= pc_func_slp_sl_thold_0_int[0]
    perv_lcbor_func_slp_sl_1_sg <= pc_sg_0_int[0]
    perv_lcbor_abst_sl_sg <= pc_sg_0_int[0]
    abist_reg_sg <= pc_sg_0_int[0]
    abist_reg_delay_lclkr <= lcb_delay_lclkr_dc_int[4]
    abist_reg_mpw1_b <= lcb_mpw1_dc_b_int[4]
    abist_reg_din <= cat(
      pc_mm_abist_g8t_wenb, pc_mm_abist_g8t1p_renb_0, pc_mm_abist_di_0, pc_mm_abist_g8t_bw_1,
      pc_mm_abist_g8t_bw_0, pc_mm_abist_waddr_0, pc_mm_abist_raddr_0, pc_mm_abist_wl128_comp_ena,
      pc_mm_abist_g8t_dcomp, pc_mm_abist_dcomp_g6t_2r, pc_mm_abist_di_g6t_2r, pc_mm_abist_g6t_r_wb
    )
    abist_sov <= abist_reg_scout
    pc_mm_abist_g6t_r_wb_q <= abist_reg_dout[0]
    pc_mm_abist_di_g6t_2r_q <= abist_reg_dout[4..1]
    pc_mm_abist_dcomp_g6t_2r_q <= abist_reg_dout[8..5]
    pc_mm_abist_g8t_dcomp_q <= abist_reg_dout[12..9]
    pc_mm_abist_wl128_comp_ena_q <= abist_reg_dout[13]
    pc_mm_abist_raddr_0_q <= abist_reg_dout[23..14]
    pc_mm_abist_waddr_0_q <= abist_reg_dout[33..24]
    pc_mm_abist_g8t_bw_0_q <= abist_reg_dout[34]
    pc_mm_abist_g8t_bw_1_q <= abist_reg_dout[35]
    pc_mm_abist_di_0_q <= abist_reg_dout[39..36]
    pc_mm_abist_g8t1p_renb_0_q <= abist_reg_dout[40]
    pc_mm_abist_g8t_wenb_q <= abist_reg_dout[41]
    abst_scan_in_int_0_0 <= abst_scan_in_q[0]
    abst_scan_in_int_1_1 <= abist_sov[41]
    abst_scan_in_int <= cat(abst_scan_in_int_1_1, abst_scan_in_int_0_0)
    unused_dc_3_3 <= reduce_or(pc_func_slp_sl_force_int)
    unused_dc_4_4 <= reduce_or(pc_func_sl_force_int)
    unused_dc <= cat(
      pc_fce_0_int, pc_cfg_slp_sl_thold_0_int, pc_func_nsl_thold_0_int, pc_func_slp_nsl_thold_0_int,
      unused_dc_4_4, unused_dc_3_3, perv_lcbctrl_act_dis_dc, perv_g6t_gptr_lcbctrl_act_dis_dc,
      perv_g8t_gptr_lcbctrl_act_dis_dc
    )
    gptr_scan_lcbctrl <= cat(perv_lcbctrl_scan_out, perv_g6t_gptr_lcbctrl_scan_out)
    pc_func_sl_force_int <= cat(perv_lcbor_func_sl_0_force_t, perv_lcbor_func_sl_1_force_t)
    pc_func_sl_thold_0_b_int <= cat(perv_lcbor_func_sl_0_thold_b, perv_lcbor_func_sl_1_thold_b)
    pc_func_slp_sl_force_int <= cat(perv_lcbor_func_slp_sl_0_force_t, perv_lcbor_func_slp_sl_1_force_t)
    pc_func_slp_sl_thold_0_b_int <= cat(perv_lcbor_func_slp_sl_0_thold_b, perv_lcbor_func_slp_sl_1_thold_b)
  end
end

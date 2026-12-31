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
# //  Description: Pervasive Repower Logic

# dev/verilog/work/c_perv_rp.v:34 (fixed configuration)
class CPervRp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c_perv_rp"
  end

  input :clk
  input :rst
  input :an_ac_ccflush_dc
  input :rtim_sl_thold_8
  input :func_sl_thold_8
  input :func_nsl_thold_8
  input :ary_nsl_thold_8
  input :sg_8
  input :fce_8
  output :rtim_sl_thold_7
  output :func_sl_thold_7
  output :func_nsl_thold_7
  output :ary_nsl_thold_7
  output :sg_7
  output :fce_7
  input :pc_rp_ccflush_out_dc
  input :pc_rp_gptr_sl_thold_4
  input :pc_rp_time_sl_thold_4
  input :pc_rp_repr_sl_thold_4
  input :pc_rp_abst_sl_thold_4
  input :pc_rp_abst_slp_sl_thold_4
  input :pc_rp_regf_sl_thold_4
  input :pc_rp_regf_slp_sl_thold_4
  input :pc_rp_func_sl_thold_4
  input :pc_rp_func_slp_sl_thold_4
  input :pc_rp_cfg_sl_thold_4
  input :pc_rp_cfg_slp_sl_thold_4
  input :pc_rp_func_nsl_thold_4
  input :pc_rp_func_slp_nsl_thold_4
  input :pc_rp_ary_nsl_thold_4
  input :pc_rp_ary_slp_nsl_thold_4
  input :pc_rp_rtim_sl_thold_4
  input :pc_rp_sg_4
  input :pc_rp_fce_4
  output :rp_iu_ccflush_dc
  output :rp_iu_gptr_sl_thold_3
  output :rp_iu_time_sl_thold_3
  output :rp_iu_repr_sl_thold_3
  output :rp_iu_abst_sl_thold_3
  output :rp_iu_abst_slp_sl_thold_3
  output :rp_iu_regf_slp_sl_thold_3
  output :rp_iu_func_sl_thold_3
  output :rp_iu_func_slp_sl_thold_3
  output :rp_iu_cfg_sl_thold_3
  output :rp_iu_cfg_slp_sl_thold_3
  output :rp_iu_func_nsl_thold_3
  output :rp_iu_func_slp_nsl_thold_3
  output :rp_iu_ary_nsl_thold_3
  output :rp_iu_ary_slp_nsl_thold_3
  output :rp_iu_sg_3
  output :rp_iu_fce_3
  output :rp_rv_ccflush_dc
  output :rp_rv_gptr_sl_thold_3
  output :rp_rv_time_sl_thold_3
  output :rp_rv_repr_sl_thold_3
  output :rp_rv_abst_sl_thold_3
  output :rp_rv_abst_slp_sl_thold_3
  output :rp_rv_func_sl_thold_3
  output :rp_rv_func_slp_sl_thold_3
  output :rp_rv_cfg_sl_thold_3
  output :rp_rv_cfg_slp_sl_thold_3
  output :rp_rv_func_nsl_thold_3
  output :rp_rv_func_slp_nsl_thold_3
  output :rp_rv_ary_nsl_thold_3
  output :rp_rv_ary_slp_nsl_thold_3
  output :rp_rv_sg_3
  output :rp_rv_fce_3
  output :rp_xu_ccflush_dc
  output :rp_xu_gptr_sl_thold_3
  output :rp_xu_time_sl_thold_3
  output :rp_xu_repr_sl_thold_3
  output :rp_xu_abst_sl_thold_3
  output :rp_xu_abst_slp_sl_thold_3
  output :rp_xu_regf_slp_sl_thold_3
  output :rp_xu_func_sl_thold_3
  output :rp_xu_func_slp_sl_thold_3
  output :rp_xu_cfg_sl_thold_3
  output :rp_xu_cfg_slp_sl_thold_3
  output :rp_xu_func_nsl_thold_3
  output :rp_xu_func_slp_nsl_thold_3
  output :rp_xu_ary_nsl_thold_3
  output :rp_xu_ary_slp_nsl_thold_3
  output :rp_xu_sg_3
  output :rp_xu_fce_3
  output :rp_lq_ccflush_dc
  output :rp_lq_gptr_sl_thold_3
  output :rp_lq_time_sl_thold_3
  output :rp_lq_repr_sl_thold_3
  output :rp_lq_abst_sl_thold_3
  output :rp_lq_abst_slp_sl_thold_3
  output :rp_lq_regf_slp_sl_thold_3
  output :rp_lq_func_sl_thold_3
  output :rp_lq_func_slp_sl_thold_3
  output :rp_lq_cfg_sl_thold_3
  output :rp_lq_cfg_slp_sl_thold_3
  output :rp_lq_func_nsl_thold_3
  output :rp_lq_func_slp_nsl_thold_3
  output :rp_lq_ary_nsl_thold_3
  output :rp_lq_ary_slp_nsl_thold_3
  output :rp_lq_sg_3
  output :rp_lq_fce_3
  output :rp_mm_ccflush_dc
  output :rp_mm_gptr_sl_thold_3
  output :rp_mm_time_sl_thold_3
  output :rp_mm_repr_sl_thold_3
  output :rp_mm_abst_sl_thold_3
  output :rp_mm_abst_slp_sl_thold_3
  output :rp_mm_func_sl_thold_3
  output :rp_mm_func_slp_sl_thold_3
  output :rp_mm_cfg_sl_thold_3
  output :rp_mm_cfg_slp_sl_thold_3
  output :rp_mm_func_nsl_thold_3
  output :rp_mm_func_slp_nsl_thold_3
  output :rp_mm_ary_nsl_thold_3
  output :rp_mm_ary_slp_nsl_thold_3
  output :rp_mm_sg_3
  output :rp_mm_fce_3
  input :pc_bcfg_scan_in
  output :pc_bcfg_scan_in_q
  input :pc_dcfg_scan_in
  output :pc_dcfg_scan_in_q
  input :pc_bcfg_scan_out
  output :pc_bcfg_scan_out_q
  input :pc_ccfg_scan_out
  output :pc_ccfg_scan_out_q
  input :pc_dcfg_scan_out
  output :pc_dcfg_scan_out_q
  input :pc_func_scan_in, width: 2
  output :pc_func_scan_in_q, width: 2
  input :pc_func_scan_out, width: 2
  output :pc_func_scan_out_q, width: 2
  input :fu_abst_scan_in
  output :fu_abst_scan_in_q
  input :fu_abst_scan_out
  output :fu_abst_scan_out_q
  input :fu_ccfg_scan_out
  output :fu_ccfg_scan_out_q
  input :fu_bcfg_scan_out
  output :fu_bcfg_scan_out_q
  input :fu_dcfg_scan_out
  output :fu_dcfg_scan_out_q
  input :fu_func_scan_in, width: 4
  output :fu_func_scan_in_q, width: 4
  input :fu_func_scan_out, width: 4
  output :fu_func_scan_out_q, width: 4
  input :an_ac_scom_dch
  input :an_ac_scom_cch
  input :an_ac_checkstop
  input :an_ac_debug_stop
  input :an_ac_pm_thread_stop
  input :an_ac_pm_fetch_halt
  output :rp_pc_scom_dch_q
  output :rp_pc_scom_cch_q
  output :rp_pc_checkstop_q
  output :rp_pc_debug_stop_q
  output :rp_pc_pm_thread_stop_q
  output :rp_pc_pm_fetch_halt_q
  input :pc_rp_scom_dch
  input :pc_rp_scom_cch
  input :pc_rp_special_attn
  input :pc_rp_checkstop, width: 3
  input :pc_rp_local_checkstop, width: 3
  input :pc_rp_recov_err, width: 3
  input :pc_rp_trace_error
  input :pc_rp_pm_thread_running
  input :pc_rp_power_managed
  input :pc_rp_rvwinkle_mode
  input :pc_rp_livelock_active
  output :ac_an_scom_dch_q
  output :ac_an_scom_cch_q
  output :ac_an_special_attn_q
  output :ac_an_checkstop_q, width: 3
  output :ac_an_local_checkstop_q, width: 3
  output :ac_an_recov_err_q, width: 3
  output :ac_an_trace_error_q
  output :ac_an_pm_thread_running_q
  output :ac_an_power_managed_q
  output :ac_an_rvwinkle_mode_q
  output :ac_an_livelock_active_q
  input :scan_diag_dc
  input :scan_dis_dc_b
  input :func_scan_in
  input :gptr_scan_in
  output :func_scan_out
  output :gptr_scan_out

  wire :vdd
  wire :gnd
  wire :func_siv, width: 23
  wire :func_sov, width: 23
  wire :slat_force
  wire :func_slat_thold_b
  wire :func_slat_d2clk
  wire :abst_slat_thold_b
  wire :abst_slat_d2clk
  wire :cfg_slat_thold_b
  wire :cfg_slat_d2clk
  wire :sg_3_int
  wire :func_sl_thold_3_int
  wire :func_slp_sl_thold_3_int
  wire :abst_sl_thold_3_int
  wire :gptr_sl_thold_3_int
  wire :cfg_sl_thold_3_int
  wire :sg_2
  wire :func_sl_thold_2
  wire :func_slp_sl_thold_2
  wire :abst_sl_thold_2
  wire :gptr_sl_thold_2
  wire :cfg_sl_thold_2
  wire :sg_1
  wire :func_sl_thold_1
  wire :func_slp_sl_thold_1
  wire :gptr_sl_thold_1
  wire :abst_sl_thold_1
  wire :cfg_sl_thold_1
  wire :sg_0
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :force_func
  wire :func_slp_sl_thold_0
  wire :func_slp_sl_thold_0_b
  wire :force_func_slp
  wire :gptr_sl_thold_0
  wire :abst_sl_thold_0
  wire :abst_sl_thold_0_b
  wire :force_abst
  wire :cfg_sl_thold_0
  wire :clkoff_b
  wire :act_dis
  wire :d_mode
  wire :delay_lclkr, width: 5
  wire :mpw1_b, width: 5
  wire :mpw2_b
  wire :unused
  wire :func_slat_lclk
  wire :abst_slat_lclk
  wire :cfg_slat_lclk
  wire :perv_4to3_reg_din, width: 6
  wire :perv_4to3_reg_q, width: 6
  wire :perv_3to2_reg_din, width: 6
  wire :perv_3to2_reg_q, width: 6
  wire :perv_2to1_reg_din, width: 6
  wire :perv_2to1_reg_q, width: 6
  wire :perv_1to0_reg_din, width: 6
  wire :perv_1to0_reg_q, width: 6
  wire :perv_lcbcntl_delay_lclkr_dc, width: 5
  wire :perv_lcbcntl_mpw1_dc_b, width: 5
  wire :pcq_lvl8to7_din, width: 6
  wire :pcq_lvl8to7_q, width: 6
  wire :iu_clkstg_4to3_din, width: 16
  wire :iu_clkstg_4to3_q, width: 16
  wire :rv_clkstg_4to3_din, width: 15
  wire :rv_clkstg_4to3_q, width: 15
  wire :xu_clkstg_4to3_din, width: 16
  wire :xu_clkstg_4to3_q, width: 16
  wire :lq_clkstg_4to3_din, width: 16
  wire :lq_clkstg_4to3_q, width: 16
  wire :mm_clkstg_4to3_din, width: 15
  wire :mm_clkstg_4to3_q, width: 15
  wire :fu_abst_stg_scan_in, width: 2
  wire :fu_abst_stg_scan_out, width: 2
  wire :pc_func_stg_scan_in, width: 4
  wire :pc_func_stg_scan_out, width: 4
  wire :fu_func_stg_scan_in, width: 8
  wire :fu_func_stg_scan_out, width: 8
  wire :pc_cfg_stg_scan_in, width: 5
  wire :pc_cfg_stg_scan_out, width: 5
  wire :fu_cfg_stg_scan_in, width: 3
  wire :fu_cfg_stg_scan_out, width: 3
  wire :func2_t0_rp_act
  wire :func2_t0_rp_d_mode
  wire :func2_t0_rp_delay_lclkr
  wire :func2_t0_rp_mpw1_b
  wire :func2_t0_rp_din, width: 23
  wire :func2_t0_rp_scout, width: 23
  wire :func2_t0_rp_dout, width: 23

  instance :perv_4to3_reg, TriPlat4
  port :vdd => [:perv_4to3_reg, :vd]
  port :gnd => [:perv_4to3_reg, :gd]
  port :clk => [:perv_4to3_reg, :clk]
  port :rst => [:perv_4to3_reg, :rst]
  port :pc_rp_ccflush_out_dc => [:perv_4to3_reg, :flush]
  port :perv_4to3_reg_din => [:perv_4to3_reg, :din]
  port [:perv_4to3_reg, :q] => :perv_4to3_reg_q

  instance :perv_3to2_reg, TriPlat4
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :pc_rp_ccflush_out_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  instance :perv_2to1_reg, TriPlat4
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :pc_rp_ccflush_out_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat4
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :pc_rp_ccflush_out_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbcntl, TriLcbcntlMac
  port :vdd => [:perv_lcbcntl, :vdd]
  port :gnd => [:perv_lcbcntl, :gnd]
  port :sg_0 => [:perv_lcbcntl, :sg]
  port :clk => [:perv_lcbcntl, :clk]
  port :rst => [:perv_lcbcntl, :rst]
  port :gptr_scan_in => [:perv_lcbcntl, :scan_in]
  port :scan_diag_dc => [:perv_lcbcntl, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbcntl, :thold]
  port [:perv_lcbcntl, :clkoff_dc_b] => :clkoff_b
  port [:perv_lcbcntl, :delay_lclkr_dc] => :perv_lcbcntl_delay_lclkr_dc
  port [:perv_lcbcntl, :act_dis_dc] => :act_dis
  port [:perv_lcbcntl, :d_mode_dc] => :d_mode
  port [:perv_lcbcntl, :mpw1_dc_b] => :perv_lcbcntl_mpw1_dc_b
  port [:perv_lcbcntl, :mpw2_dc_b] => :mpw2_b
  port [:perv_lcbcntl, :scan_out] => :gptr_scan_out

  instance :abst_lcbor, TriLcbor
  port :clkoff_b => [:abst_lcbor, :clkoff_b]
  port :abst_sl_thold_0 => [:abst_lcbor, :thold]
  port :sg_0 => [:abst_lcbor, :sg]
  port :act_dis => [:abst_lcbor, :act_dis]
  port [:abst_lcbor, :force_t] => :force_abst
  port [:abst_lcbor, :thold_b] => :abst_sl_thold_0_b

  instance :func_lcbor, TriLcbor
  port :clkoff_b => [:func_lcbor, :clkoff_b]
  port :func_sl_thold_0 => [:func_lcbor, :thold]
  port :sg_0 => [:func_lcbor, :sg]
  port :act_dis => [:func_lcbor, :act_dis]
  port [:func_lcbor, :force_t] => :force_func
  port [:func_lcbor, :thold_b] => :func_sl_thold_0_b

  instance :func_slp_lcbor, TriLcbor
  port :clkoff_b => [:func_slp_lcbor, :clkoff_b]
  port :func_slp_sl_thold_0 => [:func_slp_lcbor, :thold]
  port :sg_0 => [:func_slp_lcbor, :sg]
  port :act_dis => [:func_slp_lcbor, :act_dis]
  port [:func_slp_lcbor, :force_t] => :force_func_slp
  port [:func_slp_lcbor, :thold_b] => :func_slp_sl_thold_0_b

  instance :pcq_lvl8to7, TriPlat4
  port :vdd => [:pcq_lvl8to7, :vd]
  port :gnd => [:pcq_lvl8to7, :gd]
  port :clk => [:pcq_lvl8to7, :clk]
  port :rst => [:pcq_lvl8to7, :rst]
  port :an_ac_ccflush_dc => [:pcq_lvl8to7, :flush]
  port :pcq_lvl8to7_din => [:pcq_lvl8to7, :din]
  port [:pcq_lvl8to7, :q] => :pcq_lvl8to7_q

  instance :iu_clkstg_4to3, TriPlat5
  port :vdd => [:iu_clkstg_4to3, :vd]
  port :gnd => [:iu_clkstg_4to3, :gd]
  port :clk => [:iu_clkstg_4to3, :clk]
  port :rst => [:iu_clkstg_4to3, :rst]
  port :pc_rp_ccflush_out_dc => [:iu_clkstg_4to3, :flush]
  port :iu_clkstg_4to3_din => [:iu_clkstg_4to3, :din]
  port [:iu_clkstg_4to3, :q] => :iu_clkstg_4to3_q

  instance :rv_clkstg_4to3, TriPlat
  port :vdd => [:rv_clkstg_4to3, :vd]
  port :gnd => [:rv_clkstg_4to3, :gd]
  port :clk => [:rv_clkstg_4to3, :clk]
  port :rst => [:rv_clkstg_4to3, :rst]
  port :pc_rp_ccflush_out_dc => [:rv_clkstg_4to3, :flush]
  port :rv_clkstg_4to3_din => [:rv_clkstg_4to3, :din]
  port [:rv_clkstg_4to3, :q] => :rv_clkstg_4to3_q

  instance :xu_clkstg_4to3, TriPlat5
  port :vdd => [:xu_clkstg_4to3, :vd]
  port :gnd => [:xu_clkstg_4to3, :gd]
  port :clk => [:xu_clkstg_4to3, :clk]
  port :rst => [:xu_clkstg_4to3, :rst]
  port :pc_rp_ccflush_out_dc => [:xu_clkstg_4to3, :flush]
  port :xu_clkstg_4to3_din => [:xu_clkstg_4to3, :din]
  port [:xu_clkstg_4to3, :q] => :xu_clkstg_4to3_q

  instance :lq_clkstg_4to3, TriPlat5
  port :vdd => [:lq_clkstg_4to3, :vd]
  port :gnd => [:lq_clkstg_4to3, :gd]
  port :clk => [:lq_clkstg_4to3, :clk]
  port :rst => [:lq_clkstg_4to3, :rst]
  port :pc_rp_ccflush_out_dc => [:lq_clkstg_4to3, :flush]
  port :lq_clkstg_4to3_din => [:lq_clkstg_4to3, :din]
  port [:lq_clkstg_4to3, :q] => :lq_clkstg_4to3_q

  instance :mm_clkstg_4to3, TriPlat
  port :vdd => [:mm_clkstg_4to3, :vd]
  port :gnd => [:mm_clkstg_4to3, :gd]
  port :clk => [:mm_clkstg_4to3, :clk]
  port :rst => [:mm_clkstg_4to3, :rst]
  port :pc_rp_ccflush_out_dc => [:mm_clkstg_4to3, :flush]
  port :mm_clkstg_4to3_din => [:mm_clkstg_4to3, :din]
  port [:mm_clkstg_4to3, :q] => :mm_clkstg_4to3_q

  instance :fu_abst_stg, TriSlatScan
  port :vdd => [:fu_abst_stg, :vd]
  port :gnd => [:fu_abst_stg, :gd]
  port :abst_slat_d2clk => [:fu_abst_stg, :dclk]
  port :abst_slat_lclk => [:fu_abst_stg, :lclk]
  port :fu_abst_stg_scan_in => [:fu_abst_stg, :scan_in]
  port [:fu_abst_stg, :scan_out] => :fu_abst_stg_scan_out

  instance :pc_func_stg, TriSlatScan6
  port :vdd => [:pc_func_stg, :vd]
  port :gnd => [:pc_func_stg, :gd]
  port :func_slat_d2clk => [:pc_func_stg, :dclk]
  port :func_slat_lclk => [:pc_func_stg, :lclk]
  port :pc_func_stg_scan_in => [:pc_func_stg, :scan_in]
  port [:pc_func_stg, :scan_out] => :pc_func_stg_scan_out

  instance :fu_func_stg, TriSlatScan7
  port :vdd => [:fu_func_stg, :vd]
  port :gnd => [:fu_func_stg, :gd]
  port :func_slat_d2clk => [:fu_func_stg, :dclk]
  port :func_slat_lclk => [:fu_func_stg, :lclk]
  port :fu_func_stg_scan_in => [:fu_func_stg, :scan_in]
  port [:fu_func_stg, :scan_out] => :fu_func_stg_scan_out

  instance :pc_cfg_stg, TriSlatScan8
  port :vdd => [:pc_cfg_stg, :vd]
  port :gnd => [:pc_cfg_stg, :gd]
  port :cfg_slat_d2clk => [:pc_cfg_stg, :dclk]
  port :cfg_slat_lclk => [:pc_cfg_stg, :lclk]
  port :pc_cfg_stg_scan_in => [:pc_cfg_stg, :scan_in]
  port [:pc_cfg_stg, :scan_out] => :pc_cfg_stg_scan_out

  instance :fu_cfg_stg, TriSlatScan9
  port :vdd => [:fu_cfg_stg, :vd]
  port :gnd => [:fu_cfg_stg, :gd]
  port :cfg_slat_d2clk => [:fu_cfg_stg, :dclk]
  port :cfg_slat_lclk => [:fu_cfg_stg, :lclk]
  port :fu_cfg_stg_scan_in => [:fu_cfg_stg, :scan_in]
  port [:fu_cfg_stg, :scan_out] => :fu_cfg_stg_scan_out

  instance :func2_t0_rp, TriRlmregP10
  port :vdd => [:func2_t0_rp, :vd]
  port :gnd => [:func2_t0_rp, :gd]
  port :clk => [:func2_t0_rp, :clk]
  port :rst => [:func2_t0_rp, :rst]
  port :func2_t0_rp_act => [:func2_t0_rp, :act]
  port :force_func_slp => [:func2_t0_rp, :force_t]
  port :func_slp_sl_thold_0_b => [:func2_t0_rp, :thold_b]
  port :func2_t0_rp_d_mode => [:func2_t0_rp, :d_mode]
  port :sg_0 => [:func2_t0_rp, :sg]
  port :func2_t0_rp_delay_lclkr => [:func2_t0_rp, :delay_lclkr]
  port :func2_t0_rp_mpw1_b => [:func2_t0_rp, :mpw1_b]
  port :mpw2_b => [:func2_t0_rp, :mpw2_b]
  port :func_siv => [:func2_t0_rp, :scin]
  port :func2_t0_rp_din => [:func2_t0_rp, :din]
  port [:func2_t0_rp, :scout] => :func2_t0_rp_scout
  port [:func2_t0_rp, :dout] => :func2_t0_rp_dout

  behavior do
    vdd <= lit(1, width: 1)
    gnd <= lit(0, width: 1)
    unused <= ((((pc_rp_regf_sl_thold_4 | pc_rp_rtim_sl_thold_4) | d_mode) | reduce_or(delay_lclkr[3..0])) | reduce_or(mpw1_b[3..0]))
    slat_force <= sg_0
    func_slat_thold_b <= (~func_sl_thold_0)
    abst_slat_thold_b <= (~abst_sl_thold_0)
    cfg_slat_thold_b <= (~cfg_sl_thold_0)
    func_slat_d2clk <= lit(0, width: 1)
    func_slat_lclk <= lit(0, width: 1)
    abst_slat_d2clk <= lit(0, width: 1)
    abst_slat_lclk <= lit(0, width: 1)
    cfg_slat_d2clk <= lit(0, width: 1)
    cfg_slat_lclk <= lit(0, width: 1)
    rp_iu_ccflush_dc <= pc_rp_ccflush_out_dc
    rp_rv_ccflush_dc <= pc_rp_ccflush_out_dc
    rp_xu_ccflush_dc <= pc_rp_ccflush_out_dc
    rp_lq_ccflush_dc <= pc_rp_ccflush_out_dc
    rp_mm_ccflush_dc <= pc_rp_ccflush_out_dc
    func_siv <= cat(func_scan_in, func_sov[22..1])
    func_scan_out <= (func_sov[0] & scan_dis_dc_b)
    perv_4to3_reg_din <= cat(
      pc_rp_func_sl_thold_4, pc_rp_func_slp_sl_thold_4, pc_rp_gptr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_cfg_sl_thold_4, pc_rp_sg_4
    )
    sg_3_int <= perv_4to3_reg_q[0]
    cfg_sl_thold_3_int <= perv_4to3_reg_q[1]
    abst_sl_thold_3_int <= perv_4to3_reg_q[2]
    gptr_sl_thold_3_int <= perv_4to3_reg_q[3]
    func_slp_sl_thold_3_int <= perv_4to3_reg_q[4]
    func_sl_thold_3_int <= perv_4to3_reg_q[5]
    perv_3to2_reg_din <= cat(
      func_sl_thold_3_int, func_slp_sl_thold_3_int, gptr_sl_thold_3_int, abst_sl_thold_3_int,
      cfg_sl_thold_3_int, sg_3_int
    )
    sg_2 <= perv_3to2_reg_q[0]
    cfg_sl_thold_2 <= perv_3to2_reg_q[1]
    abst_sl_thold_2 <= perv_3to2_reg_q[2]
    gptr_sl_thold_2 <= perv_3to2_reg_q[3]
    func_slp_sl_thold_2 <= perv_3to2_reg_q[4]
    func_sl_thold_2 <= perv_3to2_reg_q[5]
    perv_2to1_reg_din <= cat(
      func_sl_thold_2, func_slp_sl_thold_2, gptr_sl_thold_2, abst_sl_thold_2, cfg_sl_thold_2, sg_2
    )
    sg_1 <= perv_2to1_reg_q[0]
    cfg_sl_thold_1 <= perv_2to1_reg_q[1]
    abst_sl_thold_1 <= perv_2to1_reg_q[2]
    gptr_sl_thold_1 <= perv_2to1_reg_q[3]
    func_slp_sl_thold_1 <= perv_2to1_reg_q[4]
    func_sl_thold_1 <= perv_2to1_reg_q[5]
    perv_1to0_reg_din <= cat(
      func_sl_thold_1, func_slp_sl_thold_1, gptr_sl_thold_1, abst_sl_thold_1, cfg_sl_thold_1, sg_1
    )
    sg_0 <= perv_1to0_reg_q[0]
    cfg_sl_thold_0 <= perv_1to0_reg_q[1]
    abst_sl_thold_0 <= perv_1to0_reg_q[2]
    gptr_sl_thold_0 <= perv_1to0_reg_q[3]
    func_slp_sl_thold_0 <= perv_1to0_reg_q[4]
    func_sl_thold_0 <= perv_1to0_reg_q[5]
    delay_lclkr <= perv_lcbcntl_delay_lclkr_dc
    mpw1_b <= perv_lcbcntl_mpw1_dc_b
    pcq_lvl8to7_din <= cat(rtim_sl_thold_8, func_sl_thold_8, func_nsl_thold_8, ary_nsl_thold_8, sg_8, fce_8)
    fce_7 <= pcq_lvl8to7_q[0]
    sg_7 <= pcq_lvl8to7_q[1]
    ary_nsl_thold_7 <= pcq_lvl8to7_q[2]
    func_nsl_thold_7 <= pcq_lvl8to7_q[3]
    func_sl_thold_7 <= pcq_lvl8to7_q[4]
    rtim_sl_thold_7 <= pcq_lvl8to7_q[5]
    iu_clkstg_4to3_din <= cat(
      pc_rp_gptr_sl_thold_4, pc_rp_time_sl_thold_4, pc_rp_repr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_abst_slp_sl_thold_4, pc_rp_regf_slp_sl_thold_4, pc_rp_func_sl_thold_4,
      pc_rp_func_slp_sl_thold_4, pc_rp_cfg_sl_thold_4, pc_rp_cfg_slp_sl_thold_4,
      pc_rp_func_nsl_thold_4, pc_rp_func_slp_nsl_thold_4, pc_rp_ary_nsl_thold_4,
      pc_rp_ary_slp_nsl_thold_4, pc_rp_sg_4, pc_rp_fce_4
    )
    rp_iu_fce_3 <= iu_clkstg_4to3_q[0]
    rp_iu_sg_3 <= iu_clkstg_4to3_q[1]
    rp_iu_ary_slp_nsl_thold_3 <= iu_clkstg_4to3_q[2]
    rp_iu_ary_nsl_thold_3 <= iu_clkstg_4to3_q[3]
    rp_iu_func_slp_nsl_thold_3 <= iu_clkstg_4to3_q[4]
    rp_iu_func_nsl_thold_3 <= iu_clkstg_4to3_q[5]
    rp_iu_cfg_slp_sl_thold_3 <= iu_clkstg_4to3_q[6]
    rp_iu_cfg_sl_thold_3 <= iu_clkstg_4to3_q[7]
    rp_iu_func_slp_sl_thold_3 <= iu_clkstg_4to3_q[8]
    rp_iu_func_sl_thold_3 <= iu_clkstg_4to3_q[9]
    rp_iu_regf_slp_sl_thold_3 <= iu_clkstg_4to3_q[10]
    rp_iu_abst_slp_sl_thold_3 <= iu_clkstg_4to3_q[11]
    rp_iu_abst_sl_thold_3 <= iu_clkstg_4to3_q[12]
    rp_iu_repr_sl_thold_3 <= iu_clkstg_4to3_q[13]
    rp_iu_time_sl_thold_3 <= iu_clkstg_4to3_q[14]
    rp_iu_gptr_sl_thold_3 <= iu_clkstg_4to3_q[15]
    rv_clkstg_4to3_din <= cat(
      pc_rp_gptr_sl_thold_4, pc_rp_time_sl_thold_4, pc_rp_repr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_abst_slp_sl_thold_4, pc_rp_func_sl_thold_4, pc_rp_func_slp_sl_thold_4,
      pc_rp_cfg_sl_thold_4, pc_rp_cfg_slp_sl_thold_4, pc_rp_func_nsl_thold_4,
      pc_rp_func_slp_nsl_thold_4, pc_rp_ary_nsl_thold_4, pc_rp_ary_slp_nsl_thold_4, pc_rp_sg_4,
      pc_rp_fce_4
    )
    rp_rv_fce_3 <= rv_clkstg_4to3_q[0]
    rp_rv_sg_3 <= rv_clkstg_4to3_q[1]
    rp_rv_ary_slp_nsl_thold_3 <= rv_clkstg_4to3_q[2]
    rp_rv_ary_nsl_thold_3 <= rv_clkstg_4to3_q[3]
    rp_rv_func_slp_nsl_thold_3 <= rv_clkstg_4to3_q[4]
    rp_rv_func_nsl_thold_3 <= rv_clkstg_4to3_q[5]
    rp_rv_cfg_slp_sl_thold_3 <= rv_clkstg_4to3_q[6]
    rp_rv_cfg_sl_thold_3 <= rv_clkstg_4to3_q[7]
    rp_rv_func_slp_sl_thold_3 <= rv_clkstg_4to3_q[8]
    rp_rv_func_sl_thold_3 <= rv_clkstg_4to3_q[9]
    rp_rv_abst_slp_sl_thold_3 <= rv_clkstg_4to3_q[10]
    rp_rv_abst_sl_thold_3 <= rv_clkstg_4to3_q[11]
    rp_rv_repr_sl_thold_3 <= rv_clkstg_4to3_q[12]
    rp_rv_time_sl_thold_3 <= rv_clkstg_4to3_q[13]
    rp_rv_gptr_sl_thold_3 <= rv_clkstg_4to3_q[14]
    xu_clkstg_4to3_din <= cat(
      pc_rp_gptr_sl_thold_4, pc_rp_time_sl_thold_4, pc_rp_repr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_abst_slp_sl_thold_4, pc_rp_regf_slp_sl_thold_4, pc_rp_func_sl_thold_4,
      pc_rp_func_slp_sl_thold_4, pc_rp_cfg_sl_thold_4, pc_rp_cfg_slp_sl_thold_4,
      pc_rp_func_nsl_thold_4, pc_rp_func_slp_nsl_thold_4, pc_rp_ary_nsl_thold_4,
      pc_rp_ary_slp_nsl_thold_4, pc_rp_sg_4, pc_rp_fce_4
    )
    rp_xu_fce_3 <= xu_clkstg_4to3_q[0]
    rp_xu_sg_3 <= xu_clkstg_4to3_q[1]
    rp_xu_ary_slp_nsl_thold_3 <= xu_clkstg_4to3_q[2]
    rp_xu_ary_nsl_thold_3 <= xu_clkstg_4to3_q[3]
    rp_xu_func_slp_nsl_thold_3 <= xu_clkstg_4to3_q[4]
    rp_xu_func_nsl_thold_3 <= xu_clkstg_4to3_q[5]
    rp_xu_cfg_slp_sl_thold_3 <= xu_clkstg_4to3_q[6]
    rp_xu_cfg_sl_thold_3 <= xu_clkstg_4to3_q[7]
    rp_xu_func_slp_sl_thold_3 <= xu_clkstg_4to3_q[8]
    rp_xu_func_sl_thold_3 <= xu_clkstg_4to3_q[9]
    rp_xu_regf_slp_sl_thold_3 <= xu_clkstg_4to3_q[10]
    rp_xu_abst_slp_sl_thold_3 <= xu_clkstg_4to3_q[11]
    rp_xu_abst_sl_thold_3 <= xu_clkstg_4to3_q[12]
    rp_xu_repr_sl_thold_3 <= xu_clkstg_4to3_q[13]
    rp_xu_time_sl_thold_3 <= xu_clkstg_4to3_q[14]
    rp_xu_gptr_sl_thold_3 <= xu_clkstg_4to3_q[15]
    lq_clkstg_4to3_din <= cat(
      pc_rp_gptr_sl_thold_4, pc_rp_time_sl_thold_4, pc_rp_repr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_abst_slp_sl_thold_4, pc_rp_regf_slp_sl_thold_4, pc_rp_func_sl_thold_4,
      pc_rp_func_slp_sl_thold_4, pc_rp_cfg_sl_thold_4, pc_rp_cfg_slp_sl_thold_4,
      pc_rp_func_nsl_thold_4, pc_rp_func_slp_nsl_thold_4, pc_rp_ary_nsl_thold_4,
      pc_rp_ary_slp_nsl_thold_4, pc_rp_sg_4, pc_rp_fce_4
    )
    rp_lq_fce_3 <= lq_clkstg_4to3_q[0]
    rp_lq_sg_3 <= lq_clkstg_4to3_q[1]
    rp_lq_ary_slp_nsl_thold_3 <= lq_clkstg_4to3_q[2]
    rp_lq_ary_nsl_thold_3 <= lq_clkstg_4to3_q[3]
    rp_lq_func_slp_nsl_thold_3 <= lq_clkstg_4to3_q[4]
    rp_lq_func_nsl_thold_3 <= lq_clkstg_4to3_q[5]
    rp_lq_cfg_slp_sl_thold_3 <= lq_clkstg_4to3_q[6]
    rp_lq_cfg_sl_thold_3 <= lq_clkstg_4to3_q[7]
    rp_lq_func_slp_sl_thold_3 <= lq_clkstg_4to3_q[8]
    rp_lq_func_sl_thold_3 <= lq_clkstg_4to3_q[9]
    rp_lq_regf_slp_sl_thold_3 <= lq_clkstg_4to3_q[10]
    rp_lq_abst_slp_sl_thold_3 <= lq_clkstg_4to3_q[11]
    rp_lq_abst_sl_thold_3 <= lq_clkstg_4to3_q[12]
    rp_lq_repr_sl_thold_3 <= lq_clkstg_4to3_q[13]
    rp_lq_time_sl_thold_3 <= lq_clkstg_4to3_q[14]
    rp_lq_gptr_sl_thold_3 <= lq_clkstg_4to3_q[15]
    mm_clkstg_4to3_din <= cat(
      pc_rp_gptr_sl_thold_4, pc_rp_time_sl_thold_4, pc_rp_repr_sl_thold_4, pc_rp_abst_sl_thold_4,
      pc_rp_abst_slp_sl_thold_4, pc_rp_func_sl_thold_4, pc_rp_func_slp_sl_thold_4,
      pc_rp_cfg_sl_thold_4, pc_rp_cfg_slp_sl_thold_4, pc_rp_func_nsl_thold_4,
      pc_rp_func_slp_nsl_thold_4, pc_rp_ary_nsl_thold_4, pc_rp_ary_slp_nsl_thold_4, pc_rp_sg_4,
      pc_rp_fce_4
    )
    rp_mm_fce_3 <= mm_clkstg_4to3_q[0]
    rp_mm_sg_3 <= mm_clkstg_4to3_q[1]
    rp_mm_ary_slp_nsl_thold_3 <= mm_clkstg_4to3_q[2]
    rp_mm_ary_nsl_thold_3 <= mm_clkstg_4to3_q[3]
    rp_mm_func_slp_nsl_thold_3 <= mm_clkstg_4to3_q[4]
    rp_mm_func_nsl_thold_3 <= mm_clkstg_4to3_q[5]
    rp_mm_cfg_slp_sl_thold_3 <= mm_clkstg_4to3_q[6]
    rp_mm_cfg_sl_thold_3 <= mm_clkstg_4to3_q[7]
    rp_mm_func_slp_sl_thold_3 <= mm_clkstg_4to3_q[8]
    rp_mm_func_sl_thold_3 <= mm_clkstg_4to3_q[9]
    rp_mm_abst_slp_sl_thold_3 <= mm_clkstg_4to3_q[10]
    rp_mm_abst_sl_thold_3 <= mm_clkstg_4to3_q[11]
    rp_mm_repr_sl_thold_3 <= mm_clkstg_4to3_q[12]
    rp_mm_time_sl_thold_3 <= mm_clkstg_4to3_q[13]
    rp_mm_gptr_sl_thold_3 <= mm_clkstg_4to3_q[14]
    fu_abst_stg_scan_in <= cat(fu_abst_scan_in, fu_abst_scan_out)
    fu_abst_scan_out_q <= fu_abst_stg_scan_out[0]
    fu_abst_scan_in_q <= fu_abst_stg_scan_out[1]
    pc_func_stg_scan_in <= cat(pc_func_scan_in, pc_func_scan_out)
    pc_func_scan_out_q <= pc_func_stg_scan_out[1..0]
    pc_func_scan_in_q <= pc_func_stg_scan_out[3..2]
    fu_func_stg_scan_in <= cat(fu_func_scan_in, fu_func_scan_out)
    fu_func_scan_out_q <= fu_func_stg_scan_out[3..0]
    fu_func_scan_in_q <= fu_func_stg_scan_out[7..4]
    pc_cfg_stg_scan_in <= cat(pc_bcfg_scan_in, pc_dcfg_scan_in, pc_bcfg_scan_out, pc_ccfg_scan_out, pc_dcfg_scan_out)
    pc_dcfg_scan_out_q <= pc_cfg_stg_scan_out[0]
    pc_ccfg_scan_out_q <= pc_cfg_stg_scan_out[1]
    pc_bcfg_scan_out_q <= pc_cfg_stg_scan_out[2]
    pc_dcfg_scan_in_q <= pc_cfg_stg_scan_out[3]
    pc_bcfg_scan_in_q <= pc_cfg_stg_scan_out[4]
    fu_cfg_stg_scan_in <= cat(fu_bcfg_scan_out, fu_ccfg_scan_out, fu_dcfg_scan_out)
    fu_dcfg_scan_out_q <= fu_cfg_stg_scan_out[0]
    fu_ccfg_scan_out_q <= fu_cfg_stg_scan_out[1]
    fu_bcfg_scan_out_q <= fu_cfg_stg_scan_out[2]
    func2_t0_rp_act <= lit(1, width: 1)
    func2_t0_rp_d_mode <= lit(0, width: 1)
    func2_t0_rp_delay_lclkr <= delay_lclkr[4]
    func2_t0_rp_mpw1_b <= mpw1_b[4]
    func2_t0_rp_din <= cat(
      an_ac_scom_dch, an_ac_scom_cch, an_ac_checkstop, an_ac_debug_stop, pc_rp_scom_dch,
      pc_rp_scom_cch, pc_rp_checkstop, pc_rp_local_checkstop, pc_rp_recov_err, pc_rp_power_managed,
      pc_rp_rvwinkle_mode, pc_rp_trace_error, pc_rp_livelock_active, an_ac_pm_thread_stop,
      pc_rp_pm_thread_running, pc_rp_special_attn, an_ac_pm_fetch_halt
    )
    func_sov <= func2_t0_rp_scout
    rp_pc_pm_fetch_halt_q <= func2_t0_rp_dout[0]
    ac_an_special_attn_q <= func2_t0_rp_dout[1]
    ac_an_pm_thread_running_q <= func2_t0_rp_dout[2]
    rp_pc_pm_thread_stop_q <= func2_t0_rp_dout[3]
    ac_an_livelock_active_q <= func2_t0_rp_dout[4]
    ac_an_trace_error_q <= func2_t0_rp_dout[5]
    ac_an_rvwinkle_mode_q <= func2_t0_rp_dout[6]
    ac_an_power_managed_q <= func2_t0_rp_dout[7]
    ac_an_recov_err_q <= func2_t0_rp_dout[10..8]
    ac_an_local_checkstop_q <= func2_t0_rp_dout[13..11]
    ac_an_checkstop_q <= func2_t0_rp_dout[16..14]
    ac_an_scom_cch_q <= func2_t0_rp_dout[17]
    ac_an_scom_dch_q <= func2_t0_rp_dout[18]
    rp_pc_debug_stop_q <= func2_t0_rp_dout[19]
    rp_pc_checkstop_q <= func2_t0_rp_dout[20]
    rp_pc_scom_cch_q <= func2_t0_rp_dout[21]
    rp_pc_scom_dch_q <= func2_t0_rp_dout[22]
  end
end

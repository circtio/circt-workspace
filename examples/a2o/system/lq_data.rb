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
# //  Description:  XU LSU Data Rotator
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) 16 Byte Reload Rotator
# // 2) 16 Byte Unaligned Rotator
# // 3) Little Endian Support for 2,4,8,16 Byte Operations
# // 4) Execution Pipe Store data rotation
# // 5) Byte Enable Generation
# // ##########################################################################################

# dev/verilog/work/lq_data.v:46 (fixed configuration)
class LqData < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_data"
  end

  input :ctl_dat_ex1_data_act
  input :ctl_dat_ex2_eff_addr, width: 8
  input :ctl_dat_ex3_opsize, width: 5
  input :ctl_dat_ex3_le_ld_rotsel, width: 4
  input :ctl_dat_ex3_be_ld_rotsel, width: 4
  input :ctl_dat_ex3_algebraic
  input :ctl_dat_ex3_le_alg_rotsel, width: 4
  input :ctl_dat_ex3_le_mode
  input :ctl_dat_ex4_way_hit, width: 8
  input :xu_lq_spr_xucr0_dcdis
  input :lsq_dat_stq1_stg_act
  input :lsq_dat_stq1_val
  input :lsq_dat_stq1_mftgpr_val
  input :lsq_dat_stq1_store_val
  input :lsq_dat_stq1_byte_en, width: 16
  input :lsq_dat_stq1_op_size, width: 3
  input :lsq_dat_stq1_le_mode
  input :lsq_dat_stq1_addr, width: 12
  input :lsq_dat_stq2_blk_req
  input :lsq_dat_stq2_store_data, width: 144
  input :lsq_dat_rel1_data_val
  input :lsq_dat_rel1_qw, width: 3
  input :stq4_dcarr_wren
  input :stq4_dcarr_way_en, width: 8
  input :ctl_dat_stq5_way_perr_inval, width: 8
  output :dat_ctl_dcarr_perr_way, width: 8
  output :dat_ctl_ex5_load_data, width: 64
  output :dat_ctl_stq6_axu_data, width: 64
  output :dat_lsq_stq4_128data, width: 128
  input :pc_lq_inj_dcache_parity
  input :vdd
  input :gnd
  input :vcs
  input :clk
  input :rst
  input :pc_lq_ccflush_dc
  input :sg_2
  input :fce_2
  input :func_sl_thold_2
  input :func_nsl_thold_2
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :g8t_clkoff_dc_b
  input :g8t_d_mode_dc
  input :g8t_delay_lclkr_dc, width: 5
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :abst_sl_thold_2
  input :time_sl_thold_2
  input :ary_nsl_thold_2
  input :repr_sl_thold_2
  input :bolt_sl_thold_2
  input :bo_enable_2
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_lq_abist_ena_dc
  input :pc_lq_abist_raw_dc_b
  input :pc_lq_bo_unload
  input :pc_lq_bo_repair
  input :pc_lq_bo_reset
  input :pc_lq_bo_shdata
  input :pc_lq_bo_select, width: 4
  output :lq_pc_bo_fail, width: 4
  output :lq_pc_bo_diagout, width: 4
  input :pc_lq_abist_wl256_comp_ena
  input :pc_lq_abist_g8t_wenb
  input :pc_lq_abist_g8t1p_renb_0
  input :pc_lq_abist_g8t_dcomp, width: 4
  input :pc_lq_abist_g8t_bw_1
  input :pc_lq_abist_g8t_bw_0
  input :pc_lq_abist_di_0, width: 4
  input :pc_lq_abist_waddr_0, width: 8
  input :pc_lq_abist_raddr_0, width: 8
  input :abst_scan_in, width: 4
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in, width: 7
  output :abst_scan_out, width: 4
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out, width: 7

  wire :ex5_ld_hit_data, width: 64
  wire :spr_xucr0_dcdis_d
  wire :spr_xucr0_dcdis_q
  wire :stq6_rd_data_wa, width: 144
  wire :stq6_rd_data_wb, width: 144
  wire :stq6_rd_data_wc, width: 144
  wire :stq6_rd_data_wd, width: 144
  wire :stq6_rd_data_we, width: 144
  wire :stq6_rd_data_wf, width: 144
  wire :stq6_rd_data_wg, width: 144
  wire :stq6_rd_data_wh, width: 144
  wire :stq7_byp_val_wabcd, width: 4
  wire :stq7_byp_val_wefgh, width: 4
  wire :stq7_byp_data_wabcd, width: 144
  wire :stq7_byp_data_wefgh, width: 144
  wire :stq8_byp_data_wabcd, width: 144
  wire :stq8_byp_data_wefgh, width: 144
  wire :stq_byp_val_wabcd, width: 4
  wire :stq_byp_val_wefgh, width: 4
  wire :stq4_rot_data, width: 64
  wire :stq5_rot_data_d, width: 64
  wire :stq5_rot_data_q, width: 64
  wire :stq6_rot_data_d, width: 64
  wire :stq6_rot_data_q, width: 64
  wire :dcarr_rd_addr, width: 8
  wire :dcarr_rd_data, width: 1152
  wire :dcarr_wr_way, width: 8
  wire :dcarr_wr_addr, width: 8
  wire :dcarr_wr_data_wabcd, width: 144
  wire :dcarr_wr_data_wefgh, width: 144
  wire :inj_dcache_parity_d
  wire :inj_dcache_parity_q
  wire :dcarr_data_perr_way, width: 8
  wire :dcarr_rd_stg_act, width: 8
  wire :dcarr_wr_stg_act, width: 8
  wire :ex2_stg_act_d
  wire :ex2_stg_act_q
  wire :ex3_stg_act_d
  wire :ex3_stg_act_q
  wire :ex4_stg_act_d
  wire :ex4_stg_act_q
  wire :stq1_stg_act
  wire :stq2_stg_act_d
  wire :stq2_stg_act_q
  wire :stq3_stg_act_d
  wire :stq3_stg_act_q
  wire :stq4_stg_act_d
  wire :stq4_stg_act_q
  wire :stq5_stg_act_d
  wire :stq5_stg_act_q
  wire :abst_scan_in_q, width: 4
  wire :abst_scan_out_int, width: 4
  wire :abst_scan_out_q, width: 4
  wire :time_scan_in_q
  wire :time_scan_out_int
  wire :time_scan_out_q
  wire :repr_scan_in_q
  wire :repr_scan_out_int
  wire :repr_scan_out_q
  wire :func_scan_in_q, width: 7
  wire :func_scan_out_int, width: 7
  wire :func_scan_out_q, width: 7
  wire :tiup
  wire :tidn
  wire :func_nsl_thold_1
  wire :func_sl_thold_1
  wire :sg_1
  wire :fce_1
  wire :func_nsl_thold_0
  wire :func_sl_thold_0
  wire :sg_0
  wire :fce_0
  wire :func_sl_force
  wire :func_sl_thold_0_b
  wire :func_nsl_force
  wire :func_nsl_thold_0_b
  wire :siv, width: 137
  wire :sov, width: 137
  wire :abist_siv, width: 30
  wire :abist_sov, width: 30
  wire :abst_sl_thold_1
  wire :time_sl_thold_1
  wire :ary_nsl_thold_1
  wire :repr_sl_thold_1
  wire :bolt_sl_thold_1
  wire :abst_sl_thold_0
  wire :time_sl_thold_0
  wire :ary_nsl_thold_0
  wire :repr_sl_thold_0
  wire :bolt_sl_thold_0
  wire :abst_sl_thold_0_b
  wire :abst_sl_force
  wire :pc_lq_abist_g8t_bw_0_q
  wire :pc_lq_abist_g8t_bw_1_q
  wire :pc_lq_abist_di_0_q, width: 4
  wire :pc_lq_abist_wl256_comp_ena_q
  wire :pc_lq_abist_g8t_dcomp_q, width: 4
  wire :pc_lq_abist_waddr_0_q, width: 8
  wire :pc_lq_abist_raddr_0_q, width: 8
  wire :pc_lq_abist_g8t_wenb_q
  wire :pc_lq_abist_g8t1p_renb_0_q
  wire :slat_force
  wire :abst_slat_thold_b
  wire :abst_slat_d2clk
  wire :time_slat_thold_b
  wire :time_slat_d2clk
  wire :repr_slat_thold_b
  wire :repr_slat_d2clk
  wire :func_slat_thold_b
  wire :func_slat_d2clk
  wire :abst_scan_q, width: 8
  wire :abst_scan_q_b, width: 8
  wire :time_scan_q, width: 2
  wire :time_scan_q_b, width: 2
  wire :repr_scan_q, width: 2
  wire :repr_scan_q_b, width: 2
  wire :func_scan_q, width: 14
  wire :func_scan_q_b, width: 14
  wire :dat_scan_out_int, width: 4
  wire :unused
  wire :abst_slat_lclk
  wire :time_slat_lclk
  wire :repr_slat_lclk
  wire :func_slat_lclk
  wire :l1dcst_scan_in
  wire :l1dcst_scan_out
  wire :dc32K_tridcarr_abst_scan_in, width: 4
  wire :dc32K_tridcarr_func_scan_in, width: 4
  wire :dc32K_tridcarr_abst_scan_out, width: 4
  wire :dc32K_tridcarr_func_scan_out, width: 4
  wire :l1dcld_scan_in, width: 5
  wire :l1dcld_scan_out, width: 5
  wire :inj_dcache_parity_reg_scin
  wire :inj_dcache_parity_reg_scout
  wire :spr_xucr0_dcdis_reg_scin
  wire :spr_xucr0_dcdis_reg_scout
  wire :stq5_rot_data_reg_scin, width: 64
  wire :stq5_rot_data_reg_scout, width: 64
  wire :stq6_rot_data_reg_scin, width: 64
  wire :stq6_rot_data_reg_scout, width: 64
  wire :ex2_stg_act_reg_scin
  wire :ex2_stg_act_reg_scout
  wire :ex3_stg_act_reg_scin
  wire :ex3_stg_act_reg_scout
  wire :ex4_stg_act_reg_scin
  wire :ex4_stg_act_reg_scout
  wire :stq2_stg_act_reg_scin
  wire :stq2_stg_act_reg_scout
  wire :stq3_stg_act_reg_scin
  wire :stq3_stg_act_reg_scout
  wire :stq4_stg_act_reg_scin
  wire :stq4_stg_act_reg_scout
  wire :stq5_stg_act_reg_scin
  wire :stq5_stg_act_reg_scout
  wire :abist0_reg_scin, width: 29
  wire :abist0_reg_din, width: 29
  wire :abist0_reg_scout, width: 29
  wire :abist0_reg_dout, width: 29
  wire :perv_2to1_reg_din, width: 9
  wire :perv_2to1_reg_q, width: 9
  wire :perv_1to0_reg_din, width: 9
  wire :perv_1to0_reg_q, width: 9
  wire :perv_abst_stg_scan_in, width: 8
  wire :perv_abst_stg_scan_out, width: 8
  wire :perv_time_stg_scan_in, width: 2
  wire :perv_time_stg_scan_out, width: 2
  wire :perv_repr_stg_scan_in, width: 2
  wire :perv_repr_stg_scan_out, width: 2
  wire :perv_func_stg_scan_in, width: 14
  wire :perv_func_stg_scan_out, width: 14
  wire :func_scan_out_int_1_1
  wire :abst_scan_out_int_0_0
  wire :abst_scan_out_int_1_1
  wire :abst_scan_out_int_2_2
  wire :abst_scan_out_int_3_3
  wire :abist_sov_29_29
  wire :func_scan_out_q_0_0
  wire :func_scan_out_q_1_1
  wire :func_scan_out_q_2_2
  wire :func_scan_out_q_3_3
  wire :func_scan_out_q_4_4
  wire :func_scan_out_q_5_5
  wire :func_scan_out_q_6_6
  wire :func_scan_in_q_0_0
  wire :func_scan_in_q_1_1
  wire :func_scan_in_q_2_2
  wire :func_scan_in_q_3_3
  wire :func_scan_in_q_4_4
  wire :func_scan_in_q_5_5
  wire :func_scan_in_q_6_6

  instance :l1dcst, LqDataSt
  port :ex2_stg_act_q => [:l1dcst, :ex2_stg_act]
  port :ctl_dat_ex2_eff_addr => [:l1dcst, :ctl_dat_ex2_eff_addr]
  port :spr_xucr0_dcdis_q => [:l1dcst, :spr_xucr0_dcdis]
  port :lsq_dat_stq1_stg_act => [:l1dcst, :lsq_dat_stq1_stg_act]
  port :lsq_dat_stq1_val => [:l1dcst, :lsq_dat_stq1_val]
  port :lsq_dat_stq1_mftgpr_val => [:l1dcst, :lsq_dat_stq1_mftgpr_val]
  port :lsq_dat_stq1_store_val => [:l1dcst, :lsq_dat_stq1_store_val]
  port :lsq_dat_stq1_byte_en => [:l1dcst, :lsq_dat_stq1_byte_en]
  port :lsq_dat_stq1_op_size => [:l1dcst, :lsq_dat_stq1_op_size]
  port :lsq_dat_stq1_le_mode => [:l1dcst, :lsq_dat_stq1_le_mode]
  port :lsq_dat_stq1_addr => [:l1dcst, :lsq_dat_stq1_addr]
  port :lsq_dat_stq2_blk_req => [:l1dcst, :lsq_dat_stq2_blk_req]
  port :lsq_dat_rel1_data_val => [:l1dcst, :lsq_dat_rel1_data_val]
  port :lsq_dat_rel1_qw => [:l1dcst, :lsq_dat_rel1_qw]
  port :lsq_dat_stq2_store_data => [:l1dcst, :lsq_dat_stq2_store_data]
  port :stq6_rd_data_wa => [:l1dcst, :stq6_rd_data_wa]
  port :stq6_rd_data_wb => [:l1dcst, :stq6_rd_data_wb]
  port :stq6_rd_data_wc => [:l1dcst, :stq6_rd_data_wc]
  port :stq6_rd_data_wd => [:l1dcst, :stq6_rd_data_wd]
  port :stq6_rd_data_we => [:l1dcst, :stq6_rd_data_we]
  port :stq6_rd_data_wf => [:l1dcst, :stq6_rd_data_wf]
  port :stq6_rd_data_wg => [:l1dcst, :stq6_rd_data_wg]
  port :stq6_rd_data_wh => [:l1dcst, :stq6_rd_data_wh]
  port [:l1dcst, :stq4_rot_data] => :stq4_rot_data
  port [:l1dcst, :dat_lsq_stq4_128data] => :dat_lsq_stq4_128data
  port [:l1dcst, :stq7_byp_val_wabcd] => :stq7_byp_val_wabcd
  port [:l1dcst, :stq7_byp_val_wefgh] => :stq7_byp_val_wefgh
  port [:l1dcst, :stq7_byp_data_wabcd] => :stq7_byp_data_wabcd
  port [:l1dcst, :stq7_byp_data_wefgh] => :stq7_byp_data_wefgh
  port [:l1dcst, :stq8_byp_data_wabcd] => :stq8_byp_data_wabcd
  port [:l1dcst, :stq8_byp_data_wefgh] => :stq8_byp_data_wefgh
  port [:l1dcst, :stq_byp_val_wabcd] => :stq_byp_val_wabcd
  port [:l1dcst, :stq_byp_val_wefgh] => :stq_byp_val_wefgh
  port :stq4_dcarr_wren => [:l1dcst, :stq4_dcarr_wren]
  port :stq4_dcarr_way_en => [:l1dcst, :stq4_dcarr_way_en]
  port :ctl_dat_stq5_way_perr_inval => [:l1dcst, :ctl_dat_stq5_way_perr_inval]
  port [:l1dcst, :dcarr_rd_stg_act] => :dcarr_rd_stg_act
  port [:l1dcst, :dcarr_rd_addr] => :dcarr_rd_addr
  port [:l1dcst, :dcarr_wr_stg_act] => :dcarr_wr_stg_act
  port [:l1dcst, :dcarr_wr_way] => :dcarr_wr_way
  port [:l1dcst, :dcarr_wr_addr] => :dcarr_wr_addr
  port [:l1dcst, :dcarr_wr_data_wabcd] => :dcarr_wr_data_wabcd
  port [:l1dcst, :dcarr_wr_data_wefgh] => :dcarr_wr_data_wefgh
  port :vdd => [:l1dcst, :vdd]
  port :gnd => [:l1dcst, :gnd]
  port :clk => [:l1dcst, :clk]
  port :rst => [:l1dcst, :rst]
  port :sg_0 => [:l1dcst, :sg_0]
  port :func_sl_thold_0_b => [:l1dcst, :func_sl_thold_0_b]
  port :func_sl_force => [:l1dcst, :func_sl_force]
  port :func_nsl_thold_0_b => [:l1dcst, :func_nsl_thold_0_b]
  port :func_nsl_force => [:l1dcst, :func_nsl_force]
  port :d_mode_dc => [:l1dcst, :d_mode_dc]
  port :delay_lclkr_dc => [:l1dcst, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcst, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcst, :mpw2_dc_b]
  port :l1dcst_scan_in => [:l1dcst, :scan_in]
  port [:l1dcst, :scan_out] => :l1dcst_scan_out

  instance :dc32K_tridcarr, Tri256x1448w1r1w
  port :gnd => [:dc32K_tridcarr, :gnd]
  port :vdd => [:dc32K_tridcarr, :vdd]
  port :vcs => [:dc32K_tridcarr, :vcs]
  port :clk => [:dc32K_tridcarr, :clk]
  port :rst => [:dc32K_tridcarr, :rst]
  port :dcarr_rd_stg_act => [:dc32K_tridcarr, :rd_act]
  port :dcarr_wr_stg_act => [:dc32K_tridcarr, :wr_act]
  port :sg_0 => [:dc32K_tridcarr, :sg_0]
  port :abst_sl_thold_0 => [:dc32K_tridcarr, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:dc32K_tridcarr, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:dc32K_tridcarr, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:dc32K_tridcarr, :repr_sl_thold_0]
  port :func_sl_force => [:dc32K_tridcarr, :func_sl_force]
  port :func_sl_thold_0_b => [:dc32K_tridcarr, :func_sl_thold_0_b]
  port :g8t_clkoff_dc_b => [:dc32K_tridcarr, :g8t_clkoff_dc_b]
  port :pc_lq_ccflush_dc => [:dc32K_tridcarr, :ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:dc32K_tridcarr, :scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:dc32K_tridcarr, :scan_diag_dc]
  port :g8t_d_mode_dc => [:dc32K_tridcarr, :g8t_d_mode_dc]
  port :g8t_mpw1_dc_b => [:dc32K_tridcarr, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:dc32K_tridcarr, :g8t_mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:dc32K_tridcarr, :g8t_delay_lclkr_dc]
  port :d_mode_dc => [:dc32K_tridcarr, :d_mode_dc]
  port :mpw1_dc_b => [:dc32K_tridcarr, :mpw1_dc_b]
  port :mpw2_dc_b => [:dc32K_tridcarr, :mpw2_dc_b]
  port :delay_lclkr_dc => [:dc32K_tridcarr, :delay_lclkr_dc]
  port :pc_lq_abist_g8t_wenb_q => [:dc32K_tridcarr, :wr_abst_act]
  port :pc_lq_abist_g8t1p_renb_0_q => [:dc32K_tridcarr, :rd0_abst_act]
  port :pc_lq_abist_di_0_q => [:dc32K_tridcarr, :abist_di]
  port :pc_lq_abist_g8t_bw_1_q => [:dc32K_tridcarr, :abist_bw_odd]
  port :pc_lq_abist_g8t_bw_0_q => [:dc32K_tridcarr, :abist_bw_even]
  port :pc_lq_abist_waddr_0_q => [:dc32K_tridcarr, :abist_wr_adr]
  port :pc_lq_abist_raddr_0_q => [:dc32K_tridcarr, :abist_rd0_adr]
  port :an_ac_lbist_ary_wrt_thru_dc => [:dc32K_tridcarr, :tc_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:dc32K_tridcarr, :abist_ena_1]
  port :pc_lq_abist_wl256_comp_ena_q => [:dc32K_tridcarr, :abist_g8t_rd0_comp_ena]
  port :pc_lq_abist_raw_dc_b => [:dc32K_tridcarr, :abist_raw_dc_b]
  port :pc_lq_abist_g8t_dcomp_q => [:dc32K_tridcarr, :obs0_abist_cmp]
  port :dc32K_tridcarr_abst_scan_in => [:dc32K_tridcarr, :abst_scan_in]
  port :time_scan_in_q => [:dc32K_tridcarr, :time_scan_in]
  port :repr_scan_in_q => [:dc32K_tridcarr, :repr_scan_in]
  port :dc32K_tridcarr_func_scan_in => [:dc32K_tridcarr, :func_scan_in]
  port [:dc32K_tridcarr, :abst_scan_out] => :dc32K_tridcarr_abst_scan_out
  port [:dc32K_tridcarr, :time_scan_out] => :time_scan_out_int
  port [:dc32K_tridcarr, :repr_scan_out] => :repr_scan_out_int
  port [:dc32K_tridcarr, :func_scan_out] => :dc32K_tridcarr_func_scan_out
  port :bolt_sl_thold_0 => [:dc32K_tridcarr, :lcb_bolt_sl_thold_0]
  port :bo_enable_2 => [:dc32K_tridcarr, :pc_bo_enable_2]
  port :pc_lq_bo_reset => [:dc32K_tridcarr, :pc_bo_reset]
  port :pc_lq_bo_unload => [:dc32K_tridcarr, :pc_bo_unload]
  port :pc_lq_bo_repair => [:dc32K_tridcarr, :pc_bo_repair]
  port :pc_lq_bo_shdata => [:dc32K_tridcarr, :pc_bo_shdata]
  port :pc_lq_bo_select => [:dc32K_tridcarr, :pc_bo_select]
  port [:dc32K_tridcarr, :bo_pc_failout] => :lq_pc_bo_fail
  port [:dc32K_tridcarr, :bo_pc_diagloop] => :lq_pc_bo_diagout
  port :mpw1_dc_b => [:dc32K_tridcarr, :tri_lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:dc32K_tridcarr, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr_dc => [:dc32K_tridcarr, :tri_lcb_delay_lclkr_dc]
  port :clkoff_dc_b => [:dc32K_tridcarr, :tri_lcb_clkoff_dc_b]
  port :tidn => [:dc32K_tridcarr, :tri_lcb_act_dis_dc]
  port :dcarr_wr_way => [:dc32K_tridcarr, :wr_way]
  port :dcarr_wr_addr => [:dc32K_tridcarr, :wr_addr]
  port :dcarr_wr_data_wabcd => [:dc32K_tridcarr, :data_in0]
  port :dcarr_wr_data_wefgh => [:dc32K_tridcarr, :data_in1]
  port :dcarr_rd_addr => [:dc32K_tridcarr, :rd_addr]
  port [:dc32K_tridcarr, :data_out] => :dcarr_rd_data

  instance :l1dcld, LqDataLd
  port :ex3_stg_act_q => [:l1dcld, :ex3_stg_act]
  port :ex4_stg_act_q => [:l1dcld, :ex4_stg_act]
  port :ctl_dat_ex3_opsize => [:l1dcld, :ctl_dat_ex3_opsize]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcld, :ctl_dat_ex3_le_ld_rotsel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcld, :ctl_dat_ex3_be_ld_rotsel]
  port :ctl_dat_ex3_algebraic => [:l1dcld, :ctl_dat_ex3_algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcld, :ctl_dat_ex3_le_alg_rotsel]
  port :ctl_dat_ex3_le_mode => [:l1dcld, :ctl_dat_ex3_le_mode]
  port :dcarr_rd_data => [:l1dcld, :dcarr_rd_data]
  port :stq7_byp_val_wabcd => [:l1dcld, :stq7_byp_val_wabcd]
  port :stq7_byp_val_wefgh => [:l1dcld, :stq7_byp_val_wefgh]
  port :stq7_byp_data_wabcd => [:l1dcld, :stq7_byp_data_wabcd]
  port :stq7_byp_data_wefgh => [:l1dcld, :stq7_byp_data_wefgh]
  port :stq8_byp_data_wabcd => [:l1dcld, :stq8_byp_data_wabcd]
  port :stq8_byp_data_wefgh => [:l1dcld, :stq8_byp_data_wefgh]
  port :stq_byp_val_wabcd => [:l1dcld, :stq_byp_val_wabcd]
  port :stq_byp_val_wefgh => [:l1dcld, :stq_byp_val_wefgh]
  port :ctl_dat_ex4_way_hit => [:l1dcld, :ctl_dat_ex4_way_hit]
  port :inj_dcache_parity_q => [:l1dcld, :inj_dcache_parity]
  port [:l1dcld, :dcarr_data_perr_way] => :dcarr_data_perr_way
  port [:l1dcld, :ex5_ld_hit_data] => :ex5_ld_hit_data
  port [:l1dcld, :stq6_rd_data_wa] => :stq6_rd_data_wa
  port [:l1dcld, :stq6_rd_data_wb] => :stq6_rd_data_wb
  port [:l1dcld, :stq6_rd_data_wc] => :stq6_rd_data_wc
  port [:l1dcld, :stq6_rd_data_wd] => :stq6_rd_data_wd
  port [:l1dcld, :stq6_rd_data_we] => :stq6_rd_data_we
  port [:l1dcld, :stq6_rd_data_wf] => :stq6_rd_data_wf
  port [:l1dcld, :stq6_rd_data_wg] => :stq6_rd_data_wg
  port [:l1dcld, :stq6_rd_data_wh] => :stq6_rd_data_wh
  port :vdd => [:l1dcld, :vdd]
  port :gnd => [:l1dcld, :gnd]
  port :clk => [:l1dcld, :clk]
  port :rst => [:l1dcld, :rst]
  port :sg_0 => [:l1dcld, :sg_0]
  port :func_sl_thold_0_b => [:l1dcld, :func_sl_thold_0_b]
  port :func_sl_force => [:l1dcld, :func_sl_force]
  port :func_nsl_thold_0_b => [:l1dcld, :func_nsl_thold_0_b]
  port :func_nsl_force => [:l1dcld, :func_nsl_force]
  port :d_mode_dc => [:l1dcld, :d_mode_dc]
  port :delay_lclkr_dc => [:l1dcld, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcld, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcld, :mpw2_dc_b]
  port :l1dcld_scan_in => [:l1dcld, :scan_in]
  port [:l1dcld, :scan_out] => :l1dcld_scan_out

  instance :inj_dcache_parity_reg, TriRlmlatchP
  port :vdd => [:inj_dcache_parity_reg, :vd]
  port :gnd => [:inj_dcache_parity_reg, :gd]
  port :clk => [:inj_dcache_parity_reg, :clk]
  port :rst => [:inj_dcache_parity_reg, :rst]
  port :tiup => [:inj_dcache_parity_reg, :act]
  port :func_sl_force => [:inj_dcache_parity_reg, :force_t]
  port :func_sl_thold_0_b => [:inj_dcache_parity_reg, :thold_b]
  port :d_mode_dc => [:inj_dcache_parity_reg, :d_mode]
  port :sg_0 => [:inj_dcache_parity_reg, :sg]
  port :delay_lclkr_dc => [:inj_dcache_parity_reg, :delay_lclkr]
  port :mpw1_dc_b => [:inj_dcache_parity_reg, :mpw1_b]
  port :mpw2_dc_b => [:inj_dcache_parity_reg, :mpw2_b]
  port :inj_dcache_parity_reg_scin => [:inj_dcache_parity_reg, :scin]
  port :inj_dcache_parity_d => [:inj_dcache_parity_reg, :din]
  port [:inj_dcache_parity_reg, :scout] => :inj_dcache_parity_reg_scout
  port [:inj_dcache_parity_reg, :dout] => :inj_dcache_parity_q

  instance :spr_xucr0_dcdis_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_dcdis_reg, :vd]
  port :gnd => [:spr_xucr0_dcdis_reg, :gd]
  port :clk => [:spr_xucr0_dcdis_reg, :clk]
  port :rst => [:spr_xucr0_dcdis_reg, :rst]
  port :tiup => [:spr_xucr0_dcdis_reg, :act]
  port :func_sl_force => [:spr_xucr0_dcdis_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_dcdis_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_dcdis_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_dcdis_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_dcdis_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_dcdis_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_dcdis_reg, :mpw2_b]
  port :spr_xucr0_dcdis_reg_scin => [:spr_xucr0_dcdis_reg, :scin]
  port :spr_xucr0_dcdis_d => [:spr_xucr0_dcdis_reg, :din]
  port [:spr_xucr0_dcdis_reg, :scout] => :spr_xucr0_dcdis_reg_scout
  port [:spr_xucr0_dcdis_reg, :dout] => :spr_xucr0_dcdis_q

  instance :stq5_rot_data_reg, TriRegk21
  port :vdd => [:stq5_rot_data_reg, :vd]
  port :gnd => [:stq5_rot_data_reg, :gd]
  port :clk => [:stq5_rot_data_reg, :clk]
  port :rst => [:stq5_rot_data_reg, :rst]
  port :stq4_stg_act_q => [:stq5_rot_data_reg, :act]
  port :func_nsl_force => [:stq5_rot_data_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_rot_data_reg, :thold_b]
  port :d_mode_dc => [:stq5_rot_data_reg, :d_mode]
  port :sg_0 => [:stq5_rot_data_reg, :sg]
  port :delay_lclkr_dc => [:stq5_rot_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_rot_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_rot_data_reg, :mpw2_b]
  port :stq5_rot_data_reg_scin => [:stq5_rot_data_reg, :scin]
  port :stq5_rot_data_d => [:stq5_rot_data_reg, :din]
  port [:stq5_rot_data_reg, :scout] => :stq5_rot_data_reg_scout
  port [:stq5_rot_data_reg, :dout] => :stq5_rot_data_q

  instance :stq6_rot_data_reg, TriRlmregP
  port :vdd => [:stq6_rot_data_reg, :vd]
  port :gnd => [:stq6_rot_data_reg, :gd]
  port :clk => [:stq6_rot_data_reg, :clk]
  port :rst => [:stq6_rot_data_reg, :rst]
  port :stq5_stg_act_q => [:stq6_rot_data_reg, :act]
  port :func_sl_force => [:stq6_rot_data_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_rot_data_reg, :thold_b]
  port :d_mode_dc => [:stq6_rot_data_reg, :d_mode]
  port :sg_0 => [:stq6_rot_data_reg, :sg]
  port :delay_lclkr_dc => [:stq6_rot_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_rot_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_rot_data_reg, :mpw2_b]
  port :stq6_rot_data_reg_scin => [:stq6_rot_data_reg, :scin]
  port :stq6_rot_data_d => [:stq6_rot_data_reg, :din]
  port [:stq6_rot_data_reg, :scout] => :stq6_rot_data_reg_scout
  port [:stq6_rot_data_reg, :dout] => :stq6_rot_data_q

  instance :ex2_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex2_stg_act_reg, :vd]
  port :gnd => [:ex2_stg_act_reg, :gd]
  port :clk => [:ex2_stg_act_reg, :clk]
  port :rst => [:ex2_stg_act_reg, :rst]
  port :tiup => [:ex2_stg_act_reg, :act]
  port :func_sl_force => [:ex2_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex2_stg_act_reg, :d_mode]
  port :sg_0 => [:ex2_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex2_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_stg_act_reg, :mpw2_b]
  port :ex2_stg_act_reg_scin => [:ex2_stg_act_reg, :scin]
  port :ex2_stg_act_d => [:ex2_stg_act_reg, :din]
  port [:ex2_stg_act_reg, :scout] => :ex2_stg_act_reg_scout
  port [:ex2_stg_act_reg, :dout] => :ex2_stg_act_q

  instance :ex3_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex3_stg_act_reg, :vd]
  port :gnd => [:ex3_stg_act_reg, :gd]
  port :clk => [:ex3_stg_act_reg, :clk]
  port :rst => [:ex3_stg_act_reg, :rst]
  port :tiup => [:ex3_stg_act_reg, :act]
  port :func_sl_force => [:ex3_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex3_stg_act_reg, :d_mode]
  port :sg_0 => [:ex3_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex3_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_stg_act_reg, :mpw2_b]
  port :ex3_stg_act_reg_scin => [:ex3_stg_act_reg, :scin]
  port :ex3_stg_act_d => [:ex3_stg_act_reg, :din]
  port [:ex3_stg_act_reg, :scout] => :ex3_stg_act_reg_scout
  port [:ex3_stg_act_reg, :dout] => :ex3_stg_act_q

  instance :ex4_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex4_stg_act_reg, :vd]
  port :gnd => [:ex4_stg_act_reg, :gd]
  port :clk => [:ex4_stg_act_reg, :clk]
  port :rst => [:ex4_stg_act_reg, :rst]
  port :tiup => [:ex4_stg_act_reg, :act]
  port :func_sl_force => [:ex4_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex4_stg_act_reg, :d_mode]
  port :sg_0 => [:ex4_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex4_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_stg_act_reg, :mpw2_b]
  port :ex4_stg_act_reg_scin => [:ex4_stg_act_reg, :scin]
  port :ex4_stg_act_d => [:ex4_stg_act_reg, :din]
  port [:ex4_stg_act_reg, :scout] => :ex4_stg_act_reg_scout
  port [:ex4_stg_act_reg, :dout] => :ex4_stg_act_q

  instance :stq2_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq2_stg_act_reg, :vd]
  port :gnd => [:stq2_stg_act_reg, :gd]
  port :clk => [:stq2_stg_act_reg, :clk]
  port :rst => [:stq2_stg_act_reg, :rst]
  port :tiup => [:stq2_stg_act_reg, :act]
  port :func_sl_force => [:stq2_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq2_stg_act_reg, :d_mode]
  port :sg_0 => [:stq2_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq2_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_stg_act_reg, :mpw2_b]
  port :stq2_stg_act_reg_scin => [:stq2_stg_act_reg, :scin]
  port :stq2_stg_act_d => [:stq2_stg_act_reg, :din]
  port [:stq2_stg_act_reg, :scout] => :stq2_stg_act_reg_scout
  port [:stq2_stg_act_reg, :dout] => :stq2_stg_act_q

  instance :stq3_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq3_stg_act_reg, :vd]
  port :gnd => [:stq3_stg_act_reg, :gd]
  port :clk => [:stq3_stg_act_reg, :clk]
  port :rst => [:stq3_stg_act_reg, :rst]
  port :tiup => [:stq3_stg_act_reg, :act]
  port :func_sl_force => [:stq3_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq3_stg_act_reg, :d_mode]
  port :sg_0 => [:stq3_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq3_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_stg_act_reg, :mpw2_b]
  port :stq3_stg_act_reg_scin => [:stq3_stg_act_reg, :scin]
  port :stq3_stg_act_d => [:stq3_stg_act_reg, :din]
  port [:stq3_stg_act_reg, :scout] => :stq3_stg_act_reg_scout
  port [:stq3_stg_act_reg, :dout] => :stq3_stg_act_q

  instance :stq4_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq4_stg_act_reg, :vd]
  port :gnd => [:stq4_stg_act_reg, :gd]
  port :clk => [:stq4_stg_act_reg, :clk]
  port :rst => [:stq4_stg_act_reg, :rst]
  port :tiup => [:stq4_stg_act_reg, :act]
  port :func_sl_force => [:stq4_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq4_stg_act_reg, :d_mode]
  port :sg_0 => [:stq4_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq4_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_stg_act_reg, :mpw2_b]
  port :stq4_stg_act_reg_scin => [:stq4_stg_act_reg, :scin]
  port :stq4_stg_act_d => [:stq4_stg_act_reg, :din]
  port [:stq4_stg_act_reg, :scout] => :stq4_stg_act_reg_scout
  port [:stq4_stg_act_reg, :dout] => :stq4_stg_act_q

  instance :stq5_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq5_stg_act_reg, :vd]
  port :gnd => [:stq5_stg_act_reg, :gd]
  port :clk => [:stq5_stg_act_reg, :clk]
  port :rst => [:stq5_stg_act_reg, :rst]
  port :tiup => [:stq5_stg_act_reg, :act]
  port :func_sl_force => [:stq5_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq5_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq5_stg_act_reg, :d_mode]
  port :sg_0 => [:stq5_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq5_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_stg_act_reg, :mpw2_b]
  port :stq5_stg_act_reg_scin => [:stq5_stg_act_reg, :scin]
  port :stq5_stg_act_d => [:stq5_stg_act_reg, :din]
  port [:stq5_stg_act_reg, :scout] => :stq5_stg_act_reg_scout
  port [:stq5_stg_act_reg, :dout] => :stq5_stg_act_q

  instance :abist0_reg, TriRlmregP44
  port :vdd => [:abist0_reg, :vd]
  port :gnd => [:abist0_reg, :gd]
  port :clk => [:abist0_reg, :clk]
  port :rst => [:abist0_reg, :rst]
  port :pc_lq_abist_ena_dc => [:abist0_reg, :act]
  port :abst_sl_force => [:abist0_reg, :force_t]
  port :abst_sl_thold_0_b => [:abist0_reg, :thold_b]
  port :d_mode_dc => [:abist0_reg, :d_mode]
  port :sg_0 => [:abist0_reg, :sg]
  port :delay_lclkr_dc => [:abist0_reg, :delay_lclkr]
  port :mpw1_dc_b => [:abist0_reg, :mpw1_b]
  port :mpw2_dc_b => [:abist0_reg, :mpw2_b]
  port :abist0_reg_scin => [:abist0_reg, :scin]
  port :abist0_reg_din => [:abist0_reg, :din]
  port [:abist0_reg, :scout] => :abist0_reg_scout
  port [:abist0_reg, :dout] => :abist0_reg_dout

  instance :perv_2to1_reg, TriPlat45
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat45
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_sl, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor_func_sl, :thold]
  port :sg_0 => [:perv_lcbor_func_sl, :sg]
  port :tidn => [:perv_lcbor_func_sl, :act_dis]
  port [:perv_lcbor_func_sl, :force_t] => :func_sl_force
  port [:perv_lcbor_func_sl, :thold_b] => :func_sl_thold_0_b

  instance :perv_lcbor_func_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_nsl, :clkoff_b]
  port :func_nsl_thold_0 => [:perv_lcbor_func_nsl, :thold]
  port :fce_0 => [:perv_lcbor_func_nsl, :sg]
  port :tidn => [:perv_lcbor_func_nsl, :act_dis]
  port [:perv_lcbor_func_nsl, :force_t] => :func_nsl_force
  port [:perv_lcbor_func_nsl, :thold_b] => :func_nsl_thold_0_b

  instance :perv_lcbor_abst_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_abst_sl, :clkoff_b]
  port :abst_sl_thold_0 => [:perv_lcbor_abst_sl, :thold]
  port :sg_0 => [:perv_lcbor_abst_sl, :sg]
  port :tidn => [:perv_lcbor_abst_sl, :act_dis]
  port [:perv_lcbor_abst_sl, :force_t] => :abst_sl_force
  port [:perv_lcbor_abst_sl, :thold_b] => :abst_sl_thold_0_b

  instance :perv_abst_stg, TriSlatScan7
  port :vdd => [:perv_abst_stg, :vd]
  port :gnd => [:perv_abst_stg, :gd]
  port :abst_slat_d2clk => [:perv_abst_stg, :dclk]
  port :abst_slat_lclk => [:perv_abst_stg, :lclk]
  port :perv_abst_stg_scan_in => [:perv_abst_stg, :scan_in]
  port [:perv_abst_stg, :scan_out] => :perv_abst_stg_scan_out
  port [:perv_abst_stg, :q] => :abst_scan_q
  port [:perv_abst_stg, :q_b] => :abst_scan_q_b

  instance :perv_time_stg, TriSlatScan
  port :vdd => [:perv_time_stg, :vd]
  port :gnd => [:perv_time_stg, :gd]
  port :time_slat_d2clk => [:perv_time_stg, :dclk]
  port :time_slat_lclk => [:perv_time_stg, :lclk]
  port :perv_time_stg_scan_in => [:perv_time_stg, :scan_in]
  port [:perv_time_stg, :scan_out] => :perv_time_stg_scan_out
  port [:perv_time_stg, :q] => :time_scan_q
  port [:perv_time_stg, :q_b] => :time_scan_q_b

  instance :perv_repr_stg, TriSlatScan
  port :vdd => [:perv_repr_stg, :vd]
  port :gnd => [:perv_repr_stg, :gd]
  port :repr_slat_d2clk => [:perv_repr_stg, :dclk]
  port :repr_slat_lclk => [:perv_repr_stg, :lclk]
  port :perv_repr_stg_scan_in => [:perv_repr_stg, :scan_in]
  port [:perv_repr_stg, :scan_out] => :perv_repr_stg_scan_out
  port [:perv_repr_stg, :q] => :repr_scan_q
  port [:perv_repr_stg, :q_b] => :repr_scan_q_b

  instance :perv_func_stg, TriSlatScan43
  port :vdd => [:perv_func_stg, :vd]
  port :gnd => [:perv_func_stg, :gd]
  port :func_slat_d2clk => [:perv_func_stg, :dclk]
  port :func_slat_lclk => [:perv_func_stg, :lclk]
  port :perv_func_stg_scan_in => [:perv_func_stg, :scan_in]
  port [:perv_func_stg, :scan_out] => :perv_func_stg_scan_out
  port [:perv_func_stg, :q] => :func_scan_q
  port [:perv_func_stg, :q_b] => :func_scan_q_b

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = (((reduce_or(abst_scan_q) | reduce_or(abst_scan_q_b)) | reduce_or(time_scan_q)) | reduce_or(time_scan_q_b))
    unused <= ((((_unused_1 | reduce_or(repr_scan_q)) | reduce_or(repr_scan_q_b)) | reduce_or(func_scan_q)) | reduce_or(func_scan_q_b))
    ex2_stg_act_d <= ctl_dat_ex1_data_act
    ex3_stg_act_d <= ex2_stg_act_q
    ex4_stg_act_d <= ex3_stg_act_q
    stq1_stg_act <= lsq_dat_stq1_stg_act
    stq2_stg_act_d <= stq1_stg_act
    stq3_stg_act_d <= (stq2_stg_act_q & (~lsq_dat_stq2_blk_req))
    stq4_stg_act_d <= stq3_stg_act_q
    stq5_stg_act_d <= stq4_stg_act_q
    spr_xucr0_dcdis_d <= xu_lq_spr_xucr0_dcdis
    inj_dcache_parity_d <= pc_lq_inj_dcache_parity
    stq5_rot_data_d <= stq4_rot_data
    stq6_rot_data_d <= stq5_rot_data_q
    dat_ctl_dcarr_perr_way <= dcarr_data_perr_way
    dat_ctl_ex5_load_data <= ex5_ld_hit_data
    dat_ctl_stq6_axu_data <= stq6_rot_data_q
    abst_scan_out <= (abst_scan_out_q & an_ac_scan_dis_dc_b.replicate(4))
    time_scan_out <= (time_scan_out_q & an_ac_scan_dis_dc_b)
    repr_scan_out <= (repr_scan_out_q & an_ac_scan_dis_dc_b)
    func_scan_out <= (func_scan_out_q & an_ac_scan_dis_dc_b.replicate(7))
    slat_force <= sg_0
    abst_slat_thold_b <= (~abst_sl_thold_0)
    time_slat_thold_b <= (~time_sl_thold_0)
    repr_slat_thold_b <= (~repr_sl_thold_0)
    func_slat_thold_b <= (~func_sl_thold_0)
    abst_slat_lclk <= lit(0, width: 1)
    abst_slat_d2clk <= lit(0, width: 1)
    time_slat_lclk <= lit(0, width: 1)
    time_slat_d2clk <= lit(0, width: 1)
    repr_slat_lclk <= lit(0, width: 1)
    repr_slat_d2clk <= lit(0, width: 1)
    func_slat_lclk <= lit(0, width: 1)
    func_slat_d2clk <= lit(0, width: 1)
    _siv_2 = cat(
      spr_xucr0_dcdis_reg_scout, stq6_rot_data_reg_scout, ex2_stg_act_reg_scout,
      ex3_stg_act_reg_scout, ex4_stg_act_reg_scout, stq2_stg_act_reg_scout, stq3_stg_act_reg_scout,
      stq4_stg_act_reg_scout, stq5_stg_act_reg_scout, stq5_rot_data_reg_scout
    )
    siv <= cat(_siv_2, func_scan_in_q_1_1)
    abist_siv <= cat(abist0_reg_scout, abst_scan_in_q[3])
    l1dcst_scan_in <= func_scan_in_q_0_0
    dc32K_tridcarr_abst_scan_in <= cat(abist0_reg_scout[28], abst_scan_in_q[2], abst_scan_in_q[1], abst_scan_in_q[0])
    dc32K_tridcarr_func_scan_in <= cat(func_scan_in_q_5_5, func_scan_in_q_4_4, func_scan_in_q_3_3, func_scan_in_q_2_2)
    dat_scan_out_int <= dc32K_tridcarr_func_scan_out
    l1dcld_scan_in <= cat(func_scan_in_q_6_6, dat_scan_out_int)
    inj_dcache_parity_reg_scin <= spr_xucr0_dcdis_reg_scout
    spr_xucr0_dcdis_reg_scin <= stq6_rot_data_reg_scout[63]
    stq5_rot_data_reg_scin <= cat(stq5_rot_data_reg_scout[62..0], func_scan_in_q_1_1)
    stq6_rot_data_reg_scin <= cat(stq6_rot_data_reg_scout[62..0], ex2_stg_act_reg_scout)
    ex2_stg_act_reg_scin <= ex3_stg_act_reg_scout
    ex3_stg_act_reg_scin <= ex4_stg_act_reg_scout
    ex4_stg_act_reg_scin <= stq2_stg_act_reg_scout
    stq2_stg_act_reg_scin <= stq3_stg_act_reg_scout
    stq3_stg_act_reg_scin <= stq4_stg_act_reg_scout
    stq4_stg_act_reg_scin <= stq5_stg_act_reg_scout
    stq5_stg_act_reg_scin <= stq5_rot_data_reg_scout[63]
    abist0_reg_scin <= cat(abist0_reg_scout[27..0], abst_scan_in_q[3])
    abist0_reg_din <= cat(
      pc_lq_abist_g8t_bw_0, pc_lq_abist_g8t_bw_1, pc_lq_abist_di_0, pc_lq_abist_wl256_comp_ena,
      pc_lq_abist_g8t_dcomp, pc_lq_abist_raddr_0, pc_lq_abist_waddr_0, pc_lq_abist_g8t_wenb,
      pc_lq_abist_g8t1p_renb_0
    )
    pc_lq_abist_g8t1p_renb_0_q <= abist0_reg_dout[0]
    pc_lq_abist_g8t_wenb_q <= abist0_reg_dout[1]
    pc_lq_abist_waddr_0_q <= abist0_reg_dout[9..2]
    pc_lq_abist_raddr_0_q <= abist0_reg_dout[17..10]
    pc_lq_abist_g8t_dcomp_q <= abist0_reg_dout[21..18]
    pc_lq_abist_wl256_comp_ena_q <= abist0_reg_dout[22]
    pc_lq_abist_di_0_q <= abist0_reg_dout[26..23]
    pc_lq_abist_g8t_bw_1_q <= abist0_reg_dout[27]
    pc_lq_abist_g8t_bw_0_q <= abist0_reg_dout[28]
    perv_2to1_reg_din <= cat(
      func_nsl_thold_2, func_sl_thold_2, ary_nsl_thold_2, abst_sl_thold_2, time_sl_thold_2,
      repr_sl_thold_2, bolt_sl_thold_2, sg_2, fce_2
    )
    fce_1 <= perv_2to1_reg_q[0]
    sg_1 <= perv_2to1_reg_q[1]
    bolt_sl_thold_1 <= perv_2to1_reg_q[2]
    repr_sl_thold_1 <= perv_2to1_reg_q[3]
    time_sl_thold_1 <= perv_2to1_reg_q[4]
    abst_sl_thold_1 <= perv_2to1_reg_q[5]
    ary_nsl_thold_1 <= perv_2to1_reg_q[6]
    func_sl_thold_1 <= perv_2to1_reg_q[7]
    func_nsl_thold_1 <= perv_2to1_reg_q[8]
    perv_1to0_reg_din <= cat(
      func_nsl_thold_1, func_sl_thold_1, ary_nsl_thold_1, abst_sl_thold_1, time_sl_thold_1,
      repr_sl_thold_1, bolt_sl_thold_1, sg_1, fce_1
    )
    fce_0 <= perv_1to0_reg_q[0]
    sg_0 <= perv_1to0_reg_q[1]
    bolt_sl_thold_0 <= perv_1to0_reg_q[2]
    repr_sl_thold_0 <= perv_1to0_reg_q[3]
    time_sl_thold_0 <= perv_1to0_reg_q[4]
    abst_sl_thold_0 <= perv_1to0_reg_q[5]
    ary_nsl_thold_0 <= perv_1to0_reg_q[6]
    func_sl_thold_0 <= perv_1to0_reg_q[7]
    func_nsl_thold_0 <= perv_1to0_reg_q[8]
    perv_abst_stg_scan_in <= cat(abst_scan_in, abst_scan_out_int)
    abst_scan_out_q <= perv_abst_stg_scan_out[3..0]
    abst_scan_in_q <= perv_abst_stg_scan_out[7..4]
    perv_time_stg_scan_in <= cat(time_scan_in, time_scan_out_int)
    time_scan_out_q <= perv_time_stg_scan_out[0]
    time_scan_in_q <= perv_time_stg_scan_out[1]
    perv_repr_stg_scan_in <= cat(repr_scan_in, repr_scan_out_int)
    repr_scan_out_q <= perv_repr_stg_scan_out[0]
    repr_scan_in_q <= perv_repr_stg_scan_out[1]
    perv_func_stg_scan_in <= cat(
      func_scan_in[6], func_scan_in[5], func_scan_in[4], func_scan_in[3], func_scan_in[2],
      func_scan_in[1], func_scan_in[0], l1dcld_scan_out[4], l1dcld_scan_out[3], l1dcld_scan_out[2],
      l1dcld_scan_out[1], l1dcld_scan_out[0], func_scan_out_int_1_1, l1dcst_scan_out
    )
    func_scan_out_int_1_1 <= inj_dcache_parity_reg_scout
    func_scan_out_int <= cat(l1dcld_scan_out, func_scan_out_int_1_1, l1dcst_scan_out)
    abst_scan_out_int_0_0 <= dc32K_tridcarr_abst_scan_out[0]
    abst_scan_out_int_1_1 <= dc32K_tridcarr_abst_scan_out[1]
    abst_scan_out_int_2_2 <= dc32K_tridcarr_abst_scan_out[2]
    abst_scan_out_int_3_3 <= abist_sov_29_29
    abst_scan_out_int <= cat(abst_scan_out_int_3_3, abst_scan_out_int_2_2, abst_scan_out_int_1_1, abst_scan_out_int_0_0)
    abist_sov_29_29 <= dc32K_tridcarr_abst_scan_out[3]
    abist_sov <= cat(abist_sov_29_29, abist0_reg_scout)
    sov <= cat(
      inj_dcache_parity_reg_scout, spr_xucr0_dcdis_reg_scout, stq6_rot_data_reg_scout,
      ex2_stg_act_reg_scout, ex3_stg_act_reg_scout, ex4_stg_act_reg_scout, stq2_stg_act_reg_scout,
      stq3_stg_act_reg_scout, stq4_stg_act_reg_scout, stq5_stg_act_reg_scout, stq5_rot_data_reg_scout
    )
    func_scan_out_q_0_0 <= perv_func_stg_scan_out[0]
    func_scan_out_q_1_1 <= perv_func_stg_scan_out[1]
    func_scan_out_q_2_2 <= perv_func_stg_scan_out[2]
    func_scan_out_q_3_3 <= perv_func_stg_scan_out[3]
    func_scan_out_q_4_4 <= perv_func_stg_scan_out[4]
    func_scan_out_q_5_5 <= perv_func_stg_scan_out[5]
    func_scan_out_q_6_6 <= perv_func_stg_scan_out[6]
    func_scan_out_q <= cat(
      func_scan_out_q_6_6, func_scan_out_q_5_5, func_scan_out_q_4_4, func_scan_out_q_3_3,
      func_scan_out_q_2_2, func_scan_out_q_1_1, func_scan_out_q_0_0
    )
    func_scan_in_q_0_0 <= perv_func_stg_scan_out[7]
    func_scan_in_q_1_1 <= perv_func_stg_scan_out[8]
    func_scan_in_q_2_2 <= perv_func_stg_scan_out[9]
    func_scan_in_q_3_3 <= perv_func_stg_scan_out[10]
    func_scan_in_q_4_4 <= perv_func_stg_scan_out[11]
    func_scan_in_q_5_5 <= perv_func_stg_scan_out[12]
    func_scan_in_q_6_6 <= perv_func_stg_scan_out[13]
    func_scan_in_q <= cat(
      func_scan_in_q_6_6, func_scan_in_q_5_5, func_scan_in_q_4_4, func_scan_in_q_3_3,
      func_scan_in_q_2_2, func_scan_in_q_1_1, func_scan_in_q_0_0
    )
  end
end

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
# //  Description:  XU LSU L1 Data Directory Tag Wrapper
# //*****************************************************************************
#
# // ##########################################################################################
# // Tag Compare
# // 1) Contains an Array of Tags
# // 2) Updates Tag on Reload
# // 3) Contains Hit Logic
# // 4) Outputs Way Hit indicators
# // ##########################################################################################

# dev/verilog/work/lq_dir_tag.v:44 (fixed configuration)
class LqDirTag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_dir_tag"
  end

  input :dcc_dir_binv3_ex3_stg_act
  input :dcc_dir_stq1_stg_act
  input :dcc_dir_stq2_stg_act
  input :dcc_dir_stq3_stg_act
  input :rel_way_upd_a
  input :rel_way_upd_b
  input :rel_way_upd_c
  input :rel_way_upd_d
  input :rel_way_upd_e
  input :rel_way_upd_f
  input :rel_way_upd_g
  input :rel_way_upd_h
  input :dcc_dir_ex2_binv_val
  input :spr_xucr0_dcdis
  input :dcc_dir_ex4_p_addr, width: 30
  input :dcc_dir_ex3_ddir_acc
  input :lsq_ctl_stq1_addr, width: 36
  input :stq2_ddir_acc
  input :pc_lq_inj_dcachedir_ldp_parity
  input :pc_lq_inj_dcachedir_stp_parity
  input :dir_arr_rd_data0, width: 272
  input :dir_arr_rd_data1, width: 272
  output :dir_arr_wr_way, width: 8
  output :dir_arr_wr_addr, width: 6
  output :dir_arr_wr_data, width: 34
  output :ex4_way_cmp_a
  output :ex4_way_cmp_b
  output :ex4_way_cmp_c
  output :ex4_way_cmp_d
  output :ex4_way_cmp_e
  output :ex4_way_cmp_f
  output :ex4_way_cmp_g
  output :ex4_way_cmp_h
  output :ex4_tag_perr_way, width: 8
  output :dir_dcc_ex4_way_tag_a, width: 30
  output :dir_dcc_ex4_way_tag_b, width: 30
  output :dir_dcc_ex4_way_tag_c, width: 30
  output :dir_dcc_ex4_way_tag_d, width: 30
  output :dir_dcc_ex4_way_tag_e, width: 30
  output :dir_dcc_ex4_way_tag_f, width: 30
  output :dir_dcc_ex4_way_tag_g, width: 30
  output :dir_dcc_ex4_way_tag_h, width: 30
  output :dir_dcc_ex4_way_par_a, width: 4
  output :dir_dcc_ex4_way_par_b, width: 4
  output :dir_dcc_ex4_way_par_c, width: 4
  output :dir_dcc_ex4_way_par_d, width: 4
  output :dir_dcc_ex4_way_par_e, width: 4
  output :dir_dcc_ex4_way_par_f, width: 4
  output :dir_dcc_ex4_way_par_g, width: 4
  output :dir_dcc_ex4_way_par_h, width: 4
  output :stq3_way_cmp_a
  output :stq3_way_cmp_b
  output :stq3_way_cmp_c
  output :stq3_way_cmp_d
  output :stq3_way_cmp_e
  output :stq3_way_cmp_f
  output :stq3_way_cmp_g
  output :stq3_way_cmp_h
  output :stq3_tag_way_perr, width: 8
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_slp_sl_thold_0_b
  input :func_slp_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :arr_wr_addr, width: 6
  wire :arr_wr_data, width: 30
  wire :p0_way_cmp_a
  wire :p0_way_cmp_b
  wire :p0_way_cmp_c
  wire :p0_way_cmp_d
  wire :p0_way_cmp_e
  wire :p0_way_cmp_f
  wire :p0_way_cmp_g
  wire :p0_way_cmp_h
  wire :p1_way_cmp_a
  wire :p1_way_cmp_b
  wire :p1_way_cmp_c
  wire :p1_way_cmp_d
  wire :p1_way_cmp_e
  wire :p1_way_cmp_f
  wire :p1_way_cmp_g
  wire :p1_way_cmp_h
  wire :ex3_binv_val_d
  wire :ex3_binv_val_q
  wire :p0_way_tag_a, width: 30
  wire :p0_way_tag_b, width: 30
  wire :p0_way_tag_c, width: 30
  wire :p0_way_tag_d, width: 30
  wire :p0_way_tag_e, width: 30
  wire :p0_way_tag_f, width: 30
  wire :p0_way_tag_g, width: 30
  wire :p0_way_tag_h, width: 30
  wire :p1_way_tag_a, width: 30
  wire :p1_way_tag_b, width: 30
  wire :p1_way_tag_c, width: 30
  wire :p1_way_tag_d, width: 30
  wire :p1_way_tag_e, width: 30
  wire :p1_way_tag_f, width: 30
  wire :p1_way_tag_g, width: 30
  wire :p1_way_tag_h, width: 30
  wire :inj_ddir_ldp_parity_d
  wire :inj_ddir_ldp_parity_q
  wire :inj_ddir_stp_parity_d
  wire :inj_ddir_stp_parity_q
  wire :stq2_addr_d, width: 36
  wire :stq2_addr_q, width: 36
  wire :stq3_addr_d, width: 36
  wire :stq3_addr_q, width: 36
  wire :stq4_addr_d, width: 36
  wire :stq4_addr_q, width: 36
  wire :p0_par_err_det_a
  wire :p0_par_err_det_b
  wire :p0_par_err_det_c
  wire :p0_par_err_det_d
  wire :p0_par_err_det_e
  wire :p0_par_err_det_f
  wire :p0_par_err_det_g
  wire :p0_par_err_det_h
  wire :p1_par_err_det_a
  wire :p1_par_err_det_b
  wire :p1_par_err_det_c
  wire :p1_par_err_det_d
  wire :p1_par_err_det_e
  wire :p1_par_err_det_f
  wire :p1_par_err_det_g
  wire :p1_par_err_det_h
  wire :p0_way_par_a, width: 4
  wire :p0_way_par_b, width: 4
  wire :p0_way_par_c, width: 4
  wire :p0_way_par_d, width: 4
  wire :p0_way_par_e, width: 4
  wire :p0_way_par_f, width: 4
  wire :p0_way_par_g, width: 4
  wire :p0_way_par_h, width: 4
  wire :ex4_en_par_chk_d, width: 8
  wire :ex4_en_par_chk_q, width: 8
  wire :ex4_perr_det_a
  wire :ex4_perr_det_b
  wire :ex4_perr_det_c
  wire :ex4_perr_det_d
  wire :ex4_perr_det_e
  wire :ex4_perr_det_f
  wire :ex4_perr_det_g
  wire :ex4_perr_det_h
  wire :stq3_en_par_chk_d, width: 8
  wire :stq3_en_par_chk_q, width: 8
  wire :stq3_perr_det_a
  wire :stq3_perr_det_b
  wire :stq3_perr_det_c
  wire :stq3_perr_det_d
  wire :stq3_perr_det_e
  wire :stq3_perr_det_f
  wire :stq3_perr_det_g
  wire :stq3_perr_det_h
  wire :tiup
  wire :siv, width: 127
  wire :sov, width: 127
  wire :ex3_binv_val_reg_scin
  wire :ex3_binv_val_reg_scout
  wire :inj_ddir_ldp_parity_reg_scin
  wire :inj_ddir_ldp_parity_reg_scout
  wire :inj_ddir_stp_parity_reg_scin
  wire :inj_ddir_stp_parity_reg_scout
  wire :stq2_addr_reg_scin, width: 36
  wire :stq2_addr_reg_scout, width: 36
  wire :stq3_addr_reg_scin, width: 36
  wire :stq3_addr_reg_scout, width: 36
  wire :stq4_addr_reg_scin, width: 36
  wire :stq4_addr_reg_scout, width: 36
  wire :ex4_en_par_chk_reg_scin, width: 8
  wire :ex4_en_par_chk_reg_scout, width: 8
  wire :stq3_en_par_chk_reg_scin, width: 8
  wire :stq3_en_par_chk_reg_scout, width: 8
  wire :ex4_en_par_chk_d_0_0
  wire :ex4_en_par_chk_d_1_1
  wire :ex4_en_par_chk_d_2_2
  wire :ex4_en_par_chk_d_3_3
  wire :ex4_en_par_chk_d_4_4
  wire :ex4_en_par_chk_d_5_5
  wire :ex4_en_par_chk_d_6_6
  wire :ex4_en_par_chk_d_7_7
  wire :stq3_en_par_chk_d_0_0
  wire :stq3_en_par_chk_d_1_1
  wire :stq3_en_par_chk_d_2_2
  wire :stq3_en_par_chk_d_3_3
  wire :stq3_en_par_chk_d_4_4
  wire :stq3_en_par_chk_d_5_5
  wire :stq3_en_par_chk_d_6_6
  wire :stq3_en_par_chk_d_7_7

  instance :l1dcta, LqDirTagArr
  port :arr_wr_data => [:l1dcta, :wdata]
  port :dir_arr_rd_data0 => [:l1dcta, :dir_arr_rd_data0]
  port :dir_arr_rd_data1 => [:l1dcta, :dir_arr_rd_data1]
  port :inj_ddir_ldp_parity_q => [:l1dcta, :inj_ddir_p0_parity]
  port :inj_ddir_stp_parity_q => [:l1dcta, :inj_ddir_p1_parity]
  port [:l1dcta, :dir_arr_wr_data] => :dir_arr_wr_data
  port [:l1dcta, :p0_way_tag_a] => :p0_way_tag_a
  port [:l1dcta, :p0_way_tag_b] => :p0_way_tag_b
  port [:l1dcta, :p0_way_tag_c] => :p0_way_tag_c
  port [:l1dcta, :p0_way_tag_d] => :p0_way_tag_d
  port [:l1dcta, :p0_way_tag_e] => :p0_way_tag_e
  port [:l1dcta, :p0_way_tag_f] => :p0_way_tag_f
  port [:l1dcta, :p0_way_tag_g] => :p0_way_tag_g
  port [:l1dcta, :p0_way_tag_h] => :p0_way_tag_h
  port [:l1dcta, :p1_way_tag_a] => :p1_way_tag_a
  port [:l1dcta, :p1_way_tag_b] => :p1_way_tag_b
  port [:l1dcta, :p1_way_tag_c] => :p1_way_tag_c
  port [:l1dcta, :p1_way_tag_d] => :p1_way_tag_d
  port [:l1dcta, :p1_way_tag_e] => :p1_way_tag_e
  port [:l1dcta, :p1_way_tag_f] => :p1_way_tag_f
  port [:l1dcta, :p1_way_tag_g] => :p1_way_tag_g
  port [:l1dcta, :p1_way_tag_h] => :p1_way_tag_h
  port [:l1dcta, :p0_way_par_a] => :p0_way_par_a
  port [:l1dcta, :p0_way_par_b] => :p0_way_par_b
  port [:l1dcta, :p0_way_par_c] => :p0_way_par_c
  port [:l1dcta, :p0_way_par_d] => :p0_way_par_d
  port [:l1dcta, :p0_way_par_e] => :p0_way_par_e
  port [:l1dcta, :p0_way_par_f] => :p0_way_par_f
  port [:l1dcta, :p0_way_par_g] => :p0_way_par_g
  port [:l1dcta, :p0_way_par_h] => :p0_way_par_h
  port [:l1dcta, :p0_par_err_det_a] => :p0_par_err_det_a
  port [:l1dcta, :p0_par_err_det_b] => :p0_par_err_det_b
  port [:l1dcta, :p0_par_err_det_c] => :p0_par_err_det_c
  port [:l1dcta, :p0_par_err_det_d] => :p0_par_err_det_d
  port [:l1dcta, :p0_par_err_det_e] => :p0_par_err_det_e
  port [:l1dcta, :p0_par_err_det_f] => :p0_par_err_det_f
  port [:l1dcta, :p0_par_err_det_g] => :p0_par_err_det_g
  port [:l1dcta, :p0_par_err_det_h] => :p0_par_err_det_h
  port [:l1dcta, :p1_par_err_det_a] => :p1_par_err_det_a
  port [:l1dcta, :p1_par_err_det_b] => :p1_par_err_det_b
  port [:l1dcta, :p1_par_err_det_c] => :p1_par_err_det_c
  port [:l1dcta, :p1_par_err_det_d] => :p1_par_err_det_d
  port [:l1dcta, :p1_par_err_det_e] => :p1_par_err_det_e
  port [:l1dcta, :p1_par_err_det_f] => :p1_par_err_det_f
  port [:l1dcta, :p1_par_err_det_g] => :p1_par_err_det_g
  port [:l1dcta, :p1_par_err_det_h] => :p1_par_err_det_h

  instance :ex3_binv_val_reg, TriRlmlatchP
  port :vdd => [:ex3_binv_val_reg, :vd]
  port :gnd => [:ex3_binv_val_reg, :gd]
  port :clk => [:ex3_binv_val_reg, :clk]
  port :rst => [:ex3_binv_val_reg, :rst]
  port :tiup => [:ex3_binv_val_reg, :act]
  port :func_slp_sl_force => [:ex3_binv_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex3_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_binv_val_reg, :d_mode]
  port :sg_0 => [:ex3_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_binv_val_reg, :mpw2_b]
  port :ex3_binv_val_reg_scin => [:ex3_binv_val_reg, :scin]
  port :ex3_binv_val_d => [:ex3_binv_val_reg, :din]
  port [:ex3_binv_val_reg, :scout] => :ex3_binv_val_reg_scout
  port [:ex3_binv_val_reg, :dout] => :ex3_binv_val_q

  instance :inj_ddir_ldp_parity_reg, TriRlmlatchP
  port :vdd => [:inj_ddir_ldp_parity_reg, :vd]
  port :gnd => [:inj_ddir_ldp_parity_reg, :gd]
  port :clk => [:inj_ddir_ldp_parity_reg, :clk]
  port :rst => [:inj_ddir_ldp_parity_reg, :rst]
  port :tiup => [:inj_ddir_ldp_parity_reg, :act]
  port :func_sl_force => [:inj_ddir_ldp_parity_reg, :force_t]
  port :func_sl_thold_0_b => [:inj_ddir_ldp_parity_reg, :thold_b]
  port :d_mode_dc => [:inj_ddir_ldp_parity_reg, :d_mode]
  port :sg_0 => [:inj_ddir_ldp_parity_reg, :sg]
  port :delay_lclkr_dc => [:inj_ddir_ldp_parity_reg, :delay_lclkr]
  port :mpw1_dc_b => [:inj_ddir_ldp_parity_reg, :mpw1_b]
  port :mpw2_dc_b => [:inj_ddir_ldp_parity_reg, :mpw2_b]
  port :inj_ddir_ldp_parity_reg_scin => [:inj_ddir_ldp_parity_reg, :scin]
  port :inj_ddir_ldp_parity_d => [:inj_ddir_ldp_parity_reg, :din]
  port [:inj_ddir_ldp_parity_reg, :scout] => :inj_ddir_ldp_parity_reg_scout
  port [:inj_ddir_ldp_parity_reg, :dout] => :inj_ddir_ldp_parity_q

  instance :inj_ddir_stp_parity_reg, TriRlmlatchP
  port :vdd => [:inj_ddir_stp_parity_reg, :vd]
  port :gnd => [:inj_ddir_stp_parity_reg, :gd]
  port :clk => [:inj_ddir_stp_parity_reg, :clk]
  port :rst => [:inj_ddir_stp_parity_reg, :rst]
  port :tiup => [:inj_ddir_stp_parity_reg, :act]
  port :func_sl_force => [:inj_ddir_stp_parity_reg, :force_t]
  port :func_sl_thold_0_b => [:inj_ddir_stp_parity_reg, :thold_b]
  port :d_mode_dc => [:inj_ddir_stp_parity_reg, :d_mode]
  port :sg_0 => [:inj_ddir_stp_parity_reg, :sg]
  port :delay_lclkr_dc => [:inj_ddir_stp_parity_reg, :delay_lclkr]
  port :mpw1_dc_b => [:inj_ddir_stp_parity_reg, :mpw1_b]
  port :mpw2_dc_b => [:inj_ddir_stp_parity_reg, :mpw2_b]
  port :inj_ddir_stp_parity_reg_scin => [:inj_ddir_stp_parity_reg, :scin]
  port :inj_ddir_stp_parity_d => [:inj_ddir_stp_parity_reg, :din]
  port [:inj_ddir_stp_parity_reg, :scout] => :inj_ddir_stp_parity_reg_scout
  port [:inj_ddir_stp_parity_reg, :dout] => :inj_ddir_stp_parity_q

  instance :stq2_addr_reg, TriRlmregP48
  port :vdd => [:stq2_addr_reg, :vd]
  port :gnd => [:stq2_addr_reg, :gd]
  port :clk => [:stq2_addr_reg, :clk]
  port :rst => [:stq2_addr_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:stq2_addr_reg, :act]
  port :func_sl_force => [:stq2_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_addr_reg, :thold_b]
  port :d_mode_dc => [:stq2_addr_reg, :d_mode]
  port :sg_0 => [:stq2_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq2_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_addr_reg, :mpw2_b]
  port :stq2_addr_reg_scin => [:stq2_addr_reg, :scin]
  port :stq2_addr_d => [:stq2_addr_reg, :din]
  port [:stq2_addr_reg, :scout] => :stq2_addr_reg_scout
  port [:stq2_addr_reg, :dout] => :stq2_addr_q

  instance :stq3_addr_reg, TriRlmregP48
  port :vdd => [:stq3_addr_reg, :vd]
  port :gnd => [:stq3_addr_reg, :gd]
  port :clk => [:stq3_addr_reg, :clk]
  port :rst => [:stq3_addr_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:stq3_addr_reg, :act]
  port :func_sl_force => [:stq3_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_addr_reg, :thold_b]
  port :d_mode_dc => [:stq3_addr_reg, :d_mode]
  port :sg_0 => [:stq3_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq3_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_addr_reg, :mpw2_b]
  port :stq3_addr_reg_scin => [:stq3_addr_reg, :scin]
  port :stq3_addr_d => [:stq3_addr_reg, :din]
  port [:stq3_addr_reg, :scout] => :stq3_addr_reg_scout
  port [:stq3_addr_reg, :dout] => :stq3_addr_q

  instance :stq4_addr_reg, TriRlmregP48
  port :vdd => [:stq4_addr_reg, :vd]
  port :gnd => [:stq4_addr_reg, :gd]
  port :clk => [:stq4_addr_reg, :clk]
  port :rst => [:stq4_addr_reg, :rst]
  port :dcc_dir_stq3_stg_act => [:stq4_addr_reg, :act]
  port :func_sl_force => [:stq4_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_addr_reg, :thold_b]
  port :d_mode_dc => [:stq4_addr_reg, :d_mode]
  port :sg_0 => [:stq4_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq4_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_addr_reg, :mpw2_b]
  port :stq4_addr_reg_scin => [:stq4_addr_reg, :scin]
  port :stq4_addr_d => [:stq4_addr_reg, :din]
  port [:stq4_addr_reg, :scout] => :stq4_addr_reg_scout
  port [:stq4_addr_reg, :dout] => :stq4_addr_q

  instance :ex4_en_par_chk_reg, TriRlmregP16
  port :vdd => [:ex4_en_par_chk_reg, :vd]
  port :gnd => [:ex4_en_par_chk_reg, :gd]
  port :clk => [:ex4_en_par_chk_reg, :clk]
  port :rst => [:ex4_en_par_chk_reg, :rst]
  port :tiup => [:ex4_en_par_chk_reg, :act]
  port :func_slp_sl_force => [:ex4_en_par_chk_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex4_en_par_chk_reg, :thold_b]
  port :d_mode_dc => [:ex4_en_par_chk_reg, :d_mode]
  port :sg_0 => [:ex4_en_par_chk_reg, :sg]
  port :delay_lclkr_dc => [:ex4_en_par_chk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_en_par_chk_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_en_par_chk_reg, :mpw2_b]
  port :ex4_en_par_chk_reg_scin => [:ex4_en_par_chk_reg, :scin]
  port :ex4_en_par_chk_d => [:ex4_en_par_chk_reg, :din]
  port [:ex4_en_par_chk_reg, :scout] => :ex4_en_par_chk_reg_scout
  port [:ex4_en_par_chk_reg, :dout] => :ex4_en_par_chk_q

  instance :stq3_en_par_chk_reg, TriRlmregP16
  port :vdd => [:stq3_en_par_chk_reg, :vd]
  port :gnd => [:stq3_en_par_chk_reg, :gd]
  port :clk => [:stq3_en_par_chk_reg, :clk]
  port :rst => [:stq3_en_par_chk_reg, :rst]
  port :tiup => [:stq3_en_par_chk_reg, :act]
  port :func_sl_force => [:stq3_en_par_chk_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_en_par_chk_reg, :thold_b]
  port :d_mode_dc => [:stq3_en_par_chk_reg, :d_mode]
  port :sg_0 => [:stq3_en_par_chk_reg, :sg]
  port :delay_lclkr_dc => [:stq3_en_par_chk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_en_par_chk_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_en_par_chk_reg, :mpw2_b]
  port :stq3_en_par_chk_reg_scin => [:stq3_en_par_chk_reg, :scin]
  port :stq3_en_par_chk_d => [:stq3_en_par_chk_reg, :din]
  port [:stq3_en_par_chk_reg, :scout] => :stq3_en_par_chk_reg_scout
  port [:stq3_en_par_chk_reg, :dout] => :stq3_en_par_chk_q

  behavior do
    tiup <= lit(1, width: 1)
    stq2_addr_d <= lsq_ctl_stq1_addr
    stq3_addr_d <= stq2_addr_q
    stq4_addr_d <= stq3_addr_q
    ex3_binv_val_d <= dcc_dir_ex2_binv_val
    inj_ddir_ldp_parity_d <= pc_lq_inj_dcachedir_ldp_parity
    inj_ddir_stp_parity_d <= pc_lq_inj_dcachedir_stp_parity
    arr_wr_addr <= stq4_addr_q[5..0]
    arr_wr_data <= stq4_addr_q[35..6]
    ex4_perr_det_a <= (p0_par_err_det_a & ex4_en_par_chk_q[7])
    ex4_perr_det_b <= (p0_par_err_det_b & ex4_en_par_chk_q[6])
    ex4_perr_det_c <= (p0_par_err_det_c & ex4_en_par_chk_q[5])
    ex4_perr_det_d <= (p0_par_err_det_d & ex4_en_par_chk_q[4])
    ex4_perr_det_e <= (p0_par_err_det_e & ex4_en_par_chk_q[3])
    ex4_perr_det_f <= (p0_par_err_det_f & ex4_en_par_chk_q[2])
    ex4_perr_det_g <= (p0_par_err_det_g & ex4_en_par_chk_q[1])
    ex4_perr_det_h <= (p0_par_err_det_h & ex4_en_par_chk_q[0])
    stq3_perr_det_a <= (p1_par_err_det_a & stq3_en_par_chk_q[7])
    stq3_perr_det_b <= (p1_par_err_det_b & stq3_en_par_chk_q[6])
    stq3_perr_det_c <= (p1_par_err_det_c & stq3_en_par_chk_q[5])
    stq3_perr_det_d <= (p1_par_err_det_d & stq3_en_par_chk_q[4])
    stq3_perr_det_e <= (p1_par_err_det_e & stq3_en_par_chk_q[3])
    stq3_perr_det_f <= (p1_par_err_det_f & stq3_en_par_chk_q[2])
    stq3_perr_det_g <= (p1_par_err_det_g & stq3_en_par_chk_q[1])
    stq3_perr_det_h <= (p1_par_err_det_h & stq3_en_par_chk_q[0])
    p0_way_cmp_a <= (p0_way_tag_a == dcc_dir_ex4_p_addr)
    p0_way_cmp_b <= (p0_way_tag_b == dcc_dir_ex4_p_addr)
    p0_way_cmp_c <= (p0_way_tag_c == dcc_dir_ex4_p_addr)
    p0_way_cmp_d <= (p0_way_tag_d == dcc_dir_ex4_p_addr)
    p0_way_cmp_e <= (p0_way_tag_e == dcc_dir_ex4_p_addr)
    p0_way_cmp_f <= (p0_way_tag_f == dcc_dir_ex4_p_addr)
    p0_way_cmp_g <= (p0_way_tag_g == dcc_dir_ex4_p_addr)
    p0_way_cmp_h <= (p0_way_tag_h == dcc_dir_ex4_p_addr)
    p1_way_cmp_a <= (p1_way_tag_a == stq3_addr_q[35..6])
    p1_way_cmp_b <= (p1_way_tag_b == stq3_addr_q[35..6])
    p1_way_cmp_c <= (p1_way_tag_c == stq3_addr_q[35..6])
    p1_way_cmp_d <= (p1_way_tag_d == stq3_addr_q[35..6])
    p1_way_cmp_e <= (p1_way_tag_e == stq3_addr_q[35..6])
    p1_way_cmp_f <= (p1_way_tag_f == stq3_addr_q[35..6])
    p1_way_cmp_g <= (p1_way_tag_g == stq3_addr_q[35..6])
    p1_way_cmp_h <= (p1_way_tag_h == stq3_addr_q[35..6])
    dir_arr_wr_way <= cat(
      rel_way_upd_a, rel_way_upd_b, rel_way_upd_c, rel_way_upd_d, rel_way_upd_e, rel_way_upd_f,
      rel_way_upd_g, rel_way_upd_h
    )
    dir_arr_wr_addr <= arr_wr_addr
    ex4_way_cmp_a <= p0_way_cmp_a
    ex4_way_cmp_b <= p0_way_cmp_b
    ex4_way_cmp_c <= p0_way_cmp_c
    ex4_way_cmp_d <= p0_way_cmp_d
    ex4_way_cmp_e <= p0_way_cmp_e
    ex4_way_cmp_f <= p0_way_cmp_f
    ex4_way_cmp_g <= p0_way_cmp_g
    ex4_way_cmp_h <= p0_way_cmp_h
    ex4_tag_perr_way <= cat(
      ex4_perr_det_a, ex4_perr_det_b, ex4_perr_det_c, ex4_perr_det_d, ex4_perr_det_e, ex4_perr_det_f,
      ex4_perr_det_g, ex4_perr_det_h
    )
    dir_dcc_ex4_way_tag_a <= p0_way_tag_a
    dir_dcc_ex4_way_tag_b <= p0_way_tag_b
    dir_dcc_ex4_way_tag_c <= p0_way_tag_c
    dir_dcc_ex4_way_tag_d <= p0_way_tag_d
    dir_dcc_ex4_way_tag_e <= p0_way_tag_e
    dir_dcc_ex4_way_tag_f <= p0_way_tag_f
    dir_dcc_ex4_way_tag_g <= p0_way_tag_g
    dir_dcc_ex4_way_tag_h <= p0_way_tag_h
    dir_dcc_ex4_way_par_a <= p0_way_par_a
    dir_dcc_ex4_way_par_b <= p0_way_par_b
    dir_dcc_ex4_way_par_c <= p0_way_par_c
    dir_dcc_ex4_way_par_d <= p0_way_par_d
    dir_dcc_ex4_way_par_e <= p0_way_par_e
    dir_dcc_ex4_way_par_f <= p0_way_par_f
    dir_dcc_ex4_way_par_g <= p0_way_par_g
    dir_dcc_ex4_way_par_h <= p0_way_par_h
    stq3_way_cmp_a <= p1_way_cmp_a
    stq3_way_cmp_b <= p1_way_cmp_b
    stq3_way_cmp_c <= p1_way_cmp_c
    stq3_way_cmp_d <= p1_way_cmp_d
    stq3_way_cmp_e <= p1_way_cmp_e
    stq3_way_cmp_f <= p1_way_cmp_f
    stq3_way_cmp_g <= p1_way_cmp_g
    stq3_way_cmp_h <= p1_way_cmp_h
    stq3_tag_way_perr <= cat(
      stq3_perr_det_a, stq3_perr_det_b, stq3_perr_det_c, stq3_perr_det_d, stq3_perr_det_e,
      stq3_perr_det_f, stq3_perr_det_g, stq3_perr_det_h
    )
    _siv_1 = cat(
      inj_ddir_ldp_parity_reg_scout, inj_ddir_stp_parity_reg_scout, stq2_addr_reg_scout,
      stq3_addr_reg_scout, stq4_addr_reg_scout, ex4_en_par_chk_reg_scout, stq3_en_par_chk_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= ex3_binv_val_reg_scout
    ex3_binv_val_reg_scin <= inj_ddir_ldp_parity_reg_scout
    inj_ddir_ldp_parity_reg_scin <= inj_ddir_stp_parity_reg_scout
    inj_ddir_stp_parity_reg_scin <= stq2_addr_reg_scout[35]
    stq2_addr_reg_scin <= cat(stq2_addr_reg_scout[34..0], stq3_addr_reg_scout[35])
    stq3_addr_reg_scin <= cat(stq3_addr_reg_scout[34..0], stq4_addr_reg_scout[35])
    stq4_addr_reg_scin <= cat(stq4_addr_reg_scout[34..0], ex4_en_par_chk_reg_scout[7])
    ex4_en_par_chk_reg_scin <= cat(ex4_en_par_chk_reg_scout[6..0], stq3_en_par_chk_reg_scout[7])
    stq3_en_par_chk_reg_scin <= cat(stq3_en_par_chk_reg_scout[6..0], scan_in)
    ex4_en_par_chk_d_0_0 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_1_1 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_2_2 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_3_3 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_4_4 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_5_5 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_6_6 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d_7_7 <= ((dcc_dir_ex3_ddir_acc | ex3_binv_val_q) & (~spr_xucr0_dcdis))
    ex4_en_par_chk_d <= cat(
      ex4_en_par_chk_d_7_7, ex4_en_par_chk_d_6_6, ex4_en_par_chk_d_5_5, ex4_en_par_chk_d_4_4,
      ex4_en_par_chk_d_3_3, ex4_en_par_chk_d_2_2, ex4_en_par_chk_d_1_1, ex4_en_par_chk_d_0_0
    )
    stq3_en_par_chk_d_0_0 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_1_1 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_2_2 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_3_3 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_4_4 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_5_5 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_6_6 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d_7_7 <= (stq2_ddir_acc & (~spr_xucr0_dcdis))
    stq3_en_par_chk_d <= cat(
      stq3_en_par_chk_d_7_7, stq3_en_par_chk_d_6_6, stq3_en_par_chk_d_5_5, stq3_en_par_chk_d_4_4,
      stq3_en_par_chk_d_3_3, stq3_en_par_chk_d_2_2, stq3_en_par_chk_d_1_1, stq3_en_par_chk_d_0_0
    )
    sov <= cat(
      ex3_binv_val_reg_scout, inj_ddir_ldp_parity_reg_scout, inj_ddir_stp_parity_reg_scout,
      stq2_addr_reg_scout, stq3_addr_reg_scout, stq4_addr_reg_scout, ex4_en_par_chk_reg_scout,
      stq3_en_par_chk_reg_scout
    )
  end
end

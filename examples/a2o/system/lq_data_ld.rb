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
# //  Description:  XU LSU Load Data Rotator Wrapper
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) 8 16 Byte Unaligned Rotator
# // 2) Little Endian Support for 2,4,8,16 Byte Operations
# // 3) Contains Algebraic Sign Extension
# // 4) Contains 8 Way Select
# // 5) Contains Fixed Point Unit (FXU) 8 Byte Load Path
# // 6) Contains Auxilary Unit (AXU) 16 Byte Load Path
# // ##########################################################################################

# dev/verilog/work/lq_data_ld.v:47 (fixed configuration)
class LqDataLd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_data_ld"
  end

  input :ex3_stg_act
  input :ex4_stg_act
  input :ctl_dat_ex3_opsize, width: 5
  input :ctl_dat_ex3_le_ld_rotsel, width: 4
  input :ctl_dat_ex3_be_ld_rotsel, width: 4
  input :ctl_dat_ex3_algebraic
  input :ctl_dat_ex3_le_alg_rotsel, width: 4
  input :ctl_dat_ex3_le_mode
  input :dcarr_rd_data, width: 1152
  input :stq7_byp_val_wabcd, width: 4
  input :stq7_byp_val_wefgh, width: 4
  input :stq7_byp_data_wabcd, width: 144
  input :stq7_byp_data_wefgh, width: 144
  input :stq8_byp_data_wabcd, width: 144
  input :stq8_byp_data_wefgh, width: 144
  input :stq_byp_val_wabcd, width: 4
  input :stq_byp_val_wefgh, width: 4
  input :ctl_dat_ex4_way_hit, width: 8
  input :inj_dcache_parity
  output :dcarr_data_perr_way, width: 8
  output :ex5_ld_hit_data, width: 64
  output :stq6_rd_data_wa, width: 144
  output :stq6_rd_data_wb, width: 144
  output :stq6_rd_data_wc, width: 144
  output :stq6_rd_data_wd, width: 144
  output :stq6_rd_data_we, width: 144
  output :stq6_rd_data_wf, width: 144
  output :stq6_rd_data_wg, width: 144
  output :stq6_rd_data_wh, width: 144
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_nsl_thold_0_b
  input :func_nsl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in, width: 5
  output :scan_out, width: 5

  wire :inj_dcache_parity_b
  wire :arr_rd_data32_b
  wire :stickbit32
  wire :dcarr_rd_data_wa, width: 128
  wire :dcarr_rd_data_wb, width: 128
  wire :dcarr_rd_data_wc, width: 128
  wire :dcarr_rd_data_wd, width: 128
  wire :dcarr_rd_data_we, width: 128
  wire :dcarr_rd_data_wf, width: 128
  wire :dcarr_rd_data_wg, width: 128
  wire :dcarr_rd_data_wh, width: 128
  wire :dcarr_rd_parity_wa, width: 16
  wire :dcarr_rd_parity_wb, width: 16
  wire :dcarr_rd_parity_wc, width: 16
  wire :dcarr_rd_parity_wd, width: 16
  wire :dcarr_rd_parity_we, width: 16
  wire :dcarr_rd_parity_wf, width: 16
  wire :dcarr_rd_parity_wg, width: 16
  wire :dcarr_rd_parity_wh, width: 16
  wire :dcarr_buf_data_wa, width: 128
  wire :dcarr_buf_data_wb, width: 128
  wire :dcarr_buf_data_wc, width: 128
  wire :dcarr_buf_data_wd, width: 128
  wire :dcarr_buf_data_we, width: 128
  wire :dcarr_buf_data_wf, width: 128
  wire :dcarr_buf_data_wg, width: 128
  wire :dcarr_buf_data_wh, width: 128
  wire :ex4_ld_data_rot_wa, width: 128
  wire :ex4_ld_data_rot_wb, width: 128
  wire :ex4_ld_data_rot_wc, width: 128
  wire :ex4_ld_data_rot_wd, width: 128
  wire :ex4_ld_data_rot_we, width: 128
  wire :ex4_ld_data_rot_wf, width: 128
  wire :ex4_ld_data_rot_wg, width: 128
  wire :ex4_ld_data_rot_wh, width: 128
  wire :ex4_ld_alg_bit_wa, width: 6
  wire :ex4_ld_alg_bit_wb, width: 6
  wire :ex4_ld_alg_bit_wc, width: 6
  wire :ex4_ld_alg_bit_wd, width: 6
  wire :ex4_ld_alg_bit_we, width: 6
  wire :ex4_ld_alg_bit_wf, width: 6
  wire :ex4_ld_alg_bit_wg, width: 6
  wire :ex4_ld_alg_bit_wh, width: 6
  wire :ex4_ld_data_swzl_wa, width: 128
  wire :ex4_ld_data_swzl_wb, width: 128
  wire :ex4_ld_data_swzl_wc, width: 128
  wire :ex4_ld_data_swzl_wd, width: 128
  wire :ex4_ld_data_swzl_we, width: 128
  wire :ex4_ld_data_swzl_wf, width: 128
  wire :ex4_ld_data_swzl_wg, width: 128
  wire :ex4_ld_data_swzl_wh, width: 128
  wire :ex4_ld_data_wa, width: 129
  wire :ex4_ld_data_wb, width: 129
  wire :ex4_ld_data_wc, width: 129
  wire :ex4_ld_data_wd, width: 129
  wire :ex4_ld_data_we, width: 129
  wire :ex4_ld_data_wf, width: 129
  wire :ex4_ld_data_wg, width: 129
  wire :ex4_ld_data_wh, width: 129
  wire :dcarr_perr_byte_wa, width: 16
  wire :dcarr_perr_byte_wb, width: 16
  wire :dcarr_perr_byte_wc, width: 16
  wire :dcarr_perr_byte_wd, width: 16
  wire :dcarr_perr_byte_we, width: 16
  wire :dcarr_perr_byte_wf, width: 16
  wire :dcarr_perr_byte_wg, width: 16
  wire :dcarr_perr_byte_wh, width: 16
  wire :dcarr_perr_det_wa
  wire :dcarr_perr_det_wb
  wire :dcarr_perr_det_wc
  wire :dcarr_perr_det_wd
  wire :dcarr_perr_det_we
  wire :dcarr_perr_det_wf
  wire :dcarr_perr_det_wg
  wire :dcarr_perr_det_wh
  wire :ex5_ld_hit_data_d, width: 64
  wire :ex5_ld_hit_data_q, width: 64
  wire :rot_wa_scan_in, width: 8
  wire :rot_wa_scan_out, width: 8
  wire :rot_wb_scan_in, width: 8
  wire :rot_wb_scan_out, width: 8
  wire :rot_wc_scan_in, width: 8
  wire :rot_wc_scan_out, width: 8
  wire :rot_wd_scan_in, width: 8
  wire :rot_wd_scan_out, width: 8
  wire :rot_we_scan_in, width: 8
  wire :rot_we_scan_out, width: 8
  wire :rot_wf_scan_in, width: 8
  wire :rot_wf_scan_out, width: 8
  wire :rot_wg_scan_in, width: 8
  wire :rot_wg_scan_out, width: 8
  wire :rot_wh_scan_in, width: 8
  wire :rot_wh_scan_out, width: 8
  wire :tiup
  wire :siv, width: 64
  wire :sov, width: 64
  wire :unused
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_out
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq_byp_val
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_in
  wire :l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_out
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq_byp_val
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_in
  wire :l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_out
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq_byp_val
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_in
  wire :l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_out
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq_byp_val
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_in
  wire :l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_out
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq_byp_val
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_in
  wire :l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_out
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq_byp_val
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_in
  wire :l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_out
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq_byp_val
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_in
  wire :l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_out
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_arr_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq_byp_val
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq8_rmw_data, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot, width: 16
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_in
  wire :l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_out
  wire :ex5_ld_hit_data_reg_scout, width: 64
  wire :dcarr_perr_byte_wa_0_0
  wire :dcarr_perr_byte_wa_1_1
  wire :dcarr_perr_byte_wa_2_2
  wire :dcarr_perr_byte_wa_3_3
  wire :dcarr_perr_byte_wa_4_4
  wire :dcarr_perr_byte_wa_5_5
  wire :dcarr_perr_byte_wa_6_6
  wire :dcarr_perr_byte_wa_7_7
  wire :dcarr_perr_byte_wa_8_8
  wire :dcarr_perr_byte_wa_9_9
  wire :dcarr_perr_byte_wa_10_10
  wire :dcarr_perr_byte_wa_11_11
  wire :dcarr_perr_byte_wa_12_12
  wire :dcarr_perr_byte_wa_13_13
  wire :dcarr_perr_byte_wa_14_14
  wire :dcarr_perr_byte_wa_15_15
  wire :dcarr_perr_byte_wb_0_0
  wire :dcarr_perr_byte_wb_1_1
  wire :dcarr_perr_byte_wb_2_2
  wire :dcarr_perr_byte_wb_3_3
  wire :dcarr_perr_byte_wb_4_4
  wire :dcarr_perr_byte_wb_5_5
  wire :dcarr_perr_byte_wb_6_6
  wire :dcarr_perr_byte_wb_7_7
  wire :dcarr_perr_byte_wb_8_8
  wire :dcarr_perr_byte_wb_9_9
  wire :dcarr_perr_byte_wb_10_10
  wire :dcarr_perr_byte_wb_11_11
  wire :dcarr_perr_byte_wb_12_12
  wire :dcarr_perr_byte_wb_13_13
  wire :dcarr_perr_byte_wb_14_14
  wire :dcarr_perr_byte_wb_15_15
  wire :dcarr_perr_byte_wc_0_0
  wire :dcarr_perr_byte_wc_1_1
  wire :dcarr_perr_byte_wc_2_2
  wire :dcarr_perr_byte_wc_3_3
  wire :dcarr_perr_byte_wc_4_4
  wire :dcarr_perr_byte_wc_5_5
  wire :dcarr_perr_byte_wc_6_6
  wire :dcarr_perr_byte_wc_7_7
  wire :dcarr_perr_byte_wc_8_8
  wire :dcarr_perr_byte_wc_9_9
  wire :dcarr_perr_byte_wc_10_10
  wire :dcarr_perr_byte_wc_11_11
  wire :dcarr_perr_byte_wc_12_12
  wire :dcarr_perr_byte_wc_13_13
  wire :dcarr_perr_byte_wc_14_14
  wire :dcarr_perr_byte_wc_15_15
  wire :dcarr_perr_byte_wd_0_0
  wire :dcarr_perr_byte_wd_1_1
  wire :dcarr_perr_byte_wd_2_2
  wire :dcarr_perr_byte_wd_3_3
  wire :dcarr_perr_byte_wd_4_4
  wire :dcarr_perr_byte_wd_5_5
  wire :dcarr_perr_byte_wd_6_6
  wire :dcarr_perr_byte_wd_7_7
  wire :dcarr_perr_byte_wd_8_8
  wire :dcarr_perr_byte_wd_9_9
  wire :dcarr_perr_byte_wd_10_10
  wire :dcarr_perr_byte_wd_11_11
  wire :dcarr_perr_byte_wd_12_12
  wire :dcarr_perr_byte_wd_13_13
  wire :dcarr_perr_byte_wd_14_14
  wire :dcarr_perr_byte_wd_15_15
  wire :dcarr_perr_byte_we_0_0
  wire :dcarr_perr_byte_we_1_1
  wire :dcarr_perr_byte_we_2_2
  wire :dcarr_perr_byte_we_3_3
  wire :dcarr_perr_byte_we_4_4
  wire :dcarr_perr_byte_we_5_5
  wire :dcarr_perr_byte_we_6_6
  wire :dcarr_perr_byte_we_7_7
  wire :dcarr_perr_byte_we_8_8
  wire :dcarr_perr_byte_we_9_9
  wire :dcarr_perr_byte_we_10_10
  wire :dcarr_perr_byte_we_11_11
  wire :dcarr_perr_byte_we_12_12
  wire :dcarr_perr_byte_we_13_13
  wire :dcarr_perr_byte_we_14_14
  wire :dcarr_perr_byte_we_15_15
  wire :dcarr_perr_byte_wf_0_0
  wire :dcarr_perr_byte_wf_1_1
  wire :dcarr_perr_byte_wf_2_2
  wire :dcarr_perr_byte_wf_3_3
  wire :dcarr_perr_byte_wf_4_4
  wire :dcarr_perr_byte_wf_5_5
  wire :dcarr_perr_byte_wf_6_6
  wire :dcarr_perr_byte_wf_7_7
  wire :dcarr_perr_byte_wf_8_8
  wire :dcarr_perr_byte_wf_9_9
  wire :dcarr_perr_byte_wf_10_10
  wire :dcarr_perr_byte_wf_11_11
  wire :dcarr_perr_byte_wf_12_12
  wire :dcarr_perr_byte_wf_13_13
  wire :dcarr_perr_byte_wf_14_14
  wire :dcarr_perr_byte_wf_15_15
  wire :dcarr_perr_byte_wg_0_0
  wire :dcarr_perr_byte_wg_1_1
  wire :dcarr_perr_byte_wg_2_2
  wire :dcarr_perr_byte_wg_3_3
  wire :dcarr_perr_byte_wg_4_4
  wire :dcarr_perr_byte_wg_5_5
  wire :dcarr_perr_byte_wg_6_6
  wire :dcarr_perr_byte_wg_7_7
  wire :dcarr_perr_byte_wg_8_8
  wire :dcarr_perr_byte_wg_9_9
  wire :dcarr_perr_byte_wg_10_10
  wire :dcarr_perr_byte_wg_11_11
  wire :dcarr_perr_byte_wg_12_12
  wire :dcarr_perr_byte_wg_13_13
  wire :dcarr_perr_byte_wg_14_14
  wire :dcarr_perr_byte_wg_15_15
  wire :dcarr_perr_byte_wh_0_0
  wire :dcarr_perr_byte_wh_1_1
  wire :dcarr_perr_byte_wh_2_2
  wire :dcarr_perr_byte_wh_3_3
  wire :dcarr_perr_byte_wh_4_4
  wire :dcarr_perr_byte_wh_5_5
  wire :dcarr_perr_byte_wh_6_6
  wire :dcarr_perr_byte_wh_7_7
  wire :dcarr_perr_byte_wh_8_8
  wire :dcarr_perr_byte_wh_9_9
  wire :dcarr_perr_byte_wh_10_10
  wire :dcarr_perr_byte_wh_11_11
  wire :dcarr_perr_byte_wh_12_12
  wire :dcarr_perr_byte_wh_13_13
  wire :dcarr_perr_byte_wh_14_14
  wire :dcarr_perr_byte_wh_15_15
  wire :ex4_ld_data_swzl_wa_7_0, width: 8
  wire :ex4_ld_data_swzl_wa_15_8, width: 8
  wire :ex4_ld_data_swzl_wa_23_16, width: 8
  wire :ex4_ld_data_swzl_wa_31_24, width: 8
  wire :ex4_ld_data_swzl_wa_39_32, width: 8
  wire :ex4_ld_data_swzl_wa_47_40, width: 8
  wire :ex4_ld_data_swzl_wa_55_48, width: 8
  wire :ex4_ld_data_swzl_wa_63_56, width: 8
  wire :ex4_ld_data_swzl_wa_71_64, width: 8
  wire :ex4_ld_data_swzl_wa_79_72, width: 8
  wire :ex4_ld_data_swzl_wa_87_80, width: 8
  wire :ex4_ld_data_swzl_wa_95_88, width: 8
  wire :ex4_ld_data_swzl_wa_103_96, width: 8
  wire :ex4_ld_data_swzl_wa_111_104, width: 8
  wire :ex4_ld_data_swzl_wa_119_112, width: 8
  wire :ex4_ld_data_swzl_wa_127_120, width: 8
  wire :ex4_ld_data_swzl_wb_7_0, width: 8
  wire :ex4_ld_data_swzl_wb_15_8, width: 8
  wire :ex4_ld_data_swzl_wb_23_16, width: 8
  wire :ex4_ld_data_swzl_wb_31_24, width: 8
  wire :ex4_ld_data_swzl_wb_39_32, width: 8
  wire :ex4_ld_data_swzl_wb_47_40, width: 8
  wire :ex4_ld_data_swzl_wb_55_48, width: 8
  wire :ex4_ld_data_swzl_wb_63_56, width: 8
  wire :ex4_ld_data_swzl_wb_71_64, width: 8
  wire :ex4_ld_data_swzl_wb_79_72, width: 8
  wire :ex4_ld_data_swzl_wb_87_80, width: 8
  wire :ex4_ld_data_swzl_wb_95_88, width: 8
  wire :ex4_ld_data_swzl_wb_103_96, width: 8
  wire :ex4_ld_data_swzl_wb_111_104, width: 8
  wire :ex4_ld_data_swzl_wb_119_112, width: 8
  wire :ex4_ld_data_swzl_wb_127_120, width: 8
  wire :ex4_ld_data_swzl_wc_7_0, width: 8
  wire :ex4_ld_data_swzl_wc_15_8, width: 8
  wire :ex4_ld_data_swzl_wc_23_16, width: 8
  wire :ex4_ld_data_swzl_wc_31_24, width: 8
  wire :ex4_ld_data_swzl_wc_39_32, width: 8
  wire :ex4_ld_data_swzl_wc_47_40, width: 8
  wire :ex4_ld_data_swzl_wc_55_48, width: 8
  wire :ex4_ld_data_swzl_wc_63_56, width: 8
  wire :ex4_ld_data_swzl_wc_71_64, width: 8
  wire :ex4_ld_data_swzl_wc_79_72, width: 8
  wire :ex4_ld_data_swzl_wc_87_80, width: 8
  wire :ex4_ld_data_swzl_wc_95_88, width: 8
  wire :ex4_ld_data_swzl_wc_103_96, width: 8
  wire :ex4_ld_data_swzl_wc_111_104, width: 8
  wire :ex4_ld_data_swzl_wc_119_112, width: 8
  wire :ex4_ld_data_swzl_wc_127_120, width: 8
  wire :ex4_ld_data_swzl_wd_7_0, width: 8
  wire :ex4_ld_data_swzl_wd_15_8, width: 8
  wire :ex4_ld_data_swzl_wd_23_16, width: 8
  wire :ex4_ld_data_swzl_wd_31_24, width: 8
  wire :ex4_ld_data_swzl_wd_39_32, width: 8
  wire :ex4_ld_data_swzl_wd_47_40, width: 8
  wire :ex4_ld_data_swzl_wd_55_48, width: 8
  wire :ex4_ld_data_swzl_wd_63_56, width: 8
  wire :ex4_ld_data_swzl_wd_71_64, width: 8
  wire :ex4_ld_data_swzl_wd_79_72, width: 8
  wire :ex4_ld_data_swzl_wd_87_80, width: 8
  wire :ex4_ld_data_swzl_wd_95_88, width: 8
  wire :ex4_ld_data_swzl_wd_103_96, width: 8
  wire :ex4_ld_data_swzl_wd_111_104, width: 8
  wire :ex4_ld_data_swzl_wd_119_112, width: 8
  wire :ex4_ld_data_swzl_wd_127_120, width: 8
  wire :ex4_ld_data_swzl_we_7_0, width: 8
  wire :ex4_ld_data_swzl_we_15_8, width: 8
  wire :ex4_ld_data_swzl_we_23_16, width: 8
  wire :ex4_ld_data_swzl_we_31_24, width: 8
  wire :ex4_ld_data_swzl_we_39_32, width: 8
  wire :ex4_ld_data_swzl_we_47_40, width: 8
  wire :ex4_ld_data_swzl_we_55_48, width: 8
  wire :ex4_ld_data_swzl_we_63_56, width: 8
  wire :ex4_ld_data_swzl_we_71_64, width: 8
  wire :ex4_ld_data_swzl_we_79_72, width: 8
  wire :ex4_ld_data_swzl_we_87_80, width: 8
  wire :ex4_ld_data_swzl_we_95_88, width: 8
  wire :ex4_ld_data_swzl_we_103_96, width: 8
  wire :ex4_ld_data_swzl_we_111_104, width: 8
  wire :ex4_ld_data_swzl_we_119_112, width: 8
  wire :ex4_ld_data_swzl_we_127_120, width: 8
  wire :ex4_ld_data_swzl_wf_7_0, width: 8
  wire :ex4_ld_data_swzl_wf_15_8, width: 8
  wire :ex4_ld_data_swzl_wf_23_16, width: 8
  wire :ex4_ld_data_swzl_wf_31_24, width: 8
  wire :ex4_ld_data_swzl_wf_39_32, width: 8
  wire :ex4_ld_data_swzl_wf_47_40, width: 8
  wire :ex4_ld_data_swzl_wf_55_48, width: 8
  wire :ex4_ld_data_swzl_wf_63_56, width: 8
  wire :ex4_ld_data_swzl_wf_71_64, width: 8
  wire :ex4_ld_data_swzl_wf_79_72, width: 8
  wire :ex4_ld_data_swzl_wf_87_80, width: 8
  wire :ex4_ld_data_swzl_wf_95_88, width: 8
  wire :ex4_ld_data_swzl_wf_103_96, width: 8
  wire :ex4_ld_data_swzl_wf_111_104, width: 8
  wire :ex4_ld_data_swzl_wf_119_112, width: 8
  wire :ex4_ld_data_swzl_wf_127_120, width: 8
  wire :ex4_ld_data_swzl_wg_7_0, width: 8
  wire :ex4_ld_data_swzl_wg_15_8, width: 8
  wire :ex4_ld_data_swzl_wg_23_16, width: 8
  wire :ex4_ld_data_swzl_wg_31_24, width: 8
  wire :ex4_ld_data_swzl_wg_39_32, width: 8
  wire :ex4_ld_data_swzl_wg_47_40, width: 8
  wire :ex4_ld_data_swzl_wg_55_48, width: 8
  wire :ex4_ld_data_swzl_wg_63_56, width: 8
  wire :ex4_ld_data_swzl_wg_71_64, width: 8
  wire :ex4_ld_data_swzl_wg_79_72, width: 8
  wire :ex4_ld_data_swzl_wg_87_80, width: 8
  wire :ex4_ld_data_swzl_wg_95_88, width: 8
  wire :ex4_ld_data_swzl_wg_103_96, width: 8
  wire :ex4_ld_data_swzl_wg_111_104, width: 8
  wire :ex4_ld_data_swzl_wg_119_112, width: 8
  wire :ex4_ld_data_swzl_wg_127_120, width: 8
  wire :ex4_ld_data_swzl_wh_7_0, width: 8
  wire :ex4_ld_data_swzl_wh_15_8, width: 8
  wire :ex4_ld_data_swzl_wh_23_16, width: 8
  wire :ex4_ld_data_swzl_wh_31_24, width: 8
  wire :ex4_ld_data_swzl_wh_39_32, width: 8
  wire :ex4_ld_data_swzl_wh_47_40, width: 8
  wire :ex4_ld_data_swzl_wh_55_48, width: 8
  wire :ex4_ld_data_swzl_wh_63_56, width: 8
  wire :ex4_ld_data_swzl_wh_71_64, width: 8
  wire :ex4_ld_data_swzl_wh_79_72, width: 8
  wire :ex4_ld_data_swzl_wh_87_80, width: 8
  wire :ex4_ld_data_swzl_wh_95_88, width: 8
  wire :ex4_ld_data_swzl_wh_103_96, width: 8
  wire :ex4_ld_data_swzl_wh_111_104, width: 8
  wire :ex4_ld_data_swzl_wh_119_112, width: 8
  wire :ex4_ld_data_swzl_wh_127_120, width: 8
  wire :ex4_ld_data_wa_15_0, width: 16
  wire :ex4_ld_data_wa_16_16
  wire :ex4_ld_data_wa_17_17
  wire :ex4_ld_data_wa_18_18
  wire :ex4_ld_data_wa_19_19
  wire :ex4_ld_data_wa_20_20
  wire :ex4_ld_data_wa_21_21
  wire :ex4_ld_data_wa_22_22
  wire :ex4_ld_data_wa_23_23
  wire :ex4_ld_data_wa_24_24
  wire :ex4_ld_data_wa_25_25
  wire :ex4_ld_data_wa_26_26
  wire :ex4_ld_data_wa_27_27
  wire :ex4_ld_data_wa_28_28
  wire :ex4_ld_data_wa_29_29
  wire :ex4_ld_data_wa_30_30
  wire :ex4_ld_data_wa_31_31
  wire :ex4_ld_data_wa_32_32
  wire :ex4_ld_data_wa_33_33
  wire :ex4_ld_data_wa_34_34
  wire :ex4_ld_data_wa_35_35
  wire :ex4_ld_data_wa_36_36
  wire :ex4_ld_data_wa_37_37
  wire :ex4_ld_data_wa_38_38
  wire :ex4_ld_data_wa_39_39
  wire :ex4_ld_data_wa_40_40
  wire :ex4_ld_data_wa_41_41
  wire :ex4_ld_data_wa_42_42
  wire :ex4_ld_data_wa_43_43
  wire :ex4_ld_data_wa_44_44
  wire :ex4_ld_data_wa_45_45
  wire :ex4_ld_data_wa_46_46
  wire :ex4_ld_data_wa_47_47
  wire :ex4_ld_data_wa_48_48
  wire :ex4_ld_data_wa_49_49
  wire :ex4_ld_data_wa_50_50
  wire :ex4_ld_data_wa_51_51
  wire :ex4_ld_data_wa_52_52
  wire :ex4_ld_data_wa_53_53
  wire :ex4_ld_data_wa_54_54
  wire :ex4_ld_data_wa_55_55
  wire :ex4_ld_data_wa_56_56
  wire :ex4_ld_data_wa_57_57
  wire :ex4_ld_data_wa_58_58
  wire :ex4_ld_data_wa_59_59
  wire :ex4_ld_data_wa_60_60
  wire :ex4_ld_data_wa_61_61
  wire :ex4_ld_data_wa_62_62
  wire :ex4_ld_data_wa_63_63
  wire :ex4_ld_data_wa_128_64, width: 65
  wire :ex4_ld_data_wb_15_0, width: 16
  wire :ex4_ld_data_wb_16_16
  wire :ex4_ld_data_wb_17_17
  wire :ex4_ld_data_wb_18_18
  wire :ex4_ld_data_wb_19_19
  wire :ex4_ld_data_wb_20_20
  wire :ex4_ld_data_wb_21_21
  wire :ex4_ld_data_wb_22_22
  wire :ex4_ld_data_wb_23_23
  wire :ex4_ld_data_wb_24_24
  wire :ex4_ld_data_wb_25_25
  wire :ex4_ld_data_wb_26_26
  wire :ex4_ld_data_wb_27_27
  wire :ex4_ld_data_wb_28_28
  wire :ex4_ld_data_wb_29_29
  wire :ex4_ld_data_wb_30_30
  wire :ex4_ld_data_wb_31_31
  wire :ex4_ld_data_wb_32_32
  wire :ex4_ld_data_wb_33_33
  wire :ex4_ld_data_wb_34_34
  wire :ex4_ld_data_wb_35_35
  wire :ex4_ld_data_wb_36_36
  wire :ex4_ld_data_wb_37_37
  wire :ex4_ld_data_wb_38_38
  wire :ex4_ld_data_wb_39_39
  wire :ex4_ld_data_wb_40_40
  wire :ex4_ld_data_wb_41_41
  wire :ex4_ld_data_wb_42_42
  wire :ex4_ld_data_wb_43_43
  wire :ex4_ld_data_wb_44_44
  wire :ex4_ld_data_wb_45_45
  wire :ex4_ld_data_wb_46_46
  wire :ex4_ld_data_wb_47_47
  wire :ex4_ld_data_wb_48_48
  wire :ex4_ld_data_wb_49_49
  wire :ex4_ld_data_wb_50_50
  wire :ex4_ld_data_wb_51_51
  wire :ex4_ld_data_wb_52_52
  wire :ex4_ld_data_wb_53_53
  wire :ex4_ld_data_wb_54_54
  wire :ex4_ld_data_wb_55_55
  wire :ex4_ld_data_wb_56_56
  wire :ex4_ld_data_wb_57_57
  wire :ex4_ld_data_wb_58_58
  wire :ex4_ld_data_wb_59_59
  wire :ex4_ld_data_wb_60_60
  wire :ex4_ld_data_wb_61_61
  wire :ex4_ld_data_wb_62_62
  wire :ex4_ld_data_wb_63_63
  wire :ex4_ld_data_wb_128_64, width: 65
  wire :ex4_ld_data_wc_15_0, width: 16
  wire :ex4_ld_data_wc_16_16
  wire :ex4_ld_data_wc_17_17
  wire :ex4_ld_data_wc_18_18
  wire :ex4_ld_data_wc_19_19
  wire :ex4_ld_data_wc_20_20
  wire :ex4_ld_data_wc_21_21
  wire :ex4_ld_data_wc_22_22
  wire :ex4_ld_data_wc_23_23
  wire :ex4_ld_data_wc_24_24
  wire :ex4_ld_data_wc_25_25
  wire :ex4_ld_data_wc_26_26
  wire :ex4_ld_data_wc_27_27
  wire :ex4_ld_data_wc_28_28
  wire :ex4_ld_data_wc_29_29
  wire :ex4_ld_data_wc_30_30
  wire :ex4_ld_data_wc_31_31
  wire :ex4_ld_data_wc_32_32
  wire :ex4_ld_data_wc_33_33
  wire :ex4_ld_data_wc_34_34
  wire :ex4_ld_data_wc_35_35
  wire :ex4_ld_data_wc_36_36
  wire :ex4_ld_data_wc_37_37
  wire :ex4_ld_data_wc_38_38
  wire :ex4_ld_data_wc_39_39
  wire :ex4_ld_data_wc_40_40
  wire :ex4_ld_data_wc_41_41
  wire :ex4_ld_data_wc_42_42
  wire :ex4_ld_data_wc_43_43
  wire :ex4_ld_data_wc_44_44
  wire :ex4_ld_data_wc_45_45
  wire :ex4_ld_data_wc_46_46
  wire :ex4_ld_data_wc_47_47
  wire :ex4_ld_data_wc_48_48
  wire :ex4_ld_data_wc_49_49
  wire :ex4_ld_data_wc_50_50
  wire :ex4_ld_data_wc_51_51
  wire :ex4_ld_data_wc_52_52
  wire :ex4_ld_data_wc_53_53
  wire :ex4_ld_data_wc_54_54
  wire :ex4_ld_data_wc_55_55
  wire :ex4_ld_data_wc_56_56
  wire :ex4_ld_data_wc_57_57
  wire :ex4_ld_data_wc_58_58
  wire :ex4_ld_data_wc_59_59
  wire :ex4_ld_data_wc_60_60
  wire :ex4_ld_data_wc_61_61
  wire :ex4_ld_data_wc_62_62
  wire :ex4_ld_data_wc_63_63
  wire :ex4_ld_data_wc_128_64, width: 65
  wire :ex4_ld_data_wd_15_0, width: 16
  wire :ex4_ld_data_wd_16_16
  wire :ex4_ld_data_wd_17_17
  wire :ex4_ld_data_wd_18_18
  wire :ex4_ld_data_wd_19_19
  wire :ex4_ld_data_wd_20_20
  wire :ex4_ld_data_wd_21_21
  wire :ex4_ld_data_wd_22_22
  wire :ex4_ld_data_wd_23_23
  wire :ex4_ld_data_wd_24_24
  wire :ex4_ld_data_wd_25_25
  wire :ex4_ld_data_wd_26_26
  wire :ex4_ld_data_wd_27_27
  wire :ex4_ld_data_wd_28_28
  wire :ex4_ld_data_wd_29_29
  wire :ex4_ld_data_wd_30_30
  wire :ex4_ld_data_wd_31_31
  wire :ex4_ld_data_wd_32_32
  wire :ex4_ld_data_wd_33_33
  wire :ex4_ld_data_wd_34_34
  wire :ex4_ld_data_wd_35_35
  wire :ex4_ld_data_wd_36_36
  wire :ex4_ld_data_wd_37_37
  wire :ex4_ld_data_wd_38_38
  wire :ex4_ld_data_wd_39_39
  wire :ex4_ld_data_wd_40_40
  wire :ex4_ld_data_wd_41_41
  wire :ex4_ld_data_wd_42_42
  wire :ex4_ld_data_wd_43_43
  wire :ex4_ld_data_wd_44_44
  wire :ex4_ld_data_wd_45_45
  wire :ex4_ld_data_wd_46_46
  wire :ex4_ld_data_wd_47_47
  wire :ex4_ld_data_wd_48_48
  wire :ex4_ld_data_wd_49_49
  wire :ex4_ld_data_wd_50_50
  wire :ex4_ld_data_wd_51_51
  wire :ex4_ld_data_wd_52_52
  wire :ex4_ld_data_wd_53_53
  wire :ex4_ld_data_wd_54_54
  wire :ex4_ld_data_wd_55_55
  wire :ex4_ld_data_wd_56_56
  wire :ex4_ld_data_wd_57_57
  wire :ex4_ld_data_wd_58_58
  wire :ex4_ld_data_wd_59_59
  wire :ex4_ld_data_wd_60_60
  wire :ex4_ld_data_wd_61_61
  wire :ex4_ld_data_wd_62_62
  wire :ex4_ld_data_wd_63_63
  wire :ex4_ld_data_wd_128_64, width: 65
  wire :ex4_ld_data_we_15_0, width: 16
  wire :ex4_ld_data_we_16_16
  wire :ex4_ld_data_we_17_17
  wire :ex4_ld_data_we_18_18
  wire :ex4_ld_data_we_19_19
  wire :ex4_ld_data_we_20_20
  wire :ex4_ld_data_we_21_21
  wire :ex4_ld_data_we_22_22
  wire :ex4_ld_data_we_23_23
  wire :ex4_ld_data_we_24_24
  wire :ex4_ld_data_we_25_25
  wire :ex4_ld_data_we_26_26
  wire :ex4_ld_data_we_27_27
  wire :ex4_ld_data_we_28_28
  wire :ex4_ld_data_we_29_29
  wire :ex4_ld_data_we_30_30
  wire :ex4_ld_data_we_31_31
  wire :ex4_ld_data_we_32_32
  wire :ex4_ld_data_we_33_33
  wire :ex4_ld_data_we_34_34
  wire :ex4_ld_data_we_35_35
  wire :ex4_ld_data_we_36_36
  wire :ex4_ld_data_we_37_37
  wire :ex4_ld_data_we_38_38
  wire :ex4_ld_data_we_39_39
  wire :ex4_ld_data_we_40_40
  wire :ex4_ld_data_we_41_41
  wire :ex4_ld_data_we_42_42
  wire :ex4_ld_data_we_43_43
  wire :ex4_ld_data_we_44_44
  wire :ex4_ld_data_we_45_45
  wire :ex4_ld_data_we_46_46
  wire :ex4_ld_data_we_47_47
  wire :ex4_ld_data_we_48_48
  wire :ex4_ld_data_we_49_49
  wire :ex4_ld_data_we_50_50
  wire :ex4_ld_data_we_51_51
  wire :ex4_ld_data_we_52_52
  wire :ex4_ld_data_we_53_53
  wire :ex4_ld_data_we_54_54
  wire :ex4_ld_data_we_55_55
  wire :ex4_ld_data_we_56_56
  wire :ex4_ld_data_we_57_57
  wire :ex4_ld_data_we_58_58
  wire :ex4_ld_data_we_59_59
  wire :ex4_ld_data_we_60_60
  wire :ex4_ld_data_we_61_61
  wire :ex4_ld_data_we_62_62
  wire :ex4_ld_data_we_63_63
  wire :ex4_ld_data_we_128_64, width: 65
  wire :ex4_ld_data_wf_15_0, width: 16
  wire :ex4_ld_data_wf_16_16
  wire :ex4_ld_data_wf_17_17
  wire :ex4_ld_data_wf_18_18
  wire :ex4_ld_data_wf_19_19
  wire :ex4_ld_data_wf_20_20
  wire :ex4_ld_data_wf_21_21
  wire :ex4_ld_data_wf_22_22
  wire :ex4_ld_data_wf_23_23
  wire :ex4_ld_data_wf_24_24
  wire :ex4_ld_data_wf_25_25
  wire :ex4_ld_data_wf_26_26
  wire :ex4_ld_data_wf_27_27
  wire :ex4_ld_data_wf_28_28
  wire :ex4_ld_data_wf_29_29
  wire :ex4_ld_data_wf_30_30
  wire :ex4_ld_data_wf_31_31
  wire :ex4_ld_data_wf_32_32
  wire :ex4_ld_data_wf_33_33
  wire :ex4_ld_data_wf_34_34
  wire :ex4_ld_data_wf_35_35
  wire :ex4_ld_data_wf_36_36
  wire :ex4_ld_data_wf_37_37
  wire :ex4_ld_data_wf_38_38
  wire :ex4_ld_data_wf_39_39
  wire :ex4_ld_data_wf_40_40
  wire :ex4_ld_data_wf_41_41
  wire :ex4_ld_data_wf_42_42
  wire :ex4_ld_data_wf_43_43
  wire :ex4_ld_data_wf_44_44
  wire :ex4_ld_data_wf_45_45
  wire :ex4_ld_data_wf_46_46
  wire :ex4_ld_data_wf_47_47
  wire :ex4_ld_data_wf_48_48
  wire :ex4_ld_data_wf_49_49
  wire :ex4_ld_data_wf_50_50
  wire :ex4_ld_data_wf_51_51
  wire :ex4_ld_data_wf_52_52
  wire :ex4_ld_data_wf_53_53
  wire :ex4_ld_data_wf_54_54
  wire :ex4_ld_data_wf_55_55
  wire :ex4_ld_data_wf_56_56
  wire :ex4_ld_data_wf_57_57
  wire :ex4_ld_data_wf_58_58
  wire :ex4_ld_data_wf_59_59
  wire :ex4_ld_data_wf_60_60
  wire :ex4_ld_data_wf_61_61
  wire :ex4_ld_data_wf_62_62
  wire :ex4_ld_data_wf_63_63
  wire :ex4_ld_data_wf_128_64, width: 65
  wire :ex4_ld_data_wg_15_0, width: 16
  wire :ex4_ld_data_wg_16_16
  wire :ex4_ld_data_wg_17_17
  wire :ex4_ld_data_wg_18_18
  wire :ex4_ld_data_wg_19_19
  wire :ex4_ld_data_wg_20_20
  wire :ex4_ld_data_wg_21_21
  wire :ex4_ld_data_wg_22_22
  wire :ex4_ld_data_wg_23_23
  wire :ex4_ld_data_wg_24_24
  wire :ex4_ld_data_wg_25_25
  wire :ex4_ld_data_wg_26_26
  wire :ex4_ld_data_wg_27_27
  wire :ex4_ld_data_wg_28_28
  wire :ex4_ld_data_wg_29_29
  wire :ex4_ld_data_wg_30_30
  wire :ex4_ld_data_wg_31_31
  wire :ex4_ld_data_wg_32_32
  wire :ex4_ld_data_wg_33_33
  wire :ex4_ld_data_wg_34_34
  wire :ex4_ld_data_wg_35_35
  wire :ex4_ld_data_wg_36_36
  wire :ex4_ld_data_wg_37_37
  wire :ex4_ld_data_wg_38_38
  wire :ex4_ld_data_wg_39_39
  wire :ex4_ld_data_wg_40_40
  wire :ex4_ld_data_wg_41_41
  wire :ex4_ld_data_wg_42_42
  wire :ex4_ld_data_wg_43_43
  wire :ex4_ld_data_wg_44_44
  wire :ex4_ld_data_wg_45_45
  wire :ex4_ld_data_wg_46_46
  wire :ex4_ld_data_wg_47_47
  wire :ex4_ld_data_wg_48_48
  wire :ex4_ld_data_wg_49_49
  wire :ex4_ld_data_wg_50_50
  wire :ex4_ld_data_wg_51_51
  wire :ex4_ld_data_wg_52_52
  wire :ex4_ld_data_wg_53_53
  wire :ex4_ld_data_wg_54_54
  wire :ex4_ld_data_wg_55_55
  wire :ex4_ld_data_wg_56_56
  wire :ex4_ld_data_wg_57_57
  wire :ex4_ld_data_wg_58_58
  wire :ex4_ld_data_wg_59_59
  wire :ex4_ld_data_wg_60_60
  wire :ex4_ld_data_wg_61_61
  wire :ex4_ld_data_wg_62_62
  wire :ex4_ld_data_wg_63_63
  wire :ex4_ld_data_wg_128_64, width: 65
  wire :ex4_ld_data_wh_15_0, width: 16
  wire :ex4_ld_data_wh_16_16
  wire :ex4_ld_data_wh_17_17
  wire :ex4_ld_data_wh_18_18
  wire :ex4_ld_data_wh_19_19
  wire :ex4_ld_data_wh_20_20
  wire :ex4_ld_data_wh_21_21
  wire :ex4_ld_data_wh_22_22
  wire :ex4_ld_data_wh_23_23
  wire :ex4_ld_data_wh_24_24
  wire :ex4_ld_data_wh_25_25
  wire :ex4_ld_data_wh_26_26
  wire :ex4_ld_data_wh_27_27
  wire :ex4_ld_data_wh_28_28
  wire :ex4_ld_data_wh_29_29
  wire :ex4_ld_data_wh_30_30
  wire :ex4_ld_data_wh_31_31
  wire :ex4_ld_data_wh_32_32
  wire :ex4_ld_data_wh_33_33
  wire :ex4_ld_data_wh_34_34
  wire :ex4_ld_data_wh_35_35
  wire :ex4_ld_data_wh_36_36
  wire :ex4_ld_data_wh_37_37
  wire :ex4_ld_data_wh_38_38
  wire :ex4_ld_data_wh_39_39
  wire :ex4_ld_data_wh_40_40
  wire :ex4_ld_data_wh_41_41
  wire :ex4_ld_data_wh_42_42
  wire :ex4_ld_data_wh_43_43
  wire :ex4_ld_data_wh_44_44
  wire :ex4_ld_data_wh_45_45
  wire :ex4_ld_data_wh_46_46
  wire :ex4_ld_data_wh_47_47
  wire :ex4_ld_data_wh_48_48
  wire :ex4_ld_data_wh_49_49
  wire :ex4_ld_data_wh_50_50
  wire :ex4_ld_data_wh_51_51
  wire :ex4_ld_data_wh_52_52
  wire :ex4_ld_data_wh_53_53
  wire :ex4_ld_data_wh_54_54
  wire :ex4_ld_data_wh_55_55
  wire :ex4_ld_data_wh_56_56
  wire :ex4_ld_data_wh_57_57
  wire :ex4_ld_data_wh_58_58
  wire :ex4_ld_data_wh_59_59
  wire :ex4_ld_data_wh_60_60
  wire :ex4_ld_data_wh_61_61
  wire :ex4_ld_data_wh_62_62
  wire :ex4_ld_data_wh_63_63
  wire :ex4_ld_data_wh_128_64, width: 65
  wire :scan_out_0_0
  wire :scan_out_1_1
  wire :scan_out_2_2
  wire :scan_out_3_3
  wire :scan_out_4_4

  instance :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot
  port [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wa
  port :clk => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_0_sgrp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_1_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_2_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_3_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_4_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_5_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_6_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_out

  instance :l1dcrotrWA_l1dcrotrWA_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_arr_data => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :arr_data]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_byp_val => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq_byp_val => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_rmw_data => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq8_rmw_data => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :data_latched] => :l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched
  port [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :data_rot] => :l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :act]
  port :l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_in => [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :scan_in]
  port [:l1dcrotrWA_l1dcrotrWA_7_grp_bits, :scan_out] => :l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot
  port [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wb
  port :clk => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_0_sgrp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_1_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_2_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_3_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_4_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_5_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_6_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_out

  instance :l1dcrotrWB_l1dcrotrWB_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_arr_data => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :arr_data]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_byp_val => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq_byp_val => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_rmw_data => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq8_rmw_data => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :data_latched] => :l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched
  port [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :data_rot] => :l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :act]
  port :l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_in => [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :scan_in]
  port [:l1dcrotrWB_l1dcrotrWB_7_grp_bits, :scan_out] => :l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot
  port [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wc
  port :clk => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_0_sgrp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_1_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_2_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_3_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_4_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_5_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_6_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_out

  instance :l1dcrotrWC_l1dcrotrWC_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_arr_data => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :arr_data]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_byp_val => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq_byp_val => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_rmw_data => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq8_rmw_data => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :data_latched] => :l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched
  port [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :data_rot] => :l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :act]
  port :l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_in => [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :scan_in]
  port [:l1dcrotrWC_l1dcrotrWC_7_grp_bits, :scan_out] => :l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot
  port [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wd
  port :clk => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_0_sgrp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_1_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_2_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_3_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_4_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_5_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_6_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_out

  instance :l1dcrotrWD_l1dcrotrWD_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_arr_data => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :arr_data]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_byp_val => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq_byp_val => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_rmw_data => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq8_rmw_data => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :data_latched] => :l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched
  port [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :data_rot] => :l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :act]
  port :l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_in => [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :scan_in]
  port [:l1dcrotrWD_l1dcrotrWD_7_grp_bits, :scan_out] => :l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot
  port [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_we
  port :clk => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_0_sgrp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_1_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_2_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_3_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_4_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_5_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_6_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_out

  instance :l1dcrotrWE_l1dcrotrWE_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_arr_data => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :arr_data]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_byp_val => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq_byp_val => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_rmw_data => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq8_rmw_data => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :data_latched] => :l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched
  port [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :data_rot] => :l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :act]
  port :l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_in => [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :scan_in]
  port [:l1dcrotrWE_l1dcrotrWE_7_grp_bits, :scan_out] => :l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot
  port [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wf
  port :clk => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_0_sgrp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_1_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_2_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_3_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_4_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_5_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_6_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_out

  instance :l1dcrotrWF_l1dcrotrWF_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_arr_data => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :arr_data]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_byp_val => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq_byp_val => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_rmw_data => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq8_rmw_data => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :data_latched] => :l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched
  port [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :data_rot] => :l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :act]
  port :l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_in => [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :scan_in]
  port [:l1dcrotrWF_l1dcrotrWF_7_grp_bits, :scan_out] => :l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot
  port [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wg
  port :clk => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_0_sgrp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_1_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_2_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_3_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_4_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_5_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_6_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_out

  instance :l1dcrotrWG_l1dcrotrWG_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_arr_data => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :arr_data]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_byp_val => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq_byp_val => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_rmw_data => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq8_rmw_data => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :data_latched] => :l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched
  port [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :data_rot] => :l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :act]
  port :l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_in => [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :scan_in]
  port [:l1dcrotrWG_l1dcrotrWG_7_grp_bits, :scan_out] => :l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, TriRot16sRu
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :be_rotate_sel]
  port :ctl_dat_ex3_algebraic => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :le_algebraic_sel]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :be_algebraic_sel]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot
  port [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :algebraic_bit] => :ex4_ld_alg_bit_wh
  port :clk => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_0_sgrp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_1_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_1_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_2_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_2_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_3_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_3_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_4_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_4_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_5_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_5_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_6_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_6_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_out

  instance :l1dcrotrWH_l1dcrotrWH_7_grp_bits, TriRot16Ru
  port :ctl_dat_ex3_opsize => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :opsize]
  port :ctl_dat_ex3_le_mode => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :le]
  port :ctl_dat_ex3_le_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :le_rotate_sel]
  port :ctl_dat_ex3_be_ld_rotsel => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :be_rotate_sel]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_arr_data => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :arr_data]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_byp_val => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :stq7_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq_byp_val => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :stq_byp_val]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_rmw_data => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :stq7_rmw_data]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq8_rmw_data => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :stq8_rmw_data]
  port [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :data_latched] => :l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched
  port [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :data_rot] => :l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot
  port :clk => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :clk]
  port :rst => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :rst]
  port :vdd => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :vdd]
  port :gnd => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :gnd]
  port :delay_lclkr_dc => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :mpw2_dc_b]
  port :func_sl_force => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :func_sl_force]
  port :func_sl_thold_0_b => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :func_sl_thold_0_b]
  port :sg_0 => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :sg_0]
  port :ex3_stg_act => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :act]
  port :l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_in => [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :scan_in]
  port [:l1dcrotrWH_l1dcrotrWH_7_grp_bits, :scan_out] => :l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_out

  instance :ex5_ld_hit_data_reg, TriRegk21
  port :vdd => [:ex5_ld_hit_data_reg, :vd]
  port :gnd => [:ex5_ld_hit_data_reg, :gd]
  port :clk => [:ex5_ld_hit_data_reg, :clk]
  port :rst => [:ex5_ld_hit_data_reg, :rst]
  port :ex4_stg_act => [:ex5_ld_hit_data_reg, :act]
  port :func_nsl_force => [:ex5_ld_hit_data_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_ld_hit_data_reg, :thold_b]
  port :d_mode_dc => [:ex5_ld_hit_data_reg, :d_mode]
  port :sg_0 => [:ex5_ld_hit_data_reg, :sg]
  port :delay_lclkr_dc => [:ex5_ld_hit_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ld_hit_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ld_hit_data_reg, :mpw2_b]
  port :siv => [:ex5_ld_hit_data_reg, :scin]
  port :ex5_ld_hit_data_d => [:ex5_ld_hit_data_reg, :din]
  port [:ex5_ld_hit_data_reg, :scout] => :ex5_ld_hit_data_reg_scout
  port [:ex5_ld_hit_data_reg, :dout] => :ex5_ld_hit_data_q

  behavior do
    tiup <= lit(1, width: 1)
    _unused_1 = ((reduce_or(ex4_ld_data_wa_128_64) | reduce_or(ex4_ld_data_wb_128_64)) | reduce_or(ex4_ld_data_wc_128_64))
    _unused_2 = (((_unused_1 | reduce_or(ex4_ld_data_wd_128_64)) | reduce_or(ex4_ld_data_we_128_64)) | reduce_or(ex4_ld_data_wf_128_64))
    unused <= ((_unused_2 | reduce_or(ex4_ld_data_wg_128_64)) | reduce_or(ex4_ld_data_wh_128_64))
    inj_dcache_parity_b <= (~inj_dcache_parity)
    arr_rd_data32_b <= (~dcarr_rd_data[1119])
    stickbit32 <= (~(arr_rd_data32_b & inj_dcache_parity_b))
    dcarr_rd_data_wa <= cat(dcarr_rd_data[1151..1120], stickbit32, dcarr_rd_data[1118..1024])
    dcarr_rd_data_wb <= dcarr_rd_data[1007..880]
    dcarr_rd_data_wc <= dcarr_rd_data[863..736]
    dcarr_rd_data_wd <= dcarr_rd_data[719..592]
    dcarr_rd_data_we <= dcarr_rd_data[575..448]
    dcarr_rd_data_wf <= dcarr_rd_data[431..304]
    dcarr_rd_data_wg <= dcarr_rd_data[287..160]
    dcarr_rd_data_wh <= dcarr_rd_data[143..16]
    dcarr_rd_parity_wa <= dcarr_rd_data[1023..1008]
    dcarr_rd_parity_wb <= dcarr_rd_data[879..864]
    dcarr_rd_parity_wc <= dcarr_rd_data[735..720]
    dcarr_rd_parity_wd <= dcarr_rd_data[591..576]
    dcarr_rd_parity_we <= dcarr_rd_data[447..432]
    dcarr_rd_parity_wf <= dcarr_rd_data[303..288]
    dcarr_rd_parity_wg <= dcarr_rd_data[159..144]
    dcarr_rd_parity_wh <= dcarr_rd_data[15..0]
    dcarr_perr_det_wa <= (reduce_or(dcarr_perr_byte_wa) & (~stq_byp_val_wabcd[3]))
    dcarr_perr_det_wb <= (reduce_or(dcarr_perr_byte_wb) & (~stq_byp_val_wabcd[2]))
    dcarr_perr_det_wc <= (reduce_or(dcarr_perr_byte_wc) & (~stq_byp_val_wabcd[1]))
    dcarr_perr_det_wd <= (reduce_or(dcarr_perr_byte_wd) & (~stq_byp_val_wabcd[0]))
    dcarr_perr_det_we <= (reduce_or(dcarr_perr_byte_we) & (~stq_byp_val_wefgh[3]))
    dcarr_perr_det_wf <= (reduce_or(dcarr_perr_byte_wf) & (~stq_byp_val_wefgh[2]))
    dcarr_perr_det_wg <= (reduce_or(dcarr_perr_byte_wg) & (~stq_byp_val_wefgh[1]))
    dcarr_perr_det_wh <= (reduce_or(dcarr_perr_byte_wh) & (~stq_byp_val_wefgh[0]))
    dcarr_data_perr_way <= cat(
      dcarr_perr_det_wa, dcarr_perr_det_wb, dcarr_perr_det_wc, dcarr_perr_det_wd, dcarr_perr_det_we,
      dcarr_perr_det_wf, dcarr_perr_det_wg, dcarr_perr_det_wh
    )
    _ex5_ld_hit_data_d_3 = cat(
      ex4_ld_data_wa_63_63, ex4_ld_data_wa_62_62, ex4_ld_data_wa_61_61, ex4_ld_data_wa_60_60,
      ex4_ld_data_wa_59_59, ex4_ld_data_wa_58_58, ex4_ld_data_wa_57_57, ex4_ld_data_wa_56_56,
      ex4_ld_data_wa_55_55, ex4_ld_data_wa_54_54, ex4_ld_data_wa_53_53, ex4_ld_data_wa_52_52,
      ex4_ld_data_wa_51_51, ex4_ld_data_wa_50_50, ex4_ld_data_wa_49_49, ex4_ld_data_wa_48_48,
      ex4_ld_data_wa_47_47, ex4_ld_data_wa_46_46, ex4_ld_data_wa_45_45, ex4_ld_data_wa_44_44,
      ex4_ld_data_wa_43_43, ex4_ld_data_wa_42_42, ex4_ld_data_wa_41_41, ex4_ld_data_wa_40_40,
      ex4_ld_data_wa_39_39, ex4_ld_data_wa_38_38, ex4_ld_data_wa_37_37, ex4_ld_data_wa_36_36,
      ex4_ld_data_wa_35_35, ex4_ld_data_wa_34_34, ex4_ld_data_wa_33_33, ex4_ld_data_wa_32_32,
      ex4_ld_data_wa_31_31, ex4_ld_data_wa_30_30, ex4_ld_data_wa_29_29, ex4_ld_data_wa_28_28,
      ex4_ld_data_wa_27_27, ex4_ld_data_wa_26_26, ex4_ld_data_wa_25_25, ex4_ld_data_wa_24_24,
      ex4_ld_data_wa_23_23, ex4_ld_data_wa_22_22, ex4_ld_data_wa_21_21, ex4_ld_data_wa_20_20,
      ex4_ld_data_wa_19_19, ex4_ld_data_wa_18_18, ex4_ld_data_wa_17_17, ex4_ld_data_wa_16_16,
      ex4_ld_data_wa_15_0
    )
    _ex5_ld_hit_data_d_4 = cat(
      ex4_ld_data_wb_63_63, ex4_ld_data_wb_62_62, ex4_ld_data_wb_61_61, ex4_ld_data_wb_60_60,
      ex4_ld_data_wb_59_59, ex4_ld_data_wb_58_58, ex4_ld_data_wb_57_57, ex4_ld_data_wb_56_56,
      ex4_ld_data_wb_55_55, ex4_ld_data_wb_54_54, ex4_ld_data_wb_53_53, ex4_ld_data_wb_52_52,
      ex4_ld_data_wb_51_51, ex4_ld_data_wb_50_50, ex4_ld_data_wb_49_49, ex4_ld_data_wb_48_48,
      ex4_ld_data_wb_47_47, ex4_ld_data_wb_46_46, ex4_ld_data_wb_45_45, ex4_ld_data_wb_44_44,
      ex4_ld_data_wb_43_43, ex4_ld_data_wb_42_42, ex4_ld_data_wb_41_41, ex4_ld_data_wb_40_40,
      ex4_ld_data_wb_39_39, ex4_ld_data_wb_38_38, ex4_ld_data_wb_37_37, ex4_ld_data_wb_36_36,
      ex4_ld_data_wb_35_35, ex4_ld_data_wb_34_34, ex4_ld_data_wb_33_33, ex4_ld_data_wb_32_32,
      ex4_ld_data_wb_31_31, ex4_ld_data_wb_30_30, ex4_ld_data_wb_29_29, ex4_ld_data_wb_28_28,
      ex4_ld_data_wb_27_27, ex4_ld_data_wb_26_26, ex4_ld_data_wb_25_25, ex4_ld_data_wb_24_24,
      ex4_ld_data_wb_23_23, ex4_ld_data_wb_22_22, ex4_ld_data_wb_21_21, ex4_ld_data_wb_20_20,
      ex4_ld_data_wb_19_19, ex4_ld_data_wb_18_18, ex4_ld_data_wb_17_17, ex4_ld_data_wb_16_16,
      ex4_ld_data_wb_15_0
    )
    _ex5_ld_hit_data_d_5 = ((_ex5_ld_hit_data_d_3 & ctl_dat_ex4_way_hit[7].replicate(64)) | (_ex5_ld_hit_data_d_4 & ctl_dat_ex4_way_hit[6].replicate(64)))
    _ex5_ld_hit_data_d_6 = cat(
      ex4_ld_data_wc_63_63, ex4_ld_data_wc_62_62, ex4_ld_data_wc_61_61, ex4_ld_data_wc_60_60,
      ex4_ld_data_wc_59_59, ex4_ld_data_wc_58_58, ex4_ld_data_wc_57_57, ex4_ld_data_wc_56_56,
      ex4_ld_data_wc_55_55, ex4_ld_data_wc_54_54, ex4_ld_data_wc_53_53, ex4_ld_data_wc_52_52,
      ex4_ld_data_wc_51_51, ex4_ld_data_wc_50_50, ex4_ld_data_wc_49_49, ex4_ld_data_wc_48_48,
      ex4_ld_data_wc_47_47, ex4_ld_data_wc_46_46, ex4_ld_data_wc_45_45, ex4_ld_data_wc_44_44,
      ex4_ld_data_wc_43_43, ex4_ld_data_wc_42_42, ex4_ld_data_wc_41_41, ex4_ld_data_wc_40_40,
      ex4_ld_data_wc_39_39, ex4_ld_data_wc_38_38, ex4_ld_data_wc_37_37, ex4_ld_data_wc_36_36,
      ex4_ld_data_wc_35_35, ex4_ld_data_wc_34_34, ex4_ld_data_wc_33_33, ex4_ld_data_wc_32_32,
      ex4_ld_data_wc_31_31, ex4_ld_data_wc_30_30, ex4_ld_data_wc_29_29, ex4_ld_data_wc_28_28,
      ex4_ld_data_wc_27_27, ex4_ld_data_wc_26_26, ex4_ld_data_wc_25_25, ex4_ld_data_wc_24_24,
      ex4_ld_data_wc_23_23, ex4_ld_data_wc_22_22, ex4_ld_data_wc_21_21, ex4_ld_data_wc_20_20,
      ex4_ld_data_wc_19_19, ex4_ld_data_wc_18_18, ex4_ld_data_wc_17_17, ex4_ld_data_wc_16_16,
      ex4_ld_data_wc_15_0
    )
    _ex5_ld_hit_data_d_7 = cat(
      ex4_ld_data_wd_63_63, ex4_ld_data_wd_62_62, ex4_ld_data_wd_61_61, ex4_ld_data_wd_60_60,
      ex4_ld_data_wd_59_59, ex4_ld_data_wd_58_58, ex4_ld_data_wd_57_57, ex4_ld_data_wd_56_56,
      ex4_ld_data_wd_55_55, ex4_ld_data_wd_54_54, ex4_ld_data_wd_53_53, ex4_ld_data_wd_52_52,
      ex4_ld_data_wd_51_51, ex4_ld_data_wd_50_50, ex4_ld_data_wd_49_49, ex4_ld_data_wd_48_48,
      ex4_ld_data_wd_47_47, ex4_ld_data_wd_46_46, ex4_ld_data_wd_45_45, ex4_ld_data_wd_44_44,
      ex4_ld_data_wd_43_43, ex4_ld_data_wd_42_42, ex4_ld_data_wd_41_41, ex4_ld_data_wd_40_40,
      ex4_ld_data_wd_39_39, ex4_ld_data_wd_38_38, ex4_ld_data_wd_37_37, ex4_ld_data_wd_36_36,
      ex4_ld_data_wd_35_35, ex4_ld_data_wd_34_34, ex4_ld_data_wd_33_33, ex4_ld_data_wd_32_32,
      ex4_ld_data_wd_31_31, ex4_ld_data_wd_30_30, ex4_ld_data_wd_29_29, ex4_ld_data_wd_28_28,
      ex4_ld_data_wd_27_27, ex4_ld_data_wd_26_26, ex4_ld_data_wd_25_25, ex4_ld_data_wd_24_24,
      ex4_ld_data_wd_23_23, ex4_ld_data_wd_22_22, ex4_ld_data_wd_21_21, ex4_ld_data_wd_20_20,
      ex4_ld_data_wd_19_19, ex4_ld_data_wd_18_18, ex4_ld_data_wd_17_17, ex4_ld_data_wd_16_16,
      ex4_ld_data_wd_15_0
    )
    _ex5_ld_hit_data_d_8 = ((_ex5_ld_hit_data_d_5 | (_ex5_ld_hit_data_d_6 & ctl_dat_ex4_way_hit[5].replicate(64))) | (_ex5_ld_hit_data_d_7 & ctl_dat_ex4_way_hit[4].replicate(64)))
    _ex5_ld_hit_data_d_9 = cat(
      ex4_ld_data_we_63_63, ex4_ld_data_we_62_62, ex4_ld_data_we_61_61, ex4_ld_data_we_60_60,
      ex4_ld_data_we_59_59, ex4_ld_data_we_58_58, ex4_ld_data_we_57_57, ex4_ld_data_we_56_56,
      ex4_ld_data_we_55_55, ex4_ld_data_we_54_54, ex4_ld_data_we_53_53, ex4_ld_data_we_52_52,
      ex4_ld_data_we_51_51, ex4_ld_data_we_50_50, ex4_ld_data_we_49_49, ex4_ld_data_we_48_48,
      ex4_ld_data_we_47_47, ex4_ld_data_we_46_46, ex4_ld_data_we_45_45, ex4_ld_data_we_44_44,
      ex4_ld_data_we_43_43, ex4_ld_data_we_42_42, ex4_ld_data_we_41_41, ex4_ld_data_we_40_40,
      ex4_ld_data_we_39_39, ex4_ld_data_we_38_38, ex4_ld_data_we_37_37, ex4_ld_data_we_36_36,
      ex4_ld_data_we_35_35, ex4_ld_data_we_34_34, ex4_ld_data_we_33_33, ex4_ld_data_we_32_32,
      ex4_ld_data_we_31_31, ex4_ld_data_we_30_30, ex4_ld_data_we_29_29, ex4_ld_data_we_28_28,
      ex4_ld_data_we_27_27, ex4_ld_data_we_26_26, ex4_ld_data_we_25_25, ex4_ld_data_we_24_24,
      ex4_ld_data_we_23_23, ex4_ld_data_we_22_22, ex4_ld_data_we_21_21, ex4_ld_data_we_20_20,
      ex4_ld_data_we_19_19, ex4_ld_data_we_18_18, ex4_ld_data_we_17_17, ex4_ld_data_we_16_16,
      ex4_ld_data_we_15_0
    )
    _ex5_ld_hit_data_d_10 = cat(
      ex4_ld_data_wf_63_63, ex4_ld_data_wf_62_62, ex4_ld_data_wf_61_61, ex4_ld_data_wf_60_60,
      ex4_ld_data_wf_59_59, ex4_ld_data_wf_58_58, ex4_ld_data_wf_57_57, ex4_ld_data_wf_56_56,
      ex4_ld_data_wf_55_55, ex4_ld_data_wf_54_54, ex4_ld_data_wf_53_53, ex4_ld_data_wf_52_52,
      ex4_ld_data_wf_51_51, ex4_ld_data_wf_50_50, ex4_ld_data_wf_49_49, ex4_ld_data_wf_48_48,
      ex4_ld_data_wf_47_47, ex4_ld_data_wf_46_46, ex4_ld_data_wf_45_45, ex4_ld_data_wf_44_44,
      ex4_ld_data_wf_43_43, ex4_ld_data_wf_42_42, ex4_ld_data_wf_41_41, ex4_ld_data_wf_40_40,
      ex4_ld_data_wf_39_39, ex4_ld_data_wf_38_38, ex4_ld_data_wf_37_37, ex4_ld_data_wf_36_36,
      ex4_ld_data_wf_35_35, ex4_ld_data_wf_34_34, ex4_ld_data_wf_33_33, ex4_ld_data_wf_32_32,
      ex4_ld_data_wf_31_31, ex4_ld_data_wf_30_30, ex4_ld_data_wf_29_29, ex4_ld_data_wf_28_28,
      ex4_ld_data_wf_27_27, ex4_ld_data_wf_26_26, ex4_ld_data_wf_25_25, ex4_ld_data_wf_24_24,
      ex4_ld_data_wf_23_23, ex4_ld_data_wf_22_22, ex4_ld_data_wf_21_21, ex4_ld_data_wf_20_20,
      ex4_ld_data_wf_19_19, ex4_ld_data_wf_18_18, ex4_ld_data_wf_17_17, ex4_ld_data_wf_16_16,
      ex4_ld_data_wf_15_0
    )
    _ex5_ld_hit_data_d_11 = ((_ex5_ld_hit_data_d_8 | (_ex5_ld_hit_data_d_9 & ctl_dat_ex4_way_hit[3].replicate(64))) | (_ex5_ld_hit_data_d_10 & ctl_dat_ex4_way_hit[2].replicate(64)))
    _ex5_ld_hit_data_d_12 = cat(
      ex4_ld_data_wg_63_63, ex4_ld_data_wg_62_62, ex4_ld_data_wg_61_61, ex4_ld_data_wg_60_60,
      ex4_ld_data_wg_59_59, ex4_ld_data_wg_58_58, ex4_ld_data_wg_57_57, ex4_ld_data_wg_56_56,
      ex4_ld_data_wg_55_55, ex4_ld_data_wg_54_54, ex4_ld_data_wg_53_53, ex4_ld_data_wg_52_52,
      ex4_ld_data_wg_51_51, ex4_ld_data_wg_50_50, ex4_ld_data_wg_49_49, ex4_ld_data_wg_48_48,
      ex4_ld_data_wg_47_47, ex4_ld_data_wg_46_46, ex4_ld_data_wg_45_45, ex4_ld_data_wg_44_44,
      ex4_ld_data_wg_43_43, ex4_ld_data_wg_42_42, ex4_ld_data_wg_41_41, ex4_ld_data_wg_40_40,
      ex4_ld_data_wg_39_39, ex4_ld_data_wg_38_38, ex4_ld_data_wg_37_37, ex4_ld_data_wg_36_36,
      ex4_ld_data_wg_35_35, ex4_ld_data_wg_34_34, ex4_ld_data_wg_33_33, ex4_ld_data_wg_32_32,
      ex4_ld_data_wg_31_31, ex4_ld_data_wg_30_30, ex4_ld_data_wg_29_29, ex4_ld_data_wg_28_28,
      ex4_ld_data_wg_27_27, ex4_ld_data_wg_26_26, ex4_ld_data_wg_25_25, ex4_ld_data_wg_24_24,
      ex4_ld_data_wg_23_23, ex4_ld_data_wg_22_22, ex4_ld_data_wg_21_21, ex4_ld_data_wg_20_20,
      ex4_ld_data_wg_19_19, ex4_ld_data_wg_18_18, ex4_ld_data_wg_17_17, ex4_ld_data_wg_16_16,
      ex4_ld_data_wg_15_0
    )
    _ex5_ld_hit_data_d_13 = cat(
      ex4_ld_data_wh_63_63, ex4_ld_data_wh_62_62, ex4_ld_data_wh_61_61, ex4_ld_data_wh_60_60,
      ex4_ld_data_wh_59_59, ex4_ld_data_wh_58_58, ex4_ld_data_wh_57_57, ex4_ld_data_wh_56_56,
      ex4_ld_data_wh_55_55, ex4_ld_data_wh_54_54, ex4_ld_data_wh_53_53, ex4_ld_data_wh_52_52,
      ex4_ld_data_wh_51_51, ex4_ld_data_wh_50_50, ex4_ld_data_wh_49_49, ex4_ld_data_wh_48_48,
      ex4_ld_data_wh_47_47, ex4_ld_data_wh_46_46, ex4_ld_data_wh_45_45, ex4_ld_data_wh_44_44,
      ex4_ld_data_wh_43_43, ex4_ld_data_wh_42_42, ex4_ld_data_wh_41_41, ex4_ld_data_wh_40_40,
      ex4_ld_data_wh_39_39, ex4_ld_data_wh_38_38, ex4_ld_data_wh_37_37, ex4_ld_data_wh_36_36,
      ex4_ld_data_wh_35_35, ex4_ld_data_wh_34_34, ex4_ld_data_wh_33_33, ex4_ld_data_wh_32_32,
      ex4_ld_data_wh_31_31, ex4_ld_data_wh_30_30, ex4_ld_data_wh_29_29, ex4_ld_data_wh_28_28,
      ex4_ld_data_wh_27_27, ex4_ld_data_wh_26_26, ex4_ld_data_wh_25_25, ex4_ld_data_wh_24_24,
      ex4_ld_data_wh_23_23, ex4_ld_data_wh_22_22, ex4_ld_data_wh_21_21, ex4_ld_data_wh_20_20,
      ex4_ld_data_wh_19_19, ex4_ld_data_wh_18_18, ex4_ld_data_wh_17_17, ex4_ld_data_wh_16_16,
      ex4_ld_data_wh_15_0
    )
    ex5_ld_hit_data_d <= ((_ex5_ld_hit_data_d_11 | (_ex5_ld_hit_data_d_12 & ctl_dat_ex4_way_hit[1].replicate(64))) | (_ex5_ld_hit_data_d_13 & ctl_dat_ex4_way_hit[0].replicate(64)))
    ex5_ld_hit_data <= ex5_ld_hit_data_q
    stq6_rd_data_wa <= cat(dcarr_rd_data_wa, dcarr_rd_parity_wa)
    stq6_rd_data_wb <= cat(dcarr_rd_data_wb, dcarr_rd_parity_wb)
    stq6_rd_data_wc <= cat(dcarr_rd_data_wc, dcarr_rd_parity_wc)
    stq6_rd_data_wd <= cat(dcarr_rd_data_wd, dcarr_rd_parity_wd)
    stq6_rd_data_we <= cat(dcarr_rd_data_we, dcarr_rd_parity_we)
    stq6_rd_data_wf <= cat(dcarr_rd_data_wf, dcarr_rd_parity_wf)
    stq6_rd_data_wg <= cat(dcarr_rd_data_wg, dcarr_rd_parity_wg)
    stq6_rd_data_wh <= cat(dcarr_rd_data_wh, dcarr_rd_parity_wh)
    siv <= cat(sov[62..0], scan_in[4])
    _rot_wa_scan_in_14 = cat(
      l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_out
    )
    rot_wa_scan_in <= cat(_rot_wa_scan_in_14, scan_in[3])
    _rot_wb_scan_in_15 = cat(
      l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_out
    )
    rot_wb_scan_in <= cat(_rot_wb_scan_in_15, l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_out)
    _rot_wc_scan_in_16 = cat(
      l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_out
    )
    rot_wc_scan_in <= cat(_rot_wc_scan_in_16, scan_in[2])
    _rot_wd_scan_in_17 = cat(
      l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_out
    )
    rot_wd_scan_in <= cat(_rot_wd_scan_in_17, l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_out)
    _rot_we_scan_in_18 = cat(
      l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_out
    )
    rot_we_scan_in <= cat(_rot_we_scan_in_18, scan_in[1])
    _rot_wf_scan_in_19 = cat(
      l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_out
    )
    rot_wf_scan_in <= cat(_rot_wf_scan_in_19, l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_out)
    _rot_wg_scan_in_20 = cat(
      l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_out
    )
    rot_wg_scan_in <= cat(_rot_wg_scan_in_20, scan_in[0])
    _rot_wh_scan_in_21 = cat(
      l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_out
    )
    rot_wh_scan_in <= cat(_rot_wh_scan_in_21, l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_out)
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_arr_data <= dcarr_rd_data_wa[127..112]
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[143..128]
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[143..128]
    l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_arr_data <= dcarr_rd_data_wa[111..96]
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[127..112]
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[127..112]
    l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_arr_data <= dcarr_rd_data_wa[95..80]
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[111..96]
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[111..96]
    l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_arr_data <= dcarr_rd_data_wa[79..64]
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[95..80]
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[95..80]
    l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_arr_data <= dcarr_rd_data_wa[63..48]
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[79..64]
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[79..64]
    l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_arr_data <= dcarr_rd_data_wa[47..32]
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[63..48]
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[63..48]
    l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_arr_data <= dcarr_rd_data_wa[31..16]
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[47..32]
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[47..32]
    l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_out
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_arr_data <= dcarr_rd_data_wa[15..0]
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq_byp_val <= stq_byp_val_wabcd[3]
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[31..16]
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[31..16]
    l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_in <= scan_in[3]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_arr_data <= dcarr_rd_data_wb[127..112]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[143..128]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[143..128]
    l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_arr_data <= dcarr_rd_data_wb[111..96]
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[127..112]
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[127..112]
    l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_arr_data <= dcarr_rd_data_wb[95..80]
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[111..96]
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[111..96]
    l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_arr_data <= dcarr_rd_data_wb[79..64]
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[95..80]
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[95..80]
    l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_arr_data <= dcarr_rd_data_wb[63..48]
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[79..64]
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[79..64]
    l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_arr_data <= dcarr_rd_data_wb[47..32]
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[63..48]
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[63..48]
    l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_arr_data <= dcarr_rd_data_wb[31..16]
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[47..32]
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[47..32]
    l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_in <= l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_out
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_arr_data <= dcarr_rd_data_wb[15..0]
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq_byp_val <= stq_byp_val_wabcd[2]
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[31..16]
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[31..16]
    l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_in <= l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_arr_data <= dcarr_rd_data_wc[127..112]
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[143..128]
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[143..128]
    l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_arr_data <= dcarr_rd_data_wc[111..96]
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[127..112]
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[127..112]
    l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_arr_data <= dcarr_rd_data_wc[95..80]
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[111..96]
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[111..96]
    l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_arr_data <= dcarr_rd_data_wc[79..64]
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[95..80]
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[95..80]
    l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_arr_data <= dcarr_rd_data_wc[63..48]
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[79..64]
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[79..64]
    l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_arr_data <= dcarr_rd_data_wc[47..32]
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[63..48]
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[63..48]
    l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_arr_data <= dcarr_rd_data_wc[31..16]
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[47..32]
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[47..32]
    l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_out
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_arr_data <= dcarr_rd_data_wc[15..0]
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq_byp_val <= stq_byp_val_wabcd[1]
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[31..16]
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[31..16]
    l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_in <= scan_in[2]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_arr_data <= dcarr_rd_data_wd[127..112]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[143..128]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[143..128]
    l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_arr_data <= dcarr_rd_data_wd[111..96]
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[127..112]
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[127..112]
    l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_arr_data <= dcarr_rd_data_wd[95..80]
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[111..96]
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[111..96]
    l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_arr_data <= dcarr_rd_data_wd[79..64]
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[95..80]
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[95..80]
    l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_arr_data <= dcarr_rd_data_wd[63..48]
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[79..64]
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[79..64]
    l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_arr_data <= dcarr_rd_data_wd[47..32]
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[63..48]
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[63..48]
    l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_arr_data <= dcarr_rd_data_wd[31..16]
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[47..32]
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[47..32]
    l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_in <= l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_out
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_arr_data <= dcarr_rd_data_wd[15..0]
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_byp_val <= stq7_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq_byp_val <= stq_byp_val_wabcd[0]
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wabcd[31..16]
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wabcd[31..16]
    l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_in <= l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_arr_data <= dcarr_rd_data_we[127..112]
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[143..128]
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[143..128]
    l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_arr_data <= dcarr_rd_data_we[111..96]
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[127..112]
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[127..112]
    l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_arr_data <= dcarr_rd_data_we[95..80]
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[111..96]
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[111..96]
    l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_arr_data <= dcarr_rd_data_we[79..64]
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[95..80]
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[95..80]
    l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_arr_data <= dcarr_rd_data_we[63..48]
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[79..64]
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[79..64]
    l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_arr_data <= dcarr_rd_data_we[47..32]
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[63..48]
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[63..48]
    l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_arr_data <= dcarr_rd_data_we[31..16]
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[47..32]
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[47..32]
    l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_out
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_arr_data <= dcarr_rd_data_we[15..0]
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq_byp_val <= stq_byp_val_wefgh[3]
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[31..16]
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[31..16]
    l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_in <= scan_in[1]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_arr_data <= dcarr_rd_data_wf[127..112]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[143..128]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[143..128]
    l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_arr_data <= dcarr_rd_data_wf[111..96]
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[127..112]
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[127..112]
    l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_arr_data <= dcarr_rd_data_wf[95..80]
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[111..96]
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[111..96]
    l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_arr_data <= dcarr_rd_data_wf[79..64]
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[95..80]
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[95..80]
    l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_arr_data <= dcarr_rd_data_wf[63..48]
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[79..64]
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[79..64]
    l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_arr_data <= dcarr_rd_data_wf[47..32]
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[63..48]
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[63..48]
    l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_arr_data <= dcarr_rd_data_wf[31..16]
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[47..32]
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[47..32]
    l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_in <= l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_out
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_arr_data <= dcarr_rd_data_wf[15..0]
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq_byp_val <= stq_byp_val_wefgh[2]
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[31..16]
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[31..16]
    l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_in <= l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_arr_data <= dcarr_rd_data_wg[127..112]
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[143..128]
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[143..128]
    l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_arr_data <= dcarr_rd_data_wg[111..96]
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[127..112]
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[127..112]
    l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_arr_data <= dcarr_rd_data_wg[95..80]
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[111..96]
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[111..96]
    l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_arr_data <= dcarr_rd_data_wg[79..64]
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[95..80]
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[95..80]
    l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_arr_data <= dcarr_rd_data_wg[63..48]
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[79..64]
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[79..64]
    l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_arr_data <= dcarr_rd_data_wg[47..32]
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[63..48]
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[63..48]
    l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_arr_data <= dcarr_rd_data_wg[31..16]
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[47..32]
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[47..32]
    l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_out
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_arr_data <= dcarr_rd_data_wg[15..0]
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq_byp_val <= stq_byp_val_wefgh[1]
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[31..16]
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[31..16]
    l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_in <= scan_in[0]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_arr_data <= dcarr_rd_data_wh[127..112]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[143..128]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[143..128]
    l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_arr_data <= dcarr_rd_data_wh[111..96]
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[127..112]
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[127..112]
    l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_arr_data <= dcarr_rd_data_wh[95..80]
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[111..96]
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[111..96]
    l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_arr_data <= dcarr_rd_data_wh[79..64]
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[95..80]
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[95..80]
    l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_arr_data <= dcarr_rd_data_wh[63..48]
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[79..64]
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[79..64]
    l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_arr_data <= dcarr_rd_data_wh[47..32]
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[63..48]
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[63..48]
    l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_arr_data <= dcarr_rd_data_wh[31..16]
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[47..32]
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[47..32]
    l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_in <= l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_out
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_arr_data <= dcarr_rd_data_wh[15..0]
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_byp_val <= stq7_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq_byp_val <= stq_byp_val_wefgh[0]
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq7_rmw_data <= stq7_byp_data_wefgh[31..16]
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_stq8_rmw_data <= stq8_byp_data_wefgh[31..16]
    l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_in <= l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_out
    sov <= ex5_ld_hit_data_reg_scout
    _dcarr_perr_byte_wa_0_0_22 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[0] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wa_0_0_23 = ((_dcarr_perr_byte_wa_0_0_22 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[0]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wa_0_0_24 = ((_dcarr_perr_byte_wa_0_0_23 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[0]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wa_0_0_25 = ((_dcarr_perr_byte_wa_0_0_24 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[0]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wa_0_0 <= (_dcarr_perr_byte_wa_0_0_25 ^ dcarr_rd_parity_wa[0])
    _dcarr_perr_byte_wa_1_1_26 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[1] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wa_1_1_27 = ((_dcarr_perr_byte_wa_1_1_26 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[1]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wa_1_1_28 = ((_dcarr_perr_byte_wa_1_1_27 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[1]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wa_1_1_29 = ((_dcarr_perr_byte_wa_1_1_28 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[1]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wa_1_1 <= (_dcarr_perr_byte_wa_1_1_29 ^ dcarr_rd_parity_wa[1])
    _dcarr_perr_byte_wa_2_2_30 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[2] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wa_2_2_31 = ((_dcarr_perr_byte_wa_2_2_30 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[2]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wa_2_2_32 = ((_dcarr_perr_byte_wa_2_2_31 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[2]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wa_2_2_33 = ((_dcarr_perr_byte_wa_2_2_32 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[2]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wa_2_2 <= (_dcarr_perr_byte_wa_2_2_33 ^ dcarr_rd_parity_wa[2])
    _dcarr_perr_byte_wa_3_3_34 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[3] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wa_3_3_35 = ((_dcarr_perr_byte_wa_3_3_34 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[3]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wa_3_3_36 = ((_dcarr_perr_byte_wa_3_3_35 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[3]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wa_3_3_37 = ((_dcarr_perr_byte_wa_3_3_36 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[3]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wa_3_3 <= (_dcarr_perr_byte_wa_3_3_37 ^ dcarr_rd_parity_wa[3])
    _dcarr_perr_byte_wa_4_4_38 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[4] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wa_4_4_39 = ((_dcarr_perr_byte_wa_4_4_38 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[4]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wa_4_4_40 = ((_dcarr_perr_byte_wa_4_4_39 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[4]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wa_4_4_41 = ((_dcarr_perr_byte_wa_4_4_40 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[4]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wa_4_4 <= (_dcarr_perr_byte_wa_4_4_41 ^ dcarr_rd_parity_wa[4])
    _dcarr_perr_byte_wa_5_5_42 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[5] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wa_5_5_43 = ((_dcarr_perr_byte_wa_5_5_42 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[5]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wa_5_5_44 = ((_dcarr_perr_byte_wa_5_5_43 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[5]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wa_5_5_45 = ((_dcarr_perr_byte_wa_5_5_44 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[5]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wa_5_5 <= (_dcarr_perr_byte_wa_5_5_45 ^ dcarr_rd_parity_wa[5])
    _dcarr_perr_byte_wa_6_6_46 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[6] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wa_6_6_47 = ((_dcarr_perr_byte_wa_6_6_46 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[6]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wa_6_6_48 = ((_dcarr_perr_byte_wa_6_6_47 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[6]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wa_6_6_49 = ((_dcarr_perr_byte_wa_6_6_48 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[6]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wa_6_6 <= (_dcarr_perr_byte_wa_6_6_49 ^ dcarr_rd_parity_wa[6])
    _dcarr_perr_byte_wa_7_7_50 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[7] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wa_7_7_51 = ((_dcarr_perr_byte_wa_7_7_50 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[7]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wa_7_7_52 = ((_dcarr_perr_byte_wa_7_7_51 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[7]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wa_7_7_53 = ((_dcarr_perr_byte_wa_7_7_52 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[7]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wa_7_7 <= (_dcarr_perr_byte_wa_7_7_53 ^ dcarr_rd_parity_wa[7])
    _dcarr_perr_byte_wa_8_8_54 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[8] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wa_8_8_55 = ((_dcarr_perr_byte_wa_8_8_54 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[8]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wa_8_8_56 = ((_dcarr_perr_byte_wa_8_8_55 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[8]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wa_8_8_57 = ((_dcarr_perr_byte_wa_8_8_56 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[8]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wa_8_8 <= (_dcarr_perr_byte_wa_8_8_57 ^ dcarr_rd_parity_wa[8])
    _dcarr_perr_byte_wa_9_9_58 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[9] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wa_9_9_59 = ((_dcarr_perr_byte_wa_9_9_58 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[9]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wa_9_9_60 = ((_dcarr_perr_byte_wa_9_9_59 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[9]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wa_9_9_61 = ((_dcarr_perr_byte_wa_9_9_60 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[9]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wa_9_9 <= (_dcarr_perr_byte_wa_9_9_61 ^ dcarr_rd_parity_wa[9])
    _dcarr_perr_byte_wa_10_10_62 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[10] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wa_10_10_63 = ((_dcarr_perr_byte_wa_10_10_62 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[10]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wa_10_10_64 = ((_dcarr_perr_byte_wa_10_10_63 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[10]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wa_10_10_65 = ((_dcarr_perr_byte_wa_10_10_64 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[10]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wa_10_10 <= (_dcarr_perr_byte_wa_10_10_65 ^ dcarr_rd_parity_wa[10])
    _dcarr_perr_byte_wa_11_11_66 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[11] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wa_11_11_67 = ((_dcarr_perr_byte_wa_11_11_66 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[11]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wa_11_11_68 = ((_dcarr_perr_byte_wa_11_11_67 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[11]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wa_11_11_69 = ((_dcarr_perr_byte_wa_11_11_68 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[11]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wa_11_11 <= (_dcarr_perr_byte_wa_11_11_69 ^ dcarr_rd_parity_wa[11])
    _dcarr_perr_byte_wa_12_12_70 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[12] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wa_12_12_71 = ((_dcarr_perr_byte_wa_12_12_70 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[12]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wa_12_12_72 = ((_dcarr_perr_byte_wa_12_12_71 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[12]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wa_12_12_73 = ((_dcarr_perr_byte_wa_12_12_72 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[12]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wa_12_12 <= (_dcarr_perr_byte_wa_12_12_73 ^ dcarr_rd_parity_wa[12])
    _dcarr_perr_byte_wa_13_13_74 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[13] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wa_13_13_75 = ((_dcarr_perr_byte_wa_13_13_74 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[13]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wa_13_13_76 = ((_dcarr_perr_byte_wa_13_13_75 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[13]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wa_13_13_77 = ((_dcarr_perr_byte_wa_13_13_76 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[13]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wa_13_13 <= (_dcarr_perr_byte_wa_13_13_77 ^ dcarr_rd_parity_wa[13])
    _dcarr_perr_byte_wa_14_14_78 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[14] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wa_14_14_79 = ((_dcarr_perr_byte_wa_14_14_78 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[14]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wa_14_14_80 = ((_dcarr_perr_byte_wa_14_14_79 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[14]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wa_14_14_81 = ((_dcarr_perr_byte_wa_14_14_80 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[14]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wa_14_14 <= (_dcarr_perr_byte_wa_14_14_81 ^ dcarr_rd_parity_wa[14])
    _dcarr_perr_byte_wa_15_15_82 = (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched[15] ^ l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wa_15_15_83 = ((_dcarr_perr_byte_wa_15_15_82 ^ l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched[15]) ^ l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wa_15_15_84 = ((_dcarr_perr_byte_wa_15_15_83 ^ l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched[15]) ^ l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wa_15_15_85 = ((_dcarr_perr_byte_wa_15_15_84 ^ l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched[15]) ^ l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wa_15_15 <= (_dcarr_perr_byte_wa_15_15_85 ^ dcarr_rd_parity_wa[15])
    dcarr_perr_byte_wa <= cat(
      dcarr_perr_byte_wa_15_15, dcarr_perr_byte_wa_14_14, dcarr_perr_byte_wa_13_13,
      dcarr_perr_byte_wa_12_12, dcarr_perr_byte_wa_11_11, dcarr_perr_byte_wa_10_10,
      dcarr_perr_byte_wa_9_9, dcarr_perr_byte_wa_8_8, dcarr_perr_byte_wa_7_7, dcarr_perr_byte_wa_6_6,
      dcarr_perr_byte_wa_5_5, dcarr_perr_byte_wa_4_4, dcarr_perr_byte_wa_3_3, dcarr_perr_byte_wa_2_2,
      dcarr_perr_byte_wa_1_1, dcarr_perr_byte_wa_0_0
    )
    _dcarr_perr_byte_wb_0_0_86 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[0] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wb_0_0_87 = ((_dcarr_perr_byte_wb_0_0_86 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[0]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wb_0_0_88 = ((_dcarr_perr_byte_wb_0_0_87 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[0]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wb_0_0_89 = ((_dcarr_perr_byte_wb_0_0_88 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[0]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wb_0_0 <= (_dcarr_perr_byte_wb_0_0_89 ^ dcarr_rd_parity_wb[0])
    _dcarr_perr_byte_wb_1_1_90 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[1] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wb_1_1_91 = ((_dcarr_perr_byte_wb_1_1_90 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[1]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wb_1_1_92 = ((_dcarr_perr_byte_wb_1_1_91 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[1]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wb_1_1_93 = ((_dcarr_perr_byte_wb_1_1_92 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[1]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wb_1_1 <= (_dcarr_perr_byte_wb_1_1_93 ^ dcarr_rd_parity_wb[1])
    _dcarr_perr_byte_wb_2_2_94 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[2] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wb_2_2_95 = ((_dcarr_perr_byte_wb_2_2_94 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[2]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wb_2_2_96 = ((_dcarr_perr_byte_wb_2_2_95 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[2]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wb_2_2_97 = ((_dcarr_perr_byte_wb_2_2_96 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[2]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wb_2_2 <= (_dcarr_perr_byte_wb_2_2_97 ^ dcarr_rd_parity_wb[2])
    _dcarr_perr_byte_wb_3_3_98 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[3] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wb_3_3_99 = ((_dcarr_perr_byte_wb_3_3_98 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[3]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wb_3_3_100 = ((_dcarr_perr_byte_wb_3_3_99 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[3]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wb_3_3_101 = ((_dcarr_perr_byte_wb_3_3_100 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[3]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wb_3_3 <= (_dcarr_perr_byte_wb_3_3_101 ^ dcarr_rd_parity_wb[3])
    _dcarr_perr_byte_wb_4_4_102 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[4] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wb_4_4_103 = ((_dcarr_perr_byte_wb_4_4_102 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[4]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wb_4_4_104 = ((_dcarr_perr_byte_wb_4_4_103 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[4]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wb_4_4_105 = ((_dcarr_perr_byte_wb_4_4_104 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[4]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wb_4_4 <= (_dcarr_perr_byte_wb_4_4_105 ^ dcarr_rd_parity_wb[4])
    _dcarr_perr_byte_wb_5_5_106 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[5] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wb_5_5_107 = ((_dcarr_perr_byte_wb_5_5_106 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[5]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wb_5_5_108 = ((_dcarr_perr_byte_wb_5_5_107 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[5]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wb_5_5_109 = ((_dcarr_perr_byte_wb_5_5_108 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[5]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wb_5_5 <= (_dcarr_perr_byte_wb_5_5_109 ^ dcarr_rd_parity_wb[5])
    _dcarr_perr_byte_wb_6_6_110 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[6] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wb_6_6_111 = ((_dcarr_perr_byte_wb_6_6_110 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[6]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wb_6_6_112 = ((_dcarr_perr_byte_wb_6_6_111 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[6]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wb_6_6_113 = ((_dcarr_perr_byte_wb_6_6_112 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[6]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wb_6_6 <= (_dcarr_perr_byte_wb_6_6_113 ^ dcarr_rd_parity_wb[6])
    _dcarr_perr_byte_wb_7_7_114 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[7] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wb_7_7_115 = ((_dcarr_perr_byte_wb_7_7_114 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[7]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wb_7_7_116 = ((_dcarr_perr_byte_wb_7_7_115 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[7]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wb_7_7_117 = ((_dcarr_perr_byte_wb_7_7_116 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[7]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wb_7_7 <= (_dcarr_perr_byte_wb_7_7_117 ^ dcarr_rd_parity_wb[7])
    _dcarr_perr_byte_wb_8_8_118 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[8] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wb_8_8_119 = ((_dcarr_perr_byte_wb_8_8_118 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[8]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wb_8_8_120 = ((_dcarr_perr_byte_wb_8_8_119 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[8]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wb_8_8_121 = ((_dcarr_perr_byte_wb_8_8_120 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[8]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wb_8_8 <= (_dcarr_perr_byte_wb_8_8_121 ^ dcarr_rd_parity_wb[8])
    _dcarr_perr_byte_wb_9_9_122 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[9] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wb_9_9_123 = ((_dcarr_perr_byte_wb_9_9_122 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[9]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wb_9_9_124 = ((_dcarr_perr_byte_wb_9_9_123 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[9]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wb_9_9_125 = ((_dcarr_perr_byte_wb_9_9_124 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[9]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wb_9_9 <= (_dcarr_perr_byte_wb_9_9_125 ^ dcarr_rd_parity_wb[9])
    _dcarr_perr_byte_wb_10_10_126 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[10] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wb_10_10_127 = ((_dcarr_perr_byte_wb_10_10_126 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[10]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wb_10_10_128 = ((_dcarr_perr_byte_wb_10_10_127 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[10]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wb_10_10_129 = ((_dcarr_perr_byte_wb_10_10_128 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[10]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wb_10_10 <= (_dcarr_perr_byte_wb_10_10_129 ^ dcarr_rd_parity_wb[10])
    _dcarr_perr_byte_wb_11_11_130 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[11] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wb_11_11_131 = ((_dcarr_perr_byte_wb_11_11_130 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[11]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wb_11_11_132 = ((_dcarr_perr_byte_wb_11_11_131 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[11]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wb_11_11_133 = ((_dcarr_perr_byte_wb_11_11_132 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[11]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wb_11_11 <= (_dcarr_perr_byte_wb_11_11_133 ^ dcarr_rd_parity_wb[11])
    _dcarr_perr_byte_wb_12_12_134 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[12] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wb_12_12_135 = ((_dcarr_perr_byte_wb_12_12_134 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[12]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wb_12_12_136 = ((_dcarr_perr_byte_wb_12_12_135 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[12]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wb_12_12_137 = ((_dcarr_perr_byte_wb_12_12_136 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[12]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wb_12_12 <= (_dcarr_perr_byte_wb_12_12_137 ^ dcarr_rd_parity_wb[12])
    _dcarr_perr_byte_wb_13_13_138 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[13] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wb_13_13_139 = ((_dcarr_perr_byte_wb_13_13_138 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[13]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wb_13_13_140 = ((_dcarr_perr_byte_wb_13_13_139 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[13]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wb_13_13_141 = ((_dcarr_perr_byte_wb_13_13_140 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[13]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wb_13_13 <= (_dcarr_perr_byte_wb_13_13_141 ^ dcarr_rd_parity_wb[13])
    _dcarr_perr_byte_wb_14_14_142 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[14] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wb_14_14_143 = ((_dcarr_perr_byte_wb_14_14_142 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[14]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wb_14_14_144 = ((_dcarr_perr_byte_wb_14_14_143 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[14]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wb_14_14_145 = ((_dcarr_perr_byte_wb_14_14_144 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[14]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wb_14_14 <= (_dcarr_perr_byte_wb_14_14_145 ^ dcarr_rd_parity_wb[14])
    _dcarr_perr_byte_wb_15_15_146 = (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched[15] ^ l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wb_15_15_147 = ((_dcarr_perr_byte_wb_15_15_146 ^ l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched[15]) ^ l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wb_15_15_148 = ((_dcarr_perr_byte_wb_15_15_147 ^ l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched[15]) ^ l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wb_15_15_149 = ((_dcarr_perr_byte_wb_15_15_148 ^ l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched[15]) ^ l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wb_15_15 <= (_dcarr_perr_byte_wb_15_15_149 ^ dcarr_rd_parity_wb[15])
    dcarr_perr_byte_wb <= cat(
      dcarr_perr_byte_wb_15_15, dcarr_perr_byte_wb_14_14, dcarr_perr_byte_wb_13_13,
      dcarr_perr_byte_wb_12_12, dcarr_perr_byte_wb_11_11, dcarr_perr_byte_wb_10_10,
      dcarr_perr_byte_wb_9_9, dcarr_perr_byte_wb_8_8, dcarr_perr_byte_wb_7_7, dcarr_perr_byte_wb_6_6,
      dcarr_perr_byte_wb_5_5, dcarr_perr_byte_wb_4_4, dcarr_perr_byte_wb_3_3, dcarr_perr_byte_wb_2_2,
      dcarr_perr_byte_wb_1_1, dcarr_perr_byte_wb_0_0
    )
    _dcarr_perr_byte_wc_0_0_150 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[0] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wc_0_0_151 = ((_dcarr_perr_byte_wc_0_0_150 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[0]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wc_0_0_152 = ((_dcarr_perr_byte_wc_0_0_151 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[0]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wc_0_0_153 = ((_dcarr_perr_byte_wc_0_0_152 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[0]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wc_0_0 <= (_dcarr_perr_byte_wc_0_0_153 ^ dcarr_rd_parity_wc[0])
    _dcarr_perr_byte_wc_1_1_154 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[1] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wc_1_1_155 = ((_dcarr_perr_byte_wc_1_1_154 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[1]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wc_1_1_156 = ((_dcarr_perr_byte_wc_1_1_155 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[1]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wc_1_1_157 = ((_dcarr_perr_byte_wc_1_1_156 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[1]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wc_1_1 <= (_dcarr_perr_byte_wc_1_1_157 ^ dcarr_rd_parity_wc[1])
    _dcarr_perr_byte_wc_2_2_158 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[2] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wc_2_2_159 = ((_dcarr_perr_byte_wc_2_2_158 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[2]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wc_2_2_160 = ((_dcarr_perr_byte_wc_2_2_159 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[2]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wc_2_2_161 = ((_dcarr_perr_byte_wc_2_2_160 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[2]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wc_2_2 <= (_dcarr_perr_byte_wc_2_2_161 ^ dcarr_rd_parity_wc[2])
    _dcarr_perr_byte_wc_3_3_162 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[3] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wc_3_3_163 = ((_dcarr_perr_byte_wc_3_3_162 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[3]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wc_3_3_164 = ((_dcarr_perr_byte_wc_3_3_163 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[3]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wc_3_3_165 = ((_dcarr_perr_byte_wc_3_3_164 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[3]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wc_3_3 <= (_dcarr_perr_byte_wc_3_3_165 ^ dcarr_rd_parity_wc[3])
    _dcarr_perr_byte_wc_4_4_166 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[4] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wc_4_4_167 = ((_dcarr_perr_byte_wc_4_4_166 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[4]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wc_4_4_168 = ((_dcarr_perr_byte_wc_4_4_167 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[4]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wc_4_4_169 = ((_dcarr_perr_byte_wc_4_4_168 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[4]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wc_4_4 <= (_dcarr_perr_byte_wc_4_4_169 ^ dcarr_rd_parity_wc[4])
    _dcarr_perr_byte_wc_5_5_170 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[5] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wc_5_5_171 = ((_dcarr_perr_byte_wc_5_5_170 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[5]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wc_5_5_172 = ((_dcarr_perr_byte_wc_5_5_171 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[5]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wc_5_5_173 = ((_dcarr_perr_byte_wc_5_5_172 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[5]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wc_5_5 <= (_dcarr_perr_byte_wc_5_5_173 ^ dcarr_rd_parity_wc[5])
    _dcarr_perr_byte_wc_6_6_174 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[6] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wc_6_6_175 = ((_dcarr_perr_byte_wc_6_6_174 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[6]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wc_6_6_176 = ((_dcarr_perr_byte_wc_6_6_175 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[6]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wc_6_6_177 = ((_dcarr_perr_byte_wc_6_6_176 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[6]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wc_6_6 <= (_dcarr_perr_byte_wc_6_6_177 ^ dcarr_rd_parity_wc[6])
    _dcarr_perr_byte_wc_7_7_178 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[7] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wc_7_7_179 = ((_dcarr_perr_byte_wc_7_7_178 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[7]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wc_7_7_180 = ((_dcarr_perr_byte_wc_7_7_179 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[7]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wc_7_7_181 = ((_dcarr_perr_byte_wc_7_7_180 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[7]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wc_7_7 <= (_dcarr_perr_byte_wc_7_7_181 ^ dcarr_rd_parity_wc[7])
    _dcarr_perr_byte_wc_8_8_182 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[8] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wc_8_8_183 = ((_dcarr_perr_byte_wc_8_8_182 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[8]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wc_8_8_184 = ((_dcarr_perr_byte_wc_8_8_183 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[8]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wc_8_8_185 = ((_dcarr_perr_byte_wc_8_8_184 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[8]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wc_8_8 <= (_dcarr_perr_byte_wc_8_8_185 ^ dcarr_rd_parity_wc[8])
    _dcarr_perr_byte_wc_9_9_186 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[9] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wc_9_9_187 = ((_dcarr_perr_byte_wc_9_9_186 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[9]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wc_9_9_188 = ((_dcarr_perr_byte_wc_9_9_187 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[9]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wc_9_9_189 = ((_dcarr_perr_byte_wc_9_9_188 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[9]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wc_9_9 <= (_dcarr_perr_byte_wc_9_9_189 ^ dcarr_rd_parity_wc[9])
    _dcarr_perr_byte_wc_10_10_190 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[10] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wc_10_10_191 = ((_dcarr_perr_byte_wc_10_10_190 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[10]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wc_10_10_192 = ((_dcarr_perr_byte_wc_10_10_191 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[10]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wc_10_10_193 = ((_dcarr_perr_byte_wc_10_10_192 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[10]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wc_10_10 <= (_dcarr_perr_byte_wc_10_10_193 ^ dcarr_rd_parity_wc[10])
    _dcarr_perr_byte_wc_11_11_194 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[11] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wc_11_11_195 = ((_dcarr_perr_byte_wc_11_11_194 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[11]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wc_11_11_196 = ((_dcarr_perr_byte_wc_11_11_195 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[11]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wc_11_11_197 = ((_dcarr_perr_byte_wc_11_11_196 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[11]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wc_11_11 <= (_dcarr_perr_byte_wc_11_11_197 ^ dcarr_rd_parity_wc[11])
    _dcarr_perr_byte_wc_12_12_198 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[12] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wc_12_12_199 = ((_dcarr_perr_byte_wc_12_12_198 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[12]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wc_12_12_200 = ((_dcarr_perr_byte_wc_12_12_199 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[12]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wc_12_12_201 = ((_dcarr_perr_byte_wc_12_12_200 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[12]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wc_12_12 <= (_dcarr_perr_byte_wc_12_12_201 ^ dcarr_rd_parity_wc[12])
    _dcarr_perr_byte_wc_13_13_202 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[13] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wc_13_13_203 = ((_dcarr_perr_byte_wc_13_13_202 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[13]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wc_13_13_204 = ((_dcarr_perr_byte_wc_13_13_203 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[13]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wc_13_13_205 = ((_dcarr_perr_byte_wc_13_13_204 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[13]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wc_13_13 <= (_dcarr_perr_byte_wc_13_13_205 ^ dcarr_rd_parity_wc[13])
    _dcarr_perr_byte_wc_14_14_206 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[14] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wc_14_14_207 = ((_dcarr_perr_byte_wc_14_14_206 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[14]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wc_14_14_208 = ((_dcarr_perr_byte_wc_14_14_207 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[14]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wc_14_14_209 = ((_dcarr_perr_byte_wc_14_14_208 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[14]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wc_14_14 <= (_dcarr_perr_byte_wc_14_14_209 ^ dcarr_rd_parity_wc[14])
    _dcarr_perr_byte_wc_15_15_210 = (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched[15] ^ l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wc_15_15_211 = ((_dcarr_perr_byte_wc_15_15_210 ^ l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched[15]) ^ l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wc_15_15_212 = ((_dcarr_perr_byte_wc_15_15_211 ^ l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched[15]) ^ l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wc_15_15_213 = ((_dcarr_perr_byte_wc_15_15_212 ^ l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched[15]) ^ l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wc_15_15 <= (_dcarr_perr_byte_wc_15_15_213 ^ dcarr_rd_parity_wc[15])
    dcarr_perr_byte_wc <= cat(
      dcarr_perr_byte_wc_15_15, dcarr_perr_byte_wc_14_14, dcarr_perr_byte_wc_13_13,
      dcarr_perr_byte_wc_12_12, dcarr_perr_byte_wc_11_11, dcarr_perr_byte_wc_10_10,
      dcarr_perr_byte_wc_9_9, dcarr_perr_byte_wc_8_8, dcarr_perr_byte_wc_7_7, dcarr_perr_byte_wc_6_6,
      dcarr_perr_byte_wc_5_5, dcarr_perr_byte_wc_4_4, dcarr_perr_byte_wc_3_3, dcarr_perr_byte_wc_2_2,
      dcarr_perr_byte_wc_1_1, dcarr_perr_byte_wc_0_0
    )
    _dcarr_perr_byte_wd_0_0_214 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[0] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wd_0_0_215 = ((_dcarr_perr_byte_wd_0_0_214 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[0]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wd_0_0_216 = ((_dcarr_perr_byte_wd_0_0_215 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[0]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wd_0_0_217 = ((_dcarr_perr_byte_wd_0_0_216 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[0]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wd_0_0 <= (_dcarr_perr_byte_wd_0_0_217 ^ dcarr_rd_parity_wd[0])
    _dcarr_perr_byte_wd_1_1_218 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[1] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wd_1_1_219 = ((_dcarr_perr_byte_wd_1_1_218 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[1]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wd_1_1_220 = ((_dcarr_perr_byte_wd_1_1_219 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[1]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wd_1_1_221 = ((_dcarr_perr_byte_wd_1_1_220 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[1]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wd_1_1 <= (_dcarr_perr_byte_wd_1_1_221 ^ dcarr_rd_parity_wd[1])
    _dcarr_perr_byte_wd_2_2_222 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[2] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wd_2_2_223 = ((_dcarr_perr_byte_wd_2_2_222 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[2]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wd_2_2_224 = ((_dcarr_perr_byte_wd_2_2_223 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[2]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wd_2_2_225 = ((_dcarr_perr_byte_wd_2_2_224 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[2]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wd_2_2 <= (_dcarr_perr_byte_wd_2_2_225 ^ dcarr_rd_parity_wd[2])
    _dcarr_perr_byte_wd_3_3_226 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[3] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wd_3_3_227 = ((_dcarr_perr_byte_wd_3_3_226 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[3]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wd_3_3_228 = ((_dcarr_perr_byte_wd_3_3_227 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[3]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wd_3_3_229 = ((_dcarr_perr_byte_wd_3_3_228 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[3]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wd_3_3 <= (_dcarr_perr_byte_wd_3_3_229 ^ dcarr_rd_parity_wd[3])
    _dcarr_perr_byte_wd_4_4_230 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[4] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wd_4_4_231 = ((_dcarr_perr_byte_wd_4_4_230 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[4]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wd_4_4_232 = ((_dcarr_perr_byte_wd_4_4_231 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[4]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wd_4_4_233 = ((_dcarr_perr_byte_wd_4_4_232 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[4]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wd_4_4 <= (_dcarr_perr_byte_wd_4_4_233 ^ dcarr_rd_parity_wd[4])
    _dcarr_perr_byte_wd_5_5_234 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[5] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wd_5_5_235 = ((_dcarr_perr_byte_wd_5_5_234 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[5]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wd_5_5_236 = ((_dcarr_perr_byte_wd_5_5_235 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[5]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wd_5_5_237 = ((_dcarr_perr_byte_wd_5_5_236 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[5]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wd_5_5 <= (_dcarr_perr_byte_wd_5_5_237 ^ dcarr_rd_parity_wd[5])
    _dcarr_perr_byte_wd_6_6_238 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[6] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wd_6_6_239 = ((_dcarr_perr_byte_wd_6_6_238 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[6]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wd_6_6_240 = ((_dcarr_perr_byte_wd_6_6_239 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[6]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wd_6_6_241 = ((_dcarr_perr_byte_wd_6_6_240 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[6]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wd_6_6 <= (_dcarr_perr_byte_wd_6_6_241 ^ dcarr_rd_parity_wd[6])
    _dcarr_perr_byte_wd_7_7_242 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[7] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wd_7_7_243 = ((_dcarr_perr_byte_wd_7_7_242 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[7]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wd_7_7_244 = ((_dcarr_perr_byte_wd_7_7_243 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[7]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wd_7_7_245 = ((_dcarr_perr_byte_wd_7_7_244 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[7]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wd_7_7 <= (_dcarr_perr_byte_wd_7_7_245 ^ dcarr_rd_parity_wd[7])
    _dcarr_perr_byte_wd_8_8_246 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[8] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wd_8_8_247 = ((_dcarr_perr_byte_wd_8_8_246 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[8]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wd_8_8_248 = ((_dcarr_perr_byte_wd_8_8_247 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[8]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wd_8_8_249 = ((_dcarr_perr_byte_wd_8_8_248 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[8]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wd_8_8 <= (_dcarr_perr_byte_wd_8_8_249 ^ dcarr_rd_parity_wd[8])
    _dcarr_perr_byte_wd_9_9_250 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[9] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wd_9_9_251 = ((_dcarr_perr_byte_wd_9_9_250 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[9]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wd_9_9_252 = ((_dcarr_perr_byte_wd_9_9_251 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[9]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wd_9_9_253 = ((_dcarr_perr_byte_wd_9_9_252 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[9]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wd_9_9 <= (_dcarr_perr_byte_wd_9_9_253 ^ dcarr_rd_parity_wd[9])
    _dcarr_perr_byte_wd_10_10_254 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[10] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wd_10_10_255 = ((_dcarr_perr_byte_wd_10_10_254 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[10]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wd_10_10_256 = ((_dcarr_perr_byte_wd_10_10_255 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[10]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wd_10_10_257 = ((_dcarr_perr_byte_wd_10_10_256 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[10]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wd_10_10 <= (_dcarr_perr_byte_wd_10_10_257 ^ dcarr_rd_parity_wd[10])
    _dcarr_perr_byte_wd_11_11_258 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[11] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wd_11_11_259 = ((_dcarr_perr_byte_wd_11_11_258 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[11]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wd_11_11_260 = ((_dcarr_perr_byte_wd_11_11_259 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[11]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wd_11_11_261 = ((_dcarr_perr_byte_wd_11_11_260 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[11]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wd_11_11 <= (_dcarr_perr_byte_wd_11_11_261 ^ dcarr_rd_parity_wd[11])
    _dcarr_perr_byte_wd_12_12_262 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[12] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wd_12_12_263 = ((_dcarr_perr_byte_wd_12_12_262 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[12]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wd_12_12_264 = ((_dcarr_perr_byte_wd_12_12_263 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[12]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wd_12_12_265 = ((_dcarr_perr_byte_wd_12_12_264 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[12]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wd_12_12 <= (_dcarr_perr_byte_wd_12_12_265 ^ dcarr_rd_parity_wd[12])
    _dcarr_perr_byte_wd_13_13_266 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[13] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wd_13_13_267 = ((_dcarr_perr_byte_wd_13_13_266 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[13]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wd_13_13_268 = ((_dcarr_perr_byte_wd_13_13_267 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[13]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wd_13_13_269 = ((_dcarr_perr_byte_wd_13_13_268 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[13]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wd_13_13 <= (_dcarr_perr_byte_wd_13_13_269 ^ dcarr_rd_parity_wd[13])
    _dcarr_perr_byte_wd_14_14_270 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[14] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wd_14_14_271 = ((_dcarr_perr_byte_wd_14_14_270 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[14]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wd_14_14_272 = ((_dcarr_perr_byte_wd_14_14_271 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[14]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wd_14_14_273 = ((_dcarr_perr_byte_wd_14_14_272 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[14]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wd_14_14 <= (_dcarr_perr_byte_wd_14_14_273 ^ dcarr_rd_parity_wd[14])
    _dcarr_perr_byte_wd_15_15_274 = (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched[15] ^ l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wd_15_15_275 = ((_dcarr_perr_byte_wd_15_15_274 ^ l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched[15]) ^ l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wd_15_15_276 = ((_dcarr_perr_byte_wd_15_15_275 ^ l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched[15]) ^ l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wd_15_15_277 = ((_dcarr_perr_byte_wd_15_15_276 ^ l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched[15]) ^ l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wd_15_15 <= (_dcarr_perr_byte_wd_15_15_277 ^ dcarr_rd_parity_wd[15])
    dcarr_perr_byte_wd <= cat(
      dcarr_perr_byte_wd_15_15, dcarr_perr_byte_wd_14_14, dcarr_perr_byte_wd_13_13,
      dcarr_perr_byte_wd_12_12, dcarr_perr_byte_wd_11_11, dcarr_perr_byte_wd_10_10,
      dcarr_perr_byte_wd_9_9, dcarr_perr_byte_wd_8_8, dcarr_perr_byte_wd_7_7, dcarr_perr_byte_wd_6_6,
      dcarr_perr_byte_wd_5_5, dcarr_perr_byte_wd_4_4, dcarr_perr_byte_wd_3_3, dcarr_perr_byte_wd_2_2,
      dcarr_perr_byte_wd_1_1, dcarr_perr_byte_wd_0_0
    )
    _dcarr_perr_byte_we_0_0_278 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[0] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_we_0_0_279 = ((_dcarr_perr_byte_we_0_0_278 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[0]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_we_0_0_280 = ((_dcarr_perr_byte_we_0_0_279 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[0]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_we_0_0_281 = ((_dcarr_perr_byte_we_0_0_280 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[0]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[0])
    dcarr_perr_byte_we_0_0 <= (_dcarr_perr_byte_we_0_0_281 ^ dcarr_rd_parity_we[0])
    _dcarr_perr_byte_we_1_1_282 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[1] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_we_1_1_283 = ((_dcarr_perr_byte_we_1_1_282 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[1]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_we_1_1_284 = ((_dcarr_perr_byte_we_1_1_283 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[1]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_we_1_1_285 = ((_dcarr_perr_byte_we_1_1_284 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[1]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[1])
    dcarr_perr_byte_we_1_1 <= (_dcarr_perr_byte_we_1_1_285 ^ dcarr_rd_parity_we[1])
    _dcarr_perr_byte_we_2_2_286 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[2] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_we_2_2_287 = ((_dcarr_perr_byte_we_2_2_286 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[2]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_we_2_2_288 = ((_dcarr_perr_byte_we_2_2_287 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[2]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_we_2_2_289 = ((_dcarr_perr_byte_we_2_2_288 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[2]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[2])
    dcarr_perr_byte_we_2_2 <= (_dcarr_perr_byte_we_2_2_289 ^ dcarr_rd_parity_we[2])
    _dcarr_perr_byte_we_3_3_290 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[3] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_we_3_3_291 = ((_dcarr_perr_byte_we_3_3_290 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[3]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_we_3_3_292 = ((_dcarr_perr_byte_we_3_3_291 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[3]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_we_3_3_293 = ((_dcarr_perr_byte_we_3_3_292 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[3]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[3])
    dcarr_perr_byte_we_3_3 <= (_dcarr_perr_byte_we_3_3_293 ^ dcarr_rd_parity_we[3])
    _dcarr_perr_byte_we_4_4_294 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[4] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_we_4_4_295 = ((_dcarr_perr_byte_we_4_4_294 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[4]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_we_4_4_296 = ((_dcarr_perr_byte_we_4_4_295 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[4]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_we_4_4_297 = ((_dcarr_perr_byte_we_4_4_296 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[4]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[4])
    dcarr_perr_byte_we_4_4 <= (_dcarr_perr_byte_we_4_4_297 ^ dcarr_rd_parity_we[4])
    _dcarr_perr_byte_we_5_5_298 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[5] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_we_5_5_299 = ((_dcarr_perr_byte_we_5_5_298 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[5]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_we_5_5_300 = ((_dcarr_perr_byte_we_5_5_299 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[5]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_we_5_5_301 = ((_dcarr_perr_byte_we_5_5_300 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[5]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[5])
    dcarr_perr_byte_we_5_5 <= (_dcarr_perr_byte_we_5_5_301 ^ dcarr_rd_parity_we[5])
    _dcarr_perr_byte_we_6_6_302 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[6] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_we_6_6_303 = ((_dcarr_perr_byte_we_6_6_302 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[6]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_we_6_6_304 = ((_dcarr_perr_byte_we_6_6_303 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[6]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_we_6_6_305 = ((_dcarr_perr_byte_we_6_6_304 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[6]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[6])
    dcarr_perr_byte_we_6_6 <= (_dcarr_perr_byte_we_6_6_305 ^ dcarr_rd_parity_we[6])
    _dcarr_perr_byte_we_7_7_306 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[7] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_we_7_7_307 = ((_dcarr_perr_byte_we_7_7_306 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[7]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_we_7_7_308 = ((_dcarr_perr_byte_we_7_7_307 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[7]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_we_7_7_309 = ((_dcarr_perr_byte_we_7_7_308 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[7]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[7])
    dcarr_perr_byte_we_7_7 <= (_dcarr_perr_byte_we_7_7_309 ^ dcarr_rd_parity_we[7])
    _dcarr_perr_byte_we_8_8_310 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[8] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_we_8_8_311 = ((_dcarr_perr_byte_we_8_8_310 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[8]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_we_8_8_312 = ((_dcarr_perr_byte_we_8_8_311 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[8]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_we_8_8_313 = ((_dcarr_perr_byte_we_8_8_312 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[8]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[8])
    dcarr_perr_byte_we_8_8 <= (_dcarr_perr_byte_we_8_8_313 ^ dcarr_rd_parity_we[8])
    _dcarr_perr_byte_we_9_9_314 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[9] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_we_9_9_315 = ((_dcarr_perr_byte_we_9_9_314 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[9]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_we_9_9_316 = ((_dcarr_perr_byte_we_9_9_315 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[9]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_we_9_9_317 = ((_dcarr_perr_byte_we_9_9_316 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[9]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[9])
    dcarr_perr_byte_we_9_9 <= (_dcarr_perr_byte_we_9_9_317 ^ dcarr_rd_parity_we[9])
    _dcarr_perr_byte_we_10_10_318 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[10] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_we_10_10_319 = ((_dcarr_perr_byte_we_10_10_318 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[10]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_we_10_10_320 = ((_dcarr_perr_byte_we_10_10_319 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[10]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_we_10_10_321 = ((_dcarr_perr_byte_we_10_10_320 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[10]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[10])
    dcarr_perr_byte_we_10_10 <= (_dcarr_perr_byte_we_10_10_321 ^ dcarr_rd_parity_we[10])
    _dcarr_perr_byte_we_11_11_322 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[11] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_we_11_11_323 = ((_dcarr_perr_byte_we_11_11_322 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[11]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_we_11_11_324 = ((_dcarr_perr_byte_we_11_11_323 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[11]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_we_11_11_325 = ((_dcarr_perr_byte_we_11_11_324 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[11]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[11])
    dcarr_perr_byte_we_11_11 <= (_dcarr_perr_byte_we_11_11_325 ^ dcarr_rd_parity_we[11])
    _dcarr_perr_byte_we_12_12_326 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[12] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_we_12_12_327 = ((_dcarr_perr_byte_we_12_12_326 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[12]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_we_12_12_328 = ((_dcarr_perr_byte_we_12_12_327 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[12]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_we_12_12_329 = ((_dcarr_perr_byte_we_12_12_328 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[12]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[12])
    dcarr_perr_byte_we_12_12 <= (_dcarr_perr_byte_we_12_12_329 ^ dcarr_rd_parity_we[12])
    _dcarr_perr_byte_we_13_13_330 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[13] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_we_13_13_331 = ((_dcarr_perr_byte_we_13_13_330 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[13]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_we_13_13_332 = ((_dcarr_perr_byte_we_13_13_331 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[13]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_we_13_13_333 = ((_dcarr_perr_byte_we_13_13_332 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[13]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[13])
    dcarr_perr_byte_we_13_13 <= (_dcarr_perr_byte_we_13_13_333 ^ dcarr_rd_parity_we[13])
    _dcarr_perr_byte_we_14_14_334 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[14] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_we_14_14_335 = ((_dcarr_perr_byte_we_14_14_334 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[14]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_we_14_14_336 = ((_dcarr_perr_byte_we_14_14_335 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[14]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_we_14_14_337 = ((_dcarr_perr_byte_we_14_14_336 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[14]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[14])
    dcarr_perr_byte_we_14_14 <= (_dcarr_perr_byte_we_14_14_337 ^ dcarr_rd_parity_we[14])
    _dcarr_perr_byte_we_15_15_338 = (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched[15] ^ l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_we_15_15_339 = ((_dcarr_perr_byte_we_15_15_338 ^ l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched[15]) ^ l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_we_15_15_340 = ((_dcarr_perr_byte_we_15_15_339 ^ l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched[15]) ^ l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_we_15_15_341 = ((_dcarr_perr_byte_we_15_15_340 ^ l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched[15]) ^ l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched[15])
    dcarr_perr_byte_we_15_15 <= (_dcarr_perr_byte_we_15_15_341 ^ dcarr_rd_parity_we[15])
    dcarr_perr_byte_we <= cat(
      dcarr_perr_byte_we_15_15, dcarr_perr_byte_we_14_14, dcarr_perr_byte_we_13_13,
      dcarr_perr_byte_we_12_12, dcarr_perr_byte_we_11_11, dcarr_perr_byte_we_10_10,
      dcarr_perr_byte_we_9_9, dcarr_perr_byte_we_8_8, dcarr_perr_byte_we_7_7, dcarr_perr_byte_we_6_6,
      dcarr_perr_byte_we_5_5, dcarr_perr_byte_we_4_4, dcarr_perr_byte_we_3_3, dcarr_perr_byte_we_2_2,
      dcarr_perr_byte_we_1_1, dcarr_perr_byte_we_0_0
    )
    _dcarr_perr_byte_wf_0_0_342 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[0] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wf_0_0_343 = ((_dcarr_perr_byte_wf_0_0_342 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[0]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wf_0_0_344 = ((_dcarr_perr_byte_wf_0_0_343 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[0]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wf_0_0_345 = ((_dcarr_perr_byte_wf_0_0_344 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[0]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wf_0_0 <= (_dcarr_perr_byte_wf_0_0_345 ^ dcarr_rd_parity_wf[0])
    _dcarr_perr_byte_wf_1_1_346 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[1] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wf_1_1_347 = ((_dcarr_perr_byte_wf_1_1_346 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[1]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wf_1_1_348 = ((_dcarr_perr_byte_wf_1_1_347 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[1]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wf_1_1_349 = ((_dcarr_perr_byte_wf_1_1_348 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[1]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wf_1_1 <= (_dcarr_perr_byte_wf_1_1_349 ^ dcarr_rd_parity_wf[1])
    _dcarr_perr_byte_wf_2_2_350 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[2] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wf_2_2_351 = ((_dcarr_perr_byte_wf_2_2_350 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[2]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wf_2_2_352 = ((_dcarr_perr_byte_wf_2_2_351 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[2]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wf_2_2_353 = ((_dcarr_perr_byte_wf_2_2_352 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[2]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wf_2_2 <= (_dcarr_perr_byte_wf_2_2_353 ^ dcarr_rd_parity_wf[2])
    _dcarr_perr_byte_wf_3_3_354 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[3] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wf_3_3_355 = ((_dcarr_perr_byte_wf_3_3_354 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[3]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wf_3_3_356 = ((_dcarr_perr_byte_wf_3_3_355 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[3]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wf_3_3_357 = ((_dcarr_perr_byte_wf_3_3_356 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[3]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wf_3_3 <= (_dcarr_perr_byte_wf_3_3_357 ^ dcarr_rd_parity_wf[3])
    _dcarr_perr_byte_wf_4_4_358 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[4] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wf_4_4_359 = ((_dcarr_perr_byte_wf_4_4_358 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[4]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wf_4_4_360 = ((_dcarr_perr_byte_wf_4_4_359 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[4]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wf_4_4_361 = ((_dcarr_perr_byte_wf_4_4_360 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[4]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wf_4_4 <= (_dcarr_perr_byte_wf_4_4_361 ^ dcarr_rd_parity_wf[4])
    _dcarr_perr_byte_wf_5_5_362 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[5] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wf_5_5_363 = ((_dcarr_perr_byte_wf_5_5_362 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[5]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wf_5_5_364 = ((_dcarr_perr_byte_wf_5_5_363 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[5]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wf_5_5_365 = ((_dcarr_perr_byte_wf_5_5_364 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[5]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wf_5_5 <= (_dcarr_perr_byte_wf_5_5_365 ^ dcarr_rd_parity_wf[5])
    _dcarr_perr_byte_wf_6_6_366 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[6] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wf_6_6_367 = ((_dcarr_perr_byte_wf_6_6_366 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[6]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wf_6_6_368 = ((_dcarr_perr_byte_wf_6_6_367 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[6]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wf_6_6_369 = ((_dcarr_perr_byte_wf_6_6_368 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[6]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wf_6_6 <= (_dcarr_perr_byte_wf_6_6_369 ^ dcarr_rd_parity_wf[6])
    _dcarr_perr_byte_wf_7_7_370 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[7] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wf_7_7_371 = ((_dcarr_perr_byte_wf_7_7_370 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[7]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wf_7_7_372 = ((_dcarr_perr_byte_wf_7_7_371 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[7]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wf_7_7_373 = ((_dcarr_perr_byte_wf_7_7_372 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[7]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wf_7_7 <= (_dcarr_perr_byte_wf_7_7_373 ^ dcarr_rd_parity_wf[7])
    _dcarr_perr_byte_wf_8_8_374 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[8] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wf_8_8_375 = ((_dcarr_perr_byte_wf_8_8_374 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[8]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wf_8_8_376 = ((_dcarr_perr_byte_wf_8_8_375 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[8]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wf_8_8_377 = ((_dcarr_perr_byte_wf_8_8_376 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[8]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wf_8_8 <= (_dcarr_perr_byte_wf_8_8_377 ^ dcarr_rd_parity_wf[8])
    _dcarr_perr_byte_wf_9_9_378 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[9] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wf_9_9_379 = ((_dcarr_perr_byte_wf_9_9_378 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[9]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wf_9_9_380 = ((_dcarr_perr_byte_wf_9_9_379 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[9]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wf_9_9_381 = ((_dcarr_perr_byte_wf_9_9_380 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[9]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wf_9_9 <= (_dcarr_perr_byte_wf_9_9_381 ^ dcarr_rd_parity_wf[9])
    _dcarr_perr_byte_wf_10_10_382 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[10] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wf_10_10_383 = ((_dcarr_perr_byte_wf_10_10_382 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[10]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wf_10_10_384 = ((_dcarr_perr_byte_wf_10_10_383 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[10]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wf_10_10_385 = ((_dcarr_perr_byte_wf_10_10_384 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[10]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wf_10_10 <= (_dcarr_perr_byte_wf_10_10_385 ^ dcarr_rd_parity_wf[10])
    _dcarr_perr_byte_wf_11_11_386 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[11] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wf_11_11_387 = ((_dcarr_perr_byte_wf_11_11_386 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[11]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wf_11_11_388 = ((_dcarr_perr_byte_wf_11_11_387 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[11]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wf_11_11_389 = ((_dcarr_perr_byte_wf_11_11_388 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[11]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wf_11_11 <= (_dcarr_perr_byte_wf_11_11_389 ^ dcarr_rd_parity_wf[11])
    _dcarr_perr_byte_wf_12_12_390 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[12] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wf_12_12_391 = ((_dcarr_perr_byte_wf_12_12_390 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[12]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wf_12_12_392 = ((_dcarr_perr_byte_wf_12_12_391 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[12]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wf_12_12_393 = ((_dcarr_perr_byte_wf_12_12_392 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[12]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wf_12_12 <= (_dcarr_perr_byte_wf_12_12_393 ^ dcarr_rd_parity_wf[12])
    _dcarr_perr_byte_wf_13_13_394 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[13] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wf_13_13_395 = ((_dcarr_perr_byte_wf_13_13_394 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[13]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wf_13_13_396 = ((_dcarr_perr_byte_wf_13_13_395 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[13]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wf_13_13_397 = ((_dcarr_perr_byte_wf_13_13_396 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[13]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wf_13_13 <= (_dcarr_perr_byte_wf_13_13_397 ^ dcarr_rd_parity_wf[13])
    _dcarr_perr_byte_wf_14_14_398 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[14] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wf_14_14_399 = ((_dcarr_perr_byte_wf_14_14_398 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[14]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wf_14_14_400 = ((_dcarr_perr_byte_wf_14_14_399 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[14]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wf_14_14_401 = ((_dcarr_perr_byte_wf_14_14_400 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[14]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wf_14_14 <= (_dcarr_perr_byte_wf_14_14_401 ^ dcarr_rd_parity_wf[14])
    _dcarr_perr_byte_wf_15_15_402 = (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched[15] ^ l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wf_15_15_403 = ((_dcarr_perr_byte_wf_15_15_402 ^ l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched[15]) ^ l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wf_15_15_404 = ((_dcarr_perr_byte_wf_15_15_403 ^ l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched[15]) ^ l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wf_15_15_405 = ((_dcarr_perr_byte_wf_15_15_404 ^ l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched[15]) ^ l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wf_15_15 <= (_dcarr_perr_byte_wf_15_15_405 ^ dcarr_rd_parity_wf[15])
    dcarr_perr_byte_wf <= cat(
      dcarr_perr_byte_wf_15_15, dcarr_perr_byte_wf_14_14, dcarr_perr_byte_wf_13_13,
      dcarr_perr_byte_wf_12_12, dcarr_perr_byte_wf_11_11, dcarr_perr_byte_wf_10_10,
      dcarr_perr_byte_wf_9_9, dcarr_perr_byte_wf_8_8, dcarr_perr_byte_wf_7_7, dcarr_perr_byte_wf_6_6,
      dcarr_perr_byte_wf_5_5, dcarr_perr_byte_wf_4_4, dcarr_perr_byte_wf_3_3, dcarr_perr_byte_wf_2_2,
      dcarr_perr_byte_wf_1_1, dcarr_perr_byte_wf_0_0
    )
    _dcarr_perr_byte_wg_0_0_406 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[0] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wg_0_0_407 = ((_dcarr_perr_byte_wg_0_0_406 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[0]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wg_0_0_408 = ((_dcarr_perr_byte_wg_0_0_407 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[0]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wg_0_0_409 = ((_dcarr_perr_byte_wg_0_0_408 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[0]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wg_0_0 <= (_dcarr_perr_byte_wg_0_0_409 ^ dcarr_rd_parity_wg[0])
    _dcarr_perr_byte_wg_1_1_410 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[1] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wg_1_1_411 = ((_dcarr_perr_byte_wg_1_1_410 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[1]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wg_1_1_412 = ((_dcarr_perr_byte_wg_1_1_411 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[1]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wg_1_1_413 = ((_dcarr_perr_byte_wg_1_1_412 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[1]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wg_1_1 <= (_dcarr_perr_byte_wg_1_1_413 ^ dcarr_rd_parity_wg[1])
    _dcarr_perr_byte_wg_2_2_414 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[2] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wg_2_2_415 = ((_dcarr_perr_byte_wg_2_2_414 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[2]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wg_2_2_416 = ((_dcarr_perr_byte_wg_2_2_415 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[2]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wg_2_2_417 = ((_dcarr_perr_byte_wg_2_2_416 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[2]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wg_2_2 <= (_dcarr_perr_byte_wg_2_2_417 ^ dcarr_rd_parity_wg[2])
    _dcarr_perr_byte_wg_3_3_418 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[3] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wg_3_3_419 = ((_dcarr_perr_byte_wg_3_3_418 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[3]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wg_3_3_420 = ((_dcarr_perr_byte_wg_3_3_419 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[3]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wg_3_3_421 = ((_dcarr_perr_byte_wg_3_3_420 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[3]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wg_3_3 <= (_dcarr_perr_byte_wg_3_3_421 ^ dcarr_rd_parity_wg[3])
    _dcarr_perr_byte_wg_4_4_422 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[4] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wg_4_4_423 = ((_dcarr_perr_byte_wg_4_4_422 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[4]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wg_4_4_424 = ((_dcarr_perr_byte_wg_4_4_423 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[4]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wg_4_4_425 = ((_dcarr_perr_byte_wg_4_4_424 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[4]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wg_4_4 <= (_dcarr_perr_byte_wg_4_4_425 ^ dcarr_rd_parity_wg[4])
    _dcarr_perr_byte_wg_5_5_426 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[5] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wg_5_5_427 = ((_dcarr_perr_byte_wg_5_5_426 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[5]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wg_5_5_428 = ((_dcarr_perr_byte_wg_5_5_427 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[5]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wg_5_5_429 = ((_dcarr_perr_byte_wg_5_5_428 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[5]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wg_5_5 <= (_dcarr_perr_byte_wg_5_5_429 ^ dcarr_rd_parity_wg[5])
    _dcarr_perr_byte_wg_6_6_430 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[6] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wg_6_6_431 = ((_dcarr_perr_byte_wg_6_6_430 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[6]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wg_6_6_432 = ((_dcarr_perr_byte_wg_6_6_431 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[6]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wg_6_6_433 = ((_dcarr_perr_byte_wg_6_6_432 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[6]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wg_6_6 <= (_dcarr_perr_byte_wg_6_6_433 ^ dcarr_rd_parity_wg[6])
    _dcarr_perr_byte_wg_7_7_434 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[7] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wg_7_7_435 = ((_dcarr_perr_byte_wg_7_7_434 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[7]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wg_7_7_436 = ((_dcarr_perr_byte_wg_7_7_435 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[7]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wg_7_7_437 = ((_dcarr_perr_byte_wg_7_7_436 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[7]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wg_7_7 <= (_dcarr_perr_byte_wg_7_7_437 ^ dcarr_rd_parity_wg[7])
    _dcarr_perr_byte_wg_8_8_438 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[8] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wg_8_8_439 = ((_dcarr_perr_byte_wg_8_8_438 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[8]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wg_8_8_440 = ((_dcarr_perr_byte_wg_8_8_439 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[8]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wg_8_8_441 = ((_dcarr_perr_byte_wg_8_8_440 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[8]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wg_8_8 <= (_dcarr_perr_byte_wg_8_8_441 ^ dcarr_rd_parity_wg[8])
    _dcarr_perr_byte_wg_9_9_442 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[9] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wg_9_9_443 = ((_dcarr_perr_byte_wg_9_9_442 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[9]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wg_9_9_444 = ((_dcarr_perr_byte_wg_9_9_443 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[9]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wg_9_9_445 = ((_dcarr_perr_byte_wg_9_9_444 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[9]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wg_9_9 <= (_dcarr_perr_byte_wg_9_9_445 ^ dcarr_rd_parity_wg[9])
    _dcarr_perr_byte_wg_10_10_446 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[10] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wg_10_10_447 = ((_dcarr_perr_byte_wg_10_10_446 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[10]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wg_10_10_448 = ((_dcarr_perr_byte_wg_10_10_447 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[10]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wg_10_10_449 = ((_dcarr_perr_byte_wg_10_10_448 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[10]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wg_10_10 <= (_dcarr_perr_byte_wg_10_10_449 ^ dcarr_rd_parity_wg[10])
    _dcarr_perr_byte_wg_11_11_450 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[11] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wg_11_11_451 = ((_dcarr_perr_byte_wg_11_11_450 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[11]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wg_11_11_452 = ((_dcarr_perr_byte_wg_11_11_451 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[11]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wg_11_11_453 = ((_dcarr_perr_byte_wg_11_11_452 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[11]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wg_11_11 <= (_dcarr_perr_byte_wg_11_11_453 ^ dcarr_rd_parity_wg[11])
    _dcarr_perr_byte_wg_12_12_454 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[12] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wg_12_12_455 = ((_dcarr_perr_byte_wg_12_12_454 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[12]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wg_12_12_456 = ((_dcarr_perr_byte_wg_12_12_455 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[12]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wg_12_12_457 = ((_dcarr_perr_byte_wg_12_12_456 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[12]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wg_12_12 <= (_dcarr_perr_byte_wg_12_12_457 ^ dcarr_rd_parity_wg[12])
    _dcarr_perr_byte_wg_13_13_458 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[13] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wg_13_13_459 = ((_dcarr_perr_byte_wg_13_13_458 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[13]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wg_13_13_460 = ((_dcarr_perr_byte_wg_13_13_459 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[13]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wg_13_13_461 = ((_dcarr_perr_byte_wg_13_13_460 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[13]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wg_13_13 <= (_dcarr_perr_byte_wg_13_13_461 ^ dcarr_rd_parity_wg[13])
    _dcarr_perr_byte_wg_14_14_462 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[14] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wg_14_14_463 = ((_dcarr_perr_byte_wg_14_14_462 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[14]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wg_14_14_464 = ((_dcarr_perr_byte_wg_14_14_463 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[14]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wg_14_14_465 = ((_dcarr_perr_byte_wg_14_14_464 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[14]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wg_14_14 <= (_dcarr_perr_byte_wg_14_14_465 ^ dcarr_rd_parity_wg[14])
    _dcarr_perr_byte_wg_15_15_466 = (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched[15] ^ l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wg_15_15_467 = ((_dcarr_perr_byte_wg_15_15_466 ^ l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched[15]) ^ l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wg_15_15_468 = ((_dcarr_perr_byte_wg_15_15_467 ^ l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched[15]) ^ l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wg_15_15_469 = ((_dcarr_perr_byte_wg_15_15_468 ^ l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched[15]) ^ l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wg_15_15 <= (_dcarr_perr_byte_wg_15_15_469 ^ dcarr_rd_parity_wg[15])
    dcarr_perr_byte_wg <= cat(
      dcarr_perr_byte_wg_15_15, dcarr_perr_byte_wg_14_14, dcarr_perr_byte_wg_13_13,
      dcarr_perr_byte_wg_12_12, dcarr_perr_byte_wg_11_11, dcarr_perr_byte_wg_10_10,
      dcarr_perr_byte_wg_9_9, dcarr_perr_byte_wg_8_8, dcarr_perr_byte_wg_7_7, dcarr_perr_byte_wg_6_6,
      dcarr_perr_byte_wg_5_5, dcarr_perr_byte_wg_4_4, dcarr_perr_byte_wg_3_3, dcarr_perr_byte_wg_2_2,
      dcarr_perr_byte_wg_1_1, dcarr_perr_byte_wg_0_0
    )
    _dcarr_perr_byte_wh_0_0_470 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[0] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[0])
    _dcarr_perr_byte_wh_0_0_471 = ((_dcarr_perr_byte_wh_0_0_470 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[0]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[0])
    _dcarr_perr_byte_wh_0_0_472 = ((_dcarr_perr_byte_wh_0_0_471 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[0]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[0])
    _dcarr_perr_byte_wh_0_0_473 = ((_dcarr_perr_byte_wh_0_0_472 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[0]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[0])
    dcarr_perr_byte_wh_0_0 <= (_dcarr_perr_byte_wh_0_0_473 ^ dcarr_rd_parity_wh[0])
    _dcarr_perr_byte_wh_1_1_474 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[1] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[1])
    _dcarr_perr_byte_wh_1_1_475 = ((_dcarr_perr_byte_wh_1_1_474 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[1]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[1])
    _dcarr_perr_byte_wh_1_1_476 = ((_dcarr_perr_byte_wh_1_1_475 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[1]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[1])
    _dcarr_perr_byte_wh_1_1_477 = ((_dcarr_perr_byte_wh_1_1_476 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[1]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[1])
    dcarr_perr_byte_wh_1_1 <= (_dcarr_perr_byte_wh_1_1_477 ^ dcarr_rd_parity_wh[1])
    _dcarr_perr_byte_wh_2_2_478 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[2] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[2])
    _dcarr_perr_byte_wh_2_2_479 = ((_dcarr_perr_byte_wh_2_2_478 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[2]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[2])
    _dcarr_perr_byte_wh_2_2_480 = ((_dcarr_perr_byte_wh_2_2_479 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[2]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[2])
    _dcarr_perr_byte_wh_2_2_481 = ((_dcarr_perr_byte_wh_2_2_480 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[2]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[2])
    dcarr_perr_byte_wh_2_2 <= (_dcarr_perr_byte_wh_2_2_481 ^ dcarr_rd_parity_wh[2])
    _dcarr_perr_byte_wh_3_3_482 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[3] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[3])
    _dcarr_perr_byte_wh_3_3_483 = ((_dcarr_perr_byte_wh_3_3_482 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[3]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[3])
    _dcarr_perr_byte_wh_3_3_484 = ((_dcarr_perr_byte_wh_3_3_483 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[3]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[3])
    _dcarr_perr_byte_wh_3_3_485 = ((_dcarr_perr_byte_wh_3_3_484 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[3]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[3])
    dcarr_perr_byte_wh_3_3 <= (_dcarr_perr_byte_wh_3_3_485 ^ dcarr_rd_parity_wh[3])
    _dcarr_perr_byte_wh_4_4_486 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[4] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[4])
    _dcarr_perr_byte_wh_4_4_487 = ((_dcarr_perr_byte_wh_4_4_486 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[4]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[4])
    _dcarr_perr_byte_wh_4_4_488 = ((_dcarr_perr_byte_wh_4_4_487 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[4]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[4])
    _dcarr_perr_byte_wh_4_4_489 = ((_dcarr_perr_byte_wh_4_4_488 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[4]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[4])
    dcarr_perr_byte_wh_4_4 <= (_dcarr_perr_byte_wh_4_4_489 ^ dcarr_rd_parity_wh[4])
    _dcarr_perr_byte_wh_5_5_490 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[5] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[5])
    _dcarr_perr_byte_wh_5_5_491 = ((_dcarr_perr_byte_wh_5_5_490 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[5]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[5])
    _dcarr_perr_byte_wh_5_5_492 = ((_dcarr_perr_byte_wh_5_5_491 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[5]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[5])
    _dcarr_perr_byte_wh_5_5_493 = ((_dcarr_perr_byte_wh_5_5_492 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[5]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[5])
    dcarr_perr_byte_wh_5_5 <= (_dcarr_perr_byte_wh_5_5_493 ^ dcarr_rd_parity_wh[5])
    _dcarr_perr_byte_wh_6_6_494 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[6] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[6])
    _dcarr_perr_byte_wh_6_6_495 = ((_dcarr_perr_byte_wh_6_6_494 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[6]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[6])
    _dcarr_perr_byte_wh_6_6_496 = ((_dcarr_perr_byte_wh_6_6_495 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[6]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[6])
    _dcarr_perr_byte_wh_6_6_497 = ((_dcarr_perr_byte_wh_6_6_496 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[6]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[6])
    dcarr_perr_byte_wh_6_6 <= (_dcarr_perr_byte_wh_6_6_497 ^ dcarr_rd_parity_wh[6])
    _dcarr_perr_byte_wh_7_7_498 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[7] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[7])
    _dcarr_perr_byte_wh_7_7_499 = ((_dcarr_perr_byte_wh_7_7_498 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[7]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[7])
    _dcarr_perr_byte_wh_7_7_500 = ((_dcarr_perr_byte_wh_7_7_499 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[7]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[7])
    _dcarr_perr_byte_wh_7_7_501 = ((_dcarr_perr_byte_wh_7_7_500 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[7]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[7])
    dcarr_perr_byte_wh_7_7 <= (_dcarr_perr_byte_wh_7_7_501 ^ dcarr_rd_parity_wh[7])
    _dcarr_perr_byte_wh_8_8_502 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[8] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[8])
    _dcarr_perr_byte_wh_8_8_503 = ((_dcarr_perr_byte_wh_8_8_502 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[8]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[8])
    _dcarr_perr_byte_wh_8_8_504 = ((_dcarr_perr_byte_wh_8_8_503 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[8]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[8])
    _dcarr_perr_byte_wh_8_8_505 = ((_dcarr_perr_byte_wh_8_8_504 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[8]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[8])
    dcarr_perr_byte_wh_8_8 <= (_dcarr_perr_byte_wh_8_8_505 ^ dcarr_rd_parity_wh[8])
    _dcarr_perr_byte_wh_9_9_506 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[9] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[9])
    _dcarr_perr_byte_wh_9_9_507 = ((_dcarr_perr_byte_wh_9_9_506 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[9]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[9])
    _dcarr_perr_byte_wh_9_9_508 = ((_dcarr_perr_byte_wh_9_9_507 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[9]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[9])
    _dcarr_perr_byte_wh_9_9_509 = ((_dcarr_perr_byte_wh_9_9_508 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[9]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[9])
    dcarr_perr_byte_wh_9_9 <= (_dcarr_perr_byte_wh_9_9_509 ^ dcarr_rd_parity_wh[9])
    _dcarr_perr_byte_wh_10_10_510 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[10] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[10])
    _dcarr_perr_byte_wh_10_10_511 = ((_dcarr_perr_byte_wh_10_10_510 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[10]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[10])
    _dcarr_perr_byte_wh_10_10_512 = ((_dcarr_perr_byte_wh_10_10_511 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[10]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[10])
    _dcarr_perr_byte_wh_10_10_513 = ((_dcarr_perr_byte_wh_10_10_512 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[10]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[10])
    dcarr_perr_byte_wh_10_10 <= (_dcarr_perr_byte_wh_10_10_513 ^ dcarr_rd_parity_wh[10])
    _dcarr_perr_byte_wh_11_11_514 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[11] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[11])
    _dcarr_perr_byte_wh_11_11_515 = ((_dcarr_perr_byte_wh_11_11_514 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[11]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[11])
    _dcarr_perr_byte_wh_11_11_516 = ((_dcarr_perr_byte_wh_11_11_515 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[11]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[11])
    _dcarr_perr_byte_wh_11_11_517 = ((_dcarr_perr_byte_wh_11_11_516 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[11]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[11])
    dcarr_perr_byte_wh_11_11 <= (_dcarr_perr_byte_wh_11_11_517 ^ dcarr_rd_parity_wh[11])
    _dcarr_perr_byte_wh_12_12_518 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[12] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[12])
    _dcarr_perr_byte_wh_12_12_519 = ((_dcarr_perr_byte_wh_12_12_518 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[12]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[12])
    _dcarr_perr_byte_wh_12_12_520 = ((_dcarr_perr_byte_wh_12_12_519 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[12]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[12])
    _dcarr_perr_byte_wh_12_12_521 = ((_dcarr_perr_byte_wh_12_12_520 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[12]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[12])
    dcarr_perr_byte_wh_12_12 <= (_dcarr_perr_byte_wh_12_12_521 ^ dcarr_rd_parity_wh[12])
    _dcarr_perr_byte_wh_13_13_522 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[13] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[13])
    _dcarr_perr_byte_wh_13_13_523 = ((_dcarr_perr_byte_wh_13_13_522 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[13]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[13])
    _dcarr_perr_byte_wh_13_13_524 = ((_dcarr_perr_byte_wh_13_13_523 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[13]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[13])
    _dcarr_perr_byte_wh_13_13_525 = ((_dcarr_perr_byte_wh_13_13_524 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[13]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[13])
    dcarr_perr_byte_wh_13_13 <= (_dcarr_perr_byte_wh_13_13_525 ^ dcarr_rd_parity_wh[13])
    _dcarr_perr_byte_wh_14_14_526 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[14] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[14])
    _dcarr_perr_byte_wh_14_14_527 = ((_dcarr_perr_byte_wh_14_14_526 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[14]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[14])
    _dcarr_perr_byte_wh_14_14_528 = ((_dcarr_perr_byte_wh_14_14_527 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[14]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[14])
    _dcarr_perr_byte_wh_14_14_529 = ((_dcarr_perr_byte_wh_14_14_528 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[14]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[14])
    dcarr_perr_byte_wh_14_14 <= (_dcarr_perr_byte_wh_14_14_529 ^ dcarr_rd_parity_wh[14])
    _dcarr_perr_byte_wh_15_15_530 = (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched[15] ^ l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched[15])
    _dcarr_perr_byte_wh_15_15_531 = ((_dcarr_perr_byte_wh_15_15_530 ^ l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched[15]) ^ l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched[15])
    _dcarr_perr_byte_wh_15_15_532 = ((_dcarr_perr_byte_wh_15_15_531 ^ l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched[15]) ^ l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched[15])
    _dcarr_perr_byte_wh_15_15_533 = ((_dcarr_perr_byte_wh_15_15_532 ^ l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched[15]) ^ l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched[15])
    dcarr_perr_byte_wh_15_15 <= (_dcarr_perr_byte_wh_15_15_533 ^ dcarr_rd_parity_wh[15])
    dcarr_perr_byte_wh <= cat(
      dcarr_perr_byte_wh_15_15, dcarr_perr_byte_wh_14_14, dcarr_perr_byte_wh_13_13,
      dcarr_perr_byte_wh_12_12, dcarr_perr_byte_wh_11_11, dcarr_perr_byte_wh_10_10,
      dcarr_perr_byte_wh_9_9, dcarr_perr_byte_wh_8_8, dcarr_perr_byte_wh_7_7, dcarr_perr_byte_wh_6_6,
      dcarr_perr_byte_wh_5_5, dcarr_perr_byte_wh_4_4, dcarr_perr_byte_wh_3_3, dcarr_perr_byte_wh_2_2,
      dcarr_perr_byte_wh_1_1, dcarr_perr_byte_wh_0_0
    )
    ex4_ld_data_swzl_wa_7_0 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[0], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[0],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[0], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[0],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[0], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[0],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[0], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wa_15_8 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[1], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[1],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[1], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[1],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[1], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[1],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[1], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wa_23_16 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[2], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[2],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[2], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[2],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[2], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[2],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[2], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wa_31_24 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[3], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[3],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[3], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[3],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[3], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[3],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[3], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wa_39_32 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[4], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[4],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[4], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[4],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[4], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[4],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[4], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wa_47_40 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[5], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[5],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[5], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[5],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[5], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[5],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[5], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wa_55_48 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[6], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[6],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[6], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[6],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[6], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[6],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[6], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wa_63_56 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[7], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[7],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[7], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[7],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[7], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[7],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[7], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wa_71_64 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[8], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[8],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[8], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[8],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[8], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[8],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[8], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wa_79_72 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[9], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[9],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[9], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[9],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[9], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[9],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[9], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wa_87_80 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[10], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[10],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[10], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[10],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[10], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[10],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[10], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wa_95_88 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[11], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[11],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[11], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[11],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[11], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[11],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[11], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wa_103_96 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[12], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[12],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[12], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[12],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[12], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[12],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[12], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wa_111_104 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[13], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[13],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[13], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[13],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[13], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[13],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[13], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wa_119_112 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[14], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[14],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[14], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[14],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[14], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[14],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[14], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wa_127_120 <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[15], l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[15],
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[15], l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[15],
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[15], l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[15],
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[15], l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wa <= cat(
      ex4_ld_data_swzl_wa_127_120, ex4_ld_data_swzl_wa_119_112, ex4_ld_data_swzl_wa_111_104,
      ex4_ld_data_swzl_wa_103_96, ex4_ld_data_swzl_wa_95_88, ex4_ld_data_swzl_wa_87_80,
      ex4_ld_data_swzl_wa_79_72, ex4_ld_data_swzl_wa_71_64, ex4_ld_data_swzl_wa_63_56,
      ex4_ld_data_swzl_wa_55_48, ex4_ld_data_swzl_wa_47_40, ex4_ld_data_swzl_wa_39_32,
      ex4_ld_data_swzl_wa_31_24, ex4_ld_data_swzl_wa_23_16, ex4_ld_data_swzl_wa_15_8,
      ex4_ld_data_swzl_wa_7_0
    )
    ex4_ld_data_swzl_wb_7_0 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[0], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[0],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[0], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[0],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[0], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[0],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[0], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wb_15_8 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[1], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[1],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[1], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[1],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[1], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[1],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[1], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wb_23_16 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[2], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[2],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[2], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[2],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[2], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[2],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[2], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wb_31_24 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[3], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[3],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[3], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[3],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[3], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[3],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[3], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wb_39_32 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[4], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[4],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[4], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[4],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[4], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[4],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[4], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wb_47_40 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[5], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[5],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[5], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[5],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[5], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[5],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[5], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wb_55_48 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[6], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[6],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[6], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[6],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[6], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[6],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[6], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wb_63_56 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[7], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[7],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[7], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[7],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[7], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[7],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[7], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wb_71_64 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[8], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[8],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[8], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[8],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[8], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[8],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[8], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wb_79_72 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[9], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[9],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[9], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[9],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[9], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[9],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[9], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wb_87_80 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[10], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[10],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[10], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[10],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[10], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[10],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[10], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wb_95_88 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[11], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[11],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[11], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[11],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[11], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[11],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[11], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wb_103_96 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[12], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[12],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[12], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[12],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[12], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[12],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[12], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wb_111_104 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[13], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[13],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[13], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[13],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[13], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[13],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[13], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wb_119_112 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[14], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[14],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[14], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[14],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[14], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[14],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[14], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wb_127_120 <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[15], l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[15],
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[15], l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[15],
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[15], l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[15],
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[15], l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wb <= cat(
      ex4_ld_data_swzl_wb_127_120, ex4_ld_data_swzl_wb_119_112, ex4_ld_data_swzl_wb_111_104,
      ex4_ld_data_swzl_wb_103_96, ex4_ld_data_swzl_wb_95_88, ex4_ld_data_swzl_wb_87_80,
      ex4_ld_data_swzl_wb_79_72, ex4_ld_data_swzl_wb_71_64, ex4_ld_data_swzl_wb_63_56,
      ex4_ld_data_swzl_wb_55_48, ex4_ld_data_swzl_wb_47_40, ex4_ld_data_swzl_wb_39_32,
      ex4_ld_data_swzl_wb_31_24, ex4_ld_data_swzl_wb_23_16, ex4_ld_data_swzl_wb_15_8,
      ex4_ld_data_swzl_wb_7_0
    )
    ex4_ld_data_swzl_wc_7_0 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[0], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[0],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[0], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[0],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[0], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[0],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[0], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wc_15_8 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[1], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[1],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[1], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[1],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[1], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[1],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[1], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wc_23_16 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[2], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[2],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[2], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[2],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[2], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[2],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[2], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wc_31_24 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[3], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[3],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[3], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[3],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[3], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[3],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[3], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wc_39_32 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[4], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[4],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[4], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[4],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[4], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[4],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[4], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wc_47_40 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[5], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[5],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[5], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[5],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[5], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[5],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[5], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wc_55_48 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[6], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[6],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[6], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[6],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[6], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[6],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[6], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wc_63_56 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[7], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[7],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[7], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[7],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[7], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[7],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[7], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wc_71_64 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[8], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[8],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[8], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[8],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[8], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[8],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[8], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wc_79_72 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[9], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[9],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[9], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[9],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[9], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[9],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[9], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wc_87_80 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[10], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[10],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[10], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[10],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[10], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[10],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[10], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wc_95_88 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[11], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[11],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[11], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[11],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[11], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[11],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[11], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wc_103_96 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[12], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[12],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[12], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[12],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[12], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[12],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[12], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wc_111_104 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[13], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[13],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[13], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[13],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[13], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[13],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[13], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wc_119_112 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[14], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[14],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[14], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[14],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[14], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[14],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[14], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wc_127_120 <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[15], l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[15],
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[15], l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[15],
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[15], l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[15],
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[15], l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wc <= cat(
      ex4_ld_data_swzl_wc_127_120, ex4_ld_data_swzl_wc_119_112, ex4_ld_data_swzl_wc_111_104,
      ex4_ld_data_swzl_wc_103_96, ex4_ld_data_swzl_wc_95_88, ex4_ld_data_swzl_wc_87_80,
      ex4_ld_data_swzl_wc_79_72, ex4_ld_data_swzl_wc_71_64, ex4_ld_data_swzl_wc_63_56,
      ex4_ld_data_swzl_wc_55_48, ex4_ld_data_swzl_wc_47_40, ex4_ld_data_swzl_wc_39_32,
      ex4_ld_data_swzl_wc_31_24, ex4_ld_data_swzl_wc_23_16, ex4_ld_data_swzl_wc_15_8,
      ex4_ld_data_swzl_wc_7_0
    )
    ex4_ld_data_swzl_wd_7_0 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[0], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[0],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[0], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[0],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[0], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[0],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[0], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wd_15_8 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[1], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[1],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[1], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[1],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[1], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[1],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[1], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wd_23_16 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[2], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[2],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[2], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[2],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[2], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[2],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[2], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wd_31_24 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[3], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[3],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[3], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[3],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[3], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[3],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[3], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wd_39_32 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[4], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[4],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[4], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[4],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[4], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[4],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[4], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wd_47_40 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[5], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[5],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[5], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[5],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[5], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[5],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[5], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wd_55_48 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[6], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[6],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[6], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[6],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[6], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[6],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[6], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wd_63_56 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[7], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[7],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[7], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[7],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[7], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[7],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[7], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wd_71_64 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[8], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[8],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[8], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[8],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[8], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[8],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[8], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wd_79_72 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[9], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[9],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[9], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[9],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[9], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[9],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[9], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wd_87_80 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[10], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[10],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[10], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[10],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[10], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[10],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[10], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wd_95_88 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[11], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[11],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[11], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[11],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[11], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[11],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[11], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wd_103_96 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[12], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[12],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[12], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[12],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[12], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[12],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[12], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wd_111_104 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[13], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[13],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[13], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[13],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[13], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[13],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[13], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wd_119_112 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[14], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[14],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[14], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[14],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[14], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[14],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[14], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wd_127_120 <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[15], l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[15],
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[15], l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[15],
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[15], l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[15],
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[15], l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wd <= cat(
      ex4_ld_data_swzl_wd_127_120, ex4_ld_data_swzl_wd_119_112, ex4_ld_data_swzl_wd_111_104,
      ex4_ld_data_swzl_wd_103_96, ex4_ld_data_swzl_wd_95_88, ex4_ld_data_swzl_wd_87_80,
      ex4_ld_data_swzl_wd_79_72, ex4_ld_data_swzl_wd_71_64, ex4_ld_data_swzl_wd_63_56,
      ex4_ld_data_swzl_wd_55_48, ex4_ld_data_swzl_wd_47_40, ex4_ld_data_swzl_wd_39_32,
      ex4_ld_data_swzl_wd_31_24, ex4_ld_data_swzl_wd_23_16, ex4_ld_data_swzl_wd_15_8,
      ex4_ld_data_swzl_wd_7_0
    )
    ex4_ld_data_swzl_we_7_0 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[0], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[0],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[0], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[0],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[0], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[0],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[0], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_we_15_8 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[1], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[1],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[1], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[1],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[1], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[1],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[1], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_we_23_16 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[2], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[2],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[2], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[2],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[2], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[2],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[2], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_we_31_24 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[3], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[3],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[3], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[3],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[3], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[3],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[3], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_we_39_32 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[4], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[4],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[4], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[4],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[4], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[4],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[4], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_we_47_40 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[5], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[5],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[5], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[5],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[5], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[5],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[5], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_we_55_48 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[6], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[6],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[6], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[6],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[6], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[6],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[6], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_we_63_56 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[7], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[7],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[7], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[7],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[7], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[7],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[7], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_we_71_64 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[8], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[8],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[8], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[8],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[8], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[8],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[8], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_we_79_72 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[9], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[9],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[9], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[9],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[9], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[9],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[9], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_we_87_80 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[10], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[10],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[10], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[10],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[10], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[10],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[10], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_we_95_88 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[11], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[11],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[11], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[11],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[11], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[11],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[11], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_we_103_96 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[12], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[12],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[12], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[12],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[12], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[12],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[12], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_we_111_104 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[13], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[13],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[13], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[13],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[13], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[13],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[13], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_we_119_112 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[14], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[14],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[14], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[14],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[14], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[14],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[14], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_we_127_120 <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[15], l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[15],
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[15], l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[15],
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[15], l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[15],
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[15], l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_we <= cat(
      ex4_ld_data_swzl_we_127_120, ex4_ld_data_swzl_we_119_112, ex4_ld_data_swzl_we_111_104,
      ex4_ld_data_swzl_we_103_96, ex4_ld_data_swzl_we_95_88, ex4_ld_data_swzl_we_87_80,
      ex4_ld_data_swzl_we_79_72, ex4_ld_data_swzl_we_71_64, ex4_ld_data_swzl_we_63_56,
      ex4_ld_data_swzl_we_55_48, ex4_ld_data_swzl_we_47_40, ex4_ld_data_swzl_we_39_32,
      ex4_ld_data_swzl_we_31_24, ex4_ld_data_swzl_we_23_16, ex4_ld_data_swzl_we_15_8,
      ex4_ld_data_swzl_we_7_0
    )
    ex4_ld_data_swzl_wf_7_0 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[0], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[0],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[0], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[0],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[0], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[0],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[0], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wf_15_8 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[1], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[1],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[1], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[1],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[1], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[1],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[1], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wf_23_16 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[2], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[2],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[2], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[2],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[2], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[2],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[2], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wf_31_24 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[3], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[3],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[3], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[3],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[3], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[3],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[3], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wf_39_32 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[4], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[4],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[4], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[4],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[4], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[4],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[4], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wf_47_40 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[5], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[5],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[5], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[5],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[5], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[5],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[5], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wf_55_48 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[6], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[6],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[6], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[6],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[6], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[6],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[6], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wf_63_56 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[7], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[7],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[7], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[7],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[7], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[7],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[7], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wf_71_64 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[8], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[8],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[8], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[8],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[8], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[8],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[8], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wf_79_72 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[9], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[9],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[9], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[9],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[9], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[9],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[9], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wf_87_80 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[10], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[10],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[10], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[10],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[10], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[10],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[10], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wf_95_88 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[11], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[11],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[11], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[11],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[11], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[11],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[11], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wf_103_96 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[12], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[12],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[12], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[12],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[12], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[12],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[12], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wf_111_104 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[13], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[13],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[13], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[13],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[13], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[13],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[13], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wf_119_112 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[14], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[14],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[14], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[14],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[14], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[14],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[14], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wf_127_120 <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[15], l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[15],
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[15], l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[15],
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[15], l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[15],
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[15], l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wf <= cat(
      ex4_ld_data_swzl_wf_127_120, ex4_ld_data_swzl_wf_119_112, ex4_ld_data_swzl_wf_111_104,
      ex4_ld_data_swzl_wf_103_96, ex4_ld_data_swzl_wf_95_88, ex4_ld_data_swzl_wf_87_80,
      ex4_ld_data_swzl_wf_79_72, ex4_ld_data_swzl_wf_71_64, ex4_ld_data_swzl_wf_63_56,
      ex4_ld_data_swzl_wf_55_48, ex4_ld_data_swzl_wf_47_40, ex4_ld_data_swzl_wf_39_32,
      ex4_ld_data_swzl_wf_31_24, ex4_ld_data_swzl_wf_23_16, ex4_ld_data_swzl_wf_15_8,
      ex4_ld_data_swzl_wf_7_0
    )
    ex4_ld_data_swzl_wg_7_0 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[0], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[0],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[0], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[0],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[0], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[0],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[0], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wg_15_8 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[1], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[1],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[1], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[1],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[1], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[1],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[1], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wg_23_16 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[2], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[2],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[2], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[2],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[2], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[2],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[2], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wg_31_24 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[3], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[3],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[3], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[3],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[3], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[3],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[3], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wg_39_32 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[4], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[4],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[4], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[4],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[4], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[4],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[4], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wg_47_40 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[5], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[5],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[5], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[5],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[5], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[5],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[5], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wg_55_48 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[6], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[6],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[6], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[6],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[6], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[6],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[6], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wg_63_56 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[7], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[7],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[7], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[7],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[7], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[7],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[7], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wg_71_64 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[8], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[8],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[8], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[8],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[8], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[8],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[8], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wg_79_72 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[9], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[9],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[9], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[9],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[9], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[9],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[9], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wg_87_80 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[10], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[10],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[10], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[10],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[10], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[10],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[10], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wg_95_88 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[11], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[11],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[11], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[11],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[11], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[11],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[11], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wg_103_96 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[12], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[12],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[12], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[12],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[12], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[12],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[12], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wg_111_104 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[13], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[13],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[13], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[13],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[13], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[13],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[13], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wg_119_112 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[14], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[14],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[14], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[14],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[14], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[14],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[14], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wg_127_120 <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[15], l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[15],
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[15], l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[15],
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[15], l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[15],
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[15], l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wg <= cat(
      ex4_ld_data_swzl_wg_127_120, ex4_ld_data_swzl_wg_119_112, ex4_ld_data_swzl_wg_111_104,
      ex4_ld_data_swzl_wg_103_96, ex4_ld_data_swzl_wg_95_88, ex4_ld_data_swzl_wg_87_80,
      ex4_ld_data_swzl_wg_79_72, ex4_ld_data_swzl_wg_71_64, ex4_ld_data_swzl_wg_63_56,
      ex4_ld_data_swzl_wg_55_48, ex4_ld_data_swzl_wg_47_40, ex4_ld_data_swzl_wg_39_32,
      ex4_ld_data_swzl_wg_31_24, ex4_ld_data_swzl_wg_23_16, ex4_ld_data_swzl_wg_15_8,
      ex4_ld_data_swzl_wg_7_0
    )
    ex4_ld_data_swzl_wh_7_0 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[0], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[0],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[0], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[0],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[0], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[0],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[0], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[0]
    )
    ex4_ld_data_swzl_wh_15_8 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[1], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[1],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[1], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[1],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[1], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[1],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[1], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[1]
    )
    ex4_ld_data_swzl_wh_23_16 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[2], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[2],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[2], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[2],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[2], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[2],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[2], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[2]
    )
    ex4_ld_data_swzl_wh_31_24 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[3], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[3],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[3], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[3],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[3], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[3],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[3], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[3]
    )
    ex4_ld_data_swzl_wh_39_32 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[4], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[4],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[4], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[4],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[4], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[4],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[4], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[4]
    )
    ex4_ld_data_swzl_wh_47_40 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[5], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[5],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[5], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[5],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[5], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[5],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[5], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[5]
    )
    ex4_ld_data_swzl_wh_55_48 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[6], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[6],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[6], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[6],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[6], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[6],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[6], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[6]
    )
    ex4_ld_data_swzl_wh_63_56 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[7], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[7],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[7], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[7],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[7], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[7],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[7], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[7]
    )
    ex4_ld_data_swzl_wh_71_64 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[8], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[8],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[8], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[8],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[8], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[8],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[8], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[8]
    )
    ex4_ld_data_swzl_wh_79_72 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[9], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[9],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[9], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[9],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[9], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[9],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[9], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[9]
    )
    ex4_ld_data_swzl_wh_87_80 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[10], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[10],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[10], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[10],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[10], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[10],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[10], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[10]
    )
    ex4_ld_data_swzl_wh_95_88 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[11], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[11],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[11], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[11],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[11], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[11],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[11], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[11]
    )
    ex4_ld_data_swzl_wh_103_96 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[12], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[12],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[12], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[12],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[12], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[12],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[12], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[12]
    )
    ex4_ld_data_swzl_wh_111_104 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[13], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[13],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[13], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[13],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[13], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[13],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[13], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[13]
    )
    ex4_ld_data_swzl_wh_119_112 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[14], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[14],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[14], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[14],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[14], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[14],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[14], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[14]
    )
    ex4_ld_data_swzl_wh_127_120 <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[15], l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[15],
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[15], l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[15],
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[15], l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[15],
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[15], l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[15]
    )
    ex4_ld_data_swzl_wh <= cat(
      ex4_ld_data_swzl_wh_127_120, ex4_ld_data_swzl_wh_119_112, ex4_ld_data_swzl_wh_111_104,
      ex4_ld_data_swzl_wh_103_96, ex4_ld_data_swzl_wh_95_88, ex4_ld_data_swzl_wh_87_80,
      ex4_ld_data_swzl_wh_79_72, ex4_ld_data_swzl_wh_71_64, ex4_ld_data_swzl_wh_63_56,
      ex4_ld_data_swzl_wh_55_48, ex4_ld_data_swzl_wh_47_40, ex4_ld_data_swzl_wh_39_32,
      ex4_ld_data_swzl_wh_31_24, ex4_ld_data_swzl_wh_23_16, ex4_ld_data_swzl_wh_15_8,
      ex4_ld_data_swzl_wh_7_0
    )
    ex4_ld_data_wa_15_0 <= cat(ex4_ld_data_swzl_wa_15_8, ex4_ld_data_swzl_wa_7_0)
    ex4_ld_data_wa_16_16 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_17_17 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_18_18 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_19_19 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_20_20 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_21_21 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_22_22 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_23_23 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wa[0])
    ex4_ld_data_wa_24_24 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_25_25 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_26_26 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_27_27 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_28_28 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_29_29 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_30_30 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_31_31 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wa[1])
    ex4_ld_data_wa_32_32 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_33_33 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_34_34 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_35_35 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_36_36 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_37_37 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_38_38 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_39_39 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wa[2])
    ex4_ld_data_wa_40_40 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_41_41 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_42_42 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_43_43 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_44_44 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_45_45 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_46_46 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_47_47 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wa[3])
    ex4_ld_data_wa_48_48 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_49_49 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_50_50 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_51_51 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_52_52 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_53_53 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_54_54 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_55_55 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wa[4])
    ex4_ld_data_wa_56_56 <= (l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_57_57 <= (l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_58_58 <= (l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_59_59 <= (l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_60_60 <= (l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_61_61 <= (l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_62_62 <= (l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    ex4_ld_data_wa_63_63 <= (l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wa[5])
    _ex4_ld_data_wa_128_64_534 = cat(
      ex4_ld_data_swzl_wa_127_120, ex4_ld_data_swzl_wa_119_112, ex4_ld_data_swzl_wa_111_104,
      ex4_ld_data_swzl_wa_103_96, ex4_ld_data_swzl_wa_95_88, ex4_ld_data_swzl_wa_87_80,
      ex4_ld_data_swzl_wa_79_72, ex4_ld_data_swzl_wa_71_64
    )
    ex4_ld_data_wa_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wa_128_64_534)
    ex4_ld_data_wa <= cat(
      ex4_ld_data_wa_128_64, ex4_ld_data_wa_63_63, ex4_ld_data_wa_62_62, ex4_ld_data_wa_61_61,
      ex4_ld_data_wa_60_60, ex4_ld_data_wa_59_59, ex4_ld_data_wa_58_58, ex4_ld_data_wa_57_57,
      ex4_ld_data_wa_56_56, ex4_ld_data_wa_55_55, ex4_ld_data_wa_54_54, ex4_ld_data_wa_53_53,
      ex4_ld_data_wa_52_52, ex4_ld_data_wa_51_51, ex4_ld_data_wa_50_50, ex4_ld_data_wa_49_49,
      ex4_ld_data_wa_48_48, ex4_ld_data_wa_47_47, ex4_ld_data_wa_46_46, ex4_ld_data_wa_45_45,
      ex4_ld_data_wa_44_44, ex4_ld_data_wa_43_43, ex4_ld_data_wa_42_42, ex4_ld_data_wa_41_41,
      ex4_ld_data_wa_40_40, ex4_ld_data_wa_39_39, ex4_ld_data_wa_38_38, ex4_ld_data_wa_37_37,
      ex4_ld_data_wa_36_36, ex4_ld_data_wa_35_35, ex4_ld_data_wa_34_34, ex4_ld_data_wa_33_33,
      ex4_ld_data_wa_32_32, ex4_ld_data_wa_31_31, ex4_ld_data_wa_30_30, ex4_ld_data_wa_29_29,
      ex4_ld_data_wa_28_28, ex4_ld_data_wa_27_27, ex4_ld_data_wa_26_26, ex4_ld_data_wa_25_25,
      ex4_ld_data_wa_24_24, ex4_ld_data_wa_23_23, ex4_ld_data_wa_22_22, ex4_ld_data_wa_21_21,
      ex4_ld_data_wa_20_20, ex4_ld_data_wa_19_19, ex4_ld_data_wa_18_18, ex4_ld_data_wa_17_17,
      ex4_ld_data_wa_16_16, ex4_ld_data_wa_15_0
    )
    ex4_ld_data_wb_15_0 <= cat(ex4_ld_data_swzl_wb_15_8, ex4_ld_data_swzl_wb_7_0)
    ex4_ld_data_wb_16_16 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_17_17 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_18_18 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_19_19 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_20_20 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_21_21 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_22_22 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_23_23 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wb[0])
    ex4_ld_data_wb_24_24 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_25_25 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_26_26 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_27_27 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_28_28 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_29_29 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_30_30 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_31_31 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wb[1])
    ex4_ld_data_wb_32_32 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_33_33 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_34_34 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_35_35 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_36_36 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_37_37 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_38_38 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_39_39 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wb[2])
    ex4_ld_data_wb_40_40 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_41_41 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_42_42 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_43_43 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_44_44 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_45_45 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_46_46 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_47_47 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wb[3])
    ex4_ld_data_wb_48_48 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_49_49 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_50_50 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_51_51 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_52_52 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_53_53 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_54_54 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_55_55 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wb[4])
    ex4_ld_data_wb_56_56 <= (l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_57_57 <= (l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_58_58 <= (l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_59_59 <= (l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_60_60 <= (l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_61_61 <= (l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_62_62 <= (l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    ex4_ld_data_wb_63_63 <= (l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wb[5])
    _ex4_ld_data_wb_128_64_535 = cat(
      ex4_ld_data_swzl_wb_127_120, ex4_ld_data_swzl_wb_119_112, ex4_ld_data_swzl_wb_111_104,
      ex4_ld_data_swzl_wb_103_96, ex4_ld_data_swzl_wb_95_88, ex4_ld_data_swzl_wb_87_80,
      ex4_ld_data_swzl_wb_79_72, ex4_ld_data_swzl_wb_71_64
    )
    ex4_ld_data_wb_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wb_128_64_535)
    ex4_ld_data_wb <= cat(
      ex4_ld_data_wb_128_64, ex4_ld_data_wb_63_63, ex4_ld_data_wb_62_62, ex4_ld_data_wb_61_61,
      ex4_ld_data_wb_60_60, ex4_ld_data_wb_59_59, ex4_ld_data_wb_58_58, ex4_ld_data_wb_57_57,
      ex4_ld_data_wb_56_56, ex4_ld_data_wb_55_55, ex4_ld_data_wb_54_54, ex4_ld_data_wb_53_53,
      ex4_ld_data_wb_52_52, ex4_ld_data_wb_51_51, ex4_ld_data_wb_50_50, ex4_ld_data_wb_49_49,
      ex4_ld_data_wb_48_48, ex4_ld_data_wb_47_47, ex4_ld_data_wb_46_46, ex4_ld_data_wb_45_45,
      ex4_ld_data_wb_44_44, ex4_ld_data_wb_43_43, ex4_ld_data_wb_42_42, ex4_ld_data_wb_41_41,
      ex4_ld_data_wb_40_40, ex4_ld_data_wb_39_39, ex4_ld_data_wb_38_38, ex4_ld_data_wb_37_37,
      ex4_ld_data_wb_36_36, ex4_ld_data_wb_35_35, ex4_ld_data_wb_34_34, ex4_ld_data_wb_33_33,
      ex4_ld_data_wb_32_32, ex4_ld_data_wb_31_31, ex4_ld_data_wb_30_30, ex4_ld_data_wb_29_29,
      ex4_ld_data_wb_28_28, ex4_ld_data_wb_27_27, ex4_ld_data_wb_26_26, ex4_ld_data_wb_25_25,
      ex4_ld_data_wb_24_24, ex4_ld_data_wb_23_23, ex4_ld_data_wb_22_22, ex4_ld_data_wb_21_21,
      ex4_ld_data_wb_20_20, ex4_ld_data_wb_19_19, ex4_ld_data_wb_18_18, ex4_ld_data_wb_17_17,
      ex4_ld_data_wb_16_16, ex4_ld_data_wb_15_0
    )
    ex4_ld_data_wc_15_0 <= cat(ex4_ld_data_swzl_wc_15_8, ex4_ld_data_swzl_wc_7_0)
    ex4_ld_data_wc_16_16 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_17_17 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_18_18 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_19_19 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_20_20 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_21_21 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_22_22 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_23_23 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wc[0])
    ex4_ld_data_wc_24_24 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_25_25 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_26_26 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_27_27 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_28_28 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_29_29 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_30_30 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_31_31 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wc[1])
    ex4_ld_data_wc_32_32 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_33_33 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_34_34 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_35_35 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_36_36 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_37_37 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_38_38 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_39_39 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wc[2])
    ex4_ld_data_wc_40_40 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_41_41 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_42_42 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_43_43 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_44_44 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_45_45 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_46_46 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_47_47 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wc[3])
    ex4_ld_data_wc_48_48 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_49_49 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_50_50 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_51_51 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_52_52 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_53_53 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_54_54 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_55_55 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wc[4])
    ex4_ld_data_wc_56_56 <= (l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_57_57 <= (l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_58_58 <= (l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_59_59 <= (l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_60_60 <= (l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_61_61 <= (l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_62_62 <= (l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    ex4_ld_data_wc_63_63 <= (l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wc[5])
    _ex4_ld_data_wc_128_64_536 = cat(
      ex4_ld_data_swzl_wc_127_120, ex4_ld_data_swzl_wc_119_112, ex4_ld_data_swzl_wc_111_104,
      ex4_ld_data_swzl_wc_103_96, ex4_ld_data_swzl_wc_95_88, ex4_ld_data_swzl_wc_87_80,
      ex4_ld_data_swzl_wc_79_72, ex4_ld_data_swzl_wc_71_64
    )
    ex4_ld_data_wc_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wc_128_64_536)
    ex4_ld_data_wc <= cat(
      ex4_ld_data_wc_128_64, ex4_ld_data_wc_63_63, ex4_ld_data_wc_62_62, ex4_ld_data_wc_61_61,
      ex4_ld_data_wc_60_60, ex4_ld_data_wc_59_59, ex4_ld_data_wc_58_58, ex4_ld_data_wc_57_57,
      ex4_ld_data_wc_56_56, ex4_ld_data_wc_55_55, ex4_ld_data_wc_54_54, ex4_ld_data_wc_53_53,
      ex4_ld_data_wc_52_52, ex4_ld_data_wc_51_51, ex4_ld_data_wc_50_50, ex4_ld_data_wc_49_49,
      ex4_ld_data_wc_48_48, ex4_ld_data_wc_47_47, ex4_ld_data_wc_46_46, ex4_ld_data_wc_45_45,
      ex4_ld_data_wc_44_44, ex4_ld_data_wc_43_43, ex4_ld_data_wc_42_42, ex4_ld_data_wc_41_41,
      ex4_ld_data_wc_40_40, ex4_ld_data_wc_39_39, ex4_ld_data_wc_38_38, ex4_ld_data_wc_37_37,
      ex4_ld_data_wc_36_36, ex4_ld_data_wc_35_35, ex4_ld_data_wc_34_34, ex4_ld_data_wc_33_33,
      ex4_ld_data_wc_32_32, ex4_ld_data_wc_31_31, ex4_ld_data_wc_30_30, ex4_ld_data_wc_29_29,
      ex4_ld_data_wc_28_28, ex4_ld_data_wc_27_27, ex4_ld_data_wc_26_26, ex4_ld_data_wc_25_25,
      ex4_ld_data_wc_24_24, ex4_ld_data_wc_23_23, ex4_ld_data_wc_22_22, ex4_ld_data_wc_21_21,
      ex4_ld_data_wc_20_20, ex4_ld_data_wc_19_19, ex4_ld_data_wc_18_18, ex4_ld_data_wc_17_17,
      ex4_ld_data_wc_16_16, ex4_ld_data_wc_15_0
    )
    ex4_ld_data_wd_15_0 <= cat(ex4_ld_data_swzl_wd_15_8, ex4_ld_data_swzl_wd_7_0)
    ex4_ld_data_wd_16_16 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_17_17 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_18_18 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_19_19 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_20_20 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_21_21 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_22_22 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_23_23 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wd[0])
    ex4_ld_data_wd_24_24 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_25_25 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_26_26 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_27_27 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_28_28 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_29_29 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_30_30 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_31_31 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wd[1])
    ex4_ld_data_wd_32_32 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_33_33 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_34_34 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_35_35 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_36_36 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_37_37 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_38_38 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_39_39 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wd[2])
    ex4_ld_data_wd_40_40 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_41_41 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_42_42 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_43_43 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_44_44 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_45_45 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_46_46 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_47_47 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wd[3])
    ex4_ld_data_wd_48_48 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_49_49 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_50_50 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_51_51 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_52_52 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_53_53 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_54_54 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_55_55 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wd[4])
    ex4_ld_data_wd_56_56 <= (l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_57_57 <= (l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_58_58 <= (l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_59_59 <= (l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_60_60 <= (l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_61_61 <= (l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_62_62 <= (l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    ex4_ld_data_wd_63_63 <= (l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wd[5])
    _ex4_ld_data_wd_128_64_537 = cat(
      ex4_ld_data_swzl_wd_127_120, ex4_ld_data_swzl_wd_119_112, ex4_ld_data_swzl_wd_111_104,
      ex4_ld_data_swzl_wd_103_96, ex4_ld_data_swzl_wd_95_88, ex4_ld_data_swzl_wd_87_80,
      ex4_ld_data_swzl_wd_79_72, ex4_ld_data_swzl_wd_71_64
    )
    ex4_ld_data_wd_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wd_128_64_537)
    ex4_ld_data_wd <= cat(
      ex4_ld_data_wd_128_64, ex4_ld_data_wd_63_63, ex4_ld_data_wd_62_62, ex4_ld_data_wd_61_61,
      ex4_ld_data_wd_60_60, ex4_ld_data_wd_59_59, ex4_ld_data_wd_58_58, ex4_ld_data_wd_57_57,
      ex4_ld_data_wd_56_56, ex4_ld_data_wd_55_55, ex4_ld_data_wd_54_54, ex4_ld_data_wd_53_53,
      ex4_ld_data_wd_52_52, ex4_ld_data_wd_51_51, ex4_ld_data_wd_50_50, ex4_ld_data_wd_49_49,
      ex4_ld_data_wd_48_48, ex4_ld_data_wd_47_47, ex4_ld_data_wd_46_46, ex4_ld_data_wd_45_45,
      ex4_ld_data_wd_44_44, ex4_ld_data_wd_43_43, ex4_ld_data_wd_42_42, ex4_ld_data_wd_41_41,
      ex4_ld_data_wd_40_40, ex4_ld_data_wd_39_39, ex4_ld_data_wd_38_38, ex4_ld_data_wd_37_37,
      ex4_ld_data_wd_36_36, ex4_ld_data_wd_35_35, ex4_ld_data_wd_34_34, ex4_ld_data_wd_33_33,
      ex4_ld_data_wd_32_32, ex4_ld_data_wd_31_31, ex4_ld_data_wd_30_30, ex4_ld_data_wd_29_29,
      ex4_ld_data_wd_28_28, ex4_ld_data_wd_27_27, ex4_ld_data_wd_26_26, ex4_ld_data_wd_25_25,
      ex4_ld_data_wd_24_24, ex4_ld_data_wd_23_23, ex4_ld_data_wd_22_22, ex4_ld_data_wd_21_21,
      ex4_ld_data_wd_20_20, ex4_ld_data_wd_19_19, ex4_ld_data_wd_18_18, ex4_ld_data_wd_17_17,
      ex4_ld_data_wd_16_16, ex4_ld_data_wd_15_0
    )
    ex4_ld_data_we_15_0 <= cat(ex4_ld_data_swzl_we_15_8, ex4_ld_data_swzl_we_7_0)
    ex4_ld_data_we_16_16 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_17_17 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_18_18 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_19_19 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_20_20 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_21_21 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_22_22 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_23_23 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_we[0])
    ex4_ld_data_we_24_24 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_25_25 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_26_26 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_27_27 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_28_28 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_29_29 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_30_30 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_31_31 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_we[1])
    ex4_ld_data_we_32_32 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_33_33 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_34_34 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_35_35 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_36_36 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_37_37 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_38_38 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_39_39 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_we[2])
    ex4_ld_data_we_40_40 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_41_41 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_42_42 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_43_43 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_44_44 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_45_45 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_46_46 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_47_47 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_we[3])
    ex4_ld_data_we_48_48 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_49_49 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_50_50 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_51_51 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_52_52 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_53_53 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_54_54 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_55_55 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_we[4])
    ex4_ld_data_we_56_56 <= (l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_57_57 <= (l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_58_58 <= (l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_59_59 <= (l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_60_60 <= (l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_61_61 <= (l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_62_62 <= (l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    ex4_ld_data_we_63_63 <= (l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_we[5])
    _ex4_ld_data_we_128_64_538 = cat(
      ex4_ld_data_swzl_we_127_120, ex4_ld_data_swzl_we_119_112, ex4_ld_data_swzl_we_111_104,
      ex4_ld_data_swzl_we_103_96, ex4_ld_data_swzl_we_95_88, ex4_ld_data_swzl_we_87_80,
      ex4_ld_data_swzl_we_79_72, ex4_ld_data_swzl_we_71_64
    )
    ex4_ld_data_we_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_we_128_64_538)
    ex4_ld_data_we <= cat(
      ex4_ld_data_we_128_64, ex4_ld_data_we_63_63, ex4_ld_data_we_62_62, ex4_ld_data_we_61_61,
      ex4_ld_data_we_60_60, ex4_ld_data_we_59_59, ex4_ld_data_we_58_58, ex4_ld_data_we_57_57,
      ex4_ld_data_we_56_56, ex4_ld_data_we_55_55, ex4_ld_data_we_54_54, ex4_ld_data_we_53_53,
      ex4_ld_data_we_52_52, ex4_ld_data_we_51_51, ex4_ld_data_we_50_50, ex4_ld_data_we_49_49,
      ex4_ld_data_we_48_48, ex4_ld_data_we_47_47, ex4_ld_data_we_46_46, ex4_ld_data_we_45_45,
      ex4_ld_data_we_44_44, ex4_ld_data_we_43_43, ex4_ld_data_we_42_42, ex4_ld_data_we_41_41,
      ex4_ld_data_we_40_40, ex4_ld_data_we_39_39, ex4_ld_data_we_38_38, ex4_ld_data_we_37_37,
      ex4_ld_data_we_36_36, ex4_ld_data_we_35_35, ex4_ld_data_we_34_34, ex4_ld_data_we_33_33,
      ex4_ld_data_we_32_32, ex4_ld_data_we_31_31, ex4_ld_data_we_30_30, ex4_ld_data_we_29_29,
      ex4_ld_data_we_28_28, ex4_ld_data_we_27_27, ex4_ld_data_we_26_26, ex4_ld_data_we_25_25,
      ex4_ld_data_we_24_24, ex4_ld_data_we_23_23, ex4_ld_data_we_22_22, ex4_ld_data_we_21_21,
      ex4_ld_data_we_20_20, ex4_ld_data_we_19_19, ex4_ld_data_we_18_18, ex4_ld_data_we_17_17,
      ex4_ld_data_we_16_16, ex4_ld_data_we_15_0
    )
    ex4_ld_data_wf_15_0 <= cat(ex4_ld_data_swzl_wf_15_8, ex4_ld_data_swzl_wf_7_0)
    ex4_ld_data_wf_16_16 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_17_17 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_18_18 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_19_19 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_20_20 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_21_21 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_22_22 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_23_23 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wf[0])
    ex4_ld_data_wf_24_24 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_25_25 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_26_26 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_27_27 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_28_28 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_29_29 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_30_30 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_31_31 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wf[1])
    ex4_ld_data_wf_32_32 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_33_33 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_34_34 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_35_35 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_36_36 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_37_37 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_38_38 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_39_39 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wf[2])
    ex4_ld_data_wf_40_40 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_41_41 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_42_42 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_43_43 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_44_44 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_45_45 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_46_46 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_47_47 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wf[3])
    ex4_ld_data_wf_48_48 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_49_49 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_50_50 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_51_51 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_52_52 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_53_53 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_54_54 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_55_55 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wf[4])
    ex4_ld_data_wf_56_56 <= (l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_57_57 <= (l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_58_58 <= (l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_59_59 <= (l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_60_60 <= (l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_61_61 <= (l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_62_62 <= (l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    ex4_ld_data_wf_63_63 <= (l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wf[5])
    _ex4_ld_data_wf_128_64_539 = cat(
      ex4_ld_data_swzl_wf_127_120, ex4_ld_data_swzl_wf_119_112, ex4_ld_data_swzl_wf_111_104,
      ex4_ld_data_swzl_wf_103_96, ex4_ld_data_swzl_wf_95_88, ex4_ld_data_swzl_wf_87_80,
      ex4_ld_data_swzl_wf_79_72, ex4_ld_data_swzl_wf_71_64
    )
    ex4_ld_data_wf_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wf_128_64_539)
    ex4_ld_data_wf <= cat(
      ex4_ld_data_wf_128_64, ex4_ld_data_wf_63_63, ex4_ld_data_wf_62_62, ex4_ld_data_wf_61_61,
      ex4_ld_data_wf_60_60, ex4_ld_data_wf_59_59, ex4_ld_data_wf_58_58, ex4_ld_data_wf_57_57,
      ex4_ld_data_wf_56_56, ex4_ld_data_wf_55_55, ex4_ld_data_wf_54_54, ex4_ld_data_wf_53_53,
      ex4_ld_data_wf_52_52, ex4_ld_data_wf_51_51, ex4_ld_data_wf_50_50, ex4_ld_data_wf_49_49,
      ex4_ld_data_wf_48_48, ex4_ld_data_wf_47_47, ex4_ld_data_wf_46_46, ex4_ld_data_wf_45_45,
      ex4_ld_data_wf_44_44, ex4_ld_data_wf_43_43, ex4_ld_data_wf_42_42, ex4_ld_data_wf_41_41,
      ex4_ld_data_wf_40_40, ex4_ld_data_wf_39_39, ex4_ld_data_wf_38_38, ex4_ld_data_wf_37_37,
      ex4_ld_data_wf_36_36, ex4_ld_data_wf_35_35, ex4_ld_data_wf_34_34, ex4_ld_data_wf_33_33,
      ex4_ld_data_wf_32_32, ex4_ld_data_wf_31_31, ex4_ld_data_wf_30_30, ex4_ld_data_wf_29_29,
      ex4_ld_data_wf_28_28, ex4_ld_data_wf_27_27, ex4_ld_data_wf_26_26, ex4_ld_data_wf_25_25,
      ex4_ld_data_wf_24_24, ex4_ld_data_wf_23_23, ex4_ld_data_wf_22_22, ex4_ld_data_wf_21_21,
      ex4_ld_data_wf_20_20, ex4_ld_data_wf_19_19, ex4_ld_data_wf_18_18, ex4_ld_data_wf_17_17,
      ex4_ld_data_wf_16_16, ex4_ld_data_wf_15_0
    )
    ex4_ld_data_wg_15_0 <= cat(ex4_ld_data_swzl_wg_15_8, ex4_ld_data_swzl_wg_7_0)
    ex4_ld_data_wg_16_16 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_17_17 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_18_18 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_19_19 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_20_20 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_21_21 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_22_22 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_23_23 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wg[0])
    ex4_ld_data_wg_24_24 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_25_25 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_26_26 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_27_27 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_28_28 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_29_29 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_30_30 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_31_31 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wg[1])
    ex4_ld_data_wg_32_32 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_33_33 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_34_34 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_35_35 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_36_36 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_37_37 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_38_38 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_39_39 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wg[2])
    ex4_ld_data_wg_40_40 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_41_41 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_42_42 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_43_43 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_44_44 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_45_45 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_46_46 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_47_47 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wg[3])
    ex4_ld_data_wg_48_48 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_49_49 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_50_50 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_51_51 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_52_52 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_53_53 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_54_54 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_55_55 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wg[4])
    ex4_ld_data_wg_56_56 <= (l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_57_57 <= (l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_58_58 <= (l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_59_59 <= (l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_60_60 <= (l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_61_61 <= (l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_62_62 <= (l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    ex4_ld_data_wg_63_63 <= (l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wg[5])
    _ex4_ld_data_wg_128_64_540 = cat(
      ex4_ld_data_swzl_wg_127_120, ex4_ld_data_swzl_wg_119_112, ex4_ld_data_swzl_wg_111_104,
      ex4_ld_data_swzl_wg_103_96, ex4_ld_data_swzl_wg_95_88, ex4_ld_data_swzl_wg_87_80,
      ex4_ld_data_swzl_wg_79_72, ex4_ld_data_swzl_wg_71_64
    )
    ex4_ld_data_wg_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wg_128_64_540)
    ex4_ld_data_wg <= cat(
      ex4_ld_data_wg_128_64, ex4_ld_data_wg_63_63, ex4_ld_data_wg_62_62, ex4_ld_data_wg_61_61,
      ex4_ld_data_wg_60_60, ex4_ld_data_wg_59_59, ex4_ld_data_wg_58_58, ex4_ld_data_wg_57_57,
      ex4_ld_data_wg_56_56, ex4_ld_data_wg_55_55, ex4_ld_data_wg_54_54, ex4_ld_data_wg_53_53,
      ex4_ld_data_wg_52_52, ex4_ld_data_wg_51_51, ex4_ld_data_wg_50_50, ex4_ld_data_wg_49_49,
      ex4_ld_data_wg_48_48, ex4_ld_data_wg_47_47, ex4_ld_data_wg_46_46, ex4_ld_data_wg_45_45,
      ex4_ld_data_wg_44_44, ex4_ld_data_wg_43_43, ex4_ld_data_wg_42_42, ex4_ld_data_wg_41_41,
      ex4_ld_data_wg_40_40, ex4_ld_data_wg_39_39, ex4_ld_data_wg_38_38, ex4_ld_data_wg_37_37,
      ex4_ld_data_wg_36_36, ex4_ld_data_wg_35_35, ex4_ld_data_wg_34_34, ex4_ld_data_wg_33_33,
      ex4_ld_data_wg_32_32, ex4_ld_data_wg_31_31, ex4_ld_data_wg_30_30, ex4_ld_data_wg_29_29,
      ex4_ld_data_wg_28_28, ex4_ld_data_wg_27_27, ex4_ld_data_wg_26_26, ex4_ld_data_wg_25_25,
      ex4_ld_data_wg_24_24, ex4_ld_data_wg_23_23, ex4_ld_data_wg_22_22, ex4_ld_data_wg_21_21,
      ex4_ld_data_wg_20_20, ex4_ld_data_wg_19_19, ex4_ld_data_wg_18_18, ex4_ld_data_wg_17_17,
      ex4_ld_data_wg_16_16, ex4_ld_data_wg_15_0
    )
    ex4_ld_data_wh_15_0 <= cat(ex4_ld_data_swzl_wh_15_8, ex4_ld_data_swzl_wh_7_0)
    ex4_ld_data_wh_16_16 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_17_17 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_18_18 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_19_19 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_20_20 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_21_21 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_22_22 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_23_23 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[2] | ex4_ld_alg_bit_wh[0])
    ex4_ld_data_wh_24_24 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_25_25 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_26_26 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_27_27 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_28_28 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_29_29 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_30_30 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_31_31 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[3] | ex4_ld_alg_bit_wh[1])
    ex4_ld_data_wh_32_32 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_33_33 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_34_34 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_35_35 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_36_36 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_37_37 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_38_38 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_39_39 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[4] | ex4_ld_alg_bit_wh[2])
    ex4_ld_data_wh_40_40 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_41_41 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_42_42 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_43_43 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_44_44 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_45_45 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_46_46 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_47_47 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[5] | ex4_ld_alg_bit_wh[3])
    ex4_ld_data_wh_48_48 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_49_49 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_50_50 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_51_51 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_52_52 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_53_53 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_54_54 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_55_55 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[6] | ex4_ld_alg_bit_wh[4])
    ex4_ld_data_wh_56_56 <= (l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_57_57 <= (l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_58_58 <= (l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_59_59 <= (l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_60_60 <= (l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_61_61 <= (l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_62_62 <= (l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    ex4_ld_data_wh_63_63 <= (l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot[7] | ex4_ld_alg_bit_wh[5])
    _ex4_ld_data_wh_128_64_541 = cat(
      ex4_ld_data_swzl_wh_127_120, ex4_ld_data_swzl_wh_119_112, ex4_ld_data_swzl_wh_111_104,
      ex4_ld_data_swzl_wh_103_96, ex4_ld_data_swzl_wh_95_88, ex4_ld_data_swzl_wh_87_80,
      ex4_ld_data_swzl_wh_79_72, ex4_ld_data_swzl_wh_71_64
    )
    ex4_ld_data_wh_128_64 <= cat(lit(0, width: 1), _ex4_ld_data_wh_128_64_541)
    ex4_ld_data_wh <= cat(
      ex4_ld_data_wh_128_64, ex4_ld_data_wh_63_63, ex4_ld_data_wh_62_62, ex4_ld_data_wh_61_61,
      ex4_ld_data_wh_60_60, ex4_ld_data_wh_59_59, ex4_ld_data_wh_58_58, ex4_ld_data_wh_57_57,
      ex4_ld_data_wh_56_56, ex4_ld_data_wh_55_55, ex4_ld_data_wh_54_54, ex4_ld_data_wh_53_53,
      ex4_ld_data_wh_52_52, ex4_ld_data_wh_51_51, ex4_ld_data_wh_50_50, ex4_ld_data_wh_49_49,
      ex4_ld_data_wh_48_48, ex4_ld_data_wh_47_47, ex4_ld_data_wh_46_46, ex4_ld_data_wh_45_45,
      ex4_ld_data_wh_44_44, ex4_ld_data_wh_43_43, ex4_ld_data_wh_42_42, ex4_ld_data_wh_41_41,
      ex4_ld_data_wh_40_40, ex4_ld_data_wh_39_39, ex4_ld_data_wh_38_38, ex4_ld_data_wh_37_37,
      ex4_ld_data_wh_36_36, ex4_ld_data_wh_35_35, ex4_ld_data_wh_34_34, ex4_ld_data_wh_33_33,
      ex4_ld_data_wh_32_32, ex4_ld_data_wh_31_31, ex4_ld_data_wh_30_30, ex4_ld_data_wh_29_29,
      ex4_ld_data_wh_28_28, ex4_ld_data_wh_27_27, ex4_ld_data_wh_26_26, ex4_ld_data_wh_25_25,
      ex4_ld_data_wh_24_24, ex4_ld_data_wh_23_23, ex4_ld_data_wh_22_22, ex4_ld_data_wh_21_21,
      ex4_ld_data_wh_20_20, ex4_ld_data_wh_19_19, ex4_ld_data_wh_18_18, ex4_ld_data_wh_17_17,
      ex4_ld_data_wh_16_16, ex4_ld_data_wh_15_0
    )
    scan_out_0_0 <= l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_out
    scan_out_1_1 <= l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_out
    scan_out_2_2 <= l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_out
    scan_out_3_3 <= l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_out
    scan_out_4_4 <= sov[63]
    scan_out <= cat(scan_out_4_4, scan_out_3_3, scan_out_2_2, scan_out_1_1, scan_out_0_0)
    dcarr_buf_data_wa <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_latched, l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_latched,
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_latched, l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_latched,
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_latched, l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_latched,
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_latched, l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wa <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_data_rot, l1dcrotrWA_l1dcrotrWA_1_grp_bits_data_rot,
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_data_rot, l1dcrotrWA_l1dcrotrWA_3_grp_bits_data_rot,
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_data_rot, l1dcrotrWA_l1dcrotrWA_5_grp_bits_data_rot,
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_data_rot, l1dcrotrWA_l1dcrotrWA_7_grp_bits_data_rot
    )
    rot_wa_scan_out <= cat(
      l1dcrotrWA_l1dcrotrWA_0_sgrp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_1_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_2_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_3_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_4_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_5_grp_bits_scan_out,
      l1dcrotrWA_l1dcrotrWA_6_grp_bits_scan_out, l1dcrotrWA_l1dcrotrWA_7_grp_bits_scan_out
    )
    dcarr_buf_data_wb <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_latched, l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_latched,
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_latched, l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_latched,
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_latched, l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_latched,
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_latched, l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wb <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_data_rot, l1dcrotrWB_l1dcrotrWB_1_grp_bits_data_rot,
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_data_rot, l1dcrotrWB_l1dcrotrWB_3_grp_bits_data_rot,
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_data_rot, l1dcrotrWB_l1dcrotrWB_5_grp_bits_data_rot,
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_data_rot, l1dcrotrWB_l1dcrotrWB_7_grp_bits_data_rot
    )
    rot_wb_scan_out <= cat(
      l1dcrotrWB_l1dcrotrWB_0_sgrp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_1_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_2_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_3_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_4_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_5_grp_bits_scan_out,
      l1dcrotrWB_l1dcrotrWB_6_grp_bits_scan_out, l1dcrotrWB_l1dcrotrWB_7_grp_bits_scan_out
    )
    dcarr_buf_data_wc <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_latched, l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_latched,
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_latched, l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_latched,
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_latched, l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_latched,
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_latched, l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wc <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_data_rot, l1dcrotrWC_l1dcrotrWC_1_grp_bits_data_rot,
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_data_rot, l1dcrotrWC_l1dcrotrWC_3_grp_bits_data_rot,
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_data_rot, l1dcrotrWC_l1dcrotrWC_5_grp_bits_data_rot,
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_data_rot, l1dcrotrWC_l1dcrotrWC_7_grp_bits_data_rot
    )
    rot_wc_scan_out <= cat(
      l1dcrotrWC_l1dcrotrWC_0_sgrp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_1_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_2_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_3_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_4_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_5_grp_bits_scan_out,
      l1dcrotrWC_l1dcrotrWC_6_grp_bits_scan_out, l1dcrotrWC_l1dcrotrWC_7_grp_bits_scan_out
    )
    dcarr_buf_data_wd <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_latched, l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_latched,
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_latched, l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_latched,
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_latched, l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_latched,
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_latched, l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wd <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_data_rot, l1dcrotrWD_l1dcrotrWD_1_grp_bits_data_rot,
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_data_rot, l1dcrotrWD_l1dcrotrWD_3_grp_bits_data_rot,
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_data_rot, l1dcrotrWD_l1dcrotrWD_5_grp_bits_data_rot,
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_data_rot, l1dcrotrWD_l1dcrotrWD_7_grp_bits_data_rot
    )
    rot_wd_scan_out <= cat(
      l1dcrotrWD_l1dcrotrWD_0_sgrp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_1_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_2_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_3_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_4_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_5_grp_bits_scan_out,
      l1dcrotrWD_l1dcrotrWD_6_grp_bits_scan_out, l1dcrotrWD_l1dcrotrWD_7_grp_bits_scan_out
    )
    dcarr_buf_data_we <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_latched, l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_latched,
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_latched, l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_latched,
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_latched, l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_latched,
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_latched, l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_we <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_data_rot, l1dcrotrWE_l1dcrotrWE_1_grp_bits_data_rot,
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_data_rot, l1dcrotrWE_l1dcrotrWE_3_grp_bits_data_rot,
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_data_rot, l1dcrotrWE_l1dcrotrWE_5_grp_bits_data_rot,
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_data_rot, l1dcrotrWE_l1dcrotrWE_7_grp_bits_data_rot
    )
    rot_we_scan_out <= cat(
      l1dcrotrWE_l1dcrotrWE_0_sgrp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_1_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_2_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_3_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_4_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_5_grp_bits_scan_out,
      l1dcrotrWE_l1dcrotrWE_6_grp_bits_scan_out, l1dcrotrWE_l1dcrotrWE_7_grp_bits_scan_out
    )
    dcarr_buf_data_wf <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_latched, l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_latched,
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_latched, l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_latched,
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_latched, l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_latched,
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_latched, l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wf <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_data_rot, l1dcrotrWF_l1dcrotrWF_1_grp_bits_data_rot,
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_data_rot, l1dcrotrWF_l1dcrotrWF_3_grp_bits_data_rot,
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_data_rot, l1dcrotrWF_l1dcrotrWF_5_grp_bits_data_rot,
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_data_rot, l1dcrotrWF_l1dcrotrWF_7_grp_bits_data_rot
    )
    rot_wf_scan_out <= cat(
      l1dcrotrWF_l1dcrotrWF_0_sgrp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_1_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_2_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_3_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_4_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_5_grp_bits_scan_out,
      l1dcrotrWF_l1dcrotrWF_6_grp_bits_scan_out, l1dcrotrWF_l1dcrotrWF_7_grp_bits_scan_out
    )
    dcarr_buf_data_wg <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_latched, l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_latched,
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_latched, l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_latched,
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_latched, l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_latched,
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_latched, l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wg <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_data_rot, l1dcrotrWG_l1dcrotrWG_1_grp_bits_data_rot,
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_data_rot, l1dcrotrWG_l1dcrotrWG_3_grp_bits_data_rot,
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_data_rot, l1dcrotrWG_l1dcrotrWG_5_grp_bits_data_rot,
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_data_rot, l1dcrotrWG_l1dcrotrWG_7_grp_bits_data_rot
    )
    rot_wg_scan_out <= cat(
      l1dcrotrWG_l1dcrotrWG_0_sgrp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_1_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_2_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_3_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_4_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_5_grp_bits_scan_out,
      l1dcrotrWG_l1dcrotrWG_6_grp_bits_scan_out, l1dcrotrWG_l1dcrotrWG_7_grp_bits_scan_out
    )
    dcarr_buf_data_wh <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_latched, l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_latched,
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_latched, l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_latched,
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_latched, l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_latched,
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_latched, l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_latched
    )
    ex4_ld_data_rot_wh <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_data_rot, l1dcrotrWH_l1dcrotrWH_1_grp_bits_data_rot,
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_data_rot, l1dcrotrWH_l1dcrotrWH_3_grp_bits_data_rot,
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_data_rot, l1dcrotrWH_l1dcrotrWH_5_grp_bits_data_rot,
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_data_rot, l1dcrotrWH_l1dcrotrWH_7_grp_bits_data_rot
    )
    rot_wh_scan_out <= cat(
      l1dcrotrWH_l1dcrotrWH_0_sgrp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_1_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_2_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_3_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_4_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_5_grp_bits_scan_out,
      l1dcrotrWH_l1dcrotrWH_6_grp_bits_scan_out, l1dcrotrWH_l1dcrotrWH_7_grp_bits_scan_out
    )
  end
end

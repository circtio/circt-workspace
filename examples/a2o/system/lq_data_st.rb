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
# //  Description:  XU LSU Store Data Rotator Wrapper
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) 16 Byte Unaligned Rotator
# // 2) Little Endian Support for 2,4,8,16 Byte Operations
# // 3) Byte Enable Generation
# // ##########################################################################################

# dev/verilog/work/lq_data_st.v:44 (fixed configuration)
class LqDataSt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_data_st"
  end

  input :ex2_stg_act
  input :ctl_dat_ex2_eff_addr, width: 8
  input :spr_xucr0_dcdis
  input :lsq_dat_stq1_stg_act
  input :lsq_dat_stq1_val
  input :lsq_dat_stq1_mftgpr_val
  input :lsq_dat_stq1_store_val
  input :lsq_dat_stq1_byte_en, width: 16
  input :lsq_dat_stq1_op_size, width: 3
  input :lsq_dat_stq1_le_mode
  input :lsq_dat_stq1_addr, width: 12
  input :lsq_dat_stq2_blk_req
  input :lsq_dat_rel1_data_val
  input :lsq_dat_rel1_qw, width: 3
  input :lsq_dat_stq2_store_data, width: 144
  input :stq6_rd_data_wa, width: 144
  input :stq6_rd_data_wb, width: 144
  input :stq6_rd_data_wc, width: 144
  input :stq6_rd_data_wd, width: 144
  input :stq6_rd_data_we, width: 144
  input :stq6_rd_data_wf, width: 144
  input :stq6_rd_data_wg, width: 144
  input :stq6_rd_data_wh, width: 144
  output :stq4_rot_data, width: 64
  output :dat_lsq_stq4_128data, width: 128
  output :stq7_byp_val_wabcd, width: 4
  output :stq7_byp_val_wefgh, width: 4
  output :stq7_byp_data_wabcd, width: 144
  output :stq7_byp_data_wefgh, width: 144
  output :stq8_byp_data_wabcd, width: 144
  output :stq8_byp_data_wefgh, width: 144
  output :stq_byp_val_wabcd, width: 4
  output :stq_byp_val_wefgh, width: 4
  input :stq4_dcarr_wren
  input :stq4_dcarr_way_en, width: 8
  input :ctl_dat_stq5_way_perr_inval, width: 8
  output :dcarr_rd_stg_act, width: 8
  output :dcarr_rd_addr, width: 8
  output :dcarr_wr_stg_act, width: 8
  output :dcarr_wr_way, width: 8
  output :dcarr_wr_addr, width: 8
  output :dcarr_wr_data_wabcd, width: 144
  output :dcarr_wr_data_wefgh, width: 144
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
  input :scan_in
  output :scan_out

  wire :stq3_rot_data, width: 128
  wire :stq2_opsize_d, width: 5
  wire :stq2_opsize_q, width: 5
  wire :stq3_opsize_d, width: 5
  wire :stq3_opsize_q, width: 5
  wire :stq3_optype_mask, width: 128
  wire :stq3_msk_data, width: 128
  wire :stq3_swzl_data, width: 128
  wire :rotate_sel1, width: 2
  wire :rotate_sel2, width: 4
  wire :rotate_sel3, width: 4
  wire :stq3_rot_sel1_d, width: 8
  wire :stq3_rot_sel1_q, width: 8
  wire :stq3_rot_sel2_d, width: 8
  wire :stq3_rot_sel2_q, width: 8
  wire :stq3_rot_sel3_d, width: 8
  wire :stq3_rot_sel3_q, width: 8
  wire :lvl1_sel
  wire :lvl2_sel, width: 2
  wire :lvl3_sel, width: 2
  wire :ex2_stq4_rd_addr, width: 8
  wire :ex2_stq4_rd_stg_act
  wire :stq2_rot_addr_d, width: 5
  wire :stq2_rot_addr_q, width: 5
  wire :stq2_addr_d, width: 8
  wire :stq2_addr_q, width: 8
  wire :stq3_addr_d, width: 8
  wire :stq3_addr_q, width: 8
  wire :stq4_addr_d, width: 8
  wire :stq4_addr_q, width: 8
  wire :stq5_addr_d, width: 8
  wire :stq5_addr_q, width: 8
  wire :stq4_rot_data_d, width: 64
  wire :stq4_rot_data_q, width: 64
  wire :rot_size, width: 5
  wire :rot_max_size_le, width: 5
  wire :rot_sel_le, width: 5
  wire :rot_sel_non_le, width: 5
  wire :st_rot_sel, width: 4
  wire :rel2_data_val_d
  wire :rel2_data_val_q
  wire :stq1_op_size, width: 5
  wire :stq3_rot_parity, width: 16
  wire :stq4_dcarr_data_d, width: 128
  wire :stq4_dcarr_data_q, width: 128
  wire :stq4_dcarr_par_d, width: 16
  wire :stq4_dcarr_par_q, width: 16
  wire :stq4_dcarr_wrt_data, width: 144
  wire :stq5_dcarr_wrt_data_d, width: 144
  wire :stq5_dcarr_wrt_data_q, width: 144
  wire :stq4_128data, width: 128
  wire :stq2_le_mode_d
  wire :stq2_le_mode_q
  wire :stq2_mftgpr_val_d
  wire :stq2_mftgpr_val_q
  wire :stq2_upd_val_d
  wire :stq2_upd_val_q
  wire :stq3_upd_val_d
  wire :stq3_upd_val_q
  wire :stq4_upd_val_d
  wire :stq4_upd_val_q
  wire :stq5_arr_wren_d
  wire :stq5_arr_wren_q
  wire :stq5_arr_way_en, width: 8
  wire :stq5_arr_way_en_d, width: 8
  wire :stq5_arr_way_en_q, width: 8
  wire :stq3_blk_req_d
  wire :stq3_blk_req_q
  wire :stq3_store_rel_data_d, width: 128
  wire :stq3_store_rel_data_q, width: 128
  wire :stq3_store_rel_par_d, width: 16
  wire :stq3_store_rel_par_q, width: 16
  wire :stq2_byte_en_d, width: 16
  wire :stq2_byte_en_q, width: 16
  wire :stq3_byte_en_d, width: 16
  wire :stq3_byte_en_q, width: 16
  wire :stq4_byte_en_d, width: 16
  wire :stq4_byte_en_q, width: 16
  wire :stq5_byte_en_d, width: 16
  wire :stq5_byte_en_q, width: 16
  wire :bittype_mask, width: 16
  wire :stq1_stg_act
  wire :stq2_stg_act_d
  wire :stq2_stg_act_q
  wire :stq3_stg_act_d
  wire :stq3_stg_act_q
  wire :stq4_stg_act_d
  wire :stq4_stg_act_q
  wire :stq5_stg_act_d
  wire :stq5_stg_act_q
  wire :rmw_scan_in
  wire :rmw_scan_out
  wire :tiup
  wire :siv, width: 651
  wire :sov, width: 651
  wire :unused
  wire :l1dcrotl_l1dcrotl_0_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_0_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_1_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_1_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_2_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_2_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_3_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_3_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_4_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_4_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_5_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_5_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_6_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_6_drotl_data_rot, width: 16
  wire :l1dcrotl_l1dcrotl_7_drotl_rot_data, width: 16
  wire :l1dcrotl_l1dcrotl_7_drotl_data_rot, width: 16
  wire :stq2_opsize_reg_scin, width: 5
  wire :stq2_opsize_reg_scout, width: 5
  wire :stq3_opsize_reg_scin, width: 5
  wire :stq3_opsize_reg_scout, width: 5
  wire :stq4_rot_data_reg_scin, width: 64
  wire :stq4_rot_data_reg_scout, width: 64
  wire :stq2_le_mode_reg_scin
  wire :stq2_le_mode_reg_scout
  wire :stq2_mftgpr_val_reg_scin
  wire :stq2_mftgpr_val_reg_scout
  wire :stq2_upd_val_reg_scin
  wire :stq2_upd_val_reg_scout
  wire :stq3_upd_val_reg_scin
  wire :stq3_upd_val_reg_scout
  wire :stq4_upd_val_reg_scin
  wire :stq4_upd_val_reg_scout
  wire :stq5_arr_wren_reg_scin
  wire :stq5_arr_wren_reg_scout
  wire :stq5_arr_way_en_reg_scin, width: 8
  wire :stq5_arr_way_en_reg_scout, width: 8
  wire :stq3_blk_req_reg_scin
  wire :stq3_blk_req_reg_scout
  wire :stq3_rot_sel1_reg_scin, width: 8
  wire :stq3_rot_sel1_reg_scout, width: 8
  wire :stq3_rot_sel2_reg_scin, width: 8
  wire :stq3_rot_sel2_reg_scout, width: 8
  wire :stq3_rot_sel3_reg_scin, width: 8
  wire :stq3_rot_sel3_reg_scout, width: 8
  wire :stq2_rot_addr_reg_scin, width: 5
  wire :stq2_rot_addr_reg_scout, width: 5
  wire :stq2_addr_reg_scin, width: 8
  wire :stq2_addr_reg_scout, width: 8
  wire :stq3_addr_reg_scin, width: 8
  wire :stq3_addr_reg_scout, width: 8
  wire :stq4_addr_reg_scin, width: 8
  wire :stq4_addr_reg_scout, width: 8
  wire :stq5_addr_reg_scin, width: 8
  wire :stq5_addr_reg_scout, width: 8
  wire :rel2_data_val_reg_scin
  wire :rel2_data_val_reg_scout
  wire :stq4_dcarr_data_reg_scin, width: 128
  wire :stq4_dcarr_data_reg_scout, width: 128
  wire :stq4_dcarr_par_reg_scin, width: 16
  wire :stq4_dcarr_par_reg_scout, width: 16
  wire :stq5_dcarr_wrt_data_reg_scin, width: 144
  wire :stq5_dcarr_wrt_data_reg_scout, width: 144
  wire :stq3_store_rel_data_reg_scin, width: 128
  wire :stq3_store_rel_data_reg_scout, width: 128
  wire :stq3_store_rel_par_reg_scin, width: 16
  wire :stq3_store_rel_par_reg_scout, width: 16
  wire :stq2_byte_en_reg_scin, width: 16
  wire :stq2_byte_en_reg_scout, width: 16
  wire :stq3_byte_en_reg_scin, width: 16
  wire :stq3_byte_en_reg_scout, width: 16
  wire :stq4_byte_en_reg_scin, width: 16
  wire :stq4_byte_en_reg_scout, width: 16
  wire :stq5_byte_en_reg_scin, width: 16
  wire :stq5_byte_en_reg_scout, width: 16
  wire :stq2_stg_act_latch_scin
  wire :stq2_stg_act_latch_scout
  wire :stq3_stg_act_latch_scin
  wire :stq3_stg_act_latch_scout
  wire :stq4_stg_act_latch_scin
  wire :stq4_stg_act_latch_scout
  wire :stq5_stg_act_latch_scin
  wire :stq5_stg_act_latch_scout
  wire :stq2_addr_d_2_0, width: 3
  wire :stq2_addr_d_7_3, width: 5
  wire :stq3_store_rel_data_d_15_0, width: 16
  wire :stq3_store_rel_data_d_31_16, width: 16
  wire :stq3_store_rel_data_d_47_32, width: 16
  wire :stq3_store_rel_data_d_63_48, width: 16
  wire :stq3_store_rel_data_d_79_64, width: 16
  wire :stq3_store_rel_data_d_95_80, width: 16
  wire :stq3_store_rel_data_d_111_96, width: 16
  wire :stq3_store_rel_data_d_127_112, width: 16
  wire :stq3_swzl_data_7_0, width: 8
  wire :stq3_swzl_data_15_8, width: 8
  wire :stq3_swzl_data_23_16, width: 8
  wire :stq3_swzl_data_31_24, width: 8
  wire :stq3_swzl_data_39_32, width: 8
  wire :stq3_swzl_data_47_40, width: 8
  wire :stq3_swzl_data_55_48, width: 8
  wire :stq3_swzl_data_63_56, width: 8
  wire :stq3_swzl_data_71_64, width: 8
  wire :stq3_swzl_data_79_72, width: 8
  wire :stq3_swzl_data_87_80, width: 8
  wire :stq3_swzl_data_95_88, width: 8
  wire :stq3_swzl_data_103_96, width: 8
  wire :stq3_swzl_data_111_104, width: 8
  wire :stq3_swzl_data_119_112, width: 8
  wire :stq3_swzl_data_127_120, width: 8
  wire :stq4_128data_7_0, width: 8
  wire :stq4_128data_15_8, width: 8
  wire :stq4_128data_23_16, width: 8
  wire :stq4_128data_31_24, width: 8
  wire :stq4_128data_39_32, width: 8
  wire :stq4_128data_47_40, width: 8
  wire :stq4_128data_55_48, width: 8
  wire :stq4_128data_63_56, width: 8
  wire :stq4_128data_71_64, width: 8
  wire :stq4_128data_79_72, width: 8
  wire :stq4_128data_87_80, width: 8
  wire :stq4_128data_95_88, width: 8
  wire :stq4_128data_103_96, width: 8
  wire :stq4_128data_111_104, width: 8
  wire :stq4_128data_119_112, width: 8
  wire :stq4_128data_127_120, width: 8

  instance :l1dcrotl_l1dcrotl_0_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_0_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_0_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_0_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_0_drotl_rot_data => [:l1dcrotl_l1dcrotl_0_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_0_drotl, :data_rot] => :l1dcrotl_l1dcrotl_0_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_0_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_0_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_1_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_1_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_1_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_1_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_1_drotl_rot_data => [:l1dcrotl_l1dcrotl_1_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_1_drotl, :data_rot] => :l1dcrotl_l1dcrotl_1_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_1_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_1_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_2_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_2_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_2_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_2_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_2_drotl_rot_data => [:l1dcrotl_l1dcrotl_2_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_2_drotl, :data_rot] => :l1dcrotl_l1dcrotl_2_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_2_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_2_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_3_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_3_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_3_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_3_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_3_drotl_rot_data => [:l1dcrotl_l1dcrotl_3_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_3_drotl, :data_rot] => :l1dcrotl_l1dcrotl_3_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_3_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_3_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_4_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_4_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_4_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_4_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_4_drotl_rot_data => [:l1dcrotl_l1dcrotl_4_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_4_drotl, :data_rot] => :l1dcrotl_l1dcrotl_4_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_4_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_4_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_5_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_5_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_5_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_5_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_5_drotl_rot_data => [:l1dcrotl_l1dcrotl_5_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_5_drotl, :data_rot] => :l1dcrotl_l1dcrotl_5_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_5_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_5_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_6_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_6_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_6_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_6_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_6_drotl_rot_data => [:l1dcrotl_l1dcrotl_6_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_6_drotl, :data_rot] => :l1dcrotl_l1dcrotl_6_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_6_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_6_drotl, :gnd]

  instance :l1dcrotl_l1dcrotl_7_drotl, TriRot16Lu
  port :stq3_rot_sel1_q => [:l1dcrotl_l1dcrotl_7_drotl, :rot_sel1]
  port :stq3_rot_sel2_q => [:l1dcrotl_l1dcrotl_7_drotl, :rot_sel2]
  port :stq3_rot_sel3_q => [:l1dcrotl_l1dcrotl_7_drotl, :rot_sel3]
  port :l1dcrotl_l1dcrotl_7_drotl_rot_data => [:l1dcrotl_l1dcrotl_7_drotl, :rot_data]
  port [:l1dcrotl_l1dcrotl_7_drotl, :data_rot] => :l1dcrotl_l1dcrotl_7_drotl_data_rot
  port :vdd => [:l1dcrotl_l1dcrotl_7_drotl, :vdd]
  port :gnd => [:l1dcrotl_l1dcrotl_7_drotl, :gnd]

  instance :protl, TriRot16Lu
  port :stq3_rot_sel1_q => [:protl, :rot_sel1]
  port :stq3_rot_sel2_q => [:protl, :rot_sel2]
  port :stq3_rot_sel3_q => [:protl, :rot_sel3]
  port :stq3_store_rel_par_q => [:protl, :rot_data]
  port [:protl, :data_rot] => :stq3_rot_parity
  port :vdd => [:protl, :vdd]
  port :gnd => [:protl, :gnd]

  instance :rmw, TriLqRmw
  port :ex2_stq4_rd_stg_act => [:rmw, :ex2_stq4_rd_stg_act]
  port :ex2_stq4_rd_addr => [:rmw, :ex2_stq4_rd_addr]
  port :stq6_rd_data_wa => [:rmw, :stq6_rd_data_wa]
  port :stq6_rd_data_wb => [:rmw, :stq6_rd_data_wb]
  port :stq6_rd_data_wc => [:rmw, :stq6_rd_data_wc]
  port :stq6_rd_data_wd => [:rmw, :stq6_rd_data_wd]
  port :stq6_rd_data_we => [:rmw, :stq6_rd_data_we]
  port :stq6_rd_data_wf => [:rmw, :stq6_rd_data_wf]
  port :stq6_rd_data_wg => [:rmw, :stq6_rd_data_wg]
  port :stq6_rd_data_wh => [:rmw, :stq6_rd_data_wh]
  port :stq5_stg_act_q => [:rmw, :stq5_stg_act]
  port :stq5_arr_wren_q => [:rmw, :stq5_arr_wren]
  port :stq5_arr_way_en => [:rmw, :stq5_arr_wr_way]
  port :stq5_addr_q => [:rmw, :stq5_arr_wr_addr]
  port :stq5_byte_en_q => [:rmw, :stq5_arr_wr_bytew]
  port :stq5_dcarr_wrt_data_q => [:rmw, :stq5_arr_wr_data]
  port [:rmw, :stq7_byp_val_wabcd] => :stq7_byp_val_wabcd
  port [:rmw, :stq7_byp_val_wefgh] => :stq7_byp_val_wefgh
  port [:rmw, :stq7_byp_data_wabcd] => :stq7_byp_data_wabcd
  port [:rmw, :stq7_byp_data_wefgh] => :stq7_byp_data_wefgh
  port [:rmw, :stq8_byp_data_wabcd] => :stq8_byp_data_wabcd
  port [:rmw, :stq8_byp_data_wefgh] => :stq8_byp_data_wefgh
  port [:rmw, :stq_byp_val_wabcd] => :stq_byp_val_wabcd
  port [:rmw, :stq_byp_val_wefgh] => :stq_byp_val_wefgh
  port [:rmw, :dcarr_rd_stg_act] => :dcarr_rd_stg_act
  port [:rmw, :dcarr_wr_stg_act] => :dcarr_wr_stg_act
  port [:rmw, :dcarr_wr_way] => :dcarr_wr_way
  port [:rmw, :dcarr_wr_addr] => :dcarr_wr_addr
  port [:rmw, :dcarr_wr_data_wabcd] => :dcarr_wr_data_wabcd
  port [:rmw, :dcarr_wr_data_wefgh] => :dcarr_wr_data_wefgh
  port :clk => [:rmw, :clk]
  port :rst => [:rmw, :rst]
  port :vdd => [:rmw, :vdd]
  port :gnd => [:rmw, :gnd]
  port :d_mode_dc => [:rmw, :d_mode_dc]
  port :delay_lclkr_dc => [:rmw, :delay_lclkr_dc]
  port :mpw1_dc_b => [:rmw, :mpw1_dc_b]
  port :mpw2_dc_b => [:rmw, :mpw2_dc_b]
  port :func_sl_force => [:rmw, :func_sl_force]
  port :func_sl_thold_0_b => [:rmw, :func_sl_thold_0_b]
  port :sg_0 => [:rmw, :sg_0]
  port :rmw_scan_in => [:rmw, :scan_in]
  port [:rmw, :scan_out] => :rmw_scan_out

  instance :stq2_opsize_reg, TriRlmregP19
  port :vdd => [:stq2_opsize_reg, :vd]
  port :gnd => [:stq2_opsize_reg, :gd]
  port :clk => [:stq2_opsize_reg, :clk]
  port :rst => [:stq2_opsize_reg, :rst]
  port :stq1_stg_act => [:stq2_opsize_reg, :act]
  port :func_sl_force => [:stq2_opsize_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_opsize_reg, :thold_b]
  port :d_mode_dc => [:stq2_opsize_reg, :d_mode]
  port :sg_0 => [:stq2_opsize_reg, :sg]
  port :delay_lclkr_dc => [:stq2_opsize_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_opsize_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_opsize_reg, :mpw2_b]
  port :stq2_opsize_reg_scin => [:stq2_opsize_reg, :scin]
  port :stq2_opsize_d => [:stq2_opsize_reg, :din]
  port [:stq2_opsize_reg, :scout] => :stq2_opsize_reg_scout
  port [:stq2_opsize_reg, :dout] => :stq2_opsize_q

  instance :stq3_opsize_reg, TriRlmregP19
  port :vdd => [:stq3_opsize_reg, :vd]
  port :gnd => [:stq3_opsize_reg, :gd]
  port :clk => [:stq3_opsize_reg, :clk]
  port :rst => [:stq3_opsize_reg, :rst]
  port :stq2_stg_act_q => [:stq3_opsize_reg, :act]
  port :func_sl_force => [:stq3_opsize_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_opsize_reg, :thold_b]
  port :d_mode_dc => [:stq3_opsize_reg, :d_mode]
  port :sg_0 => [:stq3_opsize_reg, :sg]
  port :delay_lclkr_dc => [:stq3_opsize_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_opsize_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_opsize_reg, :mpw2_b]
  port :stq3_opsize_reg_scin => [:stq3_opsize_reg, :scin]
  port :stq3_opsize_d => [:stq3_opsize_reg, :din]
  port [:stq3_opsize_reg, :scout] => :stq3_opsize_reg_scout
  port [:stq3_opsize_reg, :dout] => :stq3_opsize_q

  instance :stq4_rot_data_reg, TriRlmregP
  port :vdd => [:stq4_rot_data_reg, :vd]
  port :gnd => [:stq4_rot_data_reg, :gd]
  port :clk => [:stq4_rot_data_reg, :clk]
  port :rst => [:stq4_rot_data_reg, :rst]
  port :stq3_stg_act_q => [:stq4_rot_data_reg, :act]
  port :func_sl_force => [:stq4_rot_data_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_rot_data_reg, :thold_b]
  port :d_mode_dc => [:stq4_rot_data_reg, :d_mode]
  port :sg_0 => [:stq4_rot_data_reg, :sg]
  port :delay_lclkr_dc => [:stq4_rot_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_rot_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_rot_data_reg, :mpw2_b]
  port :stq4_rot_data_reg_scin => [:stq4_rot_data_reg, :scin]
  port :stq4_rot_data_d => [:stq4_rot_data_reg, :din]
  port [:stq4_rot_data_reg, :scout] => :stq4_rot_data_reg_scout
  port [:stq4_rot_data_reg, :dout] => :stq4_rot_data_q

  instance :stq2_le_mode_reg, TriRlmlatchP
  port :vdd => [:stq2_le_mode_reg, :vd]
  port :gnd => [:stq2_le_mode_reg, :gd]
  port :clk => [:stq2_le_mode_reg, :clk]
  port :rst => [:stq2_le_mode_reg, :rst]
  port :stq1_stg_act => [:stq2_le_mode_reg, :act]
  port :func_sl_force => [:stq2_le_mode_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_le_mode_reg, :thold_b]
  port :d_mode_dc => [:stq2_le_mode_reg, :d_mode]
  port :sg_0 => [:stq2_le_mode_reg, :sg]
  port :delay_lclkr_dc => [:stq2_le_mode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_le_mode_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_le_mode_reg, :mpw2_b]
  port :stq2_le_mode_reg_scin => [:stq2_le_mode_reg, :scin]
  port :stq2_le_mode_d => [:stq2_le_mode_reg, :din]
  port [:stq2_le_mode_reg, :scout] => :stq2_le_mode_reg_scout
  port [:stq2_le_mode_reg, :dout] => :stq2_le_mode_q

  instance :stq2_mftgpr_val_reg, TriRlmlatchP
  port :vdd => [:stq2_mftgpr_val_reg, :vd]
  port :gnd => [:stq2_mftgpr_val_reg, :gd]
  port :clk => [:stq2_mftgpr_val_reg, :clk]
  port :rst => [:stq2_mftgpr_val_reg, :rst]
  port :tiup => [:stq2_mftgpr_val_reg, :act]
  port :func_sl_force => [:stq2_mftgpr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq2_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_mftgpr_val_reg, :mpw2_b]
  port :stq2_mftgpr_val_reg_scin => [:stq2_mftgpr_val_reg, :scin]
  port :stq2_mftgpr_val_d => [:stq2_mftgpr_val_reg, :din]
  port [:stq2_mftgpr_val_reg, :scout] => :stq2_mftgpr_val_reg_scout
  port [:stq2_mftgpr_val_reg, :dout] => :stq2_mftgpr_val_q

  instance :stq2_upd_val_reg, TriRlmlatchP
  port :vdd => [:stq2_upd_val_reg, :vd]
  port :gnd => [:stq2_upd_val_reg, :gd]
  port :clk => [:stq2_upd_val_reg, :clk]
  port :rst => [:stq2_upd_val_reg, :rst]
  port :tiup => [:stq2_upd_val_reg, :act]
  port :func_sl_force => [:stq2_upd_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_upd_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_upd_val_reg, :d_mode]
  port :sg_0 => [:stq2_upd_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_upd_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_upd_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_upd_val_reg, :mpw2_b]
  port :stq2_upd_val_reg_scin => [:stq2_upd_val_reg, :scin]
  port :stq2_upd_val_d => [:stq2_upd_val_reg, :din]
  port [:stq2_upd_val_reg, :scout] => :stq2_upd_val_reg_scout
  port [:stq2_upd_val_reg, :dout] => :stq2_upd_val_q

  instance :stq3_upd_val_reg, TriRlmlatchP
  port :vdd => [:stq3_upd_val_reg, :vd]
  port :gnd => [:stq3_upd_val_reg, :gd]
  port :clk => [:stq3_upd_val_reg, :clk]
  port :rst => [:stq3_upd_val_reg, :rst]
  port :tiup => [:stq3_upd_val_reg, :act]
  port :func_sl_force => [:stq3_upd_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_upd_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_upd_val_reg, :d_mode]
  port :sg_0 => [:stq3_upd_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_upd_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_upd_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_upd_val_reg, :mpw2_b]
  port :stq3_upd_val_reg_scin => [:stq3_upd_val_reg, :scin]
  port :stq3_upd_val_d => [:stq3_upd_val_reg, :din]
  port [:stq3_upd_val_reg, :scout] => :stq3_upd_val_reg_scout
  port [:stq3_upd_val_reg, :dout] => :stq3_upd_val_q

  instance :stq4_upd_val_reg, TriRlmlatchP
  port :vdd => [:stq4_upd_val_reg, :vd]
  port :gnd => [:stq4_upd_val_reg, :gd]
  port :clk => [:stq4_upd_val_reg, :clk]
  port :rst => [:stq4_upd_val_reg, :rst]
  port :tiup => [:stq4_upd_val_reg, :act]
  port :func_sl_force => [:stq4_upd_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_upd_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_upd_val_reg, :d_mode]
  port :sg_0 => [:stq4_upd_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_upd_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_upd_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_upd_val_reg, :mpw2_b]
  port :stq4_upd_val_reg_scin => [:stq4_upd_val_reg, :scin]
  port :stq4_upd_val_d => [:stq4_upd_val_reg, :din]
  port [:stq4_upd_val_reg, :scout] => :stq4_upd_val_reg_scout
  port [:stq4_upd_val_reg, :dout] => :stq4_upd_val_q

  instance :stq5_arr_wren_reg, TriRlmlatchP
  port :vdd => [:stq5_arr_wren_reg, :vd]
  port :gnd => [:stq5_arr_wren_reg, :gd]
  port :clk => [:stq5_arr_wren_reg, :clk]
  port :rst => [:stq5_arr_wren_reg, :rst]
  port :tiup => [:stq5_arr_wren_reg, :act]
  port :func_sl_force => [:stq5_arr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:stq5_arr_wren_reg, :thold_b]
  port :d_mode_dc => [:stq5_arr_wren_reg, :d_mode]
  port :sg_0 => [:stq5_arr_wren_reg, :sg]
  port :delay_lclkr_dc => [:stq5_arr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_arr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_arr_wren_reg, :mpw2_b]
  port :stq5_arr_wren_reg_scin => [:stq5_arr_wren_reg, :scin]
  port :stq5_arr_wren_d => [:stq5_arr_wren_reg, :din]
  port [:stq5_arr_wren_reg, :scout] => :stq5_arr_wren_reg_scout
  port [:stq5_arr_wren_reg, :dout] => :stq5_arr_wren_q

  instance :stq5_arr_way_en_reg, TriRegk236
  port :vdd => [:stq5_arr_way_en_reg, :vd]
  port :gnd => [:stq5_arr_way_en_reg, :gd]
  port :clk => [:stq5_arr_way_en_reg, :clk]
  port :rst => [:stq5_arr_way_en_reg, :rst]
  port :stq4_stg_act_q => [:stq5_arr_way_en_reg, :act]
  port :func_nsl_force => [:stq5_arr_way_en_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_arr_way_en_reg, :thold_b]
  port :d_mode_dc => [:stq5_arr_way_en_reg, :d_mode]
  port :sg_0 => [:stq5_arr_way_en_reg, :sg]
  port :delay_lclkr_dc => [:stq5_arr_way_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_arr_way_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_arr_way_en_reg, :mpw2_b]
  port :stq5_arr_way_en_reg_scin => [:stq5_arr_way_en_reg, :scin]
  port :stq5_arr_way_en_d => [:stq5_arr_way_en_reg, :din]
  port [:stq5_arr_way_en_reg, :scout] => :stq5_arr_way_en_reg_scout
  port [:stq5_arr_way_en_reg, :dout] => :stq5_arr_way_en_q

  instance :stq3_blk_req_reg, TriRlmlatchP
  port :vdd => [:stq3_blk_req_reg, :vd]
  port :gnd => [:stq3_blk_req_reg, :gd]
  port :clk => [:stq3_blk_req_reg, :clk]
  port :rst => [:stq3_blk_req_reg, :rst]
  port :tiup => [:stq3_blk_req_reg, :act]
  port :func_sl_force => [:stq3_blk_req_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_blk_req_reg, :thold_b]
  port :d_mode_dc => [:stq3_blk_req_reg, :d_mode]
  port :sg_0 => [:stq3_blk_req_reg, :sg]
  port :delay_lclkr_dc => [:stq3_blk_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_blk_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_blk_req_reg, :mpw2_b]
  port :stq3_blk_req_reg_scin => [:stq3_blk_req_reg, :scin]
  port :stq3_blk_req_d => [:stq3_blk_req_reg, :din]
  port [:stq3_blk_req_reg, :scout] => :stq3_blk_req_reg_scout
  port [:stq3_blk_req_reg, :dout] => :stq3_blk_req_q

  instance :stq3_rot_sel1_reg, TriRegk236
  port :vdd => [:stq3_rot_sel1_reg, :vd]
  port :gnd => [:stq3_rot_sel1_reg, :gd]
  port :clk => [:stq3_rot_sel1_reg, :clk]
  port :rst => [:stq3_rot_sel1_reg, :rst]
  port :stq2_stg_act_q => [:stq3_rot_sel1_reg, :act]
  port :func_nsl_force => [:stq3_rot_sel1_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_rot_sel1_reg, :thold_b]
  port :d_mode_dc => [:stq3_rot_sel1_reg, :d_mode]
  port :sg_0 => [:stq3_rot_sel1_reg, :sg]
  port :delay_lclkr_dc => [:stq3_rot_sel1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_rot_sel1_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_rot_sel1_reg, :mpw2_b]
  port :stq3_rot_sel1_reg_scin => [:stq3_rot_sel1_reg, :scin]
  port :stq3_rot_sel1_d => [:stq3_rot_sel1_reg, :din]
  port [:stq3_rot_sel1_reg, :scout] => :stq3_rot_sel1_reg_scout
  port [:stq3_rot_sel1_reg, :dout] => :stq3_rot_sel1_q

  instance :stq3_rot_sel2_reg, TriRegk237
  port :vdd => [:stq3_rot_sel2_reg, :vd]
  port :gnd => [:stq3_rot_sel2_reg, :gd]
  port :clk => [:stq3_rot_sel2_reg, :clk]
  port :rst => [:stq3_rot_sel2_reg, :rst]
  port :stq2_stg_act_q => [:stq3_rot_sel2_reg, :act]
  port :func_nsl_force => [:stq3_rot_sel2_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_rot_sel2_reg, :thold_b]
  port :d_mode_dc => [:stq3_rot_sel2_reg, :d_mode]
  port :sg_0 => [:stq3_rot_sel2_reg, :sg]
  port :delay_lclkr_dc => [:stq3_rot_sel2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_rot_sel2_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_rot_sel2_reg, :mpw2_b]
  port :stq3_rot_sel2_reg_scin => [:stq3_rot_sel2_reg, :scin]
  port :stq3_rot_sel2_d => [:stq3_rot_sel2_reg, :din]
  port [:stq3_rot_sel2_reg, :scout] => :stq3_rot_sel2_reg_scout
  port [:stq3_rot_sel2_reg, :dout] => :stq3_rot_sel2_q

  instance :stq3_rot_sel3_reg, TriRegk237
  port :vdd => [:stq3_rot_sel3_reg, :vd]
  port :gnd => [:stq3_rot_sel3_reg, :gd]
  port :clk => [:stq3_rot_sel3_reg, :clk]
  port :rst => [:stq3_rot_sel3_reg, :rst]
  port :stq2_stg_act_q => [:stq3_rot_sel3_reg, :act]
  port :func_nsl_force => [:stq3_rot_sel3_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_rot_sel3_reg, :thold_b]
  port :d_mode_dc => [:stq3_rot_sel3_reg, :d_mode]
  port :sg_0 => [:stq3_rot_sel3_reg, :sg]
  port :delay_lclkr_dc => [:stq3_rot_sel3_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_rot_sel3_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_rot_sel3_reg, :mpw2_b]
  port :stq3_rot_sel3_reg_scin => [:stq3_rot_sel3_reg, :scin]
  port :stq3_rot_sel3_d => [:stq3_rot_sel3_reg, :din]
  port [:stq3_rot_sel3_reg, :scout] => :stq3_rot_sel3_reg_scout
  port [:stq3_rot_sel3_reg, :dout] => :stq3_rot_sel3_q

  instance :stq2_rot_addr_reg, TriRlmregP19
  port :vdd => [:stq2_rot_addr_reg, :vd]
  port :gnd => [:stq2_rot_addr_reg, :gd]
  port :clk => [:stq2_rot_addr_reg, :clk]
  port :rst => [:stq2_rot_addr_reg, :rst]
  port :stq1_stg_act => [:stq2_rot_addr_reg, :act]
  port :func_sl_force => [:stq2_rot_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_rot_addr_reg, :thold_b]
  port :d_mode_dc => [:stq2_rot_addr_reg, :d_mode]
  port :sg_0 => [:stq2_rot_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq2_rot_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_rot_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_rot_addr_reg, :mpw2_b]
  port :stq2_rot_addr_reg_scin => [:stq2_rot_addr_reg, :scin]
  port :stq2_rot_addr_d => [:stq2_rot_addr_reg, :din]
  port [:stq2_rot_addr_reg, :scout] => :stq2_rot_addr_reg_scout
  port [:stq2_rot_addr_reg, :dout] => :stq2_rot_addr_q

  instance :stq2_addr_reg, TriRlmregP16
  port :vdd => [:stq2_addr_reg, :vd]
  port :gnd => [:stq2_addr_reg, :gd]
  port :clk => [:stq2_addr_reg, :clk]
  port :rst => [:stq2_addr_reg, :rst]
  port :stq1_stg_act => [:stq2_addr_reg, :act]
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

  instance :stq3_addr_reg, TriRegk238
  port :vdd => [:stq3_addr_reg, :vd]
  port :gnd => [:stq3_addr_reg, :gd]
  port :clk => [:stq3_addr_reg, :clk]
  port :rst => [:stq3_addr_reg, :rst]
  port :stq2_stg_act_q => [:stq3_addr_reg, :act]
  port :func_nsl_force => [:stq3_addr_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_addr_reg, :thold_b]
  port :d_mode_dc => [:stq3_addr_reg, :d_mode]
  port :sg_0 => [:stq3_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq3_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_addr_reg, :mpw2_b]
  port :stq3_addr_reg_scin => [:stq3_addr_reg, :scin]
  port :stq3_addr_d => [:stq3_addr_reg, :din]
  port [:stq3_addr_reg, :scout] => :stq3_addr_reg_scout
  port [:stq3_addr_reg, :dout] => :stq3_addr_q

  instance :stq4_addr_reg, TriRlmregP16
  port :vdd => [:stq4_addr_reg, :vd]
  port :gnd => [:stq4_addr_reg, :gd]
  port :clk => [:stq4_addr_reg, :clk]
  port :rst => [:stq4_addr_reg, :rst]
  port :stq3_stg_act_q => [:stq4_addr_reg, :act]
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

  instance :stq5_addr_reg, TriRegk238
  port :vdd => [:stq5_addr_reg, :vd]
  port :gnd => [:stq5_addr_reg, :gd]
  port :clk => [:stq5_addr_reg, :clk]
  port :rst => [:stq5_addr_reg, :rst]
  port :stq4_stg_act_q => [:stq5_addr_reg, :act]
  port :func_nsl_force => [:stq5_addr_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_addr_reg, :thold_b]
  port :d_mode_dc => [:stq5_addr_reg, :d_mode]
  port :sg_0 => [:stq5_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq5_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_addr_reg, :mpw2_b]
  port :stq5_addr_reg_scin => [:stq5_addr_reg, :scin]
  port :stq5_addr_d => [:stq5_addr_reg, :din]
  port [:stq5_addr_reg, :scout] => :stq5_addr_reg_scout
  port [:stq5_addr_reg, :dout] => :stq5_addr_q

  instance :rel2_data_val_reg, TriRlmlatchP
  port :vdd => [:rel2_data_val_reg, :vd]
  port :gnd => [:rel2_data_val_reg, :gd]
  port :clk => [:rel2_data_val_reg, :clk]
  port :rst => [:rel2_data_val_reg, :rst]
  port :tiup => [:rel2_data_val_reg, :act]
  port :func_sl_force => [:rel2_data_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_data_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_data_val_reg, :d_mode]
  port :sg_0 => [:rel2_data_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_data_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_data_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_data_val_reg, :mpw2_b]
  port :rel2_data_val_reg_scin => [:rel2_data_val_reg, :scin]
  port :rel2_data_val_d => [:rel2_data_val_reg, :din]
  port [:rel2_data_val_reg, :scout] => :rel2_data_val_reg_scout
  port [:rel2_data_val_reg, :dout] => :rel2_data_val_q

  instance :stq4_dcarr_data_reg, TriRlmregP49
  port :vdd => [:stq4_dcarr_data_reg, :vd]
  port :gnd => [:stq4_dcarr_data_reg, :gd]
  port :clk => [:stq4_dcarr_data_reg, :clk]
  port :rst => [:stq4_dcarr_data_reg, :rst]
  port :stq3_stg_act_q => [:stq4_dcarr_data_reg, :act]
  port :func_sl_force => [:stq4_dcarr_data_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_dcarr_data_reg, :thold_b]
  port :d_mode_dc => [:stq4_dcarr_data_reg, :d_mode]
  port :sg_0 => [:stq4_dcarr_data_reg, :sg]
  port :delay_lclkr_dc => [:stq4_dcarr_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_dcarr_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_dcarr_data_reg, :mpw2_b]
  port :stq4_dcarr_data_reg_scin => [:stq4_dcarr_data_reg, :scin]
  port :stq4_dcarr_data_d => [:stq4_dcarr_data_reg, :din]
  port [:stq4_dcarr_data_reg, :scout] => :stq4_dcarr_data_reg_scout
  port [:stq4_dcarr_data_reg, :dout] => :stq4_dcarr_data_q

  instance :stq4_dcarr_par_reg, TriRlmregP47
  port :vdd => [:stq4_dcarr_par_reg, :vd]
  port :gnd => [:stq4_dcarr_par_reg, :gd]
  port :clk => [:stq4_dcarr_par_reg, :clk]
  port :rst => [:stq4_dcarr_par_reg, :rst]
  port :stq3_stg_act_q => [:stq4_dcarr_par_reg, :act]
  port :func_sl_force => [:stq4_dcarr_par_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_dcarr_par_reg, :thold_b]
  port :d_mode_dc => [:stq4_dcarr_par_reg, :d_mode]
  port :sg_0 => [:stq4_dcarr_par_reg, :sg]
  port :delay_lclkr_dc => [:stq4_dcarr_par_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_dcarr_par_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_dcarr_par_reg, :mpw2_b]
  port :stq4_dcarr_par_reg_scin => [:stq4_dcarr_par_reg, :scin]
  port :stq4_dcarr_par_d => [:stq4_dcarr_par_reg, :din]
  port [:stq4_dcarr_par_reg, :scout] => :stq4_dcarr_par_reg_scout
  port [:stq4_dcarr_par_reg, :dout] => :stq4_dcarr_par_q

  instance :stq5_dcarr_wrt_data_reg, TriRegk239
  port :vdd => [:stq5_dcarr_wrt_data_reg, :vd]
  port :gnd => [:stq5_dcarr_wrt_data_reg, :gd]
  port :clk => [:stq5_dcarr_wrt_data_reg, :clk]
  port :rst => [:stq5_dcarr_wrt_data_reg, :rst]
  port :stq4_stg_act_q => [:stq5_dcarr_wrt_data_reg, :act]
  port :func_nsl_force => [:stq5_dcarr_wrt_data_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_dcarr_wrt_data_reg, :thold_b]
  port :d_mode_dc => [:stq5_dcarr_wrt_data_reg, :d_mode]
  port :sg_0 => [:stq5_dcarr_wrt_data_reg, :sg]
  port :delay_lclkr_dc => [:stq5_dcarr_wrt_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_dcarr_wrt_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_dcarr_wrt_data_reg, :mpw2_b]
  port :stq5_dcarr_wrt_data_reg_scin => [:stq5_dcarr_wrt_data_reg, :scin]
  port :stq5_dcarr_wrt_data_d => [:stq5_dcarr_wrt_data_reg, :din]
  port [:stq5_dcarr_wrt_data_reg, :scout] => :stq5_dcarr_wrt_data_reg_scout
  port [:stq5_dcarr_wrt_data_reg, :dout] => :stq5_dcarr_wrt_data_q

  instance :stq3_store_rel_data_reg, TriRegk240
  port :vdd => [:stq3_store_rel_data_reg, :vd]
  port :gnd => [:stq3_store_rel_data_reg, :gd]
  port :clk => [:stq3_store_rel_data_reg, :clk]
  port :rst => [:stq3_store_rel_data_reg, :rst]
  port :stq2_stg_act_q => [:stq3_store_rel_data_reg, :act]
  port :func_nsl_force => [:stq3_store_rel_data_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_store_rel_data_reg, :thold_b]
  port :d_mode_dc => [:stq3_store_rel_data_reg, :d_mode]
  port :sg_0 => [:stq3_store_rel_data_reg, :sg]
  port :delay_lclkr_dc => [:stq3_store_rel_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_store_rel_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_store_rel_data_reg, :mpw2_b]
  port :stq3_store_rel_data_reg_scin => [:stq3_store_rel_data_reg, :scin]
  port :stq3_store_rel_data_d => [:stq3_store_rel_data_reg, :din]
  port [:stq3_store_rel_data_reg, :scout] => :stq3_store_rel_data_reg_scout
  port [:stq3_store_rel_data_reg, :dout] => :stq3_store_rel_data_q

  instance :stq3_store_rel_par_reg, TriRegk241
  port :vdd => [:stq3_store_rel_par_reg, :vd]
  port :gnd => [:stq3_store_rel_par_reg, :gd]
  port :clk => [:stq3_store_rel_par_reg, :clk]
  port :rst => [:stq3_store_rel_par_reg, :rst]
  port :stq2_stg_act_q => [:stq3_store_rel_par_reg, :act]
  port :func_nsl_force => [:stq3_store_rel_par_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_store_rel_par_reg, :thold_b]
  port :d_mode_dc => [:stq3_store_rel_par_reg, :d_mode]
  port :sg_0 => [:stq3_store_rel_par_reg, :sg]
  port :delay_lclkr_dc => [:stq3_store_rel_par_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_store_rel_par_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_store_rel_par_reg, :mpw2_b]
  port :stq3_store_rel_par_reg_scin => [:stq3_store_rel_par_reg, :scin]
  port :stq3_store_rel_par_d => [:stq3_store_rel_par_reg, :din]
  port [:stq3_store_rel_par_reg, :scout] => :stq3_store_rel_par_reg_scout
  port [:stq3_store_rel_par_reg, :dout] => :stq3_store_rel_par_q

  instance :stq2_byte_en_reg, TriRlmregP47
  port :vdd => [:stq2_byte_en_reg, :vd]
  port :gnd => [:stq2_byte_en_reg, :gd]
  port :clk => [:stq2_byte_en_reg, :clk]
  port :rst => [:stq2_byte_en_reg, :rst]
  port :stq1_stg_act => [:stq2_byte_en_reg, :act]
  port :func_sl_force => [:stq2_byte_en_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_byte_en_reg, :thold_b]
  port :d_mode_dc => [:stq2_byte_en_reg, :d_mode]
  port :sg_0 => [:stq2_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:stq2_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_byte_en_reg, :mpw2_b]
  port :stq2_byte_en_reg_scin => [:stq2_byte_en_reg, :scin]
  port :stq2_byte_en_d => [:stq2_byte_en_reg, :din]
  port [:stq2_byte_en_reg, :scout] => :stq2_byte_en_reg_scout
  port [:stq2_byte_en_reg, :dout] => :stq2_byte_en_q

  instance :stq3_byte_en_reg, TriRegk241
  port :vdd => [:stq3_byte_en_reg, :vd]
  port :gnd => [:stq3_byte_en_reg, :gd]
  port :clk => [:stq3_byte_en_reg, :clk]
  port :rst => [:stq3_byte_en_reg, :rst]
  port :stq2_stg_act_q => [:stq3_byte_en_reg, :act]
  port :func_nsl_force => [:stq3_byte_en_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_byte_en_reg, :thold_b]
  port :d_mode_dc => [:stq3_byte_en_reg, :d_mode]
  port :sg_0 => [:stq3_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:stq3_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_byte_en_reg, :mpw2_b]
  port :stq3_byte_en_reg_scin => [:stq3_byte_en_reg, :scin]
  port :stq3_byte_en_d => [:stq3_byte_en_reg, :din]
  port [:stq3_byte_en_reg, :scout] => :stq3_byte_en_reg_scout
  port [:stq3_byte_en_reg, :dout] => :stq3_byte_en_q

  instance :stq4_byte_en_reg, TriRlmregP47
  port :vdd => [:stq4_byte_en_reg, :vd]
  port :gnd => [:stq4_byte_en_reg, :gd]
  port :clk => [:stq4_byte_en_reg, :clk]
  port :rst => [:stq4_byte_en_reg, :rst]
  port :stq3_stg_act_q => [:stq4_byte_en_reg, :act]
  port :func_sl_force => [:stq4_byte_en_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_byte_en_reg, :thold_b]
  port :d_mode_dc => [:stq4_byte_en_reg, :d_mode]
  port :sg_0 => [:stq4_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:stq4_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_byte_en_reg, :mpw2_b]
  port :stq4_byte_en_reg_scin => [:stq4_byte_en_reg, :scin]
  port :stq4_byte_en_d => [:stq4_byte_en_reg, :din]
  port [:stq4_byte_en_reg, :scout] => :stq4_byte_en_reg_scout
  port [:stq4_byte_en_reg, :dout] => :stq4_byte_en_q

  instance :stq5_byte_en_reg, TriRegk241
  port :vdd => [:stq5_byte_en_reg, :vd]
  port :gnd => [:stq5_byte_en_reg, :gd]
  port :clk => [:stq5_byte_en_reg, :clk]
  port :rst => [:stq5_byte_en_reg, :rst]
  port :stq4_stg_act_q => [:stq5_byte_en_reg, :act]
  port :func_nsl_force => [:stq5_byte_en_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_byte_en_reg, :thold_b]
  port :d_mode_dc => [:stq5_byte_en_reg, :d_mode]
  port :sg_0 => [:stq5_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:stq5_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_byte_en_reg, :mpw2_b]
  port :stq5_byte_en_reg_scin => [:stq5_byte_en_reg, :scin]
  port :stq5_byte_en_d => [:stq5_byte_en_reg, :din]
  port [:stq5_byte_en_reg, :scout] => :stq5_byte_en_reg_scout
  port [:stq5_byte_en_reg, :dout] => :stq5_byte_en_q

  instance :stq2_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq2_stg_act_latch, :vd]
  port :gnd => [:stq2_stg_act_latch, :gd]
  port :clk => [:stq2_stg_act_latch, :clk]
  port :rst => [:stq2_stg_act_latch, :rst]
  port :tiup => [:stq2_stg_act_latch, :act]
  port :func_sl_force => [:stq2_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq2_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq2_stg_act_latch, :d_mode]
  port :sg_0 => [:stq2_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq2_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq2_stg_act_latch, :mpw2_b]
  port :stq2_stg_act_latch_scin => [:stq2_stg_act_latch, :scin]
  port :stq2_stg_act_d => [:stq2_stg_act_latch, :din]
  port [:stq2_stg_act_latch, :scout] => :stq2_stg_act_latch_scout
  port [:stq2_stg_act_latch, :dout] => :stq2_stg_act_q

  instance :stq3_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq3_stg_act_latch, :vd]
  port :gnd => [:stq3_stg_act_latch, :gd]
  port :clk => [:stq3_stg_act_latch, :clk]
  port :rst => [:stq3_stg_act_latch, :rst]
  port :tiup => [:stq3_stg_act_latch, :act]
  port :func_sl_force => [:stq3_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq3_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq3_stg_act_latch, :d_mode]
  port :sg_0 => [:stq3_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq3_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq3_stg_act_latch, :mpw2_b]
  port :stq3_stg_act_latch_scin => [:stq3_stg_act_latch, :scin]
  port :stq3_stg_act_d => [:stq3_stg_act_latch, :din]
  port [:stq3_stg_act_latch, :scout] => :stq3_stg_act_latch_scout
  port [:stq3_stg_act_latch, :dout] => :stq3_stg_act_q

  instance :stq4_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq4_stg_act_latch, :vd]
  port :gnd => [:stq4_stg_act_latch, :gd]
  port :clk => [:stq4_stg_act_latch, :clk]
  port :rst => [:stq4_stg_act_latch, :rst]
  port :tiup => [:stq4_stg_act_latch, :act]
  port :func_sl_force => [:stq4_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq4_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq4_stg_act_latch, :d_mode]
  port :sg_0 => [:stq4_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq4_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq4_stg_act_latch, :mpw2_b]
  port :stq4_stg_act_latch_scin => [:stq4_stg_act_latch, :scin]
  port :stq4_stg_act_d => [:stq4_stg_act_latch, :din]
  port [:stq4_stg_act_latch, :scout] => :stq4_stg_act_latch_scout
  port [:stq4_stg_act_latch, :dout] => :stq4_stg_act_q

  instance :stq5_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq5_stg_act_latch, :vd]
  port :gnd => [:stq5_stg_act_latch, :gd]
  port :clk => [:stq5_stg_act_latch, :clk]
  port :rst => [:stq5_stg_act_latch, :rst]
  port :tiup => [:stq5_stg_act_latch, :act]
  port :func_sl_force => [:stq5_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq5_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq5_stg_act_latch, :d_mode]
  port :sg_0 => [:stq5_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq5_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq5_stg_act_latch, :mpw2_b]
  port :stq5_stg_act_latch_scin => [:stq5_stg_act_latch, :scin]
  port :stq5_stg_act_d => [:stq5_stg_act_latch, :din]
  port [:stq5_stg_act_latch, :scout] => :stq5_stg_act_latch_scout
  port [:stq5_stg_act_latch, :dout] => :stq5_stg_act_q

  behavior do
    _unused_1 = cat(
      stq3_swzl_data_127_120, stq3_swzl_data_119_112, stq3_swzl_data_111_104, stq3_swzl_data_103_96,
      stq3_swzl_data_95_88, stq3_swzl_data_87_80, stq3_swzl_data_79_72, stq3_swzl_data_71_64
    )
    unused <= ((rot_sel_le[4] | rot_sel_non_le[4]) | reduce_or(_unused_1))
    stq1_stg_act <= lsq_dat_stq1_stg_act
    stq2_stg_act_d <= stq1_stg_act
    stq3_stg_act_d <= stq2_stg_act_q
    stq4_stg_act_d <= stq3_stg_act_q
    stq5_stg_act_d <= stq4_stg_act_q
    tiup <= lit(1, width: 1)
    stq1_op_size <= case_expr(lsq_dat_stq1_op_size, {
      6 => lit(16, width: 5),
      5 => lit(8, width: 5),
      4 => lit(4, width: 5),
      2 => lit(2, width: 5),
      1 => lit(1, width: 5)
    }, default: lit(0, width: 5), width: 5)
    stq2_opsize_d <= stq1_op_size
    stq3_opsize_d <= stq2_opsize_q
    stq2_rot_addr_d <= lsq_dat_stq1_addr[4..0]
    stq3_addr_d <= stq2_addr_q
    stq4_addr_d <= stq3_addr_q
    stq5_addr_d <= stq4_addr_q
    stq2_le_mode_d <= lsq_dat_stq1_le_mode
    stq2_mftgpr_val_d <= (lsq_dat_stq1_mftgpr_val & lsq_dat_stq1_val)
    stq2_upd_val_d <= (lsq_dat_stq1_store_val & lsq_dat_stq1_val)
    stq3_upd_val_d <= stq2_upd_val_q
    stq4_upd_val_d <= (stq3_upd_val_q & (~stq3_blk_req_q))
    stq5_arr_wren_d <= (stq4_dcarr_wren & (~spr_xucr0_dcdis))
    stq5_arr_way_en_d <= stq4_dcarr_way_en
    stq5_arr_way_en <= (stq5_arr_way_en_q & (~ctl_dat_stq5_way_perr_inval))
    stq2_byte_en_d <= lsq_dat_stq1_byte_en
    stq3_byte_en_d <= (stq2_byte_en_q | rel2_data_val_q.replicate(16))
    stq4_byte_en_d <= stq3_byte_en_q
    stq5_byte_en_d <= stq4_byte_en_q
    stq3_blk_req_d <= lsq_dat_stq2_blk_req
    rel2_data_val_d <= lsq_dat_rel1_data_val
    ex2_stq4_rd_addr <= mux((~stq4_upd_val_q), ctl_dat_ex2_eff_addr, stq4_addr_q)
    ex2_stq4_rd_stg_act <= ((ex2_stg_act | stq4_upd_val_q) & (~spr_xucr0_dcdis))
    rot_size <= (stq2_rot_addr_q + stq2_opsize_q).resize(5)
    rot_max_size_le <= (lit(16, width: 5) | stq2_opsize_q)
    rot_sel_le <= (rot_max_size_le - rot_size)
    rot_sel_non_le <= (lit(16, width: 5) - rot_size)
    st_rot_sel <= mux((stq2_le_mode_q == lit(1, width: 1)), rot_sel_le[3..0], rot_sel_non_le[3..0])
    lvl1_sel <= (stq2_le_mode_q & (~(stq2_mftgpr_val_q | rel2_data_val_q)))
    lvl2_sel <= (st_rot_sel[3..2] & (~(stq2_mftgpr_val_q | rel2_data_val_q)).replicate(2))
    lvl3_sel <= (st_rot_sel[1..0] & (~(stq2_mftgpr_val_q | rel2_data_val_q)).replicate(2))
    rotate_sel1 <= mux((lvl1_sel == lit(0, width: 1)), lit(2, width: 2), lit(1, width: 2))
    rotate_sel2 <= case_expr(lvl2_sel, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4)
    }, default: lit(1, width: 4), width: 4)
    rotate_sel3 <= case_expr(lvl3_sel, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4)
    }, default: lit(1, width: 4), width: 4)
    stq3_rot_sel1_d <= cat(rotate_sel1, rotate_sel1, rotate_sel1, rotate_sel1)
    stq3_rot_sel2_d <= cat(rotate_sel2, rotate_sel2)
    stq3_rot_sel3_d <= cat(rotate_sel3, rotate_sel3)
    stq3_store_rel_par_d <= lsq_dat_stq2_store_data[15..0]
    stq4_dcarr_data_d <= stq3_rot_data
    stq4_dcarr_par_d <= stq3_rot_parity
    stq4_dcarr_wrt_data <= cat(stq4_dcarr_data_q, stq4_dcarr_par_q)
    stq5_dcarr_wrt_data_d <= stq4_dcarr_wrt_data
    _bittype_mask_2 = ((lit(1, width: 16) & stq3_opsize_q[0].replicate(16)) | (lit(3, width: 16) & stq3_opsize_q[1].replicate(16)))
    _bittype_mask_3 = ((_bittype_mask_2 | (lit(15, width: 16) & stq3_opsize_q[2].replicate(16))) | (lit(255, width: 16) & stq3_opsize_q[3].replicate(16)))
    bittype_mask <= (_bittype_mask_3 | (lit(0xffff, width: 16) & stq3_opsize_q[4].replicate(16)))
    stq3_msk_data <= (stq3_rot_data & stq3_optype_mask)
    stq4_rot_data_d <= cat(
      stq3_swzl_data_63_56, stq3_swzl_data_55_48, stq3_swzl_data_47_40, stq3_swzl_data_39_32,
      stq3_swzl_data_31_24, stq3_swzl_data_23_16, stq3_swzl_data_15_8, stq3_swzl_data_7_0
    )
    dcarr_rd_addr <= ex2_stq4_rd_addr
    dat_lsq_stq4_128data <= stq4_128data
    stq4_rot_data <= stq4_rot_data_q
    rmw_scan_in <= scan_in
    _siv_4 = cat(
      stq2_opsize_reg_scout[3..0], stq3_opsize_reg_scout, stq4_rot_data_reg_scout,
      stq2_le_mode_reg_scout, stq2_mftgpr_val_reg_scout, stq2_upd_val_reg_scout,
      stq3_upd_val_reg_scout, stq4_upd_val_reg_scout, stq5_arr_wren_reg_scout, stq3_blk_req_reg_scout,
      stq2_rot_addr_reg_scout, stq2_addr_reg_scout, stq4_addr_reg_scout, rel2_data_val_reg_scout,
      stq4_dcarr_data_reg_scout, stq4_dcarr_par_reg_scout, stq2_byte_en_reg_scout,
      stq4_byte_en_reg_scout, stq2_stg_act_latch_scout, stq3_stg_act_latch_scout,
      stq4_stg_act_latch_scout, stq5_stg_act_latch_scout, stq5_arr_way_en_reg_scout,
      stq3_rot_sel1_reg_scout, stq3_rot_sel2_reg_scout, stq3_rot_sel3_reg_scout, stq3_addr_reg_scout,
      stq5_addr_reg_scout, stq5_dcarr_wrt_data_reg_scout, stq3_store_rel_data_reg_scout,
      stq3_store_rel_par_reg_scout, stq3_byte_en_reg_scout, stq5_byte_en_reg_scout
    )
    siv <= cat(_siv_4, rmw_scan_out)
    scan_out <= stq2_opsize_reg_scout[4]
    l1dcrotl_l1dcrotl_0_drotl_rot_data <= stq3_store_rel_data_q[127..112]
    l1dcrotl_l1dcrotl_1_drotl_rot_data <= stq3_store_rel_data_q[111..96]
    l1dcrotl_l1dcrotl_2_drotl_rot_data <= stq3_store_rel_data_q[95..80]
    l1dcrotl_l1dcrotl_3_drotl_rot_data <= stq3_store_rel_data_q[79..64]
    l1dcrotl_l1dcrotl_4_drotl_rot_data <= stq3_store_rel_data_q[63..48]
    l1dcrotl_l1dcrotl_5_drotl_rot_data <= stq3_store_rel_data_q[47..32]
    l1dcrotl_l1dcrotl_6_drotl_rot_data <= stq3_store_rel_data_q[31..16]
    l1dcrotl_l1dcrotl_7_drotl_rot_data <= stq3_store_rel_data_q[15..0]
    stq2_opsize_reg_scin <= cat(stq2_opsize_reg_scout[3..0], stq3_opsize_reg_scout[4])
    stq3_opsize_reg_scin <= cat(stq3_opsize_reg_scout[3..0], stq4_rot_data_reg_scout[63])
    stq4_rot_data_reg_scin <= cat(stq4_rot_data_reg_scout[62..0], stq2_le_mode_reg_scout)
    stq2_le_mode_reg_scin <= stq2_mftgpr_val_reg_scout
    stq2_mftgpr_val_reg_scin <= stq2_upd_val_reg_scout
    stq2_upd_val_reg_scin <= stq3_upd_val_reg_scout
    stq3_upd_val_reg_scin <= stq4_upd_val_reg_scout
    stq4_upd_val_reg_scin <= stq5_arr_wren_reg_scout
    stq5_arr_wren_reg_scin <= stq3_blk_req_reg_scout
    stq5_arr_way_en_reg_scin <= cat(stq5_arr_way_en_reg_scout[6..0], stq3_rot_sel1_reg_scout[7])
    stq3_blk_req_reg_scin <= stq2_rot_addr_reg_scout[4]
    stq3_rot_sel1_reg_scin <= cat(stq3_rot_sel1_reg_scout[6..0], stq3_rot_sel2_reg_scout[7])
    stq3_rot_sel2_reg_scin <= cat(stq3_rot_sel2_reg_scout[6..0], stq3_rot_sel3_reg_scout[7])
    stq3_rot_sel3_reg_scin <= cat(stq3_rot_sel3_reg_scout[6..0], stq3_addr_reg_scout[7])
    stq2_rot_addr_reg_scin <= cat(stq2_rot_addr_reg_scout[3..0], stq2_addr_reg_scout[7])
    stq2_addr_reg_scin <= cat(stq2_addr_reg_scout[6..0], stq4_addr_reg_scout[7])
    stq3_addr_reg_scin <= cat(stq3_addr_reg_scout[6..0], stq5_addr_reg_scout[7])
    stq4_addr_reg_scin <= cat(stq4_addr_reg_scout[6..0], rel2_data_val_reg_scout)
    stq5_addr_reg_scin <= cat(stq5_addr_reg_scout[6..0], stq5_dcarr_wrt_data_reg_scout[143])
    rel2_data_val_reg_scin <= stq4_dcarr_data_reg_scout[127]
    stq4_dcarr_data_reg_scin <= cat(stq4_dcarr_data_reg_scout[126..0], stq4_dcarr_par_reg_scout[15])
    stq4_dcarr_par_reg_scin <= cat(stq4_dcarr_par_reg_scout[14..0], stq2_byte_en_reg_scout[15])
    stq5_dcarr_wrt_data_reg_scin <= cat(stq5_dcarr_wrt_data_reg_scout[142..0], stq3_store_rel_data_reg_scout[127])
    stq3_store_rel_data_reg_scin <= cat(stq3_store_rel_data_reg_scout[126..0], stq3_store_rel_par_reg_scout[15])
    stq3_store_rel_par_reg_scin <= cat(stq3_store_rel_par_reg_scout[14..0], stq3_byte_en_reg_scout[15])
    stq2_byte_en_reg_scin <= cat(stq2_byte_en_reg_scout[14..0], stq4_byte_en_reg_scout[15])
    stq3_byte_en_reg_scin <= cat(stq3_byte_en_reg_scout[14..0], stq5_byte_en_reg_scout[15])
    stq4_byte_en_reg_scin <= cat(stq4_byte_en_reg_scout[14..0], stq2_stg_act_latch_scout)
    stq5_byte_en_reg_scin <= cat(stq5_byte_en_reg_scout[14..0], rmw_scan_out)
    stq2_stg_act_latch_scin <= stq3_stg_act_latch_scout
    stq3_stg_act_latch_scin <= stq4_stg_act_latch_scout
    stq4_stg_act_latch_scin <= stq5_stg_act_latch_scout
    stq5_stg_act_latch_scin <= stq5_arr_way_en_reg_scout[7]
    stq2_addr_d_2_0 <= mux((lsq_dat_rel1_data_val == lit(1, width: 1)), lsq_dat_rel1_qw, lsq_dat_stq1_addr[6..4])
    stq2_addr_d_7_3 <= lsq_dat_stq1_addr[11..7]
    stq2_addr_d <= cat(stq2_addr_d_7_3, stq2_addr_d_2_0)
    stq3_store_rel_data_d_15_0 <= cat(
      lsq_dat_stq2_store_data[136], lsq_dat_stq2_store_data[128], lsq_dat_stq2_store_data[120],
      lsq_dat_stq2_store_data[112], lsq_dat_stq2_store_data[104], lsq_dat_stq2_store_data[96],
      lsq_dat_stq2_store_data[88], lsq_dat_stq2_store_data[80], lsq_dat_stq2_store_data[72],
      lsq_dat_stq2_store_data[64], lsq_dat_stq2_store_data[56], lsq_dat_stq2_store_data[48],
      lsq_dat_stq2_store_data[40], lsq_dat_stq2_store_data[32], lsq_dat_stq2_store_data[24],
      lsq_dat_stq2_store_data[16]
    )
    stq3_store_rel_data_d_31_16 <= cat(
      lsq_dat_stq2_store_data[137], lsq_dat_stq2_store_data[129], lsq_dat_stq2_store_data[121],
      lsq_dat_stq2_store_data[113], lsq_dat_stq2_store_data[105], lsq_dat_stq2_store_data[97],
      lsq_dat_stq2_store_data[89], lsq_dat_stq2_store_data[81], lsq_dat_stq2_store_data[73],
      lsq_dat_stq2_store_data[65], lsq_dat_stq2_store_data[57], lsq_dat_stq2_store_data[49],
      lsq_dat_stq2_store_data[41], lsq_dat_stq2_store_data[33], lsq_dat_stq2_store_data[25],
      lsq_dat_stq2_store_data[17]
    )
    stq3_store_rel_data_d_47_32 <= cat(
      lsq_dat_stq2_store_data[138], lsq_dat_stq2_store_data[130], lsq_dat_stq2_store_data[122],
      lsq_dat_stq2_store_data[114], lsq_dat_stq2_store_data[106], lsq_dat_stq2_store_data[98],
      lsq_dat_stq2_store_data[90], lsq_dat_stq2_store_data[82], lsq_dat_stq2_store_data[74],
      lsq_dat_stq2_store_data[66], lsq_dat_stq2_store_data[58], lsq_dat_stq2_store_data[50],
      lsq_dat_stq2_store_data[42], lsq_dat_stq2_store_data[34], lsq_dat_stq2_store_data[26],
      lsq_dat_stq2_store_data[18]
    )
    stq3_store_rel_data_d_63_48 <= cat(
      lsq_dat_stq2_store_data[139], lsq_dat_stq2_store_data[131], lsq_dat_stq2_store_data[123],
      lsq_dat_stq2_store_data[115], lsq_dat_stq2_store_data[107], lsq_dat_stq2_store_data[99],
      lsq_dat_stq2_store_data[91], lsq_dat_stq2_store_data[83], lsq_dat_stq2_store_data[75],
      lsq_dat_stq2_store_data[67], lsq_dat_stq2_store_data[59], lsq_dat_stq2_store_data[51],
      lsq_dat_stq2_store_data[43], lsq_dat_stq2_store_data[35], lsq_dat_stq2_store_data[27],
      lsq_dat_stq2_store_data[19]
    )
    stq3_store_rel_data_d_79_64 <= cat(
      lsq_dat_stq2_store_data[140], lsq_dat_stq2_store_data[132], lsq_dat_stq2_store_data[124],
      lsq_dat_stq2_store_data[116], lsq_dat_stq2_store_data[108], lsq_dat_stq2_store_data[100],
      lsq_dat_stq2_store_data[92], lsq_dat_stq2_store_data[84], lsq_dat_stq2_store_data[76],
      lsq_dat_stq2_store_data[68], lsq_dat_stq2_store_data[60], lsq_dat_stq2_store_data[52],
      lsq_dat_stq2_store_data[44], lsq_dat_stq2_store_data[36], lsq_dat_stq2_store_data[28],
      lsq_dat_stq2_store_data[20]
    )
    stq3_store_rel_data_d_95_80 <= cat(
      lsq_dat_stq2_store_data[141], lsq_dat_stq2_store_data[133], lsq_dat_stq2_store_data[125],
      lsq_dat_stq2_store_data[117], lsq_dat_stq2_store_data[109], lsq_dat_stq2_store_data[101],
      lsq_dat_stq2_store_data[93], lsq_dat_stq2_store_data[85], lsq_dat_stq2_store_data[77],
      lsq_dat_stq2_store_data[69], lsq_dat_stq2_store_data[61], lsq_dat_stq2_store_data[53],
      lsq_dat_stq2_store_data[45], lsq_dat_stq2_store_data[37], lsq_dat_stq2_store_data[29],
      lsq_dat_stq2_store_data[21]
    )
    stq3_store_rel_data_d_111_96 <= cat(
      lsq_dat_stq2_store_data[142], lsq_dat_stq2_store_data[134], lsq_dat_stq2_store_data[126],
      lsq_dat_stq2_store_data[118], lsq_dat_stq2_store_data[110], lsq_dat_stq2_store_data[102],
      lsq_dat_stq2_store_data[94], lsq_dat_stq2_store_data[86], lsq_dat_stq2_store_data[78],
      lsq_dat_stq2_store_data[70], lsq_dat_stq2_store_data[62], lsq_dat_stq2_store_data[54],
      lsq_dat_stq2_store_data[46], lsq_dat_stq2_store_data[38], lsq_dat_stq2_store_data[30],
      lsq_dat_stq2_store_data[22]
    )
    stq3_store_rel_data_d_127_112 <= cat(
      lsq_dat_stq2_store_data[143], lsq_dat_stq2_store_data[135], lsq_dat_stq2_store_data[127],
      lsq_dat_stq2_store_data[119], lsq_dat_stq2_store_data[111], lsq_dat_stq2_store_data[103],
      lsq_dat_stq2_store_data[95], lsq_dat_stq2_store_data[87], lsq_dat_stq2_store_data[79],
      lsq_dat_stq2_store_data[71], lsq_dat_stq2_store_data[63], lsq_dat_stq2_store_data[55],
      lsq_dat_stq2_store_data[47], lsq_dat_stq2_store_data[39], lsq_dat_stq2_store_data[31],
      lsq_dat_stq2_store_data[23]
    )
    stq3_store_rel_data_d <= cat(
      stq3_store_rel_data_d_127_112, stq3_store_rel_data_d_111_96, stq3_store_rel_data_d_95_80,
      stq3_store_rel_data_d_79_64, stq3_store_rel_data_d_63_48, stq3_store_rel_data_d_47_32,
      stq3_store_rel_data_d_31_16, stq3_store_rel_data_d_15_0
    )
    stq3_optype_mask <= cat(
      bittype_mask, bittype_mask, bittype_mask, bittype_mask, bittype_mask, bittype_mask,
      bittype_mask, bittype_mask
    )
    stq3_swzl_data_7_0 <= cat(
      stq3_msk_data[112], stq3_msk_data[96], stq3_msk_data[80], stq3_msk_data[64], stq3_msk_data[48],
      stq3_msk_data[32], stq3_msk_data[16], stq3_msk_data[0]
    )
    stq3_swzl_data_15_8 <= cat(
      stq3_msk_data[113], stq3_msk_data[97], stq3_msk_data[81], stq3_msk_data[65], stq3_msk_data[49],
      stq3_msk_data[33], stq3_msk_data[17], stq3_msk_data[1]
    )
    stq3_swzl_data_23_16 <= cat(
      stq3_msk_data[114], stq3_msk_data[98], stq3_msk_data[82], stq3_msk_data[66], stq3_msk_data[50],
      stq3_msk_data[34], stq3_msk_data[18], stq3_msk_data[2]
    )
    stq3_swzl_data_31_24 <= cat(
      stq3_msk_data[115], stq3_msk_data[99], stq3_msk_data[83], stq3_msk_data[67], stq3_msk_data[51],
      stq3_msk_data[35], stq3_msk_data[19], stq3_msk_data[3]
    )
    stq3_swzl_data_39_32 <= cat(
      stq3_msk_data[116], stq3_msk_data[100], stq3_msk_data[84], stq3_msk_data[68], stq3_msk_data[52],
      stq3_msk_data[36], stq3_msk_data[20], stq3_msk_data[4]
    )
    stq3_swzl_data_47_40 <= cat(
      stq3_msk_data[117], stq3_msk_data[101], stq3_msk_data[85], stq3_msk_data[69], stq3_msk_data[53],
      stq3_msk_data[37], stq3_msk_data[21], stq3_msk_data[5]
    )
    stq3_swzl_data_55_48 <= cat(
      stq3_msk_data[118], stq3_msk_data[102], stq3_msk_data[86], stq3_msk_data[70], stq3_msk_data[54],
      stq3_msk_data[38], stq3_msk_data[22], stq3_msk_data[6]
    )
    stq3_swzl_data_63_56 <= cat(
      stq3_msk_data[119], stq3_msk_data[103], stq3_msk_data[87], stq3_msk_data[71], stq3_msk_data[55],
      stq3_msk_data[39], stq3_msk_data[23], stq3_msk_data[7]
    )
    stq3_swzl_data_71_64 <= cat(
      stq3_msk_data[120], stq3_msk_data[104], stq3_msk_data[88], stq3_msk_data[72], stq3_msk_data[56],
      stq3_msk_data[40], stq3_msk_data[24], stq3_msk_data[8]
    )
    stq3_swzl_data_79_72 <= cat(
      stq3_msk_data[121], stq3_msk_data[105], stq3_msk_data[89], stq3_msk_data[73], stq3_msk_data[57],
      stq3_msk_data[41], stq3_msk_data[25], stq3_msk_data[9]
    )
    stq3_swzl_data_87_80 <= cat(
      stq3_msk_data[122], stq3_msk_data[106], stq3_msk_data[90], stq3_msk_data[74], stq3_msk_data[58],
      stq3_msk_data[42], stq3_msk_data[26], stq3_msk_data[10]
    )
    stq3_swzl_data_95_88 <= cat(
      stq3_msk_data[123], stq3_msk_data[107], stq3_msk_data[91], stq3_msk_data[75], stq3_msk_data[59],
      stq3_msk_data[43], stq3_msk_data[27], stq3_msk_data[11]
    )
    stq3_swzl_data_103_96 <= cat(
      stq3_msk_data[124], stq3_msk_data[108], stq3_msk_data[92], stq3_msk_data[76], stq3_msk_data[60],
      stq3_msk_data[44], stq3_msk_data[28], stq3_msk_data[12]
    )
    stq3_swzl_data_111_104 <= cat(
      stq3_msk_data[125], stq3_msk_data[109], stq3_msk_data[93], stq3_msk_data[77], stq3_msk_data[61],
      stq3_msk_data[45], stq3_msk_data[29], stq3_msk_data[13]
    )
    stq3_swzl_data_119_112 <= cat(
      stq3_msk_data[126], stq3_msk_data[110], stq3_msk_data[94], stq3_msk_data[78], stq3_msk_data[62],
      stq3_msk_data[46], stq3_msk_data[30], stq3_msk_data[14]
    )
    stq3_swzl_data_127_120 <= cat(
      stq3_msk_data[127], stq3_msk_data[111], stq3_msk_data[95], stq3_msk_data[79], stq3_msk_data[63],
      stq3_msk_data[47], stq3_msk_data[31], stq3_msk_data[15]
    )
    stq3_swzl_data <= cat(
      stq3_swzl_data_127_120, stq3_swzl_data_119_112, stq3_swzl_data_111_104, stq3_swzl_data_103_96,
      stq3_swzl_data_95_88, stq3_swzl_data_87_80, stq3_swzl_data_79_72, stq3_swzl_data_71_64,
      stq3_swzl_data_63_56, stq3_swzl_data_55_48, stq3_swzl_data_47_40, stq3_swzl_data_39_32,
      stq3_swzl_data_31_24, stq3_swzl_data_23_16, stq3_swzl_data_15_8, stq3_swzl_data_7_0
    )
    stq4_128data_7_0 <= cat(
      stq4_dcarr_data_q[112], stq4_dcarr_data_q[96], stq4_dcarr_data_q[80], stq4_dcarr_data_q[64],
      stq4_dcarr_data_q[48], stq4_dcarr_data_q[32], stq4_dcarr_data_q[16], stq4_dcarr_data_q[0]
    )
    stq4_128data_15_8 <= cat(
      stq4_dcarr_data_q[113], stq4_dcarr_data_q[97], stq4_dcarr_data_q[81], stq4_dcarr_data_q[65],
      stq4_dcarr_data_q[49], stq4_dcarr_data_q[33], stq4_dcarr_data_q[17], stq4_dcarr_data_q[1]
    )
    stq4_128data_23_16 <= cat(
      stq4_dcarr_data_q[114], stq4_dcarr_data_q[98], stq4_dcarr_data_q[82], stq4_dcarr_data_q[66],
      stq4_dcarr_data_q[50], stq4_dcarr_data_q[34], stq4_dcarr_data_q[18], stq4_dcarr_data_q[2]
    )
    stq4_128data_31_24 <= cat(
      stq4_dcarr_data_q[115], stq4_dcarr_data_q[99], stq4_dcarr_data_q[83], stq4_dcarr_data_q[67],
      stq4_dcarr_data_q[51], stq4_dcarr_data_q[35], stq4_dcarr_data_q[19], stq4_dcarr_data_q[3]
    )
    stq4_128data_39_32 <= cat(
      stq4_dcarr_data_q[116], stq4_dcarr_data_q[100], stq4_dcarr_data_q[84], stq4_dcarr_data_q[68],
      stq4_dcarr_data_q[52], stq4_dcarr_data_q[36], stq4_dcarr_data_q[20], stq4_dcarr_data_q[4]
    )
    stq4_128data_47_40 <= cat(
      stq4_dcarr_data_q[117], stq4_dcarr_data_q[101], stq4_dcarr_data_q[85], stq4_dcarr_data_q[69],
      stq4_dcarr_data_q[53], stq4_dcarr_data_q[37], stq4_dcarr_data_q[21], stq4_dcarr_data_q[5]
    )
    stq4_128data_55_48 <= cat(
      stq4_dcarr_data_q[118], stq4_dcarr_data_q[102], stq4_dcarr_data_q[86], stq4_dcarr_data_q[70],
      stq4_dcarr_data_q[54], stq4_dcarr_data_q[38], stq4_dcarr_data_q[22], stq4_dcarr_data_q[6]
    )
    stq4_128data_63_56 <= cat(
      stq4_dcarr_data_q[119], stq4_dcarr_data_q[103], stq4_dcarr_data_q[87], stq4_dcarr_data_q[71],
      stq4_dcarr_data_q[55], stq4_dcarr_data_q[39], stq4_dcarr_data_q[23], stq4_dcarr_data_q[7]
    )
    stq4_128data_71_64 <= cat(
      stq4_dcarr_data_q[120], stq4_dcarr_data_q[104], stq4_dcarr_data_q[88], stq4_dcarr_data_q[72],
      stq4_dcarr_data_q[56], stq4_dcarr_data_q[40], stq4_dcarr_data_q[24], stq4_dcarr_data_q[8]
    )
    stq4_128data_79_72 <= cat(
      stq4_dcarr_data_q[121], stq4_dcarr_data_q[105], stq4_dcarr_data_q[89], stq4_dcarr_data_q[73],
      stq4_dcarr_data_q[57], stq4_dcarr_data_q[41], stq4_dcarr_data_q[25], stq4_dcarr_data_q[9]
    )
    stq4_128data_87_80 <= cat(
      stq4_dcarr_data_q[122], stq4_dcarr_data_q[106], stq4_dcarr_data_q[90], stq4_dcarr_data_q[74],
      stq4_dcarr_data_q[58], stq4_dcarr_data_q[42], stq4_dcarr_data_q[26], stq4_dcarr_data_q[10]
    )
    stq4_128data_95_88 <= cat(
      stq4_dcarr_data_q[123], stq4_dcarr_data_q[107], stq4_dcarr_data_q[91], stq4_dcarr_data_q[75],
      stq4_dcarr_data_q[59], stq4_dcarr_data_q[43], stq4_dcarr_data_q[27], stq4_dcarr_data_q[11]
    )
    stq4_128data_103_96 <= cat(
      stq4_dcarr_data_q[124], stq4_dcarr_data_q[108], stq4_dcarr_data_q[92], stq4_dcarr_data_q[76],
      stq4_dcarr_data_q[60], stq4_dcarr_data_q[44], stq4_dcarr_data_q[28], stq4_dcarr_data_q[12]
    )
    stq4_128data_111_104 <= cat(
      stq4_dcarr_data_q[125], stq4_dcarr_data_q[109], stq4_dcarr_data_q[93], stq4_dcarr_data_q[77],
      stq4_dcarr_data_q[61], stq4_dcarr_data_q[45], stq4_dcarr_data_q[29], stq4_dcarr_data_q[13]
    )
    stq4_128data_119_112 <= cat(
      stq4_dcarr_data_q[126], stq4_dcarr_data_q[110], stq4_dcarr_data_q[94], stq4_dcarr_data_q[78],
      stq4_dcarr_data_q[62], stq4_dcarr_data_q[46], stq4_dcarr_data_q[30], stq4_dcarr_data_q[14]
    )
    stq4_128data_127_120 <= cat(
      stq4_dcarr_data_q[127], stq4_dcarr_data_q[111], stq4_dcarr_data_q[95], stq4_dcarr_data_q[79],
      stq4_dcarr_data_q[63], stq4_dcarr_data_q[47], stq4_dcarr_data_q[31], stq4_dcarr_data_q[15]
    )
    stq4_128data <= cat(
      stq4_128data_127_120, stq4_128data_119_112, stq4_128data_111_104, stq4_128data_103_96,
      stq4_128data_95_88, stq4_128data_87_80, stq4_128data_79_72, stq4_128data_71_64,
      stq4_128data_63_56, stq4_128data_55_48, stq4_128data_47_40, stq4_128data_39_32,
      stq4_128data_31_24, stq4_128data_23_16, stq4_128data_15_8, stq4_128data_7_0
    )
    stq3_rot_data <= cat(
      l1dcrotl_l1dcrotl_0_drotl_data_rot, l1dcrotl_l1dcrotl_1_drotl_data_rot,
      l1dcrotl_l1dcrotl_2_drotl_data_rot, l1dcrotl_l1dcrotl_3_drotl_data_rot,
      l1dcrotl_l1dcrotl_4_drotl_data_rot, l1dcrotl_l1dcrotl_5_drotl_data_rot,
      l1dcrotl_l1dcrotl_6_drotl_data_rot, l1dcrotl_l1dcrotl_7_drotl_data_rot
    )
    sov <= cat(
      stq2_opsize_reg_scout, stq3_opsize_reg_scout, stq4_rot_data_reg_scout, stq2_le_mode_reg_scout,
      stq2_mftgpr_val_reg_scout, stq2_upd_val_reg_scout, stq3_upd_val_reg_scout,
      stq4_upd_val_reg_scout, stq5_arr_wren_reg_scout, stq3_blk_req_reg_scout,
      stq2_rot_addr_reg_scout, stq2_addr_reg_scout, stq4_addr_reg_scout, rel2_data_val_reg_scout,
      stq4_dcarr_data_reg_scout, stq4_dcarr_par_reg_scout, stq2_byte_en_reg_scout,
      stq4_byte_en_reg_scout, stq2_stg_act_latch_scout, stq3_stg_act_latch_scout,
      stq4_stg_act_latch_scout, stq5_stg_act_latch_scout, stq5_arr_way_en_reg_scout,
      stq3_rot_sel1_reg_scout, stq3_rot_sel2_reg_scout, stq3_rot_sel3_reg_scout, stq3_addr_reg_scout,
      stq5_addr_reg_scout, stq5_dcarr_wrt_data_reg_scout, stq3_store_rel_data_reg_scout,
      stq3_store_rel_par_reg_scout, stq3_byte_en_reg_scout, stq5_byte_en_reg_scout
    )
  end
end

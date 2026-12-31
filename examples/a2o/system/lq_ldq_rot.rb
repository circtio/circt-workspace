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
# //
# //  Description:  XU LSU Store Data Rotator Wrapper
# //
# //*****************************************************************************

# dev/verilog/work/lq_ldq_rot.v:38 (fixed configuration)
class LqLdqRot < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_ldq_rot"
  end

  input :ldq_rel1_stg_act
  input :ldq_rel1_rot_sel1, width: 8
  input :ldq_rel1_rot_sel2, width: 8
  input :ldq_rel1_rot_sel3, width: 8
  input :ldq_rel1_data, width: 128
  input :ldq_rel1_opsize, width: 3
  input :ldq_rel1_byte_swap
  input :ldq_rel1_algebraic
  input :ldq_rel1_algebraic_sel, width: 4
  input :ldq_rel1_gpr_val
  input :ldq_rel1_dvc1_en
  input :ldq_rel1_dvc2_en
  input :ldq_rel2_thrd_id
  input :ctl_lsq_spr_dvc1_dbg, width: 64
  input :ctl_lsq_spr_dvc2_dbg, width: 64
  input :ctl_lsq_spr_dbcr2_dvc1be, width: 8
  input :ctl_lsq_spr_dbcr2_dvc1m, width: 2
  input :ctl_lsq_spr_dbcr2_dvc2be, width: 8
  input :ctl_lsq_spr_dbcr2_dvc2m, width: 2
  output :ldq_rel2_rot_data, width: 128
  output :ldq_rel2_dvc, width: 2
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :rel1_data_swzl, width: 128
  wire :rel1_rot_data, width: 128
  wire :be_byte_bit0, width: 16
  wire :le_byte_bit0, width: 16
  wire :rel1_alg_byte, width: 16
  wire :rel1_alg_bit
  wire :rel1_1hot_opsize, width: 5
  wire :rel1_byte_mask, width: 8
  wire :rel2_byte_mask_d, width: 8
  wire :rel2_byte_mask_q, width: 8
  wire :rel1_bittype_mask, width: 16
  wire :rel1_optype_mask, width: 128
  wire :rel1_msk_data, width: 128
  wire :lh_algebraic
  wire :lw_algebraic
  wire :lh_algebraic_msk, width: 48
  wire :lw_algebraic_msk, width: 48
  wire :rel1_algebraic_msk, width: 48
  wire :rel1_algebraic_msk_data, width: 128
  wire :rel1_swzl_data, width: 128
  wire :rel2_rot_data_d, width: 128
  wire :rel2_rot_data_q, width: 128
  wire :rel2_dvc1_val_d
  wire :rel2_dvc1_val_q
  wire :rel2_dvc2_val_d
  wire :rel2_dvc2_val_q
  wire :rel2_dvc1_cmp, width: 8
  wire :rel2_dvc2_cmp, width: 8
  wire :rel2_dvc1r_cmpr
  wire :rel2_dvc2r_cmpr
  wire :spr_dbcr2_dvc1m, width: 2
  wire :spr_dbcr2_dvc2m, width: 2
  wire :spr_dbcr2_dvc1be, width: 8
  wire :spr_dbcr2_dvc2be, width: 8
  wire :ctl_lsq_spr_dbcr2_dvc1be_int, width: 8
  wire :ctl_lsq_spr_dbcr2_dvc1m_int, width: 2
  wire :ctl_lsq_spr_dbcr2_dvc2be_int, width: 8
  wire :ctl_lsq_spr_dbcr2_dvc2m_int, width: 2
  wire :tiup
  wire :siv, width: 138
  wire :sov, width: 138
  wire :rrotl_rrotl_0_drotl_rot_data, width: 16
  wire :rrotl_rrotl_0_drotl_data_rot, width: 16
  wire :rrotl_rrotl_1_drotl_rot_data, width: 16
  wire :rrotl_rrotl_1_drotl_data_rot, width: 16
  wire :rrotl_rrotl_2_drotl_rot_data, width: 16
  wire :rrotl_rrotl_2_drotl_data_rot, width: 16
  wire :rrotl_rrotl_3_drotl_rot_data, width: 16
  wire :rrotl_rrotl_3_drotl_data_rot, width: 16
  wire :rrotl_rrotl_4_drotl_rot_data, width: 16
  wire :rrotl_rrotl_4_drotl_data_rot, width: 16
  wire :rrotl_rrotl_5_drotl_rot_data, width: 16
  wire :rrotl_rrotl_5_drotl_data_rot, width: 16
  wire :rrotl_rrotl_6_drotl_rot_data, width: 16
  wire :rrotl_rrotl_6_drotl_data_rot, width: 16
  wire :rrotl_rrotl_7_drotl_rot_data, width: 16
  wire :rrotl_rrotl_7_drotl_data_rot, width: 16
  wire :dvc1Rel_en00
  wire :dvc2Rel_en00
  wire :rel2_byte_mask_reg_scin, width: 8
  wire :rel2_byte_mask_reg_scout, width: 8
  wire :rel2_rot_data_reg_scin, width: 128
  wire :rel2_rot_data_reg_scout, width: 128
  wire :rel2_dvc1_val_reg_scin
  wire :rel2_dvc1_val_reg_scout
  wire :rel2_dvc2_val_reg_scin
  wire :rel2_dvc2_val_reg_scout
  wire :rel1_data_swzl_15_0, width: 16
  wire :rel1_data_swzl_31_16, width: 16
  wire :rel1_data_swzl_47_32, width: 16
  wire :rel1_data_swzl_63_48, width: 16
  wire :rel1_data_swzl_79_64, width: 16
  wire :rel1_data_swzl_95_80, width: 16
  wire :rel1_data_swzl_111_96, width: 16
  wire :rel1_data_swzl_127_112, width: 16
  wire :rel1_swzl_data_7_0, width: 8
  wire :rel1_swzl_data_15_8, width: 8
  wire :rel1_swzl_data_23_16, width: 8
  wire :rel1_swzl_data_31_24, width: 8
  wire :rel1_swzl_data_39_32, width: 8
  wire :rel1_swzl_data_47_40, width: 8
  wire :rel1_swzl_data_55_48, width: 8
  wire :rel1_swzl_data_63_56, width: 8
  wire :rel1_swzl_data_71_64, width: 8
  wire :rel1_swzl_data_79_72, width: 8
  wire :rel1_swzl_data_87_80, width: 8
  wire :rel1_swzl_data_95_88, width: 8
  wire :rel1_swzl_data_103_96, width: 8
  wire :rel1_swzl_data_111_104, width: 8
  wire :rel1_swzl_data_119_112, width: 8
  wire :rel1_swzl_data_127_120, width: 8
  wire :rel2_dvc1_cmp_0_0
  wire :rel2_dvc1_cmp_1_1
  wire :rel2_dvc1_cmp_2_2
  wire :rel2_dvc1_cmp_3_3
  wire :rel2_dvc1_cmp_4_4
  wire :rel2_dvc1_cmp_5_5
  wire :rel2_dvc1_cmp_6_6
  wire :rel2_dvc1_cmp_7_7
  wire :rel2_dvc2_cmp_0_0
  wire :rel2_dvc2_cmp_1_1
  wire :rel2_dvc2_cmp_2_2
  wire :rel2_dvc2_cmp_3_3
  wire :rel2_dvc2_cmp_4_4
  wire :rel2_dvc2_cmp_5_5
  wire :rel2_dvc2_cmp_6_6
  wire :rel2_dvc2_cmp_7_7

  instance :rrotl_rrotl_0_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_0_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_0_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_0_drotl, :rot_sel3]
  port :rrotl_rrotl_0_drotl_rot_data => [:rrotl_rrotl_0_drotl, :rot_data]
  port [:rrotl_rrotl_0_drotl, :data_rot] => :rrotl_rrotl_0_drotl_data_rot
  port :vdd => [:rrotl_rrotl_0_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_0_drotl, :gnd]

  instance :rrotl_rrotl_1_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_1_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_1_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_1_drotl, :rot_sel3]
  port :rrotl_rrotl_1_drotl_rot_data => [:rrotl_rrotl_1_drotl, :rot_data]
  port [:rrotl_rrotl_1_drotl, :data_rot] => :rrotl_rrotl_1_drotl_data_rot
  port :vdd => [:rrotl_rrotl_1_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_1_drotl, :gnd]

  instance :rrotl_rrotl_2_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_2_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_2_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_2_drotl, :rot_sel3]
  port :rrotl_rrotl_2_drotl_rot_data => [:rrotl_rrotl_2_drotl, :rot_data]
  port [:rrotl_rrotl_2_drotl, :data_rot] => :rrotl_rrotl_2_drotl_data_rot
  port :vdd => [:rrotl_rrotl_2_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_2_drotl, :gnd]

  instance :rrotl_rrotl_3_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_3_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_3_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_3_drotl, :rot_sel3]
  port :rrotl_rrotl_3_drotl_rot_data => [:rrotl_rrotl_3_drotl, :rot_data]
  port [:rrotl_rrotl_3_drotl, :data_rot] => :rrotl_rrotl_3_drotl_data_rot
  port :vdd => [:rrotl_rrotl_3_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_3_drotl, :gnd]

  instance :rrotl_rrotl_4_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_4_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_4_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_4_drotl, :rot_sel3]
  port :rrotl_rrotl_4_drotl_rot_data => [:rrotl_rrotl_4_drotl, :rot_data]
  port [:rrotl_rrotl_4_drotl, :data_rot] => :rrotl_rrotl_4_drotl_data_rot
  port :vdd => [:rrotl_rrotl_4_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_4_drotl, :gnd]

  instance :rrotl_rrotl_5_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_5_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_5_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_5_drotl, :rot_sel3]
  port :rrotl_rrotl_5_drotl_rot_data => [:rrotl_rrotl_5_drotl, :rot_data]
  port [:rrotl_rrotl_5_drotl, :data_rot] => :rrotl_rrotl_5_drotl_data_rot
  port :vdd => [:rrotl_rrotl_5_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_5_drotl, :gnd]

  instance :rrotl_rrotl_6_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_6_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_6_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_6_drotl, :rot_sel3]
  port :rrotl_rrotl_6_drotl_rot_data => [:rrotl_rrotl_6_drotl, :rot_data]
  port [:rrotl_rrotl_6_drotl, :data_rot] => :rrotl_rrotl_6_drotl_data_rot
  port :vdd => [:rrotl_rrotl_6_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_6_drotl, :gnd]

  instance :rrotl_rrotl_7_drotl, TriRot16Lu
  port :ldq_rel1_rot_sel1 => [:rrotl_rrotl_7_drotl, :rot_sel1]
  port :ldq_rel1_rot_sel2 => [:rrotl_rrotl_7_drotl, :rot_sel2]
  port :ldq_rel1_rot_sel3 => [:rrotl_rrotl_7_drotl, :rot_sel3]
  port :rrotl_rrotl_7_drotl_rot_data => [:rrotl_rrotl_7_drotl, :rot_data]
  port [:rrotl_rrotl_7_drotl, :data_rot] => :rrotl_rrotl_7_drotl_data_rot
  port :vdd => [:rrotl_rrotl_7_drotl, :vdd]
  port :gnd => [:rrotl_rrotl_7_drotl, :gnd]

  instance :dvc1Rel, LqSprDvccmp
  port :rel2_dvc1_val_q => [:dvc1Rel, :en]
  port :dvc1Rel_en00 => [:dvc1Rel, :en00]
  port :rel2_dvc1_cmp => [:dvc1Rel, :cmp]
  port :spr_dbcr2_dvc1m => [:dvc1Rel, :dvcm]
  port :spr_dbcr2_dvc1be => [:dvc1Rel, :dvcbe]
  port [:dvc1Rel, :dvc_cmpr] => :rel2_dvc1r_cmpr

  instance :dvc2Rel, LqSprDvccmp
  port :rel2_dvc2_val_q => [:dvc2Rel, :en]
  port :dvc2Rel_en00 => [:dvc2Rel, :en00]
  port :rel2_dvc2_cmp => [:dvc2Rel, :cmp]
  port :spr_dbcr2_dvc2m => [:dvc2Rel, :dvcm]
  port :spr_dbcr2_dvc2be => [:dvc2Rel, :dvcbe]
  port [:dvc2Rel, :dvc_cmpr] => :rel2_dvc2r_cmpr

  instance :rel2_byte_mask_reg, TriRlmregP16
  port :vdd => [:rel2_byte_mask_reg, :vd]
  port :gnd => [:rel2_byte_mask_reg, :gd]
  port :clk => [:rel2_byte_mask_reg, :clk]
  port :rst => [:rel2_byte_mask_reg, :rst]
  port :ldq_rel1_stg_act => [:rel2_byte_mask_reg, :act]
  port :func_sl_force => [:rel2_byte_mask_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_byte_mask_reg, :thold_b]
  port :d_mode_dc => [:rel2_byte_mask_reg, :d_mode]
  port :sg_0 => [:rel2_byte_mask_reg, :sg]
  port :delay_lclkr_dc => [:rel2_byte_mask_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_byte_mask_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_byte_mask_reg, :mpw2_b]
  port :rel2_byte_mask_reg_scin => [:rel2_byte_mask_reg, :scin]
  port :rel2_byte_mask_d => [:rel2_byte_mask_reg, :din]
  port [:rel2_byte_mask_reg, :scout] => :rel2_byte_mask_reg_scout
  port [:rel2_byte_mask_reg, :dout] => :rel2_byte_mask_q

  instance :rel2_rot_data_reg, TriRlmregP49
  port :vdd => [:rel2_rot_data_reg, :vd]
  port :gnd => [:rel2_rot_data_reg, :gd]
  port :clk => [:rel2_rot_data_reg, :clk]
  port :rst => [:rel2_rot_data_reg, :rst]
  port :ldq_rel1_stg_act => [:rel2_rot_data_reg, :act]
  port :func_sl_force => [:rel2_rot_data_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_rot_data_reg, :thold_b]
  port :d_mode_dc => [:rel2_rot_data_reg, :d_mode]
  port :sg_0 => [:rel2_rot_data_reg, :sg]
  port :delay_lclkr_dc => [:rel2_rot_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_rot_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_rot_data_reg, :mpw2_b]
  port :rel2_rot_data_reg_scin => [:rel2_rot_data_reg, :scin]
  port :rel2_rot_data_d => [:rel2_rot_data_reg, :din]
  port [:rel2_rot_data_reg, :scout] => :rel2_rot_data_reg_scout
  port [:rel2_rot_data_reg, :dout] => :rel2_rot_data_q

  instance :rel2_dvc1_val_reg, TriRlmlatchP
  port :vdd => [:rel2_dvc1_val_reg, :vd]
  port :gnd => [:rel2_dvc1_val_reg, :gd]
  port :clk => [:rel2_dvc1_val_reg, :clk]
  port :rst => [:rel2_dvc1_val_reg, :rst]
  port :tiup => [:rel2_dvc1_val_reg, :act]
  port :func_sl_force => [:rel2_dvc1_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_dvc1_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_dvc1_val_reg, :d_mode]
  port :sg_0 => [:rel2_dvc1_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_dvc1_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_dvc1_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_dvc1_val_reg, :mpw2_b]
  port :rel2_dvc1_val_reg_scin => [:rel2_dvc1_val_reg, :scin]
  port :rel2_dvc1_val_d => [:rel2_dvc1_val_reg, :din]
  port [:rel2_dvc1_val_reg, :scout] => :rel2_dvc1_val_reg_scout
  port [:rel2_dvc1_val_reg, :dout] => :rel2_dvc1_val_q

  instance :rel2_dvc2_val_reg, TriRlmlatchP
  port :vdd => [:rel2_dvc2_val_reg, :vd]
  port :gnd => [:rel2_dvc2_val_reg, :gd]
  port :clk => [:rel2_dvc2_val_reg, :clk]
  port :rst => [:rel2_dvc2_val_reg, :rst]
  port :tiup => [:rel2_dvc2_val_reg, :act]
  port :func_sl_force => [:rel2_dvc2_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_dvc2_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_dvc2_val_reg, :d_mode]
  port :sg_0 => [:rel2_dvc2_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_dvc2_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_dvc2_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_dvc2_val_reg, :mpw2_b]
  port :rel2_dvc2_val_reg_scin => [:rel2_dvc2_val_reg, :scin]
  port :rel2_dvc2_val_d => [:rel2_dvc2_val_reg, :din]
  port [:rel2_dvc2_val_reg, :scout] => :rel2_dvc2_val_reg_scout
  port [:rel2_dvc2_val_reg, :dout] => :rel2_dvc2_val_q

  behavior do
    tiup <= lit(1, width: 1)
    ctl_lsq_spr_dbcr2_dvc1be_int <= ctl_lsq_spr_dbcr2_dvc1be
    ctl_lsq_spr_dbcr2_dvc1m_int <= ctl_lsq_spr_dbcr2_dvc1m
    ctl_lsq_spr_dbcr2_dvc2be_int <= ctl_lsq_spr_dbcr2_dvc2be
    ctl_lsq_spr_dbcr2_dvc2m_int <= ctl_lsq_spr_dbcr2_dvc2m
    be_byte_bit0 <= cat(
      ldq_rel1_data[127], ldq_rel1_data[119], ldq_rel1_data[111], ldq_rel1_data[103],
      ldq_rel1_data[95], ldq_rel1_data[87], ldq_rel1_data[79], ldq_rel1_data[71], ldq_rel1_data[63],
      ldq_rel1_data[55], ldq_rel1_data[47], ldq_rel1_data[39], ldq_rel1_data[31], ldq_rel1_data[23],
      ldq_rel1_data[15], ldq_rel1_data[7]
    )
    le_byte_bit0 <= cat(
      ldq_rel1_data[7], ldq_rel1_data[15], ldq_rel1_data[23], ldq_rel1_data[31], ldq_rel1_data[39],
      ldq_rel1_data[47], ldq_rel1_data[55], ldq_rel1_data[63], ldq_rel1_data[71], ldq_rel1_data[79],
      ldq_rel1_data[87], ldq_rel1_data[95], ldq_rel1_data[103], ldq_rel1_data[111],
      ldq_rel1_data[119], ldq_rel1_data[127]
    )
    rel1_alg_byte <= mux(ldq_rel1_byte_swap, le_byte_bit0, be_byte_bit0)
    rel1_alg_bit <= case_expr(ldq_rel1_algebraic_sel, {
      0 => rel1_alg_byte[15],
      1 => rel1_alg_byte[14],
      2 => rel1_alg_byte[13],
      3 => rel1_alg_byte[12],
      4 => rel1_alg_byte[11],
      5 => rel1_alg_byte[10],
      6 => rel1_alg_byte[9],
      7 => rel1_alg_byte[8],
      8 => rel1_alg_byte[7],
      9 => rel1_alg_byte[6],
      10 => rel1_alg_byte[5],
      11 => rel1_alg_byte[4],
      12 => rel1_alg_byte[3],
      13 => rel1_alg_byte[2],
      14 => rel1_alg_byte[1]
    }, default: rel1_alg_byte[0], width: 1)
    rel1_1hot_opsize <= case_expr(ldq_rel1_opsize, {
      6 => lit(16, width: 5),
      5 => lit(8, width: 5),
      4 => lit(4, width: 5),
      2 => lit(2, width: 5),
      1 => lit(1, width: 5)
    }, default: lit(0, width: 5), width: 5)
    _rel1_byte_mask_1 = ((lit(1, width: 8) & rel1_1hot_opsize[0].replicate(8)) | (lit(3, width: 8) & rel1_1hot_opsize[1].replicate(8)))
    rel1_byte_mask <= ((_rel1_byte_mask_1 | (lit(15, width: 8) & rel1_1hot_opsize[2].replicate(8))) | (lit(255, width: 8) & rel1_1hot_opsize[3].replicate(8)))
    rel2_byte_mask_d <= rel1_byte_mask
    _rel1_bittype_mask_2 = ((lit(1, width: 16) & rel1_1hot_opsize[0].replicate(16)) | (lit(3, width: 16) & rel1_1hot_opsize[1].replicate(16)))
    _rel1_bittype_mask_3 = ((_rel1_bittype_mask_2 | (lit(15, width: 16) & rel1_1hot_opsize[2].replicate(16))) | (lit(255, width: 16) & rel1_1hot_opsize[3].replicate(16)))
    rel1_bittype_mask <= (_rel1_bittype_mask_3 | (lit(0xffff, width: 16) & rel1_1hot_opsize[4].replicate(16)))
    rel1_msk_data <= (rel1_rot_data & rel1_optype_mask)
    lh_algebraic <= (rel1_1hot_opsize[1] & ldq_rel1_algebraic)
    lw_algebraic <= (rel1_1hot_opsize[2] & ldq_rel1_algebraic)
    lh_algebraic_msk <= rel1_alg_bit.replicate(48)
    lw_algebraic_msk <= cat(rel1_alg_bit.replicate(32), lit(0, width: 16))
    rel1_algebraic_msk <= ((lh_algebraic_msk & lh_algebraic.replicate(48)) | (lw_algebraic_msk & lw_algebraic.replicate(48)))
    _rel1_algebraic_msk_data_4 = cat(
      rel1_swzl_data_127_120, rel1_swzl_data_119_112, rel1_swzl_data_111_104, rel1_swzl_data_103_96,
      rel1_swzl_data_95_88, rel1_swzl_data_87_80, rel1_swzl_data_79_72, rel1_swzl_data_71_64
    )
    _rel1_algebraic_msk_data_5 = cat(
      rel1_swzl_data_63_56, rel1_swzl_data_55_48, rel1_swzl_data_47_40, rel1_swzl_data_39_32,
      rel1_swzl_data_31_24, rel1_swzl_data_23_16
    )
    rel1_algebraic_msk_data <= cat(
      _rel1_algebraic_msk_data_4, (_rel1_algebraic_msk_data_5 | rel1_algebraic_msk),
      cat(rel1_swzl_data_15_8, rel1_swzl_data_7_0)
    )
    rel2_rot_data_d <= rel1_algebraic_msk_data
    rel2_dvc1_val_d <= (ldq_rel1_gpr_val & ldq_rel1_dvc1_en)
    rel2_dvc2_val_d <= (ldq_rel1_gpr_val & ldq_rel1_dvc2_en)
    spr_dbcr2_dvc1m <= ((ctl_lsq_spr_dbcr2_dvc1m_int & ldq_rel2_thrd_id.replicate(2)) | lit(0, width: 2))
    spr_dbcr2_dvc2m <= ((ctl_lsq_spr_dbcr2_dvc2m_int & ldq_rel2_thrd_id.replicate(2)) | lit(0, width: 2))
    spr_dbcr2_dvc1be <= ((ctl_lsq_spr_dbcr2_dvc1be_int & ldq_rel2_thrd_id.replicate(8)) | lit(0, width: 8))
    spr_dbcr2_dvc2be <= ((ctl_lsq_spr_dbcr2_dvc2be_int & ldq_rel2_thrd_id.replicate(8)) | lit(0, width: 8))
    ldq_rel2_rot_data <= rel2_rot_data_q
    ldq_rel2_dvc <= cat(rel2_dvc1r_cmpr, rel2_dvc2r_cmpr)
    _siv_6 = cat(
      rel2_byte_mask_reg_scout[6..0], rel2_rot_data_reg_scout, rel2_dvc1_val_reg_scout,
      rel2_dvc2_val_reg_scout
    )
    siv <= cat(_siv_6, scan_in)
    scan_out <= rel2_byte_mask_reg_scout[7]
    rrotl_rrotl_0_drotl_rot_data <= rel1_data_swzl_127_112
    rrotl_rrotl_1_drotl_rot_data <= rel1_data_swzl_111_96
    rrotl_rrotl_2_drotl_rot_data <= rel1_data_swzl_95_80
    rrotl_rrotl_3_drotl_rot_data <= rel1_data_swzl_79_64
    rrotl_rrotl_4_drotl_rot_data <= rel1_data_swzl_63_48
    rrotl_rrotl_5_drotl_rot_data <= rel1_data_swzl_47_32
    rrotl_rrotl_6_drotl_rot_data <= rel1_data_swzl_31_16
    rrotl_rrotl_7_drotl_rot_data <= rel1_data_swzl_15_0
    dvc1Rel_en00 <= lit(0, width: 1)
    dvc2Rel_en00 <= lit(0, width: 1)
    rel2_byte_mask_reg_scin <= cat(rel2_byte_mask_reg_scout[6..0], rel2_rot_data_reg_scout[127])
    rel2_rot_data_reg_scin <= cat(rel2_rot_data_reg_scout[126..0], rel2_dvc1_val_reg_scout)
    rel2_dvc1_val_reg_scin <= rel2_dvc2_val_reg_scout
    rel2_dvc2_val_reg_scin <= scan_in
    rel1_data_swzl_15_0 <= cat(
      ldq_rel1_data[120], ldq_rel1_data[112], ldq_rel1_data[104], ldq_rel1_data[96],
      ldq_rel1_data[88], ldq_rel1_data[80], ldq_rel1_data[72], ldq_rel1_data[64], ldq_rel1_data[56],
      ldq_rel1_data[48], ldq_rel1_data[40], ldq_rel1_data[32], ldq_rel1_data[24], ldq_rel1_data[16],
      ldq_rel1_data[8], ldq_rel1_data[0]
    )
    rel1_data_swzl_31_16 <= cat(
      ldq_rel1_data[121], ldq_rel1_data[113], ldq_rel1_data[105], ldq_rel1_data[97],
      ldq_rel1_data[89], ldq_rel1_data[81], ldq_rel1_data[73], ldq_rel1_data[65], ldq_rel1_data[57],
      ldq_rel1_data[49], ldq_rel1_data[41], ldq_rel1_data[33], ldq_rel1_data[25], ldq_rel1_data[17],
      ldq_rel1_data[9], ldq_rel1_data[1]
    )
    rel1_data_swzl_47_32 <= cat(
      ldq_rel1_data[122], ldq_rel1_data[114], ldq_rel1_data[106], ldq_rel1_data[98],
      ldq_rel1_data[90], ldq_rel1_data[82], ldq_rel1_data[74], ldq_rel1_data[66], ldq_rel1_data[58],
      ldq_rel1_data[50], ldq_rel1_data[42], ldq_rel1_data[34], ldq_rel1_data[26], ldq_rel1_data[18],
      ldq_rel1_data[10], ldq_rel1_data[2]
    )
    rel1_data_swzl_63_48 <= cat(
      ldq_rel1_data[123], ldq_rel1_data[115], ldq_rel1_data[107], ldq_rel1_data[99],
      ldq_rel1_data[91], ldq_rel1_data[83], ldq_rel1_data[75], ldq_rel1_data[67], ldq_rel1_data[59],
      ldq_rel1_data[51], ldq_rel1_data[43], ldq_rel1_data[35], ldq_rel1_data[27], ldq_rel1_data[19],
      ldq_rel1_data[11], ldq_rel1_data[3]
    )
    rel1_data_swzl_79_64 <= cat(
      ldq_rel1_data[124], ldq_rel1_data[116], ldq_rel1_data[108], ldq_rel1_data[100],
      ldq_rel1_data[92], ldq_rel1_data[84], ldq_rel1_data[76], ldq_rel1_data[68], ldq_rel1_data[60],
      ldq_rel1_data[52], ldq_rel1_data[44], ldq_rel1_data[36], ldq_rel1_data[28], ldq_rel1_data[20],
      ldq_rel1_data[12], ldq_rel1_data[4]
    )
    rel1_data_swzl_95_80 <= cat(
      ldq_rel1_data[125], ldq_rel1_data[117], ldq_rel1_data[109], ldq_rel1_data[101],
      ldq_rel1_data[93], ldq_rel1_data[85], ldq_rel1_data[77], ldq_rel1_data[69], ldq_rel1_data[61],
      ldq_rel1_data[53], ldq_rel1_data[45], ldq_rel1_data[37], ldq_rel1_data[29], ldq_rel1_data[21],
      ldq_rel1_data[13], ldq_rel1_data[5]
    )
    rel1_data_swzl_111_96 <= cat(
      ldq_rel1_data[126], ldq_rel1_data[118], ldq_rel1_data[110], ldq_rel1_data[102],
      ldq_rel1_data[94], ldq_rel1_data[86], ldq_rel1_data[78], ldq_rel1_data[70], ldq_rel1_data[62],
      ldq_rel1_data[54], ldq_rel1_data[46], ldq_rel1_data[38], ldq_rel1_data[30], ldq_rel1_data[22],
      ldq_rel1_data[14], ldq_rel1_data[6]
    )
    rel1_data_swzl_127_112 <= cat(
      ldq_rel1_data[127], ldq_rel1_data[119], ldq_rel1_data[111], ldq_rel1_data[103],
      ldq_rel1_data[95], ldq_rel1_data[87], ldq_rel1_data[79], ldq_rel1_data[71], ldq_rel1_data[63],
      ldq_rel1_data[55], ldq_rel1_data[47], ldq_rel1_data[39], ldq_rel1_data[31], ldq_rel1_data[23],
      ldq_rel1_data[15], ldq_rel1_data[7]
    )
    rel1_data_swzl <= cat(
      rel1_data_swzl_127_112, rel1_data_swzl_111_96, rel1_data_swzl_95_80, rel1_data_swzl_79_64,
      rel1_data_swzl_63_48, rel1_data_swzl_47_32, rel1_data_swzl_31_16, rel1_data_swzl_15_0
    )
    rel1_optype_mask <= cat(
      rel1_bittype_mask, rel1_bittype_mask, rel1_bittype_mask, rel1_bittype_mask, rel1_bittype_mask,
      rel1_bittype_mask, rel1_bittype_mask, rel1_bittype_mask
    )
    rel1_swzl_data_7_0 <= cat(
      rel1_msk_data[112], rel1_msk_data[96], rel1_msk_data[80], rel1_msk_data[64], rel1_msk_data[48],
      rel1_msk_data[32], rel1_msk_data[16], rel1_msk_data[0]
    )
    rel1_swzl_data_15_8 <= cat(
      rel1_msk_data[113], rel1_msk_data[97], rel1_msk_data[81], rel1_msk_data[65], rel1_msk_data[49],
      rel1_msk_data[33], rel1_msk_data[17], rel1_msk_data[1]
    )
    rel1_swzl_data_23_16 <= cat(
      rel1_msk_data[114], rel1_msk_data[98], rel1_msk_data[82], rel1_msk_data[66], rel1_msk_data[50],
      rel1_msk_data[34], rel1_msk_data[18], rel1_msk_data[2]
    )
    rel1_swzl_data_31_24 <= cat(
      rel1_msk_data[115], rel1_msk_data[99], rel1_msk_data[83], rel1_msk_data[67], rel1_msk_data[51],
      rel1_msk_data[35], rel1_msk_data[19], rel1_msk_data[3]
    )
    rel1_swzl_data_39_32 <= cat(
      rel1_msk_data[116], rel1_msk_data[100], rel1_msk_data[84], rel1_msk_data[68], rel1_msk_data[52],
      rel1_msk_data[36], rel1_msk_data[20], rel1_msk_data[4]
    )
    rel1_swzl_data_47_40 <= cat(
      rel1_msk_data[117], rel1_msk_data[101], rel1_msk_data[85], rel1_msk_data[69], rel1_msk_data[53],
      rel1_msk_data[37], rel1_msk_data[21], rel1_msk_data[5]
    )
    rel1_swzl_data_55_48 <= cat(
      rel1_msk_data[118], rel1_msk_data[102], rel1_msk_data[86], rel1_msk_data[70], rel1_msk_data[54],
      rel1_msk_data[38], rel1_msk_data[22], rel1_msk_data[6]
    )
    rel1_swzl_data_63_56 <= cat(
      rel1_msk_data[119], rel1_msk_data[103], rel1_msk_data[87], rel1_msk_data[71], rel1_msk_data[55],
      rel1_msk_data[39], rel1_msk_data[23], rel1_msk_data[7]
    )
    rel1_swzl_data_71_64 <= cat(
      rel1_msk_data[120], rel1_msk_data[104], rel1_msk_data[88], rel1_msk_data[72], rel1_msk_data[56],
      rel1_msk_data[40], rel1_msk_data[24], rel1_msk_data[8]
    )
    rel1_swzl_data_79_72 <= cat(
      rel1_msk_data[121], rel1_msk_data[105], rel1_msk_data[89], rel1_msk_data[73], rel1_msk_data[57],
      rel1_msk_data[41], rel1_msk_data[25], rel1_msk_data[9]
    )
    rel1_swzl_data_87_80 <= cat(
      rel1_msk_data[122], rel1_msk_data[106], rel1_msk_data[90], rel1_msk_data[74], rel1_msk_data[58],
      rel1_msk_data[42], rel1_msk_data[26], rel1_msk_data[10]
    )
    rel1_swzl_data_95_88 <= cat(
      rel1_msk_data[123], rel1_msk_data[107], rel1_msk_data[91], rel1_msk_data[75], rel1_msk_data[59],
      rel1_msk_data[43], rel1_msk_data[27], rel1_msk_data[11]
    )
    rel1_swzl_data_103_96 <= cat(
      rel1_msk_data[124], rel1_msk_data[108], rel1_msk_data[92], rel1_msk_data[76], rel1_msk_data[60],
      rel1_msk_data[44], rel1_msk_data[28], rel1_msk_data[12]
    )
    rel1_swzl_data_111_104 <= cat(
      rel1_msk_data[125], rel1_msk_data[109], rel1_msk_data[93], rel1_msk_data[77], rel1_msk_data[61],
      rel1_msk_data[45], rel1_msk_data[29], rel1_msk_data[13]
    )
    rel1_swzl_data_119_112 <= cat(
      rel1_msk_data[126], rel1_msk_data[110], rel1_msk_data[94], rel1_msk_data[78], rel1_msk_data[62],
      rel1_msk_data[46], rel1_msk_data[30], rel1_msk_data[14]
    )
    rel1_swzl_data_127_120 <= cat(
      rel1_msk_data[127], rel1_msk_data[111], rel1_msk_data[95], rel1_msk_data[79], rel1_msk_data[63],
      rel1_msk_data[47], rel1_msk_data[31], rel1_msk_data[15]
    )
    rel1_swzl_data <= cat(
      rel1_swzl_data_127_120, rel1_swzl_data_119_112, rel1_swzl_data_111_104, rel1_swzl_data_103_96,
      rel1_swzl_data_95_88, rel1_swzl_data_87_80, rel1_swzl_data_79_72, rel1_swzl_data_71_64,
      rel1_swzl_data_63_56, rel1_swzl_data_55_48, rel1_swzl_data_47_40, rel1_swzl_data_39_32,
      rel1_swzl_data_31_24, rel1_swzl_data_23_16, rel1_swzl_data_15_8, rel1_swzl_data_7_0
    )
    rel2_dvc1_cmp_0_0 <= ((rel2_rot_data_q[7..0] == ctl_lsq_spr_dvc1_dbg[7..0]) & rel2_byte_mask_q[0])
    rel2_dvc1_cmp_1_1 <= ((rel2_rot_data_q[15..8] == ctl_lsq_spr_dvc1_dbg[15..8]) & rel2_byte_mask_q[1])
    rel2_dvc1_cmp_2_2 <= ((rel2_rot_data_q[23..16] == ctl_lsq_spr_dvc1_dbg[23..16]) & rel2_byte_mask_q[2])
    rel2_dvc1_cmp_3_3 <= ((rel2_rot_data_q[31..24] == ctl_lsq_spr_dvc1_dbg[31..24]) & rel2_byte_mask_q[3])
    rel2_dvc1_cmp_4_4 <= ((rel2_rot_data_q[39..32] == ctl_lsq_spr_dvc1_dbg[39..32]) & rel2_byte_mask_q[4])
    rel2_dvc1_cmp_5_5 <= ((rel2_rot_data_q[47..40] == ctl_lsq_spr_dvc1_dbg[47..40]) & rel2_byte_mask_q[5])
    rel2_dvc1_cmp_6_6 <= ((rel2_rot_data_q[55..48] == ctl_lsq_spr_dvc1_dbg[55..48]) & rel2_byte_mask_q[6])
    rel2_dvc1_cmp_7_7 <= ((rel2_rot_data_q[63..56] == ctl_lsq_spr_dvc1_dbg[63..56]) & rel2_byte_mask_q[7])
    rel2_dvc1_cmp <= cat(
      rel2_dvc1_cmp_7_7, rel2_dvc1_cmp_6_6, rel2_dvc1_cmp_5_5, rel2_dvc1_cmp_4_4, rel2_dvc1_cmp_3_3,
      rel2_dvc1_cmp_2_2, rel2_dvc1_cmp_1_1, rel2_dvc1_cmp_0_0
    )
    rel2_dvc2_cmp_0_0 <= ((rel2_rot_data_q[7..0] == ctl_lsq_spr_dvc2_dbg[7..0]) & rel2_byte_mask_q[0])
    rel2_dvc2_cmp_1_1 <= ((rel2_rot_data_q[15..8] == ctl_lsq_spr_dvc2_dbg[15..8]) & rel2_byte_mask_q[1])
    rel2_dvc2_cmp_2_2 <= ((rel2_rot_data_q[23..16] == ctl_lsq_spr_dvc2_dbg[23..16]) & rel2_byte_mask_q[2])
    rel2_dvc2_cmp_3_3 <= ((rel2_rot_data_q[31..24] == ctl_lsq_spr_dvc2_dbg[31..24]) & rel2_byte_mask_q[3])
    rel2_dvc2_cmp_4_4 <= ((rel2_rot_data_q[39..32] == ctl_lsq_spr_dvc2_dbg[39..32]) & rel2_byte_mask_q[4])
    rel2_dvc2_cmp_5_5 <= ((rel2_rot_data_q[47..40] == ctl_lsq_spr_dvc2_dbg[47..40]) & rel2_byte_mask_q[5])
    rel2_dvc2_cmp_6_6 <= ((rel2_rot_data_q[55..48] == ctl_lsq_spr_dvc2_dbg[55..48]) & rel2_byte_mask_q[6])
    rel2_dvc2_cmp_7_7 <= ((rel2_rot_data_q[63..56] == ctl_lsq_spr_dvc2_dbg[63..56]) & rel2_byte_mask_q[7])
    rel2_dvc2_cmp <= cat(
      rel2_dvc2_cmp_7_7, rel2_dvc2_cmp_6_6, rel2_dvc2_cmp_5_5, rel2_dvc2_cmp_4_4, rel2_dvc2_cmp_3_3,
      rel2_dvc2_cmp_2_2, rel2_dvc2_cmp_1_1, rel2_dvc2_cmp_0_0
    )
    rel1_rot_data <= cat(
      rrotl_rrotl_0_drotl_data_rot, rrotl_rrotl_1_drotl_data_rot, rrotl_rrotl_2_drotl_data_rot,
      rrotl_rrotl_3_drotl_data_rot, rrotl_rrotl_4_drotl_data_rot, rrotl_rrotl_5_drotl_data_rot,
      rrotl_rrotl_6_drotl_data_rot, rrotl_rrotl_7_drotl_data_rot
    )
    sov <= cat(
      rel2_byte_mask_reg_scout, rel2_rot_data_reg_scout, rel2_dvc1_val_reg_scout,
      rel2_dvc2_val_reg_scout
    )
  end
end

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
# //-------------------------------------------------------------------
#
# //-------------------------------------------------------------------

# dev/verilog/work/iuq_axu_fu_dec.v:37 (fixed configuration)
class IuqAxuFuDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_axu_fu_dec"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :i_dec_si
  output :i_dec_so
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :iu_au_iu4_isram
  input :iu_au_iu4_instr_v
  input :iu_au_iu4_instr, width: 32
  input :iu_au_iu4_ucode_ext, width: 4
  input :iu_au_iu4_ucode, width: 3
  input :iu_au_iu4_2ucode
  input :iu_au_ucode_restart
  input :iu_au_config_iucr, width: 8
  output :au_iu_iu4_i_dec_b
  output :au_iu_iu4_ucode, width: 3
  output :au_iu_iu4_t1_v
  output :au_iu_iu4_t1_t, width: 3
  output :au_iu_iu4_t1_a, width: 6
  output :au_iu_iu4_t2_v
  output :au_iu_iu4_t2_a, width: 6
  output :au_iu_iu4_t2_t, width: 3
  output :au_iu_iu4_t3_v
  output :au_iu_iu4_t3_a, width: 6
  output :au_iu_iu4_t3_t, width: 3
  output :au_iu_iu4_s1_v
  output :au_iu_iu4_s1_a, width: 6
  output :au_iu_iu4_s1_t, width: 3
  output :au_iu_iu4_s2_v
  output :au_iu_iu4_s2_a, width: 6
  output :au_iu_iu4_s2_t, width: 3
  output :au_iu_iu4_s3_v
  output :au_iu_iu4_s3_a, width: 6
  output :au_iu_iu4_s3_t, width: 3
  output :au_iu_iu4_ilat, width: 3
  output :au_iu_iu4_ord
  output :au_iu_iu4_cord
  output :au_iu_iu4_spec
  output :au_iu_iu4_type_fp
  output :au_iu_iu4_type_ap
  output :au_iu_iu4_type_spv
  output :au_iu_iu4_type_st
  output :au_iu_iu4_async_block
  output :au_iu_iu4_isload
  output :au_iu_iu4_isstore
  output :au_iu_iu4_rte_lq
  output :au_iu_iu4_rte_sq
  output :au_iu_iu4_rte_axu0
  output :au_iu_iu4_rte_axu1
  output :au_iu_iu4_no_ram
  output :fu_dec_debug, width: 32

  wire :tidn
  wire :tiup
  wire :is0_ldst_ra, width: 6
  wire :iu_au_config_iucr_int, width: 8
  wire :iu_au_config_iucr_l2, width: 8
  wire :iu_au_config_iucr_din, width: 8
  wire :is0_instr, width: 32
  wire :pri_is0, width: 6
  wire :sec_is0, width: 12
  wire :av
  wire :bv
  wire :cv
  wire :tv
  wire :isfu_dec_is0
  wire :ld_st_is0
  wire :isLoad
  wire :isStore
  wire :st_is0
  wire :indexed
  wire :fdiv_is0
  wire :fsqrt_is0
  wire :update_form
  wire :forcealign
  wire :cr_writer
  wire :is0_instr_v
  wire :ucode_restart
  wire :mffgpr
  wire :mftgpr
  wire :record_form
  wire :fpscr_wr
  wire :fpscr_mv
  wire :ldst_tag, width: 9
  wire :ldst_tag_addr, width: 5
  wire :is0_to_ucode
  wire :cordered
  wire :ordered
  wire :is0_zero_r0
  wire :config_reg_scin, width: 8
  wire :config_reg_scout, width: 8
  wire :size, width: 6
  wire :spare_unused, width: 5
  wire :is0_is_ucode
  wire :in_ucode_mode
  wire :only_from_ucode
  wire :only_graphics_mode
  wire :graphics_mode
  wire :is0_invalid_kill
  wire :is0_invalid_kill_uc
  wire :ldst_extpid
  wire :single_precision_ldst
  wire :int_word_ldst
  wire :sign_ext_ldst
  wire :io_port
  wire :io_port_ext
  wire :ignore_flush_is0
  wire :is0_kill_or_divsqrt_b
  wire :au_iu_is0_i_dec
  wire :is0_i_dec_b
  wire :no_ram
  wire :ram_mode_v
  wire :au_iu_iu4_t1_a6, width: 6
  wire :au_iu_iu4_t2_a6, width: 6
  wire :au_iu_iu4_t3_a6, width: 6
  wire :au_iu_iu4_s1_a6, width: 6
  wire :au_iu_iu4_s2_a6, width: 6
  wire :au_iu_iu4_s3_a6, width: 6
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :config_reg_scout_2, width: 8
  wire :size_0_0
  wire :size_1_1
  wire :size_2_2
  wire :size_3_3
  wire :size_4_4
  wire :size_5_5
  wire :spare_unused_3_0, width: 4

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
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

  instance :config_reg, TriRlmregP16
  port :vdd => [:config_reg, :vd]
  port :gnd => [:config_reg, :gd]
  port :clk => [:config_reg, :clk]
  port :rst => [:config_reg, :rst]
  port :tiup => [:config_reg, :act]
  port :force_t => [:config_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:config_reg, :thold_b]
  port :tiup => [:config_reg, :d_mode]
  port :pc_iu_sg_0 => [:config_reg, :sg]
  port :delay_lclkr => [:config_reg, :delay_lclkr]
  port :mpw1_b => [:config_reg, :mpw1_b]
  port :mpw2_b => [:config_reg, :mpw2_b]
  port :config_reg_scin => [:config_reg, :scin]
  port :iu_au_config_iucr_din => [:config_reg, :din]
  port [:config_reg, :scout] => :config_reg_scout_2
  port [:config_reg, :dout] => :iu_au_config_iucr_l2

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    is0_instr <= iu_au_iu4_instr
    is0_instr_v <= iu_au_iu4_instr_v
    ucode_restart <= iu_au_ucode_restart
    pri_is0 <= is0_instr[31..26]
    sec_is0 <= is0_instr[11..0]
    _isfu_dec_is0_1 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & (~sec_is0[10])) & (~sec_is0[9]))
    _isfu_dec_is0_2 = (((((_isfu_dec_is0_1 & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[6])) & sec_is0[4]) & (~sec_is0[2]))
    _isfu_dec_is0_3 = ((((((pri_is0[5] & pri_is0[4]) & (~pri_is0[2])) & pri_is0[1]) & pri_is0[0]) & (~sec_is0[10])) & (~sec_is0[9]))
    _isfu_dec_is0_4 = (((((_isfu_dec_is0_3 & sec_is0[8]) & sec_is0[7]) & (~sec_is0[4])) & sec_is0[3]) & (~sec_is0[2]))
    _isfu_dec_is0_5 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & (~sec_is0[10])) & sec_is0[9])
    _isfu_dec_is0_6 = (((((_isfu_dec_is0_5 & sec_is0[8]) & sec_is0[4]) & (~sec_is0[3])) & (~sec_is0[2])) & (~sec_is0[1]))
    _isfu_dec_is0_7 = (((_isfu_dec_is0_2 & (~sec_is0[1])) | ((_isfu_dec_is0_4 & sec_is0[1]) & (~sec_is0[0]))) | _isfu_dec_is0_6)
    _isfu_dec_is0_8 = ((((((pri_is0[4] & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & (~sec_is0[8]))
    _isfu_dec_is0_9 = ((((((_isfu_dec_is0_8 & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2]) & sec_is0[1])
    _isfu_dec_is0_10 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & sec_is0[9]) & sec_is0[7])
    _isfu_dec_is0_11 = (((((_isfu_dec_is0_10 & (~sec_is0[6])) & sec_is0[4]) & sec_is0[3]) & sec_is0[2]) & (~sec_is0[1]))
    _isfu_dec_is0_12 = ((((((pri_is0[4] & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & sec_is0[7])
    _isfu_dec_is0_13 = (((((_isfu_dec_is0_12 & (~sec_is0[6])) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _isfu_dec_is0_14 = ((((((pri_is0[4] & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & (~sec_is0[9]))
    _isfu_dec_is0_15 = ((((_isfu_dec_is0_7 | _isfu_dec_is0_9) | _isfu_dec_is0_11) | (_isfu_dec_is0_13 & sec_is0[1])) | (((((_isfu_dec_is0_14 & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2]) & sec_is0[1]))
    _isfu_dec_is0_16 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & (~sec_is0[10])) & (~sec_is0[7]))
    _isfu_dec_is0_17 = (((((_isfu_dec_is0_16 & (~sec_is0[6])) & sec_is0[4]) & (~sec_is0[3])) & (~sec_is0[2])) & (~sec_is0[1]))
    _isfu_dec_is0_18 = (((((_isfu_dec_is0_1 & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[3])) & (~sec_is0[2])) & (~sec_is0[1]))
    _isfu_dec_is0_19 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & sec_is0[9])
    _isfu_dec_is0_20 = (((_isfu_dec_is0_15 | _isfu_dec_is0_17) | _isfu_dec_is0_18) | (((((_isfu_dec_is0_19 & (~sec_is0[7])) & sec_is0[6]) & sec_is0[4]) & sec_is0[3]) & sec_is0[2]))
    _isfu_dec_is0_21 = ((((((_isfu_dec_is0_14 & (~sec_is0[8])) & sec_is0[7]) & sec_is0[6]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3])
    _isfu_dec_is0_22 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10]) & (~sec_is0[9]))
    _isfu_dec_is0_23 = (((((_isfu_dec_is0_22 & sec_is0[7]) & (~sec_is0[6])) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _isfu_dec_is0_24 = (((((_isfu_dec_is0_1 & (~sec_is0[8])) & (~sec_is0[6])) & (~sec_is0[3])) & (~sec_is0[2])) & (~sec_is0[1]))
    _isfu_dec_is0_25 = ((((_isfu_dec_is0_20 | _isfu_dec_is0_21) | (_isfu_dec_is0_23 & sec_is0[1])) | _isfu_dec_is0_24) | (((((_isfu_dec_is0_14 & sec_is0[7]) & sec_is0[5]) & sec_is0[3]) & sec_is0[2]) & sec_is0[1]))
    _isfu_dec_is0_26 = ((((((_isfu_dec_is0_14 & sec_is0[8]) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[5]) & sec_is0[4]) & sec_is0[3])
    _isfu_dec_is0_27 = (((((_isfu_dec_is0_1 & (~sec_is0[8])) & (~sec_is0[7])) & sec_is0[6]) & (~sec_is0[4])) & sec_is0[3])
    _isfu_dec_is0_28 = ((_isfu_dec_is0_25 | (_isfu_dec_is0_26 & sec_is0[1])) | ((_isfu_dec_is0_27 & sec_is0[2]) & (~sec_is0[1])))
    _isfu_dec_is0_29 = (((((_isfu_dec_is0_1 & (~sec_is0[7])) & (~sec_is0[4])) & (~sec_is0[3])) & (~sec_is0[2])) & (~sec_is0[1]))
    _isfu_dec_is0_30 = (((((_isfu_dec_is0_1 & sec_is0[8]) & (~sec_is0[7])) & (~sec_is0[6])) & sec_is0[3]) & sec_is0[2])
    _isfu_dec_is0_31 = (((((_isfu_dec_is0_1 & (~sec_is0[8])) & sec_is0[7]) & (~sec_is0[6])) & (~sec_is0[4])) & sec_is0[3])
    _isfu_dec_is0_32 = (((_isfu_dec_is0_28 | _isfu_dec_is0_29) | (_isfu_dec_is0_30 & (~sec_is0[1]))) | ((_isfu_dec_is0_31 & sec_is0[2]) & (~sec_is0[1])))
    _isfu_dec_is0_33 = (((((_isfu_dec_is0_1 & (~sec_is0[7])) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[3]) & sec_is0[2])
    _isfu_dec_is0_34 = ((((((_isfu_dec_is0_14 & sec_is0[7]) & sec_is0[6]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3]) & sec_is0[2])
    _isfu_dec_is0_35 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & sec_is0[4]) & (~sec_is0[2]))
    _isfu_dec_is0_36 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & sec_is0[2]) & (~sec_is0[1]))
    _isfu_dec_is0_37 = ((((_isfu_dec_is0_32 | _isfu_dec_is0_33) | _isfu_dec_is0_34) | _isfu_dec_is0_35) | _isfu_dec_is0_36)
    _isfu_dec_is0_38 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & sec_is0[3]) & (~sec_is0[2]))
    _isfu_dec_is0_39 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3])
    _isfu_dec_is0_40 = (((_isfu_dec_is0_37 | _isfu_dec_is0_38) | _isfu_dec_is0_39) | ((pri_is0[5] & pri_is0[4]) & (~pri_is0[3])))
    _isfu_dec_is0_41 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & sec_is0[3])
    _isfu_dec_is0_42 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & (~sec_is0[1]))
    isfu_dec_is0 <= ((_isfu_dec_is0_40 | _isfu_dec_is0_41) | _isfu_dec_is0_42)
    _tv_43 = ((((~pri_is0[2]) & sec_is0[1]) & (~sec_is0[0])) | (((pri_is0[3] & pri_is0[1]) & (~sec_is0[10])) & sec_is0[9]))
    _tv_44 = (((((pri_is0[3] & sec_is0[11]) & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[5])) & (~sec_is0[4]))
    _tv_45 = ((((((pri_is0[3] & sec_is0[9]) & (~sec_is0[8])) & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3])
    _tv_46 = ((_tv_43 | (((_tv_44 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1])) | ((_tv_45 & sec_is0[2]) & sec_is0[1]))
    _tv_47 = ((_tv_46 | ((((pri_is0[3] & pri_is0[1]) & sec_is0[9]) & (~sec_is0[7])) & sec_is0[4])) | (((((pri_is0[3] & pri_is0[1]) & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[3]))
    _tv_48 = ((_tv_47 | ((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[6])) & sec_is0[4])) | ((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[8])) & sec_is0[4]))
    tv <= ((_tv_48 | (((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5])) | ((~pri_is0[3]) & (~pri_is0[2])))
    _av_49 = ((((((pri_is0[2] & sec_is0[11]) & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[7]) & (~sec_is0[5])) & (~sec_is0[4]))
    _av_50 = ((((((pri_is0[5] & pri_is0[2]) & pri_is0[1]) & (~sec_is0[9])) & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[6]))
    _av_51 = ((((_av_49 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | ((_av_50 & (~sec_is0[5])) & (~sec_is0[3])))
    _av_52 = ((((((pri_is0[5] & pri_is0[2]) & pri_is0[1]) & (~sec_is0[8])) & sec_is0[6]) & (~sec_is0[5])) & (~sec_is0[4]))
    _av_53 = ((_av_51 | (_av_52 & (~sec_is0[2]))) | ((((((~pri_is0[5]) & sec_is0[10]) & sec_is0[8]) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[2]))
    _av_54 = ((((((pri_is0[5] & pri_is0[2]) & pri_is0[1]) & (~sec_is0[7])) & (~sec_is0[6])) & (~sec_is0[5])) & (~sec_is0[4]))
    _av_55 = ((_av_53 | ((_av_54 & (~sec_is0[2])) & (~sec_is0[1]))) | (((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[9])) & sec_is0[8]) & (~sec_is0[4])))
    _av_56 = (_av_55 | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3]))
    _av_57 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[2])
    _av_58 = ((_av_56 | _av_57) | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[3]) & (~sec_is0[2])))
    av <= ((_av_58 | (((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[1])) | ((pri_is0[4] & (~pri_is0[3])) & pri_is0[2]))
    _bv_59 = (((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[6])) & (~sec_is0[2])) | ((((pri_is0[3] & (~pri_is0[2])) & sec_is0[3]) & sec_is0[1]) & (~sec_is0[0])))
    _bv_60 = (((((((~pri_is0[5]) & sec_is0[10]) & sec_is0[8]) & sec_is0[6]) & sec_is0[4]) & sec_is0[3]) & sec_is0[2])
    _bv_61 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[7])) & (~sec_is0[4])) & (~sec_is0[3])) & (~sec_is0[2]))
    _bv_62 = (((_bv_59 | _bv_60) | (_bv_61 & (~sec_is0[1]))) | ((((pri_is0[3] & pri_is0[1]) & sec_is0[9]) & (~sec_is0[7])) & (~sec_is0[5])))
    _bv_63 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[8]) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[2])
    _bv_64 = ((_bv_62 | _bv_63) | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[6])) & (~sec_is0[5])) & sec_is0[4]))
    _bv_65 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[10])) & sec_is0[7]) & sec_is0[4]) & (~sec_is0[1]))
    _bv_66 = (((_bv_64 | _bv_65) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[3]) & sec_is0[1])) | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[8])) & (~sec_is0[5])) & sec_is0[4]))
    bv <= (_bv_66 | ((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & (~sec_is0[1])))
    _cv_67 = (((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & (~sec_is0[3])) & sec_is0[1]) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[2]) & sec_is0[1]))
    cv <= (_cv_67 | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3]))
    _record_form_68 = ((((((pri_is0[5] & pri_is0[3]) & (~sec_is0[10])) & sec_is0[7]) & sec_is0[4]) & sec_is0[0]) | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[8])) & sec_is0[2]) & sec_is0[0]))
    _record_form_69 = (_record_form_68 | (((((pri_is0[5] & pri_is0[3]) & (~sec_is0[6])) & sec_is0[3]) & sec_is0[2]) & sec_is0[0]))
    _record_form_70 = ((_record_form_69 | ((((pri_is0[3] & sec_is0[9]) & (~sec_is0[7])) & sec_is0[4]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[8])) & sec_is0[4]) & sec_is0[0]))
    _record_form_71 = ((_record_form_70 | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[1]) & sec_is0[0]))
    _record_form_72 = ((_record_form_71 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[2]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[3]) & sec_is0[0]))
    record_form <= (_record_form_72 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[4]) & sec_is0[0]))
    _fpscr_wr_73 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[5])) & (~sec_is0[4]))
    _fpscr_wr_74 = ((((pri_is0[3] & (~pri_is0[2])) & (~sec_is0[1])) & sec_is0[0]) | (_fpscr_wr_73 & (~sec_is0[2])))
    _fpscr_wr_75 = (_fpscr_wr_74 | (((((pri_is0[3] & pri_is0[1]) & sec_is0[9]) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[2]))
    _fpscr_wr_76 = ((_fpscr_wr_75 | ((((pri_is0[3] & pri_is0[1]) & sec_is0[10]) & (~sec_is0[7])) & sec_is0[4])) | (((((pri_is0[3] & pri_is0[1]) & (~sec_is0[10])) & sec_is0[9]) & sec_is0[8]) & sec_is0[4]))
    _fpscr_wr_77 = ((_fpscr_wr_76 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & (~sec_is0[2])) & sec_is0[1])) | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[3]) & (~sec_is0[1])))
    _fpscr_wr_78 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[3])
    _fpscr_wr_79 = ((_fpscr_wr_77 | _fpscr_wr_78) | (((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[2]) & (~sec_is0[1])))
    fpscr_wr <= (_fpscr_wr_79 | ((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & sec_is0[4]))
    _cordered_80 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[8])) & sec_is0[7]) & (~sec_is0[5])) & (~sec_is0[4]))
    _cordered_81 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[8])) & (~sec_is0[5])) & (~sec_is0[4])) & sec_is0[2])
    _cordered_82 = ((((((pri_is0[3] & (~sec_is0[10])) & sec_is0[9]) & sec_is0[4]) & sec_is0[0]) | _cordered_80) | _cordered_81)
    _cordered_83 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[6])) & (~sec_is0[5])) & (~sec_is0[4])) & sec_is0[3])
    _cordered_84 = ((_cordered_82 | ((((pri_is0[3] & sec_is0[9]) & (~sec_is0[7])) & sec_is0[4]) & sec_is0[0])) | (_cordered_83 & sec_is0[2]))
    _cordered_85 = ((_cordered_84 | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[8])) & sec_is0[4]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[0]))
    _cordered_86 = (_cordered_85 | (((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[1]))
    _cordered_87 = ((_cordered_86 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[2]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[4]) & sec_is0[0]))
    cordered <= (_cordered_87 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[3]) & sec_is0[0]))
    ordered <= ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[2]) & (~sec_is0[1]))
    fpscr_mv <= (((((pri_is0[5] & pri_is0[1]) & (~sec_is0[6])) & sec_is0[3]) & sec_is0[2]) | ((pri_is0[5] & pri_is0[1]) & (~sec_is0[8])))
    _ld_st_is0_88 = (((((((~pri_is0[5]) & pri_is0[4]) & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[11])
    _ld_st_is0_89 = (((((_ld_st_is0_88 & (~sec_is0[10])) & (~sec_is0[9])) & (~sec_is0[8])) & (~sec_is0[5])) & (~sec_is0[4]))
    _ld_st_is0_90 = (((((((~pri_is0[5]) & pri_is0[4]) & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[10])
    _ld_st_is0_91 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[7]) & sec_is0[6]) & sec_is0[5]) & sec_is0[4])
    _ld_st_is0_92 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[8]) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[5]) & sec_is0[4])
    _ld_st_is0_93 = (((((_ld_st_is0_89 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | (_ld_st_is0_91 & sec_is0[3])) | ((_ld_st_is0_92 & sec_is0[3]) & sec_is0[1]))
    _ld_st_is0_94 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[7]) & sec_is0[6]) & sec_is0[5]) & sec_is0[4]) & sec_is0[3])
    _ld_st_is0_95 = ((((((_ld_st_is0_90 & sec_is0[7]) & (~sec_is0[6])) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _ld_st_is0_96 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2]) & sec_is0[1])
    _ld_st_is0_97 = (((_ld_st_is0_93 | (_ld_st_is0_94 & sec_is0[2])) | (_ld_st_is0_95 & sec_is0[1])) | _ld_st_is0_96)
    _ld_st_is0_98 = ((((((_ld_st_is0_90 & (~sec_is0[8])) & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _ld_st_is0_99 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[7]) & sec_is0[5]) & sec_is0[3]) & sec_is0[2]) & sec_is0[1])
    ld_st_is0 <= (((_ld_st_is0_97 | (_ld_st_is0_98 & sec_is0[1])) | _ld_st_is0_99) | ((pri_is0[5] & pri_is0[4]) & (~pri_is0[3])))
    _st_is0_100 = (((((_ld_st_is0_88 & (~sec_is0[10])) & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[7]) & (~sec_is0[5]))
    _st_is0_101 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[8]) & sec_is0[7]) & sec_is0[6]) & sec_is0[5]) & sec_is0[4])
    _st_is0_102 = (((((_st_is0_100 & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | ((_st_is0_101 & sec_is0[3]) & sec_is0[2]))
    _st_is0_103 = ((((((_ld_st_is0_90 & sec_is0[8]) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3])
    _st_is0_104 = ((_st_is0_102 | ((_ld_st_is0_92 & sec_is0[3]) & sec_is0[1])) | ((_st_is0_103 & sec_is0[2]) & sec_is0[1]))
    _st_is0_105 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[8]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    st_is0 <= ((_st_is0_104 | (_st_is0_105 & sec_is0[1])) | (((pri_is0[5] & pri_is0[4]) & (~pri_is0[3])) & pri_is0[2]))
    _indexed_106 = (((((pri_is0[3] & sec_is0[11]) & (~sec_is0[8])) & (~sec_is0[6])) & (~sec_is0[5])) & (~sec_is0[4]))
    _indexed_107 = (((((((~pri_is0[5]) & sec_is0[10]) & sec_is0[6]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _indexed_108 = (((((((~pri_is0[5]) & sec_is0[10]) & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _indexed_109 = (((((_indexed_106 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | (_indexed_107 & sec_is0[1])) | (_indexed_108 & sec_is0[1]))
    indexed <= (_indexed_109 | (((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[6])) & sec_is0[2]))
    _update_form_110 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[6]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    update_form <= ((_update_form_110 & sec_is0[1]) | (((pri_is0[5] & pri_is0[4]) & (~pri_is0[3])) & pri_is0[0]))
    _forcealign_111 = ((((((pri_is0[3] & pri_is0[2]) & pri_is0[1]) & sec_is0[10]) & sec_is0[9]) & sec_is0[8]) & sec_is0[7])
    forcealign <= ((_forcealign_111 & sec_is0[6]) & sec_is0[5])
    _single_precision_ldst_112 = (((pri_is0[4] & (~pri_is0[3])) & (~pri_is0[1])) | ((((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[9])) & sec_is0[3]) & sec_is0[2]) & (~sec_is0[1])))
    single_precision_ldst <= (_single_precision_ldst_112 | ((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[7])))
    _int_word_ldst_113 = (((((pri_is0[3] & sec_is0[11]) & (~sec_is0[9])) & (~sec_is0[8])) & (~sec_is0[5])) & (~sec_is0[4]))
    _int_word_ldst_114 = (((((((~pri_is0[5]) & sec_is0[9]) & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _int_word_ldst_115 = ((((_int_word_ldst_113 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | (_int_word_ldst_114 & sec_is0[1]))
    _int_word_ldst_116 = ((((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[3]) & (~sec_is0[2]))
    int_word_ldst <= ((_int_word_ldst_115 | _int_word_ldst_116) | ((((~pri_is0[5]) & sec_is0[10]) & (~sec_is0[6])) & (~sec_is0[2])))
    sign_ext_ldst <= ((_int_word_ldst_116 & (~sec_is0[1])) | (((((~pri_is0[5]) & sec_is0[9]) & (~sec_is0[8])) & sec_is0[7]) & (~sec_is0[6])))
    _ldst_extpid_117 = ((((((_ld_st_is0_90 & (~sec_is0[9])) & sec_is0[7]) & (~sec_is0[6])) & sec_is0[5]) & sec_is0[4]) & sec_is0[3])
    ldst_extpid <= ((_ldst_extpid_117 & sec_is0[2]) & sec_is0[1])
    io_port <= (((_ld_st_is0_89 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1])
    _io_port_ext_118 = (((((_ld_st_is0_88 & (~sec_is0[10])) & (~sec_is0[9])) & (~sec_is0[8])) & (~sec_is0[6])) & (~sec_is0[5]))
    io_port_ext <= ((((_io_port_ext_118 & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1])
    _cr_writer_119 = (((((pri_is0[5] & pri_is0[3]) & (~sec_is0[6])) & (~sec_is0[5])) & (~sec_is0[2])) & (~sec_is0[1]))
    _cr_writer_120 = (((((_int_word_ldst_113 & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) & sec_is0[0]) | (_cr_writer_119 & sec_is0[0]))
    _cr_writer_121 = (_cr_writer_120 | (((((pri_is0[5] & pri_is0[3]) & (~sec_is0[10])) & sec_is0[7]) & sec_is0[4]) & sec_is0[0]))
    _cr_writer_122 = ((((((pri_is0[5] & pri_is0[3]) & pri_is0[1]) & (~sec_is0[9])) & (~sec_is0[5])) & (~sec_is0[4])) & (~sec_is0[3]))
    _cr_writer_123 = ((_cr_writer_121 | ((((pri_is0[5] & pri_is0[3]) & (~sec_is0[8])) & (~sec_is0[5])) & sec_is0[0])) | ((_cr_writer_122 & (~sec_is0[2])) & (~sec_is0[1])))
    _cr_writer_124 = (_cr_writer_123 | (((((pri_is0[5] & pri_is0[3]) & (~sec_is0[6])) & sec_is0[3]) & sec_is0[2]) & sec_is0[0]))
    _cr_writer_125 = ((_cr_writer_124 | ((((pri_is0[3] & sec_is0[9]) & (~sec_is0[7])) & sec_is0[4]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[1]) & sec_is0[0]))
    _cr_writer_126 = ((_cr_writer_125 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[2]) & sec_is0[0])) | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[3]) & sec_is0[0]))
    cr_writer <= (_cr_writer_126 | ((((pri_is0[5] & pri_is0[3]) & sec_is0[5]) & sec_is0[4]) & sec_is0[0]))
    _mffgpr_127 = (((((_ld_st_is0_88 & (~sec_is0[10])) & (~sec_is0[9])) & (~sec_is0[8])) & (~sec_is0[7])) & (~sec_is0[5]))
    mffgpr <= (((((_mffgpr_127 & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]) | (_ld_st_is0_91 & sec_is0[3]))
    _mftgpr_128 = ((((_ld_st_is0_92 & sec_is0[3]) & (~sec_is0[2])) & sec_is0[1]) | ((_st_is0_101 & sec_is0[3]) & sec_is0[2]))
    mftgpr <= (_mftgpr_128 | ((((_st_is0_100 & (~sec_is0[4])) & (~sec_is0[3])) & sec_is0[2]) & sec_is0[1]))
    _fdiv_is0_129 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[3]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5]) & (~sec_is0[4]))
    fdiv_is0 <= (((_fdiv_is0_129 & (~sec_is0[3])) & sec_is0[2]) & (~sec_is0[1]))
    fsqrt_is0 <= (((_fdiv_is0_129 & sec_is0[3]) & sec_is0[2]) & (~sec_is0[1]))
    _only_from_ucode_130 = (((_ld_st_is0_94 & sec_is0[2]) | (((_ld_st_is0_92 & sec_is0[3]) & (~sec_is0[2])) & sec_is0[1])) | (_ld_st_is0_91 & sec_is0[3]))
    _only_from_ucode_131 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[3]) & pri_is0[2]) & pri_is0[1]) & pri_is0[0]) & sec_is0[5])
    only_from_ucode <= ((_only_from_ucode_130 | (((_fdiv_is0_129 & (~sec_is0[3])) & (~sec_is0[2])) & sec_is0[1])) | (((_only_from_ucode_131 & (~sec_is0[4])) & (~sec_is0[3])) & (~sec_is0[2])))
    _no_ram_132 = (((((_ld_st_is0_90 & (~sec_is0[9])) & (~sec_is0[8])) & sec_is0[6]) & sec_is0[5]) & (~sec_is0[4]))
    no_ram <= ((((_no_ram_132 & sec_is0[3]) & sec_is0[2]) & sec_is0[1]) | ((((pri_is0[5] & pri_is0[4]) & (~pri_is0[3])) & (~pri_is0[2])) & pri_is0[0]))
    _only_graphics_mode_133 = ((((((pri_is0[5] & pri_is0[4]) & pri_is0[3]) & (~pri_is0[2])) & pri_is0[1]) & pri_is0[0]) & (~sec_is0[10]))
    _only_graphics_mode_134 = (((((_only_graphics_mode_133 & (~sec_is0[9])) & sec_is0[8]) & sec_is0[7]) & (~sec_is0[5])) & (~sec_is0[4]))
    _only_graphics_mode_135 = (((((_only_graphics_mode_134 & sec_is0[3]) & (~sec_is0[2])) & sec_is0[1]) & (~sec_is0[0])) | (_ld_st_is0_91 & sec_is0[3]))
    only_graphics_mode <= ((_only_graphics_mode_135 | (((_ld_st_is0_92 & sec_is0[3]) & (~sec_is0[2])) & sec_is0[1])) | (_ld_st_is0_94 & sec_is0[2]))
    ldst_tag <= cat(single_precision_ldst, int_word_ldst, sign_ext_ldst, iu_au_iu4_ucode_ext[3], ldst_tag_addr)
    ldst_tag_addr <= mux((mftgpr == lit(0, width: 1)), is0_instr[25..21], is0_instr[15..11])
    ram_mode_v <= iu_au_iu4_isram
    iu_au_config_iucr_din <= iu_au_config_iucr
    config_reg_scin <= lit(0, width: 8)
    iu_au_config_iucr_int <= iu_au_config_iucr_l2
    graphics_mode <= iu_au_config_iucr_int[7]
    is0_is_ucode <= iu_au_iu4_ucode[2]
    in_ucode_mode <= (iu_au_iu4_ucode[2] & is0_instr_v)
    is0_invalid_kill_uc <= (((~(in_ucode_mode | ram_mode_v)) & only_from_ucode) | ((~((graphics_mode | in_ucode_mode) | ram_mode_v)) & only_graphics_mode))
    is0_invalid_kill <= (((~(graphics_mode | in_ucode_mode)) & only_graphics_mode) | is0_invalid_kill_uc)
    au_iu_iu4_no_ram <= no_ram
    is0_kill_or_divsqrt_b <= (~is0_invalid_kill)
    is0_i_dec_b <= (~(isfu_dec_is0 & is0_kill_or_divsqrt_b))
    au_iu_iu4_i_dec_b <= is0_i_dec_b
    au_iu_is0_i_dec <= (~is0_i_dec_b)
    ignore_flush_is0 <= lit(0, width: 1)
    is0_to_ucode <= (iu_au_iu4_2ucode & isfu_dec_is0)
    au_iu_iu4_ucode <= iu_au_iu4_ucode
    is0_ldst_ra <= mux((mftgpr == lit(0, width: 1)), cat(iu_au_iu4_ucode_ext[2], is0_instr[20..16]), cat(iu_au_iu4_ucode_ext[3], is0_instr[25..21]))
    is0_zero_r0 <= (ld_st_is0 & (is0_ldst_ra == lit(0, width: 6)))
    au_iu_iu4_t1_v <= (((update_form | mftgpr) | fpscr_wr) & (~iu_au_iu4_ucode[1]))
    au_iu_iu4_t1_t <= mux((fpscr_wr == lit(1, width: 1)), lit(7, width: 3), lit(0, width: 3))
    _au_iu_iu4_t1_a6_136 = ((cat(iu_au_iu4_ucode_ext[2], is0_instr[20..16]) & ((~mftgpr) & (~fpscr_wr)).replicate(6)) | (cat(iu_au_iu4_ucode_ext[3], is0_instr[25..21]) & (mftgpr & (~fpscr_wr)).replicate(6)))
    au_iu_iu4_t1_a6 <= (_au_iu_iu4_t1_a6_136 | (lit(0, width: 6) & fpscr_wr.replicate(6)))
    au_iu_iu4_t2_v <= (tv & (~iu_au_iu4_ucode[1]))
    au_iu_iu4_t2_a6 <= mux(((tv == lit(0, width: 1)) & (fpscr_wr == lit(1, width: 1))), lit(48, width: 6), cat(iu_au_iu4_ucode_ext[3], is0_instr[25..21]))
    au_iu_iu4_t2_t <= lit(6, width: 3)
    au_iu_iu4_t3_v <= (cr_writer & (~iu_au_iu4_ucode[1]))
    au_iu_iu4_t3_a6 <= ((cat(lit(0, width: 3), is0_instr[25..23]) & (~record_form).replicate(6)) | (lit(1, width: 6) & record_form.replicate(6)))
    au_iu_iu4_t3_t <= lit(1, width: 3)
    au_iu_iu4_s1_v <= (((((ld_st_is0 & (~is0_zero_r0)) & (~mftgpr)) & (~mffgpr)) & ld_st_is0) | (av & (~ld_st_is0)))
    au_iu_iu4_s1_a6 <= ((is0_ldst_ra & ld_st_is0.replicate(6)) | (cat(iu_au_iu4_ucode_ext[2], is0_instr[20..16]) & (~ld_st_is0).replicate(6)))
    au_iu_iu4_s1_t <= ((lit(0, width: 3) & ld_st_is0.replicate(3)) | (lit(6, width: 3) & (~ld_st_is0).replicate(3)))
    au_iu_iu4_s2_v <= (((indexed | mffgpr) & ld_st_is0) | (bv & (~ld_st_is0)))
    au_iu_iu4_s2_a6 <= cat(iu_au_iu4_ucode_ext[1], is0_instr[15..11])
    au_iu_iu4_s2_t <= ((lit(0, width: 3) & ld_st_is0.replicate(3)) | (lit(6, width: 3) & (~ld_st_is0).replicate(3)))
    au_iu_iu4_s3_v <= (((st_is0 & (~mftgpr)) & ld_st_is0) | (cv & (~ld_st_is0)))
    _au_iu_iu4_s3_a6_137 = (cat(iu_au_iu4_ucode_ext[3], is0_instr[25..21]) & (ld_st_is0 & (~(mffgpr | mftgpr))).replicate(6))
    _au_iu_iu4_s3_a6_138 = (_au_iu_iu4_s3_a6_137 | (cat(iu_au_iu4_ucode_ext[1], is0_instr[15..11]) & (ld_st_is0 & (mffgpr | mftgpr)).replicate(6)))
    au_iu_iu4_s3_a6 <= (_au_iu_iu4_s3_a6_138 | (cat(iu_au_iu4_ucode_ext[0], is0_instr[10..6]) & (~ld_st_is0).replicate(6)))
    au_iu_iu4_s3_t <= ((lit(0, width: 3) & mffgpr.replicate(3)) | (lit(6, width: 3) & (~mffgpr).replicate(3)))
    au_iu_iu4_t1_a <= au_iu_iu4_t1_a6
    au_iu_iu4_t2_a <= au_iu_iu4_t2_a6
    au_iu_iu4_t3_a <= au_iu_iu4_t3_a6
    au_iu_iu4_s1_a <= au_iu_iu4_s1_a6
    au_iu_iu4_s2_a <= au_iu_iu4_s2_a6
    au_iu_iu4_s3_a <= au_iu_iu4_s3_a6
    isLoad <= ((ld_st_is0 & (~st_is0)) & (~(mffgpr | mftgpr)))
    isStore <= ((ld_st_is0 & (st_is0 | mftgpr)) & (~mffgpr))
    au_iu_iu4_isload <= isLoad
    au_iu_iu4_isstore <= isStore
    _au_iu_iu4_ilat_139 = ((lit(4, width: 3) & (ld_st_is0 & (~st_is0)).replicate(3)) | (lit(3, width: 3) & ((ld_st_is0 & st_is0) & (~mftgpr)).replicate(3)))
    au_iu_iu4_ilat <= ((_au_iu_iu4_ilat_139 | (lit(6, width: 3) & ((ld_st_is0 & st_is0) & mftgpr).replicate(3))) | (lit(6, width: 3) & (~ld_st_is0).replicate(3)))
    au_iu_iu4_ord <= (ordered & (~iu_au_iu4_ucode[1]))
    au_iu_iu4_cord <= (cordered & (~iu_au_iu4_ucode[1]))
    au_iu_iu4_spec <= ld_st_is0
    au_iu_iu4_type_fp <= isfu_dec_is0
    au_iu_iu4_type_ap <= lit(0, width: 1)
    au_iu_iu4_type_spv <= lit(0, width: 1)
    au_iu_iu4_type_st <= st_is0
    au_iu_iu4_rte_lq <= ld_st_is0
    au_iu_iu4_rte_sq <= isStore
    au_iu_iu4_rte_axu0 <= ((isfu_dec_is0 & (~(ld_st_is0 & (~st_is0)))) & (~(isStore & iu_au_iu4_ucode[1])))
    au_iu_iu4_rte_axu1 <= lit(0, width: 1)
    au_iu_iu4_async_block <= fpscr_mv
    i_dec_so <= lit(0, width: 1)
    fu_dec_debug <= lit(0, width: 32)
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    config_reg_scout <= config_reg_scout_2
    size_0_0 <= ((~pri_is0[4]) & (~pri_is0[2]))
    size_1_1 <= ((~pri_is0[4]) & (~pri_is0[2]))
    _size_2_2_140 = ((((((pri_is0[3] & sec_is0[9]) & sec_is0[7]) & sec_is0[5]) & (~sec_is0[4])) & sec_is0[3]) & sec_is0[2])
    _size_2_2_141 = (((((pri_is0[3] & pri_is0[1]) & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[7])) | (_size_2_2_140 & sec_is0[1]))
    size_2_2 <= (_size_2_2_141 | ((pri_is0[4] & (~pri_is0[3])) & (~pri_is0[1])))
    _size_3_3_142 = ((((((pri_is0[1] & sec_is0[10]) & (~sec_is0[9])) & (~sec_is0[6])) & sec_is0[4]) & sec_is0[2]) | ((((pri_is0[1] & sec_is0[10]) & (~sec_is0[9])) & sec_is0[7]) & (~sec_is0[4])))
    size_3_3 <= (_size_3_3_142 | ((~pri_is0[3]) & pri_is0[1]))
    size_4_4 <= ((~pri_is0[4]) & (~pri_is0[2]))
    size_5_5 <= ((~pri_is0[4]) & (~pri_is0[2]))
    size <= cat(size_5_5, size_4_4, size_3_3, size_2_2, size_1_1, size_0_0)
    spare_unused_3_0 <= iu_au_config_iucr_int[3..0]
    spare_unused <= cat(au_iu_is0_i_dec, spare_unused_3_0)
  end
end

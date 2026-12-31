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
# //  Description:  XU Rotate/Logical Unit
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_rot_dec.v:35 (fixed configuration)
class TriStRotDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_rot_dec"
  end

  input :i, width: 32
  output :ex1_zm_ins
  output :ex1_mb_ins, width: 6
  output :ex1_me_ins_b, width: 6
  output :ex1_sh_amt, width: 6
  output :ex1_sh_right
  output :ex1_sh_word
  output :ex1_use_rb_amt_hi
  output :ex1_use_rb_amt_lo
  output :ex1_use_me_rb_hi
  output :ex1_use_me_rb_lo
  output :ex1_use_mb_rb_hi
  output :ex1_use_mb_rb_lo
  output :ex1_use_me_ins_hi
  output :ex1_use_me_ins_lo
  output :ex1_use_mb_ins_hi
  output :ex1_use_mb_ins_lo
  output :ex1_ins_prtyw
  output :ex1_ins_prtyd
  output :ex1_chk_shov_wd
  output :ex1_chk_shov_dw
  output :ex1_mb_gt_me
  output :ex1_cmp_byt
  output :ex1_sgnxtd_byte
  output :ex1_sgnxtd_half
  output :ex1_sgnxtd_wd
  output :ex1_sra_dw
  output :ex1_sra_wd
  output :ex1_log_fcn, width: 4
  output :ex1_sel_rot_log

  wire :cmp_byt
  wire :rotlw
  wire :imm_log
  wire :rotld
  wire :x31
  wire :f0_xxxx00
  wire :f0_xxx0xx
  wire :f0_xxxx0x
  wire :f1_1xxxx
  wire :f1_111xx
  wire :f1_110xx
  wire :f1_x1x1x
  wire :f1_x1xx0
  wire :f1_x1xx1
  wire :f1_xxx00
  wire :f1_xxx11
  wire :f1_xx10x
  wire :f2_11xxx
  wire :f2_xx0xx
  wire :f2_xxx00
  wire :f2_xxx0x
  wire :f2_111xx
  wire :f1_xxx01
  wire :f1_xxx10
  wire :f2_xx01x
  wire :f2_xx00x
  wire :rotlw_nm
  wire :rotlw_pass
  wire :rotld_pass
  wire :sh_lft_rb
  wire :sh_lft_rb_dw
  wire :sh_rgt
  wire :sh_rgt_rb
  wire :sh_rgt_rb_dw
  wire :shift_imm
  wire :sh_rb
  wire :sh_rb_dw
  wire :sh_rb_wd
  wire :x31_sh_log_sgn
  wire :op_sgn_xtd
  wire :op_sra
  wire :wd_if_sh
  wire :xtd_log
  wire :sh_word_int
  wire :imm_xor_or
  wire :imm_and_or
  wire :xtd_nor
  wire :xtd_eqv_orc_nand
  wire :xtd_nand
  wire :xtd_andc_xor_or
  wire :xtd_and_eqv_orc
  wire :xtd_or_orc
  wire :xtd_xor_or
  wire :sel_ins_amt_hi
  wire :sel_ins_me_lo_wd
  wire :sel_ins_me_lo_dw
  wire :sel_ins_amt_lo
  wire :sel_ins_me_hi
  wire :rot_imm_mb
  wire :gt5_g_45
  wire :gt5_g_23
  wire :gt5_g_1
  wire :gt5_t_23
  wire :gt5_t_1
  wire :mb_gt_me_cmp_wd0_b
  wire :mb_gt_me_cmp_wd1_b
  wire :mb_gt_me_cmp_wd2_b
  wire :mb_gt_me_cmp_wd
  wire :gt6_g_45
  wire :gt6_g_23
  wire :gt6_g_01
  wire :gt6_t_23
  wire :gt6_t_01
  wire :mb_gt_me_cmp_dw0_b
  wire :mb_gt_me_cmp_dw1_b
  wire :mb_gt_me_cmp_dw2_b
  wire :mb_gt_me_cmp_dw
  wire :me_ins, width: 6
  wire :gt5_in0, width: 5
  wire :gt5_in1, width: 5
  wire :gt6_in0, width: 6
  wire :gt6_in1, width: 6
  wire :gt5_g_b, width: 5
  wire :gt5_t_b, width: 4
  wire :gt6_g_b, width: 6
  wire :gt6_t_b, width: 5
  wire :f0_xxxx11
  wire :f1_0xxxx
  wire :f1_1xxx0
  wire :f1_xxxx0
  wire :f1_xxxx1
  wire :f2_xxx1x
  wire :f1_xx1xx
  wire :xtd_nand_or_orc
  wire :rld_cr
  wire :rld_cl
  wire :rld_icr
  wire :rld_icl
  wire :rld_ic
  wire :rld_imi
  wire :sh_lft_imm_dw
  wire :sh_lft_imm
  wire :sh_rgt_imm_dw
  wire :sh_rgt_imm
  wire :rotld_en_mbgtme
  wire :rf1_log_fcn, width: 4
  wire :isel
  wire :prtyw
  wire :prtyd
  wire :rf1_log_fcn_0_0
  wire :rf1_log_fcn_1_1
  wire :rf1_log_fcn_2_2
  wire :rf1_log_fcn_3_3
  wire :me_ins_4_0, width: 5
  wire :me_ins_5_5
  wire :ex1_mb_ins_4_0, width: 5
  wire :ex1_mb_ins_5_5
  wire :ex1_sh_amt_4_0, width: 5
  wire :ex1_sh_amt_5_5

  behavior do
    ex1_ins_prtyw <= prtyw
    ex1_ins_prtyd <= prtyd
    isel <= ((x31 == lit(1, width: 1)) & (i[5..1] == lit(15, width: 5)))
    cmp_byt <= ((x31 == lit(1, width: 1)) & (i[10..1] == lit(0x1fc, width: 10)))
    prtyw <= ((x31 == lit(1, width: 1)) & (i[10..1] == lit(154, width: 10)))
    prtyd <= ((x31 == lit(1, width: 1)) & (i[10..1] == lit(186, width: 10)))
    rotlw <= ((((~i[31]) & i[30]) & (~i[29])) & i[28])
    imm_log <= ((((~i[31]) & i[30]) & i[29]) & ((~i[28]) | (~i[27])))
    rotld <= ((((((~i[31]) & i[30]) & i[29]) & i[28]) & i[27]) & (~i[26]))
    x31 <= ((((((~i[31]) & i[30]) & i[29]) & i[28]) & i[27]) & i[26])
    f0_xxxx00 <= ((~i[27]) & (~i[26]))
    f0_xxx0xx <= (~i[28])
    f0_xxxx0x <= (~i[27])
    f0_xxxx11 <= (i[27] & i[26])
    f1_0xxxx <= (~i[10])
    f1_110xx <= ((i[10] & i[9]) & (~i[8]))
    f1_111xx <= ((i[10] & i[9]) & i[8])
    f1_1xxx0 <= (i[10] & (~i[6]))
    f1_1xxxx <= i[10]
    f1_x1x1x <= (i[9] & i[7])
    f1_xx1xx <= i[8]
    f1_x1xx0 <= (i[9] & (~i[6]))
    f1_x1xx1 <= (i[9] & i[6])
    f1_xx10x <= (i[8] & (~i[7]))
    f1_xxx01 <= ((~i[7]) & i[6])
    f1_xxx11 <= (i[7] & i[6])
    f1_xxxx0 <= (~i[6])
    f1_xxxx1 <= i[6]
    f1_xxx00 <= ((~i[7]) & (~i[6]))
    f1_xxx10 <= (i[7] & (~i[6]))
    f2_11xxx <= (i[5] & i[4])
    f2_xxx0x <= (~i[2])
    f2_111xx <= ((i[5] & i[4]) & i[3])
    f2_xx01x <= ((~i[3]) & i[2])
    f2_xx00x <= ((~i[3]) & (~i[2]))
    f2_xxx1x <= i[2]
    f2_xx0xx <= (~i[3])
    f2_xxx00 <= ((~i[2]) & (~i[1]))
    rotlw_nm <= (rotlw & f0_xxxx11)
    rotlw_pass <= (rotlw & f0_xxxx00)
    rotld_pass <= rld_imi
    sh_lft_rb <= (x31 & f1_0xxxx)
    sh_lft_rb_dw <= ((x31 & f1_0xxxx) & f2_xxx1x)
    sh_rgt <= (x31 & f1_1xxxx)
    sh_rgt_rb <= (x31 & f1_1xxx0)
    sh_rgt_rb_dw <= ((x31 & f1_1xxx0) & f2_xxx1x)
    shift_imm <= (x31 & f1_xxxx1)
    sh_rb <= (x31 & f1_xxxx0)
    sh_rb_dw <= ((x31 & f1_xxxx0) & f2_xxx1x)
    sh_rb_wd <= ((x31 & f1_xxxx0) & f2_xxx0x)
    x31_sh_log_sgn <= ((x31 & f2_11xxx) & (f2_xx0xx | f2_xxx00))
    op_sgn_xtd <= (x31 & f1_111xx)
    op_sra <= (x31 & f1_110xx)
    wd_if_sh <= (x31 & f2_xxx0x)
    xtd_log <= (x31 & f2_111xx)
    sh_lft_imm_dw <= lit(0, width: 1)
    sh_lft_imm <= lit(0, width: 1)
    sh_rgt_imm_dw <= (((x31 & i[10]) & i[6]) & i[2])
    sh_rgt_imm <= ((x31 & i[10]) & i[6])
    ex1_cmp_byt <= cmp_byt
    ex1_sel_rot_log <= (((((cmp_byt | rotlw) | imm_log) | rotld) | isel) | x31_sh_log_sgn)
    ex1_zm_ins <= ((((((isel | cmp_byt) | xtd_log) | imm_log) | op_sgn_xtd) | prtyw) | prtyd)
    ex1_sh_right <= sh_rgt
    sh_word_int <= (rotlw | wd_if_sh)
    ex1_sh_word <= sh_word_int
    ex1_sgnxtd_byte <= ((op_sgn_xtd & f1_xxx01) & (~isel))
    ex1_sgnxtd_half <= ((op_sgn_xtd & f1_xxx00) & (~isel))
    ex1_sgnxtd_wd <= ((op_sgn_xtd & f1_xxx10) & (~isel))
    ex1_sra_dw <= ((op_sra & f2_xx01x) & (~isel))
    ex1_sra_wd <= ((op_sra & f2_xx00x) & (~isel))
    imm_xor_or <= f0_xxx0xx
    imm_and_or <= f0_xxxx0x
    xtd_nor <= f1_xxx11
    xtd_eqv_orc_nand <= f1_x1xx0
    xtd_nand <= f1_x1x1x
    xtd_nand_or_orc <= f1_xx1xx
    xtd_andc_xor_or <= f1_xxx01
    xtd_and_eqv_orc <= f1_xxx00
    xtd_or_orc <= f1_xx10x
    xtd_xor_or <= f1_x1xx1
    ex1_log_fcn <= mux((cmp_byt == lit(1, width: 1)), lit(9, width: 4), rf1_log_fcn)
    ex1_chk_shov_dw <= sh_rb_dw
    ex1_chk_shov_wd <= sh_rb_wd
    ex1_me_ins_b <= (~me_ins)
    sel_ins_me_lo_wd <= rotlw
    sel_ins_me_lo_dw <= (rld_cr | rld_icr)
    sel_ins_amt_lo <= ((rld_ic | rld_imi) | sh_lft_rb)
    sel_ins_amt_hi <= ((rld_ic | rld_imi) | sh_lft_rb_dw)
    sel_ins_me_hi <= (rld_cr | rld_icr)
    ex1_use_me_rb_hi <= sh_lft_rb_dw
    ex1_use_me_rb_lo <= sh_lft_rb
    ex1_use_me_ins_hi <= (((((rld_cr | rld_icr) | rld_imi) | rld_ic) | rotlw) | sh_lft_imm_dw)
    ex1_use_me_ins_lo <= (((((rld_cr | rld_icr) | rld_imi) | rld_ic) | rotlw) | sh_lft_imm)
    rld_icl <= (((rotld & (~i[4])) & (~i[3])) & (~i[2]))
    rld_icr <= (((rotld & (~i[4])) & (~i[3])) & i[2])
    rld_ic <= (((rotld & (~i[4])) & i[3]) & (~i[2]))
    rld_imi <= (((rotld & (~i[4])) & i[3]) & i[2])
    rld_cl <= ((rotld & i[4]) & (~i[1]))
    rld_cr <= ((rotld & i[4]) & i[1])
    rot_imm_mb <= (rotlw | (((rld_cl | rld_icl) | rld_ic) | rld_imi))
    ex1_use_mb_rb_lo <= sh_rgt_rb
    ex1_use_mb_rb_hi <= sh_rgt_rb_dw
    ex1_use_mb_ins_hi <= ((((((rld_cl | rld_icl) | rld_imi) | rld_ic) | rotlw) | sh_rgt_imm_dw) | wd_if_sh)
    ex1_use_mb_ins_lo <= (((((rld_cl | rld_icl) | rld_imi) | rld_ic) | rotlw) | sh_rgt_imm)
    ex1_use_rb_amt_hi <= ((rld_cr | rld_cl) | sh_rb_dw)
    ex1_use_rb_amt_lo <= (((rld_cr | rld_cl) | rotlw_nm) | sh_rb)
    rotld_en_mbgtme <= (rld_imi | rld_ic)
    ex1_mb_gt_me <= ((mb_gt_me_cmp_wd & rotlw) | (mb_gt_me_cmp_dw & rotld_en_mbgtme))
    gt5_in1 <= i[10..6]
    gt5_in0 <= (~i[5..1])
    gt6_in1 <= cat(i[5], i[10..6])
    gt6_in0 <= cat(i[1], i[15..11])
    gt5_g_b <= (~(gt5_in0 & gt5_in1))
    gt5_t_b <= (~(gt5_in0[4..1] | gt5_in1[4..1]))
    gt5_g_45 <= (~(gt5_g_b[1] & (gt5_t_b[0] | gt5_g_b[0])))
    gt5_g_23 <= (~(gt5_g_b[3] & (gt5_t_b[2] | gt5_g_b[2])))
    gt5_g_1 <= (~gt5_g_b[4])
    gt5_t_23 <= (~(gt5_t_b[2] | gt5_t_b[1]))
    gt5_t_1 <= (~gt5_t_b[3])
    mb_gt_me_cmp_wd0_b <= (~gt5_g_1)
    mb_gt_me_cmp_wd1_b <= (~(gt5_g_23 & gt5_t_1))
    mb_gt_me_cmp_wd2_b <= (~((gt5_g_45 & gt5_t_1) & gt5_t_23))
    mb_gt_me_cmp_wd <= (~((mb_gt_me_cmp_wd0_b & mb_gt_me_cmp_wd1_b) & mb_gt_me_cmp_wd2_b))
    gt6_g_b <= (~(gt6_in0 & gt6_in1))
    gt6_t_b <= (~(gt6_in0[5..1] | gt6_in1[5..1]))
    gt6_g_45 <= (~(gt6_g_b[1] & (gt6_t_b[0] | gt6_g_b[0])))
    gt6_g_23 <= (~(gt6_g_b[3] & (gt6_t_b[2] | gt6_g_b[2])))
    gt6_g_01 <= (~(gt6_g_b[5] & (gt6_t_b[4] | gt6_g_b[4])))
    gt6_t_23 <= (~(gt6_t_b[2] | gt6_t_b[1]))
    gt6_t_01 <= (~(gt6_t_b[4] | gt6_t_b[3]))
    mb_gt_me_cmp_dw0_b <= (~gt6_g_01)
    mb_gt_me_cmp_dw1_b <= (~(gt6_g_23 & gt6_t_01))
    mb_gt_me_cmp_dw2_b <= (~((gt6_g_45 & gt6_t_01) & gt6_t_23))
    mb_gt_me_cmp_dw <= (~((mb_gt_me_cmp_dw0_b & mb_gt_me_cmp_dw1_b) & mb_gt_me_cmp_dw2_b))
    _rf1_log_fcn_0_0_1 = ((((cmp_byt | (xtd_log & xtd_and_eqv_orc)) | (xtd_log & xtd_or_orc)) | (imm_log & imm_and_or)) | rotlw_pass)
    rf1_log_fcn_0_0 <= (_rf1_log_fcn_0_0_1 | rotld_pass)
    rf1_log_fcn_1_1 <= (((xtd_log & xtd_andc_xor_or) | (xtd_log & xtd_nand_or_orc)) | (imm_log & imm_xor_or))
    rf1_log_fcn_2_2 <= (((((xtd_log & xtd_xor_or) | (xtd_log & xtd_nand)) | (imm_log & imm_xor_or)) | rotlw_pass) | rotld_pass)
    rf1_log_fcn_3_3 <= (((xtd_log & xtd_nor) | (xtd_log & xtd_eqv_orc_nand)) | cmp_byt)
    rf1_log_fcn <= cat(rf1_log_fcn_3_3, rf1_log_fcn_2_2, rf1_log_fcn_1_1, rf1_log_fcn_0_0)
    me_ins_4_0 <= (((i[5..1] & sel_ins_me_lo_wd.replicate(5)) | (i[10..6] & sel_ins_me_lo_dw.replicate(5))) | ((~i[15..11]) & sel_ins_amt_lo.replicate(5)))
    me_ins_5_5 <= ((rotlw | (i[5] & sel_ins_me_hi)) | ((~i[1]) & sel_ins_amt_hi))
    me_ins <= cat(me_ins_5_5, me_ins_4_0)
    ex1_mb_ins_4_0 <= ((i[10..6] & rot_imm_mb.replicate(5)) | (i[15..11] & shift_imm.replicate(5)))
    ex1_mb_ins_5_5 <= ((((i[5] & rot_imm_mb) | (i[1] & shift_imm)) | rotlw) | wd_if_sh)
    ex1_mb_ins <= cat(ex1_mb_ins_5_5, ex1_mb_ins_4_0)
    ex1_sh_amt_4_0 <= i[15..11]
    ex1_sh_amt_5_5 <= (i[1] & (~sh_word_int))
    ex1_sh_amt <= cat(ex1_sh_amt_5_5, ex1_sh_amt_4_0)
  end
end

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
# //  Description:  LQ AXU Decode
# //
# //*****************************************************************************

# dev/verilog/work/lq_axu_dec.v:37 (fixed configuration)
class LqAxuDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_axu_dec"
  end

  input :lq_au_ex0_instr, width: 32
  input :lq_au_ex1_vld
  input :lq_au_ex1_tid
  input :lq_au_ex1_instr, width: 32
  input :lq_au_ex1_t3_p, width: 6
  output :au_lq_ex0_extload
  output :au_lq_ex0_extstore
  output :au_lq_ex0_mftgpr
  output :au_lq_ex1_ldst_v
  output :au_lq_ex1_st_v
  output :au_lq_ex1_ldst_size, width: 6
  output :au_lq_ex1_ldst_update
  output :au_lq_ex1_mftgpr
  output :au_lq_ex1_mffgpr
  output :au_lq_ex1_movedp
  output :au_lq_ex1_ldst_tag, width: 9
  output :au_lq_ex1_ldst_dimm, width: 16
  output :au_lq_ex1_ldst_indexed
  output :au_lq_ex1_ldst_forcealign
  output :au_lq_ex1_ldst_forceexcept
  output :au_lq_ex1_ldst_priv
  output :au_lq_ex1_instr_type, width: 3

  wire :tiup
  wire :tidn
  wire :pri_ex1, width: 6
  wire :sec_ex1, width: 12
  wire :isfu_dec_ex1
  wire :tv
  wire :av
  wire :bv
  wire :cv
  wire :bubble3
  wire :prebubble1
  wire :ld_st_ex1
  wire :st_ex1
  wire :indexed
  wire :update_form
  wire :forcealign
  wire :single_precision_ldst
  wire :int_word_ldst
  wire :sign_ext_ldst
  wire :ldst_extpid
  wire :io_port
  wire :io_port_ext
  wire :size, width: 6
  wire :cr_writer
  wire :mffgpr
  wire :mftgpr
  wire :fdiv_ex1
  wire :fsqrt_ex1
  wire :only_from_ucode
  wire :final_fmul_uc
  wire :only_graphics_mode
  wire :ex0_movedp_instr
  wire :ex0_mftgpr_instr
  wire :iu_au_ex1_ucode_ext, width: 3
  wire :ldst_tag_addr, width: 5
  wire :ldst_tag, width: 9
  wire :unused
  wire :tid1_tid_enc
  wire :size_2_2
  wire :size_3_3

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    au_lq_ex0_extload <= ((lq_au_ex0_instr[31..26] == lit(31, width: 6)) & (lq_au_ex0_instr[10..1] == lit(0x25f, width: 10)))
    au_lq_ex0_extstore <= ((lq_au_ex0_instr[31..26] == lit(31, width: 6)) & (lq_au_ex0_instr[10..1] == lit(0x2df, width: 10)))
    ex0_movedp_instr <= ((lq_au_ex0_instr[11] & (lq_au_ex0_instr[10..7] == lit(1, width: 4))) & (lq_au_ex0_instr[5..1] == lit(3, width: 5)))
    ex0_mftgpr_instr <= ((lq_au_ex0_instr[10..2] == lit(0x17f, width: 9)) | (lq_au_ex0_instr[10..1] == lit(0x2dd, width: 10)))
    au_lq_ex0_mftgpr <= ((lq_au_ex0_instr[31..26] == lit(31, width: 6)) & (ex0_movedp_instr | ex0_mftgpr_instr))
    pri_ex1 <= lq_au_ex1_instr[31..26]
    sec_ex1 <= lq_au_ex1_instr[11..0]
    _isfu_dec_ex1_1 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[11])
    _isfu_dec_ex1_2 = (((((_isfu_dec_ex1_1 & (~sec_ex1[10])) & (~sec_ex1[9])) & (~sec_ex1[8])) & (~sec_ex1[5])) & (~sec_ex1[4]))
    _isfu_dec_ex1_3 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[10])
    _isfu_dec_ex1_4 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[7]) & sec_ex1[6]) & sec_ex1[5])
    _isfu_dec_ex1_5 = ((((_isfu_dec_ex1_2 & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]) | ((_isfu_dec_ex1_4 & sec_ex1[4]) & sec_ex1[3]))
    _isfu_dec_ex1_6 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5])
    _isfu_dec_ex1_7 = ((((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[7]) & sec_ex1[6]) & sec_ex1[5]) & sec_ex1[4]) & sec_ex1[3])
    _isfu_dec_ex1_8 = ((_isfu_dec_ex1_5 | (((_isfu_dec_ex1_6 & sec_ex1[4]) & sec_ex1[3]) & sec_ex1[1])) | (_isfu_dec_ex1_7 & sec_ex1[2]))
    _isfu_dec_ex1_9 = (((((_isfu_dec_ex1_3 & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3])
    _isfu_dec_ex1_10 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2])
    _isfu_dec_ex1_11 = ((_isfu_dec_ex1_8 | ((_isfu_dec_ex1_9 & sec_ex1[2]) & sec_ex1[1])) | (_isfu_dec_ex1_10 & sec_ex1[1]))
    _isfu_dec_ex1_12 = (((((_isfu_dec_ex1_3 & (~sec_ex1[8])) & sec_ex1[7]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3])
    _isfu_dec_ex1_13 = ((((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[7]) & sec_ex1[5]) & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1])
    isfu_dec_ex1 <= (((_isfu_dec_ex1_11 | ((_isfu_dec_ex1_12 & sec_ex1[2]) & sec_ex1[1])) | _isfu_dec_ex1_13) | ((pri_ex1[5] & pri_ex1[4]) & (~pri_ex1[3])))
    _tv_14 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[9])
    _tv_15 = ((((((_tv_14 & (~sec_ex1[8])) & sec_ex1[7]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2])
    _tv_16 = (((((_isfu_dec_ex1_1 & (~sec_ex1[8])) & (~sec_ex1[7])) & (~sec_ex1[5])) & (~sec_ex1[4])) & (~sec_ex1[3]))
    _tv_17 = (((_tv_15 & sec_ex1[1]) | ((_tv_16 & sec_ex1[2]) & sec_ex1[1])) | (((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]))
    tv <= (_tv_17 | ((pri_ex1[5] & (~pri_ex1[3])) & (~pri_ex1[2])))
    _av_18 = (((((_isfu_dec_ex1_1 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[7]) & (~sec_ex1[5])) & (~sec_ex1[4]))
    _av_19 = ((((_av_18 & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]) | ((((_isfu_dec_ex1_3 & sec_ex1[8]) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[2]))
    av <= ((_av_19 | (((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[8]) & (~sec_ex1[4]))) | ((pri_ex1[5] & (~pri_ex1[3])) & pri_ex1[2]))
    bv <= (((_isfu_dec_ex1_3 & (~sec_ex1[6])) & (~sec_ex1[2])) | (((((_isfu_dec_ex1_3 & sec_ex1[8]) & sec_ex1[6]) & sec_ex1[4]) & sec_ex1[3]) & sec_ex1[2]))
    cv <= lit(0, width: 1)
    bubble3 <= lit(0, width: 1)
    prebubble1 <= lit(0, width: 1)
    ld_st_ex1 <= (((_isfu_dec_ex1_11 | ((_isfu_dec_ex1_12 & sec_ex1[2]) & sec_ex1[1])) | _isfu_dec_ex1_13) | ((pri_ex1[5] & pri_ex1[4]) & (~pri_ex1[3])))
    _st_ex1_20 = (((((_isfu_dec_ex1_1 & (~sec_ex1[10])) & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[7]) & (~sec_ex1[5]))
    _st_ex1_21 = ((((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[7]) & sec_ex1[6]) & sec_ex1[5]) & sec_ex1[4])
    _st_ex1_22 = (((((_st_ex1_20 & (~sec_ex1[4])) & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]) | ((_st_ex1_21 & sec_ex1[3]) & sec_ex1[2]))
    _st_ex1_23 = (((((_isfu_dec_ex1_3 & sec_ex1[8]) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5]) & (~sec_ex1[4]))
    _st_ex1_24 = ((_st_ex1_22 | (((_isfu_dec_ex1_6 & sec_ex1[4]) & sec_ex1[3]) & sec_ex1[1])) | (((_st_ex1_23 & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1]))
    _st_ex1_25 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3])
    st_ex1 <= ((_st_ex1_24 | ((_st_ex1_25 & sec_ex1[2]) & sec_ex1[1])) | (((pri_ex1[5] & pri_ex1[4]) & (~pri_ex1[3])) & pri_ex1[2]))
    _indexed_26 = ((((_isfu_dec_ex1_3 & (~sec_ex1[6])) & sec_ex1[4]) & sec_ex1[2]) | ((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[4])))
    _indexed_27 = ((((((_isfu_dec_ex1_3 & sec_ex1[7]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1])
    _indexed_28 = (((((_isfu_dec_ex1_1 & (~sec_ex1[8])) & (~sec_ex1[6])) & (~sec_ex1[5])) & (~sec_ex1[4])) & (~sec_ex1[3]))
    indexed <= (((_indexed_26 | _indexed_27) | ((_indexed_28 & sec_ex1[2]) & sec_ex1[1])) | ((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]) & (~sec_ex1[2])))
    _update_form_29 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[6]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3])
    update_form <= (((_update_form_29 & sec_ex1[2]) & sec_ex1[1]) | (((pri_ex1[5] & pri_ex1[4]) & (~pri_ex1[3])) & pri_ex1[0]))
    forcealign <= lit(0, width: 1)
    _single_precision_ldst_30 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[3]) & sec_ex1[2]) & (~sec_ex1[1])) | ((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[7])))
    single_precision_ldst <= (_single_precision_ldst_30 | ((pri_ex1[5] & (~pri_ex1[3])) & (~pri_ex1[1])))
    _int_word_ldst_31 = (((((_isfu_dec_ex1_1 & (~sec_ex1[9])) & (~sec_ex1[8])) & (~sec_ex1[5])) & (~sec_ex1[4])) & (~sec_ex1[3]))
    _int_word_ldst_32 = ((((((_tv_14 & sec_ex1[7]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1])
    _int_word_ldst_33 = ((((_int_word_ldst_31 & sec_ex1[2]) & sec_ex1[1]) | _int_word_ldst_32) | ((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]) & (~sec_ex1[2])))
    int_word_ldst <= (_int_word_ldst_33 | ((_isfu_dec_ex1_3 & (~sec_ex1[6])) & (~sec_ex1[2])))
    _sign_ext_ldst_34 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]) & (~sec_ex1[2])) & (~sec_ex1[1]))
    sign_ext_ldst <= (_sign_ext_ldst_34 | (((_tv_14 & (~sec_ex1[8])) & sec_ex1[7]) & (~sec_ex1[6])))
    _ldst_extpid_35 = (((((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5]) & sec_ex1[4])
    ldst_extpid <= (((_ldst_extpid_35 & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1])
    io_port <= (((_isfu_dec_ex1_2 & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1])
    _io_port_ext_36 = (((((_isfu_dec_ex1_1 & (~sec_ex1[10])) & (~sec_ex1[9])) & (~sec_ex1[8])) & (~sec_ex1[6])) & (~sec_ex1[5]))
    io_port_ext <= ((((_io_port_ext_36 & (~sec_ex1[4])) & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1])
    cr_writer <= (((_int_word_ldst_31 & sec_ex1[2]) & sec_ex1[1]) & sec_ex1[0])
    _mffgpr_37 = (((((_isfu_dec_ex1_1 & (~sec_ex1[10])) & (~sec_ex1[9])) & (~sec_ex1[8])) & (~sec_ex1[7])) & (~sec_ex1[5]))
    mffgpr <= (((((_mffgpr_37 & (~sec_ex1[4])) & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]) | ((_isfu_dec_ex1_4 & sec_ex1[4]) & sec_ex1[3]))
    _mftgpr_38 = (((((_isfu_dec_ex1_6 & sec_ex1[4]) & sec_ex1[3]) & (~sec_ex1[2])) & sec_ex1[1]) | ((_st_ex1_21 & sec_ex1[3]) & sec_ex1[2]))
    mftgpr <= (_mftgpr_38 | ((((_st_ex1_20 & (~sec_ex1[4])) & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]))
    fdiv_ex1 <= lit(0, width: 1)
    fsqrt_ex1 <= lit(0, width: 1)
    _only_from_ucode_39 = (((((_isfu_dec_ex1_6 & sec_ex1[4]) & sec_ex1[3]) & (~sec_ex1[2])) & sec_ex1[1]) | ((_isfu_dec_ex1_4 & sec_ex1[4]) & sec_ex1[3]))
    only_from_ucode <= (_only_from_ucode_39 | (_isfu_dec_ex1_7 & sec_ex1[2]))
    final_fmul_uc <= lit(0, width: 1)
    only_graphics_mode <= (_only_from_ucode_39 | (_isfu_dec_ex1_7 & sec_ex1[2]))
    tid1_tid_enc <= tidn
    ldst_tag <= cat(single_precision_ldst, int_word_ldst, sign_ext_ldst, lq_au_ex1_t3_p)
    _unused_40 = (((tiup | reduce_or(lq_au_ex0_instr[25..12])) | lq_au_ex0_instr[0]) | reduce_or(lq_au_ex1_instr[20..16]))
    _unused_41 = ((((((((_unused_40 | isfu_dec_ex1) | tv) | av) | bv) | cv) | bubble3) | prebubble1) | io_port_ext)
    _unused_42 = ((((((_unused_41 | cr_writer) | fdiv_ex1) | fsqrt_ex1) | only_from_ucode) | final_fmul_uc) | only_graphics_mode)
    _unused_43 = (((_unused_42 | reduce_or(iu_au_ex1_ucode_ext)) | reduce_or(ldst_tag_addr)) | reduce_or(tid1_tid_enc))
    unused <= (_unused_43 | reduce_or(lq_au_ex1_tid))
    iu_au_ex1_ucode_ext <= lit(0, width: 3)
    ldst_tag_addr <= mux((~mftgpr), lq_au_ex1_instr[25..21], lq_au_ex1_instr[15..11])
    au_lq_ex1_ldst_v <= (ld_st_ex1 & lq_au_ex1_vld)
    au_lq_ex1_st_v <= st_ex1
    au_lq_ex1_instr_type <= lit(1, width: 3)
    au_lq_ex1_mffgpr <= mffgpr
    au_lq_ex1_mftgpr <= mftgpr
    au_lq_ex1_movedp <= (io_port & ld_st_ex1)
    au_lq_ex1_ldst_size <= size
    au_lq_ex1_ldst_tag <= ldst_tag
    au_lq_ex1_ldst_dimm <= lq_au_ex1_instr[15..0]
    au_lq_ex1_ldst_indexed <= indexed
    au_lq_ex1_ldst_update <= update_form
    au_lq_ex1_ldst_forcealign <= forcealign
    au_lq_ex1_ldst_forceexcept <= lit(0, width: 1)
    au_lq_ex1_ldst_priv <= ldst_extpid
    size_2_2 <= ((_int_word_ldst_32 | ((_isfu_dec_ex1_3 & (~sec_ex1[9])) & (~sec_ex1[7]))) | ((pri_ex1[5] & (~pri_ex1[3])) & (~pri_ex1[1])))
    _size_3_3_44 = ((((_isfu_dec_ex1_3 & (~sec_ex1[6])) & sec_ex1[4]) & sec_ex1[2]) | (((_isfu_dec_ex1_3 & (~sec_ex1[9])) & sec_ex1[7]) & (~sec_ex1[4])))
    size_3_3 <= (_size_3_3_44 | ((pri_ex1[5] & (~pri_ex1[3])) & pri_ex1[1]))
    size <= cat(lit(0, width: 1), lit(0, width: 1), size_3_3, size_2_2, lit(0, width: 1), lit(0, width: 1))
  end
end

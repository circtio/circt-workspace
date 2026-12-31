# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_adc_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/lsu/rtl/lsu_adc_ctl.v:35 (fixed configuration)
class LsuAdcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_adc_ctl"
  end

  input :asi_e, width: 8
  input :asi_m, width: 8
  input :lsu_va_m, width: 9
  input :sr_inst_e
  input :pr_inst_e
  input :hpr_inst_e
  input :sr_inst_m
  input :pr_inst_m
  input :hpr_inst_m
  input :altspace_ldst_e
  input :altspace_ldst_m
  input :ld_inst_vld_m
  output :legal_asi_va_m
  output :asi_legal_e
  output :asr_legal_m
  output :asi_sync_m
  output :asi_internal_e
  output :asi_rngf_m
  output :asi_indet_m
  output :lendian_asi_m
  output :asi_sz_byte_m
  output :asi_sz_hw_m
  output :pst_asi_m
  output :asi_pst8_m
  output :asi_pst16_m
  output :asi_pst32_m
  output :asi_read_only_m
  output :asi_write_only_m
  output :quad_asi_m
  output :binit_quad_asi_m
  output :primary_asi_e
  output :secondary_asi_e
  output :real_asi_e
  output :as_if_user_asi_e
  output :as_if_priv_asi_e
  output :atomic_asi_m
  output :blk_asi_e
  output :nofault_asi_m
  output :asi_iomap_m
  output :asi_no_va_check_m

  wire :indet_m
  wire :vss
  wire :vdd

  behavior do
    _asi_iomap_m_1 = (((asi_m == lit(65, width: 8)) | (asi_m == lit(115, width: 8))) | ((asi_m == lit(69, width: 8)) & lsu_va_m[1]))
    asi_iomap_m <= (altspace_ldst_m & _asi_iomap_m_1)
    _binit_quad_asi_m_2 = ((((asi_m == lit(39, width: 8)) | (asi_m == lit(47, width: 8))) | (asi_m == lit(34, width: 8))) | (asi_m == lit(42, width: 8)))
    _binit_quad_asi_m_3 = (((_binit_quad_asi_m_2 | (asi_m == lit(35, width: 8))) | (asi_m == lit(43, width: 8))) | (asi_m == lit(226, width: 8)))
    _binit_quad_asi_m_4 = (((_binit_quad_asi_m_3 | (asi_m == lit(234, width: 8))) | (asi_m == lit(227, width: 8))) | (asi_m == lit(235, width: 8)))
    binit_quad_asi_m <= (altspace_ldst_m & _binit_quad_asi_m_4)
    _quad_asi_m_5 = (((binit_quad_asi_m | (asi_m == lit(38, width: 8))) | (asi_m == lit(46, width: 8))) | (asi_m == lit(36, width: 8)))
    quad_asi_m <= (altspace_ldst_m & (_quad_asi_m_5 | (asi_m == lit(44, width: 8))))
    _asi_legal_e_6 = (((((((~asi_e[7]) & (~asi_e[6])) & asi_e[4]) & asi_e[2]) & asi_e[1]) & (~asi_e[0])) | ((((asi_e[7] & asi_e[6]) & (~asi_e[3])) & (~asi_e[2])) & (~asi_e[1])))
    _asi_legal_e_7 = ((_asi_legal_e_6 | (((((~asi_e[7]) & asi_e[6]) & (~asi_e[5])) & (~asi_e[3])) & asi_e[0])) | (((((~asi_e[7]) & asi_e[6]) & (~asi_e[5])) & asi_e[3]) & (~asi_e[0])))
    _asi_legal_e_8 = (_asi_legal_e_7 | ((((((~asi_e[7]) & asi_e[5]) & (~asi_e[4])) & (~asi_e[3])) & asi_e[2]) & asi_e[1]))
    _asi_legal_e_9 = (_asi_legal_e_8 | ((((((~asi_e[7]) & asi_e[6]) & (~asi_e[3])) & (~asi_e[2])) & asi_e[1]) & asi_e[0]))
    _asi_legal_e_10 = (_asi_legal_e_9 | ((((((~asi_e[7]) & (~asi_e[6])) & (~asi_e[4])) & asi_e[2]) & (~asi_e[1])) & (~asi_e[0])))
    _asi_legal_e_11 = ((_asi_legal_e_10 | ((((asi_e[6] & (~asi_e[5])) & (~asi_e[2])) & asi_e[1]) & (~asi_e[0]))) | ((((asi_e[6] & (~asi_e[5])) & (~asi_e[2])) & (~asi_e[1])) & asi_e[0]))
    _asi_legal_e_12 = ((_asi_legal_e_11 | (((asi_e[6] & (~asi_e[5])) & asi_e[4]) & (~asi_e[2]))) | (((((~asi_e[7]) & (~asi_e[6])) & asi_e[5]) & (~asi_e[4])) & asi_e[1]))
    _asi_legal_e_13 = ((_asi_legal_e_12 | (((((~asi_e[7]) & (~asi_e[6])) & asi_e[5]) & (~asi_e[4])) & (~asi_e[3]))) | ((((asi_e[7] & asi_e[6]) & asi_e[4]) & (~asi_e[2])) & (~asi_e[1])))
    _asi_legal_e_14 = ((_asi_legal_e_13 | ((((asi_e[7] & asi_e[6]) & (~asi_e[4])) & (~asi_e[2])) & asi_e[1])) | (((((~asi_e[7]) & (~asi_e[6])) & asi_e[4]) & (~asi_e[2])) & (~asi_e[1])))
    _asi_legal_e_15 = ((_asi_legal_e_14 | ((((~asi_e[7]) & (~asi_e[5])) & asi_e[4]) & asi_e[2])) | (((asi_e[7] & (~asi_e[5])) & (~asi_e[4])) & (~asi_e[2])))
    _asi_legal_e_16 = (((((((~asi_e[7]) & asi_e[6]) & asi_e[4]) & (~asi_e[3])) & asi_e[2]) & (~asi_e[1])) & (~asi_e[0]))
    _asi_legal_e_17 = ((_asi_legal_e_15 | ((((asi_e[7] & asi_e[6]) & (~asi_e[5])) & (~asi_e[4])) & (~asi_e[1]))) | _asi_legal_e_16)
    _asi_legal_e_18 = (_asi_legal_e_17 | ((((((~asi_e[7]) & asi_e[6]) & asi_e[4]) & (~asi_e[3])) & (~asi_e[2])) & asi_e[1]))
    asi_legal_e <= ((_asi_legal_e_18 | (((((~asi_e[7]) & asi_e[6]) & (~asi_e[5])) & asi_e[2]) & asi_e[1])) | (~altspace_ldst_e))
    _asr_legal_m_19 = (((((hpr_inst_m & asi_m[4]) & asi_m[3]) & asi_m[2]) & asi_m[1]) | (((((~asi_m[4]) & (~asi_m[3])) & (~asi_m[2])) & (~asi_m[1])) & (~asi_m[0])))
    _asr_legal_m_20 = ((_asr_legal_m_19 | ((((sr_inst_m & asi_m[4]) & asi_m[3]) & (~asi_m[2])) & (~asi_m[0]))) | ((((~sr_inst_m) & (~hpr_inst_m)) & (~asi_m[4])) & (~asi_m[2])))
    _asr_legal_m_21 = ((_asr_legal_m_20 | ((((~sr_inst_m) & (~hpr_inst_m)) & (~asi_m[4])) & (~asi_m[3]))) | (((((sr_inst_m & (~asi_m[4])) & asi_m[3]) & asi_m[2]) & asi_m[1]) & asi_m[0]))
    _asr_legal_m_22 = ((_asr_legal_m_21 | (((((~hpr_inst_m) & (~asi_m[4])) & (~asi_m[3])) & (~asi_m[2])) & asi_m[1])) | ((((~sr_inst_m) & (~hpr_inst_m)) & (~asi_m[4])) & (~asi_m[1])))
    _asr_legal_m_23 = ((_asr_legal_m_22 | (((sr_inst_m & (~asi_m[3])) & asi_m[2]) & (~asi_m[1]))) | ((((((~pr_inst_m) & (~hpr_inst_m)) & (~asi_m[3])) & (~asi_m[2])) & asi_m[1]) & asi_m[0]))
    _asr_legal_m_24 = ((_asr_legal_m_23 | (((sr_inst_m & asi_m[4]) & (~asi_m[2])) & (~asi_m[1]))) | (((sr_inst_m & asi_m[4]) & (~asi_m[3])) & asi_m[2]))
    _asr_legal_m_25 = ((_asr_legal_m_24 | (((((~asi_m[4]) & (~asi_m[3])) & (~asi_m[2])) & asi_m[1]) & asi_m[0])) | ((pr_inst_m & (~asi_m[4])) & (~asi_m[0])))
    _asr_legal_m_26 = (_asr_legal_m_25 | (((((~hpr_inst_m) & (~asi_m[3])) & (~asi_m[2])) & (~asi_m[1])) & (~asi_m[0])))
    _asr_legal_m_27 = ((_asr_legal_m_26 | (((((~sr_inst_m) & (~asi_m[4])) & (~asi_m[3])) & (~asi_m[1])) & asi_m[0])) | (((((~asi_m[4]) & (~asi_m[3])) & asi_m[2]) & asi_m[1]) & (~asi_m[0])))
    asr_legal_m <= (_asr_legal_m_27 | (((~sr_inst_m) & (~pr_inst_m)) & (~hpr_inst_m)))
    _asi_internal_e_28 = (((((altspace_ldst_e & asi_e[5]) & asi_e[4]) & (~asi_e[2])) & asi_e[1]) | (((altspace_ldst_e & asi_e[6]) & asi_e[5]) & asi_e[2]))
    _asi_internal_e_29 = (_asi_internal_e_28 | ((((altspace_ldst_e & (~asi_e[7])) & (~asi_e[4])) & (~asi_e[1])) & asi_e[0]))
    _asi_internal_e_30 = ((_asi_internal_e_29 | (((altspace_ldst_e & asi_e[6]) & asi_e[4]) & asi_e[2])) | (((((altspace_ldst_e & asi_e[6]) & asi_e[5]) & (~asi_e[4])) & asi_e[3]) & (~asi_e[1])))
    _asi_internal_e_31 = (_asi_internal_e_30 | ((((altspace_ldst_e & (~asi_e[6])) & asi_e[4]) & (~asi_e[2])) & asi_e[1]))
    _asi_internal_e_32 = (_asi_internal_e_31 | ((((altspace_ldst_e & (~asi_e[7])) & (~asi_e[5])) & (~asi_e[4])) & asi_e[1]))
    _asi_internal_e_33 = (_asi_internal_e_32 | ((((altspace_ldst_e & (~asi_e[7])) & (~asi_e[4])) & (~asi_e[2])) & (~asi_e[1])))
    _asi_internal_e_34 = ((_asi_internal_e_33 | ((((altspace_ldst_e & asi_e[5]) & asi_e[4]) & asi_e[1]) & asi_e[0])) | (((altspace_ldst_e & asi_e[6]) & asi_e[2]) & asi_e[1]))
    _asi_internal_e_35 = ((((_asi_internal_e_34 | hpr_inst_e) | sr_inst_e) | pr_inst_e) | (((altspace_ldst_e & asi_e[7]) & (~asi_e[6])) & asi_e[5]))
    _asi_internal_e_36 = ((_asi_internal_e_35 | ((altspace_ldst_e & (~asi_e[7])) & asi_e[6])) | (((altspace_ldst_e & asi_e[7]) & (~asi_e[6])) & asi_e[4]))
    asi_internal_e <= ((_asi_internal_e_36 | (((altspace_ldst_e & asi_e[7]) & (~asi_e[6])) & asi_e[2])) | ((((altspace_ldst_e & asi_e[5]) & asi_e[4]) & asi_e[2]) & (~asi_e[1])))
    _asi_rngf_m_37 = ((((sr_inst_m & asi_m[4]) & asi_m[2]) | (((altspace_ldst_m & asi_m[3]) & asi_m[1]) & asi_m[0])) | ((((altspace_ldst_m & (~asi_m[3])) & (~asi_m[2])) & (~asi_m[1])) & asi_m[0]))
    _asi_rngf_m_38 = ((_asi_rngf_m_37 | ((altspace_ldst_m & asi_m[5]) & (~asi_m[1]))) | ((((altspace_ldst_m & (~asi_m[4])) & (~asi_m[2])) & asi_m[1]) & asi_m[0]))
    _asi_rngf_m_39 = ((_asi_rngf_m_38 | (((altspace_ldst_m & asi_m[2]) & (~asi_m[1])) & (~asi_m[0]))) | (((altspace_ldst_m & (~asi_m[4])) & asi_m[2]) & (~asi_m[1])))
    _asi_rngf_m_40 = (((_asi_rngf_m_39 | hpr_inst_m) | (((altspace_ldst_m & asi_m[4]) & (~asi_m[2])) & (~asi_m[0]))) | ((sr_inst_m & asi_m[3]) & (~asi_m[1])))
    _asi_rngf_m_41 = ((_asi_rngf_m_40 | (((pr_inst_m & (~asi_m[2])) & (~asi_m[1])) & (~asi_m[0]))) | ((altspace_ldst_m & asi_m[4]) & asi_m[3]))
    _asi_rngf_m_42 = ((_asi_rngf_m_41 | (pr_inst_m & (~asi_m[3]))) | (((altspace_ldst_m & asi_m[3]) & (~asi_m[2])) & asi_m[1]))
    _asi_rngf_m_43 = ((_asi_rngf_m_42 | ((sr_inst_m & (~asi_m[4])) & asi_m[0])) | ((sr_inst_m & asi_m[2]) & (~asi_m[1])))
    asi_rngf_m <= (_asi_rngf_m_43 | ((((altspace_ldst_m & asi_m[4]) & asi_m[2]) & asi_m[1]) & asi_m[0]))
    _indet_m_44 = ((((((altspace_ldst_m & asi_m[6]) & asi_m[4]) & (~asi_m[3])) & asi_m[2]) & (~asi_m[1])) & asi_m[0])
    _indet_m_45 = ((((((altspace_ldst_m & (~asi_m[7])) & asi_m[4]) & asi_m[3]) & (~asi_m[2])) & asi_m[1]) | _indet_m_44)
    _indet_m_46 = (_indet_m_45 | (((((altspace_ldst_m & asi_m[6]) & (~asi_m[4])) & (~asi_m[3])) & asi_m[2]) & asi_m[1]))
    _indet_m_47 = (_indet_m_46 | (((((altspace_ldst_m & (~asi_m[7])) & (~asi_m[5])) & (~asi_m[4])) & asi_m[3]) & (~asi_m[2])))
    _indet_m_48 = ((((((altspace_ldst_m & (~asi_m[7])) & asi_m[6]) & (~asi_m[5])) & asi_m[4]) & (~asi_m[2])) & asi_m[0])
    _indet_m_49 = ((_indet_m_47 | _indet_m_48) | (((((pr_inst_m & (~ld_inst_vld_m)) & asi_m[3]) & (~asi_m[2])) & (~asi_m[1])) & asi_m[0]))
    indet_m <= (_indet_m_49 | (((((altspace_ldst_m & asi_m[6]) & (~asi_m[3])) & asi_m[2]) & asi_m[1]) & (~asi_m[0])))
    _asi_indet_m_50 = ((altspace_ldst_m & (asi_m == lit(64, width: 8))) & ((lsu_va_m[4..2] == lit(5, width: 3)) | (lsu_va_m[2..1] == lit(3, width: 2))))
    asi_indet_m <= (indet_m | _asi_indet_m_50)
    _asi_sync_m_51 = (((((altspace_ldst_m & (~asi_m[7])) & asi_m[6]) & asi_m[3]) & (~asi_m[0])) | ((((altspace_ldst_m & (~asi_m[7])) & asi_m[6]) & (~asi_m[3])) & asi_m[1]))
    _asi_sync_m_52 = ((_asi_sync_m_51 | ((((altspace_ldst_m & (~asi_m[7])) & (~asi_m[4])) & (~asi_m[1])) & asi_m[0])) | hpr_inst_m)
    asi_sync_m <= (((_asi_sync_m_52 | sr_inst_m) | pr_inst_m) | (((altspace_ldst_m & (~asi_m[7])) & asi_m[6]) & asi_m[4]))
    lendian_asi_m <= (((altspace_ldst_m & (~asi_m[6])) & asi_m[3]) | ((altspace_ldst_m & asi_m[7]) & asi_m[3]))
    asi_sz_byte_m <= ((((altspace_ldst_m & asi_m[7]) & (~asi_m[5])) & asi_m[4]) & (~asi_m[1]))
    asi_sz_hw_m <= (((altspace_ldst_m & asi_m[7]) & asi_m[4]) & asi_m[1])
    pst_asi_m <= (altspace_ldst_m & (asi_m[7..4] == lit(12, width: 4)))
    asi_pst8_m <= ((((((altspace_ldst_m & asi_m[7]) & asi_m[6]) & (~asi_m[5])) & (~asi_m[4])) & (~asi_m[2])) & (~asi_m[1]))
    asi_pst16_m <= (((((altspace_ldst_m & asi_m[7]) & asi_m[6]) & (~asi_m[5])) & (~asi_m[4])) & asi_m[1])
    asi_pst32_m <= ((altspace_ldst_m & asi_m[7]) & asi_m[2])
    blk_asi_e <= (((((altspace_ldst_e & (~asi_e[6])) & (~asi_e[5])) & asi_e[2]) & asi_e[1]) | (((altspace_ldst_e & asi_e[7]) & asi_e[5]) & (~asi_e[1])))
    _atomic_asi_m_53 = (((((~asi_m[6]) & (~asi_m[5])) & (~asi_m[2])) & (~asi_m[1])) | (((~asi_m[6]) & asi_m[5]) & asi_m[4]))
    atomic_asi_m <= ((_atomic_asi_m_53 | ((((~asi_m[6]) & (~asi_m[5])) & (~asi_m[1])) & (~asi_m[0]))) | (~altspace_ldst_m))
    _primary_asi_e_54 = (((asi_e[6] & (~asi_e[0])) | (((~asi_e[5]) & asi_e[1]) & (~asi_e[0]))) | ((~asi_e[2]) & (~asi_e[0])))
    primary_asi_e <= (_primary_asi_e_54 | (~altspace_ldst_e))
    secondary_asi_e <= (((altspace_ldst_e & (~asi_e[5])) & asi_e[0]) | ((altspace_ldst_e & (~asi_e[2])) & asi_e[0]))
    real_asi_e <= ((((((altspace_ldst_e & (~asi_e[6])) & (~asi_e[4])) & asi_e[2]) & asi_e[1]) & (~asi_e[0])) | ((((altspace_ldst_e & (~asi_e[6])) & asi_e[4]) & asi_e[2]) & (~asi_e[1])))
    _as_if_user_asi_e_55 = (((((altspace_ldst_e & (~asi_e[6])) & asi_e[5]) & (~asi_e[2])) & asi_e[1]) | ((((altspace_ldst_e & (~asi_e[6])) & (~asi_e[5])) & asi_e[4]) & (~asi_e[2])))
    as_if_user_asi_e <= (_as_if_user_asi_e_55 | ((((altspace_ldst_e & (~asi_e[6])) & (~asi_e[5])) & asi_e[2]) & asi_e[1]))
    as_if_priv_asi_e <= (((altspace_ldst_e & (~asi_e[6])) & asi_e[5]) & asi_e[4])
    nofault_asi_m <= (((altspace_ldst_m & asi_m[7]) & (~asi_m[6])) & asi_m[1])
    _asi_read_only_m_56 = (((((altspace_ldst_m & asi_m[5]) & asi_m[4]) & asi_m[2]) & (~asi_m[1])) | (((altspace_ldst_m & asi_m[7]) & (~asi_m[6])) & asi_m[1]))
    _asi_read_only_m_57 = (_asi_read_only_m_56 | (((((altspace_ldst_m & (~asi_m[7])) & asi_m[4]) & asi_m[3]) & (~asi_m[2])) & asi_m[1]))
    _asi_read_only_m_58 = ((_asi_read_only_m_57 | _indet_m_48) | (((((altspace_ldst_m & (~asi_m[7])) & (~asi_m[5])) & (~asi_m[4])) & asi_m[3]) & (~asi_m[2])))
    _asi_read_only_m_59 = (_asi_read_only_m_58 | (((((altspace_ldst_m & (~asi_m[7])) & asi_m[6]) & asi_m[5]) & (~asi_m[4])) & (~asi_m[2])))
    asi_read_only_m <= (_asi_read_only_m_59 | (((((altspace_ldst_m & asi_m[6]) & asi_m[4]) & asi_m[2]) & asi_m[1]) & (~asi_m[0])))
    _asi_write_only_m_60 = (((((altspace_ldst_m & asi_m[5]) & asi_m[4]) & asi_m[1]) & asi_m[0]) | ((((altspace_ldst_m & asi_m[6]) & asi_m[5]) & (~asi_m[4])) & (~asi_m[1])))
    _asi_write_only_m_61 = (_asi_write_only_m_60 | (((((altspace_ldst_m & asi_m[6]) & asi_m[4]) & asi_m[2]) & asi_m[1]) & asi_m[0]))
    _asi_write_only_m_62 = ((((((altspace_ldst_m & asi_m[6]) & asi_m[4]) & asi_m[3]) & asi_m[2]) & (~asi_m[1])) & (~asi_m[0]))
    asi_write_only_m <= ((_asi_write_only_m_61 | _asi_write_only_m_62) | ((((altspace_ldst_m & asi_m[7]) & asi_m[6]) & (~asi_m[5])) & (~asi_m[4])))
    _asi_no_va_check_m_63 = ((((((altspace_ldst_m & asi_m[6]) & asi_m[4]) & asi_m[2]) & asi_m[1]) & asi_m[0]) | (((((altspace_ldst_m & asi_m[6]) & (~asi_m[4])) & (~asi_m[3])) & asi_m[2]) & asi_m[1]))
    _asi_no_va_check_m_64 = (_asi_no_va_check_m_63 | (((((altspace_ldst_m & (~asi_m[7])) & (~asi_m[5])) & (~asi_m[4])) & asi_m[3]) & (~asi_m[2])))
    asi_no_va_check_m <= (_asi_no_va_check_m_64 | _indet_m_48)
    _legal_asi_va_m_65 = (((((((~asi_m[6]) & asi_m[2]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & lsu_va_m[6]) & lsu_va_m[5]) & lsu_va_m[4])
    _legal_asi_va_m_66 = ((((((~asi_m[6]) & (~asi_m[2])) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_67 = (((((_legal_asi_va_m_66 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & lsu_va_m[0])
    _legal_asi_va_m_68 = ((((((asi_m[5] & (~asi_m[2])) & (~asi_m[1])) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_69 = (((((_legal_asi_va_m_68 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & lsu_va_m[1]) & (~lsu_va_m[0]))
    _legal_asi_va_m_70 = ((((((asi_m[5] & (~asi_m[4])) & asi_m[1]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_71 = ((((_legal_asi_va_m_65 & lsu_va_m[3]) | _legal_asi_va_m_67) | _legal_asi_va_m_69) | ((((_legal_asi_va_m_70 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[0])))
    _legal_asi_va_m_72 = (((((asi_m[2] & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_73 = (((((_legal_asi_va_m_72 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_74 = (((((asi_m[5] & (~asi_m[4])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_75 = ((_legal_asi_va_m_71 | _legal_asi_va_m_73) | ((((_legal_asi_va_m_74 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[1]))
    _legal_asi_va_m_76 = (((((asi_m[5] & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_77 = (((((_legal_asi_va_m_76 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_78 = (((((((~asi_m[5]) & (~asi_m[4])) & (~asi_m[2])) & (~asi_m[1])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7]))
    _legal_asi_va_m_79 = (((((_legal_asi_va_m_78 & (~lsu_va_m[6])) & (~lsu_va_m[5])) & (~lsu_va_m[3])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_80 = (((((((~asi_m[5]) & (~asi_m[2])) & (~asi_m[1])) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_81 = (((((_legal_asi_va_m_80 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[2]) & lsu_va_m[1])
    _legal_asi_va_m_82 = (((((((~asi_m[5]) & asi_m[4]) & asi_m[2]) & (~lsu_va_m[8])) & (~lsu_va_m[6])) & (~lsu_va_m[5])) & (~lsu_va_m[4]))
    _legal_asi_va_m_83 = ((((_legal_asi_va_m_75 | _legal_asi_va_m_77) | _legal_asi_va_m_79) | _legal_asi_va_m_81) | ((((_legal_asi_va_m_82 & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0])))
    _legal_asi_va_m_84 = ((((((~asi_m[4]) & (~asi_m[2])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_85 = (((((_legal_asi_va_m_84 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1]))
    _legal_asi_va_m_86 = ((((((asi_m[4] & asi_m[3]) & asi_m[1]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_87 = ((_legal_asi_va_m_83 | (_legal_asi_va_m_85 & lsu_va_m[0])) | (((_legal_asi_va_m_86 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[1])))
    _legal_asi_va_m_88 = (((((_legal_asi_va_m_84 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & lsu_va_m[1])
    _legal_asi_va_m_89 = ((_legal_asi_va_m_87 | (_legal_asi_va_m_88 & (~lsu_va_m[0]))) | (((_legal_asi_va_m_86 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[0])))
    _legal_asi_va_m_90 = (((((_legal_asi_va_m_80 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & lsu_va_m[3]) & lsu_va_m[2]) & (~lsu_va_m[1]))
    _legal_asi_va_m_91 = (((((_legal_asi_va_m_80 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & lsu_va_m[3]) & (~lsu_va_m[2])) & lsu_va_m[1])
    _legal_asi_va_m_92 = (((((((~asi_m[5]) & (~asi_m[3])) & asi_m[2]) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_93 = (((_legal_asi_va_m_89 | _legal_asi_va_m_90) | _legal_asi_va_m_91) | (((_legal_asi_va_m_92 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & lsu_va_m[3]))
    _legal_asi_va_m_94 = (((((((~asi_m[5]) & (~asi_m[3])) & asi_m[2]) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_95 = (((((_legal_asi_va_m_94 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & lsu_va_m[0])
    _legal_asi_va_m_96 = (((((asi_m[4] & (~asi_m[2])) & (~asi_m[1])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_97 = (((((_legal_asi_va_m_96 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[1]) & lsu_va_m[0])
    _legal_asi_va_m_98 = (((((asi_m[3] & (~asi_m[2])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_99 = (((((_legal_asi_va_m_98 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_100 = ((((_legal_asi_va_m_93 | _legal_asi_va_m_95) | _legal_asi_va_m_97) | _legal_asi_va_m_99) | ((((_legal_asi_va_m_92 & (~lsu_va_m[5])) & lsu_va_m[4]) & (~lsu_va_m[3])) & (~lsu_va_m[2])))
    _legal_asi_va_m_101 = (_legal_asi_va_m_100 | (((_legal_asi_va_m_92 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & lsu_va_m[2]))
    _legal_asi_va_m_102 = (((((_legal_asi_va_m_96 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[2]) & lsu_va_m[1])
    _legal_asi_va_m_103 = ((_legal_asi_va_m_101 | _legal_asi_va_m_102) | ((((_legal_asi_va_m_78 & (~lsu_va_m[6])) & (~lsu_va_m[5])) & (~lsu_va_m[3])) & (~lsu_va_m[2])))
    _legal_asi_va_m_104 = ((((((~asi_m[1]) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_105 = (((((_legal_asi_va_m_104 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_106 = ((_legal_asi_va_m_103 | _legal_asi_va_m_105) | (((_legal_asi_va_m_92 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & lsu_va_m[1]))
    _legal_asi_va_m_107 = ((((((~asi_m[5]) & (~asi_m[4])) & (~asi_m[1])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7]))
    _legal_asi_va_m_108 = (((((_legal_asi_va_m_107 & (~lsu_va_m[6])) & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[1]))
    _legal_asi_va_m_109 = ((((((~asi_m[5]) & (~asi_m[4])) & (~asi_m[2])) & (~asi_m[1])) & (~lsu_va_m[8])) & (~lsu_va_m[7]))
    _legal_asi_va_m_110 = (((((_legal_asi_va_m_109 & (~lsu_va_m[6])) & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[0]))
    _legal_asi_va_m_111 = (((((asi_m[6] & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_112 = (((((_legal_asi_va_m_111 & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_113 = ((((_legal_asi_va_m_106 | _legal_asi_va_m_108) | _legal_asi_va_m_110) | _legal_asi_va_m_112) | (((((~asi_m[3]) & asi_m[2]) & asi_m[1]) & (~lsu_va_m[8])) & (~lsu_va_m[6])))
    _legal_asi_va_m_114 = (_legal_asi_va_m_113 | ((((asi_m[4] & (~asi_m[1])) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[6])))
    _legal_asi_va_m_115 = ((_legal_asi_va_m_114 | (((asi_m[4] & (~asi_m[2])) & (~asi_m[1])) & asi_m[0])) | (((asi_m[3] & (~asi_m[2])) & (~asi_m[1])) & asi_m[0]))
    _legal_asi_va_m_116 = ((_legal_asi_va_m_115 | ((((~asi_m[4]) & (~asi_m[3])) & asi_m[2]) & asi_m[1])) | ((((~asi_m[5]) & asi_m[4]) & asi_m[1]) & asi_m[0]))
    _legal_asi_va_m_117 = ((((((asi_m[2] & asi_m[1]) & asi_m[0]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6])) & (~lsu_va_m[5]))
    _legal_asi_va_m_118 = ((((((~asi_m[4]) & (~asi_m[1])) & (~asi_m[0])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_119 = ((_legal_asi_va_m_116 | ((_legal_asi_va_m_117 & (~lsu_va_m[4])) & (~lsu_va_m[3]))) | ((((_legal_asi_va_m_118 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])))
    _legal_asi_va_m_120 = (((((((~asi_m[5]) & asi_m[4]) & (~asi_m[3])) & (~asi_m[2])) & asi_m[1]) & (~lsu_va_m[8])) & (~lsu_va_m[7]))
    _legal_asi_va_m_121 = (((((_legal_asi_va_m_120 & lsu_va_m[6]) & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[2])
    _legal_asi_va_m_122 = (((((_legal_asi_va_m_120 & lsu_va_m[6]) & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2]))
    _legal_asi_va_m_123 = ((_legal_asi_va_m_119 | ((_legal_asi_va_m_121 & (~lsu_va_m[1])) & (~lsu_va_m[0]))) | (_legal_asi_va_m_122 & lsu_va_m[0]))
    _legal_asi_va_m_124 = (((((((~asi_m[5]) & asi_m[4]) & (~asi_m[3])) & asi_m[1]) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_125 = (((((_legal_asi_va_m_124 & lsu_va_m[5]) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & lsu_va_m[2]) & (~lsu_va_m[1]))
    _legal_asi_va_m_126 = (((((_legal_asi_va_m_124 & lsu_va_m[5]) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & lsu_va_m[0])
    _legal_asi_va_m_127 = (((_legal_asi_va_m_123 | (_legal_asi_va_m_125 & (~lsu_va_m[0]))) | _legal_asi_va_m_126) | (_legal_asi_va_m_122 & lsu_va_m[1]))
    _legal_asi_va_m_128 = (((((_legal_asi_va_m_124 & lsu_va_m[5]) & (~lsu_va_m[4])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & lsu_va_m[1])
    _legal_asi_va_m_129 = (((((asi_m[3] & (~asi_m[2])) & (~asi_m[1])) & (~lsu_va_m[8])) & (~lsu_va_m[7])) & (~lsu_va_m[6]))
    _legal_asi_va_m_130 = (((((_legal_asi_va_m_129 & (~lsu_va_m[5])) & (~lsu_va_m[3])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_131 = (((((_legal_asi_va_m_129 & (~lsu_va_m[5])) & (~lsu_va_m[4])) & (~lsu_va_m[2])) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    _legal_asi_va_m_132 = ((((_legal_asi_va_m_127 | _legal_asi_va_m_128) | _legal_asi_va_m_130) | _legal_asi_va_m_131) | ((((asi_m[4] & asi_m[3]) & asi_m[2]) & asi_m[1]) & (~lsu_va_m[8])))
    legal_asi_va_m <= ((_legal_asi_va_m_132 | (((asi_m[4] & asi_m[3]) & asi_m[0]) & (~lsu_va_m[8]))) | ((((~asi_m[4]) & asi_m[3]) & (~asi_m[2])) & (~asi_m[0])))
  end
end

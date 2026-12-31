# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dec_dcd_ctl.v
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

# design/sys/iop/spc/dec/rtl/dec_dcd_ctl.v:35 (fixed configuration)
class DecDcdCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dec_dcd_ctl"
  end

  input :dec_inst_d, width: 32
  input :ded_perr_d
  input :ded_ferr_d
  output :dcd_lsu_sign_ext_d
  output :dcd_sethi_d
  output :dcd_priv_d
  output :dcd_fsrc_rs1_d
  output :dcd_fsrc_rs2_d
  output :dcd_fpdest_single_d
  output :dcd_fp_rs1_single_d
  output :dcd_fp_rs2_single_d
  output :dcd_fsrsync_d
  output :dcd_callclass_d
  output :dcd_specbr_d
  output :dcd_specfp_d
  output :dcd_tcc_d
  output :dcd_done_d
  output :dcd_retry_d
  output :dcd_load_d
  output :dcd_store_d
  output :dcd_lsdouble_d
  output :dcd_prefetch_d
  output :dcd_flush_d
  output :dcd_memstbar_d
  output :dcd_sr_d
  output :dcd_pr_d
  output :dcd_hpr_d
  output :dcd_casa_d
  output :dcd_ldstub_d
  output :dcd_alt_d
  output :dcd_alti_d
  output :dcd_swap_d
  output :dcd_lsize_d, width: 2
  output :dcd_killfgu_d
  output :dcd_exu_src_d
  output :dcd_save_restore_d
  output :dcd_sir_d
  output :dcd_stdfa_d
  output :dcd_fpdisable_d
  output :dcd_wrtick_d

  wire :priv_u
  wire :i, width: 32
  wire :casa_u
  wire :lsdouble_u
  wire :fsrc_rs1_u
  wire :fsrc_rs2_u
  wire :fpdest_single_u
  wire :fp_rs1_single_u
  wire :fp_rs2_single_u
  wire :fsrsync_u
  wire :callclass_u
  wire :specbr_u
  wire :specfp_u
  wire :tcc_u
  wire :done_u
  wire :retry_u
  wire :load_u
  wire :store_u
  wire :prefetch_u
  wire :flush_u
  wire :memstbar_u
  wire :sr_u
  wire :pr_u
  wire :hpr_u
  wire :ldstub_u
  wire :alt_u
  wire :alti_u
  wire :swap_u
  wire :lsize_u, width: 2
  wire :killfgu_u
  wire :exu_src_u
  wire :save_restore_u
  wire :sir_u
  wire :stdfa_u
  wire :fpdisable_u
  wire :wrtick_u
  wire :kill_decode_d
  wire :illegal_d
  wire :vss
  wire :vdd
  wire :lsize_u_0_0
  wire :lsize_u_1_1

  instance :spares, DecDcdCtlSpareCtlMacroFlops0Num2

  behavior do
    _priv_u_1 = (((((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[20])) & i[19]) | (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[19])) & i[18]) & i[16]))
    _priv_u_2 = ((((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[19])) & i[17]) & (~i[15])) & i[14])
    _priv_u_3 = ((((((((i[31] & (~i[30])) & i[28]) & (~i[26])) & i[25]) & i[24]) & i[23]) & (~i[22])) & (~i[21]))
    _priv_u_4 = ((((((((i[31] & (~i[30])) & i[29]) & i[27]) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19]))
    _priv_u_5 = ((((((((i[31] & (~i[30])) & i[29]) & (~i[28])) & (~i[25])) & i[24]) & i[23]) & (~i[22])) & (~i[21]))
    _priv_u_6 = (((((_priv_u_1 | _priv_u_2) | (_priv_u_3 & (~i[19]))) | _priv_u_4) | (_priv_u_5 & (~i[19]))) | ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[21]) & i[20]))
    _priv_u_7 = ((((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[19])) & i[18]) & (~i[17])) & (~i[14]))
    _priv_u_8 = ((_priv_u_6 | _priv_u_7) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[20]) & (~i[19])))
    priv_u <= (_priv_u_8 | ((((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20]) & (~i[19])))
    casa_u <= ((((i[31] & i[30]) & i[24]) & i[22]) & (~i[19]))
    lsdouble_u <= ((((i[31] & i[30]) & (~i[22])) & i[20]) & i[19])
    _fsrc_rs1_u_9 = ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[7])) & (~i[6])) | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[12])) & i[9]) & (~i[8])) & i[5]))
    _fsrc_rs1_u_10 = ((_fsrc_rs1_u_9 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[10]) & (~i[9])) & i[8])) | (((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & (~i[9])) & i[8]) & (~i[5])))
    _fsrc_rs1_u_11 = (_fsrc_rs1_u_10 | (((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[11]) & i[10]) & i[7]) & (~i[6])))
    _fsrc_rs1_u_12 = ((_fsrc_rs1_u_11 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & (~i[7])) & i[6])) | (((((((i[31] & (~i[30])) & i[20]) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]) & (~i[5])))
    _fsrc_rs1_u_13 = (_fsrc_rs1_u_12 | (((((((i[31] & (~i[30])) & (~i[22])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & i[11]))
    fsrc_rs1_u <= (_fsrc_rs1_u_13 | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[12])) & i[11]) & i[9]) & (~i[8])))
    _fsrc_rs2_u_14 = ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[8])) & i[6]) | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[9]) & (~i[7])))
    _fsrc_rs2_u_15 = ((_fsrc_rs2_u_14 | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[8]) & (~i[6]))) | (((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]))
    _fsrc_rs2_u_16 = ((_fsrc_rs2_u_15 | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[9])) & i[7])) | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])))
    fsrc_rs2_u <= (_fsrc_rs2_u_16 | (((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[11]) & (~i[10])))
    _fpdest_single_u_17 = ((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[12]) & i[7]) | ((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8]) & i[6]) & i[5]))
    _fpdest_single_u_18 = ((_fpdest_single_u_17 | ((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8]) & i[7]) & i[5])) | ((((((i[31] & (~i[30])) & (~i[20])) & (~i[13])) & (~i[11])) & i[10]) & i[5]))
    _fpdest_single_u_19 = (_fpdest_single_u_18 | (((((((i[31] & (~i[30])) & (~i[22])) & (~i[19])) & (~i[13])) & i[12]) & i[11]) & (~i[8])))
    _fpdest_single_u_20 = (_fpdest_single_u_19 | ((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[11]) & (~i[8])) & i[5]))
    _fpdest_single_u_21 = (_fpdest_single_u_20 | (((((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[20])) & i[19]) & (~i[9])) & i[5]))
    _fpdest_single_u_22 = (_fpdest_single_u_21 | (((((((i[31] & (~i[30])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & (~i[10])) & i[5]))
    fpdest_single_u <= ((_fpdest_single_u_22 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & i[10]) & i[5])) | ((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[19])))
    _fp_rs1_single_u_23 = ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[9]) & (~i[8])) & (~i[7])) & i[5]) | (((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[7])) & (~i[6])))
    _fp_rs1_single_u_24 = (_fp_rs1_single_u_23 | (((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & i[9]) & (~i[8])) & i[5]))
    _fp_rs1_single_u_25 = (_fp_rs1_single_u_24 | (((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[10]) & (~i[9])) & i[8]) & i[5]))
    _fp_rs1_single_u_26 = (_fp_rs1_single_u_25 | (((((((i[31] & (~i[30])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & i[11]) & i[5]))
    _fp_rs1_single_u_27 = (_fp_rs1_single_u_26 | ((((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[11]) & i[10]) & i[7]) & (~i[6])) & i[5]))
    _fp_rs1_single_u_28 = ((_fp_rs1_single_u_27 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[7])) & i[6]) & i[5])) | (((((((i[31] & (~i[30])) & (~i[13])) & (~i[12])) & i[9]) & (~i[8])) & (~i[6])) & i[5]))
    fp_rs1_single_u <= (_fp_rs1_single_u_28 | ((((i[31] & i[30]) & i[24]) & (~i[21])) & (~i[19])))
    _fp_rs2_single_u_29 = (((((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[12]) & i[11]) & (~i[6])) | (((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & (~i[8])) & (~i[7])) & i[6]) & i[5]))
    _fp_rs2_single_u_30 = ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & (~i[8])) & i[7]) & (~i[6])) & i[5])
    _fp_rs2_single_u_31 = ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & i[8]) & (~i[7])) & (~i[6]))
    _fp_rs2_single_u_32 = (((_fp_rs2_single_u_29 | _fp_rs2_single_u_30) | _fp_rs2_single_u_31) | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[9])) & i[7]) & i[5]))
    _fp_rs2_single_u_33 = ((_fp_rs2_single_u_32 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[8])) & i[6]) & i[5])) | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[8]) & (~i[6])) & i[5]))
    _fp_rs2_single_u_34 = ((_fp_rs2_single_u_33 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[9]) & (~i[7])) & i[5])) | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[10])) & i[5]))
    _fp_rs2_single_u_35 = ((_fp_rs2_single_u_34 | ((((((i[31] & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])) & i[5])) | ((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[19])))
    fp_rs2_single_u <= (_fp_rs2_single_u_35 | ((((((i[31] & i[30]) & (~i[25])) & i[24]) & (~i[22])) & i[21]) & (~i[20])))
    fsrsync_u <= ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[9]) & i[8]) & i[7]) & (~i[5])) | (((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[20])) & i[19]))
    callclass_u <= (((((i[24] & i[23]) & i[22]) & (~i[21])) & (~i[20])) | ((~i[31]) & i[30]))
    specbr_u <= ((((~i[31]) & (~i[30])) & i[22]) | (((~i[31]) & (~i[30])) & i[23]))
    _specfp_u_36 = (((((i[31] & (~i[30])) & (~i[13])) & i[12]) & i[5]) | ((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[9]))
    specfp_u <= ((_specfp_u_36 | ((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[11])) | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])))
    tcc_u <= (((((((~i[30]) & i[24]) & i[23]) & i[22]) & (~i[21])) & i[20]) & (~i[19]))
    done_u <= (((((((~i[30]) & (~i[25])) & i[24]) & i[23]) & i[22]) & i[21]) & i[20])
    retry_u <= (((((((~i[30]) & i[25]) & i[24]) & i[23]) & i[22]) & i[21]) & i[20])
    _load_u_37 = (((((((i[31] & i[24]) & (~i[23])) & i[22]) & i[20]) & (~i[19])) & i[16]) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[17])) & i[16]))
    _load_u_38 = ((_load_u_37 | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & i[19])) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[19])) & (~i[16])))
    load_u <= (((_load_u_38 | (((i[31] & i[30]) & i[24]) & i[22])) | (((i[31] & i[30]) & i[22]) & i[19])) | ((i[31] & i[30]) & (~i[21])))
    _store_u_39 = ((((((((i[31] & (~i[30])) & (~i[26])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19])) | (((i[31] & i[30]) & i[21]) & (~i[19])))
    _store_u_40 = (_store_u_39 | (((((((i[31] & (~i[30])) & (~i[28])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19])))
    _store_u_41 = ((_store_u_40 | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20])) | (((i[31] & i[30]) & (~i[22])) & i[21]))
    store_u <= (_store_u_41 | (((i[31] & i[30]) & (~i[24])) & i[21]))
    prefetch_u <= ((((i[31] & i[30]) & i[24]) & i[22]) & i[19])
    flush_u <= ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[20]) & i[19])
    _memstbar_u_42 = ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[1]) | (((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[5]))
    memstbar_u <= (_memstbar_u_42 | (((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[6]))
    _sr_u_43 = ((((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & (~i[19])) & (~i[17])) | (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & (~i[19])) & (~i[16])))
    _sr_u_44 = ((((((((i[31] & (~i[30])) & (~i[28])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[20])) & (~i[19]))
    _sr_u_45 = ((((((((i[31] & (~i[30])) & (~i[27])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[20])) & (~i[19]))
    sr_u <= ((_sr_u_43 | _sr_u_44) | _sr_u_45)
    pr_u <= (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[20]) & (~i[19])) | ((((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20]) & (~i[19])))
    hpr_u <= (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & i[19]) | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[20]) & i[19]))
    ldstub_u <= (((((i[31] & i[30]) & (~i[24])) & i[22]) & i[21]) & (~i[20]))
    alt_u <= (((i[31] & i[30]) & i[23]) & (~i[13]))
    alti_u <= (((i[31] & i[30]) & i[23]) & i[13])
    swap_u <= (((((i[31] & i[30]) & i[22]) & i[21]) & i[20]) & i[19])
    killfgu_u <= (((((i[31] & (~i[30])) & (~i[13])) & (~i[10])) & i[9]) & i[8])
    _exu_src_u_46 = (((((((i[31] & i[24]) & (~i[23])) & i[22]) & i[21]) & i[20]) & (~i[19])) | (((((((i[31] & (~i[30])) & i[24]) & (~i[23])) & (~i[22])) & i[21]) & (~i[20])) & (~i[19])))
    _exu_src_u_47 = ((_exu_src_u_46 | ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[21]) & (~i[20]))) | (((((i[31] & (~i[30])) & i[22]) & i[21]) & (~i[20])) & i[19]))
    exu_src_u <= ((_exu_src_u_47 | ((((i[31] & (~i[30])) & (~i[24])) & i[22]) & i[20])) | ((((i[31] & (~i[30])) & (~i[24])) & i[22]) & i[19]))
    save_restore_u <= ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[21]) & (~i[20]))
    sir_u <= ((((((((i[31] & (~i[30])) & i[28]) & i[26]) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[20]))
    stdfa_u <= ((((((i[31] & i[24]) & i[23]) & i[21]) & i[20]) & i[19]) & (~i[13]))
    _fpdisable_u_48 = (((((((((~i[30]) & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & (~i[19])) & i[18]) & (~i[16]))
    _fpdisable_u_49 = ((((((i[31] & (~i[30])) & (~i[13])) & i[12]) & i[5]) | (_fpdisable_u_48 & i[15])) | ((((((((~i[30]) & i[29]) & (~i[27])) & i[26]) & i[24]) & i[23]) & (~i[22])) & (~i[20])))
    _fpdisable_u_50 = ((_fpdisable_u_49 | ((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8])) | ((((i[31] & i[24]) & (~i[22])) & (~i[13])) & i[11]))
    _fpdisable_u_51 = ((_fpdisable_u_50 | ((((i[31] & i[24]) & (~i[22])) & (~i[13])) & i[10])) | ((((((((~i[30]) & i[24]) & (~i[23])) & i[22]) & i[21]) & (~i[20])) & (~i[19])) & (~i[18])))
    _fpdisable_u_52 = ((_fpdisable_u_51 | ((((((~i[30]) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20]))) | (((i[31] & i[30]) & i[24]) & (~i[22])))
    fpdisable_u <= ((_fpdisable_u_52 | ((((~i[31]) & (~i[30])) & i[24]) & i[22])) | ((((~i[31]) & (~i[30])) & i[24]) & i[23]))
    _wrtick_u_53 = ((((((((i[31] & (~i[30])) & i[28]) & (~i[25])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[20]))
    _wrtick_u_54 = ((((((((i[31] & (~i[30])) & (~i[29])) & i[27]) & (~i[26])) & i[24]) & i[23]) & (~i[22])) & (~i[21]))
    wrtick_u <= (_wrtick_u_53 | ((_wrtick_u_54 & (~i[20])) & (~i[19])))
    kill_decode_d <= ((illegal_d | ded_perr_d) | ded_ferr_d)
    dcd_priv_d <= (priv_u & (~kill_decode_d))
    dcd_fsrc_rs1_d <= (fsrc_rs1_u & (~kill_decode_d))
    dcd_fsrc_rs2_d <= (fsrc_rs2_u & (~kill_decode_d))
    dcd_fpdest_single_d <= (fpdest_single_u & (~kill_decode_d))
    dcd_fp_rs1_single_d <= (fp_rs1_single_u & (~kill_decode_d))
    dcd_fp_rs2_single_d <= (fp_rs2_single_u & (~kill_decode_d))
    dcd_fsrsync_d <= (fsrsync_u & (~kill_decode_d))
    dcd_callclass_d <= (callclass_u & (~kill_decode_d))
    dcd_specbr_d <= (specbr_u & (~kill_decode_d))
    dcd_specfp_d <= (specfp_u & (~kill_decode_d))
    dcd_tcc_d <= (tcc_u & (~kill_decode_d))
    dcd_done_d <= (done_u & (~kill_decode_d))
    dcd_retry_d <= (retry_u & (~kill_decode_d))
    dcd_load_d <= (load_u & (~kill_decode_d))
    dcd_store_d <= (store_u & (~kill_decode_d))
    dcd_lsdouble_d <= (lsdouble_u & (~kill_decode_d))
    dcd_prefetch_d <= (prefetch_u & (~kill_decode_d))
    dcd_flush_d <= (flush_u & (~kill_decode_d))
    dcd_memstbar_d <= (memstbar_u & (~kill_decode_d))
    dcd_sr_d <= (sr_u & (~kill_decode_d))
    dcd_pr_d <= (pr_u & (~kill_decode_d))
    dcd_hpr_d <= (hpr_u & (~kill_decode_d))
    dcd_casa_d <= (casa_u & (~kill_decode_d))
    dcd_ldstub_d <= (ldstub_u & (~kill_decode_d))
    dcd_alt_d <= (alt_u & (~kill_decode_d))
    dcd_alti_d <= (alti_u & (~kill_decode_d))
    dcd_swap_d <= (swap_u & (~kill_decode_d))
    dcd_lsize_d <= (lsize_u & (~kill_decode_d).replicate(2))
    dcd_killfgu_d <= (killfgu_u & (~kill_decode_d))
    dcd_exu_src_d <= (exu_src_u & (~kill_decode_d))
    dcd_save_restore_d <= (save_restore_u & (~kill_decode_d))
    dcd_sir_d <= (sir_u & (~kill_decode_d))
    dcd_stdfa_d <= (stdfa_u & (~kill_decode_d))
    dcd_fpdisable_d <= (fpdisable_u & (~kill_decode_d))
    dcd_wrtick_d <= (wrtick_u & (~kill_decode_d))
    dcd_sethi_d <= ((((((~i[31]) & (~i[30])) & i[24]) & (~i[23])) & (~i[22])) & (i[21..0] == lit(0x3f0, width: 22)))
    i <= dec_inst_d
    illegal_d <= (((((~i[31]) & (~i[30])) & (~i[24])) & (~i[23])) & (~i[22]))
    dcd_lsu_sign_ext_d <= (i[22] & (~i[21]))
    lsize_u_0_0 <= (((((i[20] & (~i[19])) | (~i[30])) | ((i[25] & i[24]) & i[19])) | ((~i[22]) & i[20])) | ((~i[21]) & i[20]))
    lsize_u_1_1 <= (((((i[22] & i[21]) & (~i[19])) | i[24]) | (i[20] & i[19])) | ((~i[20]) & (~i[19])))
    lsize_u <= cat(lsize_u_1_1, lsize_u_0_0)
  end
end

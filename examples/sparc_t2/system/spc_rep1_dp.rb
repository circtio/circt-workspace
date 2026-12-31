# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_rep1_dp.v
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

# design/sys/iop/spc/rtl/spc_rep1_dp.v:35 (fixed configuration)
class SpcRep1Dp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_rep1_dp"
  end

  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  output :exu_address0_e_rep0, width: 48
  output :exu_address1_e_rep0, width: 48
  output :exu_address0_e_rep01, width: 48
  output :exu_address1_e_rep01, width: 48
  input :fgu_exu_result_fx5, width: 64
  output :fgu_exu_result_fx5_rep0, width: 64
  output :fgu_exu_result_fx5_rep1, width: 64
  input :lsu_exu_ld_data_b, width: 64
  output :lsu_exu_ld_data_b_rep00, width: 64
  output :lsu_exu_ld_data_b_rep01, width: 64
  input :fgu_cecc_fx2
  input :fgu_uecc_fx2
  output :fgu_cecc_fx2_rep1
  output :fgu_uecc_fx2_rep1
  input :pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_aclk_wmr
  input :lb_scan_en
  input :scan_in, width: 2
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :rst_wmr_protect
  input :dmo_dcmuxctl
  input :hver_mask_minor_rev, width: 4
  output :scan_out, width: 2
  input :tcu_shscan_pce_ov
  input :tcu_shscan_aclk
  input :tcu_shscan_bclk
  input :tcu_shscan_scan_in
  input :tcu_shscan_scan_en
  output :spc_shscan_scan_out
  input :cluster_arst_l
  input :tcu_spc_mbist_scan_in
  input :tcu_spc_mbist_start_ff
  output :spc_mbist_fail
  output :spc_mbist_done
  output :spc_tcu_mbist_scan_out
  input :tcu_spc_lbist_start
  input :tcu_spc_lbist_scan_in
  input :tcu_spc_lbist_pgm
  input :tcu_spc_test_mode
  output :spc_tcu_lbist_done
  output :spc_tcu_lbist_scan_out
  output :scan_in_buf, width: 2
  output :tcu_pce_ov_buf
  output :tcu_aclk_buf
  output :tcu_bclk_buf
  output :tcu_dectest_buf
  output :tcu_muxtest_buf
  output :tcu_scan_en_buf
  output :tcu_array_wr_inhibit_buf
  output :tcu_se_scancollar_in_buf
  output :tcu_se_scancollar_out_buf
  output :rst_wmr_protect_buf
  output :dmo_dcmuxctl_buf
  output :hver_mask_minor_rev_buf, width: 4
  input :scan_out_buf, width: 2
  output :tcu_shscan_pce_ov_buf
  output :tcu_shscan_aclk_buf
  output :tcu_shscan_bclk_buf
  output :tcu_shscan_scan_in_buf
  output :tcu_shscan_scan_en_buf
  input :spc_shscan_scan_out_buf
  output :cluster_arst_l_buf
  output :tcu_spc_mbist_scan_in_buf
  output :tcu_spc_mbist_start_buf0
  input :spc_mbist_fail_ff
  input :spc_mbist_done_ff
  input :spc_tcu_mbist_scan_out_buf
  output :tcu_spc_lbist_start_buf
  output :tcu_spc_lbist_scan_in_buf
  output :tcu_spc_lbist_pgm_buf
  output :tcu_spc_test_mode_buf
  input :lb_lbist_done
  input :spc_tcu_lbist_scan_out_buf
  input :ftu_instr_0_c, width: 33
  input :ftu_instr_1_c, width: 33
  input :ftu_instr_2_c, width: 33
  input :ftu_instr_3_c, width: 33
  input :ftu_instr_exceptions_c, width: 5
  output :ftu_instr_0_c_rep0, width: 33
  output :ftu_instr_0_c_rep1, width: 33
  output :ftu_instr_0_c_rep2, width: 33
  output :ftu_instr_0_c_rep3, width: 33
  output :ftu_instr_1_c_rep0, width: 33
  output :ftu_instr_1_c_rep1, width: 33
  output :ftu_instr_1_c_rep2, width: 33
  output :ftu_instr_1_c_rep3, width: 33
  output :ftu_instr_2_c_rep0, width: 33
  output :ftu_instr_2_c_rep1, width: 33
  output :ftu_instr_2_c_rep2, width: 33
  output :ftu_instr_2_c_rep3, width: 33
  output :ftu_instr_3_c_rep0, width: 33
  output :ftu_instr_3_c_rep1, width: 33
  output :ftu_instr_3_c_rep2, width: 33
  output :ftu_instr_3_c_rep3, width: 33
  output :ftu_instr_0_exceptions_c_rep0, width: 5
  output :ftu_instr_0_exceptions_c_rep1, width: 5
  output :ftu_instr_0_exceptions_c_rep2, width: 5
  output :ftu_instr_0_exceptions_c_rep3, width: 5
  output :ftu_instr_1_exceptions_c_rep0, width: 5
  output :ftu_instr_1_exceptions_c_rep1, width: 5
  output :ftu_instr_1_exceptions_c_rep2, width: 5
  output :ftu_instr_1_exceptions_c_rep3, width: 5
  output :ftu_instr_2_exceptions_c_rep0, width: 5
  output :ftu_instr_2_exceptions_c_rep1, width: 5
  output :ftu_instr_2_exceptions_c_rep2, width: 5
  output :ftu_instr_2_exceptions_c_rep3, width: 5
  output :ftu_instr_3_exceptions_c_rep0, width: 5
  output :ftu_instr_3_exceptions_c_rep1, width: 5
  output :ftu_instr_3_exceptions_c_rep2, width: 5
  output :ftu_instr_3_exceptions_c_rep3, width: 5
  output :pce_ov_tl
  output :spc_aclk_tl
  output :spc_bclk_tl
  output :spc_aclk_wmr_tl
  output :lb_scan_en_tl
  output :pce_ov_tr
  output :spc_aclk_tr
  output :spc_bclk_tr
  output :spc_aclk_wmr_tr
  output :lb_scan_en_tr
  output :pce_ov_bl
  output :spc_aclk_bl
  output :spc_bclk_bl
  output :spc_aclk_wmr_bl
  output :lb_scan_en_bl
  output :pce_ov_br
  output :spc_aclk_br
  output :spc_bclk_br
  output :spc_aclk_wmr_br
  output :lb_scan_en_br
  input :dec_spu_grant_d
  output :dec_spu_grant_d_rep0

  wire :fgu_cecc_fx2_rep0
  wire :fgu_uecc_fx2_rep0
  wire :chip_io_rep0_din, width: 37
  wire :chip_io_rep0_dout, width: 37
  wire :hf_tl_rep0_din, width: 5
  wire :hf_tl_rep0_dout, width: 5
  wire :hf_tr_rep0_din, width: 5
  wire :hf_tr_rep0_dout, width: 5
  wire :hf_br_rep0_din, width: 5
  wire :hf_br_rep0_dout, width: 5
  wire :hf_bl_rep0_din, width: 5
  wire :hf_bl_rep0_dout, width: 5
  wire :ftu_instr_0_rep0_din, width: 38
  wire :ftu_instr_0_rep0_dout, width: 38
  wire :ftu_instr_0_rep1_din, width: 38
  wire :ftu_instr_0_rep1_dout, width: 38
  wire :ftu_instr_0_rep2_din, width: 38
  wire :ftu_instr_0_rep2_dout, width: 38
  wire :ftu_instr_0_rep3_din, width: 38
  wire :ftu_instr_0_rep3_dout, width: 38
  wire :ftu_instr_1_rep0_din, width: 38
  wire :ftu_instr_1_rep0_dout, width: 38
  wire :ftu_instr_1_rep1_din, width: 38
  wire :ftu_instr_1_rep1_dout, width: 38
  wire :ftu_instr_1_rep2_din, width: 38
  wire :ftu_instr_1_rep2_dout, width: 38
  wire :ftu_instr_1_rep3_din, width: 38
  wire :ftu_instr_1_rep3_dout, width: 38
  wire :ftu_instr_2_rep0_din, width: 38
  wire :ftu_instr_2_rep0_dout, width: 38
  wire :ftu_instr_2_rep1_din, width: 38
  wire :ftu_instr_2_rep1_dout, width: 38
  wire :ftu_instr_2_rep2_din, width: 38
  wire :ftu_instr_2_rep2_dout, width: 38
  wire :ftu_instr_2_rep3_din, width: 38
  wire :ftu_instr_2_rep3_dout, width: 38
  wire :ftu_instr_3_rep0_din, width: 38
  wire :ftu_instr_3_rep0_dout, width: 38
  wire :ftu_instr_3_rep1_din, width: 38
  wire :ftu_instr_3_rep1_dout, width: 38
  wire :ftu_instr_3_rep2_din, width: 38
  wire :ftu_instr_3_rep2_dout, width: 38
  wire :ftu_instr_3_rep3_din, width: 38
  wire :ftu_instr_3_rep3_dout, width: 38
  wire :i_exu_address0_e_rep0_dout, width: 48
  wire :i_exu_address0_e_rep01_dout, width: 48
  wire :i_exu_address1_e_rep0_dout, width: 48
  wire :i_exu_address1_e_rep01_dout, width: 48
  wire :i_fgu_exu_result_fx5_rep0a_din, width: 32
  wire :i_fgu_exu_result_fx5_rep0a_dout, width: 32
  wire :i_fgu_exu_result_fx5_rep0b_din, width: 32
  wire :i_fgu_exu_result_fx5_rep0b_dout, width: 32
  wire :i_fgu_exu_result_fx5_rep1a_din, width: 32
  wire :i_fgu_exu_result_fx5_rep1a_dout, width: 32
  wire :i_fgu_exu_result_fx5_rep1b_din, width: 32
  wire :i_fgu_exu_result_fx5_rep1b_dout, width: 32
  wire :i_lsu_exu_ld_data_rep00_dout, width: 64
  wire :i_lsu_exu_ld_data_rep01_dout, width: 64
  wire :i_fgu_ecc_fx2_rep0_din, width: 2
  wire :i_fgu_ecc_fx2_rep0_dout, width: 2
  wire :i_fgu_ecc_fx2_rep1_din, width: 2
  wire :i_fgu_ecc_fx2_rep1_dout, width: 2

  instance :chip_io_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneVertical1Width37
  port :chip_io_rep0_din => [:chip_io_rep0, :din]
  port [:chip_io_rep0, :dout] => :chip_io_rep0_dout

  instance :spu_grant_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth1
  port :dec_spu_grant_d => [:spu_grant_rep0, :din]
  port [:spu_grant_rep0, :dout] => :dec_spu_grant_d_rep0

  instance :hf_tl_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth5
  port :hf_tl_rep0_din => [:hf_tl_rep0, :din]
  port [:hf_tl_rep0, :dout] => :hf_tl_rep0_dout

  instance :hf_tr_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth5
  port :hf_tr_rep0_din => [:hf_tr_rep0, :din]
  port [:hf_tr_rep0, :dout] => :hf_tr_rep0_dout

  instance :hf_br_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth5
  port :hf_br_rep0_din => [:hf_br_rep0, :din]
  port [:hf_br_rep0, :dout] => :hf_br_rep0_dout

  instance :hf_bl_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth5
  port :hf_bl_rep0_din => [:hf_bl_rep0, :din]
  port [:hf_bl_rep0, :dout] => :hf_bl_rep0_dout

  instance :ftu_instr_0_rep0, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_0_rep0_din => [:ftu_instr_0_rep0, :din]
  port [:ftu_instr_0_rep0, :dout] => :ftu_instr_0_rep0_dout

  instance :ftu_instr_0_rep1, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_0_rep1_din => [:ftu_instr_0_rep1, :din]
  port [:ftu_instr_0_rep1, :dout] => :ftu_instr_0_rep1_dout

  instance :ftu_instr_0_rep2, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_0_rep2_din => [:ftu_instr_0_rep2, :din]
  port [:ftu_instr_0_rep2, :dout] => :ftu_instr_0_rep2_dout

  instance :ftu_instr_0_rep3, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_0_rep3_din => [:ftu_instr_0_rep3, :din]
  port [:ftu_instr_0_rep3, :dout] => :ftu_instr_0_rep3_dout

  instance :ftu_instr_1_rep0, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_1_rep0_din => [:ftu_instr_1_rep0, :din]
  port [:ftu_instr_1_rep0, :dout] => :ftu_instr_1_rep0_dout

  instance :ftu_instr_1_rep1, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_1_rep1_din => [:ftu_instr_1_rep1, :din]
  port [:ftu_instr_1_rep1, :dout] => :ftu_instr_1_rep1_dout

  instance :ftu_instr_1_rep2, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_1_rep2_din => [:ftu_instr_1_rep2, :din]
  port [:ftu_instr_1_rep2, :dout] => :ftu_instr_1_rep2_dout

  instance :ftu_instr_1_rep3, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_1_rep3_din => [:ftu_instr_1_rep3, :din]
  port [:ftu_instr_1_rep3, :dout] => :ftu_instr_1_rep3_dout

  instance :ftu_instr_2_rep0, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_2_rep0_din => [:ftu_instr_2_rep0, :din]
  port [:ftu_instr_2_rep0, :dout] => :ftu_instr_2_rep0_dout

  instance :ftu_instr_2_rep1, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_2_rep1_din => [:ftu_instr_2_rep1, :din]
  port [:ftu_instr_2_rep1, :dout] => :ftu_instr_2_rep1_dout

  instance :ftu_instr_2_rep2, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_2_rep2_din => [:ftu_instr_2_rep2, :din]
  port [:ftu_instr_2_rep2, :dout] => :ftu_instr_2_rep2_dout

  instance :ftu_instr_2_rep3, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_2_rep3_din => [:ftu_instr_2_rep3, :din]
  port [:ftu_instr_2_rep3, :dout] => :ftu_instr_2_rep3_dout

  instance :ftu_instr_3_rep0, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_3_rep0_din => [:ftu_instr_3_rep0, :din]
  port [:ftu_instr_3_rep0, :dout] => :ftu_instr_3_rep0_dout

  instance :ftu_instr_3_rep1, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_3_rep1_din => [:ftu_instr_3_rep1, :din]
  port [:ftu_instr_3_rep1, :dout] => :ftu_instr_3_rep1_dout

  instance :ftu_instr_3_rep2, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_3_rep2_din => [:ftu_instr_3_rep2, :din]
  port [:ftu_instr_3_rep2, :dout] => :ftu_instr_3_rep2_dout

  instance :ftu_instr_3_rep3, SpcRep1DpbuffMacroDbuff48xRep1Stack38cWidth38
  port :ftu_instr_3_rep3_din => [:ftu_instr_3_rep3, :din]
  port [:ftu_instr_3_rep3, :dout] => :ftu_instr_3_rep3_dout

  instance :i_exu_address0_e_rep0, SpcRep1DpbuffMacroDbuff32xRep1Stack64cWidth48
  port :exu_address0_e => [:i_exu_address0_e_rep0, :din]
  port [:i_exu_address0_e_rep0, :dout] => :i_exu_address0_e_rep0_dout

  instance :i_exu_address0_e_rep01, SpcRep1DpbuffMacroDbuff32xRep1Stack50cWidth48
  port :exu_address0_e_rep0 => [:i_exu_address0_e_rep01, :din]
  port [:i_exu_address0_e_rep01, :dout] => :i_exu_address0_e_rep01_dout

  instance :i_exu_address1_e_rep0, SpcRep1DpbuffMacroDbuff32xRep1Stack64cWidth48
  port :exu_address1_e => [:i_exu_address1_e_rep0, :din]
  port [:i_exu_address1_e_rep0, :dout] => :i_exu_address1_e_rep0_dout

  instance :i_exu_address1_e_rep01, SpcRep1DpbuffMacroDbuff32xRep1Stack50cWidth48
  port :exu_address1_e_rep0 => [:i_exu_address1_e_rep01, :din]
  port [:i_exu_address1_e_rep01, :dout] => :i_exu_address1_e_rep01_dout

  instance :i_fgu_exu_result_fx5_rep0a, SpcRep1DpbuffMacroDbuff32xRep1StackNoneTopLsbVertical1Width32
  port :i_fgu_exu_result_fx5_rep0a_din => [:i_fgu_exu_result_fx5_rep0a, :din]
  port [:i_fgu_exu_result_fx5_rep0a, :dout] => :i_fgu_exu_result_fx5_rep0a_dout

  instance :i_fgu_exu_result_fx5_rep0b, SpcRep1DpbuffMacroDbuff32xRep1StackNoneTopLsbVertical1Width32
  port :i_fgu_exu_result_fx5_rep0b_din => [:i_fgu_exu_result_fx5_rep0b, :din]
  port [:i_fgu_exu_result_fx5_rep0b, :dout] => :i_fgu_exu_result_fx5_rep0b_dout

  instance :i_fgu_exu_result_fx5_rep1a, SpcRep1DpbuffMacroDbuff16xRep1StackNoneTopLsbVertical1Width32
  port :i_fgu_exu_result_fx5_rep1a_din => [:i_fgu_exu_result_fx5_rep1a, :din]
  port [:i_fgu_exu_result_fx5_rep1a, :dout] => :i_fgu_exu_result_fx5_rep1a_dout

  instance :i_fgu_exu_result_fx5_rep1b, SpcRep1DpbuffMacroDbuff16xRep1StackNoneTopLsbVertical1Width32
  port :i_fgu_exu_result_fx5_rep1b_din => [:i_fgu_exu_result_fx5_rep1b, :din]
  port [:i_fgu_exu_result_fx5_rep1b, :dout] => :i_fgu_exu_result_fx5_rep1b_dout

  instance :i_lsu_exu_ld_data_rep00, SpcRep1DpbuffMacroDbuff16xRep1Stack72cWidth64
  port :lsu_exu_ld_data_b => [:i_lsu_exu_ld_data_rep00, :din]
  port [:i_lsu_exu_ld_data_rep00, :dout] => :i_lsu_exu_ld_data_rep00_dout

  instance :i_lsu_exu_ld_data_rep01, SpcRep1DpbuffMacroDbuff16xRep1Stack72cWidth64
  port :lsu_exu_ld_data_b => [:i_lsu_exu_ld_data_rep01, :din]
  port [:i_lsu_exu_ld_data_rep01, :dout] => :i_lsu_exu_ld_data_rep01_dout

  instance :i_fgu_ecc_fx2_rep0, SpcRep1DpbuffMacroDbuff32xRep1StackNoneWidth2
  port :i_fgu_ecc_fx2_rep0_din => [:i_fgu_ecc_fx2_rep0, :din]
  port [:i_fgu_ecc_fx2_rep0, :dout] => :i_fgu_ecc_fx2_rep0_dout

  instance :i_fgu_ecc_fx2_rep1, SpcRep1DpbuffMacroDbuff32xRep1StackNoneVertical1Width2
  port :i_fgu_ecc_fx2_rep1_din => [:i_fgu_ecc_fx2_rep1, :din]
  port [:i_fgu_ecc_fx2_rep1, :dout] => :i_fgu_ecc_fx2_rep1_dout

  behavior do
    chip_io_rep0_din <= cat(
      scan_in, tcu_pce_ov, tcu_aclk, tcu_bclk, tcu_dectest, tcu_muxtest, tcu_scan_en,
      tcu_array_wr_inhibit, tcu_se_scancollar_in, tcu_se_scancollar_out, rst_wmr_protect,
      scan_out_buf, tcu_shscan_pce_ov, tcu_shscan_aclk, tcu_shscan_bclk, tcu_shscan_scan_in,
      tcu_shscan_scan_en, spc_shscan_scan_out_buf, cluster_arst_l, tcu_spc_mbist_scan_in,
      tcu_spc_mbist_start_ff, spc_mbist_fail_ff, spc_mbist_done_ff, spc_tcu_mbist_scan_out_buf,
      tcu_spc_lbist_start, tcu_spc_lbist_scan_in, tcu_spc_lbist_pgm, tcu_spc_test_mode, lb_lbist_done,
      spc_tcu_lbist_scan_out_buf, dmo_dcmuxctl, hver_mask_minor_rev
    )
    hver_mask_minor_rev_buf <= chip_io_rep0_dout[3..0]
    dmo_dcmuxctl_buf <= chip_io_rep0_dout[4]
    spc_tcu_lbist_scan_out <= chip_io_rep0_dout[5]
    spc_tcu_lbist_done <= chip_io_rep0_dout[6]
    tcu_spc_test_mode_buf <= chip_io_rep0_dout[7]
    tcu_spc_lbist_pgm_buf <= chip_io_rep0_dout[8]
    tcu_spc_lbist_scan_in_buf <= chip_io_rep0_dout[9]
    tcu_spc_lbist_start_buf <= chip_io_rep0_dout[10]
    spc_tcu_mbist_scan_out <= chip_io_rep0_dout[11]
    spc_mbist_done <= chip_io_rep0_dout[12]
    spc_mbist_fail <= chip_io_rep0_dout[13]
    tcu_spc_mbist_start_buf0 <= chip_io_rep0_dout[14]
    tcu_spc_mbist_scan_in_buf <= chip_io_rep0_dout[15]
    cluster_arst_l_buf <= chip_io_rep0_dout[16]
    spc_shscan_scan_out <= chip_io_rep0_dout[17]
    tcu_shscan_scan_en_buf <= chip_io_rep0_dout[18]
    tcu_shscan_scan_in_buf <= chip_io_rep0_dout[19]
    tcu_shscan_bclk_buf <= chip_io_rep0_dout[20]
    tcu_shscan_aclk_buf <= chip_io_rep0_dout[21]
    tcu_shscan_pce_ov_buf <= chip_io_rep0_dout[22]
    scan_out <= chip_io_rep0_dout[24..23]
    rst_wmr_protect_buf <= chip_io_rep0_dout[25]
    tcu_se_scancollar_out_buf <= chip_io_rep0_dout[26]
    tcu_se_scancollar_in_buf <= chip_io_rep0_dout[27]
    tcu_array_wr_inhibit_buf <= chip_io_rep0_dout[28]
    tcu_scan_en_buf <= chip_io_rep0_dout[29]
    tcu_muxtest_buf <= chip_io_rep0_dout[30]
    tcu_dectest_buf <= chip_io_rep0_dout[31]
    tcu_bclk_buf <= chip_io_rep0_dout[32]
    tcu_aclk_buf <= chip_io_rep0_dout[33]
    tcu_pce_ov_buf <= chip_io_rep0_dout[34]
    scan_in_buf <= chip_io_rep0_dout[36..35]
    hf_tl_rep0_din <= cat(pce_ov, spc_aclk, spc_bclk, spc_aclk_wmr, lb_scan_en)
    lb_scan_en_tl <= hf_tl_rep0_dout[0]
    spc_aclk_wmr_tl <= hf_tl_rep0_dout[1]
    spc_bclk_tl <= hf_tl_rep0_dout[2]
    spc_aclk_tl <= hf_tl_rep0_dout[3]
    pce_ov_tl <= hf_tl_rep0_dout[4]
    hf_tr_rep0_din <= cat(pce_ov, spc_aclk, spc_bclk, spc_aclk_wmr, lb_scan_en)
    lb_scan_en_tr <= hf_tr_rep0_dout[0]
    spc_aclk_wmr_tr <= hf_tr_rep0_dout[1]
    spc_bclk_tr <= hf_tr_rep0_dout[2]
    spc_aclk_tr <= hf_tr_rep0_dout[3]
    pce_ov_tr <= hf_tr_rep0_dout[4]
    hf_br_rep0_din <= cat(pce_ov, spc_aclk, spc_bclk, spc_aclk_wmr, lb_scan_en)
    lb_scan_en_br <= hf_br_rep0_dout[0]
    spc_aclk_wmr_br <= hf_br_rep0_dout[1]
    spc_bclk_br <= hf_br_rep0_dout[2]
    spc_aclk_br <= hf_br_rep0_dout[3]
    pce_ov_br <= hf_br_rep0_dout[4]
    hf_bl_rep0_din <= cat(pce_ov, spc_aclk, spc_bclk, spc_aclk_wmr, lb_scan_en)
    lb_scan_en_bl <= hf_bl_rep0_dout[0]
    spc_aclk_wmr_bl <= hf_bl_rep0_dout[1]
    spc_bclk_bl <= hf_bl_rep0_dout[2]
    spc_aclk_bl <= hf_bl_rep0_dout[3]
    pce_ov_bl <= hf_bl_rep0_dout[4]
    ftu_instr_0_rep0_din <= cat(ftu_instr_exceptions_c, ftu_instr_0_c)
    ftu_instr_0_c_rep0 <= ftu_instr_0_rep0_dout[32..0]
    ftu_instr_0_exceptions_c_rep0 <= ftu_instr_0_rep0_dout[37..33]
    ftu_instr_0_rep1_din <= cat(ftu_instr_exceptions_c, ftu_instr_0_c)
    ftu_instr_0_c_rep1 <= ftu_instr_0_rep1_dout[32..0]
    ftu_instr_0_exceptions_c_rep1 <= ftu_instr_0_rep1_dout[37..33]
    ftu_instr_0_rep2_din <= cat(ftu_instr_exceptions_c, ftu_instr_0_c)
    ftu_instr_0_c_rep2 <= ftu_instr_0_rep2_dout[32..0]
    ftu_instr_0_exceptions_c_rep2 <= ftu_instr_0_rep2_dout[37..33]
    ftu_instr_0_rep3_din <= cat(ftu_instr_exceptions_c, ftu_instr_0_c)
    ftu_instr_0_c_rep3 <= ftu_instr_0_rep3_dout[32..0]
    ftu_instr_0_exceptions_c_rep3 <= ftu_instr_0_rep3_dout[37..33]
    ftu_instr_1_rep0_din <= cat(ftu_instr_exceptions_c, ftu_instr_1_c)
    ftu_instr_1_c_rep0 <= ftu_instr_1_rep0_dout[32..0]
    ftu_instr_1_exceptions_c_rep0 <= ftu_instr_1_rep0_dout[37..33]
    ftu_instr_1_rep1_din <= cat(ftu_instr_exceptions_c, ftu_instr_1_c)
    ftu_instr_1_c_rep1 <= ftu_instr_1_rep1_dout[32..0]
    ftu_instr_1_exceptions_c_rep1 <= ftu_instr_1_rep1_dout[37..33]
    ftu_instr_1_rep2_din <= cat(ftu_instr_exceptions_c, ftu_instr_1_c)
    ftu_instr_1_c_rep2 <= ftu_instr_1_rep2_dout[32..0]
    ftu_instr_1_exceptions_c_rep2 <= ftu_instr_1_rep2_dout[37..33]
    ftu_instr_1_rep3_din <= cat(ftu_instr_exceptions_c, ftu_instr_1_c)
    ftu_instr_1_c_rep3 <= ftu_instr_1_rep3_dout[32..0]
    ftu_instr_1_exceptions_c_rep3 <= ftu_instr_1_rep3_dout[37..33]
    ftu_instr_2_rep0_din <= cat(ftu_instr_exceptions_c, ftu_instr_2_c)
    ftu_instr_2_c_rep0 <= ftu_instr_2_rep0_dout[32..0]
    ftu_instr_2_exceptions_c_rep0 <= ftu_instr_2_rep0_dout[37..33]
    ftu_instr_2_rep1_din <= cat(ftu_instr_exceptions_c, ftu_instr_2_c)
    ftu_instr_2_c_rep1 <= ftu_instr_2_rep1_dout[32..0]
    ftu_instr_2_exceptions_c_rep1 <= ftu_instr_2_rep1_dout[37..33]
    ftu_instr_2_rep2_din <= cat(ftu_instr_exceptions_c, ftu_instr_2_c)
    ftu_instr_2_c_rep2 <= ftu_instr_2_rep2_dout[32..0]
    ftu_instr_2_exceptions_c_rep2 <= ftu_instr_2_rep2_dout[37..33]
    ftu_instr_2_rep3_din <= cat(ftu_instr_exceptions_c, ftu_instr_2_c)
    ftu_instr_2_c_rep3 <= ftu_instr_2_rep3_dout[32..0]
    ftu_instr_2_exceptions_c_rep3 <= ftu_instr_2_rep3_dout[37..33]
    ftu_instr_3_rep0_din <= cat(ftu_instr_exceptions_c, ftu_instr_3_c)
    ftu_instr_3_c_rep0 <= ftu_instr_3_rep0_dout[32..0]
    ftu_instr_3_exceptions_c_rep0 <= ftu_instr_3_rep0_dout[37..33]
    ftu_instr_3_rep1_din <= cat(ftu_instr_exceptions_c, ftu_instr_3_c)
    ftu_instr_3_c_rep1 <= ftu_instr_3_rep1_dout[32..0]
    ftu_instr_3_exceptions_c_rep1 <= ftu_instr_3_rep1_dout[37..33]
    ftu_instr_3_rep2_din <= cat(ftu_instr_exceptions_c, ftu_instr_3_c)
    ftu_instr_3_c_rep2 <= ftu_instr_3_rep2_dout[32..0]
    ftu_instr_3_exceptions_c_rep2 <= ftu_instr_3_rep2_dout[37..33]
    ftu_instr_3_rep3_din <= cat(ftu_instr_exceptions_c, ftu_instr_3_c)
    ftu_instr_3_c_rep3 <= ftu_instr_3_rep3_dout[32..0]
    ftu_instr_3_exceptions_c_rep3 <= ftu_instr_3_rep3_dout[37..33]
    exu_address0_e_rep0 <= i_exu_address0_e_rep0_dout
    exu_address0_e_rep01 <= i_exu_address0_e_rep01_dout
    exu_address1_e_rep0 <= i_exu_address1_e_rep0_dout
    exu_address1_e_rep01 <= i_exu_address1_e_rep01_dout
    i_fgu_exu_result_fx5_rep0a_din <= fgu_exu_result_fx5[31..0]
    i_fgu_exu_result_fx5_rep0b_din <= fgu_exu_result_fx5[63..32]
    i_fgu_exu_result_fx5_rep1a_din <= i_fgu_exu_result_fx5_rep0a_dout
    i_fgu_exu_result_fx5_rep1b_din <= i_fgu_exu_result_fx5_rep0b_dout
    lsu_exu_ld_data_b_rep00 <= i_lsu_exu_ld_data_rep00_dout
    lsu_exu_ld_data_b_rep01 <= i_lsu_exu_ld_data_rep01_dout
    i_fgu_ecc_fx2_rep0_din <= cat(fgu_cecc_fx2, fgu_uecc_fx2)
    fgu_uecc_fx2_rep0 <= i_fgu_ecc_fx2_rep0_dout[0]
    fgu_cecc_fx2_rep0 <= i_fgu_ecc_fx2_rep0_dout[1]
    i_fgu_ecc_fx2_rep1_din <= cat(fgu_cecc_fx2_rep0, fgu_uecc_fx2_rep0)
    fgu_uecc_fx2_rep1 <= i_fgu_ecc_fx2_rep1_dout[0]
    fgu_cecc_fx2_rep1 <= i_fgu_ecc_fx2_rep1_dout[1]
    fgu_exu_result_fx5_rep0 <= cat(i_fgu_exu_result_fx5_rep0b_dout, i_fgu_exu_result_fx5_rep0a_dout)
    fgu_exu_result_fx5_rep1 <= cat(i_fgu_exu_result_fx5_rep1b_dout, i_fgu_exu_result_fx5_rep1a_dout)
  end
end

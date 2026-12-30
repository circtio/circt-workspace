# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl_eccctl.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl_eccctl.v:29 (fixed configuration)
class SparcExuEclEccctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl_eccctl"
  end

  output :ue_trap_m
  output :ecl_ecc_sel_rs1_m_l
  output :ecl_ecc_sel_rs2_m_l
  output :ecl_ecc_sel_rs3_m_l
  output :ecl_ecc_log_rs1_m
  output :ecl_ecc_log_rs2_m
  output :ecl_ecc_log_rs3_m
  output :ecl_byp_sel_ecc_m
  output :ecl_ecc_rs1_use_rf_e
  output :ecl_ecc_rs2_use_rf_e
  output :ecl_ecc_rs3_use_rf_e
  output :eccctl_wb_rd_m, width: 5
  output :exu_ifu_ecc_ce_m
  output :exu_ifu_ecc_ue_m
  output :exu_ifu_err_reg_m, width: 8
  output :ecl_byp_ecc_mask_m_l, width: 8
  output :exu_ifu_inj_ack
  output :exu_ifu_err_synd_7_m
  input :clk
  input :se
  input :rst_tri_en
  input :ecc_ecl_rs1_ce
  input :ecc_ecl_rs1_ue
  input :ecc_ecl_rs2_ce
  input :ecc_ecl_rs2_ue
  input :ecc_ecl_rs3_ce
  input :ecc_ecl_rs3_ue
  input :ecl_byp_rcc_mux2_sel_rf
  input :ecl_byp_rs2_mux2_sel_rf
  input :ecl_byp_rs3_mux2_sel_rf
  input :rs1_vld_e
  input :rs2_vld_e
  input :rs3_vld_e
  input :ifu_exu_rs1_m, width: 5
  input :ifu_exu_rs2_m, width: 5
  input :ifu_exu_rs3_m, width: 5
  input :rml_ecl_cwp_d, width: 3
  input :ifu_exu_ecc_mask, width: 8
  input :ifu_exu_inj_irferr
  input :ifu_exu_disable_ce_e
  input :wb_eccctl_spec_wen_next
  input :ifu_exu_nceen_e
  input :ifu_exu_inst_vld_e
  input :rml_ecl_gl_e, width: 2
  input :cancel_rs3_ecc_e

  wire :sel_rs1_e
  wire :sel_rs2_e
  wire :sel_rs3_e
  wire :sel_rs1_m
  wire :sel_rs2_m
  wire :sel_rs3_m
  wire :safe_sel_rs1_m
  wire :safe_sel_rs2_m
  wire :safe_sel_rs3_m
  wire :cwp_e, width: 3
  wire :cwp_m, width: 3
  wire :gl_m, width: 2
  wire :inj_irferr_m
  wire :inj_irferr_w
  wire :detect_ce_e
  wire :detect_ue_e
  wire :flag_ecc_ce_e
  wire :flag_ecc_ue_e
  wire :log_rs_m, width: 5
  wire :rs1_ce_m
  wire :rs1_ue_m
  wire :rs2_ce_m
  wire :rs2_ue_m
  wire :rs3_ue_m
  wire :rs1_sel_rf_e
  wire :rs2_sel_rf_e
  wire :rs3_sel_rf_e
  wire :vld_rs3_ce_e
  wire :vld_rs3_ue_e
  wire :nceen_m
  wire :rs1_rf_dff_si
  wire :rs2_rf_dff_si
  wire :rs3_rf_dff_si
  wire :byp_sel_ecc_e2m_si
  wire :ecc_ue_e2m_si
  wire :nceen_e2m_si
  wire :ecc_sel_rs1_dff_si
  wire :ecc_sel_rs2_dff_si
  wire :ecc_sel_rs3_dff_si
  wire :ecc_rd_mux_dout, width: 5
  wire :ecc_rdlog_mux_dout, width: 5
  wire :cwp_d2e_q, width: 3
  wire :cwp_d2e_si, width: 3
  wire :cwp_e2m_q, width: 3
  wire :cwp_e2m_si, width: 3
  wire :gl_e2m_q, width: 2
  wire :gl_e2m_si, width: 2
  wire :ecc_synd7_mux_in2
  wire :inj_irferr_m2w_si
  wire :rs1_ue_e2m_si
  wire :rs1_ce_e2m_si
  wire :rs2_ue_e2m_si
  wire :rs2_ce_e2m_si
  wire :rs3_ue_e2m_si
  wire :exu_ifu_err_reg_m_7_5, width: 3

  instance :rs1_rf_dff, DffS0, SIZE: 1
  port :ecl_byp_rcc_mux2_sel_rf => [:rs1_rf_dff, :din]
  port :clk => [:rs1_rf_dff, :clk]
  port [:rs1_rf_dff, :q] => :rs1_sel_rf_e
  port :se => [:rs1_rf_dff, :se]
  port :rs1_rf_dff_si => [:rs1_rf_dff, :si]

  instance :rs2_rf_dff, DffS0, SIZE: 1
  port :ecl_byp_rs2_mux2_sel_rf => [:rs2_rf_dff, :din]
  port :clk => [:rs2_rf_dff, :clk]
  port [:rs2_rf_dff, :q] => :rs2_sel_rf_e
  port :se => [:rs2_rf_dff, :se]
  port :rs2_rf_dff_si => [:rs2_rf_dff, :si]

  instance :rs3_rf_dff, DffS0, SIZE: 1
  port :ecl_byp_rs3_mux2_sel_rf => [:rs3_rf_dff, :din]
  port :clk => [:rs3_rf_dff, :clk]
  port [:rs3_rf_dff, :q] => :rs3_sel_rf_e
  port :se => [:rs3_rf_dff, :se]
  port :rs3_rf_dff_si => [:rs3_rf_dff, :si]

  instance :byp_sel_ecc_e2m, DffS0, SIZE: 1
  port :flag_ecc_ce_e => [:byp_sel_ecc_e2m, :din]
  port :clk => [:byp_sel_ecc_e2m, :clk]
  port [:byp_sel_ecc_e2m, :q] => :ecl_byp_sel_ecc_m
  port :se => [:byp_sel_ecc_e2m, :se]
  port :byp_sel_ecc_e2m_si => [:byp_sel_ecc_e2m, :si]

  instance :ecc_ue_e2m, DffS0, SIZE: 1
  port :flag_ecc_ue_e => [:ecc_ue_e2m, :din]
  port :clk => [:ecc_ue_e2m, :clk]
  port [:ecc_ue_e2m, :q] => :exu_ifu_ecc_ue_m
  port :se => [:ecc_ue_e2m, :se]
  port :ecc_ue_e2m_si => [:ecc_ue_e2m, :si]

  instance :nceen_e2m, DffS0, SIZE: 1
  port :ifu_exu_nceen_e => [:nceen_e2m, :din]
  port :clk => [:nceen_e2m, :clk]
  port [:nceen_e2m, :q] => :nceen_m
  port :se => [:nceen_e2m, :se]
  port :nceen_e2m_si => [:nceen_e2m, :si]

  instance :ecc_sel_rs1_dff, DffS0, SIZE: 1
  port :sel_rs1_e => [:ecc_sel_rs1_dff, :din]
  port :clk => [:ecc_sel_rs1_dff, :clk]
  port [:ecc_sel_rs1_dff, :q] => :sel_rs1_m
  port :se => [:ecc_sel_rs1_dff, :se]
  port :ecc_sel_rs1_dff_si => [:ecc_sel_rs1_dff, :si]

  instance :ecc_sel_rs2_dff, DffS0, SIZE: 1
  port :sel_rs2_e => [:ecc_sel_rs2_dff, :din]
  port :clk => [:ecc_sel_rs2_dff, :clk]
  port [:ecc_sel_rs2_dff, :q] => :sel_rs2_m
  port :se => [:ecc_sel_rs2_dff, :se]
  port :ecc_sel_rs2_dff_si => [:ecc_sel_rs2_dff, :si]

  instance :ecc_sel_rs3_dff, DffS0, SIZE: 1
  port :sel_rs3_e => [:ecc_sel_rs3_dff, :din]
  port :clk => [:ecc_sel_rs3_dff, :clk]
  port [:ecc_sel_rs3_dff, :q] => :sel_rs3_m
  port :se => [:ecc_sel_rs3_dff, :se]
  port :ecc_sel_rs3_dff_si => [:ecc_sel_rs3_dff, :si]

  instance :ecc_rd_mux, Mux3ds137, SIZE: 5
  port [:ecc_rd_mux, :dout] => :ecc_rd_mux_dout
  port :ifu_exu_rs1_m => [:ecc_rd_mux, :in0]
  port :ifu_exu_rs2_m => [:ecc_rd_mux, :in1]
  port :ifu_exu_rs3_m => [:ecc_rd_mux, :in2]
  port :safe_sel_rs1_m => [:ecc_rd_mux, :sel0]
  port :safe_sel_rs2_m => [:ecc_rd_mux, :sel1]
  port :safe_sel_rs3_m => [:ecc_rd_mux, :sel2]

  instance :ecc_rdlog_mux, Mux3ds137, SIZE: 5
  port [:ecc_rdlog_mux, :dout] => :ecc_rdlog_mux_dout
  port :ifu_exu_rs1_m => [:ecc_rdlog_mux, :in0]
  port :ifu_exu_rs2_m => [:ecc_rdlog_mux, :in1]
  port :ifu_exu_rs3_m => [:ecc_rdlog_mux, :in2]
  port :ecl_ecc_log_rs1_m => [:ecc_rdlog_mux, :sel0]
  port :ecl_ecc_log_rs2_m => [:ecc_rdlog_mux, :sel1]
  port :ecl_ecc_log_rs3_m => [:ecc_rdlog_mux, :sel2]

  instance :cwp_d2e, DffS67, SIZE: 3
  port :rml_ecl_cwp_d => [:cwp_d2e, :din]
  port :clk => [:cwp_d2e, :clk]
  port [:cwp_d2e, :q] => :cwp_d2e_q
  port :se => [:cwp_d2e, :se]
  port :cwp_d2e_si => [:cwp_d2e, :si]

  instance :cwp_e2m, DffS67, SIZE: 3
  port :cwp_e => [:cwp_e2m, :din]
  port :clk => [:cwp_e2m, :clk]
  port [:cwp_e2m, :q] => :cwp_e2m_q
  port :se => [:cwp_e2m, :se]
  port :cwp_e2m_si => [:cwp_e2m, :si]

  instance :gl_e2m, DffS76, SIZE: 2
  port :rml_ecl_gl_e => [:gl_e2m, :din]
  port :clk => [:gl_e2m, :clk]
  port [:gl_e2m, :q] => :gl_e2m_q
  port :se => [:gl_e2m, :se]
  port :gl_e2m_si => [:gl_e2m, :si]

  instance :ecc_synd7_mux, Mux3ds260, SIZE: 1
  port [:ecc_synd7_mux, :dout] => :exu_ifu_err_synd_7_m
  port :rs1_ce_m => [:ecc_synd7_mux, :in0]
  port :rs2_ce_m => [:ecc_synd7_mux, :in1]
  port :ecc_synd7_mux_in2 => [:ecc_synd7_mux, :in2]
  port :ecl_ecc_log_rs1_m => [:ecc_synd7_mux, :sel0]
  port :ecl_ecc_log_rs2_m => [:ecc_synd7_mux, :sel1]
  port :ecl_ecc_log_rs3_m => [:ecc_synd7_mux, :sel2]

  instance :inj_irferr_m2w, DffS0, SIZE: 1
  port :inj_irferr_m => [:inj_irferr_m2w, :din]
  port :clk => [:inj_irferr_m2w, :clk]
  port [:inj_irferr_m2w, :q] => :inj_irferr_w
  port :se => [:inj_irferr_m2w, :se]
  port :inj_irferr_m2w_si => [:inj_irferr_m2w, :si]

  instance :rs1_ue_e2m, DffS0, SIZE: 1
  port :ecc_ecl_rs1_ue => [:rs1_ue_e2m, :din]
  port :clk => [:rs1_ue_e2m, :clk]
  port [:rs1_ue_e2m, :q] => :rs1_ue_m
  port :se => [:rs1_ue_e2m, :se]
  port :rs1_ue_e2m_si => [:rs1_ue_e2m, :si]

  instance :rs1_ce_e2m, DffS0, SIZE: 1
  port :ecc_ecl_rs1_ce => [:rs1_ce_e2m, :din]
  port :clk => [:rs1_ce_e2m, :clk]
  port [:rs1_ce_e2m, :q] => :rs1_ce_m
  port :se => [:rs1_ce_e2m, :se]
  port :rs1_ce_e2m_si => [:rs1_ce_e2m, :si]

  instance :rs2_ue_e2m, DffS0, SIZE: 1
  port :ecc_ecl_rs2_ue => [:rs2_ue_e2m, :din]
  port :clk => [:rs2_ue_e2m, :clk]
  port [:rs2_ue_e2m, :q] => :rs2_ue_m
  port :se => [:rs2_ue_e2m, :se]
  port :rs2_ue_e2m_si => [:rs2_ue_e2m, :si]

  instance :rs2_ce_e2m, DffS0, SIZE: 1
  port :ecc_ecl_rs2_ce => [:rs2_ce_e2m, :din]
  port :clk => [:rs2_ce_e2m, :clk]
  port [:rs2_ce_e2m, :q] => :rs2_ce_m
  port :se => [:rs2_ce_e2m, :se]
  port :rs2_ce_e2m_si => [:rs2_ce_e2m, :si]

  instance :rs3_ue_e2m, DffS0, SIZE: 1
  port :vld_rs3_ue_e => [:rs3_ue_e2m, :din]
  port :clk => [:rs3_ue_e2m, :clk]
  port [:rs3_ue_e2m, :q] => :rs3_ue_m
  port :se => [:rs3_ue_e2m, :se]
  port :rs3_ue_e2m_si => [:rs3_ue_e2m, :si]

  behavior do
    ecl_ecc_rs1_use_rf_e <= ((rs1_sel_rf_e & rs1_vld_e) & ifu_exu_inst_vld_e)
    ecl_ecc_rs2_use_rf_e <= ((rs2_sel_rf_e & rs2_vld_e) & ifu_exu_inst_vld_e)
    ecl_ecc_rs3_use_rf_e <= ((rs3_sel_rf_e & rs3_vld_e) & ifu_exu_inst_vld_e)
    vld_rs3_ce_e <= (ecc_ecl_rs3_ce & (~cancel_rs3_ecc_e))
    vld_rs3_ue_e <= (ecc_ecl_rs3_ue & (~cancel_rs3_ecc_e))
    detect_ce_e <= ((ecc_ecl_rs1_ce | ecc_ecl_rs2_ce) | vld_rs3_ce_e)
    detect_ue_e <= ((ecc_ecl_rs1_ue | ecc_ecl_rs2_ue) | vld_rs3_ue_e)
    flag_ecc_ue_e <= (detect_ue_e | (detect_ce_e & ifu_exu_disable_ce_e))
    flag_ecc_ce_e <= (detect_ce_e & (~ifu_exu_disable_ce_e))
    ue_trap_m <= (exu_ifu_ecc_ue_m & nceen_m)
    exu_ifu_ecc_ce_m <= (ecl_byp_sel_ecc_m & (~exu_ifu_ecc_ue_m))
    sel_rs1_e <= ecc_ecl_rs1_ce
    sel_rs2_e <= ((~ecc_ecl_rs1_ce) & ecc_ecl_rs2_ce)
    sel_rs3_e <= (~(ecc_ecl_rs1_ce | ecc_ecl_rs2_ce))
    safe_sel_rs1_m <= (sel_rs1_m | rst_tri_en)
    safe_sel_rs2_m <= (sel_rs2_m & (~rst_tri_en))
    safe_sel_rs3_m <= (sel_rs3_m & (~rst_tri_en))
    ecl_ecc_sel_rs1_m_l <= (~safe_sel_rs1_m)
    ecl_ecc_sel_rs2_m_l <= (~safe_sel_rs2_m)
    ecl_ecc_sel_rs3_m_l <= (~safe_sel_rs3_m)
    ecl_ecc_log_rs1_m <= (rs1_ue_m | ((rs1_ce_m & (~rs2_ue_m)) & (~rs3_ue_m)))
    ecl_ecc_log_rs2_m <= ((rs2_ue_m & (~rs1_ue_m)) | (((rs2_ce_m & (~rs1_ue_m)) & (~rs1_ce_m)) & (~rs3_ue_m)))
    ecl_ecc_log_rs3_m <= (~(ecl_ecc_log_rs1_m | ecl_ecc_log_rs2_m))
    inj_irferr_m <= (wb_eccctl_spec_wen_next & ifu_exu_inj_irferr)
    ecl_byp_ecc_mask_m_l <= (~(ifu_exu_ecc_mask & inj_irferr_m.replicate(8)))
    exu_ifu_inj_ack <= inj_irferr_w
    rs1_rf_dff_si <= lit(0, width: 1)
    rs2_rf_dff_si <= lit(0, width: 1)
    rs3_rf_dff_si <= lit(0, width: 1)
    byp_sel_ecc_e2m_si <= lit(0, width: 1)
    ecc_ue_e2m_si <= lit(0, width: 1)
    nceen_e2m_si <= lit(0, width: 1)
    ecc_sel_rs1_dff_si <= lit(0, width: 1)
    ecc_sel_rs2_dff_si <= lit(0, width: 1)
    ecc_sel_rs3_dff_si <= lit(0, width: 1)
    eccctl_wb_rd_m <= ecc_rd_mux_dout
    log_rs_m <= ecc_rdlog_mux_dout
    cwp_e <= cwp_d2e_q
    cwp_d2e_si <= lit(0, width: 3)
    cwp_m <= cwp_e2m_q
    cwp_e2m_si <= lit(0, width: 3)
    gl_m <= gl_e2m_q
    gl_e2m_si <= lit(0, width: 2)
    ecc_synd7_mux_in2 <= (~rs3_ue_m)
    inj_irferr_m2w_si <= lit(0, width: 1)
    rs1_ue_e2m_si <= lit(0, width: 1)
    rs1_ce_e2m_si <= lit(0, width: 1)
    rs2_ue_e2m_si <= lit(0, width: 1)
    rs2_ce_e2m_si <= lit(0, width: 1)
    rs3_ue_e2m_si <= lit(0, width: 1)
    exu_ifu_err_reg_m_7_5 <= mux(((~log_rs_m[4]) & (~log_rs_m[3])), cat(lit(0, width: 1), gl_m), cwp_m)
    exu_ifu_err_reg_m <= cat(exu_ifu_err_reg_m_7_5, log_rs_m)
  end
end

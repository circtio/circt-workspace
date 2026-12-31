# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_itc_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_itc_ctl.v:35 (fixed configuration)
class IfuFtuItcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_itc_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tlu_itlb_reload, width: 2
  input :tlu_trap_pc_0, width: 3
  input :tlu_trap_pc_1, width: 3
  input :itd_index_valid_in
  input :ftp_itt_rd_req_bf
  input :ftp_itd_rd_req_bf
  input :mbi_wdata_6
  input :mbi_wdata_0
  input :tlu_trap_pc_0_45_43, width: 3
  input :tlu_trap_pc_1_45_43, width: 3
  input :lsu_asi_error_inject_b31
  input :lsu_asi_error_inject_b29
  input :lsu_asi_error_inject_b28
  input :tlu_itlb_bypass, width: 8
  input :lsu_immu_enable, width: 8
  input :ftp_itb_fetch_thr_bf, width: 8
  input :asi_real_bf
  input :ftp_ith_det_req_bf
  input :mbi_run
  input :lbist_run
  input :mbi_cambist_run
  input :mbi_itb_demap_en
  input :mbi_demap_type, width: 2
  input :mbi_dis_clr_ubit
  input :mbi_repl_write
  input :mbi_itb_cam_en_pre
  input :mbi_itb_write_en
  input :mbi_itb_read_en
  input :itb_tte_data_v_27_22
  input :itb_tte_data_v_21_16
  output :scan_out
  output :itc_wr_u_en
  output :itc_rw_index_vld
  output :itc_demap
  output :itc_demap_context
  output :itc_demap_all
  output :itc_demap_real
  output :itc_tte_ubit
  output :itc_sel_trap_pc_0
  output :itc_sel_trap_pc_1
  output :itc_sel_demap_tag_d
  output :itc_sel_demap_tag_c0
  output :itc_sel_demap_tag_c1
  output :itc_sel_write_tag
  output :itc_sel_write_tag_indexed
  output :itc_sel_default
  output :itc_itlb_rd_vld_bf
  output :itc_bypass_bf
  output :itc_ra_to_pa_bf
  output :itc_tag_error_inj
  output :itc_data_error_inj
  output :itc_dis_clr_ubit
  output :itc_write_next
  output :itc_demap_next
  output :itc_sel_mbist
  output :itc_mbi_itb_read_en
  output :itc_thr_to_write, width: 8
  output :itc_itb_data_sz_1

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :lsu_err_inj_sig_reg_scanin
  wire :lsu_err_inj_sig_reg_scanout
  wire :asi_error_inject_b31_ff
  wire :asi_error_inject_b29_ff
  wire :asi_error_inject_b28_ff
  wire :tag_error_inj
  wire :wr_vld_in
  wire :data_error_inj
  wire :error_inj_latch_scanin
  wire :error_inj_latch_scanout
  wire :reload, width: 2
  wire :demap_next_in
  wire :reload0_latch_scanin
  wire :reload0_latch_scanout
  wire :reload0
  wire :tlu_tte, width: 3
  wire :tlu_tte_45_43, width: 3
  wire :tte0_lat_scanin
  wire :tte0_lat_scanout
  wire :tte0, width: 3
  wire :tte0_tid_dec, width: 8
  wire :tte1_lat_scanin
  wire :tte1_lat_scanout
  wire :tte1_tid_dec, width: 8
  wire :thr_to_write_in, width: 8
  wire :demap_c0_reg_scanin
  wire :demap_c0_reg_scanout
  wire :demap_c0, width: 3
  wire :demap_c1_reg_scanin
  wire :demap_c1_reg_scanout
  wire :demap_c1, width: 3
  wire :reload1_latch_scanin
  wire :reload1_latch_scanout
  wire :reload1
  wire :wr_vld_latch_scanin
  wire :wr_vld_latch_scanout
  wire :itc_cam_vld_1
  wire :wr_vld
  wire :mbist_dis_clr_ubit_ff
  wire :itc_repl_wrire
  wire :itc_cam_vld_2
  wire :itc_cam_vld_2_unused
  wire :bist_run_reg_scanin
  wire :bist_run_reg_scanout
  wire :itc_mbist_run
  wire :itc_cambist_run
  wire :itc_itb_demap_en
  wire :itc_demap_type, width: 2
  wire :itc_mbi_itb_write_en
  wire :itc_mbi_wdata_6
  wire :itc_mbi_wdata_0
  wire :itc_tte_ubit_old
  wire :demap_page
  wire :demap_context
  wire :demap_all
  wire :demap_real
  wire :itc_sel_demap_tag_d_in
  wire :itc_sel_demap_tag_c0_in
  wire :itc_sel_demap_tag_c1_in
  wire :itc_sel_demap_reg_scanin
  wire :itc_sel_demap_reg_scanout
  wire :itc_sel_write_tag_in
  wire :itc_sel_write_tag_indexed_in
  wire :itc_sel_default_in
  wire :index_valid
  wire :itc_demap_page
  wire :itc_demap_page_unused
  wire :itlb_bypass_lat_scanin
  wire :itlb_bypass_lat_scanout
  wire :itlb_bypass, width: 8
  wire :immu_enable_lat_scanin
  wire :immu_enable_lat_scanout
  wire :immu_enable, width: 8
  wire :pre_bypass_bf, width: 8
  wire :pre_ra_to_pa, width: 8
  wire :spares_scanin
  wire :spares_scanout
  wire :se
  wire :clkgen_l1en
  wire :lsu_err_inj_sig_reg_din, width: 3
  wire :lsu_err_inj_sig_reg_dout, width: 3
  wire :error_inj_latch_din, width: 2
  wire :error_inj_latch_dout, width: 2
  wire :reload0_latch_din, width: 3
  wire :reload0_latch_dout, width: 3
  wire :tte0_lat_dout, width: 3
  wire :tte1_lat_dout, width: 8
  wire :demap_c0_reg_dout, width: 3
  wire :demap_c1_reg_dout, width: 3
  wire :wr_vld_latch_din, width: 5
  wire :wr_vld_latch_dout, width: 5
  wire :bist_run_reg_din, width: 9
  wire :bist_run_reg_dout, width: 9
  wire :itc_sel_demap_reg_din, width: 7
  wire :itc_sel_demap_reg_dout, width: 7
  wire :itlb_bypass_lat_dout, width: 8
  wire :immu_enable_lat_dout, width: 8
  wire :tte0_tid_dec_0_0
  wire :tte0_tid_dec_1_1
  wire :tte0_tid_dec_2_2
  wire :tte0_tid_dec_3_3
  wire :tte0_tid_dec_4_4
  wire :tte0_tid_dec_5_5
  wire :tte0_tid_dec_6_6
  wire :tte0_tid_dec_7_7

  instance :clkgen, IfuFtuItcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :lsu_err_inj_sig_reg, IfuFtuItcCtlMsffCtlMacroWidth3
  port :lsu_err_inj_sig_reg_din => [:lsu_err_inj_sig_reg, :din]
  port :l1clk => [:lsu_err_inj_sig_reg, :l1clk]
  port :lsu_err_inj_sig_reg_scanin => [:lsu_err_inj_sig_reg, :scan_in]
  port :siclk => [:lsu_err_inj_sig_reg, :siclk]
  port :soclk => [:lsu_err_inj_sig_reg, :soclk]
  port [:lsu_err_inj_sig_reg, :dout] => :lsu_err_inj_sig_reg_dout
  port [:lsu_err_inj_sig_reg, :scan_out] => :lsu_err_inj_sig_reg_scanout

  instance :error_inj_latch, IfuFtuItcCtlMsffCtlMacroWidth2
  port :error_inj_latch_din => [:error_inj_latch, :din]
  port :l1clk => [:error_inj_latch, :l1clk]
  port :error_inj_latch_scanin => [:error_inj_latch, :scan_in]
  port :siclk => [:error_inj_latch, :siclk]
  port :soclk => [:error_inj_latch, :soclk]
  port [:error_inj_latch, :dout] => :error_inj_latch_dout
  port [:error_inj_latch, :scan_out] => :error_inj_latch_scanout

  instance :reload0_latch, IfuFtuItcCtlMsffCtlMacroWidth3
  port :reload0_latch_din => [:reload0_latch, :din]
  port :l1clk => [:reload0_latch, :l1clk]
  port :reload0_latch_scanin => [:reload0_latch, :scan_in]
  port :siclk => [:reload0_latch, :siclk]
  port :soclk => [:reload0_latch, :soclk]
  port [:reload0_latch, :dout] => :reload0_latch_dout
  port [:reload0_latch, :scan_out] => :reload0_latch_scanout

  instance :tte0_lat, IfuFtuItcCtlMsffCtlMacroWidth3
  port :tlu_tte => [:tte0_lat, :din]
  port :l1clk => [:tte0_lat, :l1clk]
  port :tte0_lat_scanin => [:tte0_lat, :scan_in]
  port :siclk => [:tte0_lat, :siclk]
  port :soclk => [:tte0_lat, :soclk]
  port [:tte0_lat, :dout] => :tte0_lat_dout
  port [:tte0_lat, :scan_out] => :tte0_lat_scanout

  instance :tte1_lat, IfuFtuItcCtlMsffCtlMacroWidth8
  port :tte0_tid_dec => [:tte1_lat, :din]
  port :l1clk => [:tte1_lat, :l1clk]
  port :tte1_lat_scanin => [:tte1_lat, :scan_in]
  port :siclk => [:tte1_lat, :siclk]
  port :soclk => [:tte1_lat, :soclk]
  port [:tte1_lat, :dout] => :tte1_lat_dout
  port [:tte1_lat, :scan_out] => :tte1_lat_scanout

  instance :demap_c0_reg, IfuFtuItcCtlMsffCtlMacroWidth3
  port :tlu_tte_45_43 => [:demap_c0_reg, :din]
  port :l1clk => [:demap_c0_reg, :l1clk]
  port :demap_c0_reg_scanin => [:demap_c0_reg, :scan_in]
  port :siclk => [:demap_c0_reg, :siclk]
  port :soclk => [:demap_c0_reg, :soclk]
  port [:demap_c0_reg, :dout] => :demap_c0_reg_dout
  port [:demap_c0_reg, :scan_out] => :demap_c0_reg_scanout

  instance :demap_c1_reg, IfuFtuItcCtlMsffCtlMacroWidth3
  port :demap_c0 => [:demap_c1_reg, :din]
  port :l1clk => [:demap_c1_reg, :l1clk]
  port :demap_c1_reg_scanin => [:demap_c1_reg, :scan_in]
  port :siclk => [:demap_c1_reg, :siclk]
  port :soclk => [:demap_c1_reg, :soclk]
  port [:demap_c1_reg, :dout] => :demap_c1_reg_dout
  port [:demap_c1_reg, :scan_out] => :demap_c1_reg_scanout

  instance :reload1_latch, IfuFtuItcCtlMsffCtlMacroWidth1
  port :reload0 => [:reload1_latch, :din]
  port :l1clk => [:reload1_latch, :l1clk]
  port :reload1_latch_scanin => [:reload1_latch, :scan_in]
  port :siclk => [:reload1_latch, :siclk]
  port :soclk => [:reload1_latch, :soclk]
  port [:reload1_latch, :dout] => :reload1
  port [:reload1_latch, :scan_out] => :reload1_latch_scanout

  instance :wr_vld_latch, IfuFtuItcCtlMsffCtlMacroWidth5
  port :wr_vld_latch_din => [:wr_vld_latch, :din]
  port :l1clk => [:wr_vld_latch, :l1clk]
  port :wr_vld_latch_scanin => [:wr_vld_latch, :scan_in]
  port :siclk => [:wr_vld_latch, :siclk]
  port :soclk => [:wr_vld_latch, :soclk]
  port [:wr_vld_latch, :dout] => :wr_vld_latch_dout
  port [:wr_vld_latch, :scan_out] => :wr_vld_latch_scanout

  instance :bist_run_reg, IfuFtuItcCtlMsffCtlMacroWidth9
  port :bist_run_reg_din => [:bist_run_reg, :din]
  port :l1clk => [:bist_run_reg, :l1clk]
  port :bist_run_reg_scanin => [:bist_run_reg, :scan_in]
  port :siclk => [:bist_run_reg, :siclk]
  port :soclk => [:bist_run_reg, :soclk]
  port [:bist_run_reg, :dout] => :bist_run_reg_dout
  port [:bist_run_reg, :scan_out] => :bist_run_reg_scanout

  instance :itc_sel_demap_reg, IfuFtuItcCtlMsffCtlMacroWidth7
  port :itc_sel_demap_reg_din => [:itc_sel_demap_reg, :din]
  port :l1clk => [:itc_sel_demap_reg, :l1clk]
  port :itc_sel_demap_reg_scanin => [:itc_sel_demap_reg, :scan_in]
  port :siclk => [:itc_sel_demap_reg, :siclk]
  port :soclk => [:itc_sel_demap_reg, :soclk]
  port [:itc_sel_demap_reg, :dout] => :itc_sel_demap_reg_dout
  port [:itc_sel_demap_reg, :scan_out] => :itc_sel_demap_reg_scanout

  instance :itlb_bypass_lat, IfuFtuItcCtlMsffCtlMacroWidth8
  port :tlu_itlb_bypass => [:itlb_bypass_lat, :din]
  port :l1clk => [:itlb_bypass_lat, :l1clk]
  port :itlb_bypass_lat_scanin => [:itlb_bypass_lat, :scan_in]
  port :siclk => [:itlb_bypass_lat, :siclk]
  port :soclk => [:itlb_bypass_lat, :soclk]
  port [:itlb_bypass_lat, :dout] => :itlb_bypass_lat_dout
  port [:itlb_bypass_lat, :scan_out] => :itlb_bypass_lat_scanout

  instance :immu_enable_lat, IfuFtuItcCtlMsffCtlMacroWidth8
  port :lsu_immu_enable => [:immu_enable_lat, :din]
  port :l1clk => [:immu_enable_lat, :l1clk]
  port :immu_enable_lat_scanin => [:immu_enable_lat, :scan_in]
  port :siclk => [:immu_enable_lat, :siclk]
  port :soclk => [:immu_enable_lat, :soclk]
  port [:immu_enable_lat, :dout] => :immu_enable_lat_dout
  port [:immu_enable_lat, :scan_out] => :immu_enable_lat_scanout

  instance :spares, IfuFtuItcCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    tag_error_inj <= ((asi_error_inject_b31_ff & asi_error_inject_b28_ff) & wr_vld_in)
    data_error_inj <= ((asi_error_inject_b31_ff & asi_error_inject_b29_ff) & wr_vld_in)
    itc_sel_trap_pc_0 <= (tlu_itlb_reload[0] | reload[0])
    itc_sel_trap_pc_1 <= (tlu_itlb_reload[1] | reload[1])
    demap_next_in <= reduce_or(tlu_itlb_reload)
    reload0 <= reduce_or(reload)
    tlu_tte <= mux(itc_sel_trap_pc_0, tlu_trap_pc_0, tlu_trap_pc_1)
    tlu_tte_45_43 <= mux(itc_sel_trap_pc_0, tlu_trap_pc_0_45_43, tlu_trap_pc_1_45_43)
    itc_thr_to_write <= thr_to_write_in
    thr_to_write_in <= ((reload0.replicate(8) & tte0_tid_dec) | ((~reload0).replicate(8) & tte1_tid_dec))
    wr_vld_in <= (reload1 & (~demap_c1[2]))
    itc_cam_vld_2_unused <= itc_cam_vld_2
    itc_tte_ubit_old <= mux((itc_mbist_run & (~itc_cambist_run)), itc_mbi_wdata_0, itc_mbi_wdata_6)
    itc_tte_ubit <= (itc_tte_ubit_old | ((~itc_cambist_run) & (~itc_mbist_run)))
    demap_page <= ((((reload1 & demap_c1[2]) & (~demap_c1[1])) & (~demap_c1[0])) | (reload1 & (~demap_c1[2])))
    demap_context <= (((reload1 & demap_c1[2]) & (~demap_c1[1])) & demap_c1[0])
    demap_all <= (((reload1 & demap_c1[2]) & demap_c1[1]) & (~demap_c1[0]))
    demap_real <= (((reload1 & demap_c1[2]) & demap_c1[1]) & demap_c1[0])
    itc_sel_demap_tag_d_in <= (((reload0 & demap_c0[2]) & (~mbi_run)) | (((reload0 & (~demap_c0[2])) & (~demap_c0[1])) & (~mbi_run)))
    itc_sel_demap_tag_c0_in <= (((reload0 & (~demap_c0[2])) & demap_c0[0]) & (~mbi_run))
    itc_sel_demap_tag_c1_in <= ((((reload0 & (~demap_c0[2])) & demap_c0[1]) & (~demap_c0[0])) & (~mbi_run))
    itc_sel_write_tag_in <= ((wr_vld_in & (~itd_index_valid_in)) & (~mbi_run))
    itc_sel_write_tag_indexed_in <= ((wr_vld_in & itd_index_valid_in) & (~mbi_run))
    itc_sel_mbist <= itc_mbist_run
    itc_sel_default_in <= (((~reload0) & (~wr_vld_in)) & (~mbi_run))
    itc_write_next <= wr_vld_in
    itc_demap <= mux((itc_mbist_run & itc_cambist_run), itc_itb_demap_en, ((~itc_mbist_run) & reload1))
    itc_demap_page <= mux((itc_mbist_run & itc_cambist_run), (itc_itb_demap_en & (itc_demap_type == lit(0, width: 2))), ((~itc_mbist_run) & demap_page))
    itc_demap_context <= mux((itc_mbist_run & itc_cambist_run), (itc_itb_demap_en & (itc_demap_type == lit(2, width: 2))), ((~itc_mbist_run) & demap_context))
    itc_demap_all <= mux((itc_mbist_run & itc_cambist_run), (itc_itb_demap_en & (itc_demap_type == lit(3, width: 2))), ((~itc_mbist_run) & demap_all))
    itc_demap_real <= mux((itc_mbist_run & itc_cambist_run), (itc_itb_demap_en & (itc_demap_type == lit(1, width: 2))), ((~itc_mbist_run) & demap_real))
    itc_wr_u_en <= ((wr_vld & (~itc_mbist_run)) | (itc_mbi_itb_write_en & itc_mbist_run))
    _itc_rw_index_vld_1 = ((((wr_vld & index_valid) & (~itc_mbist_run)) | (ftp_itt_rd_req_bf & (~itc_mbist_run))) | (ftp_itd_rd_req_bf & (~itc_mbist_run)))
    itc_rw_index_vld <= ((_itc_rw_index_vld_1 | (itc_mbist_run & (~itc_repl_wrire))) | lbist_run)
    itc_demap_page_unused <= itc_demap_page
    pre_bypass_bf <= mux(ftp_ith_det_req_bf, lit(0, width: 8), itlb_bypass)
    pre_ra_to_pa <= mux(ftp_ith_det_req_bf, asi_real_bf.replicate(8), ((~itlb_bypass) & (~immu_enable)))
    itc_ra_to_pa_bf <= reduce_or((ftp_itb_fetch_thr_bf & pre_ra_to_pa))
    itc_bypass_bf <= (reduce_or((ftp_itb_fetch_thr_bf & pre_bypass_bf)) & (~itc_mbist_run))
    itc_itlb_rd_vld_bf <= (((ftp_itt_rd_req_bf & (~itc_mbist_run)) | (ftp_itd_rd_req_bf & (~itc_mbist_run))) | (itc_mbi_itb_read_en & itc_mbist_run))
    itc_itb_data_sz_1 <= ((~itb_tte_data_v_27_22) & itb_tte_data_v_21_16)
    itc_dis_clr_ubit <= (itc_mbist_run & mbist_dis_clr_ubit_ff)
    se <= tcu_scan_en
    lsu_err_inj_sig_reg_scanin <= scan_in
    error_inj_latch_scanin <= lsu_err_inj_sig_reg_scanout
    reload0_latch_scanin <= error_inj_latch_scanout
    tte0_lat_scanin <= reload0_latch_scanout
    tte1_lat_scanin <= tte0_lat_scanout
    demap_c0_reg_scanin <= tte1_lat_scanout
    demap_c1_reg_scanin <= demap_c0_reg_scanout
    reload1_latch_scanin <= demap_c1_reg_scanout
    wr_vld_latch_scanin <= reload1_latch_scanout
    bist_run_reg_scanin <= wr_vld_latch_scanout
    itc_sel_demap_reg_scanin <= bist_run_reg_scanout
    itlb_bypass_lat_scanin <= itc_sel_demap_reg_scanout
    immu_enable_lat_scanin <= itlb_bypass_lat_scanout
    spares_scanin <= immu_enable_lat_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    lsu_err_inj_sig_reg_din <= cat(lsu_asi_error_inject_b31, lsu_asi_error_inject_b29, lsu_asi_error_inject_b28)
    asi_error_inject_b28_ff <= lsu_err_inj_sig_reg_dout[0]
    asi_error_inject_b29_ff <= lsu_err_inj_sig_reg_dout[1]
    asi_error_inject_b31_ff <= lsu_err_inj_sig_reg_dout[2]
    error_inj_latch_din <= cat(tag_error_inj, data_error_inj)
    itc_data_error_inj <= error_inj_latch_dout[0]
    itc_tag_error_inj <= error_inj_latch_dout[1]
    reload0_latch_din <= cat(tlu_itlb_reload, demap_next_in)
    itc_demap_next <= reload0_latch_dout[0]
    reload <= reload0_latch_dout[2..1]
    tte0 <= tte0_lat_dout
    tte1_tid_dec <= tte1_lat_dout
    demap_c0 <= demap_c0_reg_dout
    demap_c1 <= demap_c1_reg_dout
    wr_vld_latch_din <= cat(wr_vld_in, mbi_dis_clr_ubit, mbi_repl_write, mbi_itb_cam_en_pre, itc_cam_vld_1)
    itc_cam_vld_2 <= wr_vld_latch_dout[0]
    itc_cam_vld_1 <= wr_vld_latch_dout[1]
    itc_repl_wrire <= wr_vld_latch_dout[2]
    mbist_dis_clr_ubit_ff <= wr_vld_latch_dout[3]
    wr_vld <= wr_vld_latch_dout[4]
    bist_run_reg_din <= cat(
      mbi_run, mbi_cambist_run, mbi_itb_demap_en, mbi_demap_type, mbi_itb_read_en, mbi_itb_write_en,
      mbi_wdata_6, mbi_wdata_0
    )
    itc_mbi_wdata_0 <= bist_run_reg_dout[0]
    itc_mbi_wdata_6 <= bist_run_reg_dout[1]
    itc_mbi_itb_write_en <= bist_run_reg_dout[2]
    itc_mbi_itb_read_en <= bist_run_reg_dout[3]
    itc_demap_type <= bist_run_reg_dout[5..4]
    itc_itb_demap_en <= bist_run_reg_dout[6]
    itc_cambist_run <= bist_run_reg_dout[7]
    itc_mbist_run <= bist_run_reg_dout[8]
    itc_sel_demap_reg_din <= cat(
      itc_sel_demap_tag_d_in, itc_sel_demap_tag_c0_in, itc_sel_demap_tag_c1_in, itc_sel_write_tag_in,
      itc_sel_write_tag_indexed_in, itc_sel_default_in, itd_index_valid_in
    )
    index_valid <= itc_sel_demap_reg_dout[0]
    itc_sel_default <= itc_sel_demap_reg_dout[1]
    itc_sel_write_tag_indexed <= itc_sel_demap_reg_dout[2]
    itc_sel_write_tag <= itc_sel_demap_reg_dout[3]
    itc_sel_demap_tag_c1 <= itc_sel_demap_reg_dout[4]
    itc_sel_demap_tag_c0 <= itc_sel_demap_reg_dout[5]
    itc_sel_demap_tag_d <= itc_sel_demap_reg_dout[6]
    itlb_bypass <= itlb_bypass_lat_dout
    immu_enable <= immu_enable_lat_dout
    tte0_tid_dec_0_0 <= (((~tte0[2]) & (~tte0[1])) & (~tte0[0]))
    tte0_tid_dec_1_1 <= (((~tte0[2]) & (~tte0[1])) & tte0[0])
    tte0_tid_dec_2_2 <= (((~tte0[2]) & tte0[1]) & (~tte0[0]))
    tte0_tid_dec_3_3 <= (((~tte0[2]) & tte0[1]) & tte0[0])
    tte0_tid_dec_4_4 <= ((tte0[2] & (~tte0[1])) & (~tte0[0]))
    tte0_tid_dec_5_5 <= ((tte0[2] & (~tte0[1])) & tte0[0])
    tte0_tid_dec_6_6 <= ((tte0[2] & tte0[1]) & (~tte0[0]))
    tte0_tid_dec_7_7 <= ((tte0[2] & tte0[1]) & tte0[0])
    tte0_tid_dec <= cat(
      tte0_tid_dec_7_7, tte0_tid_dec_6_6, tte0_tid_dec_5_5, tte0_tid_dec_4_4, tte0_tid_dec_3_3,
      tte0_tid_dec_2_2, tte0_tid_dec_1_1, tte0_tid_dec_0_0
    )
  end
end

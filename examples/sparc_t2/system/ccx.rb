# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx.v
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

# design/sys/iop/ccx/rtl/ccx.v:704 (fixed configuration)
class Ccx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx"
  end

  input :cmp_gclk_c2_ccx_left
  input :cmp_gclk_c2_ccx_right
  input :scan_in, width: 2
  input :tcu_pce_ov
  input :gl_ccx_clk_stop_left
  input :gl_ccx_clk_stop_right
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :cluster_arst_l
  input :tcu_atpg_mode
  output :scan_out, width: 2
  input :cpu_rep0_in, width: 192
  output :cpu_rep0_out, width: 192
  input :cpu_rep1_in, width: 192
  output :cpu_rep1_out, width: 192
  input :ccx_lstg_in, width: 160
  output :ccx_lstg_out, width: 160
  input :ccx_rstg_in, width: 160
  output :ccx_rstg_out, width: 160
  input :spc0_pcx_data_pa, width: 130
  input :spc0_pcx_req_pq, width: 9
  input :spc0_pcx_atm_pq, width: 9
  input :spc1_pcx_data_pa, width: 130
  input :spc1_pcx_req_pq, width: 9
  input :spc1_pcx_atm_pq, width: 9
  input :spc2_pcx_data_pa, width: 130
  input :spc2_pcx_req_pq, width: 9
  input :spc2_pcx_atm_pq, width: 9
  input :spc3_pcx_data_pa, width: 130
  input :spc3_pcx_req_pq, width: 9
  input :spc3_pcx_atm_pq, width: 9
  input :spc4_pcx_data_pa, width: 130
  input :spc4_pcx_req_pq, width: 9
  input :spc4_pcx_atm_pq, width: 9
  input :spc5_pcx_data_pa, width: 130
  input :spc5_pcx_req_pq, width: 9
  input :spc5_pcx_atm_pq, width: 9
  input :spc6_pcx_data_pa, width: 130
  input :spc6_pcx_req_pq, width: 9
  input :spc6_pcx_atm_pq, width: 9
  input :spc7_pcx_data_pa, width: 130
  input :spc7_pcx_req_pq, width: 9
  input :spc7_pcx_atm_pq, width: 9
  input :io_pcx_stall_pq
  input :sctag0_pcx_stall_pq
  input :sctag1_pcx_stall_pq
  input :sctag2_pcx_stall_pq
  input :sctag3_pcx_stall_pq
  input :sctag4_pcx_stall_pq
  input :sctag5_pcx_stall_pq
  input :sctag6_pcx_stall_pq
  input :sctag7_pcx_stall_pq
  output :pcx_spc0_grant_px, width: 9
  output :pcx_spc1_grant_px, width: 9
  output :pcx_spc2_grant_px, width: 9
  output :pcx_spc3_grant_px, width: 9
  output :pcx_spc4_grant_px, width: 9
  output :pcx_spc5_grant_px, width: 9
  output :pcx_spc6_grant_px, width: 9
  output :pcx_spc7_grant_px, width: 9
  output :pcx_fpio_data_px2, width: 130
  output :pcx_fpio_data_rdy_px1
  output :pcx_sctag0_atm_px1
  output :pcx_sctag0_data_px2, width: 130
  output :pcx_sctag0_data_rdy_px1
  output :pcx_sctag1_atm_px1
  output :pcx_sctag1_data_px2, width: 130
  output :pcx_sctag1_data_rdy_px1
  output :pcx_sctag2_atm_px1
  output :pcx_sctag2_data_px2, width: 130
  output :pcx_sctag2_data_rdy_px1
  output :pcx_sctag3_atm_px1
  output :pcx_sctag3_data_px2, width: 130
  output :pcx_sctag3_data_rdy_px1
  output :pcx_sctag4_atm_px1
  output :pcx_sctag4_data_px2, width: 130
  output :pcx_sctag4_data_rdy_px1
  output :pcx_sctag5_atm_px1
  output :pcx_sctag5_data_px2, width: 130
  output :pcx_sctag5_data_rdy_px1
  output :pcx_sctag6_atm_px1
  output :pcx_sctag6_data_px2, width: 130
  output :pcx_sctag6_data_rdy_px1
  output :pcx_sctag7_atm_px1
  output :pcx_sctag7_data_px2, width: 130
  output :pcx_sctag7_data_rdy_px1
  input :io_cpx_data_ca, width: 146
  input :io_cpx_req_cq, width: 8
  input :sctag0_cpx_atom_cq
  input :sctag0_cpx_data_ca, width: 146
  input :sctag0_cpx_req_cq, width: 8
  input :sctag1_cpx_atom_cq
  input :sctag1_cpx_data_ca, width: 146
  input :sctag1_cpx_req_cq, width: 8
  input :sctag2_cpx_atom_cq
  input :sctag2_cpx_data_ca, width: 146
  input :sctag2_cpx_req_cq, width: 8
  input :sctag3_cpx_atom_cq
  input :sctag3_cpx_data_ca, width: 146
  input :sctag3_cpx_req_cq, width: 8
  input :sctag4_cpx_atom_cq
  input :sctag4_cpx_data_ca, width: 146
  input :sctag4_cpx_req_cq, width: 8
  input :sctag5_cpx_atom_cq
  input :sctag5_cpx_data_ca, width: 146
  input :sctag5_cpx_req_cq, width: 8
  input :sctag6_cpx_atom_cq
  input :sctag6_cpx_data_ca, width: 146
  input :sctag6_cpx_req_cq, width: 8
  input :sctag7_cpx_atom_cq
  input :sctag7_cpx_data_ca, width: 146
  input :sctag7_cpx_req_cq, width: 8
  output :cpx_io_grant_cx, width: 8
  output :cpx_sctag0_grant_cx, width: 8
  output :cpx_sctag1_grant_cx, width: 8
  output :cpx_sctag2_grant_cx, width: 8
  output :cpx_sctag3_grant_cx, width: 8
  output :cpx_sctag4_grant_cx, width: 8
  output :cpx_sctag5_grant_cx, width: 8
  output :cpx_sctag6_grant_cx, width: 8
  output :cpx_sctag7_grant_cx, width: 8
  output :cpx_spc0_data_cx2, width: 146
  output :cpx_spc1_data_cx2, width: 146
  output :cpx_spc2_data_cx2, width: 146
  output :cpx_spc3_data_cx2, width: 146
  output :cpx_spc4_data_cx2, width: 146
  output :cpx_spc5_data_cx2, width: 146
  output :cpx_spc6_data_cx2, width: 146
  output :cpx_spc7_data_cx2, width: 146

  wire :scan_in_buf, width: 2
  wire :tcu_pce_ov_buf
  wire :tcu_aclk_buf
  wire :tcu_bclk_buf
  wire :tcu_scan_en_buf
  wire :cluster_arst_l_buf
  wire :tcu_atpg_mode_buf
  wire :array_wr_inhibit_unused
  wire :l2clk
  wire :ccx_aclk
  wire :ccx_bclk
  wire :clkgen_scanout
  wire :tcu_pce_ov_r
  wire :aclk_wmr_r_unused
  wire :wmr_protect_r_unused
  wire :wmr_r_unused
  wire :por_r_unused
  wire :cmp_slow_sync_en_r_unused
  wire :slow_cmp_sync_en_r_unused
  wire :scan_out_0
  wire :pcx_scan_out
  wire :tstgl_scan_out
  wire :scan_out_1
  wire :i_buf_test_r_din, width: 8
  wire :i_buf_test_r_dout, width: 8
  wire :clk_ccx_tcu_wr_inhibit
  wire :clk_ccx_rst_wmr_protect
  wire :clk_ccx_rst_wmr_
  wire :clk_ccx_rst_por_
  wire :clk_ccx_ccu_cmp_slow_sync_en
  wire :clk_ccx_ccu_slow_cmp_sync_en
  wire :clk_ccx_tcu_div_bypass_left
  wire :clk_ccx_tcu_div_bypass_right
  wire :clk_ccx_ccu_div_ph
  wire :clk_ccx_cluster_div_en
  wire :clk_ccx_clk_ext
  wire :clk_ccx_ccu_serdes_dtm
  wire :clk_ccx_scan_in
  wire :cpx_cpx_io_grant_cx, width: 8
  wire :cpx_cpx_sctag0_grant_cx, width: 8
  wire :cpx_cpx_sctag1_grant_cx, width: 8
  wire :cpx_cpx_sctag2_grant_cx, width: 8
  wire :cpx_cpx_sctag3_grant_cx, width: 8
  wire :cpx_cpx_sctag4_grant_cx, width: 8
  wire :cpx_cpx_sctag5_grant_cx, width: 8
  wire :cpx_cpx_sctag6_grant_cx, width: 8
  wire :cpx_cpx_sctag7_grant_cx, width: 8
  wire :cpx_cpx_spc0_data_cx2, width: 146
  wire :cpx_cpx_spc1_data_cx2, width: 146
  wire :cpx_cpx_spc2_data_cx2, width: 146
  wire :cpx_cpx_spc3_data_cx2, width: 146
  wire :cpx_cpx_spc4_data_cx2, width: 146
  wire :cpx_cpx_spc5_data_cx2, width: 146
  wire :cpx_cpx_spc6_data_cx2, width: 146
  wire :cpx_cpx_spc7_data_cx2, width: 146
  wire :pcx_pcx_fpio_data_px2, width: 130
  wire :pcx_pcx_sctag0_data_px2, width: 130
  wire :pcx_pcx_sctag1_data_px2, width: 130
  wire :pcx_pcx_sctag2_data_px2, width: 130
  wire :pcx_pcx_sctag3_data_px2, width: 130
  wire :pcx_pcx_sctag4_data_px2, width: 130
  wire :pcx_pcx_sctag5_data_px2, width: 130
  wire :pcx_pcx_sctag6_data_px2, width: 130
  wire :pcx_pcx_sctag7_data_px2, width: 130
  wire :pcx_pcx_spc0_grant_px, width: 9
  wire :pcx_pcx_spc1_grant_px, width: 9
  wire :pcx_pcx_spc2_grant_px, width: 9
  wire :pcx_pcx_spc3_grant_px, width: 9
  wire :pcx_pcx_spc4_grant_px, width: 9
  wire :pcx_pcx_spc5_grant_px, width: 9
  wire :pcx_pcx_spc6_grant_px, width: 9
  wire :pcx_pcx_spc7_grant_px, width: 9
  wire :pcx_scan_in
  wire :trep0_cpu_rep_out, width: 192
  wire :trep1_cpu_rep_out, width: 192
  wire :tstgl_dout, width: 160
  wire :tstgl_local_stop
  wire :tstgr_dout, width: 160
  wire :tstgr_local_stop
  wire :i_buf_scan_din, width: 2
  wire :i_buf_scan_dout, width: 2

  instance :i_buf_test_r, BuffMacroDbuff32xRep1StackNoneWidth8
  port :i_buf_test_r_din => [:i_buf_test_r, :din]
  port [:i_buf_test_r, :dout] => :i_buf_test_r_dout

  instance :clk_ccx, ClkgenCcxCmp
  port [:clk_ccx, :array_wr_inhibit] => :array_wr_inhibit_unused
  port :tcu_atpg_mode_buf => [:clk_ccx, :tcu_atpg_mode]
  port :clk_ccx_tcu_wr_inhibit => [:clk_ccx, :tcu_wr_inhibit]
  port [:clk_ccx, :l2clk] => :l2clk
  port [:clk_ccx, :aclk] => :ccx_aclk
  port [:clk_ccx, :bclk] => :ccx_bclk
  port [:clk_ccx, :scan_out] => :clkgen_scanout
  port [:clk_ccx, :pce_ov] => :tcu_pce_ov_r
  port [:clk_ccx, :aclk_wmr] => :aclk_wmr_r_unused
  port [:clk_ccx, :wmr_protect] => :wmr_protect_r_unused
  port [:clk_ccx, :wmr_] => :wmr_r_unused
  port [:clk_ccx, :por_] => :por_r_unused
  port [:clk_ccx, :cmp_slow_sync_en] => :cmp_slow_sync_en_r_unused
  port [:clk_ccx, :slow_cmp_sync_en] => :slow_cmp_sync_en_r_unused
  port :gl_ccx_clk_stop_left => [:clk_ccx, :tcu_clk_stop_left]
  port :gl_ccx_clk_stop_right => [:clk_ccx, :tcu_clk_stop_right]
  port :tcu_pce_ov_buf => [:clk_ccx, :tcu_pce_ov]
  port :clk_ccx_rst_wmr_protect => [:clk_ccx, :rst_wmr_protect]
  port :clk_ccx_rst_wmr_ => [:clk_ccx, :rst_wmr_]
  port :clk_ccx_rst_por_ => [:clk_ccx, :rst_por_]
  port :clk_ccx_ccu_cmp_slow_sync_en => [:clk_ccx, :ccu_cmp_slow_sync_en]
  port :clk_ccx_ccu_slow_cmp_sync_en => [:clk_ccx, :ccu_slow_cmp_sync_en]
  port :clk_ccx_tcu_div_bypass_left => [:clk_ccx, :tcu_div_bypass_left]
  port :clk_ccx_tcu_div_bypass_right => [:clk_ccx, :tcu_div_bypass_right]
  port :clk_ccx_ccu_div_ph => [:clk_ccx, :ccu_div_ph]
  port :clk_ccx_cluster_div_en => [:clk_ccx, :cluster_div_en]
  port :cmp_gclk_c2_ccx_left => [:clk_ccx, :gclk_left]
  port :cmp_gclk_c2_ccx_right => [:clk_ccx, :gclk_right]
  port :cluster_arst_l_buf => [:clk_ccx, :cluster_arst_l_left]
  port :cluster_arst_l_buf => [:clk_ccx, :cluster_arst_l_right]
  port :clk_ccx_clk_ext => [:clk_ccx, :clk_ext]
  port :clk_ccx_ccu_serdes_dtm => [:clk_ccx, :ccu_serdes_dtm]
  port :tcu_aclk_buf => [:clk_ccx, :tcu_aclk]
  port :tcu_bclk_buf => [:clk_ccx, :tcu_bclk]
  port :tcu_scan_en_buf => [:clk_ccx, :scan_en]
  port :clk_ccx_scan_in => [:clk_ccx, :scan_in]

  instance :cpx, Cpx
  port [:cpx, :cpx_io_grant_cx] => :cpx_cpx_io_grant_cx
  port [:cpx, :cpx_sctag0_grant_cx] => :cpx_cpx_sctag0_grant_cx
  port [:cpx, :cpx_sctag1_grant_cx] => :cpx_cpx_sctag1_grant_cx
  port [:cpx, :cpx_sctag2_grant_cx] => :cpx_cpx_sctag2_grant_cx
  port [:cpx, :cpx_sctag3_grant_cx] => :cpx_cpx_sctag3_grant_cx
  port [:cpx, :cpx_sctag4_grant_cx] => :cpx_cpx_sctag4_grant_cx
  port [:cpx, :cpx_sctag5_grant_cx] => :cpx_cpx_sctag5_grant_cx
  port [:cpx, :cpx_sctag6_grant_cx] => :cpx_cpx_sctag6_grant_cx
  port [:cpx, :cpx_sctag7_grant_cx] => :cpx_cpx_sctag7_grant_cx
  port [:cpx, :cpx_spc0_data_cx2] => :cpx_cpx_spc0_data_cx2
  port [:cpx, :cpx_spc1_data_cx2] => :cpx_cpx_spc1_data_cx2
  port [:cpx, :cpx_spc2_data_cx2] => :cpx_cpx_spc2_data_cx2
  port [:cpx, :cpx_spc3_data_cx2] => :cpx_cpx_spc3_data_cx2
  port [:cpx, :cpx_spc4_data_cx2] => :cpx_cpx_spc4_data_cx2
  port [:cpx, :cpx_spc5_data_cx2] => :cpx_cpx_spc5_data_cx2
  port [:cpx, :cpx_spc6_data_cx2] => :cpx_cpx_spc6_data_cx2
  port [:cpx, :cpx_spc7_data_cx2] => :cpx_cpx_spc7_data_cx2
  port :io_cpx_data_ca => [:cpx, :io_cpx_data_ca]
  port :io_cpx_req_cq => [:cpx, :io_cpx_req_cq]
  port :sctag0_cpx_atom_cq => [:cpx, :sctag0_cpx_atom_cq]
  port :sctag0_cpx_data_ca => [:cpx, :sctag0_cpx_data_ca]
  port :sctag0_cpx_req_cq => [:cpx, :sctag0_cpx_req_cq]
  port :sctag1_cpx_atom_cq => [:cpx, :sctag1_cpx_atom_cq]
  port :sctag1_cpx_data_ca => [:cpx, :sctag1_cpx_data_ca]
  port :sctag1_cpx_req_cq => [:cpx, :sctag1_cpx_req_cq]
  port :sctag2_cpx_atom_cq => [:cpx, :sctag2_cpx_atom_cq]
  port :sctag2_cpx_data_ca => [:cpx, :sctag2_cpx_data_ca]
  port :sctag2_cpx_req_cq => [:cpx, :sctag2_cpx_req_cq]
  port :sctag3_cpx_atom_cq => [:cpx, :sctag3_cpx_atom_cq]
  port :sctag3_cpx_data_ca => [:cpx, :sctag3_cpx_data_ca]
  port :sctag3_cpx_req_cq => [:cpx, :sctag3_cpx_req_cq]
  port :sctag4_cpx_atom_cq => [:cpx, :sctag4_cpx_atom_cq]
  port :sctag4_cpx_data_ca => [:cpx, :sctag4_cpx_data_ca]
  port :sctag4_cpx_req_cq => [:cpx, :sctag4_cpx_req_cq]
  port :sctag5_cpx_atom_cq => [:cpx, :sctag5_cpx_atom_cq]
  port :sctag5_cpx_data_ca => [:cpx, :sctag5_cpx_data_ca]
  port :sctag5_cpx_req_cq => [:cpx, :sctag5_cpx_req_cq]
  port :sctag6_cpx_atom_cq => [:cpx, :sctag6_cpx_atom_cq]
  port :sctag6_cpx_data_ca => [:cpx, :sctag6_cpx_data_ca]
  port :sctag6_cpx_req_cq => [:cpx, :sctag6_cpx_req_cq]
  port :sctag7_cpx_atom_cq => [:cpx, :sctag7_cpx_atom_cq]
  port :sctag7_cpx_data_ca => [:cpx, :sctag7_cpx_data_ca]
  port :sctag7_cpx_req_cq => [:cpx, :sctag7_cpx_req_cq]
  port :tcu_scan_en_buf => [:cpx, :tcu_scan_en]
  port :l2clk => [:cpx, :l2clk]
  port :clkgen_scanout => [:cpx, :scan_in]
  port :tcu_pce_ov_r => [:cpx, :tcu_pce_ov]
  port :ccx_aclk => [:cpx, :ccx_aclk]
  port :ccx_bclk => [:cpx, :ccx_bclk]
  port [:cpx, :scan_out] => :scan_out_0

  instance :pcx, Pcx
  port [:pcx, :pcx_fpio_data_px2] => :pcx_pcx_fpio_data_px2
  port [:pcx, :pcx_fpio_data_rdy_px1] => :pcx_fpio_data_rdy_px1
  port [:pcx, :pcx_sctag0_atm_px1] => :pcx_sctag0_atm_px1
  port [:pcx, :pcx_sctag0_data_px2] => :pcx_pcx_sctag0_data_px2
  port [:pcx, :pcx_sctag0_data_rdy_px1] => :pcx_sctag0_data_rdy_px1
  port [:pcx, :pcx_sctag1_atm_px1] => :pcx_sctag1_atm_px1
  port [:pcx, :pcx_sctag1_data_px2] => :pcx_pcx_sctag1_data_px2
  port [:pcx, :pcx_sctag1_data_rdy_px1] => :pcx_sctag1_data_rdy_px1
  port [:pcx, :pcx_sctag2_atm_px1] => :pcx_sctag2_atm_px1
  port [:pcx, :pcx_sctag2_data_px2] => :pcx_pcx_sctag2_data_px2
  port [:pcx, :pcx_sctag2_data_rdy_px1] => :pcx_sctag2_data_rdy_px1
  port [:pcx, :pcx_sctag3_atm_px1] => :pcx_sctag3_atm_px1
  port [:pcx, :pcx_sctag3_data_px2] => :pcx_pcx_sctag3_data_px2
  port [:pcx, :pcx_sctag3_data_rdy_px1] => :pcx_sctag3_data_rdy_px1
  port [:pcx, :pcx_sctag4_atm_px1] => :pcx_sctag4_atm_px1
  port [:pcx, :pcx_sctag4_data_px2] => :pcx_pcx_sctag4_data_px2
  port [:pcx, :pcx_sctag4_data_rdy_px1] => :pcx_sctag4_data_rdy_px1
  port [:pcx, :pcx_sctag5_atm_px1] => :pcx_sctag5_atm_px1
  port [:pcx, :pcx_sctag5_data_px2] => :pcx_pcx_sctag5_data_px2
  port [:pcx, :pcx_sctag5_data_rdy_px1] => :pcx_sctag5_data_rdy_px1
  port [:pcx, :pcx_sctag6_atm_px1] => :pcx_sctag6_atm_px1
  port [:pcx, :pcx_sctag6_data_px2] => :pcx_pcx_sctag6_data_px2
  port [:pcx, :pcx_sctag6_data_rdy_px1] => :pcx_sctag6_data_rdy_px1
  port [:pcx, :pcx_sctag7_atm_px1] => :pcx_sctag7_atm_px1
  port [:pcx, :pcx_sctag7_data_px2] => :pcx_pcx_sctag7_data_px2
  port [:pcx, :pcx_sctag7_data_rdy_px1] => :pcx_sctag7_data_rdy_px1
  port [:pcx, :pcx_spc0_grant_px] => :pcx_pcx_spc0_grant_px
  port [:pcx, :pcx_spc1_grant_px] => :pcx_pcx_spc1_grant_px
  port [:pcx, :pcx_spc2_grant_px] => :pcx_pcx_spc2_grant_px
  port [:pcx, :pcx_spc3_grant_px] => :pcx_pcx_spc3_grant_px
  port [:pcx, :pcx_spc4_grant_px] => :pcx_pcx_spc4_grant_px
  port [:pcx, :pcx_spc5_grant_px] => :pcx_pcx_spc5_grant_px
  port [:pcx, :pcx_spc6_grant_px] => :pcx_pcx_spc6_grant_px
  port [:pcx, :pcx_spc7_grant_px] => :pcx_pcx_spc7_grant_px
  port :io_pcx_stall_pq => [:pcx, :io_pcx_stall_pq]
  port :sctag0_pcx_stall_pq => [:pcx, :sctag0_pcx_stall_pq]
  port :sctag1_pcx_stall_pq => [:pcx, :sctag1_pcx_stall_pq]
  port :sctag2_pcx_stall_pq => [:pcx, :sctag2_pcx_stall_pq]
  port :sctag3_pcx_stall_pq => [:pcx, :sctag3_pcx_stall_pq]
  port :sctag4_pcx_stall_pq => [:pcx, :sctag4_pcx_stall_pq]
  port :sctag5_pcx_stall_pq => [:pcx, :sctag5_pcx_stall_pq]
  port :sctag6_pcx_stall_pq => [:pcx, :sctag6_pcx_stall_pq]
  port :sctag7_pcx_stall_pq => [:pcx, :sctag7_pcx_stall_pq]
  port :spc0_pcx_data_pa => [:pcx, :spc0_pcx_data_pa]
  port :spc0_pcx_req_pq => [:pcx, :spc0_pcx_req_pq]
  port :spc0_pcx_atm_pq => [:pcx, :spc0_pcx_atm_pq]
  port :spc1_pcx_data_pa => [:pcx, :spc1_pcx_data_pa]
  port :spc1_pcx_req_pq => [:pcx, :spc1_pcx_req_pq]
  port :spc1_pcx_atm_pq => [:pcx, :spc1_pcx_atm_pq]
  port :spc2_pcx_data_pa => [:pcx, :spc2_pcx_data_pa]
  port :spc2_pcx_req_pq => [:pcx, :spc2_pcx_req_pq]
  port :spc2_pcx_atm_pq => [:pcx, :spc2_pcx_atm_pq]
  port :spc3_pcx_data_pa => [:pcx, :spc3_pcx_data_pa]
  port :spc3_pcx_req_pq => [:pcx, :spc3_pcx_req_pq]
  port :spc3_pcx_atm_pq => [:pcx, :spc3_pcx_atm_pq]
  port :spc4_pcx_data_pa => [:pcx, :spc4_pcx_data_pa]
  port :spc4_pcx_req_pq => [:pcx, :spc4_pcx_req_pq]
  port :spc4_pcx_atm_pq => [:pcx, :spc4_pcx_atm_pq]
  port :spc5_pcx_data_pa => [:pcx, :spc5_pcx_data_pa]
  port :spc5_pcx_req_pq => [:pcx, :spc5_pcx_req_pq]
  port :spc5_pcx_atm_pq => [:pcx, :spc5_pcx_atm_pq]
  port :spc6_pcx_data_pa => [:pcx, :spc6_pcx_data_pa]
  port :spc6_pcx_req_pq => [:pcx, :spc6_pcx_req_pq]
  port :spc6_pcx_atm_pq => [:pcx, :spc6_pcx_atm_pq]
  port :spc7_pcx_data_pa => [:pcx, :spc7_pcx_data_pa]
  port :spc7_pcx_req_pq => [:pcx, :spc7_pcx_req_pq]
  port :spc7_pcx_atm_pq => [:pcx, :spc7_pcx_atm_pq]
  port :tcu_scan_en_buf => [:pcx, :tcu_scan_en]
  port :l2clk => [:pcx, :l2clk]
  port :pcx_scan_in => [:pcx, :scan_in]
  port :tcu_pce_ov_r => [:pcx, :tcu_pce_ov]
  port :ccx_aclk => [:pcx, :ccx_aclk]
  port :ccx_bclk => [:pcx, :ccx_bclk]
  port [:pcx, :scan_out] => :pcx_scan_out

  instance :trep0, CcxTrep
  port [:trep0, :cpu_rep_out] => :trep0_cpu_rep_out
  port :cpu_rep0_in => [:trep0, :cpu_rep_in]

  instance :trep1, CcxTrep
  port [:trep1, :cpu_rep_out] => :trep1_cpu_rep_out
  port :cpu_rep1_in => [:trep1, :cpu_rep_in]

  instance :tstgl, CcxTstg
  port [:tstgl, :dout] => :tstgl_dout
  port :ccx_lstg_in => [:tstgl, :din]
  port :l2clk => [:tstgl, :l2clk]
  port :pcx_scan_out => [:tstgl, :scan_in]
  port [:tstgl, :scan_out] => :tstgl_scan_out
  port :ccx_aclk => [:tstgl, :tcu_aclk]
  port :ccx_bclk => [:tstgl, :tcu_bclk]
  port :tcu_scan_en_buf => [:tstgl, :tcu_scan_en]
  port :tcu_pce_ov_r => [:tstgl, :tcu_pce_ov]
  port :tstgl_local_stop => [:tstgl, :local_stop]

  instance :tstgr, CcxTstg
  port [:tstgr, :dout] => :tstgr_dout
  port :ccx_rstg_in => [:tstgr, :din]
  port :l2clk => [:tstgr, :l2clk]
  port :tstgl_scan_out => [:tstgr, :scan_in]
  port [:tstgr, :scan_out] => :scan_out_1
  port :ccx_aclk => [:tstgr, :tcu_aclk]
  port :ccx_bclk => [:tstgr, :tcu_bclk]
  port :tcu_scan_en_buf => [:tstgr, :tcu_scan_en]
  port :tcu_pce_ov_r => [:tstgr, :tcu_pce_ov]
  port :tstgr_local_stop => [:tstgr, :local_stop]

  instance :i_buf_scan, BuffMacroDbuff32xRep1StackNoneWidth2
  port :i_buf_scan_din => [:i_buf_scan, :din]
  port [:i_buf_scan, :dout] => :i_buf_scan_dout

  behavior do
    i_buf_test_r_din <= cat(scan_in, tcu_pce_ov, tcu_aclk, tcu_bclk, tcu_scan_en, cluster_arst_l, tcu_atpg_mode)
    tcu_atpg_mode_buf <= i_buf_test_r_dout[0]
    cluster_arst_l_buf <= i_buf_test_r_dout[1]
    tcu_scan_en_buf <= i_buf_test_r_dout[2]
    tcu_bclk_buf <= i_buf_test_r_dout[3]
    tcu_aclk_buf <= i_buf_test_r_dout[4]
    tcu_pce_ov_buf <= i_buf_test_r_dout[5]
    scan_in_buf <= i_buf_test_r_dout[7..6]
    clk_ccx_tcu_wr_inhibit <= lit(0, width: 1)
    clk_ccx_rst_wmr_protect <= lit(0, width: 1)
    clk_ccx_rst_wmr_ <= lit(1, width: 1)
    clk_ccx_rst_por_ <= lit(1, width: 1)
    clk_ccx_ccu_cmp_slow_sync_en <= lit(0, width: 1)
    clk_ccx_ccu_slow_cmp_sync_en <= lit(0, width: 1)
    clk_ccx_tcu_div_bypass_left <= lit(0, width: 1)
    clk_ccx_tcu_div_bypass_right <= lit(0, width: 1)
    clk_ccx_ccu_div_ph <= lit(1, width: 1)
    clk_ccx_cluster_div_en <= lit(0, width: 1)
    clk_ccx_clk_ext <= lit(0, width: 1)
    clk_ccx_ccu_serdes_dtm <= lit(0, width: 1)
    clk_ccx_scan_in <= scan_in_buf[0]
    cpx_io_grant_cx <= cpx_cpx_io_grant_cx
    cpx_sctag0_grant_cx <= cpx_cpx_sctag0_grant_cx
    cpx_sctag1_grant_cx <= cpx_cpx_sctag1_grant_cx
    cpx_sctag2_grant_cx <= cpx_cpx_sctag2_grant_cx
    cpx_sctag3_grant_cx <= cpx_cpx_sctag3_grant_cx
    cpx_sctag4_grant_cx <= cpx_cpx_sctag4_grant_cx
    cpx_sctag5_grant_cx <= cpx_cpx_sctag5_grant_cx
    cpx_sctag6_grant_cx <= cpx_cpx_sctag6_grant_cx
    cpx_sctag7_grant_cx <= cpx_cpx_sctag7_grant_cx
    cpx_spc0_data_cx2 <= cpx_cpx_spc0_data_cx2
    cpx_spc1_data_cx2 <= cpx_cpx_spc1_data_cx2
    cpx_spc2_data_cx2 <= cpx_cpx_spc2_data_cx2
    cpx_spc3_data_cx2 <= cpx_cpx_spc3_data_cx2
    cpx_spc4_data_cx2 <= cpx_cpx_spc4_data_cx2
    cpx_spc5_data_cx2 <= cpx_cpx_spc5_data_cx2
    cpx_spc6_data_cx2 <= cpx_cpx_spc6_data_cx2
    cpx_spc7_data_cx2 <= cpx_cpx_spc7_data_cx2
    pcx_fpio_data_px2 <= pcx_pcx_fpio_data_px2
    pcx_sctag0_data_px2 <= pcx_pcx_sctag0_data_px2
    pcx_sctag1_data_px2 <= pcx_pcx_sctag1_data_px2
    pcx_sctag2_data_px2 <= pcx_pcx_sctag2_data_px2
    pcx_sctag3_data_px2 <= pcx_pcx_sctag3_data_px2
    pcx_sctag4_data_px2 <= pcx_pcx_sctag4_data_px2
    pcx_sctag5_data_px2 <= pcx_pcx_sctag5_data_px2
    pcx_sctag6_data_px2 <= pcx_pcx_sctag6_data_px2
    pcx_sctag7_data_px2 <= pcx_pcx_sctag7_data_px2
    pcx_spc0_grant_px <= pcx_pcx_spc0_grant_px
    pcx_spc1_grant_px <= pcx_pcx_spc1_grant_px
    pcx_spc2_grant_px <= pcx_pcx_spc2_grant_px
    pcx_spc3_grant_px <= pcx_pcx_spc3_grant_px
    pcx_spc4_grant_px <= pcx_pcx_spc4_grant_px
    pcx_spc5_grant_px <= pcx_pcx_spc5_grant_px
    pcx_spc6_grant_px <= pcx_pcx_spc6_grant_px
    pcx_spc7_grant_px <= pcx_pcx_spc7_grant_px
    pcx_scan_in <= scan_in_buf[1]
    cpu_rep0_out <= trep0_cpu_rep_out
    cpu_rep1_out <= trep1_cpu_rep_out
    ccx_lstg_out <= tstgl_dout
    tstgl_local_stop <= lit(0, width: 1)
    ccx_rstg_out <= tstgr_dout
    tstgr_local_stop <= lit(0, width: 1)
    i_buf_scan_din <= cat(scan_out_1, scan_out_0)
    scan_out <= i_buf_scan_dout
  end
end

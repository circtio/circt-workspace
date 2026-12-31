# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu_mdp_dp.v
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

# design/sys/iop/spc/exu/rtl/exu_mdp_dp.v:35 (fixed configuration)
class ExuMdpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu_mdp_dp"
  end

  input :tcu_dectest
  input :tcu_muxtest
  input :dec_fgu_sel_e, width: 2
  input :dec_fgu_sel_m, width: 2
  input :dec_lsu_sel0_e
  input :dec_lsu_sel1_e
  input :dec_rs1_addr0_e
  input :dec_rs1_addr1_e
  input :dec_lsu_sel0_lower_e
  input :dec_lsu_sel1_lower_e
  input :dec_lsu_sel0_upper_e
  input :dec_lsu_sel1_upper_e
  input :dec_rs1_addr0_upper_e
  input :dec_rs1_addr1_upper_e
  input :exu0_mdp_mux_sel_e, width: 6
  input :exu1_mdp_mux_sel_e, width: 6
  input :exu_ms_icc0_e
  input :exu_ms_icc1_e
  input :exu_rs1_data0_e, width: 64
  input :exu_rs1_data1_e, width: 64
  input :exu_rs2_data0_e, width: 64
  input :exu_rs2_data1_e, width: 64
  input :exu_y_data0_e, width: 32
  input :exu_y_data1_e, width: 32
  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  input :exu_store_data0_e, width: 64
  input :exu_store_data1_e, width: 64
  input :exu_ecc_winop_flush_m, width: 2
  input :exu_gsr_data0_m, width: 32
  input :exu_gsr_data1_m, width: 32
  input :exu_gsr_vld0_m, width: 2
  input :exu_gsr_vld1_m, width: 2
  input :exu_cmov_true_m, width: 2
  input :lsu_exu_address_e, width: 35
  input :lsu_sel_lsu_addr_e
  output :exu_fgu_rs1_e, width: 64
  output :exu_fgu_rs2_e, width: 64
  output :exu_fgu_gsr_m, width: 32
  output :exu_fgu_gsr_vld_m, width: 2
  output :exu_fgu_flush_m
  output :exu_fgu_fmov_vld_m
  output :exu_lsu_address_e, width: 48
  output :exu_lsu_store_data_e, width: 64
  output :exu_lsu_rs2_e, width: 8

  wire :test
  wire :exu_rs1_data0_b31
  wire :exu_rs2_data0_b31
  wire :exu_rs1_data1_b31
  wire :exu_rs2_data1_b31
  wire :rs1_data0_early_mux, width: 64
  wire :rs1_data0_early, width: 64
  wire :rs1_data1_early, width: 64
  wire :rs2_data0_early_mux, width: 32
  wire :rs2_data0_early, width: 64
  wire :rs2_data1_early, width: 64
  wire :rs1_e, width: 64
  wire :rs2_e, width: 64
  wire :fmov_vld_m
  wire :flush_m
  wire :gsr_vld_m, width: 2
  wire :gsr_m, width: 32
  wire :tcu_muxtest_rep0
  wire :store_data_e, width: 64
  wire :i_fp_buff0_din, width: 2
  wire :i_fp_buff0_dout, width: 2
  wire :i_fp_buff1_din, width: 2
  wire :i_fp_buff1_dout, width: 2
  wire :i_fp_mux_rs1_early0_din0, width: 64
  wire :i_fp_mux_rs1_early0_din1, width: 64
  wire :i_fp_mux_rs1_early0_din2, width: 64
  wire :i_fp_mux_rs1_early0_din3, width: 64
  wire :i_fp_mux_rs1_early0_din4, width: 64
  wire :i_fp_mux_rs1_early0_sel0
  wire :i_fp_mux_rs1_early0_sel1
  wire :i_fp_mux_rs1_early0_sel2
  wire :i_fp_mux_rs1_early0_sel3
  wire :i_fp_mux_rs1_early0_dout, width: 64
  wire :i_fp_buf_rs1_early0_dout, width: 64
  wire :i_fp_mux_rs1_early1_din0, width: 64
  wire :i_fp_mux_rs1_early1_din1, width: 64
  wire :i_fp_mux_rs1_early1_din2, width: 64
  wire :i_fp_mux_rs1_early1_din3, width: 64
  wire :i_fp_mux_rs1_early1_din4, width: 64
  wire :i_fp_mux_rs1_early1_sel0
  wire :i_fp_mux_rs1_early1_sel1
  wire :i_fp_mux_rs1_early1_sel2
  wire :i_fp_mux_rs1_early1_sel3
  wire :i_fp_mux_rs1_early1_dout, width: 64
  wire :i_fp_mux_rs2_early0_din0, width: 32
  wire :i_fp_mux_rs2_early0_sel0
  wire :i_fp_mux_rs2_early0_din1, width: 32
  wire :i_fp_mux_rs2_early0_sel1
  wire :i_fp_mux_rs2_early0_dout, width: 32
  wire :i_fp_buf_rs2_early0_dout, width: 32
  wire :i_fp_mux_rs2_early1_din0, width: 32
  wire :i_fp_mux_rs2_early1_sel0
  wire :i_fp_mux_rs2_early1_din1, width: 32
  wire :i_fp_mux_rs2_early1_sel1
  wire :i_fp_mux_rs2_early1_dout, width: 32
  wire :i_fp_mux_rs1_sel0
  wire :i_fp_mux_rs1_sel1
  wire :i_fp_mux_rs1_dout, width: 64
  wire :i_fp_buf_rs1_dout, width: 64
  wire :i_fp_mux_rs2_sel0
  wire :i_fp_mux_rs2_sel1
  wire :i_fp_mux_rs2_dout, width: 64
  wire :i_fp_buf_rs2_dout, width: 64
  wire :i_ls_buf_rs2_din, width: 8
  wire :i_ls_buf_rs2_dout, width: 8
  wire :i_fp_mux_gsr_din0, width: 36
  wire :i_fp_mux_gsr_sel0
  wire :i_fp_mux_gsr_din1, width: 36
  wire :i_fp_mux_gsr_sel1
  wire :i_fp_mux_gsr_dout, width: 36
  wire :i_fp_buf_gsr_din, width: 36
  wire :i_fp_buf_gsr_dout, width: 36
  wire :i_ls_mux_addr_l_din0, width: 32
  wire :i_ls_mux_addr_l_din1, width: 32
  wire :i_ls_mux_addr_l_din2, width: 32
  wire :i_ls_mux_addr_l_din3, width: 32
  wire :i_ls_mux_addr_l_din4, width: 32
  wire :i_ls_mux_addr_l_din5, width: 32
  wire :i_ls_mux_addr_l_dout, width: 32
  wire :i_ls_mux_addr_h_din0, width: 16
  wire :i_ls_mux_addr_h_din1, width: 16
  wire :i_ls_mux_addr_h_din2, width: 16
  wire :i_ls_mux_addr_h_din3, width: 16
  wire :i_ls_mux_addr_h_din4, width: 16
  wire :i_ls_mux_addr_h_din5, width: 16
  wire :i_ls_mux_addr_h_dout, width: 16
  wire :i_ls_mux_store_dout, width: 64
  wire :i_ls_buf_store_dout, width: 64
  wire :rs2_data0_early_31_0, width: 32
  wire :rs2_data1_early_31_0, width: 32

  instance :i_fp_buff0, ExuMdpDpBuffMacroWidth2
  port :i_fp_buff0_din => [:i_fp_buff0, :din]
  port [:i_fp_buff0, :dout] => :i_fp_buff0_dout

  instance :i_fp_buff1, ExuMdpDpBuffMacroWidth2
  port :i_fp_buff1_din => [:i_fp_buff1, :din]
  port [:i_fp_buff1, :dout] => :i_fp_buff1_dout

  instance :i_fp_mux_rs1_early0, ExuMdpDpMuxMacroMuxAopePorts5Stack72cWidth64
  port :i_fp_mux_rs1_early0_din0 => [:i_fp_mux_rs1_early0, :din0]
  port :i_fp_mux_rs1_early0_din1 => [:i_fp_mux_rs1_early0, :din1]
  port :i_fp_mux_rs1_early0_din2 => [:i_fp_mux_rs1_early0, :din2]
  port :i_fp_mux_rs1_early0_din3 => [:i_fp_mux_rs1_early0, :din3]
  port :i_fp_mux_rs1_early0_din4 => [:i_fp_mux_rs1_early0, :din4]
  port :i_fp_mux_rs1_early0_sel0 => [:i_fp_mux_rs1_early0, :sel0]
  port :i_fp_mux_rs1_early0_sel1 => [:i_fp_mux_rs1_early0, :sel1]
  port :i_fp_mux_rs1_early0_sel2 => [:i_fp_mux_rs1_early0, :sel2]
  port :i_fp_mux_rs1_early0_sel3 => [:i_fp_mux_rs1_early0, :sel3]
  port [:i_fp_mux_rs1_early0, :dout] => :i_fp_mux_rs1_early0_dout

  instance :i_fp_buf_rs1_early0, ExuMdpDpBuffMacroStack72cWidth64
  port :rs1_data0_early_mux => [:i_fp_buf_rs1_early0, :din]
  port [:i_fp_buf_rs1_early0, :dout] => :i_fp_buf_rs1_early0_dout

  instance :i_fp_mux_rs1_early1, ExuMdpDpMuxMacroMuxAopePorts5Stack72cWidth64
  port :i_fp_mux_rs1_early1_din0 => [:i_fp_mux_rs1_early1, :din0]
  port :i_fp_mux_rs1_early1_din1 => [:i_fp_mux_rs1_early1, :din1]
  port :i_fp_mux_rs1_early1_din2 => [:i_fp_mux_rs1_early1, :din2]
  port :i_fp_mux_rs1_early1_din3 => [:i_fp_mux_rs1_early1, :din3]
  port :i_fp_mux_rs1_early1_din4 => [:i_fp_mux_rs1_early1, :din4]
  port :i_fp_mux_rs1_early1_sel0 => [:i_fp_mux_rs1_early1, :sel0]
  port :i_fp_mux_rs1_early1_sel1 => [:i_fp_mux_rs1_early1, :sel1]
  port :i_fp_mux_rs1_early1_sel2 => [:i_fp_mux_rs1_early1, :sel2]
  port :i_fp_mux_rs1_early1_sel3 => [:i_fp_mux_rs1_early1, :sel3]
  port [:i_fp_mux_rs1_early1, :dout] => :i_fp_mux_rs1_early1_dout

  instance :i_fp_mux_rs2_early0, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth32
  port :i_fp_mux_rs2_early0_din0 => [:i_fp_mux_rs2_early0, :din0]
  port :i_fp_mux_rs2_early0_sel0 => [:i_fp_mux_rs2_early0, :sel0]
  port :i_fp_mux_rs2_early0_din1 => [:i_fp_mux_rs2_early0, :din1]
  port :i_fp_mux_rs2_early0_sel1 => [:i_fp_mux_rs2_early0, :sel1]
  port [:i_fp_mux_rs2_early0, :dout] => :i_fp_mux_rs2_early0_dout

  instance :i_fp_buf_rs2_early0, ExuMdpDpBuffMacroStack72cWidth32
  port :rs2_data0_early_mux => [:i_fp_buf_rs2_early0, :din]
  port [:i_fp_buf_rs2_early0, :dout] => :i_fp_buf_rs2_early0_dout

  instance :i_fp_mux_rs2_early1, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth32
  port :i_fp_mux_rs2_early1_din0 => [:i_fp_mux_rs2_early1, :din0]
  port :i_fp_mux_rs2_early1_sel0 => [:i_fp_mux_rs2_early1, :sel0]
  port :i_fp_mux_rs2_early1_din1 => [:i_fp_mux_rs2_early1, :din1]
  port :i_fp_mux_rs2_early1_sel1 => [:i_fp_mux_rs2_early1, :sel1]
  port [:i_fp_mux_rs2_early1, :dout] => :i_fp_mux_rs2_early1_dout

  instance :i_fp_mux_rs1, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth64
  port :rs1_data0_early => [:i_fp_mux_rs1, :din0]
  port :i_fp_mux_rs1_sel0 => [:i_fp_mux_rs1, :sel0]
  port :rs1_data1_early => [:i_fp_mux_rs1, :din1]
  port :i_fp_mux_rs1_sel1 => [:i_fp_mux_rs1, :sel1]
  port [:i_fp_mux_rs1, :dout] => :i_fp_mux_rs1_dout

  instance :i_fp_buf_rs1, ExuMdpDpBuffMacroStack72cWidth64
  port :rs1_e => [:i_fp_buf_rs1, :din]
  port [:i_fp_buf_rs1, :dout] => :i_fp_buf_rs1_dout

  instance :i_fp_mux_rs2, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth64
  port :rs2_data0_early => [:i_fp_mux_rs2, :din0]
  port :i_fp_mux_rs2_sel0 => [:i_fp_mux_rs2, :sel0]
  port :rs2_data1_early => [:i_fp_mux_rs2, :din1]
  port :i_fp_mux_rs2_sel1 => [:i_fp_mux_rs2, :sel1]
  port [:i_fp_mux_rs2, :dout] => :i_fp_mux_rs2_dout

  instance :i_fp_buf_rs2, ExuMdpDpBuffMacroStack72cWidth64
  port :rs2_e => [:i_fp_buf_rs2, :din]
  port [:i_fp_buf_rs2, :dout] => :i_fp_buf_rs2_dout

  instance :i_ls_buf_rs2, ExuMdpDpBuffMacroStack72cWidth8
  port :i_ls_buf_rs2_din => [:i_ls_buf_rs2, :din]
  port [:i_ls_buf_rs2, :dout] => :i_ls_buf_rs2_dout

  instance :i_fp_mux_gsr, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth36
  port :i_fp_mux_gsr_din0 => [:i_fp_mux_gsr, :din0]
  port :i_fp_mux_gsr_sel0 => [:i_fp_mux_gsr, :sel0]
  port :i_fp_mux_gsr_din1 => [:i_fp_mux_gsr, :din1]
  port :i_fp_mux_gsr_sel1 => [:i_fp_mux_gsr, :sel1]
  port [:i_fp_mux_gsr, :dout] => :i_fp_mux_gsr_dout

  instance :i_fp_buf_gsr, ExuMdpDpBuffMacroStack72cWidth36
  port :i_fp_buf_gsr_din => [:i_fp_buf_gsr, :din]
  port [:i_fp_buf_gsr, :dout] => :i_fp_buf_gsr_dout

  instance :tst_mux_rep0, ExuMdpDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :i_ls_mux_addr_l, ExuMdpDpMuxMacroDmux32xMuxPgpePorts6Stack72cWidth32
  port :i_ls_mux_addr_l_din0 => [:i_ls_mux_addr_l, :din0]
  port :i_ls_mux_addr_l_din1 => [:i_ls_mux_addr_l, :din1]
  port :i_ls_mux_addr_l_din2 => [:i_ls_mux_addr_l, :din2]
  port :i_ls_mux_addr_l_din3 => [:i_ls_mux_addr_l, :din3]
  port :i_ls_mux_addr_l_din4 => [:i_ls_mux_addr_l, :din4]
  port :i_ls_mux_addr_l_din5 => [:i_ls_mux_addr_l, :din5]
  port :lsu_sel_lsu_addr_e => [:i_ls_mux_addr_l, :sel0]
  port :dec_rs1_addr0_e => [:i_ls_mux_addr_l, :sel1]
  port :dec_rs1_addr1_e => [:i_ls_mux_addr_l, :sel2]
  port :dec_lsu_sel0_lower_e => [:i_ls_mux_addr_l, :sel3]
  port :dec_lsu_sel1_lower_e => [:i_ls_mux_addr_l, :sel4]
  port :tcu_muxtest_rep0 => [:i_ls_mux_addr_l, :muxtst]
  port :test => [:i_ls_mux_addr_l, :test]
  port [:i_ls_mux_addr_l, :dout] => :i_ls_mux_addr_l_dout

  instance :i_ls_mux_addr_h, ExuMdpDpMuxMacroDmux32xMuxPgpePorts6Stack72cWidth16
  port :i_ls_mux_addr_h_din0 => [:i_ls_mux_addr_h, :din0]
  port :i_ls_mux_addr_h_din1 => [:i_ls_mux_addr_h, :din1]
  port :i_ls_mux_addr_h_din2 => [:i_ls_mux_addr_h, :din2]
  port :i_ls_mux_addr_h_din3 => [:i_ls_mux_addr_h, :din3]
  port :i_ls_mux_addr_h_din4 => [:i_ls_mux_addr_h, :din4]
  port :i_ls_mux_addr_h_din5 => [:i_ls_mux_addr_h, :din5]
  port :lsu_sel_lsu_addr_e => [:i_ls_mux_addr_h, :sel0]
  port :dec_rs1_addr0_upper_e => [:i_ls_mux_addr_h, :sel1]
  port :dec_rs1_addr1_upper_e => [:i_ls_mux_addr_h, :sel2]
  port :dec_lsu_sel0_upper_e => [:i_ls_mux_addr_h, :sel3]
  port :dec_lsu_sel1_upper_e => [:i_ls_mux_addr_h, :sel4]
  port :tcu_muxtest_rep0 => [:i_ls_mux_addr_h, :muxtst]
  port :test => [:i_ls_mux_addr_h, :test]
  port [:i_ls_mux_addr_h, :dout] => :i_ls_mux_addr_h_dout

  instance :i_ls_mux_store, ExuMdpDpMuxMacroMuxAonpePorts2Stack72cWidth64
  port :exu_store_data0_e => [:i_ls_mux_store, :din0]
  port :dec_lsu_sel0_e => [:i_ls_mux_store, :sel0]
  port :exu_store_data1_e => [:i_ls_mux_store, :din1]
  port :dec_lsu_sel1_e => [:i_ls_mux_store, :sel1]
  port [:i_ls_mux_store, :dout] => :i_ls_mux_store_dout

  instance :i_ls_buf_store, ExuMdpDpBuffMacroStack72cWidth64
  port :store_data_e => [:i_ls_buf_store, :din]
  port [:i_ls_buf_store, :dout] => :i_ls_buf_store_dout

  behavior do
    test <= tcu_dectest
    i_fp_buff0_din <= cat(exu_rs1_data0_e[31], exu_rs2_data0_e[31])
    exu_rs2_data0_b31 <= i_fp_buff0_dout[0]
    exu_rs1_data0_b31 <= i_fp_buff0_dout[1]
    i_fp_buff1_din <= cat(exu_rs1_data1_e[31], exu_rs2_data1_e[31])
    exu_rs2_data1_b31 <= i_fp_buff1_dout[0]
    exu_rs1_data1_b31 <= i_fp_buff1_dout[1]
    i_fp_mux_rs1_early0_din0 <= cat(exu_rs1_data0_b31.replicate(32), exu_rs1_data0_e[31..0])
    i_fp_mux_rs1_early0_din1 <= cat(lit(0, width: 1).replicate(32), exu_rs1_data0_e[31..0])
    i_fp_mux_rs1_early0_din2 <= cat(exu_y_data0_e, exu_rs1_data0_e[31..0])
    i_fp_mux_rs1_early0_din3 <= cat(
      lit(0, width: 1).replicate(30), exu_y_data0_e[0], lit(0, width: 1), exu_ms_icc0_e,
      exu_rs1_data0_e[31..1]
    )
    i_fp_mux_rs1_early0_din4 <= cat(exu_rs1_data0_e[63..32], exu_rs1_data0_e[31..0])
    i_fp_mux_rs1_early0_sel0 <= exu0_mdp_mux_sel_e[0]
    i_fp_mux_rs1_early0_sel1 <= exu0_mdp_mux_sel_e[1]
    i_fp_mux_rs1_early0_sel2 <= exu0_mdp_mux_sel_e[2]
    i_fp_mux_rs1_early0_sel3 <= exu0_mdp_mux_sel_e[3]
    rs1_data0_early_mux <= i_fp_mux_rs1_early0_dout
    rs1_data0_early <= i_fp_buf_rs1_early0_dout
    i_fp_mux_rs1_early1_din0 <= cat(exu_rs1_data1_b31.replicate(32), exu_rs1_data1_e[31..0])
    i_fp_mux_rs1_early1_din1 <= cat(lit(0, width: 1).replicate(32), exu_rs1_data1_e[31..0])
    i_fp_mux_rs1_early1_din2 <= cat(exu_y_data1_e, exu_rs1_data1_e[31..0])
    i_fp_mux_rs1_early1_din3 <= cat(
      lit(0, width: 1).replicate(30), exu_y_data1_e[0], lit(0, width: 1), exu_ms_icc1_e,
      exu_rs1_data1_e[31..1]
    )
    i_fp_mux_rs1_early1_din4 <= cat(exu_rs1_data1_e[63..32], exu_rs1_data1_e[31..0])
    i_fp_mux_rs1_early1_sel0 <= exu1_mdp_mux_sel_e[0]
    i_fp_mux_rs1_early1_sel1 <= exu1_mdp_mux_sel_e[1]
    i_fp_mux_rs1_early1_sel2 <= exu1_mdp_mux_sel_e[2]
    i_fp_mux_rs1_early1_sel3 <= exu1_mdp_mux_sel_e[3]
    rs1_data1_early <= i_fp_mux_rs1_early1_dout
    i_fp_mux_rs2_early0_din0 <= exu_rs2_data0_b31.replicate(32)
    i_fp_mux_rs2_early0_sel0 <= exu0_mdp_mux_sel_e[4]
    i_fp_mux_rs2_early0_din1 <= exu_rs2_data0_e[63..32]
    i_fp_mux_rs2_early0_sel1 <= exu0_mdp_mux_sel_e[5]
    rs2_data0_early_mux <= i_fp_mux_rs2_early0_dout
    i_fp_mux_rs2_early1_din0 <= exu_rs2_data1_b31.replicate(32)
    i_fp_mux_rs2_early1_sel0 <= exu1_mdp_mux_sel_e[4]
    i_fp_mux_rs2_early1_din1 <= exu_rs2_data1_e[63..32]
    i_fp_mux_rs2_early1_sel1 <= exu1_mdp_mux_sel_e[5]
    i_fp_mux_rs1_sel0 <= dec_fgu_sel_e[0]
    i_fp_mux_rs1_sel1 <= dec_fgu_sel_e[1]
    rs1_e <= i_fp_mux_rs1_dout
    exu_fgu_rs1_e <= i_fp_buf_rs1_dout
    i_fp_mux_rs2_sel0 <= dec_fgu_sel_e[0]
    i_fp_mux_rs2_sel1 <= dec_fgu_sel_e[1]
    rs2_e <= i_fp_mux_rs2_dout
    exu_fgu_rs2_e <= i_fp_buf_rs2_dout
    i_ls_buf_rs2_din <= exu_fgu_rs2_e[7..0]
    exu_lsu_rs2_e <= i_ls_buf_rs2_dout
    i_fp_mux_gsr_din0 <= cat(exu_cmov_true_m[0], exu_ecc_winop_flush_m[0], exu_gsr_vld0_m, exu_gsr_data0_m)
    i_fp_mux_gsr_sel0 <= dec_fgu_sel_m[0]
    i_fp_mux_gsr_din1 <= cat(exu_cmov_true_m[1], exu_ecc_winop_flush_m[1], exu_gsr_vld1_m, exu_gsr_data1_m)
    i_fp_mux_gsr_sel1 <= dec_fgu_sel_m[1]
    gsr_m <= i_fp_mux_gsr_dout[31..0]
    gsr_vld_m <= i_fp_mux_gsr_dout[33..32]
    flush_m <= i_fp_mux_gsr_dout[34]
    fmov_vld_m <= i_fp_mux_gsr_dout[35]
    i_fp_buf_gsr_din <= cat(fmov_vld_m, flush_m, gsr_vld_m, gsr_m)
    exu_fgu_gsr_m <= i_fp_buf_gsr_dout[31..0]
    exu_fgu_gsr_vld_m <= i_fp_buf_gsr_dout[33..32]
    exu_fgu_flush_m <= i_fp_buf_gsr_dout[34]
    exu_fgu_fmov_vld_m <= i_fp_buf_gsr_dout[35]
    i_ls_mux_addr_l_din0 <= cat(lsu_exu_address_e[18..0], lit(0, width: 1).replicate(13))
    i_ls_mux_addr_l_din1 <= exu_rs1_data0_e[31..0]
    i_ls_mux_addr_l_din2 <= exu_rs1_data1_e[31..0]
    i_ls_mux_addr_l_din3 <= exu_address0_e[31..0]
    i_ls_mux_addr_l_din4 <= exu_address1_e[31..0]
    i_ls_mux_addr_l_din5 <= lit(0, width: 32)
    i_ls_mux_addr_h_din0 <= lsu_exu_address_e[34..19]
    i_ls_mux_addr_h_din1 <= exu_rs1_data0_e[47..32]
    i_ls_mux_addr_h_din2 <= exu_rs1_data1_e[47..32]
    i_ls_mux_addr_h_din3 <= exu_address0_e[47..32]
    i_ls_mux_addr_h_din4 <= exu_address1_e[47..32]
    i_ls_mux_addr_h_din5 <= lit(0, width: 16)
    store_data_e <= i_ls_mux_store_dout
    exu_lsu_store_data_e <= i_ls_buf_store_dout
    rs2_data0_early_31_0 <= exu_rs2_data0_e[31..0]
    rs2_data0_early <= cat(i_fp_buf_rs2_early0_dout, rs2_data0_early_31_0)
    rs2_data1_early_31_0 <= exu_rs2_data1_e[31..0]
    rs2_data1_early <= cat(i_fp_mux_rs2_early1_dout, rs2_data1_early_31_0)
    exu_lsu_address_e <= cat(i_ls_mux_addr_h_dout, i_ls_mux_addr_l_dout)
  end
end

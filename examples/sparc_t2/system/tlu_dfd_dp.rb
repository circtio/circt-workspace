# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_dfd_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_dfd_dp.v:35 (fixed configuration)
class TluDfdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_dfd_dp"
  end

  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :scan_in
  input :tcu_scan_en_wmr
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_va_b, width: 48
  input :pct0_target_b, width: 46
  input :pct1_target_b, width: 46
  input :tic_exu_address0_b, width: 2
  input :tic_exu_address1_b, width: 2
  input :fls0_dfd_lsu_inst_b
  input :fls1_dfd_lsu_inst_b
  input :tel0_syndrome, width: 16
  input :tel1_syndrome, width: 16
  input :tlu_tsa_index_0, width: 3
  input :tlu_tsa_index_1, width: 3
  input :ras_dsfar_0, width: 20
  input :ras_dsfar_1, width: 20
  input :ras_dsfar_2, width: 20
  input :ras_dsfar_3, width: 20
  input :ras_dsfar_4, width: 20
  input :ras_dsfar_5, width: 20
  input :ras_dsfar_6, width: 20
  input :ras_dsfar_7, width: 20
  input :ras_dsfar_sel_lsu_va, width: 8
  input :ras_dsfar_sel_ras, width: 8
  input :ras_dsfar_sel_tsa, width: 8
  input :ras_desr_et_0, width: 6
  input :ras_desr_et_1, width: 6
  input :ras_desr_et_2, width: 6
  input :ras_desr_et_3, width: 6
  input :ras_desr_et_4, width: 6
  input :ras_desr_et_5, width: 6
  input :ras_desr_et_6, width: 6
  input :ras_desr_et_7, width: 6
  input :ras_desr_ea_0, width: 11
  input :ras_desr_ea_1, width: 11
  input :ras_desr_ea_2, width: 11
  input :ras_desr_ea_3, width: 11
  input :ras_desr_ea_4, width: 11
  input :ras_desr_ea_5, width: 11
  input :ras_desr_ea_6, width: 11
  input :ras_desr_ea_7, width: 11
  input :ras_desr_me_0
  input :ras_desr_me_1
  input :ras_desr_me_2
  input :ras_desr_me_3
  input :ras_desr_me_4
  input :ras_desr_me_5
  input :ras_desr_me_6
  input :ras_desr_me_7
  input :ras_desr_en, width: 8
  input :ras_write_desr_1st, width: 8
  input :ras_write_desr_2nd, width: 8
  input :ras_fesr_et_0, width: 2
  input :ras_fesr_et_1, width: 2
  input :ras_fesr_et_2, width: 2
  input :ras_fesr_et_3, width: 2
  input :ras_fesr_et_4, width: 2
  input :ras_fesr_et_5, width: 2
  input :ras_fesr_et_6, width: 2
  input :ras_fesr_et_7, width: 2
  input :ras_fesr_ea_0, width: 5
  input :ras_fesr_ea_1, width: 5
  input :ras_fesr_ea_2, width: 5
  input :ras_fesr_ea_3, width: 5
  input :ras_fesr_ea_4, width: 5
  input :ras_fesr_ea_5, width: 5
  input :ras_fesr_ea_6, width: 5
  input :ras_fesr_ea_7, width: 5
  input :ras_fesr_en, width: 8
  input :ras_write_fesr, width: 8
  input :ras_fesr_priv, width: 2
  input :ras_update_priv, width: 8
  input :ras_asi_data, width: 4
  input :ras_rd_dsfar, width: 8
  input :ras_rd_desr, width: 8
  input :ras_rd_fesr, width: 8
  input :asi_wr_dsfar, width: 8
  input :asi_wr_data, width: 62
  output :scan_out
  output :wmr_scan_out
  output :dfd_desr_f, width: 8
  output :dfd_desr_s, width: 8
  output :dfd_fls_desr_f, width: 8
  output :dfd_fls_desr_s, width: 8
  output :dfd_fesr_f, width: 8
  output :dfd_fesr_priv_0, width: 2
  output :dfd_fesr_priv_1, width: 2
  output :dfd_fesr_priv_2, width: 2
  output :dfd_fesr_priv_3, width: 2
  output :dfd_fesr_priv_4, width: 2
  output :dfd_fesr_priv_5, width: 2
  output :dfd_fesr_priv_6, width: 2
  output :dfd_fesr_priv_7, width: 2
  output :dfd_asi_data, width: 48
  output :dfd_asi_desr, width: 19

  wire :clk
  wire :stop
  wire :en
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :wr_data_unused, width: 7
  wire :wr_data, width: 62
  wire :lsu_br_va_0_lat_scanin
  wire :lsu_br_va_0_lat_scanout
  wire :lsu_br_va_0_w, width: 48
  wire :lsu_br_va_1_lat_scanin
  wire :lsu_br_va_1_lat_scanout
  wire :lsu_br_va_1_w, width: 48
  wire :va_0_w1_lat_scanin
  wire :va_0_w1_lat_scanout
  wire :va_0_w1, width: 48
  wire :va_1_w1_lat_scanin
  wire :va_1_w1_lat_scanout
  wire :va_1_w1, width: 48
  wire :dsfar_0_lat_wmr_scanin
  wire :dsfar_0_lat_wmr_scanout
  wire :dsfar_0, width: 48
  wire :dsfar_1_lat_wmr_scanin
  wire :dsfar_1_lat_wmr_scanout
  wire :dsfar_1, width: 48
  wire :dsfar_2_lat_wmr_scanin
  wire :dsfar_2_lat_wmr_scanout
  wire :dsfar_2, width: 48
  wire :dsfar_3_lat_wmr_scanin
  wire :dsfar_3_lat_wmr_scanout
  wire :dsfar_3, width: 48
  wire :dsfar_4_lat_wmr_scanin
  wire :dsfar_4_lat_wmr_scanout
  wire :dsfar_4, width: 48
  wire :dsfar_5_lat_wmr_scanin
  wire :dsfar_5_lat_wmr_scanout
  wire :dsfar_5, width: 48
  wire :dsfar_6_lat_wmr_scanin
  wire :dsfar_6_lat_wmr_scanout
  wire :dsfar_6, width: 48
  wire :dsfar_7_lat_wmr_scanin
  wire :dsfar_7_lat_wmr_scanout
  wire :dsfar_7, width: 48
  wire :desr_0_lat_wmr_scanin
  wire :desr_0_lat_wmr_scanout
  wire :desr_0, width: 64
  wire :desr_1_lat_wmr_scanin
  wire :desr_1_lat_wmr_scanout
  wire :desr_1, width: 64
  wire :desr_2_lat_wmr_scanin
  wire :desr_2_lat_wmr_scanout
  wire :desr_2, width: 64
  wire :desr_3_lat_wmr_scanin
  wire :desr_3_lat_wmr_scanout
  wire :desr_3, width: 64
  wire :desr_4_lat_wmr_scanin
  wire :desr_4_lat_wmr_scanout
  wire :desr_4, width: 64
  wire :desr_5_lat_wmr_scanin
  wire :desr_5_lat_wmr_scanout
  wire :desr_5, width: 64
  wire :desr_6_lat_wmr_scanin
  wire :desr_6_lat_wmr_scanout
  wire :desr_6, width: 64
  wire :desr_7_lat_wmr_scanin
  wire :desr_7_lat_wmr_scanout
  wire :desr_7, width: 64
  wire :fesr_0_lat_wmr_scanin
  wire :fesr_0_lat_wmr_scanout
  wire :fesr_0, width: 7
  wire :fesr_1_lat_wmr_scanin
  wire :fesr_1_lat_wmr_scanout
  wire :fesr_1, width: 7
  wire :fesr_2_lat_wmr_scanin
  wire :fesr_2_lat_wmr_scanout
  wire :fesr_2, width: 7
  wire :fesr_3_lat_wmr_scanin
  wire :fesr_3_lat_wmr_scanout
  wire :fesr_3, width: 7
  wire :fesr_4_lat_wmr_scanin
  wire :fesr_4_lat_wmr_scanout
  wire :fesr_4, width: 7
  wire :fesr_5_lat_wmr_scanin
  wire :fesr_5_lat_wmr_scanout
  wire :fesr_5, width: 7
  wire :fesr_6_lat_wmr_scanin
  wire :fesr_6_lat_wmr_scanout
  wire :fesr_6, width: 7
  wire :fesr_7_lat_wmr_scanin
  wire :fesr_7_lat_wmr_scanout
  wire :fesr_7, width: 7
  wire :dsfar, width: 48
  wire :desr, width: 19
  wire :fesr, width: 7
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :lsu_br_va_0_lat_din1, width: 48
  wire :lsu_br_va_0_lat_en
  wire :lsu_br_va_0_lat_dout, width: 48
  wire :lsu_br_va_1_lat_din1, width: 48
  wire :lsu_br_va_1_lat_en
  wire :lsu_br_va_1_lat_dout, width: 48
  wire :va_0_w1_lat_dout, width: 48
  wire :va_1_w1_lat_dout, width: 48
  wire :dsfar_0_lat_din0, width: 48
  wire :dsfar_0_lat_din1, width: 48
  wire :dsfar_0_lat_din3, width: 48
  wire :dsfar_0_lat_sel0
  wire :dsfar_0_lat_sel1
  wire :dsfar_0_lat_sel2
  wire :dsfar_0_lat_sel3
  wire :dsfar_0_lat_dout, width: 48
  wire :dsfar_1_lat_din0, width: 48
  wire :dsfar_1_lat_din1, width: 48
  wire :dsfar_1_lat_din3, width: 48
  wire :dsfar_1_lat_sel0
  wire :dsfar_1_lat_sel1
  wire :dsfar_1_lat_sel2
  wire :dsfar_1_lat_sel3
  wire :dsfar_1_lat_dout, width: 48
  wire :dsfar_2_lat_din0, width: 48
  wire :dsfar_2_lat_din1, width: 48
  wire :dsfar_2_lat_din3, width: 48
  wire :dsfar_2_lat_sel0
  wire :dsfar_2_lat_sel1
  wire :dsfar_2_lat_sel2
  wire :dsfar_2_lat_sel3
  wire :dsfar_2_lat_dout, width: 48
  wire :dsfar_3_lat_din0, width: 48
  wire :dsfar_3_lat_din1, width: 48
  wire :dsfar_3_lat_din3, width: 48
  wire :dsfar_3_lat_sel0
  wire :dsfar_3_lat_sel1
  wire :dsfar_3_lat_sel2
  wire :dsfar_3_lat_sel3
  wire :dsfar_3_lat_dout, width: 48
  wire :dsfar_4_lat_din0, width: 48
  wire :dsfar_4_lat_din1, width: 48
  wire :dsfar_4_lat_din3, width: 48
  wire :dsfar_4_lat_sel0
  wire :dsfar_4_lat_sel1
  wire :dsfar_4_lat_sel2
  wire :dsfar_4_lat_sel3
  wire :dsfar_4_lat_dout, width: 48
  wire :dsfar_5_lat_din0, width: 48
  wire :dsfar_5_lat_din1, width: 48
  wire :dsfar_5_lat_din3, width: 48
  wire :dsfar_5_lat_sel0
  wire :dsfar_5_lat_sel1
  wire :dsfar_5_lat_sel2
  wire :dsfar_5_lat_sel3
  wire :dsfar_5_lat_dout, width: 48
  wire :dsfar_6_lat_din0, width: 48
  wire :dsfar_6_lat_din1, width: 48
  wire :dsfar_6_lat_din3, width: 48
  wire :dsfar_6_lat_sel0
  wire :dsfar_6_lat_sel1
  wire :dsfar_6_lat_sel2
  wire :dsfar_6_lat_sel3
  wire :dsfar_6_lat_dout, width: 48
  wire :dsfar_7_lat_din0, width: 48
  wire :dsfar_7_lat_din1, width: 48
  wire :dsfar_7_lat_din3, width: 48
  wire :dsfar_7_lat_sel0
  wire :dsfar_7_lat_sel1
  wire :dsfar_7_lat_sel2
  wire :dsfar_7_lat_sel3
  wire :dsfar_7_lat_dout, width: 48
  wire :desr_0_lat_din0, width: 19
  wire :desr_0_lat_din1, width: 19
  wire :desr_0_lat_din2, width: 19
  wire :desr_0_lat_din3, width: 19
  wire :desr_0_lat_sel0
  wire :desr_0_lat_sel1
  wire :desr_0_lat_sel2
  wire :desr_0_lat_en
  wire :desr_0_lat_dout, width: 19
  wire :desr_1_lat_din0, width: 19
  wire :desr_1_lat_din1, width: 19
  wire :desr_1_lat_din2, width: 19
  wire :desr_1_lat_din3, width: 19
  wire :desr_1_lat_sel0
  wire :desr_1_lat_sel1
  wire :desr_1_lat_sel2
  wire :desr_1_lat_en
  wire :desr_1_lat_dout, width: 19
  wire :desr_2_lat_din0, width: 19
  wire :desr_2_lat_din1, width: 19
  wire :desr_2_lat_din2, width: 19
  wire :desr_2_lat_din3, width: 19
  wire :desr_2_lat_sel0
  wire :desr_2_lat_sel1
  wire :desr_2_lat_sel2
  wire :desr_2_lat_en
  wire :desr_2_lat_dout, width: 19
  wire :desr_3_lat_din0, width: 19
  wire :desr_3_lat_din1, width: 19
  wire :desr_3_lat_din2, width: 19
  wire :desr_3_lat_din3, width: 19
  wire :desr_3_lat_sel0
  wire :desr_3_lat_sel1
  wire :desr_3_lat_sel2
  wire :desr_3_lat_en
  wire :desr_3_lat_dout, width: 19
  wire :desr_4_lat_din0, width: 19
  wire :desr_4_lat_din1, width: 19
  wire :desr_4_lat_din2, width: 19
  wire :desr_4_lat_din3, width: 19
  wire :desr_4_lat_sel0
  wire :desr_4_lat_sel1
  wire :desr_4_lat_sel2
  wire :desr_4_lat_en
  wire :desr_4_lat_dout, width: 19
  wire :desr_5_lat_din0, width: 19
  wire :desr_5_lat_din1, width: 19
  wire :desr_5_lat_din2, width: 19
  wire :desr_5_lat_din3, width: 19
  wire :desr_5_lat_sel0
  wire :desr_5_lat_sel1
  wire :desr_5_lat_sel2
  wire :desr_5_lat_en
  wire :desr_5_lat_dout, width: 19
  wire :desr_6_lat_din0, width: 19
  wire :desr_6_lat_din1, width: 19
  wire :desr_6_lat_din2, width: 19
  wire :desr_6_lat_din3, width: 19
  wire :desr_6_lat_sel0
  wire :desr_6_lat_sel1
  wire :desr_6_lat_sel2
  wire :desr_6_lat_en
  wire :desr_6_lat_dout, width: 19
  wire :desr_7_lat_din0, width: 19
  wire :desr_7_lat_din1, width: 19
  wire :desr_7_lat_din2, width: 19
  wire :desr_7_lat_din3, width: 19
  wire :desr_7_lat_sel0
  wire :desr_7_lat_sel1
  wire :desr_7_lat_sel2
  wire :desr_7_lat_en
  wire :desr_7_lat_dout, width: 19
  wire :desr_f_buf_din, width: 8
  wire :desr_f_buf_dout, width: 8
  wire :desr_s_buf_din, width: 8
  wire :desr_s_buf_dout, width: 8
  wire :fesr_0_lat_din0, width: 7
  wire :fesr_0_lat_sel0
  wire :fesr_0_lat_din1, width: 7
  wire :fesr_0_lat_sel1
  wire :fesr_0_lat_din2, width: 7
  wire :fesr_0_lat_sel2
  wire :fesr_0_lat_en
  wire :fesr_0_lat_dout, width: 7
  wire :fesr_1_lat_din0, width: 7
  wire :fesr_1_lat_sel0
  wire :fesr_1_lat_din1, width: 7
  wire :fesr_1_lat_sel1
  wire :fesr_1_lat_din2, width: 7
  wire :fesr_1_lat_sel2
  wire :fesr_1_lat_en
  wire :fesr_1_lat_dout, width: 7
  wire :fesr_2_lat_din0, width: 7
  wire :fesr_2_lat_sel0
  wire :fesr_2_lat_din1, width: 7
  wire :fesr_2_lat_sel1
  wire :fesr_2_lat_din2, width: 7
  wire :fesr_2_lat_sel2
  wire :fesr_2_lat_en
  wire :fesr_2_lat_dout, width: 7
  wire :fesr_3_lat_din0, width: 7
  wire :fesr_3_lat_sel0
  wire :fesr_3_lat_din1, width: 7
  wire :fesr_3_lat_sel1
  wire :fesr_3_lat_din2, width: 7
  wire :fesr_3_lat_sel2
  wire :fesr_3_lat_en
  wire :fesr_3_lat_dout, width: 7
  wire :fesr_4_lat_din0, width: 7
  wire :fesr_4_lat_sel0
  wire :fesr_4_lat_din1, width: 7
  wire :fesr_4_lat_sel1
  wire :fesr_4_lat_din2, width: 7
  wire :fesr_4_lat_sel2
  wire :fesr_4_lat_en
  wire :fesr_4_lat_dout, width: 7
  wire :fesr_5_lat_din0, width: 7
  wire :fesr_5_lat_sel0
  wire :fesr_5_lat_din1, width: 7
  wire :fesr_5_lat_sel1
  wire :fesr_5_lat_din2, width: 7
  wire :fesr_5_lat_sel2
  wire :fesr_5_lat_en
  wire :fesr_5_lat_dout, width: 7
  wire :fesr_6_lat_din0, width: 7
  wire :fesr_6_lat_sel0
  wire :fesr_6_lat_din1, width: 7
  wire :fesr_6_lat_sel1
  wire :fesr_6_lat_din2, width: 7
  wire :fesr_6_lat_sel2
  wire :fesr_6_lat_en
  wire :fesr_6_lat_dout, width: 7
  wire :fesr_7_lat_din0, width: 7
  wire :fesr_7_lat_sel0
  wire :fesr_7_lat_din1, width: 7
  wire :fesr_7_lat_sel1
  wire :fesr_7_lat_din2, width: 7
  wire :fesr_7_lat_sel2
  wire :fesr_7_lat_en
  wire :fesr_7_lat_dout, width: 7
  wire :fesr_f_or_din0, width: 8
  wire :fesr_f_or_din1, width: 8
  wire :fesr_f_or_dout, width: 8
  wire :fesr_priv_buf_din, width: 16
  wire :fesr_priv_buf_dout, width: 16
  wire :dsfar_mux_sel0
  wire :dsfar_mux_sel1
  wire :dsfar_mux_sel2
  wire :dsfar_mux_sel3
  wire :dsfar_mux_sel4
  wire :dsfar_mux_sel5
  wire :dsfar_mux_sel6
  wire :dsfar_mux_sel7
  wire :dsfar_mux_dout, width: 48
  wire :desr_mux_din0, width: 19
  wire :desr_mux_sel0
  wire :desr_mux_din1, width: 19
  wire :desr_mux_sel1
  wire :desr_mux_din2, width: 19
  wire :desr_mux_sel2
  wire :desr_mux_din3, width: 19
  wire :desr_mux_sel3
  wire :desr_mux_din4, width: 19
  wire :desr_mux_sel4
  wire :desr_mux_din5, width: 19
  wire :desr_mux_sel5
  wire :desr_mux_din6, width: 19
  wire :desr_mux_sel6
  wire :desr_mux_din7, width: 19
  wire :desr_mux_sel7
  wire :desr_mux_dout, width: 19
  wire :fesr_mux_din0, width: 7
  wire :fesr_mux_sel0
  wire :fesr_mux_din1, width: 7
  wire :fesr_mux_sel1
  wire :fesr_mux_din2, width: 7
  wire :fesr_mux_sel2
  wire :fesr_mux_din3, width: 7
  wire :fesr_mux_sel3
  wire :fesr_mux_din4, width: 7
  wire :fesr_mux_sel4
  wire :fesr_mux_din5, width: 7
  wire :fesr_mux_sel5
  wire :fesr_mux_din6, width: 7
  wire :fesr_mux_sel6
  wire :fesr_mux_din7, width: 7
  wire :fesr_mux_sel7
  wire :fesr_mux_dout, width: 7
  wire :asi_data_or_din1, width: 48
  wire :asi_data_or_dout, width: 48
  wire :wr_data_47_0, width: 48
  wire :wr_data_61_55, width: 7
  wire :desr_0_10_0, width: 11
  wire :desr_0_61_56, width: 6
  wire :desr_0_62_62
  wire :desr_0_63_63
  wire :desr_1_10_0, width: 11
  wire :desr_1_61_56, width: 6
  wire :desr_1_62_62
  wire :desr_1_63_63
  wire :desr_2_10_0, width: 11
  wire :desr_2_61_56, width: 6
  wire :desr_2_62_62
  wire :desr_2_63_63
  wire :desr_3_10_0, width: 11
  wire :desr_3_61_56, width: 6
  wire :desr_3_62_62
  wire :desr_3_63_63
  wire :desr_4_10_0, width: 11
  wire :desr_4_61_56, width: 6
  wire :desr_4_62_62
  wire :desr_4_63_63
  wire :desr_5_10_0, width: 11
  wire :desr_5_61_56, width: 6
  wire :desr_5_62_62
  wire :desr_5_63_63
  wire :desr_6_10_0, width: 11
  wire :desr_6_61_56, width: 6
  wire :desr_6_62_62
  wire :desr_6_63_63
  wire :desr_7_10_0, width: 11
  wire :desr_7_61_56, width: 6
  wire :desr_7_62_62
  wire :desr_7_63_63
  wire :fesr_0_2_0, width: 3
  wire :fesr_0_4_3, width: 2
  wire :fesr_0_6_5, width: 2
  wire :fesr_1_2_0, width: 3
  wire :fesr_1_4_3, width: 2
  wire :fesr_1_6_5, width: 2
  wire :fesr_2_2_0, width: 3
  wire :fesr_2_4_3, width: 2
  wire :fesr_2_6_5, width: 2
  wire :fesr_3_2_0, width: 3
  wire :fesr_3_4_3, width: 2
  wire :fesr_3_6_5, width: 2
  wire :fesr_4_2_0, width: 3
  wire :fesr_4_4_3, width: 2
  wire :fesr_4_6_5, width: 2
  wire :fesr_5_2_0, width: 3
  wire :fesr_5_4_3, width: 2
  wire :fesr_5_6_5, width: 2
  wire :fesr_6_2_0, width: 3
  wire :fesr_6_4_3, width: 2
  wire :fesr_6_6_5, width: 2
  wire :fesr_7_2_0, width: 3
  wire :fesr_7_4_3, width: 2
  wire :fesr_7_6_5, width: 2

  instance :clk_control_buf, TluDfdDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :lsu_br_va_0_lat, TluDfdDpMsffMacroMuxAopePorts2Stack48cWidth48
  port :lsu_va_b => [:lsu_br_va_0_lat, :din0]
  port :lsu_br_va_0_lat_din1 => [:lsu_br_va_0_lat, :din1]
  port :fls0_dfd_lsu_inst_b => [:lsu_br_va_0_lat, :sel0]
  port :clk => [:lsu_br_va_0_lat, :clk]
  port :lsu_br_va_0_lat_en => [:lsu_br_va_0_lat, :en]
  port :se => [:lsu_br_va_0_lat, :se]
  port :lsu_br_va_0_lat_scanin => [:lsu_br_va_0_lat, :scan_in]
  port :siclk => [:lsu_br_va_0_lat, :siclk]
  port :soclk => [:lsu_br_va_0_lat, :soclk]
  port :pce_ov => [:lsu_br_va_0_lat, :pce_ov]
  port :stop => [:lsu_br_va_0_lat, :stop]
  port [:lsu_br_va_0_lat, :dout] => :lsu_br_va_0_lat_dout
  port [:lsu_br_va_0_lat, :scan_out] => :lsu_br_va_0_lat_scanout

  instance :lsu_br_va_1_lat, TluDfdDpMsffMacroMuxAopePorts2Stack48cWidth48
  port :lsu_va_b => [:lsu_br_va_1_lat, :din0]
  port :lsu_br_va_1_lat_din1 => [:lsu_br_va_1_lat, :din1]
  port :fls1_dfd_lsu_inst_b => [:lsu_br_va_1_lat, :sel0]
  port :clk => [:lsu_br_va_1_lat, :clk]
  port :lsu_br_va_1_lat_en => [:lsu_br_va_1_lat, :en]
  port :se => [:lsu_br_va_1_lat, :se]
  port :lsu_br_va_1_lat_scanin => [:lsu_br_va_1_lat, :scan_in]
  port :siclk => [:lsu_br_va_1_lat, :siclk]
  port :soclk => [:lsu_br_va_1_lat, :soclk]
  port :pce_ov => [:lsu_br_va_1_lat, :pce_ov]
  port :stop => [:lsu_br_va_1_lat, :stop]
  port [:lsu_br_va_1_lat, :dout] => :lsu_br_va_1_lat_dout
  port [:lsu_br_va_1_lat, :scan_out] => :lsu_br_va_1_lat_scanout

  instance :va_0_w1_lat, TluDfdDpMsffMacroStack48cWidth48
  port :lsu_br_va_0_w => [:va_0_w1_lat, :din]
  port :clk => [:va_0_w1_lat, :clk]
  port :en => [:va_0_w1_lat, :en]
  port :se => [:va_0_w1_lat, :se]
  port :va_0_w1_lat_scanin => [:va_0_w1_lat, :scan_in]
  port :siclk => [:va_0_w1_lat, :siclk]
  port :soclk => [:va_0_w1_lat, :soclk]
  port :pce_ov => [:va_0_w1_lat, :pce_ov]
  port :stop => [:va_0_w1_lat, :stop]
  port [:va_0_w1_lat, :dout] => :va_0_w1_lat_dout
  port [:va_0_w1_lat, :scan_out] => :va_0_w1_lat_scanout

  instance :va_1_w1_lat, TluDfdDpMsffMacroStack48cWidth48
  port :lsu_br_va_1_w => [:va_1_w1_lat, :din]
  port :clk => [:va_1_w1_lat, :clk]
  port :en => [:va_1_w1_lat, :en]
  port :se => [:va_1_w1_lat, :se]
  port :va_1_w1_lat_scanin => [:va_1_w1_lat, :scan_in]
  port :siclk => [:va_1_w1_lat, :siclk]
  port :soclk => [:va_1_w1_lat, :soclk]
  port :pce_ov => [:va_1_w1_lat, :pce_ov]
  port :stop => [:va_1_w1_lat, :stop]
  port [:va_1_w1_lat, :dout] => :va_1_w1_lat_dout
  port [:va_1_w1_lat, :scan_out] => :va_1_w1_lat_scanout

  instance :dsfar_0_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_0_lat_din0 => [:dsfar_0_lat, :din0]
  port :dsfar_0_lat_din1 => [:dsfar_0_lat, :din1]
  port :va_0_w1 => [:dsfar_0_lat, :din2]
  port :dsfar_0_lat_din3 => [:dsfar_0_lat, :din3]
  port :dsfar_0 => [:dsfar_0_lat, :din4]
  port :dsfar_0_lat_sel0 => [:dsfar_0_lat, :sel0]
  port :dsfar_0_lat_sel1 => [:dsfar_0_lat, :sel1]
  port :dsfar_0_lat_sel2 => [:dsfar_0_lat, :sel2]
  port :dsfar_0_lat_sel3 => [:dsfar_0_lat, :sel3]
  port :clk => [:dsfar_0_lat, :clk]
  port :en => [:dsfar_0_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_0_lat, :se]
  port :dsfar_0_lat_wmr_scanin => [:dsfar_0_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_0_lat, :siclk]
  port :soclk => [:dsfar_0_lat, :soclk]
  port :pce_ov => [:dsfar_0_lat, :pce_ov]
  port :stop => [:dsfar_0_lat, :stop]
  port [:dsfar_0_lat, :dout] => :dsfar_0_lat_dout
  port [:dsfar_0_lat, :scan_out] => :dsfar_0_lat_wmr_scanout

  instance :dsfar_1_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_1_lat_din0 => [:dsfar_1_lat, :din0]
  port :dsfar_1_lat_din1 => [:dsfar_1_lat, :din1]
  port :va_0_w1 => [:dsfar_1_lat, :din2]
  port :dsfar_1_lat_din3 => [:dsfar_1_lat, :din3]
  port :dsfar_1 => [:dsfar_1_lat, :din4]
  port :dsfar_1_lat_sel0 => [:dsfar_1_lat, :sel0]
  port :dsfar_1_lat_sel1 => [:dsfar_1_lat, :sel1]
  port :dsfar_1_lat_sel2 => [:dsfar_1_lat, :sel2]
  port :dsfar_1_lat_sel3 => [:dsfar_1_lat, :sel3]
  port :clk => [:dsfar_1_lat, :clk]
  port :en => [:dsfar_1_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_1_lat, :se]
  port :dsfar_1_lat_wmr_scanin => [:dsfar_1_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_1_lat, :siclk]
  port :soclk => [:dsfar_1_lat, :soclk]
  port :pce_ov => [:dsfar_1_lat, :pce_ov]
  port :stop => [:dsfar_1_lat, :stop]
  port [:dsfar_1_lat, :dout] => :dsfar_1_lat_dout
  port [:dsfar_1_lat, :scan_out] => :dsfar_1_lat_wmr_scanout

  instance :dsfar_2_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_2_lat_din0 => [:dsfar_2_lat, :din0]
  port :dsfar_2_lat_din1 => [:dsfar_2_lat, :din1]
  port :va_0_w1 => [:dsfar_2_lat, :din2]
  port :dsfar_2_lat_din3 => [:dsfar_2_lat, :din3]
  port :dsfar_2 => [:dsfar_2_lat, :din4]
  port :dsfar_2_lat_sel0 => [:dsfar_2_lat, :sel0]
  port :dsfar_2_lat_sel1 => [:dsfar_2_lat, :sel1]
  port :dsfar_2_lat_sel2 => [:dsfar_2_lat, :sel2]
  port :dsfar_2_lat_sel3 => [:dsfar_2_lat, :sel3]
  port :clk => [:dsfar_2_lat, :clk]
  port :en => [:dsfar_2_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_2_lat, :se]
  port :dsfar_2_lat_wmr_scanin => [:dsfar_2_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_2_lat, :siclk]
  port :soclk => [:dsfar_2_lat, :soclk]
  port :pce_ov => [:dsfar_2_lat, :pce_ov]
  port :stop => [:dsfar_2_lat, :stop]
  port [:dsfar_2_lat, :dout] => :dsfar_2_lat_dout
  port [:dsfar_2_lat, :scan_out] => :dsfar_2_lat_wmr_scanout

  instance :dsfar_3_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_3_lat_din0 => [:dsfar_3_lat, :din0]
  port :dsfar_3_lat_din1 => [:dsfar_3_lat, :din1]
  port :va_0_w1 => [:dsfar_3_lat, :din2]
  port :dsfar_3_lat_din3 => [:dsfar_3_lat, :din3]
  port :dsfar_3 => [:dsfar_3_lat, :din4]
  port :dsfar_3_lat_sel0 => [:dsfar_3_lat, :sel0]
  port :dsfar_3_lat_sel1 => [:dsfar_3_lat, :sel1]
  port :dsfar_3_lat_sel2 => [:dsfar_3_lat, :sel2]
  port :dsfar_3_lat_sel3 => [:dsfar_3_lat, :sel3]
  port :clk => [:dsfar_3_lat, :clk]
  port :en => [:dsfar_3_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_3_lat, :se]
  port :dsfar_3_lat_wmr_scanin => [:dsfar_3_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_3_lat, :siclk]
  port :soclk => [:dsfar_3_lat, :soclk]
  port :pce_ov => [:dsfar_3_lat, :pce_ov]
  port :stop => [:dsfar_3_lat, :stop]
  port [:dsfar_3_lat, :dout] => :dsfar_3_lat_dout
  port [:dsfar_3_lat, :scan_out] => :dsfar_3_lat_wmr_scanout

  instance :dsfar_4_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_4_lat_din0 => [:dsfar_4_lat, :din0]
  port :dsfar_4_lat_din1 => [:dsfar_4_lat, :din1]
  port :va_1_w1 => [:dsfar_4_lat, :din2]
  port :dsfar_4_lat_din3 => [:dsfar_4_lat, :din3]
  port :dsfar_4 => [:dsfar_4_lat, :din4]
  port :dsfar_4_lat_sel0 => [:dsfar_4_lat, :sel0]
  port :dsfar_4_lat_sel1 => [:dsfar_4_lat, :sel1]
  port :dsfar_4_lat_sel2 => [:dsfar_4_lat, :sel2]
  port :dsfar_4_lat_sel3 => [:dsfar_4_lat, :sel3]
  port :clk => [:dsfar_4_lat, :clk]
  port :en => [:dsfar_4_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_4_lat, :se]
  port :dsfar_4_lat_wmr_scanin => [:dsfar_4_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_4_lat, :siclk]
  port :soclk => [:dsfar_4_lat, :soclk]
  port :pce_ov => [:dsfar_4_lat, :pce_ov]
  port :stop => [:dsfar_4_lat, :stop]
  port [:dsfar_4_lat, :dout] => :dsfar_4_lat_dout
  port [:dsfar_4_lat, :scan_out] => :dsfar_4_lat_wmr_scanout

  instance :dsfar_5_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_5_lat_din0 => [:dsfar_5_lat, :din0]
  port :dsfar_5_lat_din1 => [:dsfar_5_lat, :din1]
  port :va_1_w1 => [:dsfar_5_lat, :din2]
  port :dsfar_5_lat_din3 => [:dsfar_5_lat, :din3]
  port :dsfar_5 => [:dsfar_5_lat, :din4]
  port :dsfar_5_lat_sel0 => [:dsfar_5_lat, :sel0]
  port :dsfar_5_lat_sel1 => [:dsfar_5_lat, :sel1]
  port :dsfar_5_lat_sel2 => [:dsfar_5_lat, :sel2]
  port :dsfar_5_lat_sel3 => [:dsfar_5_lat, :sel3]
  port :clk => [:dsfar_5_lat, :clk]
  port :en => [:dsfar_5_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_5_lat, :se]
  port :dsfar_5_lat_wmr_scanin => [:dsfar_5_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_5_lat, :siclk]
  port :soclk => [:dsfar_5_lat, :soclk]
  port :pce_ov => [:dsfar_5_lat, :pce_ov]
  port :stop => [:dsfar_5_lat, :stop]
  port [:dsfar_5_lat, :dout] => :dsfar_5_lat_dout
  port [:dsfar_5_lat, :scan_out] => :dsfar_5_lat_wmr_scanout

  instance :dsfar_6_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_6_lat_din0 => [:dsfar_6_lat, :din0]
  port :dsfar_6_lat_din1 => [:dsfar_6_lat, :din1]
  port :va_1_w1 => [:dsfar_6_lat, :din2]
  port :dsfar_6_lat_din3 => [:dsfar_6_lat, :din3]
  port :dsfar_6 => [:dsfar_6_lat, :din4]
  port :dsfar_6_lat_sel0 => [:dsfar_6_lat, :sel0]
  port :dsfar_6_lat_sel1 => [:dsfar_6_lat, :sel1]
  port :dsfar_6_lat_sel2 => [:dsfar_6_lat, :sel2]
  port :dsfar_6_lat_sel3 => [:dsfar_6_lat, :sel3]
  port :clk => [:dsfar_6_lat, :clk]
  port :en => [:dsfar_6_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_6_lat, :se]
  port :dsfar_6_lat_wmr_scanin => [:dsfar_6_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_6_lat, :siclk]
  port :soclk => [:dsfar_6_lat, :soclk]
  port :pce_ov => [:dsfar_6_lat, :pce_ov]
  port :stop => [:dsfar_6_lat, :stop]
  port [:dsfar_6_lat, :dout] => :dsfar_6_lat_dout
  port [:dsfar_6_lat, :scan_out] => :dsfar_6_lat_wmr_scanout

  instance :dsfar_7_lat, TluDfdDpMsffMacroMuxAopePorts5Stack48cWidth48
  port :dsfar_7_lat_din0 => [:dsfar_7_lat, :din0]
  port :dsfar_7_lat_din1 => [:dsfar_7_lat, :din1]
  port :va_1_w1 => [:dsfar_7_lat, :din2]
  port :dsfar_7_lat_din3 => [:dsfar_7_lat, :din3]
  port :dsfar_7 => [:dsfar_7_lat, :din4]
  port :dsfar_7_lat_sel0 => [:dsfar_7_lat, :sel0]
  port :dsfar_7_lat_sel1 => [:dsfar_7_lat, :sel1]
  port :dsfar_7_lat_sel2 => [:dsfar_7_lat, :sel2]
  port :dsfar_7_lat_sel3 => [:dsfar_7_lat, :sel3]
  port :clk => [:dsfar_7_lat, :clk]
  port :en => [:dsfar_7_lat, :en]
  port :tcu_scan_en_wmr => [:dsfar_7_lat, :se]
  port :dsfar_7_lat_wmr_scanin => [:dsfar_7_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfar_7_lat, :siclk]
  port :soclk => [:dsfar_7_lat, :soclk]
  port :pce_ov => [:dsfar_7_lat, :pce_ov]
  port :stop => [:dsfar_7_lat, :stop]
  port [:dsfar_7_lat, :dout] => :dsfar_7_lat_dout
  port [:dsfar_7_lat, :scan_out] => :dsfar_7_lat_wmr_scanout

  instance :desr_0_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_0_lat_din0 => [:desr_0_lat, :din0]
  port :desr_0_lat_din1 => [:desr_0_lat, :din1]
  port :desr_0_lat_din2 => [:desr_0_lat, :din2]
  port :desr_0_lat_din3 => [:desr_0_lat, :din3]
  port :desr_0_lat_sel0 => [:desr_0_lat, :sel0]
  port :desr_0_lat_sel1 => [:desr_0_lat, :sel1]
  port :desr_0_lat_sel2 => [:desr_0_lat, :sel2]
  port :clk => [:desr_0_lat, :clk]
  port :desr_0_lat_en => [:desr_0_lat, :en]
  port :tcu_scan_en_wmr => [:desr_0_lat, :se]
  port :desr_0_lat_wmr_scanin => [:desr_0_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_0_lat, :siclk]
  port :soclk => [:desr_0_lat, :soclk]
  port :pce_ov => [:desr_0_lat, :pce_ov]
  port :stop => [:desr_0_lat, :stop]
  port [:desr_0_lat, :dout] => :desr_0_lat_dout
  port [:desr_0_lat, :scan_out] => :desr_0_lat_wmr_scanout

  instance :desr_1_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_1_lat_din0 => [:desr_1_lat, :din0]
  port :desr_1_lat_din1 => [:desr_1_lat, :din1]
  port :desr_1_lat_din2 => [:desr_1_lat, :din2]
  port :desr_1_lat_din3 => [:desr_1_lat, :din3]
  port :desr_1_lat_sel0 => [:desr_1_lat, :sel0]
  port :desr_1_lat_sel1 => [:desr_1_lat, :sel1]
  port :desr_1_lat_sel2 => [:desr_1_lat, :sel2]
  port :clk => [:desr_1_lat, :clk]
  port :desr_1_lat_en => [:desr_1_lat, :en]
  port :tcu_scan_en_wmr => [:desr_1_lat, :se]
  port :desr_1_lat_wmr_scanin => [:desr_1_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_1_lat, :siclk]
  port :soclk => [:desr_1_lat, :soclk]
  port :pce_ov => [:desr_1_lat, :pce_ov]
  port :stop => [:desr_1_lat, :stop]
  port [:desr_1_lat, :dout] => :desr_1_lat_dout
  port [:desr_1_lat, :scan_out] => :desr_1_lat_wmr_scanout

  instance :desr_2_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_2_lat_din0 => [:desr_2_lat, :din0]
  port :desr_2_lat_din1 => [:desr_2_lat, :din1]
  port :desr_2_lat_din2 => [:desr_2_lat, :din2]
  port :desr_2_lat_din3 => [:desr_2_lat, :din3]
  port :desr_2_lat_sel0 => [:desr_2_lat, :sel0]
  port :desr_2_lat_sel1 => [:desr_2_lat, :sel1]
  port :desr_2_lat_sel2 => [:desr_2_lat, :sel2]
  port :clk => [:desr_2_lat, :clk]
  port :desr_2_lat_en => [:desr_2_lat, :en]
  port :tcu_scan_en_wmr => [:desr_2_lat, :se]
  port :desr_2_lat_wmr_scanin => [:desr_2_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_2_lat, :siclk]
  port :soclk => [:desr_2_lat, :soclk]
  port :pce_ov => [:desr_2_lat, :pce_ov]
  port :stop => [:desr_2_lat, :stop]
  port [:desr_2_lat, :dout] => :desr_2_lat_dout
  port [:desr_2_lat, :scan_out] => :desr_2_lat_wmr_scanout

  instance :desr_3_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_3_lat_din0 => [:desr_3_lat, :din0]
  port :desr_3_lat_din1 => [:desr_3_lat, :din1]
  port :desr_3_lat_din2 => [:desr_3_lat, :din2]
  port :desr_3_lat_din3 => [:desr_3_lat, :din3]
  port :desr_3_lat_sel0 => [:desr_3_lat, :sel0]
  port :desr_3_lat_sel1 => [:desr_3_lat, :sel1]
  port :desr_3_lat_sel2 => [:desr_3_lat, :sel2]
  port :clk => [:desr_3_lat, :clk]
  port :desr_3_lat_en => [:desr_3_lat, :en]
  port :tcu_scan_en_wmr => [:desr_3_lat, :se]
  port :desr_3_lat_wmr_scanin => [:desr_3_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_3_lat, :siclk]
  port :soclk => [:desr_3_lat, :soclk]
  port :pce_ov => [:desr_3_lat, :pce_ov]
  port :stop => [:desr_3_lat, :stop]
  port [:desr_3_lat, :dout] => :desr_3_lat_dout
  port [:desr_3_lat, :scan_out] => :desr_3_lat_wmr_scanout

  instance :desr_4_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_4_lat_din0 => [:desr_4_lat, :din0]
  port :desr_4_lat_din1 => [:desr_4_lat, :din1]
  port :desr_4_lat_din2 => [:desr_4_lat, :din2]
  port :desr_4_lat_din3 => [:desr_4_lat, :din3]
  port :desr_4_lat_sel0 => [:desr_4_lat, :sel0]
  port :desr_4_lat_sel1 => [:desr_4_lat, :sel1]
  port :desr_4_lat_sel2 => [:desr_4_lat, :sel2]
  port :clk => [:desr_4_lat, :clk]
  port :desr_4_lat_en => [:desr_4_lat, :en]
  port :tcu_scan_en_wmr => [:desr_4_lat, :se]
  port :desr_4_lat_wmr_scanin => [:desr_4_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_4_lat, :siclk]
  port :soclk => [:desr_4_lat, :soclk]
  port :pce_ov => [:desr_4_lat, :pce_ov]
  port :stop => [:desr_4_lat, :stop]
  port [:desr_4_lat, :dout] => :desr_4_lat_dout
  port [:desr_4_lat, :scan_out] => :desr_4_lat_wmr_scanout

  instance :desr_5_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_5_lat_din0 => [:desr_5_lat, :din0]
  port :desr_5_lat_din1 => [:desr_5_lat, :din1]
  port :desr_5_lat_din2 => [:desr_5_lat, :din2]
  port :desr_5_lat_din3 => [:desr_5_lat, :din3]
  port :desr_5_lat_sel0 => [:desr_5_lat, :sel0]
  port :desr_5_lat_sel1 => [:desr_5_lat, :sel1]
  port :desr_5_lat_sel2 => [:desr_5_lat, :sel2]
  port :clk => [:desr_5_lat, :clk]
  port :desr_5_lat_en => [:desr_5_lat, :en]
  port :tcu_scan_en_wmr => [:desr_5_lat, :se]
  port :desr_5_lat_wmr_scanin => [:desr_5_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_5_lat, :siclk]
  port :soclk => [:desr_5_lat, :soclk]
  port :pce_ov => [:desr_5_lat, :pce_ov]
  port :stop => [:desr_5_lat, :stop]
  port [:desr_5_lat, :dout] => :desr_5_lat_dout
  port [:desr_5_lat, :scan_out] => :desr_5_lat_wmr_scanout

  instance :desr_6_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_6_lat_din0 => [:desr_6_lat, :din0]
  port :desr_6_lat_din1 => [:desr_6_lat, :din1]
  port :desr_6_lat_din2 => [:desr_6_lat, :din2]
  port :desr_6_lat_din3 => [:desr_6_lat, :din3]
  port :desr_6_lat_sel0 => [:desr_6_lat, :sel0]
  port :desr_6_lat_sel1 => [:desr_6_lat, :sel1]
  port :desr_6_lat_sel2 => [:desr_6_lat, :sel2]
  port :clk => [:desr_6_lat, :clk]
  port :desr_6_lat_en => [:desr_6_lat, :en]
  port :tcu_scan_en_wmr => [:desr_6_lat, :se]
  port :desr_6_lat_wmr_scanin => [:desr_6_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_6_lat, :siclk]
  port :soclk => [:desr_6_lat, :soclk]
  port :pce_ov => [:desr_6_lat, :pce_ov]
  port :stop => [:desr_6_lat, :stop]
  port [:desr_6_lat, :dout] => :desr_6_lat_dout
  port [:desr_6_lat, :scan_out] => :desr_6_lat_wmr_scanout

  instance :desr_7_lat, TluDfdDpMsffMacroMuxAopePorts4Width19
  port :desr_7_lat_din0 => [:desr_7_lat, :din0]
  port :desr_7_lat_din1 => [:desr_7_lat, :din1]
  port :desr_7_lat_din2 => [:desr_7_lat, :din2]
  port :desr_7_lat_din3 => [:desr_7_lat, :din3]
  port :desr_7_lat_sel0 => [:desr_7_lat, :sel0]
  port :desr_7_lat_sel1 => [:desr_7_lat, :sel1]
  port :desr_7_lat_sel2 => [:desr_7_lat, :sel2]
  port :clk => [:desr_7_lat, :clk]
  port :desr_7_lat_en => [:desr_7_lat, :en]
  port :tcu_scan_en_wmr => [:desr_7_lat, :se]
  port :desr_7_lat_wmr_scanin => [:desr_7_lat, :scan_in]
  port :spc_aclk_wmr => [:desr_7_lat, :siclk]
  port :soclk => [:desr_7_lat, :soclk]
  port :pce_ov => [:desr_7_lat, :pce_ov]
  port :stop => [:desr_7_lat, :stop]
  port [:desr_7_lat, :dout] => :desr_7_lat_dout
  port [:desr_7_lat, :scan_out] => :desr_7_lat_wmr_scanout

  instance :desr_f_buf, TluDfdDpBuffMacroRep1StackNoneWidth8
  port :desr_f_buf_din => [:desr_f_buf, :din]
  port [:desr_f_buf, :dout] => :desr_f_buf_dout

  instance :desr_s_buf, TluDfdDpBuffMacroRep1StackNoneWidth8
  port :desr_s_buf_din => [:desr_s_buf, :din]
  port [:desr_s_buf, :dout] => :desr_s_buf_dout

  instance :fesr_0_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_0_lat_din0 => [:fesr_0_lat, :din0]
  port :fesr_0_lat_sel0 => [:fesr_0_lat, :sel0]
  port :fesr_0_lat_din1 => [:fesr_0_lat, :din1]
  port :fesr_0_lat_sel1 => [:fesr_0_lat, :sel1]
  port :fesr_0_lat_din2 => [:fesr_0_lat, :din2]
  port :fesr_0_lat_sel2 => [:fesr_0_lat, :sel2]
  port :clk => [:fesr_0_lat, :clk]
  port :fesr_0_lat_en => [:fesr_0_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_0_lat, :se]
  port :fesr_0_lat_wmr_scanin => [:fesr_0_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_0_lat, :siclk]
  port :soclk => [:fesr_0_lat, :soclk]
  port :pce_ov => [:fesr_0_lat, :pce_ov]
  port :stop => [:fesr_0_lat, :stop]
  port [:fesr_0_lat, :dout] => :fesr_0_lat_dout
  port [:fesr_0_lat, :scan_out] => :fesr_0_lat_wmr_scanout

  instance :fesr_1_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_1_lat_din0 => [:fesr_1_lat, :din0]
  port :fesr_1_lat_sel0 => [:fesr_1_lat, :sel0]
  port :fesr_1_lat_din1 => [:fesr_1_lat, :din1]
  port :fesr_1_lat_sel1 => [:fesr_1_lat, :sel1]
  port :fesr_1_lat_din2 => [:fesr_1_lat, :din2]
  port :fesr_1_lat_sel2 => [:fesr_1_lat, :sel2]
  port :clk => [:fesr_1_lat, :clk]
  port :fesr_1_lat_en => [:fesr_1_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_1_lat, :se]
  port :fesr_1_lat_wmr_scanin => [:fesr_1_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_1_lat, :siclk]
  port :soclk => [:fesr_1_lat, :soclk]
  port :pce_ov => [:fesr_1_lat, :pce_ov]
  port :stop => [:fesr_1_lat, :stop]
  port [:fesr_1_lat, :dout] => :fesr_1_lat_dout
  port [:fesr_1_lat, :scan_out] => :fesr_1_lat_wmr_scanout

  instance :fesr_2_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_2_lat_din0 => [:fesr_2_lat, :din0]
  port :fesr_2_lat_sel0 => [:fesr_2_lat, :sel0]
  port :fesr_2_lat_din1 => [:fesr_2_lat, :din1]
  port :fesr_2_lat_sel1 => [:fesr_2_lat, :sel1]
  port :fesr_2_lat_din2 => [:fesr_2_lat, :din2]
  port :fesr_2_lat_sel2 => [:fesr_2_lat, :sel2]
  port :clk => [:fesr_2_lat, :clk]
  port :fesr_2_lat_en => [:fesr_2_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_2_lat, :se]
  port :fesr_2_lat_wmr_scanin => [:fesr_2_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_2_lat, :siclk]
  port :soclk => [:fesr_2_lat, :soclk]
  port :pce_ov => [:fesr_2_lat, :pce_ov]
  port :stop => [:fesr_2_lat, :stop]
  port [:fesr_2_lat, :dout] => :fesr_2_lat_dout
  port [:fesr_2_lat, :scan_out] => :fesr_2_lat_wmr_scanout

  instance :fesr_3_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_3_lat_din0 => [:fesr_3_lat, :din0]
  port :fesr_3_lat_sel0 => [:fesr_3_lat, :sel0]
  port :fesr_3_lat_din1 => [:fesr_3_lat, :din1]
  port :fesr_3_lat_sel1 => [:fesr_3_lat, :sel1]
  port :fesr_3_lat_din2 => [:fesr_3_lat, :din2]
  port :fesr_3_lat_sel2 => [:fesr_3_lat, :sel2]
  port :clk => [:fesr_3_lat, :clk]
  port :fesr_3_lat_en => [:fesr_3_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_3_lat, :se]
  port :fesr_3_lat_wmr_scanin => [:fesr_3_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_3_lat, :siclk]
  port :soclk => [:fesr_3_lat, :soclk]
  port :pce_ov => [:fesr_3_lat, :pce_ov]
  port :stop => [:fesr_3_lat, :stop]
  port [:fesr_3_lat, :dout] => :fesr_3_lat_dout
  port [:fesr_3_lat, :scan_out] => :fesr_3_lat_wmr_scanout

  instance :fesr_4_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_4_lat_din0 => [:fesr_4_lat, :din0]
  port :fesr_4_lat_sel0 => [:fesr_4_lat, :sel0]
  port :fesr_4_lat_din1 => [:fesr_4_lat, :din1]
  port :fesr_4_lat_sel1 => [:fesr_4_lat, :sel1]
  port :fesr_4_lat_din2 => [:fesr_4_lat, :din2]
  port :fesr_4_lat_sel2 => [:fesr_4_lat, :sel2]
  port :clk => [:fesr_4_lat, :clk]
  port :fesr_4_lat_en => [:fesr_4_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_4_lat, :se]
  port :fesr_4_lat_wmr_scanin => [:fesr_4_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_4_lat, :siclk]
  port :soclk => [:fesr_4_lat, :soclk]
  port :pce_ov => [:fesr_4_lat, :pce_ov]
  port :stop => [:fesr_4_lat, :stop]
  port [:fesr_4_lat, :dout] => :fesr_4_lat_dout
  port [:fesr_4_lat, :scan_out] => :fesr_4_lat_wmr_scanout

  instance :fesr_5_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_5_lat_din0 => [:fesr_5_lat, :din0]
  port :fesr_5_lat_sel0 => [:fesr_5_lat, :sel0]
  port :fesr_5_lat_din1 => [:fesr_5_lat, :din1]
  port :fesr_5_lat_sel1 => [:fesr_5_lat, :sel1]
  port :fesr_5_lat_din2 => [:fesr_5_lat, :din2]
  port :fesr_5_lat_sel2 => [:fesr_5_lat, :sel2]
  port :clk => [:fesr_5_lat, :clk]
  port :fesr_5_lat_en => [:fesr_5_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_5_lat, :se]
  port :fesr_5_lat_wmr_scanin => [:fesr_5_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_5_lat, :siclk]
  port :soclk => [:fesr_5_lat, :soclk]
  port :pce_ov => [:fesr_5_lat, :pce_ov]
  port :stop => [:fesr_5_lat, :stop]
  port [:fesr_5_lat, :dout] => :fesr_5_lat_dout
  port [:fesr_5_lat, :scan_out] => :fesr_5_lat_wmr_scanout

  instance :fesr_6_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_6_lat_din0 => [:fesr_6_lat, :din0]
  port :fesr_6_lat_sel0 => [:fesr_6_lat, :sel0]
  port :fesr_6_lat_din1 => [:fesr_6_lat, :din1]
  port :fesr_6_lat_sel1 => [:fesr_6_lat, :sel1]
  port :fesr_6_lat_din2 => [:fesr_6_lat, :din2]
  port :fesr_6_lat_sel2 => [:fesr_6_lat, :sel2]
  port :clk => [:fesr_6_lat, :clk]
  port :fesr_6_lat_en => [:fesr_6_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_6_lat, :se]
  port :fesr_6_lat_wmr_scanin => [:fesr_6_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_6_lat, :siclk]
  port :soclk => [:fesr_6_lat, :soclk]
  port :pce_ov => [:fesr_6_lat, :pce_ov]
  port :stop => [:fesr_6_lat, :stop]
  port [:fesr_6_lat, :dout] => :fesr_6_lat_dout
  port [:fesr_6_lat, :scan_out] => :fesr_6_lat_wmr_scanout

  instance :fesr_7_lat, TluDfdDpMsffMacroMuxAonpePorts3Width7
  port :fesr_7_lat_din0 => [:fesr_7_lat, :din0]
  port :fesr_7_lat_sel0 => [:fesr_7_lat, :sel0]
  port :fesr_7_lat_din1 => [:fesr_7_lat, :din1]
  port :fesr_7_lat_sel1 => [:fesr_7_lat, :sel1]
  port :fesr_7_lat_din2 => [:fesr_7_lat, :din2]
  port :fesr_7_lat_sel2 => [:fesr_7_lat, :sel2]
  port :clk => [:fesr_7_lat, :clk]
  port :fesr_7_lat_en => [:fesr_7_lat, :en]
  port :tcu_scan_en_wmr => [:fesr_7_lat, :se]
  port :fesr_7_lat_wmr_scanin => [:fesr_7_lat, :scan_in]
  port :spc_aclk_wmr => [:fesr_7_lat, :siclk]
  port :soclk => [:fesr_7_lat, :soclk]
  port :pce_ov => [:fesr_7_lat, :pce_ov]
  port :stop => [:fesr_7_lat, :stop]
  port [:fesr_7_lat, :dout] => :fesr_7_lat_dout
  port [:fesr_7_lat, :scan_out] => :fesr_7_lat_wmr_scanout

  instance :fesr_f_or, TluDfdDpOrMacroPorts2Width8
  port :fesr_f_or_din0 => [:fesr_f_or, :din0]
  port :fesr_f_or_din1 => [:fesr_f_or, :din1]
  port [:fesr_f_or, :dout] => :fesr_f_or_dout

  instance :fesr_priv_buf, TluDfdDpBuffMacroDbuff16xWidth16
  port :fesr_priv_buf_din => [:fesr_priv_buf, :din]
  port [:fesr_priv_buf, :dout] => :fesr_priv_buf_dout

  instance :dsfar_mux, TluDfdDpMuxMacroMuxAonpePorts8Stack48cWidth48
  port :dsfar_0 => [:dsfar_mux, :din0]
  port :dsfar_mux_sel0 => [:dsfar_mux, :sel0]
  port :dsfar_1 => [:dsfar_mux, :din1]
  port :dsfar_mux_sel1 => [:dsfar_mux, :sel1]
  port :dsfar_2 => [:dsfar_mux, :din2]
  port :dsfar_mux_sel2 => [:dsfar_mux, :sel2]
  port :dsfar_3 => [:dsfar_mux, :din3]
  port :dsfar_mux_sel3 => [:dsfar_mux, :sel3]
  port :dsfar_4 => [:dsfar_mux, :din4]
  port :dsfar_mux_sel4 => [:dsfar_mux, :sel4]
  port :dsfar_5 => [:dsfar_mux, :din5]
  port :dsfar_mux_sel5 => [:dsfar_mux, :sel5]
  port :dsfar_6 => [:dsfar_mux, :din6]
  port :dsfar_mux_sel6 => [:dsfar_mux, :sel6]
  port :dsfar_7 => [:dsfar_mux, :din7]
  port :dsfar_mux_sel7 => [:dsfar_mux, :sel7]
  port [:dsfar_mux, :dout] => :dsfar_mux_dout

  instance :desr_mux, TluDfdDpMuxMacroDmux8xMuxAonpePorts8Width19
  port :desr_mux_din0 => [:desr_mux, :din0]
  port :desr_mux_sel0 => [:desr_mux, :sel0]
  port :desr_mux_din1 => [:desr_mux, :din1]
  port :desr_mux_sel1 => [:desr_mux, :sel1]
  port :desr_mux_din2 => [:desr_mux, :din2]
  port :desr_mux_sel2 => [:desr_mux, :sel2]
  port :desr_mux_din3 => [:desr_mux, :din3]
  port :desr_mux_sel3 => [:desr_mux, :sel3]
  port :desr_mux_din4 => [:desr_mux, :din4]
  port :desr_mux_sel4 => [:desr_mux, :sel4]
  port :desr_mux_din5 => [:desr_mux, :din5]
  port :desr_mux_sel5 => [:desr_mux, :sel5]
  port :desr_mux_din6 => [:desr_mux, :din6]
  port :desr_mux_sel6 => [:desr_mux, :sel6]
  port :desr_mux_din7 => [:desr_mux, :din7]
  port :desr_mux_sel7 => [:desr_mux, :sel7]
  port [:desr_mux, :dout] => :desr_mux_dout

  instance :fesr_mux, TluDfdDpMuxMacroMuxAonpePorts8Width7
  port :fesr_mux_din0 => [:fesr_mux, :din0]
  port :fesr_mux_sel0 => [:fesr_mux, :sel0]
  port :fesr_mux_din1 => [:fesr_mux, :din1]
  port :fesr_mux_sel1 => [:fesr_mux, :sel1]
  port :fesr_mux_din2 => [:fesr_mux, :din2]
  port :fesr_mux_sel2 => [:fesr_mux, :sel2]
  port :fesr_mux_din3 => [:fesr_mux, :din3]
  port :fesr_mux_sel3 => [:fesr_mux, :sel3]
  port :fesr_mux_din4 => [:fesr_mux, :din4]
  port :fesr_mux_sel4 => [:fesr_mux, :sel4]
  port :fesr_mux_din5 => [:fesr_mux, :din5]
  port :fesr_mux_sel5 => [:fesr_mux, :sel5]
  port :fesr_mux_din6 => [:fesr_mux, :din6]
  port :fesr_mux_sel6 => [:fesr_mux, :sel6]
  port :fesr_mux_din7 => [:fesr_mux, :din7]
  port :fesr_mux_sel7 => [:fesr_mux, :sel7]
  port [:fesr_mux, :dout] => :fesr_mux_dout

  instance :asi_data_or, TluDfdDpOrMacroPorts2Stack48cWidth48
  port :dsfar => [:asi_data_or, :din0]
  port :asi_data_or_din1 => [:asi_data_or, :din1]
  port [:asi_data_or, :dout] => :asi_data_or_dout

  behavior do
    clk <= l2clk
    stop <= lit(0, width: 1)
    en <= lit(1, width: 1)
    wr_data_unused <= asi_wr_data[54..48]
    dfd_desr_f <= cat(
      desr_7_63_63, desr_6_63_63, desr_5_63_63, desr_4_63_63, desr_3_63_63, desr_2_63_63,
      desr_1_63_63, desr_0_63_63
    )
    dfd_desr_s <= cat(
      desr_7_lat_dout[16], desr_6_lat_dout[16], desr_5_lat_dout[16], desr_4_lat_dout[16],
      desr_3_lat_dout[16], desr_2_lat_dout[16], desr_1_lat_dout[16], desr_0_lat_dout[16]
    )
    dfd_asi_desr <= desr
    lsu_br_va_0_lat_scanin <= scan_in
    lsu_br_va_1_lat_scanin <= lsu_br_va_0_lat_scanout
    va_0_w1_lat_scanin <= lsu_br_va_1_lat_scanout
    va_1_w1_lat_scanin <= va_0_w1_lat_scanout
    scan_out <= va_1_w1_lat_scanout
    dsfar_0_lat_wmr_scanin <= wmr_scan_in
    dsfar_1_lat_wmr_scanin <= dsfar_0_lat_wmr_scanout
    dsfar_2_lat_wmr_scanin <= dsfar_1_lat_wmr_scanout
    dsfar_3_lat_wmr_scanin <= dsfar_2_lat_wmr_scanout
    dsfar_4_lat_wmr_scanin <= dsfar_3_lat_wmr_scanout
    dsfar_5_lat_wmr_scanin <= dsfar_4_lat_wmr_scanout
    dsfar_6_lat_wmr_scanin <= dsfar_5_lat_wmr_scanout
    dsfar_7_lat_wmr_scanin <= dsfar_6_lat_wmr_scanout
    desr_0_lat_wmr_scanin <= dsfar_7_lat_wmr_scanout
    desr_1_lat_wmr_scanin <= desr_0_lat_wmr_scanout
    desr_2_lat_wmr_scanin <= desr_1_lat_wmr_scanout
    desr_3_lat_wmr_scanin <= desr_2_lat_wmr_scanout
    desr_4_lat_wmr_scanin <= desr_3_lat_wmr_scanout
    desr_5_lat_wmr_scanin <= desr_4_lat_wmr_scanout
    desr_6_lat_wmr_scanin <= desr_5_lat_wmr_scanout
    desr_7_lat_wmr_scanin <= desr_6_lat_wmr_scanout
    fesr_0_lat_wmr_scanin <= desr_7_lat_wmr_scanout
    fesr_1_lat_wmr_scanin <= fesr_0_lat_wmr_scanout
    fesr_2_lat_wmr_scanin <= fesr_1_lat_wmr_scanout
    fesr_3_lat_wmr_scanin <= fesr_2_lat_wmr_scanout
    fesr_4_lat_wmr_scanin <= fesr_3_lat_wmr_scanout
    fesr_5_lat_wmr_scanin <= fesr_4_lat_wmr_scanout
    fesr_6_lat_wmr_scanin <= fesr_5_lat_wmr_scanout
    fesr_7_lat_wmr_scanin <= fesr_6_lat_wmr_scanout
    wmr_scan_out <= fesr_7_lat_wmr_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    lsu_br_va_0_lat_din1 <= cat(pct0_target_b, tic_exu_address0_b)
    lsu_br_va_0_lat_en <= lit(1, width: 1)
    lsu_br_va_0_w <= lsu_br_va_0_lat_dout
    lsu_br_va_1_lat_din1 <= cat(pct1_target_b, tic_exu_address1_b)
    lsu_br_va_1_lat_en <= lit(1, width: 1)
    lsu_br_va_1_w <= lsu_br_va_1_lat_dout
    va_0_w1 <= va_0_w1_lat_dout
    va_1_w1 <= va_1_w1_lat_dout
    dsfar_0_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel0_syndrome, tlu_tsa_index_0)
    dsfar_0_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_0)
    dsfar_0_lat_din3 <= wr_data_47_0
    dsfar_0_lat_sel0 <= ras_dsfar_sel_tsa[0]
    dsfar_0_lat_sel1 <= ras_dsfar_sel_ras[0]
    dsfar_0_lat_sel2 <= ras_dsfar_sel_lsu_va[0]
    dsfar_0_lat_sel3 <= asi_wr_dsfar[0]
    dsfar_0 <= dsfar_0_lat_dout
    dsfar_1_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel0_syndrome, tlu_tsa_index_0)
    dsfar_1_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_1)
    dsfar_1_lat_din3 <= wr_data_47_0
    dsfar_1_lat_sel0 <= ras_dsfar_sel_tsa[1]
    dsfar_1_lat_sel1 <= ras_dsfar_sel_ras[1]
    dsfar_1_lat_sel2 <= ras_dsfar_sel_lsu_va[1]
    dsfar_1_lat_sel3 <= asi_wr_dsfar[1]
    dsfar_1 <= dsfar_1_lat_dout
    dsfar_2_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel0_syndrome, tlu_tsa_index_0)
    dsfar_2_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_2)
    dsfar_2_lat_din3 <= wr_data_47_0
    dsfar_2_lat_sel0 <= ras_dsfar_sel_tsa[2]
    dsfar_2_lat_sel1 <= ras_dsfar_sel_ras[2]
    dsfar_2_lat_sel2 <= ras_dsfar_sel_lsu_va[2]
    dsfar_2_lat_sel3 <= asi_wr_dsfar[2]
    dsfar_2 <= dsfar_2_lat_dout
    dsfar_3_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel0_syndrome, tlu_tsa_index_0)
    dsfar_3_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_3)
    dsfar_3_lat_din3 <= wr_data_47_0
    dsfar_3_lat_sel0 <= ras_dsfar_sel_tsa[3]
    dsfar_3_lat_sel1 <= ras_dsfar_sel_ras[3]
    dsfar_3_lat_sel2 <= ras_dsfar_sel_lsu_va[3]
    dsfar_3_lat_sel3 <= asi_wr_dsfar[3]
    dsfar_3 <= dsfar_3_lat_dout
    dsfar_4_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel1_syndrome, tlu_tsa_index_1)
    dsfar_4_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_4)
    dsfar_4_lat_din3 <= wr_data_47_0
    dsfar_4_lat_sel0 <= ras_dsfar_sel_tsa[4]
    dsfar_4_lat_sel1 <= ras_dsfar_sel_ras[4]
    dsfar_4_lat_sel2 <= ras_dsfar_sel_lsu_va[4]
    dsfar_4_lat_sel3 <= asi_wr_dsfar[4]
    dsfar_4 <= dsfar_4_lat_dout
    dsfar_5_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel1_syndrome, tlu_tsa_index_1)
    dsfar_5_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_5)
    dsfar_5_lat_din3 <= wr_data_47_0
    dsfar_5_lat_sel0 <= ras_dsfar_sel_tsa[5]
    dsfar_5_lat_sel1 <= ras_dsfar_sel_ras[5]
    dsfar_5_lat_sel2 <= ras_dsfar_sel_lsu_va[5]
    dsfar_5_lat_sel3 <= asi_wr_dsfar[5]
    dsfar_5 <= dsfar_5_lat_dout
    dsfar_6_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel1_syndrome, tlu_tsa_index_1)
    dsfar_6_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_6)
    dsfar_6_lat_din3 <= wr_data_47_0
    dsfar_6_lat_sel0 <= ras_dsfar_sel_tsa[6]
    dsfar_6_lat_sel1 <= ras_dsfar_sel_ras[6]
    dsfar_6_lat_sel2 <= ras_dsfar_sel_lsu_va[6]
    dsfar_6_lat_sel3 <= asi_wr_dsfar[6]
    dsfar_6 <= dsfar_6_lat_dout
    dsfar_7_lat_din0 <= cat(lit(0, width: 1).replicate(29), tel1_syndrome, tlu_tsa_index_1)
    dsfar_7_lat_din1 <= cat(lit(0, width: 1).replicate(28), ras_dsfar_7)
    dsfar_7_lat_din3 <= wr_data_47_0
    dsfar_7_lat_sel0 <= ras_dsfar_sel_tsa[7]
    dsfar_7_lat_sel1 <= ras_dsfar_sel_ras[7]
    dsfar_7_lat_sel2 <= ras_dsfar_sel_lsu_va[7]
    dsfar_7_lat_sel3 <= asi_wr_dsfar[7]
    dsfar_7 <= dsfar_7_lat_dout
    desr_0_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_0, ras_desr_et_0, ras_desr_ea_0)
    desr_0_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_0_61_56, desr_0_10_0)
    desr_0_lat_din2 <= lit(0, width: 19)
    desr_0_lat_din3 <= cat(desr_0_63_63, desr_0_62_62, desr_0_61_56, desr_0_10_0)
    desr_0_lat_sel0 <= ras_write_desr_1st[0]
    desr_0_lat_sel1 <= ras_write_desr_2nd[0]
    desr_0_lat_sel2 <= ras_rd_desr[0]
    desr_0_lat_en <= ras_desr_en[0]
    desr_1_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_1, ras_desr_et_1, ras_desr_ea_1)
    desr_1_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_1_61_56, desr_1_10_0)
    desr_1_lat_din2 <= lit(0, width: 19)
    desr_1_lat_din3 <= cat(desr_1_63_63, desr_1_62_62, desr_1_61_56, desr_1_10_0)
    desr_1_lat_sel0 <= ras_write_desr_1st[1]
    desr_1_lat_sel1 <= ras_write_desr_2nd[1]
    desr_1_lat_sel2 <= ras_rd_desr[1]
    desr_1_lat_en <= ras_desr_en[1]
    desr_2_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_2, ras_desr_et_2, ras_desr_ea_2)
    desr_2_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_2_61_56, desr_2_10_0)
    desr_2_lat_din2 <= lit(0, width: 19)
    desr_2_lat_din3 <= cat(desr_2_63_63, desr_2_62_62, desr_2_61_56, desr_2_10_0)
    desr_2_lat_sel0 <= ras_write_desr_1st[2]
    desr_2_lat_sel1 <= ras_write_desr_2nd[2]
    desr_2_lat_sel2 <= ras_rd_desr[2]
    desr_2_lat_en <= ras_desr_en[2]
    desr_3_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_3, ras_desr_et_3, ras_desr_ea_3)
    desr_3_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_3_61_56, desr_3_10_0)
    desr_3_lat_din2 <= lit(0, width: 19)
    desr_3_lat_din3 <= cat(desr_3_63_63, desr_3_62_62, desr_3_61_56, desr_3_10_0)
    desr_3_lat_sel0 <= ras_write_desr_1st[3]
    desr_3_lat_sel1 <= ras_write_desr_2nd[3]
    desr_3_lat_sel2 <= ras_rd_desr[3]
    desr_3_lat_en <= ras_desr_en[3]
    desr_4_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_4, ras_desr_et_4, ras_desr_ea_4)
    desr_4_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_4_61_56, desr_4_10_0)
    desr_4_lat_din2 <= lit(0, width: 19)
    desr_4_lat_din3 <= cat(desr_4_63_63, desr_4_62_62, desr_4_61_56, desr_4_10_0)
    desr_4_lat_sel0 <= ras_write_desr_1st[4]
    desr_4_lat_sel1 <= ras_write_desr_2nd[4]
    desr_4_lat_sel2 <= ras_rd_desr[4]
    desr_4_lat_en <= ras_desr_en[4]
    desr_5_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_5, ras_desr_et_5, ras_desr_ea_5)
    desr_5_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_5_61_56, desr_5_10_0)
    desr_5_lat_din2 <= lit(0, width: 19)
    desr_5_lat_din3 <= cat(desr_5_63_63, desr_5_62_62, desr_5_61_56, desr_5_10_0)
    desr_5_lat_sel0 <= ras_write_desr_1st[5]
    desr_5_lat_sel1 <= ras_write_desr_2nd[5]
    desr_5_lat_sel2 <= ras_rd_desr[5]
    desr_5_lat_en <= ras_desr_en[5]
    desr_6_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_6, ras_desr_et_6, ras_desr_ea_6)
    desr_6_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_6_61_56, desr_6_10_0)
    desr_6_lat_din2 <= lit(0, width: 19)
    desr_6_lat_din3 <= cat(desr_6_63_63, desr_6_62_62, desr_6_61_56, desr_6_10_0)
    desr_6_lat_sel0 <= ras_write_desr_1st[6]
    desr_6_lat_sel1 <= ras_write_desr_2nd[6]
    desr_6_lat_sel2 <= ras_rd_desr[6]
    desr_6_lat_en <= ras_desr_en[6]
    desr_7_lat_din0 <= cat(lit(1, width: 1), ras_desr_me_7, ras_desr_et_7, ras_desr_ea_7)
    desr_7_lat_din1 <= cat(lit(1, width: 1), lit(1, width: 1), desr_7_61_56, desr_7_10_0)
    desr_7_lat_din2 <= lit(0, width: 19)
    desr_7_lat_din3 <= cat(desr_7_63_63, desr_7_62_62, desr_7_61_56, desr_7_10_0)
    desr_7_lat_sel0 <= ras_write_desr_1st[7]
    desr_7_lat_sel1 <= ras_write_desr_2nd[7]
    desr_7_lat_sel2 <= ras_rd_desr[7]
    desr_7_lat_en <= ras_desr_en[7]
    desr_f_buf_din <= cat(
      desr_7_63_63, desr_6_63_63, desr_5_63_63, desr_4_63_63, desr_3_63_63, desr_2_63_63,
      desr_1_63_63, desr_0_63_63
    )
    dfd_fls_desr_f <= desr_f_buf_dout
    desr_s_buf_din <= cat(
      desr_7_lat_dout[16], desr_6_lat_dout[16], desr_5_lat_dout[16], desr_4_lat_dout[16],
      desr_3_lat_dout[16], desr_2_lat_dout[16], desr_1_lat_dout[16], desr_0_lat_dout[16]
    )
    dfd_fls_desr_s <= desr_s_buf_dout
    fesr_0_lat_din0 <= cat(ras_fesr_et_0, ras_fesr_ea_0)
    fesr_0_lat_sel0 <= ras_write_fesr[0]
    fesr_0_lat_din1 <= cat(fesr_0_6_5, ras_fesr_priv, fesr_0_2_0)
    fesr_0_lat_sel1 <= ras_update_priv[0]
    fesr_0_lat_din2 <= lit(0, width: 7)
    fesr_0_lat_sel2 <= ras_rd_fesr[0]
    fesr_0_lat_en <= ras_fesr_en[0]
    fesr_1_lat_din0 <= cat(ras_fesr_et_1, ras_fesr_ea_1)
    fesr_1_lat_sel0 <= ras_write_fesr[1]
    fesr_1_lat_din1 <= cat(fesr_1_6_5, ras_fesr_priv, fesr_1_2_0)
    fesr_1_lat_sel1 <= ras_update_priv[1]
    fesr_1_lat_din2 <= lit(0, width: 7)
    fesr_1_lat_sel2 <= ras_rd_fesr[1]
    fesr_1_lat_en <= ras_fesr_en[1]
    fesr_2_lat_din0 <= cat(ras_fesr_et_2, ras_fesr_ea_2)
    fesr_2_lat_sel0 <= ras_write_fesr[2]
    fesr_2_lat_din1 <= cat(fesr_2_6_5, ras_fesr_priv, fesr_2_2_0)
    fesr_2_lat_sel1 <= ras_update_priv[2]
    fesr_2_lat_din2 <= lit(0, width: 7)
    fesr_2_lat_sel2 <= ras_rd_fesr[2]
    fesr_2_lat_en <= ras_fesr_en[2]
    fesr_3_lat_din0 <= cat(ras_fesr_et_3, ras_fesr_ea_3)
    fesr_3_lat_sel0 <= ras_write_fesr[3]
    fesr_3_lat_din1 <= cat(fesr_3_6_5, ras_fesr_priv, fesr_3_2_0)
    fesr_3_lat_sel1 <= ras_update_priv[3]
    fesr_3_lat_din2 <= lit(0, width: 7)
    fesr_3_lat_sel2 <= ras_rd_fesr[3]
    fesr_3_lat_en <= ras_fesr_en[3]
    fesr_4_lat_din0 <= cat(ras_fesr_et_4, ras_fesr_ea_4)
    fesr_4_lat_sel0 <= ras_write_fesr[4]
    fesr_4_lat_din1 <= cat(fesr_4_6_5, ras_fesr_priv, fesr_4_2_0)
    fesr_4_lat_sel1 <= ras_update_priv[4]
    fesr_4_lat_din2 <= lit(0, width: 7)
    fesr_4_lat_sel2 <= ras_rd_fesr[4]
    fesr_4_lat_en <= ras_fesr_en[4]
    fesr_5_lat_din0 <= cat(ras_fesr_et_5, ras_fesr_ea_5)
    fesr_5_lat_sel0 <= ras_write_fesr[5]
    fesr_5_lat_din1 <= cat(fesr_5_6_5, ras_fesr_priv, fesr_5_2_0)
    fesr_5_lat_sel1 <= ras_update_priv[5]
    fesr_5_lat_din2 <= lit(0, width: 7)
    fesr_5_lat_sel2 <= ras_rd_fesr[5]
    fesr_5_lat_en <= ras_fesr_en[5]
    fesr_6_lat_din0 <= cat(ras_fesr_et_6, ras_fesr_ea_6)
    fesr_6_lat_sel0 <= ras_write_fesr[6]
    fesr_6_lat_din1 <= cat(fesr_6_6_5, ras_fesr_priv, fesr_6_2_0)
    fesr_6_lat_sel1 <= ras_update_priv[6]
    fesr_6_lat_din2 <= lit(0, width: 7)
    fesr_6_lat_sel2 <= ras_rd_fesr[6]
    fesr_6_lat_en <= ras_fesr_en[6]
    fesr_7_lat_din0 <= cat(ras_fesr_et_7, ras_fesr_ea_7)
    fesr_7_lat_sel0 <= ras_write_fesr[7]
    fesr_7_lat_din1 <= cat(fesr_7_6_5, ras_fesr_priv, fesr_7_2_0)
    fesr_7_lat_sel1 <= ras_update_priv[7]
    fesr_7_lat_din2 <= lit(0, width: 7)
    fesr_7_lat_sel2 <= ras_rd_fesr[7]
    fesr_7_lat_en <= ras_fesr_en[7]
    fesr_f_or_din0 <= cat(
      fesr_7_lat_dout[6], fesr_6_lat_dout[6], fesr_5_lat_dout[6], fesr_4_lat_dout[6],
      fesr_3_lat_dout[6], fesr_2_lat_dout[6], fesr_1_lat_dout[6], fesr_0_lat_dout[6]
    )
    fesr_f_or_din1 <= cat(
      fesr_7_lat_dout[5], fesr_6_lat_dout[5], fesr_5_lat_dout[5], fesr_4_lat_dout[5],
      fesr_3_lat_dout[5], fesr_2_lat_dout[5], fesr_1_lat_dout[5], fesr_0_lat_dout[5]
    )
    dfd_fesr_f <= fesr_f_or_dout
    fesr_priv_buf_din <= cat(
      fesr_7_4_3, fesr_6_4_3, fesr_5_4_3, fesr_4_4_3, fesr_3_4_3, fesr_2_4_3, fesr_1_4_3, fesr_0_4_3
    )
    dfd_fesr_priv_0 <= fesr_priv_buf_dout[1..0]
    dfd_fesr_priv_1 <= fesr_priv_buf_dout[3..2]
    dfd_fesr_priv_2 <= fesr_priv_buf_dout[5..4]
    dfd_fesr_priv_3 <= fesr_priv_buf_dout[7..6]
    dfd_fesr_priv_4 <= fesr_priv_buf_dout[9..8]
    dfd_fesr_priv_5 <= fesr_priv_buf_dout[11..10]
    dfd_fesr_priv_6 <= fesr_priv_buf_dout[13..12]
    dfd_fesr_priv_7 <= fesr_priv_buf_dout[15..14]
    dsfar_mux_sel0 <= ras_rd_dsfar[0]
    dsfar_mux_sel1 <= ras_rd_dsfar[1]
    dsfar_mux_sel2 <= ras_rd_dsfar[2]
    dsfar_mux_sel3 <= ras_rd_dsfar[3]
    dsfar_mux_sel4 <= ras_rd_dsfar[4]
    dsfar_mux_sel5 <= ras_rd_dsfar[5]
    dsfar_mux_sel6 <= ras_rd_dsfar[6]
    dsfar_mux_sel7 <= ras_rd_dsfar[7]
    dsfar <= dsfar_mux_dout
    desr_mux_din0 <= cat(desr_0_63_63, desr_0_62_62, desr_0_61_56, desr_0_10_0)
    desr_mux_sel0 <= ras_rd_desr[0]
    desr_mux_din1 <= cat(desr_1_63_63, desr_1_62_62, desr_1_61_56, desr_1_10_0)
    desr_mux_sel1 <= ras_rd_desr[1]
    desr_mux_din2 <= cat(desr_2_63_63, desr_2_62_62, desr_2_61_56, desr_2_10_0)
    desr_mux_sel2 <= ras_rd_desr[2]
    desr_mux_din3 <= cat(desr_3_63_63, desr_3_62_62, desr_3_61_56, desr_3_10_0)
    desr_mux_sel3 <= ras_rd_desr[3]
    desr_mux_din4 <= cat(desr_4_63_63, desr_4_62_62, desr_4_61_56, desr_4_10_0)
    desr_mux_sel4 <= ras_rd_desr[4]
    desr_mux_din5 <= cat(desr_5_63_63, desr_5_62_62, desr_5_61_56, desr_5_10_0)
    desr_mux_sel5 <= ras_rd_desr[5]
    desr_mux_din6 <= cat(desr_6_63_63, desr_6_62_62, desr_6_61_56, desr_6_10_0)
    desr_mux_sel6 <= ras_rd_desr[6]
    desr_mux_din7 <= cat(desr_7_63_63, desr_7_62_62, desr_7_61_56, desr_7_10_0)
    desr_mux_sel7 <= ras_rd_desr[7]
    desr <= desr_mux_dout
    fesr_mux_din0 <= cat(fesr_0_6_5, fesr_0_4_3, fesr_0_2_0)
    fesr_mux_sel0 <= ras_rd_fesr[0]
    fesr_mux_din1 <= cat(fesr_1_6_5, fesr_1_4_3, fesr_1_2_0)
    fesr_mux_sel1 <= ras_rd_fesr[1]
    fesr_mux_din2 <= cat(fesr_2_6_5, fesr_2_4_3, fesr_2_2_0)
    fesr_mux_sel2 <= ras_rd_fesr[2]
    fesr_mux_din3 <= cat(fesr_3_6_5, fesr_3_4_3, fesr_3_2_0)
    fesr_mux_sel3 <= ras_rd_fesr[3]
    fesr_mux_din4 <= cat(fesr_4_6_5, fesr_4_4_3, fesr_4_2_0)
    fesr_mux_sel4 <= ras_rd_fesr[4]
    fesr_mux_din5 <= cat(fesr_5_6_5, fesr_5_4_3, fesr_5_2_0)
    fesr_mux_sel5 <= ras_rd_fesr[5]
    fesr_mux_din6 <= cat(fesr_6_6_5, fesr_6_4_3, fesr_6_2_0)
    fesr_mux_sel6 <= ras_rd_fesr[6]
    fesr_mux_din7 <= cat(fesr_7_6_5, fesr_7_4_3, fesr_7_2_0)
    fesr_mux_sel7 <= ras_rd_fesr[7]
    fesr <= fesr_mux_dout
    asi_data_or_din1 <= cat(fesr, ras_asi_data, lit(0, width: 1).replicate(18), lit(0, width: 1).replicate(19))
    dfd_asi_data <= asi_data_or_dout
    wr_data_47_0 <= asi_wr_data[47..0]
    wr_data_61_55 <= asi_wr_data[61..55]
    wr_data <= cat(wr_data_61_55, lit(0, width: 7), wr_data_47_0)
    desr_0_10_0 <= desr_0_lat_dout[10..0]
    desr_0_61_56 <= desr_0_lat_dout[16..11]
    desr_0_62_62 <= desr_0_lat_dout[17]
    desr_0_63_63 <= desr_0_lat_dout[18]
    desr_0 <= cat(desr_0_63_63, desr_0_62_62, desr_0_61_56, lit(0, width: 45), desr_0_10_0)
    desr_1_10_0 <= desr_1_lat_dout[10..0]
    desr_1_61_56 <= desr_1_lat_dout[16..11]
    desr_1_62_62 <= desr_1_lat_dout[17]
    desr_1_63_63 <= desr_1_lat_dout[18]
    desr_1 <= cat(desr_1_63_63, desr_1_62_62, desr_1_61_56, lit(0, width: 45), desr_1_10_0)
    desr_2_10_0 <= desr_2_lat_dout[10..0]
    desr_2_61_56 <= desr_2_lat_dout[16..11]
    desr_2_62_62 <= desr_2_lat_dout[17]
    desr_2_63_63 <= desr_2_lat_dout[18]
    desr_2 <= cat(desr_2_63_63, desr_2_62_62, desr_2_61_56, lit(0, width: 45), desr_2_10_0)
    desr_3_10_0 <= desr_3_lat_dout[10..0]
    desr_3_61_56 <= desr_3_lat_dout[16..11]
    desr_3_62_62 <= desr_3_lat_dout[17]
    desr_3_63_63 <= desr_3_lat_dout[18]
    desr_3 <= cat(desr_3_63_63, desr_3_62_62, desr_3_61_56, lit(0, width: 45), desr_3_10_0)
    desr_4_10_0 <= desr_4_lat_dout[10..0]
    desr_4_61_56 <= desr_4_lat_dout[16..11]
    desr_4_62_62 <= desr_4_lat_dout[17]
    desr_4_63_63 <= desr_4_lat_dout[18]
    desr_4 <= cat(desr_4_63_63, desr_4_62_62, desr_4_61_56, lit(0, width: 45), desr_4_10_0)
    desr_5_10_0 <= desr_5_lat_dout[10..0]
    desr_5_61_56 <= desr_5_lat_dout[16..11]
    desr_5_62_62 <= desr_5_lat_dout[17]
    desr_5_63_63 <= desr_5_lat_dout[18]
    desr_5 <= cat(desr_5_63_63, desr_5_62_62, desr_5_61_56, lit(0, width: 45), desr_5_10_0)
    desr_6_10_0 <= desr_6_lat_dout[10..0]
    desr_6_61_56 <= desr_6_lat_dout[16..11]
    desr_6_62_62 <= desr_6_lat_dout[17]
    desr_6_63_63 <= desr_6_lat_dout[18]
    desr_6 <= cat(desr_6_63_63, desr_6_62_62, desr_6_61_56, lit(0, width: 45), desr_6_10_0)
    desr_7_10_0 <= desr_7_lat_dout[10..0]
    desr_7_61_56 <= desr_7_lat_dout[16..11]
    desr_7_62_62 <= desr_7_lat_dout[17]
    desr_7_63_63 <= desr_7_lat_dout[18]
    desr_7 <= cat(desr_7_63_63, desr_7_62_62, desr_7_61_56, lit(0, width: 45), desr_7_10_0)
    fesr_0_2_0 <= fesr_0_lat_dout[2..0]
    fesr_0_4_3 <= fesr_0_lat_dout[4..3]
    fesr_0_6_5 <= fesr_0_lat_dout[6..5]
    fesr_0 <= cat(fesr_0_6_5, fesr_0_4_3, fesr_0_2_0)
    fesr_1_2_0 <= fesr_1_lat_dout[2..0]
    fesr_1_4_3 <= fesr_1_lat_dout[4..3]
    fesr_1_6_5 <= fesr_1_lat_dout[6..5]
    fesr_1 <= cat(fesr_1_6_5, fesr_1_4_3, fesr_1_2_0)
    fesr_2_2_0 <= fesr_2_lat_dout[2..0]
    fesr_2_4_3 <= fesr_2_lat_dout[4..3]
    fesr_2_6_5 <= fesr_2_lat_dout[6..5]
    fesr_2 <= cat(fesr_2_6_5, fesr_2_4_3, fesr_2_2_0)
    fesr_3_2_0 <= fesr_3_lat_dout[2..0]
    fesr_3_4_3 <= fesr_3_lat_dout[4..3]
    fesr_3_6_5 <= fesr_3_lat_dout[6..5]
    fesr_3 <= cat(fesr_3_6_5, fesr_3_4_3, fesr_3_2_0)
    fesr_4_2_0 <= fesr_4_lat_dout[2..0]
    fesr_4_4_3 <= fesr_4_lat_dout[4..3]
    fesr_4_6_5 <= fesr_4_lat_dout[6..5]
    fesr_4 <= cat(fesr_4_6_5, fesr_4_4_3, fesr_4_2_0)
    fesr_5_2_0 <= fesr_5_lat_dout[2..0]
    fesr_5_4_3 <= fesr_5_lat_dout[4..3]
    fesr_5_6_5 <= fesr_5_lat_dout[6..5]
    fesr_5 <= cat(fesr_5_6_5, fesr_5_4_3, fesr_5_2_0)
    fesr_6_2_0 <= fesr_6_lat_dout[2..0]
    fesr_6_4_3 <= fesr_6_lat_dout[4..3]
    fesr_6_6_5 <= fesr_6_lat_dout[6..5]
    fesr_6 <= cat(fesr_6_6_5, fesr_6_4_3, fesr_6_2_0)
    fesr_7_2_0 <= fesr_7_lat_dout[2..0]
    fesr_7_4_3 <= fesr_7_lat_dout[4..3]
    fesr_7_6_5 <= fesr_7_lat_dout[6..5]
    fesr_7 <= cat(fesr_7_6_5, fesr_7_4_3, fesr_7_2_0)
  end
end

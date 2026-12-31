# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dca_sp_9kb_cust.v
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

# libs/tisram/core/n2_dca_sp_9kb_cust_l/n2_dca_sp_9kb_cust/rtl/n2_dca_sp_9kb_cust.v:6264 (fixed configuration)
class N2DcaSp9kbArray < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_dca_sp_9kb_array"
  end

  input :l1clk
  input :l1clk_wr
  input :l1clk_red
  input :rd_en_top_b
  input :rd_en_bot_b
  input :rd_en_a
  input :wr_en_a
  input :wr_en_b
  input :wr_inh_b
  input :addr_b, width: 8
  input :byte_wr_en_b, width: 16
  input :wr_waysel_b, width: 4
  input :dcache_wdata_m, width: 128
  input :dcache_wparity_m, width: 16
  output :dcache_rdata_w0_m, width: 64
  output :rparity_w0_m, width: 8
  output :dcache_rdata_w1_m, width: 64
  output :rparity_w1_m, width: 8
  output :dcache_rdata_w2_m, width: 64
  output :rparity_w2_m, width: 8
  output :dcache_rdata_w3_m, width: 64
  output :rparity_w3_m, width: 8
  input :fuse_dca_repair_value, width: 6
  input :fuse_dca_repair_en, width: 2
  input :fuse_dca_rid, width: 2
  input :fuse_dca_wen
  input :fuse_red_reset
  output :dca_fuse_repair_value, width: 6
  output :dca_fuse_repair_en, width: 2
  input :vnw_ary

  wire :fuse_red_reset_qual
  wire :fuse_dca_wen_qual
  wire :red_id, width: 4
  wire :red_reg_clk_, width: 4
  wire :red_data, width: 6
  wire :red_enable, width: 2
  wire :w0_byte7_l_unused, width: 9
  wire :w0_byte6_l_unused, width: 9
  wire :w0_byte5_l_unused, width: 9
  wire :w0_byte4_l_unused, width: 9
  wire :w0_byte3_l_unused, width: 9
  wire :w0_byte2_l_unused, width: 9
  wire :w0_byte1_l_unused, width: 9
  wire :w0_byte0_l_unused, width: 9
  wire :w1_byte7_l_unused, width: 9
  wire :w1_byte6_l_unused, width: 9
  wire :w1_byte5_l_unused, width: 9
  wire :w1_byte4_l_unused, width: 9
  wire :w1_byte3_l_unused, width: 9
  wire :w1_byte2_l_unused, width: 9
  wire :w1_byte1_l_unused, width: 9
  wire :w1_byte0_l_unused, width: 9
  wire :w2_byte7_l_unused, width: 9
  wire :w2_byte6_l_unused, width: 9
  wire :w2_byte5_l_unused, width: 9
  wire :w2_byte4_l_unused, width: 9
  wire :w2_byte3_l_unused, width: 9
  wire :w2_byte2_l_unused, width: 9
  wire :w2_byte1_l_unused, width: 9
  wire :w2_byte0_l_unused, width: 9
  wire :w3_byte7_l_unused, width: 9
  wire :w3_byte6_l_unused, width: 9
  wire :w3_byte5_l_unused, width: 9
  wire :w3_byte4_l_unused, width: 9
  wire :w3_byte3_l_unused, width: 9
  wire :w3_byte2_l_unused, width: 9
  wire :w3_byte1_l_unused, width: 9
  wire :w3_byte0_l_unused, width: 9
  wire :red_reg_d_bl, width: 6
  wire :red_reg_d_br, width: 6
  wire :red_reg_d_tl, width: 6
  wire :red_reg_d_tr, width: 6
  wire :red_reg_en_bl, width: 2
  wire :red_reg_en_br, width: 2
  wire :red_reg_en_tl, width: 2
  wire :red_reg_en_tr, width: 2
  wire :vss
  wire :vdd
  wire :way01_wr_waysel_b, width: 2
  wire :way01_wrd_byte15_a, width: 9
  wire :way01_wrd_byte14_a, width: 9
  wire :way01_wrd_byte13_a, width: 9
  wire :way01_wrd_byte12_a, width: 9
  wire :way01_wrd_byte11_a, width: 9
  wire :way01_wrd_byte10_a, width: 9
  wire :way01_wrd_byte9_a, width: 9
  wire :way01_wrd_byte8_a, width: 9
  wire :way01_wrd_byte7_a, width: 9
  wire :way01_wrd_byte6_a, width: 9
  wire :way01_wrd_byte5_a, width: 9
  wire :way01_wrd_byte4_a, width: 9
  wire :way01_wrd_byte3_a, width: 9
  wire :way01_wrd_byte2_a, width: 9
  wire :way01_wrd_byte1_a, width: 9
  wire :way01_wrd_byte0_a, width: 9
  wire :way01_w1_byte7_h, width: 9
  wire :way01_w1_byte6_h, width: 9
  wire :way01_w1_byte5_h, width: 9
  wire :way01_w1_byte4_h, width: 9
  wire :way01_w1_byte3_h, width: 9
  wire :way01_w1_byte2_h, width: 9
  wire :way01_w1_byte1_h, width: 9
  wire :way01_w1_byte0_h, width: 9
  wire :way01_w1_byte7_l, width: 9
  wire :way01_w1_byte6_l, width: 9
  wire :way01_w1_byte5_l, width: 9
  wire :way01_w1_byte4_l, width: 9
  wire :way01_w1_byte3_l, width: 9
  wire :way01_w1_byte2_l, width: 9
  wire :way01_w1_byte1_l, width: 9
  wire :way01_w1_byte0_l, width: 9
  wire :way01_w0_byte7_h, width: 9
  wire :way01_w0_byte6_h, width: 9
  wire :way01_w0_byte5_h, width: 9
  wire :way01_w0_byte4_h, width: 9
  wire :way01_w0_byte3_h, width: 9
  wire :way01_w0_byte2_h, width: 9
  wire :way01_w0_byte1_h, width: 9
  wire :way01_w0_byte0_h, width: 9
  wire :way01_w0_byte7_l, width: 9
  wire :way01_w0_byte6_l, width: 9
  wire :way01_w0_byte5_l, width: 9
  wire :way01_w0_byte4_l, width: 9
  wire :way01_w0_byte3_l, width: 9
  wire :way01_w0_byte2_l, width: 9
  wire :way01_w0_byte1_l, width: 9
  wire :way01_w0_byte0_l, width: 9
  wire :way23_wr_waysel_b, width: 2
  wire :way23_wrd_byte15_a, width: 9
  wire :way23_wrd_byte14_a, width: 9
  wire :way23_wrd_byte13_a, width: 9
  wire :way23_wrd_byte12_a, width: 9
  wire :way23_wrd_byte11_a, width: 9
  wire :way23_wrd_byte10_a, width: 9
  wire :way23_wrd_byte9_a, width: 9
  wire :way23_wrd_byte8_a, width: 9
  wire :way23_wrd_byte7_a, width: 9
  wire :way23_wrd_byte6_a, width: 9
  wire :way23_wrd_byte5_a, width: 9
  wire :way23_wrd_byte4_a, width: 9
  wire :way23_wrd_byte3_a, width: 9
  wire :way23_wrd_byte2_a, width: 9
  wire :way23_wrd_byte1_a, width: 9
  wire :way23_wrd_byte0_a, width: 9
  wire :way23_w1_byte7_h, width: 9
  wire :way23_w1_byte6_h, width: 9
  wire :way23_w1_byte5_h, width: 9
  wire :way23_w1_byte4_h, width: 9
  wire :way23_w1_byte3_h, width: 9
  wire :way23_w1_byte2_h, width: 9
  wire :way23_w1_byte1_h, width: 9
  wire :way23_w1_byte0_h, width: 9
  wire :way23_w1_byte7_l, width: 9
  wire :way23_w1_byte6_l, width: 9
  wire :way23_w1_byte5_l, width: 9
  wire :way23_w1_byte4_l, width: 9
  wire :way23_w1_byte3_l, width: 9
  wire :way23_w1_byte2_l, width: 9
  wire :way23_w1_byte1_l, width: 9
  wire :way23_w1_byte0_l, width: 9
  wire :way23_w0_byte7_h, width: 9
  wire :way23_w0_byte6_h, width: 9
  wire :way23_w0_byte5_h, width: 9
  wire :way23_w0_byte4_h, width: 9
  wire :way23_w0_byte3_h, width: 9
  wire :way23_w0_byte2_h, width: 9
  wire :way23_w0_byte1_h, width: 9
  wire :way23_w0_byte0_h, width: 9
  wire :way23_w0_byte7_l, width: 9
  wire :way23_w0_byte6_l, width: 9
  wire :way23_w0_byte5_l, width: 9
  wire :way23_w0_byte4_l, width: 9
  wire :way23_w0_byte3_l, width: 9
  wire :way23_w0_byte2_l, width: 9
  wire :way23_w0_byte1_l, width: 9
  wire :way23_w0_byte0_l, width: 9
  wire :red_id_0_0
  wire :red_id_1_1
  wire :red_id_2_2
  wire :red_id_3_3
  wire :red_reg_clk__0_0
  wire :red_reg_clk__1_1
  wire :red_reg_clk__2_2
  wire :red_reg_clk__3_3
  wire :dcache_rdata_w1_m_7_0, width: 8
  wire :dcache_rdata_w1_m_15_8, width: 8
  wire :dcache_rdata_w1_m_23_16, width: 8
  wire :dcache_rdata_w1_m_31_24, width: 8
  wire :dcache_rdata_w1_m_39_32, width: 8
  wire :dcache_rdata_w1_m_47_40, width: 8
  wire :dcache_rdata_w1_m_55_48, width: 8
  wire :dcache_rdata_w1_m_63_56, width: 8
  wire :rparity_w1_m_0_0
  wire :rparity_w1_m_1_1
  wire :rparity_w1_m_2_2
  wire :rparity_w1_m_3_3
  wire :rparity_w1_m_4_4
  wire :rparity_w1_m_5_5
  wire :rparity_w1_m_6_6
  wire :rparity_w1_m_7_7
  wire :dcache_rdata_w0_m_7_0, width: 8
  wire :dcache_rdata_w0_m_15_8, width: 8
  wire :dcache_rdata_w0_m_23_16, width: 8
  wire :dcache_rdata_w0_m_31_24, width: 8
  wire :dcache_rdata_w0_m_39_32, width: 8
  wire :dcache_rdata_w0_m_47_40, width: 8
  wire :dcache_rdata_w0_m_55_48, width: 8
  wire :dcache_rdata_w0_m_63_56, width: 8
  wire :rparity_w0_m_0_0
  wire :rparity_w0_m_1_1
  wire :rparity_w0_m_2_2
  wire :rparity_w0_m_3_3
  wire :rparity_w0_m_4_4
  wire :rparity_w0_m_5_5
  wire :rparity_w0_m_6_6
  wire :rparity_w0_m_7_7
  wire :dcache_rdata_w3_m_7_0, width: 8
  wire :dcache_rdata_w3_m_15_8, width: 8
  wire :dcache_rdata_w3_m_23_16, width: 8
  wire :dcache_rdata_w3_m_31_24, width: 8
  wire :dcache_rdata_w3_m_39_32, width: 8
  wire :dcache_rdata_w3_m_47_40, width: 8
  wire :dcache_rdata_w3_m_55_48, width: 8
  wire :dcache_rdata_w3_m_63_56, width: 8
  wire :rparity_w3_m_0_0
  wire :rparity_w3_m_1_1
  wire :rparity_w3_m_2_2
  wire :rparity_w3_m_3_3
  wire :rparity_w3_m_4_4
  wire :rparity_w3_m_5_5
  wire :rparity_w3_m_6_6
  wire :rparity_w3_m_7_7
  wire :dcache_rdata_w2_m_7_0, width: 8
  wire :dcache_rdata_w2_m_15_8, width: 8
  wire :dcache_rdata_w2_m_23_16, width: 8
  wire :dcache_rdata_w2_m_31_24, width: 8
  wire :dcache_rdata_w2_m_39_32, width: 8
  wire :dcache_rdata_w2_m_47_40, width: 8
  wire :dcache_rdata_w2_m_55_48, width: 8
  wire :dcache_rdata_w2_m_63_56, width: 8
  wire :rparity_w2_m_0_0
  wire :rparity_w2_m_1_1
  wire :rparity_w2_m_2_2
  wire :rparity_w2_m_3_3
  wire :rparity_w2_m_4_4
  wire :rparity_w2_m_5_5
  wire :rparity_w2_m_6_6
  wire :rparity_w2_m_7_7

  instance :way01, N2DcaSp9kbBank
  port :l1clk => [:way01, :l1clk]
  port :l1clk_wr => [:way01, :l1clk_wr]
  port :rd_en_top_b => [:way01, :rd_en_b]
  port :rd_en_a => [:way01, :rd_en_a]
  port :wr_en_a => [:way01, :wr_en_a]
  port :wr_en_b => [:way01, :wr_en_b]
  port :wr_inh_b => [:way01, :wr_inh_b]
  port :addr_b => [:way01, :addr_b]
  port :byte_wr_en_b => [:way01, :byte_wr_en_b]
  port :way01_wr_waysel_b => [:way01, :wr_waysel_b]
  port :red_reg_d_tl => [:way01, :red_data_l]
  port :red_reg_d_tr => [:way01, :red_data_r]
  port :red_reg_en_tl => [:way01, :red_enable_l]
  port :red_reg_en_tr => [:way01, :red_enable_r]
  port :vnw_ary => [:way01, :vnw_ary]
  port :way01_wrd_byte15_a => [:way01, :wrd_byte15_a]
  port :way01_wrd_byte14_a => [:way01, :wrd_byte14_a]
  port :way01_wrd_byte13_a => [:way01, :wrd_byte13_a]
  port :way01_wrd_byte12_a => [:way01, :wrd_byte12_a]
  port :way01_wrd_byte11_a => [:way01, :wrd_byte11_a]
  port :way01_wrd_byte10_a => [:way01, :wrd_byte10_a]
  port :way01_wrd_byte9_a => [:way01, :wrd_byte9_a]
  port :way01_wrd_byte8_a => [:way01, :wrd_byte8_a]
  port :way01_wrd_byte7_a => [:way01, :wrd_byte7_a]
  port :way01_wrd_byte6_a => [:way01, :wrd_byte6_a]
  port :way01_wrd_byte5_a => [:way01, :wrd_byte5_a]
  port :way01_wrd_byte4_a => [:way01, :wrd_byte4_a]
  port :way01_wrd_byte3_a => [:way01, :wrd_byte3_a]
  port :way01_wrd_byte2_a => [:way01, :wrd_byte2_a]
  port :way01_wrd_byte1_a => [:way01, :wrd_byte1_a]
  port :way01_wrd_byte0_a => [:way01, :wrd_byte0_a]
  port [:way01, :w1_byte7_h] => :way01_w1_byte7_h
  port [:way01, :w1_byte6_h] => :way01_w1_byte6_h
  port [:way01, :w1_byte5_h] => :way01_w1_byte5_h
  port [:way01, :w1_byte4_h] => :way01_w1_byte4_h
  port [:way01, :w1_byte3_h] => :way01_w1_byte3_h
  port [:way01, :w1_byte2_h] => :way01_w1_byte2_h
  port [:way01, :w1_byte1_h] => :way01_w1_byte1_h
  port [:way01, :w1_byte0_h] => :way01_w1_byte0_h
  port [:way01, :w1_byte7_l] => :way01_w1_byte7_l
  port [:way01, :w1_byte6_l] => :way01_w1_byte6_l
  port [:way01, :w1_byte5_l] => :way01_w1_byte5_l
  port [:way01, :w1_byte4_l] => :way01_w1_byte4_l
  port [:way01, :w1_byte3_l] => :way01_w1_byte3_l
  port [:way01, :w1_byte2_l] => :way01_w1_byte2_l
  port [:way01, :w1_byte1_l] => :way01_w1_byte1_l
  port [:way01, :w1_byte0_l] => :way01_w1_byte0_l
  port [:way01, :w0_byte7_h] => :way01_w0_byte7_h
  port [:way01, :w0_byte6_h] => :way01_w0_byte6_h
  port [:way01, :w0_byte5_h] => :way01_w0_byte5_h
  port [:way01, :w0_byte4_h] => :way01_w0_byte4_h
  port [:way01, :w0_byte3_h] => :way01_w0_byte3_h
  port [:way01, :w0_byte2_h] => :way01_w0_byte2_h
  port [:way01, :w0_byte1_h] => :way01_w0_byte1_h
  port [:way01, :w0_byte0_h] => :way01_w0_byte0_h
  port [:way01, :w0_byte7_l] => :way01_w0_byte7_l
  port [:way01, :w0_byte6_l] => :way01_w0_byte6_l
  port [:way01, :w0_byte5_l] => :way01_w0_byte5_l
  port [:way01, :w0_byte4_l] => :way01_w0_byte4_l
  port [:way01, :w0_byte3_l] => :way01_w0_byte3_l
  port [:way01, :w0_byte2_l] => :way01_w0_byte2_l
  port [:way01, :w0_byte1_l] => :way01_w0_byte1_l
  port [:way01, :w0_byte0_l] => :way01_w0_byte0_l

  instance :way23, N2DcaSp9kbBank
  port :l1clk => [:way23, :l1clk]
  port :l1clk_wr => [:way23, :l1clk_wr]
  port :rd_en_bot_b => [:way23, :rd_en_b]
  port :rd_en_a => [:way23, :rd_en_a]
  port :wr_en_a => [:way23, :wr_en_a]
  port :wr_en_b => [:way23, :wr_en_b]
  port :wr_inh_b => [:way23, :wr_inh_b]
  port :addr_b => [:way23, :addr_b]
  port :byte_wr_en_b => [:way23, :byte_wr_en_b]
  port :way23_wr_waysel_b => [:way23, :wr_waysel_b]
  port :red_reg_d_bl => [:way23, :red_data_l]
  port :red_reg_d_br => [:way23, :red_data_r]
  port :red_reg_en_bl => [:way23, :red_enable_l]
  port :red_reg_en_br => [:way23, :red_enable_r]
  port :vnw_ary => [:way23, :vnw_ary]
  port :way23_wrd_byte15_a => [:way23, :wrd_byte15_a]
  port :way23_wrd_byte14_a => [:way23, :wrd_byte14_a]
  port :way23_wrd_byte13_a => [:way23, :wrd_byte13_a]
  port :way23_wrd_byte12_a => [:way23, :wrd_byte12_a]
  port :way23_wrd_byte11_a => [:way23, :wrd_byte11_a]
  port :way23_wrd_byte10_a => [:way23, :wrd_byte10_a]
  port :way23_wrd_byte9_a => [:way23, :wrd_byte9_a]
  port :way23_wrd_byte8_a => [:way23, :wrd_byte8_a]
  port :way23_wrd_byte7_a => [:way23, :wrd_byte7_a]
  port :way23_wrd_byte6_a => [:way23, :wrd_byte6_a]
  port :way23_wrd_byte5_a => [:way23, :wrd_byte5_a]
  port :way23_wrd_byte4_a => [:way23, :wrd_byte4_a]
  port :way23_wrd_byte3_a => [:way23, :wrd_byte3_a]
  port :way23_wrd_byte2_a => [:way23, :wrd_byte2_a]
  port :way23_wrd_byte1_a => [:way23, :wrd_byte1_a]
  port :way23_wrd_byte0_a => [:way23, :wrd_byte0_a]
  port [:way23, :w1_byte7_h] => :way23_w1_byte7_h
  port [:way23, :w1_byte6_h] => :way23_w1_byte6_h
  port [:way23, :w1_byte5_h] => :way23_w1_byte5_h
  port [:way23, :w1_byte4_h] => :way23_w1_byte4_h
  port [:way23, :w1_byte3_h] => :way23_w1_byte3_h
  port [:way23, :w1_byte2_h] => :way23_w1_byte2_h
  port [:way23, :w1_byte1_h] => :way23_w1_byte1_h
  port [:way23, :w1_byte0_h] => :way23_w1_byte0_h
  port [:way23, :w1_byte7_l] => :way23_w1_byte7_l
  port [:way23, :w1_byte6_l] => :way23_w1_byte6_l
  port [:way23, :w1_byte5_l] => :way23_w1_byte5_l
  port [:way23, :w1_byte4_l] => :way23_w1_byte4_l
  port [:way23, :w1_byte3_l] => :way23_w1_byte3_l
  port [:way23, :w1_byte2_l] => :way23_w1_byte2_l
  port [:way23, :w1_byte1_l] => :way23_w1_byte1_l
  port [:way23, :w1_byte0_l] => :way23_w1_byte0_l
  port [:way23, :w0_byte7_h] => :way23_w0_byte7_h
  port [:way23, :w0_byte6_h] => :way23_w0_byte6_h
  port [:way23, :w0_byte5_h] => :way23_w0_byte5_h
  port [:way23, :w0_byte4_h] => :way23_w0_byte4_h
  port [:way23, :w0_byte3_h] => :way23_w0_byte3_h
  port [:way23, :w0_byte2_h] => :way23_w0_byte2_h
  port [:way23, :w0_byte1_h] => :way23_w0_byte1_h
  port [:way23, :w0_byte0_h] => :way23_w0_byte0_h
  port [:way23, :w0_byte7_l] => :way23_w0_byte7_l
  port [:way23, :w0_byte6_l] => :way23_w0_byte6_l
  port [:way23, :w0_byte5_l] => :way23_w0_byte5_l
  port [:way23, :w0_byte4_l] => :way23_w0_byte4_l
  port [:way23, :w0_byte3_l] => :way23_w0_byte3_l
  port [:way23, :w0_byte2_l] => :way23_w0_byte2_l
  port [:way23, :w0_byte1_l] => :way23_w0_byte1_l
  port [:way23, :w0_byte0_l] => :way23_w0_byte0_l

  behavior do
    fuse_red_reset_qual <= (fuse_red_reset & (~wr_inh_b))
    fuse_dca_wen_qual <= (fuse_dca_wen & (~wr_inh_b))
    red_data <= (fuse_dca_repair_value & (~fuse_red_reset_qual).replicate(6))
    red_enable <= (fuse_dca_repair_en & (~fuse_red_reset_qual).replicate(2))
    _dca_fuse_repair_value_1 = (((red_reg_d_tr & red_id_3_3.replicate(6)) | (red_reg_d_tl & red_id_2_2.replicate(6))) | (red_reg_d_br & red_id_1_1.replicate(6)))
    dca_fuse_repair_value <= (_dca_fuse_repair_value_1 | (red_reg_d_bl & red_id_0_0.replicate(6)))
    _dca_fuse_repair_en_2 = (((red_reg_en_tr & red_id_3_3.replicate(2)) | (red_reg_en_tl & red_id_2_2.replicate(2))) | (red_reg_en_br & red_id_1_1.replicate(2)))
    dca_fuse_repair_en <= (_dca_fuse_repair_en_2 | (red_reg_en_bl & red_id_0_0.replicate(2)))
    red_reg_d_bl <= mux((~red_reg_clk__0_0), red_data, red_reg_d_bl)
    red_reg_en_bl <= mux((~red_reg_clk__0_0), red_enable, red_reg_en_bl)
    red_reg_d_br <= mux((~red_reg_clk__1_1), red_data, red_reg_d_br)
    red_reg_en_br <= mux((~red_reg_clk__1_1), red_enable, red_reg_en_br)
    red_reg_d_tl <= mux((~red_reg_clk__2_2), red_data, red_reg_d_tl)
    red_reg_en_tl <= mux((~red_reg_clk__2_2), red_enable, red_reg_en_tl)
    red_reg_d_tr <= mux((~red_reg_clk__3_3), red_data, red_reg_d_tr)
    red_reg_en_tr <= mux((~red_reg_clk__3_3), red_enable, red_reg_en_tr)
    way01_wr_waysel_b <= wr_waysel_b[1..0]
    way01_wrd_byte15_a <= cat(dcache_wparity_m[15], dcache_wdata_m[127..120])
    way01_wrd_byte14_a <= cat(dcache_wparity_m[14], dcache_wdata_m[119..112])
    way01_wrd_byte13_a <= cat(dcache_wparity_m[13], dcache_wdata_m[111..104])
    way01_wrd_byte12_a <= cat(dcache_wparity_m[12], dcache_wdata_m[103..96])
    way01_wrd_byte11_a <= cat(dcache_wparity_m[11], dcache_wdata_m[95..88])
    way01_wrd_byte10_a <= cat(dcache_wparity_m[10], dcache_wdata_m[87..80])
    way01_wrd_byte9_a <= cat(dcache_wparity_m[9], dcache_wdata_m[79..72])
    way01_wrd_byte8_a <= cat(dcache_wparity_m[8], dcache_wdata_m[71..64])
    way01_wrd_byte7_a <= cat(dcache_wparity_m[7], dcache_wdata_m[63..56])
    way01_wrd_byte6_a <= cat(dcache_wparity_m[6], dcache_wdata_m[55..48])
    way01_wrd_byte5_a <= cat(dcache_wparity_m[5], dcache_wdata_m[47..40])
    way01_wrd_byte4_a <= cat(dcache_wparity_m[4], dcache_wdata_m[39..32])
    way01_wrd_byte3_a <= cat(dcache_wparity_m[3], dcache_wdata_m[31..24])
    way01_wrd_byte2_a <= cat(dcache_wparity_m[2], dcache_wdata_m[23..16])
    way01_wrd_byte1_a <= cat(dcache_wparity_m[1], dcache_wdata_m[15..8])
    way01_wrd_byte0_a <= cat(dcache_wparity_m[0], dcache_wdata_m[7..0])
    w1_byte7_l_unused <= way01_w1_byte7_l
    w1_byte6_l_unused <= way01_w1_byte6_l
    w1_byte5_l_unused <= way01_w1_byte5_l
    w1_byte4_l_unused <= way01_w1_byte4_l
    w1_byte3_l_unused <= way01_w1_byte3_l
    w1_byte2_l_unused <= way01_w1_byte2_l
    w1_byte1_l_unused <= way01_w1_byte1_l
    w1_byte0_l_unused <= way01_w1_byte0_l
    w0_byte7_l_unused <= way01_w0_byte7_l
    w0_byte6_l_unused <= way01_w0_byte6_l
    w0_byte5_l_unused <= way01_w0_byte5_l
    w0_byte4_l_unused <= way01_w0_byte4_l
    w0_byte3_l_unused <= way01_w0_byte3_l
    w0_byte2_l_unused <= way01_w0_byte2_l
    w0_byte1_l_unused <= way01_w0_byte1_l
    w0_byte0_l_unused <= way01_w0_byte0_l
    way23_wr_waysel_b <= wr_waysel_b[3..2]
    way23_wrd_byte15_a <= cat(dcache_wparity_m[15], dcache_wdata_m[127..120])
    way23_wrd_byte14_a <= cat(dcache_wparity_m[14], dcache_wdata_m[119..112])
    way23_wrd_byte13_a <= cat(dcache_wparity_m[13], dcache_wdata_m[111..104])
    way23_wrd_byte12_a <= cat(dcache_wparity_m[12], dcache_wdata_m[103..96])
    way23_wrd_byte11_a <= cat(dcache_wparity_m[11], dcache_wdata_m[95..88])
    way23_wrd_byte10_a <= cat(dcache_wparity_m[10], dcache_wdata_m[87..80])
    way23_wrd_byte9_a <= cat(dcache_wparity_m[9], dcache_wdata_m[79..72])
    way23_wrd_byte8_a <= cat(dcache_wparity_m[8], dcache_wdata_m[71..64])
    way23_wrd_byte7_a <= cat(dcache_wparity_m[7], dcache_wdata_m[63..56])
    way23_wrd_byte6_a <= cat(dcache_wparity_m[6], dcache_wdata_m[55..48])
    way23_wrd_byte5_a <= cat(dcache_wparity_m[5], dcache_wdata_m[47..40])
    way23_wrd_byte4_a <= cat(dcache_wparity_m[4], dcache_wdata_m[39..32])
    way23_wrd_byte3_a <= cat(dcache_wparity_m[3], dcache_wdata_m[31..24])
    way23_wrd_byte2_a <= cat(dcache_wparity_m[2], dcache_wdata_m[23..16])
    way23_wrd_byte1_a <= cat(dcache_wparity_m[1], dcache_wdata_m[15..8])
    way23_wrd_byte0_a <= cat(dcache_wparity_m[0], dcache_wdata_m[7..0])
    w3_byte7_l_unused <= way23_w1_byte7_l
    w3_byte6_l_unused <= way23_w1_byte6_l
    w3_byte5_l_unused <= way23_w1_byte5_l
    w3_byte4_l_unused <= way23_w1_byte4_l
    w3_byte3_l_unused <= way23_w1_byte3_l
    w3_byte2_l_unused <= way23_w1_byte2_l
    w3_byte1_l_unused <= way23_w1_byte1_l
    w3_byte0_l_unused <= way23_w1_byte0_l
    w2_byte7_l_unused <= way23_w0_byte7_l
    w2_byte6_l_unused <= way23_w0_byte6_l
    w2_byte5_l_unused <= way23_w0_byte5_l
    w2_byte4_l_unused <= way23_w0_byte4_l
    w2_byte3_l_unused <= way23_w0_byte3_l
    w2_byte2_l_unused <= way23_w0_byte2_l
    w2_byte1_l_unused <= way23_w0_byte1_l
    w2_byte0_l_unused <= way23_w0_byte0_l
    red_id_0_0 <= ((~fuse_dca_rid[1]) & (~fuse_dca_rid[0]))
    red_id_1_1 <= ((~fuse_dca_rid[1]) & fuse_dca_rid[0])
    red_id_2_2 <= (fuse_dca_rid[1] & (~fuse_dca_rid[0]))
    red_id_3_3 <= (fuse_dca_rid[1] & fuse_dca_rid[0])
    red_id <= cat(red_id_3_3, red_id_2_2, red_id_1_1, red_id_0_0)
    red_reg_clk__0_0 <= (~((~l1clk_red) & ((red_id_0_0 & fuse_dca_wen_qual) | fuse_red_reset_qual)))
    red_reg_clk__1_1 <= (~((~l1clk_red) & ((red_id_1_1 & fuse_dca_wen_qual) | fuse_red_reset_qual)))
    red_reg_clk__2_2 <= (~((~l1clk_red) & ((red_id_2_2 & fuse_dca_wen_qual) | fuse_red_reset_qual)))
    red_reg_clk__3_3 <= (~((~l1clk_red) & ((red_id_3_3 & fuse_dca_wen_qual) | fuse_red_reset_qual)))
    red_reg_clk_ <= cat(red_reg_clk__3_3, red_reg_clk__2_2, red_reg_clk__1_1, red_reg_clk__0_0)
    dcache_rdata_w1_m_7_0 <= way01_w1_byte0_h[7..0]
    dcache_rdata_w1_m_15_8 <= way01_w1_byte1_h[7..0]
    dcache_rdata_w1_m_23_16 <= way01_w1_byte2_h[7..0]
    dcache_rdata_w1_m_31_24 <= way01_w1_byte3_h[7..0]
    dcache_rdata_w1_m_39_32 <= way01_w1_byte4_h[7..0]
    dcache_rdata_w1_m_47_40 <= way01_w1_byte5_h[7..0]
    dcache_rdata_w1_m_55_48 <= way01_w1_byte6_h[7..0]
    dcache_rdata_w1_m_63_56 <= way01_w1_byte7_h[7..0]
    dcache_rdata_w1_m <= cat(
      dcache_rdata_w1_m_63_56, dcache_rdata_w1_m_55_48, dcache_rdata_w1_m_47_40,
      dcache_rdata_w1_m_39_32, dcache_rdata_w1_m_31_24, dcache_rdata_w1_m_23_16,
      dcache_rdata_w1_m_15_8, dcache_rdata_w1_m_7_0
    )
    rparity_w1_m_0_0 <= way01_w1_byte0_h[8]
    rparity_w1_m_1_1 <= way01_w1_byte1_h[8]
    rparity_w1_m_2_2 <= way01_w1_byte2_h[8]
    rparity_w1_m_3_3 <= way01_w1_byte3_h[8]
    rparity_w1_m_4_4 <= way01_w1_byte4_h[8]
    rparity_w1_m_5_5 <= way01_w1_byte5_h[8]
    rparity_w1_m_6_6 <= way01_w1_byte6_h[8]
    rparity_w1_m_7_7 <= way01_w1_byte7_h[8]
    rparity_w1_m <= cat(
      rparity_w1_m_7_7, rparity_w1_m_6_6, rparity_w1_m_5_5, rparity_w1_m_4_4, rparity_w1_m_3_3,
      rparity_w1_m_2_2, rparity_w1_m_1_1, rparity_w1_m_0_0
    )
    dcache_rdata_w0_m_7_0 <= way01_w0_byte0_h[7..0]
    dcache_rdata_w0_m_15_8 <= way01_w0_byte1_h[7..0]
    dcache_rdata_w0_m_23_16 <= way01_w0_byte2_h[7..0]
    dcache_rdata_w0_m_31_24 <= way01_w0_byte3_h[7..0]
    dcache_rdata_w0_m_39_32 <= way01_w0_byte4_h[7..0]
    dcache_rdata_w0_m_47_40 <= way01_w0_byte5_h[7..0]
    dcache_rdata_w0_m_55_48 <= way01_w0_byte6_h[7..0]
    dcache_rdata_w0_m_63_56 <= way01_w0_byte7_h[7..0]
    dcache_rdata_w0_m <= cat(
      dcache_rdata_w0_m_63_56, dcache_rdata_w0_m_55_48, dcache_rdata_w0_m_47_40,
      dcache_rdata_w0_m_39_32, dcache_rdata_w0_m_31_24, dcache_rdata_w0_m_23_16,
      dcache_rdata_w0_m_15_8, dcache_rdata_w0_m_7_0
    )
    rparity_w0_m_0_0 <= way01_w0_byte0_h[8]
    rparity_w0_m_1_1 <= way01_w0_byte1_h[8]
    rparity_w0_m_2_2 <= way01_w0_byte2_h[8]
    rparity_w0_m_3_3 <= way01_w0_byte3_h[8]
    rparity_w0_m_4_4 <= way01_w0_byte4_h[8]
    rparity_w0_m_5_5 <= way01_w0_byte5_h[8]
    rparity_w0_m_6_6 <= way01_w0_byte6_h[8]
    rparity_w0_m_7_7 <= way01_w0_byte7_h[8]
    rparity_w0_m <= cat(
      rparity_w0_m_7_7, rparity_w0_m_6_6, rparity_w0_m_5_5, rparity_w0_m_4_4, rparity_w0_m_3_3,
      rparity_w0_m_2_2, rparity_w0_m_1_1, rparity_w0_m_0_0
    )
    dcache_rdata_w3_m_7_0 <= way23_w1_byte0_h[7..0]
    dcache_rdata_w3_m_15_8 <= way23_w1_byte1_h[7..0]
    dcache_rdata_w3_m_23_16 <= way23_w1_byte2_h[7..0]
    dcache_rdata_w3_m_31_24 <= way23_w1_byte3_h[7..0]
    dcache_rdata_w3_m_39_32 <= way23_w1_byte4_h[7..0]
    dcache_rdata_w3_m_47_40 <= way23_w1_byte5_h[7..0]
    dcache_rdata_w3_m_55_48 <= way23_w1_byte6_h[7..0]
    dcache_rdata_w3_m_63_56 <= way23_w1_byte7_h[7..0]
    dcache_rdata_w3_m <= cat(
      dcache_rdata_w3_m_63_56, dcache_rdata_w3_m_55_48, dcache_rdata_w3_m_47_40,
      dcache_rdata_w3_m_39_32, dcache_rdata_w3_m_31_24, dcache_rdata_w3_m_23_16,
      dcache_rdata_w3_m_15_8, dcache_rdata_w3_m_7_0
    )
    rparity_w3_m_0_0 <= way23_w1_byte0_h[8]
    rparity_w3_m_1_1 <= way23_w1_byte1_h[8]
    rparity_w3_m_2_2 <= way23_w1_byte2_h[8]
    rparity_w3_m_3_3 <= way23_w1_byte3_h[8]
    rparity_w3_m_4_4 <= way23_w1_byte4_h[8]
    rparity_w3_m_5_5 <= way23_w1_byte5_h[8]
    rparity_w3_m_6_6 <= way23_w1_byte6_h[8]
    rparity_w3_m_7_7 <= way23_w1_byte7_h[8]
    rparity_w3_m <= cat(
      rparity_w3_m_7_7, rparity_w3_m_6_6, rparity_w3_m_5_5, rparity_w3_m_4_4, rparity_w3_m_3_3,
      rparity_w3_m_2_2, rparity_w3_m_1_1, rparity_w3_m_0_0
    )
    dcache_rdata_w2_m_7_0 <= way23_w0_byte0_h[7..0]
    dcache_rdata_w2_m_15_8 <= way23_w0_byte1_h[7..0]
    dcache_rdata_w2_m_23_16 <= way23_w0_byte2_h[7..0]
    dcache_rdata_w2_m_31_24 <= way23_w0_byte3_h[7..0]
    dcache_rdata_w2_m_39_32 <= way23_w0_byte4_h[7..0]
    dcache_rdata_w2_m_47_40 <= way23_w0_byte5_h[7..0]
    dcache_rdata_w2_m_55_48 <= way23_w0_byte6_h[7..0]
    dcache_rdata_w2_m_63_56 <= way23_w0_byte7_h[7..0]
    dcache_rdata_w2_m <= cat(
      dcache_rdata_w2_m_63_56, dcache_rdata_w2_m_55_48, dcache_rdata_w2_m_47_40,
      dcache_rdata_w2_m_39_32, dcache_rdata_w2_m_31_24, dcache_rdata_w2_m_23_16,
      dcache_rdata_w2_m_15_8, dcache_rdata_w2_m_7_0
    )
    rparity_w2_m_0_0 <= way23_w0_byte0_h[8]
    rparity_w2_m_1_1 <= way23_w0_byte1_h[8]
    rparity_w2_m_2_2 <= way23_w0_byte2_h[8]
    rparity_w2_m_3_3 <= way23_w0_byte3_h[8]
    rparity_w2_m_4_4 <= way23_w0_byte4_h[8]
    rparity_w2_m_5_5 <= way23_w0_byte5_h[8]
    rparity_w2_m_6_6 <= way23_w0_byte6_h[8]
    rparity_w2_m_7_7 <= way23_w0_byte7_h[8]
    rparity_w2_m <= cat(
      rparity_w2_m_7_7, rparity_w2_m_6_6, rparity_w2_m_5_5, rparity_w2_m_4_4, rparity_w2_m_3_3,
      rparity_w2_m_2_2, rparity_w2_m_1_1, rparity_w2_m_0_0
    )
  end
end

# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_cid_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_cid_dp.v:35 (fixed configuration)
class LsuCidDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_cid_dp"
  end

  input :cpq_rdata, width: 146
  input :cpx_spc_data_cx, width: 146
  input :cic_byp_sel
  input :cic_d1_sel
  input :cic_cpq_sel
  input :cic_fifo_sel
  input :cic_fifo_clken
  output :cid_fill_data_e, width: 128
  output :cid_l2miss
  output :cid_pkt_type, width: 5
  output :cid_tid, width: 3
  output :cid_tid_unbuf, width: 3
  output :cid_cpuid, width: 3
  output :cid_st_data_sel
  output :cid_xinval
  output :cid_pref
  output :cid_err, width: 2
  output :cid_xway, width: 2
  output :cid_st_addr, width: 8
  output :cid_st_vector, width: 16
  output :cid_st_bmask, width: 8
  output :cid_st_way, width: 2
  output :cid_inv_vec, width: 18
  output :cid_inv_index, width: 5
  output :cid_ncache
  output :cid_atomic
  output :cid_atomic_unbuf
  output :cid_rmo_ack
  output :cid_set_inval
  output :cid_set_icinval
  output :cid_cpq_wdata, width: 146
  output :cid_dcsoc_err_e
  output :cid_d1_rtntyp, width: 5
  output :cid_d1_tid, width: 3
  output :cid_d1_cpuid, width: 3
  output :cid_d1_wv
  output :cid_d1_rmo
  output :cid_d1_pref
  output :cid_d1_inval, width: 2
  output :cid_cpq_cmp_1
  output :cid_cpq_cmp_2
  output :cid_cpq_cmp_3
  output :lsu_cpx_data, width: 128
  output :lsu_cpx_cpkt, width: 18
  output :lsu_cpx_valid
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :const_cpuid, width: 3
  input :mbi_run
  input :mbi_wdata, width: 8
  input :bist_wdata_1, width: 8
  input :bist_cmpsel_2

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :in_data, width: 146
  wire :dff_d1_0_scanin
  wire :dff_d1_0_scanout
  wire :data_d1, width: 146
  wire :dff_d1_1_scanin
  wire :dff_d1_1_scanout
  wire :dff_d1_2_scanin
  wire :dff_d1_2_scanout
  wire :dff_d1_3_scanin
  wire :dff_d1_3_scanout
  wire :cpq_read_data, width: 146
  wire :dff_fifo_0_scanin
  wire :dff_fifo_0_scanout
  wire :fifo_data, width: 146
  wire :dff_fifo_1_scanin
  wire :dff_fifo_1_scanout
  wire :dff_fifo_2_scanin
  wire :dff_fifo_2_scanout
  wire :dff_fifo_3_scanin
  wire :dff_fifo_3_scanout
  wire :cpq_mx_data, width: 146
  wire :dff_out_0_scanin
  wire :dff_out_0_scanout
  wire :cpq_data_out, width: 146
  wire :dff_out_1_scanin
  wire :dff_out_1_scanout
  wire :dff_out_2_scanin
  wire :dff_out_2_scanout
  wire :dff_out_3_scanin
  wire :dff_out_3_scanout
  wire :buf_unused, width: 4
  wire :cid_pkt_data_e, width: 16
  wire :cid_pkt_unused
  wire :cid_unused
  wire :inv_vec, width: 18
  wire :dff_cmp_data_scanin
  wire :dff_cmp_data_scanout
  wire :bist_cmp_data, width: 8
  wire :fifo_cmp_data, width: 73
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :dff_d1_0_din, width: 64
  wire :dff_d1_0_en
  wire :dff_d1_0_dout, width: 64
  wire :dff_d1_1_din, width: 64
  wire :dff_d1_1_en
  wire :dff_d1_1_dout, width: 64
  wire :dff_d1_2_din, width: 9
  wire :dff_d1_2_en
  wire :dff_d1_2_dout, width: 9
  wire :dff_d1_3_din, width: 9
  wire :dff_d1_3_en
  wire :dff_d1_3_dout, width: 9
  wire :d1_data_buf_0_din, width: 64
  wire :d1_data_buf_0_dout, width: 64
  wire :d1_data_buf_1_din, width: 64
  wire :d1_data_buf_1_dout, width: 64
  wire :d1_data_buf_2_din, width: 9
  wire :d1_data_buf_2_dout, width: 9
  wire :d1_data_buf_3_din, width: 9
  wire :d1_data_buf_3_dout, width: 9
  wire :cpq_data_buf_0_din, width: 64
  wire :cpq_data_buf_0_dout, width: 64
  wire :cpq_data_buf_1_din, width: 64
  wire :cpq_data_buf_1_dout, width: 64
  wire :cpq_data_buf_2_din, width: 9
  wire :cpq_data_buf_2_dout, width: 9
  wire :cpq_data_buf_3_din, width: 9
  wire :cpq_data_buf_3_dout, width: 9
  wire :dff_fifo_0_din, width: 64
  wire :dff_fifo_0_dout, width: 64
  wire :dff_fifo_1_din, width: 64
  wire :dff_fifo_1_dout, width: 64
  wire :dff_fifo_2_din, width: 9
  wire :dff_fifo_2_dout, width: 9
  wire :dff_fifo_3_din, width: 9
  wire :dff_fifo_3_dout, width: 9
  wire :cpq_mx_0_din0, width: 64
  wire :cpq_mx_0_din1, width: 64
  wire :cpq_mx_0_din2, width: 64
  wire :cpq_mx_0_din3, width: 64
  wire :cpq_mx_0_dout, width: 64
  wire :cpq_mx_1_din0, width: 64
  wire :cpq_mx_1_din1, width: 64
  wire :cpq_mx_1_din2, width: 64
  wire :cpq_mx_1_din3, width: 64
  wire :cpq_mx_1_dout, width: 64
  wire :cpq_mx_2_din0, width: 9
  wire :cpq_mx_2_din1, width: 9
  wire :cpq_mx_2_din2, width: 9
  wire :cpq_mx_2_din3, width: 9
  wire :cpq_mx_2_dout, width: 9
  wire :cpq_mx_3_din0, width: 9
  wire :cpq_mx_3_din1, width: 9
  wire :cpq_mx_3_din2, width: 9
  wire :cpq_mx_3_din3, width: 9
  wire :cpq_mx_3_dout, width: 9
  wire :dff_out_0_din, width: 64
  wire :dff_out_0_en
  wire :dff_out_0_dout, width: 64
  wire :dff_out_1_din, width: 64
  wire :dff_out_1_en
  wire :dff_out_1_dout, width: 64
  wire :dff_out_2_din, width: 9
  wire :dff_out_2_en
  wire :dff_out_2_dout, width: 9
  wire :dff_out_3_din, width: 10
  wire :dff_out_3_en
  wire :dff_out_3_dout, width: 10
  wire :fill_data_buf_0_din, width: 64
  wire :fill_data_buf_0_dout, width: 64
  wire :fill_data_buf_1_din, width: 64
  wire :fill_data_buf_1_dout, width: 64
  wire :fill_data_buf_2_din, width: 9
  wire :fill_data_buf_2_dout, width: 9
  wire :fill_data_buf_3_din, width: 9
  wire :fill_data_buf_3_dout, width: 9
  wire :misc_data_buf_din, width: 3
  wire :misc_data_buf_dout, width: 3
  wire :inv_vec_mx_din0, width: 18
  wire :inv_vec_mx_din1, width: 18
  wire :inv_vec_mx_din2, width: 18
  wire :inv_vec_mx_din3, width: 18
  wire :inv_vec_mx_din4, width: 18
  wire :inv_vec_mx_din5, width: 18
  wire :inv_vec_mx_din6, width: 18
  wire :inv_vec_mx_din7, width: 18
  wire :inv_vec_mx_dout, width: 18
  wire :inv_vec_buf_dout, width: 18
  wire :dff_cmp_data_dout, width: 8
  wire :bist_wdata_mx_0_din0, width: 64
  wire :bist_wdata_mx_0_din1, width: 64
  wire :bist_wdata_mx_0_dout, width: 64
  wire :bist_wdata_mx_1_din0, width: 64
  wire :bist_wdata_mx_1_din1, width: 64
  wire :bist_wdata_mx_1_dout, width: 64
  wire :bist_wdata_mx_2_din0, width: 9
  wire :bist_wdata_mx_2_din1, width: 9
  wire :bist_wdata_mx_2_dout, width: 9
  wire :bist_wdata_mx_3_din0, width: 9
  wire :bist_wdata_mx_3_din1, width: 9
  wire :bist_wdata_mx_3_dout, width: 9
  wire :cpq_bist_mx_0_din0, width: 64
  wire :cpq_bist_mx_0_din1, width: 64
  wire :cpq_bist_mx_0_dout, width: 64
  wire :cpq_bist_mx_2_din0, width: 9
  wire :cpq_bist_mx_2_din1, width: 9
  wire :cpq_bist_mx_2_dout, width: 9
  wire :bist_cmp1_din0, width: 64
  wire :bist_cmp1_din1, width: 64
  wire :bist_cmp2_din0, width: 16
  wire :bist_cmp2_din1, width: 16
  wire :lsu_cpx_cpkt_0_0
  wire :lsu_cpx_cpkt_1_1
  wire :lsu_cpx_cpkt_2_2
  wire :lsu_cpx_cpkt_3_3
  wire :lsu_cpx_cpkt_4_4
  wire :lsu_cpx_cpkt_5_5
  wire :lsu_cpx_cpkt_6_6
  wire :lsu_cpx_cpkt_7_7
  wire :lsu_cpx_cpkt_8_8
  wire :lsu_cpx_cpkt_9_9
  wire :lsu_cpx_cpkt_10_10
  wire :lsu_cpx_cpkt_11_11
  wire :lsu_cpx_cpkt_12_12
  wire :lsu_cpx_cpkt_14_14
  wire :lsu_cpx_cpkt_15_15
  wire :lsu_cpx_cpkt_16_16
  wire :lsu_cpx_cpkt_17_17
  wire :cid_st_addr_0_0
  wire :cid_st_addr_2_1, width: 2
  wire :cid_st_addr_7_3, width: 5
  wire :data_d1_128_128
  wire :data_d1_129_129
  wire :data_d1_130_130
  wire :data_d1_131_131
  wire :data_d1_132_132
  wire :data_d1_133_133
  wire :data_d1_134_134
  wire :data_d1_135_135
  wire :data_d1_136_136
  wire :data_d1_137_137
  wire :data_d1_138_138
  wire :data_d1_139_139
  wire :data_d1_140_140
  wire :data_d1_141_141
  wire :data_d1_142_142
  wire :data_d1_143_143
  wire :data_d1_144_144
  wire :data_d1_145_145
  wire :cpq_read_data_128_128
  wire :cpq_read_data_129_129
  wire :cpq_read_data_130_130
  wire :cpq_read_data_131_131
  wire :cpq_read_data_132_132
  wire :cpq_read_data_133_133
  wire :cpq_read_data_134_134
  wire :cpq_read_data_135_135
  wire :cpq_read_data_136_136
  wire :cpq_read_data_137_137
  wire :cpq_read_data_138_138
  wire :cpq_read_data_139_139
  wire :cpq_read_data_140_140
  wire :cpq_read_data_141_141
  wire :cpq_read_data_142_142
  wire :cpq_read_data_143_143
  wire :cpq_read_data_144_144
  wire :cpq_read_data_145_145
  wire :fifo_data_128_128
  wire :fifo_data_129_129
  wire :fifo_data_130_130
  wire :fifo_data_131_131
  wire :fifo_data_132_132
  wire :fifo_data_133_133
  wire :fifo_data_134_134
  wire :fifo_data_135_135
  wire :fifo_data_136_136
  wire :fifo_data_137_137
  wire :fifo_data_138_138
  wire :fifo_data_139_139
  wire :fifo_data_140_140
  wire :fifo_data_141_141
  wire :fifo_data_142_142
  wire :fifo_data_143_143
  wire :fifo_data_144_144
  wire :fifo_data_145_145
  wire :cpq_mx_data_128_128
  wire :cpq_mx_data_129_129
  wire :cpq_mx_data_130_130
  wire :cpq_mx_data_131_131
  wire :cpq_mx_data_132_132
  wire :cpq_mx_data_133_133
  wire :cpq_mx_data_134_134
  wire :cpq_mx_data_135_135
  wire :cpq_mx_data_136_136
  wire :cpq_mx_data_137_137
  wire :cpq_mx_data_138_138
  wire :cpq_mx_data_139_139
  wire :cpq_mx_data_140_140
  wire :cpq_mx_data_141_141
  wire :cpq_mx_data_142_142
  wire :cpq_mx_data_143_143
  wire :cpq_mx_data_144_144
  wire :cpq_mx_data_145_145
  wire :cpq_data_out_128_128
  wire :cpq_data_out_129_129
  wire :cpq_data_out_130_130
  wire :cpq_data_out_131_131
  wire :cpq_data_out_132_132
  wire :cpq_data_out_133_133
  wire :cpq_data_out_134_134
  wire :cpq_data_out_135_135
  wire :cpq_data_out_136_136
  wire :cpq_data_out_137_137
  wire :cpq_data_out_138_138
  wire :cpq_data_out_139_139
  wire :cpq_data_out_140_140
  wire :cpq_data_out_141_141
  wire :cpq_data_out_142_142
  wire :cpq_data_out_143_143
  wire :cpq_data_out_144_144
  wire :cpq_data_out_145_145
  wire :cid_pkt_data_e_0_0
  wire :cid_pkt_data_e_1_1
  wire :cid_pkt_data_e_2_2
  wire :cid_pkt_data_e_3_3
  wire :cid_pkt_data_e_4_4
  wire :cid_pkt_data_e_5_5
  wire :cid_pkt_data_e_6_6
  wire :cid_pkt_data_e_7_7
  wire :cid_pkt_data_e_8_8
  wire :cid_pkt_data_e_9_9
  wire :cid_pkt_data_e_10_10
  wire :cid_pkt_data_e_11_11
  wire :cid_pkt_data_e_14_14
  wire :cid_pkt_data_e_15_15
  wire :buf_unused_0_0
  wire :buf_unused_1_1
  wire :buf_unused_2_2
  wire :buf_unused_3_3
  wire :cid_cpq_wdata_128_128
  wire :cid_cpq_wdata_129_129
  wire :cid_cpq_wdata_130_130
  wire :cid_cpq_wdata_131_131
  wire :cid_cpq_wdata_132_132
  wire :cid_cpq_wdata_133_133
  wire :cid_cpq_wdata_134_134
  wire :cid_cpq_wdata_135_135
  wire :cid_cpq_wdata_136_136
  wire :cid_cpq_wdata_137_137
  wire :cid_cpq_wdata_138_138
  wire :cid_cpq_wdata_139_139
  wire :cid_cpq_wdata_140_140
  wire :cid_cpq_wdata_141_141
  wire :cid_cpq_wdata_142_142
  wire :cid_cpq_wdata_143_143
  wire :cid_cpq_wdata_144_144
  wire :cid_cpq_wdata_145_145

  instance :test_rep0, LsuCidDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :dff_d1_0, LsuCidDpMsffMacroStack64cWidth64
  port :dff_d1_0_din => [:dff_d1_0, :din]
  port :l2clk => [:dff_d1_0, :clk]
  port :dff_d1_0_en => [:dff_d1_0, :en]
  port :tcu_se_scancollar_out => [:dff_d1_0, :se]
  port :dff_d1_0_scanin => [:dff_d1_0, :scan_in]
  port :siclk => [:dff_d1_0, :siclk]
  port :soclk => [:dff_d1_0, :soclk]
  port :pce_ov => [:dff_d1_0, :pce_ov]
  port :stop => [:dff_d1_0, :stop]
  port [:dff_d1_0, :dout] => :dff_d1_0_dout
  port [:dff_d1_0, :scan_out] => :dff_d1_0_scanout

  instance :dff_d1_1, LsuCidDpMsffMacroStack64cWidth64
  port :dff_d1_1_din => [:dff_d1_1, :din]
  port :l2clk => [:dff_d1_1, :clk]
  port :dff_d1_1_en => [:dff_d1_1, :en]
  port :tcu_se_scancollar_out => [:dff_d1_1, :se]
  port :dff_d1_1_scanin => [:dff_d1_1, :scan_in]
  port :siclk => [:dff_d1_1, :siclk]
  port :soclk => [:dff_d1_1, :soclk]
  port :pce_ov => [:dff_d1_1, :pce_ov]
  port :stop => [:dff_d1_1, :stop]
  port [:dff_d1_1, :dout] => :dff_d1_1_dout
  port [:dff_d1_1, :scan_out] => :dff_d1_1_scanout

  instance :dff_d1_2, LsuCidDpMsffMacroStack10lWidth9
  port :dff_d1_2_din => [:dff_d1_2, :din]
  port :l2clk => [:dff_d1_2, :clk]
  port :dff_d1_2_en => [:dff_d1_2, :en]
  port :tcu_se_scancollar_out => [:dff_d1_2, :se]
  port :dff_d1_2_scanin => [:dff_d1_2, :scan_in]
  port :siclk => [:dff_d1_2, :siclk]
  port :soclk => [:dff_d1_2, :soclk]
  port :pce_ov => [:dff_d1_2, :pce_ov]
  port :stop => [:dff_d1_2, :stop]
  port [:dff_d1_2, :dout] => :dff_d1_2_dout
  port [:dff_d1_2, :scan_out] => :dff_d1_2_scanout

  instance :dff_d1_3, LsuCidDpMsffMacroStack10lWidth9
  port :dff_d1_3_din => [:dff_d1_3, :din]
  port :l2clk => [:dff_d1_3, :clk]
  port :dff_d1_3_en => [:dff_d1_3, :en]
  port :tcu_se_scancollar_out => [:dff_d1_3, :se]
  port :dff_d1_3_scanin => [:dff_d1_3, :scan_in]
  port :siclk => [:dff_d1_3, :siclk]
  port :soclk => [:dff_d1_3, :soclk]
  port :pce_ov => [:dff_d1_3, :pce_ov]
  port :stop => [:dff_d1_3, :stop]
  port [:dff_d1_3, :dout] => :dff_d1_3_dout
  port [:dff_d1_3, :scan_out] => :dff_d1_3_scanout

  instance :d1_data_buf_0, LsuCidDpBuffMacroStack64cWidth64
  port :d1_data_buf_0_din => [:d1_data_buf_0, :din]
  port [:d1_data_buf_0, :dout] => :d1_data_buf_0_dout

  instance :d1_data_buf_1, LsuCidDpBuffMacroStack64cWidth64
  port :d1_data_buf_1_din => [:d1_data_buf_1, :din]
  port [:d1_data_buf_1, :dout] => :d1_data_buf_1_dout

  instance :d1_data_buf_2, LsuCidDpBuffMacroStack10lWidth9
  port :d1_data_buf_2_din => [:d1_data_buf_2, :din]
  port [:d1_data_buf_2, :dout] => :d1_data_buf_2_dout

  instance :d1_data_buf_3, LsuCidDpBuffMacroStack10lWidth9
  port :d1_data_buf_3_din => [:d1_data_buf_3, :din]
  port [:d1_data_buf_3, :dout] => :d1_data_buf_3_dout

  instance :cpq_data_buf_0, LsuCidDpBuffMacroDbuff4xMinbuff1Stack64cWidth64
  port :cpq_data_buf_0_din => [:cpq_data_buf_0, :din]
  port [:cpq_data_buf_0, :dout] => :cpq_data_buf_0_dout

  instance :cpq_data_buf_1, LsuCidDpBuffMacroDbuff4xMinbuff1Stack64cWidth64
  port :cpq_data_buf_1_din => [:cpq_data_buf_1, :din]
  port [:cpq_data_buf_1, :dout] => :cpq_data_buf_1_dout

  instance :cpq_data_buf_2, LsuCidDpBuffMacroDbuff4xMinbuff1Stack10lWidth9
  port :cpq_data_buf_2_din => [:cpq_data_buf_2, :din]
  port [:cpq_data_buf_2, :dout] => :cpq_data_buf_2_dout

  instance :cpq_data_buf_3, LsuCidDpBuffMacroDbuff4xMinbuff1Stack10lWidth9
  port :cpq_data_buf_3_din => [:cpq_data_buf_3, :din]
  port [:cpq_data_buf_3, :dout] => :cpq_data_buf_3_dout

  instance :dff_fifo_0, LsuCidDpMsffMacroStack64cWidth64
  port :dff_fifo_0_din => [:dff_fifo_0, :din]
  port :l2clk => [:dff_fifo_0, :clk]
  port :cic_fifo_clken => [:dff_fifo_0, :en]
  port :tcu_se_scancollar_out => [:dff_fifo_0, :se]
  port :dff_fifo_0_scanin => [:dff_fifo_0, :scan_in]
  port :siclk => [:dff_fifo_0, :siclk]
  port :soclk => [:dff_fifo_0, :soclk]
  port :pce_ov => [:dff_fifo_0, :pce_ov]
  port :stop => [:dff_fifo_0, :stop]
  port [:dff_fifo_0, :dout] => :dff_fifo_0_dout
  port [:dff_fifo_0, :scan_out] => :dff_fifo_0_scanout

  instance :dff_fifo_1, LsuCidDpMsffMacroStack64cWidth64
  port :dff_fifo_1_din => [:dff_fifo_1, :din]
  port :l2clk => [:dff_fifo_1, :clk]
  port :cic_fifo_clken => [:dff_fifo_1, :en]
  port :tcu_se_scancollar_out => [:dff_fifo_1, :se]
  port :dff_fifo_1_scanin => [:dff_fifo_1, :scan_in]
  port :siclk => [:dff_fifo_1, :siclk]
  port :soclk => [:dff_fifo_1, :soclk]
  port :pce_ov => [:dff_fifo_1, :pce_ov]
  port :stop => [:dff_fifo_1, :stop]
  port [:dff_fifo_1, :dout] => :dff_fifo_1_dout
  port [:dff_fifo_1, :scan_out] => :dff_fifo_1_scanout

  instance :dff_fifo_2, LsuCidDpMsffMacroStack10lWidth9
  port :dff_fifo_2_din => [:dff_fifo_2, :din]
  port :l2clk => [:dff_fifo_2, :clk]
  port :cic_fifo_clken => [:dff_fifo_2, :en]
  port :tcu_se_scancollar_out => [:dff_fifo_2, :se]
  port :dff_fifo_2_scanin => [:dff_fifo_2, :scan_in]
  port :siclk => [:dff_fifo_2, :siclk]
  port :soclk => [:dff_fifo_2, :soclk]
  port :pce_ov => [:dff_fifo_2, :pce_ov]
  port :stop => [:dff_fifo_2, :stop]
  port [:dff_fifo_2, :dout] => :dff_fifo_2_dout
  port [:dff_fifo_2, :scan_out] => :dff_fifo_2_scanout

  instance :dff_fifo_3, LsuCidDpMsffMacroStack10lWidth9
  port :dff_fifo_3_din => [:dff_fifo_3, :din]
  port :l2clk => [:dff_fifo_3, :clk]
  port :cic_fifo_clken => [:dff_fifo_3, :en]
  port :tcu_se_scancollar_out => [:dff_fifo_3, :se]
  port :dff_fifo_3_scanin => [:dff_fifo_3, :scan_in]
  port :siclk => [:dff_fifo_3, :siclk]
  port :soclk => [:dff_fifo_3, :soclk]
  port :pce_ov => [:dff_fifo_3, :pce_ov]
  port :stop => [:dff_fifo_3, :stop]
  port [:dff_fifo_3, :dout] => :dff_fifo_3_dout
  port [:dff_fifo_3, :scan_out] => :dff_fifo_3_scanout

  instance :cpq_mx_0, LsuCidDpMuxMacroMuxAonpePorts4Stack64cWidth64
  port :cpq_mx_0_din0 => [:cpq_mx_0, :din0]
  port :cic_fifo_sel => [:cpq_mx_0, :sel0]
  port :cpq_mx_0_din1 => [:cpq_mx_0, :din1]
  port :cic_cpq_sel => [:cpq_mx_0, :sel1]
  port :cpq_mx_0_din2 => [:cpq_mx_0, :din2]
  port :cic_d1_sel => [:cpq_mx_0, :sel2]
  port :cpq_mx_0_din3 => [:cpq_mx_0, :din3]
  port :cic_byp_sel => [:cpq_mx_0, :sel3]
  port [:cpq_mx_0, :dout] => :cpq_mx_0_dout

  instance :cpq_mx_1, LsuCidDpMuxMacroMuxAonpePorts4Stack64cWidth64
  port :cpq_mx_1_din0 => [:cpq_mx_1, :din0]
  port :cic_fifo_sel => [:cpq_mx_1, :sel0]
  port :cpq_mx_1_din1 => [:cpq_mx_1, :din1]
  port :cic_cpq_sel => [:cpq_mx_1, :sel1]
  port :cpq_mx_1_din2 => [:cpq_mx_1, :din2]
  port :cic_d1_sel => [:cpq_mx_1, :sel2]
  port :cpq_mx_1_din3 => [:cpq_mx_1, :din3]
  port :cic_byp_sel => [:cpq_mx_1, :sel3]
  port [:cpq_mx_1, :dout] => :cpq_mx_1_dout

  instance :cpq_mx_2, LsuCidDpMuxMacroMuxAonpePorts4Stack10lWidth9
  port :cpq_mx_2_din0 => [:cpq_mx_2, :din0]
  port :cic_fifo_sel => [:cpq_mx_2, :sel0]
  port :cpq_mx_2_din1 => [:cpq_mx_2, :din1]
  port :cic_cpq_sel => [:cpq_mx_2, :sel1]
  port :cpq_mx_2_din2 => [:cpq_mx_2, :din2]
  port :cic_d1_sel => [:cpq_mx_2, :sel2]
  port :cpq_mx_2_din3 => [:cpq_mx_2, :din3]
  port :cic_byp_sel => [:cpq_mx_2, :sel3]
  port [:cpq_mx_2, :dout] => :cpq_mx_2_dout

  instance :cpq_mx_3, LsuCidDpMuxMacroMuxAonpePorts4Stack10lWidth9
  port :cpq_mx_3_din0 => [:cpq_mx_3, :din0]
  port :cic_fifo_sel => [:cpq_mx_3, :sel0]
  port :cpq_mx_3_din1 => [:cpq_mx_3, :din1]
  port :cic_cpq_sel => [:cpq_mx_3, :sel1]
  port :cpq_mx_3_din2 => [:cpq_mx_3, :din2]
  port :cic_d1_sel => [:cpq_mx_3, :sel2]
  port :cpq_mx_3_din3 => [:cpq_mx_3, :din3]
  port :cic_byp_sel => [:cpq_mx_3, :sel3]
  port [:cpq_mx_3, :dout] => :cpq_mx_3_dout

  instance :dff_out_0, LsuCidDpMsffMacroStack64cWidth64
  port :dff_out_0_din => [:dff_out_0, :din]
  port :l2clk => [:dff_out_0, :clk]
  port :dff_out_0_en => [:dff_out_0, :en]
  port :tcu_se_scancollar_out => [:dff_out_0, :se]
  port :dff_out_0_scanin => [:dff_out_0, :scan_in]
  port :siclk => [:dff_out_0, :siclk]
  port :soclk => [:dff_out_0, :soclk]
  port :pce_ov => [:dff_out_0, :pce_ov]
  port :stop => [:dff_out_0, :stop]
  port [:dff_out_0, :dout] => :dff_out_0_dout
  port [:dff_out_0, :scan_out] => :dff_out_0_scanout

  instance :dff_out_1, LsuCidDpMsffMacroStack64cWidth64
  port :dff_out_1_din => [:dff_out_1, :din]
  port :l2clk => [:dff_out_1, :clk]
  port :dff_out_1_en => [:dff_out_1, :en]
  port :tcu_se_scancollar_out => [:dff_out_1, :se]
  port :dff_out_1_scanin => [:dff_out_1, :scan_in]
  port :siclk => [:dff_out_1, :siclk]
  port :soclk => [:dff_out_1, :soclk]
  port :pce_ov => [:dff_out_1, :pce_ov]
  port :stop => [:dff_out_1, :stop]
  port [:dff_out_1, :dout] => :dff_out_1_dout
  port [:dff_out_1, :scan_out] => :dff_out_1_scanout

  instance :dff_out_2, LsuCidDpMsffMacroStack10lWidth9
  port :dff_out_2_din => [:dff_out_2, :din]
  port :l2clk => [:dff_out_2, :clk]
  port :dff_out_2_en => [:dff_out_2, :en]
  port :tcu_se_scancollar_out => [:dff_out_2, :se]
  port :dff_out_2_scanin => [:dff_out_2, :scan_in]
  port :siclk => [:dff_out_2, :siclk]
  port :soclk => [:dff_out_2, :soclk]
  port :pce_ov => [:dff_out_2, :pce_ov]
  port :stop => [:dff_out_2, :stop]
  port [:dff_out_2, :dout] => :dff_out_2_dout
  port [:dff_out_2, :scan_out] => :dff_out_2_scanout

  instance :dff_out_3, LsuCidDpMsffMacroStack10lWidth10
  port :dff_out_3_din => [:dff_out_3, :din]
  port :l2clk => [:dff_out_3, :clk]
  port :dff_out_3_en => [:dff_out_3, :en]
  port :tcu_se_scancollar_out => [:dff_out_3, :se]
  port :dff_out_3_scanin => [:dff_out_3, :scan_in]
  port :siclk => [:dff_out_3, :siclk]
  port :soclk => [:dff_out_3, :soclk]
  port :pce_ov => [:dff_out_3, :pce_ov]
  port :stop => [:dff_out_3, :stop]
  port [:dff_out_3, :dout] => :dff_out_3_dout
  port [:dff_out_3, :scan_out] => :dff_out_3_scanout

  instance :fill_data_buf_0, LsuCidDpBuffMacroDbuff16xRep1Stack64cWidth64
  port :fill_data_buf_0_din => [:fill_data_buf_0, :din]
  port [:fill_data_buf_0, :dout] => :fill_data_buf_0_dout

  instance :fill_data_buf_1, LsuCidDpBuffMacroDbuff16xRep1Stack64cWidth64
  port :fill_data_buf_1_din => [:fill_data_buf_1, :din]
  port [:fill_data_buf_1, :dout] => :fill_data_buf_1_dout

  instance :fill_data_buf_2, LsuCidDpBuffMacroRep1Stack10lWidth9
  port :fill_data_buf_2_din => [:fill_data_buf_2, :din]
  port [:fill_data_buf_2, :dout] => :fill_data_buf_2_dout

  instance :fill_data_buf_3, LsuCidDpBuffMacroRep1Stack10lWidth9
  port :fill_data_buf_3_din => [:fill_data_buf_3, :din]
  port [:fill_data_buf_3, :dout] => :fill_data_buf_3_dout

  instance :misc_data_buf, LsuCidDpBuffMacroWidth3
  port :misc_data_buf_din => [:misc_data_buf, :din]
  port [:misc_data_buf, :dout] => :misc_data_buf_dout

  instance :inv_vec_mx, LsuCidDpMuxMacroMuxAodecPorts8Stack18lWidth18
  port :inv_vec_mx_din0 => [:inv_vec_mx, :din0]
  port :inv_vec_mx_din1 => [:inv_vec_mx, :din1]
  port :inv_vec_mx_din2 => [:inv_vec_mx, :din2]
  port :inv_vec_mx_din3 => [:inv_vec_mx, :din3]
  port :inv_vec_mx_din4 => [:inv_vec_mx, :din4]
  port :inv_vec_mx_din5 => [:inv_vec_mx, :din5]
  port :inv_vec_mx_din6 => [:inv_vec_mx, :din6]
  port :inv_vec_mx_din7 => [:inv_vec_mx, :din7]
  port :const_cpuid => [:inv_vec_mx, :sel]
  port [:inv_vec_mx, :dout] => :inv_vec_mx_dout

  instance :inv_vec_buf, LsuCidDpBuffMacroStack18lWidth18
  port :inv_vec => [:inv_vec_buf, :din]
  port [:inv_vec_buf, :dout] => :inv_vec_buf_dout

  instance :dff_cmp_data, LsuCidDpMsffMacroStack8lWidth8
  port :bist_wdata_1 => [:dff_cmp_data, :din]
  port :l2clk => [:dff_cmp_data, :clk]
  port :mbi_run => [:dff_cmp_data, :en]
  port :se => [:dff_cmp_data, :se]
  port :dff_cmp_data_scanin => [:dff_cmp_data, :scan_in]
  port :siclk => [:dff_cmp_data, :siclk]
  port :soclk => [:dff_cmp_data, :soclk]
  port :pce_ov => [:dff_cmp_data, :pce_ov]
  port :stop => [:dff_cmp_data, :stop]
  port [:dff_cmp_data, :dout] => :dff_cmp_data_dout
  port [:dff_cmp_data, :scan_out] => :dff_cmp_data_scanout

  instance :bist_wdata_mx_0, LsuCidDpMuxMacroMuxAopePorts2Stack64cWidth64
  port :bist_wdata_mx_0_din0 => [:bist_wdata_mx_0, :din0]
  port :bist_wdata_mx_0_din1 => [:bist_wdata_mx_0, :din1]
  port :mbi_run => [:bist_wdata_mx_0, :sel0]
  port [:bist_wdata_mx_0, :dout] => :bist_wdata_mx_0_dout

  instance :bist_wdata_mx_1, LsuCidDpMuxMacroMuxAopePorts2Stack64cWidth64
  port :bist_wdata_mx_1_din0 => [:bist_wdata_mx_1, :din0]
  port :bist_wdata_mx_1_din1 => [:bist_wdata_mx_1, :din1]
  port :mbi_run => [:bist_wdata_mx_1, :sel0]
  port [:bist_wdata_mx_1, :dout] => :bist_wdata_mx_1_dout

  instance :bist_wdata_mx_2, LsuCidDpMuxMacroMuxAopePorts2Stack10lWidth9
  port :bist_wdata_mx_2_din0 => [:bist_wdata_mx_2, :din0]
  port :bist_wdata_mx_2_din1 => [:bist_wdata_mx_2, :din1]
  port :mbi_run => [:bist_wdata_mx_2, :sel0]
  port [:bist_wdata_mx_2, :dout] => :bist_wdata_mx_2_dout

  instance :bist_wdata_mx_3, LsuCidDpMuxMacroMuxAopePorts2Stack10lWidth9
  port :bist_wdata_mx_3_din0 => [:bist_wdata_mx_3, :din0]
  port :bist_wdata_mx_3_din1 => [:bist_wdata_mx_3, :din1]
  port :mbi_run => [:bist_wdata_mx_3, :sel0]
  port [:bist_wdata_mx_3, :dout] => :bist_wdata_mx_3_dout

  instance :cpq_bist_mx_0, LsuCidDpMuxMacroMuxAopePorts2Stack64cWidth64
  port :cpq_bist_mx_0_din0 => [:cpq_bist_mx_0, :din0]
  port :cpq_bist_mx_0_din1 => [:cpq_bist_mx_0, :din1]
  port :bist_cmpsel_2 => [:cpq_bist_mx_0, :sel0]
  port [:cpq_bist_mx_0, :dout] => :cpq_bist_mx_0_dout

  instance :cpq_bist_mx_2, LsuCidDpMuxMacroMuxAopePorts2Stack10lWidth9
  port :cpq_bist_mx_2_din0 => [:cpq_bist_mx_2, :din0]
  port :cpq_bist_mx_2_din1 => [:cpq_bist_mx_2, :din1]
  port :bist_cmpsel_2 => [:cpq_bist_mx_2, :sel0]
  port [:cpq_bist_mx_2, :dout] => :cpq_bist_mx_2_dout

  instance :bist_cmp1, LsuCidDpCmpMacroWidth64
  port :bist_cmp1_din0 => [:bist_cmp1, :din0]
  port :bist_cmp1_din1 => [:bist_cmp1, :din1]
  port [:bist_cmp1, :dout] => :cid_cpq_cmp_1

  instance :bist_cmp2, LsuCidDpCmpMacroWidth16
  port :bist_cmp2_din0 => [:bist_cmp2, :din0]
  port :bist_cmp2_din1 => [:bist_cmp2, :din1]
  port [:bist_cmp2, :dout] => :cid_cpq_cmp_2

  behavior do
    stop <= lit(0, width: 1)
    in_data <= cpx_spc_data_cx
    cid_d1_rtntyp <= cat(data_d1_145_145, data_d1_144_144, data_d1_143_143, data_d1_142_142, data_d1_141_141)
    cid_d1_tid <= cat(data_d1_136_136, data_d1_135_135, data_d1_134_134)
    cid_d1_wv <= data_d1_133_133
    cid_d1_pref <= data_d1_128_128
    cid_d1_rmo <= d1_data_buf_1_dout[61]
    cid_d1_cpuid <= d1_data_buf_1_dout[56..54]
    cid_d1_inval <= d1_data_buf_1_dout[60..59]
    cid_tid_unbuf <= cat(cpq_data_out_136_136, cpq_data_out_135_135, cpq_data_out_134_134)
    cid_pref <= cpq_data_out_128_128
    cid_pkt_type <= cat(
      cpq_data_out_145_145, cpq_data_out_144_144, cpq_data_out_143_143, cpq_data_out_142_142,
      cpq_data_out_141_141
    )
    cid_atomic_unbuf <= cpq_data_out_129_129
    cid_rmo_ack <= fill_data_buf_1_dout[61]
    cid_set_icinval <= fill_data_buf_1_dout[60]
    cid_set_inval <= fill_data_buf_1_dout[59]
    cid_st_bmask <= fill_data_buf_1_dout[39..32]
    cid_st_vector <= cat(
      fill_data_buf_1_dout[29..28], fill_data_buf_1_dout[25..24], fill_data_buf_1_dout[21..20],
      fill_data_buf_1_dout[17..16], fill_data_buf_1_dout[13..12], fill_data_buf_1_dout[9..8],
      fill_data_buf_1_dout[5..4], fill_data_buf_1_dout[1..0]
    )
    cid_inv_index <= cid_st_addr_7_3
    cid_dcsoc_err_e <= cid_pkt_data_e_15_15
    cid_pkt_unused <= cid_pkt_data_e_14_14
    cid_l2miss <= cid_pkt_data_e_11_11
    cid_err <= cat(cid_pkt_data_e_10_10, cid_pkt_data_e_9_9)
    cid_ncache <= cid_pkt_data_e_8_8
    cid_tid <= cat(cid_pkt_data_e_7_7, cid_pkt_data_e_6_6, cid_pkt_data_e_5_5)
    cid_xinval <= cid_pkt_data_e_4_4
    cid_xway <= cat(cid_pkt_data_e_3_3, cid_pkt_data_e_2_2)
    cid_unused <= cid_pkt_data_e_1_1
    cid_atomic <= cid_pkt_data_e_0_0
    cid_st_way <= cid_inv_vec[17..16]
    cid_cpq_cmp_3 <= lit(1, width: 1)
    dff_d1_0_scanin <= scan_in
    dff_d1_1_scanin <= dff_d1_0_scanout
    dff_d1_2_scanin <= dff_d1_1_scanout
    dff_d1_3_scanin <= dff_d1_2_scanout
    dff_fifo_0_scanin <= dff_d1_3_scanout
    dff_fifo_1_scanin <= dff_fifo_0_scanout
    dff_fifo_2_scanin <= dff_fifo_1_scanout
    dff_fifo_3_scanin <= dff_fifo_2_scanout
    dff_out_0_scanin <= dff_fifo_3_scanout
    dff_out_1_scanin <= dff_out_0_scanout
    dff_out_2_scanin <= dff_out_1_scanout
    dff_out_3_scanin <= dff_out_2_scanout
    dff_cmp_data_scanin <= dff_out_3_scanout
    scan_out <= dff_cmp_data_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    dff_d1_0_din <= in_data[63..0]
    dff_d1_0_en <= lit(1, width: 1)
    dff_d1_1_din <= in_data[127..64]
    dff_d1_1_en <= lit(1, width: 1)
    dff_d1_2_din <= cat(
      in_data[128], in_data[130], in_data[132], in_data[134], in_data[136], in_data[138],
      in_data[140], in_data[142], in_data[144]
    )
    dff_d1_2_en <= lit(1, width: 1)
    dff_d1_3_din <= cat(
      in_data[129], in_data[131], in_data[133], in_data[135], in_data[137], in_data[139],
      in_data[141], in_data[143], in_data[145]
    )
    dff_d1_3_en <= lit(1, width: 1)
    d1_data_buf_0_din <= dff_d1_0_dout
    d1_data_buf_1_din <= dff_d1_1_dout
    d1_data_buf_2_din <= cat(
      data_d1_128_128, data_d1_130_130, data_d1_132_132, data_d1_134_134, data_d1_136_136,
      data_d1_138_138, data_d1_140_140, data_d1_142_142, data_d1_144_144
    )
    d1_data_buf_3_din <= cat(
      data_d1_129_129, data_d1_131_131, data_d1_133_133, data_d1_135_135, data_d1_137_137,
      data_d1_139_139, data_d1_141_141, data_d1_143_143, data_d1_145_145
    )
    lsu_cpx_valid <= d1_data_buf_3_dout[0]
    cpq_data_buf_0_din <= cpq_rdata[63..0]
    cpq_data_buf_1_din <= cpq_rdata[127..64]
    cpq_data_buf_2_din <= cat(
      cpq_rdata[128], cpq_rdata[130], cpq_rdata[132], cpq_rdata[134], cpq_rdata[136], cpq_rdata[138],
      cpq_rdata[140], cpq_rdata[142], cpq_rdata[144]
    )
    cpq_data_buf_3_din <= cat(
      cpq_rdata[129], cpq_rdata[131], cpq_rdata[133], cpq_rdata[135], cpq_rdata[137], cpq_rdata[139],
      cpq_rdata[141], cpq_rdata[143], cpq_rdata[145]
    )
    dff_fifo_0_din <= cpq_data_buf_0_dout
    dff_fifo_1_din <= cpq_data_buf_1_dout
    dff_fifo_2_din <= cat(
      cpq_read_data_128_128, cpq_read_data_130_130, cpq_read_data_132_132, cpq_read_data_134_134,
      cpq_read_data_136_136, cpq_read_data_138_138, cpq_read_data_140_140, cpq_read_data_142_142,
      cpq_read_data_144_144
    )
    dff_fifo_3_din <= cat(
      cpq_read_data_129_129, cpq_read_data_131_131, cpq_read_data_133_133, cpq_read_data_135_135,
      cpq_read_data_137_137, cpq_read_data_139_139, cpq_read_data_141_141, cpq_read_data_143_143,
      cpq_read_data_145_145
    )
    cpq_mx_0_din0 <= dff_fifo_0_dout
    cpq_mx_0_din1 <= cpq_data_buf_0_dout
    cpq_mx_0_din2 <= dff_d1_0_dout
    cpq_mx_0_din3 <= in_data[63..0]
    cpq_mx_1_din0 <= dff_fifo_1_dout
    cpq_mx_1_din1 <= cpq_data_buf_1_dout
    cpq_mx_1_din2 <= dff_d1_1_dout
    cpq_mx_1_din3 <= in_data[127..64]
    cpq_mx_2_din0 <= cat(
      fifo_data_128_128, fifo_data_130_130, fifo_data_132_132, fifo_data_134_134, fifo_data_136_136,
      fifo_data_138_138, fifo_data_140_140, fifo_data_142_142, fifo_data_144_144
    )
    cpq_mx_2_din1 <= cat(
      cpq_read_data_128_128, cpq_read_data_130_130, cpq_read_data_132_132, cpq_read_data_134_134,
      cpq_read_data_136_136, cpq_read_data_138_138, cpq_read_data_140_140, cpq_read_data_142_142,
      cpq_read_data_144_144
    )
    cpq_mx_2_din2 <= cat(
      data_d1_128_128, data_d1_130_130, data_d1_132_132, data_d1_134_134, data_d1_136_136,
      data_d1_138_138, data_d1_140_140, data_d1_142_142, data_d1_144_144
    )
    cpq_mx_2_din3 <= cat(
      in_data[128], in_data[130], in_data[132], in_data[134], in_data[136], in_data[138],
      in_data[140], in_data[142], in_data[144]
    )
    cpq_mx_3_din0 <= cat(
      fifo_data_129_129, fifo_data_131_131, fifo_data_133_133, fifo_data_135_135, fifo_data_137_137,
      fifo_data_139_139, fifo_data_141_141, fifo_data_143_143, fifo_data_145_145
    )
    cpq_mx_3_din1 <= cat(
      cpq_read_data_129_129, cpq_read_data_131_131, cpq_read_data_133_133, cpq_read_data_135_135,
      cpq_read_data_137_137, cpq_read_data_139_139, cpq_read_data_141_141, cpq_read_data_143_143,
      cpq_read_data_145_145
    )
    cpq_mx_3_din2 <= cat(
      data_d1_129_129, data_d1_131_131, data_d1_133_133, data_d1_135_135, data_d1_137_137,
      data_d1_139_139, data_d1_141_141, data_d1_143_143, data_d1_145_145
    )
    cpq_mx_3_din3 <= cat(
      in_data[129], in_data[131], in_data[133], in_data[135], in_data[137], in_data[139],
      in_data[141], in_data[143], in_data[145]
    )
    dff_out_0_din <= cpq_mx_0_dout
    dff_out_0_en <= lit(1, width: 1)
    dff_out_1_din <= cpq_mx_1_dout
    dff_out_1_en <= lit(1, width: 1)
    dff_out_2_din <= cat(
      cpq_mx_data_128_128, cpq_mx_data_130_130, cpq_mx_data_132_132, cpq_mx_data_134_134,
      cpq_mx_data_136_136, cpq_mx_data_138_138, cpq_mx_data_140_140, cpq_mx_data_142_142,
      cpq_mx_data_144_144
    )
    dff_out_2_en <= lit(1, width: 1)
    dff_out_3_din <= cat(
      cpq_mx_data_143_143, cpq_mx_data_129_129, cpq_mx_data_131_131, cpq_mx_data_133_133,
      cpq_mx_data_135_135, cpq_mx_data_137_137, cpq_mx_data_139_139, cpq_mx_data_141_141,
      cpq_mx_data_143_143, cpq_mx_data_145_145
    )
    dff_out_3_en <= lit(1, width: 1)
    cid_st_data_sel <= dff_out_3_dout[9]
    fill_data_buf_0_din <= dff_out_0_dout
    fill_data_buf_1_din <= dff_out_1_dout
    fill_data_buf_2_din <= cat(
      lit(0, width: 1), cpq_data_out_130_130, cpq_data_out_132_132, cpq_data_out_134_134,
      cpq_data_out_136_136, cpq_data_out_138_138, cpq_data_out_140_140, lit(0, width: 1),
      cpq_data_out_144_144
    )
    fill_data_buf_3_din <= cat(
      cpq_data_out_129_129, cpq_data_out_131_131, cpq_data_out_133_133, cpq_data_out_135_135,
      cpq_data_out_137_137, cpq_data_out_139_139, lit(0, width: 1), cpq_data_out_143_143,
      lit(0, width: 1)
    )
    misc_data_buf_din <= dff_out_1_dout[56..54]
    cid_cpuid <= misc_data_buf_dout
    inv_vec_mx_din0 <= cat(
      fill_data_buf_1_dout[3..0], fill_data_buf_1_dout[26..24], fill_data_buf_0_dout[59..56],
      fill_data_buf_0_dout[34..32], fill_data_buf_0_dout[3..0]
    )
    inv_vec_mx_din1 <= cat(
      fill_data_buf_1_dout[7..4], fill_data_buf_1_dout[29..27], fill_data_buf_0_dout[63..60],
      fill_data_buf_0_dout[37..35], fill_data_buf_0_dout[7..4]
    )
    inv_vec_mx_din2 <= cat(
      fill_data_buf_1_dout[11..8], fill_data_buf_1_dout[32..30], fill_data_buf_1_dout[3..0],
      fill_data_buf_0_dout[40..38], fill_data_buf_0_dout[11..8]
    )
    inv_vec_mx_din3 <= cat(
      fill_data_buf_1_dout[15..12], fill_data_buf_1_dout[35..33], fill_data_buf_1_dout[7..4],
      fill_data_buf_0_dout[43..41], fill_data_buf_0_dout[15..12]
    )
    inv_vec_mx_din4 <= cat(
      fill_data_buf_1_dout[19..16], fill_data_buf_1_dout[38..36], fill_data_buf_1_dout[11..8],
      fill_data_buf_0_dout[46..44], fill_data_buf_0_dout[19..16]
    )
    inv_vec_mx_din5 <= cat(
      fill_data_buf_1_dout[23..20], fill_data_buf_1_dout[41..39], fill_data_buf_1_dout[15..12],
      fill_data_buf_0_dout[49..47], fill_data_buf_0_dout[23..20]
    )
    inv_vec_mx_din6 <= cat(
      fill_data_buf_1_dout[27..24], fill_data_buf_1_dout[44..42], fill_data_buf_1_dout[19..16],
      fill_data_buf_0_dout[52..50], fill_data_buf_0_dout[27..24]
    )
    inv_vec_mx_din7 <= cat(
      fill_data_buf_1_dout[31..28], fill_data_buf_1_dout[47..45], fill_data_buf_1_dout[23..20],
      fill_data_buf_0_dout[55..53], fill_data_buf_0_dout[31..28]
    )
    inv_vec <= inv_vec_mx_dout
    cid_inv_vec <= inv_vec_buf_dout
    bist_cmp_data <= dff_cmp_data_dout
    bist_wdata_mx_0_din0 <= mbi_wdata.replicate(8)
    bist_wdata_mx_0_din1 <= in_data[63..0]
    bist_wdata_mx_1_din0 <= mbi_wdata.replicate(8)
    bist_wdata_mx_1_din1 <= in_data[127..64]
    bist_wdata_mx_2_din0 <= cat(mbi_wdata[0], mbi_wdata)
    bist_wdata_mx_2_din1 <= cat(
      in_data[128], in_data[130], in_data[132], in_data[134], in_data[136], in_data[138],
      in_data[140], in_data[142], in_data[144]
    )
    bist_wdata_mx_3_din0 <= cat(mbi_wdata[0], mbi_wdata)
    bist_wdata_mx_3_din1 <= cat(
      in_data[129], in_data[131], in_data[133], in_data[135], in_data[137], in_data[139],
      in_data[141], in_data[143], in_data[145]
    )
    cpq_bist_mx_0_din0 <= dff_fifo_1_dout
    cpq_bist_mx_0_din1 <= dff_fifo_0_dout
    cpq_bist_mx_2_din0 <= cat(
      fifo_data_129_129, fifo_data_131_131, fifo_data_133_133, fifo_data_135_135, fifo_data_137_137,
      fifo_data_139_139, fifo_data_141_141, fifo_data_143_143, fifo_data_145_145
    )
    cpq_bist_mx_2_din1 <= cat(
      fifo_data_128_128, fifo_data_130_130, fifo_data_132_132, fifo_data_134_134, fifo_data_136_136,
      fifo_data_138_138, fifo_data_140_140, fifo_data_142_142, fifo_data_144_144
    )
    bist_cmp1_din0 <= bist_cmp_data.replicate(8)
    bist_cmp1_din1 <= cpq_bist_mx_0_dout
    bist_cmp2_din0 <= bist_cmp_data.replicate(2)
    bist_cmp2_din1 <= cat(bist_cmp_data[7..1], cpq_bist_mx_2_dout)
    lsu_cpx_cpkt_0_0 <= d1_data_buf_2_dout[8]
    lsu_cpx_cpkt_1_1 <= d1_data_buf_3_dout[8]
    lsu_cpx_cpkt_2_2 <= d1_data_buf_2_dout[7]
    lsu_cpx_cpkt_3_3 <= d1_data_buf_3_dout[7]
    lsu_cpx_cpkt_4_4 <= d1_data_buf_2_dout[6]
    lsu_cpx_cpkt_5_5 <= d1_data_buf_3_dout[6]
    lsu_cpx_cpkt_6_6 <= d1_data_buf_2_dout[5]
    lsu_cpx_cpkt_7_7 <= d1_data_buf_3_dout[5]
    lsu_cpx_cpkt_8_8 <= d1_data_buf_2_dout[4]
    lsu_cpx_cpkt_9_9 <= d1_data_buf_3_dout[4]
    lsu_cpx_cpkt_10_10 <= d1_data_buf_2_dout[3]
    lsu_cpx_cpkt_11_11 <= d1_data_buf_3_dout[3]
    lsu_cpx_cpkt_12_12 <= d1_data_buf_2_dout[2]
    lsu_cpx_cpkt_14_14 <= d1_data_buf_3_dout[2]
    lsu_cpx_cpkt_15_15 <= d1_data_buf_2_dout[1]
    lsu_cpx_cpkt_16_16 <= d1_data_buf_3_dout[1]
    lsu_cpx_cpkt_17_17 <= d1_data_buf_2_dout[0]
    lsu_cpx_cpkt <= cat(
      lsu_cpx_cpkt_17_17, lsu_cpx_cpkt_16_16, lsu_cpx_cpkt_15_15, lsu_cpx_cpkt_14_14,
      lit(0, width: 1), lsu_cpx_cpkt_12_12, lsu_cpx_cpkt_11_11, lsu_cpx_cpkt_10_10, lsu_cpx_cpkt_9_9,
      lsu_cpx_cpkt_8_8, lsu_cpx_cpkt_7_7, lsu_cpx_cpkt_6_6, lsu_cpx_cpkt_5_5, lsu_cpx_cpkt_4_4,
      lsu_cpx_cpkt_3_3, lsu_cpx_cpkt_2_2, lsu_cpx_cpkt_1_1, lsu_cpx_cpkt_0_0
    )
    cid_st_addr_0_0 <= fill_data_buf_1_dout[40]
    cid_st_addr_2_1 <= fill_data_buf_1_dout[58..57]
    cid_st_addr_7_3 <= fill_data_buf_1_dout[52..48]
    cid_st_addr <= cat(cid_st_addr_7_3, cid_st_addr_2_1, cid_st_addr_0_0)
    data_d1_128_128 <= dff_d1_2_dout[8]
    data_d1_129_129 <= dff_d1_3_dout[8]
    data_d1_130_130 <= dff_d1_2_dout[7]
    data_d1_131_131 <= dff_d1_3_dout[7]
    data_d1_132_132 <= dff_d1_2_dout[6]
    data_d1_133_133 <= dff_d1_3_dout[6]
    data_d1_134_134 <= dff_d1_2_dout[5]
    data_d1_135_135 <= dff_d1_3_dout[5]
    data_d1_136_136 <= dff_d1_2_dout[4]
    data_d1_137_137 <= dff_d1_3_dout[4]
    data_d1_138_138 <= dff_d1_2_dout[3]
    data_d1_139_139 <= dff_d1_3_dout[3]
    data_d1_140_140 <= dff_d1_2_dout[2]
    data_d1_141_141 <= dff_d1_3_dout[2]
    data_d1_142_142 <= dff_d1_2_dout[1]
    data_d1_143_143 <= dff_d1_3_dout[1]
    data_d1_144_144 <= dff_d1_2_dout[0]
    data_d1_145_145 <= dff_d1_3_dout[0]
    data_d1 <= cat(
      data_d1_145_145, data_d1_144_144, data_d1_143_143, data_d1_142_142, data_d1_141_141,
      data_d1_140_140, data_d1_139_139, data_d1_138_138, data_d1_137_137, data_d1_136_136,
      data_d1_135_135, data_d1_134_134, data_d1_133_133, data_d1_132_132, data_d1_131_131,
      data_d1_130_130, data_d1_129_129, data_d1_128_128, dff_d1_1_dout, dff_d1_0_dout
    )
    lsu_cpx_data <= cat(d1_data_buf_1_dout, d1_data_buf_0_dout)
    cpq_read_data_128_128 <= cpq_data_buf_2_dout[8]
    cpq_read_data_129_129 <= cpq_data_buf_3_dout[8]
    cpq_read_data_130_130 <= cpq_data_buf_2_dout[7]
    cpq_read_data_131_131 <= cpq_data_buf_3_dout[7]
    cpq_read_data_132_132 <= cpq_data_buf_2_dout[6]
    cpq_read_data_133_133 <= cpq_data_buf_3_dout[6]
    cpq_read_data_134_134 <= cpq_data_buf_2_dout[5]
    cpq_read_data_135_135 <= cpq_data_buf_3_dout[5]
    cpq_read_data_136_136 <= cpq_data_buf_2_dout[4]
    cpq_read_data_137_137 <= cpq_data_buf_3_dout[4]
    cpq_read_data_138_138 <= cpq_data_buf_2_dout[3]
    cpq_read_data_139_139 <= cpq_data_buf_3_dout[3]
    cpq_read_data_140_140 <= cpq_data_buf_2_dout[2]
    cpq_read_data_141_141 <= cpq_data_buf_3_dout[2]
    cpq_read_data_142_142 <= cpq_data_buf_2_dout[1]
    cpq_read_data_143_143 <= cpq_data_buf_3_dout[1]
    cpq_read_data_144_144 <= cpq_data_buf_2_dout[0]
    cpq_read_data_145_145 <= cpq_data_buf_3_dout[0]
    cpq_read_data <= cat(
      cpq_read_data_145_145, cpq_read_data_144_144, cpq_read_data_143_143, cpq_read_data_142_142,
      cpq_read_data_141_141, cpq_read_data_140_140, cpq_read_data_139_139, cpq_read_data_138_138,
      cpq_read_data_137_137, cpq_read_data_136_136, cpq_read_data_135_135, cpq_read_data_134_134,
      cpq_read_data_133_133, cpq_read_data_132_132, cpq_read_data_131_131, cpq_read_data_130_130,
      cpq_read_data_129_129, cpq_read_data_128_128, cpq_data_buf_1_dout, cpq_data_buf_0_dout
    )
    fifo_data_128_128 <= dff_fifo_2_dout[8]
    fifo_data_129_129 <= dff_fifo_3_dout[8]
    fifo_data_130_130 <= dff_fifo_2_dout[7]
    fifo_data_131_131 <= dff_fifo_3_dout[7]
    fifo_data_132_132 <= dff_fifo_2_dout[6]
    fifo_data_133_133 <= dff_fifo_3_dout[6]
    fifo_data_134_134 <= dff_fifo_2_dout[5]
    fifo_data_135_135 <= dff_fifo_3_dout[5]
    fifo_data_136_136 <= dff_fifo_2_dout[4]
    fifo_data_137_137 <= dff_fifo_3_dout[4]
    fifo_data_138_138 <= dff_fifo_2_dout[3]
    fifo_data_139_139 <= dff_fifo_3_dout[3]
    fifo_data_140_140 <= dff_fifo_2_dout[2]
    fifo_data_141_141 <= dff_fifo_3_dout[2]
    fifo_data_142_142 <= dff_fifo_2_dout[1]
    fifo_data_143_143 <= dff_fifo_3_dout[1]
    fifo_data_144_144 <= dff_fifo_2_dout[0]
    fifo_data_145_145 <= dff_fifo_3_dout[0]
    fifo_data <= cat(
      fifo_data_145_145, fifo_data_144_144, fifo_data_143_143, fifo_data_142_142, fifo_data_141_141,
      fifo_data_140_140, fifo_data_139_139, fifo_data_138_138, fifo_data_137_137, fifo_data_136_136,
      fifo_data_135_135, fifo_data_134_134, fifo_data_133_133, fifo_data_132_132, fifo_data_131_131,
      fifo_data_130_130, fifo_data_129_129, fifo_data_128_128, dff_fifo_1_dout, dff_fifo_0_dout
    )
    cpq_mx_data_128_128 <= cpq_mx_2_dout[8]
    cpq_mx_data_129_129 <= cpq_mx_3_dout[8]
    cpq_mx_data_130_130 <= cpq_mx_2_dout[7]
    cpq_mx_data_131_131 <= cpq_mx_3_dout[7]
    cpq_mx_data_132_132 <= cpq_mx_2_dout[6]
    cpq_mx_data_133_133 <= cpq_mx_3_dout[6]
    cpq_mx_data_134_134 <= cpq_mx_2_dout[5]
    cpq_mx_data_135_135 <= cpq_mx_3_dout[5]
    cpq_mx_data_136_136 <= cpq_mx_2_dout[4]
    cpq_mx_data_137_137 <= cpq_mx_3_dout[4]
    cpq_mx_data_138_138 <= cpq_mx_2_dout[3]
    cpq_mx_data_139_139 <= cpq_mx_3_dout[3]
    cpq_mx_data_140_140 <= cpq_mx_2_dout[2]
    cpq_mx_data_141_141 <= cpq_mx_3_dout[2]
    cpq_mx_data_142_142 <= cpq_mx_2_dout[1]
    cpq_mx_data_143_143 <= cpq_mx_3_dout[1]
    cpq_mx_data_144_144 <= cpq_mx_2_dout[0]
    cpq_mx_data_145_145 <= cpq_mx_3_dout[0]
    cpq_mx_data <= cat(
      cpq_mx_data_145_145, cpq_mx_data_144_144, cpq_mx_data_143_143, cpq_mx_data_142_142,
      cpq_mx_data_141_141, cpq_mx_data_140_140, cpq_mx_data_139_139, cpq_mx_data_138_138,
      cpq_mx_data_137_137, cpq_mx_data_136_136, cpq_mx_data_135_135, cpq_mx_data_134_134,
      cpq_mx_data_133_133, cpq_mx_data_132_132, cpq_mx_data_131_131, cpq_mx_data_130_130,
      cpq_mx_data_129_129, cpq_mx_data_128_128, cpq_mx_1_dout, cpq_mx_0_dout
    )
    cpq_data_out_128_128 <= dff_out_2_dout[8]
    cpq_data_out_129_129 <= dff_out_3_dout[8]
    cpq_data_out_130_130 <= dff_out_2_dout[7]
    cpq_data_out_131_131 <= dff_out_3_dout[7]
    cpq_data_out_132_132 <= dff_out_2_dout[6]
    cpq_data_out_133_133 <= dff_out_3_dout[6]
    cpq_data_out_134_134 <= dff_out_2_dout[5]
    cpq_data_out_135_135 <= dff_out_3_dout[5]
    cpq_data_out_136_136 <= dff_out_2_dout[4]
    cpq_data_out_137_137 <= dff_out_3_dout[4]
    cpq_data_out_138_138 <= dff_out_2_dout[3]
    cpq_data_out_139_139 <= dff_out_3_dout[3]
    cpq_data_out_140_140 <= dff_out_2_dout[2]
    cpq_data_out_141_141 <= dff_out_3_dout[2]
    cpq_data_out_142_142 <= dff_out_2_dout[1]
    cpq_data_out_143_143 <= dff_out_3_dout[1]
    cpq_data_out_144_144 <= dff_out_2_dout[0]
    cpq_data_out_145_145 <= dff_out_3_dout[0]
    cpq_data_out <= cat(
      cpq_data_out_145_145, cpq_data_out_144_144, cpq_data_out_143_143, cpq_data_out_142_142,
      cpq_data_out_141_141, cpq_data_out_140_140, cpq_data_out_139_139, cpq_data_out_138_138,
      cpq_data_out_137_137, cpq_data_out_136_136, cpq_data_out_135_135, cpq_data_out_134_134,
      cpq_data_out_133_133, cpq_data_out_132_132, cpq_data_out_131_131, cpq_data_out_130_130,
      cpq_data_out_129_129, cpq_data_out_128_128, dff_out_1_dout, dff_out_0_dout
    )
    cid_fill_data_e <= cat(fill_data_buf_1_dout, fill_data_buf_0_dout)
    cid_pkt_data_e_0_0 <= fill_data_buf_3_dout[8]
    cid_pkt_data_e_1_1 <= fill_data_buf_2_dout[7]
    cid_pkt_data_e_2_2 <= fill_data_buf_3_dout[7]
    cid_pkt_data_e_3_3 <= fill_data_buf_2_dout[6]
    cid_pkt_data_e_4_4 <= fill_data_buf_3_dout[6]
    cid_pkt_data_e_5_5 <= fill_data_buf_2_dout[5]
    cid_pkt_data_e_6_6 <= fill_data_buf_3_dout[5]
    cid_pkt_data_e_7_7 <= fill_data_buf_2_dout[4]
    cid_pkt_data_e_8_8 <= fill_data_buf_3_dout[4]
    cid_pkt_data_e_9_9 <= fill_data_buf_2_dout[3]
    cid_pkt_data_e_10_10 <= fill_data_buf_3_dout[3]
    cid_pkt_data_e_11_11 <= fill_data_buf_2_dout[2]
    cid_pkt_data_e_14_14 <= fill_data_buf_3_dout[1]
    cid_pkt_data_e_15_15 <= fill_data_buf_2_dout[0]
    cid_pkt_data_e <= cat(
      cid_pkt_data_e_15_15, cid_pkt_data_e_14_14, lit(0, width: 2), cid_pkt_data_e_11_11,
      cid_pkt_data_e_10_10, cid_pkt_data_e_9_9, cid_pkt_data_e_8_8, cid_pkt_data_e_7_7,
      cid_pkt_data_e_6_6, cid_pkt_data_e_5_5, cid_pkt_data_e_4_4, cid_pkt_data_e_3_3,
      cid_pkt_data_e_2_2, cid_pkt_data_e_1_1, cid_pkt_data_e_0_0
    )
    buf_unused_0_0 <= fill_data_buf_2_dout[8]
    buf_unused_1_1 <= fill_data_buf_2_dout[1]
    buf_unused_2_2 <= fill_data_buf_3_dout[2]
    buf_unused_3_3 <= fill_data_buf_3_dout[0]
    buf_unused <= cat(buf_unused_3_3, buf_unused_2_2, buf_unused_1_1, buf_unused_0_0)
    cid_cpq_wdata_128_128 <= bist_wdata_mx_2_dout[8]
    cid_cpq_wdata_129_129 <= bist_wdata_mx_3_dout[8]
    cid_cpq_wdata_130_130 <= bist_wdata_mx_2_dout[7]
    cid_cpq_wdata_131_131 <= bist_wdata_mx_3_dout[7]
    cid_cpq_wdata_132_132 <= bist_wdata_mx_2_dout[6]
    cid_cpq_wdata_133_133 <= bist_wdata_mx_3_dout[6]
    cid_cpq_wdata_134_134 <= bist_wdata_mx_2_dout[5]
    cid_cpq_wdata_135_135 <= bist_wdata_mx_3_dout[5]
    cid_cpq_wdata_136_136 <= bist_wdata_mx_2_dout[4]
    cid_cpq_wdata_137_137 <= bist_wdata_mx_3_dout[4]
    cid_cpq_wdata_138_138 <= bist_wdata_mx_2_dout[3]
    cid_cpq_wdata_139_139 <= bist_wdata_mx_3_dout[3]
    cid_cpq_wdata_140_140 <= bist_wdata_mx_2_dout[2]
    cid_cpq_wdata_141_141 <= bist_wdata_mx_3_dout[2]
    cid_cpq_wdata_142_142 <= bist_wdata_mx_2_dout[1]
    cid_cpq_wdata_143_143 <= bist_wdata_mx_3_dout[1]
    cid_cpq_wdata_144_144 <= bist_wdata_mx_2_dout[0]
    cid_cpq_wdata_145_145 <= bist_wdata_mx_3_dout[0]
    cid_cpq_wdata <= cat(
      cid_cpq_wdata_145_145, cid_cpq_wdata_144_144, cid_cpq_wdata_143_143, cid_cpq_wdata_142_142,
      cid_cpq_wdata_141_141, cid_cpq_wdata_140_140, cid_cpq_wdata_139_139, cid_cpq_wdata_138_138,
      cid_cpq_wdata_137_137, cid_cpq_wdata_136_136, cid_cpq_wdata_135_135, cid_cpq_wdata_134_134,
      cid_cpq_wdata_133_133, cid_cpq_wdata_132_132, cid_cpq_wdata_131_131, cid_cpq_wdata_130_130,
      cid_cpq_wdata_129_129, cid_cpq_wdata_128_128, bist_wdata_mx_1_dout, bist_wdata_mx_0_dout
    )
    fifo_cmp_data <= cat(cpq_bist_mx_2_dout, cpq_bist_mx_0_dout)
  end
end

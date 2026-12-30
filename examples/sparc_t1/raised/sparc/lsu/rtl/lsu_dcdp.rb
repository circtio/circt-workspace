# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_dcdp.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_dcdp.v:37 (fixed configuration)
class LsuDcdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcdp"
  end

  output :so
  output :dcache_rdata_wb_buf, width: 64
  output :mbist_dcache_data_in, width: 72
  output :lsu_exu_dfill_data_w2, width: 64
  output :lsu_ffu_ld_data, width: 64
  output :stb_rdata_ramc_buf, width: 6
  input :rclk
  input :si
  input :se
  input :rst_tri_en
  input :dcache_rdata_wb, width: 64
  input :dcache_rparity_wb, width: 8
  input :dcache_rdata_msb_w0_m, width: 8
  input :dcache_rdata_msb_w1_m, width: 8
  input :dcache_rdata_msb_w2_m, width: 8
  input :dcache_rdata_msb_w3_m, width: 8
  input :lsu_bist_rsel_way_e, width: 4
  input :dcache_alt_mx_sel_e
  input :cache_way_hit_buf2, width: 4
  input :morphed_addr_m, width: 8
  input :signed_ldst_byte_m
  input :signed_ldst_hw_m
  input :signed_ldst_w_m
  input :merge7_sel_byte0_m
  input :merge7_sel_byte7_m
  input :merge6_sel_byte1_m
  input :merge6_sel_byte6_m
  input :merge5_sel_byte2_m
  input :merge5_sel_byte5_m
  input :merge4_sel_byte3_m
  input :merge4_sel_byte4_m
  input :merge3_sel_byte0_m
  input :merge3_sel_byte3_m
  input :merge3_sel_byte4_m
  input :merge3_sel_byte7_default_m
  input :merge3_sel_byte_m
  input :merge2_sel_byte1_m
  input :merge2_sel_byte2_m
  input :merge2_sel_byte5_m
  input :merge2_sel_byte6_default_m
  input :merge2_sel_byte_m
  input :merge0_sel_byte0_m
  input :merge0_sel_byte1_m
  input :merge0_sel_byte2_m
  input :merge0_sel_byte3_default_m
  input :merge0_sel_byte4_m
  input :merge0_sel_byte5_m
  input :merge0_sel_byte6_m
  input :merge0_sel_byte7_default_m
  input :merge1_sel_byte0_m
  input :merge1_sel_byte1_m
  input :merge1_sel_byte2_m
  input :merge1_sel_byte3_default_m
  input :merge1_sel_byte4_m
  input :merge1_sel_byte5_m
  input :merge1_sel_byte6_m
  input :merge1_sel_byte7_default_m
  input :merge0_sel_byte_1h_m
  input :merge1_sel_byte_1h_m
  input :merge1_sel_byte_2h_m
  input :stb_rdata_ramc, width: 6

  wire :lsu_byp_byte_sign_extend, width: 7
  wire :byte0, width: 8
  wire :byte1, width: 8
  wire :byte2, width: 8
  wire :byte3, width: 8
  wire :byte4, width: 8
  wire :byte5, width: 8
  wire :byte6, width: 8
  wire :byte7, width: 8
  wire :sign_extend_g, width: 7
  wire :align_byte3, width: 8
  wire :align_byte2, width: 8
  wire :align_byte1_1h, width: 8
  wire :align_byte1_2h, width: 8
  wire :align_byte0_1h, width: 8
  wire :align_byte0_2h, width: 8
  wire :align_byte, width: 64
  wire :merge7_sel_byte0
  wire :merge7_sel_byte7
  wire :merge6_sel_byte1
  wire :merge6_sel_byte6
  wire :merge5_sel_byte2
  wire :merge5_sel_byte5
  wire :merge4_sel_byte3
  wire :merge4_sel_byte4
  wire :merge3_sel_byte0
  wire :merge3_sel_byte3
  wire :merge3_sel_byte4
  wire :merge3_sel_byte7
  wire :merge3_sel_byte
  wire :merge2_sel_byte1
  wire :merge2_sel_byte2
  wire :merge2_sel_byte5
  wire :merge2_sel_byte6
  wire :merge2_sel_byte
  wire :merge0_sel_byte0
  wire :merge0_sel_byte1
  wire :merge0_sel_byte2
  wire :merge0_sel_byte3
  wire :merge0_sel_byte4
  wire :merge0_sel_byte5
  wire :merge0_sel_byte6
  wire :merge0_sel_byte7
  wire :merge1_sel_byte0
  wire :merge1_sel_byte1
  wire :merge1_sel_byte2
  wire :merge1_sel_byte3
  wire :merge1_sel_byte4
  wire :merge1_sel_byte5
  wire :merge1_sel_byte6
  wire :merge1_sel_byte7
  wire :merge0_sel_byte_1h
  wire :merge1_sel_byte_1h
  wire :merge1_sel_byte_2h
  wire :clk
  wire :merge0_sel_byte0_mxsel0
  wire :merge0_sel_byte1_mxsel1
  wire :merge0_sel_byte2_mxsel2
  wire :merge0_sel_byte3_mxsel3
  wire :merge0_sel_byte4_mxsel0
  wire :merge0_sel_byte5_mxsel1
  wire :merge0_sel_byte6_mxsel2
  wire :merge0_sel_byte7_mxsel3
  wire :merge1_sel_byte0_mxsel0
  wire :merge1_sel_byte1_mxsel1
  wire :merge1_sel_byte2_mxsel2
  wire :merge1_sel_byte3_mxsel3
  wire :merge1_sel_byte4_mxsel0
  wire :merge1_sel_byte5_mxsel1
  wire :merge1_sel_byte6_mxsel2
  wire :merge1_sel_byte7_mxsel3
  wire :merge2_sel_byte1_mxsel0
  wire :merge2_sel_byte2_mxsel1
  wire :merge2_sel_byte5_mxsel2
  wire :merge2_sel_byte6_mxsel3
  wire :merge3_sel_byte0_mxsel0
  wire :merge3_sel_byte3_mxsel1
  wire :merge3_sel_byte4_mxsel2
  wire :merge3_sel_byte7_mxsel3
  wire :ld_data_msb_w0_m, width: 8
  wire :ld_data_msb_w1_m, width: 8
  wire :ld_data_msb_w2_m, width: 8
  wire :ld_data_msb_w3_m, width: 8
  wire :ld_data_msb_w0_g, width: 8
  wire :ld_data_msb_w1_g, width: 8
  wire :ld_data_msb_w2_g, width: 8
  wire :ld_data_msb_w3_g, width: 8
  wire :dcache_alt_rsel_way_m, width: 4
  wire :dcache_alt_mx_sel_m
  wire :dcache_alt_rsel_way_g, width: 4
  wire :dcache_alt_mx_sel_g
  wire :cache_way_mx_sel, width: 4
  wire :signed_ldst_byte_g
  wire :signed_ldst_hw_g
  wire :signed_ldst_w_g
  wire :morphed_addr_g, width: 8
  wire :sign_bit_w0_g
  wire :sign_bit_w1_g
  wire :sign_bit_w2_g
  wire :sign_bit_w3_g
  wire :lsu_byp_byte_sign_extend_w0, width: 7
  wire :lsu_byp_byte_sign_extend_w1, width: 7
  wire :lsu_byp_byte_sign_extend_w2, width: 7
  wire :lsu_byp_byte_sign_extend_w3, width: 7
  wire :align_byte0_1h_mx_dout, width: 8
  wire :align_byte0_2h_mx_dout, width: 8
  wire :align_byte1_1h_mx_dout, width: 8
  wire :align_byte1_2h_mx_dout, width: 8
  wire :align_byte2_1st_mx_dout, width: 8
  wire :align_byte3_1st_mx_dout, width: 8
  wire :ld_data_msb_stgg_din, width: 32
  wire :ld_data_msb_stgg_q, width: 32
  wire :ld_data_msb_stgg_si, width: 32
  wire :dcache_alt_stgm_din, width: 5
  wire :dcache_alt_stgm_q, width: 5
  wire :dcache_alt_stgm_si, width: 5
  wire :dcache_alt_stgg_din, width: 5
  wire :dcache_alt_stgg_q, width: 5
  wire :dcache_alt_stgg_si, width: 5
  wire :ldst_size_stgg_din, width: 3
  wire :ldst_size_stgg_q, width: 3
  wire :ldst_size_stgg_si, width: 3
  wire :stgg_morphadd_q, width: 8
  wire :stgg_morphadd_si, width: 8
  wire :stgg_mergesel_din, width: 37
  wire :stgg_mergesel_q, width: 37
  wire :stgg_mergesel_si, width: 37
  wire :align_byte_7_0, width: 8
  wire :align_byte_15_8, width: 8
  wire :align_byte_23_16, width: 8
  wire :align_byte_31_24, width: 8
  wire :align_byte_39_32, width: 8
  wire :align_byte_47_40, width: 8
  wire :align_byte_55_48, width: 8
  wire :align_byte_63_56, width: 8
  wire :lsu_byp_byte_sign_extend_w0_0_0
  wire :lsu_byp_byte_sign_extend_w0_1_1
  wire :lsu_byp_byte_sign_extend_w0_2_2
  wire :lsu_byp_byte_sign_extend_w0_3_3
  wire :lsu_byp_byte_sign_extend_w0_4_4
  wire :lsu_byp_byte_sign_extend_w0_5_5
  wire :lsu_byp_byte_sign_extend_w0_6_6
  wire :lsu_byp_byte_sign_extend_w1_0_0
  wire :lsu_byp_byte_sign_extend_w1_1_1
  wire :lsu_byp_byte_sign_extend_w1_2_2
  wire :lsu_byp_byte_sign_extend_w1_3_3
  wire :lsu_byp_byte_sign_extend_w1_4_4
  wire :lsu_byp_byte_sign_extend_w1_5_5
  wire :lsu_byp_byte_sign_extend_w1_6_6
  wire :lsu_byp_byte_sign_extend_w2_0_0
  wire :lsu_byp_byte_sign_extend_w2_1_1
  wire :lsu_byp_byte_sign_extend_w2_2_2
  wire :lsu_byp_byte_sign_extend_w2_3_3
  wire :lsu_byp_byte_sign_extend_w2_4_4
  wire :lsu_byp_byte_sign_extend_w2_5_5
  wire :lsu_byp_byte_sign_extend_w2_6_6
  wire :lsu_byp_byte_sign_extend_w3_0_0
  wire :lsu_byp_byte_sign_extend_w3_1_1
  wire :lsu_byp_byte_sign_extend_w3_2_2
  wire :lsu_byp_byte_sign_extend_w3_3_3
  wire :lsu_byp_byte_sign_extend_w3_4_4
  wire :lsu_byp_byte_sign_extend_w3_5_5
  wire :lsu_byp_byte_sign_extend_w3_6_6

  instance :align_byte0_1h_mx, Mux4ds139, SIZE: 8
  port [:align_byte0_1h_mx, :dout] => :align_byte0_1h_mx_dout
  port :byte0 => [:align_byte0_1h_mx, :in0]
  port :byte1 => [:align_byte0_1h_mx, :in1]
  port :byte2 => [:align_byte0_1h_mx, :in2]
  port :byte3 => [:align_byte0_1h_mx, :in3]
  port :merge0_sel_byte0_mxsel0 => [:align_byte0_1h_mx, :sel0]
  port :merge0_sel_byte1_mxsel1 => [:align_byte0_1h_mx, :sel1]
  port :merge0_sel_byte2_mxsel2 => [:align_byte0_1h_mx, :sel2]
  port :merge0_sel_byte3_mxsel3 => [:align_byte0_1h_mx, :sel3]

  instance :align_byte0_2h_mx, Mux4ds139, SIZE: 8
  port [:align_byte0_2h_mx, :dout] => :align_byte0_2h_mx_dout
  port :byte4 => [:align_byte0_2h_mx, :in0]
  port :byte5 => [:align_byte0_2h_mx, :in1]
  port :byte6 => [:align_byte0_2h_mx, :in2]
  port :byte7 => [:align_byte0_2h_mx, :in3]
  port :merge0_sel_byte4_mxsel0 => [:align_byte0_2h_mx, :sel0]
  port :merge0_sel_byte5_mxsel1 => [:align_byte0_2h_mx, :sel1]
  port :merge0_sel_byte6_mxsel2 => [:align_byte0_2h_mx, :sel2]
  port :merge0_sel_byte7_mxsel3 => [:align_byte0_2h_mx, :sel3]

  instance :align_byte1_1h_mx, Mux4ds139, SIZE: 8
  port [:align_byte1_1h_mx, :dout] => :align_byte1_1h_mx_dout
  port :byte0 => [:align_byte1_1h_mx, :in0]
  port :byte1 => [:align_byte1_1h_mx, :in1]
  port :byte2 => [:align_byte1_1h_mx, :in2]
  port :byte3 => [:align_byte1_1h_mx, :in3]
  port :merge1_sel_byte0_mxsel0 => [:align_byte1_1h_mx, :sel0]
  port :merge1_sel_byte1_mxsel1 => [:align_byte1_1h_mx, :sel1]
  port :merge1_sel_byte2_mxsel2 => [:align_byte1_1h_mx, :sel2]
  port :merge1_sel_byte3_mxsel3 => [:align_byte1_1h_mx, :sel3]

  instance :align_byte1_2h_mx, Mux4ds139, SIZE: 8
  port [:align_byte1_2h_mx, :dout] => :align_byte1_2h_mx_dout
  port :byte4 => [:align_byte1_2h_mx, :in0]
  port :byte5 => [:align_byte1_2h_mx, :in1]
  port :byte6 => [:align_byte1_2h_mx, :in2]
  port :byte7 => [:align_byte1_2h_mx, :in3]
  port :merge1_sel_byte4_mxsel0 => [:align_byte1_2h_mx, :sel0]
  port :merge1_sel_byte5_mxsel1 => [:align_byte1_2h_mx, :sel1]
  port :merge1_sel_byte6_mxsel2 => [:align_byte1_2h_mx, :sel2]
  port :merge1_sel_byte7_mxsel3 => [:align_byte1_2h_mx, :sel3]

  instance :align_byte2_1st_mx, Mux4ds139, SIZE: 8
  port [:align_byte2_1st_mx, :dout] => :align_byte2_1st_mx_dout
  port :byte1 => [:align_byte2_1st_mx, :in0]
  port :byte2 => [:align_byte2_1st_mx, :in1]
  port :byte5 => [:align_byte2_1st_mx, :in2]
  port :byte6 => [:align_byte2_1st_mx, :in3]
  port :merge2_sel_byte1_mxsel0 => [:align_byte2_1st_mx, :sel0]
  port :merge2_sel_byte2_mxsel1 => [:align_byte2_1st_mx, :sel1]
  port :merge2_sel_byte5_mxsel2 => [:align_byte2_1st_mx, :sel2]
  port :merge2_sel_byte6_mxsel3 => [:align_byte2_1st_mx, :sel3]

  instance :align_byte3_1st_mx, Mux4ds139, SIZE: 8
  port [:align_byte3_1st_mx, :dout] => :align_byte3_1st_mx_dout
  port :byte0 => [:align_byte3_1st_mx, :in0]
  port :byte3 => [:align_byte3_1st_mx, :in1]
  port :byte4 => [:align_byte3_1st_mx, :in2]
  port :byte7 => [:align_byte3_1st_mx, :in3]
  port :merge3_sel_byte0_mxsel0 => [:align_byte3_1st_mx, :sel0]
  port :merge3_sel_byte3_mxsel1 => [:align_byte3_1st_mx, :sel1]
  port :merge3_sel_byte4_mxsel2 => [:align_byte3_1st_mx, :sel2]
  port :merge3_sel_byte7_mxsel3 => [:align_byte3_1st_mx, :sel3]

  instance :ld_data_msb_stgg, DffS3, SIZE: 32
  port :ld_data_msb_stgg_din => [:ld_data_msb_stgg, :din]
  port :clk => [:ld_data_msb_stgg, :clk]
  port [:ld_data_msb_stgg, :q] => :ld_data_msb_stgg_q
  port :se => [:ld_data_msb_stgg, :se]
  port :ld_data_msb_stgg_si => [:ld_data_msb_stgg, :si]

  instance :dcache_alt_stgm, DffS101, SIZE: 5
  port :dcache_alt_stgm_din => [:dcache_alt_stgm, :din]
  port :clk => [:dcache_alt_stgm, :clk]
  port [:dcache_alt_stgm, :q] => :dcache_alt_stgm_q
  port :se => [:dcache_alt_stgm, :se]
  port :dcache_alt_stgm_si => [:dcache_alt_stgm, :si]

  instance :dcache_alt_stgg, DffS101, SIZE: 5
  port :dcache_alt_stgg_din => [:dcache_alt_stgg, :din]
  port :clk => [:dcache_alt_stgg, :clk]
  port [:dcache_alt_stgg, :q] => :dcache_alt_stgg_q
  port :se => [:dcache_alt_stgg, :se]
  port :dcache_alt_stgg_si => [:dcache_alt_stgg, :si]

  instance :ldst_size_stgg, DffS67, SIZE: 3
  port :ldst_size_stgg_din => [:ldst_size_stgg, :din]
  port :clk => [:ldst_size_stgg, :clk]
  port [:ldst_size_stgg, :q] => :ldst_size_stgg_q
  port :se => [:ldst_size_stgg, :se]
  port :ldst_size_stgg_si => [:ldst_size_stgg, :si]

  instance :stgg_morphadd, DffS99, SIZE: 8
  port :morphed_addr_m => [:stgg_morphadd, :din]
  port :clk => [:stgg_morphadd, :clk]
  port [:stgg_morphadd, :q] => :stgg_morphadd_q
  port :se => [:stgg_morphadd, :se]
  port :stgg_morphadd_si => [:stgg_morphadd, :si]

  instance :stgg_mergesel, DffS312, SIZE: 37
  port :stgg_mergesel_din => [:stgg_mergesel, :din]
  port :clk => [:stgg_mergesel, :clk]
  port [:stgg_mergesel, :q] => :stgg_mergesel_q
  port :se => [:stgg_mergesel, :se]
  port :stgg_mergesel_si => [:stgg_mergesel, :si]

  behavior do
    clk <= rclk
    stb_rdata_ramc_buf <= stb_rdata_ramc
    byte7 <= dcache_rdata_wb[63..56]
    byte6 <= dcache_rdata_wb[55..48]
    byte5 <= dcache_rdata_wb[47..40]
    byte4 <= dcache_rdata_wb[39..32]
    byte3 <= dcache_rdata_wb[31..24]
    byte2 <= dcache_rdata_wb[23..16]
    byte1 <= dcache_rdata_wb[15..8]
    byte0 <= dcache_rdata_wb[7..0]
    sign_extend_g <= lsu_byp_byte_sign_extend
    dcache_rdata_wb_buf <= dcache_rdata_wb
    mbist_dcache_data_in <= cat(dcache_rdata_wb_buf, dcache_rparity_wb)
    merge0_sel_byte0_mxsel0 <= (merge0_sel_byte0 & (~rst_tri_en))
    merge0_sel_byte1_mxsel1 <= (merge0_sel_byte1 & (~rst_tri_en))
    merge0_sel_byte2_mxsel2 <= (merge0_sel_byte2 & (~rst_tri_en))
    merge0_sel_byte3_mxsel3 <= (merge0_sel_byte3 | rst_tri_en)
    merge0_sel_byte4_mxsel0 <= (merge0_sel_byte4 & (~rst_tri_en))
    merge0_sel_byte5_mxsel1 <= (merge0_sel_byte5 & (~rst_tri_en))
    merge0_sel_byte6_mxsel2 <= (merge0_sel_byte6 & (~rst_tri_en))
    merge0_sel_byte7_mxsel3 <= (merge0_sel_byte7 | rst_tri_en)
    merge1_sel_byte0_mxsel0 <= (merge1_sel_byte0 & (~rst_tri_en))
    merge1_sel_byte1_mxsel1 <= (merge1_sel_byte1 & (~rst_tri_en))
    merge1_sel_byte2_mxsel2 <= (merge1_sel_byte2 & (~rst_tri_en))
    merge1_sel_byte3_mxsel3 <= (merge1_sel_byte3 | rst_tri_en)
    merge1_sel_byte4_mxsel0 <= (merge1_sel_byte4 & (~rst_tri_en))
    merge1_sel_byte5_mxsel1 <= (merge1_sel_byte5 & (~rst_tri_en))
    merge1_sel_byte6_mxsel2 <= (merge1_sel_byte6 & (~rst_tri_en))
    merge1_sel_byte7_mxsel3 <= (merge1_sel_byte7 | rst_tri_en)
    merge2_sel_byte1_mxsel0 <= (merge2_sel_byte1 & (~rst_tri_en))
    merge2_sel_byte2_mxsel1 <= (merge2_sel_byte2 & (~rst_tri_en))
    merge2_sel_byte5_mxsel2 <= (merge2_sel_byte5 & (~rst_tri_en))
    merge2_sel_byte6_mxsel3 <= (merge2_sel_byte6 | rst_tri_en)
    merge3_sel_byte0_mxsel0 <= (merge3_sel_byte0 & (~rst_tri_en))
    merge3_sel_byte3_mxsel1 <= (merge3_sel_byte3 & (~rst_tri_en))
    merge3_sel_byte4_mxsel2 <= (merge3_sel_byte4 & (~rst_tri_en))
    merge3_sel_byte7_mxsel3 <= (merge3_sel_byte7 | rst_tri_en)
    ld_data_msb_w0_m <= dcache_rdata_msb_w0_m
    ld_data_msb_w1_m <= dcache_rdata_msb_w1_m
    ld_data_msb_w2_m <= dcache_rdata_msb_w2_m
    ld_data_msb_w3_m <= dcache_rdata_msb_w3_m
    cache_way_mx_sel <= mux(dcache_alt_mx_sel_g, dcache_alt_rsel_way_g, cache_way_hit_buf2)
    _sign_bit_w0_g_1 = (((morphed_addr_g[0] & ld_data_msb_w0_g[7]) | (morphed_addr_g[1] & ld_data_msb_w0_g[6])) | (morphed_addr_g[2] & ld_data_msb_w0_g[5]))
    _sign_bit_w0_g_2 = ((_sign_bit_w0_g_1 | (morphed_addr_g[3] & ld_data_msb_w0_g[4])) | (morphed_addr_g[4] & ld_data_msb_w0_g[3]))
    _sign_bit_w0_g_3 = ((_sign_bit_w0_g_2 | (morphed_addr_g[5] & ld_data_msb_w0_g[2])) | (morphed_addr_g[6] & ld_data_msb_w0_g[1]))
    sign_bit_w0_g <= (_sign_bit_w0_g_3 | (morphed_addr_g[7] & ld_data_msb_w0_g[0]))
    _sign_bit_w1_g_4 = (((morphed_addr_g[0] & ld_data_msb_w1_g[7]) | (morphed_addr_g[1] & ld_data_msb_w1_g[6])) | (morphed_addr_g[2] & ld_data_msb_w1_g[5]))
    _sign_bit_w1_g_5 = ((_sign_bit_w1_g_4 | (morphed_addr_g[3] & ld_data_msb_w1_g[4])) | (morphed_addr_g[4] & ld_data_msb_w1_g[3]))
    _sign_bit_w1_g_6 = ((_sign_bit_w1_g_5 | (morphed_addr_g[5] & ld_data_msb_w1_g[2])) | (morphed_addr_g[6] & ld_data_msb_w1_g[1]))
    sign_bit_w1_g <= (_sign_bit_w1_g_6 | (morphed_addr_g[7] & ld_data_msb_w1_g[0]))
    _sign_bit_w2_g_7 = (((morphed_addr_g[0] & ld_data_msb_w2_g[7]) | (morphed_addr_g[1] & ld_data_msb_w2_g[6])) | (morphed_addr_g[2] & ld_data_msb_w2_g[5]))
    _sign_bit_w2_g_8 = ((_sign_bit_w2_g_7 | (morphed_addr_g[3] & ld_data_msb_w2_g[4])) | (morphed_addr_g[4] & ld_data_msb_w2_g[3]))
    _sign_bit_w2_g_9 = ((_sign_bit_w2_g_8 | (morphed_addr_g[5] & ld_data_msb_w2_g[2])) | (morphed_addr_g[6] & ld_data_msb_w2_g[1]))
    sign_bit_w2_g <= (_sign_bit_w2_g_9 | (morphed_addr_g[7] & ld_data_msb_w2_g[0]))
    _sign_bit_w3_g_10 = (((morphed_addr_g[0] & ld_data_msb_w3_g[7]) | (morphed_addr_g[1] & ld_data_msb_w3_g[6])) | (morphed_addr_g[2] & ld_data_msb_w3_g[5]))
    _sign_bit_w3_g_11 = ((_sign_bit_w3_g_10 | (morphed_addr_g[3] & ld_data_msb_w3_g[4])) | (morphed_addr_g[4] & ld_data_msb_w3_g[3]))
    _sign_bit_w3_g_12 = ((_sign_bit_w3_g_11 | (morphed_addr_g[5] & ld_data_msb_w3_g[2])) | (morphed_addr_g[6] & ld_data_msb_w3_g[1]))
    sign_bit_w3_g <= (_sign_bit_w3_g_12 | (morphed_addr_g[7] & ld_data_msb_w3_g[0]))
    _lsu_byp_byte_sign_extend_13 = (mux(cache_way_mx_sel[0], lsu_byp_byte_sign_extend_w0, lit(0, width: 7)) | mux(cache_way_mx_sel[1], lsu_byp_byte_sign_extend_w1, lit(0, width: 7)))
    _lsu_byp_byte_sign_extend_14 = (_lsu_byp_byte_sign_extend_13 | mux(cache_way_mx_sel[2], lsu_byp_byte_sign_extend_w2, lit(0, width: 7)))
    lsu_byp_byte_sign_extend <= (_lsu_byp_byte_sign_extend_14 | mux(cache_way_mx_sel[3], lsu_byp_byte_sign_extend_w3, lit(0, width: 7)))
    lsu_exu_dfill_data_w2 <= align_byte
    lsu_ffu_ld_data <= align_byte
    align_byte0_1h <= align_byte0_1h_mx_dout
    align_byte0_2h <= align_byte0_2h_mx_dout
    align_byte1_1h <= align_byte1_1h_mx_dout
    align_byte1_2h <= align_byte1_2h_mx_dout
    align_byte2 <= align_byte2_1st_mx_dout
    align_byte3 <= align_byte3_1st_mx_dout
    ld_data_msb_stgg_din <= cat(ld_data_msb_w0_m, ld_data_msb_w1_m, ld_data_msb_w2_m, ld_data_msb_w3_m)
    ld_data_msb_w3_g <= ld_data_msb_stgg_q[7..0]
    ld_data_msb_w2_g <= ld_data_msb_stgg_q[15..8]
    ld_data_msb_w1_g <= ld_data_msb_stgg_q[23..16]
    ld_data_msb_w0_g <= ld_data_msb_stgg_q[31..24]
    ld_data_msb_stgg_si <= lit(0, width: 32)
    dcache_alt_stgm_din <= cat(lsu_bist_rsel_way_e, dcache_alt_mx_sel_e)
    dcache_alt_mx_sel_m <= dcache_alt_stgm_q[0]
    dcache_alt_rsel_way_m <= dcache_alt_stgm_q[4..1]
    dcache_alt_stgm_si <= lit(0, width: 5)
    dcache_alt_stgg_din <= cat(dcache_alt_rsel_way_m, dcache_alt_mx_sel_m)
    dcache_alt_mx_sel_g <= dcache_alt_stgg_q[0]
    dcache_alt_rsel_way_g <= dcache_alt_stgg_q[4..1]
    dcache_alt_stgg_si <= lit(0, width: 5)
    ldst_size_stgg_din <= cat(signed_ldst_byte_m, signed_ldst_hw_m, signed_ldst_w_m)
    signed_ldst_w_g <= ldst_size_stgg_q[0]
    signed_ldst_hw_g <= ldst_size_stgg_q[1]
    signed_ldst_byte_g <= ldst_size_stgg_q[2]
    ldst_size_stgg_si <= lit(0, width: 3)
    morphed_addr_g <= stgg_morphadd_q
    stgg_morphadd_si <= lit(0, width: 8)
    stgg_mergesel_din <= cat(
      merge7_sel_byte0_m, merge7_sel_byte7_m, merge6_sel_byte1_m, merge6_sel_byte6_m,
      merge5_sel_byte2_m, merge5_sel_byte5_m, merge4_sel_byte3_m, merge4_sel_byte4_m,
      merge3_sel_byte0_m, merge3_sel_byte3_m, merge3_sel_byte4_m, merge3_sel_byte7_default_m,
      merge3_sel_byte_m, merge2_sel_byte1_m, merge2_sel_byte2_m, merge2_sel_byte5_m,
      merge2_sel_byte6_default_m, merge2_sel_byte_m, merge0_sel_byte0_m, merge0_sel_byte1_m,
      merge0_sel_byte2_m, merge0_sel_byte3_default_m, merge0_sel_byte4_m, merge0_sel_byte5_m,
      merge0_sel_byte6_m, merge0_sel_byte7_default_m, merge1_sel_byte0_m, merge1_sel_byte1_m,
      merge1_sel_byte2_m, merge1_sel_byte3_default_m, merge1_sel_byte4_m, merge1_sel_byte5_m,
      merge1_sel_byte6_m, merge1_sel_byte7_default_m, merge0_sel_byte_1h_m, merge1_sel_byte_1h_m,
      merge1_sel_byte_2h_m
    )
    merge1_sel_byte_2h <= stgg_mergesel_q[0]
    merge1_sel_byte_1h <= stgg_mergesel_q[1]
    merge0_sel_byte_1h <= stgg_mergesel_q[2]
    merge1_sel_byte7 <= stgg_mergesel_q[3]
    merge1_sel_byte6 <= stgg_mergesel_q[4]
    merge1_sel_byte5 <= stgg_mergesel_q[5]
    merge1_sel_byte4 <= stgg_mergesel_q[6]
    merge1_sel_byte3 <= stgg_mergesel_q[7]
    merge1_sel_byte2 <= stgg_mergesel_q[8]
    merge1_sel_byte1 <= stgg_mergesel_q[9]
    merge1_sel_byte0 <= stgg_mergesel_q[10]
    merge0_sel_byte7 <= stgg_mergesel_q[11]
    merge0_sel_byte6 <= stgg_mergesel_q[12]
    merge0_sel_byte5 <= stgg_mergesel_q[13]
    merge0_sel_byte4 <= stgg_mergesel_q[14]
    merge0_sel_byte3 <= stgg_mergesel_q[15]
    merge0_sel_byte2 <= stgg_mergesel_q[16]
    merge0_sel_byte1 <= stgg_mergesel_q[17]
    merge0_sel_byte0 <= stgg_mergesel_q[18]
    merge2_sel_byte <= stgg_mergesel_q[19]
    merge2_sel_byte6 <= stgg_mergesel_q[20]
    merge2_sel_byte5 <= stgg_mergesel_q[21]
    merge2_sel_byte2 <= stgg_mergesel_q[22]
    merge2_sel_byte1 <= stgg_mergesel_q[23]
    merge3_sel_byte <= stgg_mergesel_q[24]
    merge3_sel_byte7 <= stgg_mergesel_q[25]
    merge3_sel_byte4 <= stgg_mergesel_q[26]
    merge3_sel_byte3 <= stgg_mergesel_q[27]
    merge3_sel_byte0 <= stgg_mergesel_q[28]
    merge4_sel_byte4 <= stgg_mergesel_q[29]
    merge4_sel_byte3 <= stgg_mergesel_q[30]
    merge5_sel_byte5 <= stgg_mergesel_q[31]
    merge5_sel_byte2 <= stgg_mergesel_q[32]
    merge6_sel_byte6 <= stgg_mergesel_q[33]
    merge6_sel_byte1 <= stgg_mergesel_q[34]
    merge7_sel_byte7 <= stgg_mergesel_q[35]
    merge7_sel_byte0 <= stgg_mergesel_q[36]
    stgg_mergesel_si <= lit(0, width: 37)
    align_byte_7_0 <= mux(merge0_sel_byte_1h, align_byte0_1h, align_byte0_2h)
    _align_byte_15_8_15 = (mux(sign_extend_g[0], lit(255, width: 8), lit(0, width: 8)) | mux(merge1_sel_byte_1h, align_byte1_1h, lit(0, width: 8)))
    align_byte_15_8 <= (_align_byte_15_8_15 | mux(merge1_sel_byte_2h, align_byte1_2h, lit(0, width: 8)))
    align_byte_23_16 <= (mux(sign_extend_g[1], lit(255, width: 8), lit(0, width: 8)) | mux(merge2_sel_byte, align_byte2, lit(0, width: 8)))
    align_byte_31_24 <= (mux(sign_extend_g[2], lit(255, width: 8), lit(0, width: 8)) | mux(merge3_sel_byte, align_byte3, lit(0, width: 8)))
    _align_byte_39_32_16 = (mux(sign_extend_g[3], lit(255, width: 8), lit(0, width: 8)) | mux(merge4_sel_byte3, byte3, lit(0, width: 8)))
    align_byte_39_32 <= (_align_byte_39_32_16 | mux(merge4_sel_byte4, byte4, lit(0, width: 8)))
    _align_byte_47_40_17 = (mux(sign_extend_g[4], lit(255, width: 8), lit(0, width: 8)) | mux(merge5_sel_byte2, byte2, lit(0, width: 8)))
    align_byte_47_40 <= (_align_byte_47_40_17 | mux(merge5_sel_byte5, byte5, lit(0, width: 8)))
    _align_byte_55_48_18 = (mux(sign_extend_g[5], lit(255, width: 8), lit(0, width: 8)) | mux(merge6_sel_byte1, byte1, lit(0, width: 8)))
    align_byte_55_48 <= (_align_byte_55_48_18 | mux(merge6_sel_byte6, byte6, lit(0, width: 8)))
    _align_byte_63_56_19 = (mux(sign_extend_g[6], lit(255, width: 8), lit(0, width: 8)) | mux(merge7_sel_byte0, byte0, lit(0, width: 8)))
    align_byte_63_56 <= (_align_byte_63_56_19 | mux(merge7_sel_byte7, byte7, lit(0, width: 8)))
    align_byte <= cat(
      align_byte_63_56, align_byte_55_48, align_byte_47_40, align_byte_39_32, align_byte_31_24,
      align_byte_23_16, align_byte_15_8, align_byte_7_0
    )
    lsu_byp_byte_sign_extend_w0_0_0 <= (signed_ldst_byte_g & sign_bit_w0_g)
    lsu_byp_byte_sign_extend_w0_1_1 <= (signed_ldst_hw_g & sign_bit_w0_g)
    lsu_byp_byte_sign_extend_w0_2_2 <= lsu_byp_byte_sign_extend_w0_1_1
    lsu_byp_byte_sign_extend_w0_3_3 <= (signed_ldst_w_g & sign_bit_w0_g)
    lsu_byp_byte_sign_extend_w0_4_4 <= lsu_byp_byte_sign_extend_w0_3_3
    lsu_byp_byte_sign_extend_w0_5_5 <= lsu_byp_byte_sign_extend_w0_3_3
    lsu_byp_byte_sign_extend_w0_6_6 <= lsu_byp_byte_sign_extend_w0_3_3
    lsu_byp_byte_sign_extend_w0 <= cat(
      lsu_byp_byte_sign_extend_w0_6_6, lsu_byp_byte_sign_extend_w0_5_5,
      lsu_byp_byte_sign_extend_w0_4_4, lsu_byp_byte_sign_extend_w0_3_3,
      lsu_byp_byte_sign_extend_w0_2_2, lsu_byp_byte_sign_extend_w0_1_1,
      lsu_byp_byte_sign_extend_w0_0_0
    )
    lsu_byp_byte_sign_extend_w1_0_0 <= (signed_ldst_byte_g & sign_bit_w1_g)
    lsu_byp_byte_sign_extend_w1_1_1 <= (signed_ldst_hw_g & sign_bit_w1_g)
    lsu_byp_byte_sign_extend_w1_2_2 <= lsu_byp_byte_sign_extend_w1_1_1
    lsu_byp_byte_sign_extend_w1_3_3 <= (signed_ldst_w_g & sign_bit_w1_g)
    lsu_byp_byte_sign_extend_w1_4_4 <= lsu_byp_byte_sign_extend_w1_3_3
    lsu_byp_byte_sign_extend_w1_5_5 <= lsu_byp_byte_sign_extend_w1_3_3
    lsu_byp_byte_sign_extend_w1_6_6 <= lsu_byp_byte_sign_extend_w1_3_3
    lsu_byp_byte_sign_extend_w1 <= cat(
      lsu_byp_byte_sign_extend_w1_6_6, lsu_byp_byte_sign_extend_w1_5_5,
      lsu_byp_byte_sign_extend_w1_4_4, lsu_byp_byte_sign_extend_w1_3_3,
      lsu_byp_byte_sign_extend_w1_2_2, lsu_byp_byte_sign_extend_w1_1_1,
      lsu_byp_byte_sign_extend_w1_0_0
    )
    lsu_byp_byte_sign_extend_w2_0_0 <= (signed_ldst_byte_g & sign_bit_w2_g)
    lsu_byp_byte_sign_extend_w2_1_1 <= (signed_ldst_hw_g & sign_bit_w2_g)
    lsu_byp_byte_sign_extend_w2_2_2 <= lsu_byp_byte_sign_extend_w2_1_1
    lsu_byp_byte_sign_extend_w2_3_3 <= (signed_ldst_w_g & sign_bit_w2_g)
    lsu_byp_byte_sign_extend_w2_4_4 <= lsu_byp_byte_sign_extend_w2_3_3
    lsu_byp_byte_sign_extend_w2_5_5 <= lsu_byp_byte_sign_extend_w2_3_3
    lsu_byp_byte_sign_extend_w2_6_6 <= lsu_byp_byte_sign_extend_w2_3_3
    lsu_byp_byte_sign_extend_w2 <= cat(
      lsu_byp_byte_sign_extend_w2_6_6, lsu_byp_byte_sign_extend_w2_5_5,
      lsu_byp_byte_sign_extend_w2_4_4, lsu_byp_byte_sign_extend_w2_3_3,
      lsu_byp_byte_sign_extend_w2_2_2, lsu_byp_byte_sign_extend_w2_1_1,
      lsu_byp_byte_sign_extend_w2_0_0
    )
    lsu_byp_byte_sign_extend_w3_0_0 <= (signed_ldst_byte_g & sign_bit_w3_g)
    lsu_byp_byte_sign_extend_w3_1_1 <= (signed_ldst_hw_g & sign_bit_w3_g)
    lsu_byp_byte_sign_extend_w3_2_2 <= lsu_byp_byte_sign_extend_w3_1_1
    lsu_byp_byte_sign_extend_w3_3_3 <= (signed_ldst_w_g & sign_bit_w3_g)
    lsu_byp_byte_sign_extend_w3_4_4 <= lsu_byp_byte_sign_extend_w3_3_3
    lsu_byp_byte_sign_extend_w3_5_5 <= lsu_byp_byte_sign_extend_w3_3_3
    lsu_byp_byte_sign_extend_w3_6_6 <= lsu_byp_byte_sign_extend_w3_3_3
    lsu_byp_byte_sign_extend_w3 <= cat(
      lsu_byp_byte_sign_extend_w3_6_6, lsu_byp_byte_sign_extend_w3_5_5,
      lsu_byp_byte_sign_extend_w3_4_4, lsu_byp_byte_sign_extend_w3_3_3,
      lsu_byp_byte_sign_extend_w3_2_2, lsu_byp_byte_sign_extend_w3_1_1,
      lsu_byp_byte_sign_extend_w3_0_0
    )
    so <= lit(0, width: 1)
  end
end

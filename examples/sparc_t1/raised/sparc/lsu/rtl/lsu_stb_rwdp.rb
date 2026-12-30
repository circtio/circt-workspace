# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_stb_rwdp.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_stb_rwdp.v:38 (fixed configuration)
class LsuStbRwdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_stb_rwdp"
  end

  output :so
  output :stb_rdata_ramd_buf, width: 70
  output :stb_rdata_ramd_b74_buf
  output :lsu_stb_st_data_g, width: 64
  input :rclk
  input :si
  input :se
  input :rst_tri_en
  input :exu_lsu_rs3_data_e, width: 64
  input :lsu_stb_data_early_sel_e, width: 4
  input :lsu_stb_data_final_sel_m
  input :exu_lsu_rs2_data_e, width: 64
  input :lsu_st_sz_bhww_m
  input :lsu_st_sz_dw_m
  input :lsu_st_sz_bhw_m
  input :lsu_st_sz_wdw_m
  input :lsu_st_sz_b_m
  input :lsu_st_sz_w_m
  input :lsu_st_sz_hw_m
  input :lsu_st_sz_hww_m
  input :ffu_lsu_data, width: 64
  input :lsu_st_hw_le_g
  input :lsu_st_w_or_dbl_le_g
  input :lsu_st_x_le_g
  input :lsu_swap_sel_default_g
  input :lsu_swap_sel_default_byte_7_2_g
  input :stb_rdata_ramd, width: 70
  input :stb_rdata_ramd_b74

  wire :byte0, width: 8
  wire :byte1, width: 8
  wire :byte2, width: 8
  wire :byte3, width: 8
  wire :byte4, width: 8
  wire :byte5, width: 8
  wire :byte6, width: 8
  wire :byte7, width: 8
  wire :swap_byte0, width: 8
  wire :swap_byte1, width: 8
  wire :swap_byte2, width: 8
  wire :swap_byte3, width: 8
  wire :swap_byte4, width: 8
  wire :swap_byte5, width: 8
  wire :swap_byte6, width: 8
  wire :swap_byte7, width: 8
  wire :stb_st_data_g, width: 64
  wire :stb_st_data_early_e, width: 64
  wire :stb_st_data_early_m, width: 64
  wire :stb_st_data_final_m, width: 64
  wire :st_sz_bhww_g
  wire :st_sz_dw_g
  wire :st_sz_bhw_g
  wire :st_sz_wdw_g
  wire :st_sz_b_g
  wire :st_sz_w_g
  wire :st_sz_hw_g
  wire :st_sz_hww_g
  wire :clk
  wire :st_sz_b_g_sel
  wire :st_sz_hw_g_sel
  wire :st_sz_wdw_g_sel
  wire :st_sz_hww_g_sel
  wire :st_sz_dw_g_sel
  wire :st_sz_bhw_g_sel
  wire :st_sz_w_g_sel
  wire :stb_st_data_early_e_mx_dout, width: 64
  wire :stb_st_data_early_e_mx_in0, width: 64
  wire :stb_st_data_early_e_mx_in3, width: 64
  wire :stb_st_data_early_e_mx_sel0
  wire :stb_st_data_early_e_mx_sel1
  wire :stb_st_data_early_e_mx_sel2
  wire :stb_st_data_early_e_mx_sel3
  wire :stgm_rs2_q, width: 64
  wire :stgm_rs2_si, width: 64
  wire :stgg_rs2_q, width: 64
  wire :stgg_rs2_si, width: 64
  wire :stgm_sel_din, width: 8
  wire :stgm_sel_q, width: 8
  wire :stgm_sel_si, width: 8
  wire :swap_byte0_mx_dout, width: 8
  wire :swap_byte1_mx_dout, width: 8
  wire :swap_byte2_mx_dout, width: 8
  wire :swap_byte3_mx_dout, width: 8
  wire :swap_byte4_mx_dout, width: 8
  wire :swap_byte5_mx_dout, width: 8
  wire :swap_byte6_mx_dout, width: 8
  wire :swap_byte7_mx_dout, width: 8
  wire :rpl_byte3_mx_dout, width: 8
  wire :rpl_byte5_mx_dout, width: 8
  wire :rpl_byte6_mx_dout, width: 8
  wire :rpl_byte7_mx_dout, width: 8
  wire :lsu_stb_st_data_g_15_8, width: 8
  wire :lsu_stb_st_data_g_23_16, width: 8
  wire :lsu_stb_st_data_g_39_32, width: 8

  instance :stb_st_data_early_e_mx, Mux4ds160, SIZE: 64
  port [:stb_st_data_early_e_mx, :dout] => :stb_st_data_early_e_mx_dout
  port :stb_st_data_early_e_mx_in0 => [:stb_st_data_early_e_mx, :in0]
  port :exu_lsu_rs2_data_e => [:stb_st_data_early_e_mx, :in1]
  port :exu_lsu_rs3_data_e => [:stb_st_data_early_e_mx, :in2]
  port :stb_st_data_early_e_mx_in3 => [:stb_st_data_early_e_mx, :in3]
  port :stb_st_data_early_e_mx_sel0 => [:stb_st_data_early_e_mx, :sel0]
  port :stb_st_data_early_e_mx_sel1 => [:stb_st_data_early_e_mx, :sel1]
  port :stb_st_data_early_e_mx_sel2 => [:stb_st_data_early_e_mx, :sel2]
  port :stb_st_data_early_e_mx_sel3 => [:stb_st_data_early_e_mx, :sel3]

  instance :stgm_rs2, DffS79, SIZE: 64
  port :stb_st_data_early_e => [:stgm_rs2, :din]
  port :clk => [:stgm_rs2, :clk]
  port [:stgm_rs2, :q] => :stgm_rs2_q
  port :se => [:stgm_rs2, :se]
  port :stgm_rs2_si => [:stgm_rs2, :si]

  instance :stgg_rs2, DffS79, SIZE: 64
  port :stb_st_data_final_m => [:stgg_rs2, :din]
  port :clk => [:stgg_rs2, :clk]
  port [:stgg_rs2, :q] => :stgg_rs2_q
  port :se => [:stgg_rs2, :se]
  port :stgg_rs2_si => [:stgg_rs2, :si]

  instance :stgm_sel, DffS99, SIZE: 8
  port :stgm_sel_din => [:stgm_sel, :din]
  port :clk => [:stgm_sel, :clk]
  port [:stgm_sel, :q] => :stgm_sel_q
  port :se => [:stgm_sel, :se]
  port :stgm_sel_si => [:stgm_sel, :si]

  instance :swap_byte0_mx, Mux4ds139, SIZE: 8
  port [:swap_byte0_mx, :dout] => :swap_byte0_mx_dout
  port :byte0 => [:swap_byte0_mx, :in0]
  port :byte1 => [:swap_byte0_mx, :in1]
  port :byte3 => [:swap_byte0_mx, :in2]
  port :byte7 => [:swap_byte0_mx, :in3]
  port :lsu_swap_sel_default_g => [:swap_byte0_mx, :sel0]
  port :lsu_st_hw_le_g => [:swap_byte0_mx, :sel1]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte0_mx, :sel2]
  port :lsu_st_x_le_g => [:swap_byte0_mx, :sel3]

  instance :swap_byte1_mx, Mux4ds139, SIZE: 8
  port [:swap_byte1_mx, :dout] => :swap_byte1_mx_dout
  port :byte1 => [:swap_byte1_mx, :in0]
  port :byte0 => [:swap_byte1_mx, :in1]
  port :byte2 => [:swap_byte1_mx, :in2]
  port :byte6 => [:swap_byte1_mx, :in3]
  port :lsu_swap_sel_default_g => [:swap_byte1_mx, :sel0]
  port :lsu_st_hw_le_g => [:swap_byte1_mx, :sel1]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte1_mx, :sel2]
  port :lsu_st_x_le_g => [:swap_byte1_mx, :sel3]

  instance :swap_byte2_mx, Mux3ds313, SIZE: 8
  port [:swap_byte2_mx, :dout] => :swap_byte2_mx_dout
  port :byte2 => [:swap_byte2_mx, :in0]
  port :byte1 => [:swap_byte2_mx, :in1]
  port :byte5 => [:swap_byte2_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte2_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte2_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte2_mx, :sel2]

  instance :swap_byte3_mx, Mux3ds313, SIZE: 8
  port [:swap_byte3_mx, :dout] => :swap_byte3_mx_dout
  port :byte3 => [:swap_byte3_mx, :in0]
  port :byte0 => [:swap_byte3_mx, :in1]
  port :byte4 => [:swap_byte3_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte3_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte3_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte3_mx, :sel2]

  instance :swap_byte4_mx, Mux3ds313, SIZE: 8
  port [:swap_byte4_mx, :dout] => :swap_byte4_mx_dout
  port :byte4 => [:swap_byte4_mx, :in0]
  port :byte7 => [:swap_byte4_mx, :in1]
  port :byte3 => [:swap_byte4_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte4_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte4_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte4_mx, :sel2]

  instance :swap_byte5_mx, Mux3ds313, SIZE: 8
  port [:swap_byte5_mx, :dout] => :swap_byte5_mx_dout
  port :byte5 => [:swap_byte5_mx, :in0]
  port :byte6 => [:swap_byte5_mx, :in1]
  port :byte2 => [:swap_byte5_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte5_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte5_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte5_mx, :sel2]

  instance :swap_byte6_mx, Mux3ds313, SIZE: 8
  port [:swap_byte6_mx, :dout] => :swap_byte6_mx_dout
  port :byte6 => [:swap_byte6_mx, :in0]
  port :byte5 => [:swap_byte6_mx, :in1]
  port :byte1 => [:swap_byte6_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte6_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte6_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte6_mx, :sel2]

  instance :swap_byte7_mx, Mux3ds313, SIZE: 8
  port [:swap_byte7_mx, :dout] => :swap_byte7_mx_dout
  port :byte7 => [:swap_byte7_mx, :in0]
  port :byte4 => [:swap_byte7_mx, :in1]
  port :byte0 => [:swap_byte7_mx, :in2]
  port :lsu_swap_sel_default_byte_7_2_g => [:swap_byte7_mx, :sel0]
  port :lsu_st_w_or_dbl_le_g => [:swap_byte7_mx, :sel1]
  port :lsu_st_x_le_g => [:swap_byte7_mx, :sel2]

  instance :rpl_byte3_mx, Mux3ds313, SIZE: 8
  port [:rpl_byte3_mx, :dout] => :rpl_byte3_mx_dout
  port :swap_byte0 => [:rpl_byte3_mx, :in0]
  port :swap_byte1 => [:rpl_byte3_mx, :in1]
  port :swap_byte3 => [:rpl_byte3_mx, :in2]
  port :st_sz_b_g_sel => [:rpl_byte3_mx, :sel0]
  port :st_sz_hw_g_sel => [:rpl_byte3_mx, :sel1]
  port :st_sz_wdw_g_sel => [:rpl_byte3_mx, :sel2]

  instance :rpl_byte5_mx, Mux3ds313, SIZE: 8
  port [:rpl_byte5_mx, :dout] => :rpl_byte5_mx_dout
  port :swap_byte0 => [:rpl_byte5_mx, :in0]
  port :swap_byte1 => [:rpl_byte5_mx, :in1]
  port :swap_byte5 => [:rpl_byte5_mx, :in2]
  port :st_sz_b_g_sel => [:rpl_byte5_mx, :sel0]
  port :st_sz_hww_g_sel => [:rpl_byte5_mx, :sel1]
  port :st_sz_dw_g_sel => [:rpl_byte5_mx, :sel2]

  instance :rpl_byte6_mx, Mux3ds313, SIZE: 8
  port [:rpl_byte6_mx, :dout] => :rpl_byte6_mx_dout
  port :swap_byte0 => [:rpl_byte6_mx, :in0]
  port :swap_byte2 => [:rpl_byte6_mx, :in1]
  port :swap_byte6 => [:rpl_byte6_mx, :in2]
  port :st_sz_bhw_g_sel => [:rpl_byte6_mx, :sel0]
  port :st_sz_w_g_sel => [:rpl_byte6_mx, :sel1]
  port :st_sz_dw_g_sel => [:rpl_byte6_mx, :sel2]

  instance :rpl_byte7_mx, Mux4ds139, SIZE: 8
  port [:rpl_byte7_mx, :dout] => :rpl_byte7_mx_dout
  port :swap_byte0 => [:rpl_byte7_mx, :in0]
  port :swap_byte1 => [:rpl_byte7_mx, :in1]
  port :swap_byte3 => [:rpl_byte7_mx, :in2]
  port :swap_byte7 => [:rpl_byte7_mx, :in3]
  port :st_sz_b_g_sel => [:rpl_byte7_mx, :sel0]
  port :st_sz_hw_g_sel => [:rpl_byte7_mx, :sel1]
  port :st_sz_w_g_sel => [:rpl_byte7_mx, :sel2]
  port :st_sz_dw_g_sel => [:rpl_byte7_mx, :sel3]

  behavior do
    clk <= rclk
    stb_st_data_final_m <= mux(lsu_stb_data_final_sel_m, stb_st_data_early_m, ffu_lsu_data)
    byte0 <= stb_st_data_g[7..0]
    byte1 <= stb_st_data_g[15..8]
    byte2 <= stb_st_data_g[23..16]
    byte3 <= stb_st_data_g[31..24]
    byte4 <= stb_st_data_g[39..32]
    byte5 <= stb_st_data_g[47..40]
    byte6 <= stb_st_data_g[55..48]
    byte7 <= stb_st_data_g[63..56]
    st_sz_b_g_sel <= (st_sz_b_g & (~rst_tri_en))
    st_sz_hw_g_sel <= (st_sz_hw_g & (~rst_tri_en))
    st_sz_wdw_g_sel <= (st_sz_wdw_g | rst_tri_en)
    st_sz_hww_g_sel <= (st_sz_hww_g & (~rst_tri_en))
    st_sz_dw_g_sel <= (st_sz_dw_g | rst_tri_en)
    st_sz_bhw_g_sel <= (st_sz_bhw_g & (~rst_tri_en))
    st_sz_w_g_sel <= (st_sz_w_g & (~rst_tri_en))
    stb_rdata_ramd_buf <= stb_rdata_ramd
    stb_rdata_ramd_b74_buf <= stb_rdata_ramd_b74
    stb_st_data_early_e <= stb_st_data_early_e_mx_dout
    stb_st_data_early_e_mx_in0 <= lit(0xffffffffffffffff, width: 64)
    stb_st_data_early_e_mx_in3 <= cat(exu_lsu_rs2_data_e[31..0], exu_lsu_rs3_data_e[31..0])
    stb_st_data_early_e_mx_sel0 <= lsu_stb_data_early_sel_e[0]
    stb_st_data_early_e_mx_sel1 <= lsu_stb_data_early_sel_e[1]
    stb_st_data_early_e_mx_sel2 <= lsu_stb_data_early_sel_e[2]
    stb_st_data_early_e_mx_sel3 <= lsu_stb_data_early_sel_e[3]
    stb_st_data_early_m <= stgm_rs2_q
    stgm_rs2_si <= lit(0, width: 64)
    stb_st_data_g <= stgg_rs2_q
    stgg_rs2_si <= lit(0, width: 64)
    stgm_sel_din <= cat(
      lsu_st_sz_bhww_m, lsu_st_sz_dw_m, lsu_st_sz_bhw_m, lsu_st_sz_wdw_m, lsu_st_sz_b_m,
      lsu_st_sz_w_m, lsu_st_sz_hw_m, lsu_st_sz_hww_m
    )
    st_sz_hww_g <= stgm_sel_q[0]
    st_sz_hw_g <= stgm_sel_q[1]
    st_sz_w_g <= stgm_sel_q[2]
    st_sz_b_g <= stgm_sel_q[3]
    st_sz_wdw_g <= stgm_sel_q[4]
    st_sz_bhw_g <= stgm_sel_q[5]
    st_sz_dw_g <= stgm_sel_q[6]
    st_sz_bhww_g <= stgm_sel_q[7]
    stgm_sel_si <= lit(0, width: 8)
    swap_byte0 <= swap_byte0_mx_dout
    swap_byte1 <= swap_byte1_mx_dout
    swap_byte2 <= swap_byte2_mx_dout
    swap_byte3 <= swap_byte3_mx_dout
    swap_byte4 <= swap_byte4_mx_dout
    swap_byte5 <= swap_byte5_mx_dout
    swap_byte6 <= swap_byte6_mx_dout
    swap_byte7 <= swap_byte7_mx_dout
    lsu_stb_st_data_g_15_8 <= mux(st_sz_b_g, swap_byte0, swap_byte1)
    lsu_stb_st_data_g_23_16 <= mux(st_sz_bhw_g, swap_byte0, swap_byte2)
    lsu_stb_st_data_g_39_32 <= mux(st_sz_bhww_g, swap_byte0, swap_byte4)
    lsu_stb_st_data_g <= cat(
      rpl_byte7_mx_dout, rpl_byte6_mx_dout, rpl_byte5_mx_dout, lsu_stb_st_data_g_39_32,
      rpl_byte3_mx_dout, lsu_stb_st_data_g_23_16, lsu_stb_st_data_g_15_8, swap_byte0
    )
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_lsurpt1.v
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

# design/sys/iop/sparc/spu/rtl/spu_lsurpt1.v:23 (fixed configuration)
class SpuLsurpt1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_lsurpt1"
  end

  output :so
  output :spu_lsu_ldxa_data_w2, width: 64
  output :spu_lsu_ldxa_data_vld_w2
  output :spu_lsu_ldxa_tid_w2, width: 2
  output :spu_lsu_ldst_pckt, width: 123
  output :spu_lsurpt1_rs3_data_g2, width: 64
  output :spu_lsu_ldxa_illgl_va_w2
  output :spu_lsurpt1_stb_empty, width: 4
  output :spu_lsurpt_cpx_data_out, width: 135
  output :spu_ifu_ttype_tid_w2, width: 2
  output :spu_lsu_unc_error_w2
  output :spu_ifu_err_addr_w2, width: 36
  output :spu_lsu_stxa_ack_tid, width: 2
  input :spu_ctl_ldxa_illgl_va_w
  input :spu_madp_ldxa_data, width: 64
  input :spu_ldstreq_pcx, width: 123
  input :spu_ctl_ldxa_data_vld_w2
  input :spu_ctl_ldxa_tid_w2, width: 2
  input :exu_lsu_rs3_data_e, width: 64
  input :lsu_spu_stb_empty, width: 4
  input :spu_lsurpt_cpx_data_in, width: 135
  input :spu_wen_pcx_wen
  input :spu_wen_pcx_7170_sel
  input :spu_ifu_ttype_tid_w, width: 2
  input :spu_lsu_unc_error_w
  input :spu_lsu_stxa_ack_tid_ctl, width: 2
  input :si
  input :se
  input :reset_l
  input :rclk

  wire :spu_ldstreq_pcx_q, width: 2
  wire :reset
  wire :spu_lsurpt1_rs3_data_m, width: 64
  wire :spu_lsurpt1_rs3_data_g, width: 64
  wire :pcx_ff_din, width: 121
  wire :pcx_ff_q, width: 121
  wire :pcx_ff_se
  wire :pcx_ff_si, width: 121
  wire :pcx_7170_ff_din, width: 2
  wire :pcx_7170_ff_q, width: 2
  wire :pcx_7170_ff_se
  wire :pcx_7170_ff_si, width: 2
  wire :pcx_7170_mx_dout, width: 2
  wire :pcx_7170_mx_in1, width: 2
  wire :ldxa_data_ff_q, width: 64
  wire :ldxa_data_ff_se
  wire :ldxa_data_ff_si, width: 64
  wire :ldxa_tid_ff_q, width: 2
  wire :ldxa_tid_ff_se
  wire :ldxa_tid_ff_si, width: 2
  wire :ldxa_vld_ff_se
  wire :ldxa_vld_ff_si
  wire :illgl_va_ff_se
  wire :illgl_va_ff_si
  wire :exu_rs3_data_e_ff_q, width: 64
  wire :exu_rs3_data_e_ff_se
  wire :exu_rs3_data_e_ff_si, width: 64
  wire :spu_rs3_data_m_ff_q, width: 64
  wire :spu_rs3_data_m_ff_se
  wire :spu_rs3_data_m_ff_si, width: 64
  wire :spu_rs3_data_g_ff_q, width: 64
  wire :spu_rs3_data_g_ff_se
  wire :spu_rs3_data_g_ff_si, width: 64
  wire :lsu_spu_stb_empty_ff_q, width: 4
  wire :lsu_spu_stb_empty_ff_se
  wire :lsu_spu_stb_empty_ff_si, width: 4
  wire :spu_ifu_ttype_tid_w2_ff_q, width: 2
  wire :spu_ifu_ttype_tid_w2_ff_si, width: 2
  wire :spu_lsu_unc_error_w2_ff_si
  wire :spu_lsu_stxa_ack_tid_ff_q, width: 2
  wire :spu_lsu_stxa_ack_tid_ff_si, width: 2
  wire :spu_ifu_err_addr_w2_1_0, width: 2
  wire :spu_ifu_err_addr_w2_3_2, width: 2
  wire :spu_ifu_err_addr_w2_35_4, width: 32
  wire :spu_lsu_ldst_pckt_69_0, width: 70
  wire :spu_lsu_ldst_pckt_122_72, width: 51

  instance :pcx_ff, DffeS387, SIZE: 121
  port :pcx_ff_din => [:pcx_ff, :din]
  port :spu_wen_pcx_wen => [:pcx_ff, :en]
  port :rclk => [:pcx_ff, :clk]
  port [:pcx_ff, :q] => :pcx_ff_q
  port :pcx_ff_se => [:pcx_ff, :se]
  port :pcx_ff_si => [:pcx_ff, :si]

  instance :pcx_7170_ff, DffeS166, SIZE: 2
  port :pcx_7170_ff_din => [:pcx_7170_ff, :din]
  port :spu_wen_pcx_wen => [:pcx_7170_ff, :en]
  port :rclk => [:pcx_7170_ff, :clk]
  port [:pcx_7170_ff, :q] => :pcx_7170_ff_q
  port :pcx_7170_ff_se => [:pcx_7170_ff, :se]
  port :pcx_7170_ff_si => [:pcx_7170_ff, :si]

  instance :pcx_7170_mx, DpMux2es269, SIZE: 2
  port [:pcx_7170_mx, :dout] => :pcx_7170_mx_dout
  port :spu_ldstreq_pcx_q => [:pcx_7170_mx, :in0]
  port :pcx_7170_mx_in1 => [:pcx_7170_mx, :in1]
  port :spu_wen_pcx_7170_sel => [:pcx_7170_mx, :sel]

  instance :ldxa_data_ff, DffS79, SIZE: 64
  port :spu_madp_ldxa_data => [:ldxa_data_ff, :din]
  port :rclk => [:ldxa_data_ff, :clk]
  port [:ldxa_data_ff, :q] => :ldxa_data_ff_q
  port :ldxa_data_ff_se => [:ldxa_data_ff, :se]
  port :ldxa_data_ff_si => [:ldxa_data_ff, :si]

  instance :ldxa_tid_ff, DffS76, SIZE: 2
  port :spu_ctl_ldxa_tid_w2 => [:ldxa_tid_ff, :din]
  port :rclk => [:ldxa_tid_ff, :clk]
  port [:ldxa_tid_ff, :q] => :ldxa_tid_ff_q
  port :ldxa_tid_ff_se => [:ldxa_tid_ff, :se]
  port :ldxa_tid_ff_si => [:ldxa_tid_ff, :si]

  instance :ldxa_vld_ff, DffrS246, SIZE: 1
  port :spu_ctl_ldxa_data_vld_w2 => [:ldxa_vld_ff, :din]
  port :rclk => [:ldxa_vld_ff, :clk]
  port :reset => [:ldxa_vld_ff, :rst]
  port [:ldxa_vld_ff, :q] => :spu_lsu_ldxa_data_vld_w2
  port :ldxa_vld_ff_se => [:ldxa_vld_ff, :se]
  port :ldxa_vld_ff_si => [:ldxa_vld_ff, :si]

  instance :illgl_va_ff, DffrS246, SIZE: 1
  port :spu_ctl_ldxa_illgl_va_w => [:illgl_va_ff, :din]
  port :rclk => [:illgl_va_ff, :clk]
  port :reset => [:illgl_va_ff, :rst]
  port [:illgl_va_ff, :q] => :spu_lsu_ldxa_illgl_va_w2
  port :illgl_va_ff_se => [:illgl_va_ff, :se]
  port :illgl_va_ff_si => [:illgl_va_ff, :si]

  instance :exu_rs3_data_e_ff, DffS79, SIZE: 64
  port :exu_lsu_rs3_data_e => [:exu_rs3_data_e_ff, :din]
  port :rclk => [:exu_rs3_data_e_ff, :clk]
  port [:exu_rs3_data_e_ff, :q] => :exu_rs3_data_e_ff_q
  port :exu_rs3_data_e_ff_se => [:exu_rs3_data_e_ff, :se]
  port :exu_rs3_data_e_ff_si => [:exu_rs3_data_e_ff, :si]

  instance :spu_rs3_data_m_ff, DffS79, SIZE: 64
  port :spu_lsurpt1_rs3_data_m => [:spu_rs3_data_m_ff, :din]
  port :rclk => [:spu_rs3_data_m_ff, :clk]
  port [:spu_rs3_data_m_ff, :q] => :spu_rs3_data_m_ff_q
  port :spu_rs3_data_m_ff_se => [:spu_rs3_data_m_ff, :se]
  port :spu_rs3_data_m_ff_si => [:spu_rs3_data_m_ff, :si]

  instance :spu_rs3_data_g_ff, DffS79, SIZE: 64
  port :spu_lsurpt1_rs3_data_g => [:spu_rs3_data_g_ff, :din]
  port :rclk => [:spu_rs3_data_g_ff, :clk]
  port [:spu_rs3_data_g_ff, :q] => :spu_rs3_data_g_ff_q
  port :spu_rs3_data_g_ff_se => [:spu_rs3_data_g_ff, :se]
  port :spu_rs3_data_g_ff_si => [:spu_rs3_data_g_ff, :si]

  instance :lsu_spu_stb_empty_ff, DffS73, SIZE: 4
  port :lsu_spu_stb_empty => [:lsu_spu_stb_empty_ff, :din]
  port :rclk => [:lsu_spu_stb_empty_ff, :clk]
  port [:lsu_spu_stb_empty_ff, :q] => :lsu_spu_stb_empty_ff_q
  port :lsu_spu_stb_empty_ff_se => [:lsu_spu_stb_empty_ff, :se]
  port :lsu_spu_stb_empty_ff_si => [:lsu_spu_stb_empty_ff, :si]

  instance :spu_ifu_ttype_tid_w2_ff, DffS76, SIZE: 2
  port :spu_ifu_ttype_tid_w => [:spu_ifu_ttype_tid_w2_ff, :din]
  port :rclk => [:spu_ifu_ttype_tid_w2_ff, :clk]
  port [:spu_ifu_ttype_tid_w2_ff, :q] => :spu_ifu_ttype_tid_w2_ff_q
  port :se => [:spu_ifu_ttype_tid_w2_ff, :se]
  port :spu_ifu_ttype_tid_w2_ff_si => [:spu_ifu_ttype_tid_w2_ff, :si]

  instance :spu_lsu_unc_error_w2_ff, DffS0, SIZE: 1
  port :spu_lsu_unc_error_w => [:spu_lsu_unc_error_w2_ff, :din]
  port :rclk => [:spu_lsu_unc_error_w2_ff, :clk]
  port [:spu_lsu_unc_error_w2_ff, :q] => :spu_lsu_unc_error_w2
  port :se => [:spu_lsu_unc_error_w2_ff, :se]
  port :spu_lsu_unc_error_w2_ff_si => [:spu_lsu_unc_error_w2_ff, :si]

  instance :spu_lsu_stxa_ack_tid_ff, DffS76, SIZE: 2
  port :spu_lsu_stxa_ack_tid_ctl => [:spu_lsu_stxa_ack_tid_ff, :din]
  port :rclk => [:spu_lsu_stxa_ack_tid_ff, :clk]
  port [:spu_lsu_stxa_ack_tid_ff, :q] => :spu_lsu_stxa_ack_tid_ff_q
  port :se => [:spu_lsu_stxa_ack_tid_ff, :se]
  port :spu_lsu_stxa_ack_tid_ff_si => [:spu_lsu_stxa_ack_tid_ff, :si]

  behavior do
    reset <= (~reset_l)
    spu_lsurpt_cpx_data_out <= spu_lsurpt_cpx_data_in
    pcx_ff_din <= cat(spu_ldstreq_pcx[122..72], spu_ldstreq_pcx[69..0])
    pcx_ff_se <= lit(0, width: 1)
    pcx_ff_si <= lit(0, width: 121)
    pcx_7170_ff_din <= spu_ldstreq_pcx[71..70]
    spu_ldstreq_pcx_q <= pcx_7170_ff_q
    pcx_7170_ff_se <= lit(0, width: 1)
    pcx_7170_ff_si <= lit(0, width: 2)
    pcx_7170_mx_in1 <= spu_ldstreq_pcx[71..70]
    spu_lsu_ldxa_data_w2 <= ldxa_data_ff_q
    ldxa_data_ff_se <= lit(0, width: 1)
    ldxa_data_ff_si <= lit(0, width: 64)
    spu_lsu_ldxa_tid_w2 <= ldxa_tid_ff_q
    ldxa_tid_ff_se <= lit(0, width: 1)
    ldxa_tid_ff_si <= lit(0, width: 2)
    ldxa_vld_ff_se <= lit(0, width: 1)
    ldxa_vld_ff_si <= lit(0, width: 1)
    illgl_va_ff_se <= lit(0, width: 1)
    illgl_va_ff_si <= lit(0, width: 1)
    spu_lsurpt1_rs3_data_m <= exu_rs3_data_e_ff_q
    exu_rs3_data_e_ff_se <= lit(0, width: 1)
    exu_rs3_data_e_ff_si <= lit(0, width: 64)
    spu_lsurpt1_rs3_data_g <= spu_rs3_data_m_ff_q
    spu_rs3_data_m_ff_se <= lit(0, width: 1)
    spu_rs3_data_m_ff_si <= lit(0, width: 64)
    spu_lsurpt1_rs3_data_g2 <= spu_rs3_data_g_ff_q
    spu_rs3_data_g_ff_se <= lit(0, width: 1)
    spu_rs3_data_g_ff_si <= lit(0, width: 64)
    spu_lsurpt1_stb_empty <= lsu_spu_stb_empty_ff_q
    lsu_spu_stb_empty_ff_se <= lit(0, width: 1)
    lsu_spu_stb_empty_ff_si <= lit(0, width: 4)
    spu_ifu_ttype_tid_w2 <= spu_ifu_ttype_tid_w2_ff_q
    spu_ifu_ttype_tid_w2_ff_si <= lit(0, width: 2)
    spu_lsu_unc_error_w2_ff_si <= lit(0, width: 1)
    spu_lsu_stxa_ack_tid <= spu_lsu_stxa_ack_tid_ff_q
    spu_lsu_stxa_ack_tid_ff_si <= lit(0, width: 2)
    spu_ifu_err_addr_w2_1_0 <= spu_ldstreq_pcx[69..68]
    spu_ifu_err_addr_w2_3_2 <= spu_ldstreq_pcx[71..70]
    spu_ifu_err_addr_w2_35_4 <= spu_ldstreq_pcx[103..72]
    spu_ifu_err_addr_w2 <= cat(spu_ifu_err_addr_w2_35_4, spu_ifu_err_addr_w2_3_2, spu_ifu_err_addr_w2_1_0)
    spu_lsu_ldst_pckt_69_0 <= pcx_ff_q[69..0]
    spu_lsu_ldst_pckt_122_72 <= pcx_ff_q[120..70]
    spu_lsu_ldst_pckt <= cat(spu_lsu_ldst_pckt_122_72, pcx_7170_mx_dout, spu_lsu_ldst_pckt_69_0)
    so <= lit(0, width: 1)
  end
end

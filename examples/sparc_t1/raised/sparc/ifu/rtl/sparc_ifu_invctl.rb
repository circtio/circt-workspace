# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_invctl.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_invctl.v:36 (fixed configuration)
class SparcIfuInvctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_invctl"
  end

  output :so
  output :inv_ifc_inv_pending
  output :ifq_icv_wrindex_bf, width: 7
  output :ifq_icv_wren_bf, width: 16
  output :ifq_ict_dec_wrway_bf, width: 4
  output :ifq_fcl_invreq_bf
  output :ifq_erb_asiway_f, width: 2
  input :rclk
  input :se
  input :si
  input :const_cpuid, width: 3
  input :mbist_icache_write
  input :lsu_ifu_ld_icache_index, width: 7
  input :lsu_ifu_ld_pcxpkt_vld
  input :lsu_ifu_ld_pcxpkt_tid, width: 2
  input :ifc_inv_ifqadv_i2
  input :ifc_inv_asireq_i2
  input :ifq_icd_index_bf, width: 7
  input :ifd_inv_ifqop_i2, width: 145
  input :ifd_inv_wrway_i2, width: 2

  wire :cpu_sel, width: 4
  wire :invcpu21_sel_i2, width: 4
  wire :invcpu0_sel_i2
  wire :inv_vec0, width: 2
  wire :inv_vec1, width: 2
  wire :inv_way0_p1_i2, width: 2
  wire :inv_way0_p0_i2, width: 2
  wire :inv_way1_p1_i2, width: 2
  wire :inv_way1_p0_i2, width: 2
  wire :invwd0_way_i2, width: 2
  wire :invwd1_way_i2, width: 2
  wire :inv0_way_i2, width: 2
  wire :inv1_way_i2, width: 2
  wire :asi_way_f, width: 2
  wire :word0_inv_i2
  wire :word1_inv_i2
  wire :ldinv_i2
  wire :ldpkt_i2
  wire :evpkt_i2
  wire :stpkt_i2
  wire :strmack_i2
  wire :imissrtn_i2
  wire :invreq_i2
  wire :invalidate_i2
  wire :invalidate_f
  wire :invall_i2
  wire :invpa5_i2
  wire :cpxthrid_i2, width: 2
  wire :dcpxthr_i2, width: 4
  wire :ldinv_way_i2, width: 2
  wire :w0_way_i2, width: 2
  wire :w1_way_i2, width: 2
  wire :w0_way_f, width: 2
  wire :w1_way_f, width: 2
  wire :pick_wr
  wire :icv_wrreq_i2
  wire :wrt_en_wd_i2, width: 4
  wire :wrt_en_wd_bf, width: 4
  wire :wrt_en_wd_f, width: 4
  wire :w0_dec_way_i2, width: 4
  wire :w1_dec_way_i2, width: 4
  wire :dec_wrway, width: 4
  wire :icvidx_sel_wr_i2
  wire :icvidx_sel_ld_i2
  wire :icvidx_sel_inv_i2
  wire :wren_i2, width: 16
  wire :inv_addr_i2, width: 6
  wire :icaddr_i2, width: 7
  wire :missaddr5_i2
  wire :missaddr6_i2
  wire :ldthr, width: 4
  wire :ldidx_sel_new, width: 4
  wire :ldinv_addr_i2, width: 7
  wire :ldindex0, width: 7
  wire :ldindex1, width: 7
  wire :ldindex2, width: 7
  wire :ldindex3, width: 7
  wire :ldindex0_nxt, width: 7
  wire :ldindex1_nxt, width: 7
  wire :ldindex2_nxt, width: 7
  wire :ldindex3_nxt, width: 7
  wire :clk
  wire :v0p0_mux_dout
  wire :v0p0_mux_in0
  wire :v0p0_mux_in1
  wire :v0p0_mux_in2
  wire :v0p0_mux_in3
  wire :v0p0_mux_sel0
  wire :v0p0_mux_sel1
  wire :v0p0_mux_sel2
  wire :v0p0_mux_sel3
  wire :w0p0_mux_dout, width: 2
  wire :w0p0_mux_in0, width: 2
  wire :w0p0_mux_in1, width: 2
  wire :w0p0_mux_in2, width: 2
  wire :w0p0_mux_in3, width: 2
  wire :w0p0_mux_sel0
  wire :w0p0_mux_sel1
  wire :w0p0_mux_sel2
  wire :w0p0_mux_sel3
  wire :v0p1_mux_dout
  wire :v0p1_mux_in0
  wire :v0p1_mux_in1
  wire :v0p1_mux_in2
  wire :v0p1_mux_in3
  wire :v0p1_mux_sel0
  wire :v0p1_mux_sel1
  wire :v0p1_mux_sel2
  wire :v0p1_mux_sel3
  wire :w0p1_mux_dout, width: 2
  wire :w0p1_mux_in0, width: 2
  wire :w0p1_mux_in1, width: 2
  wire :w0p1_mux_in2, width: 2
  wire :w0p1_mux_in3, width: 2
  wire :w0p1_mux_sel0
  wire :w0p1_mux_sel1
  wire :w0p1_mux_sel2
  wire :w0p1_mux_sel3
  wire :v1p0_mux_dout
  wire :v1p0_mux_in0
  wire :v1p0_mux_in1
  wire :v1p0_mux_in2
  wire :v1p0_mux_in3
  wire :v1p0_mux_sel0
  wire :v1p0_mux_sel1
  wire :v1p0_mux_sel2
  wire :v1p0_mux_sel3
  wire :w1p0_mux_dout, width: 2
  wire :w1p0_mux_in0, width: 2
  wire :w1p0_mux_in1, width: 2
  wire :w1p0_mux_in2, width: 2
  wire :w1p0_mux_in3, width: 2
  wire :w1p0_mux_sel0
  wire :w1p0_mux_sel1
  wire :w1p0_mux_sel2
  wire :w1p0_mux_sel3
  wire :inv_v1p1_mux_dout
  wire :inv_v1p1_mux_in0
  wire :inv_v1p1_mux_in1
  wire :inv_v1p1_mux_in2
  wire :inv_v1p1_mux_in3
  wire :inv_v1p1_mux_sel0
  wire :inv_v1p1_mux_sel1
  wire :inv_v1p1_mux_sel2
  wire :inv_v1p1_mux_sel3
  wire :w1p1_mux_dout, width: 2
  wire :w1p1_mux_in0, width: 2
  wire :w1p1_mux_in1, width: 2
  wire :w1p1_mux_in2, width: 2
  wire :w1p1_mux_in3, width: 2
  wire :w1p1_mux_sel0
  wire :w1p1_mux_sel1
  wire :w1p1_mux_sel2
  wire :w1p1_mux_sel3
  wire :asiwayf_reg_si, width: 2
  wire :wrway_reg_din, width: 4
  wire :wrway_reg_q, width: 4
  wire :wrway_reg_si, width: 4
  wire :wrten_reg_si, width: 4
  wire :invf_mux_sel0
  wire :invf_ff_si
  wire :ldix0_reg_si, width: 7
  wire :ldix1_reg_si, width: 7
  wire :ldix2_reg_si, width: 7
  wire :ldix3_reg_si, width: 7
  wire :ldinv_mux_sel0
  wire :ldinv_mux_sel1
  wire :ldinv_mux_sel2
  wire :ldinv_mux_sel3
  wire :icv_idx_mux_dout, width: 7
  wire :icv_idx_mux_in1, width: 7
  wire :cpu_sel_0_0
  wire :cpu_sel_1_1
  wire :cpu_sel_2_2
  wire :cpu_sel_3_3
  wire :dcpxthr_i2_0_0
  wire :dcpxthr_i2_1_1
  wire :dcpxthr_i2_2_2
  wire :dcpxthr_i2_3_3
  wire :dec_wrway_0_0
  wire :dec_wrway_1_1
  wire :dec_wrway_2_2
  wire :dec_wrway_3_3
  wire :w0_dec_way_i2_0_0
  wire :w0_dec_way_i2_1_1
  wire :w0_dec_way_i2_2_2
  wire :w0_dec_way_i2_3_3
  wire :w1_dec_way_i2_0_0
  wire :w1_dec_way_i2_1_1
  wire :w1_dec_way_i2_2_2
  wire :w1_dec_way_i2_3_3
  wire :wrt_en_wd_i2_0_0
  wire :wrt_en_wd_i2_1_1
  wire :wrt_en_wd_i2_2_2
  wire :wrt_en_wd_i2_3_3
  wire :wren_i2_3_0, width: 4
  wire :wren_i2_7_4, width: 4
  wire :wren_i2_11_8, width: 4
  wire :wren_i2_15_12, width: 4
  wire :ldthr_0_0
  wire :ldthr_1_1
  wire :ldthr_2_2
  wire :ldthr_3_3

  instance :v0p0_mux, Mux4ds272, SIZE: 1
  port [:v0p0_mux, :dout] => :v0p0_mux_dout
  port :v0p0_mux_in0 => [:v0p0_mux, :in0]
  port :v0p0_mux_in1 => [:v0p0_mux, :in1]
  port :v0p0_mux_in2 => [:v0p0_mux, :in2]
  port :v0p0_mux_in3 => [:v0p0_mux, :in3]
  port :v0p0_mux_sel0 => [:v0p0_mux, :sel0]
  port :v0p0_mux_sel1 => [:v0p0_mux, :sel1]
  port :v0p0_mux_sel2 => [:v0p0_mux, :sel2]
  port :v0p0_mux_sel3 => [:v0p0_mux, :sel3]

  instance :w0p0_mux, Mux4ds90, SIZE: 2
  port [:w0p0_mux, :dout] => :w0p0_mux_dout
  port :w0p0_mux_in0 => [:w0p0_mux, :in0]
  port :w0p0_mux_in1 => [:w0p0_mux, :in1]
  port :w0p0_mux_in2 => [:w0p0_mux, :in2]
  port :w0p0_mux_in3 => [:w0p0_mux, :in3]
  port :w0p0_mux_sel0 => [:w0p0_mux, :sel0]
  port :w0p0_mux_sel1 => [:w0p0_mux, :sel1]
  port :w0p0_mux_sel2 => [:w0p0_mux, :sel2]
  port :w0p0_mux_sel3 => [:w0p0_mux, :sel3]

  instance :v0p1_mux, Mux4ds272, SIZE: 1
  port [:v0p1_mux, :dout] => :v0p1_mux_dout
  port :v0p1_mux_in0 => [:v0p1_mux, :in0]
  port :v0p1_mux_in1 => [:v0p1_mux, :in1]
  port :v0p1_mux_in2 => [:v0p1_mux, :in2]
  port :v0p1_mux_in3 => [:v0p1_mux, :in3]
  port :v0p1_mux_sel0 => [:v0p1_mux, :sel0]
  port :v0p1_mux_sel1 => [:v0p1_mux, :sel1]
  port :v0p1_mux_sel2 => [:v0p1_mux, :sel2]
  port :v0p1_mux_sel3 => [:v0p1_mux, :sel3]

  instance :w0p1_mux, Mux4ds90, SIZE: 2
  port [:w0p1_mux, :dout] => :w0p1_mux_dout
  port :w0p1_mux_in0 => [:w0p1_mux, :in0]
  port :w0p1_mux_in1 => [:w0p1_mux, :in1]
  port :w0p1_mux_in2 => [:w0p1_mux, :in2]
  port :w0p1_mux_in3 => [:w0p1_mux, :in3]
  port :w0p1_mux_sel0 => [:w0p1_mux, :sel0]
  port :w0p1_mux_sel1 => [:w0p1_mux, :sel1]
  port :w0p1_mux_sel2 => [:w0p1_mux, :sel2]
  port :w0p1_mux_sel3 => [:w0p1_mux, :sel3]

  instance :v1p0_mux, Mux4ds272, SIZE: 1
  port [:v1p0_mux, :dout] => :v1p0_mux_dout
  port :v1p0_mux_in0 => [:v1p0_mux, :in0]
  port :v1p0_mux_in1 => [:v1p0_mux, :in1]
  port :v1p0_mux_in2 => [:v1p0_mux, :in2]
  port :v1p0_mux_in3 => [:v1p0_mux, :in3]
  port :v1p0_mux_sel0 => [:v1p0_mux, :sel0]
  port :v1p0_mux_sel1 => [:v1p0_mux, :sel1]
  port :v1p0_mux_sel2 => [:v1p0_mux, :sel2]
  port :v1p0_mux_sel3 => [:v1p0_mux, :sel3]

  instance :w1p0_mux, Mux4ds90, SIZE: 2
  port [:w1p0_mux, :dout] => :w1p0_mux_dout
  port :w1p0_mux_in0 => [:w1p0_mux, :in0]
  port :w1p0_mux_in1 => [:w1p0_mux, :in1]
  port :w1p0_mux_in2 => [:w1p0_mux, :in2]
  port :w1p0_mux_in3 => [:w1p0_mux, :in3]
  port :w1p0_mux_sel0 => [:w1p0_mux, :sel0]
  port :w1p0_mux_sel1 => [:w1p0_mux, :sel1]
  port :w1p0_mux_sel2 => [:w1p0_mux, :sel2]
  port :w1p0_mux_sel3 => [:w1p0_mux, :sel3]

  instance :inv_v1p1_mux, Mux4ds272, SIZE: 1
  port [:inv_v1p1_mux, :dout] => :inv_v1p1_mux_dout
  port :inv_v1p1_mux_in0 => [:inv_v1p1_mux, :in0]
  port :inv_v1p1_mux_in1 => [:inv_v1p1_mux, :in1]
  port :inv_v1p1_mux_in2 => [:inv_v1p1_mux, :in2]
  port :inv_v1p1_mux_in3 => [:inv_v1p1_mux, :in3]
  port :inv_v1p1_mux_sel0 => [:inv_v1p1_mux, :sel0]
  port :inv_v1p1_mux_sel1 => [:inv_v1p1_mux, :sel1]
  port :inv_v1p1_mux_sel2 => [:inv_v1p1_mux, :sel2]
  port :inv_v1p1_mux_sel3 => [:inv_v1p1_mux, :sel3]

  instance :w1p1_mux, Mux4ds90, SIZE: 2
  port [:w1p1_mux, :dout] => :w1p1_mux_dout
  port :w1p1_mux_in0 => [:w1p1_mux, :in0]
  port :w1p1_mux_in1 => [:w1p1_mux, :in1]
  port :w1p1_mux_in2 => [:w1p1_mux, :in2]
  port :w1p1_mux_in3 => [:w1p1_mux, :in3]
  port :w1p1_mux_sel0 => [:w1p1_mux, :sel0]
  port :w1p1_mux_sel1 => [:w1p1_mux, :sel1]
  port :w1p1_mux_sel2 => [:w1p1_mux, :sel2]
  port :w1p1_mux_sel3 => [:w1p1_mux, :sel3]

  instance :asiwayf_reg, DffS76, SIZE: 2
  port :ifd_inv_wrway_i2 => [:asiwayf_reg, :din]
  port :clk => [:asiwayf_reg, :clk]
  port [:asiwayf_reg, :q] => :asi_way_f
  port :se => [:asiwayf_reg, :se]
  port :asiwayf_reg_si => [:asiwayf_reg, :si]

  instance :wrway_reg, DffS73, SIZE: 4
  port :wrway_reg_din => [:wrway_reg, :din]
  port :clk => [:wrway_reg, :clk]
  port [:wrway_reg, :q] => :wrway_reg_q
  port :se => [:wrway_reg, :se]
  port :wrway_reg_si => [:wrway_reg, :si]

  instance :wrten_reg, DffS73, SIZE: 4
  port :wrt_en_wd_bf => [:wrten_reg, :din]
  port :clk => [:wrten_reg, :clk]
  port [:wrten_reg, :q] => :wrt_en_wd_f
  port :se => [:wrten_reg, :se]
  port :wrten_reg_si => [:wrten_reg, :si]

  instance :invf_mux, Mux2ds77, SIZE: 1
  port [:invf_mux, :dout] => :invreq_i2
  port :invalidate_f => [:invf_mux, :in0]
  port :invalidate_i2 => [:invf_mux, :in1]
  port :invf_mux_sel0 => [:invf_mux, :sel0]
  port :ifc_inv_ifqadv_i2 => [:invf_mux, :sel1]

  instance :invf_ff, DffS0, SIZE: 1
  port :invreq_i2 => [:invf_ff, :din]
  port :clk => [:invf_ff, :clk]
  port [:invf_ff, :q] => :invalidate_f
  port :se => [:invf_ff, :se]
  port :invf_ff_si => [:invf_ff, :si]

  instance :ldix0_reg, DffS120, SIZE: 7
  port :ldindex0_nxt => [:ldix0_reg, :din]
  port :clk => [:ldix0_reg, :clk]
  port [:ldix0_reg, :q] => :ldindex0
  port :se => [:ldix0_reg, :se]
  port :ldix0_reg_si => [:ldix0_reg, :si]

  instance :ldix1_reg, DffS120, SIZE: 7
  port :ldindex1_nxt => [:ldix1_reg, :din]
  port :clk => [:ldix1_reg, :clk]
  port [:ldix1_reg, :q] => :ldindex1
  port :se => [:ldix1_reg, :se]
  port :ldix1_reg_si => [:ldix1_reg, :si]

  instance :ldix2_reg, DffS120, SIZE: 7
  port :ldindex2_nxt => [:ldix2_reg, :din]
  port :clk => [:ldix2_reg, :clk]
  port [:ldix2_reg, :q] => :ldindex2
  port :se => [:ldix2_reg, :se]
  port :ldix2_reg_si => [:ldix2_reg, :si]

  instance :ldix3_reg, DffS120, SIZE: 7
  port :ldindex3_nxt => [:ldix3_reg, :din]
  port :clk => [:ldix3_reg, :clk]
  port [:ldix3_reg, :q] => :ldindex3
  port :se => [:ldix3_reg, :se]
  port :ldix3_reg_si => [:ldix3_reg, :si]

  instance :ldinv_mux, Mux4ds273, SIZE: 7
  port [:ldinv_mux, :dout] => :ldinv_addr_i2
  port :ldindex0 => [:ldinv_mux, :in0]
  port :ldindex1 => [:ldinv_mux, :in1]
  port :ldindex2 => [:ldinv_mux, :in2]
  port :ldindex3 => [:ldinv_mux, :in3]
  port :ldinv_mux_sel0 => [:ldinv_mux, :sel0]
  port :ldinv_mux_sel1 => [:ldinv_mux, :sel1]
  port :ldinv_mux_sel2 => [:ldinv_mux, :sel2]
  port :ldinv_mux_sel3 => [:ldinv_mux, :sel3]

  instance :icv_idx_mux, Mux3ds274, SIZE: 7
  port [:icv_idx_mux, :dout] => :icv_idx_mux_dout
  port :icaddr_i2 => [:icv_idx_mux, :in0]
  port :icv_idx_mux_in1 => [:icv_idx_mux, :in1]
  port :ldinv_addr_i2 => [:icv_idx_mux, :in2]
  port :icvidx_sel_wr_i2 => [:icv_idx_mux, :sel0]
  port :icvidx_sel_inv_i2 => [:icv_idx_mux, :sel1]
  port :icvidx_sel_ld_i2 => [:icv_idx_mux, :sel2]

  instance :s0, Sink275, SIZE: 145
  port :ifd_inv_ifqop_i2 => [:s0, :_in]

  behavior do
    clk <= rclk
    invcpu21_sel_i2 <= cpu_sel
    invcpu0_sel_i2 <= const_cpuid[0]
    word0_inv_i2 <= mux(invcpu0_sel_i2, v0p1_mux_dout, v0p0_mux_dout)
    invwd0_way_i2 <= mux(invcpu0_sel_i2, inv_way0_p1_i2, inv_way0_p0_i2)
    word1_inv_i2 <= mux(invcpu0_sel_i2, inv_v1p1_mux_dout, v1p0_mux_dout)
    invwd1_way_i2 <= mux(invcpu0_sel_i2, inv_way1_p1_i2, inv_way1_p0_i2)
    ldpkt_i2 <= (cat(ifd_inv_ifqop_i2[144], ifd_inv_ifqop_i2[143..140]) == lit(16, width: 5))
    ldinv_i2 <= (ldpkt_i2 & ifd_inv_ifqop_i2[133])
    ldinv_way_i2 <= ifd_inv_ifqop_i2[132..131]
    imissrtn_i2 <= (cat(ifd_inv_ifqop_i2[144], ifd_inv_ifqop_i2[143..140]) == lit(17, width: 5))
    stpkt_i2 <= (cat(ifd_inv_ifqop_i2[144], ifd_inv_ifqop_i2[143..140]) == lit(20, width: 5))
    strmack_i2 <= (cat(ifd_inv_ifqop_i2[144], ifd_inv_ifqop_i2[143..140]) == lit(22, width: 5))
    invall_i2 <= ((stpkt_i2 & ifd_inv_ifqop_i2[124]) & ifc_inv_ifqadv_i2)
    invpa5_i2 <= ifd_inv_ifqop_i2[122]
    evpkt_i2 <= (cat(ifd_inv_ifqop_i2[144], ifd_inv_ifqop_i2[143..140]) == lit(19, width: 5))
    cpxthrid_i2 <= ifd_inv_ifqop_i2[135..134]
    ifq_ict_dec_wrway_bf <= dec_wrway
    ifq_erb_asiway_f <= asi_way_f
    icv_wrreq_i2 <= ((imissrtn_i2 | ifc_inv_asireq_i2) | mbist_icache_write)
    inv0_way_i2 <= mux((~ifc_inv_ifqadv_i2), w0_way_f, mux(ldinv_i2, ldinv_way_i2, invwd0_way_i2))
    inv1_way_i2 <= mux((~ifc_inv_ifqadv_i2), w1_way_f, mux(ldinv_i2, ldinv_way_i2, invwd1_way_i2))
    pick_wr <= (((imissrtn_i2 | ifc_inv_asireq_i2) & ifc_inv_ifqadv_i2) | mbist_icache_write)
    w0_way_i2 <= mux(pick_wr, ifd_inv_wrway_i2, inv0_way_i2)
    w1_way_i2 <= mux(pick_wr, ifd_inv_wrway_i2, inv1_way_i2)
    wrt_en_wd_bf <= mux(ifc_inv_ifqadv_i2, wrt_en_wd_i2, wrt_en_wd_f)
    ifq_icv_wren_bf <= wren_i2
    _invalidate_i2_1 = (((stpkt_i2 | evpkt_i2) | strmack_i2) & ((word0_inv_i2 | word1_inv_i2) | ifd_inv_ifqop_i2[124]))
    invalidate_i2 <= (_invalidate_i2_1 | ldinv_i2)
    ifq_fcl_invreq_bf <= (invreq_i2 | mbist_icache_write)
    inv_ifc_inv_pending <= invalidate_i2
    icaddr_i2 <= ifq_icd_index_bf
    missaddr5_i2 <= ifq_icd_index_bf[0]
    missaddr6_i2 <= ifq_icd_index_bf[1]
    inv_addr_i2 <= ifd_inv_ifqop_i2[117..112]
    ldidx_sel_new <= (ldthr & lsu_ifu_ld_pcxpkt_vld.replicate(4))
    ldindex0_nxt <= mux(ldidx_sel_new[0], lsu_ifu_ld_icache_index, ldindex0)
    ldindex1_nxt <= mux(ldidx_sel_new[1], lsu_ifu_ld_icache_index, ldindex1)
    ldindex2_nxt <= mux(ldidx_sel_new[2], lsu_ifu_ld_icache_index, ldindex2)
    ldindex3_nxt <= mux(ldidx_sel_new[3], lsu_ifu_ld_icache_index, ldindex3)
    icvidx_sel_wr_i2 <= (((imissrtn_i2 | ifc_inv_asireq_i2) | mbist_icache_write) | (~ifc_inv_ifqadv_i2))
    icvidx_sel_ld_i2 <= (ldinv_i2 & ifc_inv_ifqadv_i2)
    icvidx_sel_inv_i2 <= (((((~imissrtn_i2) & (~ldinv_i2)) & (~ifc_inv_asireq_i2)) & ifc_inv_ifqadv_i2) & (~mbist_icache_write))
    v0p0_mux_in0 <= ifd_inv_ifqop_i2[1]
    v0p0_mux_in1 <= ifd_inv_ifqop_i2[9]
    v0p0_mux_in2 <= ifd_inv_ifqop_i2[17]
    v0p0_mux_in3 <= ifd_inv_ifqop_i2[25]
    v0p0_mux_sel0 <= invcpu21_sel_i2[0]
    v0p0_mux_sel1 <= invcpu21_sel_i2[1]
    v0p0_mux_sel2 <= invcpu21_sel_i2[2]
    v0p0_mux_sel3 <= invcpu21_sel_i2[3]
    inv_way0_p0_i2 <= w0p0_mux_dout
    w0p0_mux_in0 <= ifd_inv_ifqop_i2[3..2]
    w0p0_mux_in1 <= ifd_inv_ifqop_i2[11..10]
    w0p0_mux_in2 <= ifd_inv_ifqop_i2[19..18]
    w0p0_mux_in3 <= ifd_inv_ifqop_i2[27..26]
    w0p0_mux_sel0 <= invcpu21_sel_i2[0]
    w0p0_mux_sel1 <= invcpu21_sel_i2[1]
    w0p0_mux_sel2 <= invcpu21_sel_i2[2]
    w0p0_mux_sel3 <= invcpu21_sel_i2[3]
    v0p1_mux_in0 <= ifd_inv_ifqop_i2[5]
    v0p1_mux_in1 <= ifd_inv_ifqop_i2[13]
    v0p1_mux_in2 <= ifd_inv_ifqop_i2[21]
    v0p1_mux_in3 <= ifd_inv_ifqop_i2[29]
    v0p1_mux_sel0 <= invcpu21_sel_i2[0]
    v0p1_mux_sel1 <= invcpu21_sel_i2[1]
    v0p1_mux_sel2 <= invcpu21_sel_i2[2]
    v0p1_mux_sel3 <= invcpu21_sel_i2[3]
    inv_way0_p1_i2 <= w0p1_mux_dout
    w0p1_mux_in0 <= ifd_inv_ifqop_i2[7..6]
    w0p1_mux_in1 <= ifd_inv_ifqop_i2[15..14]
    w0p1_mux_in2 <= ifd_inv_ifqop_i2[23..22]
    w0p1_mux_in3 <= ifd_inv_ifqop_i2[31..30]
    w0p1_mux_sel0 <= invcpu21_sel_i2[0]
    w0p1_mux_sel1 <= invcpu21_sel_i2[1]
    w0p1_mux_sel2 <= invcpu21_sel_i2[2]
    w0p1_mux_sel3 <= invcpu21_sel_i2[3]
    v1p0_mux_in0 <= ifd_inv_ifqop_i2[57]
    v1p0_mux_in1 <= ifd_inv_ifqop_i2[65]
    v1p0_mux_in2 <= ifd_inv_ifqop_i2[73]
    v1p0_mux_in3 <= ifd_inv_ifqop_i2[81]
    v1p0_mux_sel0 <= invcpu21_sel_i2[0]
    v1p0_mux_sel1 <= invcpu21_sel_i2[1]
    v1p0_mux_sel2 <= invcpu21_sel_i2[2]
    v1p0_mux_sel3 <= invcpu21_sel_i2[3]
    inv_way1_p0_i2 <= w1p0_mux_dout
    w1p0_mux_in0 <= ifd_inv_ifqop_i2[59..58]
    w1p0_mux_in1 <= ifd_inv_ifqop_i2[67..66]
    w1p0_mux_in2 <= ifd_inv_ifqop_i2[75..74]
    w1p0_mux_in3 <= ifd_inv_ifqop_i2[83..82]
    w1p0_mux_sel0 <= invcpu21_sel_i2[0]
    w1p0_mux_sel1 <= invcpu21_sel_i2[1]
    w1p0_mux_sel2 <= invcpu21_sel_i2[2]
    w1p0_mux_sel3 <= invcpu21_sel_i2[3]
    inv_v1p1_mux_in0 <= ifd_inv_ifqop_i2[61]
    inv_v1p1_mux_in1 <= ifd_inv_ifqop_i2[69]
    inv_v1p1_mux_in2 <= ifd_inv_ifqop_i2[77]
    inv_v1p1_mux_in3 <= ifd_inv_ifqop_i2[85]
    inv_v1p1_mux_sel0 <= invcpu21_sel_i2[0]
    inv_v1p1_mux_sel1 <= invcpu21_sel_i2[1]
    inv_v1p1_mux_sel2 <= invcpu21_sel_i2[2]
    inv_v1p1_mux_sel3 <= invcpu21_sel_i2[3]
    inv_way1_p1_i2 <= w1p1_mux_dout
    w1p1_mux_in0 <= ifd_inv_ifqop_i2[63..62]
    w1p1_mux_in1 <= ifd_inv_ifqop_i2[71..70]
    w1p1_mux_in2 <= ifd_inv_ifqop_i2[79..78]
    w1p1_mux_in3 <= ifd_inv_ifqop_i2[87..86]
    w1p1_mux_sel0 <= invcpu21_sel_i2[0]
    w1p1_mux_sel1 <= invcpu21_sel_i2[1]
    w1p1_mux_sel2 <= invcpu21_sel_i2[2]
    w1p1_mux_sel3 <= invcpu21_sel_i2[3]
    asiwayf_reg_si <= lit(0, width: 2)
    wrway_reg_din <= cat(w0_way_i2, w1_way_i2)
    w1_way_f <= wrway_reg_q[1..0]
    w0_way_f <= wrway_reg_q[3..2]
    wrway_reg_si <= lit(0, width: 4)
    wrten_reg_si <= lit(0, width: 4)
    invf_mux_sel0 <= (~ifc_inv_ifqadv_i2)
    invf_ff_si <= lit(0, width: 1)
    ldix0_reg_si <= lit(0, width: 7)
    ldix1_reg_si <= lit(0, width: 7)
    ldix2_reg_si <= lit(0, width: 7)
    ldix3_reg_si <= lit(0, width: 7)
    ldinv_mux_sel0 <= dcpxthr_i2_0_0
    ldinv_mux_sel1 <= dcpxthr_i2_1_1
    ldinv_mux_sel2 <= dcpxthr_i2_2_2
    ldinv_mux_sel3 <= dcpxthr_i2_3_3
    ifq_icv_wrindex_bf <= icv_idx_mux_dout
    icv_idx_mux_in1 <= cat(inv_addr_i2, lit(0, width: 1))
    cpu_sel_0_0 <= ((~const_cpuid[2]) & (~const_cpuid[1]))
    cpu_sel_1_1 <= ((~const_cpuid[2]) & const_cpuid[1])
    cpu_sel_2_2 <= (const_cpuid[2] & (~const_cpuid[1]))
    cpu_sel_3_3 <= (const_cpuid[2] & const_cpuid[1])
    cpu_sel <= cat(cpu_sel_3_3, cpu_sel_2_2, cpu_sel_1_1, cpu_sel_0_0)
    dcpxthr_i2_0_0 <= ((~cpxthrid_i2[1]) & (~cpxthrid_i2[0]))
    dcpxthr_i2_1_1 <= ((~cpxthrid_i2[1]) & cpxthrid_i2[0])
    dcpxthr_i2_2_2 <= (cpxthrid_i2[1] & (~cpxthrid_i2[0]))
    dcpxthr_i2_3_3 <= (cpxthrid_i2[1] & cpxthrid_i2[0])
    dcpxthr_i2 <= cat(dcpxthr_i2_3_3, dcpxthr_i2_2_2, dcpxthr_i2_1_1, dcpxthr_i2_0_0)
    dec_wrway_0_0 <= ((~ifd_inv_wrway_i2[1]) & (~ifd_inv_wrway_i2[0]))
    dec_wrway_1_1 <= ((~ifd_inv_wrway_i2[1]) & ifd_inv_wrway_i2[0])
    dec_wrway_2_2 <= (ifd_inv_wrway_i2[1] & (~ifd_inv_wrway_i2[0]))
    dec_wrway_3_3 <= (ifd_inv_wrway_i2[1] & ifd_inv_wrway_i2[0])
    dec_wrway <= cat(dec_wrway_3_3, dec_wrway_2_2, dec_wrway_1_1, dec_wrway_0_0)
    w0_dec_way_i2_0_0 <= ((~w0_way_i2[1]) & (~w0_way_i2[0]))
    w0_dec_way_i2_1_1 <= ((~w0_way_i2[1]) & w0_way_i2[0])
    w0_dec_way_i2_2_2 <= (w0_way_i2[1] & (~w0_way_i2[0]))
    w0_dec_way_i2_3_3 <= (w0_way_i2[1] & w0_way_i2[0])
    w0_dec_way_i2 <= cat(w0_dec_way_i2_3_3, w0_dec_way_i2_2_2, w0_dec_way_i2_1_1, w0_dec_way_i2_0_0)
    w1_dec_way_i2_0_0 <= ((~w1_way_i2[1]) & (~w1_way_i2[0]))
    w1_dec_way_i2_1_1 <= ((~w1_way_i2[1]) & w1_way_i2[0])
    w1_dec_way_i2_2_2 <= (w1_way_i2[1] & (~w1_way_i2[0]))
    w1_dec_way_i2_3_3 <= (w1_way_i2[1] & w1_way_i2[0])
    w1_dec_way_i2 <= cat(w1_dec_way_i2_3_3, w1_dec_way_i2_2_2, w1_dec_way_i2_1_1, w1_dec_way_i2_0_0)
    _wrt_en_wd_i2_0_0_2 = (((word0_inv_i2 & ((stpkt_i2 | evpkt_i2) | strmack_i2)) & (~inv_addr_i2[0])) | ((ldinv_i2 & (~ldinv_addr_i2[0])) & (~ldinv_addr_i2[1])))
    wrt_en_wd_i2_0_0 <= (_wrt_en_wd_i2_0_0_2 | ((icv_wrreq_i2 & (~missaddr5_i2)) & (~missaddr6_i2)))
    _wrt_en_wd_i2_1_1_3 = (((word1_inv_i2 & ((stpkt_i2 | evpkt_i2) | strmack_i2)) & (~inv_addr_i2[0])) | ((ldinv_i2 & ldinv_addr_i2[0]) & (~ldinv_addr_i2[1])))
    wrt_en_wd_i2_1_1 <= (_wrt_en_wd_i2_1_1_3 | ((icv_wrreq_i2 & missaddr5_i2) & (~missaddr6_i2)))
    _wrt_en_wd_i2_2_2_4 = (((word0_inv_i2 & ((stpkt_i2 | evpkt_i2) | strmack_i2)) & inv_addr_i2[0]) | ((ldinv_i2 & (~ldinv_addr_i2[0])) & ldinv_addr_i2[1]))
    wrt_en_wd_i2_2_2 <= (_wrt_en_wd_i2_2_2_4 | ((icv_wrreq_i2 & (~missaddr5_i2)) & missaddr6_i2))
    _wrt_en_wd_i2_3_3_5 = (((word1_inv_i2 & ((stpkt_i2 | evpkt_i2) | strmack_i2)) & inv_addr_i2[0]) | ((ldinv_i2 & ldinv_addr_i2[0]) & ldinv_addr_i2[1]))
    wrt_en_wd_i2_3_3 <= (_wrt_en_wd_i2_3_3_5 | ((icv_wrreq_i2 & missaddr5_i2) & missaddr6_i2))
    wrt_en_wd_i2 <= cat(wrt_en_wd_i2_3_3, wrt_en_wd_i2_2_2, wrt_en_wd_i2_1_1, wrt_en_wd_i2_0_0)
    wren_i2_3_0 <= ((w0_dec_way_i2 & wrt_en_wd_bf[0].replicate(4)) | ((invall_i2 & (~invpa5_i2)) & (~inv_addr_i2[0])).replicate(4))
    wren_i2_7_4 <= ((w1_dec_way_i2 & wrt_en_wd_bf[1].replicate(4)) | ((invall_i2 & invpa5_i2) & (~inv_addr_i2[0])).replicate(4))
    wren_i2_11_8 <= ((w0_dec_way_i2 & wrt_en_wd_bf[2].replicate(4)) | ((invall_i2 & (~invpa5_i2)) & inv_addr_i2[0]).replicate(4))
    wren_i2_15_12 <= ((w1_dec_way_i2 & wrt_en_wd_bf[3].replicate(4)) | ((invall_i2 & invpa5_i2) & inv_addr_i2[0]).replicate(4))
    wren_i2 <= cat(wren_i2_15_12, wren_i2_11_8, wren_i2_7_4, wren_i2_3_0)
    ldthr_0_0 <= ((~lsu_ifu_ld_pcxpkt_tid[1]) & (~lsu_ifu_ld_pcxpkt_tid[0]))
    ldthr_1_1 <= ((~lsu_ifu_ld_pcxpkt_tid[1]) & lsu_ifu_ld_pcxpkt_tid[0])
    ldthr_2_2 <= (lsu_ifu_ld_pcxpkt_tid[1] & (~lsu_ifu_ld_pcxpkt_tid[0]))
    ldthr_3_3 <= (lsu_ifu_ld_pcxpkt_tid[1] & lsu_ifu_ld_pcxpkt_tid[0])
    ldthr <= cat(ldthr_3_3, ldthr_2_2, ldthr_1_1, ldthr_0_0)
    inv_vec0 <= cat(v0p1_mux_dout, v0p0_mux_dout)
    inv_vec1 <= cat(inv_v1p1_mux_dout, v1p0_mux_dout)
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_ifqdp.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_ifqdp.v:49 (fixed configuration)
class SparcIfuIfqdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_ifqdp"
  end

  output :observe_imiss_paddr_s, width: 40
  output :so
  output :ifu_lsu_pcxpkt_e, width: 52
  output :ifq_fdp_fill_inst, width: 33
  output :ifq_erb_asidata_i2, width: 48
  output :ifd_inv_ifqop_i2, width: 145
  output :ifq_icd_index_bf, width: 10
  output :ifq_icd_wrdata_i2, width: 136
  output :ifq_ict_wrtag_f, width: 29
  output :ifq_erb_wrindex_f, width: 8
  output :ifq_icd_wrway_bf, width: 2
  output :ifd_ifc_milhit_s, width: 4
  output :ifd_ifc_instoffset0, width: 2
  output :ifd_ifc_instoffset1, width: 2
  output :ifd_ifc_instoffset2, width: 2
  output :ifd_ifc_instoffset3, width: 2
  output :ifd_ifc_cpxthr_nxt, width: 2
  output :ifd_ifc_cpxreq_nxt, width: 4
  output :ifd_ifc_cpxreq_i1, width: 5
  output :ifd_ifc_destid0, width: 3
  output :ifd_ifc_destid1, width: 3
  output :ifd_ifc_destid2, width: 3
  output :ifd_ifc_destid3, width: 3
  output :ifd_ifc_newdestid_s, width: 3
  output :ifd_ifc_pcxline_d, width: 3
  output :ifd_ifc_asi_vachklo_i2
  output :ifd_ifc_cpxvld_i2
  output :ifd_ifc_asiaddr_i2, width: 2
  output :ifd_ifc_iobpkt_i2
  output :ifd_ifc_fwd2ic_i2
  output :ifd_ifc_4bpkt_i2
  output :ifd_ifc_cpxnc_i2
  output :ifd_ifc_cpxce_i2
  output :ifd_ifc_cpxue_i2
  output :ifd_ifc_cpxms_i2
  output :ifd_ifc_miladdr4_i2, width: 4
  output :ifd_inv_wrway_i2, width: 2
  input :rclk
  input :se
  input :si
  input :lsu_ifu_cpxpkt_i1, width: 145
  input :lsu_ifu_asi_addr, width: 18
  input :lsu_ifu_stxa_data, width: 48
  input :itlb_ifq_paddr_s, width: 30
  input :fdp_ifq_paddr_f, width: 8
  input :ifc_ifd_reqvalid_e
  input :ifc_ifd_filladdr4_i2
  input :ifc_ifd_repway_s, width: 2
  input :ifc_ifd_uncached_e
  input :ifc_ifd_thrid_e, width: 2
  input :ifc_ifd_pcxline_adj_d, width: 3
  input :ifc_ifd_errinv_e
  input :ifc_ifd_ldmil_sel_new, width: 4
  input :ifc_ifd_ld_inq_i1
  input :ifc_ifd_idx_sel_fwd_i2
  input :ifc_ifd_milreq_sel_d_l, width: 4
  input :ifc_ifd_milfill_sel_i2_l, width: 4
  input :ifc_ifd_finst_sel_l, width: 4
  input :ifc_ifd_ifqbyp_sel_fwd_l
  input :ifc_ifd_ifqbyp_sel_inq_l
  input :ifc_ifd_ifqbyp_sel_asi_l
  input :ifc_ifd_ifqbyp_sel_lsu_l
  input :ifc_ifd_ifqbyp_en_l
  input :ifc_ifd_addr_sel_bist_i2_l
  input :ifc_ifd_addr_sel_asi_i2_l
  input :ifc_ifd_addr_sel_old_i2_l
  input :ifc_ifd_addr_sel_fill_i2_l
  input :mbist_icache_way, width: 2
  input :mbist_icache_word
  input :mbist_icache_index, width: 8

  wire :imiss_paddr_s, width: 40
  wire :lcl_paddr_s, width: 8
  wire :mil_entry0, width: 41
  wire :mil_entry1, width: 41
  wire :mil_entry2, width: 41
  wire :mil_entry3, width: 41
  wire :tag_par_s
  wire :tag_par_i2
  wire :newmil_entry_s, width: 41
  wire :mil_pcxreq_d, width: 41
  wire :pcxreq_d, width: 41
  wire :pcxreq_e, width: 41
  wire :fill_addr_i2, width: 41
  wire :fill_addr_adj, width: 41
  wire :icaddr_i2, width: 41
  wire :asi_addr_i2, width: 41
  wire :bist_addr_i2, width: 41
  wire :wraddr_f, width: 39
  wire :inq_cpxpkt_i1, width: 145
  wire :stxa_data_pkt, width: 145
  wire :fwd_data_pkt, width: 145
  wire :ifqop_i1, width: 145
  wire :ifqop_i2, width: 145
  wire :swc_i2, width: 4
  wire :icdata_i2, width: 136
  wire :parity_i2, width: 4
  wire :par_i2, width: 4
  wire :asi_va_i2, width: 18
  wire :asi_va_i1, width: 18
  wire :asi_fwd_index, width: 12
  wire :clk
  wire :clk_mil0
  wire :clk_mil1
  wire :clk_mil2
  wire :clk_mil3
  wire :clk_ibuf1
  wire :clk_ifqop
  wire :pcs_reg_q, width: 8
  wire :pcs_reg_si, width: 8
  wire :milcmp0_hit
  wire :milcmp0_a, width: 35
  wire :milcmp0_b, width: 35
  wire :milcmp0_valid
  wire :milcmp1_hit
  wire :milcmp1_a, width: 35
  wire :milcmp1_b, width: 35
  wire :milcmp1_valid
  wire :milcmp2_hit
  wire :milcmp2_a, width: 35
  wire :milcmp2_b, width: 35
  wire :milcmp2_valid
  wire :milcmp3_hit
  wire :milcmp3_a, width: 35
  wire :milcmp3_b, width: 35
  wire :milcmp3_valid
  wire :tag_par_in, width: 32
  wire :ckenmil0_en_l
  wire :ckenmil0_tm_l
  wire :ckenmil1_en_l
  wire :ckenmil1_tm_l
  wire :ckenmil2_en_l
  wire :ckenmil2_tm_l
  wire :ckenmil3_en_l
  wire :ckenmil3_tm_l
  wire :mil0_si, width: 41
  wire :mil1_si, width: 41
  wire :mil2_si, width: 41
  wire :mil3_si, width: 41
  wire :milreq_mux_sel0_l
  wire :milreq_mux_sel1_l
  wire :milreq_mux_sel2_l
  wire :milreq_mux_sel3_l
  wire :pcxreq_reg_si, width: 41
  wire :milfill_mux_sel0_l
  wire :milfill_mux_sel1_l
  wire :milfill_mux_sel2_l
  wire :milfill_mux_sel3_l
  wire :icadr_mux_in3, width: 41
  wire :wraddr_reg_din, width: 39
  wire :wraddr_reg_q, width: 39
  wire :wraddr_reg_si, width: 39
  wire :ckenibuf_en_l
  wire :ckenibuf_tm_l
  wire :ibuf_si, width: 145
  wire :ckenifop_tm_l
  wire :ifqop_reg_si, width: 145
  wire :swpla0_out
  wire :swpla0_in, width: 32
  wire :swpla1_out
  wire :swpla1_in, width: 32
  wire :swpla2_out
  wire :swpla2_in, width: 32
  wire :swpla3_out
  wire :swpla3_in, width: 32
  wire :par0_out
  wire :par0_in, width: 32
  wire :par1_out
  wire :par1_in, width: 32
  wire :par2_out
  wire :par2_in, width: 32
  wire :par3_out
  wire :par3_in, width: 32
  wire :fillinst_mux_in0, width: 33
  wire :fillinst_mux_in1, width: 33
  wire :fillinst_mux_in2, width: 33
  wire :fillinst_mux_in3, width: 33
  wire :fillinst_mux_sel0_l
  wire :fillinst_mux_sel1_l
  wire :fillinst_mux_sel2_l
  wire :fillinst_mux_sel3_l
  wire :stxa_ff_din, width: 16
  wire :stxa_ff_q, width: 16
  wire :stxa_ff_si, width: 16
  wire :asifwd_mx_dout, width: 12
  wire :asifwd_mx_in0, width: 12
  wire :asifwd_mx_in1, width: 12
  wire :asi_addr_reg_q, width: 18
  wire :asi_addr_reg_si, width: 18
  wire :s0_in, width: 2
  wire :s1_in
  wire :s2_in
  wire :pcxreq_d_40_3, width: 38
  wire :stxa_data_pkt_127_0, width: 128
  wire :stxa_data_pkt_138_138
  wire :stxa_data_pkt_143_140, width: 4
  wire :fwd_data_pkt_127_0, width: 128
  wire :fwd_data_pkt_137_128, width: 10
  wire :fwd_data_pkt_138_138
  wire :fwd_data_pkt_144_139, width: 6
  wire :ifq_erb_asidata_i2_31_0, width: 32

  instance :pcs_reg, DffS99, SIZE: 8
  port :fdp_ifq_paddr_f => [:pcs_reg, :din]
  port :clk => [:pcs_reg, :clk]
  port [:pcs_reg, :q] => :pcs_reg_q
  port :se => [:pcs_reg, :se]
  port :pcs_reg_si => [:pcs_reg, :si]

  instance :milcmp0, SparcIfuCmp35
  port [:milcmp0, :hit] => :milcmp0_hit
  port :milcmp0_a => [:milcmp0, :a]
  port :milcmp0_b => [:milcmp0, :b]
  port :milcmp0_valid => [:milcmp0, :valid]

  instance :milcmp1, SparcIfuCmp35
  port [:milcmp1, :hit] => :milcmp1_hit
  port :milcmp1_a => [:milcmp1, :a]
  port :milcmp1_b => [:milcmp1, :b]
  port :milcmp1_valid => [:milcmp1, :valid]

  instance :milcmp2, SparcIfuCmp35
  port [:milcmp2, :hit] => :milcmp2_hit
  port :milcmp2_a => [:milcmp2, :a]
  port :milcmp2_b => [:milcmp2, :b]
  port :milcmp2_valid => [:milcmp2, :valid]

  instance :milcmp3, SparcIfuCmp35
  port [:milcmp3, :hit] => :milcmp3_hit
  port :milcmp3_a => [:milcmp3, :a]
  port :milcmp3_b => [:milcmp3, :b]
  port :milcmp3_valid => [:milcmp3, :valid]

  instance :tag_par, SparcIfuPar32
  port [:tag_par, :out] => :tag_par_s
  port :tag_par_in => [:tag_par, :_in]

  instance :ckenmil0, BwU1Ckenbuf6x
  port [:ckenmil0, :clk] => :clk_mil0
  port :rclk => [:ckenmil0, :rclk]
  port :ckenmil0_en_l => [:ckenmil0, :en_l]
  port :ckenmil0_tm_l => [:ckenmil0, :tm_l]

  instance :ckenmil1, BwU1Ckenbuf6x
  port [:ckenmil1, :clk] => :clk_mil1
  port :rclk => [:ckenmil1, :rclk]
  port :ckenmil1_en_l => [:ckenmil1, :en_l]
  port :ckenmil1_tm_l => [:ckenmil1, :tm_l]

  instance :ckenmil2, BwU1Ckenbuf6x
  port [:ckenmil2, :clk] => :clk_mil2
  port :rclk => [:ckenmil2, :rclk]
  port :ckenmil2_en_l => [:ckenmil2, :en_l]
  port :ckenmil2_tm_l => [:ckenmil2, :tm_l]

  instance :ckenmil3, BwU1Ckenbuf6x
  port [:ckenmil3, :clk] => :clk_mil3
  port :rclk => [:ckenmil3, :rclk]
  port :ckenmil3_en_l => [:ckenmil3, :en_l]
  port :ckenmil3_tm_l => [:ckenmil3, :tm_l]

  instance :mil0, DffS5, SIZE: 41
  port :newmil_entry_s => [:mil0, :din]
  port :clk_mil0 => [:mil0, :clk]
  port [:mil0, :q] => :mil_entry0
  port :se => [:mil0, :se]
  port :mil0_si => [:mil0, :si]

  instance :mil1, DffS5, SIZE: 41
  port :newmil_entry_s => [:mil1, :din]
  port :clk_mil1 => [:mil1, :clk]
  port [:mil1, :q] => :mil_entry1
  port :se => [:mil1, :se]
  port :mil1_si => [:mil1, :si]

  instance :mil2, DffS5, SIZE: 41
  port :newmil_entry_s => [:mil2, :din]
  port :clk_mil2 => [:mil2, :clk]
  port [:mil2, :q] => :mil_entry2
  port :se => [:mil2, :se]
  port :mil2_si => [:mil2, :si]

  instance :mil3, DffS5, SIZE: 41
  port :newmil_entry_s => [:mil3, :din]
  port :clk_mil3 => [:mil3, :clk]
  port [:mil3, :q] => :mil_entry3
  port :se => [:mil3, :se]
  port :mil3_si => [:mil3, :si]

  instance :milreq_mux, DpMux4ds264, SIZE: 41
  port [:milreq_mux, :dout] => :mil_pcxreq_d
  port :mil_entry0 => [:milreq_mux, :in0]
  port :mil_entry1 => [:milreq_mux, :in1]
  port :mil_entry2 => [:milreq_mux, :in2]
  port :mil_entry3 => [:milreq_mux, :in3]
  port :milreq_mux_sel0_l => [:milreq_mux, :sel0_l]
  port :milreq_mux_sel1_l => [:milreq_mux, :sel1_l]
  port :milreq_mux_sel2_l => [:milreq_mux, :sel2_l]
  port :milreq_mux_sel3_l => [:milreq_mux, :sel3_l]

  instance :pcxreq_reg, DffS5, SIZE: 41
  port :pcxreq_d => [:pcxreq_reg, :din]
  port :clk => [:pcxreq_reg, :clk]
  port [:pcxreq_reg, :q] => :pcxreq_e
  port :se => [:pcxreq_reg, :se]
  port :pcxreq_reg_si => [:pcxreq_reg, :si]

  instance :milfill_mux, DpMux4ds264, SIZE: 41
  port [:milfill_mux, :dout] => :fill_addr_i2
  port :mil_entry0 => [:milfill_mux, :in0]
  port :mil_entry1 => [:milfill_mux, :in1]
  port :mil_entry2 => [:milfill_mux, :in2]
  port :mil_entry3 => [:milfill_mux, :in3]
  port :milfill_mux_sel0_l => [:milfill_mux, :sel0_l]
  port :milfill_mux_sel1_l => [:milfill_mux, :sel1_l]
  port :milfill_mux_sel2_l => [:milfill_mux, :sel2_l]
  port :milfill_mux_sel3_l => [:milfill_mux, :sel3_l]

  instance :icadr_mux, DpMux4ds264, SIZE: 41
  port [:icadr_mux, :dout] => :icaddr_i2
  port :fill_addr_adj => [:icadr_mux, :in0]
  port :asi_addr_i2 => [:icadr_mux, :in1]
  port :bist_addr_i2 => [:icadr_mux, :in2]
  port :icadr_mux_in3 => [:icadr_mux, :in3]
  port :ifc_ifd_addr_sel_fill_i2_l => [:icadr_mux, :sel0_l]
  port :ifc_ifd_addr_sel_asi_i2_l => [:icadr_mux, :sel1_l]
  port :ifc_ifd_addr_sel_bist_i2_l => [:icadr_mux, :sel2_l]
  port :ifc_ifd_addr_sel_old_i2_l => [:icadr_mux, :sel3_l]

  instance :wraddr_reg, DffS2, SIZE: 39
  port :wraddr_reg_din => [:wraddr_reg, :din]
  port :clk => [:wraddr_reg, :clk]
  port [:wraddr_reg, :q] => :wraddr_reg_q
  port :se => [:wraddr_reg, :se]
  port :wraddr_reg_si => [:wraddr_reg, :si]

  instance :ckenibuf, BwU1Ckenbuf6x
  port [:ckenibuf, :clk] => :clk_ibuf1
  port :rclk => [:ckenibuf, :rclk]
  port :ckenibuf_en_l => [:ckenibuf, :en_l]
  port :ckenibuf_tm_l => [:ckenibuf, :tm_l]

  instance :ibuf, DffS146, SIZE: 145
  port :lsu_ifu_cpxpkt_i1 => [:ibuf, :din]
  port :clk_ibuf1 => [:ibuf, :clk]
  port [:ibuf, :q] => :inq_cpxpkt_i1
  port :se => [:ibuf, :se]
  port :ibuf_si => [:ibuf, :si]

  instance :ifq_bypmux, DpMux4ds265, SIZE: 145
  port [:ifq_bypmux, :dout] => :ifqop_i1
  port :fwd_data_pkt => [:ifq_bypmux, :in0]
  port :inq_cpxpkt_i1 => [:ifq_bypmux, :in1]
  port :stxa_data_pkt => [:ifq_bypmux, :in2]
  port :lsu_ifu_cpxpkt_i1 => [:ifq_bypmux, :in3]
  port :ifc_ifd_ifqbyp_sel_fwd_l => [:ifq_bypmux, :sel0_l]
  port :ifc_ifd_ifqbyp_sel_inq_l => [:ifq_bypmux, :sel1_l]
  port :ifc_ifd_ifqbyp_sel_asi_l => [:ifq_bypmux, :sel2_l]
  port :ifc_ifd_ifqbyp_sel_lsu_l => [:ifq_bypmux, :sel3_l]

  instance :ckenifop, BwU1Ckenbuf6x
  port [:ckenifop, :clk] => :clk_ifqop
  port :rclk => [:ckenifop, :rclk]
  port :ifc_ifd_ifqbyp_en_l => [:ckenifop, :en_l]
  port :ckenifop_tm_l => [:ckenifop, :tm_l]

  instance :ifqop_reg, DffS146, SIZE: 145
  port :ifqop_i1 => [:ifqop_reg, :din]
  port :clk_ifqop => [:ifqop_reg, :clk]
  port [:ifqop_reg, :q] => :ifqop_i2
  port :se => [:ifqop_reg, :se]
  port :ifqop_reg_si => [:ifqop_reg, :si]

  instance :swpla0, SparcIfuSwpla
  port [:swpla0, :out] => :swpla0_out
  port :swpla0_in => [:swpla0, :_in]

  instance :swpla1, SparcIfuSwpla
  port [:swpla1, :out] => :swpla1_out
  port :swpla1_in => [:swpla1, :_in]

  instance :swpla2, SparcIfuSwpla
  port [:swpla2, :out] => :swpla2_out
  port :swpla2_in => [:swpla2, :_in]

  instance :swpla3, SparcIfuSwpla
  port [:swpla3, :out] => :swpla3_out
  port :swpla3_in => [:swpla3, :_in]

  instance :par0, SparcIfuPar32
  port [:par0, :out] => :par0_out
  port :par0_in => [:par0, :_in]

  instance :par1, SparcIfuPar32
  port [:par1, :out] => :par1_out
  port :par1_in => [:par1, :_in]

  instance :par2, SparcIfuPar32
  port [:par2, :out] => :par2_out
  port :par2_in => [:par2, :_in]

  instance :par3, SparcIfuPar32
  port [:par3, :out] => :par3_out
  port :par3_in => [:par3, :_in]

  instance :fillinst_mux, DpMux4ds259, SIZE: 33
  port [:fillinst_mux, :dout] => :ifq_fdp_fill_inst
  port :fillinst_mux_in0 => [:fillinst_mux, :in0]
  port :fillinst_mux_in1 => [:fillinst_mux, :in1]
  port :fillinst_mux_in2 => [:fillinst_mux, :in2]
  port :fillinst_mux_in3 => [:fillinst_mux, :in3]
  port :fillinst_mux_sel0_l => [:fillinst_mux, :sel0_l]
  port :fillinst_mux_sel1_l => [:fillinst_mux, :sel1_l]
  port :fillinst_mux_sel2_l => [:fillinst_mux, :sel2_l]
  port :fillinst_mux_sel3_l => [:fillinst_mux, :sel3_l]

  instance :stxa_ff, DffS66, SIZE: 16
  port :stxa_ff_din => [:stxa_ff, :din]
  port :clk => [:stxa_ff, :clk]
  port [:stxa_ff, :q] => :stxa_ff_q
  port :se => [:stxa_ff, :se]
  port :stxa_ff_si => [:stxa_ff, :si]

  instance :asifwd_mx, DpMux2es266, SIZE: 12
  port [:asifwd_mx, :dout] => :asifwd_mx_dout
  port :asifwd_mx_in0 => [:asifwd_mx, :in0]
  port :asifwd_mx_in1 => [:asifwd_mx, :in1]
  port :ifc_ifd_idx_sel_fwd_i2 => [:asifwd_mx, :sel]

  instance :asi_addr_reg, DffS102, SIZE: 18
  port :asi_va_i1 => [:asi_addr_reg, :din]
  port :clk => [:asi_addr_reg, :clk]
  port [:asi_addr_reg, :q] => :asi_addr_reg_q
  port :se => [:asi_addr_reg, :se]
  port :asi_addr_reg_si => [:asi_addr_reg, :si]

  instance :s0, Sink59, SIZE: 2
  port :s0_in => [:s0, :_in]

  instance :s1, Sink267, SIZE: 1
  port :s1_in => [:s1, :_in]

  instance :s2, Sink267, SIZE: 1
  port :s2_in => [:s2, :_in]

  behavior do
    clk <= rclk
    imiss_paddr_s <= cat(itlb_ifq_paddr_s, lcl_paddr_s, lit(0, width: 2))
    newmil_entry_s <= cat(tag_par_s, ifc_ifd_repway_s, imiss_paddr_s[39..2])
    ifd_ifc_newdestid_s <= cat(imiss_paddr_s[39], imiss_paddr_s[7..6])
    ifd_ifc_destid0 <= cat(mil_entry0[37], mil_entry0[5..4])
    ifd_ifc_destid1 <= cat(mil_entry1[37], mil_entry1[5..4])
    ifd_ifc_destid2 <= cat(mil_entry2[37], mil_entry2[5..4])
    ifd_ifc_destid3 <= cat(mil_entry3[37], mil_entry3[5..4])
    ifd_ifc_instoffset0 <= mil_entry0[1..0]
    ifd_ifc_instoffset1 <= mil_entry1[1..0]
    ifd_ifc_instoffset2 <= mil_entry2[1..0]
    ifd_ifc_instoffset3 <= mil_entry3[1..0]
    ifd_ifc_pcxline_d <= mil_pcxreq_d[2..0]
    ifu_lsu_pcxpkt_e <= cat(
      ifc_ifd_reqvalid_e, ifc_ifd_errinv_e, ifc_ifd_uncached_e, lit(16, width: 5), pcxreq_e[39..38],
      ifc_ifd_thrid_e, pcxreq_e[37..0], lit(0, width: 2)
    )
    ifd_ifc_miladdr4_i2 <= cat(mil_entry3[2], mil_entry2[2], mil_entry1[2], mil_entry0[2])
    ifd_ifc_iobpkt_i2 <= fill_addr_i2[37]
    fill_addr_adj <= cat(fill_addr_i2[40..3], ifc_ifd_filladdr4_i2, fill_addr_i2[1..0])
    ifd_inv_wrway_i2 <= icaddr_i2[39..38]
    ifq_erb_wrindex_f <= wraddr_f[7..0]
    ifq_ict_wrtag_f <= cat(wraddr_f[38], wraddr_f[35..8])
    ifq_icd_index_bf <= icaddr_i2[9..0]
    ifq_icd_wrway_bf <= icaddr_i2[39..38]
    ifd_ifc_cpxreq_i1 <= cat(inq_cpxpkt_i1[144], inq_cpxpkt_i1[143..140])
    ifd_inv_ifqop_i2 <= ifqop_i2
    parity_i2 <= ((par_i2 ^ swc_i2) ^ ifd_ifc_cpxue_i2.replicate(4))
    tag_par_i2 <= (par0_out ^ ifd_ifc_cpxue_i2)
    icdata_i2 <= cat(
      parity_i2[3], ifqop_i2[127..96], swpla3_out, parity_i2[2], ifqop_i2[95..64], swpla2_out,
      parity_i2[1], ifqop_i2[63..32], swpla1_out, parity_i2[0], ifqop_i2[31..0], swpla0_out
    )
    ifq_icd_wrdata_i2 <= icdata_i2
    ifd_ifc_cpxreq_nxt <= ifqop_i1[143..140]
    ifd_ifc_cpxthr_nxt <= ifqop_i1[135..134]
    ifd_ifc_cpxvld_i2 <= ifqop_i2[144]
    ifd_ifc_4bpkt_i2 <= ifqop_i2[130]
    ifd_ifc_cpxce_i2 <= ifqop_i2[137]
    ifd_ifc_cpxue_i2 <= ifqop_i2[138]
    ifd_ifc_cpxms_i2 <= ifqop_i2[139]
    ifd_ifc_cpxnc_i2 <= ifqop_i2[136]
    ifd_ifc_fwd2ic_i2 <= ifqop_i2[103]
    asi_va_i1 <= cat(
      asi_fwd_index[11..10], lsu_ifu_asi_addr[15..13], asi_fwd_index[9..0], lsu_ifu_asi_addr[2..0]
    )
    ifd_ifc_asi_vachklo_i2 <= (reduce_or(asi_va_i2[16..4]) | reduce_or(asi_va_i2[2..0]))
    ifd_ifc_asiaddr_i2 <= asi_va_i2[4..3]
    asi_addr_i2 <= cat(tag_par_i2, asi_va_i2[17..16], ifqop_i2[27..0], asi_va_i2[12..3])
    bist_addr_i2 <= cat(
      lit(0, width: 1), mbist_icache_way, lit(0, width: 28), mbist_icache_index, mbist_icache_word,
      lit(0, width: 1)
    )
    observe_imiss_paddr_s <= imiss_paddr_s
    lcl_paddr_s <= pcs_reg_q
    pcs_reg_si <= lit(0, width: 8)
    milcmp0_a <= imiss_paddr_s[39..5]
    milcmp0_b <= mil_entry0[37..3]
    milcmp0_valid <= lit(1, width: 1)
    milcmp1_a <= imiss_paddr_s[39..5]
    milcmp1_b <= mil_entry1[37..3]
    milcmp1_valid <= lit(1, width: 1)
    milcmp2_a <= imiss_paddr_s[39..5]
    milcmp2_b <= mil_entry2[37..3]
    milcmp2_valid <= lit(1, width: 1)
    milcmp3_a <= imiss_paddr_s[39..5]
    milcmp3_b <= mil_entry3[37..3]
    milcmp3_valid <= lit(1, width: 1)
    tag_par_in <= cat(lit(0, width: 1).replicate(4), imiss_paddr_s[39..12])
    ckenmil0_en_l <= (~ifc_ifd_ldmil_sel_new[0])
    ckenmil0_tm_l <= (~se)
    ckenmil1_en_l <= (~ifc_ifd_ldmil_sel_new[1])
    ckenmil1_tm_l <= (~se)
    ckenmil2_en_l <= (~ifc_ifd_ldmil_sel_new[2])
    ckenmil2_tm_l <= (~se)
    ckenmil3_en_l <= (~ifc_ifd_ldmil_sel_new[3])
    ckenmil3_tm_l <= (~se)
    mil0_si <= lit(0, width: 41)
    mil1_si <= lit(0, width: 41)
    mil2_si <= lit(0, width: 41)
    mil3_si <= lit(0, width: 41)
    milreq_mux_sel0_l <= ifc_ifd_milreq_sel_d_l[0]
    milreq_mux_sel1_l <= ifc_ifd_milreq_sel_d_l[1]
    milreq_mux_sel2_l <= ifc_ifd_milreq_sel_d_l[2]
    milreq_mux_sel3_l <= ifc_ifd_milreq_sel_d_l[3]
    pcxreq_reg_si <= lit(0, width: 41)
    milfill_mux_sel0_l <= ifc_ifd_milfill_sel_i2_l[0]
    milfill_mux_sel1_l <= ifc_ifd_milfill_sel_i2_l[1]
    milfill_mux_sel2_l <= ifc_ifd_milfill_sel_i2_l[2]
    milfill_mux_sel3_l <= ifc_ifd_milfill_sel_i2_l[3]
    icadr_mux_in3 <= cat(wraddr_f, lit(0, width: 2))
    wraddr_reg_din <= icaddr_i2[40..2]
    wraddr_f <= wraddr_reg_q
    wraddr_reg_si <= lit(0, width: 39)
    ckenibuf_en_l <= (~ifc_ifd_ld_inq_i1)
    ckenibuf_tm_l <= (~se)
    ibuf_si <= lit(0, width: 145)
    ckenifop_tm_l <= (~se)
    ifqop_reg_si <= lit(0, width: 145)
    swpla0_in <= ifqop_i2[31..0]
    swpla1_in <= ifqop_i2[63..32]
    swpla2_in <= ifqop_i2[95..64]
    swpla3_in <= ifqop_i2[127..96]
    par0_in <= ifqop_i2[31..0]
    par1_in <= ifqop_i2[63..32]
    par2_in <= ifqop_i2[95..64]
    par3_in <= ifqop_i2[127..96]
    fillinst_mux_in0 <= icdata_i2[134..102]
    fillinst_mux_in1 <= icdata_i2[100..68]
    fillinst_mux_in2 <= icdata_i2[66..34]
    fillinst_mux_in3 <= icdata_i2[32..0]
    fillinst_mux_sel0_l <= ifc_ifd_finst_sel_l[0]
    fillinst_mux_sel1_l <= ifc_ifd_finst_sel_l[1]
    fillinst_mux_sel2_l <= ifc_ifd_finst_sel_l[2]
    fillinst_mux_sel3_l <= ifc_ifd_finst_sel_l[3]
    stxa_ff_din <= lsu_ifu_stxa_data[47..32]
    stxa_ff_si <= lit(0, width: 16)
    asi_fwd_index <= asifwd_mx_dout
    asifwd_mx_in0 <= cat(lsu_ifu_asi_addr[17..16], lsu_ifu_asi_addr[12..3])
    asifwd_mx_in1 <= cat(ifqop_i2[81..80], ifqop_i2[76..67])
    asi_va_i2 <= asi_addr_reg_q
    asi_addr_reg_si <= lit(0, width: 18)
    s0_in <= imiss_paddr_s[1..0]
    s1_in <= pcxreq_e[40]
    s2_in <= fill_addr_i2[2]
    pcxreq_d_40_3 <= mil_pcxreq_d[40..3]
    pcxreq_d <= cat(pcxreq_d_40_3, ifc_ifd_pcxline_adj_d)
    stxa_data_pkt_127_0 <= lsu_ifu_stxa_data[31..0].replicate(4)
    stxa_data_pkt_138_138 <= lsu_ifu_stxa_data[32]
    stxa_data_pkt_143_140 <= cat(lit(1, width: 1), lsu_ifu_stxa_data[34..32])
    stxa_data_pkt <= cat(
      lit(0, width: 1), stxa_data_pkt_143_140, lit(0, width: 1), stxa_data_pkt_138_138,
      lit(0, width: 2), lit(0, width: 2), lit(0, width: 6), stxa_data_pkt_127_0
    )
    fwd_data_pkt_127_0 <= ifqop_i2[31..0].replicate(4)
    fwd_data_pkt_137_128 <= ifqop_i2[137..128]
    fwd_data_pkt_138_138 <= ifqop_i2[32]
    fwd_data_pkt_144_139 <= ifqop_i2[144..139]
    fwd_data_pkt <= cat(fwd_data_pkt_144_139, fwd_data_pkt_138_138, fwd_data_pkt_137_128, fwd_data_pkt_127_0)
    ifq_erb_asidata_i2_31_0 <= ifqop_i2[31..0]
    ifq_erb_asidata_i2 <= cat(stxa_ff_q, ifq_erb_asidata_i2_31_0)
    ifd_ifc_milhit_s <= cat(milcmp3_hit, milcmp2_hit, milcmp1_hit, milcmp0_hit)
    swc_i2 <= cat(swpla3_out, swpla2_out, swpla1_out, swpla0_out)
    par_i2 <= cat(par3_out, par2_out, par1_out, par0_out)
    so <= lit(0, width: 1)
  end
end

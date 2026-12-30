# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_tlu_intdp.v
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

# design/sys/iop/sparc/tlu/rtl/sparc_tlu_intdp.v:56 (fixed configuration)
class SparcTluIntdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_tlu_intdp"
  end

  output :int_pending_i2_l, width: 4
  output :ind_inc_thrid_i1, width: 5
  output :ind_inc_type_i1, width: 2
  output :tlu_lsu_int_ldxa_data_w2, width: 64
  output :int_tlu_rstid_m, width: 6
  output :tlu_lsu_pcxpkt, width: 26
  output :so
  input :rclk
  input :se
  input :si
  input :tlu_rst_l
  input :lsu_tlu_st_rs3_data_g, width: 64
  input :inc_ind_ld_int_i1, width: 4
  input :inc_ind_rstthr_i1, width: 4
  input :inc_ind_asi_thr, width: 4
  input :inc_ind_asi_wr_indr, width: 4
  input :inc_ind_indr_grant, width: 4
  input :inc_ind_thr_m, width: 4
  input :inc_ind_asi_wr_inrr, width: 4
  input :inc_ind_asi_rd_invr, width: 4
  input :inc_indr_req_valid
  input :inc_indr_req_thrid, width: 2
  input :tlu_asi_rdata_mxsel_g, width: 4
  input :tlu_asi_queue_rdata_g, width: 8
  input :tlu_scpd_asi_rdata_g, width: 64
  input :lsu_ind_intpkt_id, width: 6
  input :lsu_ind_intpkt_type, width: 2
  input :lsu_ind_intpkt_thr, width: 5

  wire :local_rst
  wire :int_tlu_asi_data, width: 64
  wire :int_id_i1, width: 6
  wire :t0_rstid_i2, width: 6
  wire :t1_rstid_i2, width: 6
  wire :t2_rstid_i2, width: 6
  wire :t3_rstid_i2, width: 6
  wire :next_t0_rstid_i1, width: 6
  wire :next_t1_rstid_i1, width: 6
  wire :next_t2_rstid_i1, width: 6
  wire :next_t3_rstid_i1, width: 6
  wire :inrr_dec_i1, width: 64
  wire :inrr_rd_data_i2, width: 64
  wire :t0_inrr_i2, width: 64
  wire :t1_inrr_i2, width: 64
  wire :t2_inrr_i2, width: 64
  wire :t3_inrr_i2, width: 64
  wire :t0_inrr_aw_i2, width: 64
  wire :t1_inrr_aw_i2, width: 64
  wire :t2_inrr_aw_i2, width: 64
  wire :t3_inrr_aw_i2, width: 64
  wire :t0_inrr_arw_i1, width: 64
  wire :t1_inrr_arw_i1, width: 64
  wire :t2_inrr_arw_i1, width: 64
  wire :t3_inrr_arw_i1, width: 64
  wire :next_t0_inrr_i1, width: 64
  wire :next_t1_inrr_i1, width: 64
  wire :next_t2_inrr_i1, width: 64
  wire :next_t3_inrr_i1, width: 64
  wire :new_t0_inrr_i1, width: 64
  wire :new_t1_inrr_i1, width: 64
  wire :new_t2_inrr_i1, width: 64
  wire :new_t3_inrr_i1, width: 64
  wire :t0_asi_wr_data, width: 64
  wire :t1_asi_wr_data, width: 64
  wire :t2_asi_wr_data, width: 64
  wire :t3_asi_wr_data, width: 64
  wire :t0_invr_i3, width: 6
  wire :t1_invr_i3, width: 6
  wire :t2_invr_i3, width: 6
  wire :t3_invr_i3, width: 6
  wire :t0_invr_i2, width: 6
  wire :t1_invr_i2, width: 6
  wire :t2_invr_i2, width: 6
  wire :t3_invr_i2, width: 6
  wire :invr_rd_data_i3, width: 6
  wire :pe_ivec_i3, width: 64
  wire :t0_pe_ivec_i3, width: 64
  wire :t1_pe_ivec_i3, width: 64
  wire :t2_pe_ivec_i3, width: 64
  wire :t3_pe_ivec_i3, width: 64
  wire :indr_wr_pkt, width: 11
  wire :indr_pcxpkt, width: 11
  wire :t0_indr, width: 11
  wire :t1_indr, width: 11
  wire :t2_indr, width: 11
  wire :t3_indr, width: 11
  wire :t0_indr_next, width: 11
  wire :t1_indr_next, width: 11
  wire :t2_indr_next, width: 11
  wire :t3_indr_next, width: 11
  wire :clk
  wire :rid_mux0_dout, width: 6
  wire :rid_mux0_sel
  wire :rid_mux1_dout, width: 6
  wire :rid_mux1_sel
  wire :rid_mux2_dout, width: 6
  wire :rid_mux2_sel
  wire :rid_mux3_dout, width: 6
  wire :rid_mux3_sel
  wire :rid0_reg_q, width: 6
  wire :rid0_reg_si, width: 6
  wire :rid1_reg_q, width: 6
  wire :rid1_reg_si, width: 6
  wire :rid2_reg_q, width: 6
  wire :rid2_reg_si, width: 6
  wire :rid3_reg_q, width: 6
  wire :rid3_reg_si, width: 6
  wire :tlurid_mux_dout, width: 6
  wire :tlurid_mux_sel0_l
  wire :tlurid_mux_sel1_l
  wire :tlurid_mux_sel2_l
  wire :tlurid_mux_sel3_l
  wire :iv_dec_out, width: 64
  wire :inrr_en_mux0_dout, width: 64
  wire :inrr_en_mux0_sel
  wire :inrr_en_mux1_dout, width: 64
  wire :inrr_en_mux1_sel
  wire :inrr_en_mux2_dout, width: 64
  wire :inrr_en_mux2_sel
  wire :inrr_en_mux3_dout, width: 64
  wire :inrr_en_mux3_sel
  wire :t0_inrr_q, width: 64
  wire :t0_inrr_si, width: 64
  wire :t1_inrr_q, width: 64
  wire :t1_inrr_si, width: 64
  wire :t2_inrr_q, width: 64
  wire :t2_inrr_si, width: 64
  wire :t3_inrr_q, width: 64
  wire :t3_inrr_si, width: 64
  wire :inrr_rd_mux_dout, width: 64
  wire :inrr_rd_mux_sel0_l
  wire :inrr_rd_mux_sel1_l
  wire :inrr_rd_mux_sel2_l
  wire :inrr_rd_mux_sel3_l
  wire :zcmp0_zero
  wire :zcmp1_zero
  wire :zcmp2_zero
  wire :zcmp3_zero
  wire :t0_invr_penc_out, width: 6
  wire :t1_invr_penc_out, width: 6
  wire :t2_invr_penc_out, width: 6
  wire :t3_invr_penc_out, width: 6
  wire :t0_invr_q, width: 6
  wire :t0_invr_si, width: 6
  wire :t1_invr_q, width: 6
  wire :t1_invr_si, width: 6
  wire :t2_invr_q, width: 6
  wire :t2_invr_si, width: 6
  wire :t3_invr_q, width: 6
  wire :t3_invr_si, width: 6
  wire :invr_rd_mux_dout, width: 6
  wire :invr_rd_mux_sel0_l
  wire :invr_rd_mux_sel1_l
  wire :invr_rd_mux_sel2_l
  wire :invr_rd_mux_sel3_l
  wire :asi_rd_mux_dout, width: 64
  wire :asi_rd_mux_in0, width: 64
  wire :asi_rd_mux_in3, width: 64
  wire :asi_rd_mux_sel0_l
  wire :asi_rd_mux_sel1_l
  wire :asi_rd_mux_sel2_l
  wire :asi_rd_mux_sel3_l
  wire :dff_tlu_lsu_int_ldxa_data_w2_q, width: 64
  wire :dff_tlu_lsu_int_ldxa_data_w2_si, width: 64
  wire :inrr_pe_dec_out, width: 64
  wire :t0_indr_mux_dout, width: 11
  wire :t0_indr_mux_sel
  wire :t1_indr_mux_dout, width: 11
  wire :t1_indr_mux_sel
  wire :t2_indr_mux_dout, width: 11
  wire :t2_indr_mux_sel
  wire :t3_indr_mux_dout, width: 11
  wire :t3_indr_mux_sel
  wire :t0_indr_reg_q, width: 11
  wire :t0_indr_reg_si, width: 11
  wire :t1_indr_reg_q, width: 11
  wire :t1_indr_reg_si, width: 11
  wire :t2_indr_reg_q, width: 11
  wire :t2_indr_reg_si, width: 11
  wire :t3_indr_reg_q, width: 11
  wire :t3_indr_reg_si, width: 11
  wire :int_dsp_mux_dout, width: 11
  wire :int_dsp_mux_sel0_l
  wire :int_dsp_mux_sel1_l
  wire :int_dsp_mux_sel2_l
  wire :int_dsp_mux_sel3_l

  instance :rid_mux0, DpMux2es314, SIZE: 6
  port [:rid_mux0, :dout] => :rid_mux0_dout
  port :t0_rstid_i2 => [:rid_mux0, :in0]
  port :int_id_i1 => [:rid_mux0, :in1]
  port :rid_mux0_sel => [:rid_mux0, :sel]

  instance :rid_mux1, DpMux2es314, SIZE: 6
  port [:rid_mux1, :dout] => :rid_mux1_dout
  port :t1_rstid_i2 => [:rid_mux1, :in0]
  port :int_id_i1 => [:rid_mux1, :in1]
  port :rid_mux1_sel => [:rid_mux1, :sel]

  instance :rid_mux2, DpMux2es314, SIZE: 6
  port [:rid_mux2, :dout] => :rid_mux2_dout
  port :t2_rstid_i2 => [:rid_mux2, :in0]
  port :int_id_i1 => [:rid_mux2, :in1]
  port :rid_mux2_sel => [:rid_mux2, :sel]

  instance :rid_mux3, DpMux2es314, SIZE: 6
  port [:rid_mux3, :dout] => :rid_mux3_dout
  port :t3_rstid_i2 => [:rid_mux3, :in0]
  port :int_id_i1 => [:rid_mux3, :in1]
  port :rid_mux3_sel => [:rid_mux3, :sel]

  instance :rid0_reg, DffS98, SIZE: 6
  port :next_t0_rstid_i1 => [:rid0_reg, :din]
  port :clk => [:rid0_reg, :clk]
  port [:rid0_reg, :q] => :rid0_reg_q
  port :se => [:rid0_reg, :se]
  port :rid0_reg_si => [:rid0_reg, :si]

  instance :rid1_reg, DffS98, SIZE: 6
  port :next_t1_rstid_i1 => [:rid1_reg, :din]
  port :clk => [:rid1_reg, :clk]
  port [:rid1_reg, :q] => :rid1_reg_q
  port :se => [:rid1_reg, :se]
  port :rid1_reg_si => [:rid1_reg, :si]

  instance :rid2_reg, DffS98, SIZE: 6
  port :next_t2_rstid_i1 => [:rid2_reg, :din]
  port :clk => [:rid2_reg, :clk]
  port [:rid2_reg, :q] => :rid2_reg_q
  port :se => [:rid2_reg, :se]
  port :rid2_reg_si => [:rid2_reg, :si]

  instance :rid3_reg, DffS98, SIZE: 6
  port :next_t3_rstid_i1 => [:rid3_reg, :din]
  port :clk => [:rid3_reg, :clk]
  port [:rid3_reg, :q] => :rid3_reg_q
  port :se => [:rid3_reg, :se]
  port :rid3_reg_si => [:rid3_reg, :si]

  instance :tlurid_mux, DpMux4ds344, SIZE: 6
  port [:tlurid_mux, :dout] => :tlurid_mux_dout
  port :t0_rstid_i2 => [:tlurid_mux, :in0]
  port :t1_rstid_i2 => [:tlurid_mux, :in1]
  port :t2_rstid_i2 => [:tlurid_mux, :in2]
  port :t3_rstid_i2 => [:tlurid_mux, :in3]
  port :tlurid_mux_sel0_l => [:tlurid_mux, :sel0_l]
  port :tlurid_mux_sel1_l => [:tlurid_mux, :sel1_l]
  port :tlurid_mux_sel2_l => [:tlurid_mux, :sel2_l]
  port :tlurid_mux_sel3_l => [:tlurid_mux, :sel3_l]

  instance :iv_dec, SparcTluDec64
  port [:iv_dec, :out] => :iv_dec_out
  port :int_id_i1 => [:iv_dec, :_in]

  instance :inrr_en_mux0, DpMux2es277, SIZE: 64
  port [:inrr_en_mux0, :dout] => :inrr_en_mux0_dout
  port :t0_inrr_arw_i1 => [:inrr_en_mux0, :in0]
  port :new_t0_inrr_i1 => [:inrr_en_mux0, :in1]
  port :inrr_en_mux0_sel => [:inrr_en_mux0, :sel]

  instance :inrr_en_mux1, DpMux2es277, SIZE: 64
  port [:inrr_en_mux1, :dout] => :inrr_en_mux1_dout
  port :t1_inrr_arw_i1 => [:inrr_en_mux1, :in0]
  port :new_t1_inrr_i1 => [:inrr_en_mux1, :in1]
  port :inrr_en_mux1_sel => [:inrr_en_mux1, :sel]

  instance :inrr_en_mux2, DpMux2es277, SIZE: 64
  port [:inrr_en_mux2, :dout] => :inrr_en_mux2_dout
  port :t2_inrr_arw_i1 => [:inrr_en_mux2, :in0]
  port :new_t2_inrr_i1 => [:inrr_en_mux2, :in1]
  port :inrr_en_mux2_sel => [:inrr_en_mux2, :sel]

  instance :inrr_en_mux3, DpMux2es277, SIZE: 64
  port [:inrr_en_mux3, :dout] => :inrr_en_mux3_dout
  port :t3_inrr_arw_i1 => [:inrr_en_mux3, :in0]
  port :new_t3_inrr_i1 => [:inrr_en_mux3, :in1]
  port :inrr_en_mux3_sel => [:inrr_en_mux3, :sel]

  instance :t0_inrr, DffrS345, SIZE: 64
  port :next_t0_inrr_i1 => [:t0_inrr, :din]
  port :clk => [:t0_inrr, :clk]
  port :local_rst => [:t0_inrr, :rst]
  port [:t0_inrr, :q] => :t0_inrr_q
  port :se => [:t0_inrr, :se]
  port :t0_inrr_si => [:t0_inrr, :si]

  instance :t1_inrr, DffrS345, SIZE: 64
  port :next_t1_inrr_i1 => [:t1_inrr, :din]
  port :clk => [:t1_inrr, :clk]
  port :local_rst => [:t1_inrr, :rst]
  port [:t1_inrr, :q] => :t1_inrr_q
  port :se => [:t1_inrr, :se]
  port :t1_inrr_si => [:t1_inrr, :si]

  instance :t2_inrr, DffrS345, SIZE: 64
  port :next_t2_inrr_i1 => [:t2_inrr, :din]
  port :clk => [:t2_inrr, :clk]
  port :local_rst => [:t2_inrr, :rst]
  port [:t2_inrr, :q] => :t2_inrr_q
  port :se => [:t2_inrr, :se]
  port :t2_inrr_si => [:t2_inrr, :si]

  instance :t3_inrr, DffrS345, SIZE: 64
  port :next_t3_inrr_i1 => [:t3_inrr, :din]
  port :clk => [:t3_inrr, :clk]
  port :local_rst => [:t3_inrr, :rst]
  port [:t3_inrr, :q] => :t3_inrr_q
  port :se => [:t3_inrr, :se]
  port :t3_inrr_si => [:t3_inrr, :si]

  instance :inrr_rd_mux, DpMux4ds278, SIZE: 64
  port [:inrr_rd_mux, :dout] => :inrr_rd_mux_dout
  port :t0_inrr_i2 => [:inrr_rd_mux, :in0]
  port :t1_inrr_i2 => [:inrr_rd_mux, :in1]
  port :t2_inrr_i2 => [:inrr_rd_mux, :in2]
  port :t3_inrr_i2 => [:inrr_rd_mux, :in3]
  port :inrr_rd_mux_sel0_l => [:inrr_rd_mux, :sel0_l]
  port :inrr_rd_mux_sel1_l => [:inrr_rd_mux, :sel1_l]
  port :inrr_rd_mux_sel2_l => [:inrr_rd_mux, :sel2_l]
  port :inrr_rd_mux_sel3_l => [:inrr_rd_mux, :sel3_l]

  instance :zcmp0, SparcTluZcmp64
  port [:zcmp0, :zero] => :zcmp0_zero
  port :t0_inrr_i2 => [:zcmp0, :_in]

  instance :zcmp1, SparcTluZcmp64
  port [:zcmp1, :zero] => :zcmp1_zero
  port :t1_inrr_i2 => [:zcmp1, :_in]

  instance :zcmp2, SparcTluZcmp64
  port [:zcmp2, :zero] => :zcmp2_zero
  port :t2_inrr_i2 => [:zcmp2, :_in]

  instance :zcmp3, SparcTluZcmp64
  port [:zcmp3, :zero] => :zcmp3_zero
  port :t3_inrr_i2 => [:zcmp3, :_in]

  instance :t0_invr_penc, SparcTluPenc64
  port [:t0_invr_penc, :out] => :t0_invr_penc_out
  port :t0_inrr_i2 => [:t0_invr_penc, :_in]

  instance :t1_invr_penc, SparcTluPenc64
  port [:t1_invr_penc, :out] => :t1_invr_penc_out
  port :t1_inrr_i2 => [:t1_invr_penc, :_in]

  instance :t2_invr_penc, SparcTluPenc64
  port [:t2_invr_penc, :out] => :t2_invr_penc_out
  port :t2_inrr_i2 => [:t2_invr_penc, :_in]

  instance :t3_invr_penc, SparcTluPenc64
  port [:t3_invr_penc, :out] => :t3_invr_penc_out
  port :t3_inrr_i2 => [:t3_invr_penc, :_in]

  instance :t0_invr, DffS98, SIZE: 6
  port :t0_invr_i2 => [:t0_invr, :din]
  port :clk => [:t0_invr, :clk]
  port [:t0_invr, :q] => :t0_invr_q
  port :se => [:t0_invr, :se]
  port :t0_invr_si => [:t0_invr, :si]

  instance :t1_invr, DffS98, SIZE: 6
  port :t1_invr_i2 => [:t1_invr, :din]
  port :clk => [:t1_invr, :clk]
  port [:t1_invr, :q] => :t1_invr_q
  port :se => [:t1_invr, :se]
  port :t1_invr_si => [:t1_invr, :si]

  instance :t2_invr, DffS98, SIZE: 6
  port :t2_invr_i2 => [:t2_invr, :din]
  port :clk => [:t2_invr, :clk]
  port [:t2_invr, :q] => :t2_invr_q
  port :se => [:t2_invr, :se]
  port :t2_invr_si => [:t2_invr, :si]

  instance :t3_invr, DffS98, SIZE: 6
  port :t3_invr_i2 => [:t3_invr, :din]
  port :clk => [:t3_invr, :clk]
  port [:t3_invr, :q] => :t3_invr_q
  port :se => [:t3_invr, :se]
  port :t3_invr_si => [:t3_invr, :si]

  instance :invr_rd_mux, DpMux4ds344, SIZE: 6
  port [:invr_rd_mux, :dout] => :invr_rd_mux_dout
  port :t0_invr_i3 => [:invr_rd_mux, :in0]
  port :t1_invr_i3 => [:invr_rd_mux, :in1]
  port :t2_invr_i3 => [:invr_rd_mux, :in2]
  port :t3_invr_i3 => [:invr_rd_mux, :in3]
  port :invr_rd_mux_sel0_l => [:invr_rd_mux, :sel0_l]
  port :invr_rd_mux_sel1_l => [:invr_rd_mux, :sel1_l]
  port :invr_rd_mux_sel2_l => [:invr_rd_mux, :sel2_l]
  port :invr_rd_mux_sel3_l => [:invr_rd_mux, :sel3_l]

  instance :asi_rd_mux, DpMux4ds278, SIZE: 64
  port [:asi_rd_mux, :dout] => :asi_rd_mux_dout
  port :asi_rd_mux_in0 => [:asi_rd_mux, :in0]
  port :inrr_rd_data_i2 => [:asi_rd_mux, :in1]
  port :tlu_scpd_asi_rdata_g => [:asi_rd_mux, :in2]
  port :asi_rd_mux_in3 => [:asi_rd_mux, :in3]
  port :asi_rd_mux_sel0_l => [:asi_rd_mux, :sel0_l]
  port :asi_rd_mux_sel1_l => [:asi_rd_mux, :sel1_l]
  port :asi_rd_mux_sel2_l => [:asi_rd_mux, :sel2_l]
  port :asi_rd_mux_sel3_l => [:asi_rd_mux, :sel3_l]

  instance :dff_tlu_lsu_int_ldxa_data_w2, DffS79, SIZE: 64
  port :int_tlu_asi_data => [:dff_tlu_lsu_int_ldxa_data_w2, :din]
  port :clk => [:dff_tlu_lsu_int_ldxa_data_w2, :clk]
  port [:dff_tlu_lsu_int_ldxa_data_w2, :q] => :dff_tlu_lsu_int_ldxa_data_w2_q
  port :se => [:dff_tlu_lsu_int_ldxa_data_w2, :se]
  port :dff_tlu_lsu_int_ldxa_data_w2_si => [:dff_tlu_lsu_int_ldxa_data_w2, :si]

  instance :inrr_pe_dec, SparcTluDec64
  port [:inrr_pe_dec, :out] => :inrr_pe_dec_out
  port :invr_rd_data_i3 => [:inrr_pe_dec, :_in]

  instance :t0_indr_mux, DpMux2es346, SIZE: 11
  port [:t0_indr_mux, :dout] => :t0_indr_mux_dout
  port :t0_indr => [:t0_indr_mux, :in0]
  port :indr_wr_pkt => [:t0_indr_mux, :in1]
  port :t0_indr_mux_sel => [:t0_indr_mux, :sel]

  instance :t1_indr_mux, DpMux2es346, SIZE: 11
  port [:t1_indr_mux, :dout] => :t1_indr_mux_dout
  port :t1_indr => [:t1_indr_mux, :in0]
  port :indr_wr_pkt => [:t1_indr_mux, :in1]
  port :t1_indr_mux_sel => [:t1_indr_mux, :sel]

  instance :t2_indr_mux, DpMux2es346, SIZE: 11
  port [:t2_indr_mux, :dout] => :t2_indr_mux_dout
  port :t2_indr => [:t2_indr_mux, :in0]
  port :indr_wr_pkt => [:t2_indr_mux, :in1]
  port :t2_indr_mux_sel => [:t2_indr_mux, :sel]

  instance :t3_indr_mux, DpMux2es346, SIZE: 11
  port [:t3_indr_mux, :dout] => :t3_indr_mux_dout
  port :t3_indr => [:t3_indr_mux, :in0]
  port :indr_wr_pkt => [:t3_indr_mux, :in1]
  port :t3_indr_mux_sel => [:t3_indr_mux, :sel]

  instance :t0_indr_reg, DffS103, SIZE: 11
  port :t0_indr_next => [:t0_indr_reg, :din]
  port :clk => [:t0_indr_reg, :clk]
  port [:t0_indr_reg, :q] => :t0_indr_reg_q
  port :se => [:t0_indr_reg, :se]
  port :t0_indr_reg_si => [:t0_indr_reg, :si]

  instance :t1_indr_reg, DffS103, SIZE: 11
  port :t1_indr_next => [:t1_indr_reg, :din]
  port :clk => [:t1_indr_reg, :clk]
  port [:t1_indr_reg, :q] => :t1_indr_reg_q
  port :se => [:t1_indr_reg, :se]
  port :t1_indr_reg_si => [:t1_indr_reg, :si]

  instance :t2_indr_reg, DffS103, SIZE: 11
  port :t2_indr_next => [:t2_indr_reg, :din]
  port :clk => [:t2_indr_reg, :clk]
  port [:t2_indr_reg, :q] => :t2_indr_reg_q
  port :se => [:t2_indr_reg, :se]
  port :t2_indr_reg_si => [:t2_indr_reg, :si]

  instance :t3_indr_reg, DffS103, SIZE: 11
  port :t3_indr_next => [:t3_indr_reg, :din]
  port :clk => [:t3_indr_reg, :clk]
  port [:t3_indr_reg, :q] => :t3_indr_reg_q
  port :se => [:t3_indr_reg, :se]
  port :t3_indr_reg_si => [:t3_indr_reg, :si]

  instance :int_dsp_mux, DpMux4ds347, SIZE: 11
  port [:int_dsp_mux, :dout] => :int_dsp_mux_dout
  port :t0_indr => [:int_dsp_mux, :in0]
  port :t1_indr => [:int_dsp_mux, :in1]
  port :t2_indr => [:int_dsp_mux, :in2]
  port :t3_indr => [:int_dsp_mux, :in3]
  port :int_dsp_mux_sel0_l => [:int_dsp_mux, :sel0_l]
  port :int_dsp_mux_sel1_l => [:int_dsp_mux, :sel1_l]
  port :int_dsp_mux_sel2_l => [:int_dsp_mux, :sel2_l]
  port :int_dsp_mux_sel3_l => [:int_dsp_mux, :sel3_l]

  behavior do
    clk <= rclk
    local_rst <= (~tlu_rst_l)
    int_id_i1 <= lsu_ind_intpkt_id
    ind_inc_type_i1 <= lsu_ind_intpkt_type
    ind_inc_thrid_i1 <= lsu_ind_intpkt_thr
    new_t0_inrr_i1 <= (inrr_dec_i1 | t0_inrr_arw_i1)
    new_t1_inrr_i1 <= (inrr_dec_i1 | t1_inrr_arw_i1)
    new_t2_inrr_i1 <= (inrr_dec_i1 | t2_inrr_arw_i1)
    new_t3_inrr_i1 <= (inrr_dec_i1 | t3_inrr_arw_i1)
    t0_asi_wr_data <= (~((~lsu_tlu_st_rs3_data_g) & inc_ind_asi_wr_inrr[0].replicate(64)))
    t1_asi_wr_data <= (~((~lsu_tlu_st_rs3_data_g) & inc_ind_asi_wr_inrr[1].replicate(64)))
    t2_asi_wr_data <= (~((~lsu_tlu_st_rs3_data_g) & inc_ind_asi_wr_inrr[2].replicate(64)))
    t3_asi_wr_data <= (~((~lsu_tlu_st_rs3_data_g) & inc_ind_asi_wr_inrr[3].replicate(64)))
    t0_inrr_aw_i2 <= (t0_inrr_i2 & t0_asi_wr_data)
    t1_inrr_aw_i2 <= (t1_inrr_i2 & t1_asi_wr_data)
    t2_inrr_aw_i2 <= (t2_inrr_i2 & t2_asi_wr_data)
    t3_inrr_aw_i2 <= (t3_inrr_i2 & t3_asi_wr_data)
    t0_pe_ivec_i3 <= (pe_ivec_i3 & inc_ind_asi_rd_invr[0].replicate(64))
    t1_pe_ivec_i3 <= (pe_ivec_i3 & inc_ind_asi_rd_invr[1].replicate(64))
    t2_pe_ivec_i3 <= (pe_ivec_i3 & inc_ind_asi_rd_invr[2].replicate(64))
    t3_pe_ivec_i3 <= (pe_ivec_i3 & inc_ind_asi_rd_invr[3].replicate(64))
    t0_inrr_arw_i1 <= (t0_inrr_aw_i2 & (~t0_pe_ivec_i3))
    t1_inrr_arw_i1 <= (t1_inrr_aw_i2 & (~t1_pe_ivec_i3))
    t2_inrr_arw_i1 <= (t2_inrr_aw_i2 & (~t2_pe_ivec_i3))
    t3_inrr_arw_i1 <= (t3_inrr_aw_i2 & (~t3_pe_ivec_i3))
    indr_wr_pkt <= cat(lsu_tlu_st_rs3_data_g[12..8], lsu_tlu_st_rs3_data_g[5..0])
    tlu_lsu_pcxpkt <= cat(
      inc_indr_req_valid, lit(9, width: 5), inc_indr_req_thrid, lit(0, width: 2), lit(0, width: 3),
      indr_pcxpkt[10..6], lit(0, width: 2), indr_pcxpkt[5..0]
    )
    next_t0_rstid_i1 <= rid_mux0_dout
    rid_mux0_sel <= inc_ind_rstthr_i1[0]
    next_t1_rstid_i1 <= rid_mux1_dout
    rid_mux1_sel <= inc_ind_rstthr_i1[1]
    next_t2_rstid_i1 <= rid_mux2_dout
    rid_mux2_sel <= inc_ind_rstthr_i1[2]
    next_t3_rstid_i1 <= rid_mux3_dout
    rid_mux3_sel <= inc_ind_rstthr_i1[3]
    t0_rstid_i2 <= rid0_reg_q
    rid0_reg_si <= lit(0, width: 6)
    t1_rstid_i2 <= rid1_reg_q
    rid1_reg_si <= lit(0, width: 6)
    t2_rstid_i2 <= rid2_reg_q
    rid2_reg_si <= lit(0, width: 6)
    t3_rstid_i2 <= rid3_reg_q
    rid3_reg_si <= lit(0, width: 6)
    int_tlu_rstid_m <= tlurid_mux_dout
    tlurid_mux_sel0_l <= (~inc_ind_thr_m[0])
    tlurid_mux_sel1_l <= (~inc_ind_thr_m[1])
    tlurid_mux_sel2_l <= (~inc_ind_thr_m[2])
    tlurid_mux_sel3_l <= (~inc_ind_thr_m[3])
    inrr_dec_i1 <= iv_dec_out
    next_t0_inrr_i1 <= inrr_en_mux0_dout
    inrr_en_mux0_sel <= inc_ind_ld_int_i1[0]
    next_t1_inrr_i1 <= inrr_en_mux1_dout
    inrr_en_mux1_sel <= inc_ind_ld_int_i1[1]
    next_t2_inrr_i1 <= inrr_en_mux2_dout
    inrr_en_mux2_sel <= inc_ind_ld_int_i1[2]
    next_t3_inrr_i1 <= inrr_en_mux3_dout
    inrr_en_mux3_sel <= inc_ind_ld_int_i1[3]
    t0_inrr_i2 <= t0_inrr_q
    t0_inrr_si <= lit(0, width: 64)
    t1_inrr_i2 <= t1_inrr_q
    t1_inrr_si <= lit(0, width: 64)
    t2_inrr_i2 <= t2_inrr_q
    t2_inrr_si <= lit(0, width: 64)
    t3_inrr_i2 <= t3_inrr_q
    t3_inrr_si <= lit(0, width: 64)
    inrr_rd_data_i2 <= inrr_rd_mux_dout
    inrr_rd_mux_sel0_l <= (~inc_ind_asi_thr[0])
    inrr_rd_mux_sel1_l <= (~inc_ind_asi_thr[1])
    inrr_rd_mux_sel2_l <= (~inc_ind_asi_thr[2])
    inrr_rd_mux_sel3_l <= (~inc_ind_asi_thr[3])
    t0_invr_i2 <= t0_invr_penc_out
    t1_invr_i2 <= t1_invr_penc_out
    t2_invr_i2 <= t2_invr_penc_out
    t3_invr_i2 <= t3_invr_penc_out
    t0_invr_i3 <= t0_invr_q
    t0_invr_si <= lit(0, width: 6)
    t1_invr_i3 <= t1_invr_q
    t1_invr_si <= lit(0, width: 6)
    t2_invr_i3 <= t2_invr_q
    t2_invr_si <= lit(0, width: 6)
    t3_invr_i3 <= t3_invr_q
    t3_invr_si <= lit(0, width: 6)
    invr_rd_data_i3 <= invr_rd_mux_dout
    invr_rd_mux_sel0_l <= (~inc_ind_asi_thr[0])
    invr_rd_mux_sel1_l <= (~inc_ind_asi_thr[1])
    invr_rd_mux_sel2_l <= (~inc_ind_asi_thr[2])
    invr_rd_mux_sel3_l <= (~inc_ind_asi_thr[3])
    int_tlu_asi_data <= asi_rd_mux_dout
    asi_rd_mux_in0 <= cat(lit(0, width: 58), invr_rd_data_i3)
    asi_rd_mux_in3 <= cat(lit(0, width: 50), tlu_asi_queue_rdata_g, lit(0, width: 6))
    asi_rd_mux_sel0_l <= (~tlu_asi_rdata_mxsel_g[0])
    asi_rd_mux_sel1_l <= (~tlu_asi_rdata_mxsel_g[1])
    asi_rd_mux_sel2_l <= (~tlu_asi_rdata_mxsel_g[2])
    asi_rd_mux_sel3_l <= (~tlu_asi_rdata_mxsel_g[3])
    tlu_lsu_int_ldxa_data_w2 <= dff_tlu_lsu_int_ldxa_data_w2_q
    dff_tlu_lsu_int_ldxa_data_w2_si <= lit(0, width: 64)
    pe_ivec_i3 <= inrr_pe_dec_out
    t0_indr_next <= t0_indr_mux_dout
    t0_indr_mux_sel <= inc_ind_asi_wr_indr[0]
    t1_indr_next <= t1_indr_mux_dout
    t1_indr_mux_sel <= inc_ind_asi_wr_indr[1]
    t2_indr_next <= t2_indr_mux_dout
    t2_indr_mux_sel <= inc_ind_asi_wr_indr[2]
    t3_indr_next <= t3_indr_mux_dout
    t3_indr_mux_sel <= inc_ind_asi_wr_indr[3]
    t0_indr <= t0_indr_reg_q
    t0_indr_reg_si <= lit(0, width: 11)
    t1_indr <= t1_indr_reg_q
    t1_indr_reg_si <= lit(0, width: 11)
    t2_indr <= t2_indr_reg_q
    t2_indr_reg_si <= lit(0, width: 11)
    t3_indr <= t3_indr_reg_q
    t3_indr_reg_si <= lit(0, width: 11)
    indr_pcxpkt <= int_dsp_mux_dout
    int_dsp_mux_sel0_l <= (~inc_ind_indr_grant[0])
    int_dsp_mux_sel1_l <= (~inc_ind_indr_grant[1])
    int_dsp_mux_sel2_l <= (~inc_ind_indr_grant[2])
    int_dsp_mux_sel3_l <= (~inc_ind_indr_grant[3])
    int_pending_i2_l <= cat(zcmp3_zero, zcmp2_zero, zcmp1_zero, zcmp0_zero)
    so <= lit(0, width: 1)
  end
end

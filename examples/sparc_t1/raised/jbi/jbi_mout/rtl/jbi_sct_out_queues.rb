# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_sct_out_queues.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_sct_out_queues.v:36 (fixed configuration)
class JbiSctOutQueues < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_sct_out_queues"
  end

  output :sctrdq_trans_count, width: 4
  output :sctrdq_data1_4
  output :sctrdq_install_state
  output :sctrdq_unmapped_error
  output :sctrdq_jid, width: 6
  output :sctrdq_data, width: 128
  output :sctrdq_ue_err
  output :mout_scb_jbus_wr_ack
  input :scbuf_jbi_data, width: 32
  input :scbuf_jbi_ctag_vld
  input :scbuf_jbi_ue_err
  input :sctrdq_dec_count
  input :sctrdq_dequeue
  input :testmux_sel
  input :hold
  input :rst_tri_en
  input :cclk
  input :crst_l
  input :clk
  input :rst_l
  input :tx_en_local_m1
  input :arst_l

  wire :state, width: 6
  wire :saved_jid, width: 6
  wire :inc_count_cntr, width: 4
  wire :inc_count_cntr_presync, width: 4
  wire :inc_count_cntr_sync, width: 4
  wire :scbuf_jbi_data_p1, width: 32
  wire :save_sctrdq_header
  wire :sctrdq_enqueue
  wire :sctrdq_inc_count
  wire :start_running_ue
  wire :next_state, width: 6
  wire :tx_en
  wire :scbuf_jbi_ctag_vld_p1
  wire :scbuf_jbi_ue_err_p1
  wire :critical_byte, width: 2
  wire :read_write
  wire :tag, width: 12
  wire :tag_destination, width: 2
  wire :tag_read_write
  wire :tag_subline
  wire :tag_install_state
  wire :tag_unmapped_error
  wire :tag_jid, width: 6
  wire :trans_type, width: 2
  wire :saved_subline
  wire :saved_install_state
  wire :saved_unmapped_error
  wire :ue
  wire :ue_p1
  wire :sctrdq_full
  wire :sctrdq_empty
  wire :next_inc_count_cntr, width: 4
  wire :inc_count_cntr_rst_l
  wire :next_inc_count_cntr_presync, width: 4
  wire :inc_count_cntr_presync_en
  wire :next_inc_count_cntr_sync, width: 4
  wire :next_sctrdq_trans_count, width: 4
  wire :state_reg_q, width: 6
  wire :sctrdq_attr_out, width: 10
  wire :sctrdq_attr_in, width: 10
  wire :sctrdq_flush

  instance :u_dff_ctu_jbi_tx_en_mout_ff, DffNs, SIZE: 1
  port :tx_en_local_m1 => [:u_dff_ctu_jbi_tx_en_mout_ff, :din]
  port :cclk => [:u_dff_ctu_jbi_tx_en_mout_ff, :clk]
  port [:u_dff_ctu_jbi_tx_en_mout_ff, :q] => :tx_en

  instance :scbuf_jbi_data_p1_reg, DffNs47, SIZE: 32
  port :scbuf_jbi_data => [:scbuf_jbi_data_p1_reg, :din]
  port :cclk => [:scbuf_jbi_data_p1_reg, :clk]
  port [:scbuf_jbi_data_p1_reg, :q] => :scbuf_jbi_data_p1

  instance :scbuf_jbi_ctag_vld_p1_reg, DffNs, SIZE: 1
  port :scbuf_jbi_ctag_vld => [:scbuf_jbi_ctag_vld_p1_reg, :din]
  port :cclk => [:scbuf_jbi_ctag_vld_p1_reg, :clk]
  port [:scbuf_jbi_ctag_vld_p1_reg, :q] => :scbuf_jbi_ctag_vld_p1

  instance :scbuf_jbi_ue_err_p1_reg, DffNs, SIZE: 1
  port :scbuf_jbi_ue_err => [:scbuf_jbi_ue_err_p1_reg, :din]
  port :cclk => [:scbuf_jbi_ue_err_p1_reg, :clk]
  port [:scbuf_jbi_ue_err_p1_reg, :q] => :scbuf_jbi_ue_err_p1

  instance :state_reg, DffrlNs234, SIZE: 6
  port :next_state => [:state_reg, :din]
  port :cclk => [:state_reg, :clk]
  port :crst_l => [:state_reg, :rst_l]
  port [:state_reg, :q] => :state_reg_q

  instance :saved_subline_reg, DffeNs22, SIZE: 1
  port :tag_subline => [:saved_subline_reg, :din]
  port :save_sctrdq_header => [:saved_subline_reg, :en]
  port :cclk => [:saved_subline_reg, :clk]
  port [:saved_subline_reg, :q] => :saved_subline

  instance :saved_install_state_reg, DffeNs22, SIZE: 1
  port :tag_install_state => [:saved_install_state_reg, :din]
  port :save_sctrdq_header => [:saved_install_state_reg, :en]
  port :cclk => [:saved_install_state_reg, :clk]
  port [:saved_install_state_reg, :q] => :saved_install_state

  instance :saved_unmapped_error_reg, DffeNs22, SIZE: 1
  port :tag_unmapped_error => [:saved_unmapped_error_reg, :din]
  port :save_sctrdq_header => [:saved_unmapped_error_reg, :en]
  port :cclk => [:saved_unmapped_error_reg, :clk]
  port [:saved_unmapped_error_reg, :q] => :saved_unmapped_error

  instance :saved_jid_reg, DffeNs31, SIZE: 6
  port :tag_jid => [:saved_jid_reg, :din]
  port :save_sctrdq_header => [:saved_jid_reg, :en]
  port :cclk => [:saved_jid_reg, :clk]
  port [:saved_jid_reg, :q] => :saved_jid

  instance :ue_p1_reg, DffrlNs20, SIZE: 1
  port :ue => [:ue_p1_reg, :din]
  port :cclk => [:ue_p1_reg, :clk]
  port :crst_l => [:ue_p1_reg, :rst_l]
  port [:ue_p1_reg, :q] => :ue_p1

  instance :sctrdq, JbiSctrdq
  port [:sctrdq, :full] => :sctrdq_full
  port [:sctrdq, :data_out] => :sctrdq_data
  port [:sctrdq, :attr_out] => :sctrdq_attr_out
  port [:sctrdq, :empty] => :sctrdq_empty
  port :sctrdq_enqueue => [:sctrdq, :enqueue]
  port :sctrdq_attr_in => [:sctrdq, :attr_in]
  port :scbuf_jbi_data_p1 => [:sctrdq, :data_in]
  port :sctrdq_flush => [:sctrdq, :flush]
  port :cclk => [:sctrdq, :cclk]
  port :tx_en => [:sctrdq, :tx_en]
  port :crst_l => [:sctrdq, :crst_l]
  port :sctrdq_dequeue => [:sctrdq, :dequeue]
  port :clk => [:sctrdq, :clk]
  port :rst_l => [:sctrdq, :rst_l]
  port :hold => [:sctrdq, :hold]
  port :testmux_sel => [:sctrdq, :testmux_sel]
  port :rst_tri_en => [:sctrdq, :rst_tri_en]
  port :arst_l => [:sctrdq, :arst_l]

  instance :inc_count_cntr_reg, DffrlNs, SIZE: 4
  port :next_inc_count_cntr => [:inc_count_cntr_reg, :din]
  port :cclk => [:inc_count_cntr_reg, :clk]
  port :inc_count_cntr_rst_l => [:inc_count_cntr_reg, :rst_l]
  port [:inc_count_cntr_reg, :q] => :inc_count_cntr

  instance :inc_count_cntr_presync_reg, DffeNs29, SIZE: 4
  port :next_inc_count_cntr_presync => [:inc_count_cntr_presync_reg, :din]
  port :inc_count_cntr_presync_en => [:inc_count_cntr_presync_reg, :en]
  port :cclk => [:inc_count_cntr_presync_reg, :clk]
  port [:inc_count_cntr_presync_reg, :q] => :inc_count_cntr_presync

  instance :inc_count_cntr_sync_reg, DffNs25, SIZE: 4
  port :next_inc_count_cntr_sync => [:inc_count_cntr_sync_reg, :din]
  port :clk => [:inc_count_cntr_sync_reg, :clk]
  port [:inc_count_cntr_sync_reg, :q] => :inc_count_cntr_sync

  instance :sctrdq_trans_count_reg, DffrlNs, SIZE: 4
  port :next_sctrdq_trans_count => [:sctrdq_trans_count_reg, :din]
  port :clk => [:sctrdq_trans_count_reg, :clk]
  port :rst_l => [:sctrdq_trans_count_reg, :rst_l]
  port [:sctrdq_trans_count_reg, :q] => :sctrdq_trans_count

  behavior do
    critical_byte <= scbuf_jbi_data_p1[14..13]
    read_write <= scbuf_jbi_data_p1[12]
    tag <= scbuf_jbi_data_p1[11..0]
    tag_destination <= tag[11..10]
    tag_read_write <= tag[9]
    tag_subline <= tag[8]
    tag_install_state <= tag[6]
    tag_unmapped_error <= tag[7]
    tag_jid <= tag[5..0]
    _trans_type_1 = (((scbuf_jbi_ctag_vld_p1 & (tag_destination == lit(2, width: 2))) & read_write) & (~tag_subline))
    _trans_type_2 = mux((((scbuf_jbi_ctag_vld_p1 & (tag_destination == lit(2, width: 2))) & read_write) & tag_subline), lit(2, width: 2), mux(_trans_type_1, lit(3, width: 2), lit(0, width: 2)))
    trans_type <= mux(((scbuf_jbi_ctag_vld_p1 & (tag_destination == lit(2, width: 2))) & (~read_write)), lit(1, width: 2), _trans_type_2)
    _start_running_ue_3 = case_expr((cat(state, trans_type) & lit(252, width: 8)), {
      64 => lit(1, width: 1),
      68 => lit(0, width: 1),
      72 => lit(0, width: 1),
      76 => lit(0, width: 1),
      80 => lit(0, width: 1),
      84 => lit(0, width: 1),
      88 => lit(0, width: 1),
      92 => lit(0, width: 1),
      96 => lit(0, width: 1),
      100 => lit(0, width: 1),
      104 => lit(0, width: 1),
      108 => lit(0, width: 1),
      112 => lit(0, width: 1),
      116 => lit(0, width: 1),
      120 => lit(0, width: 1),
      124 => lit(0, width: 1),
      128 => lit(1, width: 1),
      132 => lit(0, width: 1),
      136 => lit(0, width: 1),
      140 => lit(0, width: 1),
      144 => lit(1, width: 1),
      148 => lit(0, width: 1),
      152 => lit(0, width: 1),
      156 => lit(0, width: 1),
      160 => lit(1, width: 1),
      164 => lit(0, width: 1),
      168 => lit(0, width: 1),
      172 => lit(0, width: 1)
    }, default: ((cat(state, trans_type) & lit(252, width: 8)) == lit(176, width: 8)), width: 1)
    start_running_ue <= case_expr(cat(state, trans_type), {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: _start_running_ue_3, width: 1)
    mout_scb_jbus_wr_ack <= mux((cat(state, trans_type) == lit(0, width: 8)), lit(0, width: 1), (cat(state, trans_type) == lit(1, width: 8)))
    _sctrdq_inc_count_4 = case_expr((cat(state, trans_type) & lit(252, width: 8)), {
      64 => lit(0, width: 1),
      68 => lit(0, width: 1),
      72 => lit(0, width: 1),
      76 => lit(0, width: 1),
      80 => lit(0, width: 1),
      84 => lit(0, width: 1),
      88 => lit(0, width: 1),
      92 => lit(0, width: 1),
      96 => lit(0, width: 1),
      100 => lit(0, width: 1),
      104 => lit(0, width: 1),
      108 => lit(0, width: 1),
      112 => lit(0, width: 1),
      116 => lit(0, width: 1),
      120 => lit(0, width: 1),
      124 => lit(1, width: 1),
      128 => lit(0, width: 1),
      132 => lit(0, width: 1),
      136 => lit(0, width: 1),
      140 => lit(0, width: 1),
      144 => lit(0, width: 1),
      148 => lit(0, width: 1),
      152 => lit(0, width: 1),
      156 => lit(0, width: 1),
      160 => lit(0, width: 1),
      164 => lit(0, width: 1),
      168 => lit(0, width: 1),
      172 => lit(0, width: 1),
      176 => lit(0, width: 1),
      180 => lit(0, width: 1),
      184 => lit(0, width: 1)
    }, default: ((cat(state, trans_type) & lit(252, width: 8)) == lit(188, width: 8)), width: 1)
    sctrdq_inc_count <= case_expr(cat(state, trans_type), {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: _sctrdq_inc_count_4, width: 1)
    _sctrdq_enqueue_5 = case_expr((cat(state, trans_type) & lit(252, width: 8)), {
      64 => lit(1, width: 1),
      68 => lit(1, width: 1),
      72 => lit(1, width: 1),
      76 => lit(1, width: 1),
      80 => lit(0, width: 1),
      84 => lit(0, width: 1),
      88 => lit(0, width: 1),
      92 => lit(0, width: 1),
      96 => lit(0, width: 1),
      100 => lit(0, width: 1),
      104 => lit(0, width: 1),
      108 => lit(0, width: 1),
      112 => lit(0, width: 1),
      116 => lit(0, width: 1),
      120 => lit(0, width: 1),
      124 => lit(0, width: 1),
      128 => lit(1, width: 1),
      132 => lit(1, width: 1),
      136 => lit(1, width: 1),
      140 => lit(1, width: 1),
      144 => lit(1, width: 1),
      148 => lit(1, width: 1),
      152 => lit(1, width: 1),
      156 => lit(1, width: 1),
      160 => lit(1, width: 1),
      164 => lit(1, width: 1),
      168 => lit(1, width: 1),
      172 => lit(1, width: 1),
      176 => lit(1, width: 1),
      180 => lit(1, width: 1),
      184 => lit(1, width: 1)
    }, default: ((cat(state, trans_type) & lit(252, width: 8)) == lit(188, width: 8)), width: 1)
    sctrdq_enqueue <= case_expr(cat(state, trans_type), {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: _sctrdq_enqueue_5, width: 1)
    save_sctrdq_header <= case_expr(cat(state, trans_type), {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(1, width: 1)
    }, default: (cat(state, trans_type) == lit(3, width: 8)), width: 1)
    _next_state_6 = case_expr((cat(state, trans_type) & lit(252, width: 8)), {
      64 => lit(17, width: 6),
      68 => lit(18, width: 6),
      72 => lit(19, width: 6),
      76 => lit(20, width: 6),
      80 => lit(21, width: 6),
      84 => lit(22, width: 6),
      88 => lit(23, width: 6),
      92 => lit(24, width: 6),
      96 => lit(25, width: 6),
      100 => lit(26, width: 6),
      104 => lit(27, width: 6),
      108 => lit(28, width: 6),
      112 => lit(29, width: 6),
      116 => lit(30, width: 6),
      120 => lit(31, width: 6),
      124 => lit(0, width: 6),
      128 => lit(33, width: 6),
      132 => lit(34, width: 6),
      136 => lit(35, width: 6),
      140 => lit(36, width: 6),
      144 => lit(37, width: 6),
      148 => lit(38, width: 6),
      152 => lit(39, width: 6),
      156 => lit(40, width: 6),
      160 => lit(41, width: 6),
      164 => lit(42, width: 6),
      168 => lit(43, width: 6),
      172 => lit(44, width: 6),
      176 => lit(45, width: 6),
      180 => lit(46, width: 6),
      184 => lit(47, width: 6)
    }, default: lit(0, width: 6), width: 6)
    next_state <= case_expr(cat(state, trans_type), {
      0 => lit(0, width: 6),
      1 => lit(0, width: 6),
      2 => lit(16, width: 6),
      3 => lit(32, width: 6)
    }, default: _next_state_6, width: 6)
    ue <= mux(start_running_ue, scbuf_jbi_ue_err_p1, (scbuf_jbi_ue_err_p1 | ue_p1))
    next_inc_count_cntr <= mux(sctrdq_inc_count, (inc_count_cntr + lit(1, width: 4)).resize(4), inc_count_cntr)
    inc_count_cntr_rst_l <= (~tx_en)
    next_inc_count_cntr_presync <= next_inc_count_cntr
    inc_count_cntr_presync_en <= tx_en
    next_inc_count_cntr_sync <= inc_count_cntr_presync
    next_sctrdq_trans_count <= mux(sctrdq_dec_count, ((sctrdq_trans_count + inc_count_cntr_sync).resize(4) - lit(1, width: 4)), (sctrdq_trans_count + inc_count_cntr_sync).resize(4))
    state <= state_reg_q
    sctrdq_ue_err <= sctrdq_attr_out[0]
    sctrdq_jid <= sctrdq_attr_out[6..1]
    sctrdq_unmapped_error <= sctrdq_attr_out[7]
    sctrdq_install_state <= sctrdq_attr_out[8]
    sctrdq_data1_4 <= sctrdq_attr_out[9]
    sctrdq_attr_in <= cat(saved_subline, saved_install_state, saved_unmapped_error, saved_jid, ue)
    sctrdq_flush <= lit(0, width: 1)
  end
end

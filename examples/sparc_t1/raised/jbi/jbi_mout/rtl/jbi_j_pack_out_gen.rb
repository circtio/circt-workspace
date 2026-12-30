# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_j_pack_out_gen.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_j_pack_out_gen.v:32 (fixed configuration)
class JbiJPackOutGen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_j_pack_out_gen"
  end

  output :jbi_io_j_pack0, width: 3
  output :jbi_io_j_pack0_en
  output :jbi_io_j_pack1, width: 3
  output :jbi_io_j_pack1_en
  input :min_snp_launch
  input :send_aok_off
  input :send_aok_on
  input :send_dok_off
  input :send_dok_on
  input :dok_fatal_req_csr
  input :dok_fatal_req_sctag, width: 4
  input :csr_jbi_error_config_fe_enb
  input :clk
  input :rst_l
  input :cclk
  input :crst_l
  input :tx_en_local_m1

  wire :cohack_valid
  wire :send_dok_fatal
  wire :state, width: 2
  wire :cohack_dequeue
  wire :next_state, width: 2
  wire :jbi_io_j_pack_out, width: 3
  wire :tx_en
  wire :next_sctag_req_p1
  wire :sctag_req_p1
  wire :set_sctag_req_p2
  wire :clr_sctag_req_p2
  wire :sctag_req_p2
  wire :next_sctag_req_presync
  wire :sctag_req_presync_en
  wire :sctag_req_presync
  wire :next_sctag_req_sync
  wire :sctag_req_sync

  instance :u_dff_ctu_jbi_tx_en_mout_ff, DffNs, SIZE: 1
  port :tx_en_local_m1 => [:u_dff_ctu_jbi_tx_en_mout_ff, :din]
  port :cclk => [:u_dff_ctu_jbi_tx_en_mout_ff, :clk]
  port [:u_dff_ctu_jbi_tx_en_mout_ff, :q] => :tx_en

  instance :state_reg, DffrlNs236, SIZE: 2
  port :next_state => [:state_reg, :din]
  port :clk => [:state_reg, :clk]
  port :rst_l => [:state_reg, :rst_l]
  port [:state_reg, :q] => :state

  instance :snoop_out_queue, JbiSnoopOutQueue
  port [:snoop_out_queue, :valid] => :cohack_valid
  port :min_snp_launch => [:snoop_out_queue, :enqueue]
  port :cohack_dequeue => [:snoop_out_queue, :dequeue]
  port :clk => [:snoop_out_queue, :clk]
  port :rst_l => [:snoop_out_queue, :rst_l]

  instance :sctag_req_p1_reg, DffNs, SIZE: 1
  port :next_sctag_req_p1 => [:sctag_req_p1_reg, :din]
  port :cclk => [:sctag_req_p1_reg, :clk]
  port [:sctag_req_p1_reg, :q] => :sctag_req_p1

  instance :sctag_req_p2_reg, SrffrlNs
  port [:sctag_req_p2_reg, :q] => :sctag_req_p2
  port :set_sctag_req_p2 => [:sctag_req_p2_reg, :set]
  port :clr_sctag_req_p2 => [:sctag_req_p2_reg, :clr]
  port :crst_l => [:sctag_req_p2_reg, :rst_l]
  port :cclk => [:sctag_req_p2_reg, :clk]

  instance :sctag_req_presync_reg, DffeNs22, SIZE: 1
  port :next_sctag_req_presync => [:sctag_req_presync_reg, :din]
  port :sctag_req_presync_en => [:sctag_req_presync_reg, :en]
  port :cclk => [:sctag_req_presync_reg, :clk]
  port [:sctag_req_presync_reg, :q] => :sctag_req_presync

  instance :sctag_req_sync_reg, DffNs, SIZE: 1
  port :next_sctag_req_sync => [:sctag_req_sync_reg, :din]
  port :clk => [:sctag_req_sync_reg, :clk]
  port [:sctag_req_sync_reg, :q] => :sctag_req_sync

  behavior do
    _jbi_io_j_pack_out_1 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) == lit(0, width: 8))
    _jbi_io_j_pack_out_2 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(224, width: 8))
    _jbi_io_j_pack_out_3 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(240, width: 8))
    _jbi_io_j_pack_out_4 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(248, width: 8))
    _jbi_io_j_pack_out_5 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(252, width: 8))
    _jbi_io_j_pack_out_6 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(254, width: 8))
    _jbi_io_j_pack_out_7 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) == lit(1, width: 8))
    _jbi_io_j_pack_out_8 = (cat(state, send_dok_fatal, send_aok_off, send_dok_off, send_aok_on, send_dok_on, cohack_valid) & lit(192, width: 8))
    _jbi_io_j_pack_out_9 = case_expr(_jbi_io_j_pack_out_8, {
      64 => lit(7, width: 3),
      128 => lit(7, width: 3),
      192 => lit(7, width: 3)
    }, default: lit(0, width: 3), width: 3)
    _jbi_io_j_pack_out_10 = mux((_jbi_io_j_pack_out_6 == lit(2, width: 8)), lit(7, width: 3), mux(_jbi_io_j_pack_out_7, lit(1, width: 3), _jbi_io_j_pack_out_9))
    _jbi_io_j_pack_out_11 = mux((_jbi_io_j_pack_out_4 == lit(8, width: 8)), lit(6, width: 3), mux((_jbi_io_j_pack_out_5 == lit(4, width: 8)), lit(5, width: 3), _jbi_io_j_pack_out_10))
    _jbi_io_j_pack_out_12 = mux((_jbi_io_j_pack_out_2 == lit(32, width: 8)), lit(7, width: 3), mux((_jbi_io_j_pack_out_3 == lit(16, width: 8)), lit(4, width: 3), _jbi_io_j_pack_out_11))
    jbi_io_j_pack_out <= mux(_jbi_io_j_pack_out_1, lit(0, width: 3), _jbi_io_j_pack_out_12)
    _cohack_dequeue_13 = mux((_jbi_io_j_pack_out_5 == lit(4, width: 8)), lit(0, width: 1), mux((_jbi_io_j_pack_out_6 == lit(2, width: 8)), lit(0, width: 1), _jbi_io_j_pack_out_7))
    _cohack_dequeue_14 = mux((_jbi_io_j_pack_out_3 == lit(16, width: 8)), lit(0, width: 1), mux((_jbi_io_j_pack_out_4 == lit(8, width: 8)), lit(0, width: 1), _cohack_dequeue_13))
    cohack_dequeue <= mux(_jbi_io_j_pack_out_1, lit(0, width: 1), mux((_jbi_io_j_pack_out_2 == lit(32, width: 8)), lit(0, width: 1), _cohack_dequeue_14))
    _next_state_15 = case_expr(_jbi_io_j_pack_out_8, {
      64 => lit(2, width: 2),
      128 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    _next_state_16 = mux((_jbi_io_j_pack_out_6 == lit(2, width: 8)), lit(0, width: 2), mux(_jbi_io_j_pack_out_7, lit(0, width: 2), _next_state_15))
    _next_state_17 = mux((_jbi_io_j_pack_out_4 == lit(8, width: 8)), lit(0, width: 2), mux((_jbi_io_j_pack_out_5 == lit(4, width: 8)), lit(0, width: 2), _next_state_16))
    _next_state_18 = mux((_jbi_io_j_pack_out_2 == lit(32, width: 8)), lit(1, width: 2), mux((_jbi_io_j_pack_out_3 == lit(16, width: 8)), lit(0, width: 2), _next_state_17))
    next_state <= mux(_jbi_io_j_pack_out_1, lit(0, width: 2), _next_state_18)
    jbi_io_j_pack0 <= jbi_io_j_pack_out
    jbi_io_j_pack0_en <= lit(1, width: 1)
    jbi_io_j_pack1 <= jbi_io_j_pack_out
    jbi_io_j_pack1_en <= lit(1, width: 1)
    next_sctag_req_p1 <= reduce_or(dok_fatal_req_sctag)
    set_sctag_req_p2 <= sctag_req_p1
    clr_sctag_req_p2 <= tx_en
    next_sctag_req_presync <= sctag_req_p2
    sctag_req_presync_en <= tx_en
    next_sctag_req_sync <= sctag_req_presync
    send_dok_fatal <= (dok_fatal_req_csr | (sctag_req_sync & csr_jbi_error_config_fe_enb))
  end
end

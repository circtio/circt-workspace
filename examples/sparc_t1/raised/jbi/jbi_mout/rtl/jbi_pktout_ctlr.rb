# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_pktout_ctlr.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_pktout_ctlr.v:38 (fixed configuration)
class JbiPktoutCtlr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_pktout_ctlr"
  end

  output :multiple_in_progress
  output :stream_break_point
  output :int_granted
  output :sct0rdq_dequeue
  output :sct1rdq_dequeue
  output :sct2rdq_dequeue
  output :sct3rdq_dequeue
  output :piorqq_dequeue
  output :pioackq_dequeue
  output :dbg_dequeue
  output :mout_scb0_jbus_rd_ack
  output :mout_scb1_jbus_rd_ack
  output :mout_scb2_jbus_rd_ack
  output :mout_scb3_jbus_rd_ack
  output :jbus_out_addr_cycle
  output :jbus_out_data_cycle
  output :alloc
  output :sel_j_adbus, width: 4
  output :sel_queue, width: 3
  input :grant
  input :multiple_ok
  input :int_req_type, width: 4
  input :int_requestors, width: 7
  input :ok_send_address_pkt
  input :ok_send_data_pkt_to_4
  input :ok_send_data_pkt_to_5
  input :clk
  input :rst_l

  wire :int_requestors_p1, width: 7
  wire :next_int_requestors_p1, width: 7
  wire :state, width: 3
  wire :sel_queue_demux, width: 7
  wire :dequeue
  wire :sel_use_last_req
  wire :rd_ack
  wire :next_state, width: 3

  instance :state_reg, DffrlNs9, SIZE: 3
  port :next_state => [:state_reg, :din]
  port :clk => [:state_reg, :clk]
  port :rst_l => [:state_reg, :rst_l]
  port [:state_reg, :q] => :state

  instance :int_requestors_p1_reg, DffNs201, SIZE: 7
  port :next_int_requestors_p1 => [:int_requestors_p1_reg, :din]
  port :clk => [:int_requestors_p1_reg, :clk]
  port [:int_requestors_p1_reg, :q] => :int_requestors_p1

  behavior do
    _rd_ack_1 = cat(
      state, grant, int_req_type, multiple_ok, ok_send_address_pkt, ok_send_data_pkt_to_4,
      ok_send_data_pkt_to_5
    )
    _rd_ack_2 = case_expr((_rd_ack_1 & lit(0xe00, width: 12)), {
      0x200 => lit(0, width: 1),
      0x400 => lit(0, width: 1)
    }, default: ((_rd_ack_1 & lit(0xe00, width: 12)) == lit(0x600, width: 12)), width: 1)
    _rd_ack_3 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(0, width: 1),
      0x130 => lit(0, width: 1),
      0x190 => lit(1, width: 1)
    }, default: _rd_ack_2, width: 1)
    _rd_ack_4 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(0, width: 1), _rd_ack_3)
    _rd_ack_5 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _rd_ack_4)
    _rd_ack_6 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _rd_ack_5)
    _rd_ack_7 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(0, width: 1), _rd_ack_6)
    _rd_ack_8 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _rd_ack_7)
    _rd_ack_9 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _rd_ack_8)
    _rd_ack_10 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _rd_ack_9)
    _rd_ack_11 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(0, width: 1), _rd_ack_10)
    _rd_ack_12 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _rd_ack_11)
    _rd_ack_13 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _rd_ack_12)
    _rd_ack_14 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _rd_ack_13)
    _rd_ack_15 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(0, width: 1), _rd_ack_14)
    _rd_ack_16 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _rd_ack_15)
    _rd_ack_17 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _rd_ack_16)
    _rd_ack_18 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(0, width: 1)
    }, default: _rd_ack_17, width: 1)
    _rd_ack_19 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(0, width: 1)
    }, default: _rd_ack_18, width: 1)
    _rd_ack_20 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(1, width: 1)
    }, default: _rd_ack_19, width: 1)
    rd_ack <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _rd_ack_20)
    _jbus_out_data_cycle_21 = case_expr((_rd_ack_1 & lit(0xe00, width: 12)), {
      0x200 => lit(1, width: 1),
      0x400 => lit(1, width: 1),
      0x600 => lit(1, width: 1)
    }, default: ((_rd_ack_1 & lit(0xe00, width: 12)) == lit(0x800, width: 12)), width: 1)
    _jbus_out_data_cycle_22 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(0, width: 1),
      0x130 => lit(0, width: 1),
      0x190 => lit(1, width: 1)
    }, default: _jbus_out_data_cycle_21, width: 1)
    _jbus_out_data_cycle_23 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_22)
    _jbus_out_data_cycle_24 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_23)
    _jbus_out_data_cycle_25 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_24)
    _jbus_out_data_cycle_26 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_25)
    _jbus_out_data_cycle_27 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_26)
    _jbus_out_data_cycle_28 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_27)
    _jbus_out_data_cycle_29 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_28)
    _jbus_out_data_cycle_30 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_29)
    _jbus_out_data_cycle_31 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_30)
    _jbus_out_data_cycle_32 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_31)
    _jbus_out_data_cycle_33 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_32)
    _jbus_out_data_cycle_34 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_33)
    _jbus_out_data_cycle_35 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_34)
    _jbus_out_data_cycle_36 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_35)
    _jbus_out_data_cycle_37 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(0, width: 1)
    }, default: _jbus_out_data_cycle_36, width: 1)
    _jbus_out_data_cycle_38 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(1, width: 1)
    }, default: _jbus_out_data_cycle_37, width: 1)
    _jbus_out_data_cycle_39 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(1, width: 1)
    }, default: _jbus_out_data_cycle_38, width: 1)
    jbus_out_data_cycle <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _jbus_out_data_cycle_39)
    _jbus_out_addr_cycle_40 = mux(((_rd_ack_1 & lit(0xff0, width: 12)) == lit(0x120, width: 12)), lit(1, width: 1), ((_rd_ack_1 & lit(0xff0, width: 12)) == lit(0x130, width: 12)))
    _jbus_out_addr_cycle_41 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(1, width: 1), _jbus_out_addr_cycle_40)
    _jbus_out_addr_cycle_42 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_41)
    _jbus_out_addr_cycle_43 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_42)
    _jbus_out_addr_cycle_44 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(1, width: 1), _jbus_out_addr_cycle_43)
    _jbus_out_addr_cycle_45 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_44)
    _jbus_out_addr_cycle_46 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_45)
    _jbus_out_addr_cycle_47 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_46)
    _jbus_out_addr_cycle_48 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(1, width: 1), _jbus_out_addr_cycle_47)
    _jbus_out_addr_cycle_49 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_48)
    _jbus_out_addr_cycle_50 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_49)
    _jbus_out_addr_cycle_51 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_50)
    _jbus_out_addr_cycle_52 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(1, width: 1), _jbus_out_addr_cycle_51)
    _jbus_out_addr_cycle_53 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_52)
    _jbus_out_addr_cycle_54 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_53)
    _jbus_out_addr_cycle_55 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(1, width: 1)
    }, default: _jbus_out_addr_cycle_54, width: 1)
    _jbus_out_addr_cycle_56 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(0, width: 1)
    }, default: _jbus_out_addr_cycle_55, width: 1)
    _jbus_out_addr_cycle_57 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(0, width: 1)
    }, default: _jbus_out_addr_cycle_56, width: 1)
    jbus_out_addr_cycle <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _jbus_out_addr_cycle_57)
    _stream_break_point_58 = mux(((_rd_ack_1 & lit(0xe00, width: 12)) == lit(0x200, width: 12)), lit(0, width: 1), ((_rd_ack_1 & lit(0xe00, width: 12)) == lit(0x400, width: 12)))
    _stream_break_point_59 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(1, width: 1),
      0x130 => lit(1, width: 1),
      0x190 => lit(1, width: 1)
    }, default: _stream_break_point_58, width: 1)
    _stream_break_point_60 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(1, width: 1), _stream_break_point_59)
    _stream_break_point_61 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _stream_break_point_60)
    _stream_break_point_62 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _stream_break_point_61)
    _stream_break_point_63 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(1, width: 1), _stream_break_point_62)
    _stream_break_point_64 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _stream_break_point_63)
    _stream_break_point_65 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _stream_break_point_64)
    _stream_break_point_66 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _stream_break_point_65)
    _stream_break_point_67 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(1, width: 1), _stream_break_point_66)
    _stream_break_point_68 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _stream_break_point_67)
    _stream_break_point_69 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _stream_break_point_68)
    _stream_break_point_70 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _stream_break_point_69)
    _stream_break_point_71 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(1, width: 1), _stream_break_point_70)
    _stream_break_point_72 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _stream_break_point_71)
    _stream_break_point_73 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _stream_break_point_72)
    _stream_break_point_74 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(1, width: 1)
    }, default: _stream_break_point_73, width: 1)
    _stream_break_point_75 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(0, width: 1)
    }, default: _stream_break_point_74, width: 1)
    _stream_break_point_76 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(1, width: 1),
      0x100 => lit(1, width: 1)
    }, default: _stream_break_point_75, width: 1)
    stream_break_point <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _stream_break_point_76)
    _multiple_in_progress_77 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(0, width: 1),
      0x130 => lit(0, width: 1),
      0x190 => lit(0, width: 1)
    }, default: ((_rd_ack_1 & lit(0xe00, width: 12)) == lit(0x200, width: 12)), width: 1)
    _multiple_in_progress_78 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(0, width: 1), _multiple_in_progress_77)
    _multiple_in_progress_79 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _multiple_in_progress_78)
    _multiple_in_progress_80 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _multiple_in_progress_79)
    _multiple_in_progress_81 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(0, width: 1), _multiple_in_progress_80)
    _multiple_in_progress_82 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _multiple_in_progress_81)
    _multiple_in_progress_83 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _multiple_in_progress_82)
    _multiple_in_progress_84 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _multiple_in_progress_83)
    _multiple_in_progress_85 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(0, width: 1), _multiple_in_progress_84)
    _multiple_in_progress_86 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _multiple_in_progress_85)
    _multiple_in_progress_87 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _multiple_in_progress_86)
    _multiple_in_progress_88 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _multiple_in_progress_87)
    _multiple_in_progress_89 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(0, width: 1), _multiple_in_progress_88)
    _multiple_in_progress_90 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _multiple_in_progress_89)
    _multiple_in_progress_91 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _multiple_in_progress_90)
    _multiple_in_progress_92 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(0, width: 1)
    }, default: _multiple_in_progress_91, width: 1)
    _multiple_in_progress_93 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(1, width: 1)
    }, default: _multiple_in_progress_92, width: 1)
    _multiple_in_progress_94 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(0, width: 1)
    }, default: _multiple_in_progress_93, width: 1)
    multiple_in_progress <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _multiple_in_progress_94)
    _int_granted_95 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(1, width: 1),
      0x130 => lit(1, width: 1)
    }, default: ((_rd_ack_1 & lit(0xff0, width: 12)) == lit(0x190, width: 12)), width: 1)
    _int_granted_96 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(1, width: 1), _int_granted_95)
    _int_granted_97 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _int_granted_96)
    _int_granted_98 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _int_granted_97)
    _int_granted_99 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(1, width: 1), _int_granted_98)
    _int_granted_100 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _int_granted_99)
    _int_granted_101 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _int_granted_100)
    _int_granted_102 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _int_granted_101)
    _int_granted_103 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(1, width: 1), _int_granted_102)
    _int_granted_104 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _int_granted_103)
    _int_granted_105 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _int_granted_104)
    _int_granted_106 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _int_granted_105)
    _int_granted_107 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(1, width: 1), _int_granted_106)
    _int_granted_108 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _int_granted_107)
    _int_granted_109 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _int_granted_108)
    _int_granted_110 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(1, width: 1)
    }, default: _int_granted_109, width: 1)
    _int_granted_111 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(1, width: 1)
    }, default: _int_granted_110, width: 1)
    _int_granted_112 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(1, width: 1)
    }, default: _int_granted_111, width: 1)
    int_granted <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _int_granted_112)
    _alloc_113 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x140, width: 12)), lit(0, width: 1), ((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x144, width: 12)))
    _alloc_114 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(0, width: 1)
    }, default: _alloc_113, width: 1)
    _alloc_115 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(0, width: 1)
    }, default: _alloc_114, width: 1)
    alloc <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _alloc_115)
    _dequeue_116 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(1, width: 1),
      0x130 => lit(1, width: 1),
      0x190 => lit(1, width: 1)
    }, default: _jbus_out_data_cycle_21, width: 1)
    _dequeue_117 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(1, width: 1), _dequeue_116)
    _dequeue_118 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _dequeue_117)
    _dequeue_119 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _dequeue_118)
    _dequeue_120 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(1, width: 1), _dequeue_119)
    _dequeue_121 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _dequeue_120)
    _dequeue_122 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _dequeue_121)
    _dequeue_123 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _dequeue_122)
    _dequeue_124 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(1, width: 1), _dequeue_123)
    _dequeue_125 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _dequeue_124)
    _dequeue_126 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _dequeue_125)
    _dequeue_127 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _dequeue_126)
    _dequeue_128 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(1, width: 1), _dequeue_127)
    _dequeue_129 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _dequeue_128)
    _dequeue_130 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _dequeue_129)
    _dequeue_131 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(1, width: 1)
    }, default: _dequeue_130, width: 1)
    _dequeue_132 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(1, width: 1)
    }, default: _dequeue_131, width: 1)
    _dequeue_133 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(1, width: 1)
    }, default: _dequeue_132, width: 1)
    dequeue <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _dequeue_133)
    _sel_use_last_req_134 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(0, width: 1),
      0x130 => lit(0, width: 1),
      0x190 => lit(0, width: 1)
    }, default: _jbus_out_data_cycle_21, width: 1)
    _sel_use_last_req_135 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(0, width: 1), _sel_use_last_req_134)
    _sel_use_last_req_136 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _sel_use_last_req_135)
    _sel_use_last_req_137 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 1), _sel_use_last_req_136)
    _sel_use_last_req_138 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(0, width: 1), _sel_use_last_req_137)
    _sel_use_last_req_139 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _sel_use_last_req_138)
    _sel_use_last_req_140 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _sel_use_last_req_139)
    _sel_use_last_req_141 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 1), _sel_use_last_req_140)
    _sel_use_last_req_142 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(0, width: 1), _sel_use_last_req_141)
    _sel_use_last_req_143 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _sel_use_last_req_142)
    _sel_use_last_req_144 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _sel_use_last_req_143)
    _sel_use_last_req_145 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 1), _sel_use_last_req_144)
    _sel_use_last_req_146 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(0, width: 1), _sel_use_last_req_145)
    _sel_use_last_req_147 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _sel_use_last_req_146)
    _sel_use_last_req_148 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 1), _sel_use_last_req_147)
    _sel_use_last_req_149 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 1),
      0x144 => lit(0, width: 1)
    }, default: _sel_use_last_req_148, width: 1)
    _sel_use_last_req_150 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 1),
      0x118 => lit(0, width: 1)
    }, default: _sel_use_last_req_149, width: 1)
    _sel_use_last_req_151 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 1),
      0x100 => lit(0, width: 1)
    }, default: _sel_use_last_req_150, width: 1)
    sel_use_last_req <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 1), _sel_use_last_req_151)
    _sel_j_adbus_152 = case_expr((_rd_ack_1 & lit(0xe00, width: 12)), {
      0x200 => lit(8, width: 4),
      0x400 => lit(9, width: 4),
      0x600 => lit(10, width: 4),
      0x800 => lit(5, width: 4)
    }, default: lit(0, width: 4), width: 4)
    _sel_j_adbus_153 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(1, width: 4),
      0x130 => lit(2, width: 4),
      0x190 => lit(11, width: 4)
    }, default: _sel_j_adbus_152, width: 4)
    _sel_j_adbus_154 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(4, width: 4), _sel_j_adbus_153)
    _sel_j_adbus_155 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 4), _sel_j_adbus_154)
    _sel_j_adbus_156 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 4), _sel_j_adbus_155)
    _sel_j_adbus_157 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(4, width: 4), _sel_j_adbus_156)
    _sel_j_adbus_158 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 4), _sel_j_adbus_157)
    _sel_j_adbus_159 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 4), _sel_j_adbus_158)
    _sel_j_adbus_160 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 4), _sel_j_adbus_159)
    _sel_j_adbus_161 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(4, width: 4), _sel_j_adbus_160)
    _sel_j_adbus_162 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 4), _sel_j_adbus_161)
    _sel_j_adbus_163 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 4), _sel_j_adbus_162)
    _sel_j_adbus_164 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 4), _sel_j_adbus_163)
    _sel_j_adbus_165 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(4, width: 4), _sel_j_adbus_164)
    _sel_j_adbus_166 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 4), _sel_j_adbus_165)
    _sel_j_adbus_167 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 4), _sel_j_adbus_166)
    _sel_j_adbus_168 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 4),
      0x144 => lit(3, width: 4)
    }, default: _sel_j_adbus_167, width: 4)
    _sel_j_adbus_169 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 4),
      0x118 => lit(7, width: 4)
    }, default: _sel_j_adbus_168, width: 4)
    _sel_j_adbus_170 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 4),
      0x100 => lit(6, width: 4)
    }, default: _sel_j_adbus_169, width: 4)
    sel_j_adbus <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 4), _sel_j_adbus_170)
    _next_state_171 = case_expr((_rd_ack_1 & lit(0xe00, width: 12)), {
      0x200 => lit(2, width: 3),
      0x400 => lit(3, width: 3)
    }, default: lit(0, width: 3), width: 3)
    _next_state_172 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x120 => lit(0, width: 3),
      0x130 => lit(0, width: 3),
      0x190 => lit(0, width: 3)
    }, default: _next_state_171, width: 3)
    _next_state_173 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x18c, width: 12)), lit(4, width: 3), _next_state_172)
    _next_state_174 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x180, width: 12)), lit(0, width: 3), _next_state_173)
    _next_state_175 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x180, width: 12)), lit(0, width: 3), _next_state_174)
    _next_state_176 = mux(((_rd_ack_1 & lit(0xffd, width: 12)) == lit(0x17d, width: 12)), lit(4, width: 3), _next_state_175)
    _next_state_177 = mux(((_rd_ack_1 & lit(0xff1, width: 12)) == lit(0x170, width: 12)), lit(0, width: 3), _next_state_176)
    _next_state_178 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x170, width: 12)), lit(0, width: 3), _next_state_177)
    _next_state_179 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x170, width: 12)), lit(0, width: 3), _next_state_178)
    _next_state_180 = mux(((_rd_ack_1 & lit(0xffe, width: 12)) == lit(0x16e, width: 12)), lit(4, width: 3), _next_state_179)
    _next_state_181 = mux(((_rd_ack_1 & lit(0xff2, width: 12)) == lit(0x160, width: 12)), lit(0, width: 3), _next_state_180)
    _next_state_182 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x160, width: 12)), lit(0, width: 3), _next_state_181)
    _next_state_183 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x160, width: 12)), lit(0, width: 3), _next_state_182)
    _next_state_184 = mux(((_rd_ack_1 & lit(0xffc, width: 12)) == lit(0x15c, width: 12)), lit(4, width: 3), _next_state_183)
    _next_state_185 = mux(((_rd_ack_1 & lit(0xff4, width: 12)) == lit(0x150, width: 12)), lit(0, width: 3), _next_state_184)
    _next_state_186 = mux(((_rd_ack_1 & lit(0xff8, width: 12)) == lit(0x150, width: 12)), lit(0, width: 3), _next_state_185)
    _next_state_187 = case_expr((_rd_ack_1 & lit(0xff4, width: 12)), {
      0x140 => lit(0, width: 3),
      0x144 => lit(0, width: 3)
    }, default: _next_state_186, width: 3)
    _next_state_188 = case_expr((_rd_ack_1 & lit(0xff8, width: 12)), {
      0x110 => lit(0, width: 3),
      0x118 => lit(1, width: 3)
    }, default: _next_state_187, width: 3)
    _next_state_189 = case_expr((_rd_ack_1 & lit(0xff0, width: 12)), {
      0x1a0 => lit(0, width: 3),
      0x100 => lit(0, width: 3)
    }, default: _next_state_188, width: 3)
    next_state <= mux(((_rd_ack_1 & lit(0xf00, width: 12)) == lit(0, width: 12)), lit(0, width: 3), _next_state_189)
    sel_queue_demux <= mux(sel_use_last_req, int_requestors_p1, int_requestors)
    next_int_requestors_p1 <= sel_queue_demux
    sct0rdq_dequeue <= (dequeue & sel_queue_demux[5])
    sct1rdq_dequeue <= (dequeue & sel_queue_demux[4])
    sct2rdq_dequeue <= (dequeue & sel_queue_demux[3])
    sct3rdq_dequeue <= (dequeue & sel_queue_demux[2])
    piorqq_dequeue <= (dequeue & sel_queue_demux[1])
    pioackq_dequeue <= (dequeue & sel_queue_demux[0])
    dbg_dequeue <= (dequeue & sel_queue_demux[6])
    mout_scb0_jbus_rd_ack <= (rd_ack & sel_queue_demux[5])
    mout_scb1_jbus_rd_ack <= (rd_ack & sel_queue_demux[4])
    mout_scb2_jbus_rd_ack <= (rd_ack & sel_queue_demux[3])
    mout_scb3_jbus_rd_ack <= (rd_ack & sel_queue_demux[2])
    _sel_queue_190 = mux((lit(1, width: 1) == sel_queue_demux[5]), lit(6, width: 3), mux((lit(1, width: 1) == sel_queue_demux[6]), lit(7, width: 3), lit(0, width: 3)))
    _sel_queue_191 = mux((lit(1, width: 1) == sel_queue_demux[3]), lit(4, width: 3), mux((lit(1, width: 1) == sel_queue_demux[4]), lit(5, width: 3), _sel_queue_190))
    _sel_queue_192 = mux((lit(1, width: 1) == sel_queue_demux[1]), lit(2, width: 3), mux((lit(1, width: 1) == sel_queue_demux[2]), lit(3, width: 3), _sel_queue_191))
    sel_queue <= mux((lit(1, width: 1) == sel_queue_demux[0]), lit(1, width: 3), _sel_queue_192)
  end
end

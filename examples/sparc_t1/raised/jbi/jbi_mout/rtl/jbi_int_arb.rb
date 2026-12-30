# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_int_arb.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_int_arb.v:56 (fixed configuration)
class JbiIntArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_int_arb"
  end

  output :sct0rdq_dec_count
  output :sct1rdq_dec_count
  output :sct2rdq_dec_count
  output :sct3rdq_dec_count
  output :piorqq_req_adv
  output :pioackq_req_adv
  output :dbg_req_adv
  output :int_req
  output :have_trans_waiting
  output :int_requestors, width: 7
  output :int_req_type, width: 4
  output :jbi_log_arb_myreq, width: 3
  output :jbi_log_arb_reqtype, width: 3
  input :sct0rdq_data1_4
  input :sct0rdq_trans_count, width: 4
  input :sct0rdq_ue_err
  input :sct0rdq_unmapped_error
  input :sct1rdq_data1_4
  input :sct1rdq_trans_count, width: 4
  input :sct1rdq_ue_err
  input :sct1rdq_unmapped_error
  input :sct2rdq_data1_4
  input :sct2rdq_trans_count, width: 4
  input :sct2rdq_ue_err
  input :sct2rdq_unmapped_error
  input :sct3rdq_data1_4
  input :sct3rdq_trans_count, width: 4
  input :sct3rdq_ue_err
  input :sct3rdq_unmapped_error
  input :piorqq_req
  input :piorqq_req_rw
  input :piorqq_req_dest, width: 2
  input :pioackq_req
  input :pioackq_ack_nack
  input :dbg_req_transparent
  input :dbg_req_arbitrate
  input :dbg_req_priority
  input :int_granted
  input :parked_on_us
  input :ok_send_address_pkt
  input :ok_send_data_pkt_to_4
  input :ok_send_data_pkt_to_5
  input :csr_jbi_debug_arb_aggr_arb
  input :clk
  input :rst_l

  wire :last_granted, width: 7
  wire :req_in, width: 7
  wire :req_cond, width: 7
  wire :single_cycle_req
  wire :no_req_needed
  wire :int_requestors_l1, width: 7
  wire :next_last_granted, width: 7
  wire :last_granted_en
  wire :jbi_log_arb_myreq_m1, width: 3
  wire :next_jbi_log_arb_myreq, width: 3
  wire :jbi_log_arb_reqtype_m1, width: 3
  wire :next_jbi_log_arb_reqtype, width: 3
  wire :last_granted_reg_din, width: 6
  wire :last_granted_reg_q, width: 6
  wire :last_granted_reg0_q
  wire :last_granted_reg0_din
  wire :req_in_2_2
  wire :req_in_3_3
  wire :req_in_4_4
  wire :req_in_5_5
  wire :req_in_6_6
  wire :req_cond_0_0
  wire :req_cond_1_1
  wire :req_cond_2_2
  wire :req_cond_3_3
  wire :req_cond_4_4
  wire :req_cond_5_5
  wire :req_cond_6_6
  wire :int_requestors_l1_0_0
  wire :int_requestors_l1_1_1
  wire :int_requestors_l1_2_2
  wire :int_requestors_l1_3_3
  wire :int_requestors_l1_4_4
  wire :int_requestors_l1_5_5
  wire :int_requestors_l1_6_6

  instance :last_granted_reg, DffrleNs205, SIZE: 6
  port :last_granted_reg_din => [:last_granted_reg, :din]
  port :rst_l => [:last_granted_reg, :rst_l]
  port :last_granted_en => [:last_granted_reg, :en]
  port :clk => [:last_granted_reg, :clk]
  port [:last_granted_reg, :q] => :last_granted_reg_q

  instance :last_granted_reg0, DffsleNs, SIZE: 1
  port [:last_granted_reg0, :q] => :last_granted_reg0_q
  port :last_granted_reg0_din => [:last_granted_reg0, :din]
  port :last_granted_en => [:last_granted_reg0, :en]
  port :rst_l => [:last_granted_reg0, :set_l]
  port :clk => [:last_granted_reg0, :clk]

  instance :jbi_log_arb_myreq_reg, DffNs200, SIZE: 3
  port :next_jbi_log_arb_myreq => [:jbi_log_arb_myreq_reg, :din]
  port :clk => [:jbi_log_arb_myreq_reg, :clk]
  port [:jbi_log_arb_myreq_reg, :q] => :jbi_log_arb_myreq

  instance :jbi_log_arb_reqtype_reg, DffNs200, SIZE: 3
  port :next_jbi_log_arb_reqtype => [:jbi_log_arb_reqtype_reg, :din]
  port :clk => [:jbi_log_arb_reqtype_reg, :clk]
  port [:jbi_log_arb_reqtype_reg, :q] => :jbi_log_arb_reqtype

  behavior do
    _single_cycle_req_1 = (((int_req_type == lit(0, width: 4)) | (int_req_type == lit(4, width: 4))) | (int_req_type == lit(2, width: 4)))
    single_cycle_req <= (_single_cycle_req_1 | (int_req_type == lit(3, width: 4)))
    no_req_needed <= (single_cycle_req & parked_on_us)
    int_req <= ((reduce_or(req_cond) & (~no_req_needed)) | csr_jbi_debug_arb_aggr_arb)
    int_requestors <= mux(dbg_req_priority, lit(64, width: 7), int_requestors_l1)
    next_last_granted <= int_requestors
    last_granted_en <= int_granted
    _int_req_type_2 = mux((~sct0rdq_data1_4), lit(1, width: 4), mux((sct0rdq_ue_err | sct0rdq_unmapped_error), lit(9, width: 4), lit(0, width: 4)))
    _int_req_type_3 = mux((~sct1rdq_data1_4), lit(1, width: 4), mux((sct1rdq_ue_err | sct1rdq_unmapped_error), lit(9, width: 4), lit(0, width: 4)))
    _int_req_type_4 = mux((~sct2rdq_data1_4), lit(1, width: 4), mux((sct2rdq_ue_err | sct2rdq_unmapped_error), lit(9, width: 4), lit(0, width: 4)))
    _int_req_type_5 = mux((~sct3rdq_data1_4), lit(1, width: 4), mux((sct3rdq_ue_err | sct3rdq_unmapped_error), lit(9, width: 4), lit(0, width: 4)))
    _int_req_type_6 = case_expr(piorqq_req_dest, {
      0 => lit(5, width: 4),
      1 => lit(6, width: 4),
      2 => lit(7, width: 4)
    }, default: lit(8, width: 4), width: 4)
    _int_req_type_7 = mux((lit(1, width: 1) == int_requestors[0]), mux(pioackq_ack_nack, lit(2, width: 4), lit(3, width: 4)), mux((lit(1, width: 1) == int_requestors[6]), lit(0, width: 4), lit(10, width: 4)))
    _int_req_type_8 = mux((lit(1, width: 1) == int_requestors[1]), mux(piorqq_req_rw, lit(4, width: 4), _int_req_type_6), _int_req_type_7)
    _int_req_type_9 = mux((lit(1, width: 1) == int_requestors[3]), _int_req_type_4, mux((lit(1, width: 1) == int_requestors[2]), _int_req_type_5, _int_req_type_8))
    int_req_type <= mux((lit(1, width: 1) == int_requestors[5]), _int_req_type_2, mux((lit(1, width: 1) == int_requestors[4]), _int_req_type_3, _int_req_type_9))
    sct0rdq_dec_count <= (int_requestors[5] & int_granted)
    sct1rdq_dec_count <= (int_requestors[4] & int_granted)
    sct2rdq_dec_count <= (int_requestors[3] & int_granted)
    sct3rdq_dec_count <= (int_requestors[2] & int_granted)
    piorqq_req_adv <= (int_requestors[1] & int_granted)
    pioackq_req_adv <= (int_requestors[0] & int_granted)
    dbg_req_adv <= (int_requestors[6] & int_granted)
    _jbi_log_arb_myreq_m1_10 = mux((lit(1, width: 1) == int_requestors[2]), lit(6, width: 3), mux((lit(1, width: 1) == int_requestors[6]), lit(7, width: 3), lit(0, width: 3)))
    _jbi_log_arb_myreq_m1_11 = mux((lit(1, width: 1) == int_requestors[4]), lit(4, width: 3), mux((lit(1, width: 1) == int_requestors[3]), lit(5, width: 3), _jbi_log_arb_myreq_m1_10))
    _jbi_log_arb_myreq_m1_12 = mux((lit(1, width: 1) == int_requestors[0]), lit(2, width: 3), mux((lit(1, width: 1) == int_requestors[5]), lit(3, width: 3), _jbi_log_arb_myreq_m1_11))
    jbi_log_arb_myreq_m1 <= mux((lit(1, width: 1) == int_requestors[1]), lit(1, width: 3), _jbi_log_arb_myreq_m1_12)
    next_jbi_log_arb_myreq <= jbi_log_arb_myreq_m1
    _jbi_log_arb_reqtype_m1_13 = case_expr(piorqq_req_dest, {
      0 => lit(4, width: 3),
      1 => lit(5, width: 3),
      2 => lit(6, width: 3)
    }, default: lit(7, width: 3), width: 3)
    jbi_log_arb_reqtype_m1 <= mux((lit(1, width: 1) == int_requestors[1]), mux(piorqq_req_rw, lit(1, width: 3), _jbi_log_arb_reqtype_m1_13), lit(0, width: 3))
    next_jbi_log_arb_reqtype <= jbi_log_arb_reqtype_m1
    have_trans_waiting <= ((((((req_in_5_5 | req_in_4_4) | req_in_3_3) | req_in_2_2) | piorqq_req) | pioackq_req) | (req_in_6_6 & (~dbg_req_transparent)))
    last_granted_reg_din <= next_last_granted[6..1]
    last_granted_reg0_din <= next_last_granted[0]
    req_in_2_2 <= (sct3rdq_trans_count != lit(0, width: 4))
    req_in_3_3 <= (sct2rdq_trans_count != lit(0, width: 4))
    req_in_4_4 <= (sct1rdq_trans_count != lit(0, width: 4))
    req_in_5_5 <= (sct0rdq_trans_count != lit(0, width: 4))
    _req_in_6_6_14 = ((((((~req_in_5_5) & (~req_in_4_4)) & (~req_in_3_3)) & (~req_in_2_2)) & (~piorqq_req)) & (~pioackq_req))
    req_in_6_6 <= ((((dbg_req_transparent & parked_on_us) & _req_in_6_6_14) | dbg_req_arbitrate) | dbg_req_priority)
    req_in <= cat(req_in_6_6, req_in_5_5, req_in_4_4, req_in_3_3, req_in_2_2, piorqq_req, pioackq_req)
    req_cond_0_0 <= pioackq_req
    _req_cond_1_1_15 = ((((~piorqq_req_rw) & ok_send_address_pkt) & (piorqq_req_dest == lit(1, width: 2))) & ok_send_data_pkt_to_4)
    _req_cond_1_1_16 = ((((~piorqq_req_rw) & ok_send_address_pkt) & (piorqq_req_dest == lit(2, width: 2))) & ok_send_data_pkt_to_5)
    _req_cond_1_1_17 = ((((piorqq_req_rw & ok_send_address_pkt) | _req_cond_1_1_15) | _req_cond_1_1_16) | (((~piorqq_req_rw) & ok_send_address_pkt) & (piorqq_req_dest == lit(0, width: 2))))
    _req_cond_1_1_18 = (_req_cond_1_1_17 | (((~piorqq_req_rw) & ok_send_address_pkt) & (piorqq_req_dest == lit(3, width: 2))))
    req_cond_1_1 <= (piorqq_req & _req_cond_1_1_18)
    req_cond_2_2 <= req_in_2_2
    req_cond_3_3 <= req_in_3_3
    req_cond_4_4 <= req_in_4_4
    req_cond_5_5 <= req_in_5_5
    req_cond_6_6 <= req_in_6_6
    req_cond <= cat(
      req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1,
      req_cond_0_0
    )
    _int_requestors_l1_0_0_19 = ((last_granted_reg_q[0] | (last_granted_reg_q[1] & (~req_cond_1_1))) | (last_granted_reg_q[2] & (~reduce_or(cat(req_cond_2_2, req_cond_1_1)))))
    _int_requestors_l1_0_0_20 = (_int_requestors_l1_0_0_19 | (last_granted_reg_q[3] & (~reduce_or(cat(req_cond_3_3, req_cond_2_2, req_cond_1_1)))))
    _int_requestors_l1_0_0_21 = (last_granted_reg_q[4] & (~reduce_or(cat(req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1))))
    _int_requestors_l1_0_0_22 = (last_granted_reg_q[5] & (~reduce_or(cat(req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1))))
    _int_requestors_l1_0_0_23 = reduce_or(cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1))
    _int_requestors_l1_0_0_24 = (((_int_requestors_l1_0_0_20 | _int_requestors_l1_0_0_21) | _int_requestors_l1_0_0_22) | (last_granted_reg0_q & (~_int_requestors_l1_0_0_23)))
    int_requestors_l1_0_0 <= (req_cond_0_0 & _int_requestors_l1_0_0_24)
    _int_requestors_l1_1_1_25 = ((last_granted_reg_q[1] | (last_granted_reg_q[2] & (~req_cond_2_2))) | (last_granted_reg_q[3] & (~reduce_or(cat(req_cond_3_3, req_cond_2_2)))))
    _int_requestors_l1_1_1_26 = (_int_requestors_l1_1_1_25 | (last_granted_reg_q[4] & (~reduce_or(cat(req_cond_4_4, req_cond_3_3, req_cond_2_2)))))
    _int_requestors_l1_1_1_27 = (last_granted_reg_q[5] & (~reduce_or(cat(req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2))))
    _int_requestors_l1_1_1_28 = (last_granted_reg0_q & (~reduce_or(cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2))))
    _int_requestors_l1_1_1_29 = reduce_or(cat(req_cond_0_0, cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2)))
    _int_requestors_l1_1_1_30 = (((_int_requestors_l1_1_1_26 | _int_requestors_l1_1_1_27) | _int_requestors_l1_1_1_28) | (last_granted_reg_q[0] & (~_int_requestors_l1_1_1_29)))
    int_requestors_l1_1_1 <= (req_cond_1_1 & _int_requestors_l1_1_1_30)
    _int_requestors_l1_2_2_31 = ((last_granted_reg_q[2] | (last_granted_reg_q[3] & (~req_cond_3_3))) | (last_granted_reg_q[4] & (~reduce_or(cat(req_cond_4_4, req_cond_3_3)))))
    _int_requestors_l1_2_2_32 = (_int_requestors_l1_2_2_31 | (last_granted_reg_q[5] & (~reduce_or(cat(req_cond_5_5, req_cond_4_4, req_cond_3_3)))))
    _int_requestors_l1_2_2_33 = (last_granted_reg0_q & (~reduce_or(cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3))))
    _int_requestors_l1_2_2_34 = (last_granted_reg_q[0] & (~reduce_or(cat(req_cond_0_0, cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3)))))
    _int_requestors_l1_2_2_35 = cat(
      cat(req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5, req_cond_4_4, req_cond_3_3)
    )
    _int_requestors_l1_2_2_36 = (((_int_requestors_l1_2_2_32 | _int_requestors_l1_2_2_33) | _int_requestors_l1_2_2_34) | (last_granted_reg_q[1] & (~reduce_or(_int_requestors_l1_2_2_35))))
    int_requestors_l1_2_2 <= (req_cond_2_2 & _int_requestors_l1_2_2_36)
    _int_requestors_l1_3_3_37 = ((last_granted_reg_q[3] | (last_granted_reg_q[4] & (~req_cond_4_4))) | (last_granted_reg_q[5] & (~reduce_or(cat(req_cond_5_5, req_cond_4_4)))))
    _int_requestors_l1_3_3_38 = (_int_requestors_l1_3_3_37 | (last_granted_reg0_q & (~reduce_or(cat(req_cond_6_6, req_cond_5_5, req_cond_4_4)))))
    _int_requestors_l1_3_3_39 = (last_granted_reg_q[0] & (~reduce_or(cat(req_cond_0_0, cat(req_cond_6_6, req_cond_5_5, req_cond_4_4)))))
    _int_requestors_l1_3_3_40 = (~reduce_or(cat(cat(req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5, req_cond_4_4))))
    _int_requestors_l1_3_3_41 = ((_int_requestors_l1_3_3_38 | _int_requestors_l1_3_3_39) | (last_granted_reg_q[1] & _int_requestors_l1_3_3_40))
    _int_requestors_l1_3_3_42 = cat(
      cat(req_cond_2_2, req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5, req_cond_4_4)
    )
    int_requestors_l1_3_3 <= (req_cond_3_3 & (_int_requestors_l1_3_3_41 | (last_granted_reg_q[2] & (~reduce_or(_int_requestors_l1_3_3_42)))))
    _int_requestors_l1_4_4_43 = ((last_granted_reg_q[4] | (last_granted_reg_q[5] & (~req_cond_5_5))) | (last_granted_reg0_q & (~reduce_or(cat(req_cond_6_6, req_cond_5_5)))))
    _int_requestors_l1_4_4_44 = (_int_requestors_l1_4_4_43 | (last_granted_reg_q[0] & (~reduce_or(cat(req_cond_0_0, cat(req_cond_6_6, req_cond_5_5))))))
    _int_requestors_l1_4_4_45 = (last_granted_reg_q[1] & (~reduce_or(cat(cat(req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5)))))
    _int_requestors_l1_4_4_46 = (~reduce_or(cat(cat(req_cond_2_2, req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5))))
    _int_requestors_l1_4_4_47 = ((_int_requestors_l1_4_4_44 | _int_requestors_l1_4_4_45) | (last_granted_reg_q[2] & _int_requestors_l1_4_4_46))
    _int_requestors_l1_4_4_48 = cat(
      cat(req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0), cat(req_cond_6_6, req_cond_5_5)
    )
    int_requestors_l1_4_4 <= (req_cond_4_4 & (_int_requestors_l1_4_4_47 | (last_granted_reg_q[3] & (~reduce_or(_int_requestors_l1_4_4_48)))))
    _int_requestors_l1_5_5_49 = ((last_granted_reg_q[5] | (last_granted_reg0_q & (~req_cond_6_6))) | (last_granted_reg_q[0] & (~reduce_or(cat(req_cond_0_0, req_cond_6_6)))))
    _int_requestors_l1_5_5_50 = (_int_requestors_l1_5_5_49 | (last_granted_reg_q[1] & (~reduce_or(cat(cat(req_cond_1_1, req_cond_0_0), req_cond_6_6)))))
    _int_requestors_l1_5_5_51 = (last_granted_reg_q[2] & (~reduce_or(cat(cat(req_cond_2_2, req_cond_1_1, req_cond_0_0), req_cond_6_6))))
    _int_requestors_l1_5_5_52 = (last_granted_reg_q[3] & (~reduce_or(cat(cat(req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0), req_cond_6_6))))
    _int_requestors_l1_5_5_53 = reduce_or(cat(cat(req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0), req_cond_6_6))
    _int_requestors_l1_5_5_54 = (((_int_requestors_l1_5_5_50 | _int_requestors_l1_5_5_51) | _int_requestors_l1_5_5_52) | (last_granted_reg_q[4] & (~_int_requestors_l1_5_5_53)))
    int_requestors_l1_5_5 <= (req_cond_5_5 & _int_requestors_l1_5_5_54)
    _int_requestors_l1_6_6_55 = ((last_granted_reg0_q | (last_granted_reg_q[0] & (~req_cond_0_0))) | (last_granted_reg_q[1] & (~reduce_or(cat(req_cond_1_1, req_cond_0_0)))))
    _int_requestors_l1_6_6_56 = (_int_requestors_l1_6_6_55 | (last_granted_reg_q[2] & (~reduce_or(cat(req_cond_2_2, req_cond_1_1, req_cond_0_0)))))
    _int_requestors_l1_6_6_57 = (last_granted_reg_q[3] & (~reduce_or(cat(req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0))))
    _int_requestors_l1_6_6_58 = (last_granted_reg_q[4] & (~reduce_or(cat(req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0))))
    _int_requestors_l1_6_6_59 = reduce_or(cat(req_cond_5_5, req_cond_4_4, req_cond_3_3, req_cond_2_2, req_cond_1_1, req_cond_0_0))
    _int_requestors_l1_6_6_60 = (((_int_requestors_l1_6_6_56 | _int_requestors_l1_6_6_57) | _int_requestors_l1_6_6_58) | (last_granted_reg_q[5] & (~_int_requestors_l1_6_6_59)))
    int_requestors_l1_6_6 <= (req_cond_6_6 & _int_requestors_l1_6_6_60)
    int_requestors_l1 <= cat(
      int_requestors_l1_6_6, int_requestors_l1_5_5, int_requestors_l1_4_4, int_requestors_l1_3_3,
      int_requestors_l1_2_2, int_requestors_l1_1_1, int_requestors_l1_0_0
    )
    last_granted <= cat(last_granted_reg_q, last_granted_reg0_q)
  end
end

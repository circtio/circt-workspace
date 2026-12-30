# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_jbus_arb.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_jbus_arb.v:32 (fixed configuration)
class JbiJbusArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_jbus_arb"
  end

  output :multiple_ok
  output :parked_on_us
  output :jbi_io_j_req0_out_l
  output :jbi_io_j_req0_out_en
  output :grant
  output :mout_csr_err_arb_to
  output :jbi_log_arb_jreq, width: 7
  output :mout_min_jbus_owner, width: 6
  output :jbi_io_j_adtype_en
  output :jbi_io_j_ad_en, width: 4
  output :jbi_io_j_adp_en
  output :mout_dsbl_sampling
  input :csr_jbi_config_arb_mode, width: 2
  input :int_req
  input :multiple_in_progress
  input :io_jbi_j_req4_in_l
  input :io_jbi_j_req5_in_l
  input :stream_break_point
  input :csr_jbi_arb_timeout_timeval, width: 32
  input :have_trans_waiting
  input :piorqq_req
  input :int_requestor_piorqq
  input :clk
  input :rst_l

  wire :arb_dead_cycle_no_sampling
  wire :arb_dead_cycle_sampling
  wire :arb_dead_cycles
  wire :arb_no_dead_cycles
  wire :force_off_int_req
  wire :grant_switch
  wire :hold_grant
  wire :int_driving_bus
  wire :int_req_in
  wire :io_jbi_j_req4_in
  wire :io_jbi_j_req5_in
  wire :j_req_othan
  wire :next_grant_switch_p1
  wire :next_int_req_in_p1
  wire :next_int_req_in_p2
  wire :arb_to
  wire :req_in, width: 3
  wire :grants_p1, width: 3
  wire :arb_timeout_cntr, width: 32
  wire :int_req_in_p1
  wire :int_req_in_p2
  wire :grants, width: 3
  wire :next_grants_p1, width: 3
  wire :arb_mode_p1, width: 2
  wire :next_arb_mode_p1, width: 2
  wire :grant_switch_p1
  wire :next_arb_timeout_cntr, width: 32
  wire :next_arb_to_p1
  wire :arb_to_p1
  wire :next_jbi_log_arb_jreq, width: 7
  wire :grants_p1_reg_din, width: 2
  wire :grants_p1_reg_q, width: 2
  wire :grants_p1_reg0_din
  wire :grants_p1_reg0_q
  wire :grants_0_0
  wire :grants_1_1
  wire :grants_2_2

  instance :int_req_in_p1_reg, DffNs, SIZE: 1
  port :next_int_req_in_p1 => [:int_req_in_p1_reg, :din]
  port :clk => [:int_req_in_p1_reg, :clk]
  port [:int_req_in_p1_reg, :q] => :int_req_in_p1

  instance :int_req_in_p2_reg, DffNs, SIZE: 1
  port :next_int_req_in_p2 => [:int_req_in_p2_reg, :din]
  port :clk => [:int_req_in_p2_reg, :clk]
  port [:int_req_in_p2_reg, :q] => :int_req_in_p2

  instance :grants_p1_reg, DffrlNs236, SIZE: 2
  port :grants_p1_reg_din => [:grants_p1_reg, :din]
  port :clk => [:grants_p1_reg, :clk]
  port :rst_l => [:grants_p1_reg, :rst_l]
  port [:grants_p1_reg, :q] => :grants_p1_reg_q

  instance :grants_p1_reg0, DffslNs, SIZE: 1
  port :grants_p1_reg0_din => [:grants_p1_reg0, :din]
  port :clk => [:grants_p1_reg0, :clk]
  port :rst_l => [:grants_p1_reg0, :set_l]
  port [:grants_p1_reg0, :q] => :grants_p1_reg0_q

  instance :arb_mode_p1_reg, DffNs24, SIZE: 2
  port :next_arb_mode_p1 => [:arb_mode_p1_reg, :din]
  port :clk => [:arb_mode_p1_reg, :clk]
  port [:arb_mode_p1_reg, :q] => :arb_mode_p1

  instance :grant_switch_p1_reg, DffNs, SIZE: 1
  port :next_grant_switch_p1 => [:grant_switch_p1_reg, :din]
  port :clk => [:grant_switch_p1_reg, :clk]
  port [:grant_switch_p1_reg, :q] => :grant_switch_p1

  instance :arb_timeout_cntr_reg, DffrlNs224, SIZE: 32
  port :next_arb_timeout_cntr => [:arb_timeout_cntr_reg, :din]
  port :clk => [:arb_timeout_cntr_reg, :clk]
  port :rst_l => [:arb_timeout_cntr_reg, :rst_l]
  port [:arb_timeout_cntr_reg, :q] => :arb_timeout_cntr

  instance :arb_to_p1_reg, DffNs, SIZE: 1
  port :next_arb_to_p1 => [:arb_to_p1_reg, :din]
  port :clk => [:arb_to_p1_reg, :clk]
  port [:arb_to_p1_reg, :q] => :arb_to_p1

  instance :jbi_log_arb_jreq_reg, DffNs201, SIZE: 7
  port :next_jbi_log_arb_jreq => [:jbi_log_arb_jreq_reg, :din]
  port :clk => [:jbi_log_arb_jreq_reg, :clk]
  port [:jbi_log_arb_jreq_reg, :q] => :jbi_log_arb_jreq

  behavior do
    int_req_in <= ((int_req | multiple_in_progress) & (~force_off_int_req))
    next_int_req_in_p1 <= int_req_in
    next_int_req_in_p2 <= int_req_in_p1
    io_jbi_j_req4_in <= (~io_jbi_j_req4_in_l)
    io_jbi_j_req5_in <= (~io_jbi_j_req5_in_l)
    req_in <= cat(io_jbi_j_req5_in, io_jbi_j_req4_in, int_req_in_p2)
    _hold_grant_1 = (((req_in[2] & (~grants_p1_reg_q[1])) | (req_in[1] & (~grants_p1_reg_q[0]))) | (req_in[0] & (~grants_p1_reg0_q)))
    hold_grant <= (~_hold_grant_1)
    next_grants_p1 <= grants
    next_arb_mode_p1 <= csr_jbi_config_arb_mode
    arb_dead_cycle_sampling <= (arb_mode_p1 == lit(0, width: 2))
    arb_dead_cycle_no_sampling <= (arb_mode_p1 == lit(1, width: 2))
    arb_no_dead_cycles <= (arb_mode_p1 == lit(2, width: 2))
    arb_dead_cycles <= (arb_dead_cycle_sampling | arb_dead_cycle_no_sampling)
    grant <= (grants_0_0 & ((~arb_dead_cycles) | grants_p1_reg0_q))
    jbi_io_j_adp_en <= grant.replicate(6)[0]
    jbi_io_j_ad_en <= grant.replicate(6)[4..1]
    jbi_io_j_adtype_en <= grant.replicate(6)[5]
    grant_switch <= reduce_or((grants & (~grants_p1)))
    next_grant_switch_p1 <= grant_switch
    mout_dsbl_sampling <= (arb_dead_cycle_no_sampling & grant_switch_p1)
    multiple_ok <= (grant & int_req_in_p1)
    parked_on_us <= (grants_p1_reg0_q & (~j_req_othan))
    j_req_othan <= reduce_or(req_in[2..1])
    int_driving_bus <= (int_req_in_p2 & grant)
    force_off_int_req <= (((int_driving_bus & j_req_othan) & stream_break_point) & (~multiple_in_progress))
    jbi_io_j_req0_out_l <= (~int_req_in)
    jbi_io_j_req0_out_en <= lit(1, width: 1)
    _next_arb_timeout_cntr_2 = mux(((~piorqq_req) & grant), lit(0, width: 32), (arb_timeout_cntr + lit(1, width: 32)).resize(32))
    _next_arb_timeout_cntr_3 = mux((~have_trans_waiting), lit(0, width: 32), mux(((piorqq_req & grant) & int_requestor_piorqq), lit(0, width: 32), _next_arb_timeout_cntr_2))
    next_arb_timeout_cntr <= mux(arb_to, lit(0, width: 32), _next_arb_timeout_cntr_3)
    arb_to <= (arb_timeout_cntr == csr_jbi_arb_timeout_timeval)
    next_arb_to_p1 <= arb_to
    mout_csr_err_arb_to <= (arb_to_p1 & (~arb_to))
    next_jbi_log_arb_jreq <= cat(
      lit(0, width: 1), io_jbi_j_req5_in, io_jbi_j_req4_in, lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), int_req_in_p2
    )
    mout_min_jbus_owner <= cat(
      grants_p1_reg_q[1], grants_p1_reg_q[0], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      grants_p1_reg0_q
    )
    grants_p1_reg_din <= next_grants_p1[2..1]
    grants_p1_reg0_din <= next_grants_p1[0]
    _grants_0_0_4 = ((grants_p1_reg_q[1] & (~reduce_or(cat(req_in[2], req_in[1])))) | (grants_p1_reg_q[0] & (~reduce_or(req_in[1]))))
    grants_0_0 <= mux(hold_grant, grants_p1_reg0_q, (req_in[0] & (_grants_0_0_4 | grants_p1_reg0_q)))
    _grants_1_1_5 = ((grants_p1_reg0_q & (~reduce_or(cat(req_in[0], req_in[2])))) | (grants_p1_reg_q[1] & (~reduce_or(req_in[2]))))
    grants_1_1 <= mux(hold_grant, grants_p1_reg_q[0], (req_in[1] & (_grants_1_1_5 | grants_p1_reg_q[0])))
    _grants_2_2_6 = ((grants_p1_reg_q[0] & (~reduce_or(cat(req_in[1], req_in[0])))) | (grants_p1_reg0_q & (~reduce_or(req_in[0]))))
    grants_2_2 <= mux(hold_grant, grants_p1_reg_q[1], (req_in[2] & (_grants_2_2_6 | grants_p1_reg_q[1])))
    grants <= cat(grants_2_2, grants_1_1, grants_0_0)
    grants_p1 <= cat(grants_p1_reg_q, grants_p1_reg0_q)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_milfsm.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_milfsm.v:48 (fixed configuration)
class SparcIfuMilfsm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_milfsm"
  end

  output :so
  output :fsm_ifc_errreq
  output :fsm_ifc_wrt_tir
  output :fsm_ifc_comp_valid
  output :fsm_ifc_mil_valid
  output :fsm_ifc_mil_cancel
  output :fsm_ifc_thr_ready
  output :fsm_ifc_pred_rdy
  output :fsm_ifc_pcxreq
  output :fsm_ifc_addrbit4_i2
  output :fsm_ifc_milchld, width: 3
  output :fsm_ifc_milstate, width: 4
  input :ifc_fsm_can_thisthr
  input :ifc_fsm_fill_thisthr_i2
  input :ifc_fsm_wr_complete_f
  input :ifqadv_i2
  input :ifd_ifc_4bpkt_i2
  input :fcl_ifq_thr_s1, width: 2
  input :ifc_fsm_imiss_thisthr_s
  input :ifc_fsm_milhit_s
  input :ifc_fsm_hiton_thismil_s
  input :ifc_fsm_pcxaccept_thisthr
  input :ifc_fsm_miladdr4
  input :clk
  input :se
  input :si
  input :reset
  input :ifc_fsm_err_thisthr

  wire :next_state, width: 4
  wire :milstate, width: 4
  wire :local_milchld, width: 3
  wire :milchld_valid
  wire :fill_this16b
  wire :cancel_mil
  wire :cancel_next
  wire :err_pending
  wire :err_pending_next
  wire :valid_d1
  wire :valid_i2
  wire :next_milchld, width: 3
  wire :milst_reg_q, width: 4
  wire :milst_reg_si, width: 4
  wire :can_ff_si
  wire :err_ff_si
  wire :milchld_reg_si, width: 3
  wire :vld_ff_si
  wire :next_milchld_1_0, width: 2
  wire :next_milchld_2_2
  wire :fsm_ifc_milchld_1_0, width: 2
  wire :fsm_ifc_milchld_2_2

  instance :milst_reg, DffrS247, SIZE: 4
  port :next_state => [:milst_reg, :din]
  port :clk => [:milst_reg, :clk]
  port :reset => [:milst_reg, :rst]
  port [:milst_reg, :q] => :milst_reg_q
  port :se => [:milst_reg, :se]
  port :milst_reg_si => [:milst_reg, :si]

  instance :can_ff, DffrS246, SIZE: 1
  port :cancel_next => [:can_ff, :din]
  port :clk => [:can_ff, :clk]
  port :reset => [:can_ff, :rst]
  port [:can_ff, :q] => :cancel_mil
  port :se => [:can_ff, :se]
  port :can_ff_si => [:can_ff, :si]

  instance :err_ff, DffrS246, SIZE: 1
  port :err_pending_next => [:err_ff, :din]
  port :clk => [:err_ff, :clk]
  port :reset => [:err_ff, :rst]
  port [:err_ff, :q] => :err_pending
  port :se => [:err_ff, :se]
  port :err_ff_si => [:err_ff, :si]

  instance :milchld_reg, DffrS268, SIZE: 3
  port :next_milchld => [:milchld_reg, :din]
  port :clk => [:milchld_reg, :clk]
  port :reset => [:milchld_reg, :rst]
  port [:milchld_reg, :q] => :local_milchld
  port :se => [:milchld_reg, :se]
  port :milchld_reg_si => [:milchld_reg, :si]

  instance :vld_ff, DffS0, SIZE: 1
  port :valid_i2 => [:vld_ff, :din]
  port :clk => [:vld_ff, :clk]
  port [:vld_ff, :q] => :valid_d1
  port :se => [:vld_ff, :se]
  port :vld_ff_si => [:vld_ff, :si]

  behavior do
    _next_state_1 = mux((ifc_fsm_err_thisthr | ifc_fsm_imiss_thisthr_s), mux((ifc_fsm_milhit_s & (~ifc_fsm_err_thisthr)), lit(8, width: 4), lit(12, width: 4)), milstate)
    _next_state_2 = mux((ifc_fsm_pcxaccept_thisthr & (~(ifc_fsm_err_thisthr | err_pending))), lit(8, width: 4), milstate)
    _next_state_3 = mux((ifd_ifc_4bpkt_i2 & ifqadv_i2), lit(0, width: 4), mux((~ifd_ifc_4bpkt_i2), lit(9, width: 4), milstate))
    next_state <= case_expr(milstate, {
      0 => _next_state_1,
      12 => _next_state_2,
      8 => mux(ifc_fsm_fill_thisthr_i2, _next_state_3, milstate),
      9 => mux(ifc_fsm_wr_complete_f, lit(11, width: 4), milstate),
      11 => mux(ifc_fsm_wr_complete_f, lit(0, width: 4), milstate)
    }, default: milstate, width: 4)
    cancel_next <= ((ifc_fsm_can_thisthr | cancel_mil) & ((milstate[3] | ifc_fsm_imiss_thisthr_s) | ifc_fsm_err_thisthr))
    err_pending_next <= (((ifc_fsm_err_thisthr & (milstate[2] | (~milstate[3]))) | (err_pending & milstate[3])) & (~ifc_fsm_pcxaccept_thisthr))
    fsm_ifc_errreq <= err_pending
    milchld_valid <= (local_milchld[2] & milstate[3])
    fsm_ifc_addrbit4_i2 <= ((milstate[0] & milstate[3]) & (milstate[1] | ifc_fsm_wr_complete_f))
    fill_this16b <= ((~(milstate[0] ^ ifc_fsm_miladdr4)) | ifd_ifc_4bpkt_i2)
    _fsm_ifc_wrt_tir_4 = (((milstate[3] & (~milstate[2])) & (~(cancel_mil | ifc_fsm_can_thisthr))) & ifc_fsm_fill_thisthr_i2)
    fsm_ifc_wrt_tir <= (_fsm_ifc_wrt_tir_4 & fill_this16b)
    valid_i2 <= (milstate[3] & (~fsm_ifc_thr_ready))
    fsm_ifc_thr_ready <= ((((milstate[3] & milstate[0]) & milstate[1]) & ifc_fsm_wr_complete_f) | ((~milstate[3]) & valid_d1))
    fsm_ifc_pred_rdy <= ((milstate[3] & milstate[0]) & (ifc_fsm_wr_complete_f | milstate[1]))
    fsm_ifc_comp_valid <= ((milstate[3] & (~milstate[0])) & (~milchld_valid))
    fsm_ifc_mil_valid <= milstate[3]
    fsm_ifc_mil_cancel <= cancel_mil
    fsm_ifc_pcxreq <= (milstate[3] & milstate[2])
    fsm_ifc_milstate <= milstate
    milstate <= milst_reg_q
    milst_reg_si <= lit(0, width: 4)
    can_ff_si <= lit(0, width: 1)
    err_ff_si <= lit(0, width: 1)
    milchld_reg_si <= lit(0, width: 3)
    vld_ff_si <= lit(0, width: 1)
    next_milchld_1_0 <= mux(ifc_fsm_hiton_thismil_s, fcl_ifq_thr_s1, fsm_ifc_milchld_1_0)
    next_milchld_2_2 <= (ifc_fsm_hiton_thismil_s | (fsm_ifc_milchld_2_2 & milstate[3]))
    next_milchld <= cat(next_milchld_2_2, next_milchld_1_0)
    fsm_ifc_milchld_1_0 <= local_milchld[1..0]
    fsm_ifc_milchld_2_2 <= (local_milchld[2] & milstate[3])
    fsm_ifc_milchld <= cat(fsm_ifc_milchld_2_2, fsm_ifc_milchld_1_0)
    so <= lit(0, width: 1)
  end
end

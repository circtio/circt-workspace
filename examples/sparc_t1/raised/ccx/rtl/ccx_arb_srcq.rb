# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arb_srcq.v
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

# design/sys/iop/ccx/rtl/ccx_arb_srcq.v:36 (fixed configuration)
class CcxArbSrcq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arb_srcq"
  end

  output :qfull
  output :qsel0
  output :qsel1
  output :shift_x
  output :ctl_qsel0_a
  output :ctl_qsel1_a_l
  output :ctl_shift_a
  output :q0_hold_a
  output :atom_a
  input :req_q
  input :atom_q
  input :grant_a
  input :rclk
  input :reset_d1

  wire :qcount_decr, width: 2
  wire :qcount_decr_d1, width: 2
  wire :qcount_decr_r_d1, width: 2
  wire :qcount_incr, width: 2
  wire :qsel1_l
  wire :shift_a
  wire :q0_hold_a_l
  wire :shift_hi
  wire :shift_hi_d1
  wire :incr_a
  wire :decr
  wire :atom_rqqual_x
  wire :atom_rqqual_a
  wire :req_atomqual_a
  wire :req_a
  wire :qfull_a
  wire :dff_ccx_com_atom_se
  wire :dff_ccx_com_atom_si
  wire :dff_ccx_com_req_se
  wire :dff_ccx_com_req_si
  wire :dff_ccx_com_qf_se
  wire :dff_ccx_com_qf_si
  wire :dff_ccx_com_atomq_se
  wire :dff_ccx_com_atomq_si
  wire :dff_ccx_com_shift_hi_se
  wire :dff_ccx_com_shift_hi_si
  wire :mx2ds_ccx_com_decr0_dout
  wire :mx2ds_ccx_com_decr0_in0
  wire :mx2ds_ccx_com_decr0_in1
  wire :mx2ds_ccx_com_decr0_sel0
  wire :mx2ds_ccx_com_decr1_dout
  wire :mx2ds_ccx_com_decr1_in0
  wire :mx2ds_ccx_com_decr1_in1
  wire :mx2ds_ccx_com_decr1_sel0
  wire :dff_ccx_com_decr0_din
  wire :dff_ccx_com_decr0_q
  wire :dff_ccx_com_decr0_se
  wire :dff_ccx_com_decr0_si
  wire :dff_ccx_com_decr1_din
  wire :dff_ccx_com_decr1_q
  wire :dff_ccx_com_decr1_se
  wire :dff_ccx_com_decr1_si
  wire :mx2ds_ccx_com_incr0_dout
  wire :mx2ds_ccx_com_incr0_in0
  wire :mx2ds_ccx_com_incr0_sel0
  wire :mx2ds_ccx_com_incr1_dout
  wire :mx2ds_ccx_com_incr1_in0
  wire :mx2ds_ccx_com_incr1_in1
  wire :mx2ds_ccx_com_incr1_sel0
  wire :dff_ccx_com_shiftx_se
  wire :dff_ccx_com_shiftx_si
  wire :qcount_decr_r_d1_0_0
  wire :qcount_decr_r_d1_1_1

  instance :dff_ccx_com_atom, DffS0, SIZE: 1
  port :atom_q => [:dff_ccx_com_atom, :din]
  port :rclk => [:dff_ccx_com_atom, :clk]
  port [:dff_ccx_com_atom, :q] => :atom_a
  port :dff_ccx_com_atom_se => [:dff_ccx_com_atom, :se]
  port :dff_ccx_com_atom_si => [:dff_ccx_com_atom, :si]

  instance :dff_ccx_com_req, DffS0, SIZE: 1
  port :req_q => [:dff_ccx_com_req, :din]
  port :rclk => [:dff_ccx_com_req, :clk]
  port [:dff_ccx_com_req, :q] => :req_a
  port :dff_ccx_com_req_se => [:dff_ccx_com_req, :se]
  port :dff_ccx_com_req_si => [:dff_ccx_com_req, :si]

  instance :dff_ccx_com_qf, DffS0, SIZE: 1
  port :qfull => [:dff_ccx_com_qf, :din]
  port :rclk => [:dff_ccx_com_qf, :clk]
  port [:dff_ccx_com_qf, :q] => :qfull_a
  port :dff_ccx_com_qf_se => [:dff_ccx_com_qf, :se]
  port :dff_ccx_com_qf_si => [:dff_ccx_com_qf, :si]

  instance :dff_ccx_com_atomq, DffS0, SIZE: 1
  port :atom_rqqual_a => [:dff_ccx_com_atomq, :din]
  port :rclk => [:dff_ccx_com_atomq, :clk]
  port [:dff_ccx_com_atomq, :q] => :atom_rqqual_x
  port :dff_ccx_com_atomq_se => [:dff_ccx_com_atomq, :se]
  port :dff_ccx_com_atomq_si => [:dff_ccx_com_atomq, :si]

  instance :dff_ccx_com_shift_hi, DffS0, SIZE: 1
  port :shift_hi => [:dff_ccx_com_shift_hi, :din]
  port :rclk => [:dff_ccx_com_shift_hi, :clk]
  port [:dff_ccx_com_shift_hi, :q] => :shift_hi_d1
  port :dff_ccx_com_shift_hi_se => [:dff_ccx_com_shift_hi, :se]
  port :dff_ccx_com_shift_hi_si => [:dff_ccx_com_shift_hi, :si]

  instance :mx2ds_ccx_com_decr0, Mux2ds77, SIZE: 1
  port [:mx2ds_ccx_com_decr0, :dout] => :mx2ds_ccx_com_decr0_dout
  port :mx2ds_ccx_com_decr0_in0 => [:mx2ds_ccx_com_decr0, :in0]
  port :mx2ds_ccx_com_decr0_in1 => [:mx2ds_ccx_com_decr0, :in1]
  port :mx2ds_ccx_com_decr0_sel0 => [:mx2ds_ccx_com_decr0, :sel0]
  port :decr => [:mx2ds_ccx_com_decr0, :sel1]

  instance :mx2ds_ccx_com_decr1, Mux2ds77, SIZE: 1
  port [:mx2ds_ccx_com_decr1, :dout] => :mx2ds_ccx_com_decr1_dout
  port :mx2ds_ccx_com_decr1_in0 => [:mx2ds_ccx_com_decr1, :in0]
  port :mx2ds_ccx_com_decr1_in1 => [:mx2ds_ccx_com_decr1, :in1]
  port :mx2ds_ccx_com_decr1_sel0 => [:mx2ds_ccx_com_decr1, :sel0]
  port :decr => [:mx2ds_ccx_com_decr1, :sel1]

  instance :dff_ccx_com_decr0, DffS0, SIZE: 1
  port :dff_ccx_com_decr0_din => [:dff_ccx_com_decr0, :din]
  port :rclk => [:dff_ccx_com_decr0, :clk]
  port [:dff_ccx_com_decr0, :q] => :dff_ccx_com_decr0_q
  port :dff_ccx_com_decr0_se => [:dff_ccx_com_decr0, :se]
  port :dff_ccx_com_decr0_si => [:dff_ccx_com_decr0, :si]

  instance :dff_ccx_com_decr1, DffS0, SIZE: 1
  port :dff_ccx_com_decr1_din => [:dff_ccx_com_decr1, :din]
  port :rclk => [:dff_ccx_com_decr1, :clk]
  port [:dff_ccx_com_decr1, :q] => :dff_ccx_com_decr1_q
  port :dff_ccx_com_decr1_se => [:dff_ccx_com_decr1, :se]
  port :dff_ccx_com_decr1_si => [:dff_ccx_com_decr1, :si]

  instance :mx2ds_ccx_com_incr0, Mux2ds77, SIZE: 1
  port [:mx2ds_ccx_com_incr0, :dout] => :mx2ds_ccx_com_incr0_dout
  port :mx2ds_ccx_com_incr0_in0 => [:mx2ds_ccx_com_incr0, :in0]
  port :shift_hi_d1 => [:mx2ds_ccx_com_incr0, :in1]
  port :mx2ds_ccx_com_incr0_sel0 => [:mx2ds_ccx_com_incr0, :sel0]
  port :incr_a => [:mx2ds_ccx_com_incr0, :sel1]

  instance :mx2ds_ccx_com_incr1, Mux2ds77, SIZE: 1
  port [:mx2ds_ccx_com_incr1, :dout] => :mx2ds_ccx_com_incr1_dout
  port :mx2ds_ccx_com_incr1_in0 => [:mx2ds_ccx_com_incr1, :in0]
  port :mx2ds_ccx_com_incr1_in1 => [:mx2ds_ccx_com_incr1, :in1]
  port :mx2ds_ccx_com_incr1_sel0 => [:mx2ds_ccx_com_incr1, :sel0]
  port :incr_a => [:mx2ds_ccx_com_incr1, :sel1]

  instance :dff_ccx_com_shiftx, DffS0, SIZE: 1
  port :shift_a => [:dff_ccx_com_shiftx, :din]
  port :rclk => [:dff_ccx_com_shiftx, :clk]
  port [:dff_ccx_com_shiftx, :q] => :shift_x
  port :dff_ccx_com_shiftx_se => [:dff_ccx_com_shiftx, :se]
  port :dff_ccx_com_shiftx_si => [:dff_ccx_com_shiftx, :si]

  behavior do
    atom_rqqual_a <= ((atom_a & req_a) | ((atom_rqqual_x & qfull_a) & (~reset_d1)))
    req_atomqual_a <= ((atom_rqqual_x | req_a) & ((~qfull_a) & (~reset_d1)))
    incr_a <= req_atomqual_a
    qfull <= mx2ds_ccx_com_incr1_dout
    shift_hi <= (~(mx2ds_ccx_com_decr1_dout | mx2ds_ccx_com_decr0_dout))
    decr <= (grant_a & (~reset_d1))
    qsel1 <= (mx2ds_ccx_com_incr1_dout & incr_a)
    qsel0 <= (mx2ds_ccx_com_incr0_dout & incr_a)
    shift_a <= (mx2ds_ccx_com_incr1_dout & grant_a)
    q0_hold_a <= (~((~qsel0) & (~shift_x)))
    ctl_qsel1_a_l <= (~((qcount_decr_r_d1_0_0 & incr_a) & (~grant_a)))
    ctl_qsel0_a <= ((mx2ds_ccx_com_incr0_dout & incr_a) | ((qcount_decr_r_d1_0_0 & incr_a) & grant_a))
    ctl_shift_a <= (qcount_decr_r_d1_1_1 & grant_a)
    dff_ccx_com_atom_se <= lit(0, width: 1)
    dff_ccx_com_atom_si <= lit(0, width: 1)
    dff_ccx_com_req_se <= lit(0, width: 1)
    dff_ccx_com_req_si <= lit(0, width: 1)
    dff_ccx_com_qf_se <= lit(0, width: 1)
    dff_ccx_com_qf_si <= lit(0, width: 1)
    dff_ccx_com_atomq_se <= lit(0, width: 1)
    dff_ccx_com_atomq_si <= lit(0, width: 1)
    dff_ccx_com_shift_hi_se <= lit(0, width: 1)
    dff_ccx_com_shift_hi_si <= lit(0, width: 1)
    mx2ds_ccx_com_decr0_in0 <= mx2ds_ccx_com_incr0_dout
    mx2ds_ccx_com_decr0_in1 <= mx2ds_ccx_com_incr1_dout
    mx2ds_ccx_com_decr0_sel0 <= (~decr)
    mx2ds_ccx_com_decr1_in0 <= mx2ds_ccx_com_incr1_dout
    mx2ds_ccx_com_decr1_in1 <= lit(0, width: 1)
    mx2ds_ccx_com_decr1_sel0 <= (~decr)
    dff_ccx_com_decr0_din <= mx2ds_ccx_com_decr0_dout
    dff_ccx_com_decr0_se <= lit(0, width: 1)
    dff_ccx_com_decr0_si <= lit(0, width: 1)
    dff_ccx_com_decr1_din <= mx2ds_ccx_com_decr1_dout
    dff_ccx_com_decr1_se <= lit(0, width: 1)
    dff_ccx_com_decr1_si <= lit(0, width: 1)
    mx2ds_ccx_com_incr0_in0 <= qcount_decr_r_d1_0_0
    mx2ds_ccx_com_incr0_sel0 <= (~incr_a)
    mx2ds_ccx_com_incr1_in0 <= qcount_decr_r_d1_1_1
    mx2ds_ccx_com_incr1_in1 <= qcount_decr_r_d1_0_0
    mx2ds_ccx_com_incr1_sel0 <= (~incr_a)
    dff_ccx_com_shiftx_se <= lit(0, width: 1)
    dff_ccx_com_shiftx_si <= lit(0, width: 1)
    qcount_decr_r_d1_0_0 <= (dff_ccx_com_decr0_q & (~reset_d1))
    qcount_decr_r_d1_1_1 <= (dff_ccx_com_decr1_q & (~reset_d1))
    qcount_decr_r_d1 <= cat(qcount_decr_r_d1_1_1, qcount_decr_r_d1_0_0)
    qcount_decr <= cat(mx2ds_ccx_com_decr1_dout, mx2ds_ccx_com_decr0_dout)
    qcount_decr_d1 <= cat(dff_ccx_com_decr1_q, dff_ccx_com_decr0_q)
    qcount_incr <= cat(mx2ds_ccx_com_incr1_dout, mx2ds_ccx_com_incr0_dout)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_dft_jtag_tap.v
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

# design/sys/iop/ctu/rtl/ctu_dft_jtag_tap.v:29 (fixed configuration)
class CtuDftJtagTap < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_dft_jtag_tap"
  end

  output :instructions, width: 18
  output :next_instructions, width: 18
  output :capture_dr_state
  output :shift_dr_state
  output :pause_dr_state
  output :update_dr_state
  output :shift_exit2_dr_state
  output :update_ir_state
  output :clock_dr
  output :tdo
  output :tdo_en
  input :tck
  input :tck_l
  input :trst_n
  input :tms
  input :tdi
  input :so
  input :bypass_sel
  input :dft_pin_pscan

  wire :tap_state, width: 16
  wire :next_tap_state, width: 16
  wire :tap_state_reset_negedge
  wire :capture_shift_dr
  wire :next_tap_state_reset_negedge
  wire :next_capture_shift_dr
  wire :next_tdo
  wire :next_tdo_en
  wire :new_instructions, width: 18
  wire :next_new_instructions, width: 18
  wire :reset_muxed
  wire :instructions_rst_l
  wire :tdi_ff
  wire :tdi_ff_en
  wire :tdi_ff_rst_l
  wire :u_dffsl_tap_state0_din
  wire :u_dffsl_tap_state0_q
  wire :u_dffrl_async_tap_state_din, width: 15
  wire :u_dffrl_async_tap_state_q, width: 15
  wire :u_dffsl_new_instructions0_din
  wire :u_dffsl_new_instructions0_q
  wire :u_dffrl_async_new_instructions_din, width: 17
  wire :u_dffrl_async_new_instructions_q, width: 17
  wire :u_dffsl_instructions0_din
  wire :u_dffsl_instructions0_q
  wire :u_dffrl_async_instructions_din, width: 17
  wire :u_dffrl_async_instructions_q, width: 17

  instance :u_and2_clock_dr, CtuAnd2
  port [:u_and2_clock_dr, :z] => :clock_dr
  port :tck => [:u_and2_clock_dr, :a]
  port :capture_shift_dr => [:u_and2_clock_dr, :b]

  instance :u_dffsl_tap_state_reset_negedge, DffNs, SIZE: 1
  port :next_tap_state_reset_negedge => [:u_dffsl_tap_state_reset_negedge, :din]
  port :tck_l => [:u_dffsl_tap_state_reset_negedge, :clk]
  port [:u_dffsl_tap_state_reset_negedge, :q] => :tap_state_reset_negedge

  instance :u_dffsl_tap_state0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_tap_state0_din => [:u_dffsl_tap_state0, :din]
  port :tck => [:u_dffsl_tap_state0, :clk]
  port :trst_n => [:u_dffsl_tap_state0, :set_l]
  port [:u_dffsl_tap_state0, :q] => :u_dffsl_tap_state0_q

  instance :u_dffrl_async_tap_state, DffrlAsyncNs198, SIZE: 15
  port :u_dffrl_async_tap_state_din => [:u_dffrl_async_tap_state, :din]
  port :tck => [:u_dffrl_async_tap_state, :clk]
  port :trst_n => [:u_dffrl_async_tap_state, :rst_l]
  port [:u_dffrl_async_tap_state, :q] => :u_dffrl_async_tap_state_q

  instance :u_dffsl_new_instructions0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_new_instructions0_din => [:u_dffsl_new_instructions0, :din]
  port :tck => [:u_dffsl_new_instructions0, :clk]
  port :trst_n => [:u_dffsl_new_instructions0, :set_l]
  port [:u_dffsl_new_instructions0, :q] => :u_dffsl_new_instructions0_q

  instance :u_dffrl_async_new_instructions, DffrlAsyncNs440, SIZE: 17
  port :u_dffrl_async_new_instructions_din => [:u_dffrl_async_new_instructions, :din]
  port :tck => [:u_dffrl_async_new_instructions, :clk]
  port :trst_n => [:u_dffrl_async_new_instructions, :rst_l]
  port [:u_dffrl_async_new_instructions, :q] => :u_dffrl_async_new_instructions_q

  instance :u_dffsl_instructions0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_instructions0_din => [:u_dffsl_instructions0, :din]
  port :tck_l => [:u_dffsl_instructions0, :clk]
  port :instructions_rst_l => [:u_dffsl_instructions0, :set_l]
  port [:u_dffsl_instructions0, :q] => :u_dffsl_instructions0_q

  instance :u_dffrl_async_instructions, DffrlAsyncNs440, SIZE: 17
  port :u_dffrl_async_instructions_din => [:u_dffrl_async_instructions, :din]
  port :tck_l => [:u_dffrl_async_instructions, :clk]
  port :instructions_rst_l => [:u_dffrl_async_instructions, :rst_l]
  port [:u_dffrl_async_instructions, :q] => :u_dffrl_async_instructions_q

  instance :u_dffrl_async_capture_shift_dr, DffrlAsyncNs, SIZE: 1
  port :next_capture_shift_dr => [:u_dffrl_async_capture_shift_dr, :din]
  port :tck_l => [:u_dffrl_async_capture_shift_dr, :clk]
  port :trst_n => [:u_dffrl_async_capture_shift_dr, :rst_l]
  port [:u_dffrl_async_capture_shift_dr, :q] => :capture_shift_dr

  instance :u_dffrl_async_tdo, DffrlAsyncNs, SIZE: 1
  port :next_tdo => [:u_dffrl_async_tdo, :din]
  port :tck_l => [:u_dffrl_async_tdo, :clk]
  port :trst_n => [:u_dffrl_async_tdo, :rst_l]
  port [:u_dffrl_async_tdo, :q] => :tdo

  instance :u_dffrl_async_tdo_en, DffrlAsyncNs, SIZE: 1
  port :next_tdo_en => [:u_dffrl_async_tdo_en, :din]
  port :tck_l => [:u_dffrl_async_tdo_en, :clk]
  port :trst_n => [:u_dffrl_async_tdo_en, :rst_l]
  port [:u_dffrl_async_tdo_en, :q] => :tdo_en

  instance :u_dffrle_tdi_ff, DffrleNs28, SIZE: 1
  port :tdi => [:u_dffrle_tdi_ff, :din]
  port :tdi_ff_rst_l => [:u_dffrle_tdi_ff, :rst_l]
  port :tdi_ff_en => [:u_dffrle_tdi_ff, :en]
  port :tck => [:u_dffrle_tdi_ff, :clk]
  port [:u_dffrle_tdi_ff, :q] => :tdi_ff

  behavior do
    next_tap_state <= case_expr(tap_state, {
      1 => mux(tms, lit(1, width: 16), lit(2, width: 16)),
      2 => mux(tms, lit(4, width: 16), lit(2, width: 16)),
      4 => mux(tms, lit(0x200, width: 16), lit(8, width: 16)),
      8 => mux(tms, lit(32, width: 16), lit(16, width: 16)),
      16 => mux(tms, lit(32, width: 16), lit(16, width: 16)),
      32 => mux(tms, lit(0x100, width: 16), lit(64, width: 16)),
      64 => mux(tms, lit(128, width: 16), lit(64, width: 16)),
      128 => mux(tms, lit(0x100, width: 16), lit(16, width: 16)),
      0x100 => mux(tms, lit(4, width: 16), lit(2, width: 16)),
      0x200 => mux(tms, lit(1, width: 16), lit(0x400, width: 16)),
      0x400 => mux(tms, lit(0x1000, width: 16), lit(0x800, width: 16)),
      0x800 => mux(tms, lit(0x1000, width: 16), lit(0x800, width: 16)),
      0x1000 => mux(tms, lit(0x8000, width: 16), lit(0x2000, width: 16)),
      0x2000 => mux(tms, lit(0x4000, width: 16), lit(0x2000, width: 16)),
      0x4000 => mux(tms, lit(0x8000, width: 16), lit(0x800, width: 16)),
      0x8000 => mux(tms, lit(4, width: 16), lit(2, width: 16))
    }, default: lit(0, width: 16), width: 16)
    capture_dr_state <= u_dffrl_async_tap_state_q[2]
    shift_dr_state <= u_dffrl_async_tap_state_q[3]
    pause_dr_state <= u_dffrl_async_tap_state_q[5]
    update_dr_state <= u_dffrl_async_tap_state_q[7]
    update_ir_state <= u_dffrl_async_tap_state_q[14]
    shift_exit2_dr_state <= (u_dffrl_async_tap_state_q[3] | u_dffrl_async_tap_state_q[6])
    _next_new_instructions_1 = mux(u_dffrl_async_tap_state_q[10], cat(tdi, u_dffrl_async_new_instructions_q), new_instructions)
    next_new_instructions <= mux(u_dffrl_async_tap_state_q[9], lit(1, width: 18), _next_new_instructions_1)
    next_instructions <= mux(u_dffrl_async_tap_state_q[14], new_instructions, instructions)
    next_tap_state_reset_negedge <= u_dffsl_tap_state0_q
    reset_muxed <= mux(dft_pin_pscan, lit(0, width: 1), tap_state_reset_negedge)
    instructions_rst_l <= ((~reset_muxed) & trst_n)
    tdi_ff_en <= u_dffrl_async_tap_state_q[3]
    tdi_ff_rst_l <= (~(bypass_sel & u_dffrl_async_tap_state_q[2]))
    next_tdo_en <= (u_dffrl_async_tap_state_q[10] | u_dffrl_async_tap_state_q[3])
    next_tdo <= mux(u_dffrl_async_tap_state_q[10], u_dffsl_new_instructions0_q, mux(bypass_sel, tdi_ff, so))
    next_capture_shift_dr <= (u_dffrl_async_tap_state_q[3] | u_dffrl_async_tap_state_q[2])
    u_dffsl_tap_state0_din <= next_tap_state[0]
    u_dffrl_async_tap_state_din <= next_tap_state[15..1]
    u_dffsl_new_instructions0_din <= next_new_instructions[0]
    u_dffrl_async_new_instructions_din <= next_new_instructions[17..1]
    u_dffsl_instructions0_din <= next_instructions[0]
    u_dffrl_async_instructions_din <= next_instructions[17..1]
    tap_state <= cat(u_dffrl_async_tap_state_q, u_dffsl_tap_state0_q)
    new_instructions <= cat(u_dffrl_async_new_instructions_q, u_dffsl_new_instructions0_q)
    instructions <= cat(u_dffrl_async_instructions_q, u_dffsl_instructions0_q)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ssi_sif.v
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

# design/sys/iop/jbi/jbi_ssi/rtl/jbi_ssi_sif.v:731 (fixed configuration)
class JbiShift8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "jbi_shift_8"
  end

  input :ck
  input :ser_in
  input :d_in, width: 8
  input :shift_l
  input :load_l
  output :d_out, width: 8

  wire :d, width: 8
  wire :next_d, width: 8

  sequential clock: :ck do
    d <= next_d
  end

  behavior do
    _next_d_1 = case_expr(shift_l, {
      1 => d,
      0 => cat(d[6..0], ser_in)
    }, default: lit(0, width: 8), width: 8)
    next_d <= case_expr(load_l, {
      0 => d_in,
      1 => _next_d_1
    }, default: lit(0, width: 8), width: 8)
    d_out <= d
  end
end

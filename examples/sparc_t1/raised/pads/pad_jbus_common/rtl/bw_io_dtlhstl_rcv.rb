# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtlhstl_rcv.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtlhstl_rcv.v:28 (fixed configuration)
class BwIoDtlhstlRcv < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_io_dtlhstl_rcv"
  end

  output :out
  output :so
  input :pad
  input :sun_ref
  input :clk
  input :pad_clk_en_l
  input :cmsi_clk_en_l
  input :cmsi_l
  input :se_buf
  input :vddo

  wire :net0281

  sequential clock: :clk do
    out <= case_expr((cat(pad_clk_en_l, pad, cmsi_clk_en_l, cmsi_l) & lit(14, width: 4)), {
      2 => lit(0, width: 1),
      6 => lit(1, width: 1)
    }, default: ((cat(pad_clk_en_l, pad, cmsi_clk_en_l, cmsi_l) & lit(11, width: 4)) == lit(8, width: 4)), width: 1)
  end

  behavior do
    so <= out
    net0281 <= se_buf
  end
end

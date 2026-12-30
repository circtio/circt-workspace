# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_rng.v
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

# design/sys/iop/analog/bw_rng/rtl/bw_rng.v:22 (fixed configuration)
class BwRng < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_rng"
  end

  input :physical_rng_step
  output :rng_data
  output :rng_clk
  input :vsup_rng_hv18
  input :sel_bg_l
  input :vctrl, width: 3
  input :clk_jbus
  input :rst_l

  wire :seed, width: 32
  wire :next_seed, width: 32
  wire :sample

  sequential clock: :physical_rng_step,
             initial_values: { seed: 2, rng_clk: 0, rng_data: 0 } do
    seed <= next_seed
    rng_clk <= (~rng_clk)
    rng_data <= (sample & rst_l)
  end

  behavior do
    next_seed <= ((seed * lit(0x10dcd, width: 32)).resize(32) + lit(1, width: 32)).resize(32)
    sample <= (next_seed[23] ^ ((~next_seed[31]) & (~reduce_or(next_seed[22..9]))))
  end
end

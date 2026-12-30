# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu_part_add32.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu_part_add32.v:27 (fixed configuration)
class SparcFfuPartAdd32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu_part_add32"
  end

  output :z, width: 32
  input :a, width: 32
  input :b, width: 32
  input :cin
  input :add32

  wire :cout15
  wire :cin16
  wire :z_15_0, width: 16
  wire :z_31_16, width: 16

  behavior do
    cin16 <= mux(add32, cout15, cin)
    _cout15_1 = ((a[15..0].resize(17) + b[15..0].resize(17)).resize(17) + cat(lit(0, width: 15), cin).resize(17)).resize(17)
    cout15 <= _cout15_1[16]
    z_15_0 <= _cout15_1[15..0]
    z_31_16 <= ((a[31..16] + b[31..16]).resize(16) + cat(lit(0, width: 15), cin16)).resize(16)
    z <= cat(z_31_16, z_15_0)
  end
end

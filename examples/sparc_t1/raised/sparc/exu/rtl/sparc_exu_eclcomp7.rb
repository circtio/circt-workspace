# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_eclcomp7.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_eclcomp7.v:28 (fixed configuration)
class SparcExuEclcomp7 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_eclcomp7"
  end

  output :out
  input :in1, width: 7
  input :in2, width: 7

  wire :in1xorin2, width: 7
  wire :nor1out
  wire :nor2out
  wire :nor3out
  wire :nandout

  behavior do
    in1xorin2 <= (in1 ^ in2)
    nor1out <= (~(in1xorin2[0] | in1xorin2[1]))
    nor2out <= (~(in1xorin2[2] | in1xorin2[3]))
    nor3out <= (~(in1xorin2[4] | in1xorin2[5]))
    nandout <= (~((nor1out & nor2out) & nor3out))
    out <= (~(in1xorin2[6] | nandout))
  end
end

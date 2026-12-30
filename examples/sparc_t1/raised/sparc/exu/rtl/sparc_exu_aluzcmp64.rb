# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_aluzcmp64.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_aluzcmp64.v:31 (fixed configuration)
class SparcExuAluzcmp64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_aluzcmp64"
  end

  input :_in, width: 64
  output :zero64
  output :zero32

  wire :low_nonzero
  wire :high_nonzero
  wire :lowcmp_in, width: 32
  wire :highcmp_in, width: 32

  instance :lowcmp, SparcExuAluor32
  port [:lowcmp, :out] => :low_nonzero
  port :lowcmp_in => [:lowcmp, :_in]

  instance :highcmp, SparcExuAluor32
  port [:highcmp, :out] => :high_nonzero
  port :highcmp_in => [:highcmp, :_in]

  behavior do
    zero32 <= (~low_nonzero)
    zero64 <= (~(low_nonzero | high_nonzero))
    lowcmp_in <= _in[31..0]
    highcmp_in <= _in[63..32]
  end
end

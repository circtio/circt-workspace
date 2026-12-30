# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_aluadder64.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_aluadder64.v:30 (fixed configuration)
class SparcExuAluadder64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_aluadder64"
  end

  input :rs1_data, width: 64
  input :rs2_data, width: 64
  input :cin
  output :adder_out, width: 64
  output :cout32
  output :cout64

  wire :adder_out_31_0, width: 32
  wire :adder_out_63_32, width: 32

  behavior do
    _cout32_1 = ((rs1_data[31..0].resize(33) + rs2_data[31..0].resize(33)).resize(33) + cin.resize(33)).resize(33)
    cout32 <= _cout32_1[32]
    _cout64_2 = ((rs1_data[63..32].resize(33) + rs2_data[63..32].resize(33)).resize(33) + cout32.resize(33)).resize(33)
    cout64 <= _cout64_2[32]
    adder_out_31_0 <= _cout32_1[31..0]
    adder_out_63_32 <= _cout64_2[31..0]
    adder_out <= cat(adder_out_63_32, adder_out_31_0)
  end
end

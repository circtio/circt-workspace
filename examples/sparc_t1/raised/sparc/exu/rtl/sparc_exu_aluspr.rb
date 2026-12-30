# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_aluspr.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_aluspr.v:29 (fixed configuration)
class SparcExuAluspr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_aluspr"
  end

  output :spr_out, width: 64
  input :rs1_data, width: 64
  input :rs2_data, width: 64
  input :cin

  wire :rs1_data_xor_rs2_data, width: 64
  wire :rs1_data_or_rs2_data, width: 63
  wire :shift_or, width: 64

  behavior do
    rs1_data_xor_rs2_data <= (rs1_data ^ rs2_data)
    rs1_data_or_rs2_data <= (rs1_data[62..0] | rs2_data[62..0])
    shift_or <= cat(rs1_data_or_rs2_data, cin)
    spr_out <= (rs1_data_xor_rs2_data ^ shift_or)
  end
end

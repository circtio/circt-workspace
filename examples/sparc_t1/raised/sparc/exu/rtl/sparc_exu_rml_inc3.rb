# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_rml_inc3.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_rml_inc3.v:21 (fixed configuration)
class SparcExuRmlInc3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_rml_inc3"
  end

  output :dout, width: 3
  input :din, width: 3
  input :inc

  wire :dout_0_0
  wire :dout_1_1
  wire :dout_2_2

  behavior do
    dout_0_0 <= (~din[0])
    _dout_1_1_1 = (((((~din[1]) & (~din[0])) & (~inc)) | ((din[1] & (~din[0])) & inc)) | (((~din[1]) & din[0]) & inc))
    dout_1_1 <= (_dout_1_1_1 | ((din[1] & din[0]) & (~inc)))
    _dout_2_2_2 = ((((((~din[2]) & (~din[1])) & (~din[0])) & (~inc)) | ((((~din[2]) & din[1]) & din[0]) & inc)) | ((din[2] & din[1]) & (~din[0])))
    dout_2_2 <= ((_dout_2_2_2 | ((din[2] & (~din[1])) & inc)) | ((din[2] & din[0]) & (~inc)))
    dout <= cat(dout_2_2, dout_1_1, dout_0_0)
  end
end

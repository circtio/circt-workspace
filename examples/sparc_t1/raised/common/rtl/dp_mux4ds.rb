# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: swrvr_dlib.v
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

# design/sys/iop/common/rtl/swrvr_dlib.v:60 (reusable configuration)
class DpMux4ds < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dp_mux4ds"
  end

  parameter :SIZE, default: 32

  output :dout, width: :SIZE
  input :in0, width: :SIZE
  input :in1, width: :SIZE
  input :in2, width: :SIZE
  input :in3, width: :SIZE
  input :sel0_l
  input :sel1_l
  input :sel2_l
  input :sel3_l

  wire :sel, width: 4

  def self.define_logic
    behavior do
      sel <= cat(sel3_l, sel2_l, sel1_l, sel0_l)
      dout <= case_expr(cat(sel3_l, sel2_l, sel1_l, sel0_l), {
        14 => in0,
        13 => in1,
        11 => in2,
        7 => in3
      }, default: lit(0, width: param(:SIZE)), width: param(:SIZE))
    end
  end

  define_logic
end

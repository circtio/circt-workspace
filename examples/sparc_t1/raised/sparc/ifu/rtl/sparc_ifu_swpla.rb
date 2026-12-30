# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_swpla.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_swpla.v:31 (fixed configuration)
class SparcIfuSwpla < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_swpla"
  end

  output :out
  input :_in, width: 32

  instance :s0, Sink444, SIZE: 32
  port :_in => [:s0, :_in]

  behavior do
    _out_1 = mux((_in[22] == lit(0, width: 1)), lit(0, width: 1), (~((_in[22] == lit(1, width: 1)) & (_in[20..19] == lit(0, width: 2)))))
    _out_2 = mux((_in[22] == lit(0, width: 1)), lit(0, width: 1), (~((_in[22..19] == lit(12, width: 4)) | (_in[22..19] == lit(15, width: 4)))))
    _out_3 = mux((_in[24] == lit(0, width: 1)), _out_1, mux((_in[22..19] == lit(4, width: 4)), lit(1, width: 1), _out_2))
    _out_4 = mux(((~_in[23]) & (_in[22..19] == lit(14, width: 4))), lit(0, width: 1), (~(_in[22..21] == lit(1, width: 2))))
    out <= case_expr(_in[31..30], {
      1 => lit(1, width: 1),
      0 => (~(_in[24..22] == lit(4, width: 3))),
      2 => mux((_in[24..23] == lit(3, width: 2)), lit(1, width: 1), _out_3)
    }, default: mux(((_in[24] | _in[23]) | (~_in[21])), lit(1, width: 1), _out_4), width: 1)
  end
end

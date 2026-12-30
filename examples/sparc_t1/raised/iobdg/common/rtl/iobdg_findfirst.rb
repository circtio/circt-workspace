# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_findfirst.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_findfirst.v:41 (fixed configuration)
class IobdgFindfirst < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_findfirst"
  end

  output :vec_out, width: 8
  input :vec_in, width: 8

  wire :selected, width: 8
  wire :i, width: 32

  behavior do
    _selected_1 = cat(
      cat(lit(0, width: 7), vec_in[0])[7..2], (vec_in[1] | cat(lit(0, width: 7), vec_in[0])[0]),
      cat(lit(0, width: 7), vec_in[0])[0]
    )
    _selected_2 = cat(
      cat(_selected_1[7..3], (vec_in[2] | _selected_1[1]), _selected_1[1..0])[7..4],
      (vec_in[3] | cat(_selected_1[7..3], (vec_in[2] | _selected_1[1]), _selected_1[1..0])[2]),
      cat(_selected_1[7..3], (vec_in[2] | _selected_1[1]), _selected_1[1..0])[2..0]
    )
    _selected_3 = cat(
      cat(_selected_2[7..5], (vec_in[4] | _selected_2[3]), _selected_2[3..0])[7..6],
      (vec_in[5] | cat(_selected_2[7..5], (vec_in[4] | _selected_2[3]), _selected_2[3..0])[4]),
      cat(_selected_2[7..5], (vec_in[4] | _selected_2[3]), _selected_2[3..0])[4..0]
    )
    selected <= cat(
      (vec_in[7] | cat(_selected_3[7], (vec_in[6] | _selected_3[5]), _selected_3[5..0])[6]),
      cat(_selected_3[7], (vec_in[6] | _selected_3[5]), _selected_3[5..0])[6..0]
    )
    _vec_out_4 = cat(
      (vec_in[7] | cat(_selected_3[7], (vec_in[6] | _selected_3[5]), _selected_3[5..0])[6]),
      cat(_selected_3[7], (vec_in[6] | _selected_3[5]), _selected_3[5..0])[6..0]
    )
    _vec_out_5 = cat(
      cat(lit(0, width: 7), vec_in[0])[7..2], (vec_in[1] & (~_selected_1[0])),
      cat(lit(0, width: 7), vec_in[0])[0]
    )
    _vec_out_6 = cat(
      _vec_out_5[7..3],
      (vec_in[2] & (~cat(_selected_1[7..3], (vec_in[2] | _selected_1[1]), _selected_1[1..0])[1])),
      _vec_out_5[1..0]
    )
    _vec_out_7 = cat(
      cat(_vec_out_6[7..4], (vec_in[3] & (~_selected_2[2])), _vec_out_6[2..0])[7..5],
      (vec_in[4] & (~cat(_selected_2[7..5], (vec_in[4] | _selected_2[3]), _selected_2[3..0])[3])),
      cat(_vec_out_6[7..4], (vec_in[3] & (~_selected_2[2])), _vec_out_6[2..0])[3..0]
    )
    _vec_out_8 = cat(
      cat(_vec_out_7[7..6], (vec_in[5] & (~_selected_3[4])), _vec_out_7[4..0])[7],
      (vec_in[6] & (~cat(_selected_3[7], (vec_in[6] | _selected_3[5]), _selected_3[5..0])[5])),
      cat(_vec_out_7[7..6], (vec_in[5] & (~_selected_3[4])), _vec_out_7[4..0])[5..0]
    )
    vec_out <= cat((vec_in[7] & (~_vec_out_4[6])), _vec_out_8[6..0])
  end
end

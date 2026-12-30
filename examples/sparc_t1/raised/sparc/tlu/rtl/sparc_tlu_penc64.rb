# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_tlu_penc64.v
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

# design/sys/iop/sparc/tlu/rtl/sparc_tlu_penc64.v:30 (fixed configuration)
class SparcTluPenc64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_tlu_penc64"
  end

  output :out, width: 6
  input :_in, width: 64

  wire :i, width: 32

  behavior do
    _out_1 = mux(_in[3], lit(3, width: 6), mux(_in[2], lit(2, width: 6), mux(_in[1], lit(1, width: 6), lit(0, width: 6))))
    _out_2 = mux(_in[6], lit(6, width: 6), mux(_in[5], lit(5, width: 6), mux(_in[4], lit(4, width: 6), _out_1)))
    _out_3 = mux(_in[9], lit(9, width: 6), mux(_in[8], lit(8, width: 6), mux(_in[7], lit(7, width: 6), _out_2)))
    _out_4 = mux(_in[12], lit(12, width: 6), mux(_in[11], lit(11, width: 6), mux(_in[10], lit(10, width: 6), _out_3)))
    _out_5 = mux(_in[15], lit(15, width: 6), mux(_in[14], lit(14, width: 6), mux(_in[13], lit(13, width: 6), _out_4)))
    _out_6 = mux(_in[18], lit(18, width: 6), mux(_in[17], lit(17, width: 6), mux(_in[16], lit(16, width: 6), _out_5)))
    _out_7 = mux(_in[21], lit(21, width: 6), mux(_in[20], lit(20, width: 6), mux(_in[19], lit(19, width: 6), _out_6)))
    _out_8 = mux(_in[24], lit(24, width: 6), mux(_in[23], lit(23, width: 6), mux(_in[22], lit(22, width: 6), _out_7)))
    _out_9 = mux(_in[27], lit(27, width: 6), mux(_in[26], lit(26, width: 6), mux(_in[25], lit(25, width: 6), _out_8)))
    _out_10 = mux(_in[30], lit(30, width: 6), mux(_in[29], lit(29, width: 6), mux(_in[28], lit(28, width: 6), _out_9)))
    _out_11 = mux(_in[33], lit(33, width: 6), mux(_in[32], lit(32, width: 6), mux(_in[31], lit(31, width: 6), _out_10)))
    _out_12 = mux(_in[36], lit(36, width: 6), mux(_in[35], lit(35, width: 6), mux(_in[34], lit(34, width: 6), _out_11)))
    _out_13 = mux(_in[39], lit(39, width: 6), mux(_in[38], lit(38, width: 6), mux(_in[37], lit(37, width: 6), _out_12)))
    _out_14 = mux(_in[42], lit(42, width: 6), mux(_in[41], lit(41, width: 6), mux(_in[40], lit(40, width: 6), _out_13)))
    _out_15 = mux(_in[45], lit(45, width: 6), mux(_in[44], lit(44, width: 6), mux(_in[43], lit(43, width: 6), _out_14)))
    _out_16 = mux(_in[48], lit(48, width: 6), mux(_in[47], lit(47, width: 6), mux(_in[46], lit(46, width: 6), _out_15)))
    _out_17 = mux(_in[51], lit(51, width: 6), mux(_in[50], lit(50, width: 6), mux(_in[49], lit(49, width: 6), _out_16)))
    _out_18 = mux(_in[54], lit(54, width: 6), mux(_in[53], lit(53, width: 6), mux(_in[52], lit(52, width: 6), _out_17)))
    _out_19 = mux(_in[57], lit(57, width: 6), mux(_in[56], lit(56, width: 6), mux(_in[55], lit(55, width: 6), _out_18)))
    _out_20 = mux(_in[60], lit(60, width: 6), mux(_in[59], lit(59, width: 6), mux(_in[58], lit(58, width: 6), _out_19)))
    out <= mux(_in[63], lit(63, width: 6), mux(_in[62], lit(62, width: 6), mux(_in[61], lit(61, width: 6), _out_20)))
  end
end

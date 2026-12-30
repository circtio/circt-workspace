# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf16x32.v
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

# T1-common/srams/bw_r_rf16x32.v:76 (fixed configuration)
class BwRRf16x32 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_rf16x32"
  end

  output :dout, width: 4
  output :so
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold
  input :rst_tri_en
  input :rd_adr1, width: 7
  input :rd_adr2, width: 7
  input :rd_adr1_sel
  input :rd_en
  input :wr_adr, width: 5
  input :wr_en
  input :bit_wen, width: 16
  input :din

  wire :clk
  wire :rd_index, width: 7
  wire :idcv_ary_0000, width: 32
  wire :idcv_ary_0001, width: 32
  wire :idcv_ary_0010, width: 32
  wire :idcv_ary_0011, width: 32
  wire :idcv_ary_0100, width: 32
  wire :idcv_ary_0101, width: 32
  wire :idcv_ary_0110, width: 32
  wire :idcv_ary_0111, width: 32
  wire :idcv_ary_1000, width: 32
  wire :idcv_ary_1001, width: 32
  wire :idcv_ary_1010, width: 32
  wire :idcv_ary_1011, width: 32
  wire :idcv_ary_1100, width: 32
  wire :idcv_ary_1101, width: 32
  wire :idcv_ary_1110, width: 32
  wire :idcv_ary_1111, width: 32
  wire :vbit, width: 4
  wire :vbit_sa, width: 4
  wire :wr_index_d1, width: 5
  wire :rd_index_d1, width: 7
  wire :rdreq_d1
  wire :wrreq_d1
  wire :bit_wen_d1, width: 16
  wire :din_d1
  wire :index, width: 5
  wire :rst_all
  wire :wr_data, width: 4
  wire :clk_n

  sequential clock: :clk do
    rdreq_d1 <= mux((~sehold), rd_en, rdreq_d1)
    wrreq_d1 <= mux((~sehold), wr_en, wrreq_d1)
    rd_index_d1 <= mux((~sehold), rd_index, rd_index_d1)
    wr_index_d1 <= mux((~sehold), wr_adr, wr_index_d1)
    bit_wen_d1 <= mux((~sehold), bit_wen, bit_wen_d1)
    din_d1 <= mux((~sehold), din, din_d1)
  end

  sequential clock: :clk_n,
             initial_values: { idcv_ary_0000: 0, idcv_ary_0001: 0, idcv_ary_0010: 0, idcv_ary_0011: 0, idcv_ary_0100: 0, idcv_ary_0101: 0, idcv_ary_0110: 0, idcv_ary_0111: 0, idcv_ary_1000: 0, idcv_ary_1001: 0, idcv_ary_1010: 0, idcv_ary_1011: 0, idcv_ary_1100: 0, idcv_ary_1101: 0, idcv_ary_1110: 0, idcv_ary_1111: 0 } do
    _idcv_ary_0000_1 = mux(bit_wen_d1[0], ((idcv_ary_0000 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0000)
    idcv_ary_0000 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0000_1, idcv_ary_0000)
    _idcv_ary_0001_2 = mux(bit_wen_d1[1], ((idcv_ary_0001 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0001)
    idcv_ary_0001 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0001_2, idcv_ary_0001)
    _idcv_ary_0010_3 = mux(bit_wen_d1[2], ((idcv_ary_0010 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0010)
    idcv_ary_0010 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0010_3, idcv_ary_0010)
    _idcv_ary_0011_4 = mux(bit_wen_d1[3], ((idcv_ary_0011 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0011)
    idcv_ary_0011 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0011_4, idcv_ary_0011)
    _idcv_ary_0100_5 = mux(bit_wen_d1[4], ((idcv_ary_0100 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0100)
    idcv_ary_0100 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0100_5, idcv_ary_0100)
    _idcv_ary_0101_6 = mux(bit_wen_d1[5], ((idcv_ary_0101 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0101)
    idcv_ary_0101 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0101_6, idcv_ary_0101)
    _idcv_ary_0110_7 = mux(bit_wen_d1[6], ((idcv_ary_0110 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0110)
    idcv_ary_0110 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0110_7, idcv_ary_0110)
    _idcv_ary_0111_8 = mux(bit_wen_d1[7], ((idcv_ary_0111 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_0111)
    idcv_ary_0111 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_0111_8, idcv_ary_0111)
    _idcv_ary_1000_9 = mux(bit_wen_d1[8], ((idcv_ary_1000 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1000)
    idcv_ary_1000 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1000_9, idcv_ary_1000)
    _idcv_ary_1001_10 = mux(bit_wen_d1[9], ((idcv_ary_1001 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1001)
    idcv_ary_1001 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1001_10, idcv_ary_1001)
    _idcv_ary_1010_11 = mux(bit_wen_d1[10], ((idcv_ary_1010 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1010)
    idcv_ary_1010 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1010_11, idcv_ary_1010)
    _idcv_ary_1011_12 = mux(bit_wen_d1[11], ((idcv_ary_1011 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1011)
    idcv_ary_1011 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1011_12, idcv_ary_1011)
    _idcv_ary_1100_13 = mux(bit_wen_d1[12], ((idcv_ary_1100 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1100)
    idcv_ary_1100 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1100_13, idcv_ary_1100)
    _idcv_ary_1101_14 = mux(bit_wen_d1[13], ((idcv_ary_1101 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1101)
    idcv_ary_1101 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1101_14, idcv_ary_1101)
    _idcv_ary_1110_15 = mux(bit_wen_d1[14], ((idcv_ary_1110 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1110)
    idcv_ary_1110 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1110_15, idcv_ary_1110)
    _idcv_ary_1111_16 = mux(bit_wen_d1[15], ((idcv_ary_1111 & (~(lit(1, width: 32) << wr_index_d1))) | (din_d1.resize(32) << wr_index_d1)), idcv_ary_1111)
    idcv_ary_1111 <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_1111_16, idcv_ary_1111)
  end

  behavior do
    clk <= rclk
    rst_all <= (rst_tri_en | (~reset_l))
    rd_index <= mux(rd_adr1_sel, rd_adr1, rd_adr2)
    _vbit_17 = cat(
      cat(lit(0, width: 3), (idcv_ary_0000 >> rd_index_d1[6..2])[0])[3..2],
      (idcv_ary_0001 >> rd_index_d1[6..2])[0],
      cat(lit(0, width: 3), (idcv_ary_0000 >> rd_index_d1[6..2])[0])[0]
    )
    _vbit_18 = cat(
      (idcv_ary_0011 >> rd_index_d1[6..2])[0],
      cat(_vbit_17[3], (idcv_ary_0010 >> rd_index_d1[6..2])[0], _vbit_17[1..0])[2..0]
    )
    _vbit_19 = cat(
      cat(lit(0, width: 3), (idcv_ary_0100 >> rd_index_d1[6..2])[0])[3..2],
      (idcv_ary_0101 >> rd_index_d1[6..2])[0],
      cat(lit(0, width: 3), (idcv_ary_0100 >> rd_index_d1[6..2])[0])[0]
    )
    _vbit_20 = cat(
      (idcv_ary_0111 >> rd_index_d1[6..2])[0],
      cat(_vbit_19[3], (idcv_ary_0110 >> rd_index_d1[6..2])[0], _vbit_19[1..0])[2..0]
    )
    _vbit_21 = cat(
      cat(lit(0, width: 3), (idcv_ary_1000 >> rd_index_d1[6..2])[0])[3..2],
      (idcv_ary_1001 >> rd_index_d1[6..2])[0],
      cat(lit(0, width: 3), (idcv_ary_1000 >> rd_index_d1[6..2])[0])[0]
    )
    _vbit_22 = cat(
      (idcv_ary_1011 >> rd_index_d1[6..2])[0],
      cat(_vbit_21[3], (idcv_ary_1010 >> rd_index_d1[6..2])[0], _vbit_21[1..0])[2..0]
    )
    _vbit_23 = cat(
      cat(lit(0, width: 3), (idcv_ary_1100 >> rd_index_d1[6..2])[0])[3..2],
      (idcv_ary_1101 >> rd_index_d1[6..2])[0],
      cat(lit(0, width: 3), (idcv_ary_1100 >> rd_index_d1[6..2])[0])[0]
    )
    _vbit_24 = cat(
      (idcv_ary_1111 >> rd_index_d1[6..2])[0],
      cat(_vbit_23[3], (idcv_ary_1110 >> rd_index_d1[6..2])[0], _vbit_23[1..0])[2..0]
    )
    _vbit_25 = case_expr(rd_index_d1[1..0], {
      0 => _vbit_18,
      1 => _vbit_20,
      2 => _vbit_22
    }, default: _vbit_24, width: 4)
    vbit <= mux(rdreq_d1, _vbit_25, lit(0, width: 4))
    _wr_data_26 = case_expr(rd_index_d1[1..0], {
      0 => (bit_wen_d1[3..0] & (wrreq_d1 & (~rst_all)).replicate(4)),
      1 => (bit_wen_d1[7..4] & (wrreq_d1 & (~rst_all)).replicate(4)),
      2 => (bit_wen_d1[11..8] & (wrreq_d1 & (~rst_all)).replicate(4))
    }, default: (bit_wen_d1[15..12] & (wrreq_d1 & (~rst_all)).replicate(4)), width: 4)
    wr_data <= mux((rd_index_d1[6..2] == wr_index_d1), _wr_data_26, lit(0, width: 4))
    dout <= mux(((~reset_l) | (~rdreq_d1)), lit(0, width: 4), (((~wr_data) & vbit) | ((wr_data & din_d1.replicate(4)) & vbit)))
    clk_n <= (~clk)
    so <= lit(0, width: 1)
  end
end

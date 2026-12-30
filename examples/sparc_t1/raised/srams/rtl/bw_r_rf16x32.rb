# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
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

# design/sys/iop/srams/rtl/bw_r_rf16x32.v:77 (fixed configuration)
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
  wire :idcv_ary, width: 512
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

  sequential clock: :clk_n do
    _idcv_ary_1 = ((idcv_ary & (~(lit(1, width: 512) << cat(wr_index_d1, lit(0, width: 2), lit(0, width: 2))))) | (din_d1.resize(512) << cat(wr_index_d1, lit(0, width: 2), lit(0, width: 2))))
    _idcv_ary_2 = (mux(bit_wen_d1[0], _idcv_ary_1, idcv_ary) & (~(lit(1, width: 512) << cat(wr_index_d1, lit(0, width: 2), lit(1, width: 2)))))
    _idcv_ary_3 = mux(bit_wen_d1[1], (_idcv_ary_2 | (din_d1.resize(512) << cat(wr_index_d1, lit(0, width: 2), lit(1, width: 2)))), mux(bit_wen_d1[0], _idcv_ary_1, idcv_ary))
    _idcv_ary_4 = ((_idcv_ary_3 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(0, width: 2), lit(2, width: 2))))) | (din_d1.resize(512) << cat(wr_index_d1, lit(0, width: 2), lit(2, width: 2))))
    _idcv_ary_5 = (mux(bit_wen_d1[2], _idcv_ary_4, _idcv_ary_3) & (~(lit(1, width: 512) << cat(wr_index_d1, lit(0, width: 2), lit(3, width: 2)))))
    _idcv_ary_6 = mux(bit_wen_d1[3], (_idcv_ary_5 | (din_d1.resize(512) << cat(wr_index_d1, lit(0, width: 2), lit(3, width: 2)))), mux(bit_wen_d1[2], _idcv_ary_4, _idcv_ary_3))
    _idcv_ary_7 = ((_idcv_ary_6 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(1, width: 2), lit(0, width: 2))))) | (din_d1.resize(512) << cat(wr_index_d1, lit(1, width: 2), lit(0, width: 2))))
    _idcv_ary_8 = (mux(bit_wen_d1[4], _idcv_ary_7, _idcv_ary_6) & (~(lit(1, width: 512) << cat(wr_index_d1, lit(1, width: 2), lit(1, width: 2)))))
    _idcv_ary_9 = mux(bit_wen_d1[5], (_idcv_ary_8 | (din_d1.resize(512) << cat(wr_index_d1, lit(1, width: 2), lit(1, width: 2)))), mux(bit_wen_d1[4], _idcv_ary_7, _idcv_ary_6))
    _idcv_ary_10 = ((_idcv_ary_9 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(1, width: 2), lit(2, width: 2))))) | (din_d1.resize(512) << cat(wr_index_d1, lit(1, width: 2), lit(2, width: 2))))
    _idcv_ary_11 = (mux(bit_wen_d1[6], _idcv_ary_10, _idcv_ary_9) & (~(lit(1, width: 512) << cat(wr_index_d1, lit(1, width: 2), lit(3, width: 2)))))
    _idcv_ary_12 = mux(bit_wen_d1[7], (_idcv_ary_11 | (din_d1.resize(512) << cat(wr_index_d1, lit(1, width: 2), lit(3, width: 2)))), mux(bit_wen_d1[6], _idcv_ary_10, _idcv_ary_9))
    _idcv_ary_13 = (_idcv_ary_12 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(2, width: 2), lit(0, width: 2)))))
    _idcv_ary_14 = mux(bit_wen_d1[8], (_idcv_ary_13 | (din_d1.resize(512) << cat(wr_index_d1, lit(2, width: 2), lit(0, width: 2)))), _idcv_ary_12)
    _idcv_ary_15 = (_idcv_ary_14 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(2, width: 2), lit(1, width: 2)))))
    _idcv_ary_16 = mux(bit_wen_d1[9], (_idcv_ary_15 | (din_d1.resize(512) << cat(wr_index_d1, lit(2, width: 2), lit(1, width: 2)))), _idcv_ary_14)
    _idcv_ary_17 = (_idcv_ary_16 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(2, width: 2), lit(2, width: 2)))))
    _idcv_ary_18 = mux(bit_wen_d1[10], (_idcv_ary_17 | (din_d1.resize(512) << cat(wr_index_d1, lit(2, width: 2), lit(2, width: 2)))), _idcv_ary_16)
    _idcv_ary_19 = (_idcv_ary_18 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(2, width: 2), lit(3, width: 2)))))
    _idcv_ary_20 = mux(bit_wen_d1[11], (_idcv_ary_19 | (din_d1.resize(512) << cat(wr_index_d1, lit(2, width: 2), lit(3, width: 2)))), _idcv_ary_18)
    _idcv_ary_21 = (_idcv_ary_20 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(3, width: 2), lit(0, width: 2)))))
    _idcv_ary_22 = mux(bit_wen_d1[12], (_idcv_ary_21 | (din_d1.resize(512) << cat(wr_index_d1, lit(3, width: 2), lit(0, width: 2)))), _idcv_ary_20)
    _idcv_ary_23 = (_idcv_ary_22 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(3, width: 2), lit(1, width: 2)))))
    _idcv_ary_24 = mux(bit_wen_d1[13], (_idcv_ary_23 | (din_d1.resize(512) << cat(wr_index_d1, lit(3, width: 2), lit(1, width: 2)))), _idcv_ary_22)
    _idcv_ary_25 = (_idcv_ary_24 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(3, width: 2), lit(2, width: 2)))))
    _idcv_ary_26 = mux(bit_wen_d1[14], (_idcv_ary_25 | (din_d1.resize(512) << cat(wr_index_d1, lit(3, width: 2), lit(2, width: 2)))), _idcv_ary_24)
    _idcv_ary_27 = (_idcv_ary_26 & (~(lit(1, width: 512) << cat(wr_index_d1, lit(3, width: 2), lit(3, width: 2)))))
    _idcv_ary_28 = mux(bit_wen_d1[15], (_idcv_ary_27 | (din_d1.resize(512) << cat(wr_index_d1, lit(3, width: 2), lit(3, width: 2)))), _idcv_ary_26)
    idcv_ary <= mux((wrreq_d1 & (~rst_all)), _idcv_ary_28, idcv_ary)
  end

  behavior do
    clk <= rclk
    rst_all <= (rst_tri_en | (~reset_l))
    rd_index <= mux(rd_adr1_sel, rd_adr1, rd_adr2)
    _vbit_29 = cat(
      cat(lit(0, width: 3), (idcv_ary >> cat(rd_index_d1, lit(0, width: 2)))[0])[3..2],
      (idcv_ary >> cat(rd_index_d1, lit(1, width: 2)))[0],
      cat(lit(0, width: 3), (idcv_ary >> cat(rd_index_d1, lit(0, width: 2)))[0])[0]
    )
    _vbit_30 = cat(
      (idcv_ary >> cat(rd_index_d1, lit(3, width: 2)))[0],
      cat(_vbit_29[3], (idcv_ary >> cat(rd_index_d1, lit(2, width: 2)))[0], _vbit_29[1..0])[2..0]
    )
    vbit <= mux(rdreq_d1, _vbit_30, lit(0, width: 4))
    _wr_data_31 = case_expr(rd_index_d1[1..0], {
      0 => (bit_wen_d1[3..0] & (wrreq_d1 & (~rst_all)).replicate(4)),
      1 => (bit_wen_d1[7..4] & (wrreq_d1 & (~rst_all)).replicate(4)),
      2 => (bit_wen_d1[11..8] & (wrreq_d1 & (~rst_all)).replicate(4))
    }, default: (bit_wen_d1[15..12] & (wrreq_d1 & (~rst_all)).replicate(4)), width: 4)
    wr_data <= mux((rd_index_d1[6..2] == wr_index_d1), _wr_data_31, lit(0, width: 4))
    vbit_sa <= mux(clk, (((~wr_data) & vbit) | ((wr_data & din_d1.replicate(4)) & (vbit | lit(0, width: 4)))), vbit_sa)
    dout <= mux(((~reset_l) | (~rdreq_d1)), lit(0, width: 4), vbit_sa)
    clk_n <= (~clk)
    so <= lit(0, width: 1)
  end
end

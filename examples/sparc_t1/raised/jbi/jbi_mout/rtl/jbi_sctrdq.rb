# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_sctrdq.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_sctrdq.v:38 (fixed configuration)
class JbiSctrdq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_sctrdq"
  end

  output :full
  output :data_out, width: 128
  output :attr_out, width: 10
  output :empty
  input :enqueue
  input :attr_in, width: 10
  input :data_in, width: 32
  input :flush
  input :cclk
  input :tx_en
  input :crst_l
  input :dequeue
  input :clk
  input :rst_l
  input :hold
  input :testmux_sel
  input :rst_tri_en
  input :arst_l

  wire :data_in_w0, width: 32
  wire :data_in_w1, width: 32
  wire :data_in_w2, width: 32
  wire :data_in_w3, width: 32
  wire :state, width: 2
  wire :data_in_w0_en
  wire :data_in_w1_en
  wire :data_in_w2_en
  wire :enqueue_fifo
  wire :next_state, width: 2
  wire :sctrdq_fifo_dout, width: 138
  wire :sctrdq_fifo_din, width: 138

  instance :state_reg, DffrlNs236, SIZE: 2
  port :next_state => [:state_reg, :din]
  port :cclk => [:state_reg, :clk]
  port :crst_l => [:state_reg, :rst_l]
  port [:state_reg, :q] => :state

  instance :data_in_w0_reg, DffeNs11, SIZE: 32
  port :data_in => [:data_in_w0_reg, :din]
  port :data_in_w0_en => [:data_in_w0_reg, :en]
  port :cclk => [:data_in_w0_reg, :clk]
  port [:data_in_w0_reg, :q] => :data_in_w0

  instance :data_in_w1_reg, DffeNs11, SIZE: 32
  port :data_in => [:data_in_w1_reg, :din]
  port :data_in_w1_en => [:data_in_w1_reg, :en]
  port :cclk => [:data_in_w1_reg, :clk]
  port [:data_in_w1_reg, :q] => :data_in_w1

  instance :data_in_w2_reg, DffeNs11, SIZE: 32
  port :data_in => [:data_in_w2_reg, :din]
  port :data_in_w2_en => [:data_in_w2_reg, :en]
  port :cclk => [:data_in_w2_reg, :clk]
  port [:data_in_w2_reg, :q] => :data_in_w2

  instance :sctrdq_fifo, JbiSctrdqFifo
  port [:sctrdq_fifo, :full] => :full
  port [:sctrdq_fifo, :dout] => :sctrdq_fifo_dout
  port [:sctrdq_fifo, :empty] => :empty
  port :enqueue_fifo => [:sctrdq_fifo, :enqueue]
  port :sctrdq_fifo_din => [:sctrdq_fifo, :din]
  port :cclk => [:sctrdq_fifo, :cclk]
  port :tx_en => [:sctrdq_fifo, :tx_en]
  port :crst_l => [:sctrdq_fifo, :crst_l]
  port :dequeue => [:sctrdq_fifo, :dequeue]
  port :clk => [:sctrdq_fifo, :clk]
  port :rst_l => [:sctrdq_fifo, :rst_l]
  port :hold => [:sctrdq_fifo, :hold]
  port :testmux_sel => [:sctrdq_fifo, :testmux_sel]
  port :rst_tri_en => [:sctrdq_fifo, :rst_tri_en]
  port :arst_l => [:sctrdq_fifo, :arst_l]

  behavior do
    _enqueue_fifo_1 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(12, width: 4)), lit(0, width: 1), ((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(14, width: 4)))
    _enqueue_fifo_2 = case_expr(cat(state, enqueue, flush), {
      10 => lit(0, width: 1),
      11 => lit(1, width: 1)
    }, default: _enqueue_fifo_1, width: 1)
    _enqueue_fifo_3 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(8, width: 4)), lit(0, width: 1), _enqueue_fifo_2)
    _enqueue_fifo_4 = case_expr(cat(state, enqueue, flush), {
      6 => lit(0, width: 1),
      7 => lit(1, width: 1)
    }, default: _enqueue_fifo_3, width: 1)
    _enqueue_fifo_5 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(4, width: 4)), lit(0, width: 1), _enqueue_fifo_4)
    _enqueue_fifo_6 = case_expr(cat(state, enqueue, flush), {
      2 => lit(0, width: 1),
      3 => lit(1, width: 1)
    }, default: _enqueue_fifo_5, width: 1)
    enqueue_fifo <= mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(0, width: 4)), lit(0, width: 1), _enqueue_fifo_6)
    _data_in_w2_en_7 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(8, width: 4)), lit(0, width: 1), (cat(state, enqueue, flush) == lit(10, width: 4)))
    _data_in_w2_en_8 = case_expr(cat(state, enqueue, flush), {
      6 => lit(0, width: 1),
      7 => lit(0, width: 1)
    }, default: _data_in_w2_en_7, width: 1)
    _data_in_w2_en_9 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(4, width: 4)), lit(0, width: 1), _data_in_w2_en_8)
    _data_in_w2_en_10 = case_expr(cat(state, enqueue, flush), {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: _data_in_w2_en_9, width: 1)
    data_in_w2_en <= mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(0, width: 4)), lit(0, width: 1), _data_in_w2_en_10)
    _data_in_w1_en_11 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(4, width: 4)), lit(0, width: 1), (cat(state, enqueue, flush) == lit(6, width: 4)))
    _data_in_w1_en_12 = case_expr(cat(state, enqueue, flush), {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: _data_in_w1_en_11, width: 1)
    data_in_w1_en <= mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(0, width: 4)), lit(0, width: 1), _data_in_w1_en_12)
    data_in_w0_en <= mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(0, width: 4)), lit(0, width: 1), (cat(state, enqueue, flush) == lit(2, width: 4)))
    _next_state_13 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(12, width: 4)), lit(3, width: 2), lit(0, width: 2))
    _next_state_14 = case_expr(cat(state, enqueue, flush), {
      10 => lit(3, width: 2),
      11 => lit(0, width: 2)
    }, default: _next_state_13, width: 2)
    _next_state_15 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(8, width: 4)), lit(2, width: 2), _next_state_14)
    _next_state_16 = case_expr(cat(state, enqueue, flush), {
      6 => lit(2, width: 2),
      7 => lit(0, width: 2)
    }, default: _next_state_15, width: 2)
    _next_state_17 = mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(4, width: 4)), lit(1, width: 2), _next_state_16)
    _next_state_18 = case_expr(cat(state, enqueue, flush), {
      2 => lit(1, width: 2),
      3 => lit(0, width: 2)
    }, default: _next_state_17, width: 2)
    next_state <= mux(((cat(state, enqueue, flush) & lit(14, width: 4)) == lit(0, width: 4)), lit(0, width: 2), _next_state_18)
    data_in_w3 <= data_in
    data_out <= sctrdq_fifo_dout[127..0]
    attr_out <= sctrdq_fifo_dout[137..128]
    sctrdq_fifo_din <= cat(attr_in, data_in_w0, data_in_w1, data_in_w2, data_in_w3)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ucb_noflow.v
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

# design/sys/iop/common/rtl/ucb_noflow.v:57 (fixed configuration)
class UcbNoflow < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ucb_noflow"
  end

  output :ucb_iob_stall
  output :rd_req_vld
  output :wr_req_vld
  output :thr_id_in, width: 6
  output :buf_id_in, width: 2
  output :size_in, width: 3
  output :addr_in, width: 40
  output :data_in, width: 64
  output :int_busy
  output :ucb_iob_vld
  output :ucb_iob_data, width: 4
  input :clk
  input :rst_l
  input :iob_ucb_vld
  input :iob_ucb_data, width: 4
  input :rd_ack_vld
  input :rd_nack_vld
  input :thr_id_out, width: 6
  input :buf_id_out, width: 2
  input :data128
  input :data_out, width: 64
  input :int_vld
  input :int_typ, width: 4
  input :int_thr_id, width: 6
  input :dev_id, width: 9
  input :int_stat, width: 32
  input :int_vec, width: 6
  input :iob_ucb_stall

  wire :indata_buf_vld
  wire :indata_buf, width: 128
  wire :ucb_iob_stall_a1
  wire :read_pending
  wire :read_outstanding
  wire :read_outstanding_next
  wire :write_pending
  wire :illegal_write_size
  wire :ack_buf_rd
  wire :ack_buf_wr
  wire :ack_buf_vld
  wire :ack_buf_vld_next
  wire :ack_buf_is_nack
  wire :ack_buf_is_data128
  wire :ack_typ_out, width: 4
  wire :ack_buf_in, width: 76
  wire :ack_buf, width: 76
  wire :ack_buf_vec, width: 32
  wire :int_buf_rd
  wire :int_buf_wr
  wire :int_buf_vld
  wire :int_buf_vld_next
  wire :int_buf_in, width: 57
  wire :int_buf, width: 57
  wire :int_buf_vec, width: 32
  wire :int_last_rd
  wire :outdata_buf_busy
  wire :outdata_buf_wr
  wire :outdata_buf_in, width: 128
  wire :outdata_vec_in, width: 32
  wire :int_last_rd_ff_en

  instance :ucb_bus_in, UcbBusIn173
  port [:ucb_bus_in, :stall] => :ucb_iob_stall
  port [:ucb_bus_in, :indata_buf_vld] => :indata_buf_vld
  port [:ucb_bus_in, :indata_buf] => :indata_buf
  port :rst_l => [:ucb_bus_in, :rst_l]
  port :clk => [:ucb_bus_in, :clk]
  port :iob_ucb_vld => [:ucb_bus_in, :vld]
  port :iob_ucb_data => [:ucb_bus_in, :data]
  port :ucb_iob_stall_a1 => [:ucb_bus_in, :stall_a1]

  instance :read_outstanding_ff, DffrlNs20, SIZE: 1
  port :read_outstanding_next => [:read_outstanding_ff, :din]
  port :clk => [:read_outstanding_ff, :clk]
  port :rst_l => [:read_outstanding_ff, :rst_l]
  port [:read_outstanding_ff, :q] => :read_outstanding

  instance :ack_buf_vld_ff, DffrlNs20, SIZE: 1
  port :ack_buf_vld_next => [:ack_buf_vld_ff, :din]
  port :clk => [:ack_buf_vld_ff, :clk]
  port :rst_l => [:ack_buf_vld_ff, :rst_l]
  port [:ack_buf_vld_ff, :q] => :ack_buf_vld

  instance :ack_buf_is_nack_ff, DffeNs22, SIZE: 1
  port :rd_nack_vld => [:ack_buf_is_nack_ff, :din]
  port :ack_buf_wr => [:ack_buf_is_nack_ff, :en]
  port :clk => [:ack_buf_is_nack_ff, :clk]
  port [:ack_buf_is_nack_ff, :q] => :ack_buf_is_nack

  instance :ack_buf_is_data128_ff, DffeNs22, SIZE: 1
  port :data128 => [:ack_buf_is_data128_ff, :din]
  port :ack_buf_wr => [:ack_buf_is_data128_ff, :en]
  port :clk => [:ack_buf_is_data128_ff, :clk]
  port [:ack_buf_is_data128_ff, :q] => :ack_buf_is_data128

  instance :ack_buf_ff, DffeNs174, SIZE: 76
  port :ack_buf_in => [:ack_buf_ff, :din]
  port :ack_buf_wr => [:ack_buf_ff, :en]
  port :clk => [:ack_buf_ff, :clk]
  port [:ack_buf_ff, :q] => :ack_buf

  instance :int_buf_vld_ff, DffrlNs20, SIZE: 1
  port :int_buf_vld_next => [:int_buf_vld_ff, :din]
  port :clk => [:int_buf_vld_ff, :clk]
  port :rst_l => [:int_buf_vld_ff, :rst_l]
  port [:int_buf_vld_ff, :q] => :int_buf_vld

  instance :int_buf_ff, DffeNs175, SIZE: 57
  port :int_buf_in => [:int_buf_ff, :din]
  port :int_buf_wr => [:int_buf_ff, :en]
  port :clk => [:int_buf_ff, :clk]
  port [:int_buf_ff, :q] => :int_buf

  instance :int_last_rd_ff, DffrleNs28, SIZE: 1
  port :int_buf_rd => [:int_last_rd_ff, :din]
  port :rst_l => [:int_last_rd_ff, :rst_l]
  port :int_last_rd_ff_en => [:int_last_rd_ff, :en]
  port :clk => [:int_last_rd_ff, :clk]
  port [:int_last_rd_ff, :q] => :int_last_rd

  instance :ucb_bus_out, UcbBusOut176
  port [:ucb_bus_out, :vld] => :ucb_iob_vld
  port [:ucb_bus_out, :data] => :ucb_iob_data
  port [:ucb_bus_out, :outdata_buf_busy] => :outdata_buf_busy
  port :clk => [:ucb_bus_out, :clk]
  port :rst_l => [:ucb_bus_out, :rst_l]
  port :iob_ucb_stall => [:ucb_bus_out, :stall]
  port :outdata_buf_in => [:ucb_bus_out, :outdata_buf_in]
  port :outdata_vec_in => [:ucb_bus_out, :outdata_vec_in]
  port :outdata_buf_wr => [:ucb_bus_out, :outdata_buf_wr]

  behavior do
    read_pending <= ((indata_buf[3..0] == lit(4, width: 4)) & indata_buf_vld)
    read_outstanding_next <= mux(rd_req_vld, lit(1, width: 1), mux(ack_buf_rd, lit(0, width: 1), read_outstanding))
    ucb_iob_stall_a1 <= (read_pending & read_outstanding)
    write_pending <= ((indata_buf[3..0] == lit(5, width: 4)) & indata_buf_vld)
    illegal_write_size <= (indata_buf[14..12] != lit(3, width: 3))
    rd_req_vld <= (read_pending & (~read_outstanding))
    wr_req_vld <= (write_pending & (~illegal_write_size))
    thr_id_in <= indata_buf[9..4]
    buf_id_in <= indata_buf[11..10]
    size_in <= indata_buf[14..12]
    addr_in <= indata_buf[54..15]
    data_in <= indata_buf[127..64]
    ack_buf_wr <= (rd_ack_vld | rd_nack_vld)
    ack_buf_vld_next <= mux(ack_buf_wr, lit(1, width: 1), mux(ack_buf_rd, lit(0, width: 1), ack_buf_vld))
    ack_typ_out <= mux(rd_ack_vld, lit(1, width: 4), lit(0, width: 4))
    ack_buf_in <= cat(data_out, buf_id_out, thr_id_out, ack_typ_out)
    ack_buf_vec <= mux(ack_buf_is_nack, lit(0xffff, width: 32), lit(0xffffffff, width: 32))
    int_buf_wr <= int_vld
    int_buf_vld_next <= mux(int_buf_wr, lit(1, width: 1), mux(int_buf_rd, lit(0, width: 1), int_buf_vld))
    int_buf_in <= cat(int_vec, int_stat, dev_id, int_thr_id, int_typ)
    int_buf_vec <= lit(0xffff, width: 32)
    int_busy <= int_buf_vld
    ack_buf_rd <= (((~outdata_buf_busy) & ack_buf_vld) & ((~int_buf_vld) | int_last_rd))
    int_buf_rd <= (((~outdata_buf_busy) & int_buf_vld) & ((~ack_buf_vld) | (~int_last_rd)))
    outdata_buf_wr <= (ack_buf_rd | int_buf_rd)
    _outdata_buf_in_1 = cat(
      ack_buf[75..12], lit(0, width: 1).replicate(9), lit(0, width: 1).replicate(40),
      lit(0, width: 1).replicate(3), ack_buf[11..10], ack_buf[9..4], ack_buf[3..0]
    )
    _outdata_buf_in_2 = cat(
      lit(0, width: 1).replicate(64), lit(0, width: 1).replicate(7), int_buf[56..51], int_buf[50..19],
      int_buf[18..10], int_buf[9..4], int_buf[3..0]
    )
    outdata_buf_in <= mux(ack_buf_rd, _outdata_buf_in_1, _outdata_buf_in_2)
    outdata_vec_in <= mux(ack_buf_rd, ack_buf_vec, int_buf_vec)
    int_last_rd_ff_en <= (ack_buf_rd | int_buf_rd)
  end
end

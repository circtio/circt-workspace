# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ucb_flow_spi.v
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

# design/sys/iop/common/rtl/ucb_flow_spi.v:61 (fixed configuration)
class UcbFlowSpi < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ucb_flow_spi"
  end

  output :ucb_iob_stall
  output :rd_req_vld
  output :wr_req_vld
  output :ifill_req_vld
  output :thr_id_in, width: 6
  output :buf_id_in, width: 2
  output :size_in, width: 3
  output :addr_in, width: 40
  output :data_in, width: 64
  output :ack_busy
  output :int_busy
  output :ucb_iob_vld
  output :ucb_iob_data, width: 4
  input :clk
  input :rst_l
  input :iob_ucb_vld
  input :iob_ucb_data, width: 4
  input :req_acpted
  input :rd_ack_vld
  input :rd_nack_vld
  input :ifill_ack_vld
  input :ifill_nack_vld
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
  wire :write_pending
  wire :ifill_pending
  wire :rd_buf
  wire :buf_head_next, width: 2
  wire :buf_head, width: 2
  wire :wr_buf
  wire :buf_tail_next, width: 2
  wire :buf_tail, width: 2
  wire :buf_full_next
  wire :buf_full
  wire :buf_empty_next
  wire :buf_empty
  wire :req_in, width: 118
  wire :buf0_en
  wire :buf0, width: 118
  wire :buf1_en
  wire :buf1, width: 118
  wire :req_out, width: 118
  wire :rd_req_vld_nq
  wire :wr_req_vld_nq
  wire :ifill_req_vld_nq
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
  wire :buf_full_ff_en
  wire :buf_empty_ff_en
  wire :ack_buf_is_nack_ff_din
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

  instance :buf_head_ff, DffNs24, SIZE: 2
  port :buf_head_next => [:buf_head_ff, :din]
  port :clk => [:buf_head_ff, :clk]
  port [:buf_head_ff, :q] => :buf_head

  instance :buf_tail_ff, DffNs24, SIZE: 2
  port :buf_tail_next => [:buf_tail_ff, :din]
  port :clk => [:buf_tail_ff, :clk]
  port [:buf_tail_ff, :q] => :buf_tail

  instance :buf_full_ff, DffrleNs28, SIZE: 1
  port :buf_full_next => [:buf_full_ff, :din]
  port :rst_l => [:buf_full_ff, :rst_l]
  port :buf_full_ff_en => [:buf_full_ff, :en]
  port :clk => [:buf_full_ff, :clk]
  port [:buf_full_ff, :q] => :buf_full

  instance :buf_empty_ff, DffeNs22, SIZE: 1
  port :buf_empty_next => [:buf_empty_ff, :din]
  port :buf_empty_ff_en => [:buf_empty_ff, :en]
  port :clk => [:buf_empty_ff, :clk]
  port [:buf_empty_ff, :q] => :buf_empty

  instance :buf0_ff, DffeNs242, SIZE: 118
  port :req_in => [:buf0_ff, :din]
  port :buf0_en => [:buf0_ff, :en]
  port :clk => [:buf0_ff, :clk]
  port [:buf0_ff, :q] => :buf0

  instance :buf1_ff, DffeNs242, SIZE: 118
  port :req_in => [:buf1_ff, :din]
  port :buf1_en => [:buf1_ff, :en]
  port :clk => [:buf1_ff, :clk]
  port [:buf1_ff, :q] => :buf1

  instance :ack_buf_vld_ff, DffrlNs20, SIZE: 1
  port :ack_buf_vld_next => [:ack_buf_vld_ff, :din]
  port :clk => [:ack_buf_vld_ff, :clk]
  port :rst_l => [:ack_buf_vld_ff, :rst_l]
  port [:ack_buf_vld_ff, :q] => :ack_buf_vld

  instance :ack_buf_is_nack_ff, DffeNs22, SIZE: 1
  port :ack_buf_is_nack_ff_din => [:ack_buf_is_nack_ff, :din]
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
    write_pending <= ((indata_buf[3..0] == lit(5, width: 4)) & indata_buf_vld)
    ifill_pending <= ((indata_buf[3..0] == lit(6, width: 4)) & indata_buf_vld)
    ucb_iob_stall_a1 <= (((read_pending | write_pending) | ifill_pending) & buf_full)
    rd_buf <= req_acpted
    buf_head_next <= mux((~rst_l), lit(1, width: 2), mux(rd_buf, cat(buf_head[0], buf_head[1]), buf_head))
    wr_buf <= (((read_pending | write_pending) | ifill_pending) & (~buf_full))
    buf_tail_next <= mux((~rst_l), lit(1, width: 2), mux(wr_buf, cat(buf_tail[0], buf_tail[1]), buf_tail))
    buf_full_next <= ((buf_head_next == buf_tail_next) & wr_buf)
    buf_empty_next <= (((buf_head_next == buf_tail_next) & rd_buf) | (~rst_l))
    req_in <= cat(
      indata_buf[127..64], indata_buf[54..15], indata_buf[14..12], indata_buf[11..10],
      indata_buf[9..4], ifill_pending, write_pending, read_pending
    )
    buf0_en <= (buf_tail[0] & wr_buf)
    buf1_en <= (buf_tail[1] & wr_buf)
    req_out <= mux(buf_head[0], buf0, mux(buf_head[1], buf1, lit(0, width: 118)))
    rd_req_vld_nq <= req_out[0]
    wr_req_vld_nq <= req_out[1]
    ifill_req_vld_nq <= req_out[2]
    thr_id_in <= req_out[8..3]
    buf_id_in <= req_out[10..9]
    size_in <= req_out[13..11]
    addr_in <= req_out[53..14]
    data_in <= req_out[117..54]
    rd_req_vld <= (rd_req_vld_nq & (~buf_empty))
    wr_req_vld <= (wr_req_vld_nq & (~buf_empty))
    ifill_req_vld <= (ifill_req_vld_nq & (~buf_empty))
    ack_buf_wr <= (((rd_ack_vld | rd_nack_vld) | ifill_ack_vld) | ifill_nack_vld)
    ack_buf_vld_next <= mux(ack_buf_wr, lit(1, width: 1), mux(ack_buf_rd, lit(0, width: 1), ack_buf_vld))
    ack_typ_out <= mux(rd_ack_vld, lit(1, width: 4), mux(rd_nack_vld, lit(0, width: 4), mux(ifill_ack_vld, lit(3, width: 4), lit(7, width: 4))))
    ack_buf_in <= cat(data_out, buf_id_out, thr_id_out, ack_typ_out)
    ack_buf_vec <= mux(ack_buf_is_nack, lit(0xffff, width: 32), lit(0xffffffff, width: 32))
    ack_busy <= ack_buf_vld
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
    buf_full_ff_en <= (rd_buf | wr_buf)
    buf_empty_ff_en <= ((rd_buf | wr_buf) | (~rst_l))
    ack_buf_is_nack_ff_din <= (rd_nack_vld | ifill_nack_vld)
    int_last_rd_ff_en <= (ack_buf_rd | int_buf_rd)
  end
end

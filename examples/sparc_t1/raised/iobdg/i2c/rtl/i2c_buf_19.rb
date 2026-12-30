# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_buf.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_buf.v:40 (fixed configuration)
class I2cBuf19 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_buf_19"
  end

  output :iob_ucb_stall
  output :req_ack_obj, width: 128
  output :req_ack_vld
  output :int_obj, width: 64
  output :int_vld
  input :rst_l
  input :clk
  input :ucb_iob_vld
  input :ucb_iob_data, width: 4
  input :rd_req_ack_dbl_buf
  input :rd_int_dbl_buf

  wire :indata_buf_vld
  wire :indata_buf, width: 128
  wire :iob_ucb_stall_a1
  wire :int_type
  wire :req_ack_pending
  wire :int_pending
  wire :wr_req_ack_dbl_buf
  wire :req_ack_dbl_buf_full
  wire :wr_int_dbl_buf
  wire :int_dbl_buf_full
  wire :int_dbl_buf_din, width: 64

  instance :ucb_bus_in, UcbBusIn173
  port [:ucb_bus_in, :stall] => :iob_ucb_stall
  port [:ucb_bus_in, :indata_buf_vld] => :indata_buf_vld
  port [:ucb_bus_in, :indata_buf] => :indata_buf
  port :rst_l => [:ucb_bus_in, :rst_l]
  port :clk => [:ucb_bus_in, :clk]
  port :ucb_iob_vld => [:ucb_bus_in, :vld]
  port :ucb_iob_data => [:ucb_bus_in, :data]
  port :iob_ucb_stall_a1 => [:ucb_bus_in, :stall_a1]

  instance :req_ack_dbl_buf, DblBuf23
  port [:req_ack_dbl_buf, :dout] => :req_ack_obj
  port [:req_ack_dbl_buf, :vld] => :req_ack_vld
  port [:req_ack_dbl_buf, :full] => :req_ack_dbl_buf_full
  port :clk => [:req_ack_dbl_buf, :clk]
  port :rst_l => [:req_ack_dbl_buf, :rst_l]
  port :wr_req_ack_dbl_buf => [:req_ack_dbl_buf, :wr]
  port :rd_req_ack_dbl_buf => [:req_ack_dbl_buf, :rd]
  port :indata_buf => [:req_ack_dbl_buf, :din]

  instance :int_dbl_buf, DblBuf
  port [:int_dbl_buf, :dout] => :int_obj
  port [:int_dbl_buf, :vld] => :int_vld
  port [:int_dbl_buf, :full] => :int_dbl_buf_full
  port :clk => [:int_dbl_buf, :clk]
  port :rst_l => [:int_dbl_buf, :rst_l]
  port :wr_int_dbl_buf => [:int_dbl_buf, :wr]
  port :rd_int_dbl_buf => [:int_dbl_buf, :rd]
  port :int_dbl_buf_din => [:int_dbl_buf, :din]

  behavior do
    req_ack_pending <= ((~int_type) & indata_buf_vld)
    _int_type_1 = (((indata_buf[3..0] == lit(8, width: 4)) | (indata_buf[3..0] == lit(12, width: 4))) | (indata_buf[3..0] == lit(13, width: 4)))
    int_type <= ((_int_type_1 | (indata_buf[3..0] == lit(14, width: 4))) | (indata_buf[3..0] == lit(15, width: 4)))
    int_pending <= (int_type & indata_buf_vld)
    iob_ucb_stall_a1 <= ((req_ack_pending & req_ack_dbl_buf_full) | (int_pending & int_dbl_buf_full))
    wr_req_ack_dbl_buf <= (req_ack_pending & (~req_ack_dbl_buf_full))
    wr_int_dbl_buf <= (int_pending & (~int_dbl_buf_full))
    int_dbl_buf_din <= indata_buf[63..0]
  end
end

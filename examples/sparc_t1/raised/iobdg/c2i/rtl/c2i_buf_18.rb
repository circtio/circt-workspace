# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i_buf.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i_buf.v:40 (fixed configuration)
class C2iBuf18 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i_buf_18"
  end

  output :ucb_buf_acpt
  output :iob_ucb_vld
  output :iob_ucb_data, width: 4
  input :rst_l
  input :clk
  input :c2i_packet_vld
  input :ucb_sel
  input :c2i_packet, width: 128
  input :ucb_iob_stall

  wire :dbl_buf_wr
  wire :dbl_buf_rd
  wire :dbl_buf_vld
  wire :dbl_buf_full
  wire :outdata_buf_wr
  wire :outdata_buf_in, width: 128
  wire :outdata_vec_in, width: 32
  wire :outdata_buf_busy

  instance :dbl_buf, DblBuf23
  port [:dbl_buf, :dout] => :outdata_buf_in
  port [:dbl_buf, :vld] => :dbl_buf_vld
  port [:dbl_buf, :full] => :dbl_buf_full
  port :clk => [:dbl_buf, :clk]
  port :rst_l => [:dbl_buf, :rst_l]
  port :dbl_buf_wr => [:dbl_buf, :wr]
  port :dbl_buf_rd => [:dbl_buf, :rd]
  port :c2i_packet => [:dbl_buf, :din]

  instance :ucb_bus_out, UcbBusOut176
  port [:ucb_bus_out, :vld] => :iob_ucb_vld
  port [:ucb_bus_out, :data] => :iob_ucb_data
  port [:ucb_bus_out, :outdata_buf_busy] => :outdata_buf_busy
  port :clk => [:ucb_bus_out, :clk]
  port :rst_l => [:ucb_bus_out, :rst_l]
  port :ucb_iob_stall => [:ucb_bus_out, :stall]
  port :outdata_buf_in => [:ucb_bus_out, :outdata_buf_in]
  port :outdata_vec_in => [:ucb_bus_out, :outdata_vec_in]
  port :outdata_buf_wr => [:ucb_bus_out, :outdata_buf_wr]

  behavior do
    dbl_buf_wr <= ((c2i_packet_vld & ucb_sel) & (~dbl_buf_full))
    ucb_buf_acpt <= dbl_buf_wr
    dbl_buf_rd <= (dbl_buf_vld & (~outdata_buf_busy))
    outdata_buf_wr <= dbl_buf_rd
    outdata_vec_in <= lit(0xffffffff, width: 32)
  end
end

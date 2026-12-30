# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i_sdp.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i_sdp.v:41 (fixed configuration)
class C2iSdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i_sdp"
  end

  output :pcx_packet, width: 124
  output :tap_packet, width: 128
  output :c2i_packet_addr, width: 40
  output :c2i_packet, width: 128
  output :c2i_rd_nack_packet, width: 64
  output :wr_ack_io_buf_din, width: 153
  input :clk
  input :tap_iob_packet, width: 128
  input :cpu_buf_dout_lo, width: 65
  input :cpu_buf_dout_hi, width: 65
  input :cpu_buf_rd
  input :tap_sel
  input :cpu_packet_is_req
  input :cpu_packet_type, width: 4

  wire :cpu_buf_dout, width: 124
  wire :cpu_packet, width: 128
  wire :wr_ack_packet, width: 145
  wire :wr_ack_packet_cpu, width: 8
  wire :nack_packet_type, width: 4

  instance :pcx_packet_ff, DffeNs217, SIZE: 124
  port :cpu_buf_dout => [:pcx_packet_ff, :din]
  port :cpu_buf_rd => [:pcx_packet_ff, :en]
  port :clk => [:pcx_packet_ff, :clk]
  port [:pcx_packet_ff, :q] => :pcx_packet

  behavior do
    cpu_buf_dout <= cat(cpu_buf_dout_hi[59..0], cpu_buf_dout_lo[63..0])
    _cpu_packet_1 = cat(
      pcx_packet[63..0], lit(0, width: 9), pcx_packet[103..64], pcx_packet[106..104],
      lit(0, width: 2), lit(0, width: 1), pcx_packet[116..114], pcx_packet[113..112], cpu_packet_type
    )
    _cpu_packet_2 = cat(
      pcx_packet[63..0], lit(0, width: 9), lit(0, width: 40), lit(0, width: 3), lit(1, width: 2),
      lit(0, width: 6), cpu_packet_type
    )
    cpu_packet <= mux(cpu_packet_is_req, _cpu_packet_1, _cpu_packet_2)
    wr_ack_packet <= cat(
      lit(1, width: 1), lit(4, width: 4), lit(0, width: 3), lit(1, width: 1), pcx_packet[113..112],
      lit(0, width: 2), pcx_packet[108..107], lit(0, width: 1), lit(0, width: 1), lit(0, width: 2),
      pcx_packet[109], lit(0, width: 4), pcx_packet[116..114], lit(0, width: 118)
    )
    wr_ack_packet_cpu <= (lit(1, width: 8) << pcx_packet[116..114])
    wr_ack_io_buf_din <= cat(wr_ack_packet_cpu, wr_ack_packet)
    tap_packet <= tap_iob_packet
    c2i_packet <= mux(tap_sel, tap_packet, cpu_packet)
    c2i_packet_addr <= c2i_packet[54..15]
    nack_packet_type <= mux((cpu_packet[3..0] == lit(6, width: 4)), lit(7, width: 4), lit(0, width: 4))
    c2i_rd_nack_packet <= cat(
      lit(0, width: 9), lit(0, width: 40), lit(0, width: 3), c2i_packet[11..10], c2i_packet[9..4],
      nack_packet_type
    )
  end
end

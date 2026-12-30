# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_sdp.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_sdp.v:40 (fixed configuration)
class I2cSdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_sdp"
  end

  output :io_mondo_data_wr_addr_s, width: 5
  output :io_mondo_data0_din_s, width: 64
  output :io_mondo_data1_din_s, width: 64
  output :io_mondo_source_din_s, width: 5
  output :io_intman_addr, width: 2
  output :ack_packet_d1, width: 192
  output :io_buf_din_raw, width: 160
  output :iob_tap_packet, width: 128
  input :clk
  input :jbi_mondo_data0, width: 64
  input :jbi_mondo_data1, width: 64
  input :jbi_mondo_target, width: 5
  input :jbi_mondo_source, width: 5
  input :jbi_int_packet, width: 64
  input :clk_int_packet, width: 64
  input :dram0_int_packet, width: 64
  input :dram1_int_packet, width: 64
  input :iob_man_int_packet, width: 64
  input :spi_int_packet, width: 64
  input :jbi_ack_packet, width: 192
  input :clk_ack_packet, width: 128
  input :dram0_ack_packet, width: 128
  input :dram1_ack_packet, width: 128
  input :iob_man_ack_packet, width: 128
  input :iob_int_ack_packet, width: 128
  input :spi_ack_packet, width: 128
  input :bounce_ack_packet, width: 128
  input :rd_nack_packet, width: 64
  input :int_vec_dout_raw, width: 15
  input :int_cpu_dout_raw, width: 15
  input :int_sel, width: 9
  input :ack_sel, width: 9
  input :mondo_srvcd_d1
  input :int_srvcd_d1
  input :ack_srvcd_d1
  input :wr_ack_io_buf_din, width: 153
  input :creg_jintv_vec, width: 6
  input :first_availcore, width: 8

  wire :int_vec_dout, width: 6
  wire :int_cpu_dout, width: 5
  wire :io_buf_din, width: 153
  wire :mondo_packet_thr_d1, width: 5
  wire :mondo_packet_cpu_d1, width: 8
  wire :mondo_io_buf_din, width: 153
  wire :int_packet, width: 64
  wire :int_packet_d1, width: 64
  wire :int_packet_thr_d1, width: 5
  wire :int_packet_cpu_d1, width: 8
  wire :int_packet_type_d1, width: 2
  wire :int_packet_vec_d1, width: 6
  wire :int_io_buf_din, width: 153
  wire :ack_packet, width: 192
  wire :ack_packet_is_req_d1
  wire :ack_packet_req_cpu_d1, width: 8
  wire :ack_packet_req_cpu_encoded_d1, width: 3
  wire :ack_packet_asi_ctrl_d1, width: 32
  wire :ack_packet_asi_addr_d1, width: 32
  wire :ack_packet_req_addr_d1, width: 64
  wire :ack_packet_is_rd_req_d1
  wire :ack_packet_is_asi_req_d1
  wire :ack_packet_is_nack_d1
  wire :ack_packet_is_ifill_d1
  wire :ack_packet_bit130_d1
  wire :ack_packet_type_d1, width: 4
  wire :ack_packet_cpu_d1, width: 8
  wire :ack_io_buf_din, width: 153
  wire :iobdg_asi_dec_ucb_packet, width: 128
  wire :ack_packet_req_cpu_encoded_d1_0_0
  wire :ack_packet_req_cpu_encoded_d1_1_1
  wire :ack_packet_req_cpu_encoded_d1_2_2

  instance :io_mondo_data_wr_addr_s_ff, DffNs45, SIZE: 5
  port :jbi_mondo_target => [:io_mondo_data_wr_addr_s_ff, :din]
  port :clk => [:io_mondo_data_wr_addr_s_ff, :clk]
  port [:io_mondo_data_wr_addr_s_ff, :q] => :io_mondo_data_wr_addr_s

  instance :io_mondo_data0_din_s_ff, DffNs13, SIZE: 64
  port :jbi_mondo_data0 => [:io_mondo_data0_din_s_ff, :din]
  port :clk => [:io_mondo_data0_din_s_ff, :clk]
  port [:io_mondo_data0_din_s_ff, :q] => :io_mondo_data0_din_s

  instance :io_mondo_data1_din_s_ff, DffNs13, SIZE: 64
  port :jbi_mondo_data1 => [:io_mondo_data1_din_s_ff, :din]
  port :clk => [:io_mondo_data1_din_s_ff, :clk]
  port [:io_mondo_data1_din_s_ff, :q] => :io_mondo_data1_din_s

  instance :io_mondo_source_din_s_ff, DffNs45, SIZE: 5
  port :jbi_mondo_source => [:io_mondo_source_din_s_ff, :din]
  port :clk => [:io_mondo_source_din_s_ff, :clk]
  port [:io_mondo_source_din_s_ff, :q] => :io_mondo_source_din_s

  instance :int_packet_d1_ff, DffNs13, SIZE: 64
  port :int_packet => [:int_packet_d1_ff, :din]
  port :clk => [:int_packet_d1_ff, :clk]
  port [:int_packet_d1_ff, :q] => :int_packet_d1

  instance :ack_packet_d1_ff, DffNs225, SIZE: 192
  port :ack_packet => [:ack_packet_d1_ff, :din]
  port :clk => [:ack_packet_d1_ff, :clk]
  port [:ack_packet_d1_ff, :q] => :ack_packet_d1

  instance :iobdg_asi_dec, IobdgAsiDec
  port [:iobdg_asi_dec, :asi_ctrl] => :ack_packet_asi_ctrl_d1
  port [:iobdg_asi_dec, :asi_addr] => :ack_packet_asi_addr_d1
  port :iobdg_asi_dec_ucb_packet => [:iobdg_asi_dec, :ucb_packet]

  behavior do
    int_vec_dout <= int_vec_dout_raw[5..0]
    int_cpu_dout <= int_cpu_dout_raw[4..0]
    io_buf_din_raw <= cat(lit(0, width: 1).replicate(7), io_buf_din)
    mondo_packet_thr_d1 <= io_mondo_data_wr_addr_s
    mondo_packet_cpu_d1 <= (lit(1, width: 8) << mondo_packet_thr_d1[4..2])
    mondo_io_buf_din <= cat(
      mondo_packet_cpu_d1, lit(1, width: 1), lit(7, width: 4), lit(0, width: 3), lit(0, width: 1),
      lit(0, width: 8), lit(0, width: 64), lit(0, width: 46), lit(0, width: 2), lit(0, width: 3),
      mondo_packet_thr_d1, lit(0, width: 2), creg_jintv_vec
    )
    int_packet <= case_expr(int_sel, {
      1 => jbi_int_packet,
      2 => clk_int_packet,
      4 => dram0_int_packet,
      8 => dram1_int_packet,
      16 => iob_man_int_packet,
      32 => lit(0, width: 64),
      64 => spi_int_packet
    }, default: lit(0, width: 64), width: 64)
    io_intman_addr <= int_packet[11..10]
    int_packet_thr_d1 <= mux((int_packet_d1[3..0] == lit(8, width: 4)), int_cpu_dout, int_packet_d1[8..4])
    int_packet_cpu_d1 <= (lit(1, width: 8) << int_packet_thr_d1[4..2])
    int_packet_type_d1 <= case_expr(int_packet_d1[3..0], {
      8 => lit(0, width: 2),
      12 => lit(0, width: 2),
      13 => lit(1, width: 2),
      14 => lit(2, width: 2),
      15 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    int_packet_vec_d1 <= mux((int_packet_d1[3..0] == lit(8, width: 4)), int_vec_dout, int_packet_d1[56..51])
    int_io_buf_din <= cat(
      int_packet_cpu_d1, lit(1, width: 1), lit(7, width: 4), lit(0, width: 3), lit(0, width: 1),
      lit(0, width: 8), lit(0, width: 64), lit(0, width: 46), int_packet_type_d1, lit(0, width: 3),
      int_packet_thr_d1, lit(0, width: 2), int_packet_vec_d1
    )
    ack_packet <= case_expr(ack_sel, {
      1 => jbi_ack_packet,
      2 => cat(clk_ack_packet[127..64], clk_ack_packet),
      4 => cat(dram0_ack_packet[127..64], dram0_ack_packet),
      8 => cat(dram1_ack_packet[127..64], dram1_ack_packet),
      16 => cat(iob_man_ack_packet[127..64], iob_man_ack_packet),
      32 => cat(iob_int_ack_packet[127..64], iob_int_ack_packet),
      64 => cat(spi_ack_packet[127..64], spi_ack_packet),
      128 => cat(bounce_ack_packet[127..64], bounce_ack_packet),
      0x100 => cat(lit(0, width: 128), rd_nack_packet)
    }, default: lit(0, width: 192), width: 192)
    ack_packet_is_req_d1 <= ((ack_packet_d1[3..0] == lit(4, width: 4)) | (ack_packet_d1[3..0] == lit(5, width: 4)))
    ack_packet_req_cpu_d1 <= mux(ack_packet_is_asi_req_d1, (lit(1, width: 8) << ack_packet_d1[42..40]), first_availcore)
    ack_packet_is_rd_req_d1 <= (ack_packet_d1[3..0] == lit(4, width: 4))
    ack_packet_is_asi_req_d1 <= (ack_packet_is_req_d1 & (ack_packet_d1[54..47] == lit(158, width: 8)))
    ack_packet_req_addr_d1 <= mux(ack_packet_is_asi_req_d1, cat(ack_packet_asi_ctrl_d1, ack_packet_asi_addr_d1), cat(lit(0, width: 24), ack_packet_d1[54..15]))
    ack_packet_is_nack_d1 <= ((ack_packet_d1[3..0] == lit(0, width: 4)) | (ack_packet_d1[3..0] == lit(7, width: 4)))
    ack_packet_is_ifill_d1 <= ((ack_packet_d1[3..0] == lit(3, width: 4)) | (ack_packet_d1[3..0] == lit(7, width: 4)))
    ack_packet_bit130_d1 <= ack_packet_is_ifill_d1
    ack_packet_type_d1 <= mux(ack_packet_is_ifill_d1, lit(1, width: 4), lit(0, width: 4))
    ack_packet_cpu_d1 <= (lit(1, width: 8) << ack_packet_d1[8..6])
    _ack_io_buf_din_1 = cat(
      ack_packet_req_cpu_d1, lit(1, width: 1), lit(10, width: 4), lit(0, width: 3),
      ack_packet_is_rd_req_d1, lit(0, width: 2), ack_packet_req_cpu_encoded_d1,
      ack_packet_is_asi_req_d1, lit(0, width: 2), ack_packet_req_addr_d1, ack_packet_d1[127..64]
    )
    _ack_io_buf_din_2 = cat(
      ack_packet_cpu_d1, lit(1, width: 1), ack_packet_type_d1, lit(0, width: 1),
      ack_packet_is_nack_d1, lit(0, width: 1), lit(1, width: 1), ack_packet_d1[5..4],
      lit(0, width: 3), ack_packet_bit130_d1, lit(0, width: 1), lit(0, width: 1),
      ack_packet_d1[191..128], ack_packet_d1[127..64]
    )
    ack_io_buf_din <= mux(ack_packet_is_req_d1, _ack_io_buf_din_1, _ack_io_buf_din_2)
    io_buf_din <= mux(mondo_srvcd_d1, mondo_io_buf_din, mux(int_srvcd_d1, int_io_buf_din, mux(ack_srvcd_d1, ack_io_buf_din, wr_ack_io_buf_din)))
    iob_tap_packet <= ack_packet_d1.resize(128)
    iobdg_asi_dec_ucb_packet <= ack_packet_d1[127..0]
    ack_packet_req_cpu_encoded_d1_0_0 <= (((ack_packet_req_cpu_d1[1] | ack_packet_req_cpu_d1[3]) | ack_packet_req_cpu_d1[5]) | ack_packet_req_cpu_d1[7])
    ack_packet_req_cpu_encoded_d1_1_1 <= (((ack_packet_req_cpu_d1[2] | ack_packet_req_cpu_d1[3]) | ack_packet_req_cpu_d1[6]) | ack_packet_req_cpu_d1[7])
    ack_packet_req_cpu_encoded_d1_2_2 <= (((ack_packet_req_cpu_d1[4] | ack_packet_req_cpu_d1[5]) | ack_packet_req_cpu_d1[6]) | ack_packet_req_cpu_d1[7])
    ack_packet_req_cpu_encoded_d1 <= cat(
      ack_packet_req_cpu_encoded_d1_2_2, ack_packet_req_cpu_encoded_d1_1_1,
      ack_packet_req_cpu_encoded_d1_0_0
    )
  end
end

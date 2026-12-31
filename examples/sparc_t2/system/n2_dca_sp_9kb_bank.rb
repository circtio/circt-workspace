# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dca_sp_9kb_cust.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# libs/tisram/core/n2_dca_sp_9kb_cust_l/n2_dca_sp_9kb_cust/rtl/n2_dca_sp_9kb_cust.v:6596 (fixed configuration)
class N2DcaSp9kbBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "n2_dca_sp_9kb_bank"
  end

  input :l1clk
  input :l1clk_wr
  input :rd_en_b
  input :rd_en_a
  input :wr_en_a
  input :wr_en_b
  input :wr_inh_b
  input :addr_b, width: 8
  input :byte_wr_en_b, width: 16
  input :wr_waysel_b, width: 2
  input :red_data_l, width: 6
  input :red_data_r, width: 6
  input :red_enable_l, width: 2
  input :red_enable_r, width: 2
  input :vnw_ary
  input :wrd_byte15_a, width: 9
  input :wrd_byte14_a, width: 9
  input :wrd_byte13_a, width: 9
  input :wrd_byte12_a, width: 9
  input :wrd_byte11_a, width: 9
  input :wrd_byte10_a, width: 9
  input :wrd_byte9_a, width: 9
  input :wrd_byte8_a, width: 9
  input :wrd_byte7_a, width: 9
  input :wrd_byte6_a, width: 9
  input :wrd_byte5_a, width: 9
  input :wrd_byte4_a, width: 9
  input :wrd_byte3_a, width: 9
  input :wrd_byte2_a, width: 9
  input :wrd_byte1_a, width: 9
  input :wrd_byte0_a, width: 9
  output :w1_byte7_h, width: 9
  output :w1_byte6_h, width: 9
  output :w1_byte5_h, width: 9
  output :w1_byte4_h, width: 9
  output :w1_byte3_h, width: 9
  output :w1_byte2_h, width: 9
  output :w1_byte1_h, width: 9
  output :w1_byte0_h, width: 9
  output :w1_byte7_l, width: 9
  output :w1_byte6_l, width: 9
  output :w1_byte5_l, width: 9
  output :w1_byte4_l, width: 9
  output :w1_byte3_l, width: 9
  output :w1_byte2_l, width: 9
  output :w1_byte1_l, width: 9
  output :w1_byte0_l, width: 9
  output :w0_byte7_h, width: 9
  output :w0_byte6_h, width: 9
  output :w0_byte5_h, width: 9
  output :w0_byte4_h, width: 9
  output :w0_byte3_h, width: 9
  output :w0_byte2_h, width: 9
  output :w0_byte1_h, width: 9
  output :w0_byte0_h, width: 9
  output :w0_byte7_l, width: 9
  output :w0_byte6_l, width: 9
  output :w0_byte5_l, width: 9
  output :w0_byte4_l, width: 9
  output :w0_byte3_l, width: 9
  output :w0_byte2_l, width: 9
  output :w0_byte1_l, width: 9
  output :w0_byte0_l, width: 9

  wire :w0_sao_h, width: 72
  wire :w0_sao_l, width: 72
  wire :w1_sao_h, width: 72
  wire :w1_sao_l, width: 72
  wire :red_unused, width: 16
  wire :wrd, width: 144
  wire :din, width: 288
  wire :byte_mask, width: 288
  wire :byte_mask_inv, width: 288
  wire :temp, width: 288
  wire :new_data, width: 288
  wire :w0_wcs
  wire :w1_wcs
  wire :wr_data, width: 288
  wire :rcs_l
  wire :w0_dout, width: 72
  wire :w1_dout, width: 72
  wire :l1clk_b
  wire :local_dout, width: 288
  wire :i, width: 32
  wire :w0_sao_h_r, width: 72
  wire :w0_sao_l_r, width: 72
  wire :w1_sao_h_r, width: 72
  wire :w1_sao_l_r, width: 72
  wire :vss
  wire :vdd
  wire :l1clk_wr_n
  wire :mem_write_en
  wire :mem_write_addr, width: 7
  wire :mem_write_data, width: 288
  wire :mem_write_en_2
  wire :mem_write_addr_2, width: 7
  wire :l1clk_n
  wire :wr_data_143_0, width: 144
  wire :wr_data_287_144, width: 144

  memory :mem, depth: 128, width: 288, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :l1clk_wr_n, enable: :mem_write_en,
             addr: :mem_write_addr, data: :mem_write_data
  sync_write :mem, clock: :l1clk_wr_n, enable: :mem_write_en_2,
             addr: :mem_write_addr_2, data: :wr_data

  sequential clock: :l1clk_n do
    w0_sao_h_r <= (w0_dout & (rd_en_a & (~wr_en_a)).replicate(72))
    w0_sao_l_r <= ((~w0_dout) & (rd_en_a & (~wr_en_a)).replicate(72))
    w1_sao_h_r <= (w1_dout & (rd_en_a & (~wr_en_a)).replicate(72))
    w1_sao_l_r <= ((~w1_dout) & (rd_en_a & (~wr_en_a)).replicate(72))
  end

  behavior do
    red_unused <= cat(red_data_l, red_enable_l, red_data_r, red_enable_r)
    wrd <= cat(
      wrd_byte15_a, wrd_byte14_a, wrd_byte13_a, wrd_byte12_a, wrd_byte11_a, wrd_byte10_a, wrd_byte9_a,
      wrd_byte8_a, wrd_byte7_a, wrd_byte6_a, wrd_byte5_a, wrd_byte4_a, wrd_byte3_a, wrd_byte2_a,
      wrd_byte1_a, wrd_byte0_a
    )
    din <= cat(wrd, wrd)
    byte_mask <= cat(
      byte_wr_en_b[15].replicate(9), byte_wr_en_b[14].replicate(9), byte_wr_en_b[13].replicate(9),
      byte_wr_en_b[12].replicate(9), byte_wr_en_b[11].replicate(9), byte_wr_en_b[10].replicate(9),
      byte_wr_en_b[9].replicate(9), byte_wr_en_b[8].replicate(9), byte_wr_en_b[7].replicate(9),
      byte_wr_en_b[6].replicate(9), byte_wr_en_b[5].replicate(9), byte_wr_en_b[4].replicate(9),
      byte_wr_en_b[3].replicate(9), byte_wr_en_b[2].replicate(9), byte_wr_en_b[1].replicate(9),
      byte_wr_en_b[0].replicate(9), byte_wr_en_b[15].replicate(9), byte_wr_en_b[14].replicate(9),
      byte_wr_en_b[13].replicate(9), byte_wr_en_b[12].replicate(9), byte_wr_en_b[11].replicate(9),
      byte_wr_en_b[10].replicate(9), byte_wr_en_b[9].replicate(9), byte_wr_en_b[8].replicate(9),
      byte_wr_en_b[7].replicate(9), byte_wr_en_b[6].replicate(9), byte_wr_en_b[5].replicate(9),
      byte_wr_en_b[4].replicate(9), byte_wr_en_b[3].replicate(9), byte_wr_en_b[2].replicate(9),
      byte_wr_en_b[1].replicate(9), byte_wr_en_b[0].replicate(9)
    )
    byte_mask_inv <= (~byte_mask)
    temp <= mem_read_expr(:mem, addr_b[7..1], width: 288)
    new_data <= ((temp & byte_mask_inv) | (din & byte_mask))
    w0_wcs <= (((wr_waysel_b[0] & wr_en_b) & (~wr_inh_b)) & (~rd_en_b))
    w1_wcs <= (((wr_waysel_b[1] & wr_en_b) & (~wr_inh_b)) & (~rd_en_b))
    rcs_l <= (rd_en_b & (~wr_en_b))
    w0_dout <= mux(addr_b[0], local_dout[71..0], local_dout[143..72])
    w1_dout <= mux(addr_b[0], local_dout[215..144], local_dout[287..216])
    l1clk_b <= (~l1clk)
    w0_sao_h <= (w0_sao_h_r & l1clk_b.replicate(72))
    w0_sao_l <= (w0_sao_l_r & l1clk_b.replicate(72))
    w1_sao_h <= (w1_sao_h_r & l1clk_b.replicate(72))
    w1_sao_l <= (w1_sao_l_r & l1clk_b.replicate(72))
    w0_byte7_h <= w0_sao_h[71..63]
    w0_byte6_h <= w0_sao_h[62..54]
    w0_byte5_h <= w0_sao_h[53..45]
    w0_byte4_h <= w0_sao_h[44..36]
    w0_byte3_h <= w0_sao_h[35..27]
    w0_byte2_h <= w0_sao_h[26..18]
    w0_byte1_h <= w0_sao_h[17..9]
    w0_byte0_h <= w0_sao_h[8..0]
    w0_byte7_l <= w0_sao_l[71..63]
    w0_byte6_l <= w0_sao_l[62..54]
    w0_byte5_l <= w0_sao_l[53..45]
    w0_byte4_l <= w0_sao_l[44..36]
    w0_byte3_l <= w0_sao_l[35..27]
    w0_byte2_l <= w0_sao_l[26..18]
    w0_byte1_l <= w0_sao_l[17..9]
    w0_byte0_l <= w0_sao_l[8..0]
    w1_byte7_h <= w1_sao_h[71..63]
    w1_byte6_h <= w1_sao_h[62..54]
    w1_byte5_h <= w1_sao_h[53..45]
    w1_byte4_h <= w1_sao_h[44..36]
    w1_byte3_h <= w1_sao_h[35..27]
    w1_byte2_h <= w1_sao_h[26..18]
    w1_byte1_h <= w1_sao_h[17..9]
    w1_byte0_h <= w1_sao_h[8..0]
    w1_byte7_l <= w1_sao_l[71..63]
    w1_byte6_l <= w1_sao_l[62..54]
    w1_byte5_l <= w1_sao_l[53..45]
    w1_byte4_l <= w1_sao_l[44..36]
    w1_byte3_l <= w1_sao_l[35..27]
    w1_byte2_l <= w1_sao_l[26..18]
    w1_byte1_l <= w1_sao_l[17..9]
    w1_byte0_l <= w1_sao_l[8..0]
    l1clk_wr_n <= (~l1clk_wr)
    mem_write_en <= ((w0_wcs | w1_wcs) & rcs_l)
    mem_write_addr <= addr_b[7..1]
    mem_write_data <= lit(0, width: 288)
    mem_write_en_2 <= ((w0_wcs | w1_wcs) & (~rcs_l))
    mem_write_addr_2 <= addr_b[7..1]
    _local_dout_1 = mux(((w0_wcs | w1_wcs) | wr_inh_b), lit(0, width: 288), mem_read_expr(:mem, addr_b[7..1], width: 288))
    local_dout <= mux((~l1clk), lit(0, width: 288), mux(rcs_l, _local_dout_1, local_dout))
    l1clk_n <= (~l1clk)
    wr_data_143_0 <= mux(w0_wcs, new_data[143..0], temp[143..0])
    wr_data_287_144 <= mux(w1_wcs, new_data[287..144], temp[287..144])
    wr_data <= cat(wr_data_287_144, wr_data_143_0)
  end
end

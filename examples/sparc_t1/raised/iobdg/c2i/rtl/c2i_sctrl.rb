# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i_sctrl.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i_sctrl.v:43 (fixed configuration)
class C2iSctrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i_sctrl"
  end

  output :iob_tap_busy
  output :cpu_buf_rd
  output :tap_sel
  output :cpu_packet_is_req
  output :cpu_packet_type, width: 4
  output :cpu_buf_head_s, width: 5
  output :srvc_wr_ack
  output :cpu_buf_head_ptr, width: 4
  output :cpu_buf_rd_l
  output :c2i_packet_vld
  output :c2i_packet_is_rd_req
  output :c2i_packet_is_wr_req
  output :jbi_ucb_sel
  output :clk_ucb_sel
  output :dram0_ucb_sel
  output :dram1_ucb_sel
  output :iob_man_ucb_sel
  output :iob_int_ucb_sel
  output :spi_ucb_sel
  output :bounce_ucb_sel
  output :rd_nack_ucb_sel
  output :ucb_buf_acpt
  input :rst_l
  input :clk
  input :tap_iob_packet_vld
  input :pcx_packet, width: 124
  input :tap_packet, width: 128
  input :c2i_packet_addr, width: 40
  input :cpu_buf_tail_f, width: 5
  input :io_buf_avail
  input :jbi_ucb_buf_acpt
  input :clk_ucb_buf_acpt
  input :dram0_ucb_buf_acpt
  input :dram1_ucb_buf_acpt
  input :iob_man_ucb_buf_acpt
  input :iob_int_ucb_buf_acpt
  input :spi_ucb_buf_acpt
  input :bounce_ucb_buf_acpt
  input :rd_nack_ucb_buf_acpt

  wire :cpu_buf_head, width: 5
  wire :cpu_buf_head_d1, width: 5
  wire :cpu_buf_head_plus1, width: 5
  wire :cpu_buf_head_inc
  wire :cpu_buf_tail, width: 5
  wire :cpu_buf_empty
  wire :cpu_buf_empty_d1
  wire :cpu_vld
  wire :cpu_vld_next
  wire :tap_vld
  wire :cpu_sel
  wire :cpu_packet_is_rd_req
  wire :cpu_packet_is_wr_req
  wire :cpu_packet_is_if_req
  wire :cpu_packet_is_ack
  wire :cpu_packet_needs_wr_ack
  wire :cpu_packet_is_8B
  wire :tap_packet_is_rd_req
  wire :tap_packet_is_wr_req
  wire :tap_packet_is_ack
  wire :tap_packet_is_8B
  wire :c2i_packet_is_ack
  wire :c2i_packet_is_if_req
  wire :c2i_packet_is_8B
  wire :c2i_packet_addr_msb, width: 8
  wire :mem_ucb_sel
  wire :l2_ucb_sel
  wire :tap_ucb_sel
  wire :asi_ucb_sel
  wire :no_match_ucb
  wire :blackhole_acpt
  wire :cpu_buf_empty_d1_ff_din

  instance :cpu_buf_head_d1_ff, DffrlNs188, SIZE: 5
  port :cpu_buf_head => [:cpu_buf_head_d1_ff, :din]
  port :clk => [:cpu_buf_head_d1_ff, :clk]
  port :rst_l => [:cpu_buf_head_d1_ff, :rst_l]
  port [:cpu_buf_head_d1_ff, :q] => :cpu_buf_head_d1

  instance :cpu_buf_tail_ff, DffrlNs188, SIZE: 5
  port :cpu_buf_tail_f => [:cpu_buf_tail_ff, :din]
  port :clk => [:cpu_buf_tail_ff, :clk]
  port :rst_l => [:cpu_buf_tail_ff, :rst_l]
  port [:cpu_buf_tail_ff, :q] => :cpu_buf_tail

  instance :cpu_buf_empty_d1_ff, DffNs, SIZE: 1
  port :cpu_buf_empty_d1_ff_din => [:cpu_buf_empty_d1_ff, :din]
  port :clk => [:cpu_buf_empty_d1_ff, :clk]
  port [:cpu_buf_empty_d1_ff, :q] => :cpu_buf_empty_d1

  instance :cpu_vld_ff, DffrlNs20, SIZE: 1
  port :cpu_vld_next => [:cpu_vld_ff, :din]
  port :clk => [:cpu_vld_ff, :clk]
  port :rst_l => [:cpu_vld_ff, :rst_l]
  port [:cpu_vld_ff, :q] => :cpu_vld

  behavior do
    cpu_buf_head_plus1 <= (cpu_buf_head_d1 + lit(1, width: 5)).resize(5)
    cpu_buf_head <= mux(cpu_buf_head_inc, cpu_buf_head_plus1, cpu_buf_head_d1)
    cpu_buf_head_ptr <= cpu_buf_head[3..0]
    cpu_buf_head_s <= cpu_buf_head_d1
    cpu_buf_empty <= (cpu_buf_head == cpu_buf_tail)
    cpu_buf_rd_l <= cpu_buf_empty
    cpu_buf_rd <= ((~cpu_buf_empty_d1) & (((cpu_vld & cpu_sel) & ucb_buf_acpt) | (~cpu_vld)))
    cpu_buf_head_inc <= cpu_buf_rd
    cpu_vld_next <= (cpu_buf_rd | (cpu_vld & (~(cpu_sel & ucb_buf_acpt))))
    tap_vld <= tap_iob_packet_vld
    tap_sel <= tap_vld
    cpu_sel <= (~tap_vld)
    iob_tap_busy <= (tap_vld & (~ucb_buf_acpt))
    c2i_packet_vld <= (tap_vld | (cpu_vld & (~(cpu_packet_needs_wr_ack & (~io_buf_avail)))))
    cpu_packet_is_rd_req <= (pcx_packet[122..118] == lit(0, width: 5))
    cpu_packet_is_wr_req <= case_expr(pcx_packet[122..118], {
      0 => lit(0, width: 1),
      16 => lit(0, width: 1)
    }, default: (pcx_packet[122..118] == lit(1, width: 5)), width: 1)
    cpu_packet_is_if_req <= mux((pcx_packet[122..118] == lit(0, width: 5)), lit(0, width: 1), (pcx_packet[122..118] == lit(16, width: 5)))
    cpu_packet_is_ack <= case_expr(pcx_packet[122..118], {
      0 => lit(0, width: 1),
      16 => lit(0, width: 1),
      1 => lit(0, width: 1)
    }, default: (pcx_packet[122..118] == lit(14, width: 5)), width: 1)
    _cpu_packet_type_1 = mux((~pcx_packet[117]), lit(2, width: 4), mux(pcx_packet[105], lit(0, width: 4), lit(1, width: 4)))
    cpu_packet_type <= case_expr(pcx_packet[122..118], {
      0 => lit(4, width: 4),
      16 => lit(6, width: 4),
      1 => lit(5, width: 4),
      14 => _cpu_packet_type_1
    }, default: lit(0, width: 4), width: 4)
    cpu_packet_is_req <= ((cpu_packet_is_rd_req | cpu_packet_is_wr_req) | cpu_packet_is_if_req)
    cpu_packet_needs_wr_ack <= (pcx_packet[122..118] == lit(1, width: 5))
    cpu_packet_is_8B <= (pcx_packet[106..104] == lit(3, width: 3))
    tap_packet_is_rd_req <= (tap_packet[3..0] == lit(4, width: 4))
    tap_packet_is_wr_req <= mux((tap_packet[3..0] == lit(4, width: 4)), lit(0, width: 1), (tap_packet[3..0] == lit(5, width: 4)))
    tap_packet_is_ack <= case_expr(tap_packet[3..0], {
      4 => lit(0, width: 1),
      5 => lit(0, width: 1)
    }, default: ((tap_packet[3..0] == lit(0, width: 4)) | (tap_packet[3..0] == lit(1, width: 4))), width: 1)
    tap_packet_is_8B <= (tap_packet[14..12] == lit(3, width: 3))
    c2i_packet_is_rd_req <= mux(tap_sel, tap_packet_is_rd_req, cpu_packet_is_rd_req)
    c2i_packet_is_wr_req <= mux(tap_sel, tap_packet_is_wr_req, cpu_packet_is_wr_req)
    c2i_packet_is_if_req <= mux(tap_sel, lit(0, width: 1), cpu_packet_is_if_req)
    c2i_packet_is_ack <= mux(tap_sel, tap_packet_is_ack, cpu_packet_is_ack)
    c2i_packet_is_8B <= mux(tap_sel, tap_packet_is_8B, cpu_packet_is_8B)
    c2i_packet_addr_msb <= c2i_packet_addr[39..32]
    mem_ucb_sel <= ((c2i_packet_addr_msb.ule(lit(127, width: 8)) & c2i_packet_addr_msb.uge(lit(0, width: 8))) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req))
    _l2_ucb_sel_2 = ((c2i_packet_addr_msb.ule(lit(191, width: 8)) & c2i_packet_addr_msb.uge(lit(160, width: 8))) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req))
    l2_ucb_sel <= (_l2_ucb_sel_2 & c2i_packet_is_8B)
    _jbi_ucb_sel_3 = ((c2i_packet_addr_msb == lit(128, width: 8)) | (c2i_packet_addr_msb.ule(lit(254, width: 8)) & c2i_packet_addr_msb.uge(lit(192, width: 8))))
    jbi_ucb_sel <= (_jbi_ucb_sel_3 & (c2i_packet_is_rd_req | c2i_packet_is_wr_req))
    clk_ucb_sel <= (((c2i_packet_addr_msb == lit(150, width: 8)) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req)) & c2i_packet_is_8B)
    _dram0_ucb_sel_4 = (((c2i_packet_addr_msb == lit(151, width: 8)) & (c2i_packet_addr[12] == lit(0, width: 1))) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req))
    dram0_ucb_sel <= (_dram0_ucb_sel_4 & c2i_packet_is_8B)
    _dram1_ucb_sel_5 = (((c2i_packet_addr_msb == lit(151, width: 8)) & (c2i_packet_addr[12] == lit(1, width: 1))) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req))
    dram1_ucb_sel <= (_dram1_ucb_sel_5 & c2i_packet_is_8B)
    iob_man_ucb_sel <= (((c2i_packet_addr_msb == lit(152, width: 8)) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req)) & c2i_packet_is_8B)
    tap_ucb_sel <= (((c2i_packet_addr_msb == lit(153, width: 8)) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req)) & c2i_packet_is_8B)
    iob_int_ucb_sel <= (((c2i_packet_addr_msb == lit(159, width: 8)) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req)) & c2i_packet_is_8B)
    asi_ucb_sel <= (((c2i_packet_addr_msb == lit(158, width: 8)) & (c2i_packet_is_rd_req | c2i_packet_is_wr_req)) & c2i_packet_is_8B)
    spi_ucb_sel <= ((c2i_packet_addr_msb == lit(255, width: 8)) & ((c2i_packet_is_rd_req | c2i_packet_is_wr_req) | c2i_packet_is_if_req))
    bounce_ucb_sel <= ((((mem_ucb_sel | l2_ucb_sel) | tap_ucb_sel) | asi_ucb_sel) | c2i_packet_is_ack)
    _no_match_ucb_6 = ((((((mem_ucb_sel | l2_ucb_sel) | jbi_ucb_sel) | clk_ucb_sel) | dram0_ucb_sel) | dram1_ucb_sel) | iob_man_ucb_sel)
    no_match_ucb <= (~((((_no_match_ucb_6 | tap_ucb_sel) | iob_int_ucb_sel) | asi_ucb_sel) | spi_ucb_sel))
    rd_nack_ucb_sel <= (no_match_ucb & (c2i_packet_is_rd_req | c2i_packet_is_if_req))
    _blackhole_acpt_7 = ((((~c2i_packet_is_rd_req) & (~c2i_packet_is_wr_req)) & (~c2i_packet_is_if_req)) & (~c2i_packet_is_ack))
    blackhole_acpt <= (c2i_packet_vld & (_blackhole_acpt_7 | (no_match_ucb & c2i_packet_is_wr_req)))
    _ucb_buf_acpt_8 = ((((jbi_ucb_buf_acpt | clk_ucb_buf_acpt) | dram0_ucb_buf_acpt) | dram1_ucb_buf_acpt) | iob_man_ucb_buf_acpt)
    _ucb_buf_acpt_9 = ((((_ucb_buf_acpt_8 | iob_int_ucb_buf_acpt) | spi_ucb_buf_acpt) | bounce_ucb_buf_acpt) | rd_nack_ucb_buf_acpt)
    ucb_buf_acpt <= (_ucb_buf_acpt_9 | blackhole_acpt)
    srvc_wr_ack <= ((cpu_sel & ucb_buf_acpt) & cpu_packet_needs_wr_ack)
    cpu_buf_empty_d1_ff_din <= (cpu_buf_empty | (~rst_l))
  end
end

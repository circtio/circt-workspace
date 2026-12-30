# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf32x108.v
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

# design/sys/iop/srams/rtl/bw_r_rf32x108.v:27 (fixed configuration)
class BwRRf32x108 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf32x108"
  end

  output :dout, width: 108
  output :so
  input :din, width: 108
  input :rd_adr1, width: 5
  input :rd_adr2, width: 5
  input :sel_rdaddr1
  input :wr_adr, width: 5
  input :read_en
  input :wr_en
  input :word_wen, width: 4
  input :rst_tri_en
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold

  wire :wrdata_d1, width: 108
  wire :word_wen_d1, width: 4
  wire :rdptr_d1, width: 5
  wire :wrptr_d1, width: 5
  wire :ren_d1
  wire :wr_en_d1
  wire :rst_tri_en_d1
  wire :scan_out, width: 123
  wire :i, width: 32
  wire :temp, width: 108
  wire :data_in, width: 108
  wire :tmp_dout, width: 108
  wire :write_row, width: 5
  wire :lanes, width: 4
  wire :mask, width: 108
  wire :write_data, width: 108
  wire :conflict
  wire :inq_ary_write_en
  wire :inq_ary_write_data, width: 108

  memory :inq_ary, depth: 32, width: 108
  sync_write :inq_ary, clock: :rclk, enable: :inq_ary_write_en,
             addr: :write_row, data: :inq_ary_write_data

  sequential clock: :rclk do
    wrdata_d1 <= mux(sehold, wrdata_d1, din)
    word_wen_d1 <= mux(sehold, word_wen_d1, word_wen)
    wrptr_d1 <= mux(sehold, wrptr_d1, wr_adr)
    ren_d1 <= mux(sehold, ren_d1, read_en)
    wr_en_d1 <= mux(sehold, wr_en_d1, wr_en)
    rdptr_d1 <= mux(sehold, rdptr_d1, mux(sel_rdaddr1, rd_adr1, rd_adr2))
    rst_tri_en_d1 <= rst_tri_en
  end

  behavior do
    write_row <= mux(sehold, wrptr_d1, wr_adr)
    lanes <= mux(sehold, word_wen_d1, word_wen)
    mask <= lanes.replicate(27)
    write_data <= mux(sehold, wrdata_d1, din)
    inq_ary_write_en <= ((reset_l & (~rst_tri_en)) & mux(sehold, wr_en_d1, wr_en))
    inq_ary_write_data <= ((write_data & mask) | (mem_read_expr(:inq_ary, write_row, width: 108) & (~mask)))
    conflict <= ((wr_en_d1 & (~rst_tri_en_d1)) & (rdptr_d1 == wrptr_d1))
    _dout_1 = (mem_read_expr(:inq_ary, rdptr_d1, width: 108) & (~mux(conflict, word_wen_d1.replicate(27), lit(0, width: 108))))
    dout <= mux((~reset_l), lit(0, width: 108), mux(ren_d1, _dout_1, dout))
    so <= lit(0, width: 1)
  end
end

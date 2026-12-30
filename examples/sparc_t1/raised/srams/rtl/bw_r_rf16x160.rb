# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf16x160.v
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

# design/sys/iop/srams/rtl/bw_r_rf16x160.v:32 (fixed configuration)
class BwRRf16x160 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf16x160"
  end

  output :dout, width: 160
  output :so_w
  output :so_r
  input :din, width: 160
  input :rd_adr, width: 4
  input :wr_adr, width: 4
  input :read_en
  input :wr_en
  input :rst_tri_en
  input :word_wen, width: 4
  input :byte_wen, width: 20
  input :rd_clk
  input :wr_clk
  input :se
  input :si_r
  input :si_w
  input :reset_l
  input :sehold

  wire :wrdata_d1, width: 160
  wire :rdptr_d1, width: 4
  wire :wrptr_d1, width: 4
  wire :ren_d1
  wire :wr_en_d1
  wire :so
  wire :i, width: 32
  wire :j, width: 32
  wire :temp, width: 160
  wire :data_in, width: 160
  wire :tmp_dout, width: 160
  wire :word_wen_d1, width: 4
  wire :word_wen_d2, width: 4
  wire :byte_wen_d1, width: 20
  wire :rst_tri_en_d1
  wire :queue_row, width: 4
  wire :queue_data, width: 160
  wire :queue_words, width: 4
  wire :queue_bytes, width: 20
  wire :write_mask, width: 160
  wire :conflict_mask, width: 160
  wire :conflict
  wire :inq_ary_write_en
  wire :inq_ary_write_data, width: 160

  memory :inq_ary, depth: 16, width: 160
  sync_write :inq_ary, clock: :wr_clk, enable: :inq_ary_write_en,
             addr: :queue_row, data: :inq_ary_write_data

  sequential clock: :wr_clk do
    wrdata_d1 <= mux(sehold, wrdata_d1, din)
    wr_en_d1 <= mux(sehold, wr_en_d1, wr_en)
    word_wen_d1 <= mux(sehold, word_wen_d1, word_wen)
    word_wen_d2 <= mux(sehold, word_wen_d2, (word_wen & (wr_en & (~rst_tri_en)).replicate(4)))
    byte_wen_d1 <= mux(sehold, byte_wen_d1, byte_wen)
    wrptr_d1 <= mux(sehold, wrptr_d1, wr_adr)
    rst_tri_en_d1 <= rst_tri_en
  end

  sequential clock: :rd_clk do
    ren_d1 <= mux(sehold, ren_d1, read_en)
    rdptr_d1 <= mux(sehold, rdptr_d1, rd_adr)
  end

  behavior do
    queue_row <= mux(sehold, wrptr_d1, wr_adr)
    queue_data <= mux(sehold, wrdata_d1, din)
    queue_words <= mux(sehold, word_wen_d1, word_wen)
    queue_bytes <= mux(sehold, byte_wen_d1, byte_wen)
    _write_mask_1 = cat(
      queue_bytes[19].replicate(8), queue_bytes[18].replicate(8), queue_bytes[17].replicate(8),
      queue_bytes[16].replicate(8), queue_bytes[15].replicate(8), queue_bytes[14].replicate(8),
      queue_bytes[13].replicate(8), queue_bytes[12].replicate(8), queue_bytes[11].replicate(8),
      queue_bytes[10].replicate(8), queue_bytes[9].replicate(8), queue_bytes[8].replicate(8),
      queue_bytes[7].replicate(8), queue_bytes[6].replicate(8), queue_bytes[5].replicate(8),
      queue_bytes[4].replicate(8), queue_bytes[3].replicate(8), queue_bytes[2].replicate(8),
      queue_bytes[1].replicate(8), queue_bytes[0].replicate(8)
    )
    write_mask <= (queue_words.replicate(40) & _write_mask_1)
    _conflict_mask_2 = cat(
      byte_wen_d1[19].replicate(8), byte_wen_d1[18].replicate(8), byte_wen_d1[17].replicate(8),
      byte_wen_d1[16].replicate(8), byte_wen_d1[15].replicate(8), byte_wen_d1[14].replicate(8),
      byte_wen_d1[13].replicate(8), byte_wen_d1[12].replicate(8), byte_wen_d1[11].replicate(8),
      byte_wen_d1[10].replicate(8), byte_wen_d1[9].replicate(8), byte_wen_d1[8].replicate(8),
      byte_wen_d1[7].replicate(8), byte_wen_d1[6].replicate(8), byte_wen_d1[5].replicate(8),
      byte_wen_d1[4].replicate(8), byte_wen_d1[3].replicate(8), byte_wen_d1[2].replicate(8),
      byte_wen_d1[1].replicate(8), byte_wen_d1[0].replicate(8)
    )
    conflict_mask <= (word_wen_d1.replicate(40) & _conflict_mask_2)
    inq_ary_write_en <= ((reset_l & (~rst_tri_en)) & mux(sehold, wr_en_d1, wr_en))
    inq_ary_write_data <= ((queue_data & write_mask) | (mem_read_expr(:inq_ary, queue_row, width: 160) & (~write_mask)))
    conflict <= ((wr_en_d1 & (~rst_tri_en)) & (rdptr_d1 == wrptr_d1))
    _dout_3 = (mem_read_expr(:inq_ary, rdptr_d1, width: 160) & (~mux(conflict, conflict_mask, lit(0, width: 160))))
    dout <= mux((~reset_l), lit(0, width: 160), mux(ren_d1, _dout_3, dout))
    so_r <= lit(0, width: 1)
    so_w <= lit(0, width: 1)
  end
end

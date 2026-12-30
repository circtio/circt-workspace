# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf16x128d.v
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

# design/sys/iop/srams/rtl/bw_r_rf16x128d.v:27 (fixed configuration)
class BwRRf16x128d < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf16x128d"
  end

  output :dout, width: 128
  output :so
  input :din, width: 128
  input :rd_wl, width: 16
  input :wr_wl, width: 16
  input :read_en
  input :wr_en
  input :rst_tri_en
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold

  wire :i, width: 32
  wire :temp, width: 128
  wire :data_in, width: 128
  wire :rdptr_d1, width: 4
  wire :wrptr_d1, width: 4
  wire :scan_out, width: 161
  wire :wrdata_d1, width: 128
  wire :ren_d1
  wire :wr_en_d1
  wire :rd_wl_d1, width: 16
  wire :wr_wl_d1, width: 16
  wire :rst_tri_en_d1
  wire :write_lines, width: 16
  wire :read_lines, width: 16
  wire :write_payload, width: 128
  wire :writing
  wire :reading
  wire :write_row, width: 4
  wire :read_row, width: 4
  wire :selected_write
  wire :selected_read
  wire :inq_ary_write_en

  memory :inq_ary, depth: 16, width: 128
  sync_write :inq_ary, clock: :rclk, enable: :inq_ary_write_en,
             addr: :write_row, data: :write_payload

  sequential clock: :rclk do
    wrdata_d1 <= mux(sehold, wrdata_d1, din)
    wr_en_d1 <= mux(sehold, wr_en_d1, wr_en)
    wr_wl_d1 <= mux(sehold, wr_wl_d1, wr_wl)
    ren_d1 <= mux(sehold, ren_d1, read_en)
    rd_wl_d1 <= mux(sehold, rd_wl_d1, rd_wl)
    rst_tri_en_d1 <= rst_tri_en
  end

  sequential clock: :rclk, reset: :reset_l, reset_active_low: true,
             reset_values: { dout: 0 } do
    _dout_1 = mux((writing & (read_lines == write_lines)), lit(0, width: 128), mux(selected_read, mem_read_expr(:inq_ary, read_row, width: 128), dout))
    _dout_2 = mux(rst_tri_en, lit(0xffffffffffffffffffffffffffffffff, width: 128), mux((~reduce_or(read_lines)), lit(0, width: 128), _dout_1))
    dout <= mux(reading, _dout_2, dout)
  end

  behavior do
    write_lines <= mux(sehold, wr_wl_d1, wr_wl)
    read_lines <= mux(sehold, rd_wl_d1, rd_wl)
    write_payload <= mux(sehold, wrdata_d1, din)
    writing <= (mux(sehold, wr_en_d1, wr_en) & (~rst_tri_en))
    reading <= mux(sehold, ren_d1, read_en)
    write_row <= cat(
      reduce_or((write_lines & lit(0xff00, width: 16))),
      reduce_or((write_lines & lit(0xf0f0, width: 16))),
      reduce_or((write_lines & lit(0xcccc, width: 16))),
      reduce_or((write_lines & lit(0xaaaa, width: 16)))
    )
    read_row <= cat(
      reduce_or((read_lines & lit(0xff00, width: 16))),
      reduce_or((read_lines & lit(0xf0f0, width: 16))),
      reduce_or((read_lines & lit(0xcccc, width: 16))),
      reduce_or((read_lines & lit(0xaaaa, width: 16)))
    )
    selected_write <= (reduce_or(write_lines) & (~reduce_or((write_lines & (write_lines - lit(1, width: 16))))))
    selected_read <= (reduce_or(read_lines) & (~reduce_or((read_lines & (read_lines - lit(1, width: 16))))))
    inq_ary_write_en <= ((reset_l & writing) & selected_write)
    so <= lit(0, width: 1)
  end
end

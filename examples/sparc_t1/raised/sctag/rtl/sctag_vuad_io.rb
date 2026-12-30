# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_vuad_io.v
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

# design/sys/iop/sctag/rtl/sctag_vuad_io.v:24 (fixed configuration)
class SctagVuadIo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_vuad_io"
  end

  output :data_out_io, width: 26
  output :array_data_in_buf_top, width: 26
  output :array_data_in_buf_bottom, width: 26
  input :data_out_col1, width: 26
  input :data_out_col2, width: 26
  input :data_out_col3, width: 26
  input :data_out_col4, width: 26
  input :array_data_in, width: 26
  input :mux_sel, width: 4

  wire :mux_data_out_io_dout, width: 26
  wire :mux_data_out_io_sel0
  wire :mux_data_out_io_sel1
  wire :mux_data_out_io_sel2
  wire :mux_data_out_io_sel3

  instance :mux_data_out_io, Mux4ds165, SIZE: 26
  port [:mux_data_out_io, :dout] => :mux_data_out_io_dout
  port :data_out_col1 => [:mux_data_out_io, :in0]
  port :data_out_col2 => [:mux_data_out_io, :in1]
  port :data_out_col3 => [:mux_data_out_io, :in2]
  port :data_out_col4 => [:mux_data_out_io, :in3]
  port :mux_data_out_io_sel0 => [:mux_data_out_io, :sel0]
  port :mux_data_out_io_sel1 => [:mux_data_out_io, :sel1]
  port :mux_data_out_io_sel2 => [:mux_data_out_io, :sel2]
  port :mux_data_out_io_sel3 => [:mux_data_out_io, :sel3]

  behavior do
    array_data_in_buf_top <= array_data_in
    array_data_in_buf_bottom <= array_data_in
    data_out_io <= mux_data_out_io_dout
    mux_data_out_io_sel0 <= mux_sel[0]
    mux_data_out_io_sel1 <= mux_sel[1]
    mux_data_out_io_sel2 <= mux_sel[2]
    mux_data_out_io_sel3 <= mux_sel[3]
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ucb_bus_out.v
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

# design/sys/iop/common/rtl/ucb_bus_out.v:38 (fixed configuration)
class UcbBusOut240 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ucb_bus_out_240"
  end

  output :vld
  output :data, width: 16
  output :outdata_buf_busy
  input :clk
  input :rst_l
  input :stall
  input :outdata_buf_in, width: 192
  input :outdata_vec_in, width: 12
  input :outdata_buf_wr

  wire :stall_d1
  wire :outdata_vec, width: 12
  wire :outdata_vec_next, width: 12
  wire :outdata_buf, width: 192
  wire :outdata_buf_next, width: 192
  wire :load_outdata
  wire :shift_outdata

  instance :stall_d1_ff, DffrlNs20, SIZE: 1
  port :stall => [:stall_d1_ff, :din]
  port :clk => [:stall_d1_ff, :clk]
  port :rst_l => [:stall_d1_ff, :rst_l]
  port [:stall_d1_ff, :q] => :stall_d1

  instance :outdata_vec_ff, DffrlNs195, SIZE: 12
  port :outdata_vec_next => [:outdata_vec_ff, :din]
  port :clk => [:outdata_vec_ff, :clk]
  port :rst_l => [:outdata_vec_ff, :rst_l]
  port [:outdata_vec_ff, :q] => :outdata_vec

  instance :outdata_buf_ff, DffNs225, SIZE: 192
  port :outdata_buf_next => [:outdata_buf_ff, :din]
  port :clk => [:outdata_buf_ff, :clk]
  port [:outdata_buf_ff, :q] => :outdata_buf

  behavior do
    vld <= outdata_vec[0]
    data <= outdata_buf[15..0]
    load_outdata <= (outdata_buf_wr & (~outdata_buf_busy))
    outdata_buf_busy <= (outdata_vec[0] | stall_d1)
    shift_outdata <= (outdata_vec[0] & (~stall_d1))
    outdata_vec_next <= mux(load_outdata, outdata_vec_in, mux(shift_outdata, (outdata_vec >> lit(1, width: 32)), outdata_vec))
    outdata_buf_next <= mux(load_outdata, outdata_buf_in, mux(shift_outdata, (outdata_buf >> lit(16, width: 32)), outdata_buf))
  end
end

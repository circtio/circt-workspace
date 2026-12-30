# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_lib.v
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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:182 (reusable configuration)
class CtuSynchJlDl171 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_synch_jl_dl_171"
  end

  parameter :SIZE, default: 5

  output :syncdata, width: :SIZE
  input :cmp_clk
  input :jbus_rx_sync
  input :coin_edge
  input :arst_l
  input :presyncdata, width: :SIZE

  wire :presyncdata_in, width: :SIZE
  wire :presyncdata_in_nxt, width: :SIZE
  wire :syncdata_nxt, width: :SIZE

  instance :u_synch_cl_dl_ff0, DffrlAsyncNs33, SIZE: :SIZE
  port :presyncdata_in_nxt => [:u_synch_cl_dl_ff0, :din]
  port :cmp_clk => [:u_synch_cl_dl_ff0, :clk]
  port :arst_l => [:u_synch_cl_dl_ff0, :rst_l]
  port [:u_synch_cl_dl_ff0, :q] => :presyncdata_in

  instance :u_synch_cl_dl_ff2, DffrlAsyncNs33, SIZE: :SIZE
  port :syncdata_nxt => [:u_synch_cl_dl_ff2, :din]
  port :cmp_clk => [:u_synch_cl_dl_ff2, :clk]
  port :arst_l => [:u_synch_cl_dl_ff2, :rst_l]
  port [:u_synch_cl_dl_ff2, :q] => :syncdata

  behavior do
    presyncdata_in_nxt <= mux(jbus_rx_sync, presyncdata, presyncdata_in)
    syncdata_nxt <= mux(coin_edge, presyncdata_in, syncdata)
  end
end

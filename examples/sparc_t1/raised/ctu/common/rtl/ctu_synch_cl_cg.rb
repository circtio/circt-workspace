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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:114 (reusable configuration)
class CtuSynchClCg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_synch_cl_cg"
  end

  parameter :SIZE, default: 1

  output :syncdata, width: :SIZE
  input :cmp_clk
  input :start_clk_cl
  input :arst_l
  input :force_cken
  input :presyncdata, width: :SIZE

  wire :presyncdata_muxed, width: :SIZE

  instance :u_synch_jl_cl_ff1_nsr, DffrlAsyncNs, SIZE: :SIZE
  port :presyncdata_muxed => [:u_synch_jl_cl_ff1_nsr, :din]
  port :cmp_clk => [:u_synch_jl_cl_ff1_nsr, :clk]
  port :arst_l => [:u_synch_jl_cl_ff1_nsr, :rst_l]
  port [:u_synch_jl_cl_ff1_nsr, :q] => :syncdata

  behavior do
    presyncdata_muxed <= mux(force_cken, lit(1, width: 1).replicate(param(:SIZE)), (start_clk_cl.replicate(param(:SIZE)) & presyncdata))
  end
end

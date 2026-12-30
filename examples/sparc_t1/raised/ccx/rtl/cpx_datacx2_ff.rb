# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_datacx2_ff.v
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

# design/sys/iop/ccx/rtl/cpx_datacx2_ff.v:36 (fixed configuration)
class CpxDatacx2Ff < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_datacx2_ff"
  end

  output :cpx_spc_data_cx2, width: 145
  output :cpx_spc_data_rdy_cx2
  output :so
  input :cpx_spc_data_cx_l, width: 145
  input :cpx_spc_data_rdy_cx
  input :rclk
  input :si
  input :se

  wire :cpx_spc_data_cx2_l, width: 145
  wire :dff_ccx_data_spc_q, width: 145
  wire :dff_ccx_data_spc_se
  wire :dff_ccx_data_spc_si, width: 145
  wire :dff_ccx_datardy_spc_se
  wire :dff_ccx_datardy_spc_si

  instance :dff_ccx_data_spc, DffS146, SIZE: 145
  port :cpx_spc_data_cx_l => [:dff_ccx_data_spc, :din]
  port :rclk => [:dff_ccx_data_spc, :clk]
  port [:dff_ccx_data_spc, :q] => :dff_ccx_data_spc_q
  port :dff_ccx_data_spc_se => [:dff_ccx_data_spc, :se]
  port :dff_ccx_data_spc_si => [:dff_ccx_data_spc, :si]

  instance :dff_ccx_datardy_spc, DffS0, SIZE: 1
  port :cpx_spc_data_rdy_cx => [:dff_ccx_datardy_spc, :din]
  port :rclk => [:dff_ccx_datardy_spc, :clk]
  port [:dff_ccx_datardy_spc, :q] => :cpx_spc_data_rdy_cx2
  port :dff_ccx_datardy_spc_se => [:dff_ccx_datardy_spc, :se]
  port :dff_ccx_datardy_spc_si => [:dff_ccx_datardy_spc, :si]

  behavior do
    cpx_spc_data_cx2 <= (~cpx_spc_data_cx2_l)
    cpx_spc_data_cx2_l <= dff_ccx_data_spc_q
    dff_ccx_data_spc_se <= lit(0, width: 1)
    dff_ccx_data_spc_si <= lit(0, width: 145)
    dff_ccx_datardy_spc_se <= lit(0, width: 1)
    dff_ccx_datardy_spc_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_data_px2.v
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

# design/sys/iop/ccx/rtl/pcx_data_px2.v:35 (fixed configuration)
class PcxDataPx2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_data_px2"
  end

  output :pcx_data_px2, width: 124
  output :pcx_data_rdy_px2
  output :pcx_stall_pq_buf
  output :so
  input :pcx_data_px_l, width: 124
  input :pcx_data_rdy_px
  input :pcx_stall_pq
  input :rclk
  input :si
  input :se

  wire :pcx_data_px2_l, width: 124
  wire :dff_cpx_data_q, width: 124
  wire :dff_cpx_data_se
  wire :dff_cpx_data_si, width: 124
  wire :dff_cpx_datardy_se
  wire :dff_cpx_datardy_si

  instance :dff_cpx_data, DffS322, SIZE: 124
  port :pcx_data_px_l => [:dff_cpx_data, :din]
  port :rclk => [:dff_cpx_data, :clk]
  port [:dff_cpx_data, :q] => :dff_cpx_data_q
  port :dff_cpx_data_se => [:dff_cpx_data, :se]
  port :dff_cpx_data_si => [:dff_cpx_data, :si]

  instance :dff_cpx_datardy, DffS0, SIZE: 1
  port :pcx_data_rdy_px => [:dff_cpx_datardy, :din]
  port :rclk => [:dff_cpx_datardy, :clk]
  port [:dff_cpx_datardy, :q] => :pcx_data_rdy_px2
  port :dff_cpx_datardy_se => [:dff_cpx_datardy, :se]
  port :dff_cpx_datardy_si => [:dff_cpx_datardy, :si]

  behavior do
    pcx_data_px2 <= (~pcx_data_px2_l)
    pcx_stall_pq_buf <= pcx_stall_pq
    pcx_data_px2_l <= dff_cpx_data_q
    dff_cpx_data_se <= lit(0, width: 1)
    dff_cpx_data_si <= lit(0, width: 124)
    dff_cpx_datardy_se <= lit(0, width: 1)
    dff_cpx_datardy_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

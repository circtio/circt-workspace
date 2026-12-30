# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: io_cpx_reqdata_ff.v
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

# design/sys/iop/ccx/rtl/io_cpx_reqdata_ff.v:36 (fixed configuration)
class IoCpxReqdataFf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "io_cpx_reqdata_ff"
  end

  output :io_cpx_data_ca2, width: 145
  output :io_cpx_req_cq2, width: 8
  output :scan_out
  input :io_cpx_data_ca, width: 145
  input :io_cpx_req_cq, width: 8
  input :rclk
  input :scan_in
  input :se

  wire :dff_io_cpx_data_q, width: 145
  wire :dff_io_cpx_data_si, width: 145
  wire :dff_cpx_datardy_io_q, width: 8
  wire :dff_cpx_datardy_io_si, width: 8

  instance :dff_io_cpx_data, DffS146, SIZE: 145
  port :io_cpx_data_ca => [:dff_io_cpx_data, :din]
  port :rclk => [:dff_io_cpx_data, :clk]
  port [:dff_io_cpx_data, :q] => :dff_io_cpx_data_q
  port :se => [:dff_io_cpx_data, :se]
  port :dff_io_cpx_data_si => [:dff_io_cpx_data, :si]

  instance :dff_cpx_datardy_io, DffS99, SIZE: 8
  port :io_cpx_req_cq => [:dff_cpx_datardy_io, :din]
  port :rclk => [:dff_cpx_datardy_io, :clk]
  port [:dff_cpx_datardy_io, :q] => :dff_cpx_datardy_io_q
  port :se => [:dff_cpx_datardy_io, :se]
  port :dff_cpx_datardy_io_si => [:dff_cpx_datardy_io, :si]

  behavior do
    io_cpx_data_ca2 <= dff_io_cpx_data_q
    dff_io_cpx_data_si <= lit(0, width: 145)
    io_cpx_req_cq2 <= dff_cpx_datardy_io_q
    dff_cpx_datardy_io_si <= lit(0, width: 8)
    scan_out <= lit(0, width: 1)
  end
end

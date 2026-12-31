# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dva_dp_32x32_cust.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# libs/n2sram/dp/n2_dva_dp_32x32_cust_l/n2_dva_dp_32x32_cust/rtl/n2_dva_dp_32x32_cust.v:781 (fixed configuration)
class N2DvaDp32x32Array < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "n2_dva_dp_32x32_array"
  end

  input :clk
  input :rd_addr, width: 5
  input :wr_addr, width: 5
  input :din, width: 32
  input :bit_wen, width: 32
  input :rd_en
  input :wr_en
  output :dout, width: 32

  wire :temp, width: 32
  wire :vbit_sa, width: 32
  wire :wt_data, width: 32
  wire :vbit, width: 32
  wire :i, width: 32
  wire :vss
  wire :vdd
  wire :clk_n
  wire :mem_write_data, width: 32

  memory :mem, depth: 32, width: 32, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk_n, enable: :wr_en,
             addr: :wr_addr, data: :mem_write_data

  sequential clock: :clk do
    dout <= vbit
  end

  behavior do
    temp <= mem_read_expr(:mem, wr_addr, width: 32)
    clk_n <= (~clk)
    mem_write_data <= ((bit_wen & din) | ((~bit_wen) & temp))
    vbit_sa <= (mem_read_expr(:mem, rd_addr, width: 32) & rd_en.replicate(32))
    wt_data <= ((((rd_addr != wr_addr).replicate(32) | (~bit_wen)) | din) | (~wr_en).replicate(32))
    vbit <= (vbit_sa & wt_data)
  end
end

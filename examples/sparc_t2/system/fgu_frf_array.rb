# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_frf_mp_256x78_cust.v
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

# libs/n2sram/mp/n2_frf_mp_256x78_cust_l/n2_frf_mp_256x78_cust/rtl/n2_frf_mp_256x78_cust.v:1139 (fixed configuration)
class FguFrfArray < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "fgu_frf_array"
  end

  input :clk
  input :tcu_array_wr_inhibit
  input :r1_valid
  input :r1_addr, width: 8
  input :r2_valid
  input :r2_addr, width: 8
  input :w1_valid
  input :w1_addr, width: 8
  input :w2_valid
  input :w2_addr, width: 8
  input :w1_data, width: 39
  input :w2_data, width: 39
  output :r1_data, width: 39
  output :r2_data, width: 39

  wire :masked_r1_valid
  wire :masked_r2_valid
  wire :i, width: 32
  wire :clk_n
  wire :data_array_write_en
  wire :data_array_write_en_2

  memory :data_array, depth: 256, width: 39, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :data_array, clock: :clk_n, enable: :data_array_write_en,
             addr: :w1_addr, data: :w1_data
  sync_write :data_array, clock: :clk_n, enable: :data_array_write_en_2,
             addr: :w2_addr, data: :w2_data

  sequential clock: :clk_n do
    r1_data <= mux(masked_r1_valid, mem_read_expr(:data_array, r1_addr, width: 39), lit(0, width: 39))
    r2_data <= mux(masked_r2_valid, mem_read_expr(:data_array, r2_addr, width: 39), lit(0, width: 39))
  end

  behavior do
    masked_r1_valid <= ((r1_valid & (~(w1_valid & (r1_addr == w1_addr)))) & (~(w2_valid & (r1_addr == w2_addr))))
    masked_r2_valid <= ((r2_valid & (~(w1_valid & (r2_addr == w1_addr)))) & (~(w2_valid & (r2_addr == w2_addr))))
    clk_n <= (~clk)
    data_array_write_en <= (w1_valid & (~tcu_array_wr_inhibit))
    data_array_write_en_2 <= (w2_valid & (~tcu_array_wr_inhibit))
  end
end

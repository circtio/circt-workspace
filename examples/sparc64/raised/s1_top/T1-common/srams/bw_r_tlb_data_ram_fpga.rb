# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_tlb.v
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

# T1-common/srams/bw_r_tlb_fpga.v:883 (fixed configuration)
class BwRTlbDataRamFpga < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_tlb_data_ram_fpga"
  end

  input :rd_data
  input :rw_index_vld
  input :wr_vld_tmp
  input :clk
  input :cam_vld
  input :rw_index, width: 6
  input :tlb_index, width: 6
  input :tlb_index_vld
  input :rw_disable
  input :rst_tri_en
  input :wr_tte_data, width: 43
  output :rd_tte_data, width: 43
  input :cam_index, width: 6
  input :cam_hit_any
  input :wr_vld

  wire :wr_addr, width: 6
  wire :wr_en
  wire :rd_addr, width: 6
  wire :rd_en
  wire :rd_tte_data_temp, width: 43
  wire :rdwe
  wire :wr_tte_data_d, width: 43

  memory :tte_data_ram, depth: 64, width: 43
  sync_write :tte_data_ram, clock: :clk, enable: :wr_en,
             addr: :wr_addr, data: :wr_tte_data

  sequential clock: :clk do
    rd_tte_data_temp <= mux(((cam_vld & (~rw_disable)) & (~cam_hit_any)), lit(0, width: 43), mux(rd_en, mem_read_expr(:tte_data_ram, rd_addr, width: 43), rd_tte_data_temp))
  end

  sequential clock: :clk do
    wr_tte_data_d <= wr_tte_data
  end

  sequential clock: :clk do
    rdwe <= mux(wr_en, lit(1, width: 1), mux(rd_en, lit(0, width: 1), rdwe))
  end

  behavior do
    wr_addr <= mux((rw_index_vld & wr_vld_tmp), rw_index, tlb_index)
    wr_en <= (((rw_index_vld & wr_vld_tmp) & (~rw_disable)) | (((tlb_index_vld & (~rw_index_vld)) & wr_vld_tmp) & (~rw_disable)))
    rd_addr <= mux(rd_data, rw_index, cam_index)
    rd_en <= ((rd_data & (~rw_disable)) | (cam_vld & (~rw_disable)))
    rd_tte_data <= mux(rdwe, wr_tte_data_d, rd_tte_data_temp)
  end
end

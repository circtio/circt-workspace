# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_ddr_pad_rptr_south.v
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

# design/sys/iop/cmp/rtl/dram_ddr_pad_rptr_south.v:21 (fixed configuration)
class DramDdrPadRptrSouth < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_ddr_pad_rptr_south"
  end

  output :io_dram_data_valid_buf
  output :io_dram_ecc_in_buf, width: 32
  output :io_dram_data_in_buf, width: 256
  output :dram_io_cas_l_buf
  output :dram_io_channel_disabled_buf
  output :dram_io_cke_buf
  output :dram_io_clk_enable_buf
  output :dram_io_drive_data_buf
  output :dram_io_drive_enable_buf
  output :dram_io_pad_clk_inv_buf
  output :dram_io_pad_enable_buf
  output :dram_io_ras_l_buf
  output :dram_io_write_en_l_buf
  output :dram_io_addr_buf, width: 15
  output :dram_io_bank_buf, width: 3
  output :dram_io_cs_l_buf, width: 4
  output :dram_io_data_out_buf, width: 288
  output :dram_io_ptr_clk_inv_buf, width: 5
  input :io_dram_data_valid
  input :io_dram_ecc_in, width: 32
  input :io_dram_data_in, width: 256
  input :dram_io_cas_l
  input :dram_io_channel_disabled
  input :dram_io_cke
  input :dram_io_clk_enable
  input :dram_io_drive_data
  input :dram_io_drive_enable
  input :dram_io_pad_clk_inv
  input :dram_io_pad_enable
  input :dram_io_ras_l
  input :dram_io_write_en_l
  input :dram_io_addr, width: 15
  input :dram_io_bank, width: 3
  input :dram_io_cs_l, width: 4
  input :dram_io_data_out, width: 288
  input :dram_io_ptr_clk_inv, width: 5

  behavior do
    io_dram_data_in_buf <= io_dram_data_in
    io_dram_data_valid_buf <= io_dram_data_valid
    io_dram_ecc_in_buf <= io_dram_ecc_in
    dram_io_addr_buf <= dram_io_addr
    dram_io_bank_buf <= dram_io_bank
    dram_io_cas_l_buf <= dram_io_cas_l
    dram_io_channel_disabled_buf <= dram_io_channel_disabled
    dram_io_cke_buf <= dram_io_cke
    dram_io_clk_enable_buf <= dram_io_clk_enable
    dram_io_cs_l_buf <= dram_io_cs_l
    dram_io_data_out_buf <= dram_io_data_out
    dram_io_drive_data_buf <= dram_io_drive_data
    dram_io_drive_enable_buf <= dram_io_drive_enable
    dram_io_pad_clk_inv_buf <= dram_io_pad_clk_inv
    dram_io_pad_enable_buf <= dram_io_pad_enable
    dram_io_ptr_clk_inv_buf <= dram_io_ptr_clk_inv
    dram_io_ras_l_buf <= dram_io_ras_l
    dram_io_write_en_l_buf <= dram_io_write_en_l
  end
end

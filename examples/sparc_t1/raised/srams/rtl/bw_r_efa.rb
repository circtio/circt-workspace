# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_efa.v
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

# design/sys/iop/srams/rtl/bw_r_efa.v:31 (fixed configuration)
class BwREfa < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_efa"
  end

  input :physical_efa_word0, width: 32
  input :physical_efa_ack
  output :physical_efa_request
  output :physical_efa_valid
  input :vpp
  input :pi_efa_prog_en
  input :sbc_efa_read_en
  input :sbc_efa_word_addr, width: 6
  input :sbc_efa_bit_addr, width: 5
  input :sbc_efa_margin0_rd
  input :sbc_efa_margin1_rd
  output :efa_sbc_data, width: 32
  input :pwr_ok
  input :por_n
  input :sbc_efa_sup_det_rd
  input :sbc_efa_power_down
  output :so
  input :si
  input :se
  input :vddo
  input :clk

  wire :l1clk
  wire :programmed, width: 2048
  wire :read_word, width: 32
  wire :held_data, width: 32
  wire :factory, width: 32
  wire :row, width: 32
  wire :reading
  wire :request

  sequential clock: :l1clk, reset: :por_n, reset_active_low: true,
             reset_values: { request: 0, reading: 0 } do
    request <= mux((sbc_efa_read_en & (~reading)), (~request), request)
    reading <= sbc_efa_read_en
  end

  sequential clock: :l1clk,
             initial_values: { programmed: 0 } do
    _programmed_1 = ((programmed & (~(lit(1, width: 2048) << cat(sbc_efa_word_addr, sbc_efa_bit_addr)))) | (lit(1, width: 2048) << cat(sbc_efa_word_addr, sbc_efa_bit_addr)))
    programmed <= mux(((pi_efa_prog_en & pwr_ok) & por_n), _programmed_1, programmed)
    read_word <= mux((sbc_efa_read_en & (~reading)), row, read_word)
  end

  behavior do
    l1clk <= (clk & (~sbc_efa_power_down))
    factory <= mux((sbc_efa_word_addr.resize(32) == lit(0, width: 32)), physical_efa_word0, lit(0, width: 32))
    row <= ((programmed >> cat(sbc_efa_word_addr, lit(0, width: 5)))[31..0] | factory)
    physical_efa_request <= request
    physical_efa_valid <= (((por_n & pwr_ok) & sbc_efa_read_en) & (sbc_efa_sup_det_rd | (reading & (physical_efa_ack == request))))
    held_data <= mux((~por_n), lit(0, width: 32), mux(physical_efa_valid, mux(sbc_efa_sup_det_rd, lit(15, width: 32), read_word), held_data))
    efa_sbc_data <= held_data
    so <= (se & si)
  end
end

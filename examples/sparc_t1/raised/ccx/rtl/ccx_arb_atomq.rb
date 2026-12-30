# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arb_atomq.v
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

# design/sys/iop/ccx/rtl/ccx_arb_atomq.v:38 (fixed configuration)
class CcxArbAtomq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arb_atomq"
  end

  output :q0_dataout
  output :scan_out
  input :ctl_qsel1_a_l
  input :ctl_qsel0_a
  input :ctl_shift_a
  input :atom_a
  input :rclk
  input :reset_d1

  wire :q0_datain_pa
  wire :q1_datain_pa
  wire :q1_dataout
  wire :q1_data_out
  wire :q0_data_out
  wire :dff_pcx_atomin_q1_se
  wire :dff_pcx_atomin_q1_si
  wire :dff_pcx_atomin_q0_se
  wire :dff_pcx_atomin_q0_si

  instance :dff_pcx_atomin_q1, DffS0, SIZE: 1
  port :q1_datain_pa => [:dff_pcx_atomin_q1, :din]
  port :rclk => [:dff_pcx_atomin_q1, :clk]
  port [:dff_pcx_atomin_q1, :q] => :q1_data_out
  port :dff_pcx_atomin_q1_se => [:dff_pcx_atomin_q1, :se]
  port :dff_pcx_atomin_q1_si => [:dff_pcx_atomin_q1, :si]

  instance :dff_pcx_atomin_q0, DffS0, SIZE: 1
  port :q0_datain_pa => [:dff_pcx_atomin_q0, :din]
  port :rclk => [:dff_pcx_atomin_q0, :clk]
  port [:dff_pcx_atomin_q0, :q] => :q0_data_out
  port :dff_pcx_atomin_q0_se => [:dff_pcx_atomin_q0, :se]
  port :dff_pcx_atomin_q0_si => [:dff_pcx_atomin_q0, :si]

  behavior do
    q1_datain_pa <= mux((~ctl_qsel1_a_l), atom_a, q1_dataout)
    q1_dataout <= mux((~reset_d1), q1_data_out, lit(0, width: 1))
    q0_datain_pa <= mux(ctl_qsel0_a, atom_a, mux(ctl_shift_a, q1_dataout, q0_dataout))
    q0_dataout <= mux((~reset_d1), q0_data_out, lit(0, width: 1))
    dff_pcx_atomin_q1_se <= lit(0, width: 1)
    dff_pcx_atomin_q1_si <= lit(0, width: 1)
    dff_pcx_atomin_q0_se <= lit(0, width: 1)
    dff_pcx_atomin_q0_si <= lit(0, width: 1)
    scan_out <= lit(0, width: 1)
  end
end

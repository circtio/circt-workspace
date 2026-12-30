# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: efc_tck.v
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

# design/sys/iop/efc/rtl/efc_tck.v:29 (fixed configuration)
class EfcTck < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "efc_tck"
  end

  output :tck_shft_data_ff, width: 32
  output :efc_ctu_data_out
  input :read_data_ff, width: 32
  input :ctu_efc_data_in
  input :ctu_efc_shiftdr
  input :ctu_efc_capturedr
  input :tck

  wire :tck_shft_data_nxt, width: 32

  instance :tck_shft_data_reg, DffNs47, SIZE: 32
  port :tck_shft_data_nxt => [:tck_shft_data_reg, :din]
  port :tck => [:tck_shft_data_reg, :clk]
  port [:tck_shft_data_reg, :q] => :tck_shft_data_ff

  behavior do
    tck_shft_data_nxt <= mux(ctu_efc_capturedr, read_data_ff, mux(ctu_efc_shiftdr, cat(tck_shft_data_ff[30..0], ctu_efc_data_in), tck_shft_data_ff))
    efc_ctu_data_out <= tck_shft_data_ff[31]
  end
end

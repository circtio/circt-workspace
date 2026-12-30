# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_lib.v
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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:343 (fixed configuration)
class CtuMux21 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_mux21"
  end

  input :d0
  input :d1
  input :s
  output :z

  wire :z_pre
  wire :gen_u_muxi21_0_u_muxi21_z
  wire :gen_u_inv_0_u_inv_z

  instance :gen_u_muxi21_0_u_muxi21, BwU1Muxi214x
  port [:gen_u_muxi21_0_u_muxi21, :z] => :gen_u_muxi21_0_u_muxi21_z
  port :d0 => [:gen_u_muxi21_0_u_muxi21, :d0]
  port :d1 => [:gen_u_muxi21_0_u_muxi21, :d1]
  port :s => [:gen_u_muxi21_0_u_muxi21, :s]

  instance :gen_u_inv_0_u_inv, BwU1Inv5x
  port [:gen_u_inv_0_u_inv, :z] => :gen_u_inv_0_u_inv_z
  port :z_pre => [:gen_u_inv_0_u_inv, :a]

  behavior do
    z_pre <= gen_u_muxi21_0_u_muxi21_z
    z <= gen_u_inv_0_u_inv_z
  end
end

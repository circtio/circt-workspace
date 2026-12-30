# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dffsle_ns.v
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

# design/sys/iop/jbi/jbi_mout/rtl/dffsle_ns.v:32 (reusable configuration)
class DffsleNs48 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dffsle_ns_48"
  end

  parameter :SIZE, default: 2

  output :q, width: :SIZE
  input :din, width: :SIZE
  input :en
  input :set_l
  input :clk

  wire :en_wire
  wire :din_wire, width: :SIZE
  wire :q_wire, width: :SIZE

  instance :dff_reg, DffeNs12, SIZE: :SIZE
  port :din_wire => [:dff_reg, :din]
  port :en_wire => [:dff_reg, :en]
  port :clk => [:dff_reg, :clk]
  port [:dff_reg, :q] => :q_wire

  behavior do
    din_wire <= (mux(en, din, q_wire) | (~set_l).replicate(param(:SIZE)))
    en_wire <= (en | (~set_l))
    q <= q_wire
  end
end

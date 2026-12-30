# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_zzctu_sync.v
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

# design/sys/iop/ctu/common/rtl/bw_zzctu_sync.v:28 (fixed configuration)
class BwZzctuSync < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_zzctu_sync"
  end

  output :so
  output :out
  output :sob
  input :d
  input :si
  input :sib
  input :pll_out
  input :pll_out_l
  input :se

  wire :ql1
  wire :ql2
  wire :so1
  wire :so2
  wire :pll_out_inv
  wire :sob1

  instance :u_I0, BwU1Soffi4x
  port [:u_I0, :q_l] => :ql1
  port [:u_I0, :so] => :so
  port :pll_out => [:u_I0, :ck]
  port :d => [:u_I0, :d]
  port :se => [:u_I0, :se]
  port :si => [:u_I0, :sd]

  instance :u_I1, BwU1Soffi4x
  port [:u_I1, :q_l] => :ql2
  port [:u_I1, :so] => :sob1
  port :pll_out_inv => [:u_I1, :ck]
  port :ql1 => [:u_I1, :d]
  port :se => [:u_I1, :se]
  port :sib => [:u_I1, :sd]

  instance :u_I2, BwU1Soff8x
  port [:u_I2, :q] => :out
  port [:u_I2, :so] => :sob
  port :pll_out_l => [:u_I2, :ck]
  port :ql2 => [:u_I2, :d]
  port :se => [:u_I2, :se]
  port :sob1 => [:u_I2, :sd]

  behavior do
    pll_out_inv <= (~pll_out)
  end
end

# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: u1.behV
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

# T1-common/u1/u1.V:3397 (fixed configuration)
class BwU1Soffm24x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_u1_soffm2_4x"
  end

  output :q
  output :so
  input :ck
  input :d0
  input :d1
  input :s
  input :se
  input :sd

  instance :i0, Zsoffm2Prim
  port [:i0, :q] => :q
  port [:i0, :so] => :so
  port :ck => [:i0, :ck]
  port :d0 => [:i0, :d0]
  port :d1 => [:i0, :d1]
  port :s => [:i0, :s]
  port :se => [:i0, :se]
  port :sd => [:i0, :sd]
end

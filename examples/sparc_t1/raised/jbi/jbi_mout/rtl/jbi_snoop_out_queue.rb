# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_snoop_out_queue.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_snoop_out_queue.v:34 (fixed configuration)
class JbiSnoopOutQueue < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_snoop_out_queue"
  end

  output :valid
  input :enqueue
  input :dequeue
  input :clk
  input :rst_l

  wire :next_counter, width: 16
  wire :counter, width: 16
  wire :counter_en

  instance :counter_reg, DffrleNs218, SIZE: 16
  port :next_counter => [:counter_reg, :din]
  port :rst_l => [:counter_reg, :rst_l]
  port :counter_en => [:counter_reg, :en]
  port :clk => [:counter_reg, :clk]
  port [:counter_reg, :q] => :counter

  behavior do
    counter_en <= (enqueue ^ dequeue)
    next_counter <= mux(enqueue, (counter + lit(1, width: 16)).resize(16), (counter - lit(1, width: 16)))
    valid <= (counter != lit(0, width: 16))
  end
end

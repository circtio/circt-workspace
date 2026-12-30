# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_rrobin_picker.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_rrobin_picker.v:33 (fixed configuration)
class TluRrobinPicker < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_rrobin_picker"
  end

  output :pick_one_hot, width: 4
  input :events, width: 4
  input :tlu_rst_l
  input :clk

  wire :tlu_rst
  wire :pick_status_reset
  wire :pick_status_in, width: 4
  wire :pick_status, width: 4
  wire :events_unpicked
  wire :pe_mask, width: 4
  wire :dffre_pick_status_q, width: 4
  wire :dffre_pick_status_se
  wire :dffre_pick_status_si, width: 4
  wire :pick_one_hot_0_0
  wire :pick_one_hot_1_1
  wire :pick_one_hot_2_2
  wire :pick_one_hot_3_3

  instance :dffre_pick_status, DffrS247, SIZE: 4
  port :pick_status_in => [:dffre_pick_status, :din]
  port :clk => [:dffre_pick_status, :clk]
  port :pick_status_reset => [:dffre_pick_status, :rst]
  port [:dffre_pick_status, :q] => :dffre_pick_status_q
  port :dffre_pick_status_se => [:dffre_pick_status, :se]
  port :dffre_pick_status_si => [:dffre_pick_status, :si]

  behavior do
    tlu_rst <= (~tlu_rst_l)
    events_unpicked <= reduce_or((events & (~pick_status)))
    pe_mask <= mux(events_unpicked, (events & (~pick_status)), events)
    pick_status_reset <= (reduce_and((pick_status | pick_one_hot)) | tlu_rst)
    pick_status_in <= (pick_status | pick_one_hot)
    pick_status <= dffre_pick_status_q
    dffre_pick_status_se <= lit(0, width: 1)
    dffre_pick_status_si <= lit(0, width: 4)
    pick_one_hot_0_0 <= pe_mask[0]
    pick_one_hot_1_1 <= (pe_mask[1] & (~pe_mask[0]))
    pick_one_hot_2_2 <= (pe_mask[2] & (~reduce_or(pe_mask[1..0])))
    pick_one_hot_3_3 <= (pe_mask[3] & (~reduce_or(pe_mask[2..0])))
    pick_one_hot <= cat(pick_one_hot_3_3, pick_one_hot_2_2, pick_one_hot_1_1, pick_one_hot_0_0)
  end
end

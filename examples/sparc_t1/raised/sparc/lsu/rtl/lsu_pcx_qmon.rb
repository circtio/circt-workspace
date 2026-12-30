# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_pcx_qmon.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_pcx_qmon.v:35 (fixed configuration)
class LsuPcxQmon < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_pcx_qmon"
  end

  output :so
  output :qwrite
  output :sel_qentry0
  input :rclk
  input :grst_l
  input :arst_l
  input :si
  input :se
  input :send_by_pcx
  input :send_to_pcx

  wire :clk
  wire :reset
  wire :dbb_reset_l
  wire :entry0_rst
  wire :entry1_rst
  wire :entry0_en
  wire :entry1_en
  wire :entry0_din
  wire :entry1_din
  wire :entry0_full
  wire :entry1_full
  wire :rstff_si
  wire :qstate_entry0_se
  wire :qstate_entry0_si
  wire :qstate_entry1_se
  wire :qstate_entry1_si

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :qstate_entry0, DffreS107, SIZE: 1
  port :entry0_din => [:qstate_entry0, :din]
  port :entry0_rst => [:qstate_entry0, :rst]
  port :entry0_en => [:qstate_entry0, :en]
  port :clk => [:qstate_entry0, :clk]
  port [:qstate_entry0, :q] => :entry0_full
  port :qstate_entry0_se => [:qstate_entry0, :se]
  port :qstate_entry0_si => [:qstate_entry0, :si]

  instance :qstate_entry1, DffreS107, SIZE: 1
  port :entry1_din => [:qstate_entry1, :din]
  port :entry1_rst => [:qstate_entry1, :rst]
  port :entry1_en => [:qstate_entry1, :en]
  port :clk => [:qstate_entry1, :clk]
  port [:qstate_entry1, :q] => :entry1_full
  port :qstate_entry1_se => [:qstate_entry1, :se]
  port :qstate_entry1_si => [:qstate_entry1, :si]

  behavior do
    reset <= (~dbb_reset_l)
    clk <= rclk
    entry0_rst <= (reset | (send_by_pcx & (~entry0_en)))
    entry0_en <= ((entry1_full & send_by_pcx) | ((~(entry0_full & (~send_by_pcx))) & send_to_pcx))
    entry0_din <= entry0_en
    entry1_rst <= (reset | (send_by_pcx & (~entry1_en)))
    entry1_en <= ((entry0_full & send_to_pcx) & (~(send_by_pcx & (~entry1_full))))
    entry1_din <= entry1_en
    qwrite <= (~entry1_full)
    sel_qentry0 <= ((~entry0_full) & (~send_to_pcx))
    rstff_si <= lit(0, width: 1)
    qstate_entry0_se <= lit(0, width: 1)
    qstate_entry0_si <= lit(0, width: 1)
    qstate_entry1_se <= lit(0, width: 1)
    qstate_entry1_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

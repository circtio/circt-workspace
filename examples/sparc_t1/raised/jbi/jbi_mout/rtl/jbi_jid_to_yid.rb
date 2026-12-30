# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_jid_to_yid.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_jid_to_yid.v:56 (fixed configuration)
class JbiJidToYid < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_jid_to_yid"
  end

  output :trans_yid0, width: 10
  output :trans_valid0
  output :trans_yid1, width: 10
  output :trans_valid1
  output :alloc_stall
  output :alloc_jid, width: 4
  input :trans_jid0, width: 4
  input :trans_jid1, width: 4
  input :alloc
  input :alloc_yid, width: 10
  input :free0
  input :free_jid0, width: 4
  input :free1
  input :free_jid1, width: 4
  input :clk
  input :rst_l

  wire :jid_is_avail

  instance :jid_to_yid_table, JbiJidToYidTable
  port [:jid_to_yid_table, :trans_yid0] => :trans_yid0
  port [:jid_to_yid_table, :trans_yid1] => :trans_yid1
  port :trans_jid0 => [:jid_to_yid_table, :trans_jid0]
  port :trans_jid1 => [:jid_to_yid_table, :trans_jid1]
  port :alloc => [:jid_to_yid_table, :alloc]
  port :alloc_jid => [:jid_to_yid_table, :alloc_jid]
  port :alloc_yid => [:jid_to_yid_table, :alloc_yid]
  port :clk => [:jid_to_yid_table, :clk]
  port :rst_l => [:jid_to_yid_table, :rst_l]

  instance :jid_to_yid_pool, JbiJidToYidPool
  port [:jid_to_yid_pool, :jid_is_avail] => :jid_is_avail
  port [:jid_to_yid_pool, :jid] => :alloc_jid
  port [:jid_to_yid_pool, :trans_valid0] => :trans_valid0
  port [:jid_to_yid_pool, :trans_valid1] => :trans_valid1
  port :alloc => [:jid_to_yid_pool, :remove]
  port :free0 => [:jid_to_yid_pool, :add0]
  port :free_jid0 => [:jid_to_yid_pool, :add_jid0]
  port :free1 => [:jid_to_yid_pool, :add1]
  port :free_jid1 => [:jid_to_yid_pool, :add_jid1]
  port :trans_jid0 => [:jid_to_yid_pool, :trans_jid0]
  port :trans_jid1 => [:jid_to_yid_pool, :trans_jid1]
  port :clk => [:jid_to_yid_pool, :clk]
  port :rst_l => [:jid_to_yid_pool, :rst_l]

  behavior do
    alloc_stall <= (~jid_is_avail)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: synchronizer_asr.v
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

# design/sys/iop/common/rtl/synchronizer_asr.v:21 (fixed configuration)
class SynchronizerAsr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "synchronizer_asr"
  end

  output :sync_out
  output :so
  input :async_in
  input :gclk
  input :rclk
  input :arst_l
  input :si
  input :se

  wire :pre_sync_out
  wire :so_rptr
  wire :so_lockup
  wire :repeater_s_l
  wire :syncff_s_l

  instance :repeater, BwU1Soffasr2x
  port [:repeater, :q] => :pre_sync_out
  port [:repeater, :so] => :so_rptr
  port :gclk => [:repeater, :ck]
  port :async_in => [:repeater, :d]
  port :arst_l => [:repeater, :r_l]
  port :repeater_s_l => [:repeater, :s_l]
  port :se => [:repeater, :se]
  port :si => [:repeater, :sd]

  instance :lockup, BwU1Scanl2x
  port [:lockup, :so] => :so_lockup
  port :so_rptr => [:lockup, :sd]
  port :gclk => [:lockup, :ck]

  instance :syncff, BwU1Soffasr2x
  port [:syncff, :q] => :sync_out
  port [:syncff, :so] => :so
  port :rclk => [:syncff, :ck]
  port :pre_sync_out => [:syncff, :d]
  port :arst_l => [:syncff, :r_l]
  port :syncff_s_l => [:syncff, :s_l]
  port :se => [:syncff, :se]
  port :so_lockup => [:syncff, :sd]

  behavior do
    repeater_s_l <= lit(1, width: 1)
    syncff_s_l <= lit(1, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_rrobin_picker2.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_rrobin_picker2.v:36 (fixed configuration)
class LsuRrobinPicker2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_rrobin_picker2"
  end

  output :so
  output :pick_one_hot, width: 4
  input :rclk
  input :grst_l
  input :arst_l
  input :si
  input :se
  input :events, width: 4
  input :events_picked, width: 4
  input :thread_force, width: 4

  wire :clk
  wire :reset
  wire :dbb_reset_l
  wire :thread_force_pe_mask, width: 4
  wire :pick_thread_force_1hot, width: 4
  wire :thread_force_events_sel
  wire :pick_rrobin_1hot, width: 4
  wire :pick_rev_rrobin_1hot, width: 4
  wire :pick_rrobin_1hot_mx, width: 4
  wire :events_pick_dir_d1
  wire :events_pick_dir
  wire :pick_rrobin_status_or_one_hot, width: 4
  wire :pick_rrobin_din, width: 4
  wire :pick_rrobin, width: 4
  wire :pick_rrobin_reset
  wire :pick_rrobin_dir_upd
  wire :pick_rrobin_events, width: 4
  wire :rstff_si
  wire :ff_pick_rrobin_q, width: 4
  wire :ff_pick_rrobin_se
  wire :ff_pick_rrobin_si, width: 4
  wire :ff_events_pick_dir_se
  wire :ff_events_pick_dir_si
  wire :pick_thread_force_1hot_0_0
  wire :pick_thread_force_1hot_1_1
  wire :pick_thread_force_1hot_2_2
  wire :pick_thread_force_1hot_3_3
  wire :pick_rrobin_1hot_0_0
  wire :pick_rrobin_1hot_1_1
  wire :pick_rrobin_1hot_2_2
  wire :pick_rrobin_1hot_3_3
  wire :pick_rev_rrobin_1hot_0_0
  wire :pick_rev_rrobin_1hot_1_1
  wire :pick_rev_rrobin_1hot_2_2
  wire :pick_rev_rrobin_1hot_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :ff_pick_rrobin, DffS73, SIZE: 4
  port :pick_rrobin_din => [:ff_pick_rrobin, :din]
  port :clk => [:ff_pick_rrobin, :clk]
  port [:ff_pick_rrobin, :q] => :ff_pick_rrobin_q
  port :ff_pick_rrobin_se => [:ff_pick_rrobin, :se]
  port :ff_pick_rrobin_si => [:ff_pick_rrobin, :si]

  instance :ff_events_pick_dir, DffS0, SIZE: 1
  port :events_pick_dir => [:ff_events_pick_dir, :din]
  port :clk => [:ff_events_pick_dir, :clk]
  port [:ff_events_pick_dir, :q] => :events_pick_dir_d1
  port :ff_events_pick_dir_se => [:ff_events_pick_dir, :se]
  port :ff_events_pick_dir_si => [:ff_events_pick_dir, :si]

  behavior do
    reset <= (~dbb_reset_l)
    clk <= rclk
    thread_force_events_sel <= reduce_or((events & thread_force))
    thread_force_pe_mask <= (events & thread_force)
    pick_rrobin_events <= (events & (~pick_rrobin))
    pick_rrobin_1hot_mx <= (pick_rev_rrobin_1hot | pick_rrobin_1hot)
    pick_one_hot <= mux(thread_force_events_sel, pick_thread_force_1hot, pick_rrobin_1hot_mx)
    pick_rrobin_status_or_one_hot <= (pick_rrobin | events_picked)
    pick_rrobin_reset <= (reset | (~reduce_or((events & (~pick_rrobin_status_or_one_hot)))))
    pick_rrobin_dir_upd <= (reduce_or(events) & (~reduce_or((events & (~pick_rrobin_status_or_one_hot)))))
    pick_rrobin_din <= (pick_rrobin_status_or_one_hot & (~pick_rrobin_reset.replicate(4)))
    events_pick_dir <= ((~reset) & (((~pick_rrobin_dir_upd) & events_pick_dir_d1) | (pick_rrobin_dir_upd & (~events_pick_dir_d1))))
    rstff_si <= lit(0, width: 1)
    pick_rrobin <= ff_pick_rrobin_q
    ff_pick_rrobin_se <= lit(0, width: 1)
    ff_pick_rrobin_si <= lit(0, width: 4)
    ff_events_pick_dir_se <= lit(0, width: 1)
    ff_events_pick_dir_si <= lit(0, width: 1)
    pick_thread_force_1hot_0_0 <= thread_force_pe_mask[0]
    pick_thread_force_1hot_1_1 <= (thread_force_pe_mask[1] & (~thread_force_pe_mask[0]))
    pick_thread_force_1hot_2_2 <= (thread_force_pe_mask[2] & (~reduce_or(thread_force_pe_mask[1..0])))
    pick_thread_force_1hot_3_3 <= (thread_force_pe_mask[3] & (~reduce_or(thread_force_pe_mask[2..0])))
    pick_thread_force_1hot <= cat(
      pick_thread_force_1hot_3_3, pick_thread_force_1hot_2_2, pick_thread_force_1hot_1_1,
      pick_thread_force_1hot_0_0
    )
    pick_rrobin_1hot_0_0 <= ((~events_pick_dir_d1) & pick_rrobin_events[0])
    pick_rrobin_1hot_1_1 <= (((~events_pick_dir_d1) & pick_rrobin_events[1]) & (~pick_rrobin_events[0]))
    pick_rrobin_1hot_2_2 <= (((~events_pick_dir_d1) & pick_rrobin_events[2]) & (~reduce_or(pick_rrobin_events[1..0])))
    pick_rrobin_1hot_3_3 <= (((~events_pick_dir_d1) & pick_rrobin_events[3]) & (~reduce_or(pick_rrobin_events[2..0])))
    pick_rrobin_1hot <= cat(pick_rrobin_1hot_3_3, pick_rrobin_1hot_2_2, pick_rrobin_1hot_1_1, pick_rrobin_1hot_0_0)
    pick_rev_rrobin_1hot_0_0 <= ((events_pick_dir_d1 & pick_rrobin_events[0]) & (~reduce_or(pick_rrobin_events[3..1])))
    pick_rev_rrobin_1hot_1_1 <= ((events_pick_dir_d1 & pick_rrobin_events[1]) & (~reduce_or(pick_rrobin_events[3..2])))
    pick_rev_rrobin_1hot_2_2 <= ((events_pick_dir_d1 & pick_rrobin_events[2]) & (~reduce_or(pick_rrobin_events[3])))
    pick_rev_rrobin_1hot_3_3 <= (events_pick_dir_d1 & pick_rrobin_events[3])
    pick_rev_rrobin_1hot <= cat(
      pick_rev_rrobin_1hot_3_3, pick_rev_rrobin_1hot_2_2, pick_rev_rrobin_1hot_1_1,
      pick_rev_rrobin_1hot_0_0
    )
    so <= lit(0, width: 1)
  end
end

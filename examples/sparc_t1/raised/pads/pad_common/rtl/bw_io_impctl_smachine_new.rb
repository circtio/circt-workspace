# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_smachine_new.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_impctl_smachine_new.v:21 (fixed configuration)
class BwIoImpctlSmachineNew < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_smachine_new"
  end

  output :z_post, width: 8
  output :deltabit
  input :ctu_io_sscan_se
  input :updclk
  input :we_csr
  input :l2clk
  input :ctu_io_sscan_in
  input :from_csr, width: 8
  input :above
  input :bypass
  input :config_pmos
  input :global_reset_n
  input :hard_reset_n
  input :ctu_global_snap
  input :sclk
  input :avgcntr_rst
  output :so
  input :se
  input :si_l
  output :io_ctu_sscan_out
  input :tclk
  input :ctu_io_sscan_update
  input :clk_en_l
  output :to_csr, width: 8
  output :d, width: 8

  wire :sz, width: 8
  wire :adv_sgn
  wire :scan_n
  wire :freeze
  wire :se_l
  wire :l1clk0
  wire :l1clk1
  wire :l1clk2
  wire :so_l
  wire :net064
  wire :net066
  wire :net068
  wire :net58
  wire :net077
  wire :I179_sz, width: 8
  wire :I208_to_csr, width: 8
  wire :I208_z_post, width: 8
  wire :I208_d, width: 8

  instance :I179, BwIoImpctlClnew
  port :ctu_io_sscan_update => [:I179, :ctu_io_sscan_update]
  port [:I179, :ctu_io_sscan_out] => :io_ctu_sscan_out
  port :l1clk2 => [:I179, :clk]
  port :net58 => [:I179, :si]
  port [:I179, :so] => :so
  port :ctu_global_snap => [:I179, :ctu_global_snap]
  port :ctu_io_sscan_se => [:I179, :ctu_io_sscan_se]
  port [:I179, :sz] => :I179_sz
  port :tclk => [:I179, :tclk]
  port :to_csr => [:I179, :z]
  port [:I179, :snap_enable] => :net077
  port :se => [:I179, :se]
  port [:I179, :freeze] => :freeze
  port :hard_reset_n => [:I179, :hard_reset_n]
  port :ctu_io_sscan_in => [:I179, :ctu_io_sscan_in]

  instance :I30, BwU1Ckenbuf4p5x
  port [:I30, :clk] => :l1clk0
  port :l2clk => [:I30, :rclk]
  port :clk_en_l => [:I30, :en_l]
  port :se_l => [:I30, :tm_l]

  instance :I208, BwIoImpctlClsm
  port :l1clk1 => [:I208, :clk]
  port [:I208, :deltabit] => :deltabit
  port :sz => [:I208, :sz]
  port [:I208, :to_csr] => :I208_to_csr
  port [:I208, :z_post] => :I208_z_post
  port :we_csr => [:I208, :we_csr]
  port :from_csr => [:I208, :from_csr]
  port [:I208, :d] => :I208_d
  port :ctu_io_sscan_update => [:I208, :synced_upd_imped]
  port :updclk => [:I208, :updclk]
  port :hard_reset_n => [:I208, :hard_reset_n]
  port :adv_sgn => [:I208, :adv_sgn]
  port :scan_n => [:I208, :si_l]
  port :config_pmos => [:I208, :config_pmos]
  port :se => [:I208, :se]
  port :freeze => [:I208, :freeze]
  port [:I208, :so_l] => :so_l
  port :above => [:I208, :above]
  port :bypass => [:I208, :bypass]
  port :global_reset_n => [:I208, :global_reset_n]

  instance :I209, BwIoImpctlAvgcnt
  port [:I209, :adv_sgn] => :adv_sgn
  port [:I209, :so_i] => :scan_n
  port :above => [:I209, :above]
  port :sclk => [:I209, :sclk]
  port :avgcntr_rst => [:I209, :avgcntr_rst]
  port :se => [:I209, :se]
  port :si_l => [:I209, :si_l]
  port :global_reset_n => [:I209, :global_reset_n]
  port :l1clk0 => [:I209, :l2clk]

  instance :I210, BwU1Ckenbuf4p5x
  port [:I210, :clk] => :l1clk1
  port :l2clk => [:I210, :rclk]
  port :clk_en_l => [:I210, :en_l]
  port :se_l => [:I210, :tm_l]

  instance :I213, BwU1Ckenbuf6x
  port [:I213, :clk] => :l1clk2
  port :l2clk => [:I213, :rclk]
  port :clk_en_l => [:I213, :en_l]
  port :se_l => [:I213, :tm_l]

  instance :I218, BwU1Inv8x
  port [:I218, :z] => :net58
  port :so_l => [:I218, :a]

  instance :I219, BwU1Inv8x
  port [:I219, :z] => :se_l
  port :se => [:I219, :a]

  instance :I220, BwU1Inv8x
  port [:I220, :z] => :net064
  port :l1clk0 => [:I220, :a]

  instance :I221, BwU1Inv8x
  port [:I221, :z] => :net066
  port :l1clk1 => [:I221, :a]

  instance :I222, BwU1Inv8x
  port [:I222, :z] => :net068
  port :l1clk2 => [:I222, :a]

  behavior do
    sz <= self.I179_sz
    to_csr <= self.I208_to_csr
    z_post <= self.I208_z_post
    d <= self.I208_d
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_dtl_impctl_pullup.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_dtl_impctl_pullup.v:22 (fixed configuration)
class BwDtlImpctlPullup < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_dtl_impctl_pullup"
  end

  input :rclk
  input :ctu_io_sscan_update
  input :ctu_global_snap
  input :tclk
  input :ctu_io_sscan_se
  input :si
  input :we_csr
  input :from_csr, width: 8
  input :se
  input :ctu_io_sscan_in
  input :hard_reset_n
  input :clk_dis_l
  input :vddo
  output :z, width: 8
  output :to_csr, width: 8
  output :so_l
  output :imped_shadow_so
  output :deltabit
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid

  wire :pad
  wire :vdd
  wire :z_post, width: 8
  wire :d, width: 8
  wire :net097, width: 8
  wire :net47, width: 8
  wire :net054, width: 8
  wire :clk
  wire :above
  wire :global_reset_n
  wire :sodr_l
  wire :bypass
  wire :updclk
  wire :sos
  wire :net0110
  wire :clk_en_l
  wire :net081
  wire :sclk
  wire :avgcntr_rst
  wire :I44_0__z
  wire :I44_0__a
  wire :I43_2__z
  wire :I43_2__a
  wire :I28_1__z
  wire :I28_1__a
  wire :I29_7__z
  wire :I29_7__a
  wire :I44_1__z
  wire :I44_1__a
  wire :I43_3__z
  wire :I43_3__a
  wire :I28_2__z
  wire :I28_2__a
  wire :I29_0__z
  wire :I29_0__a
  wire :I241_cbu, width: 8
  wire :I44_2__z
  wire :I44_2__a
  wire :I43_4__z
  wire :I43_4__a
  wire :I28_3__z
  wire :I28_3__a
  wire :I29_1__z
  wire :I29_1__a
  wire :I44_3__z
  wire :I44_3__a
  wire :I43_5__z
  wire :I43_5__a
  wire :I28_4__z
  wire :I28_4__a
  wire :I29_2__z
  wire :I29_2__a
  wire :I44_4__z
  wire :I44_4__a
  wire :I43_6__z
  wire :I43_6__a
  wire :I28_5__z
  wire :I28_5__a
  wire :I29_3__z
  wire :I29_3__a
  wire :I23_z_post, width: 8
  wire :I23_to_csr, width: 8
  wire :I23_d, width: 8
  wire :I44_5__z
  wire :I44_5__a
  wire :I43_7__z
  wire :I43_7__a
  wire :I28_6__z
  wire :I28_6__a
  wire :I29_4__z
  wire :I29_4__a
  wire :I43_0__z
  wire :I43_0__a
  wire :I44_6__z
  wire :I44_6__a
  wire :I28_7__z
  wire :I28_7__a
  wire :I29_5__z
  wire :I29_5__a
  wire :I43_1__z
  wire :I43_1__a
  wire :I44_7__z
  wire :I44_7__a
  wire :I28_0__z
  wire :I28_0__a
  wire :I29_6__z
  wire :I29_6__a

  instance :I44_0_, BwU1Inv5x
  port [:I44_0_, :z] => :I44_0__z
  port :I44_0__a => [:I44_0_, :a]

  instance :I43_2_, BwU1Inv5x
  port [:I43_2_, :z] => :I43_2__z
  port :I43_2__a => [:I43_2_, :a]

  instance :I28_1_, BwU1Inv4x
  port [:I28_1_, :z] => :I28_1__z
  port :I28_1__a => [:I28_1_, :a]

  instance :I29_7_, BwU1Inv10x
  port [:I29_7_, :z] => :I29_7__z
  port :I29_7__a => [:I29_7_, :a]

  instance :I44_1_, BwU1Inv5x
  port [:I44_1_, :z] => :I44_1__z
  port :I44_1__a => [:I44_1_, :a]

  instance :I43_3_, BwU1Inv5x
  port [:I43_3_, :z] => :I43_3__z
  port :I43_3__a => [:I43_3_, :a]

  instance :I28_2_, BwU1Inv4x
  port [:I28_2_, :z] => :I28_2__z
  port :I28_2__a => [:I28_2_, :a]

  instance :I29_0_, BwU1Inv10x
  port [:I29_0_, :z] => :I29_0__z
  port :I29_0__a => [:I29_0_, :a]

  instance :I241, BwIoImpctlDtlUprcn
  port :net081 => [:I241, :si_l]
  port [:I241, :so_l] => :sodr_l
  port :pad => [:I241, :pad_in]
  port [:I241, :pad_out] => :pad_out
  port [:I241, :pad_oe] => :pad_oe
  port [:I241, :pad_invalid] => :pad_invalid
  port :sclk => [:I241, :sclk]
  port :vddo => [:I241, :vddo]
  port :I241_cbu => [:I241, :cbu]
  port [:I241, :above] => :above
  port :clk => [:I241, :clk]
  port :se => [:I241, :se]
  port :global_reset_n => [:I241, :global_reset_n]

  instance :I44_2_, BwU1Inv5x
  port [:I44_2_, :z] => :I44_2__z
  port :I44_2__a => [:I44_2_, :a]

  instance :I43_4_, BwU1Inv5x
  port [:I43_4_, :z] => :I43_4__z
  port :I43_4__a => [:I43_4_, :a]

  instance :I28_3_, BwU1Inv4x
  port [:I28_3_, :z] => :I28_3__z
  port :I28_3__a => [:I28_3_, :a]

  instance :I29_1_, BwU1Inv10x
  port [:I29_1_, :z] => :I29_1__z
  port :I29_1__a => [:I29_1_, :a]

  instance :I44_3_, BwU1Inv5x
  port [:I44_3_, :z] => :I44_3__z
  port :I44_3__a => [:I44_3_, :a]

  instance :I43_5_, BwU1Inv5x
  port [:I43_5_, :z] => :I43_5__z
  port :I43_5__a => [:I43_5_, :a]

  instance :I28_4_, BwU1Inv4x
  port [:I28_4_, :z] => :I28_4__z
  port :I28_4__a => [:I28_4_, :a]

  instance :I29_2_, BwU1Inv10x
  port [:I29_2_, :z] => :I29_2__z
  port :I29_2__a => [:I29_2_, :a]

  instance :I44_4_, BwU1Inv5x
  port [:I44_4_, :z] => :I44_4__z
  port :I44_4__a => [:I44_4_, :a]

  instance :I43_6_, BwU1Inv5x
  port [:I43_6_, :z] => :I43_6__z
  port :I43_6__a => [:I43_6_, :a]

  instance :I28_5_, BwU1Inv4x
  port [:I28_5_, :z] => :I28_5__z
  port :I28_5__a => [:I28_5_, :a]

  instance :I29_3_, BwU1Inv10x
  port [:I29_3_, :z] => :I29_3__z
  port :I29_3__a => [:I29_3_, :a]

  instance :I23, BwIoImpctlSmachineNew
  port [:I23, :z_post] => :I23_z_post
  port [:I23, :deltabit] => :deltabit
  port :ctu_io_sscan_se => [:I23, :ctu_io_sscan_se]
  port :updclk => [:I23, :updclk]
  port :we_csr => [:I23, :we_csr]
  port :rclk => [:I23, :l2clk]
  port :ctu_io_sscan_in => [:I23, :ctu_io_sscan_in]
  port :from_csr => [:I23, :from_csr]
  port :above => [:I23, :above]
  port :bypass => [:I23, :bypass]
  port :vdd => [:I23, :config_pmos]
  port :global_reset_n => [:I23, :global_reset_n]
  port :hard_reset_n => [:I23, :hard_reset_n]
  port :ctu_global_snap => [:I23, :ctu_global_snap]
  port :sclk => [:I23, :sclk]
  port :avgcntr_rst => [:I23, :avgcntr_rst]
  port [:I23, :so] => :sos
  port :se => [:I23, :se]
  port :sodr_l => [:I23, :si_l]
  port [:I23, :io_ctu_sscan_out] => :imped_shadow_so
  port :tclk => [:I23, :tclk]
  port :ctu_io_sscan_update => [:I23, :ctu_io_sscan_update]
  port :clk_en_l => [:I23, :clk_en_l]
  port [:I23, :to_csr] => :I23_to_csr
  port [:I23, :d] => :I23_d

  instance :I24, BwIoImpctlDtlClkgen
  port :se => [:I24, :se]
  port [:I24, :updclk] => :updclk
  port :clk => [:I24, :clk]
  port [:I24, :so_l] => :so_l
  port :sos => [:I24, :si_l]
  port :ctu_io_sscan_update => [:I24, :synced_upd_imped]
  port [:I24, :avgcntr_rst] => :avgcntr_rst
  port [:I24, :bypass] => :bypass
  port [:I24, :global_reset_n] => :global_reset_n
  port :hard_reset_n => [:I24, :hard_reset_n]
  port [:I24, :sclk] => :sclk
  port :vdd => [:I24, :reset_l]

  instance :I44_5_, BwU1Inv5x
  port [:I44_5_, :z] => :I44_5__z
  port :I44_5__a => [:I44_5_, :a]

  instance :I43_7_, BwU1Inv5x
  port [:I43_7_, :z] => :I43_7__z
  port :I43_7__a => [:I43_7_, :a]

  instance :I28_6_, BwU1Inv4x
  port [:I28_6_, :z] => :I28_6__z
  port :I28_6__a => [:I28_6_, :a]

  instance :I29_4_, BwU1Inv10x
  port [:I29_4_, :z] => :I29_4__z
  port :I29_4__a => [:I29_4_, :a]

  instance :I30, BwU1Ckenbuf14x
  port [:I30, :clk] => :clk
  port :rclk => [:I30, :rclk]
  port :clk_en_l => [:I30, :en_l]
  port :net0110 => [:I30, :tm_l]

  instance :I34, BwU1Inv10x
  port [:I34, :z] => :clk_en_l
  port :clk_dis_l => [:I34, :a]

  instance :I43_0_, BwU1Inv5x
  port [:I43_0_, :z] => :I43_0__z
  port :I43_0__a => [:I43_0_, :a]

  instance :I44_6_, BwU1Inv5x
  port [:I44_6_, :z] => :I44_6__z
  port :I44_6__a => [:I44_6_, :a]

  instance :I28_7_, BwU1Inv4x
  port [:I28_7_, :z] => :I28_7__z
  port :I28_7__a => [:I28_7_, :a]

  instance :I29_5_, BwU1Inv10x
  port [:I29_5_, :z] => :I29_5__z
  port :I29_5__a => [:I29_5_, :a]

  instance :I41, BwU1Inv8x
  port [:I41, :z] => :net081
  port :si => [:I41, :a]

  instance :I42, BwU1Inv4x
  port [:I42, :z] => :net0110
  port :se => [:I42, :a]

  instance :I43_1_, BwU1Inv5x
  port [:I43_1_, :z] => :I43_1__z
  port :I43_1__a => [:I43_1_, :a]

  instance :I44_7_, BwU1Inv5x
  port [:I44_7_, :z] => :I44_7__z
  port :I44_7__a => [:I44_7_, :a]

  instance :I28_0_, BwU1Inv4x
  port [:I28_0_, :z] => :I28_0__z
  port :I28_0__a => [:I28_0_, :a]

  instance :I29_6_, BwU1Inv10x
  port [:I29_6_, :z] => :I29_6__z
  port :I29_6__a => [:I29_6_, :a]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    self.I44_0__a <= d[7]
    self.I43_2__a <= self.I44_2__z
    self.I28_1__a <= z_post[6]
    self.I29_7__a <= self.I28_7__z
    self.I44_1__a <= d[6]
    self.I43_3__a <= self.I44_3__z
    self.I28_2__a <= z_post[5]
    self.I29_0__a <= self.I28_0__z
    self.I241_cbu <= cat(
      self.I43_7__z, self.I43_6__z, self.I43_5__z, self.I43_4__z, self.I43_3__z, self.I43_2__z,
      self.I43_1__z, self.I43_0__z
    )
    self.I44_2__a <= d[5]
    self.I43_4__a <= self.I44_4__z
    self.I28_3__a <= z_post[4]
    self.I29_1__a <= self.I28_1__z
    self.I44_3__a <= d[4]
    self.I43_5__a <= self.I44_5__z
    self.I28_4__a <= z_post[3]
    self.I29_2__a <= self.I28_2__z
    self.I44_4__a <= d[3]
    self.I43_6__a <= self.I44_6__z
    self.I28_5__a <= z_post[2]
    self.I29_3__a <= self.I28_3__z
    z_post <= self.I23_z_post
    to_csr <= self.I23_to_csr
    d <= self.I23_d
    self.I44_5__a <= d[2]
    self.I43_7__a <= self.I44_7__z
    self.I28_6__a <= z_post[1]
    self.I29_4__a <= self.I28_4__z
    self.I43_0__a <= self.I44_0__z
    self.I44_6__a <= d[1]
    self.I28_7__a <= z_post[0]
    self.I29_5__a <= self.I28_5__z
    self.I43_1__a <= self.I44_1__z
    self.I44_7__a <= d[0]
    self.I28_0__a <= z_post[7]
    self.I29_6__a <= self.I28_6__z
    net054 <= cat(
      self.I44_0__z, self.I44_1__z, self.I44_2__z, self.I44_3__z, self.I44_4__z, self.I44_5__z,
      self.I44_6__z, self.I44_7__z
    )
    net097 <= cat(
      self.I43_0__z, self.I43_1__z, self.I43_2__z, self.I43_3__z, self.I43_4__z, self.I43_5__z,
      self.I43_6__z, self.I43_7__z
    )
    net47 <= cat(
      self.I28_0__z, self.I28_1__z, self.I28_2__z, self.I28_3__z, self.I28_4__z, self.I28_5__z,
      self.I28_6__z, self.I28_7__z
    )
    z <= cat(
      self.I29_7__z, self.I29_6__z, self.I29_5__z, self.I29_4__z, self.I29_3__z, self.I29_2__z,
      self.I29_1__z, self.I29_0__z
    )
  end
end

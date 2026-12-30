# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_impctl_pulldown.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_impctl_pulldown.v:22 (fixed configuration)
class BwIoDdrImpctlPulldown < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_impctl_pulldown"
  end

  input :tclk
  input :ctu_global_snap
  input :ctu_io_sscan_in
  input :ctu_io_sscan_se
  input :ctu_io_sscan_update
  output :ctu_io_sscan_out
  input :rclk
  output :z, width: 8
  output :deltabit
  input :hard_reset_n
  input :clk_dis_l
  input :from_csr, width: 8
  input :we_csr
  input :si
  input :se
  input :vdd18
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  output :to_csr, width: 8
  output :so

  wire :pad
  wire :vdd
  wire :vss
  wire :z_post, width: 8
  wire :d, width: 8
  wire :net67, width: 8
  wire :clk
  wire :net087
  wire :above
  wire :global_reset_n
  wire :sodr_l
  wire :sodr
  wire :sos_l
  wire :bypass
  wire :oe_out
  wire :net057
  wire :updclk
  wire :clk_en_l
  wire :sclk
  wire :net083
  wire :avgcntr_rst
  wire :net077
  wire :I28_1__z
  wire :I28_1__a
  wire :I28_1__b
  wire :I29_7__z
  wire :I29_7__a
  wire :I29_0__z
  wire :I29_0__a
  wire :I28_2__z
  wire :I28_2__a
  wire :I28_2__b
  wire :I29_1__z
  wire :I29_1__a
  wire :I28_3__z
  wire :I28_3__a
  wire :I28_3__b
  wire :I29_2__z
  wire :I29_2__a
  wire :I28_4__z
  wire :I28_4__a
  wire :I28_4__b
  wire :I29_3__z
  wire :I29_3__a
  wire :I28_5__z
  wire :I28_5__a
  wire :I28_5__b
  wire :I29_4__z
  wire :I29_4__a
  wire :I28_6__z
  wire :I28_6__a
  wire :I28_6__b
  wire :I33_z_post, width: 8
  wire :I33_to_csr, width: 8
  wire :I33_d, width: 8
  wire :I29_5__z
  wire :I29_5__a
  wire :I28_7__z
  wire :I28_7__a
  wire :I28_0__z
  wire :I28_0__a
  wire :I28_0__b
  wire :I29_6__z
  wire :I29_6__a

  instance :I28_1_, BwU1Nand24x
  port [:I28_1_, :z] => :I28_1__z
  port :I28_1__a => [:I28_1_, :a]
  port :I28_1__b => [:I28_1_, :b]

  instance :I29_7_, BwU1Inv10x
  port [:I29_7_, :z] => :I29_7__z
  port :I29_7__a => [:I29_7_, :a]

  instance :I29_0_, BwU1Inv10x
  port [:I29_0_, :z] => :I29_0__z
  port :I29_0__a => [:I29_0_, :a]

  instance :I28_2_, BwU1Nand24x
  port [:I28_2_, :z] => :I28_2__z
  port :I28_2__a => [:I28_2_, :a]
  port :I28_2__b => [:I28_2_, :b]

  instance :I241, BwIoImpctlDdrDnrcn
  port :si => [:I241, :si]
  port :vdd18 => [:I241, :vdd18]
  port :d => [:I241, :cbd]
  port [:I241, :so] => :sodr
  port :pad => [:I241, :pad_in]
  port [:I241, :pad_out] => :pad_out
  port [:I241, :pad_oe] => :pad_oe
  port [:I241, :pad_invalid] => :pad_invalid
  port :sclk => [:I241, :sclk]
  port :oe_out => [:I241, :oe]
  port [:I241, :above] => :above
  port :clk => [:I241, :clk]
  port :se => [:I241, :se]
  port :global_reset_n => [:I241, :global_reset_n]

  instance :I29_1_, BwU1Inv10x
  port [:I29_1_, :z] => :I29_1__z
  port :I29_1__a => [:I29_1_, :a]

  instance :I28_3_, BwU1Nand24x
  port [:I28_3_, :z] => :I28_3__z
  port :I28_3__a => [:I28_3_, :a]
  port :I28_3__b => [:I28_3_, :b]

  instance :I29_2_, BwU1Inv10x
  port [:I29_2_, :z] => :I29_2__z
  port :I29_2__a => [:I29_2_, :a]

  instance :I28_4_, BwU1Nand24x
  port [:I28_4_, :z] => :I28_4__z
  port :I28_4__a => [:I28_4_, :a]
  port :I28_4__b => [:I28_4_, :b]

  instance :I29_3_, BwU1Inv10x
  port [:I29_3_, :z] => :I29_3__z
  port :I29_3__a => [:I29_3_, :a]

  instance :I28_5_, BwU1Nand24x
  port [:I28_5_, :z] => :I28_5__z
  port :I28_5__a => [:I28_5_, :a]
  port :I28_5__b => [:I28_5_, :b]

  instance :I21, BwU1Inv8x
  port [:I21, :z] => :so
  port :net083 => [:I21, :a]

  instance :I24, BwIoImpctlClkgen
  port :se => [:I24, :se]
  port [:I24, :oe_out] => :oe_out
  port [:I24, :updclk] => :updclk
  port [:I24, :so_l] => :net083
  port :sos_l => [:I24, :si_l]
  port :ctu_io_sscan_update => [:I24, :synced_upd_imped]
  port [:I24, :bypass] => :bypass
  port [:I24, :global_reset_n] => :global_reset_n
  port :clk => [:I24, :clk]
  port :hard_reset_n => [:I24, :hard_reset_n]
  port [:I24, :sclk] => :sclk
  port :vdd => [:I24, :reset_l]
  port [:I24, :avgcntr_rst] => :avgcntr_rst

  instance :I29_4_, BwU1Inv10x
  port [:I29_4_, :z] => :I29_4__z
  port :I29_4__a => [:I29_4_, :a]

  instance :I28_6_, BwU1Nand24x
  port [:I28_6_, :z] => :I28_6__z
  port :I28_6__a => [:I28_6_, :a]
  port :I28_6__b => [:I28_6_, :b]

  instance :I30, BwU1Ckenbuf6x
  port [:I30, :clk] => :clk
  port :rclk => [:I30, :rclk]
  port :clk_en_l => [:I30, :en_l]
  port :net087 => [:I30, :tm_l]

  instance :I32, BwU1Inv4x
  port [:I32, :z] => :sodr_l
  port :sodr => [:I32, :a]

  instance :I33, BwIoImpctlSmachineNew
  port [:I33, :z_post] => :I33_z_post
  port [:I33, :deltabit] => :deltabit
  port :ctu_io_sscan_se => [:I33, :ctu_io_sscan_se]
  port :updclk => [:I33, :updclk]
  port :we_csr => [:I33, :we_csr]
  port :rclk => [:I33, :l2clk]
  port :ctu_io_sscan_in => [:I33, :ctu_io_sscan_in]
  port :from_csr => [:I33, :from_csr]
  port :above => [:I33, :above]
  port :bypass => [:I33, :bypass]
  port :vss => [:I33, :config_pmos]
  port :global_reset_n => [:I33, :global_reset_n]
  port :hard_reset_n => [:I33, :hard_reset_n]
  port :ctu_global_snap => [:I33, :ctu_global_snap]
  port :sclk => [:I33, :sclk]
  port :avgcntr_rst => [:I33, :avgcntr_rst]
  port [:I33, :so] => :net057
  port :se => [:I33, :se]
  port :sodr_l => [:I33, :si_l]
  port [:I33, :io_ctu_sscan_out] => :net077
  port :tclk => [:I33, :tclk]
  port :ctu_io_sscan_update => [:I33, :ctu_io_sscan_update]
  port :clk_en_l => [:I33, :clk_en_l]
  port [:I33, :to_csr] => :I33_to_csr
  port [:I33, :d] => :I33_d

  instance :I153, BwU1Scanl2x
  port [:I153, :so] => :ctu_io_sscan_out
  port :net077 => [:I153, :sd]
  port :tclk => [:I153, :ck]

  instance :I29_5_, BwU1Inv10x
  port [:I29_5_, :z] => :I29_5__z
  port :I29_5__a => [:I29_5_, :a]

  instance :I28_7_, BwU1Nand24x
  port [:I28_7_, :z] => :I28_7__z
  port :I28_7__a => [:I28_7_, :a]
  port :deltabit => [:I28_7_, :b]

  instance :I46, BwU1Inv10x
  port [:I46, :z] => :clk_en_l
  port :clk_dis_l => [:I46, :a]

  instance :I48, BwU1Inv4x
  port [:I48, :z] => :net087
  port :se => [:I48, :a]

  instance :I49, BwU1Inv4x
  port [:I49, :z] => :sos_l
  port :net057 => [:I49, :a]

  instance :I28_0_, BwU1Nand24x
  port [:I28_0_, :z] => :I28_0__z
  port :I28_0__a => [:I28_0_, :a]
  port :I28_0__b => [:I28_0_, :b]

  instance :I29_6_, BwU1Inv10x
  port [:I29_6_, :z] => :I29_6__z
  port :I29_6__a => [:I29_6_, :a]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I28_1__a <= z_post[1]
    self.I28_1__b <= z_post[2]
    self.I29_7__a <= self.I28_7__z
    self.I29_0__a <= self.I28_0__z
    self.I28_2__a <= z_post[2]
    self.I28_2__b <= z_post[3]
    self.I29_1__a <= self.I28_1__z
    self.I28_3__a <= z_post[3]
    self.I28_3__b <= z_post[4]
    self.I29_2__a <= self.I28_2__z
    self.I28_4__a <= z_post[4]
    self.I28_4__b <= z_post[5]
    self.I29_3__a <= self.I28_3__z
    self.I28_5__a <= z_post[5]
    self.I28_5__b <= z_post[6]
    self.I29_4__a <= self.I28_4__z
    self.I28_6__a <= z_post[6]
    self.I28_6__b <= z_post[7]
    z_post <= self.I33_z_post
    to_csr <= self.I33_to_csr
    d <= self.I33_d
    self.I29_5__a <= self.I28_5__z
    self.I28_7__a <= z_post[7]
    self.I28_0__a <= z_post[0]
    self.I28_0__b <= z_post[1]
    self.I29_6__a <= self.I28_6__z
    net67 <= cat(
      self.I28_0__z, self.I28_1__z, self.I28_2__z, self.I28_3__z, self.I28_4__z, self.I28_5__z,
      self.I28_6__z, self.I28_7__z
    )
    z <= cat(
      self.I29_7__z, self.I29_6__z, self.I29_5__z, self.I29_4__z, self.I29_3__z, self.I29_2__z,
      self.I29_1__z, self.I29_0__z
    )
  end
end

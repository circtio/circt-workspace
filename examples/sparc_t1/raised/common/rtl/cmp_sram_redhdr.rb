# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cmp_sram_redhdr.v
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

# design/sys/iop/common/rtl/cmp_sram_redhdr.v:46 (fixed configuration)
class CmpSramRedhdr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cmp_sram_redhdr"
  end

  output :fuse_ary_wren
  output :fuse_ary_rid, width: 6
  output :fuse_ary_repair_value, width: 8
  output :fuse_ary_repair_en, width: 2
  output :spc_efc_xfuse_data
  output :scanout
  input :rclk
  input :se
  input :scanin
  input :arst_l
  input :testmode_l
  input :efc_spc_fuse_clk1
  input :efc_spc_fuse_clk2
  input :efc_spc_xfuse_data
  input :efc_spc_xfuse_ashift
  input :efc_spc_xfuse_dshift
  input :ary_fuse_repair_value, width: 8
  input :ary_fuse_repair_en, width: 2

  wire :clk
  wire :int_clk1
  wire :int_clk2
  wire :int_scanout
  wire :int_scanin
  wire :addr_shft_nxt, width: 7
  wire :addr_shft_ff, width: 7
  wire :addr_shft_en
  wire :wren_bit
  wire :data_shft_nxt, width: 12
  wire :data_shft_ff, width: 12
  wire :data_shft_en
  wire :dshift_dly1_ff
  wire :dshift_dly2_ff
  wire :ashift_dly1_ff
  wire :ashift_dly2_ff
  wire :wren_ff
  wire :wren_ph1
  wire :rden_ph1
  wire :addr_shft_reg_si, width: 7
  wire :data_shft_reg_si, width: 12
  wire :ashift_dly1_reg_si
  wire :ashift_dly2_reg_si
  wire :dshift_dly1_reg_si
  wire :dshift_dly2_reg_si
  wire :wren_reg_si

  instance :so_lockup, BwU1Scanlg2x
  port [:so_lockup, :so] => :scanout
  port :int_scanout => [:so_lockup, :sd]
  port :clk => [:so_lockup, :ck]
  port :se => [:so_lockup, :se]

  instance :si_lockup, BwU1Scanlg2x
  port [:si_lockup, :so] => :int_scanin
  port :scanin => [:si_lockup, :sd]
  port :clk => [:si_lockup, :ck]
  port :se => [:si_lockup, :se]

  instance :addr_shft_reg, DffeS168, SIZE: 7
  port :addr_shft_nxt => [:addr_shft_reg, :din]
  port :addr_shft_en => [:addr_shft_reg, :en]
  port :int_clk1 => [:addr_shft_reg, :clk]
  port [:addr_shft_reg, :q] => :addr_shft_ff
  port :se => [:addr_shft_reg, :se]
  port :addr_shft_reg_si => [:addr_shft_reg, :si]

  instance :data_shft_reg, DffeS141, SIZE: 12
  port :data_shft_nxt => [:data_shft_reg, :din]
  port :data_shft_en => [:data_shft_reg, :en]
  port :int_clk1 => [:data_shft_reg, :clk]
  port [:data_shft_reg, :q] => :data_shft_ff
  port :se => [:data_shft_reg, :se]
  port :data_shft_reg_si => [:data_shft_reg, :si]

  instance :ashift_dly1_reg, DffS0, SIZE: 1
  port :efc_spc_xfuse_ashift => [:ashift_dly1_reg, :din]
  port :int_clk1 => [:ashift_dly1_reg, :clk]
  port [:ashift_dly1_reg, :q] => :ashift_dly1_ff
  port :se => [:ashift_dly1_reg, :se]
  port :ashift_dly1_reg_si => [:ashift_dly1_reg, :si]

  instance :ashift_dly2_reg, DffS0, SIZE: 1
  port :ashift_dly1_ff => [:ashift_dly2_reg, :din]
  port :int_clk1 => [:ashift_dly2_reg, :clk]
  port [:ashift_dly2_reg, :q] => :ashift_dly2_ff
  port :se => [:ashift_dly2_reg, :se]
  port :ashift_dly2_reg_si => [:ashift_dly2_reg, :si]

  instance :dshift_dly1_reg, DffrlAsync, SIZE: 1
  port :efc_spc_xfuse_dshift => [:dshift_dly1_reg, :din]
  port :int_clk1 => [:dshift_dly1_reg, :clk]
  port :arst_l => [:dshift_dly1_reg, :rst_l]
  port [:dshift_dly1_reg, :q] => :dshift_dly1_ff
  port :se => [:dshift_dly1_reg, :se]
  port :dshift_dly1_reg_si => [:dshift_dly1_reg, :si]

  instance :dshift_dly2_reg, DffrlAsync, SIZE: 1
  port :dshift_dly1_ff => [:dshift_dly2_reg, :din]
  port :int_clk1 => [:dshift_dly2_reg, :clk]
  port :arst_l => [:dshift_dly2_reg, :rst_l]
  port [:dshift_dly2_reg, :q] => :dshift_dly2_ff
  port :se => [:dshift_dly2_reg, :se]
  port :dshift_dly2_reg_si => [:dshift_dly2_reg, :si]

  instance :wren_reg, DffrlAsync, SIZE: 1
  port :wren_ph1 => [:wren_reg, :din]
  port :int_clk2 => [:wren_reg, :clk]
  port :arst_l => [:wren_reg, :rst_l]
  port [:wren_reg, :q] => :wren_ff
  port :se => [:wren_reg, :se]
  port :wren_reg_si => [:wren_reg, :si]

  behavior do
    clk <= rclk
    int_clk1 <= mux((~testmode_l), rclk, efc_spc_fuse_clk1)
    int_clk2 <= mux((~testmode_l), rclk, efc_spc_fuse_clk2)
    int_scanout <= lit(0, width: 1)
    addr_shft_en <= efc_spc_xfuse_ashift
    addr_shft_nxt <= cat(addr_shft_ff[5..0], efc_spc_xfuse_data)
    fuse_ary_rid <= addr_shft_ff[6..1]
    wren_bit <= addr_shft_ff[0]
    data_shft_en <= ((efc_spc_xfuse_dshift | dshift_dly1_ff) | rden_ph1)
    data_shft_nxt <= mux(rden_ph1, cat(ary_fuse_repair_en[1].replicate(3), ary_fuse_repair_value, ary_fuse_repair_en[0]), cat(data_shft_ff[10..0], efc_spc_xfuse_data))
    fuse_ary_repair_value <= data_shft_ff[8..1]
    fuse_ary_repair_en <= cat((data_shft_ff[11] & wren_ff), (data_shft_ff[0] & wren_ff))
    wren_ph1 <= ((dshift_dly2_ff & (~dshift_dly1_ff)) & wren_bit)
    rden_ph1 <= ((ashift_dly2_ff & (~ashift_dly1_ff)) & (~wren_bit))
    spc_efc_xfuse_data <= data_shft_ff[11]
    fuse_ary_wren <= (wren_ff & testmode_l)
    addr_shft_reg_si <= lit(0, width: 7)
    data_shft_reg_si <= lit(0, width: 12)
    ashift_dly1_reg_si <= lit(0, width: 1)
    ashift_dly2_reg_si <= lit(0, width: 1)
    dshift_dly1_reg_si <= lit(0, width: 1)
    dshift_dly2_reg_si <= lit(0, width: 1)
    wren_reg_si <= lit(0, width: 1)
  end
end

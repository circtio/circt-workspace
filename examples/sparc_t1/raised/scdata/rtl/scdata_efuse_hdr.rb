# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata_efuse_hdr.v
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

# design/sys/iop/scdata/rtl/scdata_efuse_hdr.v:21 (fixed configuration)
class ScdataEfuseHdr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata_efuse_hdr"
  end

  output :so
  output :scdata_efc_fuse_data
  output :fuse_red_data
  output :fuse_red_subbank0_dshift, width: 6
  output :fuse_red_subbank1_dshift, width: 6
  output :fuse_red_subbank2_dshift, width: 6
  output :fuse_red_subbank3_dshift, width: 6
  output :fuse_red_rid, width: 3
  output :fuse_red_read_shift
  input :rclk
  input :se
  input :si
  input :efc_scdata_fuse_clk1
  input :efc_scdata_fuse_clk2
  input :efc_scdata_fuse_ashift
  input :efc_scdata_fuse_dshift
  input :efc_scdata_fuse_data
  input :red_fuse_data
  input :arst_l
  input :testmode_l

  wire :int_clk1
  wire :int_clk2
  wire :int_scanin
  wire :addr_shft_nxt, width: 9
  wire :addr_shft_ff, width: 9
  wire :addr_shft_en
  wire :wren_bit
  wire :fuse_datain_ph1
  wire :fuse_dataout_ph2
  wire :ashft_clk1
  wire :dshift_dly1_ff
  wire :dshift_dly3_ff
  wire :wren_ph1
  wire :rden_ph1
  wire :wren0, width: 6
  wire :wren1, width: 6
  wire :wren2, width: 6
  wire :wren3, width: 6
  wire :subbank0_dshift_ff, width: 6
  wire :subbank1_dshift_ff, width: 6
  wire :subbank2_dshift_ff, width: 6
  wire :subbank3_dshift_ff, width: 6
  wire :read_shift_ff
  wire :subbank, width: 4
  wire :rid, width: 6
  wire :addr_shft_reg_si, width: 9
  wire :ashft_clk1_buf_enb_l
  wire :rid_reg_din, width: 3
  wire :rid_reg_q, width: 3
  wire :rid_reg_si, width: 3
  wire :datain_dly1_reg_si
  wire :datain_dly2_reg_si
  wire :dataout_dly1_reg_si
  wire :dataout_dly2_reg_si
  wire :dshift_dly1_reg_si
  wire :dshift_dly3_reg_si
  wire :wren0_reg_q, width: 6
  wire :wren0_reg_si, width: 6
  wire :wren1_reg_q, width: 6
  wire :wren1_reg_si, width: 6
  wire :wren2_reg_q, width: 6
  wire :wren2_reg_si, width: 6
  wire :wren3_reg_q, width: 6
  wire :wren3_reg_si, width: 6
  wire :rden_reg_si
  wire :subbank_0_0
  wire :subbank_1_1
  wire :subbank_2_2
  wire :subbank_3_3
  wire :rid_0_0
  wire :rid_1_1
  wire :rid_2_2
  wire :rid_3_3
  wire :rid_4_4
  wire :rid_5_5
  wire :wren0_0_0
  wire :wren0_1_1
  wire :wren0_2_2
  wire :wren0_3_3
  wire :wren0_4_4
  wire :wren0_5_5
  wire :wren1_0_0
  wire :wren1_1_1
  wire :wren1_2_2
  wire :wren1_3_3
  wire :wren1_4_4
  wire :wren1_5_5
  wire :wren2_0_0
  wire :wren2_1_1
  wire :wren2_2_2
  wire :wren2_3_3
  wire :wren2_4_4
  wire :wren2_5_5
  wire :wren3_0_0
  wire :wren3_1_1
  wire :wren3_2_2
  wire :wren3_3_3
  wire :wren3_4_4
  wire :wren3_5_5

  instance :si_lockup, BwU1Scanlg2x
  port [:si_lockup, :so] => :int_scanin
  port :si => [:si_lockup, :sd]
  port :rclk => [:si_lockup, :ck]
  port :se => [:si_lockup, :se]

  instance :addr_shft_reg, DffS82, SIZE: 9
  port :addr_shft_nxt => [:addr_shft_reg, :din]
  port :ashft_clk1 => [:addr_shft_reg, :clk]
  port [:addr_shft_reg, :q] => :addr_shft_ff
  port :se => [:addr_shft_reg, :se]
  port :addr_shft_reg_si => [:addr_shft_reg, :si]

  instance :ashft_clk1_buf, ClkenBuf
  port [:ashft_clk1_buf, :clk] => :ashft_clk1
  port :int_clk1 => [:ashft_clk1_buf, :rclk]
  port :ashft_clk1_buf_enb_l => [:ashft_clk1_buf, :enb_l]
  port :testmode_l => [:ashft_clk1_buf, :tmb_l]

  instance :rid_reg, DffS67, SIZE: 3
  port :rid_reg_din => [:rid_reg, :din]
  port :int_clk2 => [:rid_reg, :clk]
  port [:rid_reg, :q] => :rid_reg_q
  port :se => [:rid_reg, :se]
  port :rid_reg_si => [:rid_reg, :si]

  instance :datain_dly1_reg, DffS0, SIZE: 1
  port :efc_scdata_fuse_data => [:datain_dly1_reg, :din]
  port :int_clk1 => [:datain_dly1_reg, :clk]
  port [:datain_dly1_reg, :q] => :fuse_datain_ph1
  port :se => [:datain_dly1_reg, :se]
  port :datain_dly1_reg_si => [:datain_dly1_reg, :si]

  instance :datain_dly2_reg, DffS0, SIZE: 1
  port :fuse_datain_ph1 => [:datain_dly2_reg, :din]
  port :int_clk2 => [:datain_dly2_reg, :clk]
  port [:datain_dly2_reg, :q] => :fuse_red_data
  port :se => [:datain_dly2_reg, :se]
  port :datain_dly2_reg_si => [:datain_dly2_reg, :si]

  instance :dataout_dly1_reg, DffS0, SIZE: 1
  port :red_fuse_data => [:dataout_dly1_reg, :din]
  port :int_clk1 => [:dataout_dly1_reg, :clk]
  port [:dataout_dly1_reg, :q] => :fuse_dataout_ph2
  port :se => [:dataout_dly1_reg, :se]
  port :dataout_dly1_reg_si => [:dataout_dly1_reg, :si]

  instance :dataout_dly2_reg, DffS0, SIZE: 1
  port :fuse_dataout_ph2 => [:dataout_dly2_reg, :din]
  port :int_clk1 => [:dataout_dly2_reg, :clk]
  port [:dataout_dly2_reg, :q] => :scdata_efc_fuse_data
  port :se => [:dataout_dly2_reg, :se]
  port :dataout_dly2_reg_si => [:dataout_dly2_reg, :si]

  instance :dshift_dly1_reg, DffrlAsync, SIZE: 1
  port :efc_scdata_fuse_dshift => [:dshift_dly1_reg, :din]
  port :int_clk1 => [:dshift_dly1_reg, :clk]
  port :arst_l => [:dshift_dly1_reg, :rst_l]
  port [:dshift_dly1_reg, :q] => :dshift_dly1_ff
  port :se => [:dshift_dly1_reg, :se]
  port :dshift_dly1_reg_si => [:dshift_dly1_reg, :si]

  instance :dshift_dly3_reg, DffrlAsync, SIZE: 1
  port :dshift_dly1_ff => [:dshift_dly3_reg, :din]
  port :int_clk1 => [:dshift_dly3_reg, :clk]
  port :arst_l => [:dshift_dly3_reg, :rst_l]
  port [:dshift_dly3_reg, :q] => :dshift_dly3_ff
  port :se => [:dshift_dly3_reg, :se]
  port :dshift_dly3_reg_si => [:dshift_dly3_reg, :si]

  instance :wren0_reg, DffrlAsync83, SIZE: 6
  port :wren0 => [:wren0_reg, :din]
  port :int_clk2 => [:wren0_reg, :clk]
  port :arst_l => [:wren0_reg, :rst_l]
  port [:wren0_reg, :q] => :wren0_reg_q
  port :se => [:wren0_reg, :se]
  port :wren0_reg_si => [:wren0_reg, :si]

  instance :wren1_reg, DffrlAsync83, SIZE: 6
  port :wren1 => [:wren1_reg, :din]
  port :int_clk2 => [:wren1_reg, :clk]
  port :arst_l => [:wren1_reg, :rst_l]
  port [:wren1_reg, :q] => :wren1_reg_q
  port :se => [:wren1_reg, :se]
  port :wren1_reg_si => [:wren1_reg, :si]

  instance :wren2_reg, DffrlAsync83, SIZE: 6
  port :wren2 => [:wren2_reg, :din]
  port :int_clk2 => [:wren2_reg, :clk]
  port :arst_l => [:wren2_reg, :rst_l]
  port [:wren2_reg, :q] => :wren2_reg_q
  port :se => [:wren2_reg, :se]
  port :wren2_reg_si => [:wren2_reg, :si]

  instance :wren3_reg, DffrlAsync83, SIZE: 6
  port :wren3 => [:wren3_reg, :din]
  port :int_clk2 => [:wren3_reg, :clk]
  port :arst_l => [:wren3_reg, :rst_l]
  port [:wren3_reg, :q] => :wren3_reg_q
  port :se => [:wren3_reg, :se]
  port :wren3_reg_si => [:wren3_reg, :si]

  instance :rden_reg, DffrlAsync, SIZE: 1
  port :rden_ph1 => [:rden_reg, :din]
  port :int_clk2 => [:rden_reg, :clk]
  port :arst_l => [:rden_reg, :rst_l]
  port [:rden_reg, :q] => :read_shift_ff
  port :se => [:rden_reg, :se]
  port :rden_reg_si => [:rden_reg, :si]

  behavior do
    int_clk1 <= mux(testmode_l, efc_scdata_fuse_clk1, rclk)
    int_clk2 <= mux(testmode_l, efc_scdata_fuse_clk2, rclk)
    wren_bit <= addr_shft_ff[0]
    addr_shft_en <= efc_scdata_fuse_ashift
    addr_shft_nxt <= cat(addr_shft_ff[7..0], efc_scdata_fuse_data)
    wren_ph1 <= ((dshift_dly1_ff | dshift_dly3_ff) & wren_bit)
    rden_ph1 <= (dshift_dly1_ff & (~wren_bit))
    fuse_red_subbank0_dshift <= (subbank0_dshift_ff & testmode_l.replicate(6))
    fuse_red_subbank1_dshift <= (subbank1_dshift_ff & testmode_l.replicate(6))
    fuse_red_subbank2_dshift <= (subbank2_dshift_ff & testmode_l.replicate(6))
    fuse_red_subbank3_dshift <= (subbank3_dshift_ff & testmode_l.replicate(6))
    fuse_red_read_shift <= (read_shift_ff & testmode_l)
    addr_shft_reg_si <= lit(0, width: 9)
    ashft_clk1_buf_enb_l <= (~addr_shft_en)
    rid_reg_din <= addr_shft_ff[3..1]
    fuse_red_rid <= rid_reg_q
    rid_reg_si <= lit(0, width: 3)
    datain_dly1_reg_si <= lit(0, width: 1)
    datain_dly2_reg_si <= lit(0, width: 1)
    dataout_dly1_reg_si <= lit(0, width: 1)
    dataout_dly2_reg_si <= lit(0, width: 1)
    dshift_dly1_reg_si <= lit(0, width: 1)
    dshift_dly3_reg_si <= lit(0, width: 1)
    subbank0_dshift_ff <= wren0_reg_q
    wren0_reg_si <= lit(0, width: 6)
    subbank1_dshift_ff <= wren1_reg_q
    wren1_reg_si <= lit(0, width: 6)
    subbank2_dshift_ff <= wren2_reg_q
    wren2_reg_si <= lit(0, width: 6)
    subbank3_dshift_ff <= wren3_reg_q
    wren3_reg_si <= lit(0, width: 6)
    rden_reg_si <= lit(0, width: 1)
    subbank_0_0 <= ((~addr_shft_ff[8]) & (~addr_shft_ff[7]))
    subbank_1_1 <= ((~addr_shft_ff[8]) & addr_shft_ff[7])
    subbank_2_2 <= (addr_shft_ff[8] & (~addr_shft_ff[7]))
    subbank_3_3 <= (addr_shft_ff[8] & addr_shft_ff[7])
    subbank <= cat(subbank_3_3, subbank_2_2, subbank_1_1, subbank_0_0)
    rid_0_0 <= (((~addr_shft_ff[6]) & (~addr_shft_ff[5])) & (~addr_shft_ff[4]))
    rid_1_1 <= (((~addr_shft_ff[6]) & (~addr_shft_ff[5])) & addr_shft_ff[4])
    rid_2_2 <= (((~addr_shft_ff[6]) & addr_shft_ff[5]) & (~addr_shft_ff[4]))
    rid_3_3 <= (((~addr_shft_ff[6]) & addr_shft_ff[5]) & addr_shft_ff[4])
    rid_4_4 <= ((addr_shft_ff[6] & (~addr_shft_ff[5])) & (~addr_shft_ff[4]))
    rid_5_5 <= ((addr_shft_ff[6] & (~addr_shft_ff[5])) & addr_shft_ff[4])
    rid <= cat(rid_5_5, rid_4_4, rid_3_3, rid_2_2, rid_1_1, rid_0_0)
    wren0_0_0 <= ((wren_ph1 & subbank_0_0) & rid_0_0)
    wren0_1_1 <= ((wren_ph1 & subbank_0_0) & rid_1_1)
    wren0_2_2 <= ((wren_ph1 & subbank_0_0) & rid_2_2)
    wren0_3_3 <= ((wren_ph1 & subbank_0_0) & rid_3_3)
    wren0_4_4 <= ((wren_ph1 & subbank_0_0) & rid_4_4)
    wren0_5_5 <= ((wren_ph1 & subbank_0_0) & rid_5_5)
    wren0 <= cat(wren0_5_5, wren0_4_4, wren0_3_3, wren0_2_2, wren0_1_1, wren0_0_0)
    wren1_0_0 <= ((wren_ph1 & subbank_1_1) & rid_0_0)
    wren1_1_1 <= ((wren_ph1 & subbank_1_1) & rid_1_1)
    wren1_2_2 <= ((wren_ph1 & subbank_1_1) & rid_2_2)
    wren1_3_3 <= ((wren_ph1 & subbank_1_1) & rid_3_3)
    wren1_4_4 <= ((wren_ph1 & subbank_1_1) & rid_4_4)
    wren1_5_5 <= ((wren_ph1 & subbank_1_1) & rid_5_5)
    wren1 <= cat(wren1_5_5, wren1_4_4, wren1_3_3, wren1_2_2, wren1_1_1, wren1_0_0)
    wren2_0_0 <= ((wren_ph1 & subbank_2_2) & rid_0_0)
    wren2_1_1 <= ((wren_ph1 & subbank_2_2) & rid_1_1)
    wren2_2_2 <= ((wren_ph1 & subbank_2_2) & rid_2_2)
    wren2_3_3 <= ((wren_ph1 & subbank_2_2) & rid_3_3)
    wren2_4_4 <= ((wren_ph1 & subbank_2_2) & rid_4_4)
    wren2_5_5 <= ((wren_ph1 & subbank_2_2) & rid_5_5)
    wren2 <= cat(wren2_5_5, wren2_4_4, wren2_3_3, wren2_2_2, wren2_1_1, wren2_0_0)
    wren3_0_0 <= ((wren_ph1 & subbank_3_3) & rid_0_0)
    wren3_1_1 <= ((wren_ph1 & subbank_3_3) & rid_1_1)
    wren3_2_2 <= ((wren_ph1 & subbank_3_3) & rid_2_2)
    wren3_3_3 <= ((wren_ph1 & subbank_3_3) & rid_3_3)
    wren3_4_4 <= ((wren_ph1 & subbank_3_3) & rid_4_4)
    wren3_5_5 <= ((wren_ph1 & subbank_3_3) & rid_5_5)
    wren3 <= cat(wren3_5_5, wren3_4_4, wren3_3_3, wren3_2_2, wren3_1_1, wren3_0_0)
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_dbg_portb.v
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

# design/sys/iop/iobdg/iobdg_dbg/rtl/iobdg_dbg_portb.v:41 (fixed configuration)
class IobdgDbgPortb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_dbg_portb"
  end

  output :dbg_data, width: 48
  output :dbg_vld
  input :rst_l
  input :clk
  input :src0_data, width: 49
  input :src2_data, width: 49
  input :src3_data, width: 49
  input :src4_data, width: 49
  input :src0_vld
  input :src2_vld
  input :src3_vld
  input :src4_vld
  input :i_am_hi
  input :creg_dbg_jbus_ctrl, width: 64
  input :creg_dbg_jbus_mask0, width: 64
  input :creg_dbg_jbus_cmp0, width: 64
  input :creg_dbg_jbus_cnt0, width: 64
  input :creg_dbg_jbus_mask1, width: 64
  input :creg_dbg_jbus_cmp1, width: 64
  input :creg_dbg_jbus_cnt1, width: 64

  wire :dbg_en
  wire :dbg_sel_hi, width: 3
  wire :dbg_sel_lo, width: 3
  wire :dbg_sel, width: 3
  wire :dbg_mask0_en
  wire :dbg_mask0_inv
  wire :dbg_mask0, width: 44
  wire :dbg_cmp0, width: 44
  wire :dbg_cnt0_vo
  wire :dbg_cnt0, width: 8
  wire :dbg_mask1_en
  wire :dbg_mask1_inv
  wire :dbg_mask1, width: 44
  wire :dbg_cmp1, width: 44
  wire :dbg_cnt1_vo
  wire :dbg_cnt1, width: 8
  wire :mux_data, width: 49
  wire :mux_vld
  wire :cmp0_hit
  wire :dbg_counter0_next, width: 8
  wire :dbg_counter0, width: 8
  wire :dbg_counter0_on
  wire :cmp1_hit
  wire :dbg_counter1_next, width: 8
  wire :dbg_counter1, width: 8
  wire :dbg_counter1_on
  wire :dbg_data_a1, width: 48
  wire :dbg_vld_a1

  instance :dbg_data_ff, DffNs235, SIZE: 48
  port :dbg_data_a1 => [:dbg_data_ff, :din]
  port :clk => [:dbg_data_ff, :clk]
  port [:dbg_data_ff, :q] => :dbg_data

  instance :dbg_counter0_ff, DffrleNs215, SIZE: 8
  port :dbg_counter0_next => [:dbg_counter0_ff, :din]
  port :rst_l => [:dbg_counter0_ff, :rst_l]
  port :dbg_counter0_on => [:dbg_counter0_ff, :en]
  port :clk => [:dbg_counter0_ff, :clk]
  port [:dbg_counter0_ff, :q] => :dbg_counter0

  instance :dbg_counter1_ff, DffrleNs215, SIZE: 8
  port :dbg_counter1_next => [:dbg_counter1_ff, :din]
  port :rst_l => [:dbg_counter1_ff, :rst_l]
  port :dbg_counter1_on => [:dbg_counter1_ff, :en]
  port :clk => [:dbg_counter1_ff, :clk]
  port [:dbg_counter1_ff, :q] => :dbg_counter1

  instance :dbg_vld_ff, DffNs, SIZE: 1
  port :dbg_vld_a1 => [:dbg_vld_ff, :din]
  port :clk => [:dbg_vld_ff, :clk]
  port [:dbg_vld_ff, :q] => :dbg_vld

  behavior do
    dbg_en <= creg_dbg_jbus_ctrl[16]
    dbg_sel_hi <= creg_dbg_jbus_ctrl[6..4]
    dbg_sel_lo <= creg_dbg_jbus_ctrl[2..0]
    dbg_sel <= mux(i_am_hi, dbg_sel_hi, dbg_sel_lo)
    dbg_mask0_en <= creg_dbg_jbus_mask0[45]
    dbg_mask0_inv <= creg_dbg_jbus_mask0[44]
    dbg_mask0 <= creg_dbg_jbus_mask0[43..0]
    dbg_cmp0 <= creg_dbg_jbus_cmp0[43..0]
    dbg_cnt0_vo <= creg_dbg_jbus_cnt0[8]
    dbg_cnt0 <= creg_dbg_jbus_cnt0[7..0]
    dbg_mask1_en <= creg_dbg_jbus_mask1[45]
    dbg_mask1_inv <= creg_dbg_jbus_mask1[44]
    dbg_mask1 <= creg_dbg_jbus_mask1[43..0]
    dbg_cmp1 <= creg_dbg_jbus_cmp1[43..0]
    dbg_cnt1_vo <= creg_dbg_jbus_cnt1[8]
    dbg_cnt1 <= creg_dbg_jbus_cnt1[7..0]
    mux_data <= case_expr(dbg_sel, {
      0 => cat(src0_vld, src0_data)[48..0],
      1 => lit(0, width: 49),
      2 => cat(src2_vld, src2_data)[48..0],
      3 => cat(src3_vld, src3_data)[48..0],
      4 => cat(src4_vld, src4_data)[48..0]
    }, default: lit(0, width: 49), width: 49)
    mux_vld <= case_expr(dbg_sel, {
      0 => cat(src0_vld, src0_data)[49],
      1 => lit(0, width: 1),
      2 => cat(src2_vld, src2_data)[49],
      3 => cat(src3_vld, src3_data)[49],
      4 => cat(src4_vld, src4_data)[49]
    }, default: lit(0, width: 1), width: 1)
    dbg_data_a1 <= mux(dbg_en, mux_data[47..0], lit(0, width: 48))
    _cmp0_hit_1 = (((dbg_mask0 & cat(mux_data[43..41], mux_data[48], mux_data[39..0])) == dbg_cmp0) ^ dbg_mask0_inv)
    cmp0_hit <= (dbg_mask0_en & _cmp0_hit_1)
    dbg_counter0_next <= mux(cmp0_hit, dbg_cnt0, (dbg_counter0 - lit(1, width: 8)))
    dbg_counter0_on <= reduce_or(dbg_counter0)
    _cmp1_hit_2 = (((dbg_mask1 & cat(mux_data[43..41], mux_data[48], mux_data[39..0])) == dbg_cmp1) ^ dbg_mask1_inv)
    cmp1_hit <= (dbg_mask1_en & _cmp1_hit_2)
    dbg_counter1_next <= mux(cmp1_hit, dbg_cnt1, (dbg_counter1 - lit(1, width: 8)))
    dbg_counter1_on <= reduce_or(dbg_counter1)
    _dbg_vld_a1_3 = (((cmp0_hit | cmp1_hit) | (dbg_counter0_on & ((dbg_cnt0_vo & mux_vld) | (~dbg_cnt0_vo)))) | (dbg_counter1_on & ((dbg_cnt1_vo & mux_vld) | (~dbg_cnt1_vo))))
    dbg_vld_a1 <= (dbg_en & _dbg_vld_a1_3)
  end
end

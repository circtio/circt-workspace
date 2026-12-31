# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_icd_sp_16p5kb_cust.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# libs/tisram/core/n2_icd_sp_16p5kb_cust_l/n2_icd_sp_16p5kb_cust/rtl/n2_icd_sp_16p5kb_cust.v:5481 (fixed configuration)
class N2IcdBank < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_icd_bank"
  end

  input :adr_ac_h, width: 6
  input :adr_ac_l, width: 6
  input :rd_en_a_l
  input :quaden_f_l
  input :wr_word_en_ac_l, width: 2
  input :wr_waysel0_ac_l, width: 4
  input :wr_waysel1_ac_l, width: 4
  input :din0_a, width: 33
  input :din1_a, width: 33
  input :rd_worden_ac_l, width: 2
  input :l1clk
  input :vnw_ary
  input :reg_d_lft, width: 5
  input :reg_d_rgt, width: 5
  input :reg_en_lft, width: 2
  input :reg_en_rgt, width: 2
  output :dout_wy0_bc, width: 33
  output :dout_wy1_bc, width: 33
  output :dout_wy2_bc, width: 33
  output :dout_wy3_bc, width: 33

  wire :din0_a_rev, width: 17
  wire :din1_a_rev, width: 17
  wire :dout_wy0_bc_rev, width: 17
  wire :dout_wy1_bc_rev, width: 17
  wire :dout_wy2_bc_rev, width: 17
  wire :dout_wy3_bc_rev, width: 17
  wire :vss
  wire :vdd
  wire :left_sb_array_dout_wy0_bc, width: 17
  wire :left_sb_array_dout_wy1_bc, width: 17
  wire :left_sb_array_dout_wy2_bc, width: 17
  wire :left_sb_array_dout_wy3_bc, width: 17
  wire :right_sb_array_din0_a, width: 16
  wire :right_sb_array_din1_a, width: 16
  wire :right_sb_array_dout_wy0_bc, width: 16
  wire :right_sb_array_dout_wy1_bc, width: 16
  wire :right_sb_array_dout_wy2_bc, width: 16
  wire :right_sb_array_dout_wy3_bc, width: 16
  wire :dout_wy0_bc_16_0, width: 17
  wire :dout_wy1_bc_16_0, width: 17
  wire :dout_wy2_bc_16_0, width: 17
  wire :dout_wy3_bc_16_0, width: 17

  instance :left_sb_array, N2IcdLftSbArray
  port :adr_ac_h => [:left_sb_array, :adr_ac_h]
  port :adr_ac_l => [:left_sb_array, :adr_ac_l]
  port :rd_en_a_l => [:left_sb_array, :rd_en_a_l]
  port :quaden_f_l => [:left_sb_array, :quaden_f_l]
  port :wr_word_en_ac_l => [:left_sb_array, :wr_word_en_ac_l]
  port :wr_waysel0_ac_l => [:left_sb_array, :wr_waysel0_ac_l]
  port :wr_waysel1_ac_l => [:left_sb_array, :wr_waysel1_ac_l]
  port :din0_a_rev => [:left_sb_array, :din0_a]
  port :din1_a_rev => [:left_sb_array, :din1_a]
  port :rd_worden_ac_l => [:left_sb_array, :rd_worden_ac_l]
  port :l1clk => [:left_sb_array, :l1clk]
  port :reg_d_lft => [:left_sb_array, :reg_d_lft]
  port :reg_en_lft => [:left_sb_array, :reg_en_lft]
  port :vnw_ary => [:left_sb_array, :vnw_ary]
  port [:left_sb_array, :dout_wy0_bc] => :left_sb_array_dout_wy0_bc
  port [:left_sb_array, :dout_wy1_bc] => :left_sb_array_dout_wy1_bc
  port [:left_sb_array, :dout_wy2_bc] => :left_sb_array_dout_wy2_bc
  port [:left_sb_array, :dout_wy3_bc] => :left_sb_array_dout_wy3_bc

  instance :right_sb_array, N2IcdRgtSbArray
  port :adr_ac_h => [:right_sb_array, :adr_ac_h]
  port :adr_ac_l => [:right_sb_array, :adr_ac_l]
  port :rd_en_a_l => [:right_sb_array, :rd_en_a_l]
  port :quaden_f_l => [:right_sb_array, :quaden_f_l]
  port :wr_word_en_ac_l => [:right_sb_array, :wr_word_en_ac_l]
  port :wr_waysel0_ac_l => [:right_sb_array, :wr_waysel0_ac_l]
  port :wr_waysel1_ac_l => [:right_sb_array, :wr_waysel1_ac_l]
  port :right_sb_array_din0_a => [:right_sb_array, :din0_a]
  port :right_sb_array_din1_a => [:right_sb_array, :din1_a]
  port :rd_worden_ac_l => [:right_sb_array, :rd_worden_ac_l]
  port :l1clk => [:right_sb_array, :l1clk]
  port :vnw_ary => [:right_sb_array, :vnw_ary]
  port :reg_d_rgt => [:right_sb_array, :reg_d_rgt]
  port :reg_en_rgt => [:right_sb_array, :reg_en_rgt]
  port [:right_sb_array, :dout_wy0_bc] => :right_sb_array_dout_wy0_bc
  port [:right_sb_array, :dout_wy1_bc] => :right_sb_array_dout_wy1_bc
  port [:right_sb_array, :dout_wy2_bc] => :right_sb_array_dout_wy2_bc
  port [:right_sb_array, :dout_wy3_bc] => :right_sb_array_dout_wy3_bc

  behavior do
    din0_a_rev <= cat(
      din0_a[0], din0_a[1], din0_a[2], din0_a[3], din0_a[4], din0_a[5], din0_a[6], din0_a[7],
      din0_a[8], din0_a[9], din0_a[10], din0_a[11], din0_a[12], din0_a[13], din0_a[14], din0_a[15],
      din0_a[16]
    )
    din1_a_rev <= cat(
      din1_a[0], din1_a[1], din1_a[2], din1_a[3], din1_a[4], din1_a[5], din1_a[6], din1_a[7],
      din1_a[8], din1_a[9], din1_a[10], din1_a[11], din1_a[12], din1_a[13], din1_a[14], din1_a[15],
      din1_a[16]
    )
    dout_wy0_bc_rev <= left_sb_array_dout_wy0_bc
    dout_wy1_bc_rev <= left_sb_array_dout_wy1_bc
    dout_wy2_bc_rev <= left_sb_array_dout_wy2_bc
    dout_wy3_bc_rev <= left_sb_array_dout_wy3_bc
    right_sb_array_din0_a <= din0_a[32..17]
    right_sb_array_din1_a <= din1_a[32..17]
    dout_wy0_bc_16_0 <= cat(
      dout_wy0_bc_rev[0], dout_wy0_bc_rev[1], dout_wy0_bc_rev[2], dout_wy0_bc_rev[3],
      dout_wy0_bc_rev[4], dout_wy0_bc_rev[5], dout_wy0_bc_rev[6], dout_wy0_bc_rev[7],
      dout_wy0_bc_rev[8], dout_wy0_bc_rev[9], dout_wy0_bc_rev[10], dout_wy0_bc_rev[11],
      dout_wy0_bc_rev[12], dout_wy0_bc_rev[13], dout_wy0_bc_rev[14], dout_wy0_bc_rev[15],
      dout_wy0_bc_rev[16]
    )
    dout_wy0_bc <= cat(right_sb_array_dout_wy0_bc, dout_wy0_bc_16_0)
    dout_wy1_bc_16_0 <= cat(
      dout_wy1_bc_rev[0], dout_wy1_bc_rev[1], dout_wy1_bc_rev[2], dout_wy1_bc_rev[3],
      dout_wy1_bc_rev[4], dout_wy1_bc_rev[5], dout_wy1_bc_rev[6], dout_wy1_bc_rev[7],
      dout_wy1_bc_rev[8], dout_wy1_bc_rev[9], dout_wy1_bc_rev[10], dout_wy1_bc_rev[11],
      dout_wy1_bc_rev[12], dout_wy1_bc_rev[13], dout_wy1_bc_rev[14], dout_wy1_bc_rev[15],
      dout_wy1_bc_rev[16]
    )
    dout_wy1_bc <= cat(right_sb_array_dout_wy1_bc, dout_wy1_bc_16_0)
    dout_wy2_bc_16_0 <= cat(
      dout_wy2_bc_rev[0], dout_wy2_bc_rev[1], dout_wy2_bc_rev[2], dout_wy2_bc_rev[3],
      dout_wy2_bc_rev[4], dout_wy2_bc_rev[5], dout_wy2_bc_rev[6], dout_wy2_bc_rev[7],
      dout_wy2_bc_rev[8], dout_wy2_bc_rev[9], dout_wy2_bc_rev[10], dout_wy2_bc_rev[11],
      dout_wy2_bc_rev[12], dout_wy2_bc_rev[13], dout_wy2_bc_rev[14], dout_wy2_bc_rev[15],
      dout_wy2_bc_rev[16]
    )
    dout_wy2_bc <= cat(right_sb_array_dout_wy2_bc, dout_wy2_bc_16_0)
    dout_wy3_bc_16_0 <= cat(
      dout_wy3_bc_rev[0], dout_wy3_bc_rev[1], dout_wy3_bc_rev[2], dout_wy3_bc_rev[3],
      dout_wy3_bc_rev[4], dout_wy3_bc_rev[5], dout_wy3_bc_rev[6], dout_wy3_bc_rev[7],
      dout_wy3_bc_rev[8], dout_wy3_bc_rev[9], dout_wy3_bc_rev[10], dout_wy3_bc_rev[11],
      dout_wy3_bc_rev[12], dout_wy3_bc_rev[13], dout_wy3_bc_rev[14], dout_wy3_bc_rev[15],
      dout_wy3_bc_rev[16]
    )
    dout_wy3_bc <= cat(right_sb_array_dout_wy3_bc, dout_wy3_bc_16_0)
  end
end

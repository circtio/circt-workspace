# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_hstl_edgelogic.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_hstl_edgelogic.v:30 (fixed configuration)
class BwIoHstlEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_hstl_edgelogic"
  end

  output :pad_up
  output :pad_dn_l
  output :pad_clk_en_l
  output :cmsi_clk_en_l
  output :cmsi_l
  output :se_buf
  output :bsr_up
  output :bsr_dn_l
  output :por
  input :data
  input :oe
  input :si
  input :reset_l
  input :sel_bypass
  input :clk
  input :bsr_mode
  input :por_l
  input :se
  input :bsr_data_to_core
  input :obsel, width: 2
  input :ckd

  wire :up
  wire :dn
  wire :edgelogic_so
  wire :net204
  wire :net210
  wire :net200
  wire :net212
  wire :net206
  wire :net0116
  wire :net0119
  wire :net197
  wire :mselect
  wire :s0
  wire :s2
  wire :s3
  wire :die

  instance :u_dff_flop_bypass, DffS0, SIZE: 1
  port :data => [:u_dff_flop_bypass, :din]
  port :clk => [:u_dff_flop_bypass, :clk]
  port [:u_dff_flop_bypass, :q] => :net206
  port :se_buf => [:u_dff_flop_bypass, :se]
  port :net210 => [:u_dff_flop_bypass, :si]
  port [:u_dff_flop_bypass, :so] => :edgelogic_so

  instance :u_dff_flop_dn, DffS0, SIZE: 1
  port :dn => [:u_dff_flop_dn, :din]
  port :clk => [:u_dff_flop_dn, :clk]
  port [:u_dff_flop_dn, :q] => :net200
  port :se_buf => [:u_dff_flop_dn, :se]
  port :net204 => [:u_dff_flop_dn, :si]
  port [:u_dff_flop_dn, :so] => :net210

  instance :u_dff_flop_up, DffS0, SIZE: 1
  port :up => [:u_dff_flop_up, :din]
  port :clk => [:u_dff_flop_up, :clk]
  port [:u_dff_flop_up, :q] => :net212
  port :se_buf => [:u_dff_flop_up, :se]
  port :si => [:u_dff_flop_up, :si]
  port [:u_dff_flop_up, :so] => :net204

  behavior do
    s0 <= (bsr_mode & (~se))
    s2 <= (((~se) & (~bsr_mode)) & (~reset_l))
    se_buf <= se
    s3 <= ((~bsr_mode) & die)
    die <= ((~se) & reset_l)
    pad_clk_en_l <= ((sel_bypass | bsr_mode) | (~die))
    cmsi_clk_en_l <= (~((sel_bypass | bsr_mode) | (~die)))
    dn <= (data | (~oe))
    up <= mux(oe, data, lit(0, width: 1))
    por <= (~por_l)
    bsr_up <= pad_up
    bsr_dn_l <= pad_dn_l
    mselect <= ((~obsel[1]) | obsel[0])
    pad_up <= (~mux(mselect, (~net212), (~ckd)))
    pad_dn_l <= (~mux(mselect, (~net200), (~ckd)))
    _cmsi_l_1 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(171, width: 8))
    _cmsi_l_2 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(174, width: 8))
    _cmsi_l_3 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(175, width: 8))
    _cmsi_l_4 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(186, width: 8))
    _cmsi_l_5 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(187, width: 8))
    _cmsi_l_6 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(190, width: 8))
    _cmsi_l_7 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(191, width: 8))
    _cmsi_l_8 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(234, width: 8))
    _cmsi_l_9 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(235, width: 8))
    _cmsi_l_10 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(238, width: 8))
    _cmsi_l_11 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(239, width: 8))
    _cmsi_l_12 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(250, width: 8))
    _cmsi_l_13 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(251, width: 8))
    _cmsi_l_14 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) & lit(254, width: 8))
    _cmsi_l_15 = (cat(s3, net206, s2, lit(0, width: 1), se_buf, edgelogic_so, s0, bsr_data_to_core) == lit(170, width: 8))
    _cmsi_l_16 = case_expr(_cmsi_l_14, {
      168 => lit(1, width: 1),
      252 => lit(0, width: 1)
    }, default: _cmsi_l_15, width: 1)
    _cmsi_l_17 = case_expr(_cmsi_l_13, {
      162 => lit(1, width: 1),
      243 => lit(0, width: 1)
    }, default: _cmsi_l_16, width: 1)
    _cmsi_l_18 = case_expr(_cmsi_l_12, {
      160 => lit(1, width: 1),
      240 => lit(0, width: 1)
    }, default: _cmsi_l_17, width: 1)
    _cmsi_l_19 = case_expr(_cmsi_l_11, {
      138 => lit(1, width: 1),
      207 => lit(0, width: 1)
    }, default: _cmsi_l_18, width: 1)
    _cmsi_l_20 = case_expr(_cmsi_l_10, {
      136 => lit(1, width: 1),
      204 => lit(0, width: 1)
    }, default: _cmsi_l_19, width: 1)
    _cmsi_l_21 = case_expr(_cmsi_l_9, {
      130 => lit(1, width: 1),
      195 => lit(0, width: 1)
    }, default: _cmsi_l_20, width: 1)
    _cmsi_l_22 = case_expr(_cmsi_l_8, {
      128 => lit(1, width: 1),
      192 => lit(0, width: 1)
    }, default: _cmsi_l_21, width: 1)
    _cmsi_l_23 = case_expr(_cmsi_l_7, {
      42 => lit(1, width: 1),
      63 => lit(0, width: 1)
    }, default: _cmsi_l_22, width: 1)
    _cmsi_l_24 = case_expr(_cmsi_l_6, {
      40 => lit(1, width: 1),
      60 => lit(0, width: 1)
    }, default: _cmsi_l_23, width: 1)
    _cmsi_l_25 = case_expr(_cmsi_l_5, {
      34 => lit(1, width: 1),
      51 => lit(0, width: 1)
    }, default: _cmsi_l_24, width: 1)
    _cmsi_l_26 = case_expr(_cmsi_l_4, {
      32 => lit(1, width: 1),
      48 => lit(0, width: 1)
    }, default: _cmsi_l_25, width: 1)
    _cmsi_l_27 = case_expr(_cmsi_l_3, {
      10 => lit(1, width: 1),
      15 => lit(0, width: 1)
    }, default: _cmsi_l_26, width: 1)
    _cmsi_l_28 = case_expr(_cmsi_l_2, {
      8 => lit(1, width: 1),
      12 => lit(0, width: 1)
    }, default: _cmsi_l_27, width: 1)
    cmsi_l <= case_expr(_cmsi_l_1, {
      2 => lit(1, width: 1),
      3 => lit(0, width: 1)
    }, default: _cmsi_l_28, width: 1)
  end
end

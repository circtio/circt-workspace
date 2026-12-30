# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_jp_sstl_oebscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_jp_sstl_oebscan.v:21 (fixed configuration)
class BwIoJpSstlOebscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_jp_sstl_oebscan"
  end

  input :bsr_si
  input :update_dr
  input :_in
  input :bsr_hiz_l
  input :test_mode_oe
  input :mode_ctl
  input :shift_dr
  input :clock_dr
  input :out_type
  output :bsr_so
  output :out

  wire :upd_hiz
  wire :net32
  wire :net40
  wire :net44
  wire :net51
  wire :net53
  wire :net55
  wire :net60

  instance :bs_mux, BwU1Muxi212x
  port [:bs_mux, :z] => :net44
  port :_in => [:bs_mux, :d0]
  port :upd_hiz => [:bs_mux, :d1]
  port :net32 => [:bs_mux, :s]

  instance :se_inv, BwU1Inv1x
  port [:se_inv, :z] => :net53
  port :test_mode_oe => [:se_inv, :a]

  instance :hiz_nand, BwU1Nand31x
  port [:hiz_nand, :z] => :net55
  port :net51 => [:hiz_nand, :a]
  port :bsr_hiz_l => [:hiz_nand, :b]
  port :net53 => [:hiz_nand, :c]

  instance :ctl_inv2x, BwU1Inv2x
  port [:ctl_inv2x, :z] => :net32
  port :net60 => [:ctl_inv2x, :a]

  instance :bs_baseblk, BwIoJpBsBaseblk
  port [:bs_baseblk, :upd_q] => :net51
  port :bsr_si => [:bs_baseblk, :bsr_si]
  port :update_dr => [:bs_baseblk, :update_dr]
  port :clock_dr => [:bs_baseblk, :clock_dr]
  port :shift_dr => [:bs_baseblk, :shift_dr]
  port [:bs_baseblk, :bsr_so] => :bsr_so
  port :_in => [:bs_baseblk, :_in]

  instance :hiz_se_nand, BwU1Nand21x
  port [:hiz_se_nand, :z] => :upd_hiz
  port :net55 => [:hiz_se_nand, :a]
  port :net40 => [:hiz_se_nand, :b]

  instance :se_nand, BwU1Nand21x
  port [:se_nand, :z] => :net40
  port :test_mode_oe => [:se_nand, :a]
  port :out_type => [:se_nand, :b]

  instance :out_inv5x, BwU1Inv5x
  port [:out_inv5x, :z] => :out
  port :net44 => [:out_inv5x, :a]

  instance :ctl_nor1x, BwU1Nor21x
  port [:ctl_nor1x, :z] => :net60
  port :mode_ctl => [:ctl_nor1x, :a]
  port :test_mode_oe => [:ctl_nor1x, :b]
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_jp_sstl_bscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_jp_sstl_bscan.v:21 (fixed configuration)
class BwIoJpSstlBscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_jp_sstl_bscan"
  end

  input :_in
  input :update_dr
  input :mode_ctl
  input :shift_dr
  input :clock_dr
  output :bsr_so
  output :out
  input :bsr_si

  wire :net033
  wire :net035
  wire :net042
  wire :update_q

  instance :bs_mux, BwU1Muxi212x
  port [:bs_mux, :z] => :net033
  port :_in => [:bs_mux, :d0]
  port :update_q => [:bs_mux, :d1]
  port :net042 => [:bs_mux, :s]

  instance :ctl_inv2x, BwU1Inv2x
  port [:ctl_inv2x, :z] => :net042
  port :net035 => [:ctl_inv2x, :a]

  instance :bs_baseblk, BwIoJpBsBaseblk
  port [:bs_baseblk, :upd_q] => :update_q
  port :bsr_si => [:bs_baseblk, :bsr_si]
  port :update_dr => [:bs_baseblk, :update_dr]
  port :clock_dr => [:bs_baseblk, :clock_dr]
  port :shift_dr => [:bs_baseblk, :shift_dr]
  port [:bs_baseblk, :bsr_so] => :bsr_so
  port :_in => [:bs_baseblk, :_in]

  instance :ctl_inv1x, BwU1Inv1x
  port [:ctl_inv1x, :z] => :net035
  port :mode_ctl => [:ctl_inv1x, :a]

  instance :out_inv5x, BwU1Inv5x
  port [:out_inv5x, :z] => :out
  port :net033 => [:out_inv5x, :a]
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_jp_sstl_dq_bscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_jp_sstl_dq_bscan.v:21 (fixed configuration)
class BwIoJpSstlDqBscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_jp_sstl_dq_bscan"
  end

  input :se
  input :mode_ctl
  input :bypass_enable
  input :clock_dr
  input :_in
  input :ps_in
  output :bsr_so
  input :ps_select
  output :out
  output :bypass
  input :shift_dr
  input :bsr_si
  input :update_dr

  wire :net39
  wire :net47
  wire :net51
  wire :net58
  wire :net60
  wire :net63
  wire :net66

  instance :ps_inv, BwU1Inv2x
  port [:ps_inv, :z] => :bypass
  port :net63 => [:ps_inv, :a]

  instance :bs_mux1, BwU1Muxi212x
  port [:bs_mux1, :z] => :net51
  port :net58 => [:bs_mux1, :d0]
  port :ps_in => [:bs_mux1, :d1]
  port :ps_select => [:bs_mux1, :s]

  instance :bs_mux2, BwU1Muxi212x
  port [:bs_mux2, :z] => :net47
  port :_in => [:bs_mux2, :d0]
  port :net60 => [:bs_mux2, :d1]
  port :net39 => [:bs_mux2, :s]

  instance :ps_nand2, BwU1Nand21x
  port [:ps_nand2, :z] => :net63
  port :net58 => [:ps_nand2, :a]
  port :bypass_enable => [:ps_nand2, :b]

  instance :ctl_inv2x, BwU1Inv2x
  port [:ctl_inv2x, :z] => :net39
  port :net66 => [:ctl_inv2x, :a]

  instance :bs_baseblk, BwIoJpBsBaseblk
  port [:bs_baseblk, :upd_q] => :net58
  port :bsr_si => [:bs_baseblk, :bsr_si]
  port :update_dr => [:bs_baseblk, :update_dr]
  port :clock_dr => [:bs_baseblk, :clock_dr]
  port :shift_dr => [:bs_baseblk, :shift_dr]
  port [:bs_baseblk, :bsr_so] => :bsr_so
  port :_in => [:bs_baseblk, :_in]

  instance :out_inv5x, BwU1Inv5x
  port [:out_inv5x, :z] => :out
  port :net47 => [:out_inv5x, :a]

  instance :bs_inv1x, BwU1Inv1x
  port [:bs_inv1x, :z] => :net60
  port :net51 => [:bs_inv1x, :a]

  instance :ctl_nor1x, BwU1Nor21x
  port [:ctl_nor1x, :z] => :net66
  port :se => [:ctl_nor1x, :a]
  port :mode_ctl => [:ctl_nor1x, :b]
end

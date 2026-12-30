# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_dtl_clkgen.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_impctl_dtl_clkgen.v:21 (fixed configuration)
class BwIoImpctlDtlClkgen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_dtl_clkgen"
  end

  input :se
  output :updclk
  input :clk
  output :so_l
  input :si_l
  input :synced_upd_imped
  output :avgcntr_rst
  output :bypass
  output :global_reset_n
  input :hard_reset_n
  output :sclk
  input :reset_l

  wire :int_sclk
  wire :net42

  instance :I227, BwIoImpctlDtlSclk
  port :clk => [:I227, :l2clk]
  port [:I227, :int_sclk] => :int_sclk
  port [:I227, :sclk] => :sclk
  port [:I227, :ssclk_n] => :net42
  port :se => [:I227, :se]
  port :si_l => [:I227, :si_l]
  port :global_reset_n => [:I227, :global_reset_n]

  instance :I208, BwIoImpctlDtlUpclk
  port [:I208, :avgcntr_rst] => :avgcntr_rst
  port :int_sclk => [:I208, :int_sclk]
  port :clk => [:I208, :l2clk]
  port :synced_upd_imped => [:I208, :synced_upd_imped]
  port [:I208, :updclk] => :updclk
  port :reset_l => [:I208, :reset_l]
  port [:I208, :bypass] => :bypass
  port [:I208, :so_l] => :so_l
  port :hard_reset_n => [:I208, :hard_reset_n]
  port :net42 => [:I208, :si_l]
  port :se => [:I208, :se]
  port [:I208, :global_reset_n] => :global_reset_n
end

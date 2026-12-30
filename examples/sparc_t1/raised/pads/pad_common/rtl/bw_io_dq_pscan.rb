# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dq_pscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_dq_pscan.v:22 (fixed configuration)
class BwIoDqPscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dq_pscan"
  end

  input :serial_in
  output :serial_out
  input :bypass_in
  input :out_type
  input :clk
  input :bypass
  input :ps_select
  input :rcv_in

  wire :vss
  wire :net70
  wire :net73
  wire :net80
  wire :net44
  wire :net46
  wire :net48
  wire :net50
  wire :net52
  wire :net54
  wire :net58
  wire :net62
  wire :net66

  instance :ps_inv1, BwU1Inv1x
  port [:ps_inv1, :z] => :net48
  port :net73 => [:ps_inv1, :a]

  instance :ps_inv2, BwU1Inv1x
  port [:ps_inv2, :z] => :net44
  port :net58 => [:ps_inv2, :a]

  instance :psff, BwU1Soff1x
  port [:psff, :q] => :net73
  port [:psff, :so] => :net80
  port :net54 => [:psff, :ck]
  port :net62 => [:psff, :d]
  port :vss => [:psff, :se]
  port :vss => [:psff, :sd]

  instance :clk_inv, BwU1Inv1x
  port [:clk_inv, :z] => :net54
  port :clk => [:clk_inv, :a]

  instance :out_buf, BwU1Buf20x
  port [:out_buf, :z] => :serial_out
  port :net44 => [:out_buf, :a]

  instance :I48, BwU1Muxi211x
  port [:I48, :z] => :net70
  port :rcv_in => [:I48, :d0]
  port :serial_in => [:I48, :d1]
  port :out_type => [:I48, :s]

  instance :I52, BwU1Muxi211x
  port [:I52, :z] => :net66
  port :net52 => [:I52, :d0]
  port :bypass => [:I52, :d1]
  port :out_type => [:I52, :s]

  instance :I53, BwU1Inv1x
  port [:I53, :z] => :net46
  port :net66 => [:I53, :a]

  instance :ps_mux1, BwU1Muxi211x
  port [:ps_mux1, :z] => :net62
  port :serial_in => [:ps_mux1, :d0]
  port :bypass_in => [:ps_mux1, :d1]
  port :out_type => [:ps_mux1, :s]

  instance :I54, BwU1Inv1x
  port [:I54, :z] => :net52
  port :ps_select => [:I54, :a]

  instance :ps_mux2, BwU1Muxi211x
  port [:ps_mux2, :z] => :net58
  port :net50 => [:ps_mux2, :d0]
  port :net48 => [:ps_mux2, :d1]
  port :net46 => [:ps_mux2, :s]

  instance :I55, BwU1Inv1x
  port [:I55, :z] => :net50
  port :net70 => [:I55, :a]

  behavior do
    vss <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_rpt.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_rpt.v:21 (fixed configuration)
class BwIoMiscRpt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_rpt"
  end

  input :in2
  output :out2
  output :out3
  output :out4
  output :out5
  output :out6
  output :out7
  input :in3
  input :in4
  input :in5
  input :in6
  input :in7
  input :in1
  output :out1

  instance :I1, BwU1Buf40x
  port [:I1, :z] => :out1
  port :in1 => [:I1, :a]

  instance :I132, BwU1Buf40x
  port [:I132, :z] => :out7
  port :in7 => [:I132, :a]

  instance :I102, BwU1Buf40x
  port [:I102, :z] => :out2
  port :in2 => [:I102, :a]

  instance :I103, BwU1Buf40x
  port [:I103, :z] => :out3
  port :in3 => [:I103, :a]

  instance :I112, BwU1Buf40x
  port [:I112, :z] => :out6
  port :in6 => [:I112, :a]

  instance :I113, BwU1Buf40x
  port [:I113, :z] => :out5
  port :in5 => [:I113, :a]

  instance :I114, BwU1Buf40x
  port [:I114, :z] => :out4
  port :in4 => [:I114, :a]
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_1r1w_16x10.v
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

# design/sys/iop/jbi/common/rtl/jbi_1r1w_16x10.v:31 (fixed configuration)
class Jbi1r1w16x10 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_1r1w_16x10"
  end

  output :sun_do, width: 10
  input :rd_a, width: 4
  input :wr_a, width: 4
  input :di, width: 10
  input :rd_clk
  input :wr_clk
  input :csn_wr

  wire :cs_wr
  wire :dout, width: 10
  wire :wrstrb_0000
  wire :wrstrb_0001
  wire :wrstrb_0010
  wire :wrstrb_0011
  wire :wrstrb_0100
  wire :wrstrb_0101
  wire :wrstrb_0110
  wire :wrstrb_0111
  wire :wrstrb_1000
  wire :wrstrb_1001
  wire :wrstrb_1010
  wire :wrstrb_1011
  wire :wrstrb_1100
  wire :wrstrb_1101
  wire :wrstrb_1110
  wire :wrstrb_1111
  wire :mem_0000, width: 10
  wire :mem_0001, width: 10
  wire :mem_0010, width: 10
  wire :mem_0011, width: 10
  wire :mem_0100, width: 10
  wire :mem_0101, width: 10
  wire :mem_0110, width: 10
  wire :mem_0111, width: 10
  wire :mem_1000, width: 10
  wire :mem_1001, width: 10
  wire :mem_1010, width: 10
  wire :mem_1011, width: 10
  wire :mem_1100, width: 10
  wire :mem_1101, width: 10
  wire :mem_1110, width: 10
  wire :mem_1111, width: 10
  wire :U_dff_mem0000_q, width: 10
  wire :U_dff_mem0001_q, width: 10
  wire :U_dff_mem0010_q, width: 10
  wire :U_dff_mem0011_q, width: 10
  wire :U_dff_mem0100_q, width: 10
  wire :U_dff_mem0101_q, width: 10
  wire :U_dff_mem0110_q, width: 10
  wire :U_dff_mem0111_q, width: 10
  wire :U_dff_mem1000_q, width: 10
  wire :U_dff_mem1001_q, width: 10
  wire :U_dff_mem1010_q, width: 10
  wire :U_dff_mem1011_q, width: 10
  wire :U_dff_mem1100_q, width: 10
  wire :U_dff_mem1101_q, width: 10
  wire :U_dff_mem1110_q, width: 10
  wire :U_dff_mem1111_q, width: 10

  instance :U_dff_mem0000, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0000, :din]
  port :wrstrb_0000 => [:U_dff_mem0000, :en]
  port :wr_clk => [:U_dff_mem0000, :clk]
  port [:U_dff_mem0000, :q] => :U_dff_mem0000_q

  instance :U_dff_mem0001, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0001, :din]
  port :wrstrb_0001 => [:U_dff_mem0001, :en]
  port :wr_clk => [:U_dff_mem0001, :clk]
  port [:U_dff_mem0001, :q] => :U_dff_mem0001_q

  instance :U_dff_mem0010, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0010, :din]
  port :wrstrb_0010 => [:U_dff_mem0010, :en]
  port :wr_clk => [:U_dff_mem0010, :clk]
  port [:U_dff_mem0010, :q] => :U_dff_mem0010_q

  instance :U_dff_mem0011, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0011, :din]
  port :wrstrb_0011 => [:U_dff_mem0011, :en]
  port :wr_clk => [:U_dff_mem0011, :clk]
  port [:U_dff_mem0011, :q] => :U_dff_mem0011_q

  instance :U_dff_mem0100, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0100, :din]
  port :wrstrb_0100 => [:U_dff_mem0100, :en]
  port :wr_clk => [:U_dff_mem0100, :clk]
  port [:U_dff_mem0100, :q] => :U_dff_mem0100_q

  instance :U_dff_mem0101, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0101, :din]
  port :wrstrb_0101 => [:U_dff_mem0101, :en]
  port :wr_clk => [:U_dff_mem0101, :clk]
  port [:U_dff_mem0101, :q] => :U_dff_mem0101_q

  instance :U_dff_mem0110, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0110, :din]
  port :wrstrb_0110 => [:U_dff_mem0110, :en]
  port :wr_clk => [:U_dff_mem0110, :clk]
  port [:U_dff_mem0110, :q] => :U_dff_mem0110_q

  instance :U_dff_mem0111, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem0111, :din]
  port :wrstrb_0111 => [:U_dff_mem0111, :en]
  port :wr_clk => [:U_dff_mem0111, :clk]
  port [:U_dff_mem0111, :q] => :U_dff_mem0111_q

  instance :U_dff_mem1000, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1000, :din]
  port :wrstrb_1000 => [:U_dff_mem1000, :en]
  port :wr_clk => [:U_dff_mem1000, :clk]
  port [:U_dff_mem1000, :q] => :U_dff_mem1000_q

  instance :U_dff_mem1001, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1001, :din]
  port :wrstrb_1001 => [:U_dff_mem1001, :en]
  port :wr_clk => [:U_dff_mem1001, :clk]
  port [:U_dff_mem1001, :q] => :U_dff_mem1001_q

  instance :U_dff_mem1010, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1010, :din]
  port :wrstrb_1010 => [:U_dff_mem1010, :en]
  port :wr_clk => [:U_dff_mem1010, :clk]
  port [:U_dff_mem1010, :q] => :U_dff_mem1010_q

  instance :U_dff_mem1011, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1011, :din]
  port :wrstrb_1011 => [:U_dff_mem1011, :en]
  port :wr_clk => [:U_dff_mem1011, :clk]
  port [:U_dff_mem1011, :q] => :U_dff_mem1011_q

  instance :U_dff_mem1100, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1100, :din]
  port :wrstrb_1100 => [:U_dff_mem1100, :en]
  port :wr_clk => [:U_dff_mem1100, :clk]
  port [:U_dff_mem1100, :q] => :U_dff_mem1100_q

  instance :U_dff_mem1101, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1101, :din]
  port :wrstrb_1101 => [:U_dff_mem1101, :en]
  port :wr_clk => [:U_dff_mem1101, :clk]
  port [:U_dff_mem1101, :q] => :U_dff_mem1101_q

  instance :U_dff_mem1110, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1110, :din]
  port :wrstrb_1110 => [:U_dff_mem1110, :en]
  port :wr_clk => [:U_dff_mem1110, :clk]
  port [:U_dff_mem1110, :q] => :U_dff_mem1110_q

  instance :U_dff_mem1111, DffeNs241, SIZE: 10
  port :di => [:U_dff_mem1111, :din]
  port :wrstrb_1111 => [:U_dff_mem1111, :en]
  port :wr_clk => [:U_dff_mem1111, :clk]
  port [:U_dff_mem1111, :q] => :U_dff_mem1111_q

  behavior do
    cs_wr <= (~csn_wr)
    sun_do <= dout
    wrstrb_0000 <= (((((~wr_a[3]) & (~wr_a[2])) & (~wr_a[1])) & (~wr_a[0])) & cs_wr)
    wrstrb_0001 <= (((((~wr_a[3]) & (~wr_a[2])) & (~wr_a[1])) & wr_a[0]) & cs_wr)
    wrstrb_0010 <= (((((~wr_a[3]) & (~wr_a[2])) & wr_a[1]) & (~wr_a[0])) & cs_wr)
    wrstrb_0011 <= (((((~wr_a[3]) & (~wr_a[2])) & wr_a[1]) & wr_a[0]) & cs_wr)
    wrstrb_0100 <= (((((~wr_a[3]) & wr_a[2]) & (~wr_a[1])) & (~wr_a[0])) & cs_wr)
    wrstrb_0101 <= (((((~wr_a[3]) & wr_a[2]) & (~wr_a[1])) & wr_a[0]) & cs_wr)
    wrstrb_0110 <= (((((~wr_a[3]) & wr_a[2]) & wr_a[1]) & (~wr_a[0])) & cs_wr)
    wrstrb_0111 <= (((((~wr_a[3]) & wr_a[2]) & wr_a[1]) & wr_a[0]) & cs_wr)
    wrstrb_1000 <= ((((wr_a[3] & (~wr_a[2])) & (~wr_a[1])) & (~wr_a[0])) & cs_wr)
    wrstrb_1001 <= ((((wr_a[3] & (~wr_a[2])) & (~wr_a[1])) & wr_a[0]) & cs_wr)
    wrstrb_1010 <= ((((wr_a[3] & (~wr_a[2])) & wr_a[1]) & (~wr_a[0])) & cs_wr)
    wrstrb_1011 <= ((((wr_a[3] & (~wr_a[2])) & wr_a[1]) & wr_a[0]) & cs_wr)
    wrstrb_1100 <= ((((wr_a[3] & wr_a[2]) & (~wr_a[1])) & (~wr_a[0])) & cs_wr)
    wrstrb_1101 <= ((((wr_a[3] & wr_a[2]) & (~wr_a[1])) & wr_a[0]) & cs_wr)
    wrstrb_1110 <= ((((wr_a[3] & wr_a[2]) & wr_a[1]) & (~wr_a[0])) & cs_wr)
    wrstrb_1111 <= ((((wr_a[3] & wr_a[2]) & wr_a[1]) & wr_a[0]) & cs_wr)
    dout <= case_expr(rd_a, {
      0 => mem_0000,
      1 => mem_0001,
      2 => mem_0010,
      3 => mem_0011,
      4 => mem_0100,
      5 => mem_0101,
      6 => mem_0110,
      7 => mem_0111,
      8 => mem_1000,
      9 => mem_1001,
      10 => mem_1010,
      11 => mem_1011,
      12 => mem_1100,
      13 => mem_1101,
      14 => mem_1110,
      15 => mem_1111
    }, default: mem_0000, width: 10)
    mem_0000 <= self.U_dff_mem0000_q
    mem_0001 <= self.U_dff_mem0001_q
    mem_0010 <= self.U_dff_mem0010_q
    mem_0011 <= self.U_dff_mem0011_q
    mem_0100 <= self.U_dff_mem0100_q
    mem_0101 <= self.U_dff_mem0101_q
    mem_0110 <= self.U_dff_mem0110_q
    mem_0111 <= self.U_dff_mem0111_q
    mem_1000 <= self.U_dff_mem1000_q
    mem_1001 <= self.U_dff_mem1001_q
    mem_1010 <= self.U_dff_mem1010_q
    mem_1011 <= self.U_dff_mem1011_q
    mem_1100 <= self.U_dff_mem1100_q
    mem_1101 <= self.U_dff_mem1101_q
    mem_1110 <= self.U_dff_mem1110_q
    mem_1111 <= self.U_dff_mem1111_q
  end
end

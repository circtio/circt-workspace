# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_aluaddsub.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_aluaddsub.v:35 (fixed configuration)
class SparcExuAluaddsub < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_aluaddsub"
  end

  output :adder_out, width: 64
  output :spr_out, width: 64
  output :alu_ecl_cout64_e_l
  output :alu_ecl_cout32_e
  output :alu_ecl_adderin2_63_e
  output :alu_ecl_adderin2_31_e
  input :clk
  input :se
  input :byp_alu_rs1_data_e, width: 64
  input :byp_alu_rs2_data_e, width: 64
  input :ecl_alu_cin_e
  input :ifu_exu_invert_d

  wire :rs2_data, width: 64
  wire :rs1_data, width: 64
  wire :subtract_d, width: 64
  wire :subtract_e, width: 64
  wire :cout64_e
  wire :sub_dff_q, width: 64
  wire :sub_dff_si, width: 64
  wire :adder_adder_out, width: 64
  wire :spr_spr_out, width: 64

  instance :sub_dff, DffS79, SIZE: 64
  port :subtract_d => [:sub_dff, :din]
  port :clk => [:sub_dff, :clk]
  port [:sub_dff, :q] => :sub_dff_q
  port :se => [:sub_dff, :se]
  port :sub_dff_si => [:sub_dff, :si]

  instance :adder, SparcExuAluadder64
  port :rs1_data => [:adder, :rs1_data]
  port :rs2_data => [:adder, :rs2_data]
  port :ecl_alu_cin_e => [:adder, :cin]
  port [:adder, :adder_out] => :adder_adder_out
  port [:adder, :cout32] => :alu_ecl_cout32_e
  port [:adder, :cout64] => :cout64_e

  instance :spr, SparcExuAluspr
  port [:spr, :spr_out] => :spr_spr_out
  port :rs1_data => [:spr, :rs1_data]
  port :rs2_data => [:spr, :rs2_data]
  port :ecl_alu_cin_e => [:spr, :cin]

  behavior do
    subtract_d <= ifu_exu_invert_d.replicate(64)
    rs1_data <= byp_alu_rs1_data_e
    rs2_data <= (byp_alu_rs2_data_e ^ subtract_e)
    alu_ecl_adderin2_63_e <= rs2_data[63]
    alu_ecl_adderin2_31_e <= rs2_data[31]
    alu_ecl_cout64_e_l <= (~cout64_e)
    subtract_e <= sub_dff_q
    sub_dff_si <= lit(0, width: 64)
    adder_out <= adder_adder_out
    spr_out <= spr_spr_out
  end
end

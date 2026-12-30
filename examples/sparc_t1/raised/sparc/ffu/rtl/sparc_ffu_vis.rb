# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu_vis.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu_vis.v:28 (fixed configuration)
class SparcFfuVis < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu_vis"
  end

  output :vis_dp_rd_data, width: 64
  input :dp_vis_rs1_data, width: 64
  input :dp_vis_rs2_data, width: 64
  input :ctl_vis_sel_add
  input :ctl_vis_sel_log
  input :ctl_vis_sel_align
  input :ctl_vis_add32
  input :ctl_vis_subtract
  input :ctl_vis_cin
  input :ctl_vis_align0
  input :ctl_vis_align2
  input :ctl_vis_align4
  input :ctl_vis_align6
  input :ctl_vis_align_odd
  input :ctl_vis_log_sel_pass
  input :ctl_vis_log_sel_nand
  input :ctl_vis_log_sel_nor
  input :ctl_vis_log_sel_xor
  input :ctl_vis_log_invert_rs1
  input :ctl_vis_log_invert_rs2
  input :ctl_vis_log_constant
  input :ctl_vis_log_pass_const
  input :ctl_vis_log_pass_rs1
  input :ctl_vis_log_pass_rs2

  wire :align_data1, width: 72
  wire :align_rs1, width: 64
  wire :align_rs2, width: 56
  wire :add_out, width: 64
  wire :log_out, width: 64
  wire :align_out, width: 64
  wire :add_in_rs1, width: 64
  wire :add_in_rs2, width: 64
  wire :logic_nor, width: 64
  wire :logic_pass, width: 64
  wire :logic_xor, width: 64
  wire :logic_nand, width: 64
  wire :logic_rs1, width: 64
  wire :logic_rs2, width: 64
  wire :part_adder_hi_z, width: 32
  wire :part_adder_hi_a, width: 32
  wire :part_adder_hi_b, width: 32
  wire :part_adder_lo_z, width: 32
  wire :part_adder_lo_a, width: 32
  wire :part_adder_lo_b, width: 32
  wire :align_rs1_buf_dout, width: 64
  wire :align_rs2_buf_dout, width: 56
  wire :align_rs2_buf_in, width: 56
  wire :falign_mux1_dout, width: 72
  wire :falign_mux1_in0, width: 72
  wire :falign_mux1_in1, width: 72
  wire :falign_mux1_in2, width: 72
  wire :falign_mux1_in3, width: 72
  wire :falign_mux2_dout, width: 64
  wire :falign_mux2_in0, width: 64
  wire :falign_mux2_in1, width: 64
  wire :pass_mux_dout, width: 64
  wire :pass_mux_in0, width: 64
  wire :logic_mux_dout, width: 64
  wire :output_mux_dout, width: 64

  instance :part_adder_hi, SparcFfuPartAdd32
  port [:part_adder_hi, :z] => :part_adder_hi_z
  port :part_adder_hi_a => [:part_adder_hi, :a]
  port :part_adder_hi_b => [:part_adder_hi, :b]
  port :ctl_vis_cin => [:part_adder_hi, :cin]
  port :ctl_vis_add32 => [:part_adder_hi, :add32]

  instance :part_adder_lo, SparcFfuPartAdd32
  port [:part_adder_lo, :z] => :part_adder_lo_z
  port :part_adder_lo_a => [:part_adder_lo, :a]
  port :part_adder_lo_b => [:part_adder_lo, :b]
  port :ctl_vis_cin => [:part_adder_lo, :cin]
  port :ctl_vis_add32 => [:part_adder_lo, :add32]

  instance :align_rs1_buf, DpBuffer338, SIZE: 64
  port [:align_rs1_buf, :dout] => :align_rs1_buf_dout
  port :dp_vis_rs1_data => [:align_rs1_buf, :_in]

  instance :align_rs2_buf, DpBuffer398, SIZE: 56
  port [:align_rs2_buf, :dout] => :align_rs2_buf_dout
  port :align_rs2_buf_in => [:align_rs2_buf, :_in]

  instance :falign_mux1, Mux4ds399, SIZE: 72
  port [:falign_mux1, :dout] => :falign_mux1_dout
  port :falign_mux1_in0 => [:falign_mux1, :in0]
  port :falign_mux1_in1 => [:falign_mux1, :in1]
  port :falign_mux1_in2 => [:falign_mux1, :in2]
  port :falign_mux1_in3 => [:falign_mux1, :in3]
  port :ctl_vis_align0 => [:falign_mux1, :sel0]
  port :ctl_vis_align2 => [:falign_mux1, :sel1]
  port :ctl_vis_align4 => [:falign_mux1, :sel2]
  port :ctl_vis_align6 => [:falign_mux1, :sel3]

  instance :falign_mux2, DpMux2es277, SIZE: 64
  port [:falign_mux2, :dout] => :falign_mux2_dout
  port :falign_mux2_in0 => [:falign_mux2, :in0]
  port :falign_mux2_in1 => [:falign_mux2, :in1]
  port :ctl_vis_align_odd => [:falign_mux2, :sel]

  instance :pass_mux, Mux3ds161, SIZE: 64
  port [:pass_mux, :dout] => :pass_mux_dout
  port :pass_mux_in0 => [:pass_mux, :in0]
  port :logic_rs1 => [:pass_mux, :in1]
  port :logic_rs2 => [:pass_mux, :in2]
  port :ctl_vis_log_pass_const => [:pass_mux, :sel0]
  port :ctl_vis_log_pass_rs1 => [:pass_mux, :sel1]
  port :ctl_vis_log_pass_rs2 => [:pass_mux, :sel2]

  instance :logic_mux, Mux4ds160, SIZE: 64
  port [:logic_mux, :dout] => :logic_mux_dout
  port :logic_nor => [:logic_mux, :in0]
  port :logic_nand => [:logic_mux, :in1]
  port :logic_xor => [:logic_mux, :in2]
  port :logic_pass => [:logic_mux, :in3]
  port :ctl_vis_log_sel_nor => [:logic_mux, :sel0]
  port :ctl_vis_log_sel_nand => [:logic_mux, :sel1]
  port :ctl_vis_log_sel_xor => [:logic_mux, :sel2]
  port :ctl_vis_log_sel_pass => [:logic_mux, :sel3]

  instance :output_mux, Mux3ds161, SIZE: 64
  port [:output_mux, :dout] => :output_mux_dout
  port :add_out => [:output_mux, :in0]
  port :log_out => [:output_mux, :in1]
  port :align_out => [:output_mux, :in2]
  port :ctl_vis_sel_add => [:output_mux, :sel0]
  port :ctl_vis_sel_log => [:output_mux, :sel1]
  port :ctl_vis_sel_align => [:output_mux, :sel2]

  behavior do
    add_in_rs1 <= dp_vis_rs1_data
    add_in_rs2 <= (dp_vis_rs2_data ^ ctl_vis_subtract.replicate(64))
    logic_rs1 <= (dp_vis_rs1_data ^ ctl_vis_log_invert_rs1.replicate(64))
    logic_rs2 <= (dp_vis_rs2_data ^ ctl_vis_log_invert_rs2.replicate(64))
    logic_nor <= (~(logic_rs1 | logic_rs2))
    logic_nand <= (~(logic_rs1 & logic_rs2))
    logic_xor <= (logic_rs1 ^ logic_rs2)
    part_adder_hi_a <= add_in_rs1[63..32]
    part_adder_hi_b <= add_in_rs2[63..32]
    part_adder_lo_a <= add_in_rs1[31..0]
    part_adder_lo_b <= add_in_rs2[31..0]
    align_rs1 <= align_rs1_buf_dout
    align_rs2 <= align_rs2_buf_dout
    align_rs2_buf_in <= dp_vis_rs2_data[63..8]
    align_data1 <= falign_mux1_dout
    falign_mux1_in0 <= cat(align_rs1, align_rs2[55..48])
    falign_mux1_in1 <= cat(align_rs1[47..0], align_rs2[55..32])
    falign_mux1_in2 <= cat(align_rs1[31..0], align_rs2[55..16])
    falign_mux1_in3 <= cat(align_rs1[15..0], align_rs2)
    align_out <= falign_mux2_dout
    falign_mux2_in0 <= align_data1[71..8]
    falign_mux2_in1 <= align_data1[63..0]
    logic_pass <= pass_mux_dout
    pass_mux_in0 <= ctl_vis_log_constant.replicate(64)
    log_out <= logic_mux_dout
    vis_dp_rd_data <= output_mux_dout
    add_out <= cat(part_adder_hi_z, part_adder_lo_z)
  end
end

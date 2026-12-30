# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_alulogic.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_alulogic.v:33 (fixed configuration)
class SparcExuAlulogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_alulogic"
  end

  output :logic_out, width: 64
  input :rs1_data, width: 64
  input :rs2_data, width: 64
  input :isand
  input :isor
  input :isxor
  input :pass_rs2_data
  input :inv_logic
  input :ifu_exu_sethi_inst_e

  wire :rs1_data_bf1, width: 64
  wire :rs2_data_bf1, width: 64
  wire :mov_data, width: 64
  wire :result_and, width: 64
  wire :result_or, width: 64
  wire :result_xor, width: 64
  wire :rs2_xor_invert, width: 64
  wire :logic_mux_dout, width: 64
  wire :rs1_data_buf_dout, width: 64
  wire :rs2_data_buf_dout, width: 64
  wire :rs2_data_buf2_dout, width: 32
  wire :rs2_data_buf2_in, width: 32
  wire :mov_data_63_32, width: 32

  instance :logic_mux, Mux4ds160, SIZE: 64
  port [:logic_mux, :dout] => :logic_mux_dout
  port :result_and => [:logic_mux, :in0]
  port :result_or => [:logic_mux, :in1]
  port :result_xor => [:logic_mux, :in2]
  port :mov_data => [:logic_mux, :in3]
  port :isand => [:logic_mux, :sel0]
  port :isor => [:logic_mux, :sel1]
  port :isxor => [:logic_mux, :sel2]
  port :pass_rs2_data => [:logic_mux, :sel3]

  instance :rs1_data_buf, DpBuffer338, SIZE: 64
  port [:rs1_data_buf, :dout] => :rs1_data_buf_dout
  port :rs1_data => [:rs1_data_buf, :_in]

  instance :rs2_data_buf, DpBuffer338, SIZE: 64
  port [:rs2_data_buf, :dout] => :rs2_data_buf_dout
  port :rs2_data => [:rs2_data_buf, :_in]

  instance :rs2_data_buf2, DpBuffer445, SIZE: 32
  port [:rs2_data_buf2, :dout] => :rs2_data_buf2_dout
  port :rs2_data_buf2_in => [:rs2_data_buf2, :_in]

  behavior do
    rs2_xor_invert <= (rs2_data_bf1 ^ inv_logic.replicate(64))
    result_and <= (rs1_data_bf1 & rs2_xor_invert)
    result_or <= (rs1_data_bf1 | rs2_xor_invert)
    result_xor <= (rs1_data_bf1 ^ rs2_xor_invert)
    logic_out <= logic_mux_dout
    rs1_data_bf1 <= rs1_data_buf_dout
    rs2_data_bf1 <= rs2_data_buf_dout
    rs2_data_buf2_in <= rs2_data_bf1[31..0]
    mov_data_63_32 <= (rs2_data_bf1[63..32] & (~ifu_exu_sethi_inst_e).replicate(32))
    mov_data <= cat(mov_data_63_32, rs2_data_buf2_dout)
  end
end

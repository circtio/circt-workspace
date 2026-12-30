# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_mul_dp.v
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

# design/sys/iop/sparc/mul/rtl/sparc_mul_dp.v:28 (fixed configuration)
class SparcMulDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_mul_dp"
  end

  input :ecl_mul_rs1_data, width: 64
  input :ecl_mul_rs2_data, width: 64
  input :spu_mul_op1_data, width: 64
  input :spu_mul_op2_data, width: 64
  input :valid
  input :spick
  input :byp_sel
  input :byp_imm
  input :acc_imm
  input :acc_actc2
  input :acc_actc3
  input :acc_actc5
  input :acc_reg_enb
  input :acc_reg_rst
  input :acc_reg_shf
  input :x2
  output :mul_data_out, width: 64
  input :rst_l
  input :si
  output :so
  input :se
  input :rclk

  wire :mul_op1_d, width: 64
  wire :mul_op2_d, width: 64
  wire :bypreg, width: 64
  wire :mux1_reg, width: 32
  wire :mux1_mou, width: 32
  wire :mux2_reg, width: 97
  wire :areg, width: 97
  wire :mout, width: 136
  wire :acc_reg_in, width: 136
  wire :acc_reg, width: 136
  wire :op2_s0
  wire :op2_s1
  wire :op2_s2
  wire :acc_reg_shf2
  wire :clk_enb1
  wire :clk
  wire :mulcore_rs1_l, width: 64
  wire :mulcore_accreg, width: 7
  wire :mulcore_si
  wire :mulcore_mul_step
  wire :dffshf_si
  wire :accum_si, width: 136
  wire :ckbuf_1_enb_l
  wire :ckbuf_1_tmb_l
  wire :areg_31_0, width: 32
  wire :areg_96_32, width: 65

  instance :mulcore, Mul64
  port :mulcore_rs1_l => [:mulcore, :rs1_l]
  port :mul_op2_d => [:mulcore, :rs2]
  port :valid => [:mulcore, :valid]
  port :areg => [:mulcore, :areg]
  port :mulcore_accreg => [:mulcore, :accreg]
  port :x2 => [:mulcore, :x2]
  port [:mulcore, :out] => :mout
  port :clk => [:mulcore, :rclk]
  port :mulcore_si => [:mulcore, :si]
  port :se => [:mulcore, :se]
  port :rst_l => [:mulcore, :mul_rst_l]
  port :mulcore_mul_step => [:mulcore, :mul_step]

  instance :dffshf, DffS0, SIZE: 1
  port :acc_reg_shf => [:dffshf, :din]
  port :clk => [:dffshf, :clk]
  port [:dffshf, :q] => :acc_reg_shf2
  port :se => [:dffshf, :se]
  port :dffshf_si => [:dffshf, :si]

  instance :accum, DffrS393, SIZE: 136
  port :acc_reg_in => [:accum, :din]
  port :clk_enb1 => [:accum, :clk]
  port :acc_reg_rst => [:accum, :rst]
  port [:accum, :q] => :acc_reg
  port :se => [:accum, :se]
  port :accum_si => [:accum, :si]

  instance :ckbuf_1, ClkenBuf
  port [:ckbuf_1, :clk] => :clk_enb1
  port :clk => [:ckbuf_1, :rclk]
  port :ckbuf_1_enb_l => [:ckbuf_1, :enb_l]
  port :ckbuf_1_tmb_l => [:ckbuf_1, :tmb_l]

  behavior do
    clk <= rclk
    mul_op1_d <= ((spick.replicate(64) & spu_mul_op1_data) | ((~spick).replicate(64) & ecl_mul_rs1_data))
    op2_s0 <= (~spick)
    op2_s1 <= (spick & byp_sel)
    op2_s2 <= (spick & (~byp_sel))
    _mul_op2_d_1 = mux(op2_s0, ecl_mul_rs2_data, mux(op2_s1, bypreg, mux(op2_s2, spu_mul_op2_data, lit(0, width: 64))))
    mul_op2_d <= mux((((op2_s0 & op2_s1) | (op2_s0 & op2_s2)) | (op2_s1 & op2_s2)), lit(0, width: 64), _mul_op2_d_1)
    mux1_reg <= mux(acc_actc2, acc_reg[31..0], acc_reg[63..32])
    mux1_mou <= mux((acc_actc2 & acc_actc5), mout[31..0], mout[63..32])
    mux2_reg <= mux(acc_imm, cat(mout[128..64], mux1_mou), cat(acc_reg[128..64], mux1_reg))
    acc_reg_in <= mux(acc_reg_shf, cat(lit(0, width: 64), acc_reg[135..64]), mout)
    mul_data_out <= mux(acc_reg_shf2, acc_reg[63..0], mout[63..0])
    bypreg <= mux(byp_imm, mout[63..0], acc_reg[63..0])
    mulcore_rs1_l <= (~mul_op1_d)
    mulcore_accreg <= acc_reg[135..129]
    mulcore_si <= lit(0, width: 1)
    mulcore_mul_step <= lit(1, width: 1)
    dffshf_si <= lit(0, width: 1)
    accum_si <= lit(0, width: 136)
    ckbuf_1_enb_l <= (~(acc_reg_enb | acc_reg_rst))
    ckbuf_1_tmb_l <= (~se)
    areg_31_0 <= (mux2_reg[31..0] & (acc_actc3 | acc_actc2).replicate(32))
    areg_96_32 <= (mux2_reg[96..32] & acc_actc3.replicate(65))
    areg <= cat(areg_96_32, areg_31_0)
    so <= lit(0, width: 1)
  end
end

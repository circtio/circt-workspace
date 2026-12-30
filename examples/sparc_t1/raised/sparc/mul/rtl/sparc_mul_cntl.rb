# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_mul_cntl.v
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

# design/sys/iop/sparc/mul/rtl/sparc_mul_cntl.v:21 (fixed configuration)
class SparcMulCntl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "sparc_mul_cntl"
  end

  input :ecl_mul_req_vld
  input :spu_mul_req_vld
  input :spu_mul_acc
  input :spu_mul_areg_shf
  input :spu_mul_areg_rst
  input :spu_mul_mulres_lshft
  output :c0_act
  output :spick
  output :byp_sel
  output :byp_imm
  output :acc_imm
  output :acc_actc2
  output :acc_actc3
  output :acc_actc5
  output :acc_reg_enb
  output :acc_reg_rst
  output :acc_reg_shf
  output :x2
  output :mul_ecl_ack
  output :mul_spu_ack
  output :mul_spu_shf_ack
  input :rst_l
  input :rclk

  wire :mul_ecl_ack_d
  wire :mul_spu_ack_d
  wire :c1_act
  wire :c2_act
  wire :c3_act
  wire :favor_e
  wire :acc_actc1
  wire :acc_actc4
  wire :exu_req_vld
  wire :spu_req_vld
  wire :epick
  wire :nobyps
  wire :noshft
  wire :acc_reg_shf_in
  wire :spu_mul_byp
  wire :clk

  sequential clock: :clk do
    mul_ecl_ack_d <= (rst_l & epick)
    mul_spu_ack_d <= (rst_l & spick)
    c1_act <= (rst_l & c0_act)
    c2_act <= (rst_l & c1_act)
    c3_act <= (rst_l & c2_act)
    favor_e <= (rst_l & (mul_spu_ack_d & (~mul_ecl_ack_d)))
  end

  sequential clock: :clk do
    acc_reg_shf <= (rst_l & acc_reg_shf_in)
    acc_reg_rst <= spu_mul_areg_rst
    acc_actc1 <= (rst_l & (spick & spu_mul_acc))
    acc_actc2 <= (rst_l & acc_actc1)
    acc_actc3 <= (rst_l & acc_actc2)
    acc_actc4 <= (rst_l & acc_actc3)
    acc_actc5 <= (rst_l & acc_actc4)
  end

  behavior do
    spu_mul_byp <= (~spu_mul_acc)
    clk <= rclk
    c0_act <= (epick | spick)
    nobyps <= (((c1_act | acc_actc2) | acc_actc3) | acc_actc4)
    x2 <= (spick & spu_mul_mulres_lshft)
    exu_req_vld <= (ecl_mul_req_vld & (~c1_act))
    spu_req_vld <= ((spu_mul_req_vld & (~c1_act)) & (~(nobyps & spu_mul_byp)))
    epick <= (exu_req_vld & (favor_e | (~spu_req_vld)))
    spick <= (spu_req_vld & ((~favor_e) | (~exu_req_vld)))
    mul_spu_ack <= (rst_l & spick)
    mul_ecl_ack <= (rst_l & epick)
    byp_sel <= (spick & spu_mul_byp)
    noshft <= (((acc_actc1 | acc_actc2) | c3_act) | acc_actc4)
    acc_reg_shf_in <= ((spu_mul_areg_shf & (~noshft)) & (~acc_reg_shf))
    mul_spu_shf_ack <= acc_reg_shf
    byp_imm <= acc_actc5
    acc_imm <= ((acc_actc2 & acc_actc4) | ((acc_actc2 | acc_actc3) & acc_actc5))
    acc_reg_enb <= (acc_actc5 | acc_reg_shf)
  end
end

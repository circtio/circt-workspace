# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_mul_top.v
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

# design/sys/iop/sparc/mul/rtl/sparc_mul_top.v:21 (fixed configuration)
class SparcMulTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_mul_top"
  end

  output :mul_exu_ack
  output :mul_spu_ack
  output :mul_spu_shf_ack
  output :mul_data_out, width: 64
  output :so
  input :rclk
  input :grst_l
  input :arst_l
  input :exu_mul_input_vld
  input :exu_mul_rs1_data, width: 64
  input :exu_mul_rs2_data, width: 64
  input :spu_mul_req_vld
  input :spu_mul_acc
  input :spu_mul_areg_shf
  input :spu_mul_areg_rst
  input :spu_mul_op1_data, width: 64
  input :spu_mul_op2_data, width: 64
  input :spu_mul_mulres_lshft
  input :si
  input :se

  wire :acc_imm
  wire :acc_actc2
  wire :acc_actc3
  wire :acc_actc5
  wire :acc_reg_enb
  wire :acc_reg_rst
  wire :acc_reg_shf
  wire :byp_sel
  wire :byp_imm
  wire :spick
  wire :x2
  wire :c0_act
  wire :rst_l
  wire :clk
  wire :rstff_si
  wire :dpath_si

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :rst_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :control, SparcMulCntl
  port :exu_mul_input_vld => [:control, :ecl_mul_req_vld]
  port :spu_mul_req_vld => [:control, :spu_mul_req_vld]
  port :spu_mul_acc => [:control, :spu_mul_acc]
  port :spu_mul_areg_shf => [:control, :spu_mul_areg_shf]
  port :spu_mul_areg_rst => [:control, :spu_mul_areg_rst]
  port :spu_mul_mulres_lshft => [:control, :spu_mul_mulres_lshft]
  port [:control, :c0_act] => :c0_act
  port [:control, :spick] => :spick
  port [:control, :byp_sel] => :byp_sel
  port [:control, :byp_imm] => :byp_imm
  port [:control, :acc_imm] => :acc_imm
  port [:control, :acc_actc2] => :acc_actc2
  port [:control, :acc_actc3] => :acc_actc3
  port [:control, :acc_actc5] => :acc_actc5
  port [:control, :acc_reg_enb] => :acc_reg_enb
  port [:control, :acc_reg_rst] => :acc_reg_rst
  port [:control, :acc_reg_shf] => :acc_reg_shf
  port [:control, :x2] => :x2
  port [:control, :mul_ecl_ack] => :mul_exu_ack
  port [:control, :mul_spu_ack] => :mul_spu_ack
  port [:control, :mul_spu_shf_ack] => :mul_spu_shf_ack
  port :rst_l => [:control, :rst_l]
  port :clk => [:control, :rclk]

  instance :dpath, SparcMulDp
  port :exu_mul_rs1_data => [:dpath, :ecl_mul_rs1_data]
  port :exu_mul_rs2_data => [:dpath, :ecl_mul_rs2_data]
  port :spu_mul_op1_data => [:dpath, :spu_mul_op1_data]
  port :spu_mul_op2_data => [:dpath, :spu_mul_op2_data]
  port :c0_act => [:dpath, :valid]
  port :spick => [:dpath, :spick]
  port :byp_sel => [:dpath, :byp_sel]
  port :byp_imm => [:dpath, :byp_imm]
  port :acc_imm => [:dpath, :acc_imm]
  port :acc_actc2 => [:dpath, :acc_actc2]
  port :acc_actc3 => [:dpath, :acc_actc3]
  port :acc_actc5 => [:dpath, :acc_actc5]
  port :acc_reg_enb => [:dpath, :acc_reg_enb]
  port :acc_reg_rst => [:dpath, :acc_reg_rst]
  port :acc_reg_shf => [:dpath, :acc_reg_shf]
  port :x2 => [:dpath, :x2]
  port [:dpath, :mul_data_out] => :mul_data_out
  port :rst_l => [:dpath, :rst_l]
  port :dpath_si => [:dpath, :si]
  port :se => [:dpath, :se]
  port :clk => [:dpath, :rclk]

  behavior do
    clk <= rclk
    rstff_si <= lit(0, width: 1)
    dpath_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_div.v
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

# design/sys/iop/fpu/rtl/fpu_div.v:28 (fixed configuration)
class FpuDiv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_div"
  end

  input :inq_op, width: 8
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_in1, width: 64
  input :inq_in1_53_0_neq_0
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2, width: 64
  input :inq_in2_53_0_neq_0
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :inq_div
  input :div_dest_rdy
  input :fdiv_clken_l
  input :fdiv_clken_l_div_exp_buf1
  input :arst_l
  input :grst_l
  input :rclk
  output :div_pipe_active
  output :d1stg_step
  output :d8stg_fdiv_in
  output :div_id_out_in, width: 10
  output :div_exc_out, width: 5
  output :d8stg_fdivd
  output :d8stg_fdivs
  output :div_sign_out
  output :div_exp_outa, width: 11
  output :div_frac_outa, width: 52
  input :se
  input :si
  output :so

  wire :d1stg_snan_sng_in1
  wire :d1stg_snan_dbl_in1
  wire :d1stg_snan_sng_in2
  wire :d1stg_snan_dbl_in2
  wire :d1stg_dblop
  wire :d234stg_fdiv
  wire :d3stg_fdiv
  wire :d4stg_fdiv
  wire :d5stg_fdiva
  wire :d5stg_fdivb
  wire :d5stg_fdivs
  wire :d5stg_fdivd
  wire :d6stg_fdiv
  wire :d6stg_fdivs
  wire :d6stg_fdivd
  wire :d7stg_fdiv
  wire :d7stg_fdivd
  wire :div_norm_frac_in1_dbl_norm
  wire :div_norm_frac_in1_dbl_dnrm
  wire :div_norm_frac_in1_sng_norm
  wire :div_norm_frac_in1_sng_dnrm
  wire :div_norm_frac_in2_dbl_norm
  wire :div_norm_frac_in2_dbl_dnrm
  wire :div_norm_frac_in2_sng_norm
  wire :div_norm_frac_in2_sng_dnrm
  wire :div_norm_inf
  wire :div_norm_qnan
  wire :div_norm_zero
  wire :div_frac_add_in2_load
  wire :d6stg_frac_out_shl1
  wire :d6stg_frac_out_nosh
  wire :div_frac_add_in1_add
  wire :div_frac_add_in1_load
  wire :d7stg_rndup_inv
  wire :d7stg_to_0
  wire :d7stg_to_0_inv
  wire :div_frac_out_add_in1
  wire :div_frac_out_add
  wire :div_frac_out_shl1_dbl
  wire :div_frac_out_shl1_sng
  wire :div_frac_out_of
  wire :div_frac_out_load
  wire :div_expadd1_in1_dbl
  wire :div_expadd1_in1_sng
  wire :div_expadd1_in2_exp_in2_dbl
  wire :div_expadd1_in2_exp_in2_sng
  wire :div_exp1_expadd1
  wire :div_exp1_0835
  wire :div_exp1_0118
  wire :div_exp1_zero
  wire :div_exp1_load
  wire :div_expadd2_in1_exp_out
  wire :div_expadd2_no_decr_inv
  wire :div_expadd2_cin
  wire :div_exp_out_expadd22_inv
  wire :div_exp_out_expadd2
  wire :div_exp_out_of
  wire :div_exp_out_exp_out
  wire :div_exp_out_load
  wire :div_exp1, width: 13
  wire :div_expadd2
  wire :div_exp_out, width: 13
  wire :div_shl_cnt, width: 6
  wire :d6stg_frac_0
  wire :d6stg_frac_1
  wire :d6stg_frac_2
  wire :d6stg_frac_29
  wire :d6stg_frac_30
  wire :d6stg_frac_31
  wire :div_frac_add_in1_neq_0
  wire :div_frac_add_52_inv
  wire :div_frac_add_52_inva
  wire :div_frac_out, width: 2
  wire :scan_out_fpu_div_ctl
  wire :scan_out_fpu_div_exp_dp
  wire :fpu_div_ctl_inq_in1_51
  wire :fpu_div_ctl_inq_in1_54
  wire :fpu_div_ctl_inq_in2_51
  wire :fpu_div_ctl_inq_in2_54
  wire :fpu_div_ctl_inq_in1_63
  wire :fpu_div_ctl_inq_in2_63
  wire :fpu_div_ctl_div_frac_out_54
  wire :fpu_div_ctl_div_frac_out_53
  wire :fpu_div_ctl_div_id_out_in, width: 10
  wire :fpu_div_ctl_div_exc_out, width: 5
  wire :fpu_div_exp_dp_inq_in1, width: 11
  wire :fpu_div_exp_dp_inq_in2, width: 11
  wire :fpu_div_exp_dp_div_exp1, width: 13
  wire :fpu_div_exp_dp_div_expadd2_12
  wire :fpu_div_exp_dp_div_exp_out, width: 13
  wire :fpu_div_exp_dp_div_exp_outa, width: 11
  wire :fpu_div_frac_dp_inq_in1, width: 55
  wire :fpu_div_frac_dp_inq_in2, width: 55
  wire :fpu_div_frac_dp_div_shl_cnt, width: 6
  wire :fpu_div_frac_dp_div_frac_out_54_53, width: 2
  wire :fpu_div_frac_dp_div_frac_outa, width: 52

  instance :fpu_div_ctl, FpuDivCtl
  port :fpu_div_ctl_inq_in1_51 => [:fpu_div_ctl, :inq_in1_51]
  port :fpu_div_ctl_inq_in1_54 => [:fpu_div_ctl, :inq_in1_54]
  port :inq_in1_53_0_neq_0 => [:fpu_div_ctl, :inq_in1_53_0_neq_0]
  port :inq_in1_50_0_neq_0 => [:fpu_div_ctl, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0 => [:fpu_div_ctl, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0 => [:fpu_div_ctl, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs => [:fpu_div_ctl, :inq_in1_exp_neq_ffs]
  port :fpu_div_ctl_inq_in2_51 => [:fpu_div_ctl, :inq_in2_51]
  port :fpu_div_ctl_inq_in2_54 => [:fpu_div_ctl, :inq_in2_54]
  port :inq_in2_53_0_neq_0 => [:fpu_div_ctl, :inq_in2_53_0_neq_0]
  port :inq_in2_50_0_neq_0 => [:fpu_div_ctl, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0 => [:fpu_div_ctl, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0 => [:fpu_div_ctl, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs => [:fpu_div_ctl, :inq_in2_exp_neq_ffs]
  port :inq_op => [:fpu_div_ctl, :inq_op]
  port :div_exp1 => [:fpu_div_ctl, :div_exp1]
  port :div_dest_rdy => [:fpu_div_ctl, :div_dest_rdy]
  port :inq_rnd_mode => [:fpu_div_ctl, :inq_rnd_mode]
  port :inq_id => [:fpu_div_ctl, :inq_id]
  port :fpu_div_ctl_inq_in1_63 => [:fpu_div_ctl, :inq_in1_63]
  port :fpu_div_ctl_inq_in2_63 => [:fpu_div_ctl, :inq_in2_63]
  port :inq_div => [:fpu_div_ctl, :inq_div]
  port :div_exp_out => [:fpu_div_ctl, :div_exp_out]
  port :div_frac_add_52_inva => [:fpu_div_ctl, :div_frac_add_52_inva]
  port :div_frac_add_in1_neq_0 => [:fpu_div_ctl, :div_frac_add_in1_neq_0]
  port :fpu_div_ctl_div_frac_out_54 => [:fpu_div_ctl, :div_frac_out_54]
  port :d6stg_frac_0 => [:fpu_div_ctl, :d6stg_frac_0]
  port :d6stg_frac_1 => [:fpu_div_ctl, :d6stg_frac_1]
  port :d6stg_frac_2 => [:fpu_div_ctl, :d6stg_frac_2]
  port :d6stg_frac_29 => [:fpu_div_ctl, :d6stg_frac_29]
  port :d6stg_frac_30 => [:fpu_div_ctl, :d6stg_frac_30]
  port :d6stg_frac_31 => [:fpu_div_ctl, :d6stg_frac_31]
  port :fpu_div_ctl_div_frac_out_53 => [:fpu_div_ctl, :div_frac_out_53]
  port :div_expadd2 => [:fpu_div_ctl, :div_expadd2_12]
  port :arst_l => [:fpu_div_ctl, :arst_l]
  port :grst_l => [:fpu_div_ctl, :grst_l]
  port :rclk => [:fpu_div_ctl, :rclk]
  port [:fpu_div_ctl, :div_pipe_active] => :div_pipe_active
  port [:fpu_div_ctl, :d1stg_snan_sng_in1] => :d1stg_snan_sng_in1
  port [:fpu_div_ctl, :d1stg_snan_dbl_in1] => :d1stg_snan_dbl_in1
  port [:fpu_div_ctl, :d1stg_snan_sng_in2] => :d1stg_snan_sng_in2
  port [:fpu_div_ctl, :d1stg_snan_dbl_in2] => :d1stg_snan_dbl_in2
  port [:fpu_div_ctl, :d1stg_step] => :d1stg_step
  port [:fpu_div_ctl, :d1stg_dblop] => :d1stg_dblop
  port [:fpu_div_ctl, :d234stg_fdiv] => :d234stg_fdiv
  port [:fpu_div_ctl, :d3stg_fdiv] => :d3stg_fdiv
  port [:fpu_div_ctl, :d4stg_fdiv] => :d4stg_fdiv
  port [:fpu_div_ctl, :d5stg_fdiva] => :d5stg_fdiva
  port [:fpu_div_ctl, :d5stg_fdivb] => :d5stg_fdivb
  port [:fpu_div_ctl, :d5stg_fdivs] => :d5stg_fdivs
  port [:fpu_div_ctl, :d5stg_fdivd] => :d5stg_fdivd
  port [:fpu_div_ctl, :d6stg_fdiv] => :d6stg_fdiv
  port [:fpu_div_ctl, :d6stg_fdivs] => :d6stg_fdivs
  port [:fpu_div_ctl, :d6stg_fdivd] => :d6stg_fdivd
  port [:fpu_div_ctl, :d7stg_fdiv] => :d7stg_fdiv
  port [:fpu_div_ctl, :d7stg_fdivd] => :d7stg_fdivd
  port [:fpu_div_ctl, :d8stg_fdiv_in] => :d8stg_fdiv_in
  port [:fpu_div_ctl, :d8stg_fdivs] => :d8stg_fdivs
  port [:fpu_div_ctl, :d8stg_fdivd] => :d8stg_fdivd
  port [:fpu_div_ctl, :div_id_out_in] => :fpu_div_ctl_div_id_out_in
  port [:fpu_div_ctl, :div_sign_out] => :div_sign_out
  port [:fpu_div_ctl, :div_exc_out] => :fpu_div_ctl_div_exc_out
  port [:fpu_div_ctl, :div_norm_frac_in1_dbl_norm] => :div_norm_frac_in1_dbl_norm
  port [:fpu_div_ctl, :div_norm_frac_in1_dbl_dnrm] => :div_norm_frac_in1_dbl_dnrm
  port [:fpu_div_ctl, :div_norm_frac_in1_sng_norm] => :div_norm_frac_in1_sng_norm
  port [:fpu_div_ctl, :div_norm_frac_in1_sng_dnrm] => :div_norm_frac_in1_sng_dnrm
  port [:fpu_div_ctl, :div_norm_frac_in2_dbl_norm] => :div_norm_frac_in2_dbl_norm
  port [:fpu_div_ctl, :div_norm_frac_in2_dbl_dnrm] => :div_norm_frac_in2_dbl_dnrm
  port [:fpu_div_ctl, :div_norm_frac_in2_sng_norm] => :div_norm_frac_in2_sng_norm
  port [:fpu_div_ctl, :div_norm_frac_in2_sng_dnrm] => :div_norm_frac_in2_sng_dnrm
  port [:fpu_div_ctl, :div_norm_inf] => :div_norm_inf
  port [:fpu_div_ctl, :div_norm_qnan] => :div_norm_qnan
  port [:fpu_div_ctl, :div_norm_zero] => :div_norm_zero
  port [:fpu_div_ctl, :div_frac_add_in2_load] => :div_frac_add_in2_load
  port [:fpu_div_ctl, :d6stg_frac_out_shl1] => :d6stg_frac_out_shl1
  port [:fpu_div_ctl, :d6stg_frac_out_nosh] => :d6stg_frac_out_nosh
  port [:fpu_div_ctl, :div_frac_add_in1_add] => :div_frac_add_in1_add
  port [:fpu_div_ctl, :div_frac_add_in1_load] => :div_frac_add_in1_load
  port [:fpu_div_ctl, :d7stg_rndup_inv] => :d7stg_rndup_inv
  port [:fpu_div_ctl, :d7stg_to_0] => :d7stg_to_0
  port [:fpu_div_ctl, :d7stg_to_0_inv] => :d7stg_to_0_inv
  port [:fpu_div_ctl, :div_frac_out_add_in1] => :div_frac_out_add_in1
  port [:fpu_div_ctl, :div_frac_out_add] => :div_frac_out_add
  port [:fpu_div_ctl, :div_frac_out_shl1_dbl] => :div_frac_out_shl1_dbl
  port [:fpu_div_ctl, :div_frac_out_shl1_sng] => :div_frac_out_shl1_sng
  port [:fpu_div_ctl, :div_frac_out_of] => :div_frac_out_of
  port [:fpu_div_ctl, :div_frac_out_load] => :div_frac_out_load
  port [:fpu_div_ctl, :div_expadd1_in1_dbl] => :div_expadd1_in1_dbl
  port [:fpu_div_ctl, :div_expadd1_in1_sng] => :div_expadd1_in1_sng
  port [:fpu_div_ctl, :div_expadd1_in2_exp_in2_dbl] => :div_expadd1_in2_exp_in2_dbl
  port [:fpu_div_ctl, :div_expadd1_in2_exp_in2_sng] => :div_expadd1_in2_exp_in2_sng
  port [:fpu_div_ctl, :div_exp1_expadd1] => :div_exp1_expadd1
  port [:fpu_div_ctl, :div_exp1_0835] => :div_exp1_0835
  port [:fpu_div_ctl, :div_exp1_0118] => :div_exp1_0118
  port [:fpu_div_ctl, :div_exp1_zero] => :div_exp1_zero
  port [:fpu_div_ctl, :div_exp1_load] => :div_exp1_load
  port [:fpu_div_ctl, :div_expadd2_in1_exp_out] => :div_expadd2_in1_exp_out
  port [:fpu_div_ctl, :div_expadd2_no_decr_inv] => :div_expadd2_no_decr_inv
  port [:fpu_div_ctl, :div_expadd2_cin] => :div_expadd2_cin
  port [:fpu_div_ctl, :div_exp_out_expadd22_inv] => :div_exp_out_expadd22_inv
  port [:fpu_div_ctl, :div_exp_out_expadd2] => :div_exp_out_expadd2
  port [:fpu_div_ctl, :div_exp_out_of] => :div_exp_out_of
  port [:fpu_div_ctl, :div_exp_out_exp_out] => :div_exp_out_exp_out
  port [:fpu_div_ctl, :div_exp_out_load] => :div_exp_out_load
  port :se => [:fpu_div_ctl, :se]
  port :si => [:fpu_div_ctl, :si]
  port [:fpu_div_ctl, :so] => :scan_out_fpu_div_ctl

  instance :fpu_div_exp_dp, FpuDivExpDp
  port :fpu_div_exp_dp_inq_in1 => [:fpu_div_exp_dp, :inq_in1]
  port :fpu_div_exp_dp_inq_in2 => [:fpu_div_exp_dp, :inq_in2]
  port :d1stg_step => [:fpu_div_exp_dp, :d1stg_step]
  port :d234stg_fdiv => [:fpu_div_exp_dp, :d234stg_fdiv]
  port :div_expadd1_in1_dbl => [:fpu_div_exp_dp, :div_expadd1_in1_dbl]
  port :div_expadd1_in1_sng => [:fpu_div_exp_dp, :div_expadd1_in1_sng]
  port :div_expadd1_in2_exp_in2_dbl => [:fpu_div_exp_dp, :div_expadd1_in2_exp_in2_dbl]
  port :div_expadd1_in2_exp_in2_sng => [:fpu_div_exp_dp, :div_expadd1_in2_exp_in2_sng]
  port :d3stg_fdiv => [:fpu_div_exp_dp, :d3stg_fdiv]
  port :d4stg_fdiv => [:fpu_div_exp_dp, :d4stg_fdiv]
  port :div_shl_cnt => [:fpu_div_exp_dp, :div_shl_cnt]
  port :div_exp1_expadd1 => [:fpu_div_exp_dp, :div_exp1_expadd1]
  port :div_exp1_0835 => [:fpu_div_exp_dp, :div_exp1_0835]
  port :div_exp1_0118 => [:fpu_div_exp_dp, :div_exp1_0118]
  port :div_exp1_zero => [:fpu_div_exp_dp, :div_exp1_zero]
  port :div_exp1_load => [:fpu_div_exp_dp, :div_exp1_load]
  port :div_expadd2_in1_exp_out => [:fpu_div_exp_dp, :div_expadd2_in1_exp_out]
  port :d5stg_fdiva => [:fpu_div_exp_dp, :d5stg_fdiva]
  port :d5stg_fdivd => [:fpu_div_exp_dp, :d5stg_fdivd]
  port :d5stg_fdivs => [:fpu_div_exp_dp, :d5stg_fdivs]
  port :d6stg_fdiv => [:fpu_div_exp_dp, :d6stg_fdiv]
  port :d7stg_fdiv => [:fpu_div_exp_dp, :d7stg_fdiv]
  port :div_expadd2_no_decr_inv => [:fpu_div_exp_dp, :div_expadd2_no_decr_inv]
  port :div_expadd2_cin => [:fpu_div_exp_dp, :div_expadd2_cin]
  port :div_exp_out_expadd2 => [:fpu_div_exp_dp, :div_exp_out_expadd2]
  port :div_exp_out_expadd22_inv => [:fpu_div_exp_dp, :div_exp_out_expadd22_inv]
  port :div_exp_out_of => [:fpu_div_exp_dp, :div_exp_out_of]
  port :d7stg_to_0_inv => [:fpu_div_exp_dp, :d7stg_to_0_inv]
  port :d7stg_fdivd => [:fpu_div_exp_dp, :d7stg_fdivd]
  port :div_exp_out_exp_out => [:fpu_div_exp_dp, :div_exp_out_exp_out]
  port :d7stg_rndup_inv => [:fpu_div_exp_dp, :d7stg_rndup_inv]
  port :div_frac_add_52_inv => [:fpu_div_exp_dp, :div_frac_add_52_inv]
  port :div_exp_out_load => [:fpu_div_exp_dp, :div_exp_out_load]
  port :fdiv_clken_l_div_exp_buf1 => [:fpu_div_exp_dp, :fdiv_clken_l]
  port :rclk => [:fpu_div_exp_dp, :rclk]
  port [:fpu_div_exp_dp, :div_exp1] => :fpu_div_exp_dp_div_exp1
  port [:fpu_div_exp_dp, :div_expadd2_12] => :fpu_div_exp_dp_div_expadd2_12
  port [:fpu_div_exp_dp, :div_exp_out] => :fpu_div_exp_dp_div_exp_out
  port [:fpu_div_exp_dp, :div_exp_outa] => :fpu_div_exp_dp_div_exp_outa
  port :se => [:fpu_div_exp_dp, :se]
  port :scan_out_fpu_div_ctl => [:fpu_div_exp_dp, :si]
  port [:fpu_div_exp_dp, :so] => :scan_out_fpu_div_exp_dp

  instance :fpu_div_frac_dp, FpuDivFracDp
  port :fpu_div_frac_dp_inq_in1 => [:fpu_div_frac_dp, :inq_in1]
  port :fpu_div_frac_dp_inq_in2 => [:fpu_div_frac_dp, :inq_in2]
  port :d1stg_step => [:fpu_div_frac_dp, :d1stg_step]
  port :div_norm_frac_in1_dbl_norm => [:fpu_div_frac_dp, :div_norm_frac_in1_dbl_norm]
  port :div_norm_frac_in1_dbl_dnrm => [:fpu_div_frac_dp, :div_norm_frac_in1_dbl_dnrm]
  port :div_norm_frac_in1_sng_norm => [:fpu_div_frac_dp, :div_norm_frac_in1_sng_norm]
  port :div_norm_frac_in1_sng_dnrm => [:fpu_div_frac_dp, :div_norm_frac_in1_sng_dnrm]
  port :div_norm_frac_in2_dbl_norm => [:fpu_div_frac_dp, :div_norm_frac_in2_dbl_norm]
  port :div_norm_frac_in2_dbl_dnrm => [:fpu_div_frac_dp, :div_norm_frac_in2_dbl_dnrm]
  port :div_norm_frac_in2_sng_norm => [:fpu_div_frac_dp, :div_norm_frac_in2_sng_norm]
  port :div_norm_frac_in2_sng_dnrm => [:fpu_div_frac_dp, :div_norm_frac_in2_sng_dnrm]
  port :div_norm_inf => [:fpu_div_frac_dp, :div_norm_inf]
  port :div_norm_qnan => [:fpu_div_frac_dp, :div_norm_qnan]
  port :d1stg_dblop => [:fpu_div_frac_dp, :d1stg_dblop]
  port :div_norm_zero => [:fpu_div_frac_dp, :div_norm_zero]
  port :d1stg_snan_dbl_in1 => [:fpu_div_frac_dp, :d1stg_snan_dbl_in1]
  port :d1stg_snan_sng_in1 => [:fpu_div_frac_dp, :d1stg_snan_sng_in1]
  port :d1stg_snan_dbl_in2 => [:fpu_div_frac_dp, :d1stg_snan_dbl_in2]
  port :d1stg_snan_sng_in2 => [:fpu_div_frac_dp, :d1stg_snan_sng_in2]
  port :d3stg_fdiv => [:fpu_div_frac_dp, :d3stg_fdiv]
  port :d6stg_fdiv => [:fpu_div_frac_dp, :d6stg_fdiv]
  port :d6stg_fdivd => [:fpu_div_frac_dp, :d6stg_fdivd]
  port :d6stg_fdivs => [:fpu_div_frac_dp, :d6stg_fdivs]
  port :div_frac_add_in2_load => [:fpu_div_frac_dp, :div_frac_add_in2_load]
  port :d6stg_frac_out_shl1 => [:fpu_div_frac_dp, :d6stg_frac_out_shl1]
  port :d6stg_frac_out_nosh => [:fpu_div_frac_dp, :d6stg_frac_out_nosh]
  port :d4stg_fdiv => [:fpu_div_frac_dp, :d4stg_fdiv]
  port :div_frac_add_in1_add => [:fpu_div_frac_dp, :div_frac_add_in1_add]
  port :div_frac_add_in1_load => [:fpu_div_frac_dp, :div_frac_add_in1_load]
  port :d5stg_fdivb => [:fpu_div_frac_dp, :d5stg_fdivb]
  port :div_frac_out_add_in1 => [:fpu_div_frac_dp, :div_frac_out_add_in1]
  port :div_frac_out_add => [:fpu_div_frac_dp, :div_frac_out_add]
  port :div_frac_out_shl1_dbl => [:fpu_div_frac_dp, :div_frac_out_shl1_dbl]
  port :div_frac_out_shl1_sng => [:fpu_div_frac_dp, :div_frac_out_shl1_sng]
  port :div_frac_out_of => [:fpu_div_frac_dp, :div_frac_out_of]
  port :d7stg_to_0 => [:fpu_div_frac_dp, :d7stg_to_0]
  port :div_frac_out_load => [:fpu_div_frac_dp, :div_frac_out_load]
  port :fdiv_clken_l => [:fpu_div_frac_dp, :fdiv_clken_l]
  port :rclk => [:fpu_div_frac_dp, :rclk]
  port [:fpu_div_frac_dp, :div_shl_cnt] => :fpu_div_frac_dp_div_shl_cnt
  port [:fpu_div_frac_dp, :d6stg_frac_0] => :d6stg_frac_0
  port [:fpu_div_frac_dp, :d6stg_frac_1] => :d6stg_frac_1
  port [:fpu_div_frac_dp, :d6stg_frac_2] => :d6stg_frac_2
  port [:fpu_div_frac_dp, :d6stg_frac_29] => :d6stg_frac_29
  port [:fpu_div_frac_dp, :d6stg_frac_30] => :d6stg_frac_30
  port [:fpu_div_frac_dp, :d6stg_frac_31] => :d6stg_frac_31
  port [:fpu_div_frac_dp, :div_frac_add_in1_neq_0] => :div_frac_add_in1_neq_0
  port [:fpu_div_frac_dp, :div_frac_add_52_inv] => :div_frac_add_52_inv
  port [:fpu_div_frac_dp, :div_frac_add_52_inva] => :div_frac_add_52_inva
  port [:fpu_div_frac_dp, :div_frac_out_54_53] => :fpu_div_frac_dp_div_frac_out_54_53
  port [:fpu_div_frac_dp, :div_frac_outa] => :fpu_div_frac_dp_div_frac_outa
  port :se => [:fpu_div_frac_dp, :se]
  port :scan_out_fpu_div_exp_dp => [:fpu_div_frac_dp, :si]
  port [:fpu_div_frac_dp, :so] => :so

  behavior do
    fpu_div_ctl_inq_in1_51 <= inq_in1[51]
    fpu_div_ctl_inq_in1_54 <= inq_in1[54]
    fpu_div_ctl_inq_in2_51 <= inq_in2[51]
    fpu_div_ctl_inq_in2_54 <= inq_in2[54]
    fpu_div_ctl_inq_in1_63 <= inq_in1[63]
    fpu_div_ctl_inq_in2_63 <= inq_in2[63]
    fpu_div_ctl_div_frac_out_54 <= div_frac_out[1]
    fpu_div_ctl_div_frac_out_53 <= div_frac_out[0]
    div_id_out_in <= fpu_div_ctl_div_id_out_in
    div_exc_out <= fpu_div_ctl_div_exc_out
    fpu_div_exp_dp_inq_in1 <= inq_in1[62..52]
    fpu_div_exp_dp_inq_in2 <= inq_in2[62..52]
    div_exp1 <= fpu_div_exp_dp_div_exp1
    div_expadd2 <= fpu_div_exp_dp_div_expadd2_12
    div_exp_out <= fpu_div_exp_dp_div_exp_out
    div_exp_outa <= fpu_div_exp_dp_div_exp_outa
    fpu_div_frac_dp_inq_in1 <= inq_in1[54..0]
    fpu_div_frac_dp_inq_in2 <= inq_in2[54..0]
    div_shl_cnt <= fpu_div_frac_dp_div_shl_cnt
    div_frac_out <= fpu_div_frac_dp_div_frac_out_54_53
    div_frac_outa <= fpu_div_frac_dp_div_frac_outa
  end
end

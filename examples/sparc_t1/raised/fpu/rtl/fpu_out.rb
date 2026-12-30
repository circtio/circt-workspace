# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_out.v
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

# design/sys/iop/fpu/rtl/fpu_out.v:28 (fixed configuration)
class FpuOut < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_out"
  end

  input :d8stg_fdiv_in
  input :m6stg_fmul_in
  input :a6stg_fadd_in
  input :div_id_out_in, width: 10
  input :m6stg_id_in, width: 10
  input :add_id_out_in, width: 10
  input :div_exc_out, width: 5
  input :d8stg_fdivd
  input :d8stg_fdivs
  input :div_sign_out
  input :div_exp_out, width: 11
  input :div_frac_out, width: 52
  input :mul_exc_out, width: 5
  input :m6stg_fmul_dbl_dst
  input :m6stg_fmuls
  input :mul_sign_out
  input :mul_exp_out, width: 11
  input :mul_frac_out, width: 52
  input :add_exc_out, width: 5
  input :a6stg_fcmpop
  input :add_cc_out, width: 2
  input :add_fcc_out, width: 2
  input :a6stg_dbl_dst
  input :a6stg_sng_dst
  input :a6stg_long_dst
  input :a6stg_int_dst
  input :add_sign_out
  input :add_exp_out, width: 11
  input :add_frac_out, width: 64
  input :arst_l
  input :grst_l
  input :rclk
  output :fp_cpx_req_cq, width: 8
  output :add_dest_rdy
  output :mul_dest_rdy
  output :div_dest_rdy
  output :fp_cpx_data_ca, width: 145
  input :se
  input :si
  output :so

  wire :req_thread, width: 2
  wire :dest_rdy, width: 3
  wire :scan_out_fpu_out_ctl
  wire :fpu_out_ctl_fp_cpx_req_cq, width: 8
  wire :fpu_out_ctl_req_thread, width: 2
  wire :fpu_out_ctl_dest_rdy, width: 3
  wire :fpu_out_dp_fp_cpx_data_ca, width: 145

  instance :fpu_out_ctl, FpuOutCtl
  port :d8stg_fdiv_in => [:fpu_out_ctl, :d8stg_fdiv_in]
  port :m6stg_fmul_in => [:fpu_out_ctl, :m6stg_fmul_in]
  port :a6stg_fadd_in => [:fpu_out_ctl, :a6stg_fadd_in]
  port :div_id_out_in => [:fpu_out_ctl, :div_id_out_in]
  port :m6stg_id_in => [:fpu_out_ctl, :m6stg_id_in]
  port :add_id_out_in => [:fpu_out_ctl, :add_id_out_in]
  port :arst_l => [:fpu_out_ctl, :arst_l]
  port :grst_l => [:fpu_out_ctl, :grst_l]
  port :rclk => [:fpu_out_ctl, :rclk]
  port [:fpu_out_ctl, :fp_cpx_req_cq] => :fpu_out_ctl_fp_cpx_req_cq
  port [:fpu_out_ctl, :req_thread] => :fpu_out_ctl_req_thread
  port [:fpu_out_ctl, :dest_rdy] => :fpu_out_ctl_dest_rdy
  port [:fpu_out_ctl, :add_dest_rdy] => :add_dest_rdy
  port [:fpu_out_ctl, :mul_dest_rdy] => :mul_dest_rdy
  port [:fpu_out_ctl, :div_dest_rdy] => :div_dest_rdy
  port :se => [:fpu_out_ctl, :se]
  port :si => [:fpu_out_ctl, :si]
  port [:fpu_out_ctl, :so] => :scan_out_fpu_out_ctl

  instance :fpu_out_dp, FpuOutDp
  port :dest_rdy => [:fpu_out_dp, :dest_rdy]
  port :req_thread => [:fpu_out_dp, :req_thread]
  port :div_exc_out => [:fpu_out_dp, :div_exc_out]
  port :d8stg_fdivd => [:fpu_out_dp, :d8stg_fdivd]
  port :d8stg_fdivs => [:fpu_out_dp, :d8stg_fdivs]
  port :div_sign_out => [:fpu_out_dp, :div_sign_out]
  port :div_exp_out => [:fpu_out_dp, :div_exp_out]
  port :div_frac_out => [:fpu_out_dp, :div_frac_out]
  port :mul_exc_out => [:fpu_out_dp, :mul_exc_out]
  port :m6stg_fmul_dbl_dst => [:fpu_out_dp, :m6stg_fmul_dbl_dst]
  port :m6stg_fmuls => [:fpu_out_dp, :m6stg_fmuls]
  port :mul_sign_out => [:fpu_out_dp, :mul_sign_out]
  port :mul_exp_out => [:fpu_out_dp, :mul_exp_out]
  port :mul_frac_out => [:fpu_out_dp, :mul_frac_out]
  port :add_exc_out => [:fpu_out_dp, :add_exc_out]
  port :a6stg_fcmpop => [:fpu_out_dp, :a6stg_fcmpop]
  port :add_cc_out => [:fpu_out_dp, :add_cc_out]
  port :add_fcc_out => [:fpu_out_dp, :add_fcc_out]
  port :a6stg_dbl_dst => [:fpu_out_dp, :a6stg_dbl_dst]
  port :a6stg_sng_dst => [:fpu_out_dp, :a6stg_sng_dst]
  port :a6stg_long_dst => [:fpu_out_dp, :a6stg_long_dst]
  port :a6stg_int_dst => [:fpu_out_dp, :a6stg_int_dst]
  port :add_sign_out => [:fpu_out_dp, :add_sign_out]
  port :add_exp_out => [:fpu_out_dp, :add_exp_out]
  port :add_frac_out => [:fpu_out_dp, :add_frac_out]
  port :rclk => [:fpu_out_dp, :rclk]
  port [:fpu_out_dp, :fp_cpx_data_ca] => :fpu_out_dp_fp_cpx_data_ca
  port :se => [:fpu_out_dp, :se]
  port :scan_out_fpu_out_ctl => [:fpu_out_dp, :si]
  port [:fpu_out_dp, :so] => :so

  behavior do
    fp_cpx_req_cq <= fpu_out_ctl_fp_cpx_req_cq
    req_thread <= fpu_out_ctl_req_thread
    dest_rdy <= fpu_out_ctl_dest_rdy
    fp_cpx_data_ca <= fpu_out_dp_fp_cpx_data_ca
  end
end

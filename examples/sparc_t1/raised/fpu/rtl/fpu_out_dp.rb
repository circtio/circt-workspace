# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_out_dp.v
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

# design/sys/iop/fpu/rtl/fpu_out_dp.v:28 (fixed configuration)
class FpuOutDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_out_dp"
  end

  input :dest_rdy, width: 3
  input :req_thread, width: 2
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
  input :rclk
  output :fp_cpx_data_ca, width: 145
  input :se
  input :si
  output :so

  wire :add_out, width: 64
  wire :mul_out, width: 64
  wire :div_out, width: 64
  wire :fp_cpx_data_ca_84_77_in, width: 8
  wire :fp_cpx_data_ca_76_0_in, width: 77
  wire :fp_cpx_data_ca_84_77, width: 8
  wire :fp_cpx_data_ca_76_0, width: 77
  wire :se_l
  wire :clk
  wire :ckbuf_out_dp_enb_l
  wire :i_fp_cpx_data_ca_84_77_q, width: 8
  wire :i_fp_cpx_data_ca_84_77_si, width: 8
  wire :i_fp_cpx_data_ca_76_0_q, width: 77
  wire :i_fp_cpx_data_ca_76_0_si, width: 77

  instance :ckbuf_out_dp, ClkenBuf
  port [:ckbuf_out_dp, :clk] => :clk
  port :rclk => [:ckbuf_out_dp, :rclk]
  port :ckbuf_out_dp_enb_l => [:ckbuf_out_dp, :enb_l]
  port :se_l => [:ckbuf_out_dp, :tmb_l]

  instance :i_fp_cpx_data_ca_84_77, DffS99, SIZE: 8
  port :fp_cpx_data_ca_84_77_in => [:i_fp_cpx_data_ca_84_77, :din]
  port :clk => [:i_fp_cpx_data_ca_84_77, :clk]
  port [:i_fp_cpx_data_ca_84_77, :q] => :i_fp_cpx_data_ca_84_77_q
  port :se => [:i_fp_cpx_data_ca_84_77, :se]
  port :i_fp_cpx_data_ca_84_77_si => [:i_fp_cpx_data_ca_84_77, :si]

  instance :i_fp_cpx_data_ca_76_0, DffS424, SIZE: 77
  port :fp_cpx_data_ca_76_0_in => [:i_fp_cpx_data_ca_76_0, :din]
  port :clk => [:i_fp_cpx_data_ca_76_0, :clk]
  port [:i_fp_cpx_data_ca_76_0, :q] => :i_fp_cpx_data_ca_76_0_q
  port :se => [:i_fp_cpx_data_ca_76_0, :se]
  port :i_fp_cpx_data_ca_76_0_si => [:i_fp_cpx_data_ca_76_0, :si]

  behavior do
    se_l <= (~se)
    _add_out_1 = (a6stg_sng_dst.replicate(64) & cat(add_sign_out, add_exp_out[7..0], add_frac_out[62..40], lit(0, width: 32)))
    _add_out_2 = ((a6stg_dbl_dst.replicate(64) & cat(add_sign_out, add_exp_out, add_frac_out[62..11])) | _add_out_1)
    add_out <= ((_add_out_2 | (a6stg_long_dst.replicate(64) & add_frac_out)) | (a6stg_int_dst.replicate(64) & cat(add_frac_out[63..32], lit(0, width: 32))))
    _mul_out_3 = (m6stg_fmuls.replicate(64) & cat(mul_sign_out, mul_exp_out[7..0], mul_frac_out[51..29], lit(0, width: 32)))
    mul_out <= ((m6stg_fmul_dbl_dst.replicate(64) & cat(mul_sign_out, mul_exp_out, mul_frac_out)) | _mul_out_3)
    _div_out_4 = (d8stg_fdivs.replicate(64) & cat(div_sign_out, div_exp_out[7..0], div_frac_out[51..29], lit(0, width: 32)))
    div_out <= ((d8stg_fdivd.replicate(64) & cat(div_sign_out, div_exp_out, div_frac_out)) | _div_out_4)
    fp_cpx_data_ca_84_77_in <= (reduce_or(dest_rdy).replicate(8) & cat(lit(1, width: 1), lit(8, width: 4), lit(0, width: 1), req_thread))
    _fp_cpx_data_ca_76_0_in_5 = ((dest_rdy[2].replicate(77) & cat(div_exc_out, lit(0, width: 8), div_out)) | (dest_rdy[1].replicate(77) & cat(mul_exc_out, lit(0, width: 8), mul_out)))
    _fp_cpx_data_ca_76_0_in_6 = cat(
      add_exc_out, lit(0, width: 2), a6stg_fcmpop, add_cc_out, add_fcc_out, lit(0, width: 1), add_out
    )
    fp_cpx_data_ca_76_0_in <= (_fp_cpx_data_ca_76_0_in_5 | (dest_rdy[0].replicate(77) & _fp_cpx_data_ca_76_0_in_6))
    fp_cpx_data_ca <= cat(
      fp_cpx_data_ca_84_77[7..3], lit(0, width: 3), fp_cpx_data_ca_84_77[2..0], lit(0, width: 57),
      fp_cpx_data_ca_76_0
    )
    ckbuf_out_dp_enb_l <= lit(0, width: 1)
    fp_cpx_data_ca_84_77 <= i_fp_cpx_data_ca_84_77_q
    i_fp_cpx_data_ca_84_77_si <= lit(0, width: 8)
    fp_cpx_data_ca_76_0 <= i_fp_cpx_data_ca_76_0_q
    i_fp_cpx_data_ca_76_0_si <= lit(0, width: 77)
    so <= lit(0, width: 1)
  end
end

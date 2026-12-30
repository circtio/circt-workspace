# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_mto_ctl.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_mto_ctl.v:32 (fixed configuration)
class JbiNcioMtoCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_mto_ctl"
  end

  output :ncio_csr_err_intr_to, width: 32
  input :clk
  input :rst_l
  input :csr_jbi_intr_timeout_timeval, width: 32
  input :csr_jbi_intr_timeout_rst_l
  input :mout_mondo_pop
  input :ncio_mondo_ack
  input :ncio_mondo_cpu_id, width: 5
  input :min_mondo_hdr_push
  input :io_jbi_j_ad_ff, width: 5

  wire :timeout_cnt, width: 32
  wire :next_timeout_cnt, width: 32
  wire :timeout_cnt_rst_l
  wire :timeout_wrap
  wire :int_rst_l, width: 32
  wire :int_vld, width: 32
  wire :u_mto_slice0_timeout_err
  wire :u_mto_slice0_int_rst_l
  wire :u_mto_slice0_int_vld
  wire :u_mto_slice1_timeout_err
  wire :u_mto_slice1_int_rst_l
  wire :u_mto_slice1_int_vld
  wire :u_mto_slice2_timeout_err
  wire :u_mto_slice2_int_rst_l
  wire :u_mto_slice2_int_vld
  wire :u_mto_slice3_timeout_err
  wire :u_mto_slice3_int_rst_l
  wire :u_mto_slice3_int_vld
  wire :u_mto_slice4_timeout_err
  wire :u_mto_slice4_int_rst_l
  wire :u_mto_slice4_int_vld
  wire :u_mto_slice5_timeout_err
  wire :u_mto_slice5_int_rst_l
  wire :u_mto_slice5_int_vld
  wire :u_mto_slice6_timeout_err
  wire :u_mto_slice6_int_rst_l
  wire :u_mto_slice6_int_vld
  wire :u_mto_slice7_timeout_err
  wire :u_mto_slice7_int_rst_l
  wire :u_mto_slice7_int_vld
  wire :u_mto_slice8_timeout_err
  wire :u_mto_slice8_int_rst_l
  wire :u_mto_slice8_int_vld
  wire :u_mto_slice9_timeout_err
  wire :u_mto_slice9_int_rst_l
  wire :u_mto_slice9_int_vld
  wire :u_mto_slice10_timeout_err
  wire :u_mto_slice10_int_rst_l
  wire :u_mto_slice10_int_vld
  wire :u_mto_slice11_timeout_err
  wire :u_mto_slice11_int_rst_l
  wire :u_mto_slice11_int_vld
  wire :u_mto_slice12_timeout_err
  wire :u_mto_slice12_int_rst_l
  wire :u_mto_slice12_int_vld
  wire :u_mto_slice13_timeout_err
  wire :u_mto_slice13_int_rst_l
  wire :u_mto_slice13_int_vld
  wire :u_mto_slice14_timeout_err
  wire :u_mto_slice14_int_rst_l
  wire :u_mto_slice14_int_vld
  wire :u_mto_slice15_timeout_err
  wire :u_mto_slice15_int_rst_l
  wire :u_mto_slice15_int_vld
  wire :u_mto_slice16_timeout_err
  wire :u_mto_slice16_int_rst_l
  wire :u_mto_slice16_int_vld
  wire :u_mto_slice17_timeout_err
  wire :u_mto_slice17_int_rst_l
  wire :u_mto_slice17_int_vld
  wire :u_mto_slice18_timeout_err
  wire :u_mto_slice18_int_rst_l
  wire :u_mto_slice18_int_vld
  wire :u_mto_slice19_timeout_err
  wire :u_mto_slice19_int_rst_l
  wire :u_mto_slice19_int_vld
  wire :u_mto_slice20_timeout_err
  wire :u_mto_slice20_int_rst_l
  wire :u_mto_slice20_int_vld
  wire :u_mto_slice21_timeout_err
  wire :u_mto_slice21_int_rst_l
  wire :u_mto_slice21_int_vld
  wire :u_mto_slice22_timeout_err
  wire :u_mto_slice22_int_rst_l
  wire :u_mto_slice22_int_vld
  wire :u_mto_slice23_timeout_err
  wire :u_mto_slice23_int_rst_l
  wire :u_mto_slice23_int_vld
  wire :u_mto_slice24_timeout_err
  wire :u_mto_slice24_int_rst_l
  wire :u_mto_slice24_int_vld
  wire :u_mto_slice25_timeout_err
  wire :u_mto_slice25_int_rst_l
  wire :u_mto_slice25_int_vld
  wire :u_mto_slice26_timeout_err
  wire :u_mto_slice26_int_rst_l
  wire :u_mto_slice26_int_vld
  wire :u_mto_slice27_timeout_err
  wire :u_mto_slice27_int_rst_l
  wire :u_mto_slice27_int_vld
  wire :u_mto_slice28_timeout_err
  wire :u_mto_slice28_int_rst_l
  wire :u_mto_slice28_int_vld
  wire :u_mto_slice29_timeout_err
  wire :u_mto_slice29_int_rst_l
  wire :u_mto_slice29_int_vld
  wire :u_mto_slice30_timeout_err
  wire :u_mto_slice30_int_rst_l
  wire :u_mto_slice30_int_vld
  wire :u_mto_slice31_timeout_err
  wire :u_mto_slice31_int_rst_l
  wire :u_mto_slice31_int_vld
  wire :int_vld_0_0
  wire :int_vld_1_1
  wire :int_vld_2_2
  wire :int_vld_3_3
  wire :int_vld_4_4
  wire :int_vld_5_5
  wire :int_vld_6_6
  wire :int_vld_7_7
  wire :int_vld_8_8
  wire :int_vld_9_9
  wire :int_vld_10_10
  wire :int_vld_11_11
  wire :int_vld_12_12
  wire :int_vld_13_13
  wire :int_vld_14_14
  wire :int_vld_15_15
  wire :int_vld_16_16
  wire :int_vld_17_17
  wire :int_vld_18_18
  wire :int_vld_19_19
  wire :int_vld_20_20
  wire :int_vld_21_21
  wire :int_vld_22_22
  wire :int_vld_23_23
  wire :int_vld_24_24
  wire :int_vld_25_25
  wire :int_vld_26_26
  wire :int_vld_27_27
  wire :int_vld_28_28
  wire :int_vld_29_29
  wire :int_vld_30_30
  wire :int_vld_31_31
  wire :int_rst_l_0_0
  wire :int_rst_l_1_1
  wire :int_rst_l_2_2
  wire :int_rst_l_3_3
  wire :int_rst_l_4_4
  wire :int_rst_l_5_5
  wire :int_rst_l_6_6
  wire :int_rst_l_7_7
  wire :int_rst_l_8_8
  wire :int_rst_l_9_9
  wire :int_rst_l_10_10
  wire :int_rst_l_11_11
  wire :int_rst_l_12_12
  wire :int_rst_l_13_13
  wire :int_rst_l_14_14
  wire :int_rst_l_15_15
  wire :int_rst_l_16_16
  wire :int_rst_l_17_17
  wire :int_rst_l_18_18
  wire :int_rst_l_19_19
  wire :int_rst_l_20_20
  wire :int_rst_l_21_21
  wire :int_rst_l_22_22
  wire :int_rst_l_23_23
  wire :int_rst_l_24_24
  wire :int_rst_l_25_25
  wire :int_rst_l_26_26
  wire :int_rst_l_27_27
  wire :int_rst_l_28_28
  wire :int_rst_l_29_29
  wire :int_rst_l_30_30
  wire :int_rst_l_31_31

  instance :u_dffrl_timeout_cnt, DffrlNs224, SIZE: 32
  port :next_timeout_cnt => [:u_dffrl_timeout_cnt, :din]
  port :clk => [:u_dffrl_timeout_cnt, :clk]
  port :timeout_cnt_rst_l => [:u_dffrl_timeout_cnt, :rst_l]
  port [:u_dffrl_timeout_cnt, :q] => :timeout_cnt

  instance :u_mto_slice0, JbiNcioMtoSlice
  port [:u_mto_slice0, :timeout_err] => :u_mto_slice0_timeout_err
  port :clk => [:u_mto_slice0, :clk]
  port :timeout_wrap => [:u_mto_slice0, :timeout_wrap]
  port :u_mto_slice0_int_rst_l => [:u_mto_slice0, :int_rst_l]
  port :u_mto_slice0_int_vld => [:u_mto_slice0, :int_vld]

  instance :u_mto_slice1, JbiNcioMtoSlice
  port [:u_mto_slice1, :timeout_err] => :u_mto_slice1_timeout_err
  port :clk => [:u_mto_slice1, :clk]
  port :timeout_wrap => [:u_mto_slice1, :timeout_wrap]
  port :u_mto_slice1_int_rst_l => [:u_mto_slice1, :int_rst_l]
  port :u_mto_slice1_int_vld => [:u_mto_slice1, :int_vld]

  instance :u_mto_slice2, JbiNcioMtoSlice
  port [:u_mto_slice2, :timeout_err] => :u_mto_slice2_timeout_err
  port :clk => [:u_mto_slice2, :clk]
  port :timeout_wrap => [:u_mto_slice2, :timeout_wrap]
  port :u_mto_slice2_int_rst_l => [:u_mto_slice2, :int_rst_l]
  port :u_mto_slice2_int_vld => [:u_mto_slice2, :int_vld]

  instance :u_mto_slice3, JbiNcioMtoSlice
  port [:u_mto_slice3, :timeout_err] => :u_mto_slice3_timeout_err
  port :clk => [:u_mto_slice3, :clk]
  port :timeout_wrap => [:u_mto_slice3, :timeout_wrap]
  port :u_mto_slice3_int_rst_l => [:u_mto_slice3, :int_rst_l]
  port :u_mto_slice3_int_vld => [:u_mto_slice3, :int_vld]

  instance :u_mto_slice4, JbiNcioMtoSlice
  port [:u_mto_slice4, :timeout_err] => :u_mto_slice4_timeout_err
  port :clk => [:u_mto_slice4, :clk]
  port :timeout_wrap => [:u_mto_slice4, :timeout_wrap]
  port :u_mto_slice4_int_rst_l => [:u_mto_slice4, :int_rst_l]
  port :u_mto_slice4_int_vld => [:u_mto_slice4, :int_vld]

  instance :u_mto_slice5, JbiNcioMtoSlice
  port [:u_mto_slice5, :timeout_err] => :u_mto_slice5_timeout_err
  port :clk => [:u_mto_slice5, :clk]
  port :timeout_wrap => [:u_mto_slice5, :timeout_wrap]
  port :u_mto_slice5_int_rst_l => [:u_mto_slice5, :int_rst_l]
  port :u_mto_slice5_int_vld => [:u_mto_slice5, :int_vld]

  instance :u_mto_slice6, JbiNcioMtoSlice
  port [:u_mto_slice6, :timeout_err] => :u_mto_slice6_timeout_err
  port :clk => [:u_mto_slice6, :clk]
  port :timeout_wrap => [:u_mto_slice6, :timeout_wrap]
  port :u_mto_slice6_int_rst_l => [:u_mto_slice6, :int_rst_l]
  port :u_mto_slice6_int_vld => [:u_mto_slice6, :int_vld]

  instance :u_mto_slice7, JbiNcioMtoSlice
  port [:u_mto_slice7, :timeout_err] => :u_mto_slice7_timeout_err
  port :clk => [:u_mto_slice7, :clk]
  port :timeout_wrap => [:u_mto_slice7, :timeout_wrap]
  port :u_mto_slice7_int_rst_l => [:u_mto_slice7, :int_rst_l]
  port :u_mto_slice7_int_vld => [:u_mto_slice7, :int_vld]

  instance :u_mto_slice8, JbiNcioMtoSlice
  port [:u_mto_slice8, :timeout_err] => :u_mto_slice8_timeout_err
  port :clk => [:u_mto_slice8, :clk]
  port :timeout_wrap => [:u_mto_slice8, :timeout_wrap]
  port :u_mto_slice8_int_rst_l => [:u_mto_slice8, :int_rst_l]
  port :u_mto_slice8_int_vld => [:u_mto_slice8, :int_vld]

  instance :u_mto_slice9, JbiNcioMtoSlice
  port [:u_mto_slice9, :timeout_err] => :u_mto_slice9_timeout_err
  port :clk => [:u_mto_slice9, :clk]
  port :timeout_wrap => [:u_mto_slice9, :timeout_wrap]
  port :u_mto_slice9_int_rst_l => [:u_mto_slice9, :int_rst_l]
  port :u_mto_slice9_int_vld => [:u_mto_slice9, :int_vld]

  instance :u_mto_slice10, JbiNcioMtoSlice
  port [:u_mto_slice10, :timeout_err] => :u_mto_slice10_timeout_err
  port :clk => [:u_mto_slice10, :clk]
  port :timeout_wrap => [:u_mto_slice10, :timeout_wrap]
  port :u_mto_slice10_int_rst_l => [:u_mto_slice10, :int_rst_l]
  port :u_mto_slice10_int_vld => [:u_mto_slice10, :int_vld]

  instance :u_mto_slice11, JbiNcioMtoSlice
  port [:u_mto_slice11, :timeout_err] => :u_mto_slice11_timeout_err
  port :clk => [:u_mto_slice11, :clk]
  port :timeout_wrap => [:u_mto_slice11, :timeout_wrap]
  port :u_mto_slice11_int_rst_l => [:u_mto_slice11, :int_rst_l]
  port :u_mto_slice11_int_vld => [:u_mto_slice11, :int_vld]

  instance :u_mto_slice12, JbiNcioMtoSlice
  port [:u_mto_slice12, :timeout_err] => :u_mto_slice12_timeout_err
  port :clk => [:u_mto_slice12, :clk]
  port :timeout_wrap => [:u_mto_slice12, :timeout_wrap]
  port :u_mto_slice12_int_rst_l => [:u_mto_slice12, :int_rst_l]
  port :u_mto_slice12_int_vld => [:u_mto_slice12, :int_vld]

  instance :u_mto_slice13, JbiNcioMtoSlice
  port [:u_mto_slice13, :timeout_err] => :u_mto_slice13_timeout_err
  port :clk => [:u_mto_slice13, :clk]
  port :timeout_wrap => [:u_mto_slice13, :timeout_wrap]
  port :u_mto_slice13_int_rst_l => [:u_mto_slice13, :int_rst_l]
  port :u_mto_slice13_int_vld => [:u_mto_slice13, :int_vld]

  instance :u_mto_slice14, JbiNcioMtoSlice
  port [:u_mto_slice14, :timeout_err] => :u_mto_slice14_timeout_err
  port :clk => [:u_mto_slice14, :clk]
  port :timeout_wrap => [:u_mto_slice14, :timeout_wrap]
  port :u_mto_slice14_int_rst_l => [:u_mto_slice14, :int_rst_l]
  port :u_mto_slice14_int_vld => [:u_mto_slice14, :int_vld]

  instance :u_mto_slice15, JbiNcioMtoSlice
  port [:u_mto_slice15, :timeout_err] => :u_mto_slice15_timeout_err
  port :clk => [:u_mto_slice15, :clk]
  port :timeout_wrap => [:u_mto_slice15, :timeout_wrap]
  port :u_mto_slice15_int_rst_l => [:u_mto_slice15, :int_rst_l]
  port :u_mto_slice15_int_vld => [:u_mto_slice15, :int_vld]

  instance :u_mto_slice16, JbiNcioMtoSlice
  port [:u_mto_slice16, :timeout_err] => :u_mto_slice16_timeout_err
  port :clk => [:u_mto_slice16, :clk]
  port :timeout_wrap => [:u_mto_slice16, :timeout_wrap]
  port :u_mto_slice16_int_rst_l => [:u_mto_slice16, :int_rst_l]
  port :u_mto_slice16_int_vld => [:u_mto_slice16, :int_vld]

  instance :u_mto_slice17, JbiNcioMtoSlice
  port [:u_mto_slice17, :timeout_err] => :u_mto_slice17_timeout_err
  port :clk => [:u_mto_slice17, :clk]
  port :timeout_wrap => [:u_mto_slice17, :timeout_wrap]
  port :u_mto_slice17_int_rst_l => [:u_mto_slice17, :int_rst_l]
  port :u_mto_slice17_int_vld => [:u_mto_slice17, :int_vld]

  instance :u_mto_slice18, JbiNcioMtoSlice
  port [:u_mto_slice18, :timeout_err] => :u_mto_slice18_timeout_err
  port :clk => [:u_mto_slice18, :clk]
  port :timeout_wrap => [:u_mto_slice18, :timeout_wrap]
  port :u_mto_slice18_int_rst_l => [:u_mto_slice18, :int_rst_l]
  port :u_mto_slice18_int_vld => [:u_mto_slice18, :int_vld]

  instance :u_mto_slice19, JbiNcioMtoSlice
  port [:u_mto_slice19, :timeout_err] => :u_mto_slice19_timeout_err
  port :clk => [:u_mto_slice19, :clk]
  port :timeout_wrap => [:u_mto_slice19, :timeout_wrap]
  port :u_mto_slice19_int_rst_l => [:u_mto_slice19, :int_rst_l]
  port :u_mto_slice19_int_vld => [:u_mto_slice19, :int_vld]

  instance :u_mto_slice20, JbiNcioMtoSlice
  port [:u_mto_slice20, :timeout_err] => :u_mto_slice20_timeout_err
  port :clk => [:u_mto_slice20, :clk]
  port :timeout_wrap => [:u_mto_slice20, :timeout_wrap]
  port :u_mto_slice20_int_rst_l => [:u_mto_slice20, :int_rst_l]
  port :u_mto_slice20_int_vld => [:u_mto_slice20, :int_vld]

  instance :u_mto_slice21, JbiNcioMtoSlice
  port [:u_mto_slice21, :timeout_err] => :u_mto_slice21_timeout_err
  port :clk => [:u_mto_slice21, :clk]
  port :timeout_wrap => [:u_mto_slice21, :timeout_wrap]
  port :u_mto_slice21_int_rst_l => [:u_mto_slice21, :int_rst_l]
  port :u_mto_slice21_int_vld => [:u_mto_slice21, :int_vld]

  instance :u_mto_slice22, JbiNcioMtoSlice
  port [:u_mto_slice22, :timeout_err] => :u_mto_slice22_timeout_err
  port :clk => [:u_mto_slice22, :clk]
  port :timeout_wrap => [:u_mto_slice22, :timeout_wrap]
  port :u_mto_slice22_int_rst_l => [:u_mto_slice22, :int_rst_l]
  port :u_mto_slice22_int_vld => [:u_mto_slice22, :int_vld]

  instance :u_mto_slice23, JbiNcioMtoSlice
  port [:u_mto_slice23, :timeout_err] => :u_mto_slice23_timeout_err
  port :clk => [:u_mto_slice23, :clk]
  port :timeout_wrap => [:u_mto_slice23, :timeout_wrap]
  port :u_mto_slice23_int_rst_l => [:u_mto_slice23, :int_rst_l]
  port :u_mto_slice23_int_vld => [:u_mto_slice23, :int_vld]

  instance :u_mto_slice24, JbiNcioMtoSlice
  port [:u_mto_slice24, :timeout_err] => :u_mto_slice24_timeout_err
  port :clk => [:u_mto_slice24, :clk]
  port :timeout_wrap => [:u_mto_slice24, :timeout_wrap]
  port :u_mto_slice24_int_rst_l => [:u_mto_slice24, :int_rst_l]
  port :u_mto_slice24_int_vld => [:u_mto_slice24, :int_vld]

  instance :u_mto_slice25, JbiNcioMtoSlice
  port [:u_mto_slice25, :timeout_err] => :u_mto_slice25_timeout_err
  port :clk => [:u_mto_slice25, :clk]
  port :timeout_wrap => [:u_mto_slice25, :timeout_wrap]
  port :u_mto_slice25_int_rst_l => [:u_mto_slice25, :int_rst_l]
  port :u_mto_slice25_int_vld => [:u_mto_slice25, :int_vld]

  instance :u_mto_slice26, JbiNcioMtoSlice
  port [:u_mto_slice26, :timeout_err] => :u_mto_slice26_timeout_err
  port :clk => [:u_mto_slice26, :clk]
  port :timeout_wrap => [:u_mto_slice26, :timeout_wrap]
  port :u_mto_slice26_int_rst_l => [:u_mto_slice26, :int_rst_l]
  port :u_mto_slice26_int_vld => [:u_mto_slice26, :int_vld]

  instance :u_mto_slice27, JbiNcioMtoSlice
  port [:u_mto_slice27, :timeout_err] => :u_mto_slice27_timeout_err
  port :clk => [:u_mto_slice27, :clk]
  port :timeout_wrap => [:u_mto_slice27, :timeout_wrap]
  port :u_mto_slice27_int_rst_l => [:u_mto_slice27, :int_rst_l]
  port :u_mto_slice27_int_vld => [:u_mto_slice27, :int_vld]

  instance :u_mto_slice28, JbiNcioMtoSlice
  port [:u_mto_slice28, :timeout_err] => :u_mto_slice28_timeout_err
  port :clk => [:u_mto_slice28, :clk]
  port :timeout_wrap => [:u_mto_slice28, :timeout_wrap]
  port :u_mto_slice28_int_rst_l => [:u_mto_slice28, :int_rst_l]
  port :u_mto_slice28_int_vld => [:u_mto_slice28, :int_vld]

  instance :u_mto_slice29, JbiNcioMtoSlice
  port [:u_mto_slice29, :timeout_err] => :u_mto_slice29_timeout_err
  port :clk => [:u_mto_slice29, :clk]
  port :timeout_wrap => [:u_mto_slice29, :timeout_wrap]
  port :u_mto_slice29_int_rst_l => [:u_mto_slice29, :int_rst_l]
  port :u_mto_slice29_int_vld => [:u_mto_slice29, :int_vld]

  instance :u_mto_slice30, JbiNcioMtoSlice
  port [:u_mto_slice30, :timeout_err] => :u_mto_slice30_timeout_err
  port :clk => [:u_mto_slice30, :clk]
  port :timeout_wrap => [:u_mto_slice30, :timeout_wrap]
  port :u_mto_slice30_int_rst_l => [:u_mto_slice30, :int_rst_l]
  port :u_mto_slice30_int_vld => [:u_mto_slice30, :int_vld]

  instance :u_mto_slice31, JbiNcioMtoSlice
  port [:u_mto_slice31, :timeout_err] => :u_mto_slice31_timeout_err
  port :clk => [:u_mto_slice31, :clk]
  port :timeout_wrap => [:u_mto_slice31, :timeout_wrap]
  port :u_mto_slice31_int_rst_l => [:u_mto_slice31, :int_rst_l]
  port :u_mto_slice31_int_vld => [:u_mto_slice31, :int_vld]

  behavior do
    next_timeout_cnt <= (timeout_cnt + lit(1, width: 32)).resize(32)
    timeout_cnt_rst_l <= ((rst_l & csr_jbi_intr_timeout_rst_l) & (~timeout_wrap))
    timeout_wrap <= (timeout_cnt == csr_jbi_intr_timeout_timeval)
    u_mto_slice0_int_rst_l <= int_rst_l_0_0
    u_mto_slice0_int_vld <= int_vld_0_0
    u_mto_slice1_int_rst_l <= int_rst_l_1_1
    u_mto_slice1_int_vld <= int_vld_1_1
    u_mto_slice2_int_rst_l <= int_rst_l_2_2
    u_mto_slice2_int_vld <= int_vld_2_2
    u_mto_slice3_int_rst_l <= int_rst_l_3_3
    u_mto_slice3_int_vld <= int_vld_3_3
    u_mto_slice4_int_rst_l <= int_rst_l_4_4
    u_mto_slice4_int_vld <= int_vld_4_4
    u_mto_slice5_int_rst_l <= int_rst_l_5_5
    u_mto_slice5_int_vld <= int_vld_5_5
    u_mto_slice6_int_rst_l <= int_rst_l_6_6
    u_mto_slice6_int_vld <= int_vld_6_6
    u_mto_slice7_int_rst_l <= int_rst_l_7_7
    u_mto_slice7_int_vld <= int_vld_7_7
    u_mto_slice8_int_rst_l <= int_rst_l_8_8
    u_mto_slice8_int_vld <= int_vld_8_8
    u_mto_slice9_int_rst_l <= int_rst_l_9_9
    u_mto_slice9_int_vld <= int_vld_9_9
    u_mto_slice10_int_rst_l <= int_rst_l_10_10
    u_mto_slice10_int_vld <= int_vld_10_10
    u_mto_slice11_int_rst_l <= int_rst_l_11_11
    u_mto_slice11_int_vld <= int_vld_11_11
    u_mto_slice12_int_rst_l <= int_rst_l_12_12
    u_mto_slice12_int_vld <= int_vld_12_12
    u_mto_slice13_int_rst_l <= int_rst_l_13_13
    u_mto_slice13_int_vld <= int_vld_13_13
    u_mto_slice14_int_rst_l <= int_rst_l_14_14
    u_mto_slice14_int_vld <= int_vld_14_14
    u_mto_slice15_int_rst_l <= int_rst_l_15_15
    u_mto_slice15_int_vld <= int_vld_15_15
    u_mto_slice16_int_rst_l <= int_rst_l_16_16
    u_mto_slice16_int_vld <= int_vld_16_16
    u_mto_slice17_int_rst_l <= int_rst_l_17_17
    u_mto_slice17_int_vld <= int_vld_17_17
    u_mto_slice18_int_rst_l <= int_rst_l_18_18
    u_mto_slice18_int_vld <= int_vld_18_18
    u_mto_slice19_int_rst_l <= int_rst_l_19_19
    u_mto_slice19_int_vld <= int_vld_19_19
    u_mto_slice20_int_rst_l <= int_rst_l_20_20
    u_mto_slice20_int_vld <= int_vld_20_20
    u_mto_slice21_int_rst_l <= int_rst_l_21_21
    u_mto_slice21_int_vld <= int_vld_21_21
    u_mto_slice22_int_rst_l <= int_rst_l_22_22
    u_mto_slice22_int_vld <= int_vld_22_22
    u_mto_slice23_int_rst_l <= int_rst_l_23_23
    u_mto_slice23_int_vld <= int_vld_23_23
    u_mto_slice24_int_rst_l <= int_rst_l_24_24
    u_mto_slice24_int_vld <= int_vld_24_24
    u_mto_slice25_int_rst_l <= int_rst_l_25_25
    u_mto_slice25_int_vld <= int_vld_25_25
    u_mto_slice26_int_rst_l <= int_rst_l_26_26
    u_mto_slice26_int_vld <= int_vld_26_26
    u_mto_slice27_int_rst_l <= int_rst_l_27_27
    u_mto_slice27_int_vld <= int_vld_27_27
    u_mto_slice28_int_rst_l <= int_rst_l_28_28
    u_mto_slice28_int_vld <= int_vld_28_28
    u_mto_slice29_int_rst_l <= int_rst_l_29_29
    u_mto_slice29_int_vld <= int_vld_29_29
    u_mto_slice30_int_rst_l <= int_rst_l_30_30
    u_mto_slice30_int_vld <= int_vld_30_30
    u_mto_slice31_int_rst_l <= int_rst_l_31_31
    u_mto_slice31_int_vld <= int_vld_31_31
    int_vld_0_0 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(0, width: 5)))
    int_vld_1_1 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(1, width: 5)))
    int_vld_2_2 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(2, width: 5)))
    int_vld_3_3 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(3, width: 5)))
    int_vld_4_4 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(4, width: 5)))
    int_vld_5_5 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(5, width: 5)))
    int_vld_6_6 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(6, width: 5)))
    int_vld_7_7 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(7, width: 5)))
    int_vld_8_8 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(8, width: 5)))
    int_vld_9_9 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(9, width: 5)))
    int_vld_10_10 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(10, width: 5)))
    int_vld_11_11 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(11, width: 5)))
    int_vld_12_12 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(12, width: 5)))
    int_vld_13_13 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(13, width: 5)))
    int_vld_14_14 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(14, width: 5)))
    int_vld_15_15 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(15, width: 5)))
    int_vld_16_16 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(16, width: 5)))
    int_vld_17_17 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(17, width: 5)))
    int_vld_18_18 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(18, width: 5)))
    int_vld_19_19 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(19, width: 5)))
    int_vld_20_20 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(20, width: 5)))
    int_vld_21_21 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(21, width: 5)))
    int_vld_22_22 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(22, width: 5)))
    int_vld_23_23 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(23, width: 5)))
    int_vld_24_24 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(24, width: 5)))
    int_vld_25_25 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(25, width: 5)))
    int_vld_26_26 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(26, width: 5)))
    int_vld_27_27 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(27, width: 5)))
    int_vld_28_28 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(28, width: 5)))
    int_vld_29_29 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(29, width: 5)))
    int_vld_30_30 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(30, width: 5)))
    int_vld_31_31 <= (min_mondo_hdr_push & (io_jbi_j_ad_ff == lit(31, width: 5)))
    int_vld <= cat(
      int_vld_31_31, int_vld_30_30, int_vld_29_29, int_vld_28_28, int_vld_27_27, int_vld_26_26,
      int_vld_25_25, int_vld_24_24, int_vld_23_23, int_vld_22_22, int_vld_21_21, int_vld_20_20,
      int_vld_19_19, int_vld_18_18, int_vld_17_17, int_vld_16_16, int_vld_15_15, int_vld_14_14,
      int_vld_13_13, int_vld_12_12, int_vld_11_11, int_vld_10_10, int_vld_9_9, int_vld_8_8,
      int_vld_7_7, int_vld_6_6, int_vld_5_5, int_vld_4_4, int_vld_3_3, int_vld_2_2, int_vld_1_1,
      int_vld_0_0
    )
    int_rst_l_0_0 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(0, width: 5)))))
    int_rst_l_1_1 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(1, width: 5)))))
    int_rst_l_2_2 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(2, width: 5)))))
    int_rst_l_3_3 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(3, width: 5)))))
    int_rst_l_4_4 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(4, width: 5)))))
    int_rst_l_5_5 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(5, width: 5)))))
    int_rst_l_6_6 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(6, width: 5)))))
    int_rst_l_7_7 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(7, width: 5)))))
    int_rst_l_8_8 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(8, width: 5)))))
    int_rst_l_9_9 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(9, width: 5)))))
    int_rst_l_10_10 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(10, width: 5)))))
    int_rst_l_11_11 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(11, width: 5)))))
    int_rst_l_12_12 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(12, width: 5)))))
    int_rst_l_13_13 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(13, width: 5)))))
    int_rst_l_14_14 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(14, width: 5)))))
    int_rst_l_15_15 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(15, width: 5)))))
    int_rst_l_16_16 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(16, width: 5)))))
    int_rst_l_17_17 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(17, width: 5)))))
    int_rst_l_18_18 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(18, width: 5)))))
    int_rst_l_19_19 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(19, width: 5)))))
    int_rst_l_20_20 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(20, width: 5)))))
    int_rst_l_21_21 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(21, width: 5)))))
    int_rst_l_22_22 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(22, width: 5)))))
    int_rst_l_23_23 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(23, width: 5)))))
    int_rst_l_24_24 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(24, width: 5)))))
    int_rst_l_25_25 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(25, width: 5)))))
    int_rst_l_26_26 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(26, width: 5)))))
    int_rst_l_27_27 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(27, width: 5)))))
    int_rst_l_28_28 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(28, width: 5)))))
    int_rst_l_29_29 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(29, width: 5)))))
    int_rst_l_30_30 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(30, width: 5)))))
    int_rst_l_31_31 <= (rst_l & (~((mout_mondo_pop & ncio_mondo_ack) & (ncio_mondo_cpu_id == lit(31, width: 5)))))
    int_rst_l <= cat(
      int_rst_l_31_31, int_rst_l_30_30, int_rst_l_29_29, int_rst_l_28_28, int_rst_l_27_27,
      int_rst_l_26_26, int_rst_l_25_25, int_rst_l_24_24, int_rst_l_23_23, int_rst_l_22_22,
      int_rst_l_21_21, int_rst_l_20_20, int_rst_l_19_19, int_rst_l_18_18, int_rst_l_17_17,
      int_rst_l_16_16, int_rst_l_15_15, int_rst_l_14_14, int_rst_l_13_13, int_rst_l_12_12,
      int_rst_l_11_11, int_rst_l_10_10, int_rst_l_9_9, int_rst_l_8_8, int_rst_l_7_7, int_rst_l_6_6,
      int_rst_l_5_5, int_rst_l_4_4, int_rst_l_3_3, int_rst_l_2_2, int_rst_l_1_1, int_rst_l_0_0
    )
    ncio_csr_err_intr_to <= cat(
      u_mto_slice31_timeout_err, u_mto_slice30_timeout_err, u_mto_slice29_timeout_err,
      u_mto_slice28_timeout_err, u_mto_slice27_timeout_err, u_mto_slice26_timeout_err,
      u_mto_slice25_timeout_err, u_mto_slice24_timeout_err, u_mto_slice23_timeout_err,
      u_mto_slice22_timeout_err, u_mto_slice21_timeout_err, u_mto_slice20_timeout_err,
      u_mto_slice19_timeout_err, u_mto_slice18_timeout_err, u_mto_slice17_timeout_err,
      u_mto_slice16_timeout_err, u_mto_slice15_timeout_err, u_mto_slice14_timeout_err,
      u_mto_slice13_timeout_err, u_mto_slice12_timeout_err, u_mto_slice11_timeout_err,
      u_mto_slice10_timeout_err, u_mto_slice9_timeout_err, u_mto_slice8_timeout_err,
      u_mto_slice7_timeout_err, u_mto_slice6_timeout_err, u_mto_slice5_timeout_err,
      u_mto_slice4_timeout_err, u_mto_slice3_timeout_err, u_mto_slice2_timeout_err,
      u_mto_slice1_timeout_err, u_mto_slice0_timeout_err
    )
  end
end

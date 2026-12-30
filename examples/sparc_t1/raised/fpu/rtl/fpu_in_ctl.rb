# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in_ctl.v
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

# design/sys/iop/fpu/rtl/fpu_in_ctl.v:28 (fixed configuration)
class FpuInCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in_ctl"
  end

  input :pcx_fpio_data_rdy_px2
  input :pcx_fpio_data_px2, width: 6
  input :fp_op_in, width: 2
  input :fp_op_in_7in
  input :a1stg_step
  input :m1stg_step
  input :d1stg_step
  input :add_pipe_active
  input :mul_pipe_active
  input :div_pipe_active
  input :sehold
  input :arst_l
  input :grst_l
  input :rclk
  output :fp_data_rdy
  output :fadd_clken_l
  output :fmul_clken_l
  output :fdiv_clken_l
  output :inq_we
  output :inq_wraddr, width: 4
  output :inq_read_en
  output :inq_rdaddr, width: 4
  output :inq_bp
  output :inq_bp_inv
  output :inq_fwrd
  output :inq_fwrd_inv
  output :inq_add
  output :inq_mul
  output :inq_div
  input :se
  input :si
  output :so

  wire :reset
  wire :fp_vld_in
  wire :fp_type_in, width: 5
  wire :fp_op_in_7
  wire :fp_op_in_7_inv
  wire :inq_wrptr_plus1, width: 4
  wire :inq_wrptr_step
  wire :inq_wrptr, width: 4
  wire :inq_div_wrptr_plus1, width: 4
  wire :inq_div_wrptr_step
  wire :inq_div_wrptr, width: 4
  wire :inq_wraddr_del, width: 4
  wire :inq_re
  wire :inq_rdptr_plus1, width: 4
  wire :inq_rdptr_in, width: 4
  wire :inq_rdptr, width: 4
  wire :inq_div_re
  wire :inq_div_rdptr_plus1, width: 4
  wire :inq_div_rdptr_in, width: 4
  wire :inq_div_rdptr, width: 4
  wire :inq_div_rd_in
  wire :inq_div_rd
  wire :inq_rdaddr_del, width: 4
  wire :inq_empty
  wire :inq_div_empty
  wire :fp_add_in
  wire :fp_mul_in
  wire :fp_div_in
  wire :inq_rdptr_dec_in, width: 8
  wire :inq_rdptr_dec, width: 8
  wire :inq_div_rdptr_dec_in, width: 8
  wire :inq_div_rdptr_dec, width: 8
  wire :inq_rdaddr_del_dec_in, width: 16
  wire :inq_rdaddr_del_dec, width: 16
  wire :inq_pipe0_we
  wire :inq_pipe1_we
  wire :inq_pipe2_we
  wire :inq_pipe3_we
  wire :inq_pipe4_we
  wire :inq_pipe5_we
  wire :inq_pipe6_we
  wire :inq_pipe7_we
  wire :inq_pipe8_we
  wire :inq_pipe9_we
  wire :inq_pipe10_we
  wire :inq_pipe11_we
  wire :inq_pipe12_we
  wire :inq_pipe13_we
  wire :inq_pipe14_we
  wire :inq_pipe15_we
  wire :inq_pipe0, width: 3
  wire :inq_pipe1, width: 3
  wire :inq_pipe2, width: 3
  wire :inq_pipe3, width: 3
  wire :inq_pipe4, width: 3
  wire :inq_pipe5, width: 3
  wire :inq_pipe6, width: 3
  wire :inq_pipe7, width: 3
  wire :inq_pipe8, width: 3
  wire :inq_pipe9, width: 3
  wire :inq_pipe10, width: 3
  wire :inq_pipe11, width: 3
  wire :inq_pipe12, width: 3
  wire :inq_pipe13, width: 3
  wire :inq_pipe14, width: 3
  wire :inq_pipe15, width: 3
  wire :inq_pipe, width: 3
  wire :inq_diva
  wire :inq_diva_dly
  wire :d1stg_step_dly
  wire :inq_mula
  wire :inq_adda
  wire :valid_packet
  wire :valid_packet_dly
  wire :tag_sel
  wire :sehold_inv
  wire :in_ctl_rst_l
  wire :inq_adda_dly
  wire :inq_mula_dly
  wire :dffrl_in_ctl_si
  wire :i_fp_data_rdy_si
  wire :i_fp_vld_in_din
  wire :i_fp_vld_in_si
  wire :i_fp_type_in_din, width: 5
  wire :i_fp_type_in_q, width: 5
  wire :i_fp_type_in_si, width: 5
  wire :i_inq_wrptr_q, width: 4
  wire :i_inq_wrptr_si, width: 4
  wire :i_inq_div_wrptr_q, width: 4
  wire :i_inq_div_wrptr_si, width: 4
  wire :i_inq_wraddr_del_q, width: 4
  wire :i_inq_wraddr_del_si, width: 4
  wire :i_inq_rdptr_q, width: 4
  wire :i_inq_rdptr_si, width: 4
  wire :i_inq_div_rdptr_q, width: 4
  wire :i_inq_div_rdptr_si, width: 4
  wire :i_inq_div_rd_si
  wire :i_inq_rdaddr_del_q, width: 4
  wire :i_inq_rdaddr_del_si, width: 4
  wire :i_valid_packet_dly_en
  wire :i_valid_packet_dly_si
  wire :i_inq_rdptr_dec_q, width: 8
  wire :i_inq_rdptr_dec_si, width: 8
  wire :i_inq_div_rdptr_dec_q, width: 8
  wire :i_inq_div_rdptr_dec_si, width: 8
  wire :i_inq_rdaddr_del_dec_q, width: 16
  wire :i_inq_rdaddr_del_dec_si, width: 16
  wire :i_inq_pipe0_din, width: 3
  wire :i_inq_pipe0_q, width: 3
  wire :i_inq_pipe0_si, width: 3
  wire :i_inq_pipe1_din, width: 3
  wire :i_inq_pipe1_q, width: 3
  wire :i_inq_pipe1_si, width: 3
  wire :i_inq_pipe2_din, width: 3
  wire :i_inq_pipe2_q, width: 3
  wire :i_inq_pipe2_si, width: 3
  wire :i_inq_pipe3_din, width: 3
  wire :i_inq_pipe3_q, width: 3
  wire :i_inq_pipe3_si, width: 3
  wire :i_inq_pipe4_din, width: 3
  wire :i_inq_pipe4_q, width: 3
  wire :i_inq_pipe4_si, width: 3
  wire :i_inq_pipe5_din, width: 3
  wire :i_inq_pipe5_q, width: 3
  wire :i_inq_pipe5_si, width: 3
  wire :i_inq_pipe6_din, width: 3
  wire :i_inq_pipe6_q, width: 3
  wire :i_inq_pipe6_si, width: 3
  wire :i_inq_pipe7_din, width: 3
  wire :i_inq_pipe7_q, width: 3
  wire :i_inq_pipe7_si, width: 3
  wire :i_inq_pipe8_din, width: 3
  wire :i_inq_pipe8_q, width: 3
  wire :i_inq_pipe8_si, width: 3
  wire :i_inq_pipe9_din, width: 3
  wire :i_inq_pipe9_q, width: 3
  wire :i_inq_pipe9_si, width: 3
  wire :i_inq_pipe10_din, width: 3
  wire :i_inq_pipe10_q, width: 3
  wire :i_inq_pipe10_si, width: 3
  wire :i_inq_pipe11_din, width: 3
  wire :i_inq_pipe11_q, width: 3
  wire :i_inq_pipe11_si, width: 3
  wire :i_inq_pipe12_din, width: 3
  wire :i_inq_pipe12_q, width: 3
  wire :i_inq_pipe12_si, width: 3
  wire :i_inq_pipe13_din, width: 3
  wire :i_inq_pipe13_q, width: 3
  wire :i_inq_pipe13_si, width: 3
  wire :i_inq_pipe14_din, width: 3
  wire :i_inq_pipe14_q, width: 3
  wire :i_inq_pipe14_si, width: 3
  wire :i_inq_pipe15_din, width: 3
  wire :i_inq_pipe15_q, width: 3
  wire :i_inq_pipe15_si, width: 3
  wire :i_inq_adda_dly_en
  wire :i_inq_adda_dly_si
  wire :i_inq_mula_dly_en
  wire :i_inq_mula_dly_si
  wire :i_inq_diva_dly_en
  wire :i_inq_diva_dly_si
  wire :i_d1stg_step_dly_en
  wire :i_d1stg_step_dly_si

  instance :dffrl_in_ctl, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_in_ctl, :din]
  port :rclk => [:dffrl_in_ctl, :clk]
  port :arst_l => [:dffrl_in_ctl, :rst_l]
  port [:dffrl_in_ctl, :q] => :in_ctl_rst_l
  port :se => [:dffrl_in_ctl, :se]
  port :dffrl_in_ctl_si => [:dffrl_in_ctl, :si]

  instance :i_fp_data_rdy, DffrS246, SIZE: 1
  port :pcx_fpio_data_rdy_px2 => [:i_fp_data_rdy, :din]
  port :rclk => [:i_fp_data_rdy, :clk]
  port :reset => [:i_fp_data_rdy, :rst]
  port [:i_fp_data_rdy, :q] => :fp_data_rdy
  port :se => [:i_fp_data_rdy, :se]
  port :i_fp_data_rdy_si => [:i_fp_data_rdy, :si]

  instance :i_fp_vld_in, DffS0, SIZE: 1
  port :i_fp_vld_in_din => [:i_fp_vld_in, :din]
  port :rclk => [:i_fp_vld_in, :clk]
  port [:i_fp_vld_in, :q] => :fp_vld_in
  port :se => [:i_fp_vld_in, :se]
  port :i_fp_vld_in_si => [:i_fp_vld_in, :si]

  instance :i_fp_type_in, DffS101, SIZE: 5
  port :i_fp_type_in_din => [:i_fp_type_in, :din]
  port :rclk => [:i_fp_type_in, :clk]
  port [:i_fp_type_in, :q] => :i_fp_type_in_q
  port :se => [:i_fp_type_in, :se]
  port :i_fp_type_in_si => [:i_fp_type_in, :si]

  instance :i_inq_wrptr, DffreS, SIZE: 4
  port :inq_wrptr_plus1 => [:i_inq_wrptr, :din]
  port :reset => [:i_inq_wrptr, :rst]
  port :inq_wrptr_step => [:i_inq_wrptr, :en]
  port :rclk => [:i_inq_wrptr, :clk]
  port [:i_inq_wrptr, :q] => :i_inq_wrptr_q
  port :se => [:i_inq_wrptr, :se]
  port :i_inq_wrptr_si => [:i_inq_wrptr, :si]

  instance :i_inq_div_wrptr, DffreS, SIZE: 4
  port :inq_div_wrptr_plus1 => [:i_inq_div_wrptr, :din]
  port :reset => [:i_inq_div_wrptr, :rst]
  port :inq_div_wrptr_step => [:i_inq_div_wrptr, :en]
  port :rclk => [:i_inq_div_wrptr, :clk]
  port [:i_inq_div_wrptr, :q] => :i_inq_div_wrptr_q
  port :se => [:i_inq_div_wrptr, :se]
  port :i_inq_div_wrptr_si => [:i_inq_div_wrptr, :si]

  instance :i_inq_wraddr_del, DffS73, SIZE: 4
  port :inq_wraddr => [:i_inq_wraddr_del, :din]
  port :rclk => [:i_inq_wraddr_del, :clk]
  port [:i_inq_wraddr_del, :q] => :i_inq_wraddr_del_q
  port :se => [:i_inq_wraddr_del, :se]
  port :i_inq_wraddr_del_si => [:i_inq_wraddr_del, :si]

  instance :i_inq_rdptr, DffS73, SIZE: 4
  port :inq_rdptr_in => [:i_inq_rdptr, :din]
  port :rclk => [:i_inq_rdptr, :clk]
  port [:i_inq_rdptr, :q] => :i_inq_rdptr_q
  port :se => [:i_inq_rdptr, :se]
  port :i_inq_rdptr_si => [:i_inq_rdptr, :si]

  instance :i_inq_div_rdptr, DffS73, SIZE: 4
  port :inq_div_rdptr_in => [:i_inq_div_rdptr, :din]
  port :rclk => [:i_inq_div_rdptr, :clk]
  port [:i_inq_div_rdptr, :q] => :i_inq_div_rdptr_q
  port :se => [:i_inq_div_rdptr, :se]
  port :i_inq_div_rdptr_si => [:i_inq_div_rdptr, :si]

  instance :i_inq_div_rd, DffS0, SIZE: 1
  port :inq_div_rd_in => [:i_inq_div_rd, :din]
  port :rclk => [:i_inq_div_rd, :clk]
  port [:i_inq_div_rd, :q] => :inq_div_rd
  port :se => [:i_inq_div_rd, :se]
  port :i_inq_div_rd_si => [:i_inq_div_rd, :si]

  instance :i_inq_rdaddr_del, DffS73, SIZE: 4
  port :inq_rdaddr => [:i_inq_rdaddr_del, :din]
  port :rclk => [:i_inq_rdaddr_del, :clk]
  port [:i_inq_rdaddr_del, :q] => :i_inq_rdaddr_del_q
  port :se => [:i_inq_rdaddr_del, :se]
  port :i_inq_rdaddr_del_si => [:i_inq_rdaddr_del, :si]

  instance :i_valid_packet_dly, DffreS107, SIZE: 1
  port :valid_packet => [:i_valid_packet_dly, :din]
  port :reset => [:i_valid_packet_dly, :rst]
  port :i_valid_packet_dly_en => [:i_valid_packet_dly, :en]
  port :rclk => [:i_valid_packet_dly, :clk]
  port [:i_valid_packet_dly, :q] => :valid_packet_dly
  port :se => [:i_valid_packet_dly, :se]
  port :i_valid_packet_dly_si => [:i_valid_packet_dly, :si]

  instance :i_inq_rdptr_dec, DffS99, SIZE: 8
  port :inq_rdptr_dec_in => [:i_inq_rdptr_dec, :din]
  port :rclk => [:i_inq_rdptr_dec, :clk]
  port [:i_inq_rdptr_dec, :q] => :i_inq_rdptr_dec_q
  port :se => [:i_inq_rdptr_dec, :se]
  port :i_inq_rdptr_dec_si => [:i_inq_rdptr_dec, :si]

  instance :i_inq_div_rdptr_dec, DffS99, SIZE: 8
  port :inq_div_rdptr_dec_in => [:i_inq_div_rdptr_dec, :din]
  port :rclk => [:i_inq_div_rdptr_dec, :clk]
  port [:i_inq_div_rdptr_dec, :q] => :i_inq_div_rdptr_dec_q
  port :se => [:i_inq_div_rdptr_dec, :se]
  port :i_inq_div_rdptr_dec_si => [:i_inq_div_rdptr_dec, :si]

  instance :i_inq_rdaddr_del_dec, DffS66, SIZE: 16
  port :inq_rdaddr_del_dec_in => [:i_inq_rdaddr_del_dec, :din]
  port :rclk => [:i_inq_rdaddr_del_dec, :clk]
  port [:i_inq_rdaddr_del_dec, :q] => :i_inq_rdaddr_del_dec_q
  port :se => [:i_inq_rdaddr_del_dec, :se]
  port :i_inq_rdaddr_del_dec_si => [:i_inq_rdaddr_del_dec, :si]

  instance :i_inq_pipe0, DffreS153, SIZE: 3
  port :i_inq_pipe0_din => [:i_inq_pipe0, :din]
  port :reset => [:i_inq_pipe0, :rst]
  port :inq_pipe0_we => [:i_inq_pipe0, :en]
  port :rclk => [:i_inq_pipe0, :clk]
  port [:i_inq_pipe0, :q] => :i_inq_pipe0_q
  port :se => [:i_inq_pipe0, :se]
  port :i_inq_pipe0_si => [:i_inq_pipe0, :si]

  instance :i_inq_pipe1, DffreS153, SIZE: 3
  port :i_inq_pipe1_din => [:i_inq_pipe1, :din]
  port :reset => [:i_inq_pipe1, :rst]
  port :inq_pipe1_we => [:i_inq_pipe1, :en]
  port :rclk => [:i_inq_pipe1, :clk]
  port [:i_inq_pipe1, :q] => :i_inq_pipe1_q
  port :se => [:i_inq_pipe1, :se]
  port :i_inq_pipe1_si => [:i_inq_pipe1, :si]

  instance :i_inq_pipe2, DffreS153, SIZE: 3
  port :i_inq_pipe2_din => [:i_inq_pipe2, :din]
  port :reset => [:i_inq_pipe2, :rst]
  port :inq_pipe2_we => [:i_inq_pipe2, :en]
  port :rclk => [:i_inq_pipe2, :clk]
  port [:i_inq_pipe2, :q] => :i_inq_pipe2_q
  port :se => [:i_inq_pipe2, :se]
  port :i_inq_pipe2_si => [:i_inq_pipe2, :si]

  instance :i_inq_pipe3, DffreS153, SIZE: 3
  port :i_inq_pipe3_din => [:i_inq_pipe3, :din]
  port :reset => [:i_inq_pipe3, :rst]
  port :inq_pipe3_we => [:i_inq_pipe3, :en]
  port :rclk => [:i_inq_pipe3, :clk]
  port [:i_inq_pipe3, :q] => :i_inq_pipe3_q
  port :se => [:i_inq_pipe3, :se]
  port :i_inq_pipe3_si => [:i_inq_pipe3, :si]

  instance :i_inq_pipe4, DffreS153, SIZE: 3
  port :i_inq_pipe4_din => [:i_inq_pipe4, :din]
  port :reset => [:i_inq_pipe4, :rst]
  port :inq_pipe4_we => [:i_inq_pipe4, :en]
  port :rclk => [:i_inq_pipe4, :clk]
  port [:i_inq_pipe4, :q] => :i_inq_pipe4_q
  port :se => [:i_inq_pipe4, :se]
  port :i_inq_pipe4_si => [:i_inq_pipe4, :si]

  instance :i_inq_pipe5, DffreS153, SIZE: 3
  port :i_inq_pipe5_din => [:i_inq_pipe5, :din]
  port :reset => [:i_inq_pipe5, :rst]
  port :inq_pipe5_we => [:i_inq_pipe5, :en]
  port :rclk => [:i_inq_pipe5, :clk]
  port [:i_inq_pipe5, :q] => :i_inq_pipe5_q
  port :se => [:i_inq_pipe5, :se]
  port :i_inq_pipe5_si => [:i_inq_pipe5, :si]

  instance :i_inq_pipe6, DffreS153, SIZE: 3
  port :i_inq_pipe6_din => [:i_inq_pipe6, :din]
  port :reset => [:i_inq_pipe6, :rst]
  port :inq_pipe6_we => [:i_inq_pipe6, :en]
  port :rclk => [:i_inq_pipe6, :clk]
  port [:i_inq_pipe6, :q] => :i_inq_pipe6_q
  port :se => [:i_inq_pipe6, :se]
  port :i_inq_pipe6_si => [:i_inq_pipe6, :si]

  instance :i_inq_pipe7, DffreS153, SIZE: 3
  port :i_inq_pipe7_din => [:i_inq_pipe7, :din]
  port :reset => [:i_inq_pipe7, :rst]
  port :inq_pipe7_we => [:i_inq_pipe7, :en]
  port :rclk => [:i_inq_pipe7, :clk]
  port [:i_inq_pipe7, :q] => :i_inq_pipe7_q
  port :se => [:i_inq_pipe7, :se]
  port :i_inq_pipe7_si => [:i_inq_pipe7, :si]

  instance :i_inq_pipe8, DffreS153, SIZE: 3
  port :i_inq_pipe8_din => [:i_inq_pipe8, :din]
  port :reset => [:i_inq_pipe8, :rst]
  port :inq_pipe8_we => [:i_inq_pipe8, :en]
  port :rclk => [:i_inq_pipe8, :clk]
  port [:i_inq_pipe8, :q] => :i_inq_pipe8_q
  port :se => [:i_inq_pipe8, :se]
  port :i_inq_pipe8_si => [:i_inq_pipe8, :si]

  instance :i_inq_pipe9, DffreS153, SIZE: 3
  port :i_inq_pipe9_din => [:i_inq_pipe9, :din]
  port :reset => [:i_inq_pipe9, :rst]
  port :inq_pipe9_we => [:i_inq_pipe9, :en]
  port :rclk => [:i_inq_pipe9, :clk]
  port [:i_inq_pipe9, :q] => :i_inq_pipe9_q
  port :se => [:i_inq_pipe9, :se]
  port :i_inq_pipe9_si => [:i_inq_pipe9, :si]

  instance :i_inq_pipe10, DffreS153, SIZE: 3
  port :i_inq_pipe10_din => [:i_inq_pipe10, :din]
  port :reset => [:i_inq_pipe10, :rst]
  port :inq_pipe10_we => [:i_inq_pipe10, :en]
  port :rclk => [:i_inq_pipe10, :clk]
  port [:i_inq_pipe10, :q] => :i_inq_pipe10_q
  port :se => [:i_inq_pipe10, :se]
  port :i_inq_pipe10_si => [:i_inq_pipe10, :si]

  instance :i_inq_pipe11, DffreS153, SIZE: 3
  port :i_inq_pipe11_din => [:i_inq_pipe11, :din]
  port :reset => [:i_inq_pipe11, :rst]
  port :inq_pipe11_we => [:i_inq_pipe11, :en]
  port :rclk => [:i_inq_pipe11, :clk]
  port [:i_inq_pipe11, :q] => :i_inq_pipe11_q
  port :se => [:i_inq_pipe11, :se]
  port :i_inq_pipe11_si => [:i_inq_pipe11, :si]

  instance :i_inq_pipe12, DffreS153, SIZE: 3
  port :i_inq_pipe12_din => [:i_inq_pipe12, :din]
  port :reset => [:i_inq_pipe12, :rst]
  port :inq_pipe12_we => [:i_inq_pipe12, :en]
  port :rclk => [:i_inq_pipe12, :clk]
  port [:i_inq_pipe12, :q] => :i_inq_pipe12_q
  port :se => [:i_inq_pipe12, :se]
  port :i_inq_pipe12_si => [:i_inq_pipe12, :si]

  instance :i_inq_pipe13, DffreS153, SIZE: 3
  port :i_inq_pipe13_din => [:i_inq_pipe13, :din]
  port :reset => [:i_inq_pipe13, :rst]
  port :inq_pipe13_we => [:i_inq_pipe13, :en]
  port :rclk => [:i_inq_pipe13, :clk]
  port [:i_inq_pipe13, :q] => :i_inq_pipe13_q
  port :se => [:i_inq_pipe13, :se]
  port :i_inq_pipe13_si => [:i_inq_pipe13, :si]

  instance :i_inq_pipe14, DffreS153, SIZE: 3
  port :i_inq_pipe14_din => [:i_inq_pipe14, :din]
  port :reset => [:i_inq_pipe14, :rst]
  port :inq_pipe14_we => [:i_inq_pipe14, :en]
  port :rclk => [:i_inq_pipe14, :clk]
  port [:i_inq_pipe14, :q] => :i_inq_pipe14_q
  port :se => [:i_inq_pipe14, :se]
  port :i_inq_pipe14_si => [:i_inq_pipe14, :si]

  instance :i_inq_pipe15, DffreS153, SIZE: 3
  port :i_inq_pipe15_din => [:i_inq_pipe15, :din]
  port :reset => [:i_inq_pipe15, :rst]
  port :inq_pipe15_we => [:i_inq_pipe15, :en]
  port :rclk => [:i_inq_pipe15, :clk]
  port [:i_inq_pipe15, :q] => :i_inq_pipe15_q
  port :se => [:i_inq_pipe15, :se]
  port :i_inq_pipe15_si => [:i_inq_pipe15, :si]

  instance :i_inq_adda_dly, DffreS107, SIZE: 1
  port :inq_adda => [:i_inq_adda_dly, :din]
  port :reset => [:i_inq_adda_dly, :rst]
  port :i_inq_adda_dly_en => [:i_inq_adda_dly, :en]
  port :rclk => [:i_inq_adda_dly, :clk]
  port [:i_inq_adda_dly, :q] => :inq_adda_dly
  port :se => [:i_inq_adda_dly, :se]
  port :i_inq_adda_dly_si => [:i_inq_adda_dly, :si]

  instance :i_inq_mula_dly, DffreS107, SIZE: 1
  port :inq_mula => [:i_inq_mula_dly, :din]
  port :reset => [:i_inq_mula_dly, :rst]
  port :i_inq_mula_dly_en => [:i_inq_mula_dly, :en]
  port :rclk => [:i_inq_mula_dly, :clk]
  port [:i_inq_mula_dly, :q] => :inq_mula_dly
  port :se => [:i_inq_mula_dly, :se]
  port :i_inq_mula_dly_si => [:i_inq_mula_dly, :si]

  instance :i_inq_diva_dly, DffreS107, SIZE: 1
  port :inq_diva => [:i_inq_diva_dly, :din]
  port :reset => [:i_inq_diva_dly, :rst]
  port :i_inq_diva_dly_en => [:i_inq_diva_dly, :en]
  port :rclk => [:i_inq_diva_dly, :clk]
  port [:i_inq_diva_dly, :q] => :inq_diva_dly
  port :se => [:i_inq_diva_dly, :se]
  port :i_inq_diva_dly_si => [:i_inq_diva_dly, :si]

  instance :i_d1stg_step_dly, DffreS107, SIZE: 1
  port :d1stg_step => [:i_d1stg_step_dly, :din]
  port :reset => [:i_d1stg_step_dly, :rst]
  port :i_d1stg_step_dly_en => [:i_d1stg_step_dly, :en]
  port :rclk => [:i_d1stg_step_dly, :clk]
  port [:i_d1stg_step_dly, :q] => :d1stg_step_dly
  port :se => [:i_d1stg_step_dly, :se]
  port :i_d1stg_step_dly_si => [:i_d1stg_step_dly, :si]

  behavior do
    reset <= (~in_ctl_rst_l)
    fp_op_in_7 <= fp_op_in_7in
    fp_op_in_7_inv <= (~fp_op_in_7)
    _inq_we_1 = (((fp_type_in == lit(10, width: 5)) & fp_op_in_7) | ((fp_type_in == lit(11, width: 5)) & fp_op_in_7_inv))
    inq_we <= ((fp_data_rdy & fp_vld_in) & _inq_we_1)
    inq_wrptr_plus1 <= (inq_wrptr + lit(1, width: 4)).resize(4)
    inq_wrptr_step <= (inq_we & (~fp_div_in))
    inq_div_wrptr_plus1 <= (inq_div_wrptr + lit(1, width: 4)).resize(4)
    inq_div_wrptr_step <= (inq_we & fp_div_in)
    _inq_wraddr_2 = ((fp_div_in.replicate(3) & inq_div_wrptr[2..0]) | ((~fp_div_in).replicate(3) & inq_wrptr[2..0]))
    inq_wraddr <= cat(fp_div_in, _inq_wraddr_2)
    inq_read_en <= ((~inq_empty) | (~inq_div_empty))
    inq_re <= ((inq_adda & a1stg_step) | (inq_mula & m1stg_step))
    inq_rdptr_plus1 <= (inq_rdptr + lit(1, width: 4)).resize(4)
    inq_rdptr_in <= (((inq_re & (~reset)).replicate(4) & inq_rdptr_plus1) | (((~inq_re) & (~reset)).replicate(4) & inq_rdptr))
    inq_div_re <= (inq_diva & d1stg_step)
    inq_div_rdptr_plus1 <= (inq_div_rdptr + lit(1, width: 4)).resize(4)
    inq_div_rdptr_in <= (((inq_div_re & (~reset)).replicate(4) & inq_div_rdptr_plus1) | (((~inq_div_re) & (~reset)).replicate(4) & inq_div_rdptr))
    inq_div_rd_in <= (((~inq_div_empty) & d1stg_step) & (~inq_diva))
    _inq_rdaddr_3 = ((inq_div_rd_in.replicate(3) & (inq_div_rdptr[2..0] & (~reset).replicate(3))) | ((~inq_div_rd_in).replicate(3) & inq_rdptr_in[2..0]))
    inq_rdaddr <= cat(inq_div_rd_in, _inq_rdaddr_3)
    valid_packet <= ((fp_data_rdy & fp_vld_in) & ((fp_type_in == lit(10, width: 5)) | (fp_type_in == lit(11, width: 5))))
    sehold_inv <= (~sehold)
    inq_bp <= (((inq_wraddr_del == inq_rdaddr_del) & valid_packet_dly) & sehold_inv)
    inq_bp_inv <= (~inq_bp)
    inq_empty <= (inq_wrptr == inq_rdptr)
    inq_div_empty <= (inq_div_wrptr == inq_div_rdptr)
    inq_fwrd <= ((((inq_empty & (~inq_div_rd)) | ((inq_div_empty & fp_div_in) & d1stg_step)) & valid_packet) & sehold_inv)
    inq_fwrd_inv <= (~inq_fwrd)
    fp_add_in <= (((fp_data_rdy & fp_vld_in) & (fp_type_in[4..1] == lit(5, width: 4))) & ((fp_op_in_7 & (~fp_type_in[0])) | ((fp_op_in_7_inv & (~fp_op_in[1])) & fp_type_in[0])))
    fp_mul_in <= ((((fp_data_rdy & fp_vld_in) & (fp_type_in == lit(11, width: 5))) & fp_op_in_7_inv) & (fp_op_in == lit(2, width: 2)))
    fp_div_in <= ((((fp_data_rdy & fp_vld_in) & (fp_type_in == lit(11, width: 5))) & fp_op_in_7_inv) & (fp_op_in == lit(3, width: 2)))
    _inq_rdptr_dec_in_4 = ((reset.replicate(8) & lit(1, width: 8)) | ((inq_re & (~reset)).replicate(8) & cat(inq_rdptr_dec[6..0], inq_rdptr_dec[7])))
    inq_rdptr_dec_in <= (_inq_rdptr_dec_in_4 | (((~inq_re) & (~reset)).replicate(8) & inq_rdptr_dec))
    _inq_div_rdptr_dec_in_5 = ((reset.replicate(8) & lit(1, width: 8)) | ((inq_div_re & (~reset)).replicate(8) & cat(inq_div_rdptr_dec[6..0], inq_div_rdptr_dec[7])))
    inq_div_rdptr_dec_in <= (_inq_div_rdptr_dec_in_5 | (((~inq_div_re) & (~reset)).replicate(8) & inq_div_rdptr_dec))
    _inq_rdaddr_del_dec_in_6 = cat(
      (inq_div_rdptr_dec[7..1] & (~reset).replicate(7)), (inq_div_rdptr_dec[0] | reset),
      lit(0, width: 8)
    )
    _inq_rdaddr_del_dec_in_7 = ((~(((~inq_div_empty) & d1stg_step) & (~inq_diva))).replicate(16) & cat(lit(0, width: 8), inq_rdptr_dec_in))
    inq_rdaddr_del_dec_in <= (((((~inq_div_empty) & d1stg_step) & (~inq_diva)).replicate(16) & _inq_rdaddr_del_dec_in_6) | _inq_rdaddr_del_dec_in_7)
    inq_pipe0_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(0, width: 3)))
    inq_pipe1_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(1, width: 3)))
    inq_pipe2_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(2, width: 3)))
    inq_pipe3_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(3, width: 3)))
    inq_pipe4_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(4, width: 3)))
    inq_pipe5_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(5, width: 3)))
    inq_pipe6_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(6, width: 3)))
    inq_pipe7_we <= ((inq_we & (~fp_div_in)) & (inq_wrptr[2..0] == lit(7, width: 3)))
    inq_pipe8_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(0, width: 3)))
    inq_pipe9_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(1, width: 3)))
    inq_pipe10_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(2, width: 3)))
    inq_pipe11_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(3, width: 3)))
    inq_pipe12_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(4, width: 3)))
    inq_pipe13_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(5, width: 3)))
    inq_pipe14_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(6, width: 3)))
    inq_pipe15_we <= ((inq_we & fp_div_in) & (inq_div_wrptr[2..0] == lit(7, width: 3)))
    tag_sel <= ((inq_empty & (~inq_div_rd)) | ((((inq_div_empty & fp_div_in) & fp_data_rdy) & fp_vld_in) & d1stg_step))
    _inq_pipe_8 = ((((((inq_div_empty & fp_div_in) & fp_data_rdy) & fp_vld_in) & d1stg_step) & d1stg_step_dly) & (~inq_diva_dly))
    _inq_pipe_9 = ((inq_rdaddr_del_dec[0].replicate(3) & inq_pipe0) | (inq_rdaddr_del_dec[1].replicate(3) & inq_pipe1))
    _inq_pipe_10 = ((_inq_pipe_9 | (inq_rdaddr_del_dec[2].replicate(3) & inq_pipe2)) | (inq_rdaddr_del_dec[3].replicate(3) & inq_pipe3))
    _inq_pipe_11 = ((_inq_pipe_10 | (inq_rdaddr_del_dec[4].replicate(3) & inq_pipe4)) | (inq_rdaddr_del_dec[5].replicate(3) & inq_pipe5))
    _inq_pipe_12 = ((_inq_pipe_11 | (inq_rdaddr_del_dec[6].replicate(3) & inq_pipe6)) | (inq_rdaddr_del_dec[7].replicate(3) & inq_pipe7))
    _inq_pipe_13 = ((_inq_pipe_12 | (inq_rdaddr_del_dec[8].replicate(3) & inq_pipe8)) | (inq_rdaddr_del_dec[9].replicate(3) & inq_pipe9))
    _inq_pipe_14 = ((_inq_pipe_13 | (inq_rdaddr_del_dec[10].replicate(3) & inq_pipe10)) | (inq_rdaddr_del_dec[11].replicate(3) & inq_pipe11))
    _inq_pipe_15 = ((_inq_pipe_14 | (inq_rdaddr_del_dec[12].replicate(3) & inq_pipe12)) | (inq_rdaddr_del_dec[13].replicate(3) & inq_pipe13))
    _inq_pipe_16 = ((_inq_pipe_15 | (inq_rdaddr_del_dec[14].replicate(3) & inq_pipe14)) | (inq_rdaddr_del_dec[15].replicate(3) & inq_pipe15))
    inq_pipe <= ((tag_sel.replicate(3) & cat(_inq_pipe_8, fp_mul_in, fp_add_in)) | ((~tag_sel).replicate(3) & _inq_pipe_16))
    inq_div <= inq_pipe[2]
    inq_diva <= inq_pipe[2]
    inq_mul <= inq_pipe[1]
    inq_mula <= inq_pipe[1]
    inq_add <= inq_pipe[0]
    inq_adda <= inq_pipe[0]
    fadd_clken_l <= (~(((add_pipe_active | inq_adda) | inq_adda_dly) | reset))
    fmul_clken_l <= (~(((mul_pipe_active | inq_mula) | inq_mula_dly) | reset))
    fdiv_clken_l <= (~(((div_pipe_active | inq_diva) | inq_diva_dly) | reset))
    dffrl_in_ctl_si <= lit(0, width: 1)
    i_fp_data_rdy_si <= lit(0, width: 1)
    i_fp_vld_in_din <= pcx_fpio_data_px2[5]
    i_fp_vld_in_si <= lit(0, width: 1)
    i_fp_type_in_din <= pcx_fpio_data_px2[4..0]
    fp_type_in <= i_fp_type_in_q
    i_fp_type_in_si <= lit(0, width: 5)
    inq_wrptr <= i_inq_wrptr_q
    i_inq_wrptr_si <= lit(0, width: 4)
    inq_div_wrptr <= i_inq_div_wrptr_q
    i_inq_div_wrptr_si <= lit(0, width: 4)
    inq_wraddr_del <= i_inq_wraddr_del_q
    i_inq_wraddr_del_si <= lit(0, width: 4)
    inq_rdptr <= i_inq_rdptr_q
    i_inq_rdptr_si <= lit(0, width: 4)
    inq_div_rdptr <= i_inq_div_rdptr_q
    i_inq_div_rdptr_si <= lit(0, width: 4)
    i_inq_div_rd_si <= lit(0, width: 1)
    inq_rdaddr_del <= i_inq_rdaddr_del_q
    i_inq_rdaddr_del_si <= lit(0, width: 4)
    i_valid_packet_dly_en <= lit(1, width: 1)
    i_valid_packet_dly_si <= lit(0, width: 1)
    inq_rdptr_dec <= i_inq_rdptr_dec_q
    i_inq_rdptr_dec_si <= lit(0, width: 8)
    inq_div_rdptr_dec <= i_inq_div_rdptr_dec_q
    i_inq_div_rdptr_dec_si <= lit(0, width: 8)
    inq_rdaddr_del_dec <= i_inq_rdaddr_del_dec_q
    i_inq_rdaddr_del_dec_si <= lit(0, width: 16)
    i_inq_pipe0_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe0 <= i_inq_pipe0_q
    i_inq_pipe0_si <= lit(0, width: 3)
    i_inq_pipe1_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe1 <= i_inq_pipe1_q
    i_inq_pipe1_si <= lit(0, width: 3)
    i_inq_pipe2_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe2 <= i_inq_pipe2_q
    i_inq_pipe2_si <= lit(0, width: 3)
    i_inq_pipe3_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe3 <= i_inq_pipe3_q
    i_inq_pipe3_si <= lit(0, width: 3)
    i_inq_pipe4_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe4 <= i_inq_pipe4_q
    i_inq_pipe4_si <= lit(0, width: 3)
    i_inq_pipe5_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe5 <= i_inq_pipe5_q
    i_inq_pipe5_si <= lit(0, width: 3)
    i_inq_pipe6_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe6 <= i_inq_pipe6_q
    i_inq_pipe6_si <= lit(0, width: 3)
    i_inq_pipe7_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe7 <= i_inq_pipe7_q
    i_inq_pipe7_si <= lit(0, width: 3)
    i_inq_pipe8_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe8 <= i_inq_pipe8_q
    i_inq_pipe8_si <= lit(0, width: 3)
    i_inq_pipe9_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe9 <= i_inq_pipe9_q
    i_inq_pipe9_si <= lit(0, width: 3)
    i_inq_pipe10_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe10 <= i_inq_pipe10_q
    i_inq_pipe10_si <= lit(0, width: 3)
    i_inq_pipe11_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe11 <= i_inq_pipe11_q
    i_inq_pipe11_si <= lit(0, width: 3)
    i_inq_pipe12_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe12 <= i_inq_pipe12_q
    i_inq_pipe12_si <= lit(0, width: 3)
    i_inq_pipe13_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe13 <= i_inq_pipe13_q
    i_inq_pipe13_si <= lit(0, width: 3)
    i_inq_pipe14_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe14 <= i_inq_pipe14_q
    i_inq_pipe14_si <= lit(0, width: 3)
    i_inq_pipe15_din <= cat(fp_div_in, fp_mul_in, fp_add_in)
    inq_pipe15 <= i_inq_pipe15_q
    i_inq_pipe15_si <= lit(0, width: 3)
    i_inq_adda_dly_en <= lit(1, width: 1)
    i_inq_adda_dly_si <= lit(0, width: 1)
    i_inq_mula_dly_en <= lit(1, width: 1)
    i_inq_mula_dly_si <= lit(0, width: 1)
    i_inq_diva_dly_en <= lit(1, width: 1)
    i_inq_diva_dly_si <= lit(0, width: 1)
    i_d1stg_step_dly_en <= lit(1, width: 1)
    i_d1stg_step_dly_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

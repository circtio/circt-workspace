# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_mbist.v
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

# design/sys/iop/sctag/rtl/sctag_mbist.v:36 (fixed configuration)
class SctagMbist < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_mbist"
  end

  output :mbist_l2data_write
  output :mbist_l2tag_read
  output :mbist_l2tag_write
  output :mbist_arbctl_l2t_write
  output :mbist_l2vuad_read
  output :mbist_l2vuad_write
  output :mbist_l2data_index, width: 10
  output :mbist_l2data_way, width: 4
  output :mbist_l2data_word, width: 4
  output :mbist_l2tag_index, width: 10
  output :mbist_l2tag_way, width: 4
  output :mbist_l2tag_dec_way, width: 12
  output :mbist_l2vuad_index, width: 10
  output :mbist_l2vuad_vd
  output :mbist_write_data, width: 8
  output :mbist_done
  output :mbist_l2data_fail
  output :mbist_l2tag_fail
  output :mbist_l2vuad_fail
  output :mbist_arb_l2d_en
  output :mbist_arb_l2d_write
  output :mbist_l2d_en
  output :so
  input :rclk
  input :si
  input :se
  input :arst_l
  input :grst_l
  input :mbist_start
  input :mbist_userdata_mode
  input :mbist_bisi_mode
  input :mbist_loop_mode
  input :mbist_loop_on_address
  input :mbist_stop_on_fail
  input :mbist_stop_on_next_fail
  input :mbist_l2data_data_in, width: 39
  input :mbist_l2tag_data_in, width: 28
  input :mbist_l2vuad_data_in, width: 26

  wire :config_in, width: 8
  wire :config_out, width: 8
  wire :start_transition
  wire :reset_engine
  wire :loop
  wire :loop_on_address
  wire :run
  wire :bisi
  wire :userdata_mode
  wire :stop_on_fail
  wire :stop_on_next_fail
  wire :userdata_in, width: 8
  wire :userdata_out, width: 8
  wire :useradd_in, width: 16
  wire :useradd_out, width: 16
  wire :control_in, width: 29
  wire :control_out, width: 29
  wire :msb
  wire :array_sel, width: 2
  wire :data_control, width: 2
  wire :address_mix
  wire :march_element, width: 3
  wire :address_lsb
  wire :l2data_sel
  wire :address, width: 18
  wire :l2tag_sel
  wire :l2vuad_sel
  wire :read_write_control, width: 2
  wire :four_cycle_march
  wire :qual_control_out, width: 29
  wire :array_address, width: 18
  wire :upaddress_march
  wire :array_write
  wire :array_read
  wire :initialize
  wire :fail
  wire :true_data
  wire :data_pattern, width: 8
  wire :second_time_through
  wire :qual_array_sel, width: 2
  wire :l2data_read_pipe_in, width: 8
  wire :l2data_read_pipe_out, width: 8
  wire :l2data_piped_read
  wire :l2tag_read_pipe_in, width: 5
  wire :l2tag_read_pipe_out, width: 5
  wire :l2tag_piped_read
  wire :l2vuad_read_pipe_in, width: 10
  wire :l2vuad_read_pipe_out, width: 10
  wire :l2vuad_piped_read
  wire :data_pipe_out1, width: 8
  wire :data_pipe_out2, width: 8
  wire :data_pipe_out3, width: 8
  wire :data_pipe_out4, width: 8
  wire :data_pipe_out5, width: 8
  wire :data_pipe_out6, width: 8
  wire :data_pipe_out7, width: 8
  wire :data_pipe_out8, width: 8
  wire :data_pipe_out9, width: 8
  wire :data_pipe_out10, width: 8
  wire :l2data_piped_data, width: 8
  wire :l2tag_piped_data, width: 8
  wire :l2vuad_piped_data, width: 8
  wire :add_pipe_in, width: 18
  wire :add_pipe_out1, width: 18
  wire :add_pipe_out2, width: 18
  wire :add_pipe_out3, width: 18
  wire :add_pipe_out4, width: 18
  wire :add_pipe_out5, width: 18
  wire :add_pipe_out6, width: 18
  wire :add_pipe_out7, width: 18
  wire :add_pipe_out8, width: 18
  wire :add_pipe_out9, width: 11
  wire :l2data_address, width: 18
  wire :l2tag_address, width: 14
  wire :l2vuad_address, width: 11
  wire :l2data_piped_address, width: 18
  wire :l2tag_piped_address, width: 14
  wire :l2vuad_piped_address, width: 11
  wire :fail_reg_in, width: 3
  wire :fail_reg_out, width: 3
  wire :qual_l2data_fail
  wire :qual_l2tag_fail
  wire :qual_l2vuad_fail
  wire :beyond_last_fail
  wire :l2data_fail
  wire :l2tag_fail
  wire :l2vuad_fail
  wire :qual_fail
  wire :mismatch
  wire :expect_data, width: 39
  wire :compare_data, width: 39
  wire :fail_add_reg_in, width: 18
  wire :fail_add_reg_out, width: 18
  wire :fail_data_reg_in, width: 39
  wire :fail_data_reg_out, width: 39
  wire :fail_control_reg_in, width: 29
  wire :fail_control_reg_out, width: 29
  wire :mbist_l2data_read_in
  wire :mbist_l2data_write_in
  wire :mbist_l2tag_read_in
  wire :mbist_l2tag_write_in
  wire :mbist_l2vuad_read_in
  wire :mbist_l2vuad_write_in
  wire :mbist_l2data_index_in, width: 10
  wire :mbist_l2data_way_in, width: 4
  wire :mbist_l2data_word_in, width: 4
  wire :mbist_l2tag_index_in, width: 10
  wire :mbist_l2tag_way_in, width: 4
  wire :mbist_l2vuad_index_in, width: 10
  wire :mbist_l2vuad_vd_in
  wire :mbist_write_data_in, width: 8
  wire :mbist_l2data_data, width: 39
  wire :dec_lo_way_sel_c1, width: 4
  wire :dec_hi_way_sel_c1, width: 3
  wire :mbist_arb_l2d_en_in
  wire :mbist_arb_l2d_write_in
  wire :new_control_in, width: 29
  wire :qual_control_out_plus1, width: 17
  wire :way_up_overflow
  wire :way_down_overflow
  wire :increment_count
  wire :full_12_to_0
  wire :full_19_to_17
  wire :full_16_to_13
  wire :l2data_fail_p
  wire :l2tag_fail_p
  wire :l2vuad_fail_p
  wire :dbb_rst_l
  wire :array_sel3_8
  wire :array_sel3_7
  wire :array_sel3_6
  wire :array_sel3_5
  wire :array_sel3_4
  wire :array_sel3_3
  wire :array_sel3_2
  wire :array_sel3_1
  wire :array_sel3_0
  wire :array_sel3_9
  wire :array_sel3_10
  wire :engine_done
  wire :beyond_last_fail_d1
  wire :reset_flop_si
  wire :config_reg_q, width: 8
  wire :config_reg_si, width: 8
  wire :userdata_reg_q, width: 8
  wire :userdata_reg_si, width: 8
  wire :user_address_reg_q, width: 16
  wire :user_address_reg_si, width: 16
  wire :control_reg_q, width: 29
  wire :control_reg_si, width: 29
  wire :ff_mbist_l2data_write_si
  wire :ff_mbist_arb_l2d_write_si
  wire :ff_mbist_arb_l2d_en_si
  wire :ff_mbist_l2d_en_si
  wire :ff_mbist_l2tag_read_si
  wire :ff_mbist_l2tag_write_si
  wire :ff_mbist_arbctl_l2t_write_si
  wire :ff_mbist_l2vuad_read_si
  wire :ff_mbist_l2vuad_write_si
  wire :l2data_read_pipe_reg_q, width: 8
  wire :l2data_read_pipe_reg_si, width: 8
  wire :l2tag_read_pipe_reg_q, width: 5
  wire :l2tag_read_pipe_reg_si, width: 5
  wire :l2vuad_read_pipe_reg_q, width: 10
  wire :l2vuad_read_pipe_reg_si, width: 10
  wire :data_pipe_reg1_q, width: 8
  wire :data_pipe_reg1_si, width: 8
  wire :data_pipe_reg2_q, width: 8
  wire :data_pipe_reg2_si, width: 8
  wire :data_pipe_reg3_q, width: 8
  wire :data_pipe_reg3_si, width: 8
  wire :data_pipe_reg4_q, width: 8
  wire :data_pipe_reg4_si, width: 8
  wire :data_pipe_reg5_q, width: 8
  wire :data_pipe_reg5_si, width: 8
  wire :data_pipe_reg6_q, width: 8
  wire :data_pipe_reg6_si, width: 8
  wire :data_pipe_reg7_q, width: 8
  wire :data_pipe_reg7_si, width: 8
  wire :data_pipe_reg8_q, width: 8
  wire :data_pipe_reg8_si, width: 8
  wire :data_pipe_reg9_q, width: 8
  wire :data_pipe_reg9_si, width: 8
  wire :data_pipe_reg10_q, width: 8
  wire :data_pipe_reg10_si, width: 8
  wire :add_pipe_reg1_q, width: 18
  wire :add_pipe_reg1_si, width: 18
  wire :add_pipe_reg2_q, width: 18
  wire :add_pipe_reg2_si, width: 18
  wire :add_pipe_reg3_q, width: 18
  wire :add_pipe_reg3_si, width: 18
  wire :add_pipe_reg4_q, width: 18
  wire :add_pipe_reg4_si, width: 18
  wire :add_pipe_reg5_q, width: 18
  wire :add_pipe_reg5_si, width: 18
  wire :add_pipe_reg6_q, width: 18
  wire :add_pipe_reg6_si, width: 18
  wire :add_pipe_reg7_q, width: 18
  wire :add_pipe_reg7_si, width: 18
  wire :add_pipe_reg8_q, width: 18
  wire :add_pipe_reg8_si, width: 18
  wire :add_pipe_reg9_din, width: 11
  wire :add_pipe_reg9_q, width: 11
  wire :add_pipe_reg9_si, width: 11
  wire :ff_mbist_l2data_data_q, width: 39
  wire :ff_mbist_l2data_data_si, width: 39
  wire :ff_l2vuad_fail_si
  wire :ff_l2tag_fail_si
  wire :ff_l2data_fail_si
  wire :fail_reg_q, width: 3
  wire :fail_reg_si, width: 3
  wire :fail_add_reg_q, width: 18
  wire :fail_add_reg_si, width: 18
  wire :fail_data_reg_q, width: 39
  wire :fail_data_reg_si, width: 39
  wire :fail_control_reg_q, width: 29
  wire :fail_control_reg_si, width: 29
  wire :ff_beyond_last_fail_d1_si
  wire :ff_array_sel3_1_si
  wire :ff_array_sel3_2_si
  wire :ff_array_sel3_3_si
  wire :ff_array_sel3_4_si
  wire :ff_array_sel3_5_si
  wire :ff_array_sel3_6_si
  wire :ff_array_sel3_7_si
  wire :ff_array_sel3_8_si
  wire :ff_array_sel3_9_si
  wire :ff_array_sel3_10_si
  wire :config_in_1_1
  wire :config_in_2_2
  wire :config_in_3_3
  wire :config_in_4_4
  wire :config_in_5_5
  wire :config_in_6_6
  wire :config_in_7_7
  wire :new_control_in_12_0, width: 13
  wire :new_control_in_16_13, width: 4
  wire :new_control_in_28_17, width: 12
  wire :array_address_0_0
  wire :array_address_17_1, width: 17
  wire :dec_lo_way_sel_c1_0_0
  wire :dec_lo_way_sel_c1_1_1
  wire :dec_lo_way_sel_c1_2_2
  wire :dec_lo_way_sel_c1_3_3
  wire :dec_hi_way_sel_c1_0_0
  wire :dec_hi_way_sel_c1_1_1
  wire :dec_hi_way_sel_c1_2_2
  wire :mbist_l2tag_dec_way_0_0
  wire :mbist_l2tag_dec_way_1_1
  wire :mbist_l2tag_dec_way_2_2
  wire :mbist_l2tag_dec_way_3_3
  wire :mbist_l2tag_dec_way_4_4
  wire :mbist_l2tag_dec_way_5_5
  wire :mbist_l2tag_dec_way_6_6
  wire :mbist_l2tag_dec_way_7_7
  wire :mbist_l2tag_dec_way_8_8
  wire :mbist_l2tag_dec_way_9_9
  wire :mbist_l2tag_dec_way_10_10
  wire :mbist_l2tag_dec_way_11_11

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :config_reg, DffS99, SIZE: 8
  port :config_in => [:config_reg, :din]
  port :rclk => [:config_reg, :clk]
  port [:config_reg, :q] => :config_reg_q
  port :se => [:config_reg, :se]
  port :config_reg_si => [:config_reg, :si]

  instance :userdata_reg, DffS99, SIZE: 8
  port :userdata_in => [:userdata_reg, :din]
  port :rclk => [:userdata_reg, :clk]
  port [:userdata_reg, :q] => :userdata_reg_q
  port :se => [:userdata_reg, :se]
  port :userdata_reg_si => [:userdata_reg, :si]

  instance :user_address_reg, DffS66, SIZE: 16
  port :useradd_in => [:user_address_reg, :din]
  port :rclk => [:user_address_reg, :clk]
  port [:user_address_reg, :q] => :user_address_reg_q
  port :se => [:user_address_reg, :se]
  port :user_address_reg_si => [:user_address_reg, :si]

  instance :control_reg, DffS100, SIZE: 29
  port :control_in => [:control_reg, :din]
  port :rclk => [:control_reg, :clk]
  port [:control_reg, :q] => :control_reg_q
  port :se => [:control_reg, :se]
  port :control_reg_si => [:control_reg, :si]

  instance :ff_mbist_l2data_write, DffS0, SIZE: 1
  port :mbist_l2data_write_in => [:ff_mbist_l2data_write, :din]
  port :rclk => [:ff_mbist_l2data_write, :clk]
  port [:ff_mbist_l2data_write, :q] => :mbist_l2data_write
  port :se => [:ff_mbist_l2data_write, :se]
  port :ff_mbist_l2data_write_si => [:ff_mbist_l2data_write, :si]

  instance :ff_mbist_arb_l2d_write, DffS0, SIZE: 1
  port :mbist_arb_l2d_write_in => [:ff_mbist_arb_l2d_write, :din]
  port :rclk => [:ff_mbist_arb_l2d_write, :clk]
  port [:ff_mbist_arb_l2d_write, :q] => :mbist_arb_l2d_write
  port :se => [:ff_mbist_arb_l2d_write, :se]
  port :ff_mbist_arb_l2d_write_si => [:ff_mbist_arb_l2d_write, :si]

  instance :ff_mbist_arb_l2d_en, DffS0, SIZE: 1
  port :mbist_arb_l2d_en_in => [:ff_mbist_arb_l2d_en, :din]
  port :rclk => [:ff_mbist_arb_l2d_en, :clk]
  port [:ff_mbist_arb_l2d_en, :q] => :mbist_arb_l2d_en
  port :se => [:ff_mbist_arb_l2d_en, :se]
  port :ff_mbist_arb_l2d_en_si => [:ff_mbist_arb_l2d_en, :si]

  instance :ff_mbist_l2d_en, DffS0, SIZE: 1
  port :mbist_arb_l2d_en_in => [:ff_mbist_l2d_en, :din]
  port :rclk => [:ff_mbist_l2d_en, :clk]
  port [:ff_mbist_l2d_en, :q] => :mbist_l2d_en
  port :se => [:ff_mbist_l2d_en, :se]
  port :ff_mbist_l2d_en_si => [:ff_mbist_l2d_en, :si]

  instance :ff_mbist_l2tag_read, DffS0, SIZE: 1
  port :mbist_l2tag_read_in => [:ff_mbist_l2tag_read, :din]
  port :rclk => [:ff_mbist_l2tag_read, :clk]
  port [:ff_mbist_l2tag_read, :q] => :mbist_l2tag_read
  port :se => [:ff_mbist_l2tag_read, :se]
  port :ff_mbist_l2tag_read_si => [:ff_mbist_l2tag_read, :si]

  instance :ff_mbist_l2tag_write, DffS0, SIZE: 1
  port :mbist_l2tag_write_in => [:ff_mbist_l2tag_write, :din]
  port :rclk => [:ff_mbist_l2tag_write, :clk]
  port [:ff_mbist_l2tag_write, :q] => :mbist_l2tag_write
  port :se => [:ff_mbist_l2tag_write, :se]
  port :ff_mbist_l2tag_write_si => [:ff_mbist_l2tag_write, :si]

  instance :ff_mbist_arbctl_l2t_write, DffS0, SIZE: 1
  port :mbist_l2tag_write_in => [:ff_mbist_arbctl_l2t_write, :din]
  port :rclk => [:ff_mbist_arbctl_l2t_write, :clk]
  port [:ff_mbist_arbctl_l2t_write, :q] => :mbist_arbctl_l2t_write
  port :se => [:ff_mbist_arbctl_l2t_write, :se]
  port :ff_mbist_arbctl_l2t_write_si => [:ff_mbist_arbctl_l2t_write, :si]

  instance :ff_mbist_l2vuad_read, DffS0, SIZE: 1
  port :mbist_l2vuad_read_in => [:ff_mbist_l2vuad_read, :din]
  port :rclk => [:ff_mbist_l2vuad_read, :clk]
  port [:ff_mbist_l2vuad_read, :q] => :mbist_l2vuad_read
  port :se => [:ff_mbist_l2vuad_read, :se]
  port :ff_mbist_l2vuad_read_si => [:ff_mbist_l2vuad_read, :si]

  instance :ff_mbist_l2vuad_write, DffS0, SIZE: 1
  port :mbist_l2vuad_write_in => [:ff_mbist_l2vuad_write, :din]
  port :rclk => [:ff_mbist_l2vuad_write, :clk]
  port [:ff_mbist_l2vuad_write, :q] => :mbist_l2vuad_write
  port :se => [:ff_mbist_l2vuad_write, :se]
  port :ff_mbist_l2vuad_write_si => [:ff_mbist_l2vuad_write, :si]

  instance :l2data_read_pipe_reg, DffS99, SIZE: 8
  port :l2data_read_pipe_in => [:l2data_read_pipe_reg, :din]
  port :rclk => [:l2data_read_pipe_reg, :clk]
  port [:l2data_read_pipe_reg, :q] => :l2data_read_pipe_reg_q
  port :se => [:l2data_read_pipe_reg, :se]
  port :l2data_read_pipe_reg_si => [:l2data_read_pipe_reg, :si]

  instance :l2tag_read_pipe_reg, DffS101, SIZE: 5
  port :l2tag_read_pipe_in => [:l2tag_read_pipe_reg, :din]
  port :rclk => [:l2tag_read_pipe_reg, :clk]
  port [:l2tag_read_pipe_reg, :q] => :l2tag_read_pipe_reg_q
  port :se => [:l2tag_read_pipe_reg, :se]
  port :l2tag_read_pipe_reg_si => [:l2tag_read_pipe_reg, :si]

  instance :l2vuad_read_pipe_reg, DffS80, SIZE: 10
  port :l2vuad_read_pipe_in => [:l2vuad_read_pipe_reg, :din]
  port :rclk => [:l2vuad_read_pipe_reg, :clk]
  port [:l2vuad_read_pipe_reg, :q] => :l2vuad_read_pipe_reg_q
  port :se => [:l2vuad_read_pipe_reg, :se]
  port :l2vuad_read_pipe_reg_si => [:l2vuad_read_pipe_reg, :si]

  instance :data_pipe_reg1, DffS99, SIZE: 8
  port :mbist_write_data_in => [:data_pipe_reg1, :din]
  port :rclk => [:data_pipe_reg1, :clk]
  port [:data_pipe_reg1, :q] => :data_pipe_reg1_q
  port :se => [:data_pipe_reg1, :se]
  port :data_pipe_reg1_si => [:data_pipe_reg1, :si]

  instance :data_pipe_reg2, DffS99, SIZE: 8
  port :data_pipe_out1 => [:data_pipe_reg2, :din]
  port :rclk => [:data_pipe_reg2, :clk]
  port [:data_pipe_reg2, :q] => :data_pipe_reg2_q
  port :se => [:data_pipe_reg2, :se]
  port :data_pipe_reg2_si => [:data_pipe_reg2, :si]

  instance :data_pipe_reg3, DffS99, SIZE: 8
  port :data_pipe_out2 => [:data_pipe_reg3, :din]
  port :rclk => [:data_pipe_reg3, :clk]
  port [:data_pipe_reg3, :q] => :data_pipe_reg3_q
  port :se => [:data_pipe_reg3, :se]
  port :data_pipe_reg3_si => [:data_pipe_reg3, :si]

  instance :data_pipe_reg4, DffS99, SIZE: 8
  port :data_pipe_out3 => [:data_pipe_reg4, :din]
  port :rclk => [:data_pipe_reg4, :clk]
  port [:data_pipe_reg4, :q] => :data_pipe_reg4_q
  port :se => [:data_pipe_reg4, :se]
  port :data_pipe_reg4_si => [:data_pipe_reg4, :si]

  instance :data_pipe_reg5, DffS99, SIZE: 8
  port :data_pipe_out4 => [:data_pipe_reg5, :din]
  port :rclk => [:data_pipe_reg5, :clk]
  port [:data_pipe_reg5, :q] => :data_pipe_reg5_q
  port :se => [:data_pipe_reg5, :se]
  port :data_pipe_reg5_si => [:data_pipe_reg5, :si]

  instance :data_pipe_reg6, DffS99, SIZE: 8
  port :data_pipe_out5 => [:data_pipe_reg6, :din]
  port :rclk => [:data_pipe_reg6, :clk]
  port [:data_pipe_reg6, :q] => :data_pipe_reg6_q
  port :se => [:data_pipe_reg6, :se]
  port :data_pipe_reg6_si => [:data_pipe_reg6, :si]

  instance :data_pipe_reg7, DffS99, SIZE: 8
  port :data_pipe_out6 => [:data_pipe_reg7, :din]
  port :rclk => [:data_pipe_reg7, :clk]
  port [:data_pipe_reg7, :q] => :data_pipe_reg7_q
  port :se => [:data_pipe_reg7, :se]
  port :data_pipe_reg7_si => [:data_pipe_reg7, :si]

  instance :data_pipe_reg8, DffS99, SIZE: 8
  port :data_pipe_out7 => [:data_pipe_reg8, :din]
  port :rclk => [:data_pipe_reg8, :clk]
  port [:data_pipe_reg8, :q] => :data_pipe_reg8_q
  port :se => [:data_pipe_reg8, :se]
  port :data_pipe_reg8_si => [:data_pipe_reg8, :si]

  instance :data_pipe_reg9, DffS99, SIZE: 8
  port :data_pipe_out8 => [:data_pipe_reg9, :din]
  port :rclk => [:data_pipe_reg9, :clk]
  port [:data_pipe_reg9, :q] => :data_pipe_reg9_q
  port :se => [:data_pipe_reg9, :se]
  port :data_pipe_reg9_si => [:data_pipe_reg9, :si]

  instance :data_pipe_reg10, DffS99, SIZE: 8
  port :data_pipe_out9 => [:data_pipe_reg10, :din]
  port :rclk => [:data_pipe_reg10, :clk]
  port [:data_pipe_reg10, :q] => :data_pipe_reg10_q
  port :se => [:data_pipe_reg10, :se]
  port :data_pipe_reg10_si => [:data_pipe_reg10, :si]

  instance :add_pipe_reg1, DffS102, SIZE: 18
  port :add_pipe_in => [:add_pipe_reg1, :din]
  port :rclk => [:add_pipe_reg1, :clk]
  port [:add_pipe_reg1, :q] => :add_pipe_reg1_q
  port :se => [:add_pipe_reg1, :se]
  port :add_pipe_reg1_si => [:add_pipe_reg1, :si]

  instance :add_pipe_reg2, DffS102, SIZE: 18
  port :add_pipe_out1 => [:add_pipe_reg2, :din]
  port :rclk => [:add_pipe_reg2, :clk]
  port [:add_pipe_reg2, :q] => :add_pipe_reg2_q
  port :se => [:add_pipe_reg2, :se]
  port :add_pipe_reg2_si => [:add_pipe_reg2, :si]

  instance :add_pipe_reg3, DffS102, SIZE: 18
  port :add_pipe_out2 => [:add_pipe_reg3, :din]
  port :rclk => [:add_pipe_reg3, :clk]
  port [:add_pipe_reg3, :q] => :add_pipe_reg3_q
  port :se => [:add_pipe_reg3, :se]
  port :add_pipe_reg3_si => [:add_pipe_reg3, :si]

  instance :add_pipe_reg4, DffS102, SIZE: 18
  port :add_pipe_out3 => [:add_pipe_reg4, :din]
  port :rclk => [:add_pipe_reg4, :clk]
  port [:add_pipe_reg4, :q] => :add_pipe_reg4_q
  port :se => [:add_pipe_reg4, :se]
  port :add_pipe_reg4_si => [:add_pipe_reg4, :si]

  instance :add_pipe_reg5, DffS102, SIZE: 18
  port :add_pipe_out4 => [:add_pipe_reg5, :din]
  port :rclk => [:add_pipe_reg5, :clk]
  port [:add_pipe_reg5, :q] => :add_pipe_reg5_q
  port :se => [:add_pipe_reg5, :se]
  port :add_pipe_reg5_si => [:add_pipe_reg5, :si]

  instance :add_pipe_reg6, DffS102, SIZE: 18
  port :add_pipe_out5 => [:add_pipe_reg6, :din]
  port :rclk => [:add_pipe_reg6, :clk]
  port [:add_pipe_reg6, :q] => :add_pipe_reg6_q
  port :se => [:add_pipe_reg6, :se]
  port :add_pipe_reg6_si => [:add_pipe_reg6, :si]

  instance :add_pipe_reg7, DffS102, SIZE: 18
  port :add_pipe_out6 => [:add_pipe_reg7, :din]
  port :rclk => [:add_pipe_reg7, :clk]
  port [:add_pipe_reg7, :q] => :add_pipe_reg7_q
  port :se => [:add_pipe_reg7, :se]
  port :add_pipe_reg7_si => [:add_pipe_reg7, :si]

  instance :add_pipe_reg8, DffS102, SIZE: 18
  port :add_pipe_out7 => [:add_pipe_reg8, :din]
  port :rclk => [:add_pipe_reg8, :clk]
  port [:add_pipe_reg8, :q] => :add_pipe_reg8_q
  port :se => [:add_pipe_reg8, :se]
  port :add_pipe_reg8_si => [:add_pipe_reg8, :si]

  instance :add_pipe_reg9, DffS103, SIZE: 11
  port :add_pipe_reg9_din => [:add_pipe_reg9, :din]
  port :rclk => [:add_pipe_reg9, :clk]
  port [:add_pipe_reg9, :q] => :add_pipe_reg9_q
  port :se => [:add_pipe_reg9, :se]
  port :add_pipe_reg9_si => [:add_pipe_reg9, :si]

  instance :ff_mbist_l2data_data, DffS2, SIZE: 39
  port :mbist_l2data_data_in => [:ff_mbist_l2data_data, :din]
  port :rclk => [:ff_mbist_l2data_data, :clk]
  port [:ff_mbist_l2data_data, :q] => :ff_mbist_l2data_data_q
  port :se => [:ff_mbist_l2data_data, :se]
  port :ff_mbist_l2data_data_si => [:ff_mbist_l2data_data, :si]

  instance :ff_l2vuad_fail, DffS0, SIZE: 1
  port :l2vuad_fail_p => [:ff_l2vuad_fail, :din]
  port :rclk => [:ff_l2vuad_fail, :clk]
  port [:ff_l2vuad_fail, :q] => :l2vuad_fail
  port :se => [:ff_l2vuad_fail, :se]
  port :ff_l2vuad_fail_si => [:ff_l2vuad_fail, :si]

  instance :ff_l2tag_fail, DffS0, SIZE: 1
  port :l2tag_fail_p => [:ff_l2tag_fail, :din]
  port :rclk => [:ff_l2tag_fail, :clk]
  port [:ff_l2tag_fail, :q] => :l2tag_fail
  port :se => [:ff_l2tag_fail, :se]
  port :ff_l2tag_fail_si => [:ff_l2tag_fail, :si]

  instance :ff_l2data_fail, DffS0, SIZE: 1
  port :l2data_fail_p => [:ff_l2data_fail, :din]
  port :rclk => [:ff_l2data_fail, :clk]
  port [:ff_l2data_fail, :q] => :l2data_fail
  port :se => [:ff_l2data_fail, :se]
  port :ff_l2data_fail_si => [:ff_l2data_fail, :si]

  instance :fail_reg, DffS67, SIZE: 3
  port :fail_reg_in => [:fail_reg, :din]
  port :rclk => [:fail_reg, :clk]
  port [:fail_reg, :q] => :fail_reg_q
  port :se => [:fail_reg, :se]
  port :fail_reg_si => [:fail_reg, :si]

  instance :fail_add_reg, DffS102, SIZE: 18
  port :fail_add_reg_in => [:fail_add_reg, :din]
  port :rclk => [:fail_add_reg, :clk]
  port [:fail_add_reg, :q] => :fail_add_reg_q
  port :se => [:fail_add_reg, :se]
  port :fail_add_reg_si => [:fail_add_reg, :si]

  instance :fail_data_reg, DffS2, SIZE: 39
  port :fail_data_reg_in => [:fail_data_reg, :din]
  port :rclk => [:fail_data_reg, :clk]
  port [:fail_data_reg, :q] => :fail_data_reg_q
  port :se => [:fail_data_reg, :se]
  port :fail_data_reg_si => [:fail_data_reg, :si]

  instance :fail_control_reg, DffS100, SIZE: 29
  port :fail_control_reg_in => [:fail_control_reg, :din]
  port :rclk => [:fail_control_reg, :clk]
  port [:fail_control_reg, :q] => :fail_control_reg_q
  port :se => [:fail_control_reg, :se]
  port :fail_control_reg_si => [:fail_control_reg, :si]

  instance :ff_beyond_last_fail_d1, DffS0, SIZE: 1
  port :beyond_last_fail => [:ff_beyond_last_fail_d1, :din]
  port :rclk => [:ff_beyond_last_fail_d1, :clk]
  port [:ff_beyond_last_fail_d1, :q] => :beyond_last_fail_d1
  port :se => [:ff_beyond_last_fail_d1, :se]
  port :ff_beyond_last_fail_d1_si => [:ff_beyond_last_fail_d1, :si]

  instance :ff_array_sel3_1, DffS0, SIZE: 1
  port :array_sel3_0 => [:ff_array_sel3_1, :din]
  port :rclk => [:ff_array_sel3_1, :clk]
  port [:ff_array_sel3_1, :q] => :array_sel3_1
  port :se => [:ff_array_sel3_1, :se]
  port :ff_array_sel3_1_si => [:ff_array_sel3_1, :si]

  instance :ff_array_sel3_2, DffS0, SIZE: 1
  port :array_sel3_1 => [:ff_array_sel3_2, :din]
  port :rclk => [:ff_array_sel3_2, :clk]
  port [:ff_array_sel3_2, :q] => :array_sel3_2
  port :se => [:ff_array_sel3_2, :se]
  port :ff_array_sel3_2_si => [:ff_array_sel3_2, :si]

  instance :ff_array_sel3_3, DffS0, SIZE: 1
  port :array_sel3_2 => [:ff_array_sel3_3, :din]
  port :rclk => [:ff_array_sel3_3, :clk]
  port [:ff_array_sel3_3, :q] => :array_sel3_3
  port :se => [:ff_array_sel3_3, :se]
  port :ff_array_sel3_3_si => [:ff_array_sel3_3, :si]

  instance :ff_array_sel3_4, DffS0, SIZE: 1
  port :array_sel3_3 => [:ff_array_sel3_4, :din]
  port :rclk => [:ff_array_sel3_4, :clk]
  port [:ff_array_sel3_4, :q] => :array_sel3_4
  port :se => [:ff_array_sel3_4, :se]
  port :ff_array_sel3_4_si => [:ff_array_sel3_4, :si]

  instance :ff_array_sel3_5, DffS0, SIZE: 1
  port :array_sel3_4 => [:ff_array_sel3_5, :din]
  port :rclk => [:ff_array_sel3_5, :clk]
  port [:ff_array_sel3_5, :q] => :array_sel3_5
  port :se => [:ff_array_sel3_5, :se]
  port :ff_array_sel3_5_si => [:ff_array_sel3_5, :si]

  instance :ff_array_sel3_6, DffS0, SIZE: 1
  port :array_sel3_5 => [:ff_array_sel3_6, :din]
  port :rclk => [:ff_array_sel3_6, :clk]
  port [:ff_array_sel3_6, :q] => :array_sel3_6
  port :se => [:ff_array_sel3_6, :se]
  port :ff_array_sel3_6_si => [:ff_array_sel3_6, :si]

  instance :ff_array_sel3_7, DffS0, SIZE: 1
  port :array_sel3_6 => [:ff_array_sel3_7, :din]
  port :rclk => [:ff_array_sel3_7, :clk]
  port [:ff_array_sel3_7, :q] => :array_sel3_7
  port :se => [:ff_array_sel3_7, :se]
  port :ff_array_sel3_7_si => [:ff_array_sel3_7, :si]

  instance :ff_array_sel3_8, DffS0, SIZE: 1
  port :array_sel3_7 => [:ff_array_sel3_8, :din]
  port :rclk => [:ff_array_sel3_8, :clk]
  port [:ff_array_sel3_8, :q] => :array_sel3_8
  port :se => [:ff_array_sel3_8, :se]
  port :ff_array_sel3_8_si => [:ff_array_sel3_8, :si]

  instance :ff_array_sel3_9, DffS0, SIZE: 1
  port :array_sel3_8 => [:ff_array_sel3_9, :din]
  port :rclk => [:ff_array_sel3_9, :clk]
  port [:ff_array_sel3_9, :q] => :array_sel3_9
  port :se => [:ff_array_sel3_9, :se]
  port :ff_array_sel3_9_si => [:ff_array_sel3_9, :si]

  instance :ff_array_sel3_10, DffS0, SIZE: 1
  port :array_sel3_9 => [:ff_array_sel3_10, :din]
  port :rclk => [:ff_array_sel3_10, :clk]
  port [:ff_array_sel3_10, :q] => :array_sel3_10
  port :se => [:ff_array_sel3_10, :se]
  port :ff_array_sel3_10_si => [:ff_array_sel3_10, :si]

  behavior do
    start_transition <= (config_out[0] & (~config_out[1]))
    reset_engine <= ((start_transition | ((loop | loop_on_address) & mbist_done)) | (~dbb_rst_l))
    run <= (config_out[1] & (~engine_done))
    bisi <= config_out[2]
    userdata_mode <= config_out[3]
    loop <= config_out[4]
    stop_on_fail <= config_out[5]
    stop_on_next_fail <= config_out[6]
    loop_on_address <= config_out[7]
    userdata_in <= userdata_out
    useradd_in <= useradd_out
    address_lsb <= mux(l2data_sel, control_out[0], lit(1, width: 1))
    _address_1 = mux(l2vuad_sel, cat(lit(63, width: 6), control_out[13], control_out[12..3], address_lsb), cat(control_out[19..13], control_out[12..3], address_lsb))
    _address_2 = mux(l2tag_sel, cat(lit(7, width: 3), control_out[16..13], control_out[12..3], address_lsb), _address_1)
    address <= mux((loop_on_address & l2data_sel), cat(lit(0x3fff, width: 14), control_out[5..3], address_lsb), mux(loop_on_address, cat(lit(0x1fff, width: 13), control_out[6..3], address_lsb), _address_2))
    msb <= control_out[28]
    array_sel <= mux(loop_on_address, cat(lit(1, width: 1), control_out[26]), control_out[27..26])
    data_control <= mux(userdata_mode, lit(3, width: 2), control_out[25..24])
    address_mix <= mux(loop_on_address, lit(1, width: 1), control_out[23])
    march_element <= control_out[22..20]
    read_write_control <= mux(four_cycle_march, control_out[2..1], cat(lit(1, width: 1), control_out[1]))
    qual_control_out <= cat(
      msb, array_sel, data_control, address_mix, march_element, address[17..1], read_write_control,
      address[0]
    )
    full_12_to_0 <= ((control_out[12..0] == lit(0x1fff, width: 13)) | ((control_out[12..1] == lit(0xfff, width: 12)) & (~l2data_sel)))
    full_19_to_17 <= (control_out[19..17] == lit(7, width: 3))
    full_16_to_13 <= (control_out[16..13] == lit(15, width: 4))
    way_up_overflow <= ((~l2vuad_sel) & ((full_12_to_0 & upaddress_march) & (control_out[16..13] == lit(11, width: 4))))
    _way_down_overflow_3 = ((((march_element == lit(2, width: 3)) | (march_element == lit(6, width: 3))) & way_up_overflow) & (control_out[19..17] == lit(7, width: 3)))
    _way_down_overflow_4 = ((((march_element == lit(3, width: 3)) | (march_element == lit(4, width: 3))) & full_12_to_0) & full_19_to_17)
    _way_down_overflow_5 = ((((~upaddress_march) & full_12_to_0) & full_16_to_13) & (control_out[19..17] != lit(7, width: 3)))
    way_down_overflow <= ((~l2vuad_sel) & ((_way_down_overflow_3 | (_way_down_overflow_4 & full_16_to_13)) | _way_down_overflow_5))
    increment_count <= ((way_up_overflow | way_down_overflow) | ((full_19_to_17 & full_16_to_13) & full_12_to_0))
    qual_control_out_plus1 <= (qual_control_out[16..0] + lit(1, width: 17)).resize(17)
    control_in <= mux(reset_engine, lit(0, width: 29), mux((~run), qual_control_out, new_control_in))
    array_write <= mux((~run), lit(0, width: 1), mux(four_cycle_march, (read_write_control[1] ^ read_write_control[0]), read_write_control[0]))
    array_read <= (((~array_write) & run) & (~initialize))
    engine_done <= ((((stop_on_fail & fail) | (stop_on_next_fail & fail)) | (bisi & march_element[0])) | array_sel3_0)
    mbist_done <= ((((stop_on_fail & fail) | (stop_on_next_fail & fail)) | (bisi & march_element[0])) | array_sel3_10)
    mbist_write_data_in <= mux(true_data, data_pattern, (~data_pattern))
    second_time_through <= ((~loop_on_address) & address_mix)
    initialize <= ((march_element == lit(0, width: 3)) & (~second_time_through))
    four_cycle_march <= ((march_element == lit(6, width: 3)) | (march_element == lit(7, width: 3)))
    _upaddress_march_6 = (((march_element == lit(0, width: 3)) | (march_element == lit(1, width: 3))) | (march_element == lit(2, width: 3)))
    upaddress_march <= (_upaddress_march_6 | (march_element == lit(6, width: 3)))
    true_data <= mux(four_cycle_march, (read_write_control[1] ^ (~march_element[0])), (read_write_control[0] ^ (~march_element[0])))
    _data_pattern_7 = case_expr(data_control, {
      0 => lit(170, width: 8),
      1 => lit(153, width: 8),
      2 => lit(204, width: 8)
    }, default: lit(0, width: 8), width: 8)
    data_pattern <= mux(userdata_mode, userdata_out, mux(bisi, lit(255, width: 8), _data_pattern_7))
    qual_array_sel <= mux(loop_on_address, useradd_out[15..14], array_sel)
    l2data_sel <= (qual_array_sel == lit(0, width: 2))
    l2tag_sel <= (qual_array_sel == lit(1, width: 2))
    l2vuad_sel <= (qual_array_sel == lit(2, width: 2))
    mbist_l2data_word_in <= mux(loop_on_address, cat(array_address_0_0, useradd_out[13..11]), cat(array_address_0_0, mux(upaddress_march, address[17..1], (~address[17..1]))[16..14]))
    mbist_l2data_way_in <= mux(loop_on_address, useradd_out[10..7], mux(upaddress_march, address[17..1], (~address[17..1]))[13..10])
    mbist_l2data_index_in <= mux(loop_on_address, cat(useradd_out[6..0], mux(upaddress_march, address[17..1], (~address[17..1]))[2..0]), mux(upaddress_march, address[17..1], (~address[17..1]))[9..0])
    mbist_l2tag_way_in <= mux(loop_on_address, useradd_out[9..6], mux(upaddress_march, address[17..1], (~address[17..1]))[13..10])
    mbist_l2tag_index_in <= mux(loop_on_address, cat(useradd_out[5..0], mux(upaddress_march, address[17..1], (~address[17..1]))[3..0]), mux(upaddress_march, address[17..1], (~address[17..1]))[9..0])
    mbist_l2vuad_vd_in <= mux(loop_on_address, useradd_out[6], mux(upaddress_march, address[17..1], (~address[17..1]))[10])
    mbist_l2vuad_index_in <= mux(loop_on_address, cat(useradd_out[5..0], mux(upaddress_march, address[17..1], (~address[17..1]))[3..0]), mux(upaddress_march, address[17..1], (~address[17..1]))[9..0])
    mbist_l2data_read_in <= (l2data_sel & array_read)
    mbist_l2data_write_in <= ((l2data_sel | bisi) & array_write)
    mbist_l2tag_read_in <= (l2tag_sel & array_read)
    mbist_l2tag_write_in <= ((l2tag_sel | bisi) & array_write)
    mbist_l2vuad_read_in <= (l2vuad_sel & array_read)
    mbist_l2vuad_write_in <= ((l2vuad_sel | bisi) & array_write)
    mbist_arb_l2d_write_in <= mbist_l2data_write_in
    mbist_arb_l2d_en_in <= (mbist_l2data_read_in | mbist_arb_l2d_write_in)
    l2data_address <= cat(mbist_l2data_word_in, mbist_l2data_way_in, mbist_l2data_index_in)
    l2tag_address <= cat(mbist_l2tag_way_in, mbist_l2tag_index_in)
    l2vuad_address <= cat(mbist_l2vuad_vd_in, mbist_l2vuad_index_in)
    _add_pipe_in_8 = mux(l2tag_sel, cat(lit(0, width: 4), l2tag_address), mux(l2vuad_sel, cat(lit(0, width: 7), l2vuad_address), lit(0, width: 18)))
    add_pipe_in <= mux(l2data_sel, l2data_address, _add_pipe_in_8)
    l2data_read_pipe_in <= mux(reset_engine, lit(0, width: 8), cat(mbist_l2data_read_in, l2data_read_pipe_out[7..1]))
    l2data_piped_read <= l2data_read_pipe_out[0]
    l2tag_read_pipe_in <= mux(reset_engine, lit(0, width: 5), cat(mbist_l2tag_read_in, l2tag_read_pipe_out[4..1]))
    l2tag_piped_read <= l2tag_read_pipe_out[0]
    l2vuad_read_pipe_in <= mux(reset_engine, lit(0, width: 10), cat(mbist_l2vuad_read_in, l2vuad_read_pipe_out[9..1]))
    l2vuad_piped_read <= l2vuad_read_pipe_out[0]
    mbist_write_data <= data_pipe_out1
    l2data_piped_data <= data_pipe_out8
    l2tag_piped_data <= data_pipe_out5
    l2vuad_piped_data <= data_pipe_out10
    mbist_l2data_word <= add_pipe_out1[17..14]
    mbist_l2data_way <= add_pipe_out1[13..10]
    mbist_l2data_index <= add_pipe_out1[9..0]
    mbist_l2tag_way <= add_pipe_out1[13..10]
    mbist_l2tag_index <= add_pipe_out1[9..0]
    mbist_l2vuad_vd <= add_pipe_out1[10]
    mbist_l2vuad_index <= add_pipe_out1[9..0]
    l2data_piped_address <= add_pipe_out8
    l2tag_piped_address <= add_pipe_out5[13..0]
    l2vuad_piped_address <= add_pipe_out9
    _compare_data_9 = mux(l2tag_piped_read, cat(lit(0, width: 11), mbist_l2tag_data_in), mux(l2vuad_piped_read, cat(lit(0, width: 13), mbist_l2vuad_data_in), lit(0, width: 39)))
    compare_data <= mux(l2data_piped_read, mbist_l2data_data, _compare_data_9)
    mismatch <= (expect_data != compare_data)
    _expect_data_10 = mux(l2vuad_piped_read, cat(lit(0, width: 13), l2vuad_piped_data[1..0], l2vuad_piped_data.replicate(3)), lit(0, width: 39))
    _expect_data_11 = mux(l2tag_piped_read, cat(lit(0, width: 11), l2tag_piped_data[3..0], l2tag_piped_data.replicate(3)), _expect_data_10)
    expect_data <= mux(l2data_piped_read, cat(l2data_piped_data[6..0], l2data_piped_data.replicate(4)), _expect_data_11)
    l2data_fail_p <= (l2data_piped_read & mismatch)
    l2tag_fail_p <= (l2tag_piped_read & mismatch)
    l2vuad_fail_p <= (l2vuad_piped_read & mismatch)
    fail_reg_in <= mux(reset_engine, lit(0, width: 3), (cat(qual_l2data_fail, qual_l2tag_fail, qual_l2vuad_fail) | fail_reg_out))
    qual_l2data_fail <= (((~stop_on_next_fail) | (stop_on_next_fail & beyond_last_fail_d1)) & l2data_fail)
    qual_l2tag_fail <= (((~stop_on_next_fail) | (stop_on_next_fail & beyond_last_fail_d1)) & l2tag_fail)
    qual_l2vuad_fail <= (((~stop_on_next_fail) | (stop_on_next_fail & beyond_last_fail_d1)) & l2vuad_fail)
    qual_fail <= ((qual_l2data_fail | qual_l2tag_fail) | qual_l2vuad_fail)
    mbist_l2data_fail <= fail_reg_out[2]
    mbist_l2tag_fail <= fail_reg_out[1]
    mbist_l2vuad_fail <= fail_reg_out[0]
    fail <= reduce_or(fail_reg_out)
    _fail_add_reg_in_12 = mux(qual_l2tag_fail, cat(lit(0, width: 4), l2tag_piped_address), mux(qual_l2vuad_fail, cat(lit(0, width: 7), l2vuad_piped_address), fail_add_reg_out))
    fail_add_reg_in <= mux(reset_engine, lit(0, width: 18), mux(qual_l2data_fail, l2data_piped_address, _fail_add_reg_in_12))
    fail_data_reg_in <= mux(reset_engine, lit(0, width: 39), mux(qual_fail, compare_data, fail_data_reg_out))
    fail_control_reg_in <= mux((reset_engine & (~mbist_stop_on_next_fail)), lit(0, width: 29), mux(qual_fail, qual_control_out, fail_control_reg_out))
    beyond_last_fail <= qual_control_out.uge(fail_control_reg_out)
    array_sel3_0 <= reduce_and(array_sel)
    reset_flop_si <= lit(0, width: 1)
    config_out <= config_reg_q
    config_reg_si <= lit(0, width: 8)
    userdata_out <= userdata_reg_q
    userdata_reg_si <= lit(0, width: 8)
    useradd_out <= user_address_reg_q
    user_address_reg_si <= lit(0, width: 16)
    control_out <= control_reg_q
    control_reg_si <= lit(0, width: 29)
    ff_mbist_l2data_write_si <= lit(0, width: 1)
    ff_mbist_arb_l2d_write_si <= lit(0, width: 1)
    ff_mbist_arb_l2d_en_si <= lit(0, width: 1)
    ff_mbist_l2d_en_si <= lit(0, width: 1)
    ff_mbist_l2tag_read_si <= lit(0, width: 1)
    ff_mbist_l2tag_write_si <= lit(0, width: 1)
    ff_mbist_arbctl_l2t_write_si <= lit(0, width: 1)
    ff_mbist_l2vuad_read_si <= lit(0, width: 1)
    ff_mbist_l2vuad_write_si <= lit(0, width: 1)
    l2data_read_pipe_out <= l2data_read_pipe_reg_q
    l2data_read_pipe_reg_si <= lit(0, width: 8)
    l2tag_read_pipe_out <= l2tag_read_pipe_reg_q
    l2tag_read_pipe_reg_si <= lit(0, width: 5)
    l2vuad_read_pipe_out <= l2vuad_read_pipe_reg_q
    l2vuad_read_pipe_reg_si <= lit(0, width: 10)
    data_pipe_out1 <= data_pipe_reg1_q
    data_pipe_reg1_si <= lit(0, width: 8)
    data_pipe_out2 <= data_pipe_reg2_q
    data_pipe_reg2_si <= lit(0, width: 8)
    data_pipe_out3 <= data_pipe_reg3_q
    data_pipe_reg3_si <= lit(0, width: 8)
    data_pipe_out4 <= data_pipe_reg4_q
    data_pipe_reg4_si <= lit(0, width: 8)
    data_pipe_out5 <= data_pipe_reg5_q
    data_pipe_reg5_si <= lit(0, width: 8)
    data_pipe_out6 <= data_pipe_reg6_q
    data_pipe_reg6_si <= lit(0, width: 8)
    data_pipe_out7 <= data_pipe_reg7_q
    data_pipe_reg7_si <= lit(0, width: 8)
    data_pipe_out8 <= data_pipe_reg8_q
    data_pipe_reg8_si <= lit(0, width: 8)
    data_pipe_out9 <= data_pipe_reg9_q
    data_pipe_reg9_si <= lit(0, width: 8)
    data_pipe_out10 <= data_pipe_reg10_q
    data_pipe_reg10_si <= lit(0, width: 8)
    add_pipe_out1 <= add_pipe_reg1_q
    add_pipe_reg1_si <= lit(0, width: 18)
    add_pipe_out2 <= add_pipe_reg2_q
    add_pipe_reg2_si <= lit(0, width: 18)
    add_pipe_out3 <= add_pipe_reg3_q
    add_pipe_reg3_si <= lit(0, width: 18)
    add_pipe_out4 <= add_pipe_reg4_q
    add_pipe_reg4_si <= lit(0, width: 18)
    add_pipe_out5 <= add_pipe_reg5_q
    add_pipe_reg5_si <= lit(0, width: 18)
    add_pipe_out6 <= add_pipe_reg6_q
    add_pipe_reg6_si <= lit(0, width: 18)
    add_pipe_out7 <= add_pipe_reg7_q
    add_pipe_reg7_si <= lit(0, width: 18)
    add_pipe_out8 <= add_pipe_reg8_q
    add_pipe_reg8_si <= lit(0, width: 18)
    add_pipe_reg9_din <= add_pipe_out8[10..0]
    add_pipe_out9 <= add_pipe_reg9_q
    add_pipe_reg9_si <= lit(0, width: 11)
    mbist_l2data_data <= ff_mbist_l2data_data_q
    ff_mbist_l2data_data_si <= lit(0, width: 39)
    ff_l2vuad_fail_si <= lit(0, width: 1)
    ff_l2tag_fail_si <= lit(0, width: 1)
    ff_l2data_fail_si <= lit(0, width: 1)
    fail_reg_out <= fail_reg_q
    fail_reg_si <= lit(0, width: 3)
    fail_add_reg_out <= fail_add_reg_q
    fail_add_reg_si <= lit(0, width: 18)
    fail_data_reg_out <= fail_data_reg_q
    fail_data_reg_si <= lit(0, width: 39)
    fail_control_reg_out <= fail_control_reg_q
    fail_control_reg_si <= lit(0, width: 29)
    ff_beyond_last_fail_d1_si <= lit(0, width: 1)
    ff_array_sel3_1_si <= lit(0, width: 1)
    ff_array_sel3_2_si <= lit(0, width: 1)
    ff_array_sel3_3_si <= lit(0, width: 1)
    ff_array_sel3_4_si <= lit(0, width: 1)
    ff_array_sel3_5_si <= lit(0, width: 1)
    ff_array_sel3_6_si <= lit(0, width: 1)
    ff_array_sel3_7_si <= lit(0, width: 1)
    ff_array_sel3_8_si <= lit(0, width: 1)
    ff_array_sel3_9_si <= lit(0, width: 1)
    ff_array_sel3_10_si <= lit(0, width: 1)
    config_in_1_1 <= config_out[0]
    config_in_2_2 <= mux(start_transition, mbist_bisi_mode, config_out[2])
    config_in_3_3 <= mux(start_transition, mbist_userdata_mode, config_out[3])
    config_in_4_4 <= mux(start_transition, mbist_loop_mode, config_out[4])
    config_in_5_5 <= mux(start_transition, mbist_stop_on_fail, config_out[5])
    config_in_6_6 <= mux(start_transition, mbist_stop_on_next_fail, config_out[6])
    config_in_7_7 <= mux(start_transition, mbist_loop_on_address, config_out[7])
    config_in <= cat(
      config_in_7_7, config_in_6_6, config_in_5_5, config_in_4_4, config_in_3_3, config_in_2_2,
      config_in_1_1, mbist_start
    )
    new_control_in_12_0 <= qual_control_out_plus1[12..0]
    new_control_in_16_13 <= mux(way_down_overflow, lit(4, width: 4), mux(way_up_overflow, lit(0, width: 4), qual_control_out_plus1[16..13]))
    new_control_in_28_17 <= mux(increment_count, (qual_control_out[28..17] + lit(1, width: 12)).resize(12), qual_control_out[28..17])
    new_control_in <= cat(new_control_in_28_17, new_control_in_16_13, new_control_in_12_0)
    array_address_0_0 <= address[0]
    array_address_17_1 <= mux(upaddress_march, address[17..1], (~address[17..1]))
    array_address <= cat(array_address_17_1, array_address_0_0)
    dec_lo_way_sel_c1_0_0 <= (mbist_l2tag_way[1..0] == lit(0, width: 2))
    dec_lo_way_sel_c1_1_1 <= (mbist_l2tag_way[1..0] == lit(1, width: 2))
    dec_lo_way_sel_c1_2_2 <= (mbist_l2tag_way[1..0] == lit(2, width: 2))
    dec_lo_way_sel_c1_3_3 <= (mbist_l2tag_way[1..0] == lit(3, width: 2))
    dec_lo_way_sel_c1 <= cat(dec_lo_way_sel_c1_3_3, dec_lo_way_sel_c1_2_2, dec_lo_way_sel_c1_1_1, dec_lo_way_sel_c1_0_0)
    dec_hi_way_sel_c1_0_0 <= (mbist_l2tag_way[3..2] == lit(0, width: 2))
    dec_hi_way_sel_c1_1_1 <= (mbist_l2tag_way[3..2] == lit(1, width: 2))
    dec_hi_way_sel_c1_2_2 <= (mbist_l2tag_way[3..2] == lit(2, width: 2))
    dec_hi_way_sel_c1 <= cat(dec_hi_way_sel_c1_2_2, dec_hi_way_sel_c1_1_1, dec_hi_way_sel_c1_0_0)
    mbist_l2tag_dec_way_0_0 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_0_0)
    mbist_l2tag_dec_way_1_1 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_1_1)
    mbist_l2tag_dec_way_2_2 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_2_2)
    mbist_l2tag_dec_way_3_3 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_3_3)
    mbist_l2tag_dec_way_4_4 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_0_0)
    mbist_l2tag_dec_way_5_5 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_1_1)
    mbist_l2tag_dec_way_6_6 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_2_2)
    mbist_l2tag_dec_way_7_7 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_3_3)
    mbist_l2tag_dec_way_8_8 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_0_0)
    mbist_l2tag_dec_way_9_9 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_1_1)
    mbist_l2tag_dec_way_10_10 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_2_2)
    mbist_l2tag_dec_way_11_11 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_3_3)
    mbist_l2tag_dec_way <= cat(
      mbist_l2tag_dec_way_11_11, mbist_l2tag_dec_way_10_10, mbist_l2tag_dec_way_9_9,
      mbist_l2tag_dec_way_8_8, mbist_l2tag_dec_way_7_7, mbist_l2tag_dec_way_6_6,
      mbist_l2tag_dec_way_5_5, mbist_l2tag_dec_way_4_4, mbist_l2tag_dec_way_3_3,
      mbist_l2tag_dec_way_2_2, mbist_l2tag_dec_way_1_1, mbist_l2tag_dec_way_0_0
    )
    so <= lit(0, width: 1)
  end
end

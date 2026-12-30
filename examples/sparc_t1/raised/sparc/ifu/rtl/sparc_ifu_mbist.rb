# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_mbist.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_mbist.v:30 (fixed configuration)
class SparcIfuMbist < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_mbist"
  end

  output :mbist_dcache_read
  output :mbist_dcache_write
  output :mbist_dcache_word
  output :mbist_dcache_index, width: 7
  output :mbist_dcache_way, width: 2
  output :mbist_icache_read
  output :mbist_icache_write
  output :mbist_icache_index, width: 8
  output :mbist_icache_word
  output :mbist_icache_way, width: 2
  output :mbist_icache_wdata, width: 8
  output :mbist_dcache_wdata, width: 8
  output :mbist_done
  output :mbist_dcache_fail
  output :mbist_icache_fail
  input :rclk
  input :mbist_start
  output :mbist_ifq_run_bist
  input :mbist_userdata_mode
  input :mbist_bisi_mode
  input :mbist_loop_mode
  input :mbist_loop_on_address
  input :mbist_stop_on_fail
  input :mbist_stop_on_next_fail
  input :mbist_dcache_data_in, width: 72
  input :mbist_icache_data_in, width: 68
  input :grst_l
  input :arst_l
  input :mbist_si
  output :mbist_so
  input :mbist_se

  wire :config_in, width: 8
  wire :config_out, width: 8
  wire :start_transition
  wire :reset_engine
  wire :loop
  wire :run
  wire :bisi
  wire :userdata_mode
  wire :stop_on_fail
  wire :stop_on_next_fail
  wire :loop_on_address
  wire :userdata_in, width: 8
  wire :userdata_out, width: 8
  wire :useradd_in, width: 7
  wire :useradd_out, width: 7
  wire :control_in, width: 21
  wire :control_out, width: 21
  wire :msb
  wire :array_sel
  wire :data_control, width: 2
  wire :address_mix
  wire :march_element, width: 3
  wire :array_address, width: 10
  wire :dcache_sel
  wire :read_write_control, width: 2
  wire :qual_control_out, width: 21
  wire :four_cycle_march
  wire :add, width: 10
  wire :upaddress_march
  wire :mbist_address, width: 11
  wire :array_write
  wire :array_read
  wire :initialize
  wire :fail
  wire :true_data
  wire :data_pattern, width: 8
  wire :second_time_through
  wire :icache_sel
  wire :dc_read_pipe_out1
  wire :dc_read_pipe_out2
  wire :dcache_piped_read
  wire :ic_read_pipe_out1
  wire :ic_read_pipe_out2
  wire :icache_piped_read
  wire :data_pipe_out1, width: 8
  wire :data_pipe_out2, width: 8
  wire :add_pipe_out1, width: 11
  wire :add_pipe_out2, width: 11
  wire :dcache_piped_address, width: 10
  wire :icache_piped_address, width: 11
  wire :fail_reg_in, width: 2
  wire :fail_reg_out, width: 2
  wire :qual_dcache_fail
  wire :qual_icache_fail
  wire :beyond_last_fail
  wire :dcache_fail
  wire :icache_fail
  wire :mismatch
  wire :mbist_word_sel
  wire :expect_data, width: 72
  wire :compare_data, width: 72
  wire :qual_fail
  wire :dcache_data_sel
  wire :fail_add_reg_in, width: 11
  wire :fail_add_reg_out, width: 11
  wire :fail_data_reg_in, width: 72
  wire :fail_data_reg_out, width: 72
  wire :fail_control_reg_in, width: 21
  wire :fail_control_reg_out, width: 21
  wire :mbist_icache_read_bf
  wire :mbist_icache_write_bf
  wire :compare_data_bf, width: 72
  wire :msb_rst
  wire :msb_d1_rst
  wire :msb_d2_rst
  wire :msb_d3_rst
  wire :mbist_done_int
  wire :msb_d1
  wire :msb_d2
  wire :msb_d3
  wire :msb_d4
  wire :mbist_reset_l
  wire :mbist_reset
  wire :add_data_int, width: 2
  wire :add_data, width: 21
  wire :mbist_address_bf, width: 10
  wire :mbist_write_data_bf, width: 8
  wire :dc_read_pipe_out3
  wire :dc_read_pipe_out4
  wire :ic_read_pipe_out3
  wire :ic_read_pipe_out4
  wire :dc_read_pipe_out1_bf
  wire :dc_read_pipe_out2_bf
  wire :dc_read_pipe_out3_bf
  wire :ic_read_pipe_out1_bf
  wire :ic_read_pipe_out2_bf
  wire :ic_read_pipe_out3_bf
  wire :data_pipe_out3, width: 8
  wire :data_pipe_out4, width: 8
  wire :add_pipe_out3, width: 11
  wire :add_pipe_out4, width: 11
  wire :mbist_word_sel_bf
  wire :rstff_si
  wire :config_reg_q, width: 8
  wire :config_reg_si, width: 8
  wire :userdata_reg_q, width: 8
  wire :userdata_reg_si, width: 8
  wire :user_address_reg_q, width: 7
  wire :user_address_reg_si, width: 7
  wire :control_reg_q, width: 21
  wire :control_reg_si, width: 21
  wire :msb_d1_inst_si
  wire :msb_d2_inst_si
  wire :msb_d3_inst_si
  wire :msb_d4_inst_si
  wire :dc_read_pipe_reg1_si
  wire :dc_read_pipe_reg2_si
  wire :dc_read_pipe_reg3_si
  wire :dc_read_pipe_reg4_si
  wire :ic_read_pipe_reg1_si
  wire :ic_read_pipe_reg2_si
  wire :ic_read_pipe_reg3_si
  wire :ic_read_pipe_reg4_si
  wire :ic_write_pipe_reg1_si
  wire :data_pipe_reg1_q, width: 8
  wire :data_pipe_reg1_si, width: 8
  wire :data_pipe_reg2_q, width: 8
  wire :data_pipe_reg2_si, width: 8
  wire :data_pipe_reg3_q, width: 8
  wire :data_pipe_reg3_si, width: 8
  wire :data_pipe_reg4_q, width: 8
  wire :data_pipe_reg4_si, width: 8
  wire :add_pipe_reg1_din, width: 11
  wire :add_pipe_reg1_q, width: 11
  wire :add_pipe_reg1_si, width: 11
  wire :add_pipe_reg2_q, width: 11
  wire :add_pipe_reg2_si, width: 11
  wire :add_pipe_reg3_q, width: 11
  wire :add_pipe_reg3_si, width: 11
  wire :add_pipe_reg4_q, width: 11
  wire :add_pipe_reg4_si, width: 11
  wire :fail_reg_q, width: 2
  wire :fail_reg_si, width: 2
  wire :compare_data_inst_q, width: 72
  wire :compare_data_inst_si, width: 72
  wire :fail_add_reg_q, width: 11
  wire :fail_add_reg_si, width: 11
  wire :fail_data_reg_q, width: 72
  wire :fail_data_reg_si, width: 72
  wire :fail_control_reg_inst_q, width: 21
  wire :fail_control_reg_inst_si, width: 21
  wire :config_in_1_1
  wire :config_in_2_2
  wire :config_in_3_3
  wire :config_in_4_4
  wire :config_in_5_5
  wire :config_in_6_6
  wire :config_in_7_7

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :rclk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :mbist_reset_l
  port :mbist_se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :config_reg, DffS99, SIZE: 8
  port :config_in => [:config_reg, :din]
  port :rclk => [:config_reg, :clk]
  port [:config_reg, :q] => :config_reg_q
  port :mbist_se => [:config_reg, :se]
  port :config_reg_si => [:config_reg, :si]

  instance :userdata_reg, DffS99, SIZE: 8
  port :userdata_in => [:userdata_reg, :din]
  port :rclk => [:userdata_reg, :clk]
  port [:userdata_reg, :q] => :userdata_reg_q
  port :mbist_se => [:userdata_reg, :se]
  port :userdata_reg_si => [:userdata_reg, :si]

  instance :user_address_reg, DffS120, SIZE: 7
  port :useradd_in => [:user_address_reg, :din]
  port :rclk => [:user_address_reg, :clk]
  port [:user_address_reg, :q] => :user_address_reg_q
  port :mbist_se => [:user_address_reg, :se]
  port :user_address_reg_si => [:user_address_reg, :si]

  instance :control_reg, DffS288, SIZE: 21
  port :control_in => [:control_reg, :din]
  port :rclk => [:control_reg, :clk]
  port [:control_reg, :q] => :control_reg_q
  port :mbist_se => [:control_reg, :se]
  port :control_reg_si => [:control_reg, :si]

  instance :msb_d1_inst, DffS0, SIZE: 1
  port :msb_rst => [:msb_d1_inst, :din]
  port :rclk => [:msb_d1_inst, :clk]
  port [:msb_d1_inst, :q] => :msb_d1
  port :mbist_se => [:msb_d1_inst, :se]
  port :msb_d1_inst_si => [:msb_d1_inst, :si]

  instance :msb_d2_inst, DffS0, SIZE: 1
  port :msb_d1_rst => [:msb_d2_inst, :din]
  port :rclk => [:msb_d2_inst, :clk]
  port [:msb_d2_inst, :q] => :msb_d2
  port :mbist_se => [:msb_d2_inst, :se]
  port :msb_d2_inst_si => [:msb_d2_inst, :si]

  instance :msb_d3_inst, DffS0, SIZE: 1
  port :msb_d2_rst => [:msb_d3_inst, :din]
  port :rclk => [:msb_d3_inst, :clk]
  port [:msb_d3_inst, :q] => :msb_d3
  port :mbist_se => [:msb_d3_inst, :se]
  port :msb_d3_inst_si => [:msb_d3_inst, :si]

  instance :msb_d4_inst, DffS0, SIZE: 1
  port :msb_d3_rst => [:msb_d4_inst, :din]
  port :rclk => [:msb_d4_inst, :clk]
  port [:msb_d4_inst, :q] => :msb_d4
  port :mbist_se => [:msb_d4_inst, :se]
  port :msb_d4_inst_si => [:msb_d4_inst, :si]

  instance :dc_read_pipe_reg1, DffS0, SIZE: 1
  port :mbist_dcache_read => [:dc_read_pipe_reg1, :din]
  port :rclk => [:dc_read_pipe_reg1, :clk]
  port [:dc_read_pipe_reg1, :q] => :dc_read_pipe_out1
  port :mbist_se => [:dc_read_pipe_reg1, :se]
  port :dc_read_pipe_reg1_si => [:dc_read_pipe_reg1, :si]

  instance :dc_read_pipe_reg2, DffS0, SIZE: 1
  port :dc_read_pipe_out1_bf => [:dc_read_pipe_reg2, :din]
  port :rclk => [:dc_read_pipe_reg2, :clk]
  port [:dc_read_pipe_reg2, :q] => :dc_read_pipe_out2
  port :mbist_se => [:dc_read_pipe_reg2, :se]
  port :dc_read_pipe_reg2_si => [:dc_read_pipe_reg2, :si]

  instance :dc_read_pipe_reg3, DffS0, SIZE: 1
  port :dc_read_pipe_out2_bf => [:dc_read_pipe_reg3, :din]
  port :rclk => [:dc_read_pipe_reg3, :clk]
  port [:dc_read_pipe_reg3, :q] => :dc_read_pipe_out3
  port :mbist_se => [:dc_read_pipe_reg3, :se]
  port :dc_read_pipe_reg3_si => [:dc_read_pipe_reg3, :si]

  instance :dc_read_pipe_reg4, DffS0, SIZE: 1
  port :dc_read_pipe_out3_bf => [:dc_read_pipe_reg4, :din]
  port :rclk => [:dc_read_pipe_reg4, :clk]
  port [:dc_read_pipe_reg4, :q] => :dc_read_pipe_out4
  port :mbist_se => [:dc_read_pipe_reg4, :se]
  port :dc_read_pipe_reg4_si => [:dc_read_pipe_reg4, :si]

  instance :ic_read_pipe_reg1, DffS0, SIZE: 1
  port :mbist_icache_read_bf => [:ic_read_pipe_reg1, :din]
  port :rclk => [:ic_read_pipe_reg1, :clk]
  port [:ic_read_pipe_reg1, :q] => :ic_read_pipe_out1
  port :mbist_se => [:ic_read_pipe_reg1, :se]
  port :ic_read_pipe_reg1_si => [:ic_read_pipe_reg1, :si]

  instance :ic_read_pipe_reg2, DffS0, SIZE: 1
  port :ic_read_pipe_out1_bf => [:ic_read_pipe_reg2, :din]
  port :rclk => [:ic_read_pipe_reg2, :clk]
  port [:ic_read_pipe_reg2, :q] => :ic_read_pipe_out2
  port :mbist_se => [:ic_read_pipe_reg2, :se]
  port :ic_read_pipe_reg2_si => [:ic_read_pipe_reg2, :si]

  instance :ic_read_pipe_reg3, DffS0, SIZE: 1
  port :ic_read_pipe_out2_bf => [:ic_read_pipe_reg3, :din]
  port :rclk => [:ic_read_pipe_reg3, :clk]
  port [:ic_read_pipe_reg3, :q] => :ic_read_pipe_out3
  port :mbist_se => [:ic_read_pipe_reg3, :se]
  port :ic_read_pipe_reg3_si => [:ic_read_pipe_reg3, :si]

  instance :ic_read_pipe_reg4, DffS0, SIZE: 1
  port :ic_read_pipe_out3_bf => [:ic_read_pipe_reg4, :din]
  port :rclk => [:ic_read_pipe_reg4, :clk]
  port [:ic_read_pipe_reg4, :q] => :ic_read_pipe_out4
  port :mbist_se => [:ic_read_pipe_reg4, :se]
  port :ic_read_pipe_reg4_si => [:ic_read_pipe_reg4, :si]

  instance :ic_write_pipe_reg1, DffS0, SIZE: 1
  port :mbist_icache_write_bf => [:ic_write_pipe_reg1, :din]
  port :rclk => [:ic_write_pipe_reg1, :clk]
  port [:ic_write_pipe_reg1, :q] => :mbist_icache_write
  port :mbist_se => [:ic_write_pipe_reg1, :se]
  port :ic_write_pipe_reg1_si => [:ic_write_pipe_reg1, :si]

  instance :data_pipe_reg1, DffS99, SIZE: 8
  port :mbist_write_data_bf => [:data_pipe_reg1, :din]
  port :rclk => [:data_pipe_reg1, :clk]
  port [:data_pipe_reg1, :q] => :data_pipe_reg1_q
  port :mbist_se => [:data_pipe_reg1, :se]
  port :data_pipe_reg1_si => [:data_pipe_reg1, :si]

  instance :data_pipe_reg2, DffS99, SIZE: 8
  port :data_pipe_out1 => [:data_pipe_reg2, :din]
  port :rclk => [:data_pipe_reg2, :clk]
  port [:data_pipe_reg2, :q] => :data_pipe_reg2_q
  port :mbist_se => [:data_pipe_reg2, :se]
  port :data_pipe_reg2_si => [:data_pipe_reg2, :si]

  instance :data_pipe_reg3, DffS99, SIZE: 8
  port :data_pipe_out2 => [:data_pipe_reg3, :din]
  port :rclk => [:data_pipe_reg3, :clk]
  port [:data_pipe_reg3, :q] => :data_pipe_reg3_q
  port :mbist_se => [:data_pipe_reg3, :se]
  port :data_pipe_reg3_si => [:data_pipe_reg3, :si]

  instance :data_pipe_reg4, DffS99, SIZE: 8
  port :data_pipe_out3 => [:data_pipe_reg4, :din]
  port :rclk => [:data_pipe_reg4, :clk]
  port [:data_pipe_reg4, :q] => :data_pipe_reg4_q
  port :mbist_se => [:data_pipe_reg4, :se]
  port :data_pipe_reg4_si => [:data_pipe_reg4, :si]

  instance :add_pipe_reg1, DffS103, SIZE: 11
  port :add_pipe_reg1_din => [:add_pipe_reg1, :din]
  port :rclk => [:add_pipe_reg1, :clk]
  port [:add_pipe_reg1, :q] => :add_pipe_reg1_q
  port :mbist_se => [:add_pipe_reg1, :se]
  port :add_pipe_reg1_si => [:add_pipe_reg1, :si]

  instance :add_pipe_reg2, DffS103, SIZE: 11
  port :add_pipe_out1 => [:add_pipe_reg2, :din]
  port :rclk => [:add_pipe_reg2, :clk]
  port [:add_pipe_reg2, :q] => :add_pipe_reg2_q
  port :mbist_se => [:add_pipe_reg2, :se]
  port :add_pipe_reg2_si => [:add_pipe_reg2, :si]

  instance :add_pipe_reg3, DffS103, SIZE: 11
  port :add_pipe_out2 => [:add_pipe_reg3, :din]
  port :rclk => [:add_pipe_reg3, :clk]
  port [:add_pipe_reg3, :q] => :add_pipe_reg3_q
  port :mbist_se => [:add_pipe_reg3, :se]
  port :add_pipe_reg3_si => [:add_pipe_reg3, :si]

  instance :add_pipe_reg4, DffS103, SIZE: 11
  port :add_pipe_out3 => [:add_pipe_reg4, :din]
  port :rclk => [:add_pipe_reg4, :clk]
  port [:add_pipe_reg4, :q] => :add_pipe_reg4_q
  port :mbist_se => [:add_pipe_reg4, :se]
  port :add_pipe_reg4_si => [:add_pipe_reg4, :si]

  instance :fail_reg, DffS76, SIZE: 2
  port :fail_reg_in => [:fail_reg, :din]
  port :rclk => [:fail_reg, :clk]
  port [:fail_reg, :q] => :fail_reg_q
  port :mbist_se => [:fail_reg, :se]
  port :fail_reg_si => [:fail_reg, :si]

  instance :compare_data_inst, DffS289, SIZE: 72
  port :compare_data_bf => [:compare_data_inst, :din]
  port :rclk => [:compare_data_inst, :clk]
  port [:compare_data_inst, :q] => :compare_data_inst_q
  port :mbist_se => [:compare_data_inst, :se]
  port :compare_data_inst_si => [:compare_data_inst, :si]

  instance :fail_add_reg, DffS103, SIZE: 11
  port :fail_add_reg_in => [:fail_add_reg, :din]
  port :rclk => [:fail_add_reg, :clk]
  port [:fail_add_reg, :q] => :fail_add_reg_q
  port :mbist_se => [:fail_add_reg, :se]
  port :fail_add_reg_si => [:fail_add_reg, :si]

  instance :fail_data_reg, DffS289, SIZE: 72
  port :fail_data_reg_in => [:fail_data_reg, :din]
  port :rclk => [:fail_data_reg, :clk]
  port [:fail_data_reg, :q] => :fail_data_reg_q
  port :mbist_se => [:fail_data_reg, :se]
  port :fail_data_reg_si => [:fail_data_reg, :si]

  instance :fail_control_reg_inst, DffS288, SIZE: 21
  port :fail_control_reg_in => [:fail_control_reg_inst, :din]
  port :rclk => [:fail_control_reg_inst, :clk]
  port [:fail_control_reg_inst, :q] => :fail_control_reg_inst_q
  port :mbist_se => [:fail_control_reg_inst, :se]
  port :fail_control_reg_inst_si => [:fail_control_reg_inst, :si]

  behavior do
    mbist_reset <= (~mbist_reset_l)
    start_transition <= (config_out[0] & (~config_out[1]))
    reset_engine <= ((mbist_reset | start_transition) | ((loop | loop_on_address) & mbist_done))
    run <= (config_out[1] & (~mbist_done_int))
    mbist_ifq_run_bist <= run
    bisi <= config_out[2]
    userdata_mode <= config_out[3]
    loop <= config_out[4]
    stop_on_fail <= config_out[5]
    stop_on_next_fail <= config_out[6]
    loop_on_address <= config_out[7]
    userdata_in <= userdata_out
    useradd_in <= useradd_out
    msb <= control_out[20]
    array_sel <= control_out[19]
    data_control <= mux(userdata_mode, lit(3, width: 2), control_out[18..17])
    address_mix <= mux(loop_on_address, lit(1, width: 1), control_out[16])
    mbist_word_sel <= mux(loop_on_address, lit(1, width: 1), control_out[15])
    march_element <= control_out[14..12]
    array_address <= mux(loop_on_address, cat(lit(63, width: 6), control_out[5..2]), mux((dcache_sel & (~bisi)), cat(lit(1, width: 1), control_out[10..2]), control_out[11..2]))
    read_write_control <= control_out[1..0]
    qual_control_out <= cat(
      msb, array_sel, data_control, address_mix, mbist_word_sel, march_element, array_address,
      read_write_control
    )
    add_data_int <= mux(four_cycle_march, lit(1, width: 2), lit(2, width: 2))
    add_data <= (qual_control_out + cat(lit(0, width: 19), add_data_int)).resize(21)
    control_in <= ((((~run) & (~reset_engine)).replicate(21) & qual_control_out) | ((run & (~reset_engine)).replicate(21) & add_data))
    add <= mux(upaddress_march, array_address, (~array_address))
    _mbist_address_bf_1 = mux(address_mix, mux(dcache_sel, cat(add[9..8], add[0], add[7..1]), cat(add[9..8], add[6..0], add[7])), add)
    mbist_address_bf <= mux(loop_on_address, cat(useradd_out[5..0], add[3..0]), _mbist_address_bf_1)
    array_write <= mux((~run), lit(0, width: 1), mux(four_cycle_march, (read_write_control[0] ^ read_write_control[1]), read_write_control[1]))
    array_read <= (((~array_write) & run) & (~initialize))
    mbist_done_int <= ((((stop_on_fail & fail) | (stop_on_next_fail & fail)) | (bisi & march_element[0])) | msb)
    mbist_done <= ((((stop_on_fail & fail) | (stop_on_next_fail & fail)) | (bisi & march_element[0])) | msb_d4)
    mbist_write_data_bf <= mux(true_data, data_pattern, (~data_pattern))
    mbist_dcache_wdata <= mbist_write_data_bf
    second_time_through <= ((~loop_on_address) & address_mix)
    initialize <= ((march_element == lit(0, width: 3)) & (~second_time_through))
    four_cycle_march <= ((march_element == lit(6, width: 3)) | (march_element == lit(7, width: 3)))
    _upaddress_march_2 = (((march_element == lit(0, width: 3)) | (march_element == lit(1, width: 3))) | (march_element == lit(2, width: 3)))
    upaddress_march <= (_upaddress_march_2 | (march_element == lit(6, width: 3)))
    true_data <= (read_write_control[1] ^ (~march_element[0]))
    _data_pattern_3 = case_expr(data_control, {
      0 => lit(170, width: 8),
      1 => lit(153, width: 8),
      2 => lit(204, width: 8)
    }, default: lit(0, width: 8), width: 8)
    data_pattern <= mux(userdata_mode, userdata_out, mux(bisi, lit(255, width: 8), _data_pattern_3))
    dcache_sel <= (~array_sel)
    icache_sel <= array_sel
    mbist_dcache_index <= mbist_address[6..0]
    mbist_dcache_way <= (mbist_address[8..7] & config_out[0].replicate(2))
    mbist_dcache_word <= mbist_address[10]
    mbist_dcache_read <= (dcache_sel & array_read)
    mbist_dcache_write <= ((dcache_sel | bisi) & array_write)
    mbist_icache_index <= mbist_address[7..0]
    mbist_icache_way <= (mbist_address[9..8] & config_out[0].replicate(2))
    mbist_icache_word <= mbist_address[10]
    mbist_icache_read_bf <= (icache_sel & array_read)
    mbist_icache_write_bf <= ((icache_sel | bisi) & array_write)
    msb_rst <= (msb & (~reset_engine))
    msb_d1_rst <= (msb_d1 & (~reset_engine))
    msb_d2_rst <= (msb_d2 & (~reset_engine))
    msb_d3_rst <= (msb_d3 & (~reset_engine))
    dc_read_pipe_out1_bf <= (dc_read_pipe_out1 & (~reset_engine))
    dc_read_pipe_out2_bf <= (dc_read_pipe_out2 & (~reset_engine))
    dc_read_pipe_out3_bf <= (dc_read_pipe_out3 & (~reset_engine))
    dcache_data_sel <= dc_read_pipe_out3_bf
    dcache_piped_read <= (dc_read_pipe_out4 & (~reset_engine))
    ic_read_pipe_out1_bf <= (ic_read_pipe_out1 & (~reset_engine))
    mbist_icache_read <= ic_read_pipe_out1
    ic_read_pipe_out2_bf <= (ic_read_pipe_out2 & (~reset_engine))
    ic_read_pipe_out3_bf <= (ic_read_pipe_out3 & (~reset_engine))
    icache_piped_read <= (ic_read_pipe_out4 & (~reset_engine))
    mbist_icache_wdata <= data_pipe_out1
    mbist_word_sel_bf <= mux(loop_on_address, useradd_out[6], mbist_word_sel)
    mbist_address <= add_pipe_out1
    dcache_piped_address <= cat(add_pipe_out4[10], add_pipe_out4[8..0])
    icache_piped_address <= add_pipe_out4
    fail_reg_in <= mux(reset_engine, lit(0, width: 2), (cat(qual_dcache_fail, qual_icache_fail) | fail_reg_out))
    qual_dcache_fail <= (((~stop_on_next_fail) | (stop_on_next_fail & beyond_last_fail)) & dcache_fail)
    qual_icache_fail <= (((~stop_on_next_fail) | (stop_on_next_fail & beyond_last_fail)) & icache_fail)
    dcache_fail <= (dcache_piped_read & mismatch)
    icache_fail <= (icache_piped_read & mismatch)
    expect_data <= cat(
      (dcache_piped_read.replicate(4) & data_pipe_out4[7..4]),
      mux(icache_piped_read, data_pipe_out4[1..0].replicate(2), data_pipe_out4[3..0]),
      data_pipe_out4.replicate(7), mux(icache_piped_read, data_pipe_out4[7..4], data_pipe_out4[3..0]),
      data_pipe_out4[3..0]
    )
    compare_data_bf <= mux(dcache_data_sel, mbist_dcache_data_in, cat(lit(0, width: 4), mbist_icache_data_in))
    mismatch <= (expect_data != compare_data)
    mbist_dcache_fail <= fail_reg_out[1]
    mbist_icache_fail <= fail_reg_out[0]
    fail <= reduce_or(fail_reg_out)
    qual_fail <= (qual_dcache_fail | qual_icache_fail)
    _fail_add_reg_in_4 = mux(qual_dcache_fail, cat(lit(0, width: 1), dcache_piped_address), mux(qual_icache_fail, icache_piped_address, fail_add_reg_out))
    fail_add_reg_in <= mux(reset_engine, lit(0, width: 11), _fail_add_reg_in_4)
    fail_data_reg_in <= mux(reset_engine, lit(0, width: 72), mux(qual_fail, compare_data, fail_data_reg_out))
    fail_control_reg_in <= mux((reset_engine & (~mbist_stop_on_next_fail)), lit(0, width: 21), mux(qual_fail, qual_control_out, fail_control_reg_out))
    beyond_last_fail <= (qual_control_out > fail_control_reg_out)
    rstff_si <= lit(0, width: 1)
    config_out <= config_reg_q
    config_reg_si <= lit(0, width: 8)
    userdata_out <= userdata_reg_q
    userdata_reg_si <= lit(0, width: 8)
    useradd_out <= user_address_reg_q
    user_address_reg_si <= lit(0, width: 7)
    control_out <= control_reg_q
    control_reg_si <= lit(0, width: 21)
    msb_d1_inst_si <= lit(0, width: 1)
    msb_d2_inst_si <= lit(0, width: 1)
    msb_d3_inst_si <= lit(0, width: 1)
    msb_d4_inst_si <= lit(0, width: 1)
    dc_read_pipe_reg1_si <= lit(0, width: 1)
    dc_read_pipe_reg2_si <= lit(0, width: 1)
    dc_read_pipe_reg3_si <= lit(0, width: 1)
    dc_read_pipe_reg4_si <= lit(0, width: 1)
    ic_read_pipe_reg1_si <= lit(0, width: 1)
    ic_read_pipe_reg2_si <= lit(0, width: 1)
    ic_read_pipe_reg3_si <= lit(0, width: 1)
    ic_read_pipe_reg4_si <= lit(0, width: 1)
    ic_write_pipe_reg1_si <= lit(0, width: 1)
    data_pipe_out1 <= data_pipe_reg1_q
    data_pipe_reg1_si <= lit(0, width: 8)
    data_pipe_out2 <= data_pipe_reg2_q
    data_pipe_reg2_si <= lit(0, width: 8)
    data_pipe_out3 <= data_pipe_reg3_q
    data_pipe_reg3_si <= lit(0, width: 8)
    data_pipe_out4 <= data_pipe_reg4_q
    data_pipe_reg4_si <= lit(0, width: 8)
    add_pipe_reg1_din <= cat(mbist_word_sel_bf, mbist_address_bf)
    add_pipe_out1 <= add_pipe_reg1_q
    add_pipe_reg1_si <= lit(0, width: 11)
    add_pipe_out2 <= add_pipe_reg2_q
    add_pipe_reg2_si <= lit(0, width: 11)
    add_pipe_out3 <= add_pipe_reg3_q
    add_pipe_reg3_si <= lit(0, width: 11)
    add_pipe_out4 <= add_pipe_reg4_q
    add_pipe_reg4_si <= lit(0, width: 11)
    fail_reg_out <= fail_reg_q
    fail_reg_si <= lit(0, width: 2)
    compare_data <= compare_data_inst_q
    compare_data_inst_si <= lit(0, width: 72)
    fail_add_reg_out <= fail_add_reg_q
    fail_add_reg_si <= lit(0, width: 11)
    fail_data_reg_out <= fail_data_reg_q
    fail_data_reg_si <= lit(0, width: 72)
    fail_control_reg_out <= fail_control_reg_inst_q
    fail_control_reg_inst_si <= lit(0, width: 21)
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
    mbist_so <= lit(0, width: 1)
  end
end

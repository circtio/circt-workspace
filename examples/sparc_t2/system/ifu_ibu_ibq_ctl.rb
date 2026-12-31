# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ibu_ibq_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/ifu/rtl/ifu_ibu_ibq_ctl.v:35 (fixed configuration)
class IfuIbuIbqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ibu_ibq_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :pku_flush_buffer0
  input :pku_flush_upper_buffer
  input :ftu_fetch_thr_c
  input :ftu_instr_sf_valid_c
  input :pku_pick_p
  input :lsu_ifu_ibu_pmen
  input :ftu_buffer_wr_en_f
  input :l15_ifu_valid
  input :ftu_redirect_bf
  input :ftu_exception_valid_c
  input :ftu_instr_valid_c, width: 4
  input :ftu_bus_0_is_first
  input :ftu_bus_1_is_first
  input :ftu_bus_2_is_first
  input :ftu_bus_3_is_first
  output :ifu_buf0_valid_p
  output :ifu_upper_buffer_valid_p
  output :ibu_empty
  output :ibu_room_4ormore
  output :ibq_buff_clken
  output :ibq_ctl_clken
  output :ibq_buf0_sel_inst0_pick
  output :ibq_buf0_sel_inst0_pick_
  output :ibq_buf0_sel_inst1_pick
  output :ibq_buf0_sel_inst1_pick_
  output :ibq_buf0_sel_inst2_pick
  output :ibq_buf0_sel_inst2_pick_
  output :ibq_buf0_sel_inst3_pick
  output :ibq_buf0_sel_inst3_pick_
  output :ibq_buf0_sel_buf1
  output :ibq_buf0_sel_buf2
  output :ibq_buf0_sel_buf3
  output :ibq_buf0_sel_buf4
  output :ibq_buf0_sel_buf5
  output :ibq_buf0_sel_buf6
  output :ibq_buf0_sel_buf7
  output :ibq_buf0_sel_hold_pick
  output :ibq_buf0_sel_hold_pick_
  output :ibq_buf0_sel_buf1to7_pick
  output :ibq_buf0_sel_buf1to7_pick_
  output :ibq_buf1_sel_inst0
  output :ibq_buf1_sel_inst1
  output :ibq_buf1_sel_inst2
  output :ibq_buf1_sel_inst3
  output :ibq_buf1_sel_hold
  output :ibq_buf2_sel_inst0
  output :ibq_buf2_sel_inst1
  output :ibq_buf2_sel_inst2
  output :ibq_buf2_sel_inst3
  output :ibq_buf2_sel_hold
  output :ibq_buf3_sel_inst0
  output :ibq_buf3_sel_inst1
  output :ibq_buf3_sel_inst2
  output :ibq_buf3_sel_inst3
  output :ibq_buf3_sel_hold
  output :ibq_buf4_sel_inst0
  output :ibq_buf4_sel_inst1
  output :ibq_buf4_sel_inst2
  output :ibq_buf4_sel_inst3
  output :ibq_buf4_sel_hold
  output :ibq_buf5_sel_inst0
  output :ibq_buf5_sel_inst1
  output :ibq_buf5_sel_inst2
  output :ibq_buf5_sel_inst3
  output :ibq_buf5_sel_hold
  output :ibq_buf6_sel_inst0
  output :ibq_buf6_sel_inst1
  output :ibq_buf6_sel_inst2
  output :ibq_buf6_sel_inst3
  output :ibq_buf6_sel_hold
  output :ibq_buf7_sel_inst0
  output :ibq_buf7_sel_inst1
  output :ibq_buf7_sel_inst2
  output :ibq_buf7_sel_inst3
  output :ibq_buf7_sel_hold
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :l1clk_pm1
  wire :ibq_buff_clken_in
  wire :ifu_ibu_pmen_d
  wire :buff_clken_reg_scanin
  wire :buff_clken_reg_scanout
  wire :pmen_reg_scanin
  wire :pmen_reg_scanout
  wire :buf7to1_empty
  wire :curr_ip, width: 7
  wire :buf_valid_p, width: 7
  wire :buf0_sel_hold_
  wire :nxt_fp, width: 7
  wire :ibq_buf1_sel_lsb
  wire :ibq_buf2_sel_lsb
  wire :ibq_buf3_sel_lsb
  wire :ibq_buf4_sel_lsb
  wire :ibq_buf5_sel_lsb
  wire :ibq_buf6_sel_lsb
  wire :ibq_buf7_sel_lsb
  wire :buf1_val_inst0
  wire :buf2_val_inst0
  wire :buf3_val_inst0
  wire :buf4_val_inst0
  wire :buf5_val_inst0
  wire :buf6_val_inst0
  wire :buf7_val_inst0
  wire :buf1_val_inst1
  wire :buf2_val_inst1
  wire :buf3_val_inst1
  wire :buf4_val_inst1
  wire :buf5_val_inst1
  wire :buf6_val_inst1
  wire :buf7_val_inst1
  wire :buf1_val_inst2
  wire :buf2_val_inst2
  wire :buf3_val_inst2
  wire :buf4_val_inst2
  wire :buf5_val_inst2
  wire :buf6_val_inst2
  wire :buf7_val_inst2
  wire :buf1_val_inst3
  wire :buf2_val_inst3
  wire :buf3_val_inst3
  wire :buf4_val_inst3
  wire :buf5_val_inst3
  wire :buf6_val_inst3
  wire :buf7_val_inst3
  wire :buf1_val_hold
  wire :buf2_val_hold
  wire :buf3_val_hold
  wire :buf4_val_hold
  wire :buf5_val_hold
  wire :buf6_val_hold
  wire :buf7_val_hold
  wire :ibq_buf1_sel_n_lsb
  wire :ibq_buf2_sel_n_lsb
  wire :ibq_buf3_sel_n_lsb
  wire :ibq_buf4_sel_n_lsb
  wire :ibq_buf5_sel_n_lsb
  wire :ibq_buf6_sel_n_lsb
  wire :ibq_buf7_sel_n_lsb
  wire :instr_sf_valid_except_c
  wire :fetch_sig_reg_scanin
  wire :fetch_sig_reg_scanout
  wire :any_instr_valid
  wire :instr_sf_valid_except_p
  wire :fetch_thr_p
  wire :any_instr_valid_p
  wire :bus_0_is_first_p
  wire :bus_1_is_first_p
  wire :instr_sf_valid_except_p_ff
  wire :bus_2_is_first_p
  wire :bus_3_is_first_p
  wire :flush_upper_buffer_ff
  wire :redirect_p
  wire :instr_valid_p, width: 4
  wire :sel_no_shift
  wire :reset_fp_to_one
  wire :sel_shift_left_by_one
  wire :sel_shift_left_by_two
  wire :sel_shift_left_by_three
  wire :sel_shift_left_by_four
  wire :cur_fp, width: 7
  wire :cur_fp_7to2_scanin
  wire :cur_fp_7to2_scanout
  wire :cur_fpq, width: 7
  wire :nxt_fpd
  wire :cur_fp_1_scanin
  wire :cur_fp_1_scanout
  wire :no_shift_ip
  wire :shift_left_one_ip
  wire :fp_plus_1_to_ip
  wire :fp_to_ip
  wire :next_ip, width: 7
  wire :next_ip_7to2_scanin
  wire :next_ip_7to2_scanout
  wire :curr_ipq, width: 7
  wire :next_ipd
  wire :next_ip_1_scanin
  wire :next_ip_1_scanout
  wire :buf_valid_in, width: 8
  wire :buf_valid_din, width: 8
  wire :valid_outpk_7to1_scanin
  wire :valid_outpk_7to1_scanout
  wire :true_buf0_valid_p
  wire :valid_outpk_buf0_scanin
  wire :valid_outpk_buf0_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :se
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :fetch_sig_reg_din, width: 14
  wire :fetch_sig_reg_dout, width: 14
  wire :cur_fp_7to2_din, width: 6
  wire :cur_fp_7to2_dout, width: 6
  wire :cur_fp_1_dout
  wire :next_ip_7to2_din, width: 6
  wire :next_ip_7to2_dout, width: 6
  wire :next_ip_1_dout
  wire :valid_outpk_7to1_din, width: 7
  wire :valid_outpk_7to1_dout, width: 7
  wire :valid_outpk_buf0_din
  wire :buf_valid_in_0_0
  wire :buf_valid_in_1_1
  wire :buf_valid_in_2_2
  wire :buf_valid_in_3_3
  wire :buf_valid_in_4_4
  wire :buf_valid_in_5_5
  wire :buf_valid_in_6_6
  wire :buf_valid_in_7_7
  wire :buf_valid_din_0_0
  wire :buf_valid_din_7_1, width: 7
  wire :curr_ipq_0_0
  wire :curr_ipq_6_2, width: 5

  instance :clkgen, IfuIbuIbqCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgen_pm, IfuIbuIbqCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm, :l2clk]
  port :ibq_ctl_clken => [:clkgen_pm, :l1en]
  port :pce_ov => [:clkgen_pm, :pce_ov]
  port :stop => [:clkgen_pm, :stop]
  port :se => [:clkgen_pm, :se]
  port [:clkgen_pm, :l1clk] => :l1clk_pm1

  instance :buff_clken_reg, IfuIbuIbqCtlMsffCtlMacroWidth1
  port :ibq_buff_clken_in => [:buff_clken_reg, :din]
  port :l1clk => [:buff_clken_reg, :l1clk]
  port :buff_clken_reg_scanin => [:buff_clken_reg, :scan_in]
  port :siclk => [:buff_clken_reg, :siclk]
  port :soclk => [:buff_clken_reg, :soclk]
  port [:buff_clken_reg, :dout] => :ibq_buff_clken
  port [:buff_clken_reg, :scan_out] => :buff_clken_reg_scanout

  instance :pmen_reg, IfuIbuIbqCtlMsffCtlMacroWidth1
  port :lsu_ifu_ibu_pmen => [:pmen_reg, :din]
  port :l1clk => [:pmen_reg, :l1clk]
  port :pmen_reg_scanin => [:pmen_reg, :scan_in]
  port :siclk => [:pmen_reg, :siclk]
  port :soclk => [:pmen_reg, :soclk]
  port [:pmen_reg, :dout] => :ifu_ibu_pmen_d
  port [:pmen_reg, :scan_out] => :pmen_reg_scanout

  instance :fetch_sig_reg, IfuIbuIbqCtlMsffCtlMacroWidth14
  port :fetch_sig_reg_din => [:fetch_sig_reg, :din]
  port :l1clk => [:fetch_sig_reg, :l1clk]
  port :fetch_sig_reg_scanin => [:fetch_sig_reg, :scan_in]
  port :siclk => [:fetch_sig_reg, :siclk]
  port :soclk => [:fetch_sig_reg, :soclk]
  port [:fetch_sig_reg, :dout] => :fetch_sig_reg_dout
  port [:fetch_sig_reg, :scan_out] => :fetch_sig_reg_scanout

  instance :cur_fp_7to2, IfuIbuIbqCtlMsffCtlMacroWidth6
  port :cur_fp_7to2_din => [:cur_fp_7to2, :din]
  port :l1clk_pm1 => [:cur_fp_7to2, :l1clk]
  port :cur_fp_7to2_scanin => [:cur_fp_7to2, :scan_in]
  port :siclk => [:cur_fp_7to2, :siclk]
  port :soclk => [:cur_fp_7to2, :soclk]
  port [:cur_fp_7to2, :dout] => :cur_fp_7to2_dout
  port [:cur_fp_7to2, :scan_out] => :cur_fp_7to2_scanout

  instance :cur_fp_1, IfuIbuIbqCtlMsffCtlMacroWidth1
  port :nxt_fpd => [:cur_fp_1, :din]
  port :l1clk_pm1 => [:cur_fp_1, :l1clk]
  port :cur_fp_1_scanin => [:cur_fp_1, :scan_in]
  port :siclk => [:cur_fp_1, :siclk]
  port :soclk => [:cur_fp_1, :soclk]
  port [:cur_fp_1, :dout] => :cur_fp_1_dout
  port [:cur_fp_1, :scan_out] => :cur_fp_1_scanout

  instance :next_ip_7to2, IfuIbuIbqCtlMsffCtlMacroWidth6
  port :next_ip_7to2_din => [:next_ip_7to2, :din]
  port :l1clk => [:next_ip_7to2, :l1clk]
  port :next_ip_7to2_scanin => [:next_ip_7to2, :scan_in]
  port :siclk => [:next_ip_7to2, :siclk]
  port :soclk => [:next_ip_7to2, :soclk]
  port [:next_ip_7to2, :dout] => :next_ip_7to2_dout
  port [:next_ip_7to2, :scan_out] => :next_ip_7to2_scanout

  instance :next_ip_1, IfuIbuIbqCtlMsffCtlMacroWidth1
  port :next_ipd => [:next_ip_1, :din]
  port :l1clk => [:next_ip_1, :l1clk]
  port :next_ip_1_scanin => [:next_ip_1, :scan_in]
  port :siclk => [:next_ip_1, :siclk]
  port :soclk => [:next_ip_1, :soclk]
  port [:next_ip_1, :dout] => :next_ip_1_dout
  port [:next_ip_1, :scan_out] => :next_ip_1_scanout

  instance :valid_outpk_7to1, IfuIbuIbqCtlMsffCtlMacroWidth7
  port :valid_outpk_7to1_din => [:valid_outpk_7to1, :din]
  port :l1clk_pm1 => [:valid_outpk_7to1, :l1clk]
  port :valid_outpk_7to1_scanin => [:valid_outpk_7to1, :scan_in]
  port :siclk => [:valid_outpk_7to1, :siclk]
  port :soclk => [:valid_outpk_7to1, :soclk]
  port [:valid_outpk_7to1, :dout] => :valid_outpk_7to1_dout
  port [:valid_outpk_7to1, :scan_out] => :valid_outpk_7to1_scanout

  instance :valid_outpk_buf0, IfuIbuIbqCtlMsffCtlMacroWidth1
  port :valid_outpk_buf0_din => [:valid_outpk_buf0, :din]
  port :l1clk_pm1 => [:valid_outpk_buf0, :l1clk]
  port :valid_outpk_buf0_scanin => [:valid_outpk_buf0, :scan_in]
  port :siclk => [:valid_outpk_buf0, :siclk]
  port :soclk => [:valid_outpk_buf0, :soclk]
  port [:valid_outpk_buf0, :dout] => :ifu_buf0_valid_p
  port [:valid_outpk_buf0, :scan_out] => :valid_outpk_buf0_scanout

  instance :spares, IfuIbuIbqCtlSpareCtlMacroNum2
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    ibq_buff_clken_in <= ((ftu_buffer_wr_en_f | l15_ifu_valid) | (~ifu_ibu_pmen_d))
    ibq_ctl_clken <= lit(1, width: 1)
    ibq_buf0_sel_inst0_pick_ <= (((ibu_empty | pku_flush_buffer0) & buf7to1_empty) & ftu_bus_0_is_first)
    ibq_buf0_sel_inst0_pick <= (buf7to1_empty & ftu_bus_0_is_first)
    ibq_buf0_sel_inst1_pick_ <= (((ibu_empty | pku_flush_buffer0) & buf7to1_empty) & ftu_bus_1_is_first)
    ibq_buf0_sel_inst1_pick <= (buf7to1_empty & ftu_bus_1_is_first)
    ibq_buf0_sel_inst2_pick_ <= (((ibu_empty | pku_flush_buffer0) & buf7to1_empty) & ftu_bus_2_is_first)
    ibq_buf0_sel_inst2_pick <= (buf7to1_empty & ftu_bus_2_is_first)
    ibq_buf0_sel_inst3_pick_ <= (((ibu_empty | pku_flush_buffer0) & buf7to1_empty) & ftu_bus_3_is_first)
    ibq_buf0_sel_inst3_pick <= (buf7to1_empty & ftu_bus_3_is_first)
    _ibq_buf0_sel_buf1to7_pick__1 = ((((ibq_buf0_sel_buf1 | ibq_buf0_sel_buf2) | ibq_buf0_sel_buf3) | ibq_buf0_sel_buf4) | ibq_buf0_sel_buf5)
    ibq_buf0_sel_buf1to7_pick_ <= (((_ibq_buf0_sel_buf1to7_pick__1 | ibq_buf0_sel_buf6) | ibq_buf0_sel_buf7) & pku_flush_buffer0)
    ibq_buf0_sel_buf1to7_pick <= ((_ibq_buf0_sel_buf1to7_pick__1 | ibq_buf0_sel_buf6) | ibq_buf0_sel_buf7)
    ibq_buf0_sel_buf1 <= (curr_ipq_0_0 & buf_valid_p[0])
    ibq_buf0_sel_buf2 <= ((~next_ip_1_dout) & buf_valid_p[1])
    ibq_buf0_sel_buf3 <= (curr_ipq_6_2[0] & buf_valid_p[2])
    ibq_buf0_sel_buf4 <= (curr_ipq_6_2[1] & buf_valid_p[3])
    ibq_buf0_sel_buf5 <= (curr_ipq_6_2[2] & buf_valid_p[4])
    ibq_buf0_sel_buf6 <= (curr_ipq_6_2[3] & buf_valid_p[5])
    ibq_buf0_sel_buf7 <= (curr_ipq_6_2[4] & buf_valid_p[6])
    buf0_sel_hold_ <= (pku_flush_buffer0 | (ibu_empty & buf7to1_empty))
    ibq_buf0_sel_hold_pick_ <= (~buf0_sel_hold_)
    ibq_buf0_sel_hold_pick <= lit(0, width: 1)
    _ibq_buf1_sel_inst0_2 = (((nxt_fp[0] & ftu_bus_0_is_first) | (nxt_fp[4] & ftu_bus_1_is_first)) | (nxt_fp[5] & ftu_bus_2_is_first))
    ibq_buf1_sel_inst0 <= (((_ibq_buf1_sel_inst0_2 | (nxt_fp[6] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf2_sel_inst0_3 = (((nxt_fp[1] & ftu_bus_0_is_first) | (nxt_fp[5] & ftu_bus_1_is_first)) | (nxt_fp[6] & ftu_bus_2_is_first))
    ibq_buf2_sel_inst0 <= (((_ibq_buf2_sel_inst0_3 | (nxt_fp[0] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf3_sel_inst0_4 = (((nxt_fp[2] & ftu_bus_0_is_first) | (nxt_fp[6] & ftu_bus_1_is_first)) | (nxt_fp[0] & ftu_bus_2_is_first))
    ibq_buf3_sel_inst0 <= (((_ibq_buf3_sel_inst0_4 | (nxt_fp[1] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf4_sel_inst0_5 = (((nxt_fp[3] & ftu_bus_0_is_first) | (nxt_fp[0] & ftu_bus_1_is_first)) | (nxt_fp[1] & ftu_bus_2_is_first))
    ibq_buf4_sel_inst0 <= (((_ibq_buf4_sel_inst0_5 | (nxt_fp[2] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf5_sel_inst0_6 = (((nxt_fp[4] & ftu_bus_0_is_first) | (nxt_fp[1] & ftu_bus_1_is_first)) | (nxt_fp[2] & ftu_bus_2_is_first))
    ibq_buf5_sel_inst0 <= (((_ibq_buf5_sel_inst0_6 | (nxt_fp[3] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf6_sel_inst0_7 = (((nxt_fp[5] & ftu_bus_0_is_first) | (nxt_fp[2] & ftu_bus_1_is_first)) | (nxt_fp[3] & ftu_bus_2_is_first))
    ibq_buf6_sel_inst0 <= (((_ibq_buf6_sel_inst0_7 | (nxt_fp[4] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf7_sel_inst0_8 = (((nxt_fp[6] & ftu_bus_0_is_first) | (nxt_fp[3] & ftu_bus_1_is_first)) | (nxt_fp[4] & ftu_bus_2_is_first))
    ibq_buf7_sel_inst0 <= (((_ibq_buf7_sel_inst0_8 | (nxt_fp[5] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf1_sel_inst1_9 = (((nxt_fp[6] & ftu_bus_0_is_first) | (nxt_fp[0] & ftu_bus_1_is_first)) | (nxt_fp[4] & ftu_bus_2_is_first))
    ibq_buf1_sel_inst1 <= (((_ibq_buf1_sel_inst1_9 | (nxt_fp[5] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf2_sel_inst1_10 = (((nxt_fp[0] & ftu_bus_0_is_first) | (nxt_fp[1] & ftu_bus_1_is_first)) | (nxt_fp[5] & ftu_bus_2_is_first))
    ibq_buf2_sel_inst1 <= (((_ibq_buf2_sel_inst1_10 | (nxt_fp[6] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf3_sel_inst1_11 = (((nxt_fp[1] & ftu_bus_0_is_first) | (nxt_fp[2] & ftu_bus_1_is_first)) | (nxt_fp[6] & ftu_bus_2_is_first))
    ibq_buf3_sel_inst1 <= (((_ibq_buf3_sel_inst1_11 | (nxt_fp[0] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf4_sel_inst1_12 = (((nxt_fp[2] & ftu_bus_0_is_first) | (nxt_fp[3] & ftu_bus_1_is_first)) | (nxt_fp[0] & ftu_bus_2_is_first))
    ibq_buf4_sel_inst1 <= (((_ibq_buf4_sel_inst1_12 | (nxt_fp[1] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf5_sel_inst1_13 = (((nxt_fp[3] & ftu_bus_0_is_first) | (nxt_fp[4] & ftu_bus_1_is_first)) | (nxt_fp[1] & ftu_bus_2_is_first))
    ibq_buf5_sel_inst1 <= (((_ibq_buf5_sel_inst1_13 | (nxt_fp[2] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf6_sel_inst1_14 = (((nxt_fp[4] & ftu_bus_0_is_first) | (nxt_fp[5] & ftu_bus_1_is_first)) | (nxt_fp[2] & ftu_bus_2_is_first))
    ibq_buf6_sel_inst1 <= (((_ibq_buf6_sel_inst1_14 | (nxt_fp[3] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf7_sel_inst1_15 = (((nxt_fp[5] & ftu_bus_0_is_first) | (nxt_fp[6] & ftu_bus_1_is_first)) | (nxt_fp[3] & ftu_bus_2_is_first))
    ibq_buf7_sel_inst1 <= (((_ibq_buf7_sel_inst1_15 | (nxt_fp[4] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf1_sel_inst2_16 = (((nxt_fp[5] & ftu_bus_0_is_first) | (nxt_fp[6] & ftu_bus_1_is_first)) | (nxt_fp[0] & ftu_bus_2_is_first))
    ibq_buf1_sel_inst2 <= (((_ibq_buf1_sel_inst2_16 | (nxt_fp[4] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf2_sel_inst2_17 = (((nxt_fp[6] & ftu_bus_0_is_first) | (nxt_fp[0] & ftu_bus_1_is_first)) | (nxt_fp[1] & ftu_bus_2_is_first))
    ibq_buf2_sel_inst2 <= (((_ibq_buf2_sel_inst2_17 | (nxt_fp[5] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf3_sel_inst2_18 = (((nxt_fp[0] & ftu_bus_0_is_first) | (nxt_fp[1] & ftu_bus_1_is_first)) | (nxt_fp[2] & ftu_bus_2_is_first))
    ibq_buf3_sel_inst2 <= (((_ibq_buf3_sel_inst2_18 | (nxt_fp[6] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf4_sel_inst2_19 = (((nxt_fp[1] & ftu_bus_0_is_first) | (nxt_fp[2] & ftu_bus_1_is_first)) | (nxt_fp[3] & ftu_bus_2_is_first))
    ibq_buf4_sel_inst2 <= (((_ibq_buf4_sel_inst2_19 | (nxt_fp[0] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf5_sel_inst2_20 = (((nxt_fp[2] & ftu_bus_0_is_first) | (nxt_fp[3] & ftu_bus_1_is_first)) | (nxt_fp[4] & ftu_bus_2_is_first))
    ibq_buf5_sel_inst2 <= (((_ibq_buf5_sel_inst2_20 | (nxt_fp[1] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf6_sel_inst2_21 = (((nxt_fp[3] & ftu_bus_0_is_first) | (nxt_fp[4] & ftu_bus_1_is_first)) | (nxt_fp[5] & ftu_bus_2_is_first))
    ibq_buf6_sel_inst2 <= (((_ibq_buf6_sel_inst2_21 | (nxt_fp[2] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    _ibq_buf7_sel_inst2_22 = (((nxt_fp[4] & ftu_bus_0_is_first) | (nxt_fp[5] & ftu_bus_1_is_first)) | (nxt_fp[6] & ftu_bus_2_is_first))
    ibq_buf7_sel_inst2 <= (((_ibq_buf7_sel_inst2_22 | (nxt_fp[3] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf1_sel_inst3 <= (((_ibq_buf7_sel_inst2_22 | (nxt_fp[0] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf2_sel_inst3 <= (((_ibq_buf1_sel_inst2_16 | (nxt_fp[1] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf3_sel_inst3 <= (((_ibq_buf2_sel_inst2_17 | (nxt_fp[2] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf4_sel_inst3 <= (((_ibq_buf3_sel_inst2_18 | (nxt_fp[3] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf5_sel_inst3 <= (((_ibq_buf4_sel_inst2_19 | (nxt_fp[4] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf6_sel_inst3 <= (((_ibq_buf5_sel_inst2_20 | (nxt_fp[5] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf7_sel_inst3 <= (((_ibq_buf6_sel_inst2_21 | (nxt_fp[6] & ftu_bus_3_is_first)) & ftu_fetch_thr_c) & ibu_room_4ormore)
    ibq_buf1_sel_hold <= (~(((ibq_buf1_sel_inst0 | ibq_buf1_sel_inst1) | ibq_buf1_sel_inst2) | ibq_buf1_sel_inst3))
    ibq_buf2_sel_hold <= (~(((ibq_buf2_sel_inst0 | ibq_buf2_sel_inst1) | ibq_buf2_sel_inst2) | ibq_buf2_sel_inst3))
    ibq_buf3_sel_hold <= (~(((ibq_buf3_sel_inst0 | ibq_buf3_sel_inst1) | ibq_buf3_sel_inst2) | ibq_buf3_sel_inst3))
    ibq_buf4_sel_hold <= (~(((ibq_buf4_sel_inst0 | ibq_buf4_sel_inst1) | ibq_buf4_sel_inst2) | ibq_buf4_sel_inst3))
    ibq_buf5_sel_hold <= (~(((ibq_buf5_sel_inst0 | ibq_buf5_sel_inst1) | ibq_buf5_sel_inst2) | ibq_buf5_sel_inst3))
    ibq_buf6_sel_hold <= (~(((ibq_buf6_sel_inst0 | ibq_buf6_sel_inst1) | ibq_buf6_sel_inst2) | ibq_buf6_sel_inst3))
    ibq_buf7_sel_hold <= (~(((ibq_buf7_sel_inst0 | ibq_buf7_sel_inst1) | ibq_buf7_sel_inst2) | ibq_buf7_sel_inst3))
    _ibq_buf1_sel_lsb_23 = (((nxt_fp[0] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[0] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf1_sel_lsb_24 = ((_ibq_buf1_sel_lsb_23 | ((nxt_fp[0] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[0] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf1_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf1_sel_lsb_24)
    _ibq_buf2_sel_lsb_25 = (((nxt_fp[1] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[1] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf2_sel_lsb_26 = ((_ibq_buf2_sel_lsb_25 | ((nxt_fp[1] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[1] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf2_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf2_sel_lsb_26)
    _ibq_buf3_sel_lsb_27 = (((nxt_fp[2] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[2] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf3_sel_lsb_28 = ((_ibq_buf3_sel_lsb_27 | ((nxt_fp[2] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[2] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf3_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf3_sel_lsb_28)
    _ibq_buf4_sel_lsb_29 = (((nxt_fp[3] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[3] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf4_sel_lsb_30 = ((_ibq_buf4_sel_lsb_29 | ((nxt_fp[3] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[3] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf4_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf4_sel_lsb_30)
    _ibq_buf5_sel_lsb_31 = (((nxt_fp[4] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[4] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf5_sel_lsb_32 = ((_ibq_buf5_sel_lsb_31 | ((nxt_fp[4] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[4] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf5_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf5_sel_lsb_32)
    _ibq_buf6_sel_lsb_33 = (((nxt_fp[5] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[5] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf6_sel_lsb_34 = ((_ibq_buf6_sel_lsb_33 | ((nxt_fp[5] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[5] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf6_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf6_sel_lsb_34)
    _ibq_buf7_sel_lsb_35 = (((nxt_fp[6] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[6] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _ibq_buf7_sel_lsb_36 = ((_ibq_buf7_sel_lsb_35 | ((nxt_fp[6] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[6] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    ibq_buf7_sel_lsb <= ((ftu_fetch_thr_c & (~ftu_redirect_bf)) & _ibq_buf7_sel_lsb_36)
    _buf1_val_inst0_37 = (((nxt_fp[0] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[4] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf1_val_inst0_38 = ((_buf1_val_inst0_37 | ((nxt_fp[5] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[6] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf1_val_inst0 <= ((_buf1_val_inst0_38 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf2_val_inst0_39 = (((nxt_fp[1] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[5] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf2_val_inst0_40 = ((_buf2_val_inst0_39 | ((nxt_fp[6] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[0] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf2_val_inst0 <= ((_buf2_val_inst0_40 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf3_val_inst0_41 = (((nxt_fp[2] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[6] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf3_val_inst0_42 = ((_buf3_val_inst0_41 | ((nxt_fp[0] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[1] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf3_val_inst0 <= ((_buf3_val_inst0_42 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf4_val_inst0_43 = (((nxt_fp[3] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[0] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf4_val_inst0_44 = ((_buf4_val_inst0_43 | ((nxt_fp[1] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[2] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf4_val_inst0 <= ((_buf4_val_inst0_44 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf5_val_inst0_45 = (((nxt_fp[4] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[1] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf5_val_inst0_46 = ((_buf5_val_inst0_45 | ((nxt_fp[2] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[3] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf5_val_inst0 <= ((_buf5_val_inst0_46 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf6_val_inst0_47 = (((nxt_fp[5] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[2] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf6_val_inst0_48 = ((_buf6_val_inst0_47 | ((nxt_fp[3] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[4] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf6_val_inst0 <= ((_buf6_val_inst0_48 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf7_val_inst0_49 = (((nxt_fp[6] & ftu_bus_0_is_first) & ftu_instr_valid_c[0]) | ((nxt_fp[3] & ftu_bus_1_is_first) & ftu_instr_valid_c[0]))
    _buf7_val_inst0_50 = ((_buf7_val_inst0_49 | ((nxt_fp[4] & ftu_bus_2_is_first) & ftu_instr_valid_c[0])) | ((nxt_fp[5] & ftu_bus_3_is_first) & ftu_instr_valid_c[0]))
    buf7_val_inst0 <= ((_buf7_val_inst0_50 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf1_val_inst1_51 = (((nxt_fp[6] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[0] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf1_val_inst1_52 = ((_buf1_val_inst1_51 | ((nxt_fp[4] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[5] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf1_val_inst1 <= ((_buf1_val_inst1_52 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf2_val_inst1_53 = (((nxt_fp[0] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[1] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf2_val_inst1_54 = ((_buf2_val_inst1_53 | ((nxt_fp[5] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[6] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf2_val_inst1 <= ((_buf2_val_inst1_54 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf3_val_inst1_55 = (((nxt_fp[1] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[2] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf3_val_inst1_56 = ((_buf3_val_inst1_55 | ((nxt_fp[6] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[0] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf3_val_inst1 <= ((_buf3_val_inst1_56 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf4_val_inst1_57 = (((nxt_fp[2] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[3] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf4_val_inst1_58 = ((_buf4_val_inst1_57 | ((nxt_fp[0] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[1] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf4_val_inst1 <= ((_buf4_val_inst1_58 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf5_val_inst1_59 = (((nxt_fp[3] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[4] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf5_val_inst1_60 = ((_buf5_val_inst1_59 | ((nxt_fp[1] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[2] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf5_val_inst1 <= ((_buf5_val_inst1_60 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf6_val_inst1_61 = (((nxt_fp[4] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[5] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf6_val_inst1_62 = ((_buf6_val_inst1_61 | ((nxt_fp[2] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[3] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf6_val_inst1 <= ((_buf6_val_inst1_62 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf7_val_inst1_63 = (((nxt_fp[5] & ftu_bus_0_is_first) & ftu_instr_valid_c[1]) | ((nxt_fp[6] & ftu_bus_1_is_first) & ftu_instr_valid_c[1]))
    _buf7_val_inst1_64 = ((_buf7_val_inst1_63 | ((nxt_fp[3] & ftu_bus_2_is_first) & ftu_instr_valid_c[1])) | ((nxt_fp[4] & ftu_bus_3_is_first) & ftu_instr_valid_c[1]))
    buf7_val_inst1 <= ((_buf7_val_inst1_64 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf1_val_inst2_65 = (((nxt_fp[5] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[6] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf1_val_inst2_66 = ((_buf1_val_inst2_65 | ((nxt_fp[0] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[4] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf1_val_inst2 <= ((_buf1_val_inst2_66 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf2_val_inst2_67 = (((nxt_fp[6] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[0] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf2_val_inst2_68 = ((_buf2_val_inst2_67 | ((nxt_fp[1] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[5] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf2_val_inst2 <= ((_buf2_val_inst2_68 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf3_val_inst2_69 = (((nxt_fp[0] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[1] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf3_val_inst2_70 = ((_buf3_val_inst2_69 | ((nxt_fp[2] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[6] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf3_val_inst2 <= ((_buf3_val_inst2_70 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf4_val_inst2_71 = (((nxt_fp[1] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[2] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf4_val_inst2_72 = ((_buf4_val_inst2_71 | ((nxt_fp[3] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[0] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf4_val_inst2 <= ((_buf4_val_inst2_72 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf5_val_inst2_73 = (((nxt_fp[2] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[3] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf5_val_inst2_74 = ((_buf5_val_inst2_73 | ((nxt_fp[4] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[1] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf5_val_inst2 <= ((_buf5_val_inst2_74 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf6_val_inst2_75 = (((nxt_fp[3] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[4] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf6_val_inst2_76 = ((_buf6_val_inst2_75 | ((nxt_fp[5] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[2] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf6_val_inst2 <= ((_buf6_val_inst2_76 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf7_val_inst2_77 = (((nxt_fp[4] & ftu_bus_0_is_first) & ftu_instr_valid_c[2]) | ((nxt_fp[5] & ftu_bus_1_is_first) & ftu_instr_valid_c[2]))
    _buf7_val_inst2_78 = ((_buf7_val_inst2_77 | ((nxt_fp[6] & ftu_bus_2_is_first) & ftu_instr_valid_c[2])) | ((nxt_fp[3] & ftu_bus_3_is_first) & ftu_instr_valid_c[2]))
    buf7_val_inst2 <= ((_buf7_val_inst2_78 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf1_val_inst3_79 = (((nxt_fp[4] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[5] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf1_val_inst3_80 = ((_buf1_val_inst3_79 | ((nxt_fp[6] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[0] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf1_val_inst3 <= ((_buf1_val_inst3_80 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf2_val_inst3_81 = (((nxt_fp[5] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[6] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf2_val_inst3_82 = ((_buf2_val_inst3_81 | ((nxt_fp[0] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[1] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf2_val_inst3 <= ((_buf2_val_inst3_82 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf3_val_inst3_83 = (((nxt_fp[6] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[0] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf3_val_inst3_84 = ((_buf3_val_inst3_83 | ((nxt_fp[1] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[2] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf3_val_inst3 <= ((_buf3_val_inst3_84 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf4_val_inst3_85 = (((nxt_fp[0] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[1] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf4_val_inst3_86 = ((_buf4_val_inst3_85 | ((nxt_fp[2] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[3] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf4_val_inst3 <= ((_buf4_val_inst3_86 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf5_val_inst3_87 = (((nxt_fp[1] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[2] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf5_val_inst3_88 = ((_buf5_val_inst3_87 | ((nxt_fp[3] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[4] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf5_val_inst3 <= ((_buf5_val_inst3_88 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf6_val_inst3_89 = (((nxt_fp[2] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[3] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf6_val_inst3_90 = ((_buf6_val_inst3_89 | ((nxt_fp[4] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[5] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf6_val_inst3 <= ((_buf6_val_inst3_90 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    _buf7_val_inst3_91 = (((nxt_fp[3] & ftu_bus_0_is_first) & ftu_instr_valid_c[3]) | ((nxt_fp[4] & ftu_bus_1_is_first) & ftu_instr_valid_c[3]))
    _buf7_val_inst3_92 = ((_buf7_val_inst3_91 | ((nxt_fp[5] & ftu_bus_2_is_first) & ftu_instr_valid_c[3])) | ((nxt_fp[6] & ftu_bus_3_is_first) & ftu_instr_valid_c[3]))
    buf7_val_inst3 <= ((_buf7_val_inst3_92 & ftu_fetch_thr_c) & (~ftu_redirect_bf))
    buf1_val_hold <= (((buf1_val_inst0 | buf1_val_inst1) | buf1_val_inst2) | buf1_val_inst3)
    buf2_val_hold <= (((buf2_val_inst0 | buf2_val_inst1) | buf2_val_inst2) | buf2_val_inst3)
    buf3_val_hold <= (((buf3_val_inst0 | buf3_val_inst1) | buf3_val_inst2) | buf3_val_inst3)
    buf4_val_hold <= (((buf4_val_inst0 | buf4_val_inst1) | buf4_val_inst2) | buf4_val_inst3)
    buf5_val_hold <= (((buf5_val_inst0 | buf5_val_inst1) | buf5_val_inst2) | buf5_val_inst3)
    buf6_val_hold <= (((buf6_val_inst0 | buf6_val_inst1) | buf6_val_inst2) | buf6_val_inst3)
    buf7_val_hold <= (((buf7_val_inst0 | buf7_val_inst1) | buf7_val_inst2) | buf7_val_inst3)
    ibq_buf1_sel_n_lsb <= (buf1_val_hold & (~ibq_buf1_sel_lsb))
    ibq_buf2_sel_n_lsb <= (buf2_val_hold & (~ibq_buf2_sel_lsb))
    ibq_buf3_sel_n_lsb <= (buf3_val_hold & (~ibq_buf3_sel_lsb))
    ibq_buf4_sel_n_lsb <= (buf4_val_hold & (~ibq_buf4_sel_lsb))
    ibq_buf5_sel_n_lsb <= (buf5_val_hold & (~ibq_buf5_sel_lsb))
    ibq_buf6_sel_n_lsb <= (buf6_val_hold & (~ibq_buf6_sel_lsb))
    ibq_buf7_sel_n_lsb <= (buf7_val_hold & (~ibq_buf7_sel_lsb))
    instr_sf_valid_except_c <= ((ftu_instr_sf_valid_c & ftu_exception_valid_c) & ftu_fetch_thr_c)
    sel_no_shift <= ((~reset_fp_to_one) & (~(fetch_thr_p & any_instr_valid_p)))
    _sel_shift_left_by_one_93 = (((bus_0_is_first_p & instr_valid_p[0]) & (~instr_valid_p[1])) | ((bus_1_is_first_p & instr_valid_p[1]) & (~instr_valid_p[2])))
    _sel_shift_left_by_one_94 = ((_sel_shift_left_by_one_93 | ((bus_2_is_first_p & instr_valid_p[2]) & (~instr_valid_p[3]))) | ((bus_3_is_first_p & instr_valid_p[3]) & (~instr_valid_p[0])))
    sel_shift_left_by_one <= ((((~reset_fp_to_one) & fetch_thr_p) & (~redirect_p)) & _sel_shift_left_by_one_94)
    _sel_shift_left_by_two_95 = (((bus_0_is_first_p & instr_valid_p[1]) & (~instr_valid_p[2])) | ((bus_1_is_first_p & instr_valid_p[2]) & (~instr_valid_p[3])))
    _sel_shift_left_by_two_96 = ((_sel_shift_left_by_two_95 | ((bus_2_is_first_p & instr_valid_p[3]) & (~instr_valid_p[0]))) | ((bus_3_is_first_p & instr_valid_p[0]) & (~instr_valid_p[1])))
    sel_shift_left_by_two <= ((((~reset_fp_to_one) & fetch_thr_p) & (~redirect_p)) & _sel_shift_left_by_two_96)
    _sel_shift_left_by_three_97 = (((bus_0_is_first_p & instr_valid_p[2]) & (~instr_valid_p[3])) | ((bus_1_is_first_p & instr_valid_p[3]) & (~instr_valid_p[0])))
    _sel_shift_left_by_three_98 = ((_sel_shift_left_by_three_97 | ((bus_2_is_first_p & instr_valid_p[0]) & (~instr_valid_p[1]))) | ((bus_3_is_first_p & instr_valid_p[1]) & (~instr_valid_p[2])))
    sel_shift_left_by_three <= ((((~reset_fp_to_one) & fetch_thr_p) & (~redirect_p)) & _sel_shift_left_by_three_98)
    _sel_shift_left_by_four_99 = (((bus_0_is_first_p & instr_valid_p[3]) | (bus_1_is_first_p & instr_valid_p[0])) | (bus_2_is_first_p & instr_valid_p[1]))
    sel_shift_left_by_four <= ((((~reset_fp_to_one) & fetch_thr_p) & (~redirect_p)) & (_sel_shift_left_by_four_99 | (bus_3_is_first_p & instr_valid_p[2])))
    reset_fp_to_one <= (flush_upper_buffer_ff | instr_sf_valid_except_p_ff)
    _nxt_fp_100 = (sel_shift_left_by_one.replicate(7) & cat(cat(cur_fp_7to2_dout[4..0], (~cur_fp_1_dout)), cur_fp_7to2_dout[5]))
    _nxt_fp_101 = (((sel_no_shift.replicate(7) & cur_fp) | (reset_fp_to_one.replicate(7) & lit(1, width: 7))) | _nxt_fp_100)
    _nxt_fp_102 = (sel_shift_left_by_two.replicate(7) & cat(cat(cur_fp_7to2_dout[3..0], (~cur_fp_1_dout)), cur_fp_7to2_dout[5..4]))
    _nxt_fp_103 = (sel_shift_left_by_three.replicate(7) & cat(cat(cur_fp_7to2_dout[2..0], (~cur_fp_1_dout)), cur_fp_7to2_dout[5..3]))
    _nxt_fp_104 = (sel_shift_left_by_four.replicate(7) & cat(cat(cur_fp_7to2_dout[1..0], (~cur_fp_1_dout)), cur_fp_7to2_dout[5..2]))
    nxt_fp <= (((_nxt_fp_101 | _nxt_fp_102) | _nxt_fp_103) | _nxt_fp_104)
    nxt_fpd <= (~nxt_fp[0])
    cur_fp <= cat(cur_fp_7to2_dout, (~cur_fp_1_dout))
    no_shift_ip <= (~((shift_left_one_ip | fp_plus_1_to_ip) | fp_to_ip))
    shift_left_one_ip <= (((pku_pick_p | (pku_flush_buffer0 & (~ibu_empty))) & (~pku_flush_upper_buffer)) & (~instr_sf_valid_except_p))
    fp_to_ip <= ((pku_flush_upper_buffer | instr_sf_valid_except_p) & (~((ibu_empty | pku_pick_p) | pku_flush_buffer0)))
    fp_plus_1_to_ip <= ((pku_flush_upper_buffer | instr_sf_valid_except_p) & ((ibu_empty | pku_pick_p) | pku_flush_buffer0))
    _next_ip_105 = (shift_left_one_ip.replicate(7) & cat(cat(curr_ipq_6_2[3..0], (~next_ip_1_dout), curr_ipq_0_0), curr_ipq_6_2[4]))
    _next_ip_106 = ((_next_ip_105 | (no_shift_ip.replicate(7) & curr_ip)) | (fp_to_ip.replicate(7) & lit(1, width: 7)))
    next_ip <= (_next_ip_106 | (fp_plus_1_to_ip.replicate(7) & lit(2, width: 7)))
    next_ipd <= (~next_ip[1])
    curr_ip <= cat(curr_ipq_6_2, (~next_ip_1_dout), curr_ipq_0_0)
    any_instr_valid <= ((~ftu_redirect_bf) & (((ftu_instr_valid_c[0] | ftu_instr_valid_c[1]) | ftu_instr_valid_c[2]) | ftu_instr_valid_c[3]))
    true_buf0_valid_p <= (ifu_buf0_valid_p & (~pku_flush_buffer0))
    _ifu_upper_buffer_valid_p_107 = (((((buf_valid_p[0] | buf_valid_p[1]) | buf_valid_p[2]) | buf_valid_p[3]) | buf_valid_p[4]) | buf_valid_p[5])
    ifu_upper_buffer_valid_p <= ((_ifu_upper_buffer_valid_p_107 | buf_valid_p[6]) & (~instr_sf_valid_except_p))
    buf7to1_empty <= (~ifu_upper_buffer_valid_p)
    ibu_empty <= (~ifu_buf0_valid_p)
    _ibu_room_4ormore_108 = (((((~buf_valid_p[0]) & (~buf_valid_p[1])) & (~buf_valid_p[2])) & (~buf_valid_p[3])) | ((((~buf_valid_p[1]) & (~buf_valid_p[2])) & (~buf_valid_p[3])) & (~buf_valid_p[4])))
    _ibu_room_4ormore_109 = (_ibu_room_4ormore_108 | ((((~buf_valid_p[2]) & (~buf_valid_p[3])) & (~buf_valid_p[4])) & (~buf_valid_p[5])))
    _ibu_room_4ormore_110 = (_ibu_room_4ormore_109 | ((((~buf_valid_p[3]) & (~buf_valid_p[4])) & (~buf_valid_p[5])) & (~buf_valid_p[6])))
    _ibu_room_4ormore_111 = (_ibu_room_4ormore_110 | ((((~buf_valid_p[4]) & (~buf_valid_p[5])) & (~buf_valid_p[6])) & (~buf_valid_p[0])))
    _ibu_room_4ormore_112 = (_ibu_room_4ormore_111 | ((((~buf_valid_p[5]) & (~buf_valid_p[6])) & (~buf_valid_p[0])) & (~buf_valid_p[1])))
    ibu_room_4ormore <= (_ibu_room_4ormore_112 | ((((~buf_valid_p[6]) & (~buf_valid_p[0])) & (~buf_valid_p[1])) & (~buf_valid_p[2])))
    se <= tcu_scan_en
    buff_clken_reg_scanin <= scan_in
    pmen_reg_scanin <= buff_clken_reg_scanout
    fetch_sig_reg_scanin <= pmen_reg_scanout
    cur_fp_7to2_scanin <= fetch_sig_reg_scanout
    cur_fp_1_scanin <= cur_fp_7to2_scanout
    next_ip_7to2_scanin <= cur_fp_1_scanout
    next_ip_1_scanin <= next_ip_7to2_scanout
    valid_outpk_7to1_scanin <= next_ip_1_scanout
    valid_outpk_buf0_scanin <= valid_outpk_7to1_scanout
    spares_scanin <= valid_outpk_buf0_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    fetch_sig_reg_din <= cat(
      ftu_fetch_thr_c, any_instr_valid, ftu_bus_0_is_first, ftu_bus_1_is_first,
      instr_sf_valid_except_c, instr_sf_valid_except_p, ftu_bus_2_is_first, ftu_bus_3_is_first,
      pku_flush_upper_buffer, ftu_redirect_bf, ftu_instr_valid_c
    )
    instr_valid_p <= fetch_sig_reg_dout[3..0]
    redirect_p <= fetch_sig_reg_dout[4]
    flush_upper_buffer_ff <= fetch_sig_reg_dout[5]
    bus_3_is_first_p <= fetch_sig_reg_dout[6]
    bus_2_is_first_p <= fetch_sig_reg_dout[7]
    instr_sf_valid_except_p_ff <= fetch_sig_reg_dout[8]
    instr_sf_valid_except_p <= fetch_sig_reg_dout[9]
    bus_1_is_first_p <= fetch_sig_reg_dout[10]
    bus_0_is_first_p <= fetch_sig_reg_dout[11]
    any_instr_valid_p <= fetch_sig_reg_dout[12]
    fetch_thr_p <= fetch_sig_reg_dout[13]
    cur_fp_7to2_din <= nxt_fp[6..1]
    next_ip_7to2_din <= cat(next_ip[6..2], next_ip[0])
    valid_outpk_7to1_din <= buf_valid_din_7_1
    buf_valid_p <= valid_outpk_7to1_dout
    valid_outpk_buf0_din <= buf_valid_din_0_0
    _buf_valid_in_0_0_113 = ((((ftu_fetch_thr_c & any_instr_valid) & true_buf0_valid_p) & pku_pick_p) & (~pku_flush_upper_buffer))
    _buf_valid_in_0_0_114 = ((((ftu_fetch_thr_c & any_instr_valid) & (~true_buf0_valid_p)) & (~pku_flush_upper_buffer)) | _buf_valid_in_0_0_113)
    _buf_valid_in_0_0_115 = (_buf_valid_in_0_0_114 | (((~true_buf0_valid_p) & (~buf7to1_empty)) & (~pku_flush_upper_buffer)))
    buf_valid_in_0_0 <= ((_buf_valid_in_0_0_115 | ((pku_pick_p & (~buf7to1_empty)) & (~pku_flush_upper_buffer))) | ((~pku_pick_p) & true_buf0_valid_p))
    _buf_valid_in_1_1_116 = (ibq_buf1_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_1_1_117 = (((_buf_valid_in_1_1_116 | ibq_buf1_sel_n_lsb) & (~buf_valid_p[0])) | ((~(curr_ipq_0_0 & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[0]))
    buf_valid_in_1_1 <= (_buf_valid_in_1_1_117 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_2_2_118 = (ibq_buf2_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_2_2_119 = (((_buf_valid_in_2_2_118 | ibq_buf2_sel_n_lsb) & (~buf_valid_p[1])) | ((~((~next_ip_1_dout) & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[1]))
    buf_valid_in_2_2 <= (_buf_valid_in_2_2_119 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_3_3_120 = (ibq_buf3_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_3_3_121 = (((_buf_valid_in_3_3_120 | ibq_buf3_sel_n_lsb) & (~buf_valid_p[2])) | ((~(curr_ipq_6_2[0] & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[2]))
    buf_valid_in_3_3 <= (_buf_valid_in_3_3_121 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_4_4_122 = (ibq_buf4_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_4_4_123 = (((_buf_valid_in_4_4_122 | ibq_buf4_sel_n_lsb) & (~buf_valid_p[3])) | ((~(curr_ipq_6_2[1] & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[3]))
    buf_valid_in_4_4 <= (_buf_valid_in_4_4_123 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_5_5_124 = (ibq_buf5_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_5_5_125 = (((_buf_valid_in_5_5_124 | ibq_buf5_sel_n_lsb) & (~buf_valid_p[4])) | ((~(curr_ipq_6_2[2] & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[4]))
    buf_valid_in_5_5 <= (_buf_valid_in_5_5_125 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_6_6_126 = (ibq_buf6_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_6_6_127 = (((_buf_valid_in_6_6_126 | ibq_buf6_sel_n_lsb) & (~buf_valid_p[5])) | ((~(curr_ipq_6_2[3] & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[5]))
    buf_valid_in_6_6 <= (_buf_valid_in_6_6_127 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    _buf_valid_in_7_7_128 = (ibq_buf7_sel_lsb & (~(ftu_fetch_thr_c & (ibu_empty | ((pku_pick_p | pku_flush_buffer0) & buf7to1_empty)))))
    _buf_valid_in_7_7_129 = (((_buf_valid_in_7_7_128 | ibq_buf7_sel_n_lsb) & (~buf_valid_p[6])) | ((~(curr_ipq_6_2[4] & (pku_pick_p | pku_flush_buffer0))) & buf_valid_p[6]))
    buf_valid_in_7_7 <= (_buf_valid_in_7_7_129 | ((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)))
    buf_valid_in <= cat(
      buf_valid_in_7_7, buf_valid_in_6_6, buf_valid_in_5_5, buf_valid_in_4_4, buf_valid_in_3_3,
      buf_valid_in_2_2, buf_valid_in_1_1, buf_valid_in_0_0
    )
    buf_valid_din_0_0 <= (buf_valid_in_0_0 | (((ftu_exception_valid_c & ftu_fetch_thr_c) & (~ftu_redirect_bf)) & (~pku_flush_upper_buffer)))
    _buf_valid_din_7_1_130 = cat(
      buf_valid_in_7_7, buf_valid_in_6_6, buf_valid_in_5_5, buf_valid_in_4_4, buf_valid_in_3_3,
      buf_valid_in_2_2, buf_valid_in_1_1
    )
    buf_valid_din_7_1 <= (((~pku_flush_upper_buffer) & (~instr_sf_valid_except_p)).replicate(7) & _buf_valid_din_7_1_130)
    buf_valid_din <= cat(buf_valid_din_7_1, buf_valid_din_0_0)
    cur_fpq <= cat(cur_fp_7to2_dout, cur_fp_1_dout)
    curr_ipq_0_0 <= next_ip_7to2_dout[0]
    curr_ipq_6_2 <= next_ip_7to2_dout[5..1]
    curr_ipq <= cat(curr_ipq_6_2, next_ip_1_dout, curr_ipq_0_0)
  end
end

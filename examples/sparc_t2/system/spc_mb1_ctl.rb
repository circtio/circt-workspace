# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_mb1_ctl.v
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

# design/sys/iop/spc/rtl/spc_mb1_ctl.v:35 (fixed configuration)
class SpcMb1Ctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_mb1_ctl"
  end

  output :scan_out
  output :mb1_done
  output :mb1_run
  output :mb1_addr, width: 16
  output :mb1_cmpsel, width: 5
  output :mb1_write_data, width: 8
  output :mb1_tsa0_read_en
  output :mb1_tsa0_write_en
  output :mb1_tsa1_read_en
  output :mb1_tsa1_write_en
  output :mb1_tca_read_en
  output :mb1_tca_write_en
  output :mb1_scp0_read_en
  output :mb1_scp0_write_en
  output :mb1_scp1_read_en
  output :mb1_scp1_write_en
  output :mb1_mra0_read_en
  output :mb1_mra0_write_en
  output :mb1_mra1_read_en
  output :mb1_mra1_write_en
  output :mb1_mbist_fail
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_clk_stop
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :mb2_misc_pmen
  input :mbist_start
  input :mbist_bisi_mode
  input :mbist_user_mode
  input :mmu_mbi_mra0_fail
  input :mmu_mbi_mra1_fail
  input :mmu_mbi_scp0_fail
  input :mmu_mbi_scp1_fail
  input :tlu_mbi_tsa0_fail
  input :tlu_mbi_tsa1_fail
  input :tlu_mbi_tca_fail

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :pmen_scanin
  wire :pmen_scanout
  wire :start_in
  wire :misc_pmen_
  wire :pmem_unused
  wire :clock_enable
  wire :l1clk_pm1
  wire :input_signals_reg_scanin
  wire :input_signals_reg_scanout
  wire :bisi_mode
  wire :user_mode
  wire :mb_enable_reg_scanin
  wire :mb_enable_reg_scanout
  wire :mb_enable
  wire :mb_enable_out
  wire :start
  wire :config_reg_scanin
  wire :config_reg_scanout
  wire :config_in, width: 2
  wire :config_out, width: 2
  wire :start_transition
  wire :end_transition
  wire :reset_engine
  wire :loop_again
  wire :run
  wire :loop_again_reg_scanin
  wire :loop_again_reg_scanout
  wire :stop_engine_l
  wire :stop_engine_l_q
  wire :mb_user_loop_mode
  wire :array_usr_reg_scanin
  wire :array_usr_reg_scanout
  wire :user_array_in, width: 4
  wire :user_array, width: 4
  wire :user_addr_mode_reg_scanin
  wire :user_addr_mode_reg_scanout
  wire :user_addr_mode_in
  wire :user_addr_mode
  wire :user_start_addr_reg_scanin
  wire :user_start_addr_reg_scanout
  wire :user_start_addr_in, width: 5
  wire :user_start_addr, width: 5
  wire :user_stop_addr_reg_scanin
  wire :user_stop_addr_reg_scanout
  wire :user_stop_addr_in, width: 5
  wire :user_stop_addr, width: 5
  wire :user_incr_addr_reg_scanin
  wire :user_incr_addr_reg_scanout
  wire :user_incr_addr_in, width: 5
  wire :user_incr_addr, width: 5
  wire :user_data_mode_reg_scanin
  wire :user_data_mode_reg_scanout
  wire :user_data_mode_in
  wire :user_data_mode
  wire :user_data_reg_scanin
  wire :user_data_reg_scanout
  wire :user_data_in, width: 8
  wire :user_data, width: 8
  wire :user_cmpselinc_hold_reg_scanin
  wire :user_cmpselinc_hold_reg_scanout
  wire :user_cmpselinc_hold_in
  wire :user_cmpselinc_hold
  wire :user_cmpsel_reg_scanin
  wire :user_cmpsel_reg_scanout
  wire :user_cmpsel_in, width: 3
  wire :user_cmpsel, width: 3
  wire :user_loop_mode_reg_scanin
  wire :user_loop_mode_reg_scanout
  wire :user_loop_mode_in
  wire :user_loop_mode
  wire :ten_n_mode_reg_scanin
  wire :ten_n_mode_reg_scanout
  wire :ten_n_mode_in
  wire :ten_n_mode
  wire :user_bisi_wr_mode_reg_scanin
  wire :user_bisi_wr_mode_reg_scanout
  wire :user_bisi_wr_mode_in
  wire :user_bisi_wr_mode
  wire :user_bisi_rd_mode_reg_scanin
  wire :user_bisi_rd_mode_reg_scanout
  wire :user_bisi_rd_mode_in
  wire :user_bisi_rd_mode
  wire :mb_user_data_mode
  wire :mb_user_addr_mode
  wire :mb_user_cmpselinc_hold
  wire :mb_ten_n_mode
  wire :mb_user_bisi_wr_mode
  wire :mb_user_bisi_rd_mode
  wire :mb_user_bisi_rw_mode
  wire :mb_default_bisi
  wire :cntl_reg_scanin
  wire :cntl_reg_scanout
  wire :cntl_in, width: 35
  wire :cntl_out, width: 35
  wire :run3
  wire :cntl_algr, width: 16
  wire :next_algr, width: 16
  wire :sel_nextaddr_reset
  wire :sel_nextaddr_restart
  wire :overflow
  wire :sel_nextaddr_incred
  wire :cout_rw
  wire :sel_nextaddr_same
  wire :start_addr, width: 5
  wire :restart_addr, width: 5
  wire :incred_addr, width: 5
  wire :cntl_addr, width: 5
  wire :cntl_rw, width: 3
  wire :next_rw, width: 3
  wire :cntl_msb
  wire :cntl_bisi
  wire :cntl_array_sel, width: 4
  wire :last_array
  wire :cntl_cmp_sel, width: 3
  wire :sel_cmp_pass
  wire :cntl_data_sel, width: 2
  wire :cntl_addr_mix
  wire :addr_mix
  wire :cntl_march_element, width: 4
  wire :sel_march_1_pass
  wire :cout_addr
  wire :upaddr
  wire :march_0
  wire :march_1
  wire :march_2
  wire :march_6
  wire :march_7
  wire :march_element_pre, width: 4
  wire :march_pre_0
  wire :march_pre_1
  wire :march_pre_2
  wire :march_pre_6
  wire :march_pre_7
  wire :upaddr_pre
  wire :incr_addr, width: 5
  wire :stop_addr, width: 5
  wire :sel_rw_pass
  wire :one_cycle_march
  wire :march_5
  wire :five_cycle_march
  wire :march_8
  wire :two_cycle_march
  wire :mem_wr_pbi
  wire :march_3
  wire :march_4
  wire :rw_1
  wire :rw_0
  wire :rw_4
  wire :mem_wr
  wire :bisi_wr_mode
  wire :bisi_rd_mode
  wire :mem_rd_pbi
  wire :mem_rd
  wire :adj_addr, width: 5
  wire :rw_3
  wire :mem_addr1, width: 5
  wire :true_data_l
  wire :rw_2
  wire :true_data
  wire :data_pat_sel, width: 8
  wire :mem_data, width: 8
  wire :array_0
  wire :array_1
  wire :array_2
  wire :array_3
  wire :array_4
  wire :array_5
  wire :array_6
  wire :mem_addr, width: 5
  wire :array_sel, width: 4
  wire :cmp_2
  wire :cmp_sel, width: 3
  wire :cmp_3
  wire :cmp_4
  wire :march_element, width: 4
  wire :rw, width: 3
  wire :array_sel_cntl_out, width: 4
  wire :array_sel_reg_scanin
  wire :array_sel_reg_scanout
  wire :array_sel_out, width: 4
  wire :cmp_sel_cntl_out, width: 3
  wire :cmp_sel_reg_scanin
  wire :cmp_sel_reg_scanout
  wire :cmp_sel_out, width: 3
  wire :march_element_cntl_out, width: 4
  wire :marche_element_reg_scanin
  wire :marche_element_reg_scanout
  wire :march_element_out, width: 4
  wire :sel_rw_1_pass
  wire :sel_rw_2_pass
  wire :sel_rw_5_pass
  wire :cmp_decoded_arrays
  wire :mb_cmp_sel, width: 5
  wire :mb_addr, width: 5
  wire :mb_write_data, width: 8
  wire :mb_array_0_rd
  wire :mb_array_1_rd
  wire :mb_array_2_rd
  wire :mb_array_3_rd
  wire :mb_array_4_rd
  wire :mb_array_5_rd
  wire :mb_array_6_rd
  wire :mb_array_0_wr
  wire :mb_array_1_wr
  wire :mb_array_2_wr
  wire :mb_array_3_wr
  wire :mb_array_4_wr
  wire :mb_array_5_wr
  wire :mb_array_6_wr
  wire :mb_run
  wire :msb_latch_scanin
  wire :msb_latch_scanout
  wire :msb_in
  wire :msb_out
  wire :mb_done
  wire :done_delay, width: 5
  wire :run3_transition_reg_scanin
  wire :run3_transition_reg_scanout
  wire :run3_out
  wire :run3_transition
  wire :done_delay_reg_scanin
  wire :done_delay_reg_scanout
  wire :done_delay_in, width: 5
  wire :mra0_fail
  wire :mra0_fail_sticky
  wire :mra1_fail
  wire :mra1_fail_sticky
  wire :scp0_fail
  wire :scp0_fail_sticky
  wire :scp1_fail
  wire :scp1_fail_sticky
  wire :tsa0_fail
  wire :tsa0_fail_sticky
  wire :tsa1_fail
  wire :tsa1_fail_sticky
  wire :tca_fail
  wire :tca_fail_sticky
  wire :fail_reg_scanin
  wire :fail_reg_scanout
  wire :mbist_fail_sticky
  wire :mbist_fail_array
  wire :valid_fail
  wire :mb_fail
  wire :out_mb_tcu_done_reg_scanin
  wire :out_mb_tcu_done_reg_scanout
  wire :mb_done_out
  wire :out_mb_tcu_fail_reg_scanin
  wire :out_mb_tcu_fail_reg_scanout
  wire :mb_fail_out
  wire :out_cmp_sel_reg_scanin
  wire :out_cmp_sel_reg_scanout
  wire :mb_cmpsel_out, width: 5
  wire :out_run_mb_arrays_reg_scanin
  wire :out_run_mb_arrays_reg_scanout
  wire :mb_run_out
  wire :out_data_mb_arrays_reg_scanin
  wire :out_data_mb_arrays_reg_scanout
  wire :mb_write_data_out, width: 8
  wire :out_addr_mb_arrays_reg_scanin
  wire :out_addr_mb_arrays_reg_scanout
  wire :mb_addr_out, width: 5
  wire :out_wr_mb_arrays_reg_scanin
  wire :out_wr_mb_arrays_reg_scanout
  wire :mb_array_0_wr_out
  wire :mb_array_1_wr_out
  wire :mb_array_2_wr_out
  wire :mb_array_3_wr_out
  wire :mb_array_4_wr_out
  wire :mb_array_5_wr_out
  wire :mb_array_6_wr_out
  wire :out_rd_mb_arrays_reg_scanin
  wire :out_rd_mb_arrays_reg_scanout
  wire :mb_array_0_rd_out
  wire :mb_array_1_rd_out
  wire :mb_array_2_rd_out
  wire :mb_array_3_rd_out
  wire :mb_array_4_rd_out
  wire :mb_array_5_rd_out
  wire :mb_array_6_rd_out
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :pmen_din, width: 3
  wire :pmen_dout, width: 3
  wire :input_signals_reg_din, width: 2
  wire :input_signals_reg_dout, width: 2
  wire :config_reg_dout, width: 2
  wire :array_usr_reg_dout, width: 4
  wire :user_start_addr_reg_dout, width: 5
  wire :user_stop_addr_reg_dout, width: 5
  wire :user_incr_addr_reg_dout, width: 5
  wire :user_data_reg_dout, width: 8
  wire :user_cmpsel_reg_dout, width: 3
  wire :cntl_reg_din, width: 24
  wire :cntl_reg_dout, width: 24
  wire :array_sel_reg_dout, width: 4
  wire :cmp_sel_reg_dout, width: 3
  wire :done_delay_reg_dout, width: 5
  wire :fail_reg_din, width: 7
  wire :fail_reg_dout, width: 7
  wire :out_cmp_sel_reg_dout, width: 5
  wire :out_data_mb_arrays_reg_dout, width: 8
  wire :out_addr_mb_arrays_reg_dout, width: 5
  wire :out_wr_mb_arrays_reg_din, width: 7
  wire :out_wr_mb_arrays_reg_dout, width: 7
  wire :out_rd_mb_arrays_reg_din, width: 7
  wire :out_rd_mb_arrays_reg_dout, width: 7
  wire :config_in_1_1
  wire :cntl_in_2_0, width: 3
  wire :cntl_in_7_3, width: 5
  wire :cntl_in_34_19, width: 16
  wire :cntl_out_7_0, width: 8
  wire :cntl_out_34_19, width: 16

  instance :clkgen, SpcMb1Ctll1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pmen, SpcMb1CtlmsffCtlMacroWidth3
  port :pmen_din => [:pmen, :din]
  port :l1clk => [:pmen, :l1clk]
  port :pmen_scanin => [:pmen, :scan_in]
  port :siclk => [:pmen, :siclk]
  port :soclk => [:pmen, :soclk]
  port [:pmen, :dout] => :pmen_dout
  port [:pmen, :scan_out] => :pmen_scanout

  instance :clkgen_pm1, SpcMb1Ctll1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :clock_enable => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :input_signals_reg, SpcMb1CtlmsffCtlMacroWidth2
  port :input_signals_reg_din => [:input_signals_reg, :din]
  port :l1clk => [:input_signals_reg, :l1clk]
  port :input_signals_reg_scanin => [:input_signals_reg, :scan_in]
  port :siclk => [:input_signals_reg, :siclk]
  port :soclk => [:input_signals_reg, :soclk]
  port [:input_signals_reg, :dout] => :input_signals_reg_dout
  port [:input_signals_reg, :scan_out] => :input_signals_reg_scanout

  instance :mb_enable_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :mb_enable => [:mb_enable_reg, :din]
  port :l1clk_pm1 => [:mb_enable_reg, :l1clk]
  port :mb_enable_reg_scanin => [:mb_enable_reg, :scan_in]
  port :siclk => [:mb_enable_reg, :siclk]
  port :soclk => [:mb_enable_reg, :soclk]
  port [:mb_enable_reg, :dout] => :mb_enable_out
  port [:mb_enable_reg, :scan_out] => :mb_enable_reg_scanout

  instance :config_reg, SpcMb1CtlmsffCtlMacroWidth2
  port :config_in => [:config_reg, :din]
  port :l1clk_pm1 => [:config_reg, :l1clk]
  port :config_reg_scanin => [:config_reg, :scan_in]
  port :siclk => [:config_reg, :siclk]
  port :soclk => [:config_reg, :soclk]
  port [:config_reg, :dout] => :config_reg_dout
  port [:config_reg, :scan_out] => :config_reg_scanout

  instance :loop_again_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :stop_engine_l => [:loop_again_reg, :din]
  port :l1clk_pm1 => [:loop_again_reg, :l1clk]
  port :loop_again_reg_scanin => [:loop_again_reg, :scan_in]
  port :siclk => [:loop_again_reg, :siclk]
  port :soclk => [:loop_again_reg, :soclk]
  port [:loop_again_reg, :dout] => :stop_engine_l_q
  port [:loop_again_reg, :scan_out] => :loop_again_reg_scanout

  instance :array_usr_reg, SpcMb1CtlmsffCtlMacroWidth4
  port :user_array_in => [:array_usr_reg, :din]
  port :l1clk_pm1 => [:array_usr_reg, :l1clk]
  port :array_usr_reg_scanin => [:array_usr_reg, :scan_in]
  port :siclk => [:array_usr_reg, :siclk]
  port :soclk => [:array_usr_reg, :soclk]
  port [:array_usr_reg, :dout] => :array_usr_reg_dout
  port [:array_usr_reg, :scan_out] => :array_usr_reg_scanout

  instance :user_addr_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_addr_mode_in => [:user_addr_mode_reg, :din]
  port :l1clk_pm1 => [:user_addr_mode_reg, :l1clk]
  port :user_addr_mode_reg_scanin => [:user_addr_mode_reg, :scan_in]
  port :siclk => [:user_addr_mode_reg, :siclk]
  port :soclk => [:user_addr_mode_reg, :soclk]
  port [:user_addr_mode_reg, :dout] => :user_addr_mode
  port [:user_addr_mode_reg, :scan_out] => :user_addr_mode_reg_scanout

  instance :user_start_addr_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :user_start_addr_in => [:user_start_addr_reg, :din]
  port :l1clk_pm1 => [:user_start_addr_reg, :l1clk]
  port :user_start_addr_reg_scanin => [:user_start_addr_reg, :scan_in]
  port :siclk => [:user_start_addr_reg, :siclk]
  port :soclk => [:user_start_addr_reg, :soclk]
  port [:user_start_addr_reg, :dout] => :user_start_addr_reg_dout
  port [:user_start_addr_reg, :scan_out] => :user_start_addr_reg_scanout

  instance :user_stop_addr_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :user_stop_addr_in => [:user_stop_addr_reg, :din]
  port :l1clk_pm1 => [:user_stop_addr_reg, :l1clk]
  port :user_stop_addr_reg_scanin => [:user_stop_addr_reg, :scan_in]
  port :siclk => [:user_stop_addr_reg, :siclk]
  port :soclk => [:user_stop_addr_reg, :soclk]
  port [:user_stop_addr_reg, :dout] => :user_stop_addr_reg_dout
  port [:user_stop_addr_reg, :scan_out] => :user_stop_addr_reg_scanout

  instance :user_incr_addr_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :user_incr_addr_in => [:user_incr_addr_reg, :din]
  port :l1clk_pm1 => [:user_incr_addr_reg, :l1clk]
  port :user_incr_addr_reg_scanin => [:user_incr_addr_reg, :scan_in]
  port :siclk => [:user_incr_addr_reg, :siclk]
  port :soclk => [:user_incr_addr_reg, :soclk]
  port [:user_incr_addr_reg, :dout] => :user_incr_addr_reg_dout
  port [:user_incr_addr_reg, :scan_out] => :user_incr_addr_reg_scanout

  instance :user_data_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_data_mode_in => [:user_data_mode_reg, :din]
  port :l1clk_pm1 => [:user_data_mode_reg, :l1clk]
  port :user_data_mode_reg_scanin => [:user_data_mode_reg, :scan_in]
  port :siclk => [:user_data_mode_reg, :siclk]
  port :soclk => [:user_data_mode_reg, :soclk]
  port [:user_data_mode_reg, :dout] => :user_data_mode
  port [:user_data_mode_reg, :scan_out] => :user_data_mode_reg_scanout

  instance :user_data_reg, SpcMb1CtlmsffCtlMacroWidth8
  port :user_data_in => [:user_data_reg, :din]
  port :l1clk_pm1 => [:user_data_reg, :l1clk]
  port :user_data_reg_scanin => [:user_data_reg, :scan_in]
  port :siclk => [:user_data_reg, :siclk]
  port :soclk => [:user_data_reg, :soclk]
  port [:user_data_reg, :dout] => :user_data_reg_dout
  port [:user_data_reg, :scan_out] => :user_data_reg_scanout

  instance :user_cmpselinc_hold_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_cmpselinc_hold_in => [:user_cmpselinc_hold_reg, :din]
  port :l1clk_pm1 => [:user_cmpselinc_hold_reg, :l1clk]
  port :user_cmpselinc_hold_reg_scanin => [:user_cmpselinc_hold_reg, :scan_in]
  port :siclk => [:user_cmpselinc_hold_reg, :siclk]
  port :soclk => [:user_cmpselinc_hold_reg, :soclk]
  port [:user_cmpselinc_hold_reg, :dout] => :user_cmpselinc_hold
  port [:user_cmpselinc_hold_reg, :scan_out] => :user_cmpselinc_hold_reg_scanout

  instance :user_cmpsel_reg, SpcMb1CtlmsffCtlMacroWidth3
  port :user_cmpsel_in => [:user_cmpsel_reg, :din]
  port :l1clk_pm1 => [:user_cmpsel_reg, :l1clk]
  port :user_cmpsel_reg_scanin => [:user_cmpsel_reg, :scan_in]
  port :siclk => [:user_cmpsel_reg, :siclk]
  port :soclk => [:user_cmpsel_reg, :soclk]
  port [:user_cmpsel_reg, :dout] => :user_cmpsel_reg_dout
  port [:user_cmpsel_reg, :scan_out] => :user_cmpsel_reg_scanout

  instance :user_loop_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_loop_mode_in => [:user_loop_mode_reg, :din]
  port :l1clk_pm1 => [:user_loop_mode_reg, :l1clk]
  port :user_loop_mode_reg_scanin => [:user_loop_mode_reg, :scan_in]
  port :siclk => [:user_loop_mode_reg, :siclk]
  port :soclk => [:user_loop_mode_reg, :soclk]
  port [:user_loop_mode_reg, :dout] => :user_loop_mode
  port [:user_loop_mode_reg, :scan_out] => :user_loop_mode_reg_scanout

  instance :ten_n_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :ten_n_mode_in => [:ten_n_mode_reg, :din]
  port :l1clk_pm1 => [:ten_n_mode_reg, :l1clk]
  port :ten_n_mode_reg_scanin => [:ten_n_mode_reg, :scan_in]
  port :siclk => [:ten_n_mode_reg, :siclk]
  port :soclk => [:ten_n_mode_reg, :soclk]
  port [:ten_n_mode_reg, :dout] => :ten_n_mode
  port [:ten_n_mode_reg, :scan_out] => :ten_n_mode_reg_scanout

  instance :user_bisi_wr_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_bisi_wr_mode_in => [:user_bisi_wr_mode_reg, :din]
  port :l1clk_pm1 => [:user_bisi_wr_mode_reg, :l1clk]
  port :user_bisi_wr_mode_reg_scanin => [:user_bisi_wr_mode_reg, :scan_in]
  port :siclk => [:user_bisi_wr_mode_reg, :siclk]
  port :soclk => [:user_bisi_wr_mode_reg, :soclk]
  port [:user_bisi_wr_mode_reg, :dout] => :user_bisi_wr_mode
  port [:user_bisi_wr_mode_reg, :scan_out] => :user_bisi_wr_mode_reg_scanout

  instance :user_bisi_rd_mode_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :user_bisi_rd_mode_in => [:user_bisi_rd_mode_reg, :din]
  port :l1clk_pm1 => [:user_bisi_rd_mode_reg, :l1clk]
  port :user_bisi_rd_mode_reg_scanin => [:user_bisi_rd_mode_reg, :scan_in]
  port :siclk => [:user_bisi_rd_mode_reg, :siclk]
  port :soclk => [:user_bisi_rd_mode_reg, :soclk]
  port [:user_bisi_rd_mode_reg, :dout] => :user_bisi_rd_mode
  port [:user_bisi_rd_mode_reg, :scan_out] => :user_bisi_rd_mode_reg_scanout

  instance :cntl_reg, SpcMb1CtlmsffCtlMacroWidth24
  port :cntl_reg_din => [:cntl_reg, :din]
  port :l1clk_pm1 => [:cntl_reg, :l1clk]
  port :cntl_reg_scanin => [:cntl_reg, :scan_in]
  port :siclk => [:cntl_reg, :siclk]
  port :soclk => [:cntl_reg, :soclk]
  port [:cntl_reg, :dout] => :cntl_reg_dout
  port [:cntl_reg, :scan_out] => :cntl_reg_scanout

  instance :array_sel_reg, SpcMb1CtlmsffCtlMacroWidth4
  port :array_sel => [:array_sel_reg, :din]
  port :l1clk_pm1 => [:array_sel_reg, :l1clk]
  port :array_sel_reg_scanin => [:array_sel_reg, :scan_in]
  port :siclk => [:array_sel_reg, :siclk]
  port :soclk => [:array_sel_reg, :soclk]
  port [:array_sel_reg, :dout] => :array_sel_reg_dout
  port [:array_sel_reg, :scan_out] => :array_sel_reg_scanout

  instance :cmp_sel_reg, SpcMb1CtlmsffCtlMacroWidth3
  port :cmp_sel => [:cmp_sel_reg, :din]
  port :l1clk_pm1 => [:cmp_sel_reg, :l1clk]
  port :cmp_sel_reg_scanin => [:cmp_sel_reg, :scan_in]
  port :siclk => [:cmp_sel_reg, :siclk]
  port :soclk => [:cmp_sel_reg, :soclk]
  port [:cmp_sel_reg, :dout] => :cmp_sel_reg_dout
  port [:cmp_sel_reg, :scan_out] => :cmp_sel_reg_scanout

  instance :marche_element_reg, SpcMb1CtlmsffCtlMacroWidth4
  port :march_element => [:marche_element_reg, :din]
  port :l1clk_pm1 => [:marche_element_reg, :l1clk]
  port :marche_element_reg_scanin => [:marche_element_reg, :scan_in]
  port :siclk => [:marche_element_reg, :siclk]
  port :soclk => [:marche_element_reg, :soclk]
  port [:marche_element_reg, :dout] => :march_element_out
  port [:marche_element_reg, :scan_out] => :marche_element_reg_scanout

  instance :msb_latch, SpcMb1CtlmsffCtlMacroWidth1
  port :msb_in => [:msb_latch, :din]
  port :l1clk_pm1 => [:msb_latch, :l1clk]
  port :msb_latch_scanin => [:msb_latch, :scan_in]
  port :siclk => [:msb_latch, :siclk]
  port :soclk => [:msb_latch, :soclk]
  port [:msb_latch, :dout] => :msb_out
  port [:msb_latch, :scan_out] => :msb_latch_scanout

  instance :run3_transition_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :run3 => [:run3_transition_reg, :din]
  port :l1clk_pm1 => [:run3_transition_reg, :l1clk]
  port :run3_transition_reg_scanin => [:run3_transition_reg, :scan_in]
  port :siclk => [:run3_transition_reg, :siclk]
  port :soclk => [:run3_transition_reg, :soclk]
  port [:run3_transition_reg, :dout] => :run3_out
  port [:run3_transition_reg, :scan_out] => :run3_transition_reg_scanout

  instance :done_delay_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :done_delay_in => [:done_delay_reg, :din]
  port :l1clk_pm1 => [:done_delay_reg, :l1clk]
  port :done_delay_reg_scanin => [:done_delay_reg, :scan_in]
  port :siclk => [:done_delay_reg, :siclk]
  port :soclk => [:done_delay_reg, :soclk]
  port [:done_delay_reg, :dout] => :done_delay_reg_dout
  port [:done_delay_reg, :scan_out] => :done_delay_reg_scanout

  instance :fail_reg, SpcMb1CtlmsffCtlMacroWidth7
  port :fail_reg_din => [:fail_reg, :din]
  port :l1clk_pm1 => [:fail_reg, :l1clk]
  port :fail_reg_scanin => [:fail_reg, :scan_in]
  port :siclk => [:fail_reg, :siclk]
  port :soclk => [:fail_reg, :soclk]
  port [:fail_reg, :dout] => :fail_reg_dout
  port [:fail_reg, :scan_out] => :fail_reg_scanout

  instance :out_mb_tcu_done_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :mb_done => [:out_mb_tcu_done_reg, :din]
  port :l1clk_pm1 => [:out_mb_tcu_done_reg, :l1clk]
  port :out_mb_tcu_done_reg_scanin => [:out_mb_tcu_done_reg, :scan_in]
  port :siclk => [:out_mb_tcu_done_reg, :siclk]
  port :soclk => [:out_mb_tcu_done_reg, :soclk]
  port [:out_mb_tcu_done_reg, :dout] => :mb_done_out
  port [:out_mb_tcu_done_reg, :scan_out] => :out_mb_tcu_done_reg_scanout

  instance :out_mb_tcu_fail_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :mb_fail => [:out_mb_tcu_fail_reg, :din]
  port :l1clk_pm1 => [:out_mb_tcu_fail_reg, :l1clk]
  port :out_mb_tcu_fail_reg_scanin => [:out_mb_tcu_fail_reg, :scan_in]
  port :siclk => [:out_mb_tcu_fail_reg, :siclk]
  port :soclk => [:out_mb_tcu_fail_reg, :soclk]
  port [:out_mb_tcu_fail_reg, :dout] => :mb_fail_out
  port [:out_mb_tcu_fail_reg, :scan_out] => :out_mb_tcu_fail_reg_scanout

  instance :out_cmp_sel_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :mb_cmp_sel => [:out_cmp_sel_reg, :din]
  port :l1clk_pm1 => [:out_cmp_sel_reg, :l1clk]
  port :out_cmp_sel_reg_scanin => [:out_cmp_sel_reg, :scan_in]
  port :siclk => [:out_cmp_sel_reg, :siclk]
  port :soclk => [:out_cmp_sel_reg, :soclk]
  port [:out_cmp_sel_reg, :dout] => :out_cmp_sel_reg_dout
  port [:out_cmp_sel_reg, :scan_out] => :out_cmp_sel_reg_scanout

  instance :out_run_mb_arrays_reg, SpcMb1CtlmsffCtlMacroWidth1
  port :mb_run => [:out_run_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_run_mb_arrays_reg, :l1clk]
  port :out_run_mb_arrays_reg_scanin => [:out_run_mb_arrays_reg, :scan_in]
  port :siclk => [:out_run_mb_arrays_reg, :siclk]
  port :soclk => [:out_run_mb_arrays_reg, :soclk]
  port [:out_run_mb_arrays_reg, :dout] => :mb_run_out
  port [:out_run_mb_arrays_reg, :scan_out] => :out_run_mb_arrays_reg_scanout

  instance :out_data_mb_arrays_reg, SpcMb1CtlmsffCtlMacroWidth8
  port :mb_write_data => [:out_data_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_data_mb_arrays_reg, :l1clk]
  port :out_data_mb_arrays_reg_scanin => [:out_data_mb_arrays_reg, :scan_in]
  port :siclk => [:out_data_mb_arrays_reg, :siclk]
  port :soclk => [:out_data_mb_arrays_reg, :soclk]
  port [:out_data_mb_arrays_reg, :dout] => :out_data_mb_arrays_reg_dout
  port [:out_data_mb_arrays_reg, :scan_out] => :out_data_mb_arrays_reg_scanout

  instance :out_addr_mb_arrays_reg, SpcMb1CtlmsffCtlMacroWidth5
  port :mb_addr => [:out_addr_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_addr_mb_arrays_reg, :l1clk]
  port :out_addr_mb_arrays_reg_scanin => [:out_addr_mb_arrays_reg, :scan_in]
  port :siclk => [:out_addr_mb_arrays_reg, :siclk]
  port :soclk => [:out_addr_mb_arrays_reg, :soclk]
  port [:out_addr_mb_arrays_reg, :dout] => :out_addr_mb_arrays_reg_dout
  port [:out_addr_mb_arrays_reg, :scan_out] => :out_addr_mb_arrays_reg_scanout

  instance :out_wr_mb_arrays_reg, SpcMb1CtlmsffCtlMacroWidth7
  port :out_wr_mb_arrays_reg_din => [:out_wr_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_wr_mb_arrays_reg, :l1clk]
  port :out_wr_mb_arrays_reg_scanin => [:out_wr_mb_arrays_reg, :scan_in]
  port :siclk => [:out_wr_mb_arrays_reg, :siclk]
  port :soclk => [:out_wr_mb_arrays_reg, :soclk]
  port [:out_wr_mb_arrays_reg, :dout] => :out_wr_mb_arrays_reg_dout
  port [:out_wr_mb_arrays_reg, :scan_out] => :out_wr_mb_arrays_reg_scanout

  instance :out_rd_mb_arrays_reg, SpcMb1CtlmsffCtlMacroWidth7
  port :out_rd_mb_arrays_reg_din => [:out_rd_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_rd_mb_arrays_reg, :l1clk]
  port :out_rd_mb_arrays_reg_scanin => [:out_rd_mb_arrays_reg, :scan_in]
  port :siclk => [:out_rd_mb_arrays_reg, :siclk]
  port :soclk => [:out_rd_mb_arrays_reg, :soclk]
  port [:out_rd_mb_arrays_reg, :dout] => :out_rd_mb_arrays_reg_dout
  port [:out_rd_mb_arrays_reg, :scan_out] => :out_rd_mb_arrays_reg_scanout

  instance :spares, SpcMb1CtlspareCtlMacroNum2
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= tcu_clk_stop
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    se <= tcu_scan_en
    clock_enable <= ((((start_in | mb1_done) | mb1_run) | mb1_mbist_fail) | misc_pmen_)
    mb_enable <= mb_enable_out
    start <= mux(user_mode, (mb_enable_out & start_in), start_in)
    start_transition <= (config_out[0] & (~config_out[1]))
    end_transition <= ((~config_out[0]) & config_out[1])
    reset_engine <= ((start_transition | loop_again) | end_transition)
    run <= config_out[1]
    loop_again <= mux(mb_user_loop_mode, (stop_engine_l & (~stop_engine_l_q)), lit(0, width: 1))
    user_array_in <= user_array
    user_addr_mode_in <= user_addr_mode
    user_start_addr_in <= user_start_addr
    user_stop_addr_in <= user_stop_addr
    user_incr_addr_in <= user_incr_addr
    user_data_mode_in <= user_data_mode
    user_data_in <= user_data
    user_cmpselinc_hold_in <= user_cmpselinc_hold
    user_cmpsel_in <= user_cmpsel
    user_loop_mode_in <= user_loop_mode
    ten_n_mode_in <= ten_n_mode
    user_bisi_wr_mode_in <= user_bisi_wr_mode
    user_bisi_rd_mode_in <= user_bisi_rd_mode
    mb_user_data_mode <= (user_mode & user_data_mode)
    mb_user_addr_mode <= (user_mode & user_addr_mode)
    mb_user_cmpselinc_hold <= (user_mode & user_cmpselinc_hold)
    mb_ten_n_mode <= (user_mode & ten_n_mode)
    mb_user_loop_mode <= (user_mode & user_loop_mode)
    mb_user_bisi_wr_mode <= ((user_mode & user_bisi_wr_mode) & bisi_mode)
    mb_user_bisi_rd_mode <= ((user_mode & user_bisi_rd_mode) & bisi_mode)
    mb_user_bisi_rw_mode <= ((((~user_bisi_wr_mode) & (~user_bisi_rd_mode)) | (user_bisi_wr_mode & user_bisi_rd_mode)) & bisi_mode)
    mb_default_bisi <= (bisi_mode & (~user_mode))
    sel_nextaddr_reset <= reset_engine
    sel_nextaddr_restart <= (((~reset_engine) & run3) & overflow)
    sel_nextaddr_incred <= ((((~reset_engine) & run3) & (~overflow)) & cout_rw)
    sel_nextaddr_same <= (~((sel_nextaddr_reset | sel_nextaddr_restart) | sel_nextaddr_incred))
    cntl_msb <= (start_in & cntl_reg_dout[23])
    cntl_bisi <= mux((mb_default_bisi | mb_user_bisi_rw_mode), cntl_reg_dout[22], lit(1, width: 1))
    cntl_array_sel <= mux((last_array | user_mode), lit(15, width: 4), cntl_reg_dout[21..18])
    cntl_cmp_sel <= mux(sel_cmp_pass, lit(7, width: 3), cntl_reg_dout[17..15])
    cntl_data_sel <= mux((bisi_mode | mb_user_data_mode), lit(3, width: 2), cntl_reg_dout[14..13])
    cntl_addr_mix <= mux((mb_user_addr_mode | bisi_mode), lit(1, width: 1), cntl_reg_dout[12])
    addr_mix <= mux((mb_user_addr_mode | bisi_mode), lit(0, width: 1), cntl_reg_dout[12])
    cntl_march_element <= mux(sel_march_1_pass, lit(15, width: 4), cntl_reg_dout[11..8])
    cntl_algr <= cat(
      cntl_msb, cntl_bisi, cntl_array_sel, cntl_cmp_sel, cntl_data_sel, cntl_addr_mix,
      cntl_march_element
    )
    next_algr <= mux(cout_addr, (cntl_algr + lit(1, width: 16)).resize(16), cntl_algr)
    upaddr <= (((((march_0 | march_1) | march_2) | march_6) | march_7) | bisi_mode)
    march_element_pre <= next_algr[3..0]
    march_pre_0 <= (march_element_pre == lit(0, width: 4))
    march_pre_1 <= (march_element_pre == lit(1, width: 4))
    march_pre_2 <= (march_element_pre == lit(2, width: 4))
    march_pre_6 <= (march_element_pre == lit(6, width: 4))
    march_pre_7 <= (march_element_pre == lit(7, width: 4))
    upaddr_pre <= ((((march_pre_0 | march_pre_1) | march_pre_2) | march_pre_6) | march_pre_7)
    incr_addr <= mux(mb_user_addr_mode, user_incr_addr, lit(1, width: 5))
    start_addr <= mux(mb_user_addr_mode, user_start_addr, lit(0, width: 5))
    incred_addr <= (cntl_addr + incr_addr).resize(5)
    overflow <= mux(upaddr, ((cntl_addr == stop_addr) & (cntl_rw == lit(7, width: 3))), (((~cntl_addr) == start_addr) & (cntl_rw == lit(7, width: 3))))
    restart_addr <= mux(upaddr_pre, start_addr, (~stop_addr))
    cout_addr <= overflow
    cntl_rw <= mux(sel_rw_pass, lit(7, width: 3), cntl_reg_dout[2..0])
    next_rw <= (cntl_rw + lit(1, width: 3)).resize(3)
    cout_rw <= reduce_and(cntl_rw)
    one_cycle_march <= ((march_0 | march_5) | march_7)
    five_cycle_march <= (march_6 | march_8)
    two_cycle_march <= (~(one_cycle_march | five_cycle_march))
    _mem_wr_pbi_1 = ((march_0 | ((((march_1 | march_2) | march_3) | march_4) & rw_1)) | (march_6 & ((rw_0 | rw_1) | rw_4)))
    mem_wr_pbi <= (run3 & ((_mem_wr_pbi_1 | march_7) | (march_8 & ((rw_0 | rw_1) | rw_4))))
    mem_wr <= mux(bisi_wr_mode, lit(1, width: 1), mux(bisi_rd_mode, lit(0, width: 1), mem_wr_pbi))
    mem_rd_pbi <= (run3 & (~mem_wr))
    mem_rd <= mux(bisi_rd_mode, lit(1, width: 1), mem_rd_pbi)
    cntl_addr <= cntl_reg_dout[7..3]
    adj_addr <= mux((five_cycle_march & (rw_1 | rw_3)), cat(cntl_addr[4..1], (~cntl_addr[0])), cntl_addr)
    mem_addr1 <= mux(upaddr, adj_addr, (~adj_addr))
    _true_data_l_2 = (((((bisi_mode | march_0) | (march_1 & rw_0)) | (march_2 & rw_1)) | (march_3 & rw_0)) | (march_4 & rw_1))
    true_data_l <= (((_true_data_l_2 | march_5) | (march_6 & ((rw_1 | rw_3) | rw_4))) | (march_8 & (rw_0 | rw_2)))
    true_data <= (~true_data_l)
    _data_pat_sel_3 = case_expr(cntl_data_sel, {
      0 => lit(170, width: 8),
      1 => lit(153, width: 8),
      2 => lit(204, width: 8)
    }, default: lit(0, width: 8), width: 8)
    data_pat_sel <= mux(mb_user_data_mode, user_data, mux(bisi_mode, lit(255, width: 8), _data_pat_sel_3))
    mem_data <= mux(true_data, data_pat_sel, (~data_pat_sel))
    stop_addr <= mux(mb_user_addr_mode, user_stop_addr, lit(31, width: 5))
    mem_addr <= mux(addr_mix, cat(mem_addr1[0], mem_addr1[4..1]), mem_addr1)
    array_0 <= (array_sel == lit(0, width: 4))
    array_1 <= (array_sel == lit(1, width: 4))
    array_2 <= (array_sel == lit(2, width: 4))
    array_3 <= (array_sel == lit(3, width: 4))
    array_4 <= (array_sel == lit(4, width: 4))
    array_5 <= (array_sel == lit(5, width: 4))
    array_6 <= (array_sel == lit(6, width: 4))
    last_array <= array_6
    cmp_2 <= (cmp_sel == lit(2, width: 3))
    cmp_3 <= (cmp_sel == lit(3, width: 3))
    cmp_4 <= (cmp_sel == lit(4, width: 3))
    march_0 <= (march_element == lit(0, width: 4))
    march_1 <= (march_element == lit(1, width: 4))
    march_2 <= (march_element == lit(2, width: 4))
    march_3 <= (march_element == lit(3, width: 4))
    march_4 <= (march_element == lit(4, width: 4))
    march_5 <= (march_element == lit(5, width: 4))
    march_6 <= (march_element == lit(6, width: 4))
    march_7 <= (march_element == lit(7, width: 4))
    march_8 <= (march_element == lit(8, width: 4))
    rw_0 <= (rw == lit(0, width: 3))
    rw_1 <= (rw == lit(1, width: 3))
    rw_2 <= (rw == lit(2, width: 3))
    rw_3 <= (rw == lit(3, width: 3))
    rw_4 <= (rw == lit(4, width: 3))
    array_sel_cntl_out <= cntl_reg_dout[21..18]
    array_sel <= mux(reduce_and(array_sel_cntl_out), array_sel_out, mux(user_mode, user_array, array_sel_cntl_out))
    cmp_sel_cntl_out <= cntl_reg_dout[17..15]
    cmp_sel <= mux(reduce_and(cmp_sel_cntl_out), cmp_sel_out, mux(mb_user_cmpselinc_hold, user_cmpsel, cmp_sel_cntl_out))
    march_element_cntl_out <= cntl_reg_dout[11..8]
    march_element <= mux(reduce_and(march_element_cntl_out), march_element_out, march_element_cntl_out)
    rw <= cntl_reg_dout[2..0]
    sel_march_1_pass <= ((bisi_mode | (mb_ten_n_mode & march_5)) | march_8)
    bisi_wr_mode <= mux((mb_default_bisi | mb_user_bisi_rw_mode), ((~cntl_bisi) & run3), (mb_user_bisi_wr_mode & run3))
    bisi_rd_mode <= mux((mb_default_bisi | mb_user_bisi_rw_mode), (cntl_bisi & run3), (mb_user_bisi_rd_mode & run3))
    _sel_cmp_pass_4 = ((((mb_user_cmpselinc_hold | bisi_wr_mode) | (array_0 & cmp_4)) | (array_1 & cmp_4)) | (array_2 & cmp_2))
    sel_cmp_pass <= ((((_sel_cmp_pass_4 | (array_3 & cmp_2)) | (array_4 & cmp_2)) | (array_5 & cmp_3)) | (array_6 & cmp_3))
    sel_rw_1_pass <= (bisi_mode | one_cycle_march)
    sel_rw_2_pass <= two_cycle_march
    sel_rw_5_pass <= five_cycle_march
    sel_rw_pass <= ((((run3 & sel_rw_1_pass) & rw_0) | ((run3 & sel_rw_2_pass) & rw_1)) | ((run3 & sel_rw_5_pass) & rw_4))
    cmp_decoded_arrays <= ((array_0 | array_1) | array_2)
    _mb_cmp_sel_5 = mux((cmp_decoded_arrays & (cmp_sel == lit(4, width: 3))), lit(16, width: 5), cat(lit(0, width: 2), cmp_sel))
    _mb_cmp_sel_6 = mux((cmp_decoded_arrays & (cmp_sel == lit(2, width: 3))), lit(4, width: 5), mux((cmp_decoded_arrays & (cmp_sel == lit(3, width: 3))), lit(8, width: 5), _mb_cmp_sel_5))
    mb_cmp_sel <= mux((cmp_decoded_arrays & (cmp_sel == lit(0, width: 3))), lit(1, width: 5), mux((cmp_decoded_arrays & (cmp_sel == lit(1, width: 3))), lit(2, width: 5), _mb_cmp_sel_6))
    mb_addr <= mem_addr
    mb_write_data <= mem_data
    mb_array_0_rd <= (array_0 & mem_rd)
    mb_array_1_rd <= (array_1 & mem_rd)
    mb_array_2_rd <= (array_2 & mem_rd)
    mb_array_3_rd <= (array_3 & mem_rd)
    mb_array_4_rd <= (array_4 & mem_rd)
    mb_array_5_rd <= (array_5 & mem_rd)
    mb_array_6_rd <= (array_6 & mem_rd)
    mb_array_0_wr <= (array_0 & mem_wr)
    mb_array_1_wr <= (array_1 & mem_wr)
    mb_array_2_wr <= (array_2 & mem_wr)
    mb_array_3_wr <= (array_3 & mem_wr)
    mb_array_4_wr <= (array_4 & mem_wr)
    mb_array_5_wr <= (array_5 & mem_wr)
    mb_array_6_wr <= (array_6 & mem_wr)
    mb_run <= run
    msb_in <= mux(((~start_in) | (mb_user_loop_mode & mb_done)), lit(0, width: 1), mux(cntl_msb, lit(1, width: 1), msb_out))
    stop_engine_l <= (start_in & cntl_msb)
    mb_done <= (msb_out & (done_delay == lit(30, width: 5)))
    run3 <= ((reduce_and(done_delay[4..1]) & (~stop_engine_l)) & start_in)
    run3_transition <= (run3 & (~run3_out))
    _done_delay_in_7 = mux(mb_done, lit(30, width: 5), mux((run & (~run3)), (done_delay + lit(1, width: 5)).resize(5), lit(0, width: 5)))
    done_delay_in <= mux(run3, lit(31, width: 5), _done_delay_in_7)
    mra0_fail <= mux(run3_transition, lit(0, width: 1), (mmu_mbi_mra0_fail | mra0_fail_sticky))
    mra1_fail <= mux(run3_transition, lit(0, width: 1), (mmu_mbi_mra1_fail | mra1_fail_sticky))
    scp0_fail <= mux(run3_transition, lit(0, width: 1), (mmu_mbi_scp0_fail | scp0_fail_sticky))
    scp1_fail <= mux(run3_transition, lit(0, width: 1), (mmu_mbi_scp1_fail | scp1_fail_sticky))
    tsa0_fail <= mux(run3_transition, lit(0, width: 1), (tlu_mbi_tsa0_fail | tsa0_fail_sticky))
    tsa1_fail <= mux(run3_transition, lit(0, width: 1), (tlu_mbi_tsa1_fail | tsa1_fail_sticky))
    tca_fail <= mux(run3_transition, lit(0, width: 1), (tlu_mbi_tca_fail | tca_fail_sticky))
    _mbist_fail_sticky_8 = ((((mra0_fail_sticky | mra1_fail_sticky) | scp0_fail_sticky) | scp1_fail_sticky) | tsa0_fail_sticky)
    mbist_fail_sticky <= ((_mbist_fail_sticky_8 | tsa1_fail_sticky) | tca_fail_sticky)
    _mbist_fail_array_9 = ((((mmu_mbi_mra0_fail | mmu_mbi_mra1_fail) | mmu_mbi_scp0_fail) | mmu_mbi_scp1_fail) | tlu_mbi_tsa0_fail)
    mbist_fail_array <= ((_mbist_fail_array_9 | tlu_mbi_tsa1_fail) | tlu_mbi_tca_fail)
    valid_fail <= (run3 | (stop_engine_l & (~mb_done)))
    mb_fail <= mux(mb_done, mbist_fail_sticky, (mbist_fail_array & valid_fail))
    mb1_run <= mb_run_out
    mb1_write_data <= mb_write_data_out
    mb1_addr <= cat(lit(0, width: 11), mb_addr_out)
    mb1_cmpsel <= mb_cmpsel_out
    mb1_mbist_fail <= mb_fail_out
    mb1_done <= mb_done_out
    mb1_tsa0_write_en <= mb_array_0_wr_out
    mb1_tsa1_write_en <= mb_array_1_wr_out
    mb1_tca_write_en <= mb_array_2_wr_out
    mb1_scp0_write_en <= mb_array_3_wr_out
    mb1_scp1_write_en <= mb_array_4_wr_out
    mb1_mra0_write_en <= mb_array_5_wr_out
    mb1_mra1_write_en <= mb_array_6_wr_out
    mb1_tsa0_read_en <= mb_array_0_rd_out
    mb1_tsa1_read_en <= mb_array_1_rd_out
    mb1_tca_read_en <= mb_array_2_rd_out
    mb1_scp0_read_en <= mb_array_3_rd_out
    mb1_scp1_read_en <= mb_array_4_rd_out
    mb1_mra0_read_en <= mb_array_5_rd_out
    mb1_mra1_read_en <= mb_array_6_rd_out
    pmen_scanin <= scan_in
    input_signals_reg_scanin <= pmen_scanout
    mb_enable_reg_scanin <= input_signals_reg_scanout
    config_reg_scanin <= mb_enable_reg_scanout
    loop_again_reg_scanin <= config_reg_scanout
    array_usr_reg_scanin <= loop_again_reg_scanout
    user_addr_mode_reg_scanin <= array_usr_reg_scanout
    user_start_addr_reg_scanin <= user_addr_mode_reg_scanout
    user_stop_addr_reg_scanin <= user_start_addr_reg_scanout
    user_incr_addr_reg_scanin <= user_stop_addr_reg_scanout
    user_data_mode_reg_scanin <= user_incr_addr_reg_scanout
    user_data_reg_scanin <= user_data_mode_reg_scanout
    user_cmpselinc_hold_reg_scanin <= user_data_reg_scanout
    user_cmpsel_reg_scanin <= user_cmpselinc_hold_reg_scanout
    user_loop_mode_reg_scanin <= user_cmpsel_reg_scanout
    ten_n_mode_reg_scanin <= user_loop_mode_reg_scanout
    user_bisi_wr_mode_reg_scanin <= ten_n_mode_reg_scanout
    user_bisi_rd_mode_reg_scanin <= user_bisi_wr_mode_reg_scanout
    cntl_reg_scanin <= user_bisi_rd_mode_reg_scanout
    array_sel_reg_scanin <= cntl_reg_scanout
    cmp_sel_reg_scanin <= array_sel_reg_scanout
    marche_element_reg_scanin <= cmp_sel_reg_scanout
    msb_latch_scanin <= marche_element_reg_scanout
    run3_transition_reg_scanin <= msb_latch_scanout
    done_delay_reg_scanin <= run3_transition_reg_scanout
    fail_reg_scanin <= done_delay_reg_scanout
    out_mb_tcu_done_reg_scanin <= fail_reg_scanout
    out_mb_tcu_fail_reg_scanin <= out_mb_tcu_done_reg_scanout
    out_cmp_sel_reg_scanin <= out_mb_tcu_fail_reg_scanout
    out_run_mb_arrays_reg_scanin <= out_cmp_sel_reg_scanout
    out_data_mb_arrays_reg_scanin <= out_run_mb_arrays_reg_scanout
    out_addr_mb_arrays_reg_scanin <= out_data_mb_arrays_reg_scanout
    out_wr_mb_arrays_reg_scanin <= out_addr_mb_arrays_reg_scanout
    out_rd_mb_arrays_reg_scanin <= out_wr_mb_arrays_reg_scanout
    spares_scanin <= out_rd_mb_arrays_reg_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    pmen_din <= cat(mbist_start, (~mb2_misc_pmen), lit(0, width: 1))
    pmem_unused <= pmen_dout[0]
    misc_pmen_ <= pmen_dout[1]
    start_in <= pmen_dout[2]
    input_signals_reg_din <= cat(mbist_bisi_mode, mbist_user_mode)
    user_mode <= input_signals_reg_dout[0]
    bisi_mode <= input_signals_reg_dout[1]
    config_out <= config_reg_dout
    user_array <= array_usr_reg_dout
    user_start_addr <= user_start_addr_reg_dout
    user_stop_addr <= user_stop_addr_reg_dout
    user_incr_addr <= user_incr_addr_reg_dout
    user_data <= user_data_reg_dout
    user_cmpsel <= user_cmpsel_reg_dout
    cntl_reg_din <= cat(cntl_in_34_19, cat(cntl_in_7_3, cntl_in_2_0))
    array_sel_out <= array_sel_reg_dout
    cmp_sel_out <= cmp_sel_reg_dout
    done_delay <= done_delay_reg_dout
    fail_reg_din <= cat(mra0_fail, mra1_fail, scp0_fail, scp1_fail, tsa0_fail, tsa1_fail, tca_fail)
    tca_fail_sticky <= fail_reg_dout[0]
    tsa1_fail_sticky <= fail_reg_dout[1]
    tsa0_fail_sticky <= fail_reg_dout[2]
    scp1_fail_sticky <= fail_reg_dout[3]
    scp0_fail_sticky <= fail_reg_dout[4]
    mra1_fail_sticky <= fail_reg_dout[5]
    mra0_fail_sticky <= fail_reg_dout[6]
    mb_cmpsel_out <= out_cmp_sel_reg_dout
    mb_write_data_out <= out_data_mb_arrays_reg_dout
    mb_addr_out <= out_addr_mb_arrays_reg_dout
    out_wr_mb_arrays_reg_din <= cat(
      mb_array_0_wr, mb_array_1_wr, mb_array_2_wr, mb_array_3_wr, mb_array_4_wr, mb_array_5_wr,
      mb_array_6_wr
    )
    mb_array_6_wr_out <= out_wr_mb_arrays_reg_dout[0]
    mb_array_5_wr_out <= out_wr_mb_arrays_reg_dout[1]
    mb_array_4_wr_out <= out_wr_mb_arrays_reg_dout[2]
    mb_array_3_wr_out <= out_wr_mb_arrays_reg_dout[3]
    mb_array_2_wr_out <= out_wr_mb_arrays_reg_dout[4]
    mb_array_1_wr_out <= out_wr_mb_arrays_reg_dout[5]
    mb_array_0_wr_out <= out_wr_mb_arrays_reg_dout[6]
    out_rd_mb_arrays_reg_din <= cat(
      mb_array_0_rd, mb_array_1_rd, mb_array_2_rd, mb_array_3_rd, mb_array_4_rd, mb_array_5_rd,
      mb_array_6_rd
    )
    mb_array_6_rd_out <= out_rd_mb_arrays_reg_dout[0]
    mb_array_5_rd_out <= out_rd_mb_arrays_reg_dout[1]
    mb_array_4_rd_out <= out_rd_mb_arrays_reg_dout[2]
    mb_array_3_rd_out <= out_rd_mb_arrays_reg_dout[3]
    mb_array_2_rd_out <= out_rd_mb_arrays_reg_dout[4]
    mb_array_1_rd_out <= out_rd_mb_arrays_reg_dout[5]
    mb_array_0_rd_out <= out_rd_mb_arrays_reg_dout[6]
    config_in_1_1 <= config_out[0]
    config_in <= cat(config_in_1_1, start)
    cntl_in_2_0 <= mux(reset_engine, lit(0, width: 3), mux((~run3), cntl_rw, next_rw))
    _cntl_in_7_3_10 = ((sel_nextaddr_reset.replicate(5) & start_addr) | (sel_nextaddr_restart.replicate(5) & restart_addr))
    cntl_in_7_3 <= ((_cntl_in_7_3_10 | (sel_nextaddr_incred.replicate(5) & incred_addr)) | (sel_nextaddr_same.replicate(5) & cntl_addr))
    cntl_in_34_19 <= mux(reset_engine, lit(0, width: 16), mux((~run3), cntl_algr, next_algr))
    cntl_in <= cat(cntl_in_34_19, lit(0, width: 11), cntl_in_7_3, cntl_in_2_0)
    cntl_out_7_0 <= cntl_reg_dout[7..0]
    cntl_out_34_19 <= cntl_reg_dout[23..8]
    cntl_out <= cat(cntl_out_34_19, lit(0, width: 11), cntl_out_7_0)
  end
end

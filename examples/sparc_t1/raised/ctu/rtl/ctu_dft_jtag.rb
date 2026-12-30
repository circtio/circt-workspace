# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_dft_jtag.v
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

# design/sys/iop/ctu/rtl/ctu_dft_jtag.v:27 (fixed configuration)
class CtuDftJtag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_dft_jtag"
  end

  output :dft_tdo
  output :io_tdo_en
  output :jtag_creg_addr, width: 40
  output :jtag_creg_data, width: 64
  output :jtag_creg_rd_en
  output :jtag_creg_wr_en
  output :jtag_creg_addr_en
  output :jtag_creg_data_en
  output :jtag_creg_rdrtrn_complete
  output :jtag_bist_serial
  output :jtag_bist_parallel
  output :jtag_bist_active, width: 12
  output :jtag_bist_abort
  output :dft_pll_div2, width: 6
  output :dft_pll_arst_l
  output :dft_pll_testmode
  output :dft_pll_clamp_fltr
  output :jtag_clsp_stop_id_vld
  output :jtag_clsp_stop_id, width: 6
  output :jtag_nstep_vld
  output :jtag_nstep_domain, width: 3
  output :jtag_nstep_count, width: 4
  output :dft_clsp_nstep_capture_l
  output :jtag_clock_dr
  output :jtag_clsp_ignore_wrm_rst
  output :jtag_clsp_sel_tck2
  output :jtag_clsp_force_cken_cmp
  output :jtag_clsp_force_cken_dram
  output :jtag_clsp_force_cken_jbus
  output :pll_bypass
  output :ctu_sel_cpu, width: 3
  output :ctu_sel_dram, width: 3
  output :ctu_sel_jbus, width: 3
  output :ctu_spc0_sscan_se
  output :ctu_spc1_sscan_se
  output :ctu_spc2_sscan_se
  output :ctu_spc3_sscan_se
  output :ctu_spc4_sscan_se
  output :ctu_spc5_sscan_se
  output :ctu_spc6_sscan_se
  output :ctu_spc7_sscan_se
  output :ctu_spc0_tck
  output :ctu_spc1_tck
  output :ctu_spc2_tck
  output :ctu_spc3_tck
  output :ctu_spc4_tck
  output :ctu_spc5_tck
  output :ctu_spc6_tck
  output :ctu_spc7_tck
  output :ctu_spc_sscan_tid, width: 4
  output :ctu_pads_sscan_update
  output :ctu_global_snap
  output :ctu_ddr0_mode_ctl
  output :ctu_ddr0_hiz_l
  output :ctu_ddr0_update_dr
  output :ctu_ddr0_clock_dr
  output :ctu_ddr0_shift_dr
  output :ctu_ddr1_mode_ctl
  output :ctu_ddr1_hiz_l
  output :ctu_ddr1_update_dr
  output :ctu_ddr1_clock_dr
  output :ctu_ddr1_shift_dr
  output :ctu_ddr2_mode_ctl
  output :ctu_ddr2_hiz_l
  output :ctu_ddr2_update_dr
  output :ctu_ddr2_clock_dr
  output :ctu_ddr2_shift_dr
  output :ctu_ddr3_mode_ctl
  output :ctu_ddr3_hiz_l
  output :ctu_ddr3_update_dr
  output :ctu_ddr3_clock_dr
  output :ctu_ddr3_shift_dr
  output :ctu_jbusl_mode_ctl
  output :ctu_jbusl_hiz_l
  output :ctu_jbusl_update_dr
  output :ctu_jbusl_clock_dr
  output :ctu_jbusl_shift_dr
  output :ctu_jbusr_mode_ctl
  output :ctu_jbusr_hiz_l
  output :ctu_jbusr_update_dr
  output :ctu_jbusr_clock_dr
  output :ctu_jbusr_shift_dr
  output :ctu_debug_mode_ctl
  output :ctu_debug_hiz_l
  output :ctu_debug_update_dr
  output :ctu_debug_clock_dr
  output :ctu_debug_shift_dr
  output :ctu_misc_mode_ctl
  output :ctu_misc_hiz_l
  output :ctu_misc_update_dr
  output :ctu_misc_clock_dr
  output :ctu_misc_shift_dr
  output :ctu_pads_bso
  output :global_shift_enable
  output :global_scan_bypass_en
  output :dft_ctu_scan_disable
  output :dft_pin_pscan_l
  output :ctu_pads_so
  output :ctu_fpu_so
  output :pscan_select
  output :ctu_ddr_testmode_l
  output :ctu_tst_scanmode
  output :ctu_tst_macrotest
  output :ctu_tst_short_chain
  output :ctu_tst_scan_disable
  output :ctu_efc_data_in
  output :ctu_efc_updatedr
  output :ctu_efc_shiftdr
  output :ctu_efc_capturedr
  output :ctu_efc_tck
  output :ctu_efc_rowaddr, width: 7
  output :ctu_efc_coladdr, width: 5
  output :ctu_efc_read_en
  output :ctu_efc_read_mode, width: 3
  output :ctu_efc_fuse_bypass
  output :ctu_efc_dest_sample
  output :dft_rng_vctrl, width: 3
  output :dft_rng_rst_l
  output :dft_tsr_div, width: 9
  output :dft_tsr_tsel, width: 8
  output :dft_tsr_reset_l
  output :testmode_l
  input :jbus_rst_l
  input :io_tdi
  input :io_tms
  input :io_trst_l
  input :io_tck
  input :tck_l
  input :jtag_id, width: 4
  input :test_mode_pin
  input :afi_rng_ctl, width: 3
  input :afi_tsr_div, width: 9
  input :afi_tsr_mode
  input :afi_pll_char_mode
  input :afi_pll_div2, width: 6
  input :afi_pll_trst_l
  input :afi_tsr_tsel, width: 8
  input :afi_pll_clamp_fltr
  input :creg_jtag_scratch_data, width: 64
  input :creg_jtag_rdrtrn_data, width: 64
  input :creg_jtag_rdrtrn_vld
  input :bist_jtag_result, width: 24
  input :bist_jtag_abort_done
  input :pll_bypass_pin
  input :pll_reset_ref_l
  input :spc0_ctu_sscan_out
  input :spc1_ctu_sscan_out
  input :spc2_ctu_sscan_out
  input :spc3_ctu_sscan_out
  input :spc4_ctu_sscan_out
  input :spc5_ctu_sscan_out
  input :spc6_ctu_sscan_out
  input :spc7_ctu_sscan_out
  input :pads_ctu_bsi
  input :pads_ctu_si
  input :sctag2_ctu_serial_scan_in
  input :efc_ctu_data_out

  wire :idcode, width: 32
  wire :creg_addr, width: 40
  wire :creg_wdata, width: 64
  wire :creg_rdrtrn, width: 65
  wire :scratch_reg, width: 64
  wire :instr_normal_scan
  wire :instr_scan
  wire :global_shift_enable_pre
  wire :pscan_select_pre
  wire :shadow_scan_instr
  wire :shadow_scan_config_reg, width: 8
  wire :spc_sscan_tid, width: 4
  wire :suppress_capture_l
  wire :pll_bypass_tap
  wire :spc0_sscan_se_pre
  wire :spc1_sscan_se_pre
  wire :spc2_sscan_se_pre
  wire :spc3_sscan_se_pre
  wire :spc4_sscan_se_pre
  wire :spc5_sscan_se_pre
  wire :spc6_sscan_se_pre
  wire :spc7_sscan_se_pre
  wire :spc0_tck_pre
  wire :spc1_tck_pre
  wire :spc2_tck_pre
  wire :spc3_tck_pre
  wire :spc4_tck_pre
  wire :spc5_tck_pre
  wire :spc6_tck_pre
  wire :spc7_tck_pre
  wire :bscan_enable
  wire :ddr0_clock_dr_pre
  wire :ddr0_shift_dr_pre
  wire :ddr1_clock_dr_pre
  wire :ddr1_shift_dr_pre
  wire :ddr2_clock_dr_pre
  wire :ddr2_shift_dr_pre
  wire :ddr3_clock_dr_pre
  wire :ddr3_shift_dr_pre
  wire :jbusl_clock_dr_pre
  wire :jbusl_shift_dr_pre
  wire :jbusr_clock_dr_pre
  wire :jbusr_shift_dr_pre
  wire :debug_clock_dr_pre
  wire :debug_shift_dr_pre
  wire :misc_clock_dr_pre
  wire :misc_shift_dr_pre
  wire :efc_rowaddr, width: 7
  wire :efc_coladdr, width: 5
  wire :efc_read_mode, width: 3
  wire :efc_tck_pre
  wire :scan_dump_shiftdr_cnt, width: 4
  wire :cken_dram_wait, width: 4
  wire :cken_jbus_wait, width: 4
  wire :cken_other_wait, width: 4
  wire :sel_tck2_pre
  wire :nstep_mode
  wire :next_idcode, width: 32
  wire :next_creg_addr, width: 40
  wire :next_creg_wdata, width: 64
  wire :next_creg_rdrtrn, width: 65
  wire :next_scratch_reg, width: 64
  wire :next_instr_normal_scan
  wire :next_instr_scan
  wire :next_global_shift_enable_pre
  wire :next_pscan_select_pre
  wire :next_shadow_scan_instr
  wire :next_spc_sscan_tid, width: 4
  wire :next_shadow_scan_config_reg, width: 8
  wire :next_pll_bypass_tap
  wire :next_spc0_tck_pre
  wire :next_spc1_tck_pre
  wire :next_spc2_tck_pre
  wire :next_spc3_tck_pre
  wire :next_spc4_tck_pre
  wire :next_spc5_tck_pre
  wire :next_spc6_tck_pre
  wire :next_spc7_tck_pre
  wire :next_spc0_sscan_se_pre
  wire :next_spc1_sscan_se_pre
  wire :next_spc2_sscan_se_pre
  wire :next_spc3_sscan_se_pre
  wire :next_spc4_sscan_se_pre
  wire :next_spc5_sscan_se_pre
  wire :next_spc6_sscan_se_pre
  wire :next_spc7_sscan_se_pre
  wire :next_bscan_enable
  wire :next_ddr0_clock_dr_pre
  wire :next_ddr0_shift_dr_pre
  wire :next_ddr1_clock_dr_pre
  wire :next_ddr1_shift_dr_pre
  wire :next_ddr2_clock_dr_pre
  wire :next_ddr2_shift_dr_pre
  wire :next_ddr3_clock_dr_pre
  wire :next_ddr3_shift_dr_pre
  wire :next_jbusl_clock_dr_pre
  wire :next_jbusl_shift_dr_pre
  wire :next_jbusr_clock_dr_pre
  wire :next_jbusr_shift_dr_pre
  wire :next_debug_clock_dr_pre
  wire :next_debug_shift_dr_pre
  wire :next_misc_clock_dr_pre
  wire :next_misc_shift_dr_pre
  wire :next_suppress_capture_l
  wire :next_efc_rowaddr, width: 7
  wire :next_efc_coladdr, width: 5
  wire :next_efc_read_mode, width: 3
  wire :next_efc_tck_pre
  wire :next_nstep_mode
  wire :next_scan_dump_shiftdr_cnt, width: 4
  wire :next_cken_dram_wait, width: 4
  wire :next_cken_jbus_wait, width: 4
  wire :next_cken_other_wait, width: 4
  wire :next_sel_tck2_pre
  wire :creg_addr_shift
  wire :creg_wdata_shift
  wire :shadow_scan_config_reg_en
  wire :shadow_scan_config_mask, width: 8
  wire :shadow_scan_out
  wire :pin_based_pscan_mode
  wire :pin_based_shift_en
  wire :pin_based_pll_bypass
  wire :tap_rst_l
  wire :tap_so
  wire :tap_tdo_en
  wire :tap_bypass_sel
  wire :tap_clock_dr
  wire :tap_instructions, width: 18
  wire :next_tap_instructions, width: 18
  wire :scratch_en_shift_dr
  wire :scratch_reg_load
  wire :instr_bypass
  wire :instr_idcode
  wire :instr_highz
  wire :instr_clamp
  wire :next_instr_highz
  wire :next_instr_clamp
  wire :next_instr_extest
  wire :next_instr_sample_preload
  wire :instr_creg_addr
  wire :instr_creg_wdata
  wire :instr_creg_rdata
  wire :instr_creg_scratch
  wire :instr_iob_wr
  wire :instr_iob_rd
  wire :instr_iob_rd_d1
  wire :instr_iob_waddr
  wire :instr_iob_wdata
  wire :instr_iob_raddr
  wire :instr_iob_raddr_d1
  wire :instr_scan_parallel
  wire :instr_scan_serial
  wire :instr_scan_dump
  wire :instr_scan_mtest
  wire :next_instr_scan_parallel
  wire :next_instr_scan_serial
  wire :next_instr_scan_dump
  wire :next_instr_scan_mtest_long
  wire :next_instr_scan_mtest_short
  wire :next_instr_scan_mtest
  wire :next_instr_sscan_t0
  wire :next_instr_sscan_t1
  wire :next_instr_sscan_t2
  wire :next_instr_sscan_t3
  wire :instr_scan_bypass_en
  wire :instr_scan_nstep
  wire :instr_mbist_serial
  wire :instr_mbist_parallel
  wire :instr_mbist_result
  wire :instr_mbist_abort
  wire :next_instr_efc_read
  wire :next_instr_efc_bypass_data
  wire :next_instr_efc_bypass
  wire :instr_efc_read
  wire :instr_efc_bypass_data
  wire :instr_efc_read_mode
  wire :instr_efc_col_addr
  wire :instr_efc_row_addr
  wire :instr_efc_dest_sample
  wire :instr_pll_bypass
  wire :instr_clk_stop_id
  wire :instr_clk_sel
  wire :instr_efc_shift
  wire :tap_capture_dr_state
  wire :tap_shift_dr_state
  wire :tap_shift_dr_state_d1
  wire :tap_pause_dr_state
  wire :tap_update_dr_state
  wire :tap_shift_exit2_dr_state
  wire :tap_update_ir_state
  wire :creg_addr_instr
  wire :creg_data_instr
  wire :bist_result_reg_load
  wire :bist_result_reg_shift
  wire :bist_result_reg, width: 24
  wire :next_bist_result_reg, width: 24
  wire :toggle_pll_bypass_tap
  wire :creg_rdrtrn_shift
  wire :clear_creg_rdrtrn_vld
  wire :creg_rdrtrn_vld
  wire :next_creg_rdrtrn_vld
  wire :creg_rdrtrn_out
  wire :creg_rdrtrn_load
  wire :creg_rdrtrn_load_d1
  wire :creg_jtag_rdrtrn_vld_d
  wire :creg_jtag_rdrtrn_vld_d2
  wire :clock_dr_instr_scan_dump_capture
  wire :clk_sel_cpu, width: 3
  wire :clk_sel_dram, width: 3
  wire :clk_sel_jbus, width: 3
  wire :sel_cpu, width: 3
  wire :sel_dram, width: 3
  wire :sel_jbus, width: 3
  wire :sel_cpu_ff, width: 3
  wire :sel_dram_ff, width: 3
  wire :sel_jbus_ff, width: 3
  wire :next_sel_cpu_ff, width: 3
  wire :next_sel_dram_ff, width: 3
  wire :next_sel_jbus_ff, width: 3
  wire :next_jtag_bist_serial
  wire :next_jtag_bist_parallel
  wire :next_jtag_bist_active, width: 12
  wire :efc_rowaddr_shift
  wire :efc_coladdr_shift
  wire :efc_read_mode_shift
  wire :next_global_scan_bypass_en
  wire :bscan_mode_ctl
  wire :bscan_hiz_l
  wire :bscan_update_dr
  wire :bscan_clock_dr_pre
  wire :bscan_shift_dr_pre
  wire :next_ctu_ddr0_mode_ctl
  wire :next_ctu_ddr0_hiz_l
  wire :next_ctu_ddr0_update_dr
  wire :next_ctu_ddr1_mode_ctl
  wire :next_ctu_ddr1_hiz_l
  wire :next_ctu_ddr1_update_dr
  wire :next_ctu_ddr2_mode_ctl
  wire :next_ctu_ddr2_hiz_l
  wire :next_ctu_ddr2_update_dr
  wire :next_ctu_ddr3_mode_ctl
  wire :next_ctu_ddr3_hiz_l
  wire :next_ctu_ddr3_update_dr
  wire :next_ctu_jbusl_mode_ctl
  wire :next_ctu_jbusl_hiz_l
  wire :next_ctu_jbusl_update_dr
  wire :next_ctu_jbusr_mode_ctl
  wire :next_ctu_jbusr_hiz_l
  wire :next_ctu_jbusr_update_dr
  wire :next_ctu_debug_mode_ctl
  wire :next_ctu_debug_hiz_l
  wire :next_ctu_debug_update_dr
  wire :next_ctu_misc_mode_ctl
  wire :next_ctu_misc_hiz_l
  wire :next_ctu_misc_update_dr
  wire :dft_pin_pscan
  wire :next_ctu_global_snap
  wire :next_ctu_tst_macrotest
  wire :next_ctu_tst_short_chain
  wire :next_ctu_pads_sscan_update
  wire :next_spc0_sscan
  wire :next_spc1_sscan
  wire :next_spc2_sscan
  wire :next_spc3_sscan
  wire :next_spc4_sscan
  wire :next_spc5_sscan
  wire :next_spc6_sscan
  wire :next_spc7_sscan
  wire :next_pads_sscan
  wire :next_pads_sscan_se_pre
  wire :next_pads_tck_pre
  wire :next_ctu_efc_capturedr
  wire :next_ctu_efc_shiftdr
  wire :next_ctu_efc_updatedr
  wire :next_ctu_efc_fuse_bypass
  wire :next_ctu_efc_read_en
  wire :next_ctu_efc_dest_sample
  wire :next_ctu_efc_rowaddr, width: 7
  wire :next_ctu_efc_coladdr, width: 5
  wire :next_ctu_efc_read_mode, width: 3
  wire :next_jtag_bist_abort
  wire :next_jtag_creg_addr_en
  wire :next_jtag_creg_wr_en
  wire :next_jtag_creg_rd_en
  wire :next_jtag_creg_data_en
  wire :next_dft_clsp_nstep_capture_l
  wire :next_jtag_clsp_force_cken_cmp
  wire :next_jtag_clsp_force_cken_dram
  wire :next_jtag_clsp_force_cken_jbus
  wire :tap_update_ir_state_d1
  wire :tap_update_ir_state_d2
  wire :scan_dump_cken_cmp
  wire :scan_dump_cken_dram
  wire :scan_dump_cken_jbus
  wire :scan_dump_cken_other
  wire :normal_force_cken
  wire :inc_scan_dump_shiftdr_cnt
  wire :test_mode_pin_l
  wire :trst
  wire :global_scan_bypass_en_pre
  wire :bypass_chain31
  wire :pads_ctu_si_bypmux_out
  wire :serial_scan
  wire :pads_ctu_si_bypmux_out_ff
  wire :u_ctu_sel_cpu0_sel_clk
  wire :u_ctu_sel_cpu0_sel_ff
  wire :u_ctu_sel_cpu1_sel_clk
  wire :u_ctu_sel_cpu1_sel_ff
  wire :u_ctu_sel_cpu2_sel_clk
  wire :u_ctu_sel_cpu2_sel_ff
  wire :u_ctu_sel_dram0_sel_clk
  wire :u_ctu_sel_dram0_sel_ff
  wire :u_ctu_sel_dram1_sel_clk
  wire :u_ctu_sel_dram1_sel_ff
  wire :u_ctu_sel_dram2_sel_clk
  wire :u_ctu_sel_dram2_sel_ff
  wire :u_ctu_sel_jbus0_sel_clk
  wire :u_ctu_sel_jbus0_sel_ff
  wire :u_ctu_sel_jbus1_sel_clk
  wire :u_ctu_sel_jbus1_sel_ff
  wire :u_ctu_sel_jbus2_sel_clk
  wire :u_ctu_sel_jbus2_sel_ff
  wire :u_dffsl_async_sel_cpu_ff0_din
  wire :u_dffsl_async_sel_cpu_ff0_q
  wire :u_dffrl_async_sel_cpu_ff_1to2_din, width: 2
  wire :u_dffrl_async_sel_cpu_ff_1to2_q, width: 2
  wire :u_dffsl_async_sel_dram_ff0_din
  wire :u_dffsl_async_sel_dram_ff0_q
  wire :u_dffrl_async_sel_dram_ff_1to2_din, width: 2
  wire :u_dffrl_async_sel_dram_ff_1to2_q, width: 2
  wire :u_dffsl_async_sel_jbus_ff0_din
  wire :u_dffsl_async_sel_jbus_ff0_q
  wire :u_dffrl_async_sel_jbus_ff_1to2_din, width: 2
  wire :u_dffrl_async_sel_jbus_ff_1to2_q, width: 2
  wire :u_dffsl_async_spc_sscan_tid0_din
  wire :u_dffsl_async_spc_sscan_tid0_q
  wire :u_dffrl_async_spc_sscan_tid1to3_din, width: 3
  wire :u_dffrl_async_spc_sscan_tid1to3_q, width: 3
  wire :sel_cpu_0_0
  wire :sel_cpu_1_1
  wire :sel_cpu_2_2
  wire :sel_dram_0_0
  wire :sel_dram_1_1
  wire :sel_dram_2_2
  wire :sel_jbus_0_0
  wire :sel_jbus_1_1
  wire :sel_jbus_2_2

  instance :u_or2_tap_rst_l, CtuOr2
  port [:u_or2_tap_rst_l, :z] => :tap_rst_l
  port :test_mode_pin => [:u_or2_tap_rst_l, :a]
  port :io_trst_l => [:u_or2_tap_rst_l, :b]

  instance :u_inv_test_mode_pin_l, CtuInv
  port [:u_inv_test_mode_pin_l, :z] => :test_mode_pin_l
  port :test_mode_pin => [:u_inv_test_mode_pin_l, :a]

  instance :u_nor2_pin_based_pscan_mode, CtuNor2
  port [:u_nor2_pin_based_pscan_mode, :z] => :pin_based_pscan_mode
  port :test_mode_pin_l => [:u_nor2_pin_based_pscan_mode, :a]
  port :io_trst_l => [:u_nor2_pin_based_pscan_mode, :b]

  instance :u_and2_pin_based_pll_bypass, CtuAnd2
  port [:u_and2_pin_based_pll_bypass, :z] => :pin_based_pll_bypass
  port :test_mode_pin => [:u_and2_pin_based_pll_bypass, :a]
  port :pll_bypass_pin => [:u_and2_pin_based_pll_bypass, :b]

  instance :u_tap_controller, CtuDftJtagTap
  port [:u_tap_controller, :instructions] => :tap_instructions
  port [:u_tap_controller, :next_instructions] => :next_tap_instructions
  port [:u_tap_controller, :capture_dr_state] => :tap_capture_dr_state
  port [:u_tap_controller, :shift_dr_state] => :tap_shift_dr_state
  port [:u_tap_controller, :pause_dr_state] => :tap_pause_dr_state
  port [:u_tap_controller, :update_dr_state] => :tap_update_dr_state
  port [:u_tap_controller, :shift_exit2_dr_state] => :tap_shift_exit2_dr_state
  port [:u_tap_controller, :update_ir_state] => :tap_update_ir_state
  port [:u_tap_controller, :clock_dr] => :tap_clock_dr
  port [:u_tap_controller, :tdo] => :dft_tdo
  port [:u_tap_controller, :tdo_en] => :tap_tdo_en
  port :io_tck => [:u_tap_controller, :tck]
  port :tck_l => [:u_tap_controller, :tck_l]
  port :tap_rst_l => [:u_tap_controller, :trst_n]
  port :io_tms => [:u_tap_controller, :tms]
  port :io_tdi => [:u_tap_controller, :tdi]
  port :tap_so => [:u_tap_controller, :so]
  port :tap_bypass_sel => [:u_tap_controller, :bypass_sel]
  port :dft_pin_pscan => [:u_tap_controller, :dft_pin_pscan]

  instance :u_and2_clock_dr_scan_dump_cap, CtuAnd2
  port [:u_and2_clock_dr_scan_dump_cap, :z] => :clock_dr_instr_scan_dump_capture
  port :tap_clock_dr => [:u_and2_clock_dr_scan_dump_cap, :a]
  port :suppress_capture_l => [:u_and2_clock_dr_scan_dump_cap, :b]

  instance :u_mux21_jtag_clock_dr, CtuMux21
  port :clock_dr_instr_scan_dump_capture => [:u_mux21_jtag_clock_dr, :d0]
  port :io_tck => [:u_mux21_jtag_clock_dr, :d1]
  port :pin_based_pscan_mode => [:u_mux21_jtag_clock_dr, :s]
  port [:u_mux21_jtag_clock_dr, :z] => :jtag_clock_dr

  instance :u_inv_trst, CtuInv
  port [:u_inv_trst, :z] => :trst
  port :io_trst_l => [:u_inv_trst, :a]

  instance :u_ctu_sel_cpu0, CtuJtagClkSel00Ff
  port [:u_ctu_sel_cpu0, :sel_clk] => :u_ctu_sel_cpu0_sel_clk
  port :test_mode_pin => [:u_ctu_sel_cpu0, :test_mode_pin]
  port :trst => [:u_ctu_sel_cpu0, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_cpu0, :pll_bypass_pin]
  port :u_ctu_sel_cpu0_sel_ff => [:u_ctu_sel_cpu0, :sel_ff]

  instance :u_ctu_sel_cpu1, CtuJtagClkSel10Ff
  port [:u_ctu_sel_cpu1, :sel_clk] => :u_ctu_sel_cpu1_sel_clk
  port :test_mode_pin => [:u_ctu_sel_cpu1, :test_mode_pin]
  port :trst => [:u_ctu_sel_cpu1, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_cpu1, :pll_bypass_pin]
  port :u_ctu_sel_cpu1_sel_ff => [:u_ctu_sel_cpu1, :sel_ff]

  instance :u_ctu_sel_cpu2, CtuJtagClkSel01Ff
  port [:u_ctu_sel_cpu2, :sel_clk] => :u_ctu_sel_cpu2_sel_clk
  port :test_mode_pin => [:u_ctu_sel_cpu2, :test_mode_pin]
  port :trst => [:u_ctu_sel_cpu2, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_cpu2, :pll_bypass_pin]
  port :u_ctu_sel_cpu2_sel_ff => [:u_ctu_sel_cpu2, :sel_ff]

  instance :u_ctu_sel_dram0, CtuJtagClkSel01Ff
  port [:u_ctu_sel_dram0, :sel_clk] => :u_ctu_sel_dram0_sel_clk
  port :test_mode_pin => [:u_ctu_sel_dram0, :test_mode_pin]
  port :trst => [:u_ctu_sel_dram0, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_dram0, :pll_bypass_pin]
  port :u_ctu_sel_dram0_sel_ff => [:u_ctu_sel_dram0, :sel_ff]

  instance :u_ctu_sel_dram1, CtuJtagClkSel10Ff
  port [:u_ctu_sel_dram1, :sel_clk] => :u_ctu_sel_dram1_sel_clk
  port :test_mode_pin => [:u_ctu_sel_dram1, :test_mode_pin]
  port :trst => [:u_ctu_sel_dram1, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_dram1, :pll_bypass_pin]
  port :u_ctu_sel_dram1_sel_ff => [:u_ctu_sel_dram1, :sel_ff]

  instance :u_ctu_sel_dram2, CtuJtagClkSel00Ff
  port [:u_ctu_sel_dram2, :sel_clk] => :u_ctu_sel_dram2_sel_clk
  port :test_mode_pin => [:u_ctu_sel_dram2, :test_mode_pin]
  port :trst => [:u_ctu_sel_dram2, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_dram2, :pll_bypass_pin]
  port :u_ctu_sel_dram2_sel_ff => [:u_ctu_sel_dram2, :sel_ff]

  instance :u_ctu_sel_jbus0, CtuJtagClkSel00Ff
  port [:u_ctu_sel_jbus0, :sel_clk] => :u_ctu_sel_jbus0_sel_clk
  port :test_mode_pin => [:u_ctu_sel_jbus0, :test_mode_pin]
  port :trst => [:u_ctu_sel_jbus0, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_jbus0, :pll_bypass_pin]
  port :u_ctu_sel_jbus0_sel_ff => [:u_ctu_sel_jbus0, :sel_ff]

  instance :u_ctu_sel_jbus1, CtuJtagClkSel10Ff
  port [:u_ctu_sel_jbus1, :sel_clk] => :u_ctu_sel_jbus1_sel_clk
  port :test_mode_pin => [:u_ctu_sel_jbus1, :test_mode_pin]
  port :trst => [:u_ctu_sel_jbus1, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_jbus1, :pll_bypass_pin]
  port :u_ctu_sel_jbus1_sel_ff => [:u_ctu_sel_jbus1, :sel_ff]

  instance :u_ctu_sel_jbus2, CtuJtagClkSel01Ff
  port [:u_ctu_sel_jbus2, :sel_clk] => :u_ctu_sel_jbus2_sel_clk
  port :test_mode_pin => [:u_ctu_sel_jbus2, :test_mode_pin]
  port :trst => [:u_ctu_sel_jbus2, :trst]
  port :pll_bypass_pin => [:u_ctu_sel_jbus2, :pll_bypass_pin]
  port :u_ctu_sel_jbus2_sel_ff => [:u_ctu_sel_jbus2, :sel_ff]

  instance :u_dffrl_async_creg_rdrtrn_vld, DffrlAsyncNs, SIZE: 1
  port :next_creg_rdrtrn_vld => [:u_dffrl_async_creg_rdrtrn_vld, :din]
  port :io_tck => [:u_dffrl_async_creg_rdrtrn_vld, :clk]
  port :tap_rst_l => [:u_dffrl_async_creg_rdrtrn_vld, :rst_l]
  port [:u_dffrl_async_creg_rdrtrn_vld, :q] => :creg_rdrtrn_vld

  instance :u_dffrl_async_scratch_reg, DffrlAsyncNs179, SIZE: 64
  port :next_scratch_reg => [:u_dffrl_async_scratch_reg, :din]
  port :io_tck => [:u_dffrl_async_scratch_reg, :clk]
  port :tap_rst_l => [:u_dffrl_async_scratch_reg, :rst_l]
  port [:u_dffrl_async_scratch_reg, :q] => :scratch_reg

  instance :u_dffrl_async_jtag_bist_serial, DffrlAsyncNs, SIZE: 1
  port :next_jtag_bist_serial => [:u_dffrl_async_jtag_bist_serial, :din]
  port :io_tck => [:u_dffrl_async_jtag_bist_serial, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_bist_serial, :rst_l]
  port [:u_dffrl_async_jtag_bist_serial, :q] => :jtag_bist_serial

  instance :u_dffrl_async_jtag_bist_parallel, DffrlAsyncNs, SIZE: 1
  port :next_jtag_bist_parallel => [:u_dffrl_async_jtag_bist_parallel, :din]
  port :io_tck => [:u_dffrl_async_jtag_bist_parallel, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_bist_parallel, :rst_l]
  port [:u_dffrl_async_jtag_bist_parallel, :q] => :jtag_bist_parallel

  instance :u_dffrl_async_jtag_bist_abort, DffrlAsyncNs, SIZE: 1
  port :next_jtag_bist_abort => [:u_dffrl_async_jtag_bist_abort, :din]
  port :io_tck => [:u_dffrl_async_jtag_bist_abort, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_bist_abort, :rst_l]
  port [:u_dffrl_async_jtag_bist_abort, :q] => :jtag_bist_abort

  instance :u_dffrl_async_jtag_bist_active, DffrlAsyncNs199, SIZE: 12
  port :next_jtag_bist_active => [:u_dffrl_async_jtag_bist_active, :din]
  port :io_tck => [:u_dffrl_async_jtag_bist_active, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_bist_active, :rst_l]
  port [:u_dffrl_async_jtag_bist_active, :q] => :jtag_bist_active

  instance :u_dffrl_async_shadow_scan_config_reg, DffrlAsyncNs181, SIZE: 8
  port :next_shadow_scan_config_reg => [:u_dffrl_async_shadow_scan_config_reg, :din]
  port :io_tck => [:u_dffrl_async_shadow_scan_config_reg, :clk]
  port :tap_rst_l => [:u_dffrl_async_shadow_scan_config_reg, :rst_l]
  port [:u_dffrl_async_shadow_scan_config_reg, :q] => :shadow_scan_config_reg

  instance :u_dffrl_async_jtag_creg_addr_en, DffrlAsyncNs, SIZE: 1
  port :next_jtag_creg_addr_en => [:u_dffrl_async_jtag_creg_addr_en, :din]
  port :io_tck => [:u_dffrl_async_jtag_creg_addr_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_creg_addr_en, :rst_l]
  port [:u_dffrl_async_jtag_creg_addr_en, :q] => :jtag_creg_addr_en

  instance :u_dffrl_async_jtag_creg_wr_en, DffrlAsyncNs, SIZE: 1
  port :next_jtag_creg_wr_en => [:u_dffrl_async_jtag_creg_wr_en, :din]
  port :io_tck => [:u_dffrl_async_jtag_creg_wr_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_creg_wr_en, :rst_l]
  port [:u_dffrl_async_jtag_creg_wr_en, :q] => :jtag_creg_wr_en

  instance :u_dffrl_async_jtag_creg_rd_en, DffrlAsyncNs, SIZE: 1
  port :next_jtag_creg_rd_en => [:u_dffrl_async_jtag_creg_rd_en, :din]
  port :io_tck => [:u_dffrl_async_jtag_creg_rd_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_creg_rd_en, :rst_l]
  port [:u_dffrl_async_jtag_creg_rd_en, :q] => :jtag_creg_rd_en

  instance :u_dffrl_async_jtag_creg_data_en, DffrlAsyncNs, SIZE: 1
  port :next_jtag_creg_data_en => [:u_dffrl_async_jtag_creg_data_en, :din]
  port :io_tck => [:u_dffrl_async_jtag_creg_data_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_creg_data_en, :rst_l]
  port [:u_dffrl_async_jtag_creg_data_en, :q] => :jtag_creg_data_en

  instance :u_dffrl_async_global_scan_bypass_en, DffrlAsyncNs, SIZE: 1
  port :next_global_scan_bypass_en => [:u_dffrl_async_global_scan_bypass_en, :din]
  port :tck_l => [:u_dffrl_async_global_scan_bypass_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_global_scan_bypass_en, :rst_l]
  port [:u_dffrl_async_global_scan_bypass_en, :q] => :global_scan_bypass_en_pre

  instance :u_dffrl_async_pscan_select_pre, DffrlAsyncNs, SIZE: 1
  port :next_pscan_select_pre => [:u_dffrl_async_pscan_select_pre, :din]
  port :tck_l => [:u_dffrl_async_pscan_select_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_pscan_select_pre, :rst_l]
  port [:u_dffrl_async_pscan_select_pre, :q] => :pscan_select_pre

  instance :u_dffsl_async_sel_cpu_ff0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_async_sel_cpu_ff0_din => [:u_dffsl_async_sel_cpu_ff0, :din]
  port :tck_l => [:u_dffsl_async_sel_cpu_ff0, :clk]
  port :tap_rst_l => [:u_dffsl_async_sel_cpu_ff0, :set_l]
  port [:u_dffsl_async_sel_cpu_ff0, :q] => :u_dffsl_async_sel_cpu_ff0_q

  instance :u_dffrl_async_sel_cpu_ff_1to2, DffrlAsyncNs40, SIZE: 2
  port :u_dffrl_async_sel_cpu_ff_1to2_din => [:u_dffrl_async_sel_cpu_ff_1to2, :din]
  port :tck_l => [:u_dffrl_async_sel_cpu_ff_1to2, :clk]
  port :tap_rst_l => [:u_dffrl_async_sel_cpu_ff_1to2, :rst_l]
  port [:u_dffrl_async_sel_cpu_ff_1to2, :q] => :u_dffrl_async_sel_cpu_ff_1to2_q

  instance :u_dffsl_async_sel_dram_ff0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_async_sel_dram_ff0_din => [:u_dffsl_async_sel_dram_ff0, :din]
  port :tck_l => [:u_dffsl_async_sel_dram_ff0, :clk]
  port :tap_rst_l => [:u_dffsl_async_sel_dram_ff0, :set_l]
  port [:u_dffsl_async_sel_dram_ff0, :q] => :u_dffsl_async_sel_dram_ff0_q

  instance :u_dffrl_async_sel_dram_ff_1to2, DffrlAsyncNs40, SIZE: 2
  port :u_dffrl_async_sel_dram_ff_1to2_din => [:u_dffrl_async_sel_dram_ff_1to2, :din]
  port :tck_l => [:u_dffrl_async_sel_dram_ff_1to2, :clk]
  port :tap_rst_l => [:u_dffrl_async_sel_dram_ff_1to2, :rst_l]
  port [:u_dffrl_async_sel_dram_ff_1to2, :q] => :u_dffrl_async_sel_dram_ff_1to2_q

  instance :u_dffsl_async_sel_jbus_ff0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_async_sel_jbus_ff0_din => [:u_dffsl_async_sel_jbus_ff0, :din]
  port :tck_l => [:u_dffsl_async_sel_jbus_ff0, :clk]
  port :tap_rst_l => [:u_dffsl_async_sel_jbus_ff0, :set_l]
  port [:u_dffsl_async_sel_jbus_ff0, :q] => :u_dffsl_async_sel_jbus_ff0_q

  instance :u_dffrl_async_sel_jbus_ff_1to2, DffrlAsyncNs40, SIZE: 2
  port :u_dffrl_async_sel_jbus_ff_1to2_din => [:u_dffrl_async_sel_jbus_ff_1to2, :din]
  port :tck_l => [:u_dffrl_async_sel_jbus_ff_1to2, :clk]
  port :tap_rst_l => [:u_dffrl_async_sel_jbus_ff_1to2, :rst_l]
  port [:u_dffrl_async_sel_jbus_ff_1to2, :q] => :u_dffrl_async_sel_jbus_ff_1to2_q

  instance :u_dffrl_async_bscan_enable, DffrlAsyncNs, SIZE: 1
  port :next_bscan_enable => [:u_dffrl_async_bscan_enable, :din]
  port :tck_l => [:u_dffrl_async_bscan_enable, :clk]
  port :tap_rst_l => [:u_dffrl_async_bscan_enable, :rst_l]
  port [:u_dffrl_async_bscan_enable, :q] => :bscan_enable

  instance :u_dffrl_async_ctu_ddr0_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr0_mode_ctl => [:u_dffrl_async_ctu_ddr0_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr0_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr0_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_ddr0_mode_ctl, :q] => :ctu_ddr0_mode_ctl

  instance :u_dffrl_async_ctu_ddr1_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr1_mode_ctl => [:u_dffrl_async_ctu_ddr1_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr1_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr1_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_ddr1_mode_ctl, :q] => :ctu_ddr1_mode_ctl

  instance :u_dffrl_async_ctu_ddr2_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr2_mode_ctl => [:u_dffrl_async_ctu_ddr2_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr2_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr2_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_ddr2_mode_ctl, :q] => :ctu_ddr2_mode_ctl

  instance :u_dffrl_async_ctu_ddr3_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr3_mode_ctl => [:u_dffrl_async_ctu_ddr3_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr3_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr3_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_ddr3_mode_ctl, :q] => :ctu_ddr3_mode_ctl

  instance :u_dffrl_async_ctu_jbusl_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_jbusl_mode_ctl => [:u_dffrl_async_ctu_jbusl_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_jbusl_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_jbusl_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_jbusl_mode_ctl, :q] => :ctu_jbusl_mode_ctl

  instance :u_dffrl_async_ctu_jbusr_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_jbusr_mode_ctl => [:u_dffrl_async_ctu_jbusr_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_jbusr_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_jbusr_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_jbusr_mode_ctl, :q] => :ctu_jbusr_mode_ctl

  instance :u_dffrl_async_ctu_debug_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_debug_mode_ctl => [:u_dffrl_async_ctu_debug_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_debug_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_debug_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_debug_mode_ctl, :q] => :ctu_debug_mode_ctl

  instance :u_dffrl_async_ctu_misc_mode_ctl, DffrlAsyncNs, SIZE: 1
  port :next_ctu_misc_mode_ctl => [:u_dffrl_async_ctu_misc_mode_ctl, :din]
  port :tck_l => [:u_dffrl_async_ctu_misc_mode_ctl, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_misc_mode_ctl, :rst_l]
  port [:u_dffrl_async_ctu_misc_mode_ctl, :q] => :ctu_misc_mode_ctl

  instance :u_dffsl_async_ctu_ddr0_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_ddr0_hiz_l => [:u_dffsl_async_ctu_ddr0_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_ddr0_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_ddr0_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_ddr0_hiz_l, :q] => :ctu_ddr0_hiz_l

  instance :u_dffsl_async_ctu_ddr1_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_ddr1_hiz_l => [:u_dffsl_async_ctu_ddr1_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_ddr1_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_ddr1_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_ddr1_hiz_l, :q] => :ctu_ddr1_hiz_l

  instance :u_dffsl_async_ctu_ddr2_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_ddr2_hiz_l => [:u_dffsl_async_ctu_ddr2_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_ddr2_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_ddr2_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_ddr2_hiz_l, :q] => :ctu_ddr2_hiz_l

  instance :u_dffsl_async_ctu_ddr3_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_ddr3_hiz_l => [:u_dffsl_async_ctu_ddr3_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_ddr3_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_ddr3_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_ddr3_hiz_l, :q] => :ctu_ddr3_hiz_l

  instance :u_dffsl_async_ctu_jbusl_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_jbusl_hiz_l => [:u_dffsl_async_ctu_jbusl_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_jbusl_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_jbusl_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_jbusl_hiz_l, :q] => :ctu_jbusl_hiz_l

  instance :u_dffsl_async_ctu_jbusr_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_jbusr_hiz_l => [:u_dffsl_async_ctu_jbusr_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_jbusr_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_jbusr_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_jbusr_hiz_l, :q] => :ctu_jbusr_hiz_l

  instance :u_dffsl_async_ctu_debug_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_debug_hiz_l => [:u_dffsl_async_ctu_debug_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_debug_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_debug_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_debug_hiz_l, :q] => :ctu_debug_hiz_l

  instance :u_dffsl_async_ctu_misc_hiz_l, DffslAsyncNs169, SIZE: 1
  port :next_ctu_misc_hiz_l => [:u_dffsl_async_ctu_misc_hiz_l, :din]
  port :tck_l => [:u_dffsl_async_ctu_misc_hiz_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_ctu_misc_hiz_l, :set_l]
  port [:u_dffsl_async_ctu_misc_hiz_l, :q] => :ctu_misc_hiz_l

  instance :u_dffrl_async_ctu_ddr0_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr0_update_dr => [:u_dffrl_async_ctu_ddr0_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr0_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr0_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_ddr0_update_dr, :q] => :ctu_ddr0_update_dr

  instance :u_dffrl_async_ctu_ddr1_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr1_update_dr => [:u_dffrl_async_ctu_ddr1_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr1_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr1_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_ddr1_update_dr, :q] => :ctu_ddr1_update_dr

  instance :u_dffrl_async_ctu_ddr2_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr2_update_dr => [:u_dffrl_async_ctu_ddr2_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr2_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr2_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_ddr2_update_dr, :q] => :ctu_ddr2_update_dr

  instance :u_dffrl_async_ctu_ddr3_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_ddr3_update_dr => [:u_dffrl_async_ctu_ddr3_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_ddr3_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_ddr3_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_ddr3_update_dr, :q] => :ctu_ddr3_update_dr

  instance :u_dffrl_async_ctu_jbusl_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_jbusl_update_dr => [:u_dffrl_async_ctu_jbusl_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_jbusl_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_jbusl_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_jbusl_update_dr, :q] => :ctu_jbusl_update_dr

  instance :u_dffrl_async_ctu_jbusr_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_jbusr_update_dr => [:u_dffrl_async_ctu_jbusr_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_jbusr_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_jbusr_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_jbusr_update_dr, :q] => :ctu_jbusr_update_dr

  instance :u_dffrl_async_ctu_debug_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_debug_update_dr => [:u_dffrl_async_ctu_debug_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_debug_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_debug_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_debug_update_dr, :q] => :ctu_debug_update_dr

  instance :u_dffrl_async_ctu_misc_update_dr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_misc_update_dr => [:u_dffrl_async_ctu_misc_update_dr, :din]
  port :tck_l => [:u_dffrl_async_ctu_misc_update_dr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_misc_update_dr, :rst_l]
  port [:u_dffrl_async_ctu_misc_update_dr, :q] => :ctu_misc_update_dr

  instance :u_dffrl_async_ddr0_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr0_clock_dr_pre => [:u_dffrl_async_ddr0_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr0_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr0_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr0_clock_dr_pre, :q] => :ddr0_clock_dr_pre

  instance :u_dffrl_async_ddr1_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr1_clock_dr_pre => [:u_dffrl_async_ddr1_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr1_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr1_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr1_clock_dr_pre, :q] => :ddr1_clock_dr_pre

  instance :u_dffrl_async_ddr2_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr2_clock_dr_pre => [:u_dffrl_async_ddr2_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr2_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr2_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr2_clock_dr_pre, :q] => :ddr2_clock_dr_pre

  instance :u_dffrl_async_ddr3_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr3_clock_dr_pre => [:u_dffrl_async_ddr3_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr3_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr3_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr3_clock_dr_pre, :q] => :ddr3_clock_dr_pre

  instance :u_dffrl_async_jbusl_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_jbusl_clock_dr_pre => [:u_dffrl_async_jbusl_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_jbusl_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_jbusl_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_jbusl_clock_dr_pre, :q] => :jbusl_clock_dr_pre

  instance :u_dffrl_async_jbusr_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_jbusr_clock_dr_pre => [:u_dffrl_async_jbusr_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_jbusr_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_jbusr_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_jbusr_clock_dr_pre, :q] => :jbusr_clock_dr_pre

  instance :u_dffrl_async_debug_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_debug_clock_dr_pre => [:u_dffrl_async_debug_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_debug_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_debug_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_debug_clock_dr_pre, :q] => :debug_clock_dr_pre

  instance :u_dffrl_async_misc_clock_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_misc_clock_dr_pre => [:u_dffrl_async_misc_clock_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_misc_clock_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_misc_clock_dr_pre, :rst_l]
  port [:u_dffrl_async_misc_clock_dr_pre, :q] => :misc_clock_dr_pre

  instance :u_dffrl_async_ddr0_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr0_shift_dr_pre => [:u_dffrl_async_ddr0_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr0_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr0_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr0_shift_dr_pre, :q] => :ddr0_shift_dr_pre

  instance :u_dffrl_async_ddr1_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr1_shift_dr_pre => [:u_dffrl_async_ddr1_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr1_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr1_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr1_shift_dr_pre, :q] => :ddr1_shift_dr_pre

  instance :u_dffrl_async_ddr2_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr2_shift_dr_pre => [:u_dffrl_async_ddr2_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr2_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr2_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr2_shift_dr_pre, :q] => :ddr2_shift_dr_pre

  instance :u_dffrl_async_ddr3_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_ddr3_shift_dr_pre => [:u_dffrl_async_ddr3_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_ddr3_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_ddr3_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_ddr3_shift_dr_pre, :q] => :ddr3_shift_dr_pre

  instance :u_dffrl_async_jbusl_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_jbusl_shift_dr_pre => [:u_dffrl_async_jbusl_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_jbusl_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_jbusl_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_jbusl_shift_dr_pre, :q] => :jbusl_shift_dr_pre

  instance :u_dffrl_async_jbusr_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_jbusr_shift_dr_pre => [:u_dffrl_async_jbusr_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_jbusr_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_jbusr_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_jbusr_shift_dr_pre, :q] => :jbusr_shift_dr_pre

  instance :u_dffrl_async_debug_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_debug_shift_dr_pre => [:u_dffrl_async_debug_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_debug_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_debug_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_debug_shift_dr_pre, :q] => :debug_shift_dr_pre

  instance :u_dffrl_async_misc_shift_dr_pre, DffrlAsyncNs, SIZE: 1
  port :next_misc_shift_dr_pre => [:u_dffrl_async_misc_shift_dr_pre, :din]
  port :tck_l => [:u_dffrl_async_misc_shift_dr_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_misc_shift_dr_pre, :rst_l]
  port [:u_dffrl_async_misc_shift_dr_pre, :q] => :misc_shift_dr_pre

  instance :u_dffrl_async_shadow_scan_instr, DffrlAsyncNs, SIZE: 1
  port :next_shadow_scan_instr => [:u_dffrl_async_shadow_scan_instr, :din]
  port :tck_l => [:u_dffrl_async_shadow_scan_instr, :clk]
  port :tap_rst_l => [:u_dffrl_async_shadow_scan_instr, :rst_l]
  port [:u_dffrl_async_shadow_scan_instr, :q] => :shadow_scan_instr

  instance :u_dffsl_async_spc_sscan_tid0, DffslAsyncNs169, SIZE: 1
  port :u_dffsl_async_spc_sscan_tid0_din => [:u_dffsl_async_spc_sscan_tid0, :din]
  port :tck_l => [:u_dffsl_async_spc_sscan_tid0, :clk]
  port :tap_rst_l => [:u_dffsl_async_spc_sscan_tid0, :set_l]
  port [:u_dffsl_async_spc_sscan_tid0, :q] => :u_dffsl_async_spc_sscan_tid0_q

  instance :u_dffrl_async_spc_sscan_tid1to3, DffrlAsyncNs8, SIZE: 3
  port :u_dffrl_async_spc_sscan_tid1to3_din => [:u_dffrl_async_spc_sscan_tid1to3, :din]
  port :tck_l => [:u_dffrl_async_spc_sscan_tid1to3, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc_sscan_tid1to3, :rst_l]
  port [:u_dffrl_async_spc_sscan_tid1to3, :q] => :u_dffrl_async_spc_sscan_tid1to3_q

  instance :u_dffrl_async_ctu_pads_sscan_update, DffrlAsyncNs, SIZE: 1
  port :next_ctu_pads_sscan_update => [:u_dffrl_async_ctu_pads_sscan_update, :din]
  port :tck_l => [:u_dffrl_async_ctu_pads_sscan_update, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_pads_sscan_update, :rst_l]
  port [:u_dffrl_async_ctu_pads_sscan_update, :q] => :ctu_pads_sscan_update

  instance :u_dffrl_async_spc0_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc0_sscan_se_pre => [:u_dffrl_async_spc0_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc0_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc0_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc0_sscan_se_pre, :q] => :spc0_sscan_se_pre

  instance :u_dffrl_async_spc1_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc1_sscan_se_pre => [:u_dffrl_async_spc1_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc1_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc1_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc1_sscan_se_pre, :q] => :spc1_sscan_se_pre

  instance :u_dffrl_async_spc2_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc2_sscan_se_pre => [:u_dffrl_async_spc2_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc2_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc2_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc2_sscan_se_pre, :q] => :spc2_sscan_se_pre

  instance :u_dffrl_async_spc3_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc3_sscan_se_pre => [:u_dffrl_async_spc3_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc3_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc3_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc3_sscan_se_pre, :q] => :spc3_sscan_se_pre

  instance :u_dffrl_async_spc4_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc4_sscan_se_pre => [:u_dffrl_async_spc4_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc4_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc4_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc4_sscan_se_pre, :q] => :spc4_sscan_se_pre

  instance :u_dffrl_async_spc5_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc5_sscan_se_pre => [:u_dffrl_async_spc5_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc5_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc5_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc5_sscan_se_pre, :q] => :spc5_sscan_se_pre

  instance :u_dffrl_async_spc6_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc6_sscan_se_pre => [:u_dffrl_async_spc6_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc6_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc6_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc6_sscan_se_pre, :q] => :spc6_sscan_se_pre

  instance :u_dffrl_async_spc7_sscan_se_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc7_sscan_se_pre => [:u_dffrl_async_spc7_sscan_se_pre, :din]
  port :tck_l => [:u_dffrl_async_spc7_sscan_se_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc7_sscan_se_pre, :rst_l]
  port [:u_dffrl_async_spc7_sscan_se_pre, :q] => :spc7_sscan_se_pre

  instance :u_dffrl_async_spc0_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc0_tck_pre => [:u_dffrl_async_spc0_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc0_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc0_tck_pre, :rst_l]
  port [:u_dffrl_async_spc0_tck_pre, :q] => :spc0_tck_pre

  instance :u_dffrl_async_spc1_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc1_tck_pre => [:u_dffrl_async_spc1_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc1_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc1_tck_pre, :rst_l]
  port [:u_dffrl_async_spc1_tck_pre, :q] => :spc1_tck_pre

  instance :u_dffrl_async_spc2_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc2_tck_pre => [:u_dffrl_async_spc2_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc2_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc2_tck_pre, :rst_l]
  port [:u_dffrl_async_spc2_tck_pre, :q] => :spc2_tck_pre

  instance :u_dffrl_async_spc3_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc3_tck_pre => [:u_dffrl_async_spc3_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc3_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc3_tck_pre, :rst_l]
  port [:u_dffrl_async_spc3_tck_pre, :q] => :spc3_tck_pre

  instance :u_dffrl_async_spc4_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc4_tck_pre => [:u_dffrl_async_spc4_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc4_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc4_tck_pre, :rst_l]
  port [:u_dffrl_async_spc4_tck_pre, :q] => :spc4_tck_pre

  instance :u_dffrl_async_spc5_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc5_tck_pre => [:u_dffrl_async_spc5_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc5_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc5_tck_pre, :rst_l]
  port [:u_dffrl_async_spc5_tck_pre, :q] => :spc5_tck_pre

  instance :u_dffrl_async_spc6_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc6_tck_pre => [:u_dffrl_async_spc6_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc6_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc6_tck_pre, :rst_l]
  port [:u_dffrl_async_spc6_tck_pre, :q] => :spc6_tck_pre

  instance :u_dffrl_async_spc7_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_spc7_tck_pre => [:u_dffrl_async_spc7_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_spc7_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_spc7_tck_pre, :rst_l]
  port [:u_dffrl_async_spc7_tck_pre, :q] => :spc7_tck_pre

  instance :u_dffrl_async_ctu_global_snap, DffrlAsyncNs, SIZE: 1
  port :next_ctu_global_snap => [:u_dffrl_async_ctu_global_snap, :din]
  port :tck_l => [:u_dffrl_async_ctu_global_snap, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_global_snap, :rst_l]
  port [:u_dffrl_async_ctu_global_snap, :q] => :ctu_global_snap

  instance :u_dffrl_async_instr_normal_scan, DffrlAsyncNs, SIZE: 1
  port :next_instr_normal_scan => [:u_dffrl_async_instr_normal_scan, :din]
  port :tck_l => [:u_dffrl_async_instr_normal_scan, :clk]
  port :tap_rst_l => [:u_dffrl_async_instr_normal_scan, :rst_l]
  port [:u_dffrl_async_instr_normal_scan, :q] => :instr_normal_scan

  instance :u_dffrl_async_instr_scan, DffrlAsyncNs, SIZE: 1
  port :next_instr_scan => [:u_dffrl_async_instr_scan, :din]
  port :tck_l => [:u_dffrl_async_instr_scan, :clk]
  port :tap_rst_l => [:u_dffrl_async_instr_scan, :rst_l]
  port [:u_dffrl_async_instr_scan, :q] => :instr_scan

  instance :u_dffrl_async_global_shift_enable_pre, DffrlAsyncNs, SIZE: 1
  port :next_global_shift_enable_pre => [:u_dffrl_async_global_shift_enable_pre, :din]
  port :tck_l => [:u_dffrl_async_global_shift_enable_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_global_shift_enable_pre, :rst_l]
  port [:u_dffrl_async_global_shift_enable_pre, :q] => :global_shift_enable_pre

  instance :u_dffrl_async_ctu_tst_macrotest, DffrlAsyncNs, SIZE: 1
  port :next_ctu_tst_macrotest => [:u_dffrl_async_ctu_tst_macrotest, :din]
  port :tck_l => [:u_dffrl_async_ctu_tst_macrotest, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_tst_macrotest, :rst_l]
  port [:u_dffrl_async_ctu_tst_macrotest, :q] => :ctu_tst_macrotest

  instance :u_dffrl_async_ctu_tst_short_chain, DffrlAsyncNs, SIZE: 1
  port :next_ctu_tst_short_chain => [:u_dffrl_async_ctu_tst_short_chain, :din]
  port :tck_l => [:u_dffrl_async_ctu_tst_short_chain, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_tst_short_chain, :rst_l]
  port [:u_dffrl_async_ctu_tst_short_chain, :q] => :ctu_tst_short_chain

  instance :u_dffrl_async_scan_dump_shiftdr_cnt, DffrlAsyncNs182, SIZE: 4
  port :next_scan_dump_shiftdr_cnt => [:u_dffrl_async_scan_dump_shiftdr_cnt, :din]
  port :tck_l => [:u_dffrl_async_scan_dump_shiftdr_cnt, :clk]
  port :tap_rst_l => [:u_dffrl_async_scan_dump_shiftdr_cnt, :rst_l]
  port [:u_dffrl_async_scan_dump_shiftdr_cnt, :q] => :scan_dump_shiftdr_cnt

  instance :u_dffrl_async_ctu_efc_capturedr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_capturedr => [:u_dffrl_async_ctu_efc_capturedr, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_capturedr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_capturedr, :rst_l]
  port [:u_dffrl_async_ctu_efc_capturedr, :q] => :ctu_efc_capturedr

  instance :u_dffrl_async_ctu_efc_shiftdr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_shiftdr => [:u_dffrl_async_ctu_efc_shiftdr, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_shiftdr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_shiftdr, :rst_l]
  port [:u_dffrl_async_ctu_efc_shiftdr, :q] => :ctu_efc_shiftdr

  instance :u_dffrl_async_ctu_efc_updatedr, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_updatedr => [:u_dffrl_async_ctu_efc_updatedr, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_updatedr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_updatedr, :rst_l]
  port [:u_dffrl_async_ctu_efc_updatedr, :q] => :ctu_efc_updatedr

  instance :u_dffrl_async_efc_tck_pre, DffrlAsyncNs, SIZE: 1
  port :next_efc_tck_pre => [:u_dffrl_async_efc_tck_pre, :din]
  port :tck_l => [:u_dffrl_async_efc_tck_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_efc_tck_pre, :rst_l]
  port [:u_dffrl_async_efc_tck_pre, :q] => :efc_tck_pre

  instance :u_dffrl_async_ctu_efc_fuse_bypass, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_fuse_bypass => [:u_dffrl_async_ctu_efc_fuse_bypass, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_fuse_bypass, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_fuse_bypass, :rst_l]
  port [:u_dffrl_async_ctu_efc_fuse_bypass, :q] => :ctu_efc_fuse_bypass

  instance :u_dffrl_async_ctu_efc_read_en, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_read_en => [:u_dffrl_async_ctu_efc_read_en, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_read_en, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_read_en, :rst_l]
  port [:u_dffrl_async_ctu_efc_read_en, :q] => :ctu_efc_read_en

  instance :u_dffrl_async_ctu_efc_dest_sample, DffrlAsyncNs, SIZE: 1
  port :next_ctu_efc_dest_sample => [:u_dffrl_async_ctu_efc_dest_sample, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_dest_sample, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_dest_sample, :rst_l]
  port [:u_dffrl_async_ctu_efc_dest_sample, :q] => :ctu_efc_dest_sample

  instance :u_dffsl_async_suppress_capture_l, DffslAsyncNs169, SIZE: 1
  port :next_suppress_capture_l => [:u_dffsl_async_suppress_capture_l, :din]
  port :tck_l => [:u_dffsl_async_suppress_capture_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_suppress_capture_l, :set_l]
  port [:u_dffsl_async_suppress_capture_l, :q] => :suppress_capture_l

  instance :u_dffrl_async_ctu_efc_rowaddr, DffrlAsyncNs36, SIZE: 7
  port :next_ctu_efc_rowaddr => [:u_dffrl_async_ctu_efc_rowaddr, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_rowaddr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_rowaddr, :rst_l]
  port [:u_dffrl_async_ctu_efc_rowaddr, :q] => :ctu_efc_rowaddr

  instance :u_dffrl_async_ctu_efc_coladdr, DffrlAsyncNs33, SIZE: 5
  port :next_ctu_efc_coladdr => [:u_dffrl_async_ctu_efc_coladdr, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_coladdr, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_coladdr, :rst_l]
  port [:u_dffrl_async_ctu_efc_coladdr, :q] => :ctu_efc_coladdr

  instance :u_dffrl_async_ctu_efc_read_mode, DffrlAsyncNs8, SIZE: 3
  port :next_ctu_efc_read_mode => [:u_dffrl_async_ctu_efc_read_mode, :din]
  port :tck_l => [:u_dffrl_async_ctu_efc_read_mode, :clk]
  port :tap_rst_l => [:u_dffrl_async_ctu_efc_read_mode, :rst_l]
  port [:u_dffrl_async_ctu_efc_read_mode, :q] => :ctu_efc_read_mode

  instance :u_dffrl_async_nstep_mode, DffrlAsyncNs, SIZE: 1
  port :next_nstep_mode => [:u_dffrl_async_nstep_mode, :din]
  port :tck_l => [:u_dffrl_async_nstep_mode, :clk]
  port :tap_rst_l => [:u_dffrl_async_nstep_mode, :rst_l]
  port [:u_dffrl_async_nstep_mode, :q] => :nstep_mode

  instance :u_dffsl_async_dft_clsp_nstep_capture_l, DffslAsyncNs169, SIZE: 1
  port :next_dft_clsp_nstep_capture_l => [:u_dffsl_async_dft_clsp_nstep_capture_l, :din]
  port :tck_l => [:u_dffsl_async_dft_clsp_nstep_capture_l, :clk]
  port :tap_rst_l => [:u_dffsl_async_dft_clsp_nstep_capture_l, :set_l]
  port [:u_dffsl_async_dft_clsp_nstep_capture_l, :q] => :dft_clsp_nstep_capture_l

  instance :u_dffrl_async_sel_tck2_pre, DffrlAsyncNs, SIZE: 1
  port :next_sel_tck2_pre => [:u_dffrl_async_sel_tck2_pre, :din]
  port :tck_l => [:u_dffrl_async_sel_tck2_pre, :clk]
  port :tap_rst_l => [:u_dffrl_async_sel_tck2_pre, :rst_l]
  port [:u_dffrl_async_sel_tck2_pre, :q] => :sel_tck2_pre

  instance :u_dffrl_async_jtag_clsp_force_cken_cmp, DffrlAsyncNs, SIZE: 1
  port :next_jtag_clsp_force_cken_cmp => [:u_dffrl_async_jtag_clsp_force_cken_cmp, :din]
  port :tck_l => [:u_dffrl_async_jtag_clsp_force_cken_cmp, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_clsp_force_cken_cmp, :rst_l]
  port [:u_dffrl_async_jtag_clsp_force_cken_cmp, :q] => :jtag_clsp_force_cken_cmp

  instance :u_dffrl_async_jtag_clsp_force_cken_dram, DffrlAsyncNs, SIZE: 1
  port :next_jtag_clsp_force_cken_dram => [:u_dffrl_async_jtag_clsp_force_cken_dram, :din]
  port :tck_l => [:u_dffrl_async_jtag_clsp_force_cken_dram, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_clsp_force_cken_dram, :rst_l]
  port [:u_dffrl_async_jtag_clsp_force_cken_dram, :q] => :jtag_clsp_force_cken_dram

  instance :u_dffrl_async_jtag_clsp_force_cken_jbus, DffrlAsyncNs, SIZE: 1
  port :next_jtag_clsp_force_cken_jbus => [:u_dffrl_async_jtag_clsp_force_cken_jbus, :din]
  port :tck_l => [:u_dffrl_async_jtag_clsp_force_cken_jbus, :clk]
  port :tap_rst_l => [:u_dffrl_async_jtag_clsp_force_cken_jbus, :rst_l]
  port [:u_dffrl_async_jtag_clsp_force_cken_jbus, :q] => :jtag_clsp_force_cken_jbus

  instance :u_dffrl_async_pll_bypass_tap, DffrlAsyncNs, SIZE: 1
  port :next_pll_bypass_tap => [:u_dffrl_async_pll_bypass_tap, :din]
  port :tck_l => [:u_dffrl_async_pll_bypass_tap, :clk]
  port :tap_rst_l => [:u_dffrl_async_pll_bypass_tap, :rst_l]
  port [:u_dffrl_async_pll_bypass_tap, :q] => :pll_bypass_tap

  instance :u_dff_creg_rdrtrn_load_d1, DffNs, SIZE: 1
  port :creg_rdrtrn_load => [:u_dff_creg_rdrtrn_load_d1, :din]
  port :io_tck => [:u_dff_creg_rdrtrn_load_d1, :clk]
  port [:u_dff_creg_rdrtrn_load_d1, :q] => :creg_rdrtrn_load_d1

  instance :u_dff_creg_jtag_rdrtrn_vld_d, DffNs, SIZE: 1
  port :creg_jtag_rdrtrn_vld => [:u_dff_creg_jtag_rdrtrn_vld_d, :din]
  port :io_tck => [:u_dff_creg_jtag_rdrtrn_vld_d, :clk]
  port [:u_dff_creg_jtag_rdrtrn_vld_d, :q] => :creg_jtag_rdrtrn_vld_d

  instance :u_dff_creg_jtag_rdrtrn_vld_d2, DffNs, SIZE: 1
  port :creg_jtag_rdrtrn_vld_d => [:u_dff_creg_jtag_rdrtrn_vld_d2, :din]
  port :io_tck => [:u_dff_creg_jtag_rdrtrn_vld_d2, :clk]
  port [:u_dff_creg_jtag_rdrtrn_vld_d2, :q] => :creg_jtag_rdrtrn_vld_d2

  instance :u_dff_tap_shift_dr_state_d1, DffNs, SIZE: 1
  port :tap_shift_dr_state => [:u_dff_tap_shift_dr_state_d1, :din]
  port :io_tck => [:u_dff_tap_shift_dr_state_d1, :clk]
  port [:u_dff_tap_shift_dr_state_d1, :q] => :tap_shift_dr_state_d1

  instance :u_dff_tap_update_ir_state_d1, DffNs, SIZE: 1
  port :tap_update_ir_state => [:u_dff_tap_update_ir_state_d1, :din]
  port :io_tck => [:u_dff_tap_update_ir_state_d1, :clk]
  port [:u_dff_tap_update_ir_state_d1, :q] => :tap_update_ir_state_d1

  instance :u_dff_tap_update_ir_state_d2, DffNs, SIZE: 1
  port :tap_update_ir_state_d1 => [:u_dff_tap_update_ir_state_d2, :din]
  port :io_tck => [:u_dff_tap_update_ir_state_d2, :clk]
  port [:u_dff_tap_update_ir_state_d2, :q] => :tap_update_ir_state_d2

  instance :u_dff_instr_iob_rd_d1, DffNs, SIZE: 1
  port :instr_iob_rd => [:u_dff_instr_iob_rd_d1, :din]
  port :io_tck => [:u_dff_instr_iob_rd_d1, :clk]
  port [:u_dff_instr_iob_rd_d1, :q] => :instr_iob_rd_d1

  instance :u_dff_instr_iob_raddr_d1, DffNs, SIZE: 1
  port :instr_iob_raddr => [:u_dff_instr_iob_raddr_d1, :din]
  port :io_tck => [:u_dff_instr_iob_raddr_d1, :clk]
  port [:u_dff_instr_iob_raddr_d1, :q] => :instr_iob_raddr_d1

  instance :u_dff_efc_read_mode, DffNs200, SIZE: 3
  port :next_efc_read_mode => [:u_dff_efc_read_mode, :din]
  port :io_tck => [:u_dff_efc_read_mode, :clk]
  port [:u_dff_efc_read_mode, :q] => :efc_read_mode

  instance :u_dff_efc_coladdr, DffNs45, SIZE: 5
  port :next_efc_coladdr => [:u_dff_efc_coladdr, :din]
  port :io_tck => [:u_dff_efc_coladdr, :clk]
  port [:u_dff_efc_coladdr, :q] => :efc_coladdr

  instance :u_dff_efc_rowaddr, DffNs201, SIZE: 7
  port :next_efc_rowaddr => [:u_dff_efc_rowaddr, :din]
  port :io_tck => [:u_dff_efc_rowaddr, :clk]
  port [:u_dff_efc_rowaddr, :q] => :efc_rowaddr

  instance :u_dff_bist_result_reg, DffNs202, SIZE: 24
  port :next_bist_result_reg => [:u_dff_bist_result_reg, :din]
  port :io_tck => [:u_dff_bist_result_reg, :clk]
  port [:u_dff_bist_result_reg, :q] => :bist_result_reg

  instance :u_dff_creg_rdrtrn, DffNs203, SIZE: 65
  port :next_creg_rdrtrn => [:u_dff_creg_rdrtrn, :din]
  port :io_tck => [:u_dff_creg_rdrtrn, :clk]
  port [:u_dff_creg_rdrtrn, :q] => :creg_rdrtrn

  instance :u_dff_creg_wdata, DffNs13, SIZE: 64
  port :next_creg_wdata => [:u_dff_creg_wdata, :din]
  port :io_tck => [:u_dff_creg_wdata, :clk]
  port [:u_dff_creg_wdata, :q] => :creg_wdata

  instance :u_dff_creg_addr, DffNs204, SIZE: 40
  port :next_creg_addr => [:u_dff_creg_addr, :din]
  port :io_tck => [:u_dff_creg_addr, :clk]
  port [:u_dff_creg_addr, :q] => :creg_addr

  instance :u_dff_idcode, DffNs47, SIZE: 32
  port :next_idcode => [:u_dff_idcode, :din]
  port :io_tck => [:u_dff_idcode, :clk]
  port [:u_dff_idcode, :q] => :idcode

  instance :u_dff_cken_dram_wait, DffNs25, SIZE: 4
  port :next_cken_dram_wait => [:u_dff_cken_dram_wait, :din]
  port :io_tck => [:u_dff_cken_dram_wait, :clk]
  port [:u_dff_cken_dram_wait, :q] => :cken_dram_wait

  instance :u_dff_cken_jbus_wait, DffNs25, SIZE: 4
  port :next_cken_jbus_wait => [:u_dff_cken_jbus_wait, :din]
  port :io_tck => [:u_dff_cken_jbus_wait, :clk]
  port [:u_dff_cken_jbus_wait, :q] => :cken_jbus_wait

  instance :u_dff_cken_other_wait, DffNs25, SIZE: 4
  port :next_cken_other_wait => [:u_dff_cken_other_wait, :din]
  port :io_tck => [:u_dff_cken_other_wait, :clk]
  port [:u_dff_cken_other_wait, :q] => :cken_other_wait

  instance :u_dff_pads_ctu_si_bypmux_out_ff_nsr, DffNs, SIZE: 1
  port :pads_ctu_si_bypmux_out => [:u_dff_pads_ctu_si_bypmux_out_ff_nsr, :din]
  port :io_tck => [:u_dff_pads_ctu_si_bypmux_out_ff_nsr, :clk]
  port [:u_dff_pads_ctu_si_bypmux_out_ff_nsr, :q] => :pads_ctu_si_bypmux_out_ff

  behavior do
    pin_based_shift_en <= ((test_mode_pin & (~io_trst_l)) & io_tms)
    _instr_bypass_1 = ((tap_instructions[5..0] == lit(63, width: 6)) | ((tap_instructions[5..2] == lit(1, width: 4)) & reduce_or(tap_instructions[1..0])))
    _instr_bypass_2 = (_instr_bypass_1 | ((tap_instructions[5..2] == lit(4, width: 4)) & reduce_or(tap_instructions[1..0])))
    _instr_bypass_3 = ((_instr_bypass_2 | (tap_instructions[5..0] == lit(25, width: 6))) | (tap_instructions[5..0] == lit(39, width: 6)))
    instr_bypass <= ((_instr_bypass_3 | (tap_instructions[5..0] == lit(47, width: 6))) | (tap_instructions[5..4] == lit(3, width: 2)))
    instr_idcode <= (tap_instructions[5..0] == lit(1, width: 6))
    instr_highz <= (tap_instructions[5..0] == lit(3, width: 6))
    instr_clamp <= (tap_instructions[5..0] == lit(4, width: 6))
    next_instr_highz <= (next_tap_instructions[5..0] == lit(3, width: 6))
    next_instr_clamp <= (next_tap_instructions[5..0] == lit(4, width: 6))
    next_instr_extest <= (next_tap_instructions[5..0] == lit(0, width: 6))
    next_instr_sample_preload <= (next_tap_instructions[5..0] == lit(2, width: 6))
    instr_creg_addr <= (tap_instructions[5..0] == lit(8, width: 6))
    instr_creg_wdata <= (tap_instructions[5..0] == lit(9, width: 6))
    instr_creg_rdata <= (tap_instructions[5..0] == lit(10, width: 6))
    instr_creg_scratch <= (tap_instructions[5..0] == lit(11, width: 6))
    instr_iob_wr <= (tap_instructions[5..0] == lit(12, width: 6))
    instr_iob_rd <= (tap_instructions[5..0] == lit(13, width: 6))
    instr_iob_waddr <= (tap_instructions[5..0] == lit(14, width: 6))
    instr_iob_wdata <= (tap_instructions[5..0] == lit(15, width: 6))
    instr_iob_raddr <= (tap_instructions[5..0] == lit(16, width: 6))
    instr_scan_parallel <= (tap_instructions[5..0] == lit(32, width: 6))
    instr_scan_serial <= (tap_instructions[5..0] == lit(33, width: 6))
    instr_scan_dump <= (tap_instructions[5..0] == lit(38, width: 6))
    next_instr_scan_parallel <= (next_tap_instructions[5..0] == lit(32, width: 6))
    next_instr_scan_serial <= (next_tap_instructions[5..0] == lit(33, width: 6))
    next_instr_scan_mtest_long <= (next_tap_instructions[5..0] == lit(34, width: 6))
    next_instr_scan_mtest_short <= (next_tap_instructions[5..0] == lit(35, width: 6))
    next_instr_scan_dump <= (next_tap_instructions[5..0] == lit(38, width: 6))
    next_instr_sscan_t0 <= (next_tap_instructions[5..0] == lit(28, width: 6))
    next_instr_sscan_t1 <= (next_tap_instructions[5..0] == lit(29, width: 6))
    next_instr_sscan_t2 <= (next_tap_instructions[5..0] == lit(30, width: 6))
    next_instr_sscan_t3 <= (next_tap_instructions[5..0] == lit(31, width: 6))
    instr_scan_bypass_en <= (tap_instructions[5..0] == lit(36, width: 6))
    instr_scan_nstep <= (tap_instructions[5..0] == lit(37, width: 6))
    instr_mbist_serial <= (tap_instructions[5..0] == lit(20, width: 6))
    instr_mbist_parallel <= (tap_instructions[5..0] == lit(21, width: 6))
    instr_mbist_result <= (tap_instructions[5..0] == lit(22, width: 6))
    instr_mbist_abort <= (tap_instructions[5..0] == lit(23, width: 6))
    next_instr_efc_read <= (next_tap_instructions[5..0] == lit(40, width: 6))
    next_instr_efc_bypass_data <= (next_tap_instructions[5..0] == lit(41, width: 6))
    next_instr_efc_bypass <= (next_tap_instructions[5..0] == lit(42, width: 6))
    instr_efc_read <= (tap_instructions[5..0] == lit(40, width: 6))
    instr_efc_bypass_data <= (tap_instructions[5..0] == lit(41, width: 6))
    instr_efc_read_mode <= (tap_instructions[5..0] == lit(43, width: 6))
    instr_efc_col_addr <= (tap_instructions[5..0] == lit(44, width: 6))
    instr_efc_row_addr <= (tap_instructions[5..0] == lit(45, width: 6))
    instr_efc_dest_sample <= (tap_instructions[5..0] == lit(46, width: 6))
    instr_pll_bypass <= (tap_instructions[5..0] == lit(24, width: 6))
    instr_clk_stop_id <= (tap_instructions[5..0] == lit(26, width: 6))
    instr_clk_sel <= (tap_instructions[5..0] == lit(27, width: 6))
    instr_scan_mtest <= ((tap_instructions[5..0] == lit(34, width: 6)) | (tap_instructions[5..0] == lit(35, width: 6)))
    next_instr_scan_mtest <= (next_instr_scan_mtest_long | next_instr_scan_mtest_short)
    instr_efc_shift <= (instr_efc_bypass_data | instr_efc_read)
    tap_bypass_sel <= ((instr_highz | instr_clamp) | instr_bypass)
    _tap_so_4 = (((idcode[0] & instr_idcode) | (pads_ctu_bsi & bscan_enable)) | (creg_addr[39] & instr_creg_addr))
    _tap_so_5 = (((_tap_so_4 | (creg_wdata[63] & instr_creg_wdata)) | (scratch_reg[63] & instr_creg_scratch)) | (creg_rdrtrn_out & instr_creg_rdata))
    _tap_so_6 = (((_tap_so_5 | (pads_ctu_si_bypmux_out_ff & instr_scan)) | (efc_ctu_data_out & instr_efc_shift)) | (shadow_scan_out & shadow_scan_instr))
    tap_so <= (_tap_so_6 | (bist_result_reg[23] & instr_mbist_result))
    io_tdo_en <= ((tap_tdo_en | instr_creg_rdata) | dft_pin_pscan)
    next_idcode <= mux((instr_idcode & tap_capture_dr_state), cat(jtag_id, lit(0x1aaa, width: 16), lit(62, width: 11), lit(1, width: 1)), mux((instr_idcode & tap_shift_dr_state), cat(io_tdi, idcode[31..1]), idcode))
    creg_addr_instr <= ((instr_creg_addr | instr_iob_waddr) | instr_iob_raddr)
    creg_addr_shift <= (creg_addr_instr & tap_shift_dr_state)
    next_creg_addr <= mux(creg_addr_shift, cat(creg_addr[38..0], io_tdi), creg_addr)
    jtag_creg_addr <= creg_addr
    creg_data_instr <= (instr_creg_wdata | instr_iob_wdata)
    creg_wdata_shift <= (creg_data_instr & tap_shift_dr_state)
    next_creg_wdata <= mux(creg_wdata_shift, cat(creg_wdata[62..0], io_tdi), creg_wdata)
    jtag_creg_data <= creg_wdata
    next_jtag_creg_addr_en <= (tap_update_dr_state & creg_addr_instr)
    next_jtag_creg_wr_en <= (instr_iob_wr | (tap_update_dr_state & (instr_iob_wdata | instr_iob_waddr)))
    next_jtag_creg_rd_en <= (instr_iob_rd | (tap_update_dr_state & instr_iob_raddr))
    next_jtag_creg_data_en <= (tap_update_dr_state & creg_data_instr)
    creg_rdrtrn_load <= (creg_jtag_rdrtrn_vld & (~creg_jtag_rdrtrn_vld_d2))
    jtag_creg_rdrtrn_complete <= creg_rdrtrn_load_d1
    creg_rdrtrn_shift <= ((instr_creg_rdata & tap_shift_dr_state) & creg_rdrtrn_vld)
    next_creg_rdrtrn <= mux(creg_rdrtrn_load, cat(lit(1, width: 1), creg_jtag_rdrtrn_data), mux(creg_rdrtrn_shift, cat(creg_rdrtrn[63..0], io_tdi), creg_rdrtrn))
    clear_creg_rdrtrn_vld <= ((instr_iob_rd & (~instr_iob_rd_d1)) | (instr_iob_raddr & (~instr_iob_raddr_d1)))
    next_creg_rdrtrn_vld <= (creg_rdrtrn_load | (creg_rdrtrn_vld & (~clear_creg_rdrtrn_vld)))
    creg_rdrtrn_out <= (creg_rdrtrn[64] & creg_rdrtrn_vld)
    scratch_en_shift_dr <= (instr_creg_scratch & tap_shift_dr_state)
    scratch_reg_load <= (instr_creg_scratch & tap_capture_dr_state)
    next_scratch_reg <= mux(scratch_reg_load, creg_jtag_scratch_data, mux(scratch_en_shift_dr, cat(scratch_reg[62..0], io_tdi), scratch_reg))
    next_instr_normal_scan <= (((next_instr_scan_parallel | next_instr_scan_serial) | next_instr_scan_mtest_long) | next_instr_scan_mtest_short)
    next_instr_scan <= (next_instr_normal_scan | next_instr_scan_dump)
    next_global_shift_enable_pre <= ((instr_normal_scan | scan_dump_cken_cmp) & (tap_shift_exit2_dr_state | tap_shift_dr_state_d1))
    global_shift_enable <= ((global_shift_enable_pre & (~pin_based_pscan_mode)) | pin_based_shift_en)
    ctu_tst_scanmode <= (instr_scan | pin_based_pscan_mode)
    next_ctu_tst_macrotest <= (next_instr_scan_mtest_long | next_instr_scan_mtest_short)
    next_ctu_tst_short_chain <= next_instr_scan_mtest_short
    ctu_tst_scan_disable <= pin_based_pscan_mode
    ctu_ddr_testmode_l <= (~ctu_tst_scanmode)
    next_global_scan_bypass_en <= (global_scan_bypass_en ^ (instr_scan_bypass_en & tap_update_ir_state_d1))
    global_scan_bypass_en <= (global_scan_bypass_en_pre & (~pin_based_shift_en))
    _next_pscan_select_pre_7 = ((next_instr_scan_dump | next_instr_scan_mtest) & (next_tap_instructions[6] == lit(1, width: 1)))
    next_pscan_select_pre <= (next_instr_scan_parallel | _next_pscan_select_pre_7)
    pscan_select <= (pin_based_pscan_mode | pscan_select_pre)
    ctu_pads_so <= io_tdi
    dft_pin_pscan <= pin_based_pscan_mode
    dft_pin_pscan_l <= (~pin_based_pscan_mode)
    dft_ctu_scan_disable <= (~dft_pin_pscan)
    ctu_pads_bso <= mux(dft_pin_pscan, pads_ctu_si_bypmux_out, io_tdi)
    bypass_chain31 <= ((global_scan_bypass_en & (~pin_based_shift_en)) & tap_instructions[8])
    pads_ctu_si_bypmux_out <= mux(bypass_chain31, ctu_fpu_so, pads_ctu_si)
    testmode_l <= (~pin_based_pscan_mode)
    jtag_clsp_ignore_wrm_rst <= instr_scan
    _next_suppress_capture_l_8 = ((next_tap_instructions[6] & (~nstep_mode)) & (next_instr_scan_parallel | next_instr_scan_serial))
    next_suppress_capture_l <= (~(tap_capture_dr_state & (next_instr_scan_dump | _next_suppress_capture_l_8)))
    next_bscan_enable <= (next_instr_extest | next_instr_sample_preload)
    bscan_mode_ctl <= ((next_instr_extest | next_instr_clamp) | next_instr_highz)
    bscan_hiz_l <= (~next_instr_highz)
    bscan_update_dr <= (next_bscan_enable & tap_update_dr_state)
    bscan_clock_dr_pre <= ((next_bscan_enable & (tap_capture_dr_state | tap_shift_dr_state)) | next_pads_tck_pre)
    bscan_shift_dr_pre <= ((next_bscan_enable & tap_shift_exit2_dr_state) | next_pads_sscan_se_pre)
    next_ctu_ddr0_mode_ctl <= bscan_mode_ctl
    next_ctu_ddr0_hiz_l <= bscan_hiz_l
    next_ctu_ddr0_update_dr <= bscan_update_dr
    next_ddr0_clock_dr_pre <= bscan_clock_dr_pre
    next_ddr0_shift_dr_pre <= bscan_shift_dr_pre
    ctu_ddr0_clock_dr <= ((ddr0_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_ddr0_shift_dr <= (ddr0_shift_dr_pre | pin_based_shift_en)
    next_ctu_ddr1_mode_ctl <= bscan_mode_ctl
    next_ctu_ddr1_hiz_l <= bscan_hiz_l
    next_ctu_ddr1_update_dr <= bscan_update_dr
    next_ddr1_clock_dr_pre <= bscan_clock_dr_pre
    next_ddr1_shift_dr_pre <= bscan_shift_dr_pre
    ctu_ddr1_clock_dr <= ((ddr1_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_ddr1_shift_dr <= (ddr1_shift_dr_pre | pin_based_shift_en)
    next_ctu_ddr2_mode_ctl <= bscan_mode_ctl
    next_ctu_ddr2_hiz_l <= bscan_hiz_l
    next_ctu_ddr2_update_dr <= bscan_update_dr
    next_ddr2_clock_dr_pre <= bscan_clock_dr_pre
    next_ddr2_shift_dr_pre <= bscan_shift_dr_pre
    ctu_ddr2_clock_dr <= ((ddr2_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_ddr2_shift_dr <= (ddr2_shift_dr_pre | pin_based_shift_en)
    next_ctu_ddr3_mode_ctl <= bscan_mode_ctl
    next_ctu_ddr3_hiz_l <= bscan_hiz_l
    next_ctu_ddr3_update_dr <= bscan_update_dr
    next_ddr3_clock_dr_pre <= bscan_clock_dr_pre
    next_ddr3_shift_dr_pre <= bscan_shift_dr_pre
    ctu_ddr3_clock_dr <= ((ddr3_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_ddr3_shift_dr <= (ddr3_shift_dr_pre | pin_based_shift_en)
    next_ctu_jbusl_mode_ctl <= bscan_mode_ctl
    next_ctu_jbusl_hiz_l <= bscan_hiz_l
    next_ctu_jbusl_update_dr <= bscan_update_dr
    next_jbusl_clock_dr_pre <= bscan_clock_dr_pre
    next_jbusl_shift_dr_pre <= bscan_shift_dr_pre
    ctu_jbusl_clock_dr <= ((jbusl_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_jbusl_shift_dr <= (jbusl_shift_dr_pre | pin_based_shift_en)
    next_ctu_jbusr_mode_ctl <= bscan_mode_ctl
    next_ctu_jbusr_hiz_l <= bscan_hiz_l
    next_ctu_jbusr_update_dr <= bscan_update_dr
    next_jbusr_clock_dr_pre <= bscan_clock_dr_pre
    next_jbusr_shift_dr_pre <= bscan_shift_dr_pre
    ctu_jbusr_clock_dr <= ((jbusr_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_jbusr_shift_dr <= (jbusr_shift_dr_pre | pin_based_shift_en)
    next_ctu_debug_mode_ctl <= bscan_mode_ctl
    next_ctu_debug_hiz_l <= bscan_hiz_l
    next_ctu_debug_update_dr <= bscan_update_dr
    next_debug_clock_dr_pre <= bscan_clock_dr_pre
    next_debug_shift_dr_pre <= bscan_shift_dr_pre
    ctu_debug_clock_dr <= ((debug_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_debug_shift_dr <= (debug_shift_dr_pre | pin_based_shift_en)
    next_ctu_misc_mode_ctl <= bscan_mode_ctl
    next_ctu_misc_hiz_l <= bscan_hiz_l
    next_ctu_misc_update_dr <= bscan_update_dr
    next_misc_clock_dr_pre <= bscan_clock_dr_pre
    next_misc_shift_dr_pre <= bscan_shift_dr_pre
    ctu_misc_clock_dr <= ((misc_clock_dr_pre | pin_based_pscan_mode) & io_tck)
    ctu_misc_shift_dr <= (misc_shift_dr_pre | pin_based_shift_en)
    next_shadow_scan_instr <= (((next_instr_sscan_t0 | next_instr_sscan_t1) | next_instr_sscan_t2) | next_instr_sscan_t3)
    next_ctu_global_snap <= (next_shadow_scan_instr & (~tap_capture_dr_state))
    next_spc_sscan_tid <= cat(
      next_instr_sscan_t3, next_instr_sscan_t2, next_instr_sscan_t1,
      (next_instr_sscan_t0 | (~((next_instr_sscan_t1 | next_instr_sscan_t2) | next_instr_sscan_t3)))
    )
    ctu_spc_sscan_tid <= mux(global_shift_enable, lit(1, width: 4), spc_sscan_tid)
    shadow_scan_config_reg_en <= (shadow_scan_instr & (tap_update_ir_state | tap_pause_dr_state))
    _next_shadow_scan_config_reg_9 = mux(tap_update_ir_state, tap_instructions[13..6], (shadow_scan_config_reg & shadow_scan_config_mask))
    next_shadow_scan_config_reg <= mux(shadow_scan_config_reg_en, _next_shadow_scan_config_reg_9, shadow_scan_config_reg)
    _shadow_scan_config_mask_10 = mux(((shadow_scan_config_reg & lit(254, width: 8)) == lit(2, width: 8)), lit(1, width: 8), lit(0, width: 8))
    _shadow_scan_config_mask_11 = mux(((shadow_scan_config_reg & lit(252, width: 8)) == lit(4, width: 8)), lit(3, width: 8), _shadow_scan_config_mask_10)
    _shadow_scan_config_mask_12 = mux(((shadow_scan_config_reg & lit(248, width: 8)) == lit(8, width: 8)), lit(7, width: 8), _shadow_scan_config_mask_11)
    _shadow_scan_config_mask_13 = mux(((shadow_scan_config_reg & lit(240, width: 8)) == lit(16, width: 8)), lit(15, width: 8), _shadow_scan_config_mask_12)
    _shadow_scan_config_mask_14 = mux(((shadow_scan_config_reg & lit(224, width: 8)) == lit(32, width: 8)), lit(31, width: 8), _shadow_scan_config_mask_13)
    _shadow_scan_config_mask_15 = mux(((shadow_scan_config_reg & lit(192, width: 8)) == lit(64, width: 8)), lit(63, width: 8), _shadow_scan_config_mask_14)
    shadow_scan_config_mask <= mux(((shadow_scan_config_reg & lit(128, width: 8)) == lit(128, width: 8)), lit(127, width: 8), _shadow_scan_config_mask_15)
    next_spc0_sscan <= (next_shadow_scan_config_reg[7] == lit(1, width: 1))
    next_spc1_sscan <= (next_shadow_scan_config_reg[7..6] == lit(1, width: 2))
    next_spc2_sscan <= (next_shadow_scan_config_reg[7..5] == lit(1, width: 3))
    next_spc3_sscan <= (next_shadow_scan_config_reg[7..4] == lit(1, width: 4))
    next_spc4_sscan <= (next_shadow_scan_config_reg[7..3] == lit(1, width: 5))
    next_spc5_sscan <= (next_shadow_scan_config_reg[7..2] == lit(1, width: 6))
    next_spc6_sscan <= (next_shadow_scan_config_reg[7..1] == lit(1, width: 7))
    next_spc7_sscan <= (next_shadow_scan_config_reg == lit(1, width: 8))
    next_pads_sscan <= (next_shadow_scan_config_reg == lit(0, width: 8))
    next_spc0_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc0_sscan)))
    next_spc1_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc1_sscan)))
    next_spc2_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc2_sscan)))
    next_spc3_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc3_sscan)))
    next_spc4_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc4_sscan)))
    next_spc5_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc5_sscan)))
    next_spc6_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc6_sscan)))
    next_spc7_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_spc7_sscan)))
    next_pads_sscan_se_pre <= (tap_shift_exit2_dr_state & (next_instr_scan | (next_shadow_scan_instr & next_pads_sscan)))
    ctu_spc0_sscan_se <= (spc0_sscan_se_pre | pin_based_shift_en)
    ctu_spc1_sscan_se <= (spc1_sscan_se_pre | pin_based_shift_en)
    ctu_spc2_sscan_se <= (spc2_sscan_se_pre | pin_based_shift_en)
    ctu_spc3_sscan_se <= (spc3_sscan_se_pre | pin_based_shift_en)
    ctu_spc4_sscan_se <= (spc4_sscan_se_pre | pin_based_shift_en)
    ctu_spc5_sscan_se <= (spc5_sscan_se_pre | pin_based_shift_en)
    ctu_spc6_sscan_se <= (spc6_sscan_se_pre | pin_based_shift_en)
    ctu_spc7_sscan_se <= (spc7_sscan_se_pre | pin_based_shift_en)
    _next_spc0_tck_pre_16 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc0_sscan)))
    next_spc0_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc0_tck_pre_16)
    _next_spc1_tck_pre_17 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc1_sscan)))
    next_spc1_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc1_tck_pre_17)
    _next_spc2_tck_pre_18 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc2_sscan)))
    next_spc2_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc2_tck_pre_18)
    _next_spc3_tck_pre_19 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc3_sscan)))
    next_spc3_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc3_tck_pre_19)
    _next_spc4_tck_pre_20 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc4_sscan)))
    next_spc4_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc4_tck_pre_20)
    _next_spc5_tck_pre_21 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc5_sscan)))
    next_spc5_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc5_tck_pre_21)
    _next_spc6_tck_pre_22 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc6_sscan)))
    next_spc6_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc6_tck_pre_22)
    _next_spc7_tck_pre_23 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_spc7_sscan)))
    next_spc7_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_spc7_tck_pre_23)
    _next_pads_tck_pre_24 = (tap_shift_dr_state & ((next_instr_normal_scan | scan_dump_cken_other) | (next_shadow_scan_instr & next_pads_sscan)))
    next_pads_tck_pre <= ((tap_capture_dr_state & next_shadow_scan_instr) | _next_pads_tck_pre_24)
    ctu_spc0_tck <= (io_tck & (spc0_tck_pre | pin_based_pscan_mode))
    ctu_spc1_tck <= (io_tck & (spc1_tck_pre | pin_based_pscan_mode))
    ctu_spc2_tck <= (io_tck & (spc2_tck_pre | pin_based_pscan_mode))
    ctu_spc3_tck <= (io_tck & (spc3_tck_pre | pin_based_pscan_mode))
    ctu_spc4_tck <= (io_tck & (spc4_tck_pre | pin_based_pscan_mode))
    ctu_spc5_tck <= (io_tck & (spc5_tck_pre | pin_based_pscan_mode))
    ctu_spc6_tck <= (io_tck & (spc6_tck_pre | pin_based_pscan_mode))
    ctu_spc7_tck <= (io_tck & (spc7_tck_pre | pin_based_pscan_mode))
    _shadow_scan_out_25 = mux(((shadow_scan_config_reg & lit(254, width: 8)) == lit(2, width: 8)), spc6_ctu_sscan_out, mux((shadow_scan_config_reg == lit(1, width: 8)), spc7_ctu_sscan_out, pads_ctu_bsi))
    _shadow_scan_out_26 = mux(((shadow_scan_config_reg & lit(252, width: 8)) == lit(4, width: 8)), spc5_ctu_sscan_out, _shadow_scan_out_25)
    _shadow_scan_out_27 = mux(((shadow_scan_config_reg & lit(248, width: 8)) == lit(8, width: 8)), spc4_ctu_sscan_out, _shadow_scan_out_26)
    _shadow_scan_out_28 = mux(((shadow_scan_config_reg & lit(240, width: 8)) == lit(16, width: 8)), spc3_ctu_sscan_out, _shadow_scan_out_27)
    _shadow_scan_out_29 = mux(((shadow_scan_config_reg & lit(224, width: 8)) == lit(32, width: 8)), spc2_ctu_sscan_out, _shadow_scan_out_28)
    _shadow_scan_out_30 = mux(((shadow_scan_config_reg & lit(192, width: 8)) == lit(64, width: 8)), spc1_ctu_sscan_out, _shadow_scan_out_29)
    shadow_scan_out <= mux(((shadow_scan_config_reg & lit(128, width: 8)) == lit(128, width: 8)), spc0_ctu_sscan_out, _shadow_scan_out_30)
    next_ctu_pads_sscan_update <= ((next_shadow_scan_instr & (next_shadow_scan_config_reg == lit(0, width: 8))) & (tap_update_dr_state & next_tap_instructions[14]))
    next_jtag_bist_serial <= (instr_mbist_serial & (tap_update_ir_state_d1 | tap_update_ir_state_d2))
    next_jtag_bist_parallel <= (instr_mbist_parallel & (tap_update_ir_state_d1 | tap_update_ir_state_d2))
    _next_jtag_bist_active_31 = ((instr_mbist_serial & tap_update_ir_state_d1) | (instr_mbist_parallel & tap_update_ir_state_d1))
    next_jtag_bist_active <= mux(_next_jtag_bist_active_31, tap_instructions[17..6], jtag_bist_active)
    next_jtag_bist_abort <= ((instr_mbist_abort & tap_update_ir_state_d1) | (jtag_bist_abort & (~bist_jtag_abort_done)))
    bist_result_reg_load <= (instr_mbist_result & tap_capture_dr_state)
    bist_result_reg_shift <= (instr_mbist_result & tap_shift_dr_state)
    next_bist_result_reg <= mux(bist_result_reg_load, bist_jtag_result, mux(bist_result_reg_shift, cat(bist_result_reg[22..0], io_tdi), bist_result_reg))
    next_ctu_efc_capturedr <= (tap_capture_dr_state & ((next_instr_efc_bypass_data | next_instr_efc_bypass) | next_instr_efc_read))
    next_ctu_efc_shiftdr <= (tap_shift_dr_state & (next_instr_efc_bypass_data | next_instr_efc_read))
    next_ctu_efc_updatedr <= (tap_update_dr_state & ((next_instr_efc_bypass_data | next_instr_efc_bypass) | next_instr_efc_read))
    next_efc_tck_pre <= ((next_ctu_efc_capturedr | next_ctu_efc_shiftdr) | (tap_shift_dr_state & (next_instr_normal_scan | scan_dump_cken_other)))
    ctu_efc_tck <= (io_tck & (efc_tck_pre | pin_based_pscan_mode))
    ctu_efc_data_in <= io_tdi
    next_ctu_efc_fuse_bypass <= next_instr_efc_bypass
    next_ctu_efc_read_en <= next_instr_efc_read
    efc_rowaddr_shift <= (instr_efc_row_addr & tap_shift_dr_state)
    next_efc_rowaddr <= mux(efc_rowaddr_shift, cat(efc_rowaddr[5..0], io_tdi), efc_rowaddr)
    next_ctu_efc_rowaddr <= efc_rowaddr
    efc_coladdr_shift <= (instr_efc_col_addr & tap_shift_dr_state)
    next_efc_coladdr <= mux(efc_coladdr_shift, cat(efc_coladdr[3..0], io_tdi), efc_coladdr)
    next_ctu_efc_coladdr <= efc_coladdr
    efc_read_mode_shift <= (instr_efc_read_mode & tap_shift_dr_state)
    next_efc_read_mode <= mux(efc_read_mode_shift, cat(efc_read_mode[1..0], io_tdi), efc_read_mode)
    next_ctu_efc_read_mode <= efc_read_mode
    next_ctu_efc_dest_sample <= (instr_efc_dest_sample & tap_update_ir_state_d1)
    clk_sel_cpu <= next_tap_instructions[8..6]
    clk_sel_dram <= next_tap_instructions[11..9]
    clk_sel_jbus <= next_tap_instructions[14..12]
    _next_sel_cpu_ff_32 = mux((tap_update_ir_state_d1 & instr_scan), lit(2, width: 3), mux((tap_update_ir_state_d1 & instr_clk_sel), sel_cpu, sel_cpu_ff))
    next_sel_cpu_ff <= mux(pll_bypass_tap, lit(4, width: 3), _next_sel_cpu_ff_32)
    _next_sel_dram_ff_33 = mux((tap_update_ir_state_d1 & instr_scan), lit(2, width: 3), mux((tap_update_ir_state_d1 & instr_clk_sel), sel_dram, sel_dram_ff))
    next_sel_dram_ff <= mux(pll_bypass_tap, lit(1, width: 3), _next_sel_dram_ff_33)
    _next_sel_jbus_ff_34 = mux((tap_update_ir_state_d1 & instr_scan), lit(2, width: 3), mux((tap_update_ir_state_d1 & instr_clk_sel), sel_jbus, sel_jbus_ff))
    next_sel_jbus_ff <= mux(pll_bypass_tap, lit(4, width: 3), _next_sel_jbus_ff_34)
    next_cken_dram_wait <= lit(6, width: 4)
    next_cken_jbus_wait <= lit(6, width: 4)
    next_cken_other_wait <= lit(8, width: 4)
    scan_dump_cken_cmp <= (instr_scan_dump & (~nstep_mode))
    scan_dump_cken_dram <= (scan_dump_cken_cmp & scan_dump_shiftdr_cnt.uge(cken_dram_wait))
    scan_dump_cken_jbus <= (scan_dump_cken_cmp & scan_dump_shiftdr_cnt.uge(cken_jbus_wait))
    scan_dump_cken_other <= (scan_dump_cken_cmp & scan_dump_shiftdr_cnt.uge(cken_other_wait))
    inc_scan_dump_shiftdr_cnt <= (instr_scan_dump & tap_shift_dr_state)
    _next_scan_dump_shiftdr_cnt_35 = mux((inc_scan_dump_shiftdr_cnt & (~reduce_and(scan_dump_shiftdr_cnt))), (scan_dump_shiftdr_cnt + lit(1, width: 4)).resize(4), scan_dump_shiftdr_cnt)
    next_scan_dump_shiftdr_cnt <= mux((tap_update_ir_state_d1 & instr_scan_dump), lit(0, width: 4), _next_scan_dump_shiftdr_cnt_35)
    normal_force_cken <= ((~nstep_mode) & (tap_instructions[7] & ((instr_scan_parallel | instr_scan_serial) | instr_scan_mtest)))
    next_jtag_clsp_force_cken_cmp <= (normal_force_cken | scan_dump_cken_cmp)
    next_jtag_clsp_force_cken_dram <= (normal_force_cken | scan_dump_cken_dram)
    next_jtag_clsp_force_cken_jbus <= (normal_force_cken | scan_dump_cken_jbus)
    jtag_clsp_stop_id_vld <= (instr_clk_stop_id & (tap_update_ir_state_d1 | tap_update_ir_state_d2))
    jtag_clsp_stop_id <= tap_instructions[11..6]
    jtag_nstep_vld <= (instr_scan_nstep & (tap_update_ir_state_d1 | tap_update_ir_state_d2))
    jtag_nstep_domain <= tap_instructions[8..6]
    jtag_nstep_count <= tap_instructions[12..9]
    _next_nstep_mode_36 = mux((((~instr_scan) & (~instr_scan_nstep)) & (~instr_scan_bypass_en)), lit(0, width: 1), nstep_mode)
    next_nstep_mode <= mux(jtag_nstep_vld, lit(1, width: 1), _next_nstep_mode_36)
    next_dft_clsp_nstep_capture_l <= (~(tap_capture_dr_state & next_nstep_mode))
    next_sel_tck2_pre <= ((~nstep_mode) & (instr_scan_parallel | (instr_scan_mtest & (tap_instructions[6] == lit(1, width: 1)))))
    jtag_clsp_sel_tck2 <= (sel_tck2_pre | pin_based_pscan_mode)
    toggle_pll_bypass_tap <= (instr_pll_bypass & tap_update_ir_state_d1)
    next_pll_bypass_tap <= (toggle_pll_bypass_tap ^ pll_bypass_tap)
    pll_bypass <= ((pin_based_pll_bypass | ((~pin_based_pscan_mode) & pll_bypass_tap)) | jtag_clsp_sel_tck2)
    _serial_scan_37 = (((tap_instructions[5..0] == lit(38, width: 6)) | (tap_instructions[5..0] == lit(34, width: 6))) | (tap_instructions[5..0] == lit(35, width: 6)))
    serial_scan <= (instr_scan_serial | ((tap_instructions[6] == lit(0, width: 1)) & _serial_scan_37))
    ctu_fpu_so <= mux((serial_scan & (~pin_based_pscan_mode)), sctag2_ctu_serial_scan_in, io_tdi)
    dft_rng_vctrl <= mux(test_mode_pin, afi_rng_ctl, lit(7, width: 3))
    dft_rng_rst_l <= mux(test_mode_pin, afi_tsr_mode, jbus_rst_l)
    dft_tsr_div <= mux(test_mode_pin, afi_tsr_div, lit(25, width: 9))
    dft_tsr_tsel <= mux(test_mode_pin, afi_tsr_tsel, lit(0, width: 8))
    dft_tsr_reset_l <= mux(test_mode_pin, afi_tsr_mode, lit(0, width: 1))
    dft_pll_div2 <= mux((test_mode_pin & afi_pll_char_mode), afi_pll_div2, lit(0, width: 6))
    dft_pll_clamp_fltr <= mux((test_mode_pin & afi_pll_char_mode), afi_pll_clamp_fltr, lit(0, width: 1))
    dft_pll_arst_l <= mux(pin_based_pscan_mode, lit(0, width: 1), mux((test_mode_pin & afi_pll_char_mode), afi_pll_trst_l, pll_reset_ref_l))
    dft_pll_testmode <= (test_mode_pin & afi_pll_char_mode)
    u_ctu_sel_cpu0_sel_ff <= u_dffsl_async_sel_cpu_ff0_q
    u_ctu_sel_cpu1_sel_ff <= u_dffrl_async_sel_cpu_ff_1to2_q[0]
    u_ctu_sel_cpu2_sel_ff <= u_dffrl_async_sel_cpu_ff_1to2_q[1]
    u_ctu_sel_dram0_sel_ff <= u_dffsl_async_sel_dram_ff0_q
    u_ctu_sel_dram1_sel_ff <= u_dffrl_async_sel_dram_ff_1to2_q[0]
    u_ctu_sel_dram2_sel_ff <= u_dffrl_async_sel_dram_ff_1to2_q[1]
    u_ctu_sel_jbus0_sel_ff <= u_dffsl_async_sel_jbus_ff0_q
    u_ctu_sel_jbus1_sel_ff <= u_dffrl_async_sel_jbus_ff_1to2_q[0]
    u_ctu_sel_jbus2_sel_ff <= u_dffrl_async_sel_jbus_ff_1to2_q[1]
    u_dffsl_async_sel_cpu_ff0_din <= next_sel_cpu_ff[0]
    u_dffrl_async_sel_cpu_ff_1to2_din <= next_sel_cpu_ff[2..1]
    u_dffsl_async_sel_dram_ff0_din <= next_sel_dram_ff[0]
    u_dffrl_async_sel_dram_ff_1to2_din <= next_sel_dram_ff[2..1]
    u_dffsl_async_sel_jbus_ff0_din <= next_sel_jbus_ff[0]
    u_dffrl_async_sel_jbus_ff_1to2_din <= next_sel_jbus_ff[2..1]
    u_dffsl_async_spc_sscan_tid0_din <= next_spc_sscan_tid[0]
    u_dffrl_async_spc_sscan_tid1to3_din <= next_spc_sscan_tid[3..1]
    sel_cpu_0_0 <= clk_sel_cpu[0]
    sel_cpu_1_1 <= (((~clk_sel_cpu[0]) & clk_sel_cpu[1]) & clk_sel_cpu[2])
    sel_cpu_2_2 <= (((~clk_sel_cpu[0]) & clk_sel_cpu[1]) & (~clk_sel_cpu[2]))
    sel_cpu <= cat(sel_cpu_2_2, sel_cpu_1_1, sel_cpu_0_0)
    sel_dram_0_0 <= clk_sel_dram[0]
    sel_dram_1_1 <= (((~clk_sel_dram[0]) & clk_sel_dram[1]) & clk_sel_dram[2])
    sel_dram_2_2 <= (((~clk_sel_dram[0]) & clk_sel_dram[1]) & (~clk_sel_dram[2]))
    sel_dram <= cat(sel_dram_2_2, sel_dram_1_1, sel_dram_0_0)
    sel_jbus_0_0 <= clk_sel_jbus[0]
    sel_jbus_1_1 <= (((~clk_sel_jbus[0]) & clk_sel_jbus[1]) & clk_sel_jbus[2])
    sel_jbus_2_2 <= (((~clk_sel_jbus[0]) & clk_sel_jbus[1]) & (~clk_sel_jbus[2]))
    sel_jbus <= cat(sel_jbus_2_2, sel_jbus_1_1, sel_jbus_0_0)
    ctu_sel_cpu <= cat(u_ctu_sel_cpu2_sel_clk, u_ctu_sel_cpu1_sel_clk, u_ctu_sel_cpu0_sel_clk)
    ctu_sel_dram <= cat(u_ctu_sel_dram2_sel_clk, u_ctu_sel_dram1_sel_clk, u_ctu_sel_dram0_sel_clk)
    ctu_sel_jbus <= cat(u_ctu_sel_jbus2_sel_clk, u_ctu_sel_jbus1_sel_clk, u_ctu_sel_jbus0_sel_clk)
    sel_cpu_ff <= cat(u_dffrl_async_sel_cpu_ff_1to2_q, u_dffsl_async_sel_cpu_ff0_q)
    sel_dram_ff <= cat(u_dffrl_async_sel_dram_ff_1to2_q, u_dffsl_async_sel_dram_ff0_q)
    sel_jbus_ff <= cat(u_dffrl_async_sel_jbus_ff_1to2_q, u_dffsl_async_sel_jbus_ff0_q)
    spc_sscan_tid <= cat(u_dffrl_async_spc_sscan_tid1to3_q, u_dffsl_async_spc_sscan_tid0_q)
  end
end

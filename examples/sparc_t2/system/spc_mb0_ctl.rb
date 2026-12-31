# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_mb0_ctl.v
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

# design/sys/iop/spc/rtl/spc_mb0_ctl.v:35 (fixed configuration)
class SpcMb0Ctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_mb0_ctl"
  end

  output :scan_out
  output :mb0_done
  output :mb0_run
  output :mb0_addr, width: 16
  output :mb0_cmpsel, width: 3
  output :mb0_ict_read_en
  output :mb0_ict_write_en
  output :mb0_icd_read_en
  output :mb0_icd_write_en
  output :mb0_icv_read_en
  output :mb0_icv_write_en
  output :mb0_itb_read_en
  output :mb0_itb_write_en
  output :mb0_write_data, width: 8
  output :mb0_dca_read_en
  output :mb0_dca_write_en
  output :mb0_dta_read_en
  output :mb0_dta_write_en
  output :mb0_dva_read_en
  output :mb0_dva_write_en
  output :mb0_lru_read_en
  output :mb0_lru_write_en
  output :mb0_dtb_read_en
  output :mb0_dtb_write_en
  output :mb0_stb_cam_read_en
  output :mb0_stb_cam_write_en
  output :mb0_stb_ram_read_en
  output :mb0_stb_ram_write_en
  output :mb0_cpq_read_en
  output :mb0_cpq_write_en
  output :mb0_mbist_fail
  output :mbi_cambist_run
  output :mbi_cambist_shift
  output :mbi_dis_clr_ubit
  output :mbi_init_to_zero
  output :mbi_dtb_cam_en_pre
  output :mbi_dtb_demap_en
  output :mbi_itb_cam_en_pre
  output :mbi_itb_demap_en
  output :mbi_repl_write
  output :mbi_demap_type, width: 2
  output :mbi_ptag_data
  output :mbi_scm_cam_en_pre
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_clk_stop
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :lsu_misc_pmen
  input :mbist_start
  input :mbist_bisi_mode
  input :mbist_user_mode
  input :lsu_mbi_dca_fail
  input :lsu_mbi_dta_fail
  input :lsu_mbi_dva_fail
  input :lsu_mbi_lru_fail
  input :lsu_mbi_dtb_fail
  input :lsu_mbi_stb_cam_fail
  input :lsu_mbi_stb_ram_fail
  input :lsu_mbi_cpq_fail
  input :ftu_mbi_ict_fail
  input :ftu_mbi_icd_fail
  input :ftu_mbi_itb_fail
  input :ftu_mbi_icv_fail
  input :lsu_mbi_tlb_data_cmp
  input :lsu_mbi_tlb_cam_hit
  input :lsu_mbi_tlb_cam_mhit
  input :lsu_mbi_tlb_ctxt0_hit
  input :lsu_mbi_tlb_valid
  input :lsu_mbi_tlb_used
  input :lsu_mbi_scm_hit
  input :lsu_mbi_scm_mhit
  input :lsu_mbi_scm_hit_ptr, width: 3
  input :lsu_mbi_scm_praw
  input :ftu_mbi_tlb_data_cmp
  input :ftu_mbi_tlb_cam_hit
  input :ftu_mbi_tlb_cam_mhit
  input :ftu_mbi_tlb_ctxt0_hit
  input :ftu_mbi_tlb_valid
  input :ftu_mbi_tlb_used
  input :mb1_mb0_fail
  input :mb2_mb0_fail
  input :mb1_mb0_done
  input :mb2_mb0_done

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
  wire :user_start_addr_in, width: 9
  wire :user_start_addr, width: 9
  wire :user_stop_addr_reg_scanin
  wire :user_stop_addr_reg_scanout
  wire :user_stop_addr_in, width: 9
  wire :user_stop_addr, width: 9
  wire :user_incr_addr_reg_scanin
  wire :user_incr_addr_reg_scanout
  wire :user_incr_addr_in, width: 9
  wire :user_incr_addr, width: 9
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
  wire :user_cam_mode_reg_scanin
  wire :user_cam_mode_reg_scanout
  wire :user_cam_mode_in
  wire :user_cam_mode
  wire :user_cam_select_reg_scanin
  wire :user_cam_select_reg_scanout
  wire :user_cam_sel_in, width: 2
  wire :user_cam_sel, width: 2
  wire :user_cam_test_select_reg_scanin
  wire :user_cam_test_select_reg_scanout
  wire :user_cam_test_sel_in, width: 4
  wire :user_cam_test_sel, width: 4
  wire :user_bisi_wr_mode_reg_scanin
  wire :user_bisi_wr_mode_reg_scanout
  wire :user_bisi_wr_mode_in
  wire :user_bisi_wr_mode
  wire :user_bisi_rd_mode_reg_scanin
  wire :user_bisi_rd_mode_reg_scanout
  wire :user_bisi_rd_mode_in
  wire :user_bisi_rd_mode
  wire :mb_user_data_mode
  wire :user_mode
  wire :mb_user_addr_mode
  wire :mb_user_cmpselinc_hold
  wire :mb_ten_n_mode
  wire :mb_user_loop_mode
  wire :mb_user_cam_mode
  wire :mb_user_ram_mode
  wire :mb_user_bisi_wr_mode
  wire :bisi_mode
  wire :mb_user_bisi_rd_mode
  wire :mb_user_bisi_rw_mode
  wire :mb_default_bisi
  wire :input_signals_reg_scanin
  wire :input_signals_reg_scanout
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
  wire :cam_array_0
  wire :cam_sel, width: 2
  wire :cambist_d4
  wire :run3
  wire :cam_array_1
  wire :cam_array_2
  wire :cam_clear
  wire :last_cam
  wire :cambist
  wire :cntl_msb
  wire :cambist_delay_reg_scanin
  wire :cambist_delay_reg_scanout
  wire :cambist_d1
  wire :cambist_d2
  wire :cambist_d3
  wire :cam_cntl_reg_scanin
  wire :cam_cntl_reg_scanout
  wire :cam_in, width: 27
  wire :cam_out, width: 27
  wire :cam_shift_reg_scanin
  wire :cam_shift_reg_scanout
  wire :cam_shift_val
  wire :cam_shift
  wire :cam_msb
  wire :cam_array_sel, width: 2
  wire :cam_ctest, width: 4
  wire :sel_ctest_pass
  wire :cam_cseq, width: 3
  wire :sel_cseq_pass
  wire :cam_raw_addr, width: 15
  wire :ctest13
  wire :cseq1
  wire :ctest06
  wire :cseq0
  wire :ctest08
  wire :ctest10
  wire :tlb_mhit_addr1, width: 7
  wire :tlb_mhit_addr2, width: 7
  wire :tlb_same_addr
  wire :mhit_begin
  wire :stb_mhit_addr1, width: 3
  wire :stb_mhit_addr2, width: 3
  wire :stb_same_addr
  wire :stb_cam_mhit_test
  wire :cam_addr, width: 7
  wire :crw0
  wire :cam_crw, width: 2
  wire :sel_crw_pass
  wire :cseq, width: 3
  wire :cseq2
  wire :cseq3
  wire :cseq4
  wire :crw, width: 2
  wire :crw1
  wire :crw2
  wire :crw3
  wire :tlb_addr, width: 7
  wire :tlb_stb_addr, width: 7
  wire :stb_cam_pwk1_test
  wire :cam_wr_en
  wire :tlb_cam_gen_test
  wire :tlb_cam_dmap_test
  wire :tlb_cam_dmap2_test
  wire :tlb_cam_walk1_test
  wire :tlb_cam_rpwr_test
  wire :tlb_cam_mhit_test
  wire :stb_cam_gen_test
  wire :ctest09
  wire :stb_cam_bwk1_test
  wire :stb_cam_bwk2_test
  wire :cam_en_pre
  wire :cam_zero
  wire :end_shift
  wire :dmap_en
  wire :cam_rd_en
  wire :tlb_rpwr_en
  wire :tlb_dis_clr_bit
  wire :mbist_dis_clr_ubit
  wire :array_04
  wire :array_08
  wire :cam_en_reg_scanin
  wire :cam_en_reg_scanout
  wire :cam_en
  wire :dmap_all
  wire :dmap_real
  wire :ctest07
  wire :dmap_cntx
  wire :dmap_page
  wire :dmap_on
  wire :mbist_demap_type, width: 2
  wire :mbist_dtb_demap_en
  wire :mbist_itb_demap_en
  wire :mbist_stb_cam_en_pre
  wire :mbist_dtb_cam_en_pre
  wire :mbist_itb_cam_en_pre
  wire :ctest00
  wire :ctest, width: 4
  wire :ctest01
  wire :ctest02
  wire :ctest03
  wire :ctest04
  wire :ctest05
  wire :ctest11
  wire :ctest12
  wire :tlb
  wire :stb
  wire :cam_walk1
  wire :mbist_ptag_data
  wire :ptag_data
  wire :stb_data, width: 8
  wire :walk1data, width: 8
  wire :cam_data, width: 8
  wire :tlb_data, width: 8
  wire :stb_cam_en
  wire :stb_hit_cmp
  wire :stb_hit_cmp_mhit_l
  wire :exp_stb_cam_hit
  wire :exp_stb_hit_ptr, width: 3
  wire :exp_stb_mhit
  wire :exp_stb_ld_partial_raw
  wire :stb_hit_cmp_delay_scanin
  wire :stb_hit_cmp_delay_scanout
  wire :stb_hit_cmp_d1
  wire :stb_hit_cmp_d2
  wire :stb_hit_cmp_d3
  wire :stb_hit_cmp_mhit_l_delay_scanin
  wire :stb_hit_cmp_mhit_l_delay_scanout
  wire :stb_hit_cmp_mhit_l_d1
  wire :stb_hit_cmp_mhit_l_d2
  wire :stb_hit_cmp_mhit_l_d3
  wire :exp_stb_cam_hit_delay_scanin
  wire :exp_stb_cam_hit_delay_scanout
  wire :exp_stb_cam_hit_d1
  wire :exp_stb_cam_hit_d2
  wire :exp_stb_cam_hit_d3
  wire :exp_stb_hit_ptr_delay_scanin
  wire :exp_stb_hit_ptr_delay_scanout
  wire :exp_stb_hit_ptr_d1, width: 3
  wire :exp_stb_hit_ptr_d2, width: 3
  wire :exp_stb_hit_ptr_d3, width: 3
  wire :exp_stb_mhit_delay_scanin
  wire :exp_stb_mhit_delay_scanout
  wire :exp_stb_mhit_d1
  wire :exp_stb_mhit_d2
  wire :exp_stb_mhit_d3
  wire :exp_stb_ld_partial_raw_delay_scanin
  wire :exp_stb_ld_partial_raw_delay_scanout
  wire :exp_stb_ld_partial_raw_d1
  wire :exp_stb_ld_partial_raw_d2
  wire :exp_stb_ld_partial_raw_d3
  wire :stb_cam_hit_pass
  wire :stb_hit_ptr_pass
  wire :stb_mhit_pass
  wire :stb_ld_partial_raw_pass
  wire :cbist_stb_cam_fail
  wire :cam_array_2_d3
  wire :tlb_cam_en
  wire :tlb_hit_cmp
  wire :cam_valid_cmp
  wire :cam_used_cmp
  wire :tlb_cntx0_cmp
  wire :exp_tlb_mhit
  wire :tlb_data_cmp
  wire :exp_cam_hit
  wire :exp_valid
  wire :exp_used
  wire :exp_data_cmp
  wire :exp_cntx0_hit
  wire :cam_array_0_delay_scanin
  wire :cam_array_0_delay_scanout
  wire :cam_array_0_d1
  wire :cam_array_0_d2
  wire :cam_array_0_d3
  wire :cam_array_0_d4
  wire :cam_array_1_delay_scanin
  wire :cam_array_1_delay_scanout
  wire :cam_array_1_d1
  wire :cam_array_1_d2
  wire :cam_array_1_d3
  wire :cam_array_1_d4
  wire :cam_array_1_d5
  wire :cam_array_2_delay_scanin
  wire :cam_array_2_delay_scanout
  wire :cam_array_2_d1
  wire :cam_array_2_d2
  wire :cam_hit_cmp_delay_scanin
  wire :cam_hit_cmp_delay_scanout
  wire :tlb_hit_cmp_d1
  wire :tlb_hit_cmp_d2
  wire :tlb_hit_cmp_d3
  wire :tlb_hit_cmp_d4
  wire :tlb_hit_cmp_d5
  wire :tlb_hit_cmp_d6
  wire :data_cmp_delay_scanin
  wire :data_cmp_delay_scanout
  wire :tlb_data_cmp_d1
  wire :tlb_data_cmp_d2
  wire :tlb_data_cmp_d3
  wire :tlb_data_cmp_d4
  wire :tlb_data_cmp_d5
  wire :cam_valid_cmp_delay_scanin
  wire :cam_valid_cmp_delay_scanout
  wire :cam_valid_cmp_d1
  wire :cam_valid_cmp_d2
  wire :cam_valid_cmp_d3
  wire :cam_valid_cmp_d4
  wire :cam_valid_cmp_d5
  wire :cam_used_cmp_delay_scanin
  wire :cam_used_cmp_delay_scanout
  wire :cam_used_cmp_d1
  wire :cam_used_cmp_d2
  wire :cam_used_cmp_d3
  wire :cam_used_cmp_d4
  wire :cam_used_cmp_d5
  wire :exp_data_cmp_delay_scanin
  wire :exp_data_cmp_delay_scanout
  wire :exp_data_cmp_d1
  wire :exp_data_cmp_d2
  wire :exp_data_cmp_d3
  wire :exp_data_cmp_d4
  wire :exp_data_cmp_d5
  wire :exp_valid_delay_scanin
  wire :exp_valid_delay_scanout
  wire :exp_valid_d1
  wire :exp_valid_d2
  wire :exp_valid_d3
  wire :exp_valid_d4
  wire :exp_valid_d5
  wire :exp_used_delay_scanin
  wire :exp_used_delay_scanout
  wire :exp_used_d1
  wire :exp_used_d2
  wire :exp_used_d3
  wire :exp_used_d4
  wire :exp_used_d5
  wire :tlb_cntx0_cmp_delay_scanin
  wire :tlb_cntx0_cmp_delay_scanout
  wire :tlb_cntx0_cmp_d1
  wire :tlb_cntx0_cmp_d2
  wire :tlb_cntx0_cmp_d3
  wire :tlb_cntx0_cmp_d4
  wire :tlb_cntx0_cmp_d5
  wire :tlb_cntx0_cmp_d6
  wire :exp_cam_hit_delay_scanin
  wire :exp_cam_hit_delay_scanout
  wire :exp_cam_hit_d1
  wire :exp_cam_hit_d2
  wire :exp_cam_hit_d3
  wire :exp_cam_hit_d4
  wire :exp_cam_hit_d5
  wire :exp_cam_hit_d6
  wire :exp_cntx0_hit_delay_scanin
  wire :exp_cntx0_hit_delay_scanout
  wire :exp_cntx0_hit_d1
  wire :exp_cntx0_hit_d2
  wire :exp_cntx0_hit_d3
  wire :exp_cntx0_hit_d4
  wire :exp_cntx0_hit_d5
  wire :exp_cntx0_hit_d6
  wire :exp_mhit_delay_scanin
  wire :exp_mhit_delay_scanout
  wire :exp_tlb_mhit_d1
  wire :exp_tlb_mhit_d2
  wire :exp_tlb_mhit_d3
  wire :exp_tlb_mhit_d4
  wire :exp_tlb_mhit_d5
  wire :exp_tlb_mhit_d6
  wire :dtlb_cam_hit_pass
  wire :dtlb_cntx0_hit_pass
  wire :dtlb_mhit_pass
  wire :dtlb_valid_pass
  wire :dtlb_used_pass
  wire :dtlb_data_cmp_pass
  wire :cbist_dtlb_cam_fail
  wire :itlb_cam_hit_pass
  wire :itlb_cntx0_hit_pass
  wire :itlb_mhit_pass
  wire :itlb_valid_pass
  wire :itlb_used_pass
  wire :itlb_data_cmp_pass
  wire :cbist_itlb_cam_fail
  wire :qual_cam, width: 27
  wire :tlb_cam_intf_out_scanin
  wire :tlb_cam_intf_out_scanout
  wire :mbist_cambist_run
  wire :mbist_cambist_shift
  wire :mbist_init_to_zero
  wire :mbist_repl_write
  wire :cntl_reg_scanin
  wire :cntl_reg_scanout
  wire :cntl_in, width: 35
  wire :cntl_out, width: 35
  wire :cntl_algr, width: 16
  wire :next_algr, width: 16
  wire :sel_nextaddr_reset
  wire :sel_nextaddr_restart
  wire :overflow
  wire :sel_nextaddr_incred
  wire :cout_rw
  wire :sel_nextaddr_same
  wire :start_addr, width: 9
  wire :restart_addr, width: 9
  wire :incred_addr, width: 9
  wire :cntl_addr, width: 9
  wire :cntl_rw, width: 3
  wire :next_rw, width: 3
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
  wire :incr_addr, width: 9
  wire :stop_addr, width: 9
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
  wire :adj_addr, width: 9
  wire :rw_3
  wire :mem_addr1, width: 9
  wire :true_data_l
  wire :rw_2
  wire :true_data
  wire :data_pat_sel, width: 8
  wire :mem_data, width: 8
  wire :array_01
  wire :array_02
  wire :array_03
  wire :array_05
  wire :array_06
  wire :array_07
  wire :array_09
  wire :array_10
  wire :array_11
  wire :array_12
  wire :mem_addr_mix0, width: 9
  wire :mem_addr_mix1, width: 9
  wire :mem_addr, width: 9
  wire :array_sel, width: 4
  wire :cmp_0
  wire :cmp_sel, width: 3
  wire :cmp_1
  wire :cmp_2
  wire :cmp_3
  wire :cmp_7
  wire :march_element, width: 4
  wire :rw, width: 3
  wire :cam_sel_cntl_out, width: 2
  wire :ctest_cntl_out, width: 4
  wire :ctest_reg_scanin
  wire :ctest_reg_scanout
  wire :ctest_out, width: 4
  wire :cseq_cntl_out, width: 3
  wire :cseq_reg_scanin
  wire :cseq_reg_scanout
  wire :cseq_out, width: 3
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
  wire :mb_cmp_sel, width: 3
  wire :mb_addr, width: 9
  wire :mb_write_data, width: 8
  wire :mb_array_01_rd
  wire :mb_array_02_rd
  wire :mb_array_03_rd
  wire :mb_array_04_rd
  wire :mb_array_05_rd
  wire :mb_array_06_rd
  wire :mb_array_07_rd
  wire :mb_array_08_rd
  wire :mb_array_09_rd
  wire :mb_array_10_rd
  wire :mb_array_11_rd
  wire :mb_array_12_rd
  wire :mb_array_01_wr
  wire :mb_array_02_wr
  wire :mb_array_03_wr
  wire :mb_array_04_wr
  wire :mb_array_05_wr
  wire :mb_array_06_wr
  wire :mb_array_07_wr
  wire :mb_array_08_wr
  wire :mb_array_09_wr
  wire :mb_array_10_wr
  wire :mb_array_11_wr
  wire :mb_array_12_wr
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
  wire :dca_fail
  wire :lsu_mbi_dca_fail_sticky
  wire :dta_fail
  wire :lsu_mbi_dta_fail_sticky
  wire :dva_fail
  wire :lsu_mbi_dva_fail_sticky
  wire :lru_fail
  wire :lsu_mbi_lru_fail_sticky
  wire :dtb_fail
  wire :lsu_mbi_dtb_fail_sticky
  wire :stb_cam_fail
  wire :lsu_mbi_stb_cam_fail_sticky
  wire :stb_ram_fail
  wire :lsu_mbi_stb_ram_fail_sticky
  wire :cpq_fail
  wire :lsu_mbi_cpq_fail_sticky
  wire :ict_fail
  wire :ftu_mbi_ict_fail_sticky
  wire :icd_fail
  wire :ftu_mbi_icd_fail_sticky
  wire :itb_fail
  wire :ftu_mbi_itb_fail_sticky
  wire :icv_fail
  wire :ftu_mbi_icv_fail_sticky
  wire :cbist_itlb_fail
  wire :cbist_itlb_cam_fail_sticky
  wire :cbist_dtlb_fail
  wire :cbist_dtlb_cam_fail_sticky
  wire :cbist_stb_fail
  wire :cbist_stb_cam_fail_sticky
  wire :fail_reg_scanin
  wire :fail_reg_scanout
  wire :mbist_fail_array
  wire :mbist_fail_sticky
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
  wire :mb_cmpsel_out, width: 3
  wire :out_run_mb_arrays_reg_scanin
  wire :out_run_mb_arrays_reg_scanout
  wire :mb_run_out
  wire :out_data_mb_arrays_reg_scanin
  wire :out_data_mb_arrays_reg_scanout
  wire :mb_write_data_out, width: 8
  wire :out_addr_mb_arrays_reg_scanin
  wire :out_addr_mb_arrays_reg_scanout
  wire :mb_addr_out, width: 9
  wire :out_wr_mb_arrays_reg_scanin
  wire :out_wr_mb_arrays_reg_scanout
  wire :mb_array_01_wr_out
  wire :mb_array_02_wr_out
  wire :mb_array_03_wr_out
  wire :mb_array_04_wr_out
  wire :mb_array_05_wr_out
  wire :mb_array_06_wr_out
  wire :mb_array_07_wr_out
  wire :mb_array_08_wr_out
  wire :mb_array_09_wr_out
  wire :mb_array_10_wr_out
  wire :mb_array_11_wr_out
  wire :mb_array_12_wr_out
  wire :out_rd_mb_arrays_reg_scanin
  wire :out_rd_mb_arrays_reg_scanout
  wire :mb_array_01_rd_out
  wire :mb_array_02_rd_out
  wire :mb_array_03_rd_out
  wire :mb_array_04_rd_out
  wire :mb_array_05_rd_out
  wire :mb_array_06_rd_out
  wire :mb_array_07_rd_out
  wire :mb_array_08_rd_out
  wire :mb_array_09_rd_out
  wire :mb_array_10_rd_out
  wire :mb_array_11_rd_out
  wire :mb_array_12_rd_out
  wire :merged_fail_scanin
  wire :merged_fail_scanout
  wire :mb_fail_merged
  wire :mb1_fail
  wire :mb2_fail
  wire :merged_done_scanin
  wire :merged_done_scanout
  wire :mb_done_merged
  wire :mb1_done
  wire :mb2_done
  wire :mb0_fail
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :pmen_din, width: 3
  wire :pmen_dout, width: 3
  wire :array_usr_reg_dout, width: 4
  wire :user_start_addr_reg_dout, width: 9
  wire :user_stop_addr_reg_dout, width: 9
  wire :user_incr_addr_reg_dout, width: 9
  wire :user_data_reg_dout, width: 8
  wire :user_cmpsel_reg_dout, width: 3
  wire :user_cam_select_reg_dout, width: 2
  wire :user_cam_test_select_reg_dout, width: 4
  wire :input_signals_reg_din, width: 2
  wire :input_signals_reg_dout, width: 2
  wire :config_reg_dout, width: 2
  wire :cambist_delay_reg_din, width: 4
  wire :cambist_delay_reg_dout, width: 4
  wire :cam_cntl_reg_dout, width: 27
  wire :stb_hit_cmp_delay_din, width: 3
  wire :stb_hit_cmp_delay_dout, width: 3
  wire :stb_hit_cmp_mhit_l_delay_din, width: 3
  wire :stb_hit_cmp_mhit_l_delay_dout, width: 3
  wire :exp_stb_cam_hit_delay_din, width: 3
  wire :exp_stb_cam_hit_delay_dout, width: 3
  wire :exp_stb_hit_ptr_delay_din, width: 9
  wire :exp_stb_hit_ptr_delay_dout, width: 9
  wire :exp_stb_mhit_delay_din, width: 3
  wire :exp_stb_mhit_delay_dout, width: 3
  wire :exp_stb_ld_partial_raw_delay_din, width: 3
  wire :exp_stb_ld_partial_raw_delay_dout, width: 3
  wire :cam_array_0_delay_din, width: 4
  wire :cam_array_0_delay_dout, width: 4
  wire :cam_array_1_delay_din, width: 5
  wire :cam_array_1_delay_dout, width: 5
  wire :cam_array_2_delay_din, width: 3
  wire :cam_array_2_delay_dout, width: 3
  wire :cam_hit_cmp_delay_din, width: 6
  wire :cam_hit_cmp_delay_dout, width: 6
  wire :data_cmp_delay_din, width: 5
  wire :data_cmp_delay_dout, width: 5
  wire :cam_valid_cmp_delay_din, width: 5
  wire :cam_valid_cmp_delay_dout, width: 5
  wire :cam_used_cmp_delay_din, width: 5
  wire :cam_used_cmp_delay_dout, width: 5
  wire :exp_data_cmp_delay_din, width: 5
  wire :exp_data_cmp_delay_dout, width: 5
  wire :exp_valid_delay_din, width: 5
  wire :exp_valid_delay_dout, width: 5
  wire :exp_used_delay_din, width: 5
  wire :exp_used_delay_dout, width: 5
  wire :tlb_cntx0_cmp_delay_din, width: 6
  wire :tlb_cntx0_cmp_delay_dout, width: 6
  wire :exp_cam_hit_delay_din, width: 6
  wire :exp_cam_hit_delay_dout, width: 6
  wire :exp_cntx0_hit_delay_din, width: 6
  wire :exp_cntx0_hit_delay_dout, width: 6
  wire :exp_mhit_delay_din, width: 6
  wire :exp_mhit_delay_dout, width: 6
  wire :tlb_cam_intf_out_din, width: 13
  wire :tlb_cam_intf_out_dout, width: 13
  wire :cntl_reg_din, width: 28
  wire :cntl_reg_dout, width: 28
  wire :ctest_reg_dout, width: 4
  wire :cseq_reg_dout, width: 3
  wire :array_sel_reg_dout, width: 4
  wire :cmp_sel_reg_dout, width: 3
  wire :done_delay_reg_dout, width: 5
  wire :fail_reg_din, width: 15
  wire :fail_reg_dout, width: 15
  wire :out_cmp_sel_reg_dout, width: 3
  wire :out_data_mb_arrays_reg_dout, width: 8
  wire :out_addr_mb_arrays_reg_dout, width: 9
  wire :out_wr_mb_arrays_reg_din, width: 12
  wire :out_wr_mb_arrays_reg_dout, width: 12
  wire :out_rd_mb_arrays_reg_din, width: 12
  wire :out_rd_mb_arrays_reg_dout, width: 12
  wire :merged_fail_din, width: 3
  wire :merged_fail_dout, width: 3
  wire :merged_done_din, width: 3
  wire :merged_done_dout, width: 3
  wire :config_in_1_1
  wire :cntl_in_2_0, width: 3
  wire :cntl_in_11_3, width: 9
  wire :cntl_in_34_19, width: 16
  wire :cntl_out_11_0, width: 12
  wire :cntl_out_34_19, width: 16

  instance :clkgen, SpcMb0Ctll1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pmen, SpcMb0CtlmsffCtlMacroWidth3
  port :pmen_din => [:pmen, :din]
  port :l1clk => [:pmen, :l1clk]
  port :pmen_scanin => [:pmen, :scan_in]
  port :siclk => [:pmen, :siclk]
  port :soclk => [:pmen, :soclk]
  port [:pmen, :dout] => :pmen_dout
  port [:pmen, :scan_out] => :pmen_scanout

  instance :clkgen_pm1, SpcMb0Ctll1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :clock_enable => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :array_usr_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :user_array_in => [:array_usr_reg, :din]
  port :l1clk_pm1 => [:array_usr_reg, :l1clk]
  port :array_usr_reg_scanin => [:array_usr_reg, :scan_in]
  port :siclk => [:array_usr_reg, :siclk]
  port :soclk => [:array_usr_reg, :soclk]
  port [:array_usr_reg, :dout] => :array_usr_reg_dout
  port [:array_usr_reg, :scan_out] => :array_usr_reg_scanout

  instance :user_addr_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_addr_mode_in => [:user_addr_mode_reg, :din]
  port :l1clk_pm1 => [:user_addr_mode_reg, :l1clk]
  port :user_addr_mode_reg_scanin => [:user_addr_mode_reg, :scan_in]
  port :siclk => [:user_addr_mode_reg, :siclk]
  port :soclk => [:user_addr_mode_reg, :soclk]
  port [:user_addr_mode_reg, :dout] => :user_addr_mode
  port [:user_addr_mode_reg, :scan_out] => :user_addr_mode_reg_scanout

  instance :user_start_addr_reg, SpcMb0CtlmsffCtlMacroWidth9
  port :user_start_addr_in => [:user_start_addr_reg, :din]
  port :l1clk_pm1 => [:user_start_addr_reg, :l1clk]
  port :user_start_addr_reg_scanin => [:user_start_addr_reg, :scan_in]
  port :siclk => [:user_start_addr_reg, :siclk]
  port :soclk => [:user_start_addr_reg, :soclk]
  port [:user_start_addr_reg, :dout] => :user_start_addr_reg_dout
  port [:user_start_addr_reg, :scan_out] => :user_start_addr_reg_scanout

  instance :user_stop_addr_reg, SpcMb0CtlmsffCtlMacroWidth9
  port :user_stop_addr_in => [:user_stop_addr_reg, :din]
  port :l1clk_pm1 => [:user_stop_addr_reg, :l1clk]
  port :user_stop_addr_reg_scanin => [:user_stop_addr_reg, :scan_in]
  port :siclk => [:user_stop_addr_reg, :siclk]
  port :soclk => [:user_stop_addr_reg, :soclk]
  port [:user_stop_addr_reg, :dout] => :user_stop_addr_reg_dout
  port [:user_stop_addr_reg, :scan_out] => :user_stop_addr_reg_scanout

  instance :user_incr_addr_reg, SpcMb0CtlmsffCtlMacroWidth9
  port :user_incr_addr_in => [:user_incr_addr_reg, :din]
  port :l1clk_pm1 => [:user_incr_addr_reg, :l1clk]
  port :user_incr_addr_reg_scanin => [:user_incr_addr_reg, :scan_in]
  port :siclk => [:user_incr_addr_reg, :siclk]
  port :soclk => [:user_incr_addr_reg, :soclk]
  port [:user_incr_addr_reg, :dout] => :user_incr_addr_reg_dout
  port [:user_incr_addr_reg, :scan_out] => :user_incr_addr_reg_scanout

  instance :user_data_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_data_mode_in => [:user_data_mode_reg, :din]
  port :l1clk_pm1 => [:user_data_mode_reg, :l1clk]
  port :user_data_mode_reg_scanin => [:user_data_mode_reg, :scan_in]
  port :siclk => [:user_data_mode_reg, :siclk]
  port :soclk => [:user_data_mode_reg, :soclk]
  port [:user_data_mode_reg, :dout] => :user_data_mode
  port [:user_data_mode_reg, :scan_out] => :user_data_mode_reg_scanout

  instance :user_data_reg, SpcMb0CtlmsffCtlMacroWidth8
  port :user_data_in => [:user_data_reg, :din]
  port :l1clk_pm1 => [:user_data_reg, :l1clk]
  port :user_data_reg_scanin => [:user_data_reg, :scan_in]
  port :siclk => [:user_data_reg, :siclk]
  port :soclk => [:user_data_reg, :soclk]
  port [:user_data_reg, :dout] => :user_data_reg_dout
  port [:user_data_reg, :scan_out] => :user_data_reg_scanout

  instance :user_cmpselinc_hold_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_cmpselinc_hold_in => [:user_cmpselinc_hold_reg, :din]
  port :l1clk_pm1 => [:user_cmpselinc_hold_reg, :l1clk]
  port :user_cmpselinc_hold_reg_scanin => [:user_cmpselinc_hold_reg, :scan_in]
  port :siclk => [:user_cmpselinc_hold_reg, :siclk]
  port :soclk => [:user_cmpselinc_hold_reg, :soclk]
  port [:user_cmpselinc_hold_reg, :dout] => :user_cmpselinc_hold
  port [:user_cmpselinc_hold_reg, :scan_out] => :user_cmpselinc_hold_reg_scanout

  instance :user_cmpsel_reg, SpcMb0CtlmsffCtlMacroWidth3
  port :user_cmpsel_in => [:user_cmpsel_reg, :din]
  port :l1clk_pm1 => [:user_cmpsel_reg, :l1clk]
  port :user_cmpsel_reg_scanin => [:user_cmpsel_reg, :scan_in]
  port :siclk => [:user_cmpsel_reg, :siclk]
  port :soclk => [:user_cmpsel_reg, :soclk]
  port [:user_cmpsel_reg, :dout] => :user_cmpsel_reg_dout
  port [:user_cmpsel_reg, :scan_out] => :user_cmpsel_reg_scanout

  instance :user_loop_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_loop_mode_in => [:user_loop_mode_reg, :din]
  port :l1clk_pm1 => [:user_loop_mode_reg, :l1clk]
  port :user_loop_mode_reg_scanin => [:user_loop_mode_reg, :scan_in]
  port :siclk => [:user_loop_mode_reg, :siclk]
  port :soclk => [:user_loop_mode_reg, :soclk]
  port [:user_loop_mode_reg, :dout] => :user_loop_mode
  port [:user_loop_mode_reg, :scan_out] => :user_loop_mode_reg_scanout

  instance :ten_n_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :ten_n_mode_in => [:ten_n_mode_reg, :din]
  port :l1clk_pm1 => [:ten_n_mode_reg, :l1clk]
  port :ten_n_mode_reg_scanin => [:ten_n_mode_reg, :scan_in]
  port :siclk => [:ten_n_mode_reg, :siclk]
  port :soclk => [:ten_n_mode_reg, :soclk]
  port [:ten_n_mode_reg, :dout] => :ten_n_mode
  port [:ten_n_mode_reg, :scan_out] => :ten_n_mode_reg_scanout

  instance :user_cam_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_cam_mode_in => [:user_cam_mode_reg, :din]
  port :l1clk_pm1 => [:user_cam_mode_reg, :l1clk]
  port :user_cam_mode_reg_scanin => [:user_cam_mode_reg, :scan_in]
  port :siclk => [:user_cam_mode_reg, :siclk]
  port :soclk => [:user_cam_mode_reg, :soclk]
  port [:user_cam_mode_reg, :dout] => :user_cam_mode
  port [:user_cam_mode_reg, :scan_out] => :user_cam_mode_reg_scanout

  instance :user_cam_select_reg, SpcMb0CtlmsffCtlMacroWidth2
  port :user_cam_sel_in => [:user_cam_select_reg, :din]
  port :l1clk_pm1 => [:user_cam_select_reg, :l1clk]
  port :user_cam_select_reg_scanin => [:user_cam_select_reg, :scan_in]
  port :siclk => [:user_cam_select_reg, :siclk]
  port :soclk => [:user_cam_select_reg, :soclk]
  port [:user_cam_select_reg, :dout] => :user_cam_select_reg_dout
  port [:user_cam_select_reg, :scan_out] => :user_cam_select_reg_scanout

  instance :user_cam_test_select_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :user_cam_test_sel_in => [:user_cam_test_select_reg, :din]
  port :l1clk_pm1 => [:user_cam_test_select_reg, :l1clk]
  port :user_cam_test_select_reg_scanin => [:user_cam_test_select_reg, :scan_in]
  port :siclk => [:user_cam_test_select_reg, :siclk]
  port :soclk => [:user_cam_test_select_reg, :soclk]
  port [:user_cam_test_select_reg, :dout] => :user_cam_test_select_reg_dout
  port [:user_cam_test_select_reg, :scan_out] => :user_cam_test_select_reg_scanout

  instance :user_bisi_wr_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_bisi_wr_mode_in => [:user_bisi_wr_mode_reg, :din]
  port :l1clk_pm1 => [:user_bisi_wr_mode_reg, :l1clk]
  port :user_bisi_wr_mode_reg_scanin => [:user_bisi_wr_mode_reg, :scan_in]
  port :siclk => [:user_bisi_wr_mode_reg, :siclk]
  port :soclk => [:user_bisi_wr_mode_reg, :soclk]
  port [:user_bisi_wr_mode_reg, :dout] => :user_bisi_wr_mode
  port [:user_bisi_wr_mode_reg, :scan_out] => :user_bisi_wr_mode_reg_scanout

  instance :user_bisi_rd_mode_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :user_bisi_rd_mode_in => [:user_bisi_rd_mode_reg, :din]
  port :l1clk_pm1 => [:user_bisi_rd_mode_reg, :l1clk]
  port :user_bisi_rd_mode_reg_scanin => [:user_bisi_rd_mode_reg, :scan_in]
  port :siclk => [:user_bisi_rd_mode_reg, :siclk]
  port :soclk => [:user_bisi_rd_mode_reg, :soclk]
  port [:user_bisi_rd_mode_reg, :dout] => :user_bisi_rd_mode
  port [:user_bisi_rd_mode_reg, :scan_out] => :user_bisi_rd_mode_reg_scanout

  instance :input_signals_reg, SpcMb0CtlmsffCtlMacroWidth2
  port :input_signals_reg_din => [:input_signals_reg, :din]
  port :l1clk => [:input_signals_reg, :l1clk]
  port :input_signals_reg_scanin => [:input_signals_reg, :scan_in]
  port :siclk => [:input_signals_reg, :siclk]
  port :soclk => [:input_signals_reg, :soclk]
  port [:input_signals_reg, :dout] => :input_signals_reg_dout
  port [:input_signals_reg, :scan_out] => :input_signals_reg_scanout

  instance :mb_enable_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :mb_enable => [:mb_enable_reg, :din]
  port :l1clk_pm1 => [:mb_enable_reg, :l1clk]
  port :mb_enable_reg_scanin => [:mb_enable_reg, :scan_in]
  port :siclk => [:mb_enable_reg, :siclk]
  port :soclk => [:mb_enable_reg, :soclk]
  port [:mb_enable_reg, :dout] => :mb_enable_out
  port [:mb_enable_reg, :scan_out] => :mb_enable_reg_scanout

  instance :config_reg, SpcMb0CtlmsffCtlMacroWidth2
  port :config_in => [:config_reg, :din]
  port :l1clk_pm1 => [:config_reg, :l1clk]
  port :config_reg_scanin => [:config_reg, :scan_in]
  port :siclk => [:config_reg, :siclk]
  port :soclk => [:config_reg, :soclk]
  port [:config_reg, :dout] => :config_reg_dout
  port [:config_reg, :scan_out] => :config_reg_scanout

  instance :loop_again_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :stop_engine_l => [:loop_again_reg, :din]
  port :l1clk_pm1 => [:loop_again_reg, :l1clk]
  port :loop_again_reg_scanin => [:loop_again_reg, :scan_in]
  port :siclk => [:loop_again_reg, :siclk]
  port :soclk => [:loop_again_reg, :soclk]
  port [:loop_again_reg, :dout] => :stop_engine_l_q
  port [:loop_again_reg, :scan_out] => :loop_again_reg_scanout

  instance :cambist_delay_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :cambist_delay_reg_din => [:cambist_delay_reg, :din]
  port :l1clk_pm1 => [:cambist_delay_reg, :l1clk]
  port :cambist_delay_reg_scanin => [:cambist_delay_reg, :scan_in]
  port :siclk => [:cambist_delay_reg, :siclk]
  port :soclk => [:cambist_delay_reg, :soclk]
  port [:cambist_delay_reg, :dout] => :cambist_delay_reg_dout
  port [:cambist_delay_reg, :scan_out] => :cambist_delay_reg_scanout

  instance :cam_cntl_reg, SpcMb0CtlmsffCtlMacroWidth27
  port :cam_in => [:cam_cntl_reg, :din]
  port :l1clk_pm1 => [:cam_cntl_reg, :l1clk]
  port :cam_cntl_reg_scanin => [:cam_cntl_reg, :scan_in]
  port :siclk => [:cam_cntl_reg, :siclk]
  port :soclk => [:cam_cntl_reg, :soclk]
  port [:cam_cntl_reg, :dout] => :cam_cntl_reg_dout
  port [:cam_cntl_reg, :scan_out] => :cam_cntl_reg_scanout

  instance :cam_shift_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :cam_shift_val => [:cam_shift_reg, :din]
  port :l1clk_pm1 => [:cam_shift_reg, :l1clk]
  port :cam_shift_reg_scanin => [:cam_shift_reg, :scan_in]
  port :siclk => [:cam_shift_reg, :siclk]
  port :soclk => [:cam_shift_reg, :soclk]
  port [:cam_shift_reg, :dout] => :cam_shift
  port [:cam_shift_reg, :scan_out] => :cam_shift_reg_scanout

  instance :cam_en_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :cam_en_pre => [:cam_en_reg, :din]
  port :l1clk_pm1 => [:cam_en_reg, :l1clk]
  port :cam_en_reg_scanin => [:cam_en_reg, :scan_in]
  port :siclk => [:cam_en_reg, :siclk]
  port :soclk => [:cam_en_reg, :soclk]
  port [:cam_en_reg, :dout] => :cam_en
  port [:cam_en_reg, :scan_out] => :cam_en_reg_scanout

  instance :stb_hit_cmp_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :stb_hit_cmp_delay_din => [:stb_hit_cmp_delay, :din]
  port :l1clk_pm1 => [:stb_hit_cmp_delay, :l1clk]
  port :stb_hit_cmp_delay_scanin => [:stb_hit_cmp_delay, :scan_in]
  port :siclk => [:stb_hit_cmp_delay, :siclk]
  port :soclk => [:stb_hit_cmp_delay, :soclk]
  port [:stb_hit_cmp_delay, :dout] => :stb_hit_cmp_delay_dout
  port [:stb_hit_cmp_delay, :scan_out] => :stb_hit_cmp_delay_scanout

  instance :stb_hit_cmp_mhit_l_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :stb_hit_cmp_mhit_l_delay_din => [:stb_hit_cmp_mhit_l_delay, :din]
  port :l1clk_pm1 => [:stb_hit_cmp_mhit_l_delay, :l1clk]
  port :stb_hit_cmp_mhit_l_delay_scanin => [:stb_hit_cmp_mhit_l_delay, :scan_in]
  port :siclk => [:stb_hit_cmp_mhit_l_delay, :siclk]
  port :soclk => [:stb_hit_cmp_mhit_l_delay, :soclk]
  port [:stb_hit_cmp_mhit_l_delay, :dout] => :stb_hit_cmp_mhit_l_delay_dout
  port [:stb_hit_cmp_mhit_l_delay, :scan_out] => :stb_hit_cmp_mhit_l_delay_scanout

  instance :exp_stb_cam_hit_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :exp_stb_cam_hit_delay_din => [:exp_stb_cam_hit_delay, :din]
  port :l1clk_pm1 => [:exp_stb_cam_hit_delay, :l1clk]
  port :exp_stb_cam_hit_delay_scanin => [:exp_stb_cam_hit_delay, :scan_in]
  port :siclk => [:exp_stb_cam_hit_delay, :siclk]
  port :soclk => [:exp_stb_cam_hit_delay, :soclk]
  port [:exp_stb_cam_hit_delay, :dout] => :exp_stb_cam_hit_delay_dout
  port [:exp_stb_cam_hit_delay, :scan_out] => :exp_stb_cam_hit_delay_scanout

  instance :exp_stb_hit_ptr_delay, SpcMb0CtlmsffCtlMacroWidth9
  port :exp_stb_hit_ptr_delay_din => [:exp_stb_hit_ptr_delay, :din]
  port :l1clk_pm1 => [:exp_stb_hit_ptr_delay, :l1clk]
  port :exp_stb_hit_ptr_delay_scanin => [:exp_stb_hit_ptr_delay, :scan_in]
  port :siclk => [:exp_stb_hit_ptr_delay, :siclk]
  port :soclk => [:exp_stb_hit_ptr_delay, :soclk]
  port [:exp_stb_hit_ptr_delay, :dout] => :exp_stb_hit_ptr_delay_dout
  port [:exp_stb_hit_ptr_delay, :scan_out] => :exp_stb_hit_ptr_delay_scanout

  instance :exp_stb_mhit_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :exp_stb_mhit_delay_din => [:exp_stb_mhit_delay, :din]
  port :l1clk_pm1 => [:exp_stb_mhit_delay, :l1clk]
  port :exp_stb_mhit_delay_scanin => [:exp_stb_mhit_delay, :scan_in]
  port :siclk => [:exp_stb_mhit_delay, :siclk]
  port :soclk => [:exp_stb_mhit_delay, :soclk]
  port [:exp_stb_mhit_delay, :dout] => :exp_stb_mhit_delay_dout
  port [:exp_stb_mhit_delay, :scan_out] => :exp_stb_mhit_delay_scanout

  instance :exp_stb_ld_partial_raw_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :exp_stb_ld_partial_raw_delay_din => [:exp_stb_ld_partial_raw_delay, :din]
  port :l1clk_pm1 => [:exp_stb_ld_partial_raw_delay, :l1clk]
  port :exp_stb_ld_partial_raw_delay_scanin => [:exp_stb_ld_partial_raw_delay, :scan_in]
  port :siclk => [:exp_stb_ld_partial_raw_delay, :siclk]
  port :soclk => [:exp_stb_ld_partial_raw_delay, :soclk]
  port [:exp_stb_ld_partial_raw_delay, :dout] => :exp_stb_ld_partial_raw_delay_dout
  port [:exp_stb_ld_partial_raw_delay, :scan_out] => :exp_stb_ld_partial_raw_delay_scanout

  instance :cam_array_0_delay, SpcMb0CtlmsffCtlMacroWidth4
  port :cam_array_0_delay_din => [:cam_array_0_delay, :din]
  port :l1clk_pm1 => [:cam_array_0_delay, :l1clk]
  port :cam_array_0_delay_scanin => [:cam_array_0_delay, :scan_in]
  port :siclk => [:cam_array_0_delay, :siclk]
  port :soclk => [:cam_array_0_delay, :soclk]
  port [:cam_array_0_delay, :dout] => :cam_array_0_delay_dout
  port [:cam_array_0_delay, :scan_out] => :cam_array_0_delay_scanout

  instance :cam_array_1_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :cam_array_1_delay_din => [:cam_array_1_delay, :din]
  port :l1clk_pm1 => [:cam_array_1_delay, :l1clk]
  port :cam_array_1_delay_scanin => [:cam_array_1_delay, :scan_in]
  port :siclk => [:cam_array_1_delay, :siclk]
  port :soclk => [:cam_array_1_delay, :soclk]
  port [:cam_array_1_delay, :dout] => :cam_array_1_delay_dout
  port [:cam_array_1_delay, :scan_out] => :cam_array_1_delay_scanout

  instance :cam_array_2_delay, SpcMb0CtlmsffCtlMacroWidth3
  port :cam_array_2_delay_din => [:cam_array_2_delay, :din]
  port :l1clk_pm1 => [:cam_array_2_delay, :l1clk]
  port :cam_array_2_delay_scanin => [:cam_array_2_delay, :scan_in]
  port :siclk => [:cam_array_2_delay, :siclk]
  port :soclk => [:cam_array_2_delay, :soclk]
  port [:cam_array_2_delay, :dout] => :cam_array_2_delay_dout
  port [:cam_array_2_delay, :scan_out] => :cam_array_2_delay_scanout

  instance :cam_hit_cmp_delay, SpcMb0CtlmsffCtlMacroWidth6
  port :cam_hit_cmp_delay_din => [:cam_hit_cmp_delay, :din]
  port :l1clk_pm1 => [:cam_hit_cmp_delay, :l1clk]
  port :cam_hit_cmp_delay_scanin => [:cam_hit_cmp_delay, :scan_in]
  port :siclk => [:cam_hit_cmp_delay, :siclk]
  port :soclk => [:cam_hit_cmp_delay, :soclk]
  port [:cam_hit_cmp_delay, :dout] => :cam_hit_cmp_delay_dout
  port [:cam_hit_cmp_delay, :scan_out] => :cam_hit_cmp_delay_scanout

  instance :data_cmp_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :data_cmp_delay_din => [:data_cmp_delay, :din]
  port :l1clk_pm1 => [:data_cmp_delay, :l1clk]
  port :data_cmp_delay_scanin => [:data_cmp_delay, :scan_in]
  port :siclk => [:data_cmp_delay, :siclk]
  port :soclk => [:data_cmp_delay, :soclk]
  port [:data_cmp_delay, :dout] => :data_cmp_delay_dout
  port [:data_cmp_delay, :scan_out] => :data_cmp_delay_scanout

  instance :cam_valid_cmp_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :cam_valid_cmp_delay_din => [:cam_valid_cmp_delay, :din]
  port :l1clk_pm1 => [:cam_valid_cmp_delay, :l1clk]
  port :cam_valid_cmp_delay_scanin => [:cam_valid_cmp_delay, :scan_in]
  port :siclk => [:cam_valid_cmp_delay, :siclk]
  port :soclk => [:cam_valid_cmp_delay, :soclk]
  port [:cam_valid_cmp_delay, :dout] => :cam_valid_cmp_delay_dout
  port [:cam_valid_cmp_delay, :scan_out] => :cam_valid_cmp_delay_scanout

  instance :cam_used_cmp_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :cam_used_cmp_delay_din => [:cam_used_cmp_delay, :din]
  port :l1clk_pm1 => [:cam_used_cmp_delay, :l1clk]
  port :cam_used_cmp_delay_scanin => [:cam_used_cmp_delay, :scan_in]
  port :siclk => [:cam_used_cmp_delay, :siclk]
  port :soclk => [:cam_used_cmp_delay, :soclk]
  port [:cam_used_cmp_delay, :dout] => :cam_used_cmp_delay_dout
  port [:cam_used_cmp_delay, :scan_out] => :cam_used_cmp_delay_scanout

  instance :exp_data_cmp_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :exp_data_cmp_delay_din => [:exp_data_cmp_delay, :din]
  port :l1clk_pm1 => [:exp_data_cmp_delay, :l1clk]
  port :exp_data_cmp_delay_scanin => [:exp_data_cmp_delay, :scan_in]
  port :siclk => [:exp_data_cmp_delay, :siclk]
  port :soclk => [:exp_data_cmp_delay, :soclk]
  port [:exp_data_cmp_delay, :dout] => :exp_data_cmp_delay_dout
  port [:exp_data_cmp_delay, :scan_out] => :exp_data_cmp_delay_scanout

  instance :exp_valid_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :exp_valid_delay_din => [:exp_valid_delay, :din]
  port :l1clk_pm1 => [:exp_valid_delay, :l1clk]
  port :exp_valid_delay_scanin => [:exp_valid_delay, :scan_in]
  port :siclk => [:exp_valid_delay, :siclk]
  port :soclk => [:exp_valid_delay, :soclk]
  port [:exp_valid_delay, :dout] => :exp_valid_delay_dout
  port [:exp_valid_delay, :scan_out] => :exp_valid_delay_scanout

  instance :exp_used_delay, SpcMb0CtlmsffCtlMacroWidth5
  port :exp_used_delay_din => [:exp_used_delay, :din]
  port :l1clk_pm1 => [:exp_used_delay, :l1clk]
  port :exp_used_delay_scanin => [:exp_used_delay, :scan_in]
  port :siclk => [:exp_used_delay, :siclk]
  port :soclk => [:exp_used_delay, :soclk]
  port [:exp_used_delay, :dout] => :exp_used_delay_dout
  port [:exp_used_delay, :scan_out] => :exp_used_delay_scanout

  instance :tlb_cntx0_cmp_delay, SpcMb0CtlmsffCtlMacroWidth6
  port :tlb_cntx0_cmp_delay_din => [:tlb_cntx0_cmp_delay, :din]
  port :l1clk_pm1 => [:tlb_cntx0_cmp_delay, :l1clk]
  port :tlb_cntx0_cmp_delay_scanin => [:tlb_cntx0_cmp_delay, :scan_in]
  port :siclk => [:tlb_cntx0_cmp_delay, :siclk]
  port :soclk => [:tlb_cntx0_cmp_delay, :soclk]
  port [:tlb_cntx0_cmp_delay, :dout] => :tlb_cntx0_cmp_delay_dout
  port [:tlb_cntx0_cmp_delay, :scan_out] => :tlb_cntx0_cmp_delay_scanout

  instance :exp_cam_hit_delay, SpcMb0CtlmsffCtlMacroWidth6
  port :exp_cam_hit_delay_din => [:exp_cam_hit_delay, :din]
  port :l1clk_pm1 => [:exp_cam_hit_delay, :l1clk]
  port :exp_cam_hit_delay_scanin => [:exp_cam_hit_delay, :scan_in]
  port :siclk => [:exp_cam_hit_delay, :siclk]
  port :soclk => [:exp_cam_hit_delay, :soclk]
  port [:exp_cam_hit_delay, :dout] => :exp_cam_hit_delay_dout
  port [:exp_cam_hit_delay, :scan_out] => :exp_cam_hit_delay_scanout

  instance :exp_cntx0_hit_delay, SpcMb0CtlmsffCtlMacroWidth6
  port :exp_cntx0_hit_delay_din => [:exp_cntx0_hit_delay, :din]
  port :l1clk_pm1 => [:exp_cntx0_hit_delay, :l1clk]
  port :exp_cntx0_hit_delay_scanin => [:exp_cntx0_hit_delay, :scan_in]
  port :siclk => [:exp_cntx0_hit_delay, :siclk]
  port :soclk => [:exp_cntx0_hit_delay, :soclk]
  port [:exp_cntx0_hit_delay, :dout] => :exp_cntx0_hit_delay_dout
  port [:exp_cntx0_hit_delay, :scan_out] => :exp_cntx0_hit_delay_scanout

  instance :exp_mhit_delay, SpcMb0CtlmsffCtlMacroWidth6
  port :exp_mhit_delay_din => [:exp_mhit_delay, :din]
  port :l1clk_pm1 => [:exp_mhit_delay, :l1clk]
  port :exp_mhit_delay_scanin => [:exp_mhit_delay, :scan_in]
  port :siclk => [:exp_mhit_delay, :siclk]
  port :soclk => [:exp_mhit_delay, :soclk]
  port [:exp_mhit_delay, :dout] => :exp_mhit_delay_dout
  port [:exp_mhit_delay, :scan_out] => :exp_mhit_delay_scanout

  instance :tlb_cam_intf_out, SpcMb0CtlmsffCtlMacroWidth13
  port :tlb_cam_intf_out_din => [:tlb_cam_intf_out, :din]
  port :l1clk_pm1 => [:tlb_cam_intf_out, :l1clk]
  port :tlb_cam_intf_out_scanin => [:tlb_cam_intf_out, :scan_in]
  port :siclk => [:tlb_cam_intf_out, :siclk]
  port :soclk => [:tlb_cam_intf_out, :soclk]
  port [:tlb_cam_intf_out, :dout] => :tlb_cam_intf_out_dout
  port [:tlb_cam_intf_out, :scan_out] => :tlb_cam_intf_out_scanout

  instance :cntl_reg, SpcMb0CtlmsffCtlMacroWidth28
  port :cntl_reg_din => [:cntl_reg, :din]
  port :l1clk_pm1 => [:cntl_reg, :l1clk]
  port :cntl_reg_scanin => [:cntl_reg, :scan_in]
  port :siclk => [:cntl_reg, :siclk]
  port :soclk => [:cntl_reg, :soclk]
  port [:cntl_reg, :dout] => :cntl_reg_dout
  port [:cntl_reg, :scan_out] => :cntl_reg_scanout

  instance :ctest_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :ctest => [:ctest_reg, :din]
  port :l1clk_pm1 => [:ctest_reg, :l1clk]
  port :ctest_reg_scanin => [:ctest_reg, :scan_in]
  port :siclk => [:ctest_reg, :siclk]
  port :soclk => [:ctest_reg, :soclk]
  port [:ctest_reg, :dout] => :ctest_reg_dout
  port [:ctest_reg, :scan_out] => :ctest_reg_scanout

  instance :cseq_reg, SpcMb0CtlmsffCtlMacroWidth3
  port :cseq => [:cseq_reg, :din]
  port :l1clk_pm1 => [:cseq_reg, :l1clk]
  port :cseq_reg_scanin => [:cseq_reg, :scan_in]
  port :siclk => [:cseq_reg, :siclk]
  port :soclk => [:cseq_reg, :soclk]
  port [:cseq_reg, :dout] => :cseq_reg_dout
  port [:cseq_reg, :scan_out] => :cseq_reg_scanout

  instance :array_sel_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :array_sel => [:array_sel_reg, :din]
  port :l1clk_pm1 => [:array_sel_reg, :l1clk]
  port :array_sel_reg_scanin => [:array_sel_reg, :scan_in]
  port :siclk => [:array_sel_reg, :siclk]
  port :soclk => [:array_sel_reg, :soclk]
  port [:array_sel_reg, :dout] => :array_sel_reg_dout
  port [:array_sel_reg, :scan_out] => :array_sel_reg_scanout

  instance :cmp_sel_reg, SpcMb0CtlmsffCtlMacroWidth3
  port :cmp_sel => [:cmp_sel_reg, :din]
  port :l1clk_pm1 => [:cmp_sel_reg, :l1clk]
  port :cmp_sel_reg_scanin => [:cmp_sel_reg, :scan_in]
  port :siclk => [:cmp_sel_reg, :siclk]
  port :soclk => [:cmp_sel_reg, :soclk]
  port [:cmp_sel_reg, :dout] => :cmp_sel_reg_dout
  port [:cmp_sel_reg, :scan_out] => :cmp_sel_reg_scanout

  instance :marche_element_reg, SpcMb0CtlmsffCtlMacroWidth4
  port :march_element => [:marche_element_reg, :din]
  port :l1clk_pm1 => [:marche_element_reg, :l1clk]
  port :marche_element_reg_scanin => [:marche_element_reg, :scan_in]
  port :siclk => [:marche_element_reg, :siclk]
  port :soclk => [:marche_element_reg, :soclk]
  port [:marche_element_reg, :dout] => :march_element_out
  port [:marche_element_reg, :scan_out] => :marche_element_reg_scanout

  instance :msb_latch, SpcMb0CtlmsffCtlMacroWidth1
  port :msb_in => [:msb_latch, :din]
  port :l1clk_pm1 => [:msb_latch, :l1clk]
  port :msb_latch_scanin => [:msb_latch, :scan_in]
  port :siclk => [:msb_latch, :siclk]
  port :soclk => [:msb_latch, :soclk]
  port [:msb_latch, :dout] => :msb_out
  port [:msb_latch, :scan_out] => :msb_latch_scanout

  instance :run3_transition_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :run3 => [:run3_transition_reg, :din]
  port :l1clk_pm1 => [:run3_transition_reg, :l1clk]
  port :run3_transition_reg_scanin => [:run3_transition_reg, :scan_in]
  port :siclk => [:run3_transition_reg, :siclk]
  port :soclk => [:run3_transition_reg, :soclk]
  port [:run3_transition_reg, :dout] => :run3_out
  port [:run3_transition_reg, :scan_out] => :run3_transition_reg_scanout

  instance :done_delay_reg, SpcMb0CtlmsffCtlMacroWidth5
  port :done_delay_in => [:done_delay_reg, :din]
  port :l1clk_pm1 => [:done_delay_reg, :l1clk]
  port :done_delay_reg_scanin => [:done_delay_reg, :scan_in]
  port :siclk => [:done_delay_reg, :siclk]
  port :soclk => [:done_delay_reg, :soclk]
  port [:done_delay_reg, :dout] => :done_delay_reg_dout
  port [:done_delay_reg, :scan_out] => :done_delay_reg_scanout

  instance :fail_reg, SpcMb0CtlmsffCtlMacroWidth15
  port :fail_reg_din => [:fail_reg, :din]
  port :l1clk_pm1 => [:fail_reg, :l1clk]
  port :fail_reg_scanin => [:fail_reg, :scan_in]
  port :siclk => [:fail_reg, :siclk]
  port :soclk => [:fail_reg, :soclk]
  port [:fail_reg, :dout] => :fail_reg_dout
  port [:fail_reg, :scan_out] => :fail_reg_scanout

  instance :out_mb_tcu_done_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :mb_done => [:out_mb_tcu_done_reg, :din]
  port :l1clk_pm1 => [:out_mb_tcu_done_reg, :l1clk]
  port :out_mb_tcu_done_reg_scanin => [:out_mb_tcu_done_reg, :scan_in]
  port :siclk => [:out_mb_tcu_done_reg, :siclk]
  port :soclk => [:out_mb_tcu_done_reg, :soclk]
  port [:out_mb_tcu_done_reg, :dout] => :mb_done_out
  port [:out_mb_tcu_done_reg, :scan_out] => :out_mb_tcu_done_reg_scanout

  instance :out_mb_tcu_fail_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :mb_fail => [:out_mb_tcu_fail_reg, :din]
  port :l1clk_pm1 => [:out_mb_tcu_fail_reg, :l1clk]
  port :out_mb_tcu_fail_reg_scanin => [:out_mb_tcu_fail_reg, :scan_in]
  port :siclk => [:out_mb_tcu_fail_reg, :siclk]
  port :soclk => [:out_mb_tcu_fail_reg, :soclk]
  port [:out_mb_tcu_fail_reg, :dout] => :mb_fail_out
  port [:out_mb_tcu_fail_reg, :scan_out] => :out_mb_tcu_fail_reg_scanout

  instance :out_cmp_sel_reg, SpcMb0CtlmsffCtlMacroWidth3
  port :mb_cmp_sel => [:out_cmp_sel_reg, :din]
  port :l1clk_pm1 => [:out_cmp_sel_reg, :l1clk]
  port :out_cmp_sel_reg_scanin => [:out_cmp_sel_reg, :scan_in]
  port :siclk => [:out_cmp_sel_reg, :siclk]
  port :soclk => [:out_cmp_sel_reg, :soclk]
  port [:out_cmp_sel_reg, :dout] => :out_cmp_sel_reg_dout
  port [:out_cmp_sel_reg, :scan_out] => :out_cmp_sel_reg_scanout

  instance :out_run_mb_arrays_reg, SpcMb0CtlmsffCtlMacroWidth1
  port :mb_run => [:out_run_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_run_mb_arrays_reg, :l1clk]
  port :out_run_mb_arrays_reg_scanin => [:out_run_mb_arrays_reg, :scan_in]
  port :siclk => [:out_run_mb_arrays_reg, :siclk]
  port :soclk => [:out_run_mb_arrays_reg, :soclk]
  port [:out_run_mb_arrays_reg, :dout] => :mb_run_out
  port [:out_run_mb_arrays_reg, :scan_out] => :out_run_mb_arrays_reg_scanout

  instance :out_data_mb_arrays_reg, SpcMb0CtlmsffCtlMacroWidth8
  port :mb_write_data => [:out_data_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_data_mb_arrays_reg, :l1clk]
  port :out_data_mb_arrays_reg_scanin => [:out_data_mb_arrays_reg, :scan_in]
  port :siclk => [:out_data_mb_arrays_reg, :siclk]
  port :soclk => [:out_data_mb_arrays_reg, :soclk]
  port [:out_data_mb_arrays_reg, :dout] => :out_data_mb_arrays_reg_dout
  port [:out_data_mb_arrays_reg, :scan_out] => :out_data_mb_arrays_reg_scanout

  instance :out_addr_mb_arrays_reg, SpcMb0CtlmsffCtlMacroWidth9
  port :mb_addr => [:out_addr_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_addr_mb_arrays_reg, :l1clk]
  port :out_addr_mb_arrays_reg_scanin => [:out_addr_mb_arrays_reg, :scan_in]
  port :siclk => [:out_addr_mb_arrays_reg, :siclk]
  port :soclk => [:out_addr_mb_arrays_reg, :soclk]
  port [:out_addr_mb_arrays_reg, :dout] => :out_addr_mb_arrays_reg_dout
  port [:out_addr_mb_arrays_reg, :scan_out] => :out_addr_mb_arrays_reg_scanout

  instance :out_wr_mb_arrays_reg, SpcMb0CtlmsffCtlMacroWidth12
  port :out_wr_mb_arrays_reg_din => [:out_wr_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_wr_mb_arrays_reg, :l1clk]
  port :out_wr_mb_arrays_reg_scanin => [:out_wr_mb_arrays_reg, :scan_in]
  port :siclk => [:out_wr_mb_arrays_reg, :siclk]
  port :soclk => [:out_wr_mb_arrays_reg, :soclk]
  port [:out_wr_mb_arrays_reg, :dout] => :out_wr_mb_arrays_reg_dout
  port [:out_wr_mb_arrays_reg, :scan_out] => :out_wr_mb_arrays_reg_scanout

  instance :out_rd_mb_arrays_reg, SpcMb0CtlmsffCtlMacroWidth12
  port :out_rd_mb_arrays_reg_din => [:out_rd_mb_arrays_reg, :din]
  port :l1clk_pm1 => [:out_rd_mb_arrays_reg, :l1clk]
  port :out_rd_mb_arrays_reg_scanin => [:out_rd_mb_arrays_reg, :scan_in]
  port :siclk => [:out_rd_mb_arrays_reg, :siclk]
  port :soclk => [:out_rd_mb_arrays_reg, :soclk]
  port [:out_rd_mb_arrays_reg, :dout] => :out_rd_mb_arrays_reg_dout
  port [:out_rd_mb_arrays_reg, :scan_out] => :out_rd_mb_arrays_reg_scanout

  instance :merged_fail, SpcMb0CtlmsffCtlMacroWidth3
  port :merged_fail_din => [:merged_fail, :din]
  port :l1clk_pm1 => [:merged_fail, :l1clk]
  port :merged_fail_scanin => [:merged_fail, :scan_in]
  port :siclk => [:merged_fail, :siclk]
  port :soclk => [:merged_fail, :soclk]
  port [:merged_fail, :dout] => :merged_fail_dout
  port [:merged_fail, :scan_out] => :merged_fail_scanout

  instance :merged_done, SpcMb0CtlmsffCtlMacroWidth3
  port :merged_done_din => [:merged_done, :din]
  port :l1clk_pm1 => [:merged_done, :l1clk]
  port :merged_done_scanin => [:merged_done, :scan_in]
  port :siclk => [:merged_done, :siclk]
  port :soclk => [:merged_done, :soclk]
  port [:merged_done, :dout] => :merged_done_dout
  port [:merged_done, :scan_out] => :merged_done_scanout

  instance :spares, SpcMb0CtlspareCtlMacroNum6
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
    clock_enable <= ((((start_in | mb0_done) | mb0_run) | mb0_mbist_fail) | misc_pmen_)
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
    user_cam_mode_in <= user_cam_mode
    user_cam_sel_in <= user_cam_sel
    user_cam_test_sel_in <= user_cam_test_sel
    user_bisi_wr_mode_in <= user_bisi_wr_mode
    user_bisi_rd_mode_in <= user_bisi_rd_mode
    mb_user_data_mode <= (user_mode & user_data_mode)
    mb_user_addr_mode <= (user_mode & user_addr_mode)
    mb_user_cmpselinc_hold <= (user_mode & user_cmpselinc_hold)
    mb_ten_n_mode <= (user_mode & ten_n_mode)
    mb_user_loop_mode <= (user_mode & user_loop_mode)
    mb_user_cam_mode <= (user_mode & user_cam_mode)
    mb_user_ram_mode <= (user_mode & (~user_cam_mode))
    mb_user_bisi_wr_mode <= ((user_mode & user_bisi_wr_mode) & bisi_mode)
    mb_user_bisi_rd_mode <= ((user_mode & user_bisi_rd_mode) & bisi_mode)
    mb_user_bisi_rw_mode <= ((((~user_bisi_wr_mode) & (~user_bisi_rd_mode)) | (user_bisi_wr_mode & user_bisi_rd_mode)) & bisi_mode)
    mb_default_bisi <= (bisi_mode & (~user_mode))
    mb_enable <= mb_enable_out
    start <= mux(user_mode, (mb_enable_out & start_in), start_in)
    start_transition <= (config_out[0] & (~config_out[1]))
    end_transition <= ((~config_out[0]) & config_out[1])
    reset_engine <= ((start_transition | loop_again) | end_transition)
    run <= config_out[1]
    loop_again <= mux(mb_user_loop_mode, (stop_engine_l & (~stop_engine_l_q)), lit(0, width: 1))
    cam_array_0 <= ((cam_sel == lit(0, width: 2)) & (cambist_d4 & run3))
    cam_array_1 <= ((cam_sel == lit(1, width: 2)) & (cambist_d4 & run3))
    cam_array_2 <= ((cam_sel == lit(2, width: 2)) & (cambist_d4 & run3))
    cam_clear <= ((cam_sel == lit(3, width: 2)) & (cambist_d4 & run3))
    last_cam <= cam_clear
    cambist <= ((mb_user_cam_mode | (cntl_msb & (~bisi_mode))) & run3)
    cam_msb <= mux((~start_in), lit(0, width: 1), cam_out[26])
    cam_array_sel <= mux((user_mode | last_cam), lit(3, width: 2), cam_out[25..24])
    cam_ctest <= mux((sel_ctest_pass | user_mode), lit(15, width: 4), cam_out[23..20])
    cam_cseq <= mux(sel_cseq_pass, lit(7, width: 3), cam_out[19..17])
    _cam_raw_addr_1 = mux(((cam_array_2 & ctest10) & (~cseq0)), cat(lit(63, width: 6), cam_out[10..2]), mux((cam_array_1 | cam_array_2), cat(lit(0x1ff, width: 9), cam_out[7..2]), cam_out[16..2]))
    _cam_raw_addr_2 = mux(((cam_array_2 & ctest08) & (~cseq0)), cat(lit(63, width: 6), cam_out[10..2]), _cam_raw_addr_1)
    _cam_raw_addr_3 = mux(((cam_array_2 & ctest06) & (~cseq0)), cat(lit(63, width: 6), cam_out[10..2]), _cam_raw_addr_2)
    _cam_raw_addr_4 = mux(((cam_array_1 & ctest13) & cseq1), cat(lit(3, width: 2), cam_out[14..9], lit(1, width: 1), cam_out[7..2]), mux((cam_array_0 | cam_clear), cat(lit(255, width: 8), cam_out[8..2]), _cam_raw_addr_3))
    cam_raw_addr <= mux(((cam_array_0 & ctest13) & cseq1), cat(lit(1, width: 1), cam_out[15..9], cam_out[8..2]), _cam_raw_addr_4)
    tlb_mhit_addr1 <= cam_raw_addr[13..7]
    tlb_mhit_addr2 <= cam_raw_addr[6..0]
    tlb_same_addr <= (tlb_mhit_addr1 == tlb_mhit_addr2)
    _mhit_begin_5 = ((cam_array_0 & (~reduce_or(tlb_mhit_addr2))) | (cam_array_1 & (~reduce_or(tlb_mhit_addr2[5..0]))))
    mhit_begin <= (((cseq1 & ctest13) & _mhit_begin_5) | ((cseq1 & ctest10) & (cam_array_2 & (~reduce_or(tlb_mhit_addr2[2..0])))))
    stb_mhit_addr1 <= cam_raw_addr[5..3]
    stb_mhit_addr2 <= cam_raw_addr[2..0]
    stb_same_addr <= (((stb_mhit_addr1 == stb_mhit_addr2) & stb_cam_mhit_test) & cseq1)
    _cam_addr_6 = mux((((cam_array_1 | cam_array_0) & mhit_begin) & crw0), tlb_mhit_addr1, mux(cam_array_2, cat(lit(0, width: 1), cam_raw_addr[5..0]), cam_raw_addr[6..0]))
    cam_addr <= mux(((cam_array_2 & mhit_begin) & crw0), cat(cam_raw_addr[6..3], stb_mhit_addr1), _cam_addr_6)
    cam_crw <= mux(sel_crw_pass, lit(3, width: 2), cam_out[1..0])
    cseq0 <= (cseq == lit(0, width: 3))
    cseq1 <= (cseq == lit(1, width: 3))
    cseq2 <= (cseq == lit(2, width: 3))
    cseq3 <= (cseq == lit(3, width: 3))
    cseq4 <= (cseq == lit(4, width: 3))
    crw0 <= (~(crw[1] | crw[0]))
    crw1 <= (~(crw[1] | (~crw[0])))
    crw2 <= (~((~crw[1]) | crw[0]))
    crw3 <= (~((~crw[1]) | (~crw[0])))
    tlb_addr <= mux((stb_cam_mhit_test & cseq1), cat(lit(0, width: 1), cam_raw_addr[8..6], cam_addr[2..0]), cam_addr)
    tlb_stb_addr <= mux((stb_cam_pwk1_test & cseq1), cat(lit(0, width: 1), cam_raw_addr[8..6], lit(0, width: 3)), tlb_addr)
    _cam_wr_en_7 = ((((tlb_cam_gen_test & cseq0) & crw0) | ((tlb_cam_gen_test & cseq1) & (crw0 | crw3))) | ((tlb_cam_dmap_test & cseq0) & crw0))
    _cam_wr_en_8 = ((_cam_wr_en_7 | ((tlb_cam_dmap2_test & cseq0) & crw0)) | ((tlb_cam_walk1_test & cseq0) & crw0))
    _cam_wr_en_9 = (((_cam_wr_en_8 | ((tlb_cam_rpwr_test & cseq0) & crw0)) | ((tlb_cam_rpwr_test & cseq1) & crw0)) | ((tlb_cam_rpwr_test & cseq3) & crw0))
    _cam_wr_en_10 = ((_cam_wr_en_9 | ((tlb_cam_rpwr_test & cseq4) & (crw0 | crw2))) | ((tlb_cam_mhit_test & cseq0) & crw0))
    _cam_wr_en_11 = ((_cam_wr_en_10 | ((tlb_cam_mhit_test & cseq1) & ((crw1 | crw3) & (~tlb_same_addr)))) | ((tlb_cam_mhit_test & cseq1) & (crw0 & mhit_begin)))
    _cam_wr_en_12 = ((_cam_wr_en_11 | ((stb_cam_mhit_test & cseq0) & crw0)) | ((stb_cam_mhit_test & cseq1) & ((crw1 | crw3) & (~stb_same_addr))))
    _cam_wr_en_13 = ((_cam_wr_en_12 | ((stb_cam_mhit_test & cseq1) & (crw0 & mhit_begin))) | ((stb_cam_gen_test & cseq0) & crw0))
    _cam_wr_en_14 = ((_cam_wr_en_13 | (((stb_cam_gen_test & (~ctest09)) & cseq1) & (crw0 | crw2))) | ((stb_cam_pwk1_test & cseq0) & crw0))
    _cam_wr_en_15 = (((_cam_wr_en_14 | ((stb_cam_bwk1_test & cseq0) & crw0)) | ((stb_cam_bwk2_test & cseq0) & crw0)) | ((stb_cam_bwk2_test & cseq1) & (crw0 | crw2)))
    cam_wr_en <= (_cam_wr_en_15 | (cam_clear & cseq1))
    _cam_en_pre_16 = (((cam_array_0 & tlb_cam_walk1_test) & cseq1) & ((cam_zero | (cam_shift & (~end_shift))) | (cam_addr == lit(0, width: 7))))
    _cam_en_pre_17 = (((cam_array_1 & tlb_cam_walk1_test) & cseq1) & ((cam_zero | (cam_shift & (~end_shift))) | (cam_addr[5..0] == lit(0, width: 6))))
    _cam_en_pre_18 = (((((tlb_cam_gen_test & cseq1) & crw0) | _cam_en_pre_16) | _cam_en_pre_17) | (((tlb_cam_mhit_test & cseq1) & crw1) & (~tlb_same_addr)))
    _cam_en_pre_19 = ((_cam_en_pre_18 | (((stb_cam_mhit_test & cseq1) & crw1) & (~stb_same_addr))) | ((stb_cam_gen_test & cseq1) & crw0))
    _cam_en_pre_20 = (((stb_cam_pwk1_test & cseq1) & crw0) & ((cam_zero | (cam_shift & (~end_shift))) | (cam_addr[5..0] == lit(0, width: 6))))
    _cam_en_pre_21 = (((cam_addr[5..0] == lit(63, width: 6)) & cseq0) | ((~(cam_addr[5..0] == lit(63, width: 6))) & cseq1))
    cam_en_pre <= (((_cam_en_pre_19 | _cam_en_pre_20) | ((stb_cam_bwk2_test & cseq1) & crw0)) | (stb_cam_bwk1_test & _cam_en_pre_21))
    _dmap_en_22 = (((((cam_array_0 & tlb_cam_dmap_test) & cseq1) & crw0) & (~reduce_or(cam_addr))) | (((cam_array_0 & tlb_cam_dmap2_test) & cseq1) & (~reduce_or(cam_addr))))
    dmap_en <= ((_dmap_en_22 | (((cam_array_1 & tlb_cam_dmap_test) & cseq1) & (~reduce_or(cam_addr[5..0])))) | (((cam_array_1 & tlb_cam_dmap2_test) & cseq1) & (~reduce_or(cam_addr[5..0]))))
    _cam_rd_en_23 = ((((tlb_cam_gen_test & cseq1) & crw2) | ((tlb_cam_dmap_test & cseq2) & crw0)) | ((tlb_cam_dmap2_test & cseq2) & crw0))
    cam_rd_en <= (((_cam_rd_en_23 | ((tlb_cam_rpwr_test & cseq1) & crw1)) | ((tlb_cam_rpwr_test & cseq3) & crw1)) | ((tlb_cam_rpwr_test & cseq4) & crw3))
    tlb_rpwr_en <= ((((tlb_cam_rpwr_test & cseq1) & crw0) | ((tlb_cam_rpwr_test & cseq3) & crw0)) | ((tlb_cam_rpwr_test & cseq4) & crw2))
    _tlb_dis_clr_bit_24 = ((((tlb_cam_rpwr_test & ((cseq0 | cseq3) | cseq4)) | tlb_cam_gen_test) | tlb_cam_dmap_test) | tlb_cam_dmap2_test)
    tlb_dis_clr_bit <= ((_tlb_dis_clr_bit_24 | tlb_cam_walk1_test) | tlb_cam_mhit_test)
    mbist_dis_clr_ubit <= ((tlb_dis_clr_bit | array_04) | array_08)
    dmap_all <= ((ctest09 | (ctest10 & crw0)) & dmap_en)
    dmap_real <= ((ctest07 | (ctest10 & crw3)) & dmap_en)
    dmap_cntx <= ((ctest08 | (ctest10 & crw1)) & dmap_en)
    dmap_page <= ((ctest06 | (ctest10 & crw2)) & dmap_en)
    dmap_on <= (((dmap_page | dmap_real) | dmap_cntx) | dmap_all)
    _mbist_demap_type_25 = (((dmap_page.replicate(2) & lit(0, width: 2)) | (dmap_real.replicate(2) & lit(1, width: 2))) | (dmap_cntx.replicate(2) & lit(2, width: 2)))
    mbist_demap_type <= (_mbist_demap_type_25 | (dmap_all.replicate(2) & lit(3, width: 2)))
    mbist_dtb_demap_en <= (dmap_on & cam_array_0)
    mbist_itb_demap_en <= (dmap_on & cam_array_1)
    mbist_stb_cam_en_pre <= (cam_array_2 & cam_en_pre)
    mbist_dtb_cam_en_pre <= (cam_array_0 & cam_en_pre)
    mbist_itb_cam_en_pre <= (cam_array_1 & cam_en_pre)
    ctest00 <= ((ctest == lit(0, width: 4)) & cambist)
    ctest01 <= (ctest == lit(1, width: 4))
    ctest02 <= (ctest == lit(2, width: 4))
    ctest03 <= (ctest == lit(3, width: 4))
    ctest04 <= (ctest == lit(4, width: 4))
    ctest05 <= (ctest == lit(5, width: 4))
    ctest06 <= (ctest == lit(6, width: 4))
    ctest07 <= (ctest == lit(7, width: 4))
    ctest08 <= (ctest == lit(8, width: 4))
    ctest09 <= (ctest == lit(9, width: 4))
    ctest10 <= (ctest == lit(10, width: 4))
    ctest11 <= (ctest == lit(11, width: 4))
    ctest12 <= (ctest == lit(12, width: 4))
    ctest13 <= (ctest == lit(13, width: 4))
    tlb <= (cam_array_0 | cam_array_1)
    stb <= cam_array_2
    stb_cam_gen_test <= (stb & ((((((ctest00 | ctest01) | ctest02) | ctest03) | ctest04) | ctest05) | ctest09))
    stb_cam_pwk1_test <= (stb & ctest06)
    stb_cam_bwk1_test <= (stb & ctest07)
    stb_cam_bwk2_test <= (stb & ctest08)
    stb_cam_mhit_test <= (stb & ctest10)
    tlb_cam_gen_test <= (tlb & (((((ctest00 | ctest01) | ctest02) | ctest03) | ctest04) | ctest05))
    tlb_cam_dmap_test <= (tlb & (((ctest06 | ctest07) | ctest08) | ctest09))
    tlb_cam_dmap2_test <= (tlb & ctest10)
    tlb_cam_walk1_test <= (tlb & ctest11)
    tlb_cam_rpwr_test <= (tlb & ctest12)
    tlb_cam_mhit_test <= (tlb & ctest13)
    cam_walk1 <= ((tlb_cam_walk1_test & cseq1) | ((stb_cam_pwk1_test | stb_cam_bwk1_test) | stb_cam_bwk2_test))
    _end_shift_26 = mux((cam_array_2 & stb_cam_pwk1_test), (cam_walk1 & (tlb_addr[5..0] == lit(37, width: 6))), (cam_walk1 & (tlb_addr[2..0] == lit(7, width: 3))))
    end_shift <= mux(cam_array_0, (cam_walk1 & (tlb_addr == lit(52, width: 7))), mux(cam_array_1, (cam_walk1 & (tlb_addr[5..0] == lit(52, width: 6))), _end_shift_26))
    _cam_zero_27 = ((((cam_array_0 & tlb_cam_walk1_test) & cseq1) & (cam_addr == lit(1, width: 7))) | (((cam_array_1 & tlb_cam_walk1_test) & cseq1) & (cam_addr[5..0] == lit(1, width: 6))))
    _cam_zero_28 = (_cam_zero_27 | (((cam_array_2 & stb_cam_pwk1_test) & cseq1) & (cam_addr[5..0] == lit(1, width: 6))))
    cam_zero <= (_cam_zero_28 | (((cam_array_2 & stb_cam_bwk1_test) & cseq1) & (~reduce_or(cam_addr[2..0]))))
    cam_shift_val <= mux(((~cambist) | end_shift), lit(0, width: 1), mux((cam_zero & (cseq1 | cseq3)), lit(1, width: 1), cam_shift))
    mbist_ptag_data <= ptag_data
    _ptag_data_29 = (((((ctest00 & cseq1) & (crw0 | crw1)) | (ctest01 & cseq0)) | ((ctest01 & cseq1) & crw2)) | ((ctest02 & cseq1) & (crw0 | crw1)))
    _ptag_data_30 = (((_ptag_data_29 | ((ctest03 & cseq1) & (crw0 | crw1))) | ((ctest04 & cseq1) & (crw0 | crw1))) | ((ctest05 & cseq1) & (crw0 | crw1)))
    ptag_data <= ((((_ptag_data_30 | ctest07) | ctest09) | ((ctest10 & cseq1) & (crw1 | crw2))) | (((ctest10 & cseq1) & crw0) & mhit_begin))
    _stb_data_31 = (((ctest00 & cseq0).replicate(8) & lit(0, width: 8)) | (((ctest00 & cseq1) & crw0).replicate(8) & lit(255, width: 8)))
    _stb_data_32 = ((_stb_data_31 | (((ctest00 & cseq1) & crw1).replicate(8) & lit(255, width: 8))) | (((ctest00 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_33 = ((_stb_data_32 | ((ctest01 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest01 & cseq1) & crw0).replicate(8) & lit(255, width: 8)))
    _stb_data_34 = ((_stb_data_33 | (((ctest01 & cseq1) & crw1).replicate(8) & lit(255, width: 8))) | (((ctest01 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_35 = ((_stb_data_34 | ((ctest02 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest02 & cseq1) & crw0).replicate(8) & lit(170, width: 8)))
    _stb_data_36 = ((_stb_data_35 | (((ctest02 & cseq1) & crw1).replicate(8) & lit(255, width: 8))) | (((ctest02 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_37 = ((_stb_data_36 | ((ctest03 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest03 & cseq1) & crw0).replicate(8) & lit(85, width: 8)))
    _stb_data_38 = ((_stb_data_37 | (((ctest03 & cseq1) & crw1).replicate(8) & lit(255, width: 8))) | (((ctest03 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_39 = ((_stb_data_38 | ((ctest04 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest04 & cseq1) & crw0).replicate(8) & lit(85, width: 8)))
    _stb_data_40 = ((_stb_data_39 | (((ctest04 & cseq1) & crw1).replicate(8) & lit(85, width: 8))) | (((ctest04 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_41 = ((_stb_data_40 | ((ctest05 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest05 & cseq1) & crw0).replicate(8) & lit(170, width: 8)))
    _stb_data_42 = ((_stb_data_41 | (((ctest05 & cseq1) & crw1).replicate(8) & lit(170, width: 8))) | (((ctest05 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _stb_data_43 = ((_stb_data_42 | ((ctest06 & cseq0).replicate(8) & lit(255, width: 8))) | (((ctest06 & cseq1) & crw0).replicate(8) & lit(255, width: 8)))
    _stb_data_44 = ((_stb_data_43 | ((ctest07 & cseq0).replicate(8) & lit(0, width: 8))) | ((ctest07 & cam_zero).replicate(8) & lit(1, width: 8)))
    _stb_data_45 = (_stb_data_44 | ((ctest07 & cam_shift).replicate(8) & cat(mb0_write_data[6..0], lit(0, width: 1))))
    _stb_data_46 = ((_stb_data_45 | ((ctest08 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest08 & cseq1) & crw0).replicate(8) & lit(255, width: 8)))
    _stb_data_47 = ((_stb_data_46 | (((ctest08 & cseq1) & crw1).replicate(8) & walk1data)) | (((ctest08 & cseq1) & crw2).replicate(8) & lit(0, width: 8)))
    _stb_data_48 = ((_stb_data_47 | (((ctest10 & cseq1) & crw1).replicate(8) & lit(255, width: 8))) | (((ctest10 & cseq1) & crw2).replicate(8) & lit(255, width: 8)))
    stb_data <= ((_stb_data_48 | (((ctest10 & cseq0) & crw0).replicate(8) & lit(0, width: 8))) | ((((ctest10 & cseq1) & mhit_begin) & crw0).replicate(8) & lit(255, width: 8)))
    _walk1data_49 = (((cam_raw_addr[8..6] == lit(0, width: 3)).replicate(8) & lit(1, width: 8)) | ((cam_raw_addr[8..6] == lit(1, width: 3)).replicate(8) & lit(2, width: 8)))
    _walk1data_50 = ((_walk1data_49 | ((cam_raw_addr[8..6] == lit(2, width: 3)).replicate(8) & lit(4, width: 8))) | ((cam_raw_addr[8..6] == lit(3, width: 3)).replicate(8) & lit(8, width: 8)))
    _walk1data_51 = ((_walk1data_50 | ((cam_raw_addr[8..6] == lit(4, width: 3)).replicate(8) & lit(16, width: 8))) | ((cam_raw_addr[8..6] == lit(5, width: 3)).replicate(8) & lit(32, width: 8)))
    walk1data <= ((_walk1data_51 | ((cam_raw_addr[8..6] == lit(6, width: 3)).replicate(8) & lit(64, width: 8))) | ((cam_raw_addr[8..6] == lit(7, width: 3)).replicate(8) & lit(128, width: 8)))
    cam_data <= mux(cam_clear, lit(0, width: 8), mux(cam_array_2, stb_data, tlb_data))
    _tlb_data_52 = (((ctest00 & cseq0).replicate(8) & lit(175, width: 8)) | (((ctest00 & cseq1) & crw0).replicate(8) & lit(191, width: 8)))
    _tlb_data_53 = ((_tlb_data_52 | (((ctest00 & cseq1) & crw1).replicate(8) & lit(179, width: 8))) | (((ctest00 & cseq1) & crw3).replicate(8) & lit(175, width: 8)))
    _tlb_data_54 = ((_tlb_data_53 | ((ctest01 & cseq0).replicate(8) & lit(32, width: 8))) | (((ctest01 & cseq1) & crw0).replicate(8) & lit(48, width: 8)))
    _tlb_data_55 = ((_tlb_data_54 | (((ctest01 & cseq1) & crw1).replicate(8) & lit(44, width: 8))) | (((ctest01 & cseq1) & crw3).replicate(8) & lit(32, width: 8)))
    _tlb_data_56 = ((_tlb_data_55 | ((ctest02 & cseq0).replicate(8) & lit(143, width: 8))) | (((ctest02 & cseq1) & crw0).replicate(8) & lit(159, width: 8)))
    _tlb_data_57 = ((_tlb_data_56 | (((ctest02 & cseq1) & crw1).replicate(8) & lit(151, width: 8))) | (((ctest02 & cseq1) & crw3).replicate(8) & lit(143, width: 8)))
    _tlb_data_58 = ((_tlb_data_57 | ((ctest03 & cseq0).replicate(8) & lit(143, width: 8))) | (((ctest03 & cseq1) & crw0).replicate(8) & lit(159, width: 8)))
    _tlb_data_59 = ((_tlb_data_58 | (((ctest03 & cseq1) & crw1).replicate(8) & lit(155, width: 8))) | (((ctest03 & cseq1) & crw3).replicate(8) & lit(143, width: 8)))
    _tlb_data_60 = ((_tlb_data_59 | ((ctest04 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest04 & cseq1) & crw0).replicate(8) & lit(16, width: 8)))
    _tlb_data_61 = ((_tlb_data_60 | (((ctest04 & cseq1) & crw1).replicate(8) & lit(8, width: 8))) | (((ctest04 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _tlb_data_62 = ((_tlb_data_61 | ((ctest05 & cseq0).replicate(8) & lit(0, width: 8))) | (((ctest05 & cseq1) & crw0).replicate(8) & lit(16, width: 8)))
    _tlb_data_63 = ((_tlb_data_62 | (((ctest05 & cseq1) & crw1).replicate(8) & lit(4, width: 8))) | (((ctest05 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    _tlb_data_64 = ((_tlb_data_63 | ((ctest06 & cseq0).replicate(8) & lit(16, width: 8))) | ((ctest06 & cseq1).replicate(8) & lit(8, width: 8)))
    _tlb_data_65 = ((_tlb_data_64 | ((ctest07 & cseq0).replicate(8) & lit(191, width: 8))) | ((ctest07 & cseq1).replicate(8) & lit(34, width: 8)))
    _tlb_data_66 = ((_tlb_data_65 | ((ctest08 & cseq0).replicate(8) & lit(16, width: 8))) | ((ctest08 & cseq1).replicate(8) & lit(149, width: 8)))
    _tlb_data_67 = ((_tlb_data_66 | ((ctest09 & cseq0).replicate(8) & lit(191, width: 8))) | ((ctest09 & cseq1).replicate(8) & lit(2, width: 8)))
    _tlb_data_68 = ((_tlb_data_67 | ((ctest10 & cseq0).replicate(8) & lit(16, width: 8))) | (((ctest10 & cseq1) & crw0).replicate(8) & lit(2, width: 8)))
    _tlb_data_69 = ((_tlb_data_68 | (((ctest10 & cseq1) & crw1).replicate(8) & lit(12, width: 8))) | (((ctest10 & cseq1) & crw2).replicate(8) & lit(12, width: 8)))
    _tlb_data_70 = ((_tlb_data_69 | (((ctest10 & cseq1) & crw3).replicate(8) & lit(32, width: 8))) | (((ctest11 & cseq0) & crw0).replicate(8) & lit(16, width: 8)))
    _tlb_data_71 = ((_tlb_data_70 | (((ctest12 & cseq0) & crw0).replicate(8) & lit(0, width: 8))) | (((ctest12 & cseq1) & crw0).replicate(8) & lit(80, width: 8)))
    _tlb_data_72 = ((_tlb_data_71 | (((ctest12 & cseq3) & crw0).replicate(8) & lit(80, width: 8))) | (((ctest12 & cseq4) & crw0).replicate(8) & lit(64, width: 8)))
    _tlb_data_73 = ((_tlb_data_72 | (((ctest12 & cseq4) & crw2).replicate(8) & lit(80, width: 8))) | (((ctest13 & cseq0) & crw0).replicate(8) & lit(0, width: 8)))
    _tlb_data_74 = ((_tlb_data_73 | (((ctest13 & cseq1) & crw0).replicate(8) & lit(191, width: 8))) | (((ctest13 & cseq1) & crw1).replicate(8) & lit(191, width: 8)))
    tlb_data <= ((_tlb_data_74 | (((ctest13 & cseq1) & crw2).replicate(8) & lit(191, width: 8))) | (((ctest13 & cseq1) & crw3).replicate(8) & lit(0, width: 8)))
    stb_cam_en <= (cam_en & cam_array_2)
    stb_hit_cmp <= stb_cam_en
    stb_hit_cmp_mhit_l <= (stb_cam_en & (~ctest10))
    exp_stb_cam_hit <= (~((ctest06 | ctest07) | ctest09))
    exp_stb_hit_ptr <= mux((ctest07 | ctest09), lit(0, width: 3), mb_addr_out[2..0])
    exp_stb_mhit <= ctest10
    exp_stb_ld_partial_raw <= (ctest02 | ctest03)
    stb_cam_hit_pass <= ((~stb_hit_cmp_d3) | (stb_hit_cmp_d3 & (exp_stb_cam_hit_d3 == lsu_mbi_scm_hit)))
    stb_hit_ptr_pass <= ((~stb_hit_cmp_mhit_l_d3) | (stb_hit_cmp_mhit_l_d3 & (exp_stb_hit_ptr_d3 == lsu_mbi_scm_hit_ptr)))
    stb_mhit_pass <= ((~stb_hit_cmp_d3) | (stb_hit_cmp_d3 & (exp_stb_mhit_d3 == lsu_mbi_scm_mhit)))
    stb_ld_partial_raw_pass <= ((~stb_hit_cmp_mhit_l_d3) | (stb_hit_cmp_mhit_l_d3 & (exp_stb_ld_partial_raw_d3 == lsu_mbi_scm_praw)))
    cbist_stb_cam_fail <= ((~(((stb_cam_hit_pass & stb_hit_ptr_pass) & stb_mhit_pass) & stb_ld_partial_raw_pass)) & cam_array_2_d3)
    tlb_cam_en <= (cam_en & (cam_array_0 | cam_array_1))
    tlb_hit_cmp <= tlb_cam_en
    cam_valid_cmp <= cam_rd_en
    cam_used_cmp <= (cam_rd_en & ((~cseq1) & tlb_cam_rpwr_test))
    _tlb_cntx0_cmp_75 = ((((((ctest02 | ctest03) | ctest04) | ctest05) | ctest06) | ctest05) & (cam_array_0 | cam_array_1))
    tlb_cntx0_cmp <= (_tlb_cntx0_cmp_75 & cam_en)
    exp_tlb_mhit <= tlb_cam_mhit_test
    tlb_data_cmp <= mux(((~ctest13) | (~ctest12)), lit(0, width: 1), tlb_hit_cmp)
    exp_cam_hit <= (tlb_cam_gen_test | (tlb_cam_mhit_test & cseq1))
    exp_valid <= ((tlb_cam_gen_test | tlb_cam_dmap2_test) | tlb_cam_rpwr_test)
    exp_used <= ((tlb_cam_gen_test | tlb_cam_walk1_test) | tlb_cam_rpwr_test)
    exp_data_cmp <= tlb_cam_gen_test
    exp_cntx0_hit <= ((ctest03 | ctest05) & (cam_array_0 | cam_array_1))
    dtlb_cam_hit_pass <= ((~tlb_hit_cmp_d4) | (tlb_hit_cmp_d4 & (exp_cam_hit_d4 == lsu_mbi_tlb_cam_hit)))
    dtlb_cntx0_hit_pass <= ((~tlb_cntx0_cmp_d4) | (tlb_cntx0_cmp_d4 & (exp_cntx0_hit_d4 == lsu_mbi_tlb_ctxt0_hit)))
    dtlb_mhit_pass <= ((~tlb_hit_cmp_d4) | (tlb_hit_cmp_d4 & (exp_tlb_mhit_d4 == lsu_mbi_tlb_cam_mhit)))
    dtlb_valid_pass <= ((~cam_valid_cmp_d4) | (cam_valid_cmp_d4 & (exp_valid_d4 == lsu_mbi_tlb_valid)))
    dtlb_used_pass <= ((~cam_used_cmp_d4) | (cam_used_cmp_d4 & (exp_used_d4 == lsu_mbi_tlb_used)))
    dtlb_data_cmp_pass <= ((~tlb_data_cmp_d4) | (tlb_data_cmp_d4 & (exp_data_cmp_d4 == lsu_mbi_tlb_data_cmp)))
    _cbist_dtlb_cam_fail_76 = ((((dtlb_cam_hit_pass & dtlb_cntx0_hit_pass) & dtlb_mhit_pass) & dtlb_valid_pass) & dtlb_used_pass)
    cbist_dtlb_cam_fail <= ((~(_cbist_dtlb_cam_fail_76 & dtlb_data_cmp_pass)) & cam_array_0_d4)
    itlb_cam_hit_pass <= ((~tlb_hit_cmp_d6) | (tlb_hit_cmp_d6 & (exp_cam_hit_d6 == ftu_mbi_tlb_cam_hit)))
    itlb_cntx0_hit_pass <= ((~tlb_cntx0_cmp_d6) | (tlb_cntx0_cmp_d6 & (exp_cntx0_hit_d6 == ftu_mbi_tlb_ctxt0_hit)))
    itlb_mhit_pass <= ((~tlb_hit_cmp_d6) | (tlb_hit_cmp_d6 & (exp_tlb_mhit_d6 == ftu_mbi_tlb_cam_mhit)))
    itlb_valid_pass <= ((~cam_valid_cmp_d5) | (cam_valid_cmp_d5 & (exp_valid_d5 == ftu_mbi_tlb_valid)))
    itlb_used_pass <= ((~cam_used_cmp_d5) | (cam_used_cmp_d5 & (exp_used_d5 == ftu_mbi_tlb_used)))
    itlb_data_cmp_pass <= ((~tlb_data_cmp_d5) | (tlb_data_cmp_d5 & (exp_data_cmp_d5 == ftu_mbi_tlb_data_cmp)))
    _cbist_itlb_cam_fail_77 = ((((itlb_cam_hit_pass & itlb_cntx0_hit_pass) & itlb_mhit_pass) & itlb_valid_pass) & itlb_used_pass)
    cbist_itlb_cam_fail <= ((~(_cbist_itlb_cam_fail_77 & itlb_data_cmp_pass)) & cam_array_1_d5)
    qual_cam <= cat(cam_msb, cam_array_sel, cam_ctest, cam_cseq, cam_raw_addr, cam_crw)
    cam_in <= mux(((((~cambist) | (~cambist_d4)) & run3) | reset_engine), lit(0, width: 27), mux((cambist_d4 & run3), (qual_cam + lit(1, width: 27)).resize(27), qual_cam))
    mbist_cambist_run <= ((cambist & (~cam_clear)) | cam_msb)
    mbist_cambist_shift <= mux((stb_cam_bwk1_test | stb_cam_bwk2_test), lit(0, width: 1), cam_shift)
    mbist_init_to_zero <= mux((stb_cam_bwk1_test | stb_cam_bwk2_test), lit(0, width: 1), cam_zero)
    mbist_repl_write <= tlb_rpwr_en
    sel_nextaddr_reset <= reset_engine
    sel_nextaddr_restart <= (((~reset_engine) & run3) & overflow)
    sel_nextaddr_incred <= (((((~reset_engine) & run3) & (~overflow)) & cout_rw) & (~cambist))
    sel_nextaddr_same <= ((~((sel_nextaddr_reset | sel_nextaddr_restart) | sel_nextaddr_incred)) | cambist)
    cntl_msb <= (start_in & cntl_reg_dout[27])
    cntl_bisi <= mux((mb_default_bisi | mb_user_bisi_rw_mode), cntl_reg_dout[26], lit(1, width: 1))
    cntl_array_sel <= mux((last_array | user_mode), lit(15, width: 4), cntl_reg_dout[25..22])
    cntl_cmp_sel <= mux(sel_cmp_pass, lit(7, width: 3), cntl_reg_dout[21..19])
    cntl_data_sel <= mux((bisi_mode | mb_user_data_mode), lit(3, width: 2), cntl_reg_dout[18..17])
    cntl_addr_mix <= mux((bisi_mode | mb_user_addr_mode), lit(1, width: 1), cntl_reg_dout[16])
    addr_mix <= mux((bisi_mode | mb_user_addr_mode), lit(0, width: 1), cntl_reg_dout[16])
    cntl_march_element <= mux(sel_march_1_pass, lit(15, width: 4), cntl_reg_dout[15..12])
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
    incr_addr <= mux(mb_user_addr_mode, user_incr_addr, lit(1, width: 9))
    start_addr <= mux(mb_user_addr_mode, user_start_addr, lit(0, width: 9))
    incred_addr <= (cntl_addr + incr_addr).resize(9)
    overflow <= mux(upaddr, ((cntl_addr == stop_addr) & (cntl_rw == lit(7, width: 3))), (((~cntl_addr) == start_addr) & (cntl_rw == lit(7, width: 3))))
    restart_addr <= mux(upaddr_pre, start_addr, (~stop_addr))
    cout_addr <= overflow
    cntl_rw <= mux(sel_rw_pass, lit(7, width: 3), cntl_reg_dout[2..0])
    next_rw <= (cntl_rw + lit(1, width: 3)).resize(3)
    cout_rw <= reduce_and(cntl_rw)
    one_cycle_march <= ((march_0 | march_5) | march_7)
    five_cycle_march <= (march_6 | march_8)
    two_cycle_march <= (~(one_cycle_march | five_cycle_march))
    _mem_wr_pbi_78 = ((march_0 | ((((march_1 | march_2) | march_3) | march_4) & rw_1)) | (march_6 & ((rw_0 | rw_1) | rw_4)))
    mem_wr_pbi <= (run3 & ((_mem_wr_pbi_78 | march_7) | (march_8 & ((rw_0 | rw_1) | rw_4))))
    mem_wr <= mux(bisi_wr_mode, lit(1, width: 1), mux(bisi_rd_mode, lit(0, width: 1), mem_wr_pbi))
    mem_rd_pbi <= (run3 & (~mem_wr))
    mem_rd <= mux(bisi_rd_mode, lit(1, width: 1), mem_rd_pbi)
    cntl_addr <= cntl_reg_dout[11..3]
    adj_addr <= mux((five_cycle_march & (rw_1 | rw_3)), cat(cntl_addr[8..1], (~cntl_addr[0])), cntl_addr)
    mem_addr1 <= mux(upaddr, adj_addr, (~adj_addr))
    _true_data_l_79 = (((((bisi_mode | march_0) | (march_1 & rw_0)) | (march_2 & rw_1)) | (march_3 & rw_0)) | (march_4 & rw_1))
    true_data_l <= (((_true_data_l_79 | march_5) | (march_6 & ((rw_1 | rw_3) | rw_4))) | (march_8 & (rw_0 | rw_2)))
    true_data <= (~true_data_l)
    _data_pat_sel_80 = case_expr(cntl_data_sel, {
      0 => lit(170, width: 8),
      1 => lit(153, width: 8),
      2 => lit(204, width: 8)
    }, default: lit(0, width: 8), width: 8)
    data_pat_sel <= mux((mb_user_data_mode & bisi_mode), (~user_data), mux(mb_user_data_mode, user_data, mux(bisi_mode, lit(255, width: 8), _data_pat_sel_80)))
    mem_data <= mux(true_data, data_pat_sel, (~data_pat_sel))
    _stop_addr_81 = mux(array_10, lit(63, width: 9), mux(array_11, lit(63, width: 9), mux(array_12, lit(127, width: 9), lit(0x1ff, width: 9))))
    _stop_addr_82 = mux(array_07, lit(31, width: 9), mux(array_08, lit(127, width: 9), mux(array_09, lit(31, width: 9), _stop_addr_81)))
    _stop_addr_83 = mux(array_04, lit(63, width: 9), mux(array_05, lit(0x1ff, width: 9), mux(array_06, lit(0x1ff, width: 9), _stop_addr_82)))
    _stop_addr_84 = mux(array_01, lit(0x1ff, width: 9), mux(array_02, lit(0x1ff, width: 9), mux(array_03, lit(31, width: 9), _stop_addr_83)))
    stop_addr <= mux(mb_user_addr_mode, user_stop_addr, _stop_addr_84)
    mem_addr_mix0 <= mux(array_06, cat(mem_addr1[8..7], mem_addr1[5..0], mem_addr1[6]), mem_addr1)
    _mem_addr_mix1_85 = mux(array_11, cat(mem_addr1[8..6], mem_addr1[1..0], mem_addr1[5..2]), mux(array_12, cat(mem_addr1[8..5], mem_addr1[0], mem_addr1[4..1]), mem_addr1))
    _mem_addr_mix1_86 = mux(array_09, cat(mem_addr1[8..5], mem_addr1[0], mem_addr1[4..1]), mux(array_10, cat(mem_addr1[8..6], mem_addr1[2..0], mem_addr1[5..3]), _mem_addr_mix1_85))
    _mem_addr_mix1_87 = mux(array_07, cat(mem_addr1[8..5], mem_addr1[3..0], mem_addr1[4]), mux(array_08, cat(mem_addr1[8..7], mem_addr1[5..0], mem_addr1[6]), _mem_addr_mix1_86))
    _mem_addr_mix1_88 = mux(array_05, cat(mem_addr1[1..0], mem_addr1[8..2]), mux(array_06, cat(mem_addr1[2..1], mem_addr1[8..3], mem_addr1[0]), _mem_addr_mix1_87))
    _mem_addr_mix1_89 = mux(array_03, cat(mem_addr1[8..5], mem_addr1[3..0], mem_addr1[4]), mux(array_04, cat(mem_addr1[8..6], mem_addr1[4..0], mem_addr1[5]), _mem_addr_mix1_88))
    mem_addr_mix1 <= mux(array_01, cat(mem_addr1[2..0], mem_addr1[8..3]), mux(array_02, cat(mem_addr1[2..0], mem_addr1[8..3]), _mem_addr_mix1_89))
    mem_addr <= mux(addr_mix, mem_addr_mix1, mem_addr_mix0)
    array_01 <= ((array_sel == lit(0, width: 4)) & ((~cambist) & run3))
    array_02 <= ((array_sel == lit(1, width: 4)) & ((~cambist) & run3))
    array_03 <= ((array_sel == lit(2, width: 4)) & ((~cambist) & run3))
    array_04 <= ((array_sel == lit(3, width: 4)) & ((~cambist) & run3))
    array_05 <= ((array_sel == lit(4, width: 4)) & ((~cambist) & run3))
    array_06 <= ((array_sel == lit(5, width: 4)) & ((~cambist) & run3))
    array_07 <= ((array_sel == lit(6, width: 4)) & ((~cambist) & run3))
    array_08 <= ((array_sel == lit(7, width: 4)) & ((~cambist) & run3))
    array_09 <= ((array_sel == lit(8, width: 4)) & ((~cambist) & run3))
    array_10 <= ((array_sel == lit(9, width: 4)) & ((~cambist) & run3))
    array_11 <= ((array_sel == lit(10, width: 4)) & ((~cambist) & run3))
    array_12 <= ((array_sel == lit(11, width: 4)) & ((~cambist) & run3))
    last_array <= array_12
    cmp_0 <= (cmp_sel == lit(0, width: 3))
    cmp_1 <= (cmp_sel == lit(1, width: 3))
    cmp_2 <= (cmp_sel == lit(2, width: 3))
    cmp_3 <= (cmp_sel == lit(3, width: 3))
    cmp_7 <= (cmp_sel == lit(7, width: 3))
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
    cam_sel_cntl_out <= cam_out[25..24]
    cam_sel <= mux(mb_user_cam_mode, user_cam_sel, cam_sel_cntl_out)
    ctest_cntl_out <= cam_out[23..20]
    ctest <= mux(reduce_and(ctest_cntl_out), ctest_out, mux(mb_user_cam_mode, user_cam_test_sel, ctest_cntl_out))
    cseq_cntl_out <= cam_out[19..17]
    cseq <= mux(reduce_and(cseq_cntl_out), cseq_out, cseq_cntl_out)
    crw <= cam_out[1..0]
    array_sel_cntl_out <= cntl_reg_dout[25..22]
    array_sel <= mux(reduce_and(array_sel_cntl_out), array_sel_out, mux(user_mode, user_array, array_sel_cntl_out))
    cmp_sel_cntl_out <= cntl_reg_dout[21..19]
    cmp_sel <= mux(((reduce_and(cmp_sel_cntl_out) & (~array_02)) | bisi_wr_mode), cmp_sel_out, mux(mb_user_cmpselinc_hold, user_cmpsel, cmp_sel_cntl_out))
    march_element_cntl_out <= cntl_reg_dout[15..12]
    march_element <= mux(reduce_and(march_element_cntl_out), march_element_out, march_element_cntl_out)
    rw <= cntl_reg_dout[2..0]
    sel_ctest_pass <= ((((cam_array_0 & ctest13) | (cam_array_1 & ctest13)) | (cam_array_2 & ctest10)) | (cam_clear & ctest00))
    _sel_cseq_pass_90 = ((((tlb_cam_gen_test & cseq1) | (tlb_cam_dmap_test & cseq2)) | (tlb_cam_dmap2_test & cseq2)) | (tlb_cam_walk1_test & cseq2))
    _sel_cseq_pass_91 = (((_sel_cseq_pass_90 | (tlb_cam_mhit_test & cseq1)) | (tlb_cam_rpwr_test & cseq4)) | (stb_cam_gen_test & cseq1))
    _sel_cseq_pass_92 = (((_sel_cseq_pass_91 | (stb_cam_pwk1_test & cseq1)) | (stb_cam_bwk1_test & cseq1)) | (stb_cam_bwk2_test & cseq1))
    sel_cseq_pass <= ((_sel_cseq_pass_92 | (stb_cam_mhit_test & cseq1)) | (cam_clear & cseq1))
    _sel_crw_pass_93 = (((tlb_cam_gen_test & cseq0) & crw0) | ((tlb_cam_dmap_test & ((cseq0 | cseq1) | cseq2)) & crw0))
    _sel_crw_pass_94 = ((_sel_crw_pass_93 | ((tlb_cam_dmap2_test & (cseq0 | cseq2)) & crw0)) | ((tlb_cam_dmap2_test & cseq1) & crw3))
    _sel_crw_pass_95 = (((_sel_crw_pass_94 | (tlb_cam_walk1_test & crw0)) | ((tlb_cam_mhit_test & cseq0) & crw0)) | ((tlb_cam_mhit_test & cseq1) & crw3))
    _sel_crw_pass_96 = ((_sel_crw_pass_95 | ((tlb_cam_rpwr_test & cseq0) & crw0)) | ((tlb_cam_rpwr_test & cseq1) & crw1))
    _sel_crw_pass_97 = ((_sel_crw_pass_96 | ((tlb_cam_rpwr_test & cseq2) & crw0)) | ((tlb_cam_rpwr_test & cseq3) & crw1))
    _sel_crw_pass_98 = ((_sel_crw_pass_97 | ((tlb_cam_rpwr_test & cseq4) & crw3)) | ((stb_cam_gen_test & cseq0) & crw0))
    _sel_crw_pass_99 = ((_sel_crw_pass_98 | (((stb_cam_gen_test & (~ctest09)) & cseq1) & crw2)) | (((stb_cam_gen_test & ctest09) & cseq1) & crw1))
    _sel_crw_pass_100 = ((_sel_crw_pass_99 | ((stb_cam_pwk1_test & cseq0) & crw0)) | ((stb_cam_pwk1_test & cseq1) & crw0))
    _sel_crw_pass_101 = ((_sel_crw_pass_100 | ((stb_cam_bwk1_test & cseq0) & crw0)) | ((stb_cam_bwk1_test & cseq1) & crw0))
    _sel_crw_pass_102 = ((_sel_crw_pass_101 | ((stb_cam_bwk2_test & cseq0) & crw0)) | ((stb_cam_bwk2_test & cseq1) & crw2))
    sel_crw_pass <= (((_sel_crw_pass_102 | (stb_cam_mhit_test & cseq0)) | ((stb_cam_mhit_test & cseq1) & cseq3)) | (cam_clear & (cseq0 | cseq1)))
    sel_march_1_pass <= ((bisi_mode | (mb_ten_n_mode & march_5)) | march_8)
    bisi_wr_mode <= mux((mb_default_bisi | mb_user_bisi_rw_mode), ((~cntl_bisi) & run3), (mb_user_bisi_wr_mode & run3))
    bisi_rd_mode <= mux((mb_default_bisi | mb_user_bisi_rw_mode), (cntl_bisi & run3), (mb_user_bisi_rd_mode & run3))
    _sel_cmp_pass_103 = ((((mb_user_cmpselinc_hold | bisi_wr_mode) | (array_01 & cmp_0)) | (array_02 & cmp_7)) | (array_03 & cmp_0))
    _sel_cmp_pass_104 = ((((_sel_cmp_pass_103 | (array_04 & cmp_3)) | (array_05 & cmp_1)) | (array_06 & cmp_0)) | (array_07 & cmp_0))
    _sel_cmp_pass_105 = ((((_sel_cmp_pass_104 | (array_08 & cmp_1)) | (array_09 & cmp_1)) | (array_10 & cmp_0)) | (array_11 & cmp_2))
    sel_cmp_pass <= (_sel_cmp_pass_105 | (array_12 & cmp_0))
    sel_rw_1_pass <= (bisi_mode | one_cycle_march)
    sel_rw_2_pass <= two_cycle_march
    sel_rw_5_pass <= five_cycle_march
    sel_rw_pass <= ((((run3 & sel_rw_1_pass) & rw_0) | ((run3 & sel_rw_2_pass) & rw_1)) | ((run3 & sel_rw_5_pass) & rw_4))
    mb_cmp_sel <= cmp_sel
    mb_addr <= mux(cambist, cat(lit(0, width: 2), tlb_stb_addr), mem_addr)
    mb_write_data <= mux(cambist, cam_data, mem_data)
    mb_array_01_rd <= (array_01 & mem_rd)
    mb_array_02_rd <= (array_02 & mem_rd)
    mb_array_03_rd <= (array_03 & mem_rd)
    mb_array_04_rd <= ((array_04 & mem_rd) | (cam_array_1 & cam_rd_en))
    mb_array_05_rd <= (array_05 & mem_rd)
    mb_array_06_rd <= (array_06 & mem_rd)
    mb_array_07_rd <= (array_07 & mem_rd)
    mb_array_08_rd <= ((array_08 & mem_rd) | (cam_array_0 & cam_rd_en))
    mb_array_09_rd <= (array_09 & mem_rd)
    mb_array_10_rd <= (array_10 & mem_rd)
    mb_array_11_rd <= (array_11 & mem_rd)
    mb_array_12_rd <= (array_12 & mem_rd)
    mb_array_01_wr <= (array_01 & mem_wr)
    mb_array_02_wr <= (array_02 & mem_wr)
    mb_array_03_wr <= (array_03 & mem_wr)
    mb_array_04_wr <= ((array_04 & mem_wr) | ((cam_array_1 | cam_clear) & cam_wr_en))
    mb_array_05_wr <= (array_05 & mem_wr)
    mb_array_06_wr <= (array_06 & mem_wr)
    mb_array_07_wr <= (array_07 & mem_wr)
    mb_array_08_wr <= ((array_08 & mem_wr) | ((cam_array_0 | cam_clear) & cam_wr_en))
    mb_array_09_wr <= (array_09 & mem_wr)
    mb_array_10_wr <= ((array_10 & mem_wr) | ((cam_array_2 | cam_clear) & cam_wr_en))
    mb_array_11_wr <= (array_11 & mem_wr)
    mb_array_12_wr <= (array_12 & mem_wr)
    mb_run <= run
    msb_in <= mux(((~start_in) | (mb_user_loop_mode & mb_done)), lit(0, width: 1), mux((cntl_msb | cam_msb), lit(1, width: 1), msb_out))
    _stop_engine_l_106 = mux(mb_user_cam_mode, cam_msb, mux(mb_user_loop_mode, cntl_msb, mux((mb_user_ram_mode | bisi_mode), cntl_msb, cam_msb)))
    stop_engine_l <= mux((~start_in), lit(0, width: 1), _stop_engine_l_106)
    _mb_done_107 = mux(((bisi_mode | mb_user_loop_mode) | mb_user_ram_mode), (msb_out & (done_delay == lit(30, width: 5))), (cam_msb & (done_delay == lit(30, width: 5))))
    mb_done <= mux((~start_in), lit(0, width: 1), _mb_done_107)
    run3 <= ((reduce_and(done_delay[4..1]) & (~stop_engine_l)) & start_in)
    run3_transition <= (run3 & (~run3_out))
    _done_delay_in_108 = mux(mb_done, lit(30, width: 5), mux((run & (~run3)), (done_delay + lit(1, width: 5)).resize(5), lit(0, width: 5)))
    done_delay_in <= mux((~start_in), lit(0, width: 5), mux(run3, lit(31, width: 5), _done_delay_in_108))
    dca_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_dca_fail | lsu_mbi_dca_fail_sticky))
    dta_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_dta_fail | lsu_mbi_dta_fail_sticky))
    dva_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_dva_fail | lsu_mbi_dva_fail_sticky))
    lru_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_lru_fail | lsu_mbi_lru_fail_sticky))
    dtb_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_dtb_fail | lsu_mbi_dtb_fail_sticky))
    stb_cam_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_stb_cam_fail | lsu_mbi_stb_cam_fail_sticky))
    stb_ram_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_stb_ram_fail | lsu_mbi_stb_ram_fail_sticky))
    cpq_fail <= mux(run3_transition, lit(0, width: 1), (lsu_mbi_cpq_fail | lsu_mbi_cpq_fail_sticky))
    ict_fail <= mux(run3_transition, lit(0, width: 1), (ftu_mbi_ict_fail | ftu_mbi_ict_fail_sticky))
    icd_fail <= mux(run3_transition, lit(0, width: 1), (ftu_mbi_icd_fail | ftu_mbi_icd_fail_sticky))
    itb_fail <= mux(run3_transition, lit(0, width: 1), (ftu_mbi_itb_fail | ftu_mbi_itb_fail_sticky))
    icv_fail <= mux(run3_transition, lit(0, width: 1), (ftu_mbi_icv_fail | ftu_mbi_icv_fail_sticky))
    cbist_itlb_fail <= mux(run3_transition, lit(0, width: 1), (cbist_itlb_cam_fail | cbist_itlb_cam_fail_sticky))
    cbist_dtlb_fail <= mux(run3_transition, lit(0, width: 1), (cbist_dtlb_cam_fail | cbist_dtlb_cam_fail_sticky))
    cbist_stb_fail <= mux(run3_transition, lit(0, width: 1), (cbist_stb_cam_fail | cbist_stb_cam_fail_sticky))
    _mbist_fail_array_109 = ((((lsu_mbi_dca_fail | lsu_mbi_dta_fail) | lsu_mbi_dva_fail) | lsu_mbi_lru_fail) | lsu_mbi_dtb_fail)
    _mbist_fail_array_110 = ((((_mbist_fail_array_109 | lsu_mbi_stb_cam_fail) | lsu_mbi_stb_ram_fail) | lsu_mbi_cpq_fail) | ftu_mbi_ict_fail)
    _mbist_fail_array_111 = ((((_mbist_fail_array_110 | ftu_mbi_icd_fail) | ftu_mbi_itb_fail) | ftu_mbi_icv_fail) | cbist_itlb_cam_fail)
    mbist_fail_array <= ((_mbist_fail_array_111 | cbist_dtlb_cam_fail) | cbist_stb_cam_fail)
    _mbist_fail_sticky_112 = (((lsu_mbi_dca_fail_sticky | lsu_mbi_dta_fail_sticky) | lsu_mbi_dva_fail_sticky) | lsu_mbi_lru_fail_sticky)
    _mbist_fail_sticky_113 = (((_mbist_fail_sticky_112 | lsu_mbi_dtb_fail_sticky) | lsu_mbi_stb_cam_fail_sticky) | lsu_mbi_stb_ram_fail_sticky)
    _mbist_fail_sticky_114 = (((_mbist_fail_sticky_113 | lsu_mbi_cpq_fail_sticky) | ftu_mbi_ict_fail_sticky) | ftu_mbi_icd_fail_sticky)
    _mbist_fail_sticky_115 = (((_mbist_fail_sticky_114 | ftu_mbi_itb_fail_sticky) | ftu_mbi_icv_fail_sticky) | cbist_itlb_cam_fail_sticky)
    mbist_fail_sticky <= ((_mbist_fail_sticky_115 | cbist_dtlb_cam_fail_sticky) | cbist_stb_cam_fail_sticky)
    valid_fail <= (run3 | (stop_engine_l & (~mb_done)))
    mb_fail <= mux(mb_done, mbist_fail_sticky, (mbist_fail_array & valid_fail))
    mb_fail_merged <= ((mb1_fail | mb2_fail) | mb0_fail)
    mb_done_merged <= mux(user_mode, ((mb1_done | mb2_done) | mb_done_out), ((mb1_done & mb2_done) & mb_done_out))
    mb0_run <= mb_run_out
    mb0_write_data <= mb_write_data_out
    mb0_addr <= cat(lit(0, width: 7), mb_addr_out)
    mb0_cmpsel <= mb_cmpsel_out
    mb0_fail <= mb_fail_out
    mb0_ict_write_en <= mb_array_01_wr_out
    mb0_icd_write_en <= mb_array_02_wr_out
    mb0_icv_write_en <= mb_array_03_wr_out
    mb0_itb_write_en <= mb_array_04_wr_out
    mb0_dca_write_en <= mb_array_05_wr_out
    mb0_dta_write_en <= mb_array_06_wr_out
    mb0_dva_write_en <= mb_array_07_wr_out
    mb0_dtb_write_en <= mb_array_08_wr_out
    mb0_cpq_write_en <= mb_array_09_wr_out
    mb0_stb_cam_write_en <= mb_array_10_wr_out
    mb0_stb_ram_write_en <= mb_array_11_wr_out
    mb0_lru_write_en <= mb_array_12_wr_out
    mb0_ict_read_en <= mb_array_01_rd_out
    mb0_icd_read_en <= mb_array_02_rd_out
    mb0_icv_read_en <= mb_array_03_rd_out
    mb0_itb_read_en <= mb_array_04_rd_out
    mb0_dca_read_en <= mb_array_05_rd_out
    mb0_dta_read_en <= mb_array_06_rd_out
    mb0_dva_read_en <= mb_array_07_rd_out
    mb0_dtb_read_en <= mb_array_08_rd_out
    mb0_cpq_read_en <= mb_array_09_rd_out
    mb0_stb_cam_read_en <= mb_array_10_rd_out
    mb0_stb_ram_read_en <= mb_array_11_rd_out
    mb0_lru_read_en <= mb_array_12_rd_out
    pmen_scanin <= scan_in
    array_usr_reg_scanin <= pmen_scanout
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
    user_cam_mode_reg_scanin <= ten_n_mode_reg_scanout
    user_cam_select_reg_scanin <= user_cam_mode_reg_scanout
    user_cam_test_select_reg_scanin <= user_cam_select_reg_scanout
    user_bisi_wr_mode_reg_scanin <= user_cam_test_select_reg_scanout
    user_bisi_rd_mode_reg_scanin <= user_bisi_wr_mode_reg_scanout
    input_signals_reg_scanin <= user_bisi_rd_mode_reg_scanout
    mb_enable_reg_scanin <= input_signals_reg_scanout
    config_reg_scanin <= mb_enable_reg_scanout
    loop_again_reg_scanin <= config_reg_scanout
    cambist_delay_reg_scanin <= loop_again_reg_scanout
    cam_cntl_reg_scanin <= cambist_delay_reg_scanout
    cam_shift_reg_scanin <= cam_cntl_reg_scanout
    cam_en_reg_scanin <= cam_shift_reg_scanout
    stb_hit_cmp_delay_scanin <= cam_en_reg_scanout
    stb_hit_cmp_mhit_l_delay_scanin <= stb_hit_cmp_delay_scanout
    exp_stb_cam_hit_delay_scanin <= stb_hit_cmp_mhit_l_delay_scanout
    exp_stb_hit_ptr_delay_scanin <= exp_stb_cam_hit_delay_scanout
    exp_stb_mhit_delay_scanin <= exp_stb_hit_ptr_delay_scanout
    exp_stb_ld_partial_raw_delay_scanin <= exp_stb_mhit_delay_scanout
    cam_array_0_delay_scanin <= exp_stb_ld_partial_raw_delay_scanout
    cam_array_1_delay_scanin <= cam_array_0_delay_scanout
    cam_array_2_delay_scanin <= cam_array_1_delay_scanout
    cam_hit_cmp_delay_scanin <= cam_array_2_delay_scanout
    data_cmp_delay_scanin <= cam_hit_cmp_delay_scanout
    cam_valid_cmp_delay_scanin <= data_cmp_delay_scanout
    cam_used_cmp_delay_scanin <= cam_valid_cmp_delay_scanout
    exp_data_cmp_delay_scanin <= cam_used_cmp_delay_scanout
    exp_valid_delay_scanin <= exp_data_cmp_delay_scanout
    exp_used_delay_scanin <= exp_valid_delay_scanout
    tlb_cntx0_cmp_delay_scanin <= exp_used_delay_scanout
    exp_cam_hit_delay_scanin <= tlb_cntx0_cmp_delay_scanout
    exp_cntx0_hit_delay_scanin <= exp_cam_hit_delay_scanout
    exp_mhit_delay_scanin <= exp_cntx0_hit_delay_scanout
    tlb_cam_intf_out_scanin <= exp_mhit_delay_scanout
    cntl_reg_scanin <= tlb_cam_intf_out_scanout
    ctest_reg_scanin <= cntl_reg_scanout
    cseq_reg_scanin <= ctest_reg_scanout
    array_sel_reg_scanin <= cseq_reg_scanout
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
    merged_fail_scanin <= out_rd_mb_arrays_reg_scanout
    merged_done_scanin <= merged_fail_scanout
    spares_scanin <= merged_done_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    pmen_din <= cat(mbist_start, (~lsu_misc_pmen), lit(0, width: 1))
    pmem_unused <= pmen_dout[0]
    misc_pmen_ <= pmen_dout[1]
    start_in <= pmen_dout[2]
    user_array <= array_usr_reg_dout
    user_start_addr <= user_start_addr_reg_dout
    user_stop_addr <= user_stop_addr_reg_dout
    user_incr_addr <= user_incr_addr_reg_dout
    user_data <= user_data_reg_dout
    user_cmpsel <= user_cmpsel_reg_dout
    user_cam_sel <= user_cam_select_reg_dout
    user_cam_test_sel <= user_cam_test_select_reg_dout
    input_signals_reg_din <= cat(mbist_bisi_mode, mbist_user_mode)
    user_mode <= input_signals_reg_dout[0]
    bisi_mode <= input_signals_reg_dout[1]
    config_out <= config_reg_dout
    cambist_delay_reg_din <= cat(cambist, cambist_d1, cambist_d2, cambist_d3)
    cambist_d4 <= cambist_delay_reg_dout[0]
    cambist_d3 <= cambist_delay_reg_dout[1]
    cambist_d2 <= cambist_delay_reg_dout[2]
    cambist_d1 <= cambist_delay_reg_dout[3]
    cam_out <= cam_cntl_reg_dout
    stb_hit_cmp_delay_din <= cat(stb_hit_cmp, stb_hit_cmp_d1, stb_hit_cmp_d2)
    stb_hit_cmp_d3 <= stb_hit_cmp_delay_dout[0]
    stb_hit_cmp_d2 <= stb_hit_cmp_delay_dout[1]
    stb_hit_cmp_d1 <= stb_hit_cmp_delay_dout[2]
    stb_hit_cmp_mhit_l_delay_din <= cat(stb_hit_cmp_mhit_l, stb_hit_cmp_mhit_l_d1, stb_hit_cmp_mhit_l_d2)
    stb_hit_cmp_mhit_l_d3 <= stb_hit_cmp_mhit_l_delay_dout[0]
    stb_hit_cmp_mhit_l_d2 <= stb_hit_cmp_mhit_l_delay_dout[1]
    stb_hit_cmp_mhit_l_d1 <= stb_hit_cmp_mhit_l_delay_dout[2]
    exp_stb_cam_hit_delay_din <= cat(exp_stb_cam_hit, exp_stb_cam_hit_d1, exp_stb_cam_hit_d2)
    exp_stb_cam_hit_d3 <= exp_stb_cam_hit_delay_dout[0]
    exp_stb_cam_hit_d2 <= exp_stb_cam_hit_delay_dout[1]
    exp_stb_cam_hit_d1 <= exp_stb_cam_hit_delay_dout[2]
    exp_stb_hit_ptr_delay_din <= cat(exp_stb_hit_ptr, exp_stb_hit_ptr_d1, exp_stb_hit_ptr_d2)
    exp_stb_hit_ptr_d3 <= exp_stb_hit_ptr_delay_dout[2..0]
    exp_stb_hit_ptr_d2 <= exp_stb_hit_ptr_delay_dout[5..3]
    exp_stb_hit_ptr_d1 <= exp_stb_hit_ptr_delay_dout[8..6]
    exp_stb_mhit_delay_din <= cat(exp_stb_mhit, exp_stb_mhit_d1, exp_stb_mhit_d2)
    exp_stb_mhit_d3 <= exp_stb_mhit_delay_dout[0]
    exp_stb_mhit_d2 <= exp_stb_mhit_delay_dout[1]
    exp_stb_mhit_d1 <= exp_stb_mhit_delay_dout[2]
    exp_stb_ld_partial_raw_delay_din <= cat(exp_stb_ld_partial_raw, exp_stb_ld_partial_raw_d1, exp_stb_ld_partial_raw_d2)
    exp_stb_ld_partial_raw_d3 <= exp_stb_ld_partial_raw_delay_dout[0]
    exp_stb_ld_partial_raw_d2 <= exp_stb_ld_partial_raw_delay_dout[1]
    exp_stb_ld_partial_raw_d1 <= exp_stb_ld_partial_raw_delay_dout[2]
    cam_array_0_delay_din <= cat(cam_array_0, cam_array_0_d1, cam_array_0_d2, cam_array_0_d3)
    cam_array_0_d4 <= cam_array_0_delay_dout[0]
    cam_array_0_d3 <= cam_array_0_delay_dout[1]
    cam_array_0_d2 <= cam_array_0_delay_dout[2]
    cam_array_0_d1 <= cam_array_0_delay_dout[3]
    cam_array_1_delay_din <= cat(cam_array_1, cam_array_1_d1, cam_array_1_d2, cam_array_1_d3, cam_array_1_d4)
    cam_array_1_d5 <= cam_array_1_delay_dout[0]
    cam_array_1_d4 <= cam_array_1_delay_dout[1]
    cam_array_1_d3 <= cam_array_1_delay_dout[2]
    cam_array_1_d2 <= cam_array_1_delay_dout[3]
    cam_array_1_d1 <= cam_array_1_delay_dout[4]
    cam_array_2_delay_din <= cat(cam_array_2, cam_array_2_d1, cam_array_2_d2)
    cam_array_2_d3 <= cam_array_2_delay_dout[0]
    cam_array_2_d2 <= cam_array_2_delay_dout[1]
    cam_array_2_d1 <= cam_array_2_delay_dout[2]
    cam_hit_cmp_delay_din <= cat(
      tlb_hit_cmp, tlb_hit_cmp_d1, tlb_hit_cmp_d2, tlb_hit_cmp_d3, tlb_hit_cmp_d4, tlb_hit_cmp_d5
    )
    tlb_hit_cmp_d6 <= cam_hit_cmp_delay_dout[0]
    tlb_hit_cmp_d5 <= cam_hit_cmp_delay_dout[1]
    tlb_hit_cmp_d4 <= cam_hit_cmp_delay_dout[2]
    tlb_hit_cmp_d3 <= cam_hit_cmp_delay_dout[3]
    tlb_hit_cmp_d2 <= cam_hit_cmp_delay_dout[4]
    tlb_hit_cmp_d1 <= cam_hit_cmp_delay_dout[5]
    data_cmp_delay_din <= cat(tlb_data_cmp, tlb_data_cmp_d1, tlb_data_cmp_d2, tlb_data_cmp_d3, tlb_data_cmp_d4)
    tlb_data_cmp_d5 <= data_cmp_delay_dout[0]
    tlb_data_cmp_d4 <= data_cmp_delay_dout[1]
    tlb_data_cmp_d3 <= data_cmp_delay_dout[2]
    tlb_data_cmp_d2 <= data_cmp_delay_dout[3]
    tlb_data_cmp_d1 <= data_cmp_delay_dout[4]
    cam_valid_cmp_delay_din <= cat(cam_valid_cmp, cam_valid_cmp_d1, cam_valid_cmp_d2, cam_valid_cmp_d3, cam_valid_cmp_d4)
    cam_valid_cmp_d5 <= cam_valid_cmp_delay_dout[0]
    cam_valid_cmp_d4 <= cam_valid_cmp_delay_dout[1]
    cam_valid_cmp_d3 <= cam_valid_cmp_delay_dout[2]
    cam_valid_cmp_d2 <= cam_valid_cmp_delay_dout[3]
    cam_valid_cmp_d1 <= cam_valid_cmp_delay_dout[4]
    cam_used_cmp_delay_din <= cat(cam_used_cmp, cam_used_cmp_d1, cam_used_cmp_d2, cam_used_cmp_d3, cam_used_cmp_d4)
    cam_used_cmp_d5 <= cam_used_cmp_delay_dout[0]
    cam_used_cmp_d4 <= cam_used_cmp_delay_dout[1]
    cam_used_cmp_d3 <= cam_used_cmp_delay_dout[2]
    cam_used_cmp_d2 <= cam_used_cmp_delay_dout[3]
    cam_used_cmp_d1 <= cam_used_cmp_delay_dout[4]
    exp_data_cmp_delay_din <= cat(exp_data_cmp, exp_data_cmp_d1, exp_data_cmp_d2, exp_data_cmp_d3, exp_data_cmp_d4)
    exp_data_cmp_d5 <= exp_data_cmp_delay_dout[0]
    exp_data_cmp_d4 <= exp_data_cmp_delay_dout[1]
    exp_data_cmp_d3 <= exp_data_cmp_delay_dout[2]
    exp_data_cmp_d2 <= exp_data_cmp_delay_dout[3]
    exp_data_cmp_d1 <= exp_data_cmp_delay_dout[4]
    exp_valid_delay_din <= cat(exp_valid, exp_valid_d1, exp_valid_d2, exp_valid_d3, exp_valid_d4)
    exp_valid_d5 <= exp_valid_delay_dout[0]
    exp_valid_d4 <= exp_valid_delay_dout[1]
    exp_valid_d3 <= exp_valid_delay_dout[2]
    exp_valid_d2 <= exp_valid_delay_dout[3]
    exp_valid_d1 <= exp_valid_delay_dout[4]
    exp_used_delay_din <= cat(exp_used, exp_used_d1, exp_used_d2, exp_used_d3, exp_used_d4)
    exp_used_d5 <= exp_used_delay_dout[0]
    exp_used_d4 <= exp_used_delay_dout[1]
    exp_used_d3 <= exp_used_delay_dout[2]
    exp_used_d2 <= exp_used_delay_dout[3]
    exp_used_d1 <= exp_used_delay_dout[4]
    tlb_cntx0_cmp_delay_din <= cat(
      tlb_cntx0_cmp, tlb_cntx0_cmp_d1, tlb_cntx0_cmp_d2, tlb_cntx0_cmp_d3, tlb_cntx0_cmp_d4,
      tlb_cntx0_cmp_d5
    )
    tlb_cntx0_cmp_d6 <= tlb_cntx0_cmp_delay_dout[0]
    tlb_cntx0_cmp_d5 <= tlb_cntx0_cmp_delay_dout[1]
    tlb_cntx0_cmp_d4 <= tlb_cntx0_cmp_delay_dout[2]
    tlb_cntx0_cmp_d3 <= tlb_cntx0_cmp_delay_dout[3]
    tlb_cntx0_cmp_d2 <= tlb_cntx0_cmp_delay_dout[4]
    tlb_cntx0_cmp_d1 <= tlb_cntx0_cmp_delay_dout[5]
    exp_cam_hit_delay_din <= cat(
      exp_cam_hit, exp_cam_hit_d1, exp_cam_hit_d2, exp_cam_hit_d3, exp_cam_hit_d4, exp_cam_hit_d5
    )
    exp_cam_hit_d6 <= exp_cam_hit_delay_dout[0]
    exp_cam_hit_d5 <= exp_cam_hit_delay_dout[1]
    exp_cam_hit_d4 <= exp_cam_hit_delay_dout[2]
    exp_cam_hit_d3 <= exp_cam_hit_delay_dout[3]
    exp_cam_hit_d2 <= exp_cam_hit_delay_dout[4]
    exp_cam_hit_d1 <= exp_cam_hit_delay_dout[5]
    exp_cntx0_hit_delay_din <= cat(
      exp_cntx0_hit, exp_cntx0_hit_d1, exp_cntx0_hit_d2, exp_cntx0_hit_d3, exp_cntx0_hit_d4,
      exp_cntx0_hit_d5
    )
    exp_cntx0_hit_d6 <= exp_cntx0_hit_delay_dout[0]
    exp_cntx0_hit_d5 <= exp_cntx0_hit_delay_dout[1]
    exp_cntx0_hit_d4 <= exp_cntx0_hit_delay_dout[2]
    exp_cntx0_hit_d3 <= exp_cntx0_hit_delay_dout[3]
    exp_cntx0_hit_d2 <= exp_cntx0_hit_delay_dout[4]
    exp_cntx0_hit_d1 <= exp_cntx0_hit_delay_dout[5]
    exp_mhit_delay_din <= cat(
      exp_tlb_mhit, exp_tlb_mhit_d1, exp_tlb_mhit_d2, exp_tlb_mhit_d3, exp_tlb_mhit_d4,
      exp_tlb_mhit_d5
    )
    exp_tlb_mhit_d6 <= exp_mhit_delay_dout[0]
    exp_tlb_mhit_d5 <= exp_mhit_delay_dout[1]
    exp_tlb_mhit_d4 <= exp_mhit_delay_dout[2]
    exp_tlb_mhit_d3 <= exp_mhit_delay_dout[3]
    exp_tlb_mhit_d2 <= exp_mhit_delay_dout[4]
    exp_tlb_mhit_d1 <= exp_mhit_delay_dout[5]
    tlb_cam_intf_out_din <= cat(
      mbist_cambist_run, mbist_cambist_shift, mbist_dis_clr_ubit, mbist_demap_type,
      mbist_init_to_zero, mbist_stb_cam_en_pre, mbist_ptag_data, mbist_dtb_cam_en_pre,
      mbist_dtb_demap_en, mbist_itb_demap_en, mbist_itb_cam_en_pre, mbist_repl_write
    )
    mbi_repl_write <= tlb_cam_intf_out_dout[0]
    mbi_itb_cam_en_pre <= tlb_cam_intf_out_dout[1]
    mbi_itb_demap_en <= tlb_cam_intf_out_dout[2]
    mbi_dtb_demap_en <= tlb_cam_intf_out_dout[3]
    mbi_dtb_cam_en_pre <= tlb_cam_intf_out_dout[4]
    mbi_ptag_data <= tlb_cam_intf_out_dout[5]
    mbi_scm_cam_en_pre <= tlb_cam_intf_out_dout[6]
    mbi_init_to_zero <= tlb_cam_intf_out_dout[7]
    mbi_demap_type <= tlb_cam_intf_out_dout[9..8]
    mbi_dis_clr_ubit <= tlb_cam_intf_out_dout[10]
    mbi_cambist_shift <= tlb_cam_intf_out_dout[11]
    mbi_cambist_run <= tlb_cam_intf_out_dout[12]
    cntl_reg_din <= cat(cntl_in_34_19, cat(cntl_in_11_3, cntl_in_2_0))
    ctest_out <= ctest_reg_dout
    cseq_out <= cseq_reg_dout
    array_sel_out <= array_sel_reg_dout
    cmp_sel_out <= cmp_sel_reg_dout
    done_delay <= done_delay_reg_dout
    fail_reg_din <= cat(
      dca_fail, dta_fail, dva_fail, lru_fail, dtb_fail, stb_cam_fail, stb_ram_fail, cpq_fail,
      ict_fail, icd_fail, itb_fail, icv_fail, cbist_itlb_fail, cbist_dtlb_fail, cbist_stb_fail
    )
    cbist_stb_cam_fail_sticky <= fail_reg_dout[0]
    cbist_dtlb_cam_fail_sticky <= fail_reg_dout[1]
    cbist_itlb_cam_fail_sticky <= fail_reg_dout[2]
    ftu_mbi_icv_fail_sticky <= fail_reg_dout[3]
    ftu_mbi_itb_fail_sticky <= fail_reg_dout[4]
    ftu_mbi_icd_fail_sticky <= fail_reg_dout[5]
    ftu_mbi_ict_fail_sticky <= fail_reg_dout[6]
    lsu_mbi_cpq_fail_sticky <= fail_reg_dout[7]
    lsu_mbi_stb_ram_fail_sticky <= fail_reg_dout[8]
    lsu_mbi_stb_cam_fail_sticky <= fail_reg_dout[9]
    lsu_mbi_dtb_fail_sticky <= fail_reg_dout[10]
    lsu_mbi_lru_fail_sticky <= fail_reg_dout[11]
    lsu_mbi_dva_fail_sticky <= fail_reg_dout[12]
    lsu_mbi_dta_fail_sticky <= fail_reg_dout[13]
    lsu_mbi_dca_fail_sticky <= fail_reg_dout[14]
    mb_cmpsel_out <= out_cmp_sel_reg_dout
    mb_write_data_out <= out_data_mb_arrays_reg_dout
    mb_addr_out <= out_addr_mb_arrays_reg_dout
    out_wr_mb_arrays_reg_din <= cat(
      mb_array_01_wr, mb_array_02_wr, mb_array_03_wr, mb_array_04_wr, mb_array_05_wr, mb_array_06_wr,
      mb_array_07_wr, mb_array_08_wr, mb_array_09_wr, mb_array_10_wr, mb_array_11_wr, mb_array_12_wr
    )
    mb_array_12_wr_out <= out_wr_mb_arrays_reg_dout[0]
    mb_array_11_wr_out <= out_wr_mb_arrays_reg_dout[1]
    mb_array_10_wr_out <= out_wr_mb_arrays_reg_dout[2]
    mb_array_09_wr_out <= out_wr_mb_arrays_reg_dout[3]
    mb_array_08_wr_out <= out_wr_mb_arrays_reg_dout[4]
    mb_array_07_wr_out <= out_wr_mb_arrays_reg_dout[5]
    mb_array_06_wr_out <= out_wr_mb_arrays_reg_dout[6]
    mb_array_05_wr_out <= out_wr_mb_arrays_reg_dout[7]
    mb_array_04_wr_out <= out_wr_mb_arrays_reg_dout[8]
    mb_array_03_wr_out <= out_wr_mb_arrays_reg_dout[9]
    mb_array_02_wr_out <= out_wr_mb_arrays_reg_dout[10]
    mb_array_01_wr_out <= out_wr_mb_arrays_reg_dout[11]
    out_rd_mb_arrays_reg_din <= cat(
      mb_array_01_rd, mb_array_02_rd, mb_array_03_rd, mb_array_04_rd, mb_array_05_rd, mb_array_06_rd,
      mb_array_07_rd, mb_array_08_rd, mb_array_09_rd, mb_array_10_rd, mb_array_11_rd, mb_array_12_rd
    )
    mb_array_12_rd_out <= out_rd_mb_arrays_reg_dout[0]
    mb_array_11_rd_out <= out_rd_mb_arrays_reg_dout[1]
    mb_array_10_rd_out <= out_rd_mb_arrays_reg_dout[2]
    mb_array_09_rd_out <= out_rd_mb_arrays_reg_dout[3]
    mb_array_08_rd_out <= out_rd_mb_arrays_reg_dout[4]
    mb_array_07_rd_out <= out_rd_mb_arrays_reg_dout[5]
    mb_array_06_rd_out <= out_rd_mb_arrays_reg_dout[6]
    mb_array_05_rd_out <= out_rd_mb_arrays_reg_dout[7]
    mb_array_04_rd_out <= out_rd_mb_arrays_reg_dout[8]
    mb_array_03_rd_out <= out_rd_mb_arrays_reg_dout[9]
    mb_array_02_rd_out <= out_rd_mb_arrays_reg_dout[10]
    mb_array_01_rd_out <= out_rd_mb_arrays_reg_dout[11]
    merged_fail_din <= cat(mb1_mb0_fail, mb2_mb0_fail, mb_fail_merged)
    mb0_mbist_fail <= merged_fail_dout[0]
    mb2_fail <= merged_fail_dout[1]
    mb1_fail <= merged_fail_dout[2]
    merged_done_din <= cat(mb1_mb0_done, mb2_mb0_done, mb_done_merged)
    mb0_done <= merged_done_dout[0]
    mb2_done <= merged_done_dout[1]
    mb1_done <= merged_done_dout[2]
    config_in_1_1 <= config_out[0]
    config_in <= cat(config_in_1_1, start)
    cntl_in_2_0 <= mux(reset_engine, lit(0, width: 3), mux(((~run3) | cambist), cntl_rw, next_rw))
    _cntl_in_11_3_116 = ((sel_nextaddr_reset.replicate(9) & start_addr) | (sel_nextaddr_restart.replicate(9) & restart_addr))
    cntl_in_11_3 <= ((_cntl_in_11_3_116 | (sel_nextaddr_incred.replicate(9) & incred_addr)) | (sel_nextaddr_same.replicate(9) & cntl_addr))
    cntl_in_34_19 <= mux(reset_engine, lit(0, width: 16), mux(((~run3) | cambist), cntl_algr, next_algr))
    cntl_in <= cat(cntl_in_34_19, lit(0, width: 7), cntl_in_11_3, cntl_in_2_0)
    cntl_out_11_0 <= cntl_reg_dout[11..0]
    cntl_out_34_19 <= cntl_reg_dout[27..12]
    cntl_out <= cat(cntl_out_34_19, lit(0, width: 7), cntl_out_11_0)
  end
end

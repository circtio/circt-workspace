# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_asi_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_asi_ctl.v:35 (fixed configuration)
class MmuAsiCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_asi_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :htc_itlb_clken, width: 8
  input :htc_dtlb_clken, width: 8
  input :lsu_asi_clken
  input :lsu_mmu_pmen
  input :tlu_tag_access_tid_0_b, width: 2
  input :tlu_i_tag_access_0_b
  input :tlu_d_tag_access_0_b
  input :tlu_tag_access_tid_1_b, width: 2
  input :tlu_i_tag_access_1_b
  input :tlu_d_tag_access_1_b
  input :mbi_mra0_write_en
  input :mbi_mra1_write_en
  input :mbi_scp0_write_en
  input :mbi_scp1_write_en
  input :mbi_addr, width: 5
  input :mbi_run
  input :mbi_wdata, width: 8
  input :mbi_mra0_read_en
  input :mbi_mra1_read_en
  input :mbi_scp0_read_en
  input :mbi_scp1_read_en
  input :mbi_mmu_cmpsel, width: 2
  input :mbd_compare
  input :error_inject_enable
  input :error_inject_mrau
  input :error_inject_scau
  input :error_inject_mask, width: 8
  input :lsu_rngf_cdbus, width: 65
  input :tlu_iht_request, width: 8
  input :tlu_dht_request, width: 8
  input :tlu_release_tte, width: 8
  input :tlu_ceter_pscce, width: 8
  input :scp0_data, width: 64
  input :scp1_data, width: 64
  input :scp0_ecc, width: 8
  input :scp1_ecc, width: 8
  input :sel_scac
  input :sel_scau
  input :ase_mra_rd_data, width: 64
  input :mel0_parity, width: 2
  input :mel1_parity, width: 2
  input :mel0_parity_err
  input :mel1_parity_err
  input :asd0_asi_rd_data, width: 64
  input :asd1_asi_rd_data, width: 64
  input :asd0_dtte_tag, width: 48
  input :asd1_dtte_tag, width: 48
  input :asd0_dtte_data, width: 55
  input :asd1_dtte_data, width: 55
  input :asd0_itte_index, width: 7
  input :asd1_itte_index, width: 7
  input :asd0_asi_zero_context
  input :asd1_asi_zero_context
  input :htd_tsbptr, width: 36
  input :htc_mra_addr_in, width: 5
  input :htc_mra_rd_en, width: 2
  input :htc_wr_itlb_data_in, width: 8
  input :htc_wr_dtlb_data_in, width: 8
  input :mmu_i_unauth_access, width: 8
  input :mmu_i_tsb_miss, width: 8
  input :mmu_d_tsb_miss, width: 8
  input :mmu_i_tte_outofrange, width: 8
  input :mmu_d_tte_outofrange, width: 8
  input :mmu_i_eccerr, width: 8
  input :mmu_d_eccerr, width: 8
  output :scan_out
  output :wmr_scan_out
  output :asi_error_scau
  output :asi_error_mrau
  output :asi_error_mask, width: 8
  output :asi_scp_addr, width: 5
  output :asi_scp_wr_en, width: 2
  output :asi_scp_rd_en, width: 2
  output :asi_rd_scp0
  output :asi_mra_rd_addr_0, width: 5
  output :asi_mra_rd_addr_1, width: 5
  output :asi_mra_rd_en, width: 2
  output :asi_mra_wr_addr, width: 5
  output :asi_mra_wr_en, width: 2
  output :asi_mra_rd_en_last, width: 2
  output :asi_rd_tsb_cfg_0_2
  output :asi_rd_tsb_cfg_1_3
  output :asi_rd_tsb_ptr_
  output :asi_rd_real_range
  output :asi_rd_physical_offset
  output :asi_sel_mra_0_in
  output :asi_mra_wr_en_next
  output :asi_rd_immu_tag_target, width: 8
  output :asi_rd_immu_tag_access, width: 8
  output :asi_rd_dmmu_tag_target, width: 8
  output :asi_rd_dmmu_tag_access, width: 8
  output :asi_rd_i_access_target, width: 2
  output :asi_rd_d_access_target, width: 2
  output :asi_rd_access_target, width: 2
  output :asi_rd_itte_tag, width: 8
  output :asi_rd_itte_data, width: 8
  output :asi_rd_dtte, width: 7
  output :asi_wr_immu_tag_access, width: 8
  output :asi_wr_itlb_data_in, width: 8
  output :asi_wr_itlb_data_access, width: 8
  output :asi_wr_immu_demap, width: 8
  output :asi_wr_immu_demap_p, width: 8
  output :asi_wr_immu_demap_n, width: 8
  output :asi_wr_dmmu_tag_access, width: 8
  output :asi_wr_dtlb_data_in, width: 8
  output :asi_wr_dtlb_data_access, width: 8
  output :asi_wr_partition_id, width: 8
  output :asi_wr_dmmu_demap, width: 8
  output :asi_wr_dmmu_demap_p, width: 8
  output :asi_wr_dmmu_demap_s_n, width: 8
  output :asi_dmmu_demap_s
  output :asi_wr_p_context_0, width: 8
  output :asi_p_context_0_en, width: 2
  output :asi_tag_access_sel, width: 3
  output :asi_tsb_ptr_req_valid
  output :asi_tsb_ptr_req, width: 3
  output :asi_tsb_ptr_number, width: 2
  output :asi_tsb_hwtw_enable_0, width: 2
  output :asi_tsb_hwtw_enable_1, width: 2
  output :asi_data_in_real
  output :asi_seg_wr_data, width: 64
  output :asi_wr_data, width: 64
  output :asi_mra_wr_data, width: 64
  output :asi_mra_req_grant
  output :asi_demap_r_bit
  output :asi_rd_data, width: 64
  output :asi_hwtw_config_0, width: 2
  output :asi_hwtw_config_1, width: 2
  output :asi_hwtw_config_2, width: 2
  output :asi_hwtw_config_3, width: 2
  output :asi_hwtw_config_4, width: 2
  output :asi_hwtw_config_5, width: 2
  output :asi_hwtw_config_6, width: 2
  output :asi_hwtw_config_7, width: 2
  output :asi_sel_en
  output :asi_i_tag_access_en, width: 8
  output :asi_d_tag_access_en, width: 8
  output :asi_i_data_in_en, width: 8
  output :asi_d_data_in_en, width: 8
  output :asi_mbist_wdata, width: 8
  output :asi_ase_compare_data, width: 8
  output :asi_compare_data, width: 8
  output :asi_mbd_scp_data, width: 32
  output :asi_mbd_sel_scp
  output :asi_mbist_ecc_in, width: 8
  output :asi_mbist_ecc, width: 2
  output :asi_mbist_run
  output :asi_ecc_cmpsel_in
  output :asi_ase_cmpsel_in, width: 2
  output :mmu_asi_data, width: 65
  output :mmu_asi_read
  output :mmu_write_itlb, width: 8
  output :mmu_dtlb_reload_stall
  output :mmu_dtlb_reload
  output :mmu_hw_tw_enable, width: 8
  output :mmu_asi_cecc
  output :mmu_asi_uecc
  output :mmu_asi_tid, width: 3
  output :mmu_asi_index, width: 3
  output :mmu_asi_mra_not_sca
  output :mmu_dae_req
  output :mmu_dae_tid, width: 3
  output :mmu_reload_done, width: 8
  output :mmu_index, width: 7
  output :mmu_mbi_mra0_fail
  output :mmu_mbi_mra1_fail
  output :mmu_mbi_scp0_fail
  output :mmu_mbi_scp1_fail

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :stg1_en_in
  wire :stg1_en_lat_scanin
  wire :stg1_en_lat_scanout
  wire :stg1_en
  wire :stg2_en_in
  wire :stg2_en
  wire :mbist_run
  wire :stg2_en_lat_scanin
  wire :stg2_en_lat_scanout
  wire :pstg2_en
  wire :prd_itte, width: 8
  wire :prd_dtte, width: 8
  wire :rd_dtte_hwtw, width: 8
  wire :stg3_en_lat_scanin
  wire :stg3_en_lat_scanout
  wire :stg3_en
  wire :stg4_en_lat_scanin
  wire :stg4_en_lat_scanout
  wire :stg4_en
  wire :stg1_4_en
  wire :l1clk_pm1
  wire :pm2_en
  wire :l1clk_pm2
  wire :mbist_run_lat_scanin
  wire :mbist_run_lat_scanout
  wire :mra0_wr_en_lat_scanin
  wire :mra0_wr_en_lat_scanout
  wire :mbist_mra0_wr_en
  wire :mra1_wr_en_lat_scanin
  wire :mra1_wr_en_lat_scanout
  wire :mbist_mra1_wr_en
  wire :scp0_wr_en_lat_scanin
  wire :scp0_wr_en_lat_scanout
  wire :mbist_scp0_wr_en
  wire :scp1_wr_en_lat_scanin
  wire :scp1_wr_en_lat_scanout
  wire :mbist_scp1_wr_en
  wire :mbist_addr_lat_scanin
  wire :mbist_addr_lat_scanout
  wire :mbist_addr, width: 5
  wire :mbist_wdata_lat_scanin
  wire :mbist_wdata_lat_scanout
  wire :mbist_wdata, width: 8
  wire :mra0_rd_en_lat_scanin
  wire :mra0_rd_en_lat_scanout
  wire :mbist_mra0_rd_en
  wire :mra1_rd_en_lat_scanin
  wire :mra1_rd_en_lat_scanout
  wire :mbist_mra1_rd_en
  wire :scp0_rd_en_lat_scanin
  wire :scp0_rd_en_lat_scanout
  wire :mbist_scp0_rd_en
  wire :scp1_rd_en_lat_scanin
  wire :scp1_rd_en_lat_scanout
  wire :mbist_scp1_rd_en
  wire :mbist_cmpsel_lat_scanin
  wire :mbist_cmpsel_lat_scanout
  wire :mbist_cmpsel, width: 2
  wire :mbist_wr_data, width: 64
  wire :mbist_wdata_2, width: 8
  wire :mra0_wr_en_2_lat_scanin
  wire :mra0_wr_en_2_lat_scanout
  wire :mbist_mra0_wr_en_2
  wire :mra1_wr_en_2_lat_scanin
  wire :mra1_wr_en_2_lat_scanout
  wire :mbist_mra1_wr_en_2
  wire :mra0_rd_en_2_lat_scanin
  wire :mra0_rd_en_2_lat_scanout
  wire :mbist_mra0_rd_en_2
  wire :mra1_rd_en_2_lat_scanin
  wire :mra1_rd_en_2_lat_scanout
  wire :mbist_mra1_rd_en_2
  wire :scp0_rd_en_2_lat_scanin
  wire :scp0_rd_en_2_lat_scanout
  wire :mbist_scp0_rd_en_2
  wire :scp1_rd_en_2_lat_scanin
  wire :scp1_rd_en_2_lat_scanout
  wire :mbist_scp1_rd_en_2
  wire :mbist_addr_2_lat_scanin
  wire :mbist_addr_2_lat_scanout
  wire :mbist_addr_2, width: 5
  wire :mbist_cmpsel_2_lat_scanin
  wire :mbist_cmpsel_2_lat_scanout
  wire :mbist_cmpsel_2, width: 2
  wire :mbist_compare_data_lat_scanin
  wire :mbist_compare_data_lat_scanout
  wire :compare_data_in, width: 8
  wire :mbist_wdata_3, width: 8
  wire :compare_data, width: 8
  wire :mbist_mra_rd_en_3
  wire :mbist_mra0_rd_en_3
  wire :mbist_mra1_rd_en_3
  wire :mbist_scp0_0_rd_en
  wire :mbist_scp0_1_rd_en
  wire :mbist_scp0_2_rd_en
  wire :mbist_scp1_0_rd_en
  wire :mbist_scp1_1_rd_en
  wire :mbist_scp1_2_rd_en
  wire :mra0_rd_en_3_lat_scanin
  wire :mra0_rd_en_3_lat_scanout
  wire :mra1_rd_en_3_lat_scanin
  wire :mra1_rd_en_3_lat_scanout
  wire :scp0_rd_en_3_lat_scanin
  wire :scp0_rd_en_3_lat_scanout
  wire :mbist_scp0_rd_en_3
  wire :scp1_rd_en_3_lat_scanin
  wire :scp1_rd_en_3_lat_scanout
  wire :mbist_scp1_rd_en_3
  wire :mra0_rd_en_4_lat_scanin
  wire :mra0_rd_en_4_lat_scanout
  wire :mbist_mra0_rd_en_4
  wire :mra1_rd_en_4_lat_scanin
  wire :mra1_rd_en_4_lat_scanout
  wire :mbist_mra1_rd_en_4
  wire :mra0_fail_in
  wire :mra1_fail_in
  wire :scp0_fail_in
  wire :scp1_fail_in
  wire :mra0_fail_lat_scanin
  wire :mra0_fail_lat_scanout
  wire :mra0_fail
  wire :mra1_fail_lat_scanin
  wire :mra1_fail_lat_scanout
  wire :mra1_fail
  wire :scp0_fail_lat_scanin
  wire :scp0_fail_lat_scanout
  wire :scp0_fail
  wire :scp1_fail_lat_scanin
  wire :scp1_fail_lat_scanout
  wire :scp1_fail
  wire :hwtw_config_0_in, width: 2
  wire :wr_hwtw_config_dec, width: 8
  wire :data_1, width: 64
  wire :hwtw_config_0, width: 2
  wire :hwtw_config_1_in, width: 2
  wire :hwtw_config_1, width: 2
  wire :hwtw_config_2_in, width: 2
  wire :hwtw_config_2, width: 2
  wire :hwtw_config_3_in, width: 2
  wire :hwtw_config_3, width: 2
  wire :hwtw_config_4_in, width: 2
  wire :hwtw_config_4, width: 2
  wire :hwtw_config_5_in, width: 2
  wire :hwtw_config_5, width: 2
  wire :hwtw_config_6_in, width: 2
  wire :hwtw_config_6, width: 2
  wire :hwtw_config_7_in, width: 2
  wire :hwtw_config_7, width: 2
  wire :hwtw_config_0_lat_wmr_scanin
  wire :hwtw_config_0_lat_wmr_scanout
  wire :hwtw_config_1_lat_wmr_scanin
  wire :hwtw_config_1_lat_wmr_scanout
  wire :hwtw_config_2_lat_wmr_scanin
  wire :hwtw_config_2_lat_wmr_scanout
  wire :hwtw_config_3_lat_wmr_scanin
  wire :hwtw_config_3_lat_wmr_scanout
  wire :hwtw_config_4_lat_wmr_scanin
  wire :hwtw_config_4_lat_wmr_scanout
  wire :hwtw_config_5_lat_wmr_scanin
  wire :hwtw_config_5_lat_wmr_scanout
  wire :hwtw_config_6_lat_wmr_scanin
  wire :hwtw_config_6_lat_wmr_scanout
  wire :hwtw_config_7_lat_wmr_scanin
  wire :hwtw_config_7_lat_wmr_scanout
  wire :hwtw_config_muxed, width: 64
  wire :rd_hwtw_config_dec, width: 8
  wire :data_1_in, width: 64
  wire :rng_stg1_data_scanin
  wire :rng_stg1_data_scanout
  wire :ctl_1_lat_scanin
  wire :ctl_1_lat_scanout
  wire :ctl_1
  wire :asi
  wire :scratchpad
  wire :rd_scratchpad
  wire :wr_scratchpad
  wire :mmu_context
  wire :p_context_0
  wire :wr_p_context_0
  wire :asi_50
  wire :rd_asi_50
  wire :immu_tag_target
  wire :rd_immu_tag_target
  wire :immu_tag_access
  wire :rd_immu_tag_access
  wire :wr_immu_tag_access
  wire :range_offset
  wire :rd_range_offset
  wire :real_range_0
  wire :real_range_1
  wire :real_range_2
  wire :real_range_3
  wire :physical_offset_0
  wire :physical_offset_1
  wire :physical_offset_2
  wire :physical_offset_3
  wire :asi_54
  wire :rd_asi_54
  wire :itlb_data_in
  wire :wr_itlb_data_in
  wire :z_tsb_cfg_0
  wire :z_tsb_cfg_1
  wire :z_tsb_cfg_2
  wire :z_tsb_cfg_3
  wire :nz_tsb_cfg_0
  wire :nz_tsb_cfg_1
  wire :nz_tsb_cfg_2
  wire :nz_tsb_cfg_3
  wire :wr_z_tsb_cfg_0
  wire :wr_z_tsb_cfg_1
  wire :wr_z_tsb_cfg_2
  wire :wr_z_tsb_cfg_3
  wire :wr_nz_tsb_cfg_0
  wire :wr_nz_tsb_cfg_1
  wire :wr_nz_tsb_cfg_2
  wire :wr_nz_tsb_cfg_3
  wire :itsb_ptr_0
  wire :itsb_ptr_1
  wire :itsb_ptr_2
  wire :itsb_ptr_3
  wire :dtsb_ptr_0
  wire :dtsb_ptr_1
  wire :dtsb_ptr_2
  wire :dtsb_ptr_3
  wire :asi_2
  wire :ctl_2
  wire :data_2, width: 64
  wire :asi_54_2
  wire :t_p_c_2
  wire :t_p_s_2
  wire :rd_t_p_c_2
  wire :wr_t_p_c_2
  wire :rd_t_p_s_2
  wire :legal_data_in_page_size
  wire :wr_itlb_data_in_2
  wire :wr_dtlb_data_in_2
  wire :wr_itlb_data_access_2
  wire :wr_dtlb_data_access_2
  wire :clear_data_in_write_, width: 8
  wire :wr_tid_dec, width: 8
  wire :legal_tsb_cfg_page_size
  wire :fast_dtsb_ptr
  wire :itsb_ptr
  wire :dtsb_ptr
  wire :rd_tsb_ptr_1
  wire :mra_diag
  wire :rd_mra_parity
  wire :itlb_data_access
  wire :rd_itlb_data_access
  wire :wr_itlb_data_access
  wire :itlb_tag_read
  wire :rd_itlb_tag_read
  wire :immu_demap
  wire :legal_i_demap
  wire :wr_immu_demap
  wire :dmmu_demap
  wire :legal_d_demap
  wire :wr_dmmu_demap
  wire :asi_58
  wire :rd_asi_58
  wire :rd_asi_58_not_sfr
  wire :dmmu_tag_target
  wire :rd_dmmu_tag_target
  wire :dmmu_tag_access
  wire :rd_dmmu_tag_access
  wire :wr_dmmu_tag_access
  wire :hwtwconfig
  wire :partition_id
  wire :wr_partition_id
  wire :sca_diag
  wire :rd_sca_ecc
  wire :rd_sca_data
  wire :dtlb_data_in
  wire :wr_dtlb_data_in
  wire :dtlb_data_access
  wire :rd_dtlb_data_access
  wire :wr_dtlb_data_access
  wire :dtlb_tag_read
  wire :rd_dtlb_tag_read
  wire :mmu_asi_rd_1
  wire :scp_addr, width: 5
  wire :wr_scratchpad_2
  wire :scp_rd_en_2, width: 2
  wire :rd_scratchpad_2
  wire :scp_wr_en, width: 2
  wire :rd_sca_data_en_2, width: 2
  wire :rd_sca_data_2
  wire :rd_sca_ecc_en_2, width: 2
  wire :rd_sca_ecc_2
  wire :scp_ctl_lat_scanin
  wire :scp_ctl_lat_scanout
  wire :rd_scratchpad_3
  wire :rd_scratchpad_4_in
  wire :check_ecc
  wire :rd_scratchpad_4_lat_scanin
  wire :rd_scratchpad_4_lat_scanout
  wire :rd_scratchpad_4
  wire :scp_rden, width: 2
  wire :mra_rd_en_1, width: 2
  wire :mra_rd_addr, width: 5
  wire :mra_rd_addr0, width: 5
  wire :mra_rd_addr1, width: 5
  wire :mra_addr_sel_rd, width: 2
  wire :mra_avail, width: 2
  wire :mra_addr_sel_hw_tw, width: 2
  wire :req_grant_in
  wire :req_grant_lat_scanin
  wire :req_grant_lat_scanout
  wire :req_grant
  wire :mra_rd_addr_1, width: 5
  wire :mra_rd_addr_0, width: 5
  wire :zero_context
  wire :tsb_ptr_addr
  wire :mra_addr_1, width: 5
  wire :mra_addr_lat_scanin
  wire :mra_addr_lat_scanout
  wire :mra_addr_2, width: 5
  wire :mra_addr_3, width: 5
  wire :mra_addr_4, width: 5
  wire :mra_rd_en, width: 2
  wire :mra_to_r3_in_in, width: 2
  wire :mra_to_r3_in, width: 2
  wire :pmra_to_r3_in, width: 2
  wire :mra_rd_en_lat_scanin
  wire :mra_rd_en_lat_scanout
  wire :mra_rd_en_last, width: 2
  wire :pmra_to_r3, width: 2
  wire :mra_wr_en_1, width: 2
  wire :mra_wr_en_3_in, width: 2
  wire :mra_wr_en_2, width: 2
  wire :mra_sel_tsb_cfg_2
  wire :mra_sel_tsb_cfg_0_2_2
  wire :mra_sel_tsb_cfg_1_3_2
  wire :mra_wr_en_lat_scanin
  wire :mra_wr_en_lat_scanout
  wire :mra_wr_en_3, width: 2
  wire :mra_wr_en_4_lat_scanin
  wire :mra_wr_en_4_lat_scanout
  wire :mra_wr_en_4, width: 2
  wire :mra_wr_en_out, width: 2
  wire :mra_uecc_4
  wire :mra_sel_tsb_cfg_0_2_1
  wire :mra_sel_tsb_cfg_1_3_1
  wire :mra_sel_real_range_1
  wire :mra_sel_physical_offset_1
  wire :mra_sel_lat_scanin
  wire :mra_sel_lat_scanout
  wire :mra_sel_real_range_2
  wire :mra_sel_physical_offset_2
  wire :mra_sel_tsb_cfg_0_2_3
  wire :mra_sel_tsb_cfg_1_3_3
  wire :mra_sel_real_range_3
  wire :mra_sel_physical_offset_3
  wire :rd_tsb_cfg_3
  wire :demap_context_2
  wire :rd_tid_dec, width: 8
  wire :dtlb0_tte_tag, width: 64
  wire :dtlb1_tte_tag, width: 64
  wire :scp0_ecc_bus, width: 64
  wire :scp1_ecc_bus, width: 64
  wire :mbist_scp0_0, width: 64
  wire :mbist_scp0_1, width: 64
  wire :mbist_scp0_2, width: 64
  wire :mbist_scp1_0, width: 64
  wire :mbist_scp1_1, width: 64
  wire :mbist_scp1_2, width: 64
  wire :sel_data_1
  wire :use_dtlb_window, width: 2
  wire :asd_asi_sel, width: 2
  wire :rd_hwtw_config_2
  wire :asd_asi_rd_2
  wire :asd_asi_rd_1
  wire :data_2_in, width: 64
  wire :rd_t_p_c_data, width: 64
  wire :rd_t_p_s_data, width: 64
  wire :stg2_data_lat_scanin
  wire :stg2_data_lat_scanout
  wire :stg2_ctl_lat_scanin
  wire :stg2_ctl_lat_scanout
  wire :mmu_asi_rd_2
  wire :rd_tsb_ptr_2
  wire :rd_mra_parity_2
  wire :wr_immu_tag_access_2
  wire :wr_immu_demap_2
  wire :wr_dmmu_tag_access_2
  wire :wr_dmmu_demap_2
  wire :wr_p_context_0_2
  wire :wr_partition_id_2
  wire :hwtwconfig_2
  wire :a_wr_immu_tag_access, width: 8
  wire :a_wr_itlb_data_in, width: 8
  wire :a_wr_itlb_data_access, width: 8
  wire :a_wr_immu_demap, width: 8
  wire :a_wr_dmmu_tag_access, width: 8
  wire :a_wr_dtlb_data_in, width: 8
  wire :a_wr_dtlb_data_access, width: 8
  wire :a_wr_dmmu_demap, width: 8
  wire :suppress_write_2
  wire :dae_req_lat_scanin
  wire :dae_req_lat_scanout
  wire :suppress_write_3
  wire :data_3, width: 65
  wire :check_ecc_in
  wire :check_ecc_lat_scanin
  wire :check_ecc_lat_scanout
  wire :pmra_to_r4_in, width: 2
  wire :pmra_to_r4_lat_scanin
  wire :pmra_to_r4_lat_scanout
  wire :pmra_to_r4, width: 2
  wire :cecc_4
  wire :uecc_4
  wire :tid_4_lat_scanin
  wire :tid_4_lat_scanout
  wire :tid_4, width: 3
  wire :sca_index_lat_scanin
  wire :sca_index_lat_scanout
  wire :sca_index, width: 3
  wire :rngf_cdbus_2, width: 65
  wire :mra_data, width: 65
  wire :mra_tsb_cfg, width: 65
  wire :tsb_hwtw_en_3
  wire :mra_parity, width: 65
  wire :dtlb0_tte_data, width: 65
  wire :dtlb1_tte_data, width: 65
  wire :tsb_ptr_data, width: 65
  wire :mra_to_r3
  wire :mra_not_tsb_cfg
  wire :rd_mra_parity_3
  wire :rd_tsb_ptr_3
  wire :mra_sel_tsb_cfg
  wire :sel_cdbus_2
  wire :data_3_in, width: 65
  wire :rng_stg3_scanin
  wire :rng_stg3_scanout
  wire :ctl_3
  wire :stg3_ctl_lat_scanin
  wire :stg3_ctl_lat_scanout
  wire :mmu_asi_rd_3
  wire :asi_read_lat_scanin
  wire :asi_read_lat_scanout
  wire :asi_read_in
  wire :asi_read
  wire :dtlb_window_used
  wire :dtlb_window_used_last
  wire :idata_in_data_access
  wire :ddata_in_data_access
  wire :rd_itte_in, width: 8
  wire :rd_itte, width: 8
  wire :rd_dtte_in, width: 8
  wire :wrote_dtlb_in, width: 8
  wire :sel_rd_dtte_hwtw_in
  wire :rd_dtte_hwtw_in, width: 8
  wire :rd_tte_lat_scanin
  wire :rd_tte_lat_scanout
  wire :sel_rd_dtte_hwtw
  wire :idata_in_data_access_2_lat_scanin
  wire :idata_in_data_access_2_lat_scanout
  wire :idata_in_data_access_2
  wire :rd_dtte, width: 8
  wire :dtlb_window, width: 2
  wire :rd_itte_last_in, width: 8
  wire :rd_itte_last_last_in, width: 8
  wire :rd_itte_last, width: 8
  wire :rd_itte_data_in, width: 8
  wire :rd_itte_last_last, width: 8
  wire :rd_itte_tag_in, width: 8
  wire :rd_itte_data, width: 8
  wire :rd_itte_lat_scanin
  wire :rd_itte_lat_scanout
  wire :prd_itte_last, width: 8
  wire :rd_itte_tag, width: 8
  wire :dtlb_window_used_last_lat_scanin
  wire :dtlb_window_used_last_lat_scanout
  wire :wrote_dtlb_tg1_lat_scanin
  wire :wrote_dtlb_tg1_lat_scanout
  wire :wrote_dtlb, width: 8
  wire :wrote_dtlb_tg0_lat_scanin
  wire :wrote_dtlb_tg0_lat_scanout
  wire :reload_done_in, width: 8
  wire :reload_done_tg1_lat_scanin
  wire :reload_done_tg1_lat_scanout
  wire :reload_done, width: 8
  wire :reload_done_tg0_lat_scanin
  wire :reload_done_tg0_lat_scanout
  wire :dtlb_reload_stall_in
  wire :dtlb_reload
  wire :dtlb_reload_stall_lat_scanin
  wire :dtlb_reload_stall_lat_scanout
  wire :dtlb_reload_stall
  wire :dtlb_reload_in
  wire :dtlb_reload_lat_scanin
  wire :dtlb_reload_lat_scanout
  wire :wr_tsb_cfg_enc, width: 4
  wire :wr_tsb_cfg_lat_scanin
  wire :wr_tsb_cfg_lat_scanout
  wire :wr_tsb_cfg_enc_2, width: 4
  wire :wr_tsb_cfg_enc_3, width: 4
  wire :wr_tsb_cfg_enc_4, width: 4
  wire :wr_z_tsb_cfg_3_4
  wire :wr_z_tsb_cfg_2_4
  wire :wr_z_tsb_cfg_1_4
  wire :wr_z_tsb_cfg_0_4
  wire :wr_nz_tsb_cfg_3_4
  wire :wr_nz_tsb_cfg_2_4
  wire :wr_nz_tsb_cfg_1_4
  wire :wr_nz_tsb_cfg_0_4
  wire :tid_dec_4, width: 8
  wire :t7_e_z_in, width: 4
  wire :t7_e_z, width: 4
  wire :t7_e_nz_in, width: 4
  wire :t7_e_nz, width: 4
  wire :t6_e_z_in, width: 4
  wire :t6_e_z, width: 4
  wire :t6_e_nz_in, width: 4
  wire :t6_e_nz, width: 4
  wire :t5_e_z_in, width: 4
  wire :t5_e_z, width: 4
  wire :t5_e_nz_in, width: 4
  wire :t5_e_nz, width: 4
  wire :t4_e_z_in, width: 4
  wire :t4_e_z, width: 4
  wire :t4_e_nz_in, width: 4
  wire :t4_e_nz, width: 4
  wire :t3_e_z_in, width: 4
  wire :t3_e_z, width: 4
  wire :t3_e_nz_in, width: 4
  wire :t3_e_nz, width: 4
  wire :t2_e_z_in, width: 4
  wire :t2_e_z, width: 4
  wire :t2_e_nz_in, width: 4
  wire :t2_e_nz, width: 4
  wire :t1_e_z_in, width: 4
  wire :t1_e_z, width: 4
  wire :t1_e_nz_in, width: 4
  wire :t1_e_nz, width: 4
  wire :t0_e_z_in, width: 4
  wire :t0_e_z, width: 4
  wire :t0_e_nz_in, width: 4
  wire :t0_e_nz, width: 4
  wire :hw_tw_e_lat_wmr_scanin
  wire :hw_tw_e_lat_wmr_scanout
  wire :hwtw_enables, width: 8
  wire :tsb_hwtw_en_1
  wire :tsb_hwtw_en_lat_scanin
  wire :tsb_hwtw_en_lat_scanout
  wire :tsb_hwtw_en_2
  wire :htc_mra_addr_lat_scanin
  wire :htc_mra_addr_lat_scanout
  wire :htc_mra_addr, width: 5
  wire :htc_tid_dec, width: 4
  wire :htc_enables_1_2, width: 8
  wire :htc_enables_0_2, width: 8
  wire :htc_sel_tsb_cfg, width: 4
  wire :htc_hwtw_en_1_2, width: 2
  wire :htc_hwtw_en_0_2, width: 2
  wire :index_in, width: 7
  wire :data_access_index_lat_scanin
  wire :data_access_index_lat_scanout
  wire :error_inject_lat_scanin
  wire :error_inject_lat_scanout
  wire :error_enable
  wire :error_scau
  wire :error_mrau
  wire :error_mask, width: 8
  wire :tag_access_tid_0_lat_scanin
  wire :tag_access_tid_0_lat_scanout
  wire :tag_access_tid_0, width: 2
  wire :i_tag_access_0_lat_scanin
  wire :i_tag_access_0_lat_scanout
  wire :i_tag_access_0
  wire :d_tag_access_0_lat_scanin
  wire :d_tag_access_0_lat_scanout
  wire :d_tag_access_0
  wire :tag_access_tid_1_lat_scanin
  wire :tag_access_tid_1_lat_scanout
  wire :tag_access_tid_1, width: 2
  wire :i_tag_access_1_lat_scanin
  wire :i_tag_access_1_lat_scanout
  wire :i_tag_access_1
  wire :d_tag_access_1_lat_scanin
  wire :d_tag_access_1_lat_scanout
  wire :d_tag_access_1
  wire :i_tag_access_exc, width: 8
  wire :d_tag_access_exc, width: 8
  wire :write_stp, width: 8
  wire :stp_in, width: 8
  wire :stp, width: 8
  wire :stp_lat_scanin
  wire :stp_lat_scanout
  wire :set_htp, width: 8
  wire :clr_htp, width: 8
  wire :htp_in, width: 8
  wire :htp, width: 8
  wire :htp_lat_scanin
  wire :htp_lat_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :free_clken_l1en
  wire :mbist_addr_lat_dout, width: 5
  wire :mbist_wdata_lat_dout, width: 8
  wire :mbist_cmpsel_lat_dout, width: 2
  wire :mbist_addr_2_lat_dout, width: 5
  wire :mbist_cmpsel_2_lat_dout, width: 2
  wire :mbist_compare_data_lat_din, width: 24
  wire :mbist_compare_data_lat_dout, width: 24
  wire :hwtw_config_0_lat_dout, width: 2
  wire :hwtw_config_1_lat_dout, width: 2
  wire :hwtw_config_2_lat_dout, width: 2
  wire :hwtw_config_3_lat_dout, width: 2
  wire :hwtw_config_4_lat_dout, width: 2
  wire :hwtw_config_5_lat_dout, width: 2
  wire :hwtw_config_6_lat_dout, width: 2
  wire :hwtw_config_7_lat_dout, width: 2
  wire :rng_stg1_data_dout, width: 64
  wire :ctl_1_lat_din
  wire :scp_ctl_lat_din, width: 5
  wire :scp_ctl_lat_dout, width: 5
  wire :mra_addr_lat_din, width: 15
  wire :mra_addr_lat_dout, width: 15
  wire :mra_rd_en_lat_din, width: 6
  wire :mra_rd_en_lat_dout, width: 6
  wire :mra_wr_en_lat_din, width: 4
  wire :mra_wr_en_lat_dout, width: 4
  wire :mra_wr_en_4_lat_dout, width: 2
  wire :mra_sel_lat_din, width: 8
  wire :mra_sel_lat_dout, width: 8
  wire :stg2_data_lat_dout, width: 64
  wire :stg2_ctl_lat_din, width: 16
  wire :stg2_ctl_lat_dout, width: 16
  wire :pmra_to_r4_lat_dout, width: 2
  wire :tid_4_lat_din, width: 3
  wire :tid_4_lat_dout, width: 3
  wire :sca_index_lat_din, width: 3
  wire :sca_index_lat_dout, width: 3
  wire :rng_stg3_dout, width: 65
  wire :stg3_ctl_lat_din, width: 3
  wire :stg3_ctl_lat_dout, width: 3
  wire :rd_tte_lat_din, width: 25
  wire :rd_tte_lat_dout, width: 25
  wire :rd_itte_lat_din, width: 32
  wire :rd_itte_lat_dout, width: 32
  wire :wrote_dtlb_tg1_lat_din, width: 4
  wire :wrote_dtlb_tg1_lat_dout, width: 4
  wire :wrote_dtlb_tg0_lat_din, width: 4
  wire :wrote_dtlb_tg0_lat_dout, width: 4
  wire :reload_done_tg1_lat_din, width: 4
  wire :reload_done_tg1_lat_dout, width: 4
  wire :reload_done_tg0_lat_din, width: 4
  wire :reload_done_tg0_lat_dout, width: 4
  wire :wr_tsb_cfg_lat_din, width: 12
  wire :wr_tsb_cfg_lat_dout, width: 12
  wire :hw_tw_e_lat_din, width: 64
  wire :hw_tw_e_lat_dout, width: 64
  wire :tsb_hwtw_en_lat_din, width: 2
  wire :tsb_hwtw_en_lat_dout, width: 2
  wire :htc_mra_addr_lat_din, width: 4
  wire :htc_mra_addr_lat_dout, width: 4
  wire :data_access_index_lat_dout, width: 7
  wire :error_inject_lat_din, width: 11
  wire :error_inject_lat_dout, width: 11
  wire :tag_access_tid_0_lat_dout, width: 2
  wire :tag_access_tid_1_lat_dout, width: 2
  wire :stp_lat_dout, width: 8
  wire :htp_lat_dout, width: 8
  wire :hwtw_config_muxed_1_0, width: 2
  wire :mra_rd_addr_0_0
  wire :mra_rd_addr_1_1
  wire :mra_rd_addr_2_2
  wire :mra_rd_addr_4_3, width: 2
  wire :mra_rd_addr0_0_0
  wire :mra_rd_addr0_1_1
  wire :mra_rd_addr0_4_2, width: 3
  wire :mra_rd_addr1_0_0
  wire :mra_rd_addr1_1_1
  wire :mra_rd_addr1_4_2, width: 3
  wire :mra_addr_1_0_0
  wire :mra_addr_1_1_1
  wire :mra_addr_1_4_2, width: 3
  wire :wrote_dtlb_in_0_0
  wire :wrote_dtlb_in_1_1
  wire :wrote_dtlb_in_2_2
  wire :wrote_dtlb_in_3_3
  wire :wrote_dtlb_in_4_4
  wire :wrote_dtlb_in_5_5
  wire :wrote_dtlb_in_6_6
  wire :wrote_dtlb_in_7_7
  wire :t7_e_z_in_0_0
  wire :t7_e_z_in_1_1
  wire :t7_e_z_in_2_2
  wire :t7_e_z_in_3_3
  wire :t7_e_nz_in_0_0
  wire :t7_e_nz_in_1_1
  wire :t7_e_nz_in_2_2
  wire :t7_e_nz_in_3_3
  wire :t6_e_z_in_0_0
  wire :t6_e_z_in_1_1
  wire :t6_e_z_in_2_2
  wire :t6_e_z_in_3_3
  wire :t6_e_nz_in_0_0
  wire :t6_e_nz_in_1_1
  wire :t6_e_nz_in_2_2
  wire :t6_e_nz_in_3_3
  wire :t5_e_z_in_0_0
  wire :t5_e_z_in_1_1
  wire :t5_e_z_in_2_2
  wire :t5_e_z_in_3_3
  wire :t5_e_nz_in_0_0
  wire :t5_e_nz_in_1_1
  wire :t5_e_nz_in_2_2
  wire :t5_e_nz_in_3_3
  wire :t4_e_z_in_0_0
  wire :t4_e_z_in_1_1
  wire :t4_e_z_in_2_2
  wire :t4_e_z_in_3_3
  wire :t4_e_nz_in_0_0
  wire :t4_e_nz_in_1_1
  wire :t4_e_nz_in_2_2
  wire :t4_e_nz_in_3_3
  wire :t3_e_z_in_0_0
  wire :t3_e_z_in_1_1
  wire :t3_e_z_in_2_2
  wire :t3_e_z_in_3_3
  wire :t3_e_nz_in_0_0
  wire :t3_e_nz_in_1_1
  wire :t3_e_nz_in_2_2
  wire :t3_e_nz_in_3_3
  wire :t2_e_z_in_0_0
  wire :t2_e_z_in_1_1
  wire :t2_e_z_in_2_2
  wire :t2_e_z_in_3_3
  wire :t2_e_nz_in_0_0
  wire :t2_e_nz_in_1_1
  wire :t2_e_nz_in_2_2
  wire :t2_e_nz_in_3_3
  wire :t1_e_z_in_0_0
  wire :t1_e_z_in_1_1
  wire :t1_e_z_in_2_2
  wire :t1_e_z_in_3_3
  wire :t1_e_nz_in_0_0
  wire :t1_e_nz_in_1_1
  wire :t1_e_nz_in_2_2
  wire :t1_e_nz_in_3_3
  wire :t0_e_z_in_0_0
  wire :t0_e_z_in_1_1
  wire :t0_e_z_in_2_2
  wire :t0_e_z_in_3_3
  wire :t0_e_nz_in_0_0
  wire :t0_e_nz_in_1_1
  wire :t0_e_nz_in_2_2
  wire :t0_e_nz_in_3_3
  wire :mmu_hw_tw_enable_0_0
  wire :mmu_hw_tw_enable_1_1
  wire :mmu_hw_tw_enable_2_2
  wire :mmu_hw_tw_enable_3_3
  wire :mmu_hw_tw_enable_4_4
  wire :mmu_hw_tw_enable_5_5
  wire :mmu_hw_tw_enable_6_6
  wire :mmu_hw_tw_enable_7_7
  wire :htc_mra_addr_1_0, width: 2
  wire :htc_mra_addr_4_3, width: 2

  instance :free_clken, MmuAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:free_clken, :l2clk]
  port :free_clken_l1en => [:free_clken, :l1en]
  port :pce_ov => [:free_clken, :pce_ov]
  port :stop => [:free_clken, :stop]
  port :se => [:free_clken, :se]
  port [:free_clken, :l1clk] => :l1clk

  instance :stg1_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :stg1_en_in => [:stg1_en_lat, :din]
  port :l1clk => [:stg1_en_lat, :l1clk]
  port :stg1_en_lat_scanin => [:stg1_en_lat, :scan_in]
  port :siclk => [:stg1_en_lat, :siclk]
  port :soclk => [:stg1_en_lat, :soclk]
  port [:stg1_en_lat, :dout] => :stg1_en
  port [:stg1_en_lat, :scan_out] => :stg1_en_lat_scanout

  instance :stg2_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :stg2_en_in => [:stg2_en_lat, :din]
  port :l1clk => [:stg2_en_lat, :l1clk]
  port :stg2_en_lat_scanin => [:stg2_en_lat, :scan_in]
  port :siclk => [:stg2_en_lat, :siclk]
  port :soclk => [:stg2_en_lat, :soclk]
  port [:stg2_en_lat, :dout] => :pstg2_en
  port [:stg2_en_lat, :scan_out] => :stg2_en_lat_scanout

  instance :stg3_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :stg2_en => [:stg3_en_lat, :din]
  port :l1clk => [:stg3_en_lat, :l1clk]
  port :stg3_en_lat_scanin => [:stg3_en_lat, :scan_in]
  port :siclk => [:stg3_en_lat, :siclk]
  port :soclk => [:stg3_en_lat, :soclk]
  port [:stg3_en_lat, :dout] => :stg3_en
  port [:stg3_en_lat, :scan_out] => :stg3_en_lat_scanout

  instance :stg4_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :stg3_en => [:stg4_en_lat, :din]
  port :l1clk => [:stg4_en_lat, :l1clk]
  port :stg4_en_lat_scanin => [:stg4_en_lat, :scan_in]
  port :siclk => [:stg4_en_lat, :siclk]
  port :soclk => [:stg4_en_lat, :soclk]
  port [:stg4_en_lat, :dout] => :stg4_en
  port [:stg4_en_lat, :scan_out] => :stg4_en_lat_scanout

  instance :stg1_4_clken, MmuAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:stg1_4_clken, :l2clk]
  port :stg1_4_en => [:stg1_4_clken, :l1en]
  port :pce_ov => [:stg1_4_clken, :pce_ov]
  port :stop => [:stg1_4_clken, :stop]
  port :se => [:stg1_4_clken, :se]
  port [:stg1_4_clken, :l1clk] => :l1clk_pm1

  instance :mbist_clken, MmuAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:mbist_clken, :l2clk]
  port :pm2_en => [:mbist_clken, :l1en]
  port :pce_ov => [:mbist_clken, :pce_ov]
  port :stop => [:mbist_clken, :stop]
  port :se => [:mbist_clken, :se]
  port [:mbist_clken, :l1clk] => :l1clk_pm2

  instance :mbist_run_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_run => [:mbist_run_lat, :din]
  port :l1clk => [:mbist_run_lat, :l1clk]
  port :mbist_run_lat_scanin => [:mbist_run_lat, :scan_in]
  port :siclk => [:mbist_run_lat, :siclk]
  port :soclk => [:mbist_run_lat, :soclk]
  port [:mbist_run_lat, :dout] => :mbist_run
  port [:mbist_run_lat, :scan_out] => :mbist_run_lat_scanout

  instance :mra0_wr_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_mra0_write_en => [:mra0_wr_en_lat, :din]
  port :l1clk_pm2 => [:mra0_wr_en_lat, :l1clk]
  port :mra0_wr_en_lat_scanin => [:mra0_wr_en_lat, :scan_in]
  port :siclk => [:mra0_wr_en_lat, :siclk]
  port :soclk => [:mra0_wr_en_lat, :soclk]
  port [:mra0_wr_en_lat, :dout] => :mbist_mra0_wr_en
  port [:mra0_wr_en_lat, :scan_out] => :mra0_wr_en_lat_scanout

  instance :mra1_wr_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_mra1_write_en => [:mra1_wr_en_lat, :din]
  port :l1clk_pm2 => [:mra1_wr_en_lat, :l1clk]
  port :mra1_wr_en_lat_scanin => [:mra1_wr_en_lat, :scan_in]
  port :siclk => [:mra1_wr_en_lat, :siclk]
  port :soclk => [:mra1_wr_en_lat, :soclk]
  port [:mra1_wr_en_lat, :dout] => :mbist_mra1_wr_en
  port [:mra1_wr_en_lat, :scan_out] => :mra1_wr_en_lat_scanout

  instance :scp0_wr_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_scp0_write_en => [:scp0_wr_en_lat, :din]
  port :l1clk_pm2 => [:scp0_wr_en_lat, :l1clk]
  port :scp0_wr_en_lat_scanin => [:scp0_wr_en_lat, :scan_in]
  port :siclk => [:scp0_wr_en_lat, :siclk]
  port :soclk => [:scp0_wr_en_lat, :soclk]
  port [:scp0_wr_en_lat, :dout] => :mbist_scp0_wr_en
  port [:scp0_wr_en_lat, :scan_out] => :scp0_wr_en_lat_scanout

  instance :scp1_wr_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_scp1_write_en => [:scp1_wr_en_lat, :din]
  port :l1clk_pm2 => [:scp1_wr_en_lat, :l1clk]
  port :scp1_wr_en_lat_scanin => [:scp1_wr_en_lat, :scan_in]
  port :siclk => [:scp1_wr_en_lat, :siclk]
  port :soclk => [:scp1_wr_en_lat, :soclk]
  port [:scp1_wr_en_lat, :dout] => :mbist_scp1_wr_en
  port [:scp1_wr_en_lat, :scan_out] => :scp1_wr_en_lat_scanout

  instance :mbist_addr_lat, MmuAsiCtlMsffCtlMacroWidth5
  port :mbi_addr => [:mbist_addr_lat, :din]
  port :l1clk_pm2 => [:mbist_addr_lat, :l1clk]
  port :mbist_addr_lat_scanin => [:mbist_addr_lat, :scan_in]
  port :siclk => [:mbist_addr_lat, :siclk]
  port :soclk => [:mbist_addr_lat, :soclk]
  port [:mbist_addr_lat, :dout] => :mbist_addr_lat_dout
  port [:mbist_addr_lat, :scan_out] => :mbist_addr_lat_scanout

  instance :mbist_wdata_lat, MmuAsiCtlMsffCtlMacroWidth8
  port :mbi_wdata => [:mbist_wdata_lat, :din]
  port :l1clk_pm2 => [:mbist_wdata_lat, :l1clk]
  port :mbist_wdata_lat_scanin => [:mbist_wdata_lat, :scan_in]
  port :siclk => [:mbist_wdata_lat, :siclk]
  port :soclk => [:mbist_wdata_lat, :soclk]
  port [:mbist_wdata_lat, :dout] => :mbist_wdata_lat_dout
  port [:mbist_wdata_lat, :scan_out] => :mbist_wdata_lat_scanout

  instance :mra0_rd_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_mra0_read_en => [:mra0_rd_en_lat, :din]
  port :l1clk_pm2 => [:mra0_rd_en_lat, :l1clk]
  port :mra0_rd_en_lat_scanin => [:mra0_rd_en_lat, :scan_in]
  port :siclk => [:mra0_rd_en_lat, :siclk]
  port :soclk => [:mra0_rd_en_lat, :soclk]
  port [:mra0_rd_en_lat, :dout] => :mbist_mra0_rd_en
  port [:mra0_rd_en_lat, :scan_out] => :mra0_rd_en_lat_scanout

  instance :mra1_rd_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_mra1_read_en => [:mra1_rd_en_lat, :din]
  port :l1clk_pm2 => [:mra1_rd_en_lat, :l1clk]
  port :mra1_rd_en_lat_scanin => [:mra1_rd_en_lat, :scan_in]
  port :siclk => [:mra1_rd_en_lat, :siclk]
  port :soclk => [:mra1_rd_en_lat, :soclk]
  port [:mra1_rd_en_lat, :dout] => :mbist_mra1_rd_en
  port [:mra1_rd_en_lat, :scan_out] => :mra1_rd_en_lat_scanout

  instance :scp0_rd_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_scp0_read_en => [:scp0_rd_en_lat, :din]
  port :l1clk_pm2 => [:scp0_rd_en_lat, :l1clk]
  port :scp0_rd_en_lat_scanin => [:scp0_rd_en_lat, :scan_in]
  port :siclk => [:scp0_rd_en_lat, :siclk]
  port :soclk => [:scp0_rd_en_lat, :soclk]
  port [:scp0_rd_en_lat, :dout] => :mbist_scp0_rd_en
  port [:scp0_rd_en_lat, :scan_out] => :scp0_rd_en_lat_scanout

  instance :scp1_rd_en_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbi_scp1_read_en => [:scp1_rd_en_lat, :din]
  port :l1clk_pm2 => [:scp1_rd_en_lat, :l1clk]
  port :scp1_rd_en_lat_scanin => [:scp1_rd_en_lat, :scan_in]
  port :siclk => [:scp1_rd_en_lat, :siclk]
  port :soclk => [:scp1_rd_en_lat, :soclk]
  port [:scp1_rd_en_lat, :dout] => :mbist_scp1_rd_en
  port [:scp1_rd_en_lat, :scan_out] => :scp1_rd_en_lat_scanout

  instance :mbist_cmpsel_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :mbi_mmu_cmpsel => [:mbist_cmpsel_lat, :din]
  port :l1clk_pm2 => [:mbist_cmpsel_lat, :l1clk]
  port :mbist_cmpsel_lat_scanin => [:mbist_cmpsel_lat, :scan_in]
  port :siclk => [:mbist_cmpsel_lat, :siclk]
  port :soclk => [:mbist_cmpsel_lat, :soclk]
  port [:mbist_cmpsel_lat, :dout] => :mbist_cmpsel_lat_dout
  port [:mbist_cmpsel_lat, :scan_out] => :mbist_cmpsel_lat_scanout

  instance :mra0_wr_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra0_wr_en => [:mra0_wr_en_2_lat, :din]
  port :l1clk_pm2 => [:mra0_wr_en_2_lat, :l1clk]
  port :mra0_wr_en_2_lat_scanin => [:mra0_wr_en_2_lat, :scan_in]
  port :siclk => [:mra0_wr_en_2_lat, :siclk]
  port :soclk => [:mra0_wr_en_2_lat, :soclk]
  port [:mra0_wr_en_2_lat, :dout] => :mbist_mra0_wr_en_2
  port [:mra0_wr_en_2_lat, :scan_out] => :mra0_wr_en_2_lat_scanout

  instance :mra1_wr_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra1_wr_en => [:mra1_wr_en_2_lat, :din]
  port :l1clk_pm2 => [:mra1_wr_en_2_lat, :l1clk]
  port :mra1_wr_en_2_lat_scanin => [:mra1_wr_en_2_lat, :scan_in]
  port :siclk => [:mra1_wr_en_2_lat, :siclk]
  port :soclk => [:mra1_wr_en_2_lat, :soclk]
  port [:mra1_wr_en_2_lat, :dout] => :mbist_mra1_wr_en_2
  port [:mra1_wr_en_2_lat, :scan_out] => :mra1_wr_en_2_lat_scanout

  instance :mra0_rd_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra0_rd_en => [:mra0_rd_en_2_lat, :din]
  port :l1clk_pm2 => [:mra0_rd_en_2_lat, :l1clk]
  port :mra0_rd_en_2_lat_scanin => [:mra0_rd_en_2_lat, :scan_in]
  port :siclk => [:mra0_rd_en_2_lat, :siclk]
  port :soclk => [:mra0_rd_en_2_lat, :soclk]
  port [:mra0_rd_en_2_lat, :dout] => :mbist_mra0_rd_en_2
  port [:mra0_rd_en_2_lat, :scan_out] => :mra0_rd_en_2_lat_scanout

  instance :mra1_rd_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra1_rd_en => [:mra1_rd_en_2_lat, :din]
  port :l1clk_pm2 => [:mra1_rd_en_2_lat, :l1clk]
  port :mra1_rd_en_2_lat_scanin => [:mra1_rd_en_2_lat, :scan_in]
  port :siclk => [:mra1_rd_en_2_lat, :siclk]
  port :soclk => [:mra1_rd_en_2_lat, :soclk]
  port [:mra1_rd_en_2_lat, :dout] => :mbist_mra1_rd_en_2
  port [:mra1_rd_en_2_lat, :scan_out] => :mra1_rd_en_2_lat_scanout

  instance :scp0_rd_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_scp0_rd_en => [:scp0_rd_en_2_lat, :din]
  port :l1clk_pm2 => [:scp0_rd_en_2_lat, :l1clk]
  port :scp0_rd_en_2_lat_scanin => [:scp0_rd_en_2_lat, :scan_in]
  port :siclk => [:scp0_rd_en_2_lat, :siclk]
  port :soclk => [:scp0_rd_en_2_lat, :soclk]
  port [:scp0_rd_en_2_lat, :dout] => :mbist_scp0_rd_en_2
  port [:scp0_rd_en_2_lat, :scan_out] => :scp0_rd_en_2_lat_scanout

  instance :scp1_rd_en_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_scp1_rd_en => [:scp1_rd_en_2_lat, :din]
  port :l1clk_pm2 => [:scp1_rd_en_2_lat, :l1clk]
  port :scp1_rd_en_2_lat_scanin => [:scp1_rd_en_2_lat, :scan_in]
  port :siclk => [:scp1_rd_en_2_lat, :siclk]
  port :soclk => [:scp1_rd_en_2_lat, :soclk]
  port [:scp1_rd_en_2_lat, :dout] => :mbist_scp1_rd_en_2
  port [:scp1_rd_en_2_lat, :scan_out] => :scp1_rd_en_2_lat_scanout

  instance :mbist_addr_2_lat, MmuAsiCtlMsffCtlMacroWidth5
  port :mbist_addr => [:mbist_addr_2_lat, :din]
  port :l1clk_pm2 => [:mbist_addr_2_lat, :l1clk]
  port :mbist_addr_2_lat_scanin => [:mbist_addr_2_lat, :scan_in]
  port :siclk => [:mbist_addr_2_lat, :siclk]
  port :soclk => [:mbist_addr_2_lat, :soclk]
  port [:mbist_addr_2_lat, :dout] => :mbist_addr_2_lat_dout
  port [:mbist_addr_2_lat, :scan_out] => :mbist_addr_2_lat_scanout

  instance :mbist_cmpsel_2_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :mbist_cmpsel => [:mbist_cmpsel_2_lat, :din]
  port :l1clk_pm2 => [:mbist_cmpsel_2_lat, :l1clk]
  port :mbist_cmpsel_2_lat_scanin => [:mbist_cmpsel_2_lat, :scan_in]
  port :siclk => [:mbist_cmpsel_2_lat, :siclk]
  port :soclk => [:mbist_cmpsel_2_lat, :soclk]
  port [:mbist_cmpsel_2_lat, :dout] => :mbist_cmpsel_2_lat_dout
  port [:mbist_cmpsel_2_lat, :scan_out] => :mbist_cmpsel_2_lat_scanout

  instance :mbist_compare_data_lat, MmuAsiCtlMsffCtlMacroWidth24
  port :mbist_compare_data_lat_din => [:mbist_compare_data_lat, :din]
  port :l1clk_pm2 => [:mbist_compare_data_lat, :l1clk]
  port :mbist_compare_data_lat_scanin => [:mbist_compare_data_lat, :scan_in]
  port :siclk => [:mbist_compare_data_lat, :siclk]
  port :soclk => [:mbist_compare_data_lat, :soclk]
  port [:mbist_compare_data_lat, :dout] => :mbist_compare_data_lat_dout
  port [:mbist_compare_data_lat, :scan_out] => :mbist_compare_data_lat_scanout

  instance :mra0_rd_en_3_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra0_rd_en_2 => [:mra0_rd_en_3_lat, :din]
  port :l1clk_pm2 => [:mra0_rd_en_3_lat, :l1clk]
  port :mra0_rd_en_3_lat_scanin => [:mra0_rd_en_3_lat, :scan_in]
  port :siclk => [:mra0_rd_en_3_lat, :siclk]
  port :soclk => [:mra0_rd_en_3_lat, :soclk]
  port [:mra0_rd_en_3_lat, :dout] => :mbist_mra0_rd_en_3
  port [:mra0_rd_en_3_lat, :scan_out] => :mra0_rd_en_3_lat_scanout

  instance :mra1_rd_en_3_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra1_rd_en_2 => [:mra1_rd_en_3_lat, :din]
  port :l1clk_pm2 => [:mra1_rd_en_3_lat, :l1clk]
  port :mra1_rd_en_3_lat_scanin => [:mra1_rd_en_3_lat, :scan_in]
  port :siclk => [:mra1_rd_en_3_lat, :siclk]
  port :soclk => [:mra1_rd_en_3_lat, :soclk]
  port [:mra1_rd_en_3_lat, :dout] => :mbist_mra1_rd_en_3
  port [:mra1_rd_en_3_lat, :scan_out] => :mra1_rd_en_3_lat_scanout

  instance :scp0_rd_en_3_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_scp0_rd_en_2 => [:scp0_rd_en_3_lat, :din]
  port :l1clk_pm2 => [:scp0_rd_en_3_lat, :l1clk]
  port :scp0_rd_en_3_lat_scanin => [:scp0_rd_en_3_lat, :scan_in]
  port :siclk => [:scp0_rd_en_3_lat, :siclk]
  port :soclk => [:scp0_rd_en_3_lat, :soclk]
  port [:scp0_rd_en_3_lat, :dout] => :mbist_scp0_rd_en_3
  port [:scp0_rd_en_3_lat, :scan_out] => :scp0_rd_en_3_lat_scanout

  instance :scp1_rd_en_3_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_scp1_rd_en_2 => [:scp1_rd_en_3_lat, :din]
  port :l1clk_pm2 => [:scp1_rd_en_3_lat, :l1clk]
  port :scp1_rd_en_3_lat_scanin => [:scp1_rd_en_3_lat, :scan_in]
  port :siclk => [:scp1_rd_en_3_lat, :siclk]
  port :soclk => [:scp1_rd_en_3_lat, :soclk]
  port [:scp1_rd_en_3_lat, :dout] => :mbist_scp1_rd_en_3
  port [:scp1_rd_en_3_lat, :scan_out] => :scp1_rd_en_3_lat_scanout

  instance :mra0_rd_en_4_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra0_rd_en_3 => [:mra0_rd_en_4_lat, :din]
  port :l1clk_pm2 => [:mra0_rd_en_4_lat, :l1clk]
  port :mra0_rd_en_4_lat_scanin => [:mra0_rd_en_4_lat, :scan_in]
  port :siclk => [:mra0_rd_en_4_lat, :siclk]
  port :soclk => [:mra0_rd_en_4_lat, :soclk]
  port [:mra0_rd_en_4_lat, :dout] => :mbist_mra0_rd_en_4
  port [:mra0_rd_en_4_lat, :scan_out] => :mra0_rd_en_4_lat_scanout

  instance :mra1_rd_en_4_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mbist_mra1_rd_en_3 => [:mra1_rd_en_4_lat, :din]
  port :l1clk_pm2 => [:mra1_rd_en_4_lat, :l1clk]
  port :mra1_rd_en_4_lat_scanin => [:mra1_rd_en_4_lat, :scan_in]
  port :siclk => [:mra1_rd_en_4_lat, :siclk]
  port :soclk => [:mra1_rd_en_4_lat, :soclk]
  port [:mra1_rd_en_4_lat, :dout] => :mbist_mra1_rd_en_4
  port [:mra1_rd_en_4_lat, :scan_out] => :mra1_rd_en_4_lat_scanout

  instance :mra0_fail_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mra0_fail_in => [:mra0_fail_lat, :din]
  port :l1clk_pm2 => [:mra0_fail_lat, :l1clk]
  port :mra0_fail_lat_scanin => [:mra0_fail_lat, :scan_in]
  port :siclk => [:mra0_fail_lat, :siclk]
  port :soclk => [:mra0_fail_lat, :soclk]
  port [:mra0_fail_lat, :dout] => :mra0_fail
  port [:mra0_fail_lat, :scan_out] => :mra0_fail_lat_scanout

  instance :mra1_fail_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :mra1_fail_in => [:mra1_fail_lat, :din]
  port :l1clk_pm2 => [:mra1_fail_lat, :l1clk]
  port :mra1_fail_lat_scanin => [:mra1_fail_lat, :scan_in]
  port :siclk => [:mra1_fail_lat, :siclk]
  port :soclk => [:mra1_fail_lat, :soclk]
  port [:mra1_fail_lat, :dout] => :mra1_fail
  port [:mra1_fail_lat, :scan_out] => :mra1_fail_lat_scanout

  instance :scp0_fail_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :scp0_fail_in => [:scp0_fail_lat, :din]
  port :l1clk_pm2 => [:scp0_fail_lat, :l1clk]
  port :scp0_fail_lat_scanin => [:scp0_fail_lat, :scan_in]
  port :siclk => [:scp0_fail_lat, :siclk]
  port :soclk => [:scp0_fail_lat, :soclk]
  port [:scp0_fail_lat, :dout] => :scp0_fail
  port [:scp0_fail_lat, :scan_out] => :scp0_fail_lat_scanout

  instance :scp1_fail_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :scp1_fail_in => [:scp1_fail_lat, :din]
  port :l1clk_pm2 => [:scp1_fail_lat, :l1clk]
  port :scp1_fail_lat_scanin => [:scp1_fail_lat, :scan_in]
  port :siclk => [:scp1_fail_lat, :siclk]
  port :soclk => [:scp1_fail_lat, :soclk]
  port [:scp1_fail_lat, :dout] => :scp1_fail
  port [:scp1_fail_lat, :scan_out] => :scp1_fail_lat_scanout

  instance :hwtw_config_0_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_0_in => [:hwtw_config_0_lat, :din]
  port :l1clk => [:hwtw_config_0_lat, :l1clk]
  port :hwtw_config_0_lat_wmr_scanin => [:hwtw_config_0_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_0_lat, :siclk]
  port :soclk => [:hwtw_config_0_lat, :soclk]
  port [:hwtw_config_0_lat, :dout] => :hwtw_config_0_lat_dout
  port [:hwtw_config_0_lat, :scan_out] => :hwtw_config_0_lat_wmr_scanout

  instance :hwtw_config_1_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_1_in => [:hwtw_config_1_lat, :din]
  port :l1clk => [:hwtw_config_1_lat, :l1clk]
  port :hwtw_config_1_lat_wmr_scanin => [:hwtw_config_1_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_1_lat, :siclk]
  port :soclk => [:hwtw_config_1_lat, :soclk]
  port [:hwtw_config_1_lat, :dout] => :hwtw_config_1_lat_dout
  port [:hwtw_config_1_lat, :scan_out] => :hwtw_config_1_lat_wmr_scanout

  instance :hwtw_config_2_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_2_in => [:hwtw_config_2_lat, :din]
  port :l1clk => [:hwtw_config_2_lat, :l1clk]
  port :hwtw_config_2_lat_wmr_scanin => [:hwtw_config_2_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_2_lat, :siclk]
  port :soclk => [:hwtw_config_2_lat, :soclk]
  port [:hwtw_config_2_lat, :dout] => :hwtw_config_2_lat_dout
  port [:hwtw_config_2_lat, :scan_out] => :hwtw_config_2_lat_wmr_scanout

  instance :hwtw_config_3_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_3_in => [:hwtw_config_3_lat, :din]
  port :l1clk => [:hwtw_config_3_lat, :l1clk]
  port :hwtw_config_3_lat_wmr_scanin => [:hwtw_config_3_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_3_lat, :siclk]
  port :soclk => [:hwtw_config_3_lat, :soclk]
  port [:hwtw_config_3_lat, :dout] => :hwtw_config_3_lat_dout
  port [:hwtw_config_3_lat, :scan_out] => :hwtw_config_3_lat_wmr_scanout

  instance :hwtw_config_4_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_4_in => [:hwtw_config_4_lat, :din]
  port :l1clk => [:hwtw_config_4_lat, :l1clk]
  port :hwtw_config_4_lat_wmr_scanin => [:hwtw_config_4_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_4_lat, :siclk]
  port :soclk => [:hwtw_config_4_lat, :soclk]
  port [:hwtw_config_4_lat, :dout] => :hwtw_config_4_lat_dout
  port [:hwtw_config_4_lat, :scan_out] => :hwtw_config_4_lat_wmr_scanout

  instance :hwtw_config_5_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_5_in => [:hwtw_config_5_lat, :din]
  port :l1clk => [:hwtw_config_5_lat, :l1clk]
  port :hwtw_config_5_lat_wmr_scanin => [:hwtw_config_5_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_5_lat, :siclk]
  port :soclk => [:hwtw_config_5_lat, :soclk]
  port [:hwtw_config_5_lat, :dout] => :hwtw_config_5_lat_dout
  port [:hwtw_config_5_lat, :scan_out] => :hwtw_config_5_lat_wmr_scanout

  instance :hwtw_config_6_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_6_in => [:hwtw_config_6_lat, :din]
  port :l1clk => [:hwtw_config_6_lat, :l1clk]
  port :hwtw_config_6_lat_wmr_scanin => [:hwtw_config_6_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_6_lat, :siclk]
  port :soclk => [:hwtw_config_6_lat, :soclk]
  port [:hwtw_config_6_lat, :dout] => :hwtw_config_6_lat_dout
  port [:hwtw_config_6_lat, :scan_out] => :hwtw_config_6_lat_wmr_scanout

  instance :hwtw_config_7_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :hwtw_config_7_in => [:hwtw_config_7_lat, :din]
  port :l1clk => [:hwtw_config_7_lat, :l1clk]
  port :hwtw_config_7_lat_wmr_scanin => [:hwtw_config_7_lat, :scan_in]
  port :spc_aclk_wmr => [:hwtw_config_7_lat, :siclk]
  port :soclk => [:hwtw_config_7_lat, :soclk]
  port [:hwtw_config_7_lat, :dout] => :hwtw_config_7_lat_dout
  port [:hwtw_config_7_lat, :scan_out] => :hwtw_config_7_lat_wmr_scanout

  instance :rng_stg1_data, MmuAsiCtlMsffCtlMacroWidth64
  port :data_1_in => [:rng_stg1_data, :din]
  port :l1clk_pm1 => [:rng_stg1_data, :l1clk]
  port :rng_stg1_data_scanin => [:rng_stg1_data, :scan_in]
  port :siclk => [:rng_stg1_data, :siclk]
  port :soclk => [:rng_stg1_data, :soclk]
  port [:rng_stg1_data, :dout] => :rng_stg1_data_dout
  port [:rng_stg1_data, :scan_out] => :rng_stg1_data_scanout

  instance :ctl_1_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :ctl_1_lat_din => [:ctl_1_lat, :din]
  port :l1clk_pm1 => [:ctl_1_lat, :l1clk]
  port :ctl_1_lat_scanin => [:ctl_1_lat, :scan_in]
  port :siclk => [:ctl_1_lat, :siclk]
  port :soclk => [:ctl_1_lat, :soclk]
  port [:ctl_1_lat, :dout] => :ctl_1
  port [:ctl_1_lat, :scan_out] => :ctl_1_lat_scanout

  instance :scp_ctl_lat, MmuAsiCtlMsffCtlMacroWidth5
  port :scp_ctl_lat_din => [:scp_ctl_lat, :din]
  port :l1clk_pm1 => [:scp_ctl_lat, :l1clk]
  port :scp_ctl_lat_scanin => [:scp_ctl_lat, :scan_in]
  port :siclk => [:scp_ctl_lat, :siclk]
  port :soclk => [:scp_ctl_lat, :soclk]
  port [:scp_ctl_lat, :dout] => :scp_ctl_lat_dout
  port [:scp_ctl_lat, :scan_out] => :scp_ctl_lat_scanout

  instance :rd_scratchpad_4_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :rd_scratchpad_4_in => [:rd_scratchpad_4_lat, :din]
  port :l1clk_pm1 => [:rd_scratchpad_4_lat, :l1clk]
  port :rd_scratchpad_4_lat_scanin => [:rd_scratchpad_4_lat, :scan_in]
  port :siclk => [:rd_scratchpad_4_lat, :siclk]
  port :soclk => [:rd_scratchpad_4_lat, :soclk]
  port [:rd_scratchpad_4_lat, :dout] => :rd_scratchpad_4
  port [:rd_scratchpad_4_lat, :scan_out] => :rd_scratchpad_4_lat_scanout

  instance :req_grant_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :req_grant_in => [:req_grant_lat, :din]
  port :l1clk => [:req_grant_lat, :l1clk]
  port :req_grant_lat_scanin => [:req_grant_lat, :scan_in]
  port :siclk => [:req_grant_lat, :siclk]
  port :soclk => [:req_grant_lat, :soclk]
  port [:req_grant_lat, :dout] => :req_grant
  port [:req_grant_lat, :scan_out] => :req_grant_lat_scanout

  instance :mra_addr_lat, MmuAsiCtlMsffCtlMacroWidth15
  port :mra_addr_lat_din => [:mra_addr_lat, :din]
  port :l1clk_pm1 => [:mra_addr_lat, :l1clk]
  port :mra_addr_lat_scanin => [:mra_addr_lat, :scan_in]
  port :siclk => [:mra_addr_lat, :siclk]
  port :soclk => [:mra_addr_lat, :soclk]
  port [:mra_addr_lat, :dout] => :mra_addr_lat_dout
  port [:mra_addr_lat, :scan_out] => :mra_addr_lat_scanout

  instance :mra_rd_en_lat, MmuAsiCtlMsffCtlMacroWidth6
  port :mra_rd_en_lat_din => [:mra_rd_en_lat, :din]
  port :l1clk => [:mra_rd_en_lat, :l1clk]
  port :mra_rd_en_lat_scanin => [:mra_rd_en_lat, :scan_in]
  port :siclk => [:mra_rd_en_lat, :siclk]
  port :soclk => [:mra_rd_en_lat, :soclk]
  port [:mra_rd_en_lat, :dout] => :mra_rd_en_lat_dout
  port [:mra_rd_en_lat, :scan_out] => :mra_rd_en_lat_scanout

  instance :mra_wr_en_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :mra_wr_en_lat_din => [:mra_wr_en_lat, :din]
  port :l1clk_pm1 => [:mra_wr_en_lat, :l1clk]
  port :mra_wr_en_lat_scanin => [:mra_wr_en_lat, :scan_in]
  port :siclk => [:mra_wr_en_lat, :siclk]
  port :soclk => [:mra_wr_en_lat, :soclk]
  port [:mra_wr_en_lat, :dout] => :mra_wr_en_lat_dout
  port [:mra_wr_en_lat, :scan_out] => :mra_wr_en_lat_scanout

  instance :mra_wr_en_4_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :mra_wr_en_3 => [:mra_wr_en_4_lat, :din]
  port :l1clk_pm1 => [:mra_wr_en_4_lat, :l1clk]
  port :mra_wr_en_4_lat_scanin => [:mra_wr_en_4_lat, :scan_in]
  port :siclk => [:mra_wr_en_4_lat, :siclk]
  port :soclk => [:mra_wr_en_4_lat, :soclk]
  port [:mra_wr_en_4_lat, :dout] => :mra_wr_en_4_lat_dout
  port [:mra_wr_en_4_lat, :scan_out] => :mra_wr_en_4_lat_scanout

  instance :mra_sel_lat, MmuAsiCtlMsffCtlMacroWidth8
  port :mra_sel_lat_din => [:mra_sel_lat, :din]
  port :l1clk_pm1 => [:mra_sel_lat, :l1clk]
  port :mra_sel_lat_scanin => [:mra_sel_lat, :scan_in]
  port :siclk => [:mra_sel_lat, :siclk]
  port :soclk => [:mra_sel_lat, :soclk]
  port [:mra_sel_lat, :dout] => :mra_sel_lat_dout
  port [:mra_sel_lat, :scan_out] => :mra_sel_lat_scanout

  instance :stg2_data_lat, MmuAsiCtlMsffCtlMacroWidth64
  port :data_2_in => [:stg2_data_lat, :din]
  port :l1clk_pm1 => [:stg2_data_lat, :l1clk]
  port :stg2_data_lat_scanin => [:stg2_data_lat, :scan_in]
  port :siclk => [:stg2_data_lat, :siclk]
  port :soclk => [:stg2_data_lat, :soclk]
  port [:stg2_data_lat, :dout] => :stg2_data_lat_dout
  port [:stg2_data_lat, :scan_out] => :stg2_data_lat_scanout

  instance :stg2_ctl_lat, MmuAsiCtlMsffCtlMacroWidth16
  port :stg2_ctl_lat_din => [:stg2_ctl_lat, :din]
  port :l1clk_pm1 => [:stg2_ctl_lat, :l1clk]
  port :stg2_ctl_lat_scanin => [:stg2_ctl_lat, :scan_in]
  port :siclk => [:stg2_ctl_lat, :siclk]
  port :soclk => [:stg2_ctl_lat, :soclk]
  port [:stg2_ctl_lat, :dout] => :stg2_ctl_lat_dout
  port [:stg2_ctl_lat, :scan_out] => :stg2_ctl_lat_scanout

  instance :dae_req_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :suppress_write_2 => [:dae_req_lat, :din]
  port :l1clk_pm1 => [:dae_req_lat, :l1clk]
  port :dae_req_lat_scanin => [:dae_req_lat, :scan_in]
  port :siclk => [:dae_req_lat, :siclk]
  port :soclk => [:dae_req_lat, :soclk]
  port [:dae_req_lat, :dout] => :suppress_write_3
  port [:dae_req_lat, :scan_out] => :dae_req_lat_scanout

  instance :check_ecc_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :check_ecc_in => [:check_ecc_lat, :din]
  port :l1clk => [:check_ecc_lat, :l1clk]
  port :check_ecc_lat_scanin => [:check_ecc_lat, :scan_in]
  port :siclk => [:check_ecc_lat, :siclk]
  port :soclk => [:check_ecc_lat, :soclk]
  port [:check_ecc_lat, :dout] => :check_ecc
  port [:check_ecc_lat, :scan_out] => :check_ecc_lat_scanout

  instance :pmra_to_r4_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :pmra_to_r4_in => [:pmra_to_r4_lat, :din]
  port :l1clk => [:pmra_to_r4_lat, :l1clk]
  port :pmra_to_r4_lat_scanin => [:pmra_to_r4_lat, :scan_in]
  port :siclk => [:pmra_to_r4_lat, :siclk]
  port :soclk => [:pmra_to_r4_lat, :soclk]
  port [:pmra_to_r4_lat, :dout] => :pmra_to_r4_lat_dout
  port [:pmra_to_r4_lat, :scan_out] => :pmra_to_r4_lat_scanout

  instance :tid_4_lat, MmuAsiCtlMsffCtlMacroWidth3
  port :tid_4_lat_din => [:tid_4_lat, :din]
  port :l1clk => [:tid_4_lat, :l1clk]
  port :tid_4_lat_scanin => [:tid_4_lat, :scan_in]
  port :siclk => [:tid_4_lat, :siclk]
  port :soclk => [:tid_4_lat, :soclk]
  port [:tid_4_lat, :dout] => :tid_4_lat_dout
  port [:tid_4_lat, :scan_out] => :tid_4_lat_scanout

  instance :sca_index_lat, MmuAsiCtlMsffCtlMacroWidth3
  port :sca_index_lat_din => [:sca_index_lat, :din]
  port :l1clk => [:sca_index_lat, :l1clk]
  port :sca_index_lat_scanin => [:sca_index_lat, :scan_in]
  port :siclk => [:sca_index_lat, :siclk]
  port :soclk => [:sca_index_lat, :soclk]
  port [:sca_index_lat, :dout] => :sca_index_lat_dout
  port [:sca_index_lat, :scan_out] => :sca_index_lat_scanout

  instance :rng_stg3, MmuAsiCtlMsffCtlMacroWidth65
  port :data_3_in => [:rng_stg3, :din]
  port :l1clk_pm1 => [:rng_stg3, :l1clk]
  port :rng_stg3_scanin => [:rng_stg3, :scan_in]
  port :siclk => [:rng_stg3, :siclk]
  port :soclk => [:rng_stg3, :soclk]
  port [:rng_stg3, :dout] => :rng_stg3_dout
  port [:rng_stg3, :scan_out] => :rng_stg3_scanout

  instance :stg3_ctl_lat, MmuAsiCtlMsffCtlMacroWidth3
  port :stg3_ctl_lat_din => [:stg3_ctl_lat, :din]
  port :l1clk_pm1 => [:stg3_ctl_lat, :l1clk]
  port :stg3_ctl_lat_scanin => [:stg3_ctl_lat, :scan_in]
  port :siclk => [:stg3_ctl_lat, :siclk]
  port :soclk => [:stg3_ctl_lat, :soclk]
  port [:stg3_ctl_lat, :dout] => :stg3_ctl_lat_dout
  port [:stg3_ctl_lat, :scan_out] => :stg3_ctl_lat_scanout

  instance :asi_read_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :asi_read_in => [:asi_read_lat, :din]
  port :l1clk => [:asi_read_lat, :l1clk]
  port :asi_read_lat_scanin => [:asi_read_lat, :scan_in]
  port :siclk => [:asi_read_lat, :siclk]
  port :soclk => [:asi_read_lat, :soclk]
  port [:asi_read_lat, :dout] => :asi_read
  port [:asi_read_lat, :scan_out] => :asi_read_lat_scanout

  instance :rd_tte_lat, MmuAsiCtlMsffCtlMacroWidth25
  port :rd_tte_lat_din => [:rd_tte_lat, :din]
  port :l1clk => [:rd_tte_lat, :l1clk]
  port :rd_tte_lat_scanin => [:rd_tte_lat, :scan_in]
  port :siclk => [:rd_tte_lat, :siclk]
  port :soclk => [:rd_tte_lat, :soclk]
  port [:rd_tte_lat, :dout] => :rd_tte_lat_dout
  port [:rd_tte_lat, :scan_out] => :rd_tte_lat_scanout

  instance :idata_in_data_access_2_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :idata_in_data_access => [:idata_in_data_access_2_lat, :din]
  port :l1clk => [:idata_in_data_access_2_lat, :l1clk]
  port :idata_in_data_access_2_lat_scanin => [:idata_in_data_access_2_lat, :scan_in]
  port :siclk => [:idata_in_data_access_2_lat, :siclk]
  port :soclk => [:idata_in_data_access_2_lat, :soclk]
  port [:idata_in_data_access_2_lat, :dout] => :idata_in_data_access_2
  port [:idata_in_data_access_2_lat, :scan_out] => :idata_in_data_access_2_lat_scanout

  instance :rd_itte_lat, MmuAsiCtlMsffCtlMacroWidth32
  port :rd_itte_lat_din => [:rd_itte_lat, :din]
  port :l1clk => [:rd_itte_lat, :l1clk]
  port :rd_itte_lat_scanin => [:rd_itte_lat, :scan_in]
  port :siclk => [:rd_itte_lat, :siclk]
  port :soclk => [:rd_itte_lat, :soclk]
  port [:rd_itte_lat, :dout] => :rd_itte_lat_dout
  port [:rd_itte_lat, :scan_out] => :rd_itte_lat_scanout

  instance :dtlb_window_used_last_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :dtlb_window_used => [:dtlb_window_used_last_lat, :din]
  port :l1clk => [:dtlb_window_used_last_lat, :l1clk]
  port :dtlb_window_used_last_lat_scanin => [:dtlb_window_used_last_lat, :scan_in]
  port :siclk => [:dtlb_window_used_last_lat, :siclk]
  port :soclk => [:dtlb_window_used_last_lat, :soclk]
  port [:dtlb_window_used_last_lat, :dout] => :dtlb_window_used_last
  port [:dtlb_window_used_last_lat, :scan_out] => :dtlb_window_used_last_lat_scanout

  instance :wrote_dtlb_tg1_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :wrote_dtlb_tg1_lat_din => [:wrote_dtlb_tg1_lat, :din]
  port :l1clk => [:wrote_dtlb_tg1_lat, :l1clk]
  port :wrote_dtlb_tg1_lat_scanin => [:wrote_dtlb_tg1_lat, :scan_in]
  port :siclk => [:wrote_dtlb_tg1_lat, :siclk]
  port :soclk => [:wrote_dtlb_tg1_lat, :soclk]
  port [:wrote_dtlb_tg1_lat, :dout] => :wrote_dtlb_tg1_lat_dout
  port [:wrote_dtlb_tg1_lat, :scan_out] => :wrote_dtlb_tg1_lat_scanout

  instance :wrote_dtlb_tg0_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :wrote_dtlb_tg0_lat_din => [:wrote_dtlb_tg0_lat, :din]
  port :l1clk => [:wrote_dtlb_tg0_lat, :l1clk]
  port :wrote_dtlb_tg0_lat_scanin => [:wrote_dtlb_tg0_lat, :scan_in]
  port :siclk => [:wrote_dtlb_tg0_lat, :siclk]
  port :soclk => [:wrote_dtlb_tg0_lat, :soclk]
  port [:wrote_dtlb_tg0_lat, :dout] => :wrote_dtlb_tg0_lat_dout
  port [:wrote_dtlb_tg0_lat, :scan_out] => :wrote_dtlb_tg0_lat_scanout

  instance :reload_done_tg1_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :reload_done_tg1_lat_din => [:reload_done_tg1_lat, :din]
  port :l1clk => [:reload_done_tg1_lat, :l1clk]
  port :reload_done_tg1_lat_scanin => [:reload_done_tg1_lat, :scan_in]
  port :siclk => [:reload_done_tg1_lat, :siclk]
  port :soclk => [:reload_done_tg1_lat, :soclk]
  port [:reload_done_tg1_lat, :dout] => :reload_done_tg1_lat_dout
  port [:reload_done_tg1_lat, :scan_out] => :reload_done_tg1_lat_scanout

  instance :reload_done_tg0_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :reload_done_tg0_lat_din => [:reload_done_tg0_lat, :din]
  port :l1clk => [:reload_done_tg0_lat, :l1clk]
  port :reload_done_tg0_lat_scanin => [:reload_done_tg0_lat, :scan_in]
  port :siclk => [:reload_done_tg0_lat, :siclk]
  port :soclk => [:reload_done_tg0_lat, :soclk]
  port [:reload_done_tg0_lat, :dout] => :reload_done_tg0_lat_dout
  port [:reload_done_tg0_lat, :scan_out] => :reload_done_tg0_lat_scanout

  instance :dtlb_reload_stall_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :dtlb_reload_stall_in => [:dtlb_reload_stall_lat, :din]
  port :l1clk => [:dtlb_reload_stall_lat, :l1clk]
  port :dtlb_reload_stall_lat_scanin => [:dtlb_reload_stall_lat, :scan_in]
  port :siclk => [:dtlb_reload_stall_lat, :siclk]
  port :soclk => [:dtlb_reload_stall_lat, :soclk]
  port [:dtlb_reload_stall_lat, :dout] => :dtlb_reload_stall
  port [:dtlb_reload_stall_lat, :scan_out] => :dtlb_reload_stall_lat_scanout

  instance :dtlb_reload_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :dtlb_reload_in => [:dtlb_reload_lat, :din]
  port :l1clk => [:dtlb_reload_lat, :l1clk]
  port :dtlb_reload_lat_scanin => [:dtlb_reload_lat, :scan_in]
  port :siclk => [:dtlb_reload_lat, :siclk]
  port :soclk => [:dtlb_reload_lat, :soclk]
  port [:dtlb_reload_lat, :dout] => :dtlb_reload
  port [:dtlb_reload_lat, :scan_out] => :dtlb_reload_lat_scanout

  instance :wr_tsb_cfg_lat, MmuAsiCtlMsffCtlMacroWidth12
  port :wr_tsb_cfg_lat_din => [:wr_tsb_cfg_lat, :din]
  port :l1clk_pm1 => [:wr_tsb_cfg_lat, :l1clk]
  port :wr_tsb_cfg_lat_scanin => [:wr_tsb_cfg_lat, :scan_in]
  port :siclk => [:wr_tsb_cfg_lat, :siclk]
  port :soclk => [:wr_tsb_cfg_lat, :soclk]
  port [:wr_tsb_cfg_lat, :dout] => :wr_tsb_cfg_lat_dout
  port [:wr_tsb_cfg_lat, :scan_out] => :wr_tsb_cfg_lat_scanout

  instance :hw_tw_e_lat, MmuAsiCtlMsffCtlMacroWidth64
  port :hw_tw_e_lat_din => [:hw_tw_e_lat, :din]
  port :l1clk => [:hw_tw_e_lat, :l1clk]
  port :hw_tw_e_lat_wmr_scanin => [:hw_tw_e_lat, :scan_in]
  port :spc_aclk_wmr => [:hw_tw_e_lat, :siclk]
  port :soclk => [:hw_tw_e_lat, :soclk]
  port [:hw_tw_e_lat, :dout] => :hw_tw_e_lat_dout
  port [:hw_tw_e_lat, :scan_out] => :hw_tw_e_lat_wmr_scanout

  instance :tsb_hwtw_en_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :tsb_hwtw_en_lat_din => [:tsb_hwtw_en_lat, :din]
  port :l1clk_pm1 => [:tsb_hwtw_en_lat, :l1clk]
  port :tsb_hwtw_en_lat_scanin => [:tsb_hwtw_en_lat, :scan_in]
  port :siclk => [:tsb_hwtw_en_lat, :siclk]
  port :soclk => [:tsb_hwtw_en_lat, :soclk]
  port [:tsb_hwtw_en_lat, :dout] => :tsb_hwtw_en_lat_dout
  port [:tsb_hwtw_en_lat, :scan_out] => :tsb_hwtw_en_lat_scanout

  instance :htc_mra_addr_lat, MmuAsiCtlMsffCtlMacroWidth4
  port :htc_mra_addr_lat_din => [:htc_mra_addr_lat, :din]
  port :l1clk => [:htc_mra_addr_lat, :l1clk]
  port :htc_mra_addr_lat_scanin => [:htc_mra_addr_lat, :scan_in]
  port :siclk => [:htc_mra_addr_lat, :siclk]
  port :soclk => [:htc_mra_addr_lat, :soclk]
  port [:htc_mra_addr_lat, :dout] => :htc_mra_addr_lat_dout
  port [:htc_mra_addr_lat, :scan_out] => :htc_mra_addr_lat_scanout

  instance :data_access_index_lat, MmuAsiCtlMsffCtlMacroWidth7
  port :index_in => [:data_access_index_lat, :din]
  port :l1clk => [:data_access_index_lat, :l1clk]
  port :data_access_index_lat_scanin => [:data_access_index_lat, :scan_in]
  port :siclk => [:data_access_index_lat, :siclk]
  port :soclk => [:data_access_index_lat, :soclk]
  port [:data_access_index_lat, :dout] => :data_access_index_lat_dout
  port [:data_access_index_lat, :scan_out] => :data_access_index_lat_scanout

  instance :error_inject_lat, MmuAsiCtlMsffCtlMacroWidth11
  port :error_inject_lat_din => [:error_inject_lat, :din]
  port :l1clk => [:error_inject_lat, :l1clk]
  port :error_inject_lat_scanin => [:error_inject_lat, :scan_in]
  port :siclk => [:error_inject_lat, :siclk]
  port :soclk => [:error_inject_lat, :soclk]
  port [:error_inject_lat, :dout] => :error_inject_lat_dout
  port [:error_inject_lat, :scan_out] => :error_inject_lat_scanout

  instance :tag_access_tid_0_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :tlu_tag_access_tid_0_b => [:tag_access_tid_0_lat, :din]
  port :l1clk => [:tag_access_tid_0_lat, :l1clk]
  port :tag_access_tid_0_lat_scanin => [:tag_access_tid_0_lat, :scan_in]
  port :siclk => [:tag_access_tid_0_lat, :siclk]
  port :soclk => [:tag_access_tid_0_lat, :soclk]
  port [:tag_access_tid_0_lat, :dout] => :tag_access_tid_0_lat_dout
  port [:tag_access_tid_0_lat, :scan_out] => :tag_access_tid_0_lat_scanout

  instance :i_tag_access_0_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :tlu_i_tag_access_0_b => [:i_tag_access_0_lat, :din]
  port :l1clk => [:i_tag_access_0_lat, :l1clk]
  port :i_tag_access_0_lat_scanin => [:i_tag_access_0_lat, :scan_in]
  port :siclk => [:i_tag_access_0_lat, :siclk]
  port :soclk => [:i_tag_access_0_lat, :soclk]
  port [:i_tag_access_0_lat, :dout] => :i_tag_access_0
  port [:i_tag_access_0_lat, :scan_out] => :i_tag_access_0_lat_scanout

  instance :d_tag_access_0_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :tlu_d_tag_access_0_b => [:d_tag_access_0_lat, :din]
  port :l1clk => [:d_tag_access_0_lat, :l1clk]
  port :d_tag_access_0_lat_scanin => [:d_tag_access_0_lat, :scan_in]
  port :siclk => [:d_tag_access_0_lat, :siclk]
  port :soclk => [:d_tag_access_0_lat, :soclk]
  port [:d_tag_access_0_lat, :dout] => :d_tag_access_0
  port [:d_tag_access_0_lat, :scan_out] => :d_tag_access_0_lat_scanout

  instance :tag_access_tid_1_lat, MmuAsiCtlMsffCtlMacroWidth2
  port :tlu_tag_access_tid_1_b => [:tag_access_tid_1_lat, :din]
  port :l1clk => [:tag_access_tid_1_lat, :l1clk]
  port :tag_access_tid_1_lat_scanin => [:tag_access_tid_1_lat, :scan_in]
  port :siclk => [:tag_access_tid_1_lat, :siclk]
  port :soclk => [:tag_access_tid_1_lat, :soclk]
  port [:tag_access_tid_1_lat, :dout] => :tag_access_tid_1_lat_dout
  port [:tag_access_tid_1_lat, :scan_out] => :tag_access_tid_1_lat_scanout

  instance :i_tag_access_1_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :tlu_i_tag_access_1_b => [:i_tag_access_1_lat, :din]
  port :l1clk => [:i_tag_access_1_lat, :l1clk]
  port :i_tag_access_1_lat_scanin => [:i_tag_access_1_lat, :scan_in]
  port :siclk => [:i_tag_access_1_lat, :siclk]
  port :soclk => [:i_tag_access_1_lat, :soclk]
  port [:i_tag_access_1_lat, :dout] => :i_tag_access_1
  port [:i_tag_access_1_lat, :scan_out] => :i_tag_access_1_lat_scanout

  instance :d_tag_access_1_lat, MmuAsiCtlMsffCtlMacroWidth1
  port :tlu_d_tag_access_1_b => [:d_tag_access_1_lat, :din]
  port :l1clk => [:d_tag_access_1_lat, :l1clk]
  port :d_tag_access_1_lat_scanin => [:d_tag_access_1_lat, :scan_in]
  port :siclk => [:d_tag_access_1_lat, :siclk]
  port :soclk => [:d_tag_access_1_lat, :soclk]
  port [:d_tag_access_1_lat, :dout] => :d_tag_access_1
  port [:d_tag_access_1_lat, :scan_out] => :d_tag_access_1_lat_scanout

  instance :stp_lat, MmuAsiCtlMsffCtlMacroWidth8
  port :stp_in => [:stp_lat, :din]
  port :l1clk_pm1 => [:stp_lat, :l1clk]
  port :stp_lat_scanin => [:stp_lat, :scan_in]
  port :siclk => [:stp_lat, :siclk]
  port :soclk => [:stp_lat, :soclk]
  port [:stp_lat, :dout] => :stp_lat_dout
  port [:stp_lat, :scan_out] => :stp_lat_scanout

  instance :htp_lat, MmuAsiCtlMsffCtlMacroWidth8
  port :htp_in => [:htp_lat, :din]
  port :l1clk_pm1 => [:htp_lat, :l1clk]
  port :htp_lat_scanin => [:htp_lat, :scan_in]
  port :siclk => [:htp_lat, :siclk]
  port :soclk => [:htp_lat, :soclk]
  port [:htp_lat, :dout] => :htp_lat_dout
  port [:htp_lat, :scan_out] => :htp_lat_scanout

  instance :spares, MmuAsiCtlSpareCtlMacroNum12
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
    se <= tcu_scan_en
    stg1_en_in <= lsu_asi_clken
    stg2_en_in <= ((((lsu_rngf_cdbus[64] & lsu_rngf_cdbus[63]) | ((~lsu_rngf_cdbus[64]) & stg2_en)) | mbist_run) | (~lsu_mmu_pmen))
    stg2_en <= reduce_or(cat(pstg2_en, prd_itte, prd_dtte, rd_dtte_hwtw))
    stg1_4_en <= (((stg1_en | stg2_en) | stg3_en) | stg4_en)
    pm2_en <= (mbist_run | (~lsu_mmu_pmen))
    mbist_wr_data <= mbist_wdata.replicate(8)
    asi_mbist_wdata <= mbist_wdata
    asi_mbist_ecc_in <= (mbist_wdata & mbist_run.replicate(8))
    asi_mbist_ecc <= (mbist_wdata_2[3..2] & mbist_run.replicate(2))
    asi_mbist_run <= mbist_run
    mbist_mra_rd_en_3 <= (mbist_mra0_rd_en_3 | mbist_mra1_rd_en_3)
    compare_data_in <= ((mbist_wdata_2 & (~mbist_mra_rd_en_3).replicate(8)) | (mbist_wdata_3 & mbist_mra_rd_en_3.replicate(8)))
    asi_ase_compare_data <= compare_data_in
    asi_compare_data <= compare_data
    mbist_scp0_0_rd_en <= (mbist_scp0_rd_en_2 & (mbist_cmpsel_2 == lit(0, width: 2)))
    mbist_scp0_1_rd_en <= (mbist_scp0_rd_en_2 & (mbist_cmpsel_2 == lit(1, width: 2)))
    mbist_scp0_2_rd_en <= (mbist_scp0_rd_en_2 & (mbist_cmpsel_2 == lit(2, width: 2)))
    mbist_scp1_0_rd_en <= (mbist_scp1_rd_en_2 & (mbist_cmpsel_2 == lit(0, width: 2)))
    mbist_scp1_1_rd_en <= (mbist_scp1_rd_en_2 & (mbist_cmpsel_2 == lit(1, width: 2)))
    mbist_scp1_2_rd_en <= (mbist_scp1_rd_en_2 & (mbist_cmpsel_2 == lit(2, width: 2)))
    asi_ase_cmpsel_in <= mbist_cmpsel_2
    asi_mbd_sel_scp <= (mbist_scp0_rd_en_3 | mbist_scp1_rd_en_3)
    mra0_fail_in <= ((~mbd_compare) & mbist_mra0_rd_en_4)
    mra1_fail_in <= ((~mbd_compare) & mbist_mra1_rd_en_4)
    scp0_fail_in <= ((~mbd_compare) & mbist_scp0_rd_en_3)
    scp1_fail_in <= ((~mbd_compare) & mbist_scp1_rd_en_3)
    asi_ecc_cmpsel_in <= mbist_mra0_rd_en_3
    mmu_mbi_mra0_fail <= mra0_fail
    mmu_mbi_mra1_fail <= mra1_fail
    mmu_mbi_scp0_fail <= scp0_fail
    mmu_mbi_scp1_fail <= scp1_fail
    hwtw_config_0_in <= ((wr_hwtw_config_dec[0].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[0]).replicate(2) & hwtw_config_0))
    hwtw_config_1_in <= ((wr_hwtw_config_dec[1].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[1]).replicate(2) & hwtw_config_1))
    hwtw_config_2_in <= ((wr_hwtw_config_dec[2].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[2]).replicate(2) & hwtw_config_2))
    hwtw_config_3_in <= ((wr_hwtw_config_dec[3].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[3]).replicate(2) & hwtw_config_3))
    hwtw_config_4_in <= ((wr_hwtw_config_dec[4].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[4]).replicate(2) & hwtw_config_4))
    hwtw_config_5_in <= ((wr_hwtw_config_dec[5].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[5]).replicate(2) & hwtw_config_5))
    hwtw_config_6_in <= ((wr_hwtw_config_dec[6].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[6]).replicate(2) & hwtw_config_6))
    hwtw_config_7_in <= ((wr_hwtw_config_dec[7].replicate(2) & data_1[1..0]) | ((~wr_hwtw_config_dec[7]).replicate(2) & hwtw_config_7))
    asi_hwtw_config_0 <= hwtw_config_0
    asi_hwtw_config_1 <= hwtw_config_1
    asi_hwtw_config_2 <= hwtw_config_2
    asi_hwtw_config_3 <= hwtw_config_3
    asi_hwtw_config_4 <= hwtw_config_4
    asi_hwtw_config_5 <= hwtw_config_5
    asi_hwtw_config_6 <= hwtw_config_6
    asi_hwtw_config_7 <= hwtw_config_7
    data_1_in <= lsu_rngf_cdbus[63..0]
    asi <= (((ctl_1 & data_1[63]) & (~data_1[62])) & (data_1[61..60] == lit(0, width: 2)))
    scratchpad <= (asi & ((data_1[55..48] == lit(32, width: 8)) | (data_1[55..48] == lit(79, width: 8))))
    rd_scratchpad <= (scratchpad & data_1[59])
    wr_scratchpad <= (scratchpad & (~data_1[59]))
    mmu_context <= (asi & (data_1[55..48] == lit(33, width: 8)))
    p_context_0 <= (((mmu_context & (~data_1[8])) & (~data_1[4])) & data_1[3])
    wr_p_context_0 <= (p_context_0 & (~data_1[59]))
    asi_50 <= (asi & (data_1[55..48] == lit(80, width: 8)))
    rd_asi_50 <= ((asi_50 & data_1[59]) & (~data_1[3]))
    immu_tag_target <= (asi_50 & (data_1[7..3] == lit(0, width: 5)))
    rd_immu_tag_target <= (immu_tag_target & data_1[59])
    immu_tag_access <= (asi_50 & (data_1[7..3] == lit(6, width: 5)))
    rd_immu_tag_access <= (immu_tag_access & data_1[59])
    wr_immu_tag_access <= (immu_tag_access & (~data_1[59]))
    range_offset <= (asi & (data_1[55..48] == lit(82, width: 8)))
    rd_range_offset <= (range_offset & data_1[59])
    real_range_0 <= ((range_offset & (data_1[9..8] == lit(1, width: 2))) & (data_1[5..3] == lit(1, width: 3)))
    real_range_1 <= ((range_offset & (data_1[9..8] == lit(1, width: 2))) & (data_1[5..3] == lit(2, width: 3)))
    real_range_2 <= ((range_offset & (data_1[9..8] == lit(1, width: 2))) & (data_1[5..3] == lit(3, width: 3)))
    real_range_3 <= ((range_offset & (data_1[9..8] == lit(1, width: 2))) & (data_1[5..3] == lit(4, width: 3)))
    physical_offset_0 <= ((range_offset & (data_1[9..8] == lit(2, width: 2))) & (data_1[5..3] == lit(1, width: 3)))
    physical_offset_1 <= ((range_offset & (data_1[9..8] == lit(2, width: 2))) & (data_1[5..3] == lit(2, width: 3)))
    physical_offset_2 <= ((range_offset & (data_1[9..8] == lit(2, width: 2))) & (data_1[5..3] == lit(3, width: 3)))
    physical_offset_3 <= ((range_offset & (data_1[9..8] == lit(2, width: 2))) & (data_1[5..3] == lit(4, width: 3)))
    asi_54 <= (asi & (data_1[55..48] == lit(84, width: 8)))
    rd_asi_54 <= (asi_54 & data_1[59])
    itlb_data_in <= (asi_54 & (data_1[7..3] == lit(0, width: 5)))
    wr_itlb_data_in <= (itlb_data_in & (~data_1[59]))
    z_tsb_cfg_0 <= (asi_54 & (data_1[7..3] == lit(2, width: 5)))
    z_tsb_cfg_1 <= (asi_54 & (data_1[7..3] == lit(3, width: 5)))
    z_tsb_cfg_2 <= (asi_54 & (data_1[7..3] == lit(4, width: 5)))
    z_tsb_cfg_3 <= (asi_54 & (data_1[7..3] == lit(5, width: 5)))
    nz_tsb_cfg_0 <= (asi_54 & (data_1[7..3] == lit(6, width: 5)))
    nz_tsb_cfg_1 <= (asi_54 & (data_1[7..3] == lit(7, width: 5)))
    nz_tsb_cfg_2 <= (asi_54 & (data_1[7..3] == lit(8, width: 5)))
    nz_tsb_cfg_3 <= (asi_54 & (data_1[7..3] == lit(9, width: 5)))
    wr_z_tsb_cfg_0 <= (z_tsb_cfg_0 & (~data_1[59]))
    wr_z_tsb_cfg_1 <= (z_tsb_cfg_1 & (~data_1[59]))
    wr_z_tsb_cfg_2 <= (z_tsb_cfg_2 & (~data_1[59]))
    wr_z_tsb_cfg_3 <= (z_tsb_cfg_3 & (~data_1[59]))
    wr_nz_tsb_cfg_0 <= (nz_tsb_cfg_0 & (~data_1[59]))
    wr_nz_tsb_cfg_1 <= (nz_tsb_cfg_1 & (~data_1[59]))
    wr_nz_tsb_cfg_2 <= (nz_tsb_cfg_2 & (~data_1[59]))
    wr_nz_tsb_cfg_3 <= (nz_tsb_cfg_3 & (~data_1[59]))
    itsb_ptr_0 <= (asi_54 & (data_1[7..3] == lit(10, width: 5)))
    itsb_ptr_1 <= (asi_54 & (data_1[7..3] == lit(11, width: 5)))
    itsb_ptr_2 <= (asi_54 & (data_1[7..3] == lit(12, width: 5)))
    itsb_ptr_3 <= (asi_54 & (data_1[7..3] == lit(13, width: 5)))
    dtsb_ptr_0 <= (asi_54 & (data_1[7..3] == lit(14, width: 5)))
    dtsb_ptr_1 <= (asi_54 & (data_1[7..3] == lit(15, width: 5)))
    dtsb_ptr_2 <= (asi_54 & (data_1[7..3] == lit(16, width: 5)))
    dtsb_ptr_3 <= (asi_54 & (data_1[7..3] == lit(17, width: 5)))
    asi_2 <= (((ctl_2 & data_2[63]) & (~data_2[62])) & (data_2[61..60] == lit(0, width: 2)))
    asi_54_2 <= (asi_2 & (data_2[55..48] == lit(84, width: 8)))
    t_p_c_2 <= (asi_54_2 & (data_2[7..3] == lit(18, width: 5)))
    t_p_s_2 <= (asi_54_2 & (data_2[7..3] == lit(19, width: 5)))
    rd_t_p_c_2 <= ((t_p_c_2 & data_2[59]) & (~mbist_run))
    wr_t_p_c_2 <= (t_p_c_2 & (~data_2[59]))
    rd_t_p_s_2 <= ((t_p_s_2 & data_2[59]) & (~mbist_run))
    _legal_data_in_page_size_1 = (((((~data_1[3]) & (~data_1[2])) & (~data_1[1])) | (((~data_1[3]) & (~data_1[2])) & data_1[0])) | (((~data_1[3]) & (~data_1[1])) & data_1[0]))
    legal_data_in_page_size <= (_legal_data_in_page_size_1 | (~(((wr_itlb_data_in_2 | wr_dtlb_data_in_2) | wr_itlb_data_access_2) | wr_dtlb_data_access_2)))
    clear_data_in_write_ <= ((legal_data_in_page_size.replicate(8) & wr_tid_dec) | (~wr_tid_dec))
    _legal_tsb_cfg_page_size_2 = (((((~data_1[7]) & (~data_1[6])) & (~data_1[5])) | (((~data_1[7]) & (~data_1[6])) & data_1[4])) | (((~data_1[7]) & (~data_1[5])) & data_1[4]))
    legal_tsb_cfg_page_size <= (_legal_tsb_cfg_page_size_2 | data_2[59])
    fast_dtsb_ptr <= ((data_1[5] & data_1[4]) | data_1[7])
    asi_tag_access_sel <= cat(fast_dtsb_ptr, data_1[57..56])
    _asi_tsb_ptr_req_valid_3 = ((((((itsb_ptr_0 | itsb_ptr_1) | itsb_ptr_2) | itsb_ptr_3) | dtsb_ptr_0) | dtsb_ptr_1) | dtsb_ptr_2)
    asi_tsb_ptr_req_valid <= (_asi_tsb_ptr_req_valid_3 | dtsb_ptr_3)
    itsb_ptr <= (((itsb_ptr_0 | itsb_ptr_1) | itsb_ptr_2) | itsb_ptr_3)
    dtsb_ptr <= (((dtsb_ptr_0 | dtsb_ptr_1) | dtsb_ptr_2) | dtsb_ptr_3)
    asi_tsb_ptr_req <= data_1[58..56]
    asi_tsb_ptr_number <= cat(
      (((dtsb_ptr_3 | dtsb_ptr_2) | itsb_ptr_3) | itsb_ptr_2),
      (((dtsb_ptr_3 | dtsb_ptr_1) | itsb_ptr_3) | itsb_ptr_1)
    )
    rd_tsb_ptr_1 <= (itsb_ptr | dtsb_ptr)
    asi_rd_tsb_ptr_ <= (~(rd_tsb_ptr_1 & (~mbist_run)))
    mra_diag <= (asi & (data_1[55..48] == lit(81, width: 8)))
    rd_mra_parity <= (mra_diag & data_1[59])
    itlb_data_access <= (asi & (data_1[55..48] == lit(85, width: 8)))
    rd_itlb_data_access <= (itlb_data_access & data_1[59])
    wr_itlb_data_access <= (itlb_data_access & (~data_1[59]))
    itlb_tag_read <= (asi & (data_1[55..48] == lit(86, width: 8)))
    rd_itlb_tag_read <= (itlb_tag_read & data_1[59])
    immu_demap <= ((asi & (data_1[55..48] == lit(87, width: 8))) & legal_i_demap)
    wr_immu_demap <= (immu_demap & (~data_1[59]))
    legal_i_demap <= (data_1[7] | (~data_1[4]))
    dmmu_demap <= ((asi & (data_1[55..48] == lit(95, width: 8))) & legal_d_demap)
    wr_dmmu_demap <= (dmmu_demap & (~data_1[59]))
    legal_d_demap <= ((data_1[7] | (~data_1[5])) | (~data_1[4]))
    asi_58 <= (asi & (data_1[55..48] == lit(88, width: 8)))
    rd_asi_58 <= (asi_58 & data_1[59])
    rd_asi_58_not_sfr <= (rd_asi_58 & ((data_1[5..4] == lit(0, width: 2)) | (data_1[5..4] == lit(3, width: 2))))
    dmmu_tag_target <= (asi_58 & (data_1[7..3] == lit(0, width: 5)))
    rd_dmmu_tag_target <= (dmmu_tag_target & data_1[59])
    dmmu_tag_access <= (asi_58 & (data_1[7..3] == lit(6, width: 5)))
    rd_dmmu_tag_access <= (dmmu_tag_access & data_1[59])
    wr_dmmu_tag_access <= (dmmu_tag_access & (~data_1[59]))
    hwtwconfig <= (asi_58 & (data_1[7..3] == lit(8, width: 5)))
    partition_id <= (asi_58 & (data_1[7..3] == lit(16, width: 5)))
    wr_partition_id <= (partition_id & (~data_1[59]))
    sca_diag <= (asi & (data_1[55..48] == lit(89, width: 8)))
    rd_sca_ecc <= ((sca_diag & (~data_1[6])) & data_1[59])
    rd_sca_data <= ((sca_diag & data_1[6]) & data_1[59])
    dtlb_data_in <= (asi & (data_1[55..48] == lit(92, width: 8)))
    wr_dtlb_data_in <= (dtlb_data_in & (~data_1[59]))
    dtlb_data_access <= (asi & (data_1[55..48] == lit(93, width: 8)))
    rd_dtlb_data_access <= (dtlb_data_access & data_1[59])
    wr_dtlb_data_access <= (dtlb_data_access & (~data_1[59]))
    dtlb_tag_read <= (asi & (data_1[55..48] == lit(94, width: 8)))
    rd_dtlb_tag_read <= (dtlb_tag_read & data_1[59])
    _mmu_asi_rd_1_4 = (((((rd_scratchpad | rd_asi_50) | rd_range_offset) | rd_asi_54) | rd_itlb_data_access) | rd_itlb_tag_read)
    _mmu_asi_rd_1_5 = ((((_mmu_asi_rd_1_4 | rd_asi_58_not_sfr) | rd_dtlb_data_access) | rd_dtlb_tag_read) | rd_sca_ecc)
    mmu_asi_rd_1 <= (_mmu_asi_rd_1_5 | rd_sca_data)
    _scp_addr_6 = (((rd_scratchpad & (~mbist_run)).replicate(5) & cat(data_1[57..56], data_1[5..3])) | ((wr_scratchpad_2 & (~mbist_run)).replicate(5) & cat(data_2[57..56], data_2[5..3])))
    _scp_addr_7 = ((_scp_addr_6 | ((rd_sca_ecc & (~mbist_run)).replicate(5) & cat(data_1[57..56], data_1[5..3]))) | ((rd_sca_data & (~mbist_run)).replicate(5) & cat(data_1[57..56], data_1[5..3])))
    scp_addr <= (_scp_addr_7 | (mbist_run.replicate(5) & mbist_addr))
    scp_rd_en_2 <= ((rd_scratchpad_2 & (~mbist_run)).replicate(2) & cat(data_2[58], (~data_2[58])))
    scp_wr_en <= (((wr_scratchpad_2 & (~mbist_run)).replicate(2) & cat(data_2[58], (~data_2[58]))) | (mbist_run.replicate(2) & cat(mbist_scp1_wr_en, mbist_scp0_wr_en)))
    rd_sca_data_en_2 <= ((rd_sca_data_2 & (~mbist_run)).replicate(2) & cat(data_2[58], (~data_2[58])))
    rd_sca_ecc_en_2 <= ((rd_sca_ecc_2 & (~mbist_run)).replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_sel_en <= (rd_scratchpad_2 | rd_scratchpad_3)
    rd_scratchpad_4_in <= (rd_scratchpad_3 & check_ecc)
    asi_scp_addr <= scp_addr
    asi_scp_wr_en <= scp_wr_en
    _scp_rden_8 = ((((rd_scratchpad | rd_sca_ecc) | rd_sca_data) & (~mbist_run)).replicate(2) & cat(data_1[58], (~data_1[58])))
    scp_rden <= (_scp_rden_8 | (mbist_run.replicate(2) & cat(mbist_scp1_rd_en, mbist_scp0_rd_en)))
    asi_scp_rd_en <= scp_rden
    _mra_rd_en_1_9 = ((((((z_tsb_cfg_0 | z_tsb_cfg_1) | z_tsb_cfg_2) | z_tsb_cfg_3) | nz_tsb_cfg_0) | nz_tsb_cfg_1) | nz_tsb_cfg_2)
    _mra_rd_en_1_10 = ((((((_mra_rd_en_1_9 | nz_tsb_cfg_3) | itsb_ptr_0) | itsb_ptr_1) | itsb_ptr_2) | itsb_ptr_3) | dtsb_ptr_0)
    _mra_rd_en_1_11 = ((((((_mra_rd_en_1_10 | dtsb_ptr_1) | dtsb_ptr_2) | dtsb_ptr_3) | real_range_0) | real_range_1) | real_range_2)
    _mra_rd_en_1_12 = ((((_mra_rd_en_1_11 | real_range_3) | physical_offset_0) | physical_offset_1) | physical_offset_2)
    mra_rd_en_1 <= (cat(data_1[58], (~data_1[58])) & ((_mra_rd_en_1_12 | physical_offset_3) | rd_mra_parity).replicate(2))
    mra_addr_sel_rd <= (mra_rd_en_1 & (~mbist_run).replicate(2))
    mra_avail <= ((~mra_rd_en_1) & (~mbist_run).replicate(2))
    mra_addr_sel_hw_tw <= ((htc_mra_rd_en & mra_avail) & (~rd_tsb_ptr_1).replicate(2))
    req_grant_in <= reduce_or(mra_addr_sel_hw_tw)
    asi_mra_req_grant <= req_grant
    _mra_rd_addr_1_13 = ((mra_addr_sel_rd[1].replicate(5) & mra_rd_addr1) | (mra_addr_sel_hw_tw[1].replicate(5) & htc_mra_addr_in))
    mra_rd_addr_1 <= (_mra_rd_addr_1_13 | (mbist_run.replicate(5) & mbist_addr_2))
    _mra_rd_addr_0_14 = ((mra_addr_sel_rd[0].replicate(5) & mra_rd_addr0) | (mra_addr_sel_hw_tw[0].replicate(5) & htc_mra_addr_in))
    mra_rd_addr_0 <= (_mra_rd_addr_0_14 | (mbist_run.replicate(5) & mbist_addr_2))
    asi_mra_rd_addr_1 <= mra_rd_addr_1
    asi_mra_rd_addr_0 <= mra_rd_addr_0
    zero_context <= ((asd1_asi_zero_context & data_1[58]) | (asd0_asi_zero_context & (~data_1[58])))
    tsb_ptr_addr <= ((~zero_context) & rd_tsb_ptr_1)
    asi_mra_wr_addr <= ((mra_addr_4 & (~mbist_run).replicate(5)) | (mbist_addr_2 & mbist_run.replicate(5)))
    mra_rd_en <= (((mra_rd_en_1 & (~mbist_run).replicate(2)) | (htc_mra_rd_en & (~mbist_run).replicate(2))) | (cat(mbist_mra1_rd_en_2, mbist_mra0_rd_en_2) & mbist_run.replicate(2)))
    asi_mra_rd_en <= mra_rd_en
    mra_to_r3_in_in <= mra_addr_sel_rd
    mra_to_r3_in <= cat(pmra_to_r3_in[1], ((pmra_to_r3_in[0] & (~mbist_run)) | (mbist_mra0_rd_en_3 & mbist_run)))
    asi_sel_mra_0_in <= ((pmra_to_r3_in[0] & (~mbist_run)) | (mbist_mra0_rd_en_3 & mbist_run))
    asi_mra_rd_en_last <= mra_rd_en_last
    mra_wr_en_1 <= (mra_addr_sel_rd & (~data_1[59]).replicate(2))
    _mra_wr_en_3_in_15 = (mra_to_r3_in & ((mra_sel_tsb_cfg_2 & legal_tsb_cfg_page_size) | (~mra_sel_tsb_cfg_2)).replicate(2))
    mra_wr_en_3_in <= (mra_wr_en_2 & ((~mra_to_r3_in) | _mra_wr_en_3_in_15))
    mra_sel_tsb_cfg_2 <= (mra_sel_tsb_cfg_0_2_2 | mra_sel_tsb_cfg_1_3_2)
    asi_mra_wr_en_next <= (reduce_or(mra_wr_en_3) | mbist_run)
    mra_wr_en_out <= ((mra_wr_en_4 & ((~mra_uecc_4) & (~mbist_run)).replicate(2)) | (cat(mbist_mra1_wr_en_2, mbist_mra0_wr_en_2) & mbist_run.replicate(2)))
    asi_mra_wr_en <= mra_wr_en_out
    mra_sel_tsb_cfg_0_2_1 <= (((z_tsb_cfg_0 | z_tsb_cfg_2) | nz_tsb_cfg_0) | nz_tsb_cfg_2)
    mra_sel_tsb_cfg_1_3_1 <= (((z_tsb_cfg_1 | z_tsb_cfg_3) | nz_tsb_cfg_1) | nz_tsb_cfg_3)
    mra_sel_real_range_1 <= (((real_range_0 | real_range_1) | real_range_2) | real_range_3)
    mra_sel_physical_offset_1 <= (((physical_offset_0 | physical_offset_1) | physical_offset_2) | physical_offset_3)
    asi_rd_tsb_cfg_0_2 <= mra_sel_tsb_cfg_0_2_3
    asi_rd_tsb_cfg_1_3 <= mra_sel_tsb_cfg_1_3_3
    asi_rd_real_range <= mra_sel_real_range_3
    asi_rd_physical_offset <= mra_sel_physical_offset_3
    rd_tsb_cfg_3 <= (mra_sel_tsb_cfg_0_2_3 | mra_sel_tsb_cfg_1_3_3)
    asi_mra_wr_data <= data_2
    asi_demap_r_bit <= (data_2[10] & (~demap_context_2))
    demap_context_2 <= ((~data_2[7]) & data_2[6])
    rd_tid_dec <= cat(
      ((data_1[58] & data_1[57]) & data_1[56]), ((data_1[58] & data_1[57]) & (~data_1[56])),
      ((data_1[58] & (~data_1[57])) & data_1[56]), ((data_1[58] & (~data_1[57])) & (~data_1[56])),
      (((~data_1[58]) & data_1[57]) & data_1[56]), (((~data_1[58]) & data_1[57]) & (~data_1[56])),
      (((~data_1[58]) & (~data_1[57])) & data_1[56]),
      (((~data_1[58]) & (~data_1[57])) & (~data_1[56]))
    )
    asi_rd_immu_tag_target <= (rd_immu_tag_target.replicate(8) & rd_tid_dec)
    asi_rd_immu_tag_access <= (rd_immu_tag_access.replicate(8) & rd_tid_dec)
    asi_rd_i_access_target <= ((rd_immu_tag_target | rd_immu_tag_access).replicate(2) & cat(data_1[58], (~data_1[58])))
    asi_rd_dmmu_tag_target <= (rd_dmmu_tag_target.replicate(8) & rd_tid_dec)
    asi_rd_dmmu_tag_access <= (rd_dmmu_tag_access.replicate(8) & rd_tid_dec)
    asi_rd_d_access_target <= ((rd_dmmu_tag_target | rd_dmmu_tag_access).replicate(2) & cat(data_1[58], (~data_1[58])))
    _asi_rd_access_target_16 = (((rd_immu_tag_target | rd_immu_tag_access) | rd_dmmu_tag_target) | rd_dmmu_tag_access).replicate(2)
    asi_rd_access_target <= (_asi_rd_access_target_16 & cat(data_1[58], (~data_1[58])))
    dtlb0_tte_tag <= cat(lit(0, width: 1).replicate(16), asd0_dtte_tag)
    dtlb1_tte_tag <= cat(lit(0, width: 1).replicate(16), asd1_dtte_tag)
    scp0_ecc_bus <= cat(lit(0, width: 1).replicate(56), scp0_ecc)
    scp1_ecc_bus <= cat(lit(0, width: 1).replicate(56), scp1_ecc)
    mbist_scp0_0 <= cat(lit(0, width: 1).replicate(32), scp0_data[31..0])
    mbist_scp0_1 <= cat(lit(0, width: 1).replicate(32), scp0_data[63..32])
    mbist_scp0_2 <= cat(lit(0, width: 1).replicate(32), scp0_ecc.replicate(4))
    mbist_scp1_0 <= cat(lit(0, width: 1).replicate(32), scp1_data[31..0])
    mbist_scp1_1 <= cat(lit(0, width: 1).replicate(32), scp1_data[63..32])
    mbist_scp1_2 <= cat(lit(0, width: 1).replicate(32), scp1_ecc.replicate(4))
    _sel_data_1_17 = cat(
      use_dtlb_window, asd_asi_sel, scp_rd_en_2, rd_sca_ecc_en_2, rd_sca_data_en_2,
      mbist_scp0_rd_en_2, mbist_scp1_rd_en_2, rd_hwtw_config_2, rd_t_p_c_2, rd_t_p_s_2
    )
    sel_data_1 <= (~reduce_or(_sel_data_1_17))
    asd_asi_sel <= ((asd_asi_rd_2 & (~mbist_run)).replicate(2) & cat(data_2[58], (~data_2[58])))
    asd_asi_rd_1 <= (((rd_immu_tag_target | rd_immu_tag_access) | rd_dmmu_tag_target) | rd_dmmu_tag_access)
    _data_2_in_18 = (((sel_data_1.replicate(64) & data_1) | (use_dtlb_window[0].replicate(64) & dtlb0_tte_tag)) | (use_dtlb_window[1].replicate(64) & dtlb1_tte_tag))
    _data_2_in_19 = ((_data_2_in_18 | (asd_asi_sel[0].replicate(64) & asd0_asi_rd_data)) | (asd_asi_sel[1].replicate(64) & asd1_asi_rd_data))
    _data_2_in_20 = ((_data_2_in_19 | (scp_rd_en_2[0].replicate(64) & scp0_data)) | (scp_rd_en_2[1].replicate(64) & scp1_data))
    _data_2_in_21 = ((_data_2_in_20 | (rd_sca_data_en_2[0].replicate(64) & scp0_data)) | (rd_sca_data_en_2[1].replicate(64) & scp1_data))
    _data_2_in_22 = ((_data_2_in_21 | (rd_sca_ecc_en_2[0].replicate(64) & scp0_ecc_bus)) | (rd_sca_ecc_en_2[1].replicate(64) & scp1_ecc_bus))
    _data_2_in_23 = ((_data_2_in_22 | (rd_hwtw_config_2.replicate(64) & hwtw_config_muxed)) | (mbist_scp0_0_rd_en.replicate(64) & mbist_scp0_0))
    _data_2_in_24 = ((_data_2_in_23 | (mbist_scp0_1_rd_en.replicate(64) & mbist_scp0_1)) | (mbist_scp0_2_rd_en.replicate(64) & mbist_scp0_2))
    _data_2_in_25 = ((_data_2_in_24 | (mbist_scp1_0_rd_en.replicate(64) & mbist_scp1_0)) | (mbist_scp1_1_rd_en.replicate(64) & mbist_scp1_1))
    _data_2_in_26 = ((_data_2_in_25 | (mbist_scp1_2_rd_en.replicate(64) & mbist_scp1_2)) | (rd_t_p_c_2.replicate(64) & rd_t_p_c_data))
    data_2_in <= (_data_2_in_26 | (rd_t_p_s_2.replicate(64) & rd_t_p_s_data))
    asi_rd_scp0 <= scp_rd_en_2[0]
    asi_mbd_scp_data <= data_2[31..0]
    asi_seg_wr_data <= data_1
    asi_wr_data <= ((data_1 & (~mbist_run).replicate(64)) | (mbist_wr_data & mbist_run.replicate(64)))
    wr_tid_dec <= cat(
      ((data_2[58] & data_2[57]) & data_2[56]), ((data_2[58] & data_2[57]) & (~data_2[56])),
      ((data_2[58] & (~data_2[57])) & data_2[56]), ((data_2[58] & (~data_2[57])) & (~data_2[56])),
      (((~data_2[58]) & data_2[57]) & data_2[56]), (((~data_2[58]) & data_2[57]) & (~data_2[56])),
      (((~data_2[58]) & (~data_2[57])) & data_2[56]),
      (((~data_2[58]) & (~data_2[57])) & (~data_2[56]))
    )
    a_wr_immu_tag_access <= (wr_immu_tag_access_2.replicate(8) & wr_tid_dec)
    asi_wr_immu_tag_access <= a_wr_immu_tag_access
    a_wr_itlb_data_in <= ((wr_itlb_data_in_2 & legal_data_in_page_size).replicate(8) & wr_tid_dec)
    asi_wr_itlb_data_in <= a_wr_itlb_data_in
    a_wr_itlb_data_access <= ((wr_itlb_data_access_2 & legal_data_in_page_size).replicate(8) & wr_tid_dec)
    asi_wr_itlb_data_access <= a_wr_itlb_data_access
    a_wr_immu_demap <= (wr_immu_demap_2.replicate(8) & wr_tid_dec)
    asi_wr_immu_demap <= a_wr_immu_demap
    asi_wr_immu_demap_p <= (((wr_immu_demap_2 & (~data_2[5])) & (~data_2[4])).replicate(8) & wr_tid_dec)
    asi_wr_immu_demap_n <= ((wr_immu_demap_2 & (data_2[5] | data_2[4])).replicate(8) & wr_tid_dec)
    a_wr_dmmu_tag_access <= (wr_dmmu_tag_access_2.replicate(8) & wr_tid_dec)
    asi_wr_dmmu_tag_access <= a_wr_dmmu_tag_access
    a_wr_dtlb_data_in <= ((wr_dtlb_data_in_2 & legal_data_in_page_size).replicate(8) & wr_tid_dec)
    asi_wr_dtlb_data_in <= a_wr_dtlb_data_in
    a_wr_dtlb_data_access <= ((wr_dtlb_data_access_2 & legal_data_in_page_size).replicate(8) & wr_tid_dec)
    asi_wr_dtlb_data_access <= a_wr_dtlb_data_access
    asi_wr_partition_id <= (wr_partition_id_2.replicate(8) & wr_tid_dec)
    a_wr_dmmu_demap <= (wr_dmmu_demap_2.replicate(8) & wr_tid_dec)
    asi_wr_dmmu_demap <= a_wr_dmmu_demap
    asi_wr_dmmu_demap_p <= (((wr_dmmu_demap_2 & (~data_2[5])) & (~data_2[4])).replicate(8) & wr_tid_dec)
    asi_wr_dmmu_demap_s_n <= ((wr_dmmu_demap_2 & (data_2[5] | data_2[4])).replicate(8) & wr_tid_dec)
    asi_dmmu_demap_s <= ((~data_2[5]) & data_2[4])
    asi_wr_p_context_0 <= (wr_p_context_0_2.replicate(8) & wr_tid_dec)
    asi_p_context_0_en <= (wr_p_context_0_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    rd_hwtw_config_2 <= ((hwtwconfig_2 & data_2[59]) & (~mbist_run))
    rd_hwtw_config_dec <= ((hwtwconfig_2 & data_2[59]).replicate(8) & wr_tid_dec)
    wr_hwtw_config_dec <= ((hwtwconfig_2 & (~data_2[59])).replicate(8) & wr_tid_dec)
    _suppress_write_2_27 = ((((wr_itlb_data_in_2 | wr_dtlb_data_in_2) | wr_itlb_data_access_2) | wr_dtlb_data_access_2) & (~legal_data_in_page_size))
    suppress_write_2 <= (_suppress_write_2_27 | ((reduce_or(mra_to_r3_in) & mra_sel_tsb_cfg_2) & (~legal_tsb_cfg_page_size)))
    mmu_dae_req <= suppress_write_3
    mmu_dae_tid <= data_3[58..56]
    asi_data_in_real <= data_2[10]
    _check_ecc_in_28 = cat(
      ((data_2[58] & data_2[57]) & data_2[56]), ((data_2[58] & data_2[57]) & (~data_2[56])),
      ((data_2[58] & (~data_2[57])) & data_2[56]), ((data_2[58] & (~data_2[57])) & (~data_2[56])),
      (((~data_2[58]) & data_2[57]) & data_2[56]), (((~data_2[58]) & data_2[57]) & (~data_2[56])),
      (((~data_2[58]) & (~data_2[57])) & data_2[56]),
      (((~data_2[58]) & (~data_2[57])) & (~data_2[56]))
    )
    check_ecc_in <= reduce_or((tlu_ceter_pscce & _check_ecc_in_28))
    pmra_to_r4_in <= (pmra_to_r3 & check_ecc.replicate(2))
    cecc_4 <= (sel_scac & rd_scratchpad_4)
    uecc_4 <= (((sel_scau & rd_scratchpad_4) | (mel0_parity_err & pmra_to_r4[0])) | (mel1_parity_err & pmra_to_r4[1]))
    mra_uecc_4 <= ((mel0_parity_err & pmra_to_r4[0]) | (mel1_parity_err & pmra_to_r4[1]))
    mmu_asi_cecc <= cecc_4
    mmu_asi_uecc <= uecc_4
    mmu_asi_tid <= tid_4
    mmu_asi_mra_not_sca <= (~rd_scratchpad_4)
    mmu_asi_index <= (((~rd_scratchpad_4).replicate(3) & mra_addr_4[2..0]) | (rd_scratchpad_4.replicate(3) & sca_index))
    rngf_cdbus_2 <= cat(ctl_2, data_2)
    mra_data <= cat(lit(0, width: 1), ase_mra_rd_data)
    mra_tsb_cfg <= cat(lit(0, width: 1), tsb_hwtw_en_3, ase_mra_rd_data[62..0])
    mra_parity <= cat(
      lit(0, width: 1).replicate(63),
      ((mel0_parity & (~data_3[59]).replicate(2)) | (mel1_parity & data_3[59].replicate(2)))
    )
    dtlb0_tte_data <= cat(lit(0, width: 1), lit(0, width: 1).replicate(8), lit(0, width: 1), asd0_dtte_data)
    dtlb1_tte_data <= cat(lit(0, width: 1), lit(0, width: 1).replicate(8), lit(0, width: 1), asd1_dtte_data)
    tsb_ptr_data <= cat(
      lit(0, width: 1), lit(0, width: 1).replicate(24), htd_tsbptr, lit(0, width: 1).replicate(4)
    )
    mra_to_r3 <= (reduce_or(pmra_to_r3) & data_3[59])
    mra_not_tsb_cfg <= (((mra_to_r3 & (~rd_tsb_cfg_3)) & (~rd_mra_parity_3)) & (~rd_tsb_ptr_3))
    mra_sel_tsb_cfg <= (((mra_to_r3 & rd_tsb_cfg_3) & (~rd_mra_parity_3)) & (~rd_tsb_ptr_3))
    _sel_cdbus_2_29 = reduce_or(cat(use_dtlb_window, mra_not_tsb_cfg, mra_sel_tsb_cfg, rd_mra_parity_3, rd_tsb_ptr_3))
    sel_cdbus_2 <= (~_sel_cdbus_2_29)
    _data_3_in_30 = ((use_dtlb_window[0].replicate(65) & dtlb0_tte_data) | (use_dtlb_window[1].replicate(65) & dtlb1_tte_data))
    _data_3_in_31 = ((_data_3_in_30 | (sel_cdbus_2.replicate(65) & rngf_cdbus_2)) | (mra_not_tsb_cfg.replicate(65) & mra_data))
    _data_3_in_32 = ((_data_3_in_31 | (mra_sel_tsb_cfg.replicate(65) & mra_tsb_cfg)) | (rd_mra_parity_3.replicate(65) & mra_parity))
    data_3_in <= (_data_3_in_32 | (rd_tsb_ptr_3.replicate(65) & tsb_ptr_data))
    ctl_3 <= data_3[64]
    asi_rd_data <= data_2
    mmu_asi_data <= cat(
      data_3[64..63], (data_3[62] | suppress_write_3), data_3[61..50],
      ((data_3[49..48] & (~suppress_write_3.replicate(2))) | cat(lit(0, width: 1), suppress_write_3)),
      data_3[47..0]
    )
    asi_read_in <= (((mmu_asi_rd_3 | dtlb_window_used) | dtlb_window_used_last) | suppress_write_2)
    mmu_asi_read <= asi_read
    idata_in_data_access <= ((wr_itlb_data_in | wr_itlb_data_access) | wr_immu_demap)
    ddata_in_data_access <= ((wr_dtlb_data_in | wr_dtlb_data_access) | wr_dmmu_demap)
    rd_itte_in <= (((rd_tid_dec & idata_in_data_access.replicate(8)) | htc_wr_itlb_data_in) | (rd_itte & (~tlu_release_tte)))
    rd_dtte_in <= ((rd_tid_dec & ddata_in_data_access.replicate(8)) | ((prd_dtte & clear_data_in_write_) & (~wrote_dtlb_in)))
    sel_rd_dtte_hwtw_in <= (~reduce_or(rd_dtte_in))
    rd_dtte_hwtw_in <= (htc_wr_dtlb_data_in | (rd_dtte_hwtw & (~wrote_dtlb_in)))
    rd_itte <= (prd_itte & clear_data_in_write_)
    _rd_dtte_33 = ((sel_rd_dtte_hwtw.replicate(8) & rd_dtte_hwtw) & cat(dtlb_window[1].replicate(4), dtlb_window[0].replicate(4)))
    rd_dtte <= ((((~sel_rd_dtte_hwtw).replicate(8) & prd_dtte) & clear_data_in_write_) | _rd_dtte_33)
    rd_itte_last_in <= ((rd_itte & (~tlu_release_tte)) | htc_wr_itlb_data_in)
    rd_itte_last_last_in <= cat(
      (rd_itte_last[7] & (~reduce_or(rd_itte_last[6..0]))),
      (rd_itte_last[6] & (~reduce_or(rd_itte_last[5..0]))),
      (rd_itte_last[5] & (~reduce_or(rd_itte_last[4..0]))),
      (rd_itte_last[4] & (~reduce_or(rd_itte_last[3..0]))),
      (rd_itte_last[3] & (~reduce_or(rd_itte_last[2..0]))),
      (rd_itte_last[2] & (~reduce_or(rd_itte_last[1..0]))), (rd_itte_last[1] & (~rd_itte_last[0])),
      rd_itte_last[0]
    )
    rd_itte_data_in <= (rd_itte_last_last & (~reduce_or(tlu_release_tte)).replicate(8))
    rd_itte_tag_in <= (rd_itte_data & tlu_release_tte)
    rd_itte_last <= (prd_itte_last & (~tlu_release_tte))
    asi_rd_itte_tag <= rd_itte_tag
    asi_rd_itte_data <= rd_itte_data
    asi_rd_dtte <= (((~sel_rd_dtte_hwtw).replicate(7) & prd_dtte[6..0]) | (sel_rd_dtte_hwtw.replicate(7) & rd_dtte_hwtw[6..0]))
    mmu_write_itlb <= ((wr_tid_dec & (idata_in_data_access_2 & legal_data_in_page_size).replicate(8)) | htc_wr_itlb_data_in)
    _dtlb_window_34 = ((((~(ctl_1 & data_1[63])) & (~(ctl_2 & data_2[63]))) & (~(ctl_3 & data_3[63]))) & (~dtlb_window_used_last))
    dtlb_window <= _dtlb_window_34.replicate(2)
    _use_dtlb_window_35 = (dtlb_window & cat((reduce_or(rd_dtte[7..4]) & (~reduce_or(rd_dtte[3..0]))), reduce_or(rd_dtte[3..0])))
    use_dtlb_window <= (_use_dtlb_window_35 & (~mbist_run).replicate(2))
    dtlb_window_used <= reduce_or(use_dtlb_window)
    reload_done_in <= (htc_wr_itlb_data_in | (rd_dtte_hwtw & wrote_dtlb_in))
    mmu_reload_done <= reload_done
    dtlb_reload_stall_in <= reduce_or(cat(wrote_dtlb, dtlb_reload))
    mmu_dtlb_reload_stall <= dtlb_reload_stall
    dtlb_reload_in <= reduce_or(wrote_dtlb)
    mmu_dtlb_reload <= dtlb_reload
    _wr_tsb_cfg_enc_36 = (((((wr_z_tsb_cfg_0 | wr_z_tsb_cfg_1) | wr_z_tsb_cfg_2) | wr_z_tsb_cfg_3) | wr_nz_tsb_cfg_0) | wr_nz_tsb_cfg_1)
    wr_tsb_cfg_enc <= cat(
      ((_wr_tsb_cfg_enc_36 | wr_nz_tsb_cfg_2) | wr_nz_tsb_cfg_3),
      (((wr_nz_tsb_cfg_0 | wr_nz_tsb_cfg_1) | wr_nz_tsb_cfg_2) | wr_nz_tsb_cfg_3),
      (((wr_z_tsb_cfg_2 | wr_z_tsb_cfg_3) | wr_nz_tsb_cfg_2) | wr_nz_tsb_cfg_3),
      (((wr_z_tsb_cfg_1 | wr_z_tsb_cfg_3) | wr_nz_tsb_cfg_1) | wr_nz_tsb_cfg_3)
    )
    wr_z_tsb_cfg_3_4 <= ((((wr_tsb_cfg_enc_4[3] & (~wr_tsb_cfg_enc_4[2])) & wr_tsb_cfg_enc_4[1]) & wr_tsb_cfg_enc_4[0]) & reduce_or(mra_wr_en_out))
    _wr_z_tsb_cfg_2_4_37 = (((wr_tsb_cfg_enc_4[3] & (~wr_tsb_cfg_enc_4[2])) & wr_tsb_cfg_enc_4[1]) & (~wr_tsb_cfg_enc_4[0]))
    wr_z_tsb_cfg_2_4 <= (_wr_z_tsb_cfg_2_4_37 & reduce_or(mra_wr_en_out))
    _wr_z_tsb_cfg_1_4_38 = (((wr_tsb_cfg_enc_4[3] & (~wr_tsb_cfg_enc_4[2])) & (~wr_tsb_cfg_enc_4[1])) & wr_tsb_cfg_enc_4[0])
    wr_z_tsb_cfg_1_4 <= (_wr_z_tsb_cfg_1_4_38 & reduce_or(mra_wr_en_out))
    _wr_z_tsb_cfg_0_4_39 = (((wr_tsb_cfg_enc_4[3] & (~wr_tsb_cfg_enc_4[2])) & (~wr_tsb_cfg_enc_4[1])) & (~wr_tsb_cfg_enc_4[0]))
    wr_z_tsb_cfg_0_4 <= (_wr_z_tsb_cfg_0_4_39 & reduce_or(mra_wr_en_out))
    wr_nz_tsb_cfg_3_4 <= ((((wr_tsb_cfg_enc_4[3] & wr_tsb_cfg_enc_4[2]) & wr_tsb_cfg_enc_4[1]) & wr_tsb_cfg_enc_4[0]) & reduce_or(mra_wr_en_out))
    wr_nz_tsb_cfg_2_4 <= ((((wr_tsb_cfg_enc_4[3] & wr_tsb_cfg_enc_4[2]) & wr_tsb_cfg_enc_4[1]) & (~wr_tsb_cfg_enc_4[0])) & reduce_or(mra_wr_en_out))
    wr_nz_tsb_cfg_1_4 <= ((((wr_tsb_cfg_enc_4[3] & wr_tsb_cfg_enc_4[2]) & (~wr_tsb_cfg_enc_4[1])) & wr_tsb_cfg_enc_4[0]) & reduce_or(mra_wr_en_out))
    _wr_nz_tsb_cfg_0_4_40 = (((wr_tsb_cfg_enc_4[3] & wr_tsb_cfg_enc_4[2]) & (~wr_tsb_cfg_enc_4[1])) & (~wr_tsb_cfg_enc_4[0]))
    wr_nz_tsb_cfg_0_4 <= (_wr_nz_tsb_cfg_0_4_40 & reduce_or(mra_wr_en_out))
    tid_dec_4 <= cat(
      ((tid_4[2] & tid_4[1]) & tid_4[0]), ((tid_4[2] & tid_4[1]) & (~tid_4[0])),
      ((tid_4[2] & (~tid_4[1])) & tid_4[0]), ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])),
      (((~tid_4[2]) & tid_4[1]) & tid_4[0]), (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])),
      (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]), (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))
    )
    _hwtw_enables_41 = ((cat(t7_e_z, t7_e_nz) & ((data_1[58] & data_1[57]) & data_1[56]).replicate(8)) | (cat(t6_e_z, t6_e_nz) & ((data_1[58] & data_1[57]) & (~data_1[56])).replicate(8)))
    _hwtw_enables_42 = (_hwtw_enables_41 | (cat(t5_e_z, t5_e_nz) & ((data_1[58] & (~data_1[57])) & data_1[56]).replicate(8)))
    _hwtw_enables_43 = (_hwtw_enables_42 | (cat(t4_e_z, t4_e_nz) & ((data_1[58] & (~data_1[57])) & (~data_1[56])).replicate(8)))
    _hwtw_enables_44 = (_hwtw_enables_43 | (cat(t3_e_z, t3_e_nz) & (((~data_1[58]) & data_1[57]) & data_1[56]).replicate(8)))
    _hwtw_enables_45 = (_hwtw_enables_44 | (cat(t2_e_z, t2_e_nz) & (((~data_1[58]) & data_1[57]) & (~data_1[56])).replicate(8)))
    _hwtw_enables_46 = (_hwtw_enables_45 | (cat(t1_e_z, t1_e_nz) & (((~data_1[58]) & (~data_1[57])) & data_1[56]).replicate(8)))
    hwtw_enables <= (_hwtw_enables_46 | (cat(t0_e_z, t0_e_nz) & (((~data_1[58]) & (~data_1[57])) & (~data_1[56])).replicate(8)))
    _tsb_hwtw_en_1_47 = (((hwtw_enables[7] & z_tsb_cfg_3) | (hwtw_enables[6] & z_tsb_cfg_2)) | (hwtw_enables[5] & z_tsb_cfg_1))
    _tsb_hwtw_en_1_48 = (((_tsb_hwtw_en_1_47 | (hwtw_enables[4] & z_tsb_cfg_0)) | (hwtw_enables[3] & nz_tsb_cfg_3)) | (hwtw_enables[2] & nz_tsb_cfg_2))
    tsb_hwtw_en_1 <= ((_tsb_hwtw_en_1_48 | (hwtw_enables[1] & nz_tsb_cfg_1)) | (hwtw_enables[0] & nz_tsb_cfg_0))
    htc_tid_dec <= cat(
      (htc_mra_addr_lat_dout[3] & htc_mra_addr_lat_dout[2]),
      (htc_mra_addr_lat_dout[3] & (~htc_mra_addr_lat_dout[2])),
      ((~htc_mra_addr_lat_dout[3]) & htc_mra_addr_lat_dout[2]),
      ((~htc_mra_addr_lat_dout[3]) & (~htc_mra_addr_lat_dout[2]))
    )
    _htc_enables_1_2_49 = ((cat(t7_e_z, t7_e_nz) & htc_tid_dec[3].replicate(8)) | (cat(t6_e_z, t6_e_nz) & htc_tid_dec[2].replicate(8)))
    htc_enables_1_2 <= ((_htc_enables_1_2_49 | (cat(t5_e_z, t5_e_nz) & htc_tid_dec[1].replicate(8))) | (cat(t4_e_z, t4_e_nz) & htc_tid_dec[0].replicate(8)))
    _htc_enables_0_2_50 = ((cat(t3_e_z, t3_e_nz) & htc_tid_dec[3].replicate(8)) | (cat(t2_e_z, t2_e_nz) & htc_tid_dec[2].replicate(8)))
    htc_enables_0_2 <= ((_htc_enables_0_2_50 | (cat(t1_e_z, t1_e_nz) & htc_tid_dec[1].replicate(8))) | (cat(t0_e_z, t0_e_nz) & htc_tid_dec[0].replicate(8)))
    htc_sel_tsb_cfg <= cat(
      ((~htc_mra_addr_lat_dout[1]) & htc_mra_addr_lat_dout[0]),
      ((~htc_mra_addr_lat_dout[1]) & (~htc_mra_addr_lat_dout[0])),
      (htc_mra_addr_lat_dout[1] & htc_mra_addr_lat_dout[0]),
      (htc_mra_addr_lat_dout[1] & (~htc_mra_addr_lat_dout[0]))
    )
    _htc_hwtw_en_1_2_51 = ((htc_enables_1_2[7..6] & htc_sel_tsb_cfg[3].replicate(2)) | (htc_enables_1_2[5..4] & htc_sel_tsb_cfg[2].replicate(2)))
    htc_hwtw_en_1_2 <= ((_htc_hwtw_en_1_2_51 | (htc_enables_1_2[3..2] & htc_sel_tsb_cfg[1].replicate(2))) | (htc_enables_1_2[1..0] & htc_sel_tsb_cfg[0].replicate(2)))
    _htc_hwtw_en_0_2_52 = ((htc_enables_0_2[7..6] & htc_sel_tsb_cfg[3].replicate(2)) | (htc_enables_0_2[5..4] & htc_sel_tsb_cfg[2].replicate(2)))
    htc_hwtw_en_0_2 <= ((_htc_hwtw_en_0_2_52 | (htc_enables_0_2[3..2] & htc_sel_tsb_cfg[1].replicate(2))) | (htc_enables_0_2[1..0] & htc_sel_tsb_cfg[0].replicate(2)))
    asi_tsb_hwtw_enable_1 <= htc_hwtw_en_1_2
    asi_tsb_hwtw_enable_0 <= htc_hwtw_en_0_2
    index_in <= (asd0_itte_index | asd1_itte_index)
    asi_error_scau <= (error_enable & error_scau)
    asi_error_mrau <= (error_enable & error_mrau)
    asi_error_mask <= error_mask
    i_tag_access_exc <= cat(
      ((tag_access_tid_1 == lit(3, width: 2)) & i_tag_access_1),
      ((tag_access_tid_1 == lit(2, width: 2)) & i_tag_access_1),
      ((tag_access_tid_1 == lit(1, width: 2)) & i_tag_access_1),
      ((tag_access_tid_1 == lit(0, width: 2)) & i_tag_access_1),
      ((tag_access_tid_0 == lit(3, width: 2)) & i_tag_access_0),
      ((tag_access_tid_0 == lit(2, width: 2)) & i_tag_access_0),
      ((tag_access_tid_0 == lit(1, width: 2)) & i_tag_access_0),
      ((tag_access_tid_0 == lit(0, width: 2)) & i_tag_access_0)
    )
    d_tag_access_exc <= cat(
      ((tag_access_tid_1 == lit(3, width: 2)) & d_tag_access_1),
      ((tag_access_tid_1 == lit(2, width: 2)) & d_tag_access_1),
      ((tag_access_tid_1 == lit(1, width: 2)) & d_tag_access_1),
      ((tag_access_tid_1 == lit(0, width: 2)) & d_tag_access_1),
      ((tag_access_tid_0 == lit(3, width: 2)) & d_tag_access_0),
      ((tag_access_tid_0 == lit(2, width: 2)) & d_tag_access_0),
      ((tag_access_tid_0 == lit(1, width: 2)) & d_tag_access_0),
      ((tag_access_tid_0 == lit(0, width: 2)) & d_tag_access_0)
    )
    asi_i_tag_access_en <= (((i_tag_access_exc | a_wr_immu_tag_access) | a_wr_immu_demap) | htc_itlb_clken)
    asi_d_tag_access_en <= (((d_tag_access_exc | a_wr_dmmu_tag_access) | a_wr_dmmu_demap) | htc_dtlb_clken)
    asi_i_data_in_en <= (((a_wr_itlb_data_in | a_wr_itlb_data_access) | a_wr_immu_demap) | htc_itlb_clken)
    asi_d_data_in_en <= (((a_wr_dtlb_data_in | a_wr_dtlb_data_access) | a_wr_dmmu_demap) | htc_dtlb_clken)
    write_stp <= (wr_t_p_c_2.replicate(8) & wr_tid_dec)
    stp_in <= ((write_stp & data_1[0].replicate(8)) | ((~write_stp) & stp))
    set_htp <= (tlu_iht_request | tlu_dht_request)
    _clr_htp_53 = ((((tlu_release_tte | (rd_dtte_hwtw & wrote_dtlb_in)) | mmu_i_unauth_access) | mmu_i_tsb_miss) | mmu_d_tsb_miss)
    clr_htp <= ((((_clr_htp_53 | mmu_i_tte_outofrange) | mmu_d_tte_outofrange) | mmu_i_eccerr) | mmu_d_eccerr)
    htp_in <= (set_htp | (htp & (~clr_htp)))
    rd_t_p_c_data <= cat(lit(0, width: 1).replicate(63), reduce_or((stp & wr_tid_dec)))
    rd_t_p_s_data <= cat(lit(0, width: 1).replicate(24), htp, lit(0, width: 1).replicate(24), stp)
    stg1_en_lat_scanin <= scan_in
    stg2_en_lat_scanin <= stg1_en_lat_scanout
    stg3_en_lat_scanin <= stg2_en_lat_scanout
    stg4_en_lat_scanin <= stg3_en_lat_scanout
    mbist_run_lat_scanin <= stg4_en_lat_scanout
    mra0_wr_en_lat_scanin <= mbist_run_lat_scanout
    mra1_wr_en_lat_scanin <= mra0_wr_en_lat_scanout
    scp0_wr_en_lat_scanin <= mra1_wr_en_lat_scanout
    scp1_wr_en_lat_scanin <= scp0_wr_en_lat_scanout
    mbist_addr_lat_scanin <= scp1_wr_en_lat_scanout
    mbist_wdata_lat_scanin <= mbist_addr_lat_scanout
    mra0_rd_en_lat_scanin <= mbist_wdata_lat_scanout
    mra1_rd_en_lat_scanin <= mra0_rd_en_lat_scanout
    scp0_rd_en_lat_scanin <= mra1_rd_en_lat_scanout
    scp1_rd_en_lat_scanin <= scp0_rd_en_lat_scanout
    mbist_cmpsel_lat_scanin <= scp1_rd_en_lat_scanout
    mra0_wr_en_2_lat_scanin <= mbist_cmpsel_lat_scanout
    mra1_wr_en_2_lat_scanin <= mra0_wr_en_2_lat_scanout
    mra0_rd_en_2_lat_scanin <= mra1_wr_en_2_lat_scanout
    mra1_rd_en_2_lat_scanin <= mra0_rd_en_2_lat_scanout
    scp0_rd_en_2_lat_scanin <= mra1_rd_en_2_lat_scanout
    scp1_rd_en_2_lat_scanin <= scp0_rd_en_2_lat_scanout
    mbist_addr_2_lat_scanin <= scp1_rd_en_2_lat_scanout
    mbist_cmpsel_2_lat_scanin <= mbist_addr_2_lat_scanout
    mbist_compare_data_lat_scanin <= mbist_cmpsel_2_lat_scanout
    mra0_rd_en_3_lat_scanin <= mbist_compare_data_lat_scanout
    mra1_rd_en_3_lat_scanin <= mra0_rd_en_3_lat_scanout
    scp0_rd_en_3_lat_scanin <= mra1_rd_en_3_lat_scanout
    scp1_rd_en_3_lat_scanin <= scp0_rd_en_3_lat_scanout
    mra0_rd_en_4_lat_scanin <= scp1_rd_en_3_lat_scanout
    mra1_rd_en_4_lat_scanin <= mra0_rd_en_4_lat_scanout
    mra0_fail_lat_scanin <= mra1_rd_en_4_lat_scanout
    mra1_fail_lat_scanin <= mra0_fail_lat_scanout
    scp0_fail_lat_scanin <= mra1_fail_lat_scanout
    scp1_fail_lat_scanin <= scp0_fail_lat_scanout
    rng_stg1_data_scanin <= scp1_fail_lat_scanout
    ctl_1_lat_scanin <= rng_stg1_data_scanout
    scp_ctl_lat_scanin <= ctl_1_lat_scanout
    rd_scratchpad_4_lat_scanin <= scp_ctl_lat_scanout
    req_grant_lat_scanin <= rd_scratchpad_4_lat_scanout
    mra_addr_lat_scanin <= req_grant_lat_scanout
    mra_rd_en_lat_scanin <= mra_addr_lat_scanout
    mra_wr_en_lat_scanin <= mra_rd_en_lat_scanout
    mra_wr_en_4_lat_scanin <= mra_wr_en_lat_scanout
    mra_sel_lat_scanin <= mra_wr_en_4_lat_scanout
    stg2_data_lat_scanin <= mra_sel_lat_scanout
    stg2_ctl_lat_scanin <= stg2_data_lat_scanout
    dae_req_lat_scanin <= stg2_ctl_lat_scanout
    check_ecc_lat_scanin <= dae_req_lat_scanout
    pmra_to_r4_lat_scanin <= check_ecc_lat_scanout
    tid_4_lat_scanin <= pmra_to_r4_lat_scanout
    sca_index_lat_scanin <= tid_4_lat_scanout
    rng_stg3_scanin <= sca_index_lat_scanout
    stg3_ctl_lat_scanin <= rng_stg3_scanout
    asi_read_lat_scanin <= stg3_ctl_lat_scanout
    rd_tte_lat_scanin <= asi_read_lat_scanout
    idata_in_data_access_2_lat_scanin <= rd_tte_lat_scanout
    rd_itte_lat_scanin <= idata_in_data_access_2_lat_scanout
    dtlb_window_used_last_lat_scanin <= rd_itte_lat_scanout
    wrote_dtlb_tg1_lat_scanin <= dtlb_window_used_last_lat_scanout
    wrote_dtlb_tg0_lat_scanin <= wrote_dtlb_tg1_lat_scanout
    reload_done_tg1_lat_scanin <= wrote_dtlb_tg0_lat_scanout
    reload_done_tg0_lat_scanin <= reload_done_tg1_lat_scanout
    dtlb_reload_stall_lat_scanin <= reload_done_tg0_lat_scanout
    dtlb_reload_lat_scanin <= dtlb_reload_stall_lat_scanout
    wr_tsb_cfg_lat_scanin <= dtlb_reload_lat_scanout
    tsb_hwtw_en_lat_scanin <= wr_tsb_cfg_lat_scanout
    htc_mra_addr_lat_scanin <= tsb_hwtw_en_lat_scanout
    data_access_index_lat_scanin <= htc_mra_addr_lat_scanout
    error_inject_lat_scanin <= data_access_index_lat_scanout
    tag_access_tid_0_lat_scanin <= error_inject_lat_scanout
    i_tag_access_0_lat_scanin <= tag_access_tid_0_lat_scanout
    d_tag_access_0_lat_scanin <= i_tag_access_0_lat_scanout
    tag_access_tid_1_lat_scanin <= d_tag_access_0_lat_scanout
    i_tag_access_1_lat_scanin <= tag_access_tid_1_lat_scanout
    d_tag_access_1_lat_scanin <= i_tag_access_1_lat_scanout
    stp_lat_scanin <= d_tag_access_1_lat_scanout
    htp_lat_scanin <= stp_lat_scanout
    spares_scanin <= htp_lat_scanout
    scan_out <= spares_scanout
    hwtw_config_0_lat_wmr_scanin <= wmr_scan_in
    hwtw_config_1_lat_wmr_scanin <= hwtw_config_0_lat_wmr_scanout
    hwtw_config_2_lat_wmr_scanin <= hwtw_config_1_lat_wmr_scanout
    hwtw_config_3_lat_wmr_scanin <= hwtw_config_2_lat_wmr_scanout
    hwtw_config_4_lat_wmr_scanin <= hwtw_config_3_lat_wmr_scanout
    hwtw_config_5_lat_wmr_scanin <= hwtw_config_4_lat_wmr_scanout
    hwtw_config_6_lat_wmr_scanin <= hwtw_config_5_lat_wmr_scanout
    hwtw_config_7_lat_wmr_scanin <= hwtw_config_6_lat_wmr_scanout
    hw_tw_e_lat_wmr_scanin <= hwtw_config_7_lat_wmr_scanout
    wmr_scan_out <= hw_tw_e_lat_wmr_scanout
    free_clken_l1en <= lit(1, width: 1)
    mbist_addr <= mbist_addr_lat_dout
    mbist_wdata <= mbist_wdata_lat_dout
    mbist_cmpsel <= mbist_cmpsel_lat_dout
    mbist_addr_2 <= mbist_addr_2_lat_dout
    mbist_cmpsel_2 <= mbist_cmpsel_2_lat_dout
    mbist_compare_data_lat_din <= cat(mbist_wdata, mbist_wdata_2, compare_data_in)
    compare_data <= mbist_compare_data_lat_dout[7..0]
    mbist_wdata_3 <= mbist_compare_data_lat_dout[15..8]
    mbist_wdata_2 <= mbist_compare_data_lat_dout[23..16]
    hwtw_config_0 <= hwtw_config_0_lat_dout
    hwtw_config_1 <= hwtw_config_1_lat_dout
    hwtw_config_2 <= hwtw_config_2_lat_dout
    hwtw_config_3 <= hwtw_config_3_lat_dout
    hwtw_config_4 <= hwtw_config_4_lat_dout
    hwtw_config_5 <= hwtw_config_5_lat_dout
    hwtw_config_6 <= hwtw_config_6_lat_dout
    hwtw_config_7 <= hwtw_config_7_lat_dout
    data_1 <= rng_stg1_data_dout
    ctl_1_lat_din <= lsu_rngf_cdbus[64]
    scp_ctl_lat_din <= cat(rd_sca_ecc, rd_sca_data, rd_scratchpad, rd_scratchpad_2, wr_scratchpad)
    wr_scratchpad_2 <= scp_ctl_lat_dout[0]
    rd_scratchpad_3 <= scp_ctl_lat_dout[1]
    rd_scratchpad_2 <= scp_ctl_lat_dout[2]
    rd_sca_data_2 <= scp_ctl_lat_dout[3]
    rd_sca_ecc_2 <= scp_ctl_lat_dout[4]
    mra_addr_lat_din <= cat(mra_addr_1, mra_addr_2, mra_addr_3)
    mra_addr_4 <= mra_addr_lat_dout[4..0]
    mra_addr_3 <= mra_addr_lat_dout[9..5]
    mra_addr_2 <= mra_addr_lat_dout[14..10]
    mra_rd_en_lat_din <= cat(mra_rd_en, mra_to_r3_in_in, mra_to_r3_in)
    pmra_to_r3 <= mra_rd_en_lat_dout[1..0]
    pmra_to_r3_in <= mra_rd_en_lat_dout[3..2]
    mra_rd_en_last <= mra_rd_en_lat_dout[5..4]
    mra_wr_en_lat_din <= cat(mra_wr_en_1, mra_wr_en_3_in)
    mra_wr_en_3 <= mra_wr_en_lat_dout[1..0]
    mra_wr_en_2 <= mra_wr_en_lat_dout[3..2]
    mra_wr_en_4 <= mra_wr_en_4_lat_dout
    mra_sel_lat_din <= cat(
      mra_sel_tsb_cfg_0_2_1, mra_sel_tsb_cfg_1_3_1, mra_sel_real_range_1, mra_sel_physical_offset_1,
      mra_sel_tsb_cfg_0_2_2, mra_sel_tsb_cfg_1_3_2, mra_sel_real_range_2, mra_sel_physical_offset_2
    )
    mra_sel_physical_offset_3 <= mra_sel_lat_dout[0]
    mra_sel_real_range_3 <= mra_sel_lat_dout[1]
    mra_sel_tsb_cfg_1_3_3 <= mra_sel_lat_dout[2]
    mra_sel_tsb_cfg_0_2_3 <= mra_sel_lat_dout[3]
    mra_sel_physical_offset_2 <= mra_sel_lat_dout[4]
    mra_sel_real_range_2 <= mra_sel_lat_dout[5]
    mra_sel_tsb_cfg_1_3_2 <= mra_sel_lat_dout[6]
    mra_sel_tsb_cfg_0_2_2 <= mra_sel_lat_dout[7]
    data_2 <= stg2_data_lat_dout
    stg2_ctl_lat_din <= cat(
      ctl_1, mmu_asi_rd_1, asd_asi_rd_1, rd_tsb_ptr_1, rd_mra_parity, wr_immu_tag_access,
      wr_itlb_data_in, wr_itlb_data_access, wr_immu_demap, wr_dmmu_tag_access, wr_dmmu_demap,
      wr_dtlb_data_in, wr_dtlb_data_access, wr_p_context_0, wr_partition_id, hwtwconfig
    )
    hwtwconfig_2 <= stg2_ctl_lat_dout[0]
    wr_partition_id_2 <= stg2_ctl_lat_dout[1]
    wr_p_context_0_2 <= stg2_ctl_lat_dout[2]
    wr_dtlb_data_access_2 <= stg2_ctl_lat_dout[3]
    wr_dtlb_data_in_2 <= stg2_ctl_lat_dout[4]
    wr_dmmu_demap_2 <= stg2_ctl_lat_dout[5]
    wr_dmmu_tag_access_2 <= stg2_ctl_lat_dout[6]
    wr_immu_demap_2 <= stg2_ctl_lat_dout[7]
    wr_itlb_data_access_2 <= stg2_ctl_lat_dout[8]
    wr_itlb_data_in_2 <= stg2_ctl_lat_dout[9]
    wr_immu_tag_access_2 <= stg2_ctl_lat_dout[10]
    rd_mra_parity_2 <= stg2_ctl_lat_dout[11]
    rd_tsb_ptr_2 <= stg2_ctl_lat_dout[12]
    asd_asi_rd_2 <= stg2_ctl_lat_dout[13]
    mmu_asi_rd_2 <= stg2_ctl_lat_dout[14]
    ctl_2 <= stg2_ctl_lat_dout[15]
    pmra_to_r4 <= pmra_to_r4_lat_dout
    tid_4_lat_din <= data_3[58..56]
    tid_4 <= tid_4_lat_dout
    sca_index_lat_din <= data_3[5..3]
    sca_index <= sca_index_lat_dout
    data_3 <= rng_stg3_dout
    stg3_ctl_lat_din <= cat(mmu_asi_rd_2, rd_tsb_ptr_2, rd_mra_parity_2)
    rd_mra_parity_3 <= stg3_ctl_lat_dout[0]
    rd_tsb_ptr_3 <= stg3_ctl_lat_dout[1]
    mmu_asi_rd_3 <= stg3_ctl_lat_dout[2]
    rd_tte_lat_din <= cat(rd_itte_in, rd_dtte_in, sel_rd_dtte_hwtw_in, rd_dtte_hwtw_in)
    rd_dtte_hwtw <= rd_tte_lat_dout[7..0]
    sel_rd_dtte_hwtw <= rd_tte_lat_dout[8]
    prd_dtte <= rd_tte_lat_dout[16..9]
    prd_itte <= rd_tte_lat_dout[24..17]
    rd_itte_lat_din <= cat(rd_itte_last_in, rd_itte_last_last_in, rd_itte_data_in, rd_itte_tag_in)
    rd_itte_tag <= rd_itte_lat_dout[7..0]
    rd_itte_data <= rd_itte_lat_dout[15..8]
    rd_itte_last_last <= rd_itte_lat_dout[23..16]
    prd_itte_last <= rd_itte_lat_dout[31..24]
    wrote_dtlb_tg1_lat_din <= cat(wrote_dtlb_in_7_7, wrote_dtlb_in_6_6, wrote_dtlb_in_5_5, wrote_dtlb_in_4_4)
    wrote_dtlb_tg0_lat_din <= cat(wrote_dtlb_in_3_3, wrote_dtlb_in_2_2, wrote_dtlb_in_1_1, wrote_dtlb_in_0_0)
    reload_done_tg1_lat_din <= reload_done_in[7..4]
    reload_done_tg0_lat_din <= reload_done_in[3..0]
    wr_tsb_cfg_lat_din <= cat(wr_tsb_cfg_enc, wr_tsb_cfg_enc_2, wr_tsb_cfg_enc_3)
    wr_tsb_cfg_enc_4 <= wr_tsb_cfg_lat_dout[3..0]
    wr_tsb_cfg_enc_3 <= wr_tsb_cfg_lat_dout[7..4]
    wr_tsb_cfg_enc_2 <= wr_tsb_cfg_lat_dout[11..8]
    hw_tw_e_lat_din <= cat(
      t7_e_z_in, t7_e_nz_in, t6_e_z_in, t6_e_nz_in, t5_e_z_in, t5_e_nz_in, t4_e_z_in, t4_e_nz_in,
      t3_e_z_in, t3_e_nz_in, t2_e_z_in, t2_e_nz_in, t1_e_z_in, t1_e_nz_in, t0_e_z_in, t0_e_nz_in
    )
    t0_e_nz <= hw_tw_e_lat_dout[3..0]
    t0_e_z <= hw_tw_e_lat_dout[7..4]
    t1_e_nz <= hw_tw_e_lat_dout[11..8]
    t1_e_z <= hw_tw_e_lat_dout[15..12]
    t2_e_nz <= hw_tw_e_lat_dout[19..16]
    t2_e_z <= hw_tw_e_lat_dout[23..20]
    t3_e_nz <= hw_tw_e_lat_dout[27..24]
    t3_e_z <= hw_tw_e_lat_dout[31..28]
    t4_e_nz <= hw_tw_e_lat_dout[35..32]
    t4_e_z <= hw_tw_e_lat_dout[39..36]
    t5_e_nz <= hw_tw_e_lat_dout[43..40]
    t5_e_z <= hw_tw_e_lat_dout[47..44]
    t6_e_nz <= hw_tw_e_lat_dout[51..48]
    t6_e_z <= hw_tw_e_lat_dout[55..52]
    t7_e_nz <= hw_tw_e_lat_dout[59..56]
    t7_e_z <= hw_tw_e_lat_dout[63..60]
    tsb_hwtw_en_lat_din <= cat(tsb_hwtw_en_1, tsb_hwtw_en_2)
    tsb_hwtw_en_3 <= tsb_hwtw_en_lat_dout[0]
    tsb_hwtw_en_2 <= tsb_hwtw_en_lat_dout[1]
    htc_mra_addr_lat_din <= cat(htc_mra_addr_in[4..3], htc_mra_addr_in[1..0])
    mmu_index <= data_access_index_lat_dout
    error_inject_lat_din <= cat(error_inject_enable, error_inject_scau, error_inject_mrau, error_inject_mask)
    error_mask <= error_inject_lat_dout[7..0]
    error_mrau <= error_inject_lat_dout[8]
    error_scau <= error_inject_lat_dout[9]
    error_enable <= error_inject_lat_dout[10]
    tag_access_tid_0 <= tag_access_tid_0_lat_dout
    tag_access_tid_1 <= tag_access_tid_1_lat_dout
    stp <= stp_lat_dout
    htp <= htp_lat_dout
    _hwtw_config_muxed_1_0_54 = ((rd_hwtw_config_dec[0].replicate(2) & hwtw_config_0) | (rd_hwtw_config_dec[1].replicate(2) & hwtw_config_1))
    _hwtw_config_muxed_1_0_55 = ((_hwtw_config_muxed_1_0_54 | (rd_hwtw_config_dec[2].replicate(2) & hwtw_config_2)) | (rd_hwtw_config_dec[3].replicate(2) & hwtw_config_3))
    _hwtw_config_muxed_1_0_56 = ((_hwtw_config_muxed_1_0_55 | (rd_hwtw_config_dec[4].replicate(2) & hwtw_config_4)) | (rd_hwtw_config_dec[5].replicate(2) & hwtw_config_5))
    hwtw_config_muxed_1_0 <= ((_hwtw_config_muxed_1_0_56 | (rd_hwtw_config_dec[6].replicate(2) & hwtw_config_6)) | (rd_hwtw_config_dec[7].replicate(2) & hwtw_config_7))
    hwtw_config_muxed <= cat(lit(0, width: 62), hwtw_config_muxed_1_0)
    _mra_rd_addr_0_0_57 = ((((((z_tsb_cfg_2 | z_tsb_cfg_3) | nz_tsb_cfg_2) | nz_tsb_cfg_3) | itsb_ptr_2) | itsb_ptr_3) | dtsb_ptr_2)
    _mra_rd_addr_0_0_58 = (((((_mra_rd_addr_0_0_57 | dtsb_ptr_3) | real_range_1) | real_range_3) | physical_offset_1) | physical_offset_3)
    mra_rd_addr_0_0 <= (_mra_rd_addr_0_0_58 | (rd_mra_parity & data_1[3]))
    mra_rd_addr_1_1 <= (mra_rd_addr0_1_1 | mra_rd_addr1_1_1)
    _mra_rd_addr_2_2_59 = (((((real_range_0 | real_range_1) | real_range_2) | real_range_3) | physical_offset_0) | physical_offset_1)
    mra_rd_addr_2_2 <= (((_mra_rd_addr_2_2_59 | physical_offset_2) | physical_offset_3) | (rd_mra_parity & data_1[5]))
    mra_rd_addr_4_3 <= data_1[57..56]
    mra_rd_addr <= cat(mra_rd_addr_4_3, mra_rd_addr_2_2, mra_rd_addr_1_1, mra_rd_addr_0_0)
    mra_rd_addr0_0_0 <= mra_rd_addr_0_0
    _mra_rd_addr0_1_1_60 = (((((nz_tsb_cfg_0 | nz_tsb_cfg_1) | nz_tsb_cfg_2) | nz_tsb_cfg_3) | real_range_2) | real_range_3)
    mra_rd_addr0_1_1 <= (((_mra_rd_addr0_1_1_60 | physical_offset_2) | physical_offset_3) | (rd_mra_parity & data_1[4]))
    mra_rd_addr0_4_2 <= cat(mra_rd_addr_4_3, mra_rd_addr_2_2)
    mra_rd_addr0 <= cat(mra_rd_addr0_4_2, mra_rd_addr0_1_1, mra_rd_addr0_0_0)
    mra_rd_addr1_0_0 <= mra_rd_addr_0_0
    mra_rd_addr1_1_1 <= (((_mra_rd_addr0_1_1_60 | physical_offset_2) | physical_offset_3) | (rd_mra_parity & data_1[4]))
    mra_rd_addr1_4_2 <= cat(mra_rd_addr_4_3, mra_rd_addr_2_2)
    mra_rd_addr1 <= cat(mra_rd_addr1_4_2, mra_rd_addr1_1_1, mra_rd_addr1_0_0)
    mra_addr_1_0_0 <= mra_rd_addr_0_0
    mra_addr_1_1_1 <= (mra_rd_addr_1_1 | tsb_ptr_addr)
    mra_addr_1_4_2 <= cat(mra_rd_addr_4_3, mra_rd_addr_2_2)
    mra_addr_1 <= cat(mra_addr_1_4_2, mra_addr_1_1_1, mra_addr_1_0_0)
    wrote_dtlb_in_0_0 <= (use_dtlb_window[0] & rd_dtte[0])
    wrote_dtlb_in_1_1 <= ((use_dtlb_window[0] & rd_dtte[1]) & (~rd_dtte[0]))
    wrote_dtlb_in_2_2 <= ((use_dtlb_window[0] & rd_dtte[2]) & (~reduce_or(rd_dtte[1..0])))
    wrote_dtlb_in_3_3 <= ((use_dtlb_window[0] & rd_dtte[3]) & (~reduce_or(rd_dtte[2..0])))
    wrote_dtlb_in_4_4 <= (use_dtlb_window[1] & rd_dtte[4])
    wrote_dtlb_in_5_5 <= ((use_dtlb_window[1] & rd_dtte[5]) & (~rd_dtte[4]))
    wrote_dtlb_in_6_6 <= ((use_dtlb_window[1] & rd_dtte[6]) & (~reduce_or(rd_dtte[5..4])))
    wrote_dtlb_in_7_7 <= ((use_dtlb_window[1] & rd_dtte[7]) & (~reduce_or(rd_dtte[6..4])))
    wrote_dtlb_in <= cat(
      wrote_dtlb_in_7_7, wrote_dtlb_in_6_6, wrote_dtlb_in_5_5, wrote_dtlb_in_4_4, wrote_dtlb_in_3_3,
      wrote_dtlb_in_2_2, wrote_dtlb_in_1_1, wrote_dtlb_in_0_0
    )
    t7_e_z_in_0_0 <= ((t7_e_z[0] & (~(wr_z_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_z_in_1_1 <= ((t7_e_z[1] & (~(wr_z_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_z_in_2_2 <= ((t7_e_z[2] & (~(wr_z_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_z_in_3_3 <= ((t7_e_z[3] & (~(wr_z_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_z_in <= cat(t7_e_z_in_3_3, t7_e_z_in_2_2, t7_e_z_in_1_1, t7_e_z_in_0_0)
    t7_e_nz_in_0_0 <= ((t7_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_nz_in_1_1 <= ((t7_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_nz_in_2_2 <= ((t7_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_nz_in_3_3 <= ((t7_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & tid_4[0]))))
    t7_e_nz_in <= cat(t7_e_nz_in_3_3, t7_e_nz_in_2_2, t7_e_nz_in_1_1, t7_e_nz_in_0_0)
    t6_e_z_in_0_0 <= ((t6_e_z[0] & (~(wr_z_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_z_in_1_1 <= ((t6_e_z[1] & (~(wr_z_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_z_in_2_2 <= ((t6_e_z[2] & (~(wr_z_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_z_in_3_3 <= ((t6_e_z[3] & (~(wr_z_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_z_in <= cat(t6_e_z_in_3_3, t6_e_z_in_2_2, t6_e_z_in_1_1, t6_e_z_in_0_0)
    t6_e_nz_in_0_0 <= ((t6_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_nz_in_1_1 <= ((t6_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_nz_in_2_2 <= ((t6_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_nz_in_3_3 <= ((t6_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & ((tid_4[2] & tid_4[1]) & (~tid_4[0])))))
    t6_e_nz_in <= cat(t6_e_nz_in_3_3, t6_e_nz_in_2_2, t6_e_nz_in_1_1, t6_e_nz_in_0_0)
    t5_e_z_in_0_0 <= ((t5_e_z[0] & (~(wr_z_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_z_in_1_1 <= ((t5_e_z[1] & (~(wr_z_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_z_in_2_2 <= ((t5_e_z[2] & (~(wr_z_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_z_in_3_3 <= ((t5_e_z[3] & (~(wr_z_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_z_in <= cat(t5_e_z_in_3_3, t5_e_z_in_2_2, t5_e_z_in_1_1, t5_e_z_in_0_0)
    t5_e_nz_in_0_0 <= ((t5_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_nz_in_1_1 <= ((t5_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_nz_in_2_2 <= ((t5_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_nz_in_3_3 <= ((t5_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & tid_4[0]))))
    t5_e_nz_in <= cat(t5_e_nz_in_3_3, t5_e_nz_in_2_2, t5_e_nz_in_1_1, t5_e_nz_in_0_0)
    t4_e_z_in_0_0 <= ((t4_e_z[0] & (~(wr_z_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_z_in_1_1 <= ((t4_e_z[1] & (~(wr_z_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_z_in_2_2 <= ((t4_e_z[2] & (~(wr_z_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_z_in_3_3 <= ((t4_e_z[3] & (~(wr_z_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_z_in <= cat(t4_e_z_in_3_3, t4_e_z_in_2_2, t4_e_z_in_1_1, t4_e_z_in_0_0)
    t4_e_nz_in_0_0 <= ((t4_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_nz_in_1_1 <= ((t4_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_nz_in_2_2 <= ((t4_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_nz_in_3_3 <= ((t4_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & ((tid_4[2] & (~tid_4[1])) & (~tid_4[0])))))
    t4_e_nz_in <= cat(t4_e_nz_in_3_3, t4_e_nz_in_2_2, t4_e_nz_in_1_1, t4_e_nz_in_0_0)
    t3_e_z_in_0_0 <= ((t3_e_z[0] & (~(wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_z_in_1_1 <= ((t3_e_z[1] & (~(wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_z_in_2_2 <= ((t3_e_z[2] & (~(wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_z_in_3_3 <= ((t3_e_z[3] & (~(wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_z_in <= cat(t3_e_z_in_3_3, t3_e_z_in_2_2, t3_e_z_in_1_1, t3_e_z_in_0_0)
    t3_e_nz_in_0_0 <= ((t3_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_nz_in_1_1 <= ((t3_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_nz_in_2_2 <= ((t3_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_nz_in_3_3 <= ((t3_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & tid_4[0]))))
    t3_e_nz_in <= cat(t3_e_nz_in_3_3, t3_e_nz_in_2_2, t3_e_nz_in_1_1, t3_e_nz_in_0_0)
    t2_e_z_in_0_0 <= ((t2_e_z[0] & (~(wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_z_in_1_1 <= ((t2_e_z[1] & (~(wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_z_in_2_2 <= ((t2_e_z[2] & (~(wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_z_in_3_3 <= ((t2_e_z[3] & (~(wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_z_in <= cat(t2_e_z_in_3_3, t2_e_z_in_2_2, t2_e_z_in_1_1, t2_e_z_in_0_0)
    t2_e_nz_in_0_0 <= ((t2_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_nz_in_1_1 <= ((t2_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_nz_in_2_2 <= ((t2_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_nz_in_3_3 <= ((t2_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & tid_4[1]) & (~tid_4[0])))))
    t2_e_nz_in <= cat(t2_e_nz_in_3_3, t2_e_nz_in_2_2, t2_e_nz_in_1_1, t2_e_nz_in_0_0)
    t1_e_z_in_0_0 <= ((t1_e_z[0] & (~(wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_z_in_1_1 <= ((t1_e_z[1] & (~(wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_z_in_2_2 <= ((t1_e_z[2] & (~(wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_z_in_3_3 <= ((t1_e_z[3] & (~(wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_z_in <= cat(t1_e_z_in_3_3, t1_e_z_in_2_2, t1_e_z_in_1_1, t1_e_z_in_0_0)
    t1_e_nz_in_0_0 <= ((t1_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_nz_in_1_1 <= ((t1_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_nz_in_2_2 <= ((t1_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_nz_in_3_3 <= ((t1_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0])))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & tid_4[0]))))
    t1_e_nz_in <= cat(t1_e_nz_in_3_3, t1_e_nz_in_2_2, t1_e_nz_in_1_1, t1_e_nz_in_0_0)
    t0_e_z_in_0_0 <= ((t0_e_z[0] & (~(wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_z_in_1_1 <= ((t0_e_z[1] & (~(wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_z_in_2_2 <= ((t0_e_z[2] & (~(wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_z_in_3_3 <= ((t0_e_z[3] & (~(wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_z_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_z_in <= cat(t0_e_z_in_3_3, t0_e_z_in_2_2, t0_e_z_in_1_1, t0_e_z_in_0_0)
    t0_e_nz_in_0_0 <= ((t0_e_nz[0] & (~(wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_0_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_nz_in_1_1 <= ((t0_e_nz[1] & (~(wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_1_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_nz_in_2_2 <= ((t0_e_nz[2] & (~(wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_2_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_nz_in_3_3 <= ((t0_e_nz[3] & (~(wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0]))))) | (data_3[63] & (wr_nz_tsb_cfg_3_4 & (((~tid_4[2]) & (~tid_4[1])) & (~tid_4[0])))))
    t0_e_nz_in <= cat(t0_e_nz_in_3_3, t0_e_nz_in_2_2, t0_e_nz_in_1_1, t0_e_nz_in_0_0)
    mmu_hw_tw_enable_0_0 <= reduce_or(cat(t0_e_z, t0_e_nz))
    mmu_hw_tw_enable_1_1 <= reduce_or(cat(t1_e_z, t1_e_nz))
    mmu_hw_tw_enable_2_2 <= reduce_or(cat(t2_e_z, t2_e_nz))
    mmu_hw_tw_enable_3_3 <= reduce_or(cat(t3_e_z, t3_e_nz))
    mmu_hw_tw_enable_4_4 <= reduce_or(cat(t4_e_z, t4_e_nz))
    mmu_hw_tw_enable_5_5 <= reduce_or(cat(t5_e_z, t5_e_nz))
    mmu_hw_tw_enable_6_6 <= reduce_or(cat(t6_e_z, t6_e_nz))
    mmu_hw_tw_enable_7_7 <= reduce_or(cat(t7_e_z, t7_e_nz))
    mmu_hw_tw_enable <= cat(
      mmu_hw_tw_enable_7_7, mmu_hw_tw_enable_6_6, mmu_hw_tw_enable_5_5, mmu_hw_tw_enable_4_4,
      mmu_hw_tw_enable_3_3, mmu_hw_tw_enable_2_2, mmu_hw_tw_enable_1_1, mmu_hw_tw_enable_0_0
    )
    wrote_dtlb <= cat(wrote_dtlb_tg1_lat_dout, wrote_dtlb_tg0_lat_dout)
    reload_done <= cat(reload_done_tg1_lat_dout, reload_done_tg0_lat_dout)
    htc_mra_addr_1_0 <= htc_mra_addr_lat_dout[1..0]
    htc_mra_addr_4_3 <= htc_mra_addr_lat_dout[3..2]
    htc_mra_addr <= cat(htc_mra_addr_4_3, lit(0, width: 1), htc_mra_addr_1_0)
  end
end

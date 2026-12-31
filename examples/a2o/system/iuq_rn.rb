# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //********************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: iuq_rn.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_rn.v:42 (fixed configuration)
class IuqRn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_2
  input :pc_iu_sg_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :spr_high_pri_mask
  input :spr_cpcr_we
  input :spr_cpcr3_cp_cnt, width: 7
  input :spr_cpcr5_cp_cnt, width: 7
  input :spr_single_issue
  input :pc_iu_event_bus_enable
  output :perf_iu5_stall
  output :perf_iu5_cpl_credit_stall
  output :perf_iu5_gpr_credit_stall
  output :perf_iu5_cr_credit_stall
  output :perf_iu5_lr_credit_stall
  output :perf_iu5_ctr_credit_stall
  output :perf_iu5_xer_credit_stall
  output :perf_iu5_br_hold_stall
  output :perf_iu5_axu_hold_stall
  input :fdec_frn_iu5_i0_vld
  input :fdec_frn_iu5_i0_ucode, width: 3
  input :fdec_frn_iu5_i0_2ucode
  input :fdec_frn_iu5_i0_fuse_nop
  input :fdec_frn_iu5_i0_rte_lq
  input :fdec_frn_iu5_i0_rte_sq
  input :fdec_frn_iu5_i0_rte_fx0
  input :fdec_frn_iu5_i0_rte_fx1
  input :fdec_frn_iu5_i0_rte_axu0
  input :fdec_frn_iu5_i0_rte_axu1
  input :fdec_frn_iu5_i0_valop
  input :fdec_frn_iu5_i0_ord
  input :fdec_frn_iu5_i0_cord
  input :fdec_frn_iu5_i0_error, width: 3
  input :fdec_frn_iu5_i0_btb_entry
  input :fdec_frn_iu5_i0_btb_hist, width: 2
  input :fdec_frn_iu5_i0_bta_val
  input :fdec_frn_iu5_i0_fusion, width: 20
  input :fdec_frn_iu5_i0_spec
  input :fdec_frn_iu5_i0_type_fp
  input :fdec_frn_iu5_i0_type_ap
  input :fdec_frn_iu5_i0_type_spv
  input :fdec_frn_iu5_i0_type_st
  input :fdec_frn_iu5_i0_async_block
  input :fdec_frn_iu5_i0_np1_flush
  input :fdec_frn_iu5_i0_core_block
  input :fdec_frn_iu5_i0_isram
  input :fdec_frn_iu5_i0_isload
  input :fdec_frn_iu5_i0_isstore
  input :fdec_frn_iu5_i0_instr, width: 32
  input :fdec_frn_iu5_i0_ifar, width: 20
  input :fdec_frn_iu5_i0_bta, width: 20
  input :fdec_frn_iu5_i0_br_pred
  input :fdec_frn_iu5_i0_bh_update
  input :fdec_frn_iu5_i0_bh0_hist, width: 2
  input :fdec_frn_iu5_i0_bh1_hist, width: 2
  input :fdec_frn_iu5_i0_bh2_hist, width: 2
  input :fdec_frn_iu5_i0_gshare, width: 18
  input :fdec_frn_iu5_i0_ls_ptr, width: 3
  input :fdec_frn_iu5_i0_match
  input :fdec_frn_iu5_i0_ilat, width: 4
  input :fdec_frn_iu5_i0_t1_v
  input :fdec_frn_iu5_i0_t1_t, width: 3
  input :fdec_frn_iu5_i0_t1_a, width: 6
  input :fdec_frn_iu5_i0_t2_v
  input :fdec_frn_iu5_i0_t2_a, width: 6
  input :fdec_frn_iu5_i0_t2_t, width: 3
  input :fdec_frn_iu5_i0_t3_v
  input :fdec_frn_iu5_i0_t3_a, width: 6
  input :fdec_frn_iu5_i0_t3_t, width: 3
  input :fdec_frn_iu5_i0_s1_v
  input :fdec_frn_iu5_i0_s1_a, width: 6
  input :fdec_frn_iu5_i0_s1_t, width: 3
  input :fdec_frn_iu5_i0_s2_v
  input :fdec_frn_iu5_i0_s2_a, width: 6
  input :fdec_frn_iu5_i0_s2_t, width: 3
  input :fdec_frn_iu5_i0_s3_v
  input :fdec_frn_iu5_i0_s3_a, width: 6
  input :fdec_frn_iu5_i0_s3_t, width: 3
  input :fdec_frn_iu5_i1_vld
  input :fdec_frn_iu5_i1_ucode, width: 3
  input :fdec_frn_iu5_i1_fuse_nop
  input :fdec_frn_iu5_i1_rte_lq
  input :fdec_frn_iu5_i1_rte_sq
  input :fdec_frn_iu5_i1_rte_fx0
  input :fdec_frn_iu5_i1_rte_fx1
  input :fdec_frn_iu5_i1_rte_axu0
  input :fdec_frn_iu5_i1_rte_axu1
  input :fdec_frn_iu5_i1_valop
  input :fdec_frn_iu5_i1_ord
  input :fdec_frn_iu5_i1_cord
  input :fdec_frn_iu5_i1_error, width: 3
  input :fdec_frn_iu5_i1_btb_entry
  input :fdec_frn_iu5_i1_btb_hist, width: 2
  input :fdec_frn_iu5_i1_bta_val
  input :fdec_frn_iu5_i1_fusion, width: 20
  input :fdec_frn_iu5_i1_spec
  input :fdec_frn_iu5_i1_type_fp
  input :fdec_frn_iu5_i1_type_ap
  input :fdec_frn_iu5_i1_type_spv
  input :fdec_frn_iu5_i1_type_st
  input :fdec_frn_iu5_i1_async_block
  input :fdec_frn_iu5_i1_np1_flush
  input :fdec_frn_iu5_i1_core_block
  input :fdec_frn_iu5_i1_isram
  input :fdec_frn_iu5_i1_isload
  input :fdec_frn_iu5_i1_isstore
  input :fdec_frn_iu5_i1_instr, width: 32
  input :fdec_frn_iu5_i1_ifar, width: 20
  input :fdec_frn_iu5_i1_bta, width: 20
  input :fdec_frn_iu5_i1_br_pred
  input :fdec_frn_iu5_i1_bh_update
  input :fdec_frn_iu5_i1_bh0_hist, width: 2
  input :fdec_frn_iu5_i1_bh1_hist, width: 2
  input :fdec_frn_iu5_i1_bh2_hist, width: 2
  input :fdec_frn_iu5_i1_gshare, width: 18
  input :fdec_frn_iu5_i1_ls_ptr, width: 3
  input :fdec_frn_iu5_i1_match
  input :fdec_frn_iu5_i1_ilat, width: 4
  input :fdec_frn_iu5_i1_t1_v
  input :fdec_frn_iu5_i1_t1_t, width: 3
  input :fdec_frn_iu5_i1_t1_a, width: 6
  input :fdec_frn_iu5_i1_t2_v
  input :fdec_frn_iu5_i1_t2_a, width: 6
  input :fdec_frn_iu5_i1_t2_t, width: 3
  input :fdec_frn_iu5_i1_t3_v
  input :fdec_frn_iu5_i1_t3_a, width: 6
  input :fdec_frn_iu5_i1_t3_t, width: 3
  input :fdec_frn_iu5_i1_s1_v
  input :fdec_frn_iu5_i1_s1_a, width: 6
  input :fdec_frn_iu5_i1_s1_t, width: 3
  input :fdec_frn_iu5_i1_s2_v
  input :fdec_frn_iu5_i1_s2_a, width: 6
  input :fdec_frn_iu5_i1_s2_t, width: 3
  input :fdec_frn_iu5_i1_s3_v
  input :fdec_frn_iu5_i1_s3_a, width: 6
  input :fdec_frn_iu5_i1_s3_t, width: 3
  output :frn_fdec_iu5_stall
  input :au_iu_iu5_stall
  input :fdis_frn_iu6_stall
  input :cp_rn_empty
  input :cp_rn_i0_v
  input :cp_rn_i0_itag, width: 7
  input :cp_rn_i0_t1_v
  input :cp_rn_i0_t1_t, width: 3
  input :cp_rn_i0_t1_p, width: 6
  input :cp_rn_i0_t1_a, width: 6
  input :cp_rn_i0_t2_v
  input :cp_rn_i0_t2_t, width: 3
  input :cp_rn_i0_t2_p, width: 6
  input :cp_rn_i0_t2_a, width: 6
  input :cp_rn_i0_t3_v
  input :cp_rn_i0_t3_t, width: 3
  input :cp_rn_i0_t3_p, width: 6
  input :cp_rn_i0_t3_a, width: 6
  input :cp_rn_i1_v
  input :cp_rn_i1_itag, width: 7
  input :cp_rn_i1_t1_v
  input :cp_rn_i1_t1_t, width: 3
  input :cp_rn_i1_t1_p, width: 6
  input :cp_rn_i1_t1_a, width: 6
  input :cp_rn_i1_t2_v
  input :cp_rn_i1_t2_t, width: 3
  input :cp_rn_i1_t2_p, width: 6
  input :cp_rn_i1_t2_a, width: 6
  input :cp_rn_i1_t3_v
  input :cp_rn_i1_t3_t, width: 3
  input :cp_rn_i1_t3_p, width: 6
  input :cp_rn_i1_t3_a, width: 6
  input :cp_flush
  input :cp_flush_into_uc
  input :br_iu_redirect
  input :cp_rn_uc_credit_free
  output :iu_au_iu5_send_ok
  output :iu_au_iu5_next_itag_i0, width: 7
  output :iu_au_iu5_next_itag_i1, width: 7
  input :au_iu_iu5_axu0_send_ok
  input :au_iu_iu5_axu1_send_ok
  input :au_iu_iu5_i0_t1_p, width: 6
  input :au_iu_iu5_i0_t2_p, width: 6
  input :au_iu_iu5_i0_t3_p, width: 6
  input :au_iu_iu5_i0_s1_p, width: 6
  input :au_iu_iu5_i0_s2_p, width: 6
  input :au_iu_iu5_i0_s3_p, width: 6
  input :au_iu_iu5_i0_s1_itag, width: 7
  input :au_iu_iu5_i0_s2_itag, width: 7
  input :au_iu_iu5_i0_s3_itag, width: 7
  input :au_iu_iu5_i1_t1_p, width: 6
  input :au_iu_iu5_i1_t2_p, width: 6
  input :au_iu_iu5_i1_t3_p, width: 6
  input :au_iu_iu5_i1_s1_p, width: 6
  input :au_iu_iu5_i1_s2_p, width: 6
  input :au_iu_iu5_i1_s3_p, width: 6
  input :au_iu_iu5_i1_s1_dep_hit
  input :au_iu_iu5_i1_s2_dep_hit
  input :au_iu_iu5_i1_s3_dep_hit
  input :au_iu_iu5_i1_s1_itag, width: 7
  input :au_iu_iu5_i1_s2_itag, width: 7
  input :au_iu_iu5_i1_s3_itag, width: 7
  output :frn_fdis_iu6_i0_vld
  output :frn_fdis_iu6_i0_itag, width: 7
  output :frn_fdis_iu6_i0_ucode, width: 3
  output :frn_fdis_iu6_i0_ucode_cnt, width: 3
  output :frn_fdis_iu6_i0_2ucode
  output :frn_fdis_iu6_i0_fuse_nop
  output :frn_fdis_iu6_i0_rte_lq
  output :frn_fdis_iu6_i0_rte_sq
  output :frn_fdis_iu6_i0_rte_fx0
  output :frn_fdis_iu6_i0_rte_fx1
  output :frn_fdis_iu6_i0_rte_axu0
  output :frn_fdis_iu6_i0_rte_axu1
  output :frn_fdis_iu6_i0_valop
  output :frn_fdis_iu6_i0_ord
  output :frn_fdis_iu6_i0_cord
  output :frn_fdis_iu6_i0_error, width: 3
  output :frn_fdis_iu6_i0_btb_entry
  output :frn_fdis_iu6_i0_btb_hist, width: 2
  output :frn_fdis_iu6_i0_bta_val
  output :frn_fdis_iu6_i0_fusion, width: 20
  output :frn_fdis_iu6_i0_spec
  output :frn_fdis_iu6_i0_type_fp
  output :frn_fdis_iu6_i0_type_ap
  output :frn_fdis_iu6_i0_type_spv
  output :frn_fdis_iu6_i0_type_st
  output :frn_fdis_iu6_i0_async_block
  output :frn_fdis_iu6_i0_np1_flush
  output :frn_fdis_iu6_i0_core_block
  output :frn_fdis_iu6_i0_isram
  output :frn_fdis_iu6_i0_isload
  output :frn_fdis_iu6_i0_isstore
  output :frn_fdis_iu6_i0_instr, width: 32
  output :frn_fdis_iu6_i0_ifar, width: 20
  output :frn_fdis_iu6_i0_bta, width: 20
  output :frn_fdis_iu6_i0_br_pred
  output :frn_fdis_iu6_i0_bh_update
  output :frn_fdis_iu6_i0_bh0_hist, width: 2
  output :frn_fdis_iu6_i0_bh1_hist, width: 2
  output :frn_fdis_iu6_i0_bh2_hist, width: 2
  output :frn_fdis_iu6_i0_gshare, width: 18
  output :frn_fdis_iu6_i0_ls_ptr, width: 3
  output :frn_fdis_iu6_i0_match
  output :frn_fdis_iu6_i0_ilat, width: 4
  output :frn_fdis_iu6_i0_t1_v
  output :frn_fdis_iu6_i0_t1_t, width: 3
  output :frn_fdis_iu6_i0_t1_a, width: 6
  output :frn_fdis_iu6_i0_t1_p, width: 6
  output :frn_fdis_iu6_i0_t2_v
  output :frn_fdis_iu6_i0_t2_a, width: 6
  output :frn_fdis_iu6_i0_t2_p, width: 6
  output :frn_fdis_iu6_i0_t2_t, width: 3
  output :frn_fdis_iu6_i0_t3_v
  output :frn_fdis_iu6_i0_t3_a, width: 6
  output :frn_fdis_iu6_i0_t3_p, width: 6
  output :frn_fdis_iu6_i0_t3_t, width: 3
  output :frn_fdis_iu6_i0_s1_v
  output :frn_fdis_iu6_i0_s1_a, width: 6
  output :frn_fdis_iu6_i0_s1_p, width: 6
  output :frn_fdis_iu6_i0_s1_itag, width: 7
  output :frn_fdis_iu6_i0_s1_t, width: 3
  output :frn_fdis_iu6_i0_s2_v
  output :frn_fdis_iu6_i0_s2_a, width: 6
  output :frn_fdis_iu6_i0_s2_p, width: 6
  output :frn_fdis_iu6_i0_s2_itag, width: 7
  output :frn_fdis_iu6_i0_s2_t, width: 3
  output :frn_fdis_iu6_i0_s3_v
  output :frn_fdis_iu6_i0_s3_a, width: 6
  output :frn_fdis_iu6_i0_s3_p, width: 6
  output :frn_fdis_iu6_i0_s3_itag, width: 7
  output :frn_fdis_iu6_i0_s3_t, width: 3
  output :frn_fdis_iu6_i1_vld
  output :frn_fdis_iu6_i1_itag, width: 7
  output :frn_fdis_iu6_i1_ucode, width: 3
  output :frn_fdis_iu6_i1_ucode_cnt, width: 3
  output :frn_fdis_iu6_i1_fuse_nop
  output :frn_fdis_iu6_i1_rte_lq
  output :frn_fdis_iu6_i1_rte_sq
  output :frn_fdis_iu6_i1_rte_fx0
  output :frn_fdis_iu6_i1_rte_fx1
  output :frn_fdis_iu6_i1_rte_axu0
  output :frn_fdis_iu6_i1_rte_axu1
  output :frn_fdis_iu6_i1_valop
  output :frn_fdis_iu6_i1_ord
  output :frn_fdis_iu6_i1_cord
  output :frn_fdis_iu6_i1_error, width: 3
  output :frn_fdis_iu6_i1_btb_entry
  output :frn_fdis_iu6_i1_btb_hist, width: 2
  output :frn_fdis_iu6_i1_bta_val
  output :frn_fdis_iu6_i1_fusion, width: 20
  output :frn_fdis_iu6_i1_spec
  output :frn_fdis_iu6_i1_type_fp
  output :frn_fdis_iu6_i1_type_ap
  output :frn_fdis_iu6_i1_type_spv
  output :frn_fdis_iu6_i1_type_st
  output :frn_fdis_iu6_i1_async_block
  output :frn_fdis_iu6_i1_np1_flush
  output :frn_fdis_iu6_i1_core_block
  output :frn_fdis_iu6_i1_isram
  output :frn_fdis_iu6_i1_isload
  output :frn_fdis_iu6_i1_isstore
  output :frn_fdis_iu6_i1_instr, width: 32
  output :frn_fdis_iu6_i1_ifar, width: 20
  output :frn_fdis_iu6_i1_bta, width: 20
  output :frn_fdis_iu6_i1_br_pred
  output :frn_fdis_iu6_i1_bh_update
  output :frn_fdis_iu6_i1_bh0_hist, width: 2
  output :frn_fdis_iu6_i1_bh1_hist, width: 2
  output :frn_fdis_iu6_i1_bh2_hist, width: 2
  output :frn_fdis_iu6_i1_gshare, width: 18
  output :frn_fdis_iu6_i1_ls_ptr, width: 3
  output :frn_fdis_iu6_i1_match
  output :frn_fdis_iu6_i1_ilat, width: 4
  output :frn_fdis_iu6_i1_t1_v
  output :frn_fdis_iu6_i1_t1_t, width: 3
  output :frn_fdis_iu6_i1_t1_a, width: 6
  output :frn_fdis_iu6_i1_t1_p, width: 6
  output :frn_fdis_iu6_i1_t2_v
  output :frn_fdis_iu6_i1_t2_a, width: 6
  output :frn_fdis_iu6_i1_t2_p, width: 6
  output :frn_fdis_iu6_i1_t2_t, width: 3
  output :frn_fdis_iu6_i1_t3_v
  output :frn_fdis_iu6_i1_t3_a, width: 6
  output :frn_fdis_iu6_i1_t3_p, width: 6
  output :frn_fdis_iu6_i1_t3_t, width: 3
  output :frn_fdis_iu6_i1_s1_v
  output :frn_fdis_iu6_i1_s1_a, width: 6
  output :frn_fdis_iu6_i1_s1_p, width: 6
  output :frn_fdis_iu6_i1_s1_itag, width: 7
  output :frn_fdis_iu6_i1_s1_t, width: 3
  output :frn_fdis_iu6_i1_s1_dep_hit
  output :frn_fdis_iu6_i1_s2_v
  output :frn_fdis_iu6_i1_s2_a, width: 6
  output :frn_fdis_iu6_i1_s2_p, width: 6
  output :frn_fdis_iu6_i1_s2_itag, width: 7
  output :frn_fdis_iu6_i1_s2_t, width: 3
  output :frn_fdis_iu6_i1_s2_dep_hit
  output :frn_fdis_iu6_i1_s3_v
  output :frn_fdis_iu6_i1_s3_a, width: 6
  output :frn_fdis_iu6_i1_s3_p, width: 6
  output :frn_fdis_iu6_i1_s3_itag, width: 7
  output :frn_fdis_iu6_i1_s3_t, width: 3
  output :frn_fdis_iu6_i1_s3_dep_hit

  wire :siv, width: 1216
  wire :sov, width: 1216
  wire :map_siv, width: 5
  wire :map_sov, width: 5
  wire :tidn
  wire :tiup
  wire :frn_fdis_iu6_i0_act
  wire :frn_fdis_iu6_i0_vld_d
  wire :frn_fdis_iu6_i0_vld_l2
  wire :frn_fdis_iu6_i0_itag_d, width: 7
  wire :frn_fdis_iu6_i0_itag_l2, width: 7
  wire :frn_fdis_iu6_i0_ucode_d, width: 3
  wire :frn_fdis_iu6_i0_ucode_l2, width: 3
  wire :frn_fdis_iu6_i0_ucode_cnt_d, width: 3
  wire :frn_fdis_iu6_i0_ucode_cnt_l2, width: 3
  wire :frn_fdis_iu6_i0_2ucode_d
  wire :frn_fdis_iu6_i0_2ucode_l2
  wire :frn_fdis_iu6_i0_fuse_nop_d
  wire :frn_fdis_iu6_i0_fuse_nop_l2
  wire :frn_fdis_iu6_i0_rte_lq_d
  wire :frn_fdis_iu6_i0_rte_lq_l2
  wire :frn_fdis_iu6_i0_rte_sq_d
  wire :frn_fdis_iu6_i0_rte_sq_l2
  wire :frn_fdis_iu6_i0_rte_fx0_d
  wire :frn_fdis_iu6_i0_rte_fx0_l2
  wire :frn_fdis_iu6_i0_rte_fx1_d
  wire :frn_fdis_iu6_i0_rte_fx1_l2
  wire :frn_fdis_iu6_i0_rte_axu0_d
  wire :frn_fdis_iu6_i0_rte_axu0_l2
  wire :frn_fdis_iu6_i0_rte_axu1_d
  wire :frn_fdis_iu6_i0_rte_axu1_l2
  wire :frn_fdis_iu6_i0_valop_d
  wire :frn_fdis_iu6_i0_valop_l2
  wire :frn_fdis_iu6_i0_ord_d
  wire :frn_fdis_iu6_i0_ord_l2
  wire :frn_fdis_iu6_i0_cord_d
  wire :frn_fdis_iu6_i0_cord_l2
  wire :frn_fdis_iu6_i0_error_d, width: 3
  wire :frn_fdis_iu6_i0_error_l2, width: 3
  wire :frn_fdis_iu6_i0_btb_entry_d
  wire :frn_fdis_iu6_i0_btb_entry_l2
  wire :frn_fdis_iu6_i0_btb_hist_d, width: 2
  wire :frn_fdis_iu6_i0_btb_hist_l2, width: 2
  wire :frn_fdis_iu6_i0_bta_val_d
  wire :frn_fdis_iu6_i0_bta_val_l2
  wire :frn_fdis_iu6_i0_fusion_d, width: 20
  wire :frn_fdis_iu6_i0_fusion_l2, width: 20
  wire :frn_fdis_iu6_i0_spec_d
  wire :frn_fdis_iu6_i0_spec_l2
  wire :frn_fdis_iu6_i0_type_fp_d
  wire :frn_fdis_iu6_i0_type_fp_l2
  wire :frn_fdis_iu6_i0_type_ap_d
  wire :frn_fdis_iu6_i0_type_ap_l2
  wire :frn_fdis_iu6_i0_type_spv_d
  wire :frn_fdis_iu6_i0_type_spv_l2
  wire :frn_fdis_iu6_i0_type_st_d
  wire :frn_fdis_iu6_i0_type_st_l2
  wire :frn_fdis_iu6_i0_async_block_d
  wire :frn_fdis_iu6_i0_async_block_l2
  wire :frn_fdis_iu6_i0_np1_flush_d
  wire :frn_fdis_iu6_i0_np1_flush_l2
  wire :frn_fdis_iu6_i0_core_block_d
  wire :frn_fdis_iu6_i0_core_block_l2
  wire :frn_fdis_iu6_i0_isram_d
  wire :frn_fdis_iu6_i0_isram_l2
  wire :frn_fdis_iu6_i0_isload_d
  wire :frn_fdis_iu6_i0_isload_l2
  wire :frn_fdis_iu6_i0_isstore_d
  wire :frn_fdis_iu6_i0_isstore_l2
  wire :frn_fdis_iu6_i0_instr_d, width: 32
  wire :frn_fdis_iu6_i0_instr_l2, width: 32
  wire :frn_fdis_iu6_i0_ifar_d, width: 20
  wire :frn_fdis_iu6_i0_ifar_l2, width: 20
  wire :frn_fdis_iu6_i0_bta_d, width: 20
  wire :frn_fdis_iu6_i0_bta_l2, width: 20
  wire :frn_fdis_iu6_i0_br_pred_d
  wire :frn_fdis_iu6_i0_br_pred_l2
  wire :frn_fdis_iu6_i0_bh_update_d
  wire :frn_fdis_iu6_i0_bh_update_l2
  wire :frn_fdis_iu6_i0_bh0_hist_d, width: 2
  wire :frn_fdis_iu6_i0_bh0_hist_l2, width: 2
  wire :frn_fdis_iu6_i0_bh1_hist_d, width: 2
  wire :frn_fdis_iu6_i0_bh1_hist_l2, width: 2
  wire :frn_fdis_iu6_i0_bh2_hist_d, width: 2
  wire :frn_fdis_iu6_i0_bh2_hist_l2, width: 2
  wire :frn_fdis_iu6_i0_gshare_d, width: 18
  wire :frn_fdis_iu6_i0_gshare_l2, width: 18
  wire :frn_fdis_iu6_i0_ls_ptr_d, width: 3
  wire :frn_fdis_iu6_i0_ls_ptr_l2, width: 3
  wire :frn_fdis_iu6_i0_match_d
  wire :frn_fdis_iu6_i0_match_l2
  wire :frn_fdis_iu6_i0_ilat_d, width: 4
  wire :frn_fdis_iu6_i0_ilat_l2, width: 4
  wire :frn_fdis_iu6_i0_t1_v_d
  wire :frn_fdis_iu6_i0_t1_v_l2
  wire :frn_fdis_iu6_i0_t1_t_d, width: 3
  wire :frn_fdis_iu6_i0_t1_t_l2, width: 3
  wire :frn_fdis_iu6_i0_t1_a_d, width: 6
  wire :frn_fdis_iu6_i0_t1_a_l2, width: 6
  wire :frn_fdis_iu6_i0_t1_p_d, width: 6
  wire :frn_fdis_iu6_i0_t1_p_l2, width: 6
  wire :frn_fdis_iu6_i0_t2_v_d
  wire :frn_fdis_iu6_i0_t2_v_l2
  wire :frn_fdis_iu6_i0_t2_a_d, width: 6
  wire :frn_fdis_iu6_i0_t2_a_l2, width: 6
  wire :frn_fdis_iu6_i0_t2_p_d, width: 6
  wire :frn_fdis_iu6_i0_t2_p_l2, width: 6
  wire :frn_fdis_iu6_i0_t2_t_d, width: 3
  wire :frn_fdis_iu6_i0_t2_t_l2, width: 3
  wire :frn_fdis_iu6_i0_t3_v_d
  wire :frn_fdis_iu6_i0_t3_v_l2
  wire :frn_fdis_iu6_i0_t3_a_d, width: 6
  wire :frn_fdis_iu6_i0_t3_a_l2, width: 6
  wire :frn_fdis_iu6_i0_t3_p_d, width: 6
  wire :frn_fdis_iu6_i0_t3_p_l2, width: 6
  wire :frn_fdis_iu6_i0_t3_t_d, width: 3
  wire :frn_fdis_iu6_i0_t3_t_l2, width: 3
  wire :frn_fdis_iu6_i0_s1_v_d
  wire :frn_fdis_iu6_i0_s1_v_l2
  wire :frn_fdis_iu6_i0_s1_a_d, width: 6
  wire :frn_fdis_iu6_i0_s1_a_l2, width: 6
  wire :frn_fdis_iu6_i0_s1_p_d, width: 6
  wire :frn_fdis_iu6_i0_s1_p_l2, width: 6
  wire :frn_fdis_iu6_i0_s1_itag_d, width: 7
  wire :frn_fdis_iu6_i0_s1_itag_l2, width: 7
  wire :frn_fdis_iu6_i0_s1_t_d, width: 3
  wire :frn_fdis_iu6_i0_s1_t_l2, width: 3
  wire :frn_fdis_iu6_i0_s2_v_d
  wire :frn_fdis_iu6_i0_s2_v_l2
  wire :frn_fdis_iu6_i0_s2_a_d, width: 6
  wire :frn_fdis_iu6_i0_s2_a_l2, width: 6
  wire :frn_fdis_iu6_i0_s2_p_d, width: 6
  wire :frn_fdis_iu6_i0_s2_p_l2, width: 6
  wire :frn_fdis_iu6_i0_s2_itag_d, width: 7
  wire :frn_fdis_iu6_i0_s2_itag_l2, width: 7
  wire :frn_fdis_iu6_i0_s2_t_d, width: 3
  wire :frn_fdis_iu6_i0_s2_t_l2, width: 3
  wire :frn_fdis_iu6_i0_s3_v_d
  wire :frn_fdis_iu6_i0_s3_v_l2
  wire :frn_fdis_iu6_i0_s3_a_d, width: 6
  wire :frn_fdis_iu6_i0_s3_a_l2, width: 6
  wire :frn_fdis_iu6_i0_s3_p_d, width: 6
  wire :frn_fdis_iu6_i0_s3_p_l2, width: 6
  wire :frn_fdis_iu6_i0_s3_itag_d, width: 7
  wire :frn_fdis_iu6_i0_s3_itag_l2, width: 7
  wire :frn_fdis_iu6_i0_s3_t_d, width: 3
  wire :frn_fdis_iu6_i0_s3_t_l2, width: 3
  wire :frn_fdis_iu6_i1_act
  wire :frn_fdis_iu6_i1_vld_d
  wire :frn_fdis_iu6_i1_vld_l2
  wire :frn_fdis_iu6_i1_itag_d, width: 7
  wire :frn_fdis_iu6_i1_itag_l2, width: 7
  wire :frn_fdis_iu6_i1_ucode_d, width: 3
  wire :frn_fdis_iu6_i1_ucode_l2, width: 3
  wire :frn_fdis_iu6_i1_ucode_cnt_d, width: 3
  wire :frn_fdis_iu6_i1_ucode_cnt_l2, width: 3
  wire :frn_fdis_iu6_i1_fuse_nop_d
  wire :frn_fdis_iu6_i1_fuse_nop_l2
  wire :frn_fdis_iu6_i1_rte_lq_d
  wire :frn_fdis_iu6_i1_rte_lq_l2
  wire :frn_fdis_iu6_i1_rte_sq_d
  wire :frn_fdis_iu6_i1_rte_sq_l2
  wire :frn_fdis_iu6_i1_rte_fx0_d
  wire :frn_fdis_iu6_i1_rte_fx0_l2
  wire :frn_fdis_iu6_i1_rte_fx1_d
  wire :frn_fdis_iu6_i1_rte_fx1_l2
  wire :frn_fdis_iu6_i1_rte_axu0_d
  wire :frn_fdis_iu6_i1_rte_axu0_l2
  wire :frn_fdis_iu6_i1_rte_axu1_d
  wire :frn_fdis_iu6_i1_rte_axu1_l2
  wire :frn_fdis_iu6_i1_valop_d
  wire :frn_fdis_iu6_i1_valop_l2
  wire :frn_fdis_iu6_i1_ord_d
  wire :frn_fdis_iu6_i1_ord_l2
  wire :frn_fdis_iu6_i1_cord_d
  wire :frn_fdis_iu6_i1_cord_l2
  wire :frn_fdis_iu6_i1_error_d, width: 3
  wire :frn_fdis_iu6_i1_error_l2, width: 3
  wire :frn_fdis_iu6_i1_btb_entry_d
  wire :frn_fdis_iu6_i1_btb_entry_l2
  wire :frn_fdis_iu6_i1_btb_hist_d, width: 2
  wire :frn_fdis_iu6_i1_btb_hist_l2, width: 2
  wire :frn_fdis_iu6_i1_bta_val_d
  wire :frn_fdis_iu6_i1_bta_val_l2
  wire :frn_fdis_iu6_i1_fusion_d, width: 20
  wire :frn_fdis_iu6_i1_fusion_l2, width: 20
  wire :frn_fdis_iu6_i1_spec_d
  wire :frn_fdis_iu6_i1_spec_l2
  wire :frn_fdis_iu6_i1_type_fp_d
  wire :frn_fdis_iu6_i1_type_fp_l2
  wire :frn_fdis_iu6_i1_type_ap_d
  wire :frn_fdis_iu6_i1_type_ap_l2
  wire :frn_fdis_iu6_i1_type_spv_d
  wire :frn_fdis_iu6_i1_type_spv_l2
  wire :frn_fdis_iu6_i1_type_st_d
  wire :frn_fdis_iu6_i1_type_st_l2
  wire :frn_fdis_iu6_i1_async_block_d
  wire :frn_fdis_iu6_i1_async_block_l2
  wire :frn_fdis_iu6_i1_np1_flush_d
  wire :frn_fdis_iu6_i1_np1_flush_l2
  wire :frn_fdis_iu6_i1_core_block_d
  wire :frn_fdis_iu6_i1_core_block_l2
  wire :frn_fdis_iu6_i1_isram_d
  wire :frn_fdis_iu6_i1_isram_l2
  wire :frn_fdis_iu6_i1_isload_d
  wire :frn_fdis_iu6_i1_isload_l2
  wire :frn_fdis_iu6_i1_isstore_d
  wire :frn_fdis_iu6_i1_isstore_l2
  wire :frn_fdis_iu6_i1_instr_d, width: 32
  wire :frn_fdis_iu6_i1_instr_l2, width: 32
  wire :frn_fdis_iu6_i1_ifar_d, width: 20
  wire :frn_fdis_iu6_i1_ifar_l2, width: 20
  wire :frn_fdis_iu6_i1_bta_d, width: 20
  wire :frn_fdis_iu6_i1_bta_l2, width: 20
  wire :frn_fdis_iu6_i1_br_pred_d
  wire :frn_fdis_iu6_i1_br_pred_l2
  wire :frn_fdis_iu6_i1_bh_update_d
  wire :frn_fdis_iu6_i1_bh_update_l2
  wire :frn_fdis_iu6_i1_bh0_hist_d, width: 2
  wire :frn_fdis_iu6_i1_bh0_hist_l2, width: 2
  wire :frn_fdis_iu6_i1_bh1_hist_d, width: 2
  wire :frn_fdis_iu6_i1_bh1_hist_l2, width: 2
  wire :frn_fdis_iu6_i1_bh2_hist_d, width: 2
  wire :frn_fdis_iu6_i1_bh2_hist_l2, width: 2
  wire :frn_fdis_iu6_i1_gshare_d, width: 18
  wire :frn_fdis_iu6_i1_gshare_l2, width: 18
  wire :frn_fdis_iu6_i1_ls_ptr_d, width: 3
  wire :frn_fdis_iu6_i1_ls_ptr_l2, width: 3
  wire :frn_fdis_iu6_i1_match_d
  wire :frn_fdis_iu6_i1_match_l2
  wire :frn_fdis_iu6_i1_ilat_d, width: 4
  wire :frn_fdis_iu6_i1_ilat_l2, width: 4
  wire :frn_fdis_iu6_i1_t1_v_d
  wire :frn_fdis_iu6_i1_t1_v_l2
  wire :frn_fdis_iu6_i1_t1_t_d, width: 3
  wire :frn_fdis_iu6_i1_t1_t_l2, width: 3
  wire :frn_fdis_iu6_i1_t1_a_d, width: 6
  wire :frn_fdis_iu6_i1_t1_a_l2, width: 6
  wire :frn_fdis_iu6_i1_t1_p_d, width: 6
  wire :frn_fdis_iu6_i1_t1_p_l2, width: 6
  wire :frn_fdis_iu6_i1_t2_v_d
  wire :frn_fdis_iu6_i1_t2_v_l2
  wire :frn_fdis_iu6_i1_t2_a_d, width: 6
  wire :frn_fdis_iu6_i1_t2_a_l2, width: 6
  wire :frn_fdis_iu6_i1_t2_p_d, width: 6
  wire :frn_fdis_iu6_i1_t2_p_l2, width: 6
  wire :frn_fdis_iu6_i1_t2_t_d, width: 3
  wire :frn_fdis_iu6_i1_t2_t_l2, width: 3
  wire :frn_fdis_iu6_i1_t3_v_d
  wire :frn_fdis_iu6_i1_t3_v_l2
  wire :frn_fdis_iu6_i1_t3_a_d, width: 6
  wire :frn_fdis_iu6_i1_t3_a_l2, width: 6
  wire :frn_fdis_iu6_i1_t3_p_d, width: 6
  wire :frn_fdis_iu6_i1_t3_p_l2, width: 6
  wire :frn_fdis_iu6_i1_t3_t_d, width: 3
  wire :frn_fdis_iu6_i1_t3_t_l2, width: 3
  wire :frn_fdis_iu6_i1_s1_v_d
  wire :frn_fdis_iu6_i1_s1_v_l2
  wire :frn_fdis_iu6_i1_s1_a_d, width: 6
  wire :frn_fdis_iu6_i1_s1_a_l2, width: 6
  wire :frn_fdis_iu6_i1_s1_p_d, width: 6
  wire :frn_fdis_iu6_i1_s1_p_l2, width: 6
  wire :frn_fdis_iu6_i1_s1_itag_d, width: 7
  wire :frn_fdis_iu6_i1_s1_itag_l2, width: 7
  wire :frn_fdis_iu6_i1_s1_t_d, width: 3
  wire :frn_fdis_iu6_i1_s1_t_l2, width: 3
  wire :frn_fdis_iu6_i1_s1_dep_hit_d
  wire :frn_fdis_iu6_i1_s1_dep_hit_l2
  wire :frn_fdis_iu6_i1_s2_v_d
  wire :frn_fdis_iu6_i1_s2_v_l2
  wire :frn_fdis_iu6_i1_s2_a_d, width: 6
  wire :frn_fdis_iu6_i1_s2_a_l2, width: 6
  wire :frn_fdis_iu6_i1_s2_p_d, width: 6
  wire :frn_fdis_iu6_i1_s2_p_l2, width: 6
  wire :frn_fdis_iu6_i1_s2_itag_d, width: 7
  wire :frn_fdis_iu6_i1_s2_itag_l2, width: 7
  wire :frn_fdis_iu6_i1_s2_t_d, width: 3
  wire :frn_fdis_iu6_i1_s2_t_l2, width: 3
  wire :frn_fdis_iu6_i1_s2_dep_hit_d
  wire :frn_fdis_iu6_i1_s2_dep_hit_l2
  wire :frn_fdis_iu6_i1_s3_v_d
  wire :frn_fdis_iu6_i1_s3_v_l2
  wire :frn_fdis_iu6_i1_s3_a_d, width: 6
  wire :frn_fdis_iu6_i1_s3_a_l2, width: 6
  wire :frn_fdis_iu6_i1_s3_p_d, width: 6
  wire :frn_fdis_iu6_i1_s3_p_l2, width: 6
  wire :frn_fdis_iu6_i1_s3_itag_d, width: 7
  wire :frn_fdis_iu6_i1_s3_itag_l2, width: 7
  wire :frn_fdis_iu6_i1_s3_t_d, width: 3
  wire :frn_fdis_iu6_i1_s3_t_l2, width: 3
  wire :frn_fdis_iu6_i1_s3_dep_hit_d
  wire :frn_fdis_iu6_i1_s3_dep_hit_l2
  wire :stall_frn_fdis_iu6_i0_act
  wire :stall_frn_fdis_iu6_i0_vld_d
  wire :stall_frn_fdis_iu6_i0_vld_l2
  wire :stall_frn_fdis_iu6_i0_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i0_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i0_ucode_d, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_cnt_d, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_cnt_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_2ucode_d
  wire :stall_frn_fdis_iu6_i0_2ucode_l2
  wire :stall_frn_fdis_iu6_i0_fuse_nop_d
  wire :stall_frn_fdis_iu6_i0_fuse_nop_l2
  wire :stall_frn_fdis_iu6_i0_rte_lq_d
  wire :stall_frn_fdis_iu6_i0_rte_lq_l2
  wire :stall_frn_fdis_iu6_i0_rte_sq_d
  wire :stall_frn_fdis_iu6_i0_rte_sq_l2
  wire :stall_frn_fdis_iu6_i0_rte_fx0_d
  wire :stall_frn_fdis_iu6_i0_rte_fx0_l2
  wire :stall_frn_fdis_iu6_i0_rte_fx1_d
  wire :stall_frn_fdis_iu6_i0_rte_fx1_l2
  wire :stall_frn_fdis_iu6_i0_rte_axu0_d
  wire :stall_frn_fdis_iu6_i0_rte_axu0_l2
  wire :stall_frn_fdis_iu6_i0_rte_axu1_d
  wire :stall_frn_fdis_iu6_i0_rte_axu1_l2
  wire :stall_frn_fdis_iu6_i0_valop_d
  wire :stall_frn_fdis_iu6_i0_valop_l2
  wire :stall_frn_fdis_iu6_i0_ord_d
  wire :stall_frn_fdis_iu6_i0_ord_l2
  wire :stall_frn_fdis_iu6_i0_cord_d
  wire :stall_frn_fdis_iu6_i0_cord_l2
  wire :stall_frn_fdis_iu6_i0_error_d, width: 3
  wire :stall_frn_fdis_iu6_i0_error_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_btb_entry_d
  wire :stall_frn_fdis_iu6_i0_btb_entry_l2
  wire :stall_frn_fdis_iu6_i0_btb_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i0_btb_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i0_bta_val_d
  wire :stall_frn_fdis_iu6_i0_bta_val_l2
  wire :stall_frn_fdis_iu6_i0_fusion_d, width: 20
  wire :stall_frn_fdis_iu6_i0_fusion_l2, width: 20
  wire :stall_frn_fdis_iu6_i0_spec_d
  wire :stall_frn_fdis_iu6_i0_spec_l2
  wire :stall_frn_fdis_iu6_i0_type_fp_d
  wire :stall_frn_fdis_iu6_i0_type_fp_l2
  wire :stall_frn_fdis_iu6_i0_type_ap_d
  wire :stall_frn_fdis_iu6_i0_type_ap_l2
  wire :stall_frn_fdis_iu6_i0_type_spv_d
  wire :stall_frn_fdis_iu6_i0_type_spv_l2
  wire :stall_frn_fdis_iu6_i0_type_st_d
  wire :stall_frn_fdis_iu6_i0_type_st_l2
  wire :stall_frn_fdis_iu6_i0_async_block_d
  wire :stall_frn_fdis_iu6_i0_async_block_l2
  wire :stall_frn_fdis_iu6_i0_np1_flush_d
  wire :stall_frn_fdis_iu6_i0_np1_flush_l2
  wire :stall_frn_fdis_iu6_i0_core_block_d
  wire :stall_frn_fdis_iu6_i0_core_block_l2
  wire :stall_frn_fdis_iu6_i0_isram_d
  wire :stall_frn_fdis_iu6_i0_isram_l2
  wire :stall_frn_fdis_iu6_i0_isload_d
  wire :stall_frn_fdis_iu6_i0_isload_l2
  wire :stall_frn_fdis_iu6_i0_isstore_d
  wire :stall_frn_fdis_iu6_i0_isstore_l2
  wire :stall_frn_fdis_iu6_i0_instr_d, width: 32
  wire :stall_frn_fdis_iu6_i0_instr_l2, width: 32
  wire :stall_frn_fdis_iu6_i0_ifar_d, width: 20
  wire :stall_frn_fdis_iu6_i0_ifar_l2, width: 20
  wire :stall_frn_fdis_iu6_i0_bta_d, width: 20
  wire :stall_frn_fdis_iu6_i0_bta_l2, width: 20
  wire :stall_frn_fdis_iu6_i0_br_pred_d
  wire :stall_frn_fdis_iu6_i0_br_pred_l2
  wire :stall_frn_fdis_iu6_i0_bh_update_d
  wire :stall_frn_fdis_iu6_i0_bh_update_l2
  wire :stall_frn_fdis_iu6_i0_bh0_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i0_bh0_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i0_bh1_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i0_bh1_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i0_bh2_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i0_bh2_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i0_gshare_d, width: 18
  wire :stall_frn_fdis_iu6_i0_gshare_l2, width: 18
  wire :stall_frn_fdis_iu6_i0_ls_ptr_d, width: 3
  wire :stall_frn_fdis_iu6_i0_ls_ptr_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_match_d
  wire :stall_frn_fdis_iu6_i0_match_l2
  wire :stall_frn_fdis_iu6_i0_ilat_d, width: 4
  wire :stall_frn_fdis_iu6_i0_ilat_l2, width: 4
  wire :stall_frn_fdis_iu6_i0_t1_v_d
  wire :stall_frn_fdis_iu6_i0_t1_v_l2
  wire :stall_frn_fdis_iu6_i0_t1_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_t1_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_t1_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_v_d
  wire :stall_frn_fdis_iu6_i0_t2_v_l2
  wire :stall_frn_fdis_iu6_i0_t2_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_t2_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_t3_v_d
  wire :stall_frn_fdis_iu6_i0_t3_v_l2
  wire :stall_frn_fdis_iu6_i0_t3_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_t3_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_s1_v_d
  wire :stall_frn_fdis_iu6_i0_s1_v_l2
  wire :stall_frn_fdis_iu6_i0_s1_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i0_s1_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i0_s1_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_s1_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_s2_v_d
  wire :stall_frn_fdis_iu6_i0_s2_v_l2
  wire :stall_frn_fdis_iu6_i0_s2_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i0_s2_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i0_s2_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_s2_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i0_s3_v_d
  wire :stall_frn_fdis_iu6_i0_s3_v_l2
  wire :stall_frn_fdis_iu6_i0_s3_a_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_p_d, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i0_s3_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i0_s3_t_d, width: 3
  wire :stall_frn_fdis_iu6_i0_s3_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_act
  wire :stall_frn_fdis_iu6_i1_vld_d
  wire :stall_frn_fdis_iu6_i1_vld_l2
  wire :stall_frn_fdis_iu6_i1_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i1_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i1_ucode_d, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_cnt_d, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_cnt_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_fuse_nop_d
  wire :stall_frn_fdis_iu6_i1_fuse_nop_l2
  wire :stall_frn_fdis_iu6_i1_rte_lq_d
  wire :stall_frn_fdis_iu6_i1_rte_lq_l2
  wire :stall_frn_fdis_iu6_i1_rte_sq_d
  wire :stall_frn_fdis_iu6_i1_rte_sq_l2
  wire :stall_frn_fdis_iu6_i1_rte_fx0_d
  wire :stall_frn_fdis_iu6_i1_rte_fx0_l2
  wire :stall_frn_fdis_iu6_i1_rte_fx1_d
  wire :stall_frn_fdis_iu6_i1_rte_fx1_l2
  wire :stall_frn_fdis_iu6_i1_rte_axu0_d
  wire :stall_frn_fdis_iu6_i1_rte_axu0_l2
  wire :stall_frn_fdis_iu6_i1_rte_axu1_d
  wire :stall_frn_fdis_iu6_i1_rte_axu1_l2
  wire :stall_frn_fdis_iu6_i1_valop_d
  wire :stall_frn_fdis_iu6_i1_valop_l2
  wire :stall_frn_fdis_iu6_i1_ord_d
  wire :stall_frn_fdis_iu6_i1_ord_l2
  wire :stall_frn_fdis_iu6_i1_cord_d
  wire :stall_frn_fdis_iu6_i1_cord_l2
  wire :stall_frn_fdis_iu6_i1_error_d, width: 3
  wire :stall_frn_fdis_iu6_i1_error_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_btb_entry_d
  wire :stall_frn_fdis_iu6_i1_btb_entry_l2
  wire :stall_frn_fdis_iu6_i1_btb_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i1_btb_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i1_bta_val_d
  wire :stall_frn_fdis_iu6_i1_bta_val_l2
  wire :stall_frn_fdis_iu6_i1_fusion_d, width: 20
  wire :stall_frn_fdis_iu6_i1_fusion_l2, width: 20
  wire :stall_frn_fdis_iu6_i1_spec_d
  wire :stall_frn_fdis_iu6_i1_spec_l2
  wire :stall_frn_fdis_iu6_i1_type_fp_d
  wire :stall_frn_fdis_iu6_i1_type_fp_l2
  wire :stall_frn_fdis_iu6_i1_type_ap_d
  wire :stall_frn_fdis_iu6_i1_type_ap_l2
  wire :stall_frn_fdis_iu6_i1_type_spv_d
  wire :stall_frn_fdis_iu6_i1_type_spv_l2
  wire :stall_frn_fdis_iu6_i1_type_st_d
  wire :stall_frn_fdis_iu6_i1_type_st_l2
  wire :stall_frn_fdis_iu6_i1_async_block_d
  wire :stall_frn_fdis_iu6_i1_async_block_l2
  wire :stall_frn_fdis_iu6_i1_np1_flush_d
  wire :stall_frn_fdis_iu6_i1_np1_flush_l2
  wire :stall_frn_fdis_iu6_i1_core_block_d
  wire :stall_frn_fdis_iu6_i1_core_block_l2
  wire :stall_frn_fdis_iu6_i1_isram_d
  wire :stall_frn_fdis_iu6_i1_isram_l2
  wire :stall_frn_fdis_iu6_i1_isload_d
  wire :stall_frn_fdis_iu6_i1_isload_l2
  wire :stall_frn_fdis_iu6_i1_isstore_d
  wire :stall_frn_fdis_iu6_i1_isstore_l2
  wire :stall_frn_fdis_iu6_i1_instr_d, width: 32
  wire :stall_frn_fdis_iu6_i1_instr_l2, width: 32
  wire :stall_frn_fdis_iu6_i1_ifar_d, width: 20
  wire :stall_frn_fdis_iu6_i1_ifar_l2, width: 20
  wire :stall_frn_fdis_iu6_i1_bta_d, width: 20
  wire :stall_frn_fdis_iu6_i1_bta_l2, width: 20
  wire :stall_frn_fdis_iu6_i1_br_pred_d
  wire :stall_frn_fdis_iu6_i1_br_pred_l2
  wire :stall_frn_fdis_iu6_i1_bh_update_d
  wire :stall_frn_fdis_iu6_i1_bh_update_l2
  wire :stall_frn_fdis_iu6_i1_bh0_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i1_bh0_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i1_bh1_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i1_bh1_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i1_bh2_hist_d, width: 2
  wire :stall_frn_fdis_iu6_i1_bh2_hist_l2, width: 2
  wire :stall_frn_fdis_iu6_i1_gshare_d, width: 18
  wire :stall_frn_fdis_iu6_i1_gshare_l2, width: 18
  wire :stall_frn_fdis_iu6_i1_ls_ptr_d, width: 3
  wire :stall_frn_fdis_iu6_i1_ls_ptr_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_match_d
  wire :stall_frn_fdis_iu6_i1_match_l2
  wire :stall_frn_fdis_iu6_i1_ilat_d, width: 4
  wire :stall_frn_fdis_iu6_i1_ilat_l2, width: 4
  wire :stall_frn_fdis_iu6_i1_t1_v_d
  wire :stall_frn_fdis_iu6_i1_t1_v_l2
  wire :stall_frn_fdis_iu6_i1_t1_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_t1_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_t1_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_v_d
  wire :stall_frn_fdis_iu6_i1_t2_v_l2
  wire :stall_frn_fdis_iu6_i1_t2_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_t2_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_t3_v_d
  wire :stall_frn_fdis_iu6_i1_t3_v_l2
  wire :stall_frn_fdis_iu6_i1_t3_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_t3_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_v_d
  wire :stall_frn_fdis_iu6_i1_s1_v_l2
  wire :stall_frn_fdis_iu6_i1_s1_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i1_s1_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i1_s1_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_dep_hit_d
  wire :stall_frn_fdis_iu6_i1_s1_dep_hit_l2
  wire :stall_frn_fdis_iu6_i1_s2_v_d
  wire :stall_frn_fdis_iu6_i1_s2_v_l2
  wire :stall_frn_fdis_iu6_i1_s2_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i1_s2_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i1_s2_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_s2_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_s2_dep_hit_d
  wire :stall_frn_fdis_iu6_i1_s2_dep_hit_l2
  wire :stall_frn_fdis_iu6_i1_s3_v_d
  wire :stall_frn_fdis_iu6_i1_s3_v_l2
  wire :stall_frn_fdis_iu6_i1_s3_a_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_a_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_p_d, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_p_l2, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_itag_d, width: 7
  wire :stall_frn_fdis_iu6_i1_s3_itag_l2, width: 7
  wire :stall_frn_fdis_iu6_i1_s3_t_d, width: 3
  wire :stall_frn_fdis_iu6_i1_s3_t_l2, width: 3
  wire :stall_frn_fdis_iu6_i1_s3_dep_hit_d
  wire :stall_frn_fdis_iu6_i1_s3_dep_hit_l2
  wire :fdis_frn_iu6_stall_d, width: 19
  wire :fdis_frn_iu6_stall_l2, width: 19
  wire :fdis_frn_iu6_stall_dly
  wire :next_itag_0_d, width: 7
  wire :next_itag_0_l2, width: 7
  wire :next_itag_1_d, width: 7
  wire :next_itag_1_l2, width: 7
  wire :i0_itag_next, width: 7
  wire :i1_itag_next, width: 7
  wire :inc_0
  wire :inc_1
  wire :cp_high_credit_cnt_d, width: 7
  wire :cp_high_credit_cnt_l2, width: 7
  wire :cp_med_credit_cnt_d, width: 7
  wire :cp_med_credit_cnt_l2, width: 7
  wire :cp_credit_cnt_mux, width: 7
  wire :high_cnt_plus2_temp, width: 7
  wire :high_cnt_plus2, width: 7
  wire :high_cnt_plus1_temp, width: 7
  wire :high_cnt_plus1, width: 7
  wire :high_cnt_minus1_temp, width: 7
  wire :high_cnt_minus1, width: 7
  wire :high_cnt_minus2_temp, width: 7
  wire :high_cnt_minus2, width: 7
  wire :med_cnt_plus2_temp, width: 7
  wire :med_cnt_plus2, width: 7
  wire :med_cnt_plus1_temp, width: 7
  wire :med_cnt_plus1, width: 7
  wire :med_cnt_minus1_temp, width: 7
  wire :med_cnt_minus1, width: 7
  wire :med_cnt_minus2_temp, width: 7
  wire :med_cnt_minus2, width: 7
  wire :ucode_cnt_d, width: 3
  wire :ucode_cnt_l2, width: 3
  wire :ucode_cnt_save_d, width: 3
  wire :ucode_cnt_save_l2, width: 3
  wire :cp_flush_d
  wire :cp_flush_l2
  wire :cp_flush_into_uc_d
  wire :cp_flush_into_uc_l2
  wire :br_iu_hold_d
  wire :br_iu_hold_l2
  wire :hold_instructions_d
  wire :hold_instructions_l2
  wire :cp_rn_empty_l2
  wire :high_pri_mask_l2
  wire :gpr_iu5_i0_src1_p, width: 6
  wire :gpr_iu5_i0_src2_p, width: 6
  wire :gpr_iu5_i0_src3_p, width: 6
  wire :gpr_iu5_i1_src1_p, width: 6
  wire :gpr_iu5_i1_src2_p, width: 6
  wire :gpr_iu5_i1_src3_p, width: 6
  wire :gpr_iu5_i0_src1_itag, width: 7
  wire :gpr_iu5_i0_src2_itag, width: 7
  wire :gpr_iu5_i0_src3_itag, width: 7
  wire :gpr_iu5_i1_src1_itag, width: 7
  wire :gpr_iu5_i1_src2_itag, width: 7
  wire :gpr_iu5_i1_src3_itag, width: 7
  wire :gpr_s1_dep_hit
  wire :gpr_s2_dep_hit
  wire :gpr_s3_dep_hit
  wire :gpr_cp_i0_wr_v
  wire :gpr_cp_i0_wr_a, width: 6
  wire :gpr_cp_i0_wr_p, width: 6
  wire :gpr_cp_i0_wr_itag, width: 7
  wire :gpr_cp_i1_wr_v
  wire :gpr_cp_i1_wr_a, width: 6
  wire :gpr_cp_i1_wr_p, width: 6
  wire :gpr_cp_i1_wr_itag, width: 7
  wire :gpr_spec_i0_wr_v
  wire :gpr_spec_i0_wr_v_fast
  wire :gpr_spec_i0_wr_a, width: 6
  wire :gpr_spec_i0_wr_p, width: 6
  wire :gpr_spec_i0_wr_itag, width: 7
  wire :gpr_spec_i1_wr_v
  wire :gpr_spec_i1_wr_v_fast
  wire :gpr_spec_i1_wr_a, width: 6
  wire :gpr_spec_i1_wr_p, width: 6
  wire :gpr_spec_i1_wr_itag, width: 7
  wire :next_gpr_0_v
  wire :next_gpr_0, width: 6
  wire :next_gpr_1_v
  wire :next_gpr_1, width: 6
  wire :cr_iu5_i0_src1_p, width: 5
  wire :cr_iu5_i0_src2_p, width: 5
  wire :cr_iu5_i0_src3_p, width: 5
  wire :cr_iu5_i1_src1_p, width: 5
  wire :cr_iu5_i1_src2_p, width: 5
  wire :cr_iu5_i1_src3_p, width: 5
  wire :cr_iu5_i0_src1_itag, width: 7
  wire :cr_iu5_i0_src2_itag, width: 7
  wire :cr_iu5_i0_src3_itag, width: 7
  wire :cr_iu5_i1_src1_itag, width: 7
  wire :cr_iu5_i1_src2_itag, width: 7
  wire :cr_iu5_i1_src3_itag, width: 7
  wire :cr_s1_dep_hit
  wire :cr_s2_dep_hit
  wire :cr_s3_dep_hit
  wire :cr_cp_i0_wr_v
  wire :cr_cp_i0_wr_a, width: 5
  wire :cr_cp_i0_wr_p, width: 5
  wire :cr_cp_i0_wr_itag, width: 7
  wire :cr_cp_i1_wr_v
  wire :cr_cp_i1_wr_a, width: 5
  wire :cr_cp_i1_wr_p, width: 5
  wire :cr_cp_i1_wr_itag, width: 7
  wire :cr_spec_i0_wr_v
  wire :cr_spec_i0_wr_v_fast
  wire :cr_spec_i0_wr_a, width: 5
  wire :cr_spec_i0_wr_p, width: 5
  wire :cr_spec_i0_wr_itag, width: 7
  wire :cr_spec_i1_wr_v
  wire :cr_spec_i1_wr_v_fast
  wire :cr_spec_i1_wr_a, width: 5
  wire :cr_spec_i1_wr_p, width: 5
  wire :cr_spec_i1_wr_itag, width: 7
  wire :next_cr_0_v
  wire :next_cr_0, width: 5
  wire :next_cr_1_v
  wire :next_cr_1, width: 5
  wire :lr_iu5_i0_src1_p, width: 3
  wire :lr_iu5_i0_src2_p, width: 3
  wire :lr_iu5_i0_src3_p, width: 3
  wire :lr_iu5_i1_src1_p, width: 3
  wire :lr_iu5_i1_src2_p, width: 3
  wire :lr_iu5_i1_src3_p, width: 3
  wire :lr_iu5_i0_src1_itag, width: 7
  wire :lr_iu5_i0_src2_itag, width: 7
  wire :lr_iu5_i0_src3_itag, width: 7
  wire :lr_iu5_i1_src1_itag, width: 7
  wire :lr_iu5_i1_src2_itag, width: 7
  wire :lr_iu5_i1_src3_itag, width: 7
  wire :lr_s1_dep_hit
  wire :lr_s2_dep_hit
  wire :lr_s3_dep_hit
  wire :lr_cp_i0_wr_v
  wire :lr_cp_i0_wr_a, width: 3
  wire :lr_cp_i0_wr_p, width: 3
  wire :lr_cp_i0_wr_itag, width: 7
  wire :lr_cp_i1_wr_v
  wire :lr_cp_i1_wr_a, width: 3
  wire :lr_cp_i1_wr_p, width: 3
  wire :lr_cp_i1_wr_itag, width: 7
  wire :lr_spec_i0_wr_v
  wire :lr_spec_i0_wr_v_fast
  wire :lr_spec_i0_wr_a, width: 3
  wire :lr_spec_i0_wr_p, width: 3
  wire :lr_spec_i0_wr_itag, width: 7
  wire :lr_spec_i1_wr_v
  wire :lr_spec_i1_wr_v_fast
  wire :lr_spec_i1_wr_a, width: 3
  wire :lr_spec_i1_wr_p, width: 3
  wire :lr_spec_i1_wr_itag, width: 7
  wire :next_lr_0_v
  wire :next_lr_0, width: 3
  wire :next_lr_1_v
  wire :next_lr_1, width: 3
  wire :ctr_iu5_i0_src1_p, width: 3
  wire :ctr_iu5_i0_src2_p, width: 3
  wire :ctr_iu5_i0_src3_p, width: 3
  wire :ctr_iu5_i1_src1_p, width: 3
  wire :ctr_iu5_i1_src2_p, width: 3
  wire :ctr_iu5_i1_src3_p, width: 3
  wire :ctr_iu5_i0_src1_itag, width: 7
  wire :ctr_iu5_i0_src2_itag, width: 7
  wire :ctr_iu5_i0_src3_itag, width: 7
  wire :ctr_iu5_i1_src1_itag, width: 7
  wire :ctr_iu5_i1_src2_itag, width: 7
  wire :ctr_iu5_i1_src3_itag, width: 7
  wire :ctr_s1_dep_hit
  wire :ctr_s2_dep_hit
  wire :ctr_s3_dep_hit
  wire :ctr_cp_i0_wr_v
  wire :ctr_cp_i0_wr_a, width: 3
  wire :ctr_cp_i0_wr_p, width: 3
  wire :ctr_cp_i0_wr_itag, width: 7
  wire :ctr_cp_i1_wr_v
  wire :ctr_cp_i1_wr_a, width: 3
  wire :ctr_cp_i1_wr_p, width: 3
  wire :ctr_cp_i1_wr_itag, width: 7
  wire :ctr_spec_i0_wr_v
  wire :ctr_spec_i0_wr_v_fast
  wire :ctr_spec_i0_wr_a, width: 3
  wire :ctr_spec_i0_wr_p, width: 3
  wire :ctr_spec_i0_wr_itag, width: 7
  wire :ctr_spec_i1_wr_v
  wire :ctr_spec_i1_wr_v_fast
  wire :ctr_spec_i1_wr_a, width: 3
  wire :ctr_spec_i1_wr_p, width: 3
  wire :ctr_spec_i1_wr_itag, width: 7
  wire :next_ctr_0_v
  wire :next_ctr_0, width: 3
  wire :next_ctr_1_v
  wire :next_ctr_1, width: 3
  wire :xer_iu5_i0_src1_p, width: 4
  wire :xer_iu5_i0_src2_p, width: 4
  wire :xer_iu5_i0_src3_p, width: 4
  wire :xer_iu5_i1_src1_p, width: 4
  wire :xer_iu5_i1_src2_p, width: 4
  wire :xer_iu5_i1_src3_p, width: 4
  wire :xer_iu5_i0_src1_itag, width: 7
  wire :xer_iu5_i0_src2_itag, width: 7
  wire :xer_iu5_i0_src3_itag, width: 7
  wire :xer_iu5_i1_src1_itag, width: 7
  wire :xer_iu5_i1_src2_itag, width: 7
  wire :xer_iu5_i1_src3_itag, width: 7
  wire :xer_s1_dep_hit
  wire :xer_s2_dep_hit
  wire :xer_s3_dep_hit
  wire :xer_cp_i0_wr_v
  wire :xer_cp_i0_wr_a, width: 4
  wire :xer_cp_i0_wr_p, width: 4
  wire :xer_cp_i0_wr_itag, width: 7
  wire :xer_cp_i1_wr_v
  wire :xer_cp_i1_wr_a, width: 4
  wire :xer_cp_i1_wr_p, width: 4
  wire :xer_cp_i1_wr_itag, width: 7
  wire :xer_spec_i0_wr_v
  wire :xer_spec_i0_wr_v_fast
  wire :xer_spec_i0_wr_a, width: 4
  wire :xer_spec_i0_wr_p, width: 4
  wire :xer_spec_i0_wr_itag, width: 7
  wire :xer_spec_i1_wr_v
  wire :xer_spec_i1_wr_v_fast
  wire :xer_spec_i1_wr_a, width: 4
  wire :xer_spec_i1_wr_p, width: 4
  wire :xer_spec_i1_wr_itag, width: 7
  wire :next_xer_0_v
  wire :next_xer_0, width: 4
  wire :next_xer_1_v
  wire :next_xer_1, width: 4
  wire :gpr_send_cnt, width: 2
  wire :cr_send_cnt, width: 2
  wire :cr_send_t1_cnt, width: 2
  wire :cr_send_t3_cnt, width: 2
  wire :lr_send_cnt, width: 2
  wire :ctr_send_cnt, width: 2
  wire :xer_send_cnt, width: 2
  wire :ucode_send_cnt, width: 2
  wire :ucode_cnt_i0, width: 3
  wire :ucode_cnt_i1, width: 3
  wire :cpl_credit_ok
  wire :gpr_send_ok
  wire :cr_send_ok
  wire :lr_send_ok
  wire :ctr_send_ok
  wire :xer_send_ok
  wire :cp_empty_ok
  wire :send_instructions
  wire :perf_iu5_stall_d
  wire :perf_iu5_stall_l2
  wire :perf_iu5_cpl_credit_stall_d
  wire :perf_iu5_cpl_credit_stall_l2
  wire :perf_iu5_gpr_credit_stall_d
  wire :perf_iu5_gpr_credit_stall_l2
  wire :perf_iu5_cr_credit_stall_d
  wire :perf_iu5_cr_credit_stall_l2
  wire :perf_iu5_lr_credit_stall_d
  wire :perf_iu5_lr_credit_stall_l2
  wire :perf_iu5_ctr_credit_stall_d
  wire :perf_iu5_ctr_credit_stall_l2
  wire :perf_iu5_xer_credit_stall_d
  wire :perf_iu5_xer_credit_stall_l2
  wire :perf_iu5_br_hold_stall_d
  wire :perf_iu5_br_hold_stall_l2
  wire :perf_iu5_axu_hold_stall_d
  wire :perf_iu5_axu_hold_stall_l2
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :iu6_i0_itag_inc_inc, width: 2
  wire :iu6_i1_itag_inc_inc, width: 2
  wire :gpr_rn_map_func_scan_in
  wire :gpr_rn_map_func_scan_out
  wire :cr_rn_map_func_scan_in
  wire :cr_rn_map_func_scan_out
  wire :cr_rn_map_src1_a, width: 5
  wire :cr_rn_map_src2_a, width: 5
  wire :cr_rn_map_src3_a, width: 5
  wire :cr_rn_map_src4_a, width: 5
  wire :cr_rn_map_src5_a, width: 5
  wire :cr_rn_map_src6_a, width: 5
  wire :lr_rn_map_func_scan_in
  wire :lr_rn_map_func_scan_out
  wire :lr_rn_map_src1_a, width: 3
  wire :lr_rn_map_src2_a, width: 3
  wire :lr_rn_map_src3_a, width: 3
  wire :lr_rn_map_src4_a, width: 3
  wire :lr_rn_map_src5_a, width: 3
  wire :lr_rn_map_src6_a, width: 3
  wire :ctr_rn_map_func_scan_in
  wire :ctr_rn_map_func_scan_out
  wire :ctr_rn_map_src1_a, width: 3
  wire :ctr_rn_map_src2_a, width: 3
  wire :ctr_rn_map_src3_a, width: 3
  wire :ctr_rn_map_src4_a, width: 3
  wire :ctr_rn_map_src5_a, width: 3
  wire :ctr_rn_map_src6_a, width: 3
  wire :xer_rn_map_func_scan_in
  wire :xer_rn_map_func_scan_out
  wire :xer_rn_map_src1_a, width: 4
  wire :xer_rn_map_src2_a, width: 4
  wire :xer_rn_map_src3_a, width: 4
  wire :xer_rn_map_src4_a, width: 4
  wire :xer_rn_map_src5_a, width: 4
  wire :xer_rn_map_src6_a, width: 4
  wire :next_itag_0_latch_scin, width: 7
  wire :next_itag_0_latch_scout, width: 7
  wire :next_itag_1_latch_scin, width: 7
  wire :next_itag_1_latch_scout, width: 7
  wire :cp_high_credit_cnt_latch_scin, width: 7
  wire :cp_high_credit_cnt_latch_scout, width: 7
  wire :cp_med_credit_cnt_latch_scin, width: 7
  wire :cp_med_credit_cnt_latch_scout, width: 7
  wire :ucode_cnt_latch_scin, width: 3
  wire :ucode_cnt_latch_scout, width: 3
  wire :ucode_cnt_save_latch_scin, width: 3
  wire :ucode_cnt_save_latch_scout, width: 3
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :cp_flush_into_uc_latch_scin
  wire :cp_flush_into_uc_latch_scout
  wire :br_iu_hold_latch_scin
  wire :br_iu_hold_latch_scout
  wire :hold_instructions_latch_scin
  wire :hold_instructions_latch_scout
  wire :cp_rn_empty_latch_scin
  wire :cp_rn_empty_latch_scout
  wire :high_pri_mask_latch_scin
  wire :high_pri_mask_latch_scout
  wire :fdis_frn_iu6_stall_latch_scin, width: 19
  wire :fdis_frn_iu6_stall_latch_scout, width: 19
  wire :frn_fdis_iu6_i0_vld_latch_scin
  wire :frn_fdis_iu6_i0_vld_latch_scout
  wire :frn_fdis_iu6_i0_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i0_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i0_ucode_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_ucode_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_ucode_cnt_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_ucode_cnt_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_2ucode_latch_scin
  wire :frn_fdis_iu6_i0_2ucode_latch_scout
  wire :frn_fdis_iu6_i0_fuse_nop_latch_scin
  wire :frn_fdis_iu6_i0_fuse_nop_latch_scout
  wire :frn_fdis_iu6_i0_rte_lq_latch_scin
  wire :frn_fdis_iu6_i0_rte_lq_latch_scout
  wire :frn_fdis_iu6_i0_rte_sq_latch_scin
  wire :frn_fdis_iu6_i0_rte_sq_latch_scout
  wire :frn_fdis_iu6_i0_rte_fx0_latch_scin
  wire :frn_fdis_iu6_i0_rte_fx0_latch_scout
  wire :frn_fdis_iu6_i0_rte_fx1_latch_scin
  wire :frn_fdis_iu6_i0_rte_fx1_latch_scout
  wire :frn_fdis_iu6_i0_rte_axu0_latch_scin
  wire :frn_fdis_iu6_i0_rte_axu0_latch_scout
  wire :frn_fdis_iu6_i0_rte_axu1_latch_scin
  wire :frn_fdis_iu6_i0_rte_axu1_latch_scout
  wire :frn_fdis_iu6_i0_valop_latch_scin
  wire :frn_fdis_iu6_i0_valop_latch_scout
  wire :frn_fdis_iu6_i0_ord_latch_scin
  wire :frn_fdis_iu6_i0_ord_latch_scout
  wire :frn_fdis_iu6_i0_cord_latch_scin
  wire :frn_fdis_iu6_i0_cord_latch_scout
  wire :frn_fdis_iu6_i0_error_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_error_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_btb_entry_latch_scin
  wire :frn_fdis_iu6_i0_btb_entry_latch_scout
  wire :frn_fdis_iu6_i0_btb_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i0_btb_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i0_bta_val_latch_scin
  wire :frn_fdis_iu6_i0_bta_val_latch_scout
  wire :frn_fdis_iu6_i0_fusion_latch_scin, width: 20
  wire :frn_fdis_iu6_i0_fusion_latch_scout, width: 20
  wire :frn_fdis_iu6_i0_spec_latch_scin
  wire :frn_fdis_iu6_i0_spec_latch_scout
  wire :frn_fdis_iu6_i0_type_fp_latch_scin
  wire :frn_fdis_iu6_i0_type_fp_latch_scout
  wire :frn_fdis_iu6_i0_type_ap_latch_scin
  wire :frn_fdis_iu6_i0_type_ap_latch_scout
  wire :frn_fdis_iu6_i0_type_spv_latch_scin
  wire :frn_fdis_iu6_i0_type_spv_latch_scout
  wire :frn_fdis_iu6_i0_type_st_latch_scin
  wire :frn_fdis_iu6_i0_type_st_latch_scout
  wire :frn_fdis_iu6_i0_async_block_latch_scin
  wire :frn_fdis_iu6_i0_async_block_latch_scout
  wire :frn_fdis_iu6_i0_np1_flush_latch_scin
  wire :frn_fdis_iu6_i0_np1_flush_latch_scout
  wire :frn_fdis_iu6_i0_core_block_latch_scin
  wire :frn_fdis_iu6_i0_core_block_latch_scout
  wire :frn_fdis_iu6_i0_isram_latch_scin
  wire :frn_fdis_iu6_i0_isram_latch_scout
  wire :frn_fdis_iu6_i0_isload_latch_scin
  wire :frn_fdis_iu6_i0_isload_latch_scout
  wire :frn_fdis_iu6_i0_isstore_latch_scin
  wire :frn_fdis_iu6_i0_isstore_latch_scout
  wire :frn_fdis_iu6_i0_instr_latch_scin, width: 32
  wire :frn_fdis_iu6_i0_instr_latch_scout, width: 32
  wire :frn_fdis_iu6_i0_ifar_latch_scin, width: 20
  wire :frn_fdis_iu6_i0_ifar_latch_scout, width: 20
  wire :frn_fdis_iu6_i0_bta_latch_scin, width: 20
  wire :frn_fdis_iu6_i0_bta_latch_scout, width: 20
  wire :frn_fdis_iu6_i0_br_pred_latch_scin
  wire :frn_fdis_iu6_i0_br_pred_latch_scout
  wire :frn_fdis_iu6_i0_bh_update_latch_scin
  wire :frn_fdis_iu6_i0_bh_update_latch_scout
  wire :frn_fdis_iu6_i0_bh0_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i0_bh0_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i0_bh1_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i0_bh1_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i0_bh2_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i0_bh2_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i0_gshare_latch_scin, width: 18
  wire :frn_fdis_iu6_i0_gshare_latch_scout, width: 18
  wire :frn_fdis_iu6_i0_ls_ptr_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_ls_ptr_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_match_latch_scin
  wire :frn_fdis_iu6_i0_match_latch_scout
  wire :frn_fdis_iu6_i0_ilat_latch_scin, width: 4
  wire :frn_fdis_iu6_i0_ilat_latch_scout, width: 4
  wire :frn_fdis_iu6_i0_t1_v_latch_scin
  wire :frn_fdis_iu6_i0_t1_v_latch_scout
  wire :frn_fdis_iu6_i0_t1_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_t1_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_t1_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t1_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t1_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t1_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t2_v_latch_scin
  wire :frn_fdis_iu6_i0_t2_v_latch_scout
  wire :frn_fdis_iu6_i0_t2_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t2_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t2_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t2_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t2_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_t2_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_t3_v_latch_scin
  wire :frn_fdis_iu6_i0_t3_v_latch_scout
  wire :frn_fdis_iu6_i0_t3_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t3_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t3_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_t3_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_t3_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_t3_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_s1_v_latch_scin
  wire :frn_fdis_iu6_i0_s1_v_latch_scout
  wire :frn_fdis_iu6_i0_s1_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s1_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s1_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s1_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s1_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i0_s1_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i0_s1_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_s1_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_s2_v_latch_scin
  wire :frn_fdis_iu6_i0_s2_v_latch_scout
  wire :frn_fdis_iu6_i0_s2_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s2_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s2_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s2_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s2_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i0_s2_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i0_s2_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_s2_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i0_s3_v_latch_scin
  wire :frn_fdis_iu6_i0_s3_v_latch_scout
  wire :frn_fdis_iu6_i0_s3_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s3_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s3_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i0_s3_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i0_s3_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i0_s3_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i0_s3_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i0_s3_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_vld_latch_scin
  wire :frn_fdis_iu6_i1_vld_latch_scout
  wire :frn_fdis_iu6_i1_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i1_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i1_ucode_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_ucode_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_ucode_cnt_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_ucode_cnt_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_fuse_nop_latch_scin
  wire :frn_fdis_iu6_i1_fuse_nop_latch_scout
  wire :frn_fdis_iu6_i1_rte_lq_latch_scin
  wire :frn_fdis_iu6_i1_rte_lq_latch_scout
  wire :frn_fdis_iu6_i1_rte_sq_latch_scin
  wire :frn_fdis_iu6_i1_rte_sq_latch_scout
  wire :frn_fdis_iu6_i1_rte_fx0_latch_scin
  wire :frn_fdis_iu6_i1_rte_fx0_latch_scout
  wire :frn_fdis_iu6_i1_rte_fx1_latch_scin
  wire :frn_fdis_iu6_i1_rte_fx1_latch_scout
  wire :frn_fdis_iu6_i1_rte_axu0_latch_scin
  wire :frn_fdis_iu6_i1_rte_axu0_latch_scout
  wire :frn_fdis_iu6_i1_rte_axu1_latch_scin
  wire :frn_fdis_iu6_i1_rte_axu1_latch_scout
  wire :frn_fdis_iu6_i1_valop_latch_scin
  wire :frn_fdis_iu6_i1_valop_latch_scout
  wire :frn_fdis_iu6_i1_ord_latch_scin
  wire :frn_fdis_iu6_i1_ord_latch_scout
  wire :frn_fdis_iu6_i1_cord_latch_scin
  wire :frn_fdis_iu6_i1_cord_latch_scout
  wire :frn_fdis_iu6_i1_error_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_error_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_btb_entry_latch_scin
  wire :frn_fdis_iu6_i1_btb_entry_latch_scout
  wire :frn_fdis_iu6_i1_btb_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i1_btb_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i1_bta_val_latch_scin
  wire :frn_fdis_iu6_i1_bta_val_latch_scout
  wire :frn_fdis_iu6_i1_fusion_latch_scin, width: 20
  wire :frn_fdis_iu6_i1_fusion_latch_scout, width: 20
  wire :frn_fdis_iu6_i1_spec_latch_scin
  wire :frn_fdis_iu6_i1_spec_latch_scout
  wire :frn_fdis_iu6_i1_type_fp_latch_scin
  wire :frn_fdis_iu6_i1_type_fp_latch_scout
  wire :frn_fdis_iu6_i1_type_ap_latch_scin
  wire :frn_fdis_iu6_i1_type_ap_latch_scout
  wire :frn_fdis_iu6_i1_type_spv_latch_scin
  wire :frn_fdis_iu6_i1_type_spv_latch_scout
  wire :frn_fdis_iu6_i1_type_st_latch_scin
  wire :frn_fdis_iu6_i1_type_st_latch_scout
  wire :frn_fdis_iu6_i1_async_block_latch_scin
  wire :frn_fdis_iu6_i1_async_block_latch_scout
  wire :frn_fdis_iu6_i1_np1_flush_latch_scin
  wire :frn_fdis_iu6_i1_np1_flush_latch_scout
  wire :frn_fdis_iu6_i1_core_block_latch_scin
  wire :frn_fdis_iu6_i1_core_block_latch_scout
  wire :frn_fdis_iu6_i1_isram_latch_scin
  wire :frn_fdis_iu6_i1_isram_latch_scout
  wire :frn_fdis_iu6_i1_isload_latch_scin
  wire :frn_fdis_iu6_i1_isload_latch_scout
  wire :frn_fdis_iu6_i1_isstore_latch_scin
  wire :frn_fdis_iu6_i1_isstore_latch_scout
  wire :frn_fdis_iu6_i1_instr_latch_scin, width: 32
  wire :frn_fdis_iu6_i1_instr_latch_scout, width: 32
  wire :frn_fdis_iu6_i1_ifar_latch_scin, width: 20
  wire :frn_fdis_iu6_i1_ifar_latch_scout, width: 20
  wire :frn_fdis_iu6_i1_bta_latch_scin, width: 20
  wire :frn_fdis_iu6_i1_bta_latch_scout, width: 20
  wire :frn_fdis_iu6_i1_br_pred_latch_scin
  wire :frn_fdis_iu6_i1_br_pred_latch_scout
  wire :frn_fdis_iu6_i1_bh_update_latch_scin
  wire :frn_fdis_iu6_i1_bh_update_latch_scout
  wire :frn_fdis_iu6_i1_bh0_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i1_bh0_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i1_bh1_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i1_bh1_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i1_bh2_hist_latch_scin, width: 2
  wire :frn_fdis_iu6_i1_bh2_hist_latch_scout, width: 2
  wire :frn_fdis_iu6_i1_gshare_latch_scin, width: 18
  wire :frn_fdis_iu6_i1_gshare_latch_scout, width: 18
  wire :frn_fdis_iu6_i1_ls_ptr_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_ls_ptr_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_match_latch_scin
  wire :frn_fdis_iu6_i1_match_latch_scout
  wire :frn_fdis_iu6_i1_ilat_latch_scin, width: 4
  wire :frn_fdis_iu6_i1_ilat_latch_scout, width: 4
  wire :frn_fdis_iu6_i1_t1_v_latch_scin
  wire :frn_fdis_iu6_i1_t1_v_latch_scout
  wire :frn_fdis_iu6_i1_t1_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_t1_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_t1_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t1_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t1_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t1_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t2_v_latch_scin
  wire :frn_fdis_iu6_i1_t2_v_latch_scout
  wire :frn_fdis_iu6_i1_t2_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t2_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t2_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t2_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t2_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_t2_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_t3_v_latch_scin
  wire :frn_fdis_iu6_i1_t3_v_latch_scout
  wire :frn_fdis_iu6_i1_t3_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t3_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t3_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_t3_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_t3_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_t3_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_s1_v_latch_scin
  wire :frn_fdis_iu6_i1_s1_v_latch_scout
  wire :frn_fdis_iu6_i1_s1_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s1_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s1_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s1_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s1_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i1_s1_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i1_s1_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_s1_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_s1_dep_hit_latch_scin
  wire :frn_fdis_iu6_i1_s1_dep_hit_latch_scout
  wire :frn_fdis_iu6_i1_s2_v_latch_scin
  wire :frn_fdis_iu6_i1_s2_v_latch_scout
  wire :frn_fdis_iu6_i1_s2_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s2_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s2_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s2_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s2_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i1_s2_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i1_s2_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_s2_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_s2_dep_hit_latch_scin
  wire :frn_fdis_iu6_i1_s2_dep_hit_latch_scout
  wire :frn_fdis_iu6_i1_s3_v_latch_scin
  wire :frn_fdis_iu6_i1_s3_v_latch_scout
  wire :frn_fdis_iu6_i1_s3_a_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s3_a_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s3_p_latch_scin, width: 6
  wire :frn_fdis_iu6_i1_s3_p_latch_scout, width: 6
  wire :frn_fdis_iu6_i1_s3_itag_latch_scin, width: 7
  wire :frn_fdis_iu6_i1_s3_itag_latch_scout, width: 7
  wire :frn_fdis_iu6_i1_s3_t_latch_scin, width: 3
  wire :frn_fdis_iu6_i1_s3_t_latch_scout, width: 3
  wire :frn_fdis_iu6_i1_s3_dep_hit_latch_scin
  wire :frn_fdis_iu6_i1_s3_dep_hit_latch_scout
  wire :stall_frn_fdis_iu6_i0_vld_latch_scin
  wire :stall_frn_fdis_iu6_i0_vld_latch_scout
  wire :stall_frn_fdis_iu6_i0_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i0_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i0_ucode_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_cnt_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_2ucode_latch_scin
  wire :stall_frn_fdis_iu6_i0_2ucode_latch_scout
  wire :stall_frn_fdis_iu6_i0_fuse_nop_latch_scin
  wire :stall_frn_fdis_iu6_i0_fuse_nop_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_lq_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_lq_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_sq_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_sq_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_fx0_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_fx0_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_fx1_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_fx1_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_axu0_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_axu0_latch_scout
  wire :stall_frn_fdis_iu6_i0_rte_axu1_latch_scin
  wire :stall_frn_fdis_iu6_i0_rte_axu1_latch_scout
  wire :stall_frn_fdis_iu6_i0_valop_latch_scin
  wire :stall_frn_fdis_iu6_i0_valop_latch_scout
  wire :stall_frn_fdis_iu6_i0_ord_latch_scin
  wire :stall_frn_fdis_iu6_i0_ord_latch_scout
  wire :stall_frn_fdis_iu6_i0_cord_latch_scin
  wire :stall_frn_fdis_iu6_i0_cord_latch_scout
  wire :stall_frn_fdis_iu6_i0_error_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_error_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_btb_entry_latch_scin
  wire :stall_frn_fdis_iu6_i0_btb_entry_latch_scout
  wire :stall_frn_fdis_iu6_i0_btb_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i0_btb_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i0_bta_val_latch_scin
  wire :stall_frn_fdis_iu6_i0_bta_val_latch_scout
  wire :stall_frn_fdis_iu6_i0_fusion_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i0_fusion_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i0_spec_latch_scin
  wire :stall_frn_fdis_iu6_i0_spec_latch_scout
  wire :stall_frn_fdis_iu6_i0_type_fp_latch_scin
  wire :stall_frn_fdis_iu6_i0_type_fp_latch_scout
  wire :stall_frn_fdis_iu6_i0_type_ap_latch_scin
  wire :stall_frn_fdis_iu6_i0_type_ap_latch_scout
  wire :stall_frn_fdis_iu6_i0_type_spv_latch_scin
  wire :stall_frn_fdis_iu6_i0_type_spv_latch_scout
  wire :stall_frn_fdis_iu6_i0_type_st_latch_scin
  wire :stall_frn_fdis_iu6_i0_type_st_latch_scout
  wire :stall_frn_fdis_iu6_i0_async_block_latch_scin
  wire :stall_frn_fdis_iu6_i0_async_block_latch_scout
  wire :stall_frn_fdis_iu6_i0_np1_flush_latch_scin
  wire :stall_frn_fdis_iu6_i0_np1_flush_latch_scout
  wire :stall_frn_fdis_iu6_i0_core_block_latch_scin
  wire :stall_frn_fdis_iu6_i0_core_block_latch_scout
  wire :stall_frn_fdis_iu6_i0_isram_latch_scin
  wire :stall_frn_fdis_iu6_i0_isram_latch_scout
  wire :stall_frn_fdis_iu6_i0_isload_latch_scin
  wire :stall_frn_fdis_iu6_i0_isload_latch_scout
  wire :stall_frn_fdis_iu6_i0_isstore_latch_scin
  wire :stall_frn_fdis_iu6_i0_isstore_latch_scout
  wire :stall_frn_fdis_iu6_i0_instr_latch_scin, width: 32
  wire :stall_frn_fdis_iu6_i0_instr_latch_scout, width: 32
  wire :stall_frn_fdis_iu6_i0_ifar_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i0_ifar_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i0_bta_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i0_bta_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i0_br_pred_latch_scin
  wire :stall_frn_fdis_iu6_i0_br_pred_latch_scout
  wire :stall_frn_fdis_iu6_i0_bh_update_latch_scin
  wire :stall_frn_fdis_iu6_i0_bh_update_latch_scout
  wire :stall_frn_fdis_iu6_i0_bh0_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i0_bh0_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i0_bh1_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i0_bh1_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i0_bh2_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i0_bh2_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i0_gshare_latch_scin, width: 18
  wire :stall_frn_fdis_iu6_i0_gshare_latch_scout, width: 18
  wire :stall_frn_fdis_iu6_i0_ls_ptr_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_ls_ptr_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_match_latch_scin
  wire :stall_frn_fdis_iu6_i0_match_latch_scout
  wire :stall_frn_fdis_iu6_i0_ilat_latch_scin, width: 4
  wire :stall_frn_fdis_iu6_i0_ilat_latch_scout, width: 4
  wire :stall_frn_fdis_iu6_i0_t1_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_t1_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_t1_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_t1_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_t1_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t1_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_t2_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_t2_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t2_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_t2_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_t3_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_t3_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_t3_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_t3_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_t3_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_s1_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_s1_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_s1_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s1_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i0_s1_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i0_s1_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_s1_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_s2_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_s2_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_s2_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s2_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i0_s2_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i0_s2_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_s2_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i0_s3_v_latch_scin
  wire :stall_frn_fdis_iu6_i0_s3_v_latch_scout
  wire :stall_frn_fdis_iu6_i0_s3_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i0_s3_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i0_s3_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i0_s3_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i0_s3_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_vld_latch_scin
  wire :stall_frn_fdis_iu6_i1_vld_latch_scout
  wire :stall_frn_fdis_iu6_i1_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i1_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i1_ucode_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_cnt_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_fuse_nop_latch_scin
  wire :stall_frn_fdis_iu6_i1_fuse_nop_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_lq_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_lq_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_sq_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_sq_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_fx0_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_fx0_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_fx1_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_fx1_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_axu0_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_axu0_latch_scout
  wire :stall_frn_fdis_iu6_i1_rte_axu1_latch_scin
  wire :stall_frn_fdis_iu6_i1_rte_axu1_latch_scout
  wire :stall_frn_fdis_iu6_i1_valop_latch_scin
  wire :stall_frn_fdis_iu6_i1_valop_latch_scout
  wire :stall_frn_fdis_iu6_i1_ord_latch_scin
  wire :stall_frn_fdis_iu6_i1_ord_latch_scout
  wire :stall_frn_fdis_iu6_i1_cord_latch_scin
  wire :stall_frn_fdis_iu6_i1_cord_latch_scout
  wire :stall_frn_fdis_iu6_i1_error_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_error_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_btb_entry_latch_scin
  wire :stall_frn_fdis_iu6_i1_btb_entry_latch_scout
  wire :stall_frn_fdis_iu6_i1_btb_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i1_btb_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i1_bta_val_latch_scin
  wire :stall_frn_fdis_iu6_i1_bta_val_latch_scout
  wire :stall_frn_fdis_iu6_i1_fusion_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i1_fusion_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i1_spec_latch_scin
  wire :stall_frn_fdis_iu6_i1_spec_latch_scout
  wire :stall_frn_fdis_iu6_i1_type_fp_latch_scin
  wire :stall_frn_fdis_iu6_i1_type_fp_latch_scout
  wire :stall_frn_fdis_iu6_i1_type_ap_latch_scin
  wire :stall_frn_fdis_iu6_i1_type_ap_latch_scout
  wire :stall_frn_fdis_iu6_i1_type_spv_latch_scin
  wire :stall_frn_fdis_iu6_i1_type_spv_latch_scout
  wire :stall_frn_fdis_iu6_i1_type_st_latch_scin
  wire :stall_frn_fdis_iu6_i1_type_st_latch_scout
  wire :stall_frn_fdis_iu6_i1_async_block_latch_scin
  wire :stall_frn_fdis_iu6_i1_async_block_latch_scout
  wire :stall_frn_fdis_iu6_i1_np1_flush_latch_scin
  wire :stall_frn_fdis_iu6_i1_np1_flush_latch_scout
  wire :stall_frn_fdis_iu6_i1_core_block_latch_scin
  wire :stall_frn_fdis_iu6_i1_core_block_latch_scout
  wire :stall_frn_fdis_iu6_i1_isram_latch_scin
  wire :stall_frn_fdis_iu6_i1_isram_latch_scout
  wire :stall_frn_fdis_iu6_i1_isload_latch_scin
  wire :stall_frn_fdis_iu6_i1_isload_latch_scout
  wire :stall_frn_fdis_iu6_i1_isstore_latch_scin
  wire :stall_frn_fdis_iu6_i1_isstore_latch_scout
  wire :stall_frn_fdis_iu6_i1_instr_latch_scin, width: 32
  wire :stall_frn_fdis_iu6_i1_instr_latch_scout, width: 32
  wire :stall_frn_fdis_iu6_i1_ifar_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i1_ifar_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i1_bta_latch_scin, width: 20
  wire :stall_frn_fdis_iu6_i1_bta_latch_scout, width: 20
  wire :stall_frn_fdis_iu6_i1_br_pred_latch_scin
  wire :stall_frn_fdis_iu6_i1_br_pred_latch_scout
  wire :stall_frn_fdis_iu6_i1_bh_update_latch_scin
  wire :stall_frn_fdis_iu6_i1_bh_update_latch_scout
  wire :stall_frn_fdis_iu6_i1_bh0_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i1_bh0_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i1_bh1_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i1_bh1_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i1_bh2_hist_latch_scin, width: 2
  wire :stall_frn_fdis_iu6_i1_bh2_hist_latch_scout, width: 2
  wire :stall_frn_fdis_iu6_i1_gshare_latch_scin, width: 18
  wire :stall_frn_fdis_iu6_i1_gshare_latch_scout, width: 18
  wire :stall_frn_fdis_iu6_i1_ls_ptr_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_ls_ptr_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_match_latch_scin
  wire :stall_frn_fdis_iu6_i1_match_latch_scout
  wire :stall_frn_fdis_iu6_i1_ilat_latch_scin, width: 4
  wire :stall_frn_fdis_iu6_i1_ilat_latch_scout, width: 4
  wire :stall_frn_fdis_iu6_i1_t1_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_t1_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_t1_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_t1_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_t1_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t1_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_t2_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_t2_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t2_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_t2_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_t3_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_t3_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_t3_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_t3_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_t3_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_s1_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_s1_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s1_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i1_s1_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i1_s1_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scin
  wire :stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scout
  wire :stall_frn_fdis_iu6_i1_s2_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_s2_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_s2_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s2_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i1_s2_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i1_s2_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_s2_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scin
  wire :stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scout
  wire :stall_frn_fdis_iu6_i1_s3_v_latch_scin
  wire :stall_frn_fdis_iu6_i1_s3_v_latch_scout
  wire :stall_frn_fdis_iu6_i1_s3_a_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_a_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_p_latch_scin, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_p_latch_scout, width: 6
  wire :stall_frn_fdis_iu6_i1_s3_itag_latch_scin, width: 7
  wire :stall_frn_fdis_iu6_i1_s3_itag_latch_scout, width: 7
  wire :stall_frn_fdis_iu6_i1_s3_t_latch_scin, width: 3
  wire :stall_frn_fdis_iu6_i1_s3_t_latch_scout, width: 3
  wire :stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scin
  wire :stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scout
  wire :perf_iu5_stall_latch_scin
  wire :perf_iu5_stall_latch_scout
  wire :perf_iu5_cpl_credit_stall_latch_scin
  wire :perf_iu5_cpl_credit_stall_latch_scout
  wire :perf_iu5_gpr_credit_stall_latch_scin
  wire :perf_iu5_gpr_credit_stall_latch_scout
  wire :perf_iu5_cr_credit_stall_latch_scin
  wire :perf_iu5_cr_credit_stall_latch_scout
  wire :perf_iu5_lr_credit_stall_latch_scin
  wire :perf_iu5_lr_credit_stall_latch_scout
  wire :perf_iu5_ctr_credit_stall_latch_scin
  wire :perf_iu5_ctr_credit_stall_latch_scout
  wire :perf_iu5_xer_credit_stall_latch_scin
  wire :perf_iu5_xer_credit_stall_latch_scout
  wire :perf_iu5_br_hold_stall_latch_scin
  wire :perf_iu5_br_hold_stall_latch_scout
  wire :perf_iu5_axu_hold_stall_latch_scin
  wire :perf_iu5_axu_hold_stall_latch_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :map_siv_0_0
  wire :map_siv_1_1
  wire :map_siv_2_2
  wire :map_siv_3_3
  wire :map_siv_4_4

  instance :iu6_i0_itag_inc, IuqCplCtrlInc
  port :iu6_i0_itag_inc_inc => [:iu6_i0_itag_inc, :inc]
  port :next_itag_0_l2 => [:iu6_i0_itag_inc, :i]
  port [:iu6_i0_itag_inc, :o] => :i0_itag_next

  instance :iu6_i1_itag_inc, IuqCplCtrlInc
  port :iu6_i1_itag_inc_inc => [:iu6_i1_itag_inc, :inc]
  port :next_itag_1_l2 => [:iu6_i1_itag_inc, :i]
  port [:iu6_i1_itag_inc, :o] => :i1_itag_next

  instance :gpr_rn_map, IuqRnMap
  port :vdd => [:gpr_rn_map, :vdd]
  port :gnd => [:gpr_rn_map, :gnd]
  port :clk => [:gpr_rn_map, :clk]
  port :rst => [:gpr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:gpr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:gpr_rn_map, :pc_iu_sg_0]
  port :force_t => [:gpr_rn_map, :force_t]
  port :d_mode => [:gpr_rn_map, :d_mode]
  port :delay_lclkr => [:gpr_rn_map, :delay_lclkr]
  port :mpw1_b => [:gpr_rn_map, :mpw1_b]
  port :mpw2_b => [:gpr_rn_map, :mpw2_b]
  port :gpr_rn_map_func_scan_in => [:gpr_rn_map, :func_scan_in]
  port [:gpr_rn_map, :func_scan_out] => :gpr_rn_map_func_scan_out
  port :gpr_spec_i0_wr_v => [:gpr_rn_map, :take_a]
  port :gpr_spec_i1_wr_v => [:gpr_rn_map, :take_b]
  port [:gpr_rn_map, :next_reg_a_val] => :next_gpr_0_v
  port [:gpr_rn_map, :next_reg_a] => :next_gpr_0
  port [:gpr_rn_map, :next_reg_b_val] => :next_gpr_1_v
  port [:gpr_rn_map, :next_reg_b] => :next_gpr_1
  port :fdec_frn_iu5_i0_s1_a => [:gpr_rn_map, :src1_a]
  port [:gpr_rn_map, :src1_p] => :gpr_iu5_i0_src1_p
  port [:gpr_rn_map, :src1_itag] => :gpr_iu5_i0_src1_itag
  port :fdec_frn_iu5_i0_s2_a => [:gpr_rn_map, :src2_a]
  port [:gpr_rn_map, :src2_p] => :gpr_iu5_i0_src2_p
  port [:gpr_rn_map, :src2_itag] => :gpr_iu5_i0_src2_itag
  port :fdec_frn_iu5_i0_s3_a => [:gpr_rn_map, :src3_a]
  port [:gpr_rn_map, :src3_p] => :gpr_iu5_i0_src3_p
  port [:gpr_rn_map, :src3_itag] => :gpr_iu5_i0_src3_itag
  port :fdec_frn_iu5_i1_s1_a => [:gpr_rn_map, :src4_a]
  port [:gpr_rn_map, :src4_p] => :gpr_iu5_i1_src1_p
  port [:gpr_rn_map, :src4_itag] => :gpr_iu5_i1_src1_itag
  port :fdec_frn_iu5_i1_s2_a => [:gpr_rn_map, :src5_a]
  port [:gpr_rn_map, :src5_p] => :gpr_iu5_i1_src2_p
  port [:gpr_rn_map, :src5_itag] => :gpr_iu5_i1_src2_itag
  port :fdec_frn_iu5_i1_s3_a => [:gpr_rn_map, :src6_a]
  port [:gpr_rn_map, :src6_p] => :gpr_iu5_i1_src3_p
  port [:gpr_rn_map, :src6_itag] => :gpr_iu5_i1_src3_itag
  port :gpr_cp_i0_wr_v => [:gpr_rn_map, :comp_0_wr_val]
  port :gpr_cp_i0_wr_a => [:gpr_rn_map, :comp_0_wr_arc]
  port :gpr_cp_i0_wr_p => [:gpr_rn_map, :comp_0_wr_rename]
  port :gpr_cp_i0_wr_itag => [:gpr_rn_map, :comp_0_wr_itag]
  port :gpr_cp_i1_wr_v => [:gpr_rn_map, :comp_1_wr_val]
  port :gpr_cp_i1_wr_a => [:gpr_rn_map, :comp_1_wr_arc]
  port :gpr_cp_i1_wr_p => [:gpr_rn_map, :comp_1_wr_rename]
  port :gpr_cp_i1_wr_itag => [:gpr_rn_map, :comp_1_wr_itag]
  port :gpr_spec_i0_wr_v => [:gpr_rn_map, :spec_0_wr_val]
  port :gpr_spec_i0_wr_v_fast => [:gpr_rn_map, :spec_0_wr_val_fast]
  port :gpr_spec_i0_wr_a => [:gpr_rn_map, :spec_0_wr_arc]
  port :gpr_spec_i0_wr_p => [:gpr_rn_map, :spec_0_wr_rename]
  port :gpr_spec_i0_wr_itag => [:gpr_rn_map, :spec_0_wr_itag]
  port :gpr_s1_dep_hit => [:gpr_rn_map, :spec_1_dep_hit_s1]
  port :gpr_s2_dep_hit => [:gpr_rn_map, :spec_1_dep_hit_s2]
  port :gpr_s3_dep_hit => [:gpr_rn_map, :spec_1_dep_hit_s3]
  port :gpr_spec_i1_wr_v => [:gpr_rn_map, :spec_1_wr_val]
  port :gpr_spec_i1_wr_v_fast => [:gpr_rn_map, :spec_1_wr_val_fast]
  port :gpr_spec_i1_wr_a => [:gpr_rn_map, :spec_1_wr_arc]
  port :gpr_spec_i1_wr_p => [:gpr_rn_map, :spec_1_wr_rename]
  port :gpr_spec_i1_wr_itag => [:gpr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:gpr_rn_map, :flush_map]

  instance :cr_rn_map, IuqRnMap442
  port :vdd => [:cr_rn_map, :vdd]
  port :gnd => [:cr_rn_map, :gnd]
  port :clk => [:cr_rn_map, :clk]
  port :rst => [:cr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:cr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:cr_rn_map, :pc_iu_sg_0]
  port :force_t => [:cr_rn_map, :force_t]
  port :d_mode => [:cr_rn_map, :d_mode]
  port :delay_lclkr => [:cr_rn_map, :delay_lclkr]
  port :mpw1_b => [:cr_rn_map, :mpw1_b]
  port :mpw2_b => [:cr_rn_map, :mpw2_b]
  port :cr_rn_map_func_scan_in => [:cr_rn_map, :func_scan_in]
  port [:cr_rn_map, :func_scan_out] => :cr_rn_map_func_scan_out
  port :cr_spec_i0_wr_v => [:cr_rn_map, :take_a]
  port :cr_spec_i1_wr_v => [:cr_rn_map, :take_b]
  port [:cr_rn_map, :next_reg_a_val] => :next_cr_0_v
  port [:cr_rn_map, :next_reg_a] => :next_cr_0
  port [:cr_rn_map, :next_reg_b_val] => :next_cr_1_v
  port [:cr_rn_map, :next_reg_b] => :next_cr_1
  port :cr_rn_map_src1_a => [:cr_rn_map, :src1_a]
  port [:cr_rn_map, :src1_p] => :cr_iu5_i0_src1_p
  port [:cr_rn_map, :src1_itag] => :cr_iu5_i0_src1_itag
  port :cr_rn_map_src2_a => [:cr_rn_map, :src2_a]
  port [:cr_rn_map, :src2_p] => :cr_iu5_i0_src2_p
  port [:cr_rn_map, :src2_itag] => :cr_iu5_i0_src2_itag
  port :cr_rn_map_src3_a => [:cr_rn_map, :src3_a]
  port [:cr_rn_map, :src3_p] => :cr_iu5_i0_src3_p
  port [:cr_rn_map, :src3_itag] => :cr_iu5_i0_src3_itag
  port :cr_rn_map_src4_a => [:cr_rn_map, :src4_a]
  port [:cr_rn_map, :src4_p] => :cr_iu5_i1_src1_p
  port [:cr_rn_map, :src4_itag] => :cr_iu5_i1_src1_itag
  port :cr_rn_map_src5_a => [:cr_rn_map, :src5_a]
  port [:cr_rn_map, :src5_p] => :cr_iu5_i1_src2_p
  port [:cr_rn_map, :src5_itag] => :cr_iu5_i1_src2_itag
  port :cr_rn_map_src6_a => [:cr_rn_map, :src6_a]
  port [:cr_rn_map, :src6_p] => :cr_iu5_i1_src3_p
  port [:cr_rn_map, :src6_itag] => :cr_iu5_i1_src3_itag
  port :cr_cp_i0_wr_v => [:cr_rn_map, :comp_0_wr_val]
  port :cr_cp_i0_wr_a => [:cr_rn_map, :comp_0_wr_arc]
  port :cr_cp_i0_wr_p => [:cr_rn_map, :comp_0_wr_rename]
  port :cr_cp_i0_wr_itag => [:cr_rn_map, :comp_0_wr_itag]
  port :cr_cp_i1_wr_v => [:cr_rn_map, :comp_1_wr_val]
  port :cr_cp_i1_wr_a => [:cr_rn_map, :comp_1_wr_arc]
  port :cr_cp_i1_wr_p => [:cr_rn_map, :comp_1_wr_rename]
  port :cr_cp_i1_wr_itag => [:cr_rn_map, :comp_1_wr_itag]
  port :cr_spec_i0_wr_v => [:cr_rn_map, :spec_0_wr_val]
  port :cr_spec_i0_wr_v_fast => [:cr_rn_map, :spec_0_wr_val_fast]
  port :cr_spec_i0_wr_a => [:cr_rn_map, :spec_0_wr_arc]
  port :cr_spec_i0_wr_p => [:cr_rn_map, :spec_0_wr_rename]
  port :cr_spec_i0_wr_itag => [:cr_rn_map, :spec_0_wr_itag]
  port :cr_s1_dep_hit => [:cr_rn_map, :spec_1_dep_hit_s1]
  port :cr_s2_dep_hit => [:cr_rn_map, :spec_1_dep_hit_s2]
  port :cr_s3_dep_hit => [:cr_rn_map, :spec_1_dep_hit_s3]
  port :cr_spec_i1_wr_v => [:cr_rn_map, :spec_1_wr_val]
  port :cr_spec_i1_wr_v_fast => [:cr_rn_map, :spec_1_wr_val_fast]
  port :cr_spec_i1_wr_a => [:cr_rn_map, :spec_1_wr_arc]
  port :cr_spec_i1_wr_p => [:cr_rn_map, :spec_1_wr_rename]
  port :cr_spec_i1_wr_itag => [:cr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:cr_rn_map, :flush_map]

  instance :lr_rn_map, IuqRnMap443
  port :vdd => [:lr_rn_map, :vdd]
  port :gnd => [:lr_rn_map, :gnd]
  port :clk => [:lr_rn_map, :clk]
  port :rst => [:lr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:lr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:lr_rn_map, :pc_iu_sg_0]
  port :force_t => [:lr_rn_map, :force_t]
  port :d_mode => [:lr_rn_map, :d_mode]
  port :delay_lclkr => [:lr_rn_map, :delay_lclkr]
  port :mpw1_b => [:lr_rn_map, :mpw1_b]
  port :mpw2_b => [:lr_rn_map, :mpw2_b]
  port :lr_rn_map_func_scan_in => [:lr_rn_map, :func_scan_in]
  port [:lr_rn_map, :func_scan_out] => :lr_rn_map_func_scan_out
  port :lr_spec_i0_wr_v => [:lr_rn_map, :take_a]
  port :lr_spec_i1_wr_v => [:lr_rn_map, :take_b]
  port [:lr_rn_map, :next_reg_a_val] => :next_lr_0_v
  port [:lr_rn_map, :next_reg_a] => :next_lr_0
  port [:lr_rn_map, :next_reg_b_val] => :next_lr_1_v
  port [:lr_rn_map, :next_reg_b] => :next_lr_1
  port :lr_rn_map_src1_a => [:lr_rn_map, :src1_a]
  port [:lr_rn_map, :src1_p] => :lr_iu5_i0_src1_p
  port [:lr_rn_map, :src1_itag] => :lr_iu5_i0_src1_itag
  port :lr_rn_map_src2_a => [:lr_rn_map, :src2_a]
  port [:lr_rn_map, :src2_p] => :lr_iu5_i0_src2_p
  port [:lr_rn_map, :src2_itag] => :lr_iu5_i0_src2_itag
  port :lr_rn_map_src3_a => [:lr_rn_map, :src3_a]
  port [:lr_rn_map, :src3_p] => :lr_iu5_i0_src3_p
  port [:lr_rn_map, :src3_itag] => :lr_iu5_i0_src3_itag
  port :lr_rn_map_src4_a => [:lr_rn_map, :src4_a]
  port [:lr_rn_map, :src4_p] => :lr_iu5_i1_src1_p
  port [:lr_rn_map, :src4_itag] => :lr_iu5_i1_src1_itag
  port :lr_rn_map_src5_a => [:lr_rn_map, :src5_a]
  port [:lr_rn_map, :src5_p] => :lr_iu5_i1_src2_p
  port [:lr_rn_map, :src5_itag] => :lr_iu5_i1_src2_itag
  port :lr_rn_map_src6_a => [:lr_rn_map, :src6_a]
  port [:lr_rn_map, :src6_p] => :lr_iu5_i1_src3_p
  port [:lr_rn_map, :src6_itag] => :lr_iu5_i1_src3_itag
  port :lr_cp_i0_wr_v => [:lr_rn_map, :comp_0_wr_val]
  port :lr_cp_i0_wr_a => [:lr_rn_map, :comp_0_wr_arc]
  port :lr_cp_i0_wr_p => [:lr_rn_map, :comp_0_wr_rename]
  port :lr_cp_i0_wr_itag => [:lr_rn_map, :comp_0_wr_itag]
  port :lr_cp_i1_wr_v => [:lr_rn_map, :comp_1_wr_val]
  port :lr_cp_i1_wr_a => [:lr_rn_map, :comp_1_wr_arc]
  port :lr_cp_i1_wr_p => [:lr_rn_map, :comp_1_wr_rename]
  port :lr_cp_i1_wr_itag => [:lr_rn_map, :comp_1_wr_itag]
  port :lr_spec_i0_wr_v => [:lr_rn_map, :spec_0_wr_val]
  port :lr_spec_i0_wr_v_fast => [:lr_rn_map, :spec_0_wr_val_fast]
  port :lr_spec_i0_wr_a => [:lr_rn_map, :spec_0_wr_arc]
  port :lr_spec_i0_wr_p => [:lr_rn_map, :spec_0_wr_rename]
  port :lr_spec_i0_wr_itag => [:lr_rn_map, :spec_0_wr_itag]
  port :lr_s1_dep_hit => [:lr_rn_map, :spec_1_dep_hit_s1]
  port :lr_s2_dep_hit => [:lr_rn_map, :spec_1_dep_hit_s2]
  port :lr_s3_dep_hit => [:lr_rn_map, :spec_1_dep_hit_s3]
  port :lr_spec_i1_wr_v => [:lr_rn_map, :spec_1_wr_val]
  port :lr_spec_i1_wr_v_fast => [:lr_rn_map, :spec_1_wr_val_fast]
  port :lr_spec_i1_wr_a => [:lr_rn_map, :spec_1_wr_arc]
  port :lr_spec_i1_wr_p => [:lr_rn_map, :spec_1_wr_rename]
  port :lr_spec_i1_wr_itag => [:lr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:lr_rn_map, :flush_map]

  instance :ctr_rn_map, IuqRnMap444
  port :vdd => [:ctr_rn_map, :vdd]
  port :gnd => [:ctr_rn_map, :gnd]
  port :clk => [:ctr_rn_map, :clk]
  port :rst => [:ctr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:ctr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:ctr_rn_map, :pc_iu_sg_0]
  port :force_t => [:ctr_rn_map, :force_t]
  port :d_mode => [:ctr_rn_map, :d_mode]
  port :delay_lclkr => [:ctr_rn_map, :delay_lclkr]
  port :mpw1_b => [:ctr_rn_map, :mpw1_b]
  port :mpw2_b => [:ctr_rn_map, :mpw2_b]
  port :ctr_rn_map_func_scan_in => [:ctr_rn_map, :func_scan_in]
  port [:ctr_rn_map, :func_scan_out] => :ctr_rn_map_func_scan_out
  port :ctr_spec_i0_wr_v => [:ctr_rn_map, :take_a]
  port :ctr_spec_i1_wr_v => [:ctr_rn_map, :take_b]
  port [:ctr_rn_map, :next_reg_a_val] => :next_ctr_0_v
  port [:ctr_rn_map, :next_reg_a] => :next_ctr_0
  port [:ctr_rn_map, :next_reg_b_val] => :next_ctr_1_v
  port [:ctr_rn_map, :next_reg_b] => :next_ctr_1
  port :ctr_rn_map_src1_a => [:ctr_rn_map, :src1_a]
  port [:ctr_rn_map, :src1_p] => :ctr_iu5_i0_src1_p
  port [:ctr_rn_map, :src1_itag] => :ctr_iu5_i0_src1_itag
  port :ctr_rn_map_src2_a => [:ctr_rn_map, :src2_a]
  port [:ctr_rn_map, :src2_p] => :ctr_iu5_i0_src2_p
  port [:ctr_rn_map, :src2_itag] => :ctr_iu5_i0_src2_itag
  port :ctr_rn_map_src3_a => [:ctr_rn_map, :src3_a]
  port [:ctr_rn_map, :src3_p] => :ctr_iu5_i0_src3_p
  port [:ctr_rn_map, :src3_itag] => :ctr_iu5_i0_src3_itag
  port :ctr_rn_map_src4_a => [:ctr_rn_map, :src4_a]
  port [:ctr_rn_map, :src4_p] => :ctr_iu5_i1_src1_p
  port [:ctr_rn_map, :src4_itag] => :ctr_iu5_i1_src1_itag
  port :ctr_rn_map_src5_a => [:ctr_rn_map, :src5_a]
  port [:ctr_rn_map, :src5_p] => :ctr_iu5_i1_src2_p
  port [:ctr_rn_map, :src5_itag] => :ctr_iu5_i1_src2_itag
  port :ctr_rn_map_src6_a => [:ctr_rn_map, :src6_a]
  port [:ctr_rn_map, :src6_p] => :ctr_iu5_i1_src3_p
  port [:ctr_rn_map, :src6_itag] => :ctr_iu5_i1_src3_itag
  port :ctr_cp_i0_wr_v => [:ctr_rn_map, :comp_0_wr_val]
  port :ctr_cp_i0_wr_a => [:ctr_rn_map, :comp_0_wr_arc]
  port :ctr_cp_i0_wr_p => [:ctr_rn_map, :comp_0_wr_rename]
  port :ctr_cp_i0_wr_itag => [:ctr_rn_map, :comp_0_wr_itag]
  port :ctr_cp_i1_wr_v => [:ctr_rn_map, :comp_1_wr_val]
  port :ctr_cp_i1_wr_a => [:ctr_rn_map, :comp_1_wr_arc]
  port :ctr_cp_i1_wr_p => [:ctr_rn_map, :comp_1_wr_rename]
  port :ctr_cp_i1_wr_itag => [:ctr_rn_map, :comp_1_wr_itag]
  port :ctr_spec_i0_wr_v => [:ctr_rn_map, :spec_0_wr_val]
  port :ctr_spec_i0_wr_v_fast => [:ctr_rn_map, :spec_0_wr_val_fast]
  port :ctr_spec_i0_wr_a => [:ctr_rn_map, :spec_0_wr_arc]
  port :ctr_spec_i0_wr_p => [:ctr_rn_map, :spec_0_wr_rename]
  port :ctr_spec_i0_wr_itag => [:ctr_rn_map, :spec_0_wr_itag]
  port :ctr_s1_dep_hit => [:ctr_rn_map, :spec_1_dep_hit_s1]
  port :ctr_s2_dep_hit => [:ctr_rn_map, :spec_1_dep_hit_s2]
  port :ctr_s3_dep_hit => [:ctr_rn_map, :spec_1_dep_hit_s3]
  port :ctr_spec_i1_wr_v => [:ctr_rn_map, :spec_1_wr_val]
  port :ctr_spec_i1_wr_v_fast => [:ctr_rn_map, :spec_1_wr_val_fast]
  port :ctr_spec_i1_wr_a => [:ctr_rn_map, :spec_1_wr_arc]
  port :ctr_spec_i1_wr_p => [:ctr_rn_map, :spec_1_wr_rename]
  port :ctr_spec_i1_wr_itag => [:ctr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:ctr_rn_map, :flush_map]

  instance :xer_rn_map, IuqRnMap445
  port :vdd => [:xer_rn_map, :vdd]
  port :gnd => [:xer_rn_map, :gnd]
  port :clk => [:xer_rn_map, :clk]
  port :rst => [:xer_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:xer_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:xer_rn_map, :pc_iu_sg_0]
  port :force_t => [:xer_rn_map, :force_t]
  port :d_mode => [:xer_rn_map, :d_mode]
  port :delay_lclkr => [:xer_rn_map, :delay_lclkr]
  port :mpw1_b => [:xer_rn_map, :mpw1_b]
  port :mpw2_b => [:xer_rn_map, :mpw2_b]
  port :xer_rn_map_func_scan_in => [:xer_rn_map, :func_scan_in]
  port [:xer_rn_map, :func_scan_out] => :xer_rn_map_func_scan_out
  port :xer_spec_i0_wr_v => [:xer_rn_map, :take_a]
  port :xer_spec_i1_wr_v => [:xer_rn_map, :take_b]
  port [:xer_rn_map, :next_reg_a_val] => :next_xer_0_v
  port [:xer_rn_map, :next_reg_a] => :next_xer_0
  port [:xer_rn_map, :next_reg_b_val] => :next_xer_1_v
  port [:xer_rn_map, :next_reg_b] => :next_xer_1
  port :xer_rn_map_src1_a => [:xer_rn_map, :src1_a]
  port [:xer_rn_map, :src1_p] => :xer_iu5_i0_src1_p
  port [:xer_rn_map, :src1_itag] => :xer_iu5_i0_src1_itag
  port :xer_rn_map_src2_a => [:xer_rn_map, :src2_a]
  port [:xer_rn_map, :src2_p] => :xer_iu5_i0_src2_p
  port [:xer_rn_map, :src2_itag] => :xer_iu5_i0_src2_itag
  port :xer_rn_map_src3_a => [:xer_rn_map, :src3_a]
  port [:xer_rn_map, :src3_p] => :xer_iu5_i0_src3_p
  port [:xer_rn_map, :src3_itag] => :xer_iu5_i0_src3_itag
  port :xer_rn_map_src4_a => [:xer_rn_map, :src4_a]
  port [:xer_rn_map, :src4_p] => :xer_iu5_i1_src1_p
  port [:xer_rn_map, :src4_itag] => :xer_iu5_i1_src1_itag
  port :xer_rn_map_src5_a => [:xer_rn_map, :src5_a]
  port [:xer_rn_map, :src5_p] => :xer_iu5_i1_src2_p
  port [:xer_rn_map, :src5_itag] => :xer_iu5_i1_src2_itag
  port :xer_rn_map_src6_a => [:xer_rn_map, :src6_a]
  port [:xer_rn_map, :src6_p] => :xer_iu5_i1_src3_p
  port [:xer_rn_map, :src6_itag] => :xer_iu5_i1_src3_itag
  port :xer_cp_i0_wr_v => [:xer_rn_map, :comp_0_wr_val]
  port :xer_cp_i0_wr_a => [:xer_rn_map, :comp_0_wr_arc]
  port :xer_cp_i0_wr_p => [:xer_rn_map, :comp_0_wr_rename]
  port :xer_cp_i0_wr_itag => [:xer_rn_map, :comp_0_wr_itag]
  port :xer_cp_i1_wr_v => [:xer_rn_map, :comp_1_wr_val]
  port :xer_cp_i1_wr_a => [:xer_rn_map, :comp_1_wr_arc]
  port :xer_cp_i1_wr_p => [:xer_rn_map, :comp_1_wr_rename]
  port :xer_cp_i1_wr_itag => [:xer_rn_map, :comp_1_wr_itag]
  port :xer_spec_i0_wr_v => [:xer_rn_map, :spec_0_wr_val]
  port :xer_spec_i0_wr_v_fast => [:xer_rn_map, :spec_0_wr_val_fast]
  port :xer_spec_i0_wr_a => [:xer_rn_map, :spec_0_wr_arc]
  port :xer_spec_i0_wr_p => [:xer_rn_map, :spec_0_wr_rename]
  port :xer_spec_i0_wr_itag => [:xer_rn_map, :spec_0_wr_itag]
  port :xer_s1_dep_hit => [:xer_rn_map, :spec_1_dep_hit_s1]
  port :xer_s2_dep_hit => [:xer_rn_map, :spec_1_dep_hit_s2]
  port :xer_s3_dep_hit => [:xer_rn_map, :spec_1_dep_hit_s3]
  port :xer_spec_i1_wr_v => [:xer_rn_map, :spec_1_wr_val]
  port :xer_spec_i1_wr_v_fast => [:xer_rn_map, :spec_1_wr_val_fast]
  port :xer_spec_i1_wr_a => [:xer_rn_map, :spec_1_wr_arc]
  port :xer_spec_i1_wr_p => [:xer_rn_map, :spec_1_wr_rename]
  port :xer_spec_i1_wr_itag => [:xer_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:xer_rn_map, :flush_map]

  instance :next_itag_0_latch, TriRlmregP446
  port :vdd => [:next_itag_0_latch, :vd]
  port :gnd => [:next_itag_0_latch, :gd]
  port :clk => [:next_itag_0_latch, :clk]
  port :rst => [:next_itag_0_latch, :rst]
  port :tiup => [:next_itag_0_latch, :act]
  port :force_t => [:next_itag_0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:next_itag_0_latch, :thold_b]
  port :d_mode => [:next_itag_0_latch, :d_mode]
  port :pc_iu_sg_0 => [:next_itag_0_latch, :sg]
  port :delay_lclkr => [:next_itag_0_latch, :delay_lclkr]
  port :mpw1_b => [:next_itag_0_latch, :mpw1_b]
  port :mpw2_b => [:next_itag_0_latch, :mpw2_b]
  port :next_itag_0_latch_scin => [:next_itag_0_latch, :scin]
  port :next_itag_0_d => [:next_itag_0_latch, :din]
  port [:next_itag_0_latch, :scout] => :next_itag_0_latch_scout
  port [:next_itag_0_latch, :dout] => :next_itag_0_l2

  instance :next_itag_1_latch, TriRlmregP446
  port :vdd => [:next_itag_1_latch, :vd]
  port :gnd => [:next_itag_1_latch, :gd]
  port :clk => [:next_itag_1_latch, :clk]
  port :rst => [:next_itag_1_latch, :rst]
  port :tiup => [:next_itag_1_latch, :act]
  port :force_t => [:next_itag_1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:next_itag_1_latch, :thold_b]
  port :d_mode => [:next_itag_1_latch, :d_mode]
  port :pc_iu_sg_0 => [:next_itag_1_latch, :sg]
  port :delay_lclkr => [:next_itag_1_latch, :delay_lclkr]
  port :mpw1_b => [:next_itag_1_latch, :mpw1_b]
  port :mpw2_b => [:next_itag_1_latch, :mpw2_b]
  port :next_itag_1_latch_scin => [:next_itag_1_latch, :scin]
  port :next_itag_1_d => [:next_itag_1_latch, :din]
  port [:next_itag_1_latch, :scout] => :next_itag_1_latch_scout
  port [:next_itag_1_latch, :dout] => :next_itag_1_l2

  instance :cp_high_credit_cnt_latch, TriRlmregP446
  port :vdd => [:cp_high_credit_cnt_latch, :vd]
  port :gnd => [:cp_high_credit_cnt_latch, :gd]
  port :clk => [:cp_high_credit_cnt_latch, :clk]
  port :rst => [:cp_high_credit_cnt_latch, :rst]
  port :tiup => [:cp_high_credit_cnt_latch, :act]
  port :force_t => [:cp_high_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_high_credit_cnt_latch, :thold_b]
  port :d_mode => [:cp_high_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_high_credit_cnt_latch, :sg]
  port :delay_lclkr => [:cp_high_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:cp_high_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:cp_high_credit_cnt_latch, :mpw2_b]
  port :cp_high_credit_cnt_latch_scin => [:cp_high_credit_cnt_latch, :scin]
  port :cp_high_credit_cnt_d => [:cp_high_credit_cnt_latch, :din]
  port [:cp_high_credit_cnt_latch, :scout] => :cp_high_credit_cnt_latch_scout
  port [:cp_high_credit_cnt_latch, :dout] => :cp_high_credit_cnt_l2

  instance :cp_med_credit_cnt_latch, TriRlmregP447
  port :vdd => [:cp_med_credit_cnt_latch, :vd]
  port :gnd => [:cp_med_credit_cnt_latch, :gd]
  port :clk => [:cp_med_credit_cnt_latch, :clk]
  port :rst => [:cp_med_credit_cnt_latch, :rst]
  port :tiup => [:cp_med_credit_cnt_latch, :act]
  port :force_t => [:cp_med_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_med_credit_cnt_latch, :thold_b]
  port :d_mode => [:cp_med_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_med_credit_cnt_latch, :sg]
  port :delay_lclkr => [:cp_med_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:cp_med_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:cp_med_credit_cnt_latch, :mpw2_b]
  port :cp_med_credit_cnt_latch_scin => [:cp_med_credit_cnt_latch, :scin]
  port :cp_med_credit_cnt_d => [:cp_med_credit_cnt_latch, :din]
  port [:cp_med_credit_cnt_latch, :scout] => :cp_med_credit_cnt_latch_scout
  port [:cp_med_credit_cnt_latch, :dout] => :cp_med_credit_cnt_l2

  instance :ucode_cnt_latch, TriRlmregP22
  port :vdd => [:ucode_cnt_latch, :vd]
  port :gnd => [:ucode_cnt_latch, :gd]
  port :clk => [:ucode_cnt_latch, :clk]
  port :rst => [:ucode_cnt_latch, :rst]
  port :tiup => [:ucode_cnt_latch, :act]
  port :force_t => [:ucode_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ucode_cnt_latch, :thold_b]
  port :d_mode => [:ucode_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:ucode_cnt_latch, :sg]
  port :delay_lclkr => [:ucode_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:ucode_cnt_latch, :mpw1_b]
  port :mpw2_b => [:ucode_cnt_latch, :mpw2_b]
  port :ucode_cnt_latch_scin => [:ucode_cnt_latch, :scin]
  port :ucode_cnt_d => [:ucode_cnt_latch, :din]
  port [:ucode_cnt_latch, :scout] => :ucode_cnt_latch_scout
  port [:ucode_cnt_latch, :dout] => :ucode_cnt_l2

  instance :ucode_cnt_save_latch, TriRlmregP22
  port :vdd => [:ucode_cnt_save_latch, :vd]
  port :gnd => [:ucode_cnt_save_latch, :gd]
  port :clk => [:ucode_cnt_save_latch, :clk]
  port :rst => [:ucode_cnt_save_latch, :rst]
  port :cp_rn_uc_credit_free => [:ucode_cnt_save_latch, :act]
  port :force_t => [:ucode_cnt_save_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ucode_cnt_save_latch, :thold_b]
  port :d_mode => [:ucode_cnt_save_latch, :d_mode]
  port :pc_iu_sg_0 => [:ucode_cnt_save_latch, :sg]
  port :delay_lclkr => [:ucode_cnt_save_latch, :delay_lclkr]
  port :mpw1_b => [:ucode_cnt_save_latch, :mpw1_b]
  port :mpw2_b => [:ucode_cnt_save_latch, :mpw2_b]
  port :ucode_cnt_save_latch_scin => [:ucode_cnt_save_latch, :scin]
  port :ucode_cnt_save_d => [:ucode_cnt_save_latch, :din]
  port [:ucode_cnt_save_latch, :scout] => :ucode_cnt_save_latch_scout
  port [:ucode_cnt_save_latch, :dout] => :ucode_cnt_save_l2

  instance :cp_flush_latch, TriRlmlatchP
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :force_t => [:cp_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode => [:cp_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_l2

  instance :cp_flush_into_uc_latch, TriRlmlatchP
  port :vdd => [:cp_flush_into_uc_latch, :vd]
  port :gnd => [:cp_flush_into_uc_latch, :gd]
  port :clk => [:cp_flush_into_uc_latch, :clk]
  port :rst => [:cp_flush_into_uc_latch, :rst]
  port :tiup => [:cp_flush_into_uc_latch, :act]
  port :force_t => [:cp_flush_into_uc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_into_uc_latch, :thold_b]
  port :d_mode => [:cp_flush_into_uc_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_into_uc_latch, :sg]
  port :delay_lclkr => [:cp_flush_into_uc_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_into_uc_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_into_uc_latch, :mpw2_b]
  port :cp_flush_into_uc_latch_scin => [:cp_flush_into_uc_latch, :scin]
  port :cp_flush_into_uc_d => [:cp_flush_into_uc_latch, :din]
  port [:cp_flush_into_uc_latch, :scout] => :cp_flush_into_uc_latch_scout
  port [:cp_flush_into_uc_latch, :dout] => :cp_flush_into_uc_l2

  instance :br_iu_hold_latch, TriRlmlatchP
  port :vdd => [:br_iu_hold_latch, :vd]
  port :gnd => [:br_iu_hold_latch, :gd]
  port :clk => [:br_iu_hold_latch, :clk]
  port :rst => [:br_iu_hold_latch, :rst]
  port :tiup => [:br_iu_hold_latch, :act]
  port :force_t => [:br_iu_hold_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_hold_latch, :thold_b]
  port :d_mode => [:br_iu_hold_latch, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_hold_latch, :sg]
  port :delay_lclkr => [:br_iu_hold_latch, :delay_lclkr]
  port :mpw1_b => [:br_iu_hold_latch, :mpw1_b]
  port :mpw2_b => [:br_iu_hold_latch, :mpw2_b]
  port :br_iu_hold_latch_scin => [:br_iu_hold_latch, :scin]
  port :br_iu_hold_d => [:br_iu_hold_latch, :din]
  port [:br_iu_hold_latch, :scout] => :br_iu_hold_latch_scout
  port [:br_iu_hold_latch, :dout] => :br_iu_hold_l2

  instance :hold_instructions_latch, TriRlmlatchP
  port :vdd => [:hold_instructions_latch, :vd]
  port :gnd => [:hold_instructions_latch, :gd]
  port :clk => [:hold_instructions_latch, :clk]
  port :rst => [:hold_instructions_latch, :rst]
  port :tiup => [:hold_instructions_latch, :act]
  port :force_t => [:hold_instructions_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:hold_instructions_latch, :thold_b]
  port :d_mode => [:hold_instructions_latch, :d_mode]
  port :pc_iu_sg_0 => [:hold_instructions_latch, :sg]
  port :delay_lclkr => [:hold_instructions_latch, :delay_lclkr]
  port :mpw1_b => [:hold_instructions_latch, :mpw1_b]
  port :mpw2_b => [:hold_instructions_latch, :mpw2_b]
  port :hold_instructions_latch_scin => [:hold_instructions_latch, :scin]
  port :hold_instructions_d => [:hold_instructions_latch, :din]
  port [:hold_instructions_latch, :scout] => :hold_instructions_latch_scout
  port [:hold_instructions_latch, :dout] => :hold_instructions_l2

  instance :cp_rn_empty_latch, TriRlmlatchP
  port :vdd => [:cp_rn_empty_latch, :vd]
  port :gnd => [:cp_rn_empty_latch, :gd]
  port :clk => [:cp_rn_empty_latch, :clk]
  port :rst => [:cp_rn_empty_latch, :rst]
  port :tiup => [:cp_rn_empty_latch, :act]
  port :force_t => [:cp_rn_empty_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_rn_empty_latch, :thold_b]
  port :d_mode => [:cp_rn_empty_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_rn_empty_latch, :sg]
  port :delay_lclkr => [:cp_rn_empty_latch, :delay_lclkr]
  port :mpw1_b => [:cp_rn_empty_latch, :mpw1_b]
  port :mpw2_b => [:cp_rn_empty_latch, :mpw2_b]
  port :cp_rn_empty_latch_scin => [:cp_rn_empty_latch, :scin]
  port :cp_rn_empty => [:cp_rn_empty_latch, :din]
  port [:cp_rn_empty_latch, :scout] => :cp_rn_empty_latch_scout
  port [:cp_rn_empty_latch, :dout] => :cp_rn_empty_l2

  instance :high_pri_mask_latch, TriRlmlatchP
  port :vdd => [:high_pri_mask_latch, :vd]
  port :gnd => [:high_pri_mask_latch, :gd]
  port :clk => [:high_pri_mask_latch, :clk]
  port :rst => [:high_pri_mask_latch, :rst]
  port :tiup => [:high_pri_mask_latch, :act]
  port :force_t => [:high_pri_mask_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:high_pri_mask_latch, :thold_b]
  port :d_mode => [:high_pri_mask_latch, :d_mode]
  port :pc_iu_sg_0 => [:high_pri_mask_latch, :sg]
  port :delay_lclkr => [:high_pri_mask_latch, :delay_lclkr]
  port :mpw1_b => [:high_pri_mask_latch, :mpw1_b]
  port :mpw2_b => [:high_pri_mask_latch, :mpw2_b]
  port :high_pri_mask_latch_scin => [:high_pri_mask_latch, :scin]
  port :spr_high_pri_mask => [:high_pri_mask_latch, :din]
  port [:high_pri_mask_latch, :scout] => :high_pri_mask_latch_scout
  port [:high_pri_mask_latch, :dout] => :high_pri_mask_l2

  instance :fdis_frn_iu6_stall_latch, TriRlmregP195
  port :vdd => [:fdis_frn_iu6_stall_latch, :vd]
  port :gnd => [:fdis_frn_iu6_stall_latch, :gd]
  port :clk => [:fdis_frn_iu6_stall_latch, :clk]
  port :rst => [:fdis_frn_iu6_stall_latch, :rst]
  port :tiup => [:fdis_frn_iu6_stall_latch, :act]
  port :force_t => [:fdis_frn_iu6_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fdis_frn_iu6_stall_latch, :thold_b]
  port :d_mode => [:fdis_frn_iu6_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:fdis_frn_iu6_stall_latch, :sg]
  port :delay_lclkr => [:fdis_frn_iu6_stall_latch, :delay_lclkr]
  port :mpw1_b => [:fdis_frn_iu6_stall_latch, :mpw1_b]
  port :mpw2_b => [:fdis_frn_iu6_stall_latch, :mpw2_b]
  port :fdis_frn_iu6_stall_latch_scin => [:fdis_frn_iu6_stall_latch, :scin]
  port :fdis_frn_iu6_stall_d => [:fdis_frn_iu6_stall_latch, :din]
  port [:fdis_frn_iu6_stall_latch, :scout] => :fdis_frn_iu6_stall_latch_scout
  port [:fdis_frn_iu6_stall_latch, :dout] => :fdis_frn_iu6_stall_l2

  instance :frn_fdis_iu6_i0_vld_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_vld_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_vld_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_vld_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_vld_latch, :rst]
  port :tiup => [:frn_fdis_iu6_i0_vld_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_vld_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_vld_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_vld_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_vld_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_vld_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_vld_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_vld_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_vld_latch_scin => [:frn_fdis_iu6_i0_vld_latch, :scin]
  port :frn_fdis_iu6_i0_vld_d => [:frn_fdis_iu6_i0_vld_latch, :din]
  port [:frn_fdis_iu6_i0_vld_latch, :scout] => :frn_fdis_iu6_i0_vld_latch_scout
  port [:frn_fdis_iu6_i0_vld_latch, :dout] => :frn_fdis_iu6_i0_vld_l2

  instance :frn_fdis_iu6_i0_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i0_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_itag_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_itag_latch_scin => [:frn_fdis_iu6_i0_itag_latch, :scin]
  port :frn_fdis_iu6_i0_itag_d => [:frn_fdis_iu6_i0_itag_latch, :din]
  port [:frn_fdis_iu6_i0_itag_latch, :scout] => :frn_fdis_iu6_i0_itag_latch_scout
  port [:frn_fdis_iu6_i0_itag_latch, :dout] => :frn_fdis_iu6_i0_itag_l2

  instance :frn_fdis_iu6_i0_ucode_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_ucode_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ucode_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ucode_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ucode_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ucode_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ucode_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ucode_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ucode_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ucode_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ucode_latch_scin => [:frn_fdis_iu6_i0_ucode_latch, :scin]
  port :frn_fdis_iu6_i0_ucode_d => [:frn_fdis_iu6_i0_ucode_latch, :din]
  port [:frn_fdis_iu6_i0_ucode_latch, :scout] => :frn_fdis_iu6_i0_ucode_latch_scout
  port [:frn_fdis_iu6_i0_ucode_latch, :dout] => :frn_fdis_iu6_i0_ucode_l2

  instance :frn_fdis_iu6_i0_ucode_cnt_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_ucode_cnt_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ucode_cnt_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ucode_cnt_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ucode_cnt_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ucode_cnt_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ucode_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ucode_cnt_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ucode_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ucode_cnt_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ucode_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ucode_cnt_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ucode_cnt_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ucode_cnt_latch_scin => [:frn_fdis_iu6_i0_ucode_cnt_latch, :scin]
  port :frn_fdis_iu6_i0_ucode_cnt_d => [:frn_fdis_iu6_i0_ucode_cnt_latch, :din]
  port [:frn_fdis_iu6_i0_ucode_cnt_latch, :scout] => :frn_fdis_iu6_i0_ucode_cnt_latch_scout
  port [:frn_fdis_iu6_i0_ucode_cnt_latch, :dout] => :frn_fdis_iu6_i0_ucode_cnt_l2

  instance :frn_fdis_iu6_i0_2ucode_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_2ucode_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_2ucode_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_2ucode_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_2ucode_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_2ucode_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_2ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_2ucode_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_2ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_2ucode_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_2ucode_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_2ucode_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_2ucode_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_2ucode_latch_scin => [:frn_fdis_iu6_i0_2ucode_latch, :scin]
  port :frn_fdis_iu6_i0_2ucode_d => [:frn_fdis_iu6_i0_2ucode_latch, :din]
  port [:frn_fdis_iu6_i0_2ucode_latch, :scout] => :frn_fdis_iu6_i0_2ucode_latch_scout
  port [:frn_fdis_iu6_i0_2ucode_latch, :dout] => :frn_fdis_iu6_i0_2ucode_l2

  instance :frn_fdis_iu6_i0_fuse_nop_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_fuse_nop_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_fuse_nop_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_fuse_nop_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_fuse_nop_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_fuse_nop_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_fuse_nop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_fuse_nop_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_fuse_nop_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_fuse_nop_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_fuse_nop_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_fuse_nop_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_fuse_nop_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_fuse_nop_latch_scin => [:frn_fdis_iu6_i0_fuse_nop_latch, :scin]
  port :frn_fdis_iu6_i0_fuse_nop_d => [:frn_fdis_iu6_i0_fuse_nop_latch, :din]
  port [:frn_fdis_iu6_i0_fuse_nop_latch, :scout] => :frn_fdis_iu6_i0_fuse_nop_latch_scout
  port [:frn_fdis_iu6_i0_fuse_nop_latch, :dout] => :frn_fdis_iu6_i0_fuse_nop_l2

  instance :frn_fdis_iu6_i0_rte_lq_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_lq_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_lq_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_lq_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_lq_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_lq_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_lq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_lq_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_lq_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_lq_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_lq_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_lq_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_lq_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_lq_latch_scin => [:frn_fdis_iu6_i0_rte_lq_latch, :scin]
  port :frn_fdis_iu6_i0_rte_lq_d => [:frn_fdis_iu6_i0_rte_lq_latch, :din]
  port [:frn_fdis_iu6_i0_rte_lq_latch, :scout] => :frn_fdis_iu6_i0_rte_lq_latch_scout
  port [:frn_fdis_iu6_i0_rte_lq_latch, :dout] => :frn_fdis_iu6_i0_rte_lq_l2

  instance :frn_fdis_iu6_i0_rte_sq_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_sq_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_sq_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_sq_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_sq_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_sq_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_sq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_sq_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_sq_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_sq_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_sq_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_sq_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_sq_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_sq_latch_scin => [:frn_fdis_iu6_i0_rte_sq_latch, :scin]
  port :frn_fdis_iu6_i0_rte_sq_d => [:frn_fdis_iu6_i0_rte_sq_latch, :din]
  port [:frn_fdis_iu6_i0_rte_sq_latch, :scout] => :frn_fdis_iu6_i0_rte_sq_latch_scout
  port [:frn_fdis_iu6_i0_rte_sq_latch, :dout] => :frn_fdis_iu6_i0_rte_sq_l2

  instance :frn_fdis_iu6_i0_rte_fx0_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_fx0_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_fx0_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_fx0_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_fx0_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_fx0_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_fx0_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_fx0_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_fx0_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_fx0_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_fx0_latch_scin => [:frn_fdis_iu6_i0_rte_fx0_latch, :scin]
  port :frn_fdis_iu6_i0_rte_fx0_d => [:frn_fdis_iu6_i0_rte_fx0_latch, :din]
  port [:frn_fdis_iu6_i0_rte_fx0_latch, :scout] => :frn_fdis_iu6_i0_rte_fx0_latch_scout
  port [:frn_fdis_iu6_i0_rte_fx0_latch, :dout] => :frn_fdis_iu6_i0_rte_fx0_l2

  instance :frn_fdis_iu6_i0_rte_fx1_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_fx1_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_fx1_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_fx1_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_fx1_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_fx1_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_fx1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_fx1_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_fx1_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_fx1_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_fx1_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_fx1_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_fx1_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_fx1_latch_scin => [:frn_fdis_iu6_i0_rte_fx1_latch, :scin]
  port :frn_fdis_iu6_i0_rte_fx1_d => [:frn_fdis_iu6_i0_rte_fx1_latch, :din]
  port [:frn_fdis_iu6_i0_rte_fx1_latch, :scout] => :frn_fdis_iu6_i0_rte_fx1_latch_scout
  port [:frn_fdis_iu6_i0_rte_fx1_latch, :dout] => :frn_fdis_iu6_i0_rte_fx1_l2

  instance :frn_fdis_iu6_i0_rte_axu0_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_axu0_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_axu0_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_axu0_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_axu0_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_axu0_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_axu0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_axu0_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_axu0_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_axu0_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_axu0_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_axu0_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_axu0_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_axu0_latch_scin => [:frn_fdis_iu6_i0_rte_axu0_latch, :scin]
  port :frn_fdis_iu6_i0_rte_axu0_d => [:frn_fdis_iu6_i0_rte_axu0_latch, :din]
  port [:frn_fdis_iu6_i0_rte_axu0_latch, :scout] => :frn_fdis_iu6_i0_rte_axu0_latch_scout
  port [:frn_fdis_iu6_i0_rte_axu0_latch, :dout] => :frn_fdis_iu6_i0_rte_axu0_l2

  instance :frn_fdis_iu6_i0_rte_axu1_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_rte_axu1_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_rte_axu1_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_rte_axu1_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_rte_axu1_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_rte_axu1_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_rte_axu1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_rte_axu1_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_rte_axu1_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_rte_axu1_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_rte_axu1_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_rte_axu1_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_rte_axu1_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_rte_axu1_latch_scin => [:frn_fdis_iu6_i0_rte_axu1_latch, :scin]
  port :frn_fdis_iu6_i0_rte_axu1_d => [:frn_fdis_iu6_i0_rte_axu1_latch, :din]
  port [:frn_fdis_iu6_i0_rte_axu1_latch, :scout] => :frn_fdis_iu6_i0_rte_axu1_latch_scout
  port [:frn_fdis_iu6_i0_rte_axu1_latch, :dout] => :frn_fdis_iu6_i0_rte_axu1_l2

  instance :frn_fdis_iu6_i0_valop_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_valop_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_valop_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_valop_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_valop_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_valop_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_valop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_valop_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_valop_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_valop_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_valop_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_valop_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_valop_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_valop_latch_scin => [:frn_fdis_iu6_i0_valop_latch, :scin]
  port :frn_fdis_iu6_i0_valop_d => [:frn_fdis_iu6_i0_valop_latch, :din]
  port [:frn_fdis_iu6_i0_valop_latch, :scout] => :frn_fdis_iu6_i0_valop_latch_scout
  port [:frn_fdis_iu6_i0_valop_latch, :dout] => :frn_fdis_iu6_i0_valop_l2

  instance :frn_fdis_iu6_i0_ord_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_ord_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ord_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ord_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ord_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ord_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ord_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ord_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ord_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ord_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ord_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ord_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ord_latch_scin => [:frn_fdis_iu6_i0_ord_latch, :scin]
  port :frn_fdis_iu6_i0_ord_d => [:frn_fdis_iu6_i0_ord_latch, :din]
  port [:frn_fdis_iu6_i0_ord_latch, :scout] => :frn_fdis_iu6_i0_ord_latch_scout
  port [:frn_fdis_iu6_i0_ord_latch, :dout] => :frn_fdis_iu6_i0_ord_l2

  instance :frn_fdis_iu6_i0_cord_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_cord_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_cord_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_cord_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_cord_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_cord_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_cord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_cord_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_cord_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_cord_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_cord_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_cord_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_cord_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_cord_latch_scin => [:frn_fdis_iu6_i0_cord_latch, :scin]
  port :frn_fdis_iu6_i0_cord_d => [:frn_fdis_iu6_i0_cord_latch, :din]
  port [:frn_fdis_iu6_i0_cord_latch, :scout] => :frn_fdis_iu6_i0_cord_latch_scout
  port [:frn_fdis_iu6_i0_cord_latch, :dout] => :frn_fdis_iu6_i0_cord_l2

  instance :frn_fdis_iu6_i0_error_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_error_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_error_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_error_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_error_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_error_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_error_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_error_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_error_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_error_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_error_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_error_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_error_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_error_latch_scin => [:frn_fdis_iu6_i0_error_latch, :scin]
  port :frn_fdis_iu6_i0_error_d => [:frn_fdis_iu6_i0_error_latch, :din]
  port [:frn_fdis_iu6_i0_error_latch, :scout] => :frn_fdis_iu6_i0_error_latch_scout
  port [:frn_fdis_iu6_i0_error_latch, :dout] => :frn_fdis_iu6_i0_error_l2

  instance :frn_fdis_iu6_i0_btb_entry_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_btb_entry_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_btb_entry_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_btb_entry_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_btb_entry_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_btb_entry_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_btb_entry_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_btb_entry_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_btb_entry_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_btb_entry_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_btb_entry_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_btb_entry_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_btb_entry_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_btb_entry_latch_scin => [:frn_fdis_iu6_i0_btb_entry_latch, :scin]
  port :frn_fdis_iu6_i0_btb_entry_d => [:frn_fdis_iu6_i0_btb_entry_latch, :din]
  port [:frn_fdis_iu6_i0_btb_entry_latch, :scout] => :frn_fdis_iu6_i0_btb_entry_latch_scout
  port [:frn_fdis_iu6_i0_btb_entry_latch, :dout] => :frn_fdis_iu6_i0_btb_entry_l2

  instance :frn_fdis_iu6_i0_btb_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i0_btb_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_btb_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_btb_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_btb_hist_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_btb_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_btb_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_btb_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_btb_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_btb_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_btb_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_btb_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_btb_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_btb_hist_latch_scin => [:frn_fdis_iu6_i0_btb_hist_latch, :scin]
  port :frn_fdis_iu6_i0_btb_hist_d => [:frn_fdis_iu6_i0_btb_hist_latch, :din]
  port [:frn_fdis_iu6_i0_btb_hist_latch, :scout] => :frn_fdis_iu6_i0_btb_hist_latch_scout
  port [:frn_fdis_iu6_i0_btb_hist_latch, :dout] => :frn_fdis_iu6_i0_btb_hist_l2

  instance :frn_fdis_iu6_i0_bta_val_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_bta_val_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bta_val_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bta_val_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bta_val_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bta_val_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bta_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bta_val_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bta_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bta_val_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bta_val_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bta_val_latch_scin => [:frn_fdis_iu6_i0_bta_val_latch, :scin]
  port :frn_fdis_iu6_i0_bta_val_d => [:frn_fdis_iu6_i0_bta_val_latch, :din]
  port [:frn_fdis_iu6_i0_bta_val_latch, :scout] => :frn_fdis_iu6_i0_bta_val_latch_scout
  port [:frn_fdis_iu6_i0_bta_val_latch, :dout] => :frn_fdis_iu6_i0_bta_val_l2

  instance :frn_fdis_iu6_i0_fusion_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i0_fusion_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_fusion_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_fusion_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_fusion_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_fusion_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_fusion_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_fusion_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_fusion_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_fusion_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_fusion_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_fusion_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_fusion_latch_scin => [:frn_fdis_iu6_i0_fusion_latch, :scin]
  port :frn_fdis_iu6_i0_fusion_d => [:frn_fdis_iu6_i0_fusion_latch, :din]
  port [:frn_fdis_iu6_i0_fusion_latch, :scout] => :frn_fdis_iu6_i0_fusion_latch_scout
  port [:frn_fdis_iu6_i0_fusion_latch, :dout] => :frn_fdis_iu6_i0_fusion_l2

  instance :frn_fdis_iu6_i0_spec_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_spec_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_spec_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_spec_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_spec_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_spec_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_spec_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_spec_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_spec_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_spec_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_spec_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_spec_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_spec_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_spec_latch_scin => [:frn_fdis_iu6_i0_spec_latch, :scin]
  port :frn_fdis_iu6_i0_spec_d => [:frn_fdis_iu6_i0_spec_latch, :din]
  port [:frn_fdis_iu6_i0_spec_latch, :scout] => :frn_fdis_iu6_i0_spec_latch_scout
  port [:frn_fdis_iu6_i0_spec_latch, :dout] => :frn_fdis_iu6_i0_spec_l2

  instance :frn_fdis_iu6_i0_type_fp_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_type_fp_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_type_fp_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_type_fp_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_type_fp_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_type_fp_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_type_fp_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_type_fp_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_type_fp_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_type_fp_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_type_fp_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_type_fp_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_type_fp_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_type_fp_latch_scin => [:frn_fdis_iu6_i0_type_fp_latch, :scin]
  port :frn_fdis_iu6_i0_type_fp_d => [:frn_fdis_iu6_i0_type_fp_latch, :din]
  port [:frn_fdis_iu6_i0_type_fp_latch, :scout] => :frn_fdis_iu6_i0_type_fp_latch_scout
  port [:frn_fdis_iu6_i0_type_fp_latch, :dout] => :frn_fdis_iu6_i0_type_fp_l2

  instance :frn_fdis_iu6_i0_type_ap_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_type_ap_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_type_ap_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_type_ap_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_type_ap_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_type_ap_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_type_ap_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_type_ap_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_type_ap_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_type_ap_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_type_ap_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_type_ap_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_type_ap_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_type_ap_latch_scin => [:frn_fdis_iu6_i0_type_ap_latch, :scin]
  port :frn_fdis_iu6_i0_type_ap_d => [:frn_fdis_iu6_i0_type_ap_latch, :din]
  port [:frn_fdis_iu6_i0_type_ap_latch, :scout] => :frn_fdis_iu6_i0_type_ap_latch_scout
  port [:frn_fdis_iu6_i0_type_ap_latch, :dout] => :frn_fdis_iu6_i0_type_ap_l2

  instance :frn_fdis_iu6_i0_type_spv_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_type_spv_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_type_spv_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_type_spv_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_type_spv_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_type_spv_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_type_spv_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_type_spv_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_type_spv_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_type_spv_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_type_spv_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_type_spv_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_type_spv_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_type_spv_latch_scin => [:frn_fdis_iu6_i0_type_spv_latch, :scin]
  port :frn_fdis_iu6_i0_type_spv_d => [:frn_fdis_iu6_i0_type_spv_latch, :din]
  port [:frn_fdis_iu6_i0_type_spv_latch, :scout] => :frn_fdis_iu6_i0_type_spv_latch_scout
  port [:frn_fdis_iu6_i0_type_spv_latch, :dout] => :frn_fdis_iu6_i0_type_spv_l2

  instance :frn_fdis_iu6_i0_type_st_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_type_st_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_type_st_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_type_st_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_type_st_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_type_st_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_type_st_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_type_st_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_type_st_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_type_st_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_type_st_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_type_st_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_type_st_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_type_st_latch_scin => [:frn_fdis_iu6_i0_type_st_latch, :scin]
  port :frn_fdis_iu6_i0_type_st_d => [:frn_fdis_iu6_i0_type_st_latch, :din]
  port [:frn_fdis_iu6_i0_type_st_latch, :scout] => :frn_fdis_iu6_i0_type_st_latch_scout
  port [:frn_fdis_iu6_i0_type_st_latch, :dout] => :frn_fdis_iu6_i0_type_st_l2

  instance :frn_fdis_iu6_i0_async_block_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_async_block_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_async_block_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_async_block_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_async_block_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_async_block_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_async_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_async_block_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_async_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_async_block_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_async_block_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_async_block_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_async_block_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_async_block_latch_scin => [:frn_fdis_iu6_i0_async_block_latch, :scin]
  port :frn_fdis_iu6_i0_async_block_d => [:frn_fdis_iu6_i0_async_block_latch, :din]
  port [:frn_fdis_iu6_i0_async_block_latch, :scout] => :frn_fdis_iu6_i0_async_block_latch_scout
  port [:frn_fdis_iu6_i0_async_block_latch, :dout] => :frn_fdis_iu6_i0_async_block_l2

  instance :frn_fdis_iu6_i0_np1_flush_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_np1_flush_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_np1_flush_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_np1_flush_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_np1_flush_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_np1_flush_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_np1_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_np1_flush_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_np1_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_np1_flush_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_np1_flush_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_np1_flush_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_np1_flush_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_np1_flush_latch_scin => [:frn_fdis_iu6_i0_np1_flush_latch, :scin]
  port :frn_fdis_iu6_i0_np1_flush_d => [:frn_fdis_iu6_i0_np1_flush_latch, :din]
  port [:frn_fdis_iu6_i0_np1_flush_latch, :scout] => :frn_fdis_iu6_i0_np1_flush_latch_scout
  port [:frn_fdis_iu6_i0_np1_flush_latch, :dout] => :frn_fdis_iu6_i0_np1_flush_l2

  instance :frn_fdis_iu6_i0_core_block_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_core_block_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_core_block_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_core_block_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_core_block_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_core_block_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_core_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_core_block_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_core_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_core_block_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_core_block_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_core_block_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_core_block_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_core_block_latch_scin => [:frn_fdis_iu6_i0_core_block_latch, :scin]
  port :frn_fdis_iu6_i0_core_block_d => [:frn_fdis_iu6_i0_core_block_latch, :din]
  port [:frn_fdis_iu6_i0_core_block_latch, :scout] => :frn_fdis_iu6_i0_core_block_latch_scout
  port [:frn_fdis_iu6_i0_core_block_latch, :dout] => :frn_fdis_iu6_i0_core_block_l2

  instance :frn_fdis_iu6_i0_isram_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_isram_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_isram_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_isram_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_isram_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_isram_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_isram_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_isram_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_isram_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_isram_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_isram_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_isram_latch_scin => [:frn_fdis_iu6_i0_isram_latch, :scin]
  port :frn_fdis_iu6_i0_isram_d => [:frn_fdis_iu6_i0_isram_latch, :din]
  port [:frn_fdis_iu6_i0_isram_latch, :scout] => :frn_fdis_iu6_i0_isram_latch_scout
  port [:frn_fdis_iu6_i0_isram_latch, :dout] => :frn_fdis_iu6_i0_isram_l2

  instance :frn_fdis_iu6_i0_isload_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_isload_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_isload_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_isload_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_isload_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_isload_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_isload_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_isload_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_isload_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_isload_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_isload_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_isload_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_isload_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_isload_latch_scin => [:frn_fdis_iu6_i0_isload_latch, :scin]
  port :frn_fdis_iu6_i0_isload_d => [:frn_fdis_iu6_i0_isload_latch, :din]
  port [:frn_fdis_iu6_i0_isload_latch, :scout] => :frn_fdis_iu6_i0_isload_latch_scout
  port [:frn_fdis_iu6_i0_isload_latch, :dout] => :frn_fdis_iu6_i0_isload_l2

  instance :frn_fdis_iu6_i0_isstore_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_isstore_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_isstore_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_isstore_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_isstore_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_isstore_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_isstore_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_isstore_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_isstore_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_isstore_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_isstore_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_isstore_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_isstore_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_isstore_latch_scin => [:frn_fdis_iu6_i0_isstore_latch, :scin]
  port :frn_fdis_iu6_i0_isstore_d => [:frn_fdis_iu6_i0_isstore_latch, :din]
  port [:frn_fdis_iu6_i0_isstore_latch, :scout] => :frn_fdis_iu6_i0_isstore_latch_scout
  port [:frn_fdis_iu6_i0_isstore_latch, :dout] => :frn_fdis_iu6_i0_isstore_l2

  instance :frn_fdis_iu6_i0_instr_latch, TriRlmregP26
  port :vdd => [:frn_fdis_iu6_i0_instr_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_instr_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_instr_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_instr_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_instr_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_instr_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_instr_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_instr_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_instr_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_instr_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_instr_latch_scin => [:frn_fdis_iu6_i0_instr_latch, :scin]
  port :frn_fdis_iu6_i0_instr_d => [:frn_fdis_iu6_i0_instr_latch, :din]
  port [:frn_fdis_iu6_i0_instr_latch, :scout] => :frn_fdis_iu6_i0_instr_latch_scout
  port [:frn_fdis_iu6_i0_instr_latch, :dout] => :frn_fdis_iu6_i0_instr_l2

  instance :frn_fdis_iu6_i0_ifar_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i0_ifar_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ifar_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ifar_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ifar_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ifar_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ifar_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ifar_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ifar_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ifar_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ifar_latch_scin => [:frn_fdis_iu6_i0_ifar_latch, :scin]
  port :frn_fdis_iu6_i0_ifar_d => [:frn_fdis_iu6_i0_ifar_latch, :din]
  port [:frn_fdis_iu6_i0_ifar_latch, :scout] => :frn_fdis_iu6_i0_ifar_latch_scout
  port [:frn_fdis_iu6_i0_ifar_latch, :dout] => :frn_fdis_iu6_i0_ifar_l2

  instance :frn_fdis_iu6_i0_bta_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i0_bta_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bta_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bta_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bta_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bta_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bta_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bta_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bta_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bta_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bta_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bta_latch_scin => [:frn_fdis_iu6_i0_bta_latch, :scin]
  port :frn_fdis_iu6_i0_bta_d => [:frn_fdis_iu6_i0_bta_latch, :din]
  port [:frn_fdis_iu6_i0_bta_latch, :scout] => :frn_fdis_iu6_i0_bta_latch_scout
  port [:frn_fdis_iu6_i0_bta_latch, :dout] => :frn_fdis_iu6_i0_bta_l2

  instance :frn_fdis_iu6_i0_br_pred_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_br_pred_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_br_pred_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_br_pred_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_br_pred_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_br_pred_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_br_pred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_br_pred_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_br_pred_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_br_pred_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_br_pred_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_br_pred_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_br_pred_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_br_pred_latch_scin => [:frn_fdis_iu6_i0_br_pred_latch, :scin]
  port :frn_fdis_iu6_i0_br_pred_d => [:frn_fdis_iu6_i0_br_pred_latch, :din]
  port [:frn_fdis_iu6_i0_br_pred_latch, :scout] => :frn_fdis_iu6_i0_br_pred_latch_scout
  port [:frn_fdis_iu6_i0_br_pred_latch, :dout] => :frn_fdis_iu6_i0_br_pred_l2

  instance :frn_fdis_iu6_i0_bh_update_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_bh_update_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bh_update_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bh_update_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bh_update_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bh_update_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bh_update_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bh_update_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bh_update_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bh_update_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bh_update_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bh_update_latch_scin => [:frn_fdis_iu6_i0_bh_update_latch, :scin]
  port :frn_fdis_iu6_i0_bh_update_d => [:frn_fdis_iu6_i0_bh_update_latch, :din]
  port [:frn_fdis_iu6_i0_bh_update_latch, :scout] => :frn_fdis_iu6_i0_bh_update_latch_scout
  port [:frn_fdis_iu6_i0_bh_update_latch, :dout] => :frn_fdis_iu6_i0_bh_update_l2

  instance :frn_fdis_iu6_i0_bh0_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i0_bh0_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bh0_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bh0_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bh0_hist_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bh0_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bh0_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bh0_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bh0_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bh0_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bh0_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bh0_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bh0_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bh0_hist_latch_scin => [:frn_fdis_iu6_i0_bh0_hist_latch, :scin]
  port :frn_fdis_iu6_i0_bh0_hist_d => [:frn_fdis_iu6_i0_bh0_hist_latch, :din]
  port [:frn_fdis_iu6_i0_bh0_hist_latch, :scout] => :frn_fdis_iu6_i0_bh0_hist_latch_scout
  port [:frn_fdis_iu6_i0_bh0_hist_latch, :dout] => :frn_fdis_iu6_i0_bh0_hist_l2

  instance :frn_fdis_iu6_i0_bh1_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i0_bh1_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bh1_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bh1_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bh1_hist_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bh1_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bh1_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bh1_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bh1_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bh1_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bh1_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bh1_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bh1_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bh1_hist_latch_scin => [:frn_fdis_iu6_i0_bh1_hist_latch, :scin]
  port :frn_fdis_iu6_i0_bh1_hist_d => [:frn_fdis_iu6_i0_bh1_hist_latch, :din]
  port [:frn_fdis_iu6_i0_bh1_hist_latch, :scout] => :frn_fdis_iu6_i0_bh1_hist_latch_scout
  port [:frn_fdis_iu6_i0_bh1_hist_latch, :dout] => :frn_fdis_iu6_i0_bh1_hist_l2

  instance :frn_fdis_iu6_i0_bh2_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i0_bh2_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_bh2_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_bh2_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_bh2_hist_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_bh2_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_bh2_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_bh2_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_bh2_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_bh2_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_bh2_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_bh2_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_bh2_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_bh2_hist_latch_scin => [:frn_fdis_iu6_i0_bh2_hist_latch, :scin]
  port :frn_fdis_iu6_i0_bh2_hist_d => [:frn_fdis_iu6_i0_bh2_hist_latch, :din]
  port [:frn_fdis_iu6_i0_bh2_hist_latch, :scout] => :frn_fdis_iu6_i0_bh2_hist_latch_scout
  port [:frn_fdis_iu6_i0_bh2_hist_latch, :dout] => :frn_fdis_iu6_i0_bh2_hist_l2

  instance :frn_fdis_iu6_i0_gshare_latch, TriRlmregP120
  port :vdd => [:frn_fdis_iu6_i0_gshare_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_gshare_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_gshare_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_gshare_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_gshare_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_gshare_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_gshare_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_gshare_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_gshare_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_gshare_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_gshare_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_gshare_latch_scin => [:frn_fdis_iu6_i0_gshare_latch, :scin]
  port :frn_fdis_iu6_i0_gshare_d => [:frn_fdis_iu6_i0_gshare_latch, :din]
  port [:frn_fdis_iu6_i0_gshare_latch, :scout] => :frn_fdis_iu6_i0_gshare_latch_scout
  port [:frn_fdis_iu6_i0_gshare_latch, :dout] => :frn_fdis_iu6_i0_gshare_l2

  instance :frn_fdis_iu6_i0_ls_ptr_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_ls_ptr_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ls_ptr_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ls_ptr_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ls_ptr_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ls_ptr_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ls_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ls_ptr_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ls_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ls_ptr_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ls_ptr_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ls_ptr_latch_scin => [:frn_fdis_iu6_i0_ls_ptr_latch, :scin]
  port :frn_fdis_iu6_i0_ls_ptr_d => [:frn_fdis_iu6_i0_ls_ptr_latch, :din]
  port [:frn_fdis_iu6_i0_ls_ptr_latch, :scout] => :frn_fdis_iu6_i0_ls_ptr_latch_scout
  port [:frn_fdis_iu6_i0_ls_ptr_latch, :dout] => :frn_fdis_iu6_i0_ls_ptr_l2

  instance :frn_fdis_iu6_i0_match_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_match_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_match_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_match_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_match_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_match_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_match_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_match_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_match_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_match_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_match_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_match_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_match_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_match_latch_scin => [:frn_fdis_iu6_i0_match_latch, :scin]
  port :frn_fdis_iu6_i0_match_d => [:frn_fdis_iu6_i0_match_latch, :din]
  port [:frn_fdis_iu6_i0_match_latch, :scout] => :frn_fdis_iu6_i0_match_latch_scout
  port [:frn_fdis_iu6_i0_match_latch, :dout] => :frn_fdis_iu6_i0_match_l2

  instance :frn_fdis_iu6_i0_ilat_latch, TriRlmregP14
  port :vdd => [:frn_fdis_iu6_i0_ilat_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_ilat_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_ilat_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_ilat_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_ilat_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_ilat_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_ilat_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_ilat_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_ilat_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_ilat_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_ilat_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_ilat_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_ilat_latch_scin => [:frn_fdis_iu6_i0_ilat_latch, :scin]
  port :frn_fdis_iu6_i0_ilat_d => [:frn_fdis_iu6_i0_ilat_latch, :din]
  port [:frn_fdis_iu6_i0_ilat_latch, :scout] => :frn_fdis_iu6_i0_ilat_latch_scout
  port [:frn_fdis_iu6_i0_ilat_latch, :dout] => :frn_fdis_iu6_i0_ilat_l2

  instance :frn_fdis_iu6_i0_t1_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_t1_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t1_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t1_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t1_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t1_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t1_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t1_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t1_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t1_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t1_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t1_v_latch_scin => [:frn_fdis_iu6_i0_t1_v_latch, :scin]
  port :frn_fdis_iu6_i0_t1_v_d => [:frn_fdis_iu6_i0_t1_v_latch, :din]
  port [:frn_fdis_iu6_i0_t1_v_latch, :scout] => :frn_fdis_iu6_i0_t1_v_latch_scout
  port [:frn_fdis_iu6_i0_t1_v_latch, :dout] => :frn_fdis_iu6_i0_t1_v_l2

  instance :frn_fdis_iu6_i0_t1_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_t1_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t1_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t1_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t1_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t1_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t1_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t1_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t1_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t1_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t1_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t1_t_latch_scin => [:frn_fdis_iu6_i0_t1_t_latch, :scin]
  port :frn_fdis_iu6_i0_t1_t_d => [:frn_fdis_iu6_i0_t1_t_latch, :din]
  port [:frn_fdis_iu6_i0_t1_t_latch, :scout] => :frn_fdis_iu6_i0_t1_t_latch_scout
  port [:frn_fdis_iu6_i0_t1_t_latch, :dout] => :frn_fdis_iu6_i0_t1_t_l2

  instance :frn_fdis_iu6_i0_t1_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t1_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t1_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t1_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t1_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t1_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t1_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t1_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t1_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t1_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t1_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t1_a_latch_scin => [:frn_fdis_iu6_i0_t1_a_latch, :scin]
  port :frn_fdis_iu6_i0_t1_a_d => [:frn_fdis_iu6_i0_t1_a_latch, :din]
  port [:frn_fdis_iu6_i0_t1_a_latch, :scout] => :frn_fdis_iu6_i0_t1_a_latch_scout
  port [:frn_fdis_iu6_i0_t1_a_latch, :dout] => :frn_fdis_iu6_i0_t1_a_l2

  instance :frn_fdis_iu6_i0_t1_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t1_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t1_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t1_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t1_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t1_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t1_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t1_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t1_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t1_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t1_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t1_p_latch_scin => [:frn_fdis_iu6_i0_t1_p_latch, :scin]
  port :frn_fdis_iu6_i0_t1_p_d => [:frn_fdis_iu6_i0_t1_p_latch, :din]
  port [:frn_fdis_iu6_i0_t1_p_latch, :scout] => :frn_fdis_iu6_i0_t1_p_latch_scout
  port [:frn_fdis_iu6_i0_t1_p_latch, :dout] => :frn_fdis_iu6_i0_t1_p_l2

  instance :frn_fdis_iu6_i0_t2_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_t2_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t2_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t2_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t2_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t2_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t2_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t2_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t2_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t2_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t2_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t2_v_latch_scin => [:frn_fdis_iu6_i0_t2_v_latch, :scin]
  port :frn_fdis_iu6_i0_t2_v_d => [:frn_fdis_iu6_i0_t2_v_latch, :din]
  port [:frn_fdis_iu6_i0_t2_v_latch, :scout] => :frn_fdis_iu6_i0_t2_v_latch_scout
  port [:frn_fdis_iu6_i0_t2_v_latch, :dout] => :frn_fdis_iu6_i0_t2_v_l2

  instance :frn_fdis_iu6_i0_t2_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t2_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t2_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t2_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t2_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t2_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t2_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t2_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t2_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t2_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t2_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t2_a_latch_scin => [:frn_fdis_iu6_i0_t2_a_latch, :scin]
  port :frn_fdis_iu6_i0_t2_a_d => [:frn_fdis_iu6_i0_t2_a_latch, :din]
  port [:frn_fdis_iu6_i0_t2_a_latch, :scout] => :frn_fdis_iu6_i0_t2_a_latch_scout
  port [:frn_fdis_iu6_i0_t2_a_latch, :dout] => :frn_fdis_iu6_i0_t2_a_l2

  instance :frn_fdis_iu6_i0_t2_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t2_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t2_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t2_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t2_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t2_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t2_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t2_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t2_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t2_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t2_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t2_p_latch_scin => [:frn_fdis_iu6_i0_t2_p_latch, :scin]
  port :frn_fdis_iu6_i0_t2_p_d => [:frn_fdis_iu6_i0_t2_p_latch, :din]
  port [:frn_fdis_iu6_i0_t2_p_latch, :scout] => :frn_fdis_iu6_i0_t2_p_latch_scout
  port [:frn_fdis_iu6_i0_t2_p_latch, :dout] => :frn_fdis_iu6_i0_t2_p_l2

  instance :frn_fdis_iu6_i0_t2_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_t2_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t2_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t2_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t2_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t2_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t2_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t2_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t2_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t2_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t2_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t2_t_latch_scin => [:frn_fdis_iu6_i0_t2_t_latch, :scin]
  port :frn_fdis_iu6_i0_t2_t_d => [:frn_fdis_iu6_i0_t2_t_latch, :din]
  port [:frn_fdis_iu6_i0_t2_t_latch, :scout] => :frn_fdis_iu6_i0_t2_t_latch_scout
  port [:frn_fdis_iu6_i0_t2_t_latch, :dout] => :frn_fdis_iu6_i0_t2_t_l2

  instance :frn_fdis_iu6_i0_t3_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_t3_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t3_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t3_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t3_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t3_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t3_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t3_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t3_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t3_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t3_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t3_v_latch_scin => [:frn_fdis_iu6_i0_t3_v_latch, :scin]
  port :frn_fdis_iu6_i0_t3_v_d => [:frn_fdis_iu6_i0_t3_v_latch, :din]
  port [:frn_fdis_iu6_i0_t3_v_latch, :scout] => :frn_fdis_iu6_i0_t3_v_latch_scout
  port [:frn_fdis_iu6_i0_t3_v_latch, :dout] => :frn_fdis_iu6_i0_t3_v_l2

  instance :frn_fdis_iu6_i0_t3_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t3_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t3_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t3_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t3_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t3_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t3_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t3_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t3_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t3_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t3_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t3_a_latch_scin => [:frn_fdis_iu6_i0_t3_a_latch, :scin]
  port :frn_fdis_iu6_i0_t3_a_d => [:frn_fdis_iu6_i0_t3_a_latch, :din]
  port [:frn_fdis_iu6_i0_t3_a_latch, :scout] => :frn_fdis_iu6_i0_t3_a_latch_scout
  port [:frn_fdis_iu6_i0_t3_a_latch, :dout] => :frn_fdis_iu6_i0_t3_a_l2

  instance :frn_fdis_iu6_i0_t3_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_t3_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t3_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t3_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t3_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t3_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t3_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t3_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t3_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t3_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t3_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t3_p_latch_scin => [:frn_fdis_iu6_i0_t3_p_latch, :scin]
  port :frn_fdis_iu6_i0_t3_p_d => [:frn_fdis_iu6_i0_t3_p_latch, :din]
  port [:frn_fdis_iu6_i0_t3_p_latch, :scout] => :frn_fdis_iu6_i0_t3_p_latch_scout
  port [:frn_fdis_iu6_i0_t3_p_latch, :dout] => :frn_fdis_iu6_i0_t3_p_l2

  instance :frn_fdis_iu6_i0_t3_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_t3_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_t3_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_t3_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_t3_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_t3_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_t3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_t3_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_t3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_t3_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_t3_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_t3_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_t3_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_t3_t_latch_scin => [:frn_fdis_iu6_i0_t3_t_latch, :scin]
  port :frn_fdis_iu6_i0_t3_t_d => [:frn_fdis_iu6_i0_t3_t_latch, :din]
  port [:frn_fdis_iu6_i0_t3_t_latch, :scout] => :frn_fdis_iu6_i0_t3_t_latch_scout
  port [:frn_fdis_iu6_i0_t3_t_latch, :dout] => :frn_fdis_iu6_i0_t3_t_l2

  instance :frn_fdis_iu6_i0_s1_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_s1_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s1_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s1_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s1_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s1_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s1_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s1_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s1_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s1_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s1_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s1_v_latch_scin => [:frn_fdis_iu6_i0_s1_v_latch, :scin]
  port :frn_fdis_iu6_i0_s1_v_d => [:frn_fdis_iu6_i0_s1_v_latch, :din]
  port [:frn_fdis_iu6_i0_s1_v_latch, :scout] => :frn_fdis_iu6_i0_s1_v_latch_scout
  port [:frn_fdis_iu6_i0_s1_v_latch, :dout] => :frn_fdis_iu6_i0_s1_v_l2

  instance :frn_fdis_iu6_i0_s1_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s1_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s1_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s1_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s1_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s1_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s1_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s1_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s1_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s1_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s1_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s1_a_latch_scin => [:frn_fdis_iu6_i0_s1_a_latch, :scin]
  port :frn_fdis_iu6_i0_s1_a_d => [:frn_fdis_iu6_i0_s1_a_latch, :din]
  port [:frn_fdis_iu6_i0_s1_a_latch, :scout] => :frn_fdis_iu6_i0_s1_a_latch_scout
  port [:frn_fdis_iu6_i0_s1_a_latch, :dout] => :frn_fdis_iu6_i0_s1_a_l2

  instance :frn_fdis_iu6_i0_s1_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s1_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s1_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s1_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s1_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s1_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s1_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s1_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s1_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s1_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s1_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s1_p_latch_scin => [:frn_fdis_iu6_i0_s1_p_latch, :scin]
  port :frn_fdis_iu6_i0_s1_p_d => [:frn_fdis_iu6_i0_s1_p_latch, :din]
  port [:frn_fdis_iu6_i0_s1_p_latch, :scout] => :frn_fdis_iu6_i0_s1_p_latch_scout
  port [:frn_fdis_iu6_i0_s1_p_latch, :dout] => :frn_fdis_iu6_i0_s1_p_l2

  instance :frn_fdis_iu6_i0_s1_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i0_s1_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s1_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s1_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s1_itag_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s1_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s1_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s1_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s1_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s1_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s1_itag_latch_scin => [:frn_fdis_iu6_i0_s1_itag_latch, :scin]
  port :frn_fdis_iu6_i0_s1_itag_d => [:frn_fdis_iu6_i0_s1_itag_latch, :din]
  port [:frn_fdis_iu6_i0_s1_itag_latch, :scout] => :frn_fdis_iu6_i0_s1_itag_latch_scout
  port [:frn_fdis_iu6_i0_s1_itag_latch, :dout] => :frn_fdis_iu6_i0_s1_itag_l2

  instance :frn_fdis_iu6_i0_s1_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_s1_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s1_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s1_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s1_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s1_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s1_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s1_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s1_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s1_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s1_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s1_t_latch_scin => [:frn_fdis_iu6_i0_s1_t_latch, :scin]
  port :frn_fdis_iu6_i0_s1_t_d => [:frn_fdis_iu6_i0_s1_t_latch, :din]
  port [:frn_fdis_iu6_i0_s1_t_latch, :scout] => :frn_fdis_iu6_i0_s1_t_latch_scout
  port [:frn_fdis_iu6_i0_s1_t_latch, :dout] => :frn_fdis_iu6_i0_s1_t_l2

  instance :frn_fdis_iu6_i0_s2_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_s2_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s2_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s2_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s2_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s2_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s2_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s2_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s2_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s2_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s2_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s2_v_latch_scin => [:frn_fdis_iu6_i0_s2_v_latch, :scin]
  port :frn_fdis_iu6_i0_s2_v_d => [:frn_fdis_iu6_i0_s2_v_latch, :din]
  port [:frn_fdis_iu6_i0_s2_v_latch, :scout] => :frn_fdis_iu6_i0_s2_v_latch_scout
  port [:frn_fdis_iu6_i0_s2_v_latch, :dout] => :frn_fdis_iu6_i0_s2_v_l2

  instance :frn_fdis_iu6_i0_s2_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s2_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s2_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s2_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s2_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s2_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s2_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s2_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s2_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s2_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s2_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s2_a_latch_scin => [:frn_fdis_iu6_i0_s2_a_latch, :scin]
  port :frn_fdis_iu6_i0_s2_a_d => [:frn_fdis_iu6_i0_s2_a_latch, :din]
  port [:frn_fdis_iu6_i0_s2_a_latch, :scout] => :frn_fdis_iu6_i0_s2_a_latch_scout
  port [:frn_fdis_iu6_i0_s2_a_latch, :dout] => :frn_fdis_iu6_i0_s2_a_l2

  instance :frn_fdis_iu6_i0_s2_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s2_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s2_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s2_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s2_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s2_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s2_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s2_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s2_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s2_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s2_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s2_p_latch_scin => [:frn_fdis_iu6_i0_s2_p_latch, :scin]
  port :frn_fdis_iu6_i0_s2_p_d => [:frn_fdis_iu6_i0_s2_p_latch, :din]
  port [:frn_fdis_iu6_i0_s2_p_latch, :scout] => :frn_fdis_iu6_i0_s2_p_latch_scout
  port [:frn_fdis_iu6_i0_s2_p_latch, :dout] => :frn_fdis_iu6_i0_s2_p_l2

  instance :frn_fdis_iu6_i0_s2_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i0_s2_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s2_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s2_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s2_itag_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s2_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s2_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s2_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s2_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s2_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s2_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s2_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s2_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s2_itag_latch_scin => [:frn_fdis_iu6_i0_s2_itag_latch, :scin]
  port :frn_fdis_iu6_i0_s2_itag_d => [:frn_fdis_iu6_i0_s2_itag_latch, :din]
  port [:frn_fdis_iu6_i0_s2_itag_latch, :scout] => :frn_fdis_iu6_i0_s2_itag_latch_scout
  port [:frn_fdis_iu6_i0_s2_itag_latch, :dout] => :frn_fdis_iu6_i0_s2_itag_l2

  instance :frn_fdis_iu6_i0_s2_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_s2_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s2_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s2_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s2_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s2_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s2_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s2_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s2_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s2_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s2_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s2_t_latch_scin => [:frn_fdis_iu6_i0_s2_t_latch, :scin]
  port :frn_fdis_iu6_i0_s2_t_d => [:frn_fdis_iu6_i0_s2_t_latch, :din]
  port [:frn_fdis_iu6_i0_s2_t_latch, :scout] => :frn_fdis_iu6_i0_s2_t_latch_scout
  port [:frn_fdis_iu6_i0_s2_t_latch, :dout] => :frn_fdis_iu6_i0_s2_t_l2

  instance :frn_fdis_iu6_i0_s3_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i0_s3_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s3_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s3_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s3_v_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s3_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s3_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s3_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s3_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s3_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s3_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s3_v_latch_scin => [:frn_fdis_iu6_i0_s3_v_latch, :scin]
  port :frn_fdis_iu6_i0_s3_v_d => [:frn_fdis_iu6_i0_s3_v_latch, :din]
  port [:frn_fdis_iu6_i0_s3_v_latch, :scout] => :frn_fdis_iu6_i0_s3_v_latch_scout
  port [:frn_fdis_iu6_i0_s3_v_latch, :dout] => :frn_fdis_iu6_i0_s3_v_l2

  instance :frn_fdis_iu6_i0_s3_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s3_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s3_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s3_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s3_a_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s3_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s3_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s3_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s3_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s3_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s3_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s3_a_latch_scin => [:frn_fdis_iu6_i0_s3_a_latch, :scin]
  port :frn_fdis_iu6_i0_s3_a_d => [:frn_fdis_iu6_i0_s3_a_latch, :din]
  port [:frn_fdis_iu6_i0_s3_a_latch, :scout] => :frn_fdis_iu6_i0_s3_a_latch_scout
  port [:frn_fdis_iu6_i0_s3_a_latch, :dout] => :frn_fdis_iu6_i0_s3_a_l2

  instance :frn_fdis_iu6_i0_s3_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i0_s3_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s3_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s3_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s3_p_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s3_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s3_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s3_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s3_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s3_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s3_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s3_p_latch_scin => [:frn_fdis_iu6_i0_s3_p_latch, :scin]
  port :frn_fdis_iu6_i0_s3_p_d => [:frn_fdis_iu6_i0_s3_p_latch, :din]
  port [:frn_fdis_iu6_i0_s3_p_latch, :scout] => :frn_fdis_iu6_i0_s3_p_latch_scout
  port [:frn_fdis_iu6_i0_s3_p_latch, :dout] => :frn_fdis_iu6_i0_s3_p_l2

  instance :frn_fdis_iu6_i0_s3_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i0_s3_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s3_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s3_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s3_itag_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s3_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s3_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s3_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s3_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s3_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s3_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s3_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s3_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s3_itag_latch_scin => [:frn_fdis_iu6_i0_s3_itag_latch, :scin]
  port :frn_fdis_iu6_i0_s3_itag_d => [:frn_fdis_iu6_i0_s3_itag_latch, :din]
  port [:frn_fdis_iu6_i0_s3_itag_latch, :scout] => :frn_fdis_iu6_i0_s3_itag_latch_scout
  port [:frn_fdis_iu6_i0_s3_itag_latch, :dout] => :frn_fdis_iu6_i0_s3_itag_l2

  instance :frn_fdis_iu6_i0_s3_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i0_s3_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i0_s3_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i0_s3_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i0_s3_t_latch, :rst]
  port :frn_fdis_iu6_i0_act => [:frn_fdis_iu6_i0_s3_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i0_s3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i0_s3_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i0_s3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i0_s3_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i0_s3_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i0_s3_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i0_s3_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i0_s3_t_latch_scin => [:frn_fdis_iu6_i0_s3_t_latch, :scin]
  port :frn_fdis_iu6_i0_s3_t_d => [:frn_fdis_iu6_i0_s3_t_latch, :din]
  port [:frn_fdis_iu6_i0_s3_t_latch, :scout] => :frn_fdis_iu6_i0_s3_t_latch_scout
  port [:frn_fdis_iu6_i0_s3_t_latch, :dout] => :frn_fdis_iu6_i0_s3_t_l2

  instance :frn_fdis_iu6_i1_vld_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_vld_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_vld_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_vld_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_vld_latch, :rst]
  port :tiup => [:frn_fdis_iu6_i1_vld_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_vld_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_vld_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_vld_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_vld_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_vld_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_vld_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_vld_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_vld_latch_scin => [:frn_fdis_iu6_i1_vld_latch, :scin]
  port :frn_fdis_iu6_i1_vld_d => [:frn_fdis_iu6_i1_vld_latch, :din]
  port [:frn_fdis_iu6_i1_vld_latch, :scout] => :frn_fdis_iu6_i1_vld_latch_scout
  port [:frn_fdis_iu6_i1_vld_latch, :dout] => :frn_fdis_iu6_i1_vld_l2

  instance :frn_fdis_iu6_i1_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i1_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_itag_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_itag_latch_scin => [:frn_fdis_iu6_i1_itag_latch, :scin]
  port :frn_fdis_iu6_i1_itag_d => [:frn_fdis_iu6_i1_itag_latch, :din]
  port [:frn_fdis_iu6_i1_itag_latch, :scout] => :frn_fdis_iu6_i1_itag_latch_scout
  port [:frn_fdis_iu6_i1_itag_latch, :dout] => :frn_fdis_iu6_i1_itag_l2

  instance :frn_fdis_iu6_i1_ucode_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_ucode_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ucode_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ucode_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ucode_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ucode_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ucode_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ucode_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ucode_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ucode_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ucode_latch_scin => [:frn_fdis_iu6_i1_ucode_latch, :scin]
  port :frn_fdis_iu6_i1_ucode_d => [:frn_fdis_iu6_i1_ucode_latch, :din]
  port [:frn_fdis_iu6_i1_ucode_latch, :scout] => :frn_fdis_iu6_i1_ucode_latch_scout
  port [:frn_fdis_iu6_i1_ucode_latch, :dout] => :frn_fdis_iu6_i1_ucode_l2

  instance :frn_fdis_iu6_i1_ucode_cnt_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_ucode_cnt_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ucode_cnt_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ucode_cnt_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ucode_cnt_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ucode_cnt_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ucode_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ucode_cnt_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ucode_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ucode_cnt_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ucode_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ucode_cnt_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ucode_cnt_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ucode_cnt_latch_scin => [:frn_fdis_iu6_i1_ucode_cnt_latch, :scin]
  port :frn_fdis_iu6_i1_ucode_cnt_d => [:frn_fdis_iu6_i1_ucode_cnt_latch, :din]
  port [:frn_fdis_iu6_i1_ucode_cnt_latch, :scout] => :frn_fdis_iu6_i1_ucode_cnt_latch_scout
  port [:frn_fdis_iu6_i1_ucode_cnt_latch, :dout] => :frn_fdis_iu6_i1_ucode_cnt_l2

  instance :frn_fdis_iu6_i1_fuse_nop_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_fuse_nop_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_fuse_nop_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_fuse_nop_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_fuse_nop_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_fuse_nop_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_fuse_nop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_fuse_nop_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_fuse_nop_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_fuse_nop_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_fuse_nop_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_fuse_nop_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_fuse_nop_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_fuse_nop_latch_scin => [:frn_fdis_iu6_i1_fuse_nop_latch, :scin]
  port :frn_fdis_iu6_i1_fuse_nop_d => [:frn_fdis_iu6_i1_fuse_nop_latch, :din]
  port [:frn_fdis_iu6_i1_fuse_nop_latch, :scout] => :frn_fdis_iu6_i1_fuse_nop_latch_scout
  port [:frn_fdis_iu6_i1_fuse_nop_latch, :dout] => :frn_fdis_iu6_i1_fuse_nop_l2

  instance :frn_fdis_iu6_i1_rte_lq_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_lq_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_lq_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_lq_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_lq_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_lq_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_lq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_lq_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_lq_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_lq_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_lq_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_lq_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_lq_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_lq_latch_scin => [:frn_fdis_iu6_i1_rte_lq_latch, :scin]
  port :frn_fdis_iu6_i1_rte_lq_d => [:frn_fdis_iu6_i1_rte_lq_latch, :din]
  port [:frn_fdis_iu6_i1_rte_lq_latch, :scout] => :frn_fdis_iu6_i1_rte_lq_latch_scout
  port [:frn_fdis_iu6_i1_rte_lq_latch, :dout] => :frn_fdis_iu6_i1_rte_lq_l2

  instance :frn_fdis_iu6_i1_rte_sq_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_sq_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_sq_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_sq_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_sq_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_sq_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_sq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_sq_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_sq_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_sq_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_sq_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_sq_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_sq_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_sq_latch_scin => [:frn_fdis_iu6_i1_rte_sq_latch, :scin]
  port :frn_fdis_iu6_i1_rte_sq_d => [:frn_fdis_iu6_i1_rte_sq_latch, :din]
  port [:frn_fdis_iu6_i1_rte_sq_latch, :scout] => :frn_fdis_iu6_i1_rte_sq_latch_scout
  port [:frn_fdis_iu6_i1_rte_sq_latch, :dout] => :frn_fdis_iu6_i1_rte_sq_l2

  instance :frn_fdis_iu6_i1_rte_fx0_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_fx0_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_fx0_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_fx0_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_fx0_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_fx0_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_fx0_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_fx0_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_fx0_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_fx0_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_fx0_latch_scin => [:frn_fdis_iu6_i1_rte_fx0_latch, :scin]
  port :frn_fdis_iu6_i1_rte_fx0_d => [:frn_fdis_iu6_i1_rte_fx0_latch, :din]
  port [:frn_fdis_iu6_i1_rte_fx0_latch, :scout] => :frn_fdis_iu6_i1_rte_fx0_latch_scout
  port [:frn_fdis_iu6_i1_rte_fx0_latch, :dout] => :frn_fdis_iu6_i1_rte_fx0_l2

  instance :frn_fdis_iu6_i1_rte_fx1_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_fx1_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_fx1_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_fx1_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_fx1_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_fx1_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_fx1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_fx1_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_fx1_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_fx1_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_fx1_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_fx1_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_fx1_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_fx1_latch_scin => [:frn_fdis_iu6_i1_rte_fx1_latch, :scin]
  port :frn_fdis_iu6_i1_rte_fx1_d => [:frn_fdis_iu6_i1_rte_fx1_latch, :din]
  port [:frn_fdis_iu6_i1_rte_fx1_latch, :scout] => :frn_fdis_iu6_i1_rte_fx1_latch_scout
  port [:frn_fdis_iu6_i1_rte_fx1_latch, :dout] => :frn_fdis_iu6_i1_rte_fx1_l2

  instance :frn_fdis_iu6_i1_rte_axu0_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_axu0_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_axu0_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_axu0_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_axu0_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_axu0_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_axu0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_axu0_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_axu0_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_axu0_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_axu0_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_axu0_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_axu0_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_axu0_latch_scin => [:frn_fdis_iu6_i1_rte_axu0_latch, :scin]
  port :frn_fdis_iu6_i1_rte_axu0_d => [:frn_fdis_iu6_i1_rte_axu0_latch, :din]
  port [:frn_fdis_iu6_i1_rte_axu0_latch, :scout] => :frn_fdis_iu6_i1_rte_axu0_latch_scout
  port [:frn_fdis_iu6_i1_rte_axu0_latch, :dout] => :frn_fdis_iu6_i1_rte_axu0_l2

  instance :frn_fdis_iu6_i1_rte_axu1_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_rte_axu1_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_rte_axu1_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_rte_axu1_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_rte_axu1_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_rte_axu1_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_rte_axu1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_rte_axu1_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_rte_axu1_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_rte_axu1_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_rte_axu1_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_rte_axu1_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_rte_axu1_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_rte_axu1_latch_scin => [:frn_fdis_iu6_i1_rte_axu1_latch, :scin]
  port :frn_fdis_iu6_i1_rte_axu1_d => [:frn_fdis_iu6_i1_rte_axu1_latch, :din]
  port [:frn_fdis_iu6_i1_rte_axu1_latch, :scout] => :frn_fdis_iu6_i1_rte_axu1_latch_scout
  port [:frn_fdis_iu6_i1_rte_axu1_latch, :dout] => :frn_fdis_iu6_i1_rte_axu1_l2

  instance :frn_fdis_iu6_i1_valop_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_valop_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_valop_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_valop_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_valop_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_valop_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_valop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_valop_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_valop_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_valop_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_valop_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_valop_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_valop_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_valop_latch_scin => [:frn_fdis_iu6_i1_valop_latch, :scin]
  port :frn_fdis_iu6_i1_valop_d => [:frn_fdis_iu6_i1_valop_latch, :din]
  port [:frn_fdis_iu6_i1_valop_latch, :scout] => :frn_fdis_iu6_i1_valop_latch_scout
  port [:frn_fdis_iu6_i1_valop_latch, :dout] => :frn_fdis_iu6_i1_valop_l2

  instance :frn_fdis_iu6_i1_ord_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_ord_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ord_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ord_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ord_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ord_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ord_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ord_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ord_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ord_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ord_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ord_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ord_latch_scin => [:frn_fdis_iu6_i1_ord_latch, :scin]
  port :frn_fdis_iu6_i1_ord_d => [:frn_fdis_iu6_i1_ord_latch, :din]
  port [:frn_fdis_iu6_i1_ord_latch, :scout] => :frn_fdis_iu6_i1_ord_latch_scout
  port [:frn_fdis_iu6_i1_ord_latch, :dout] => :frn_fdis_iu6_i1_ord_l2

  instance :frn_fdis_iu6_i1_cord_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_cord_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_cord_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_cord_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_cord_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_cord_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_cord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_cord_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_cord_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_cord_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_cord_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_cord_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_cord_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_cord_latch_scin => [:frn_fdis_iu6_i1_cord_latch, :scin]
  port :frn_fdis_iu6_i1_cord_d => [:frn_fdis_iu6_i1_cord_latch, :din]
  port [:frn_fdis_iu6_i1_cord_latch, :scout] => :frn_fdis_iu6_i1_cord_latch_scout
  port [:frn_fdis_iu6_i1_cord_latch, :dout] => :frn_fdis_iu6_i1_cord_l2

  instance :frn_fdis_iu6_i1_error_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_error_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_error_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_error_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_error_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_error_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_error_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_error_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_error_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_error_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_error_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_error_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_error_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_error_latch_scin => [:frn_fdis_iu6_i1_error_latch, :scin]
  port :frn_fdis_iu6_i1_error_d => [:frn_fdis_iu6_i1_error_latch, :din]
  port [:frn_fdis_iu6_i1_error_latch, :scout] => :frn_fdis_iu6_i1_error_latch_scout
  port [:frn_fdis_iu6_i1_error_latch, :dout] => :frn_fdis_iu6_i1_error_l2

  instance :frn_fdis_iu6_i1_btb_entry_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_btb_entry_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_btb_entry_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_btb_entry_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_btb_entry_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_btb_entry_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_btb_entry_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_btb_entry_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_btb_entry_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_btb_entry_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_btb_entry_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_btb_entry_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_btb_entry_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_btb_entry_latch_scin => [:frn_fdis_iu6_i1_btb_entry_latch, :scin]
  port :frn_fdis_iu6_i1_btb_entry_d => [:frn_fdis_iu6_i1_btb_entry_latch, :din]
  port [:frn_fdis_iu6_i1_btb_entry_latch, :scout] => :frn_fdis_iu6_i1_btb_entry_latch_scout
  port [:frn_fdis_iu6_i1_btb_entry_latch, :dout] => :frn_fdis_iu6_i1_btb_entry_l2

  instance :frn_fdis_iu6_i1_btb_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i1_btb_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_btb_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_btb_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_btb_hist_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_btb_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_btb_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_btb_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_btb_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_btb_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_btb_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_btb_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_btb_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_btb_hist_latch_scin => [:frn_fdis_iu6_i1_btb_hist_latch, :scin]
  port :frn_fdis_iu6_i1_btb_hist_d => [:frn_fdis_iu6_i1_btb_hist_latch, :din]
  port [:frn_fdis_iu6_i1_btb_hist_latch, :scout] => :frn_fdis_iu6_i1_btb_hist_latch_scout
  port [:frn_fdis_iu6_i1_btb_hist_latch, :dout] => :frn_fdis_iu6_i1_btb_hist_l2

  instance :frn_fdis_iu6_i1_bta_val_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_bta_val_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bta_val_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bta_val_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bta_val_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bta_val_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bta_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bta_val_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bta_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bta_val_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bta_val_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bta_val_latch_scin => [:frn_fdis_iu6_i1_bta_val_latch, :scin]
  port :frn_fdis_iu6_i1_bta_val_d => [:frn_fdis_iu6_i1_bta_val_latch, :din]
  port [:frn_fdis_iu6_i1_bta_val_latch, :scout] => :frn_fdis_iu6_i1_bta_val_latch_scout
  port [:frn_fdis_iu6_i1_bta_val_latch, :dout] => :frn_fdis_iu6_i1_bta_val_l2

  instance :frn_fdis_iu6_i1_fusion_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i1_fusion_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_fusion_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_fusion_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_fusion_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_fusion_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_fusion_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_fusion_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_fusion_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_fusion_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_fusion_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_fusion_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_fusion_latch_scin => [:frn_fdis_iu6_i1_fusion_latch, :scin]
  port :frn_fdis_iu6_i1_fusion_d => [:frn_fdis_iu6_i1_fusion_latch, :din]
  port [:frn_fdis_iu6_i1_fusion_latch, :scout] => :frn_fdis_iu6_i1_fusion_latch_scout
  port [:frn_fdis_iu6_i1_fusion_latch, :dout] => :frn_fdis_iu6_i1_fusion_l2

  instance :frn_fdis_iu6_i1_spec_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_spec_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_spec_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_spec_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_spec_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_spec_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_spec_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_spec_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_spec_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_spec_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_spec_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_spec_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_spec_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_spec_latch_scin => [:frn_fdis_iu6_i1_spec_latch, :scin]
  port :frn_fdis_iu6_i1_spec_d => [:frn_fdis_iu6_i1_spec_latch, :din]
  port [:frn_fdis_iu6_i1_spec_latch, :scout] => :frn_fdis_iu6_i1_spec_latch_scout
  port [:frn_fdis_iu6_i1_spec_latch, :dout] => :frn_fdis_iu6_i1_spec_l2

  instance :frn_fdis_iu6_i1_type_fp_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_type_fp_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_type_fp_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_type_fp_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_type_fp_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_type_fp_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_type_fp_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_type_fp_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_type_fp_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_type_fp_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_type_fp_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_type_fp_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_type_fp_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_type_fp_latch_scin => [:frn_fdis_iu6_i1_type_fp_latch, :scin]
  port :frn_fdis_iu6_i1_type_fp_d => [:frn_fdis_iu6_i1_type_fp_latch, :din]
  port [:frn_fdis_iu6_i1_type_fp_latch, :scout] => :frn_fdis_iu6_i1_type_fp_latch_scout
  port [:frn_fdis_iu6_i1_type_fp_latch, :dout] => :frn_fdis_iu6_i1_type_fp_l2

  instance :frn_fdis_iu6_i1_type_ap_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_type_ap_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_type_ap_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_type_ap_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_type_ap_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_type_ap_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_type_ap_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_type_ap_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_type_ap_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_type_ap_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_type_ap_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_type_ap_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_type_ap_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_type_ap_latch_scin => [:frn_fdis_iu6_i1_type_ap_latch, :scin]
  port :frn_fdis_iu6_i1_type_ap_d => [:frn_fdis_iu6_i1_type_ap_latch, :din]
  port [:frn_fdis_iu6_i1_type_ap_latch, :scout] => :frn_fdis_iu6_i1_type_ap_latch_scout
  port [:frn_fdis_iu6_i1_type_ap_latch, :dout] => :frn_fdis_iu6_i1_type_ap_l2

  instance :frn_fdis_iu6_i1_type_spv_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_type_spv_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_type_spv_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_type_spv_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_type_spv_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_type_spv_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_type_spv_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_type_spv_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_type_spv_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_type_spv_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_type_spv_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_type_spv_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_type_spv_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_type_spv_latch_scin => [:frn_fdis_iu6_i1_type_spv_latch, :scin]
  port :frn_fdis_iu6_i1_type_spv_d => [:frn_fdis_iu6_i1_type_spv_latch, :din]
  port [:frn_fdis_iu6_i1_type_spv_latch, :scout] => :frn_fdis_iu6_i1_type_spv_latch_scout
  port [:frn_fdis_iu6_i1_type_spv_latch, :dout] => :frn_fdis_iu6_i1_type_spv_l2

  instance :frn_fdis_iu6_i1_type_st_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_type_st_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_type_st_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_type_st_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_type_st_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_type_st_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_type_st_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_type_st_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_type_st_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_type_st_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_type_st_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_type_st_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_type_st_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_type_st_latch_scin => [:frn_fdis_iu6_i1_type_st_latch, :scin]
  port :frn_fdis_iu6_i1_type_st_d => [:frn_fdis_iu6_i1_type_st_latch, :din]
  port [:frn_fdis_iu6_i1_type_st_latch, :scout] => :frn_fdis_iu6_i1_type_st_latch_scout
  port [:frn_fdis_iu6_i1_type_st_latch, :dout] => :frn_fdis_iu6_i1_type_st_l2

  instance :frn_fdis_iu6_i1_async_block_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_async_block_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_async_block_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_async_block_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_async_block_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_async_block_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_async_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_async_block_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_async_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_async_block_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_async_block_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_async_block_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_async_block_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_async_block_latch_scin => [:frn_fdis_iu6_i1_async_block_latch, :scin]
  port :frn_fdis_iu6_i1_async_block_d => [:frn_fdis_iu6_i1_async_block_latch, :din]
  port [:frn_fdis_iu6_i1_async_block_latch, :scout] => :frn_fdis_iu6_i1_async_block_latch_scout
  port [:frn_fdis_iu6_i1_async_block_latch, :dout] => :frn_fdis_iu6_i1_async_block_l2

  instance :frn_fdis_iu6_i1_np1_flush_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_np1_flush_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_np1_flush_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_np1_flush_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_np1_flush_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_np1_flush_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_np1_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_np1_flush_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_np1_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_np1_flush_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_np1_flush_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_np1_flush_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_np1_flush_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_np1_flush_latch_scin => [:frn_fdis_iu6_i1_np1_flush_latch, :scin]
  port :frn_fdis_iu6_i1_np1_flush_d => [:frn_fdis_iu6_i1_np1_flush_latch, :din]
  port [:frn_fdis_iu6_i1_np1_flush_latch, :scout] => :frn_fdis_iu6_i1_np1_flush_latch_scout
  port [:frn_fdis_iu6_i1_np1_flush_latch, :dout] => :frn_fdis_iu6_i1_np1_flush_l2

  instance :frn_fdis_iu6_i1_core_block_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_core_block_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_core_block_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_core_block_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_core_block_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_core_block_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_core_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_core_block_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_core_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_core_block_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_core_block_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_core_block_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_core_block_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_core_block_latch_scin => [:frn_fdis_iu6_i1_core_block_latch, :scin]
  port :frn_fdis_iu6_i1_core_block_d => [:frn_fdis_iu6_i1_core_block_latch, :din]
  port [:frn_fdis_iu6_i1_core_block_latch, :scout] => :frn_fdis_iu6_i1_core_block_latch_scout
  port [:frn_fdis_iu6_i1_core_block_latch, :dout] => :frn_fdis_iu6_i1_core_block_l2

  instance :frn_fdis_iu6_i1_isram_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_isram_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_isram_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_isram_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_isram_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_isram_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_isram_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_isram_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_isram_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_isram_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_isram_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_isram_latch_scin => [:frn_fdis_iu6_i1_isram_latch, :scin]
  port :frn_fdis_iu6_i1_isram_d => [:frn_fdis_iu6_i1_isram_latch, :din]
  port [:frn_fdis_iu6_i1_isram_latch, :scout] => :frn_fdis_iu6_i1_isram_latch_scout
  port [:frn_fdis_iu6_i1_isram_latch, :dout] => :frn_fdis_iu6_i1_isram_l2

  instance :frn_fdis_iu6_i1_isload_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_isload_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_isload_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_isload_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_isload_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_isload_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_isload_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_isload_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_isload_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_isload_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_isload_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_isload_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_isload_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_isload_latch_scin => [:frn_fdis_iu6_i1_isload_latch, :scin]
  port :frn_fdis_iu6_i1_isload_d => [:frn_fdis_iu6_i1_isload_latch, :din]
  port [:frn_fdis_iu6_i1_isload_latch, :scout] => :frn_fdis_iu6_i1_isload_latch_scout
  port [:frn_fdis_iu6_i1_isload_latch, :dout] => :frn_fdis_iu6_i1_isload_l2

  instance :frn_fdis_iu6_i1_isstore_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_isstore_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_isstore_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_isstore_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_isstore_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_isstore_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_isstore_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_isstore_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_isstore_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_isstore_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_isstore_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_isstore_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_isstore_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_isstore_latch_scin => [:frn_fdis_iu6_i1_isstore_latch, :scin]
  port :frn_fdis_iu6_i1_isstore_d => [:frn_fdis_iu6_i1_isstore_latch, :din]
  port [:frn_fdis_iu6_i1_isstore_latch, :scout] => :frn_fdis_iu6_i1_isstore_latch_scout
  port [:frn_fdis_iu6_i1_isstore_latch, :dout] => :frn_fdis_iu6_i1_isstore_l2

  instance :frn_fdis_iu6_i1_instr_latch, TriRlmregP26
  port :vdd => [:frn_fdis_iu6_i1_instr_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_instr_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_instr_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_instr_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_instr_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_instr_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_instr_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_instr_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_instr_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_instr_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_instr_latch_scin => [:frn_fdis_iu6_i1_instr_latch, :scin]
  port :frn_fdis_iu6_i1_instr_d => [:frn_fdis_iu6_i1_instr_latch, :din]
  port [:frn_fdis_iu6_i1_instr_latch, :scout] => :frn_fdis_iu6_i1_instr_latch_scout
  port [:frn_fdis_iu6_i1_instr_latch, :dout] => :frn_fdis_iu6_i1_instr_l2

  instance :frn_fdis_iu6_i1_ifar_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i1_ifar_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ifar_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ifar_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ifar_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ifar_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ifar_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ifar_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ifar_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ifar_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ifar_latch_scin => [:frn_fdis_iu6_i1_ifar_latch, :scin]
  port :frn_fdis_iu6_i1_ifar_d => [:frn_fdis_iu6_i1_ifar_latch, :din]
  port [:frn_fdis_iu6_i1_ifar_latch, :scout] => :frn_fdis_iu6_i1_ifar_latch_scout
  port [:frn_fdis_iu6_i1_ifar_latch, :dout] => :frn_fdis_iu6_i1_ifar_l2

  instance :frn_fdis_iu6_i1_bta_latch, TriRlmregP30
  port :vdd => [:frn_fdis_iu6_i1_bta_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bta_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bta_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bta_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bta_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bta_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bta_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bta_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bta_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bta_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bta_latch_scin => [:frn_fdis_iu6_i1_bta_latch, :scin]
  port :frn_fdis_iu6_i1_bta_d => [:frn_fdis_iu6_i1_bta_latch, :din]
  port [:frn_fdis_iu6_i1_bta_latch, :scout] => :frn_fdis_iu6_i1_bta_latch_scout
  port [:frn_fdis_iu6_i1_bta_latch, :dout] => :frn_fdis_iu6_i1_bta_l2

  instance :frn_fdis_iu6_i1_br_pred_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_br_pred_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_br_pred_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_br_pred_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_br_pred_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_br_pred_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_br_pred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_br_pred_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_br_pred_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_br_pred_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_br_pred_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_br_pred_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_br_pred_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_br_pred_latch_scin => [:frn_fdis_iu6_i1_br_pred_latch, :scin]
  port :frn_fdis_iu6_i1_br_pred_d => [:frn_fdis_iu6_i1_br_pred_latch, :din]
  port [:frn_fdis_iu6_i1_br_pred_latch, :scout] => :frn_fdis_iu6_i1_br_pred_latch_scout
  port [:frn_fdis_iu6_i1_br_pred_latch, :dout] => :frn_fdis_iu6_i1_br_pred_l2

  instance :frn_fdis_iu6_i1_bh_update_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_bh_update_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bh_update_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bh_update_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bh_update_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bh_update_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bh_update_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bh_update_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bh_update_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bh_update_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bh_update_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bh_update_latch_scin => [:frn_fdis_iu6_i1_bh_update_latch, :scin]
  port :frn_fdis_iu6_i1_bh_update_d => [:frn_fdis_iu6_i1_bh_update_latch, :din]
  port [:frn_fdis_iu6_i1_bh_update_latch, :scout] => :frn_fdis_iu6_i1_bh_update_latch_scout
  port [:frn_fdis_iu6_i1_bh_update_latch, :dout] => :frn_fdis_iu6_i1_bh_update_l2

  instance :frn_fdis_iu6_i1_bh0_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i1_bh0_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bh0_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bh0_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bh0_hist_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bh0_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bh0_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bh0_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bh0_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bh0_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bh0_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bh0_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bh0_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bh0_hist_latch_scin => [:frn_fdis_iu6_i1_bh0_hist_latch, :scin]
  port :frn_fdis_iu6_i1_bh0_hist_d => [:frn_fdis_iu6_i1_bh0_hist_latch, :din]
  port [:frn_fdis_iu6_i1_bh0_hist_latch, :scout] => :frn_fdis_iu6_i1_bh0_hist_latch_scout
  port [:frn_fdis_iu6_i1_bh0_hist_latch, :dout] => :frn_fdis_iu6_i1_bh0_hist_l2

  instance :frn_fdis_iu6_i1_bh1_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i1_bh1_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bh1_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bh1_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bh1_hist_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bh1_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bh1_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bh1_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bh1_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bh1_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bh1_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bh1_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bh1_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bh1_hist_latch_scin => [:frn_fdis_iu6_i1_bh1_hist_latch, :scin]
  port :frn_fdis_iu6_i1_bh1_hist_d => [:frn_fdis_iu6_i1_bh1_hist_latch, :din]
  port [:frn_fdis_iu6_i1_bh1_hist_latch, :scout] => :frn_fdis_iu6_i1_bh1_hist_latch_scout
  port [:frn_fdis_iu6_i1_bh1_hist_latch, :dout] => :frn_fdis_iu6_i1_bh1_hist_l2

  instance :frn_fdis_iu6_i1_bh2_hist_latch, TriRlmregP13
  port :vdd => [:frn_fdis_iu6_i1_bh2_hist_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_bh2_hist_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_bh2_hist_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_bh2_hist_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_bh2_hist_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_bh2_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_bh2_hist_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_bh2_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_bh2_hist_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_bh2_hist_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_bh2_hist_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_bh2_hist_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_bh2_hist_latch_scin => [:frn_fdis_iu6_i1_bh2_hist_latch, :scin]
  port :frn_fdis_iu6_i1_bh2_hist_d => [:frn_fdis_iu6_i1_bh2_hist_latch, :din]
  port [:frn_fdis_iu6_i1_bh2_hist_latch, :scout] => :frn_fdis_iu6_i1_bh2_hist_latch_scout
  port [:frn_fdis_iu6_i1_bh2_hist_latch, :dout] => :frn_fdis_iu6_i1_bh2_hist_l2

  instance :frn_fdis_iu6_i1_gshare_latch, TriRlmregP120
  port :vdd => [:frn_fdis_iu6_i1_gshare_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_gshare_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_gshare_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_gshare_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_gshare_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_gshare_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_gshare_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_gshare_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_gshare_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_gshare_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_gshare_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_gshare_latch_scin => [:frn_fdis_iu6_i1_gshare_latch, :scin]
  port :frn_fdis_iu6_i1_gshare_d => [:frn_fdis_iu6_i1_gshare_latch, :din]
  port [:frn_fdis_iu6_i1_gshare_latch, :scout] => :frn_fdis_iu6_i1_gshare_latch_scout
  port [:frn_fdis_iu6_i1_gshare_latch, :dout] => :frn_fdis_iu6_i1_gshare_l2

  instance :frn_fdis_iu6_i1_ls_ptr_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_ls_ptr_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ls_ptr_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ls_ptr_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ls_ptr_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ls_ptr_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ls_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ls_ptr_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ls_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ls_ptr_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ls_ptr_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ls_ptr_latch_scin => [:frn_fdis_iu6_i1_ls_ptr_latch, :scin]
  port :frn_fdis_iu6_i1_ls_ptr_d => [:frn_fdis_iu6_i1_ls_ptr_latch, :din]
  port [:frn_fdis_iu6_i1_ls_ptr_latch, :scout] => :frn_fdis_iu6_i1_ls_ptr_latch_scout
  port [:frn_fdis_iu6_i1_ls_ptr_latch, :dout] => :frn_fdis_iu6_i1_ls_ptr_l2

  instance :frn_fdis_iu6_i1_match_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_match_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_match_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_match_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_match_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_match_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_match_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_match_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_match_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_match_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_match_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_match_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_match_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_match_latch_scin => [:frn_fdis_iu6_i1_match_latch, :scin]
  port :frn_fdis_iu6_i1_match_d => [:frn_fdis_iu6_i1_match_latch, :din]
  port [:frn_fdis_iu6_i1_match_latch, :scout] => :frn_fdis_iu6_i1_match_latch_scout
  port [:frn_fdis_iu6_i1_match_latch, :dout] => :frn_fdis_iu6_i1_match_l2

  instance :frn_fdis_iu6_i1_ilat_latch, TriRlmregP14
  port :vdd => [:frn_fdis_iu6_i1_ilat_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_ilat_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_ilat_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_ilat_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_ilat_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_ilat_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_ilat_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_ilat_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_ilat_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_ilat_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_ilat_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_ilat_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_ilat_latch_scin => [:frn_fdis_iu6_i1_ilat_latch, :scin]
  port :frn_fdis_iu6_i1_ilat_d => [:frn_fdis_iu6_i1_ilat_latch, :din]
  port [:frn_fdis_iu6_i1_ilat_latch, :scout] => :frn_fdis_iu6_i1_ilat_latch_scout
  port [:frn_fdis_iu6_i1_ilat_latch, :dout] => :frn_fdis_iu6_i1_ilat_l2

  instance :frn_fdis_iu6_i1_t1_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_t1_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t1_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t1_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t1_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t1_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t1_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t1_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t1_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t1_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t1_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t1_v_latch_scin => [:frn_fdis_iu6_i1_t1_v_latch, :scin]
  port :frn_fdis_iu6_i1_t1_v_d => [:frn_fdis_iu6_i1_t1_v_latch, :din]
  port [:frn_fdis_iu6_i1_t1_v_latch, :scout] => :frn_fdis_iu6_i1_t1_v_latch_scout
  port [:frn_fdis_iu6_i1_t1_v_latch, :dout] => :frn_fdis_iu6_i1_t1_v_l2

  instance :frn_fdis_iu6_i1_t1_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_t1_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t1_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t1_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t1_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t1_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t1_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t1_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t1_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t1_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t1_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t1_t_latch_scin => [:frn_fdis_iu6_i1_t1_t_latch, :scin]
  port :frn_fdis_iu6_i1_t1_t_d => [:frn_fdis_iu6_i1_t1_t_latch, :din]
  port [:frn_fdis_iu6_i1_t1_t_latch, :scout] => :frn_fdis_iu6_i1_t1_t_latch_scout
  port [:frn_fdis_iu6_i1_t1_t_latch, :dout] => :frn_fdis_iu6_i1_t1_t_l2

  instance :frn_fdis_iu6_i1_t1_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t1_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t1_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t1_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t1_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t1_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t1_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t1_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t1_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t1_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t1_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t1_a_latch_scin => [:frn_fdis_iu6_i1_t1_a_latch, :scin]
  port :frn_fdis_iu6_i1_t1_a_d => [:frn_fdis_iu6_i1_t1_a_latch, :din]
  port [:frn_fdis_iu6_i1_t1_a_latch, :scout] => :frn_fdis_iu6_i1_t1_a_latch_scout
  port [:frn_fdis_iu6_i1_t1_a_latch, :dout] => :frn_fdis_iu6_i1_t1_a_l2

  instance :frn_fdis_iu6_i1_t1_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t1_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t1_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t1_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t1_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t1_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t1_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t1_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t1_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t1_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t1_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t1_p_latch_scin => [:frn_fdis_iu6_i1_t1_p_latch, :scin]
  port :frn_fdis_iu6_i1_t1_p_d => [:frn_fdis_iu6_i1_t1_p_latch, :din]
  port [:frn_fdis_iu6_i1_t1_p_latch, :scout] => :frn_fdis_iu6_i1_t1_p_latch_scout
  port [:frn_fdis_iu6_i1_t1_p_latch, :dout] => :frn_fdis_iu6_i1_t1_p_l2

  instance :frn_fdis_iu6_i1_t2_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_t2_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t2_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t2_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t2_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t2_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t2_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t2_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t2_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t2_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t2_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t2_v_latch_scin => [:frn_fdis_iu6_i1_t2_v_latch, :scin]
  port :frn_fdis_iu6_i1_t2_v_d => [:frn_fdis_iu6_i1_t2_v_latch, :din]
  port [:frn_fdis_iu6_i1_t2_v_latch, :scout] => :frn_fdis_iu6_i1_t2_v_latch_scout
  port [:frn_fdis_iu6_i1_t2_v_latch, :dout] => :frn_fdis_iu6_i1_t2_v_l2

  instance :frn_fdis_iu6_i1_t2_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t2_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t2_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t2_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t2_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t2_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t2_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t2_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t2_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t2_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t2_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t2_a_latch_scin => [:frn_fdis_iu6_i1_t2_a_latch, :scin]
  port :frn_fdis_iu6_i1_t2_a_d => [:frn_fdis_iu6_i1_t2_a_latch, :din]
  port [:frn_fdis_iu6_i1_t2_a_latch, :scout] => :frn_fdis_iu6_i1_t2_a_latch_scout
  port [:frn_fdis_iu6_i1_t2_a_latch, :dout] => :frn_fdis_iu6_i1_t2_a_l2

  instance :frn_fdis_iu6_i1_t2_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t2_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t2_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t2_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t2_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t2_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t2_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t2_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t2_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t2_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t2_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t2_p_latch_scin => [:frn_fdis_iu6_i1_t2_p_latch, :scin]
  port :frn_fdis_iu6_i1_t2_p_d => [:frn_fdis_iu6_i1_t2_p_latch, :din]
  port [:frn_fdis_iu6_i1_t2_p_latch, :scout] => :frn_fdis_iu6_i1_t2_p_latch_scout
  port [:frn_fdis_iu6_i1_t2_p_latch, :dout] => :frn_fdis_iu6_i1_t2_p_l2

  instance :frn_fdis_iu6_i1_t2_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_t2_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t2_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t2_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t2_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t2_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t2_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t2_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t2_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t2_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t2_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t2_t_latch_scin => [:frn_fdis_iu6_i1_t2_t_latch, :scin]
  port :frn_fdis_iu6_i1_t2_t_d => [:frn_fdis_iu6_i1_t2_t_latch, :din]
  port [:frn_fdis_iu6_i1_t2_t_latch, :scout] => :frn_fdis_iu6_i1_t2_t_latch_scout
  port [:frn_fdis_iu6_i1_t2_t_latch, :dout] => :frn_fdis_iu6_i1_t2_t_l2

  instance :frn_fdis_iu6_i1_t3_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_t3_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t3_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t3_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t3_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t3_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t3_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t3_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t3_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t3_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t3_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t3_v_latch_scin => [:frn_fdis_iu6_i1_t3_v_latch, :scin]
  port :frn_fdis_iu6_i1_t3_v_d => [:frn_fdis_iu6_i1_t3_v_latch, :din]
  port [:frn_fdis_iu6_i1_t3_v_latch, :scout] => :frn_fdis_iu6_i1_t3_v_latch_scout
  port [:frn_fdis_iu6_i1_t3_v_latch, :dout] => :frn_fdis_iu6_i1_t3_v_l2

  instance :frn_fdis_iu6_i1_t3_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t3_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t3_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t3_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t3_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t3_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t3_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t3_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t3_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t3_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t3_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t3_a_latch_scin => [:frn_fdis_iu6_i1_t3_a_latch, :scin]
  port :frn_fdis_iu6_i1_t3_a_d => [:frn_fdis_iu6_i1_t3_a_latch, :din]
  port [:frn_fdis_iu6_i1_t3_a_latch, :scout] => :frn_fdis_iu6_i1_t3_a_latch_scout
  port [:frn_fdis_iu6_i1_t3_a_latch, :dout] => :frn_fdis_iu6_i1_t3_a_l2

  instance :frn_fdis_iu6_i1_t3_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_t3_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t3_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t3_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t3_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t3_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t3_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t3_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t3_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t3_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t3_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t3_p_latch_scin => [:frn_fdis_iu6_i1_t3_p_latch, :scin]
  port :frn_fdis_iu6_i1_t3_p_d => [:frn_fdis_iu6_i1_t3_p_latch, :din]
  port [:frn_fdis_iu6_i1_t3_p_latch, :scout] => :frn_fdis_iu6_i1_t3_p_latch_scout
  port [:frn_fdis_iu6_i1_t3_p_latch, :dout] => :frn_fdis_iu6_i1_t3_p_l2

  instance :frn_fdis_iu6_i1_t3_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_t3_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_t3_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_t3_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_t3_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_t3_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_t3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_t3_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_t3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_t3_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_t3_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_t3_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_t3_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_t3_t_latch_scin => [:frn_fdis_iu6_i1_t3_t_latch, :scin]
  port :frn_fdis_iu6_i1_t3_t_d => [:frn_fdis_iu6_i1_t3_t_latch, :din]
  port [:frn_fdis_iu6_i1_t3_t_latch, :scout] => :frn_fdis_iu6_i1_t3_t_latch_scout
  port [:frn_fdis_iu6_i1_t3_t_latch, :dout] => :frn_fdis_iu6_i1_t3_t_l2

  instance :frn_fdis_iu6_i1_s1_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s1_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_v_latch_scin => [:frn_fdis_iu6_i1_s1_v_latch, :scin]
  port :frn_fdis_iu6_i1_s1_v_d => [:frn_fdis_iu6_i1_s1_v_latch, :din]
  port [:frn_fdis_iu6_i1_s1_v_latch, :scout] => :frn_fdis_iu6_i1_s1_v_latch_scout
  port [:frn_fdis_iu6_i1_s1_v_latch, :dout] => :frn_fdis_iu6_i1_s1_v_l2

  instance :frn_fdis_iu6_i1_s1_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s1_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_a_latch_scin => [:frn_fdis_iu6_i1_s1_a_latch, :scin]
  port :frn_fdis_iu6_i1_s1_a_d => [:frn_fdis_iu6_i1_s1_a_latch, :din]
  port [:frn_fdis_iu6_i1_s1_a_latch, :scout] => :frn_fdis_iu6_i1_s1_a_latch_scout
  port [:frn_fdis_iu6_i1_s1_a_latch, :dout] => :frn_fdis_iu6_i1_s1_a_l2

  instance :frn_fdis_iu6_i1_s1_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s1_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_p_latch_scin => [:frn_fdis_iu6_i1_s1_p_latch, :scin]
  port :frn_fdis_iu6_i1_s1_p_d => [:frn_fdis_iu6_i1_s1_p_latch, :din]
  port [:frn_fdis_iu6_i1_s1_p_latch, :scout] => :frn_fdis_iu6_i1_s1_p_latch_scout
  port [:frn_fdis_iu6_i1_s1_p_latch, :dout] => :frn_fdis_iu6_i1_s1_p_l2

  instance :frn_fdis_iu6_i1_s1_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i1_s1_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_itag_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_itag_latch_scin => [:frn_fdis_iu6_i1_s1_itag_latch, :scin]
  port :frn_fdis_iu6_i1_s1_itag_d => [:frn_fdis_iu6_i1_s1_itag_latch, :din]
  port [:frn_fdis_iu6_i1_s1_itag_latch, :scout] => :frn_fdis_iu6_i1_s1_itag_latch_scout
  port [:frn_fdis_iu6_i1_s1_itag_latch, :dout] => :frn_fdis_iu6_i1_s1_itag_l2

  instance :frn_fdis_iu6_i1_s1_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_s1_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_t_latch_scin => [:frn_fdis_iu6_i1_s1_t_latch, :scin]
  port :frn_fdis_iu6_i1_s1_t_d => [:frn_fdis_iu6_i1_s1_t_latch, :din]
  port [:frn_fdis_iu6_i1_s1_t_latch, :scout] => :frn_fdis_iu6_i1_s1_t_latch_scout
  port [:frn_fdis_iu6_i1_s1_t_latch, :dout] => :frn_fdis_iu6_i1_s1_t_l2

  instance :frn_fdis_iu6_i1_s1_dep_hit_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s1_dep_hit_latch_scin => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :scin]
  port :frn_fdis_iu6_i1_s1_dep_hit_d => [:frn_fdis_iu6_i1_s1_dep_hit_latch, :din]
  port [:frn_fdis_iu6_i1_s1_dep_hit_latch, :scout] => :frn_fdis_iu6_i1_s1_dep_hit_latch_scout
  port [:frn_fdis_iu6_i1_s1_dep_hit_latch, :dout] => :frn_fdis_iu6_i1_s1_dep_hit_l2

  instance :frn_fdis_iu6_i1_s2_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s2_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_v_latch_scin => [:frn_fdis_iu6_i1_s2_v_latch, :scin]
  port :frn_fdis_iu6_i1_s2_v_d => [:frn_fdis_iu6_i1_s2_v_latch, :din]
  port [:frn_fdis_iu6_i1_s2_v_latch, :scout] => :frn_fdis_iu6_i1_s2_v_latch_scout
  port [:frn_fdis_iu6_i1_s2_v_latch, :dout] => :frn_fdis_iu6_i1_s2_v_l2

  instance :frn_fdis_iu6_i1_s2_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s2_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_a_latch_scin => [:frn_fdis_iu6_i1_s2_a_latch, :scin]
  port :frn_fdis_iu6_i1_s2_a_d => [:frn_fdis_iu6_i1_s2_a_latch, :din]
  port [:frn_fdis_iu6_i1_s2_a_latch, :scout] => :frn_fdis_iu6_i1_s2_a_latch_scout
  port [:frn_fdis_iu6_i1_s2_a_latch, :dout] => :frn_fdis_iu6_i1_s2_a_l2

  instance :frn_fdis_iu6_i1_s2_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s2_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_p_latch_scin => [:frn_fdis_iu6_i1_s2_p_latch, :scin]
  port :frn_fdis_iu6_i1_s2_p_d => [:frn_fdis_iu6_i1_s2_p_latch, :din]
  port [:frn_fdis_iu6_i1_s2_p_latch, :scout] => :frn_fdis_iu6_i1_s2_p_latch_scout
  port [:frn_fdis_iu6_i1_s2_p_latch, :dout] => :frn_fdis_iu6_i1_s2_p_l2

  instance :frn_fdis_iu6_i1_s2_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i1_s2_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_itag_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_itag_latch_scin => [:frn_fdis_iu6_i1_s2_itag_latch, :scin]
  port :frn_fdis_iu6_i1_s2_itag_d => [:frn_fdis_iu6_i1_s2_itag_latch, :din]
  port [:frn_fdis_iu6_i1_s2_itag_latch, :scout] => :frn_fdis_iu6_i1_s2_itag_latch_scout
  port [:frn_fdis_iu6_i1_s2_itag_latch, :dout] => :frn_fdis_iu6_i1_s2_itag_l2

  instance :frn_fdis_iu6_i1_s2_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_s2_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_t_latch_scin => [:frn_fdis_iu6_i1_s2_t_latch, :scin]
  port :frn_fdis_iu6_i1_s2_t_d => [:frn_fdis_iu6_i1_s2_t_latch, :din]
  port [:frn_fdis_iu6_i1_s2_t_latch, :scout] => :frn_fdis_iu6_i1_s2_t_latch_scout
  port [:frn_fdis_iu6_i1_s2_t_latch, :dout] => :frn_fdis_iu6_i1_s2_t_l2

  instance :frn_fdis_iu6_i1_s2_dep_hit_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s2_dep_hit_latch_scin => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :scin]
  port :frn_fdis_iu6_i1_s2_dep_hit_d => [:frn_fdis_iu6_i1_s2_dep_hit_latch, :din]
  port [:frn_fdis_iu6_i1_s2_dep_hit_latch, :scout] => :frn_fdis_iu6_i1_s2_dep_hit_latch_scout
  port [:frn_fdis_iu6_i1_s2_dep_hit_latch, :dout] => :frn_fdis_iu6_i1_s2_dep_hit_l2

  instance :frn_fdis_iu6_i1_s3_v_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s3_v_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_v_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_v_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_v_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_v_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_v_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_v_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_v_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_v_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_v_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_v_latch_scin => [:frn_fdis_iu6_i1_s3_v_latch, :scin]
  port :frn_fdis_iu6_i1_s3_v_d => [:frn_fdis_iu6_i1_s3_v_latch, :din]
  port [:frn_fdis_iu6_i1_s3_v_latch, :scout] => :frn_fdis_iu6_i1_s3_v_latch_scout
  port [:frn_fdis_iu6_i1_s3_v_latch, :dout] => :frn_fdis_iu6_i1_s3_v_l2

  instance :frn_fdis_iu6_i1_s3_a_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s3_a_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_a_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_a_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_a_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_a_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_a_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_a_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_a_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_a_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_a_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_a_latch_scin => [:frn_fdis_iu6_i1_s3_a_latch, :scin]
  port :frn_fdis_iu6_i1_s3_a_d => [:frn_fdis_iu6_i1_s3_a_latch, :din]
  port [:frn_fdis_iu6_i1_s3_a_latch, :scout] => :frn_fdis_iu6_i1_s3_a_latch_scout
  port [:frn_fdis_iu6_i1_s3_a_latch, :dout] => :frn_fdis_iu6_i1_s3_a_l2

  instance :frn_fdis_iu6_i1_s3_p_latch, TriRlmregP3
  port :vdd => [:frn_fdis_iu6_i1_s3_p_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_p_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_p_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_p_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_p_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_p_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_p_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_p_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_p_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_p_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_p_latch_scin => [:frn_fdis_iu6_i1_s3_p_latch, :scin]
  port :frn_fdis_iu6_i1_s3_p_d => [:frn_fdis_iu6_i1_s3_p_latch, :din]
  port [:frn_fdis_iu6_i1_s3_p_latch, :scout] => :frn_fdis_iu6_i1_s3_p_latch_scout
  port [:frn_fdis_iu6_i1_s3_p_latch, :dout] => :frn_fdis_iu6_i1_s3_p_l2

  instance :frn_fdis_iu6_i1_s3_itag_latch, TriRlmregP31
  port :vdd => [:frn_fdis_iu6_i1_s3_itag_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_itag_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_itag_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_itag_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_itag_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_itag_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_itag_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_itag_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_itag_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_itag_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_itag_latch_scin => [:frn_fdis_iu6_i1_s3_itag_latch, :scin]
  port :frn_fdis_iu6_i1_s3_itag_d => [:frn_fdis_iu6_i1_s3_itag_latch, :din]
  port [:frn_fdis_iu6_i1_s3_itag_latch, :scout] => :frn_fdis_iu6_i1_s3_itag_latch_scout
  port [:frn_fdis_iu6_i1_s3_itag_latch, :dout] => :frn_fdis_iu6_i1_s3_itag_l2

  instance :frn_fdis_iu6_i1_s3_t_latch, TriRlmregP22
  port :vdd => [:frn_fdis_iu6_i1_s3_t_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_t_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_t_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_t_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_t_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_t_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_t_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_t_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_t_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_t_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_t_latch_scin => [:frn_fdis_iu6_i1_s3_t_latch, :scin]
  port :frn_fdis_iu6_i1_s3_t_d => [:frn_fdis_iu6_i1_s3_t_latch, :din]
  port [:frn_fdis_iu6_i1_s3_t_latch, :scout] => :frn_fdis_iu6_i1_s3_t_latch_scout
  port [:frn_fdis_iu6_i1_s3_t_latch, :dout] => :frn_fdis_iu6_i1_s3_t_l2

  instance :frn_fdis_iu6_i1_s3_dep_hit_latch, TriRlmlatchP
  port :vdd => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :vd]
  port :gnd => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :gd]
  port :clk => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :clk]
  port :rst => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :rst]
  port :frn_fdis_iu6_i1_act => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :act]
  port :force_t => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :thold_b]
  port :d_mode => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :sg]
  port :delay_lclkr => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :mpw2_b]
  port :frn_fdis_iu6_i1_s3_dep_hit_latch_scin => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :scin]
  port :frn_fdis_iu6_i1_s3_dep_hit_d => [:frn_fdis_iu6_i1_s3_dep_hit_latch, :din]
  port [:frn_fdis_iu6_i1_s3_dep_hit_latch, :scout] => :frn_fdis_iu6_i1_s3_dep_hit_latch_scout
  port [:frn_fdis_iu6_i1_s3_dep_hit_latch, :dout] => :frn_fdis_iu6_i1_s3_dep_hit_l2

  instance :stall_frn_fdis_iu6_i0_vld_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_vld_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_vld_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_vld_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_vld_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_vld_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_vld_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_vld_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_vld_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_vld_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_vld_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_vld_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_vld_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_vld_latch_scin => [:stall_frn_fdis_iu6_i0_vld_latch, :scin]
  port :stall_frn_fdis_iu6_i0_vld_d => [:stall_frn_fdis_iu6_i0_vld_latch, :din]
  port [:stall_frn_fdis_iu6_i0_vld_latch, :scout] => :stall_frn_fdis_iu6_i0_vld_latch_scout
  port [:stall_frn_fdis_iu6_i0_vld_latch, :dout] => :stall_frn_fdis_iu6_i0_vld_l2

  instance :stall_frn_fdis_iu6_i0_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i0_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_itag_latch_scin => [:stall_frn_fdis_iu6_i0_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i0_itag_d => [:stall_frn_fdis_iu6_i0_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i0_itag_latch, :scout] => :stall_frn_fdis_iu6_i0_itag_latch_scout
  port [:stall_frn_fdis_iu6_i0_itag_latch, :dout] => :stall_frn_fdis_iu6_i0_itag_l2

  instance :stall_frn_fdis_iu6_i0_ucode_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_ucode_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ucode_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ucode_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ucode_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ucode_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ucode_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ucode_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ucode_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ucode_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ucode_latch_scin => [:stall_frn_fdis_iu6_i0_ucode_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ucode_d => [:stall_frn_fdis_iu6_i0_ucode_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ucode_latch, :scout] => :stall_frn_fdis_iu6_i0_ucode_latch_scout
  port [:stall_frn_fdis_iu6_i0_ucode_latch, :dout] => :stall_frn_fdis_iu6_i0_ucode_l2

  instance :stall_frn_fdis_iu6_i0_ucode_cnt_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ucode_cnt_latch_scin => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ucode_cnt_d => [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :scout] => :stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout
  port [:stall_frn_fdis_iu6_i0_ucode_cnt_latch, :dout] => :stall_frn_fdis_iu6_i0_ucode_cnt_l2

  instance :stall_frn_fdis_iu6_i0_2ucode_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_2ucode_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_2ucode_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_2ucode_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_2ucode_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_2ucode_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_2ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_2ucode_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_2ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_2ucode_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_2ucode_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_2ucode_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_2ucode_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_2ucode_latch_scin => [:stall_frn_fdis_iu6_i0_2ucode_latch, :scin]
  port :stall_frn_fdis_iu6_i0_2ucode_d => [:stall_frn_fdis_iu6_i0_2ucode_latch, :din]
  port [:stall_frn_fdis_iu6_i0_2ucode_latch, :scout] => :stall_frn_fdis_iu6_i0_2ucode_latch_scout
  port [:stall_frn_fdis_iu6_i0_2ucode_latch, :dout] => :stall_frn_fdis_iu6_i0_2ucode_l2

  instance :stall_frn_fdis_iu6_i0_fuse_nop_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_fuse_nop_latch_scin => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :scin]
  port :stall_frn_fdis_iu6_i0_fuse_nop_d => [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :din]
  port [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :scout] => :stall_frn_fdis_iu6_i0_fuse_nop_latch_scout
  port [:stall_frn_fdis_iu6_i0_fuse_nop_latch, :dout] => :stall_frn_fdis_iu6_i0_fuse_nop_l2

  instance :stall_frn_fdis_iu6_i0_rte_lq_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_lq_latch_scin => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_lq_d => [:stall_frn_fdis_iu6_i0_rte_lq_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_lq_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_lq_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_lq_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_lq_l2

  instance :stall_frn_fdis_iu6_i0_rte_sq_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_sq_latch_scin => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_sq_d => [:stall_frn_fdis_iu6_i0_rte_sq_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_sq_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_sq_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_sq_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_sq_l2

  instance :stall_frn_fdis_iu6_i0_rte_fx0_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_fx0_latch_scin => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_fx0_d => [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_fx0_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_fx0_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_fx0_l2

  instance :stall_frn_fdis_iu6_i0_rte_fx1_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_fx1_latch_scin => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_fx1_d => [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_fx1_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_fx1_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_fx1_l2

  instance :stall_frn_fdis_iu6_i0_rte_axu0_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_axu0_latch_scin => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_axu0_d => [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_axu0_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_axu0_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_axu0_l2

  instance :stall_frn_fdis_iu6_i0_rte_axu1_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_rte_axu1_latch_scin => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :scin]
  port :stall_frn_fdis_iu6_i0_rte_axu1_d => [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :din]
  port [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :scout] => :stall_frn_fdis_iu6_i0_rte_axu1_latch_scout
  port [:stall_frn_fdis_iu6_i0_rte_axu1_latch, :dout] => :stall_frn_fdis_iu6_i0_rte_axu1_l2

  instance :stall_frn_fdis_iu6_i0_valop_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_valop_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_valop_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_valop_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_valop_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_valop_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_valop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_valop_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_valop_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_valop_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_valop_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_valop_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_valop_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_valop_latch_scin => [:stall_frn_fdis_iu6_i0_valop_latch, :scin]
  port :stall_frn_fdis_iu6_i0_valop_d => [:stall_frn_fdis_iu6_i0_valop_latch, :din]
  port [:stall_frn_fdis_iu6_i0_valop_latch, :scout] => :stall_frn_fdis_iu6_i0_valop_latch_scout
  port [:stall_frn_fdis_iu6_i0_valop_latch, :dout] => :stall_frn_fdis_iu6_i0_valop_l2

  instance :stall_frn_fdis_iu6_i0_ord_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_ord_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ord_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ord_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ord_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ord_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ord_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ord_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ord_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ord_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ord_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ord_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ord_latch_scin => [:stall_frn_fdis_iu6_i0_ord_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ord_d => [:stall_frn_fdis_iu6_i0_ord_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ord_latch, :scout] => :stall_frn_fdis_iu6_i0_ord_latch_scout
  port [:stall_frn_fdis_iu6_i0_ord_latch, :dout] => :stall_frn_fdis_iu6_i0_ord_l2

  instance :stall_frn_fdis_iu6_i0_cord_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_cord_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_cord_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_cord_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_cord_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_cord_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_cord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_cord_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_cord_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_cord_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_cord_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_cord_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_cord_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_cord_latch_scin => [:stall_frn_fdis_iu6_i0_cord_latch, :scin]
  port :stall_frn_fdis_iu6_i0_cord_d => [:stall_frn_fdis_iu6_i0_cord_latch, :din]
  port [:stall_frn_fdis_iu6_i0_cord_latch, :scout] => :stall_frn_fdis_iu6_i0_cord_latch_scout
  port [:stall_frn_fdis_iu6_i0_cord_latch, :dout] => :stall_frn_fdis_iu6_i0_cord_l2

  instance :stall_frn_fdis_iu6_i0_error_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_error_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_error_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_error_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_error_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_error_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_error_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_error_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_error_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_error_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_error_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_error_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_error_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_error_latch_scin => [:stall_frn_fdis_iu6_i0_error_latch, :scin]
  port :stall_frn_fdis_iu6_i0_error_d => [:stall_frn_fdis_iu6_i0_error_latch, :din]
  port [:stall_frn_fdis_iu6_i0_error_latch, :scout] => :stall_frn_fdis_iu6_i0_error_latch_scout
  port [:stall_frn_fdis_iu6_i0_error_latch, :dout] => :stall_frn_fdis_iu6_i0_error_l2

  instance :stall_frn_fdis_iu6_i0_btb_entry_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_btb_entry_latch_scin => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :scin]
  port :stall_frn_fdis_iu6_i0_btb_entry_d => [:stall_frn_fdis_iu6_i0_btb_entry_latch, :din]
  port [:stall_frn_fdis_iu6_i0_btb_entry_latch, :scout] => :stall_frn_fdis_iu6_i0_btb_entry_latch_scout
  port [:stall_frn_fdis_iu6_i0_btb_entry_latch, :dout] => :stall_frn_fdis_iu6_i0_btb_entry_l2

  instance :stall_frn_fdis_iu6_i0_btb_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_btb_hist_latch_scin => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i0_btb_hist_d => [:stall_frn_fdis_iu6_i0_btb_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i0_btb_hist_latch, :scout] => :stall_frn_fdis_iu6_i0_btb_hist_latch_scout
  port [:stall_frn_fdis_iu6_i0_btb_hist_latch, :dout] => :stall_frn_fdis_iu6_i0_btb_hist_l2

  instance :stall_frn_fdis_iu6_i0_bta_val_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_bta_val_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bta_val_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bta_val_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bta_val_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bta_val_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bta_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bta_val_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bta_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bta_val_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bta_val_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bta_val_latch_scin => [:stall_frn_fdis_iu6_i0_bta_val_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bta_val_d => [:stall_frn_fdis_iu6_i0_bta_val_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bta_val_latch, :scout] => :stall_frn_fdis_iu6_i0_bta_val_latch_scout
  port [:stall_frn_fdis_iu6_i0_bta_val_latch, :dout] => :stall_frn_fdis_iu6_i0_bta_val_l2

  instance :stall_frn_fdis_iu6_i0_fusion_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i0_fusion_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_fusion_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_fusion_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_fusion_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_fusion_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_fusion_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_fusion_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_fusion_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_fusion_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_fusion_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_fusion_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_fusion_latch_scin => [:stall_frn_fdis_iu6_i0_fusion_latch, :scin]
  port :stall_frn_fdis_iu6_i0_fusion_d => [:stall_frn_fdis_iu6_i0_fusion_latch, :din]
  port [:stall_frn_fdis_iu6_i0_fusion_latch, :scout] => :stall_frn_fdis_iu6_i0_fusion_latch_scout
  port [:stall_frn_fdis_iu6_i0_fusion_latch, :dout] => :stall_frn_fdis_iu6_i0_fusion_l2

  instance :stall_frn_fdis_iu6_i0_spec_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_spec_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_spec_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_spec_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_spec_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_spec_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_spec_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_spec_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_spec_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_spec_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_spec_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_spec_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_spec_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_spec_latch_scin => [:stall_frn_fdis_iu6_i0_spec_latch, :scin]
  port :stall_frn_fdis_iu6_i0_spec_d => [:stall_frn_fdis_iu6_i0_spec_latch, :din]
  port [:stall_frn_fdis_iu6_i0_spec_latch, :scout] => :stall_frn_fdis_iu6_i0_spec_latch_scout
  port [:stall_frn_fdis_iu6_i0_spec_latch, :dout] => :stall_frn_fdis_iu6_i0_spec_l2

  instance :stall_frn_fdis_iu6_i0_type_fp_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_type_fp_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_type_fp_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_type_fp_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_type_fp_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_type_fp_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_type_fp_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_type_fp_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_type_fp_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_type_fp_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_type_fp_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_type_fp_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_type_fp_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_type_fp_latch_scin => [:stall_frn_fdis_iu6_i0_type_fp_latch, :scin]
  port :stall_frn_fdis_iu6_i0_type_fp_d => [:stall_frn_fdis_iu6_i0_type_fp_latch, :din]
  port [:stall_frn_fdis_iu6_i0_type_fp_latch, :scout] => :stall_frn_fdis_iu6_i0_type_fp_latch_scout
  port [:stall_frn_fdis_iu6_i0_type_fp_latch, :dout] => :stall_frn_fdis_iu6_i0_type_fp_l2

  instance :stall_frn_fdis_iu6_i0_type_ap_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_type_ap_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_type_ap_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_type_ap_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_type_ap_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_type_ap_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_type_ap_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_type_ap_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_type_ap_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_type_ap_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_type_ap_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_type_ap_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_type_ap_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_type_ap_latch_scin => [:stall_frn_fdis_iu6_i0_type_ap_latch, :scin]
  port :stall_frn_fdis_iu6_i0_type_ap_d => [:stall_frn_fdis_iu6_i0_type_ap_latch, :din]
  port [:stall_frn_fdis_iu6_i0_type_ap_latch, :scout] => :stall_frn_fdis_iu6_i0_type_ap_latch_scout
  port [:stall_frn_fdis_iu6_i0_type_ap_latch, :dout] => :stall_frn_fdis_iu6_i0_type_ap_l2

  instance :stall_frn_fdis_iu6_i0_type_spv_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_type_spv_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_type_spv_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_type_spv_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_type_spv_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_type_spv_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_type_spv_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_type_spv_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_type_spv_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_type_spv_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_type_spv_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_type_spv_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_type_spv_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_type_spv_latch_scin => [:stall_frn_fdis_iu6_i0_type_spv_latch, :scin]
  port :stall_frn_fdis_iu6_i0_type_spv_d => [:stall_frn_fdis_iu6_i0_type_spv_latch, :din]
  port [:stall_frn_fdis_iu6_i0_type_spv_latch, :scout] => :stall_frn_fdis_iu6_i0_type_spv_latch_scout
  port [:stall_frn_fdis_iu6_i0_type_spv_latch, :dout] => :stall_frn_fdis_iu6_i0_type_spv_l2

  instance :stall_frn_fdis_iu6_i0_type_st_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_type_st_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_type_st_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_type_st_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_type_st_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_type_st_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_type_st_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_type_st_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_type_st_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_type_st_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_type_st_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_type_st_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_type_st_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_type_st_latch_scin => [:stall_frn_fdis_iu6_i0_type_st_latch, :scin]
  port :stall_frn_fdis_iu6_i0_type_st_d => [:stall_frn_fdis_iu6_i0_type_st_latch, :din]
  port [:stall_frn_fdis_iu6_i0_type_st_latch, :scout] => :stall_frn_fdis_iu6_i0_type_st_latch_scout
  port [:stall_frn_fdis_iu6_i0_type_st_latch, :dout] => :stall_frn_fdis_iu6_i0_type_st_l2

  instance :stall_frn_fdis_iu6_i0_async_block_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_async_block_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_async_block_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_async_block_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_async_block_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_async_block_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_async_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_async_block_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_async_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_async_block_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_async_block_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_async_block_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_async_block_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_async_block_latch_scin => [:stall_frn_fdis_iu6_i0_async_block_latch, :scin]
  port :stall_frn_fdis_iu6_i0_async_block_d => [:stall_frn_fdis_iu6_i0_async_block_latch, :din]
  port [:stall_frn_fdis_iu6_i0_async_block_latch, :scout] => :stall_frn_fdis_iu6_i0_async_block_latch_scout
  port [:stall_frn_fdis_iu6_i0_async_block_latch, :dout] => :stall_frn_fdis_iu6_i0_async_block_l2

  instance :stall_frn_fdis_iu6_i0_np1_flush_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_np1_flush_latch_scin => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :scin]
  port :stall_frn_fdis_iu6_i0_np1_flush_d => [:stall_frn_fdis_iu6_i0_np1_flush_latch, :din]
  port [:stall_frn_fdis_iu6_i0_np1_flush_latch, :scout] => :stall_frn_fdis_iu6_i0_np1_flush_latch_scout
  port [:stall_frn_fdis_iu6_i0_np1_flush_latch, :dout] => :stall_frn_fdis_iu6_i0_np1_flush_l2

  instance :stall_frn_fdis_iu6_i0_core_block_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_core_block_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_core_block_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_core_block_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_core_block_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_core_block_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_core_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_core_block_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_core_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_core_block_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_core_block_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_core_block_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_core_block_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_core_block_latch_scin => [:stall_frn_fdis_iu6_i0_core_block_latch, :scin]
  port :stall_frn_fdis_iu6_i0_core_block_d => [:stall_frn_fdis_iu6_i0_core_block_latch, :din]
  port [:stall_frn_fdis_iu6_i0_core_block_latch, :scout] => :stall_frn_fdis_iu6_i0_core_block_latch_scout
  port [:stall_frn_fdis_iu6_i0_core_block_latch, :dout] => :stall_frn_fdis_iu6_i0_core_block_l2

  instance :stall_frn_fdis_iu6_i0_isram_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_isram_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_isram_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_isram_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_isram_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_isram_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_isram_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_isram_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_isram_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_isram_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_isram_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_isram_latch_scin => [:stall_frn_fdis_iu6_i0_isram_latch, :scin]
  port :stall_frn_fdis_iu6_i0_isram_d => [:stall_frn_fdis_iu6_i0_isram_latch, :din]
  port [:stall_frn_fdis_iu6_i0_isram_latch, :scout] => :stall_frn_fdis_iu6_i0_isram_latch_scout
  port [:stall_frn_fdis_iu6_i0_isram_latch, :dout] => :stall_frn_fdis_iu6_i0_isram_l2

  instance :stall_frn_fdis_iu6_i0_isload_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_isload_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_isload_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_isload_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_isload_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_isload_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_isload_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_isload_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_isload_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_isload_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_isload_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_isload_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_isload_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_isload_latch_scin => [:stall_frn_fdis_iu6_i0_isload_latch, :scin]
  port :stall_frn_fdis_iu6_i0_isload_d => [:stall_frn_fdis_iu6_i0_isload_latch, :din]
  port [:stall_frn_fdis_iu6_i0_isload_latch, :scout] => :stall_frn_fdis_iu6_i0_isload_latch_scout
  port [:stall_frn_fdis_iu6_i0_isload_latch, :dout] => :stall_frn_fdis_iu6_i0_isload_l2

  instance :stall_frn_fdis_iu6_i0_isstore_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_isstore_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_isstore_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_isstore_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_isstore_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_isstore_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_isstore_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_isstore_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_isstore_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_isstore_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_isstore_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_isstore_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_isstore_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_isstore_latch_scin => [:stall_frn_fdis_iu6_i0_isstore_latch, :scin]
  port :stall_frn_fdis_iu6_i0_isstore_d => [:stall_frn_fdis_iu6_i0_isstore_latch, :din]
  port [:stall_frn_fdis_iu6_i0_isstore_latch, :scout] => :stall_frn_fdis_iu6_i0_isstore_latch_scout
  port [:stall_frn_fdis_iu6_i0_isstore_latch, :dout] => :stall_frn_fdis_iu6_i0_isstore_l2

  instance :stall_frn_fdis_iu6_i0_instr_latch, TriRlmregP26
  port :vdd => [:stall_frn_fdis_iu6_i0_instr_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_instr_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_instr_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_instr_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_instr_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_instr_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_instr_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_instr_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_instr_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_instr_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_instr_latch_scin => [:stall_frn_fdis_iu6_i0_instr_latch, :scin]
  port :stall_frn_fdis_iu6_i0_instr_d => [:stall_frn_fdis_iu6_i0_instr_latch, :din]
  port [:stall_frn_fdis_iu6_i0_instr_latch, :scout] => :stall_frn_fdis_iu6_i0_instr_latch_scout
  port [:stall_frn_fdis_iu6_i0_instr_latch, :dout] => :stall_frn_fdis_iu6_i0_instr_l2

  instance :stall_frn_fdis_iu6_i0_ifar_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i0_ifar_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ifar_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ifar_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ifar_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ifar_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ifar_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ifar_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ifar_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ifar_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ifar_latch_scin => [:stall_frn_fdis_iu6_i0_ifar_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ifar_d => [:stall_frn_fdis_iu6_i0_ifar_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ifar_latch, :scout] => :stall_frn_fdis_iu6_i0_ifar_latch_scout
  port [:stall_frn_fdis_iu6_i0_ifar_latch, :dout] => :stall_frn_fdis_iu6_i0_ifar_l2

  instance :stall_frn_fdis_iu6_i0_bta_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i0_bta_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bta_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bta_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bta_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bta_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bta_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bta_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bta_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bta_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bta_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bta_latch_scin => [:stall_frn_fdis_iu6_i0_bta_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bta_d => [:stall_frn_fdis_iu6_i0_bta_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bta_latch, :scout] => :stall_frn_fdis_iu6_i0_bta_latch_scout
  port [:stall_frn_fdis_iu6_i0_bta_latch, :dout] => :stall_frn_fdis_iu6_i0_bta_l2

  instance :stall_frn_fdis_iu6_i0_br_pred_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_br_pred_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_br_pred_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_br_pred_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_br_pred_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_br_pred_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_br_pred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_br_pred_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_br_pred_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_br_pred_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_br_pred_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_br_pred_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_br_pred_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_br_pred_latch_scin => [:stall_frn_fdis_iu6_i0_br_pred_latch, :scin]
  port :stall_frn_fdis_iu6_i0_br_pred_d => [:stall_frn_fdis_iu6_i0_br_pred_latch, :din]
  port [:stall_frn_fdis_iu6_i0_br_pred_latch, :scout] => :stall_frn_fdis_iu6_i0_br_pred_latch_scout
  port [:stall_frn_fdis_iu6_i0_br_pred_latch, :dout] => :stall_frn_fdis_iu6_i0_br_pred_l2

  instance :stall_frn_fdis_iu6_i0_bh_update_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_bh_update_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bh_update_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bh_update_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bh_update_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bh_update_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bh_update_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bh_update_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bh_update_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bh_update_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bh_update_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bh_update_latch_scin => [:stall_frn_fdis_iu6_i0_bh_update_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bh_update_d => [:stall_frn_fdis_iu6_i0_bh_update_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bh_update_latch, :scout] => :stall_frn_fdis_iu6_i0_bh_update_latch_scout
  port [:stall_frn_fdis_iu6_i0_bh_update_latch, :dout] => :stall_frn_fdis_iu6_i0_bh_update_l2

  instance :stall_frn_fdis_iu6_i0_bh0_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bh0_hist_latch_scin => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bh0_hist_d => [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :scout] => :stall_frn_fdis_iu6_i0_bh0_hist_latch_scout
  port [:stall_frn_fdis_iu6_i0_bh0_hist_latch, :dout] => :stall_frn_fdis_iu6_i0_bh0_hist_l2

  instance :stall_frn_fdis_iu6_i0_bh1_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bh1_hist_latch_scin => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bh1_hist_d => [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :scout] => :stall_frn_fdis_iu6_i0_bh1_hist_latch_scout
  port [:stall_frn_fdis_iu6_i0_bh1_hist_latch, :dout] => :stall_frn_fdis_iu6_i0_bh1_hist_l2

  instance :stall_frn_fdis_iu6_i0_bh2_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_bh2_hist_latch_scin => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i0_bh2_hist_d => [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :scout] => :stall_frn_fdis_iu6_i0_bh2_hist_latch_scout
  port [:stall_frn_fdis_iu6_i0_bh2_hist_latch, :dout] => :stall_frn_fdis_iu6_i0_bh2_hist_l2

  instance :stall_frn_fdis_iu6_i0_gshare_latch, TriRlmregP120
  port :vdd => [:stall_frn_fdis_iu6_i0_gshare_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_gshare_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_gshare_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_gshare_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_gshare_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_gshare_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_gshare_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_gshare_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_gshare_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_gshare_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_gshare_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_gshare_latch_scin => [:stall_frn_fdis_iu6_i0_gshare_latch, :scin]
  port :stall_frn_fdis_iu6_i0_gshare_d => [:stall_frn_fdis_iu6_i0_gshare_latch, :din]
  port [:stall_frn_fdis_iu6_i0_gshare_latch, :scout] => :stall_frn_fdis_iu6_i0_gshare_latch_scout
  port [:stall_frn_fdis_iu6_i0_gshare_latch, :dout] => :stall_frn_fdis_iu6_i0_gshare_l2

  instance :stall_frn_fdis_iu6_i0_ls_ptr_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ls_ptr_latch_scin => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ls_ptr_d => [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :scout] => :stall_frn_fdis_iu6_i0_ls_ptr_latch_scout
  port [:stall_frn_fdis_iu6_i0_ls_ptr_latch, :dout] => :stall_frn_fdis_iu6_i0_ls_ptr_l2

  instance :stall_frn_fdis_iu6_i0_match_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_match_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_match_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_match_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_match_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_match_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_match_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_match_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_match_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_match_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_match_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_match_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_match_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_match_latch_scin => [:stall_frn_fdis_iu6_i0_match_latch, :scin]
  port :stall_frn_fdis_iu6_i0_match_d => [:stall_frn_fdis_iu6_i0_match_latch, :din]
  port [:stall_frn_fdis_iu6_i0_match_latch, :scout] => :stall_frn_fdis_iu6_i0_match_latch_scout
  port [:stall_frn_fdis_iu6_i0_match_latch, :dout] => :stall_frn_fdis_iu6_i0_match_l2

  instance :stall_frn_fdis_iu6_i0_ilat_latch, TriRlmregP14
  port :vdd => [:stall_frn_fdis_iu6_i0_ilat_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_ilat_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_ilat_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_ilat_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_ilat_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_ilat_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_ilat_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_ilat_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_ilat_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_ilat_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_ilat_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_ilat_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_ilat_latch_scin => [:stall_frn_fdis_iu6_i0_ilat_latch, :scin]
  port :stall_frn_fdis_iu6_i0_ilat_d => [:stall_frn_fdis_iu6_i0_ilat_latch, :din]
  port [:stall_frn_fdis_iu6_i0_ilat_latch, :scout] => :stall_frn_fdis_iu6_i0_ilat_latch_scout
  port [:stall_frn_fdis_iu6_i0_ilat_latch, :dout] => :stall_frn_fdis_iu6_i0_ilat_l2

  instance :stall_frn_fdis_iu6_i0_t1_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_t1_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t1_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t1_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t1_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t1_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t1_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t1_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t1_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t1_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t1_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t1_v_latch_scin => [:stall_frn_fdis_iu6_i0_t1_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t1_v_d => [:stall_frn_fdis_iu6_i0_t1_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t1_v_latch, :scout] => :stall_frn_fdis_iu6_i0_t1_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_t1_v_latch, :dout] => :stall_frn_fdis_iu6_i0_t1_v_l2

  instance :stall_frn_fdis_iu6_i0_t1_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_t1_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t1_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t1_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t1_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t1_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t1_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t1_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t1_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t1_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t1_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t1_t_latch_scin => [:stall_frn_fdis_iu6_i0_t1_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t1_t_d => [:stall_frn_fdis_iu6_i0_t1_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t1_t_latch, :scout] => :stall_frn_fdis_iu6_i0_t1_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_t1_t_latch, :dout] => :stall_frn_fdis_iu6_i0_t1_t_l2

  instance :stall_frn_fdis_iu6_i0_t1_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t1_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t1_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t1_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t1_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t1_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t1_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t1_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t1_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t1_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t1_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t1_a_latch_scin => [:stall_frn_fdis_iu6_i0_t1_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t1_a_d => [:stall_frn_fdis_iu6_i0_t1_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t1_a_latch, :scout] => :stall_frn_fdis_iu6_i0_t1_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_t1_a_latch, :dout] => :stall_frn_fdis_iu6_i0_t1_a_l2

  instance :stall_frn_fdis_iu6_i0_t1_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t1_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t1_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t1_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t1_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t1_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t1_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t1_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t1_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t1_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t1_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t1_p_latch_scin => [:stall_frn_fdis_iu6_i0_t1_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t1_p_d => [:stall_frn_fdis_iu6_i0_t1_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t1_p_latch, :scout] => :stall_frn_fdis_iu6_i0_t1_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_t1_p_latch, :dout] => :stall_frn_fdis_iu6_i0_t1_p_l2

  instance :stall_frn_fdis_iu6_i0_t2_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_t2_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t2_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t2_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t2_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t2_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t2_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t2_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t2_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t2_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t2_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t2_v_latch_scin => [:stall_frn_fdis_iu6_i0_t2_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t2_v_d => [:stall_frn_fdis_iu6_i0_t2_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t2_v_latch, :scout] => :stall_frn_fdis_iu6_i0_t2_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_t2_v_latch, :dout] => :stall_frn_fdis_iu6_i0_t2_v_l2

  instance :stall_frn_fdis_iu6_i0_t2_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t2_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t2_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t2_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t2_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t2_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t2_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t2_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t2_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t2_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t2_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t2_a_latch_scin => [:stall_frn_fdis_iu6_i0_t2_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t2_a_d => [:stall_frn_fdis_iu6_i0_t2_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t2_a_latch, :scout] => :stall_frn_fdis_iu6_i0_t2_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_t2_a_latch, :dout] => :stall_frn_fdis_iu6_i0_t2_a_l2

  instance :stall_frn_fdis_iu6_i0_t2_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t2_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t2_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t2_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t2_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t2_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t2_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t2_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t2_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t2_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t2_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t2_p_latch_scin => [:stall_frn_fdis_iu6_i0_t2_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t2_p_d => [:stall_frn_fdis_iu6_i0_t2_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t2_p_latch, :scout] => :stall_frn_fdis_iu6_i0_t2_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_t2_p_latch, :dout] => :stall_frn_fdis_iu6_i0_t2_p_l2

  instance :stall_frn_fdis_iu6_i0_t2_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_t2_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t2_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t2_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t2_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t2_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t2_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t2_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t2_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t2_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t2_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t2_t_latch_scin => [:stall_frn_fdis_iu6_i0_t2_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t2_t_d => [:stall_frn_fdis_iu6_i0_t2_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t2_t_latch, :scout] => :stall_frn_fdis_iu6_i0_t2_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_t2_t_latch, :dout] => :stall_frn_fdis_iu6_i0_t2_t_l2

  instance :stall_frn_fdis_iu6_i0_t3_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_t3_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t3_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t3_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t3_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t3_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t3_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t3_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t3_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t3_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t3_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t3_v_latch_scin => [:stall_frn_fdis_iu6_i0_t3_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t3_v_d => [:stall_frn_fdis_iu6_i0_t3_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t3_v_latch, :scout] => :stall_frn_fdis_iu6_i0_t3_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_t3_v_latch, :dout] => :stall_frn_fdis_iu6_i0_t3_v_l2

  instance :stall_frn_fdis_iu6_i0_t3_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t3_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t3_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t3_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t3_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t3_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t3_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t3_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t3_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t3_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t3_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t3_a_latch_scin => [:stall_frn_fdis_iu6_i0_t3_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t3_a_d => [:stall_frn_fdis_iu6_i0_t3_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t3_a_latch, :scout] => :stall_frn_fdis_iu6_i0_t3_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_t3_a_latch, :dout] => :stall_frn_fdis_iu6_i0_t3_a_l2

  instance :stall_frn_fdis_iu6_i0_t3_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_t3_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t3_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t3_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t3_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t3_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t3_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t3_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t3_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t3_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t3_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t3_p_latch_scin => [:stall_frn_fdis_iu6_i0_t3_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t3_p_d => [:stall_frn_fdis_iu6_i0_t3_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t3_p_latch, :scout] => :stall_frn_fdis_iu6_i0_t3_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_t3_p_latch, :dout] => :stall_frn_fdis_iu6_i0_t3_p_l2

  instance :stall_frn_fdis_iu6_i0_t3_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_t3_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_t3_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_t3_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_t3_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_t3_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_t3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_t3_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_t3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_t3_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_t3_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_t3_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_t3_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_t3_t_latch_scin => [:stall_frn_fdis_iu6_i0_t3_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_t3_t_d => [:stall_frn_fdis_iu6_i0_t3_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_t3_t_latch, :scout] => :stall_frn_fdis_iu6_i0_t3_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_t3_t_latch, :dout] => :stall_frn_fdis_iu6_i0_t3_t_l2

  instance :stall_frn_fdis_iu6_i0_s1_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_s1_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s1_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s1_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s1_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s1_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s1_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s1_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s1_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s1_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s1_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s1_v_latch_scin => [:stall_frn_fdis_iu6_i0_s1_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s1_v_d => [:stall_frn_fdis_iu6_i0_s1_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s1_v_latch, :scout] => :stall_frn_fdis_iu6_i0_s1_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_s1_v_latch, :dout] => :stall_frn_fdis_iu6_i0_s1_v_l2

  instance :stall_frn_fdis_iu6_i0_s1_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s1_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s1_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s1_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s1_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s1_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s1_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s1_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s1_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s1_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s1_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s1_a_latch_scin => [:stall_frn_fdis_iu6_i0_s1_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s1_a_d => [:stall_frn_fdis_iu6_i0_s1_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s1_a_latch, :scout] => :stall_frn_fdis_iu6_i0_s1_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_s1_a_latch, :dout] => :stall_frn_fdis_iu6_i0_s1_a_l2

  instance :stall_frn_fdis_iu6_i0_s1_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s1_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s1_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s1_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s1_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s1_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s1_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s1_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s1_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s1_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s1_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s1_p_latch_scin => [:stall_frn_fdis_iu6_i0_s1_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s1_p_d => [:stall_frn_fdis_iu6_i0_s1_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s1_p_latch, :scout] => :stall_frn_fdis_iu6_i0_s1_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_s1_p_latch, :dout] => :stall_frn_fdis_iu6_i0_s1_p_l2

  instance :stall_frn_fdis_iu6_i0_s1_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s1_itag_latch_scin => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s1_itag_d => [:stall_frn_fdis_iu6_i0_s1_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s1_itag_latch, :scout] => :stall_frn_fdis_iu6_i0_s1_itag_latch_scout
  port [:stall_frn_fdis_iu6_i0_s1_itag_latch, :dout] => :stall_frn_fdis_iu6_i0_s1_itag_l2

  instance :stall_frn_fdis_iu6_i0_s1_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_s1_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s1_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s1_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s1_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s1_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s1_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s1_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s1_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s1_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s1_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s1_t_latch_scin => [:stall_frn_fdis_iu6_i0_s1_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s1_t_d => [:stall_frn_fdis_iu6_i0_s1_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s1_t_latch, :scout] => :stall_frn_fdis_iu6_i0_s1_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_s1_t_latch, :dout] => :stall_frn_fdis_iu6_i0_s1_t_l2

  instance :stall_frn_fdis_iu6_i0_s2_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_s2_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s2_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s2_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s2_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s2_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s2_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s2_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s2_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s2_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s2_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s2_v_latch_scin => [:stall_frn_fdis_iu6_i0_s2_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s2_v_d => [:stall_frn_fdis_iu6_i0_s2_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s2_v_latch, :scout] => :stall_frn_fdis_iu6_i0_s2_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_s2_v_latch, :dout] => :stall_frn_fdis_iu6_i0_s2_v_l2

  instance :stall_frn_fdis_iu6_i0_s2_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s2_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s2_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s2_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s2_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s2_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s2_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s2_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s2_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s2_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s2_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s2_a_latch_scin => [:stall_frn_fdis_iu6_i0_s2_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s2_a_d => [:stall_frn_fdis_iu6_i0_s2_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s2_a_latch, :scout] => :stall_frn_fdis_iu6_i0_s2_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_s2_a_latch, :dout] => :stall_frn_fdis_iu6_i0_s2_a_l2

  instance :stall_frn_fdis_iu6_i0_s2_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s2_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s2_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s2_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s2_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s2_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s2_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s2_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s2_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s2_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s2_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s2_p_latch_scin => [:stall_frn_fdis_iu6_i0_s2_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s2_p_d => [:stall_frn_fdis_iu6_i0_s2_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s2_p_latch, :scout] => :stall_frn_fdis_iu6_i0_s2_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_s2_p_latch, :dout] => :stall_frn_fdis_iu6_i0_s2_p_l2

  instance :stall_frn_fdis_iu6_i0_s2_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s2_itag_latch_scin => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s2_itag_d => [:stall_frn_fdis_iu6_i0_s2_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s2_itag_latch, :scout] => :stall_frn_fdis_iu6_i0_s2_itag_latch_scout
  port [:stall_frn_fdis_iu6_i0_s2_itag_latch, :dout] => :stall_frn_fdis_iu6_i0_s2_itag_l2

  instance :stall_frn_fdis_iu6_i0_s2_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_s2_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s2_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s2_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s2_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s2_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s2_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s2_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s2_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s2_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s2_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s2_t_latch_scin => [:stall_frn_fdis_iu6_i0_s2_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s2_t_d => [:stall_frn_fdis_iu6_i0_s2_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s2_t_latch, :scout] => :stall_frn_fdis_iu6_i0_s2_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_s2_t_latch, :dout] => :stall_frn_fdis_iu6_i0_s2_t_l2

  instance :stall_frn_fdis_iu6_i0_s3_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i0_s3_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s3_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s3_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s3_v_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s3_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s3_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s3_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s3_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s3_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s3_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s3_v_latch_scin => [:stall_frn_fdis_iu6_i0_s3_v_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s3_v_d => [:stall_frn_fdis_iu6_i0_s3_v_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s3_v_latch, :scout] => :stall_frn_fdis_iu6_i0_s3_v_latch_scout
  port [:stall_frn_fdis_iu6_i0_s3_v_latch, :dout] => :stall_frn_fdis_iu6_i0_s3_v_l2

  instance :stall_frn_fdis_iu6_i0_s3_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s3_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s3_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s3_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s3_a_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s3_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s3_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s3_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s3_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s3_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s3_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s3_a_latch_scin => [:stall_frn_fdis_iu6_i0_s3_a_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s3_a_d => [:stall_frn_fdis_iu6_i0_s3_a_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s3_a_latch, :scout] => :stall_frn_fdis_iu6_i0_s3_a_latch_scout
  port [:stall_frn_fdis_iu6_i0_s3_a_latch, :dout] => :stall_frn_fdis_iu6_i0_s3_a_l2

  instance :stall_frn_fdis_iu6_i0_s3_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i0_s3_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s3_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s3_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s3_p_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s3_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s3_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s3_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s3_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s3_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s3_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s3_p_latch_scin => [:stall_frn_fdis_iu6_i0_s3_p_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s3_p_d => [:stall_frn_fdis_iu6_i0_s3_p_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s3_p_latch, :scout] => :stall_frn_fdis_iu6_i0_s3_p_latch_scout
  port [:stall_frn_fdis_iu6_i0_s3_p_latch, :dout] => :stall_frn_fdis_iu6_i0_s3_p_l2

  instance :stall_frn_fdis_iu6_i0_s3_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s3_itag_latch_scin => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s3_itag_d => [:stall_frn_fdis_iu6_i0_s3_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s3_itag_latch, :scout] => :stall_frn_fdis_iu6_i0_s3_itag_latch_scout
  port [:stall_frn_fdis_iu6_i0_s3_itag_latch, :dout] => :stall_frn_fdis_iu6_i0_s3_itag_l2

  instance :stall_frn_fdis_iu6_i0_s3_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i0_s3_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i0_s3_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i0_s3_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i0_s3_t_latch, :rst]
  port :stall_frn_fdis_iu6_i0_act => [:stall_frn_fdis_iu6_i0_s3_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i0_s3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i0_s3_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i0_s3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i0_s3_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i0_s3_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i0_s3_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i0_s3_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i0_s3_t_latch_scin => [:stall_frn_fdis_iu6_i0_s3_t_latch, :scin]
  port :stall_frn_fdis_iu6_i0_s3_t_d => [:stall_frn_fdis_iu6_i0_s3_t_latch, :din]
  port [:stall_frn_fdis_iu6_i0_s3_t_latch, :scout] => :stall_frn_fdis_iu6_i0_s3_t_latch_scout
  port [:stall_frn_fdis_iu6_i0_s3_t_latch, :dout] => :stall_frn_fdis_iu6_i0_s3_t_l2

  instance :stall_frn_fdis_iu6_i1_vld_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_vld_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_vld_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_vld_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_vld_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_vld_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_vld_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_vld_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_vld_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_vld_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_vld_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_vld_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_vld_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_vld_latch_scin => [:stall_frn_fdis_iu6_i1_vld_latch, :scin]
  port :stall_frn_fdis_iu6_i1_vld_d => [:stall_frn_fdis_iu6_i1_vld_latch, :din]
  port [:stall_frn_fdis_iu6_i1_vld_latch, :scout] => :stall_frn_fdis_iu6_i1_vld_latch_scout
  port [:stall_frn_fdis_iu6_i1_vld_latch, :dout] => :stall_frn_fdis_iu6_i1_vld_l2

  instance :stall_frn_fdis_iu6_i1_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i1_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_itag_latch_scin => [:stall_frn_fdis_iu6_i1_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i1_itag_d => [:stall_frn_fdis_iu6_i1_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i1_itag_latch, :scout] => :stall_frn_fdis_iu6_i1_itag_latch_scout
  port [:stall_frn_fdis_iu6_i1_itag_latch, :dout] => :stall_frn_fdis_iu6_i1_itag_l2

  instance :stall_frn_fdis_iu6_i1_ucode_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_ucode_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ucode_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ucode_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ucode_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ucode_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ucode_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ucode_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ucode_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ucode_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ucode_latch_scin => [:stall_frn_fdis_iu6_i1_ucode_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ucode_d => [:stall_frn_fdis_iu6_i1_ucode_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ucode_latch, :scout] => :stall_frn_fdis_iu6_i1_ucode_latch_scout
  port [:stall_frn_fdis_iu6_i1_ucode_latch, :dout] => :stall_frn_fdis_iu6_i1_ucode_l2

  instance :stall_frn_fdis_iu6_i1_ucode_cnt_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ucode_cnt_latch_scin => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ucode_cnt_d => [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :scout] => :stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout
  port [:stall_frn_fdis_iu6_i1_ucode_cnt_latch, :dout] => :stall_frn_fdis_iu6_i1_ucode_cnt_l2

  instance :stall_frn_fdis_iu6_i1_fuse_nop_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_fuse_nop_latch_scin => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :scin]
  port :stall_frn_fdis_iu6_i1_fuse_nop_d => [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :din]
  port [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :scout] => :stall_frn_fdis_iu6_i1_fuse_nop_latch_scout
  port [:stall_frn_fdis_iu6_i1_fuse_nop_latch, :dout] => :stall_frn_fdis_iu6_i1_fuse_nop_l2

  instance :stall_frn_fdis_iu6_i1_rte_lq_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_lq_latch_scin => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_lq_d => [:stall_frn_fdis_iu6_i1_rte_lq_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_lq_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_lq_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_lq_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_lq_l2

  instance :stall_frn_fdis_iu6_i1_rte_sq_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_sq_latch_scin => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_sq_d => [:stall_frn_fdis_iu6_i1_rte_sq_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_sq_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_sq_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_sq_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_sq_l2

  instance :stall_frn_fdis_iu6_i1_rte_fx0_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_fx0_latch_scin => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_fx0_d => [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_fx0_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_fx0_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_fx0_l2

  instance :stall_frn_fdis_iu6_i1_rte_fx1_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_fx1_latch_scin => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_fx1_d => [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_fx1_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_fx1_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_fx1_l2

  instance :stall_frn_fdis_iu6_i1_rte_axu0_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_axu0_latch_scin => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_axu0_d => [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_axu0_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_axu0_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_axu0_l2

  instance :stall_frn_fdis_iu6_i1_rte_axu1_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_rte_axu1_latch_scin => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :scin]
  port :stall_frn_fdis_iu6_i1_rte_axu1_d => [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :din]
  port [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :scout] => :stall_frn_fdis_iu6_i1_rte_axu1_latch_scout
  port [:stall_frn_fdis_iu6_i1_rte_axu1_latch, :dout] => :stall_frn_fdis_iu6_i1_rte_axu1_l2

  instance :stall_frn_fdis_iu6_i1_valop_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_valop_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_valop_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_valop_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_valop_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_valop_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_valop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_valop_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_valop_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_valop_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_valop_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_valop_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_valop_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_valop_latch_scin => [:stall_frn_fdis_iu6_i1_valop_latch, :scin]
  port :stall_frn_fdis_iu6_i1_valop_d => [:stall_frn_fdis_iu6_i1_valop_latch, :din]
  port [:stall_frn_fdis_iu6_i1_valop_latch, :scout] => :stall_frn_fdis_iu6_i1_valop_latch_scout
  port [:stall_frn_fdis_iu6_i1_valop_latch, :dout] => :stall_frn_fdis_iu6_i1_valop_l2

  instance :stall_frn_fdis_iu6_i1_ord_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_ord_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ord_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ord_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ord_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ord_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ord_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ord_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ord_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ord_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ord_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ord_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ord_latch_scin => [:stall_frn_fdis_iu6_i1_ord_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ord_d => [:stall_frn_fdis_iu6_i1_ord_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ord_latch, :scout] => :stall_frn_fdis_iu6_i1_ord_latch_scout
  port [:stall_frn_fdis_iu6_i1_ord_latch, :dout] => :stall_frn_fdis_iu6_i1_ord_l2

  instance :stall_frn_fdis_iu6_i1_cord_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_cord_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_cord_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_cord_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_cord_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_cord_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_cord_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_cord_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_cord_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_cord_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_cord_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_cord_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_cord_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_cord_latch_scin => [:stall_frn_fdis_iu6_i1_cord_latch, :scin]
  port :stall_frn_fdis_iu6_i1_cord_d => [:stall_frn_fdis_iu6_i1_cord_latch, :din]
  port [:stall_frn_fdis_iu6_i1_cord_latch, :scout] => :stall_frn_fdis_iu6_i1_cord_latch_scout
  port [:stall_frn_fdis_iu6_i1_cord_latch, :dout] => :stall_frn_fdis_iu6_i1_cord_l2

  instance :stall_frn_fdis_iu6_i1_error_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_error_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_error_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_error_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_error_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_error_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_error_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_error_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_error_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_error_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_error_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_error_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_error_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_error_latch_scin => [:stall_frn_fdis_iu6_i1_error_latch, :scin]
  port :stall_frn_fdis_iu6_i1_error_d => [:stall_frn_fdis_iu6_i1_error_latch, :din]
  port [:stall_frn_fdis_iu6_i1_error_latch, :scout] => :stall_frn_fdis_iu6_i1_error_latch_scout
  port [:stall_frn_fdis_iu6_i1_error_latch, :dout] => :stall_frn_fdis_iu6_i1_error_l2

  instance :stall_frn_fdis_iu6_i1_btb_entry_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_btb_entry_latch_scin => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :scin]
  port :stall_frn_fdis_iu6_i1_btb_entry_d => [:stall_frn_fdis_iu6_i1_btb_entry_latch, :din]
  port [:stall_frn_fdis_iu6_i1_btb_entry_latch, :scout] => :stall_frn_fdis_iu6_i1_btb_entry_latch_scout
  port [:stall_frn_fdis_iu6_i1_btb_entry_latch, :dout] => :stall_frn_fdis_iu6_i1_btb_entry_l2

  instance :stall_frn_fdis_iu6_i1_btb_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_btb_hist_latch_scin => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i1_btb_hist_d => [:stall_frn_fdis_iu6_i1_btb_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i1_btb_hist_latch, :scout] => :stall_frn_fdis_iu6_i1_btb_hist_latch_scout
  port [:stall_frn_fdis_iu6_i1_btb_hist_latch, :dout] => :stall_frn_fdis_iu6_i1_btb_hist_l2

  instance :stall_frn_fdis_iu6_i1_bta_val_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_bta_val_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bta_val_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bta_val_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bta_val_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bta_val_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bta_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bta_val_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bta_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bta_val_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bta_val_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bta_val_latch_scin => [:stall_frn_fdis_iu6_i1_bta_val_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bta_val_d => [:stall_frn_fdis_iu6_i1_bta_val_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bta_val_latch, :scout] => :stall_frn_fdis_iu6_i1_bta_val_latch_scout
  port [:stall_frn_fdis_iu6_i1_bta_val_latch, :dout] => :stall_frn_fdis_iu6_i1_bta_val_l2

  instance :stall_frn_fdis_iu6_i1_fusion_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i1_fusion_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_fusion_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_fusion_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_fusion_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_fusion_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_fusion_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_fusion_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_fusion_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_fusion_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_fusion_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_fusion_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_fusion_latch_scin => [:stall_frn_fdis_iu6_i1_fusion_latch, :scin]
  port :stall_frn_fdis_iu6_i1_fusion_d => [:stall_frn_fdis_iu6_i1_fusion_latch, :din]
  port [:stall_frn_fdis_iu6_i1_fusion_latch, :scout] => :stall_frn_fdis_iu6_i1_fusion_latch_scout
  port [:stall_frn_fdis_iu6_i1_fusion_latch, :dout] => :stall_frn_fdis_iu6_i1_fusion_l2

  instance :stall_frn_fdis_iu6_i1_spec_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_spec_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_spec_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_spec_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_spec_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_spec_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_spec_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_spec_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_spec_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_spec_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_spec_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_spec_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_spec_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_spec_latch_scin => [:stall_frn_fdis_iu6_i1_spec_latch, :scin]
  port :stall_frn_fdis_iu6_i1_spec_d => [:stall_frn_fdis_iu6_i1_spec_latch, :din]
  port [:stall_frn_fdis_iu6_i1_spec_latch, :scout] => :stall_frn_fdis_iu6_i1_spec_latch_scout
  port [:stall_frn_fdis_iu6_i1_spec_latch, :dout] => :stall_frn_fdis_iu6_i1_spec_l2

  instance :stall_frn_fdis_iu6_i1_type_fp_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_type_fp_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_type_fp_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_type_fp_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_type_fp_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_type_fp_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_type_fp_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_type_fp_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_type_fp_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_type_fp_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_type_fp_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_type_fp_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_type_fp_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_type_fp_latch_scin => [:stall_frn_fdis_iu6_i1_type_fp_latch, :scin]
  port :stall_frn_fdis_iu6_i1_type_fp_d => [:stall_frn_fdis_iu6_i1_type_fp_latch, :din]
  port [:stall_frn_fdis_iu6_i1_type_fp_latch, :scout] => :stall_frn_fdis_iu6_i1_type_fp_latch_scout
  port [:stall_frn_fdis_iu6_i1_type_fp_latch, :dout] => :stall_frn_fdis_iu6_i1_type_fp_l2

  instance :stall_frn_fdis_iu6_i1_type_ap_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_type_ap_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_type_ap_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_type_ap_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_type_ap_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_type_ap_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_type_ap_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_type_ap_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_type_ap_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_type_ap_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_type_ap_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_type_ap_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_type_ap_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_type_ap_latch_scin => [:stall_frn_fdis_iu6_i1_type_ap_latch, :scin]
  port :stall_frn_fdis_iu6_i1_type_ap_d => [:stall_frn_fdis_iu6_i1_type_ap_latch, :din]
  port [:stall_frn_fdis_iu6_i1_type_ap_latch, :scout] => :stall_frn_fdis_iu6_i1_type_ap_latch_scout
  port [:stall_frn_fdis_iu6_i1_type_ap_latch, :dout] => :stall_frn_fdis_iu6_i1_type_ap_l2

  instance :stall_frn_fdis_iu6_i1_type_spv_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_type_spv_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_type_spv_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_type_spv_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_type_spv_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_type_spv_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_type_spv_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_type_spv_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_type_spv_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_type_spv_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_type_spv_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_type_spv_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_type_spv_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_type_spv_latch_scin => [:stall_frn_fdis_iu6_i1_type_spv_latch, :scin]
  port :stall_frn_fdis_iu6_i1_type_spv_d => [:stall_frn_fdis_iu6_i1_type_spv_latch, :din]
  port [:stall_frn_fdis_iu6_i1_type_spv_latch, :scout] => :stall_frn_fdis_iu6_i1_type_spv_latch_scout
  port [:stall_frn_fdis_iu6_i1_type_spv_latch, :dout] => :stall_frn_fdis_iu6_i1_type_spv_l2

  instance :stall_frn_fdis_iu6_i1_type_st_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_type_st_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_type_st_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_type_st_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_type_st_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_type_st_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_type_st_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_type_st_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_type_st_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_type_st_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_type_st_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_type_st_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_type_st_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_type_st_latch_scin => [:stall_frn_fdis_iu6_i1_type_st_latch, :scin]
  port :stall_frn_fdis_iu6_i1_type_st_d => [:stall_frn_fdis_iu6_i1_type_st_latch, :din]
  port [:stall_frn_fdis_iu6_i1_type_st_latch, :scout] => :stall_frn_fdis_iu6_i1_type_st_latch_scout
  port [:stall_frn_fdis_iu6_i1_type_st_latch, :dout] => :stall_frn_fdis_iu6_i1_type_st_l2

  instance :stall_frn_fdis_iu6_i1_async_block_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_async_block_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_async_block_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_async_block_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_async_block_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_async_block_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_async_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_async_block_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_async_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_async_block_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_async_block_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_async_block_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_async_block_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_async_block_latch_scin => [:stall_frn_fdis_iu6_i1_async_block_latch, :scin]
  port :stall_frn_fdis_iu6_i1_async_block_d => [:stall_frn_fdis_iu6_i1_async_block_latch, :din]
  port [:stall_frn_fdis_iu6_i1_async_block_latch, :scout] => :stall_frn_fdis_iu6_i1_async_block_latch_scout
  port [:stall_frn_fdis_iu6_i1_async_block_latch, :dout] => :stall_frn_fdis_iu6_i1_async_block_l2

  instance :stall_frn_fdis_iu6_i1_np1_flush_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_np1_flush_latch_scin => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :scin]
  port :stall_frn_fdis_iu6_i1_np1_flush_d => [:stall_frn_fdis_iu6_i1_np1_flush_latch, :din]
  port [:stall_frn_fdis_iu6_i1_np1_flush_latch, :scout] => :stall_frn_fdis_iu6_i1_np1_flush_latch_scout
  port [:stall_frn_fdis_iu6_i1_np1_flush_latch, :dout] => :stall_frn_fdis_iu6_i1_np1_flush_l2

  instance :stall_frn_fdis_iu6_i1_core_block_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_core_block_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_core_block_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_core_block_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_core_block_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_core_block_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_core_block_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_core_block_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_core_block_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_core_block_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_core_block_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_core_block_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_core_block_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_core_block_latch_scin => [:stall_frn_fdis_iu6_i1_core_block_latch, :scin]
  port :stall_frn_fdis_iu6_i1_core_block_d => [:stall_frn_fdis_iu6_i1_core_block_latch, :din]
  port [:stall_frn_fdis_iu6_i1_core_block_latch, :scout] => :stall_frn_fdis_iu6_i1_core_block_latch_scout
  port [:stall_frn_fdis_iu6_i1_core_block_latch, :dout] => :stall_frn_fdis_iu6_i1_core_block_l2

  instance :stall_frn_fdis_iu6_i1_isram_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_isram_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_isram_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_isram_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_isram_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_isram_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_isram_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_isram_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_isram_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_isram_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_isram_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_isram_latch_scin => [:stall_frn_fdis_iu6_i1_isram_latch, :scin]
  port :stall_frn_fdis_iu6_i1_isram_d => [:stall_frn_fdis_iu6_i1_isram_latch, :din]
  port [:stall_frn_fdis_iu6_i1_isram_latch, :scout] => :stall_frn_fdis_iu6_i1_isram_latch_scout
  port [:stall_frn_fdis_iu6_i1_isram_latch, :dout] => :stall_frn_fdis_iu6_i1_isram_l2

  instance :stall_frn_fdis_iu6_i1_isload_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_isload_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_isload_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_isload_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_isload_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_isload_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_isload_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_isload_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_isload_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_isload_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_isload_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_isload_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_isload_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_isload_latch_scin => [:stall_frn_fdis_iu6_i1_isload_latch, :scin]
  port :stall_frn_fdis_iu6_i1_isload_d => [:stall_frn_fdis_iu6_i1_isload_latch, :din]
  port [:stall_frn_fdis_iu6_i1_isload_latch, :scout] => :stall_frn_fdis_iu6_i1_isload_latch_scout
  port [:stall_frn_fdis_iu6_i1_isload_latch, :dout] => :stall_frn_fdis_iu6_i1_isload_l2

  instance :stall_frn_fdis_iu6_i1_isstore_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_isstore_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_isstore_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_isstore_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_isstore_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_isstore_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_isstore_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_isstore_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_isstore_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_isstore_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_isstore_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_isstore_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_isstore_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_isstore_latch_scin => [:stall_frn_fdis_iu6_i1_isstore_latch, :scin]
  port :stall_frn_fdis_iu6_i1_isstore_d => [:stall_frn_fdis_iu6_i1_isstore_latch, :din]
  port [:stall_frn_fdis_iu6_i1_isstore_latch, :scout] => :stall_frn_fdis_iu6_i1_isstore_latch_scout
  port [:stall_frn_fdis_iu6_i1_isstore_latch, :dout] => :stall_frn_fdis_iu6_i1_isstore_l2

  instance :stall_frn_fdis_iu6_i1_instr_latch, TriRlmregP26
  port :vdd => [:stall_frn_fdis_iu6_i1_instr_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_instr_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_instr_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_instr_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_instr_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_instr_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_instr_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_instr_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_instr_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_instr_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_instr_latch_scin => [:stall_frn_fdis_iu6_i1_instr_latch, :scin]
  port :stall_frn_fdis_iu6_i1_instr_d => [:stall_frn_fdis_iu6_i1_instr_latch, :din]
  port [:stall_frn_fdis_iu6_i1_instr_latch, :scout] => :stall_frn_fdis_iu6_i1_instr_latch_scout
  port [:stall_frn_fdis_iu6_i1_instr_latch, :dout] => :stall_frn_fdis_iu6_i1_instr_l2

  instance :stall_frn_fdis_iu6_i1_ifar_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i1_ifar_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ifar_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ifar_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ifar_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ifar_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ifar_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ifar_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ifar_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ifar_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ifar_latch_scin => [:stall_frn_fdis_iu6_i1_ifar_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ifar_d => [:stall_frn_fdis_iu6_i1_ifar_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ifar_latch, :scout] => :stall_frn_fdis_iu6_i1_ifar_latch_scout
  port [:stall_frn_fdis_iu6_i1_ifar_latch, :dout] => :stall_frn_fdis_iu6_i1_ifar_l2

  instance :stall_frn_fdis_iu6_i1_bta_latch, TriRlmregP30
  port :vdd => [:stall_frn_fdis_iu6_i1_bta_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bta_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bta_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bta_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bta_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bta_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bta_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bta_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bta_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bta_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bta_latch_scin => [:stall_frn_fdis_iu6_i1_bta_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bta_d => [:stall_frn_fdis_iu6_i1_bta_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bta_latch, :scout] => :stall_frn_fdis_iu6_i1_bta_latch_scout
  port [:stall_frn_fdis_iu6_i1_bta_latch, :dout] => :stall_frn_fdis_iu6_i1_bta_l2

  instance :stall_frn_fdis_iu6_i1_br_pred_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_br_pred_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_br_pred_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_br_pred_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_br_pred_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_br_pred_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_br_pred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_br_pred_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_br_pred_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_br_pred_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_br_pred_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_br_pred_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_br_pred_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_br_pred_latch_scin => [:stall_frn_fdis_iu6_i1_br_pred_latch, :scin]
  port :stall_frn_fdis_iu6_i1_br_pred_d => [:stall_frn_fdis_iu6_i1_br_pred_latch, :din]
  port [:stall_frn_fdis_iu6_i1_br_pred_latch, :scout] => :stall_frn_fdis_iu6_i1_br_pred_latch_scout
  port [:stall_frn_fdis_iu6_i1_br_pred_latch, :dout] => :stall_frn_fdis_iu6_i1_br_pred_l2

  instance :stall_frn_fdis_iu6_i1_bh_update_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_bh_update_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bh_update_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bh_update_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bh_update_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bh_update_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bh_update_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bh_update_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bh_update_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bh_update_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bh_update_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bh_update_latch_scin => [:stall_frn_fdis_iu6_i1_bh_update_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bh_update_d => [:stall_frn_fdis_iu6_i1_bh_update_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bh_update_latch, :scout] => :stall_frn_fdis_iu6_i1_bh_update_latch_scout
  port [:stall_frn_fdis_iu6_i1_bh_update_latch, :dout] => :stall_frn_fdis_iu6_i1_bh_update_l2

  instance :stall_frn_fdis_iu6_i1_bh0_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bh0_hist_latch_scin => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bh0_hist_d => [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :scout] => :stall_frn_fdis_iu6_i1_bh0_hist_latch_scout
  port [:stall_frn_fdis_iu6_i1_bh0_hist_latch, :dout] => :stall_frn_fdis_iu6_i1_bh0_hist_l2

  instance :stall_frn_fdis_iu6_i1_bh1_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bh1_hist_latch_scin => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bh1_hist_d => [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :scout] => :stall_frn_fdis_iu6_i1_bh1_hist_latch_scout
  port [:stall_frn_fdis_iu6_i1_bh1_hist_latch, :dout] => :stall_frn_fdis_iu6_i1_bh1_hist_l2

  instance :stall_frn_fdis_iu6_i1_bh2_hist_latch, TriRlmregP13
  port :vdd => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_bh2_hist_latch_scin => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :scin]
  port :stall_frn_fdis_iu6_i1_bh2_hist_d => [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :din]
  port [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :scout] => :stall_frn_fdis_iu6_i1_bh2_hist_latch_scout
  port [:stall_frn_fdis_iu6_i1_bh2_hist_latch, :dout] => :stall_frn_fdis_iu6_i1_bh2_hist_l2

  instance :stall_frn_fdis_iu6_i1_gshare_latch, TriRlmregP120
  port :vdd => [:stall_frn_fdis_iu6_i1_gshare_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_gshare_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_gshare_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_gshare_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_gshare_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_gshare_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_gshare_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_gshare_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_gshare_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_gshare_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_gshare_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_gshare_latch_scin => [:stall_frn_fdis_iu6_i1_gshare_latch, :scin]
  port :stall_frn_fdis_iu6_i1_gshare_d => [:stall_frn_fdis_iu6_i1_gshare_latch, :din]
  port [:stall_frn_fdis_iu6_i1_gshare_latch, :scout] => :stall_frn_fdis_iu6_i1_gshare_latch_scout
  port [:stall_frn_fdis_iu6_i1_gshare_latch, :dout] => :stall_frn_fdis_iu6_i1_gshare_l2

  instance :stall_frn_fdis_iu6_i1_ls_ptr_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ls_ptr_latch_scin => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ls_ptr_d => [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :scout] => :stall_frn_fdis_iu6_i1_ls_ptr_latch_scout
  port [:stall_frn_fdis_iu6_i1_ls_ptr_latch, :dout] => :stall_frn_fdis_iu6_i1_ls_ptr_l2

  instance :stall_frn_fdis_iu6_i1_match_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_match_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_match_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_match_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_match_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_match_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_match_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_match_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_match_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_match_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_match_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_match_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_match_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_match_latch_scin => [:stall_frn_fdis_iu6_i1_match_latch, :scin]
  port :stall_frn_fdis_iu6_i1_match_d => [:stall_frn_fdis_iu6_i1_match_latch, :din]
  port [:stall_frn_fdis_iu6_i1_match_latch, :scout] => :stall_frn_fdis_iu6_i1_match_latch_scout
  port [:stall_frn_fdis_iu6_i1_match_latch, :dout] => :stall_frn_fdis_iu6_i1_match_l2

  instance :stall_frn_fdis_iu6_i1_ilat_latch, TriRlmregP14
  port :vdd => [:stall_frn_fdis_iu6_i1_ilat_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_ilat_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_ilat_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_ilat_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_ilat_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_ilat_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_ilat_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_ilat_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_ilat_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_ilat_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_ilat_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_ilat_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_ilat_latch_scin => [:stall_frn_fdis_iu6_i1_ilat_latch, :scin]
  port :stall_frn_fdis_iu6_i1_ilat_d => [:stall_frn_fdis_iu6_i1_ilat_latch, :din]
  port [:stall_frn_fdis_iu6_i1_ilat_latch, :scout] => :stall_frn_fdis_iu6_i1_ilat_latch_scout
  port [:stall_frn_fdis_iu6_i1_ilat_latch, :dout] => :stall_frn_fdis_iu6_i1_ilat_l2

  instance :stall_frn_fdis_iu6_i1_t1_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_t1_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t1_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t1_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t1_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t1_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t1_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t1_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t1_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t1_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t1_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t1_v_latch_scin => [:stall_frn_fdis_iu6_i1_t1_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t1_v_d => [:stall_frn_fdis_iu6_i1_t1_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t1_v_latch, :scout] => :stall_frn_fdis_iu6_i1_t1_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_t1_v_latch, :dout] => :stall_frn_fdis_iu6_i1_t1_v_l2

  instance :stall_frn_fdis_iu6_i1_t1_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_t1_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t1_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t1_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t1_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t1_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t1_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t1_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t1_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t1_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t1_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t1_t_latch_scin => [:stall_frn_fdis_iu6_i1_t1_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t1_t_d => [:stall_frn_fdis_iu6_i1_t1_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t1_t_latch, :scout] => :stall_frn_fdis_iu6_i1_t1_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_t1_t_latch, :dout] => :stall_frn_fdis_iu6_i1_t1_t_l2

  instance :stall_frn_fdis_iu6_i1_t1_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t1_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t1_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t1_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t1_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t1_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t1_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t1_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t1_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t1_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t1_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t1_a_latch_scin => [:stall_frn_fdis_iu6_i1_t1_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t1_a_d => [:stall_frn_fdis_iu6_i1_t1_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t1_a_latch, :scout] => :stall_frn_fdis_iu6_i1_t1_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_t1_a_latch, :dout] => :stall_frn_fdis_iu6_i1_t1_a_l2

  instance :stall_frn_fdis_iu6_i1_t1_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t1_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t1_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t1_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t1_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t1_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t1_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t1_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t1_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t1_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t1_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t1_p_latch_scin => [:stall_frn_fdis_iu6_i1_t1_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t1_p_d => [:stall_frn_fdis_iu6_i1_t1_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t1_p_latch, :scout] => :stall_frn_fdis_iu6_i1_t1_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_t1_p_latch, :dout] => :stall_frn_fdis_iu6_i1_t1_p_l2

  instance :stall_frn_fdis_iu6_i1_t2_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_t2_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t2_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t2_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t2_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t2_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t2_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t2_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t2_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t2_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t2_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t2_v_latch_scin => [:stall_frn_fdis_iu6_i1_t2_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t2_v_d => [:stall_frn_fdis_iu6_i1_t2_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t2_v_latch, :scout] => :stall_frn_fdis_iu6_i1_t2_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_t2_v_latch, :dout] => :stall_frn_fdis_iu6_i1_t2_v_l2

  instance :stall_frn_fdis_iu6_i1_t2_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t2_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t2_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t2_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t2_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t2_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t2_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t2_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t2_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t2_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t2_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t2_a_latch_scin => [:stall_frn_fdis_iu6_i1_t2_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t2_a_d => [:stall_frn_fdis_iu6_i1_t2_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t2_a_latch, :scout] => :stall_frn_fdis_iu6_i1_t2_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_t2_a_latch, :dout] => :stall_frn_fdis_iu6_i1_t2_a_l2

  instance :stall_frn_fdis_iu6_i1_t2_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t2_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t2_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t2_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t2_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t2_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t2_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t2_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t2_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t2_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t2_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t2_p_latch_scin => [:stall_frn_fdis_iu6_i1_t2_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t2_p_d => [:stall_frn_fdis_iu6_i1_t2_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t2_p_latch, :scout] => :stall_frn_fdis_iu6_i1_t2_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_t2_p_latch, :dout] => :stall_frn_fdis_iu6_i1_t2_p_l2

  instance :stall_frn_fdis_iu6_i1_t2_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_t2_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t2_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t2_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t2_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t2_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t2_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t2_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t2_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t2_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t2_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t2_t_latch_scin => [:stall_frn_fdis_iu6_i1_t2_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t2_t_d => [:stall_frn_fdis_iu6_i1_t2_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t2_t_latch, :scout] => :stall_frn_fdis_iu6_i1_t2_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_t2_t_latch, :dout] => :stall_frn_fdis_iu6_i1_t2_t_l2

  instance :stall_frn_fdis_iu6_i1_t3_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_t3_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t3_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t3_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t3_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t3_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t3_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t3_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t3_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t3_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t3_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t3_v_latch_scin => [:stall_frn_fdis_iu6_i1_t3_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t3_v_d => [:stall_frn_fdis_iu6_i1_t3_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t3_v_latch, :scout] => :stall_frn_fdis_iu6_i1_t3_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_t3_v_latch, :dout] => :stall_frn_fdis_iu6_i1_t3_v_l2

  instance :stall_frn_fdis_iu6_i1_t3_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t3_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t3_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t3_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t3_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t3_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t3_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t3_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t3_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t3_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t3_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t3_a_latch_scin => [:stall_frn_fdis_iu6_i1_t3_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t3_a_d => [:stall_frn_fdis_iu6_i1_t3_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t3_a_latch, :scout] => :stall_frn_fdis_iu6_i1_t3_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_t3_a_latch, :dout] => :stall_frn_fdis_iu6_i1_t3_a_l2

  instance :stall_frn_fdis_iu6_i1_t3_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_t3_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t3_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t3_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t3_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t3_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t3_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t3_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t3_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t3_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t3_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t3_p_latch_scin => [:stall_frn_fdis_iu6_i1_t3_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t3_p_d => [:stall_frn_fdis_iu6_i1_t3_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t3_p_latch, :scout] => :stall_frn_fdis_iu6_i1_t3_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_t3_p_latch, :dout] => :stall_frn_fdis_iu6_i1_t3_p_l2

  instance :stall_frn_fdis_iu6_i1_t3_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_t3_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_t3_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_t3_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_t3_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_t3_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_t3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_t3_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_t3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_t3_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_t3_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_t3_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_t3_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_t3_t_latch_scin => [:stall_frn_fdis_iu6_i1_t3_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_t3_t_d => [:stall_frn_fdis_iu6_i1_t3_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_t3_t_latch, :scout] => :stall_frn_fdis_iu6_i1_t3_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_t3_t_latch, :dout] => :stall_frn_fdis_iu6_i1_t3_t_l2

  instance :stall_frn_fdis_iu6_i1_s1_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_v_latch_scin => [:stall_frn_fdis_iu6_i1_s1_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_v_d => [:stall_frn_fdis_iu6_i1_s1_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_v_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_v_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_v_l2

  instance :stall_frn_fdis_iu6_i1_s1_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_a_latch_scin => [:stall_frn_fdis_iu6_i1_s1_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_a_d => [:stall_frn_fdis_iu6_i1_s1_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_a_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_a_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_a_l2

  instance :stall_frn_fdis_iu6_i1_s1_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_p_latch_scin => [:stall_frn_fdis_iu6_i1_s1_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_p_d => [:stall_frn_fdis_iu6_i1_s1_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_p_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_p_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_p_l2

  instance :stall_frn_fdis_iu6_i1_s1_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_itag_latch_scin => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_itag_d => [:stall_frn_fdis_iu6_i1_s1_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_itag_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_itag_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_itag_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_itag_l2

  instance :stall_frn_fdis_iu6_i1_s1_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_t_latch_scin => [:stall_frn_fdis_iu6_i1_s1_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_t_d => [:stall_frn_fdis_iu6_i1_s1_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_t_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_t_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_t_l2

  instance :stall_frn_fdis_iu6_i1_s1_dep_hit_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scin => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s1_dep_hit_d => [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :scout] => :stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scout
  port [:stall_frn_fdis_iu6_i1_s1_dep_hit_latch, :dout] => :stall_frn_fdis_iu6_i1_s1_dep_hit_l2

  instance :stall_frn_fdis_iu6_i1_s2_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_v_latch_scin => [:stall_frn_fdis_iu6_i1_s2_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_v_d => [:stall_frn_fdis_iu6_i1_s2_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_v_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_v_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_v_l2

  instance :stall_frn_fdis_iu6_i1_s2_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_a_latch_scin => [:stall_frn_fdis_iu6_i1_s2_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_a_d => [:stall_frn_fdis_iu6_i1_s2_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_a_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_a_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_a_l2

  instance :stall_frn_fdis_iu6_i1_s2_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_p_latch_scin => [:stall_frn_fdis_iu6_i1_s2_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_p_d => [:stall_frn_fdis_iu6_i1_s2_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_p_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_p_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_p_l2

  instance :stall_frn_fdis_iu6_i1_s2_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_itag_latch_scin => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_itag_d => [:stall_frn_fdis_iu6_i1_s2_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_itag_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_itag_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_itag_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_itag_l2

  instance :stall_frn_fdis_iu6_i1_s2_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_t_latch_scin => [:stall_frn_fdis_iu6_i1_s2_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_t_d => [:stall_frn_fdis_iu6_i1_s2_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_t_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_t_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_t_l2

  instance :stall_frn_fdis_iu6_i1_s2_dep_hit_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scin => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s2_dep_hit_d => [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :scout] => :stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scout
  port [:stall_frn_fdis_iu6_i1_s2_dep_hit_latch, :dout] => :stall_frn_fdis_iu6_i1_s2_dep_hit_l2

  instance :stall_frn_fdis_iu6_i1_s3_v_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_v_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_v_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_v_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_v_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_v_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_v_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_v_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_v_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_v_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_v_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_v_latch_scin => [:stall_frn_fdis_iu6_i1_s3_v_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_v_d => [:stall_frn_fdis_iu6_i1_s3_v_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_v_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_v_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_v_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_v_l2

  instance :stall_frn_fdis_iu6_i1_s3_a_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_a_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_a_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_a_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_a_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_a_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_a_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_a_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_a_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_a_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_a_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_a_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_a_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_a_latch_scin => [:stall_frn_fdis_iu6_i1_s3_a_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_a_d => [:stall_frn_fdis_iu6_i1_s3_a_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_a_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_a_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_a_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_a_l2

  instance :stall_frn_fdis_iu6_i1_s3_p_latch, TriRlmregP3
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_p_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_p_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_p_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_p_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_p_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_p_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_p_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_p_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_p_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_p_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_p_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_p_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_p_latch_scin => [:stall_frn_fdis_iu6_i1_s3_p_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_p_d => [:stall_frn_fdis_iu6_i1_s3_p_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_p_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_p_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_p_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_p_l2

  instance :stall_frn_fdis_iu6_i1_s3_itag_latch, TriRlmregP31
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_itag_latch_scin => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_itag_d => [:stall_frn_fdis_iu6_i1_s3_itag_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_itag_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_itag_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_itag_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_itag_l2

  instance :stall_frn_fdis_iu6_i1_s3_t_latch, TriRlmregP22
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_t_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_t_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_t_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_t_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_t_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_t_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_t_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_t_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_t_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_t_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_t_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_t_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_t_latch_scin => [:stall_frn_fdis_iu6_i1_s3_t_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_t_d => [:stall_frn_fdis_iu6_i1_s3_t_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_t_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_t_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_t_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_t_l2

  instance :stall_frn_fdis_iu6_i1_s3_dep_hit_latch, TriRlmlatchP
  port :vdd => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :vd]
  port :gnd => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :gd]
  port :clk => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :clk]
  port :rst => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :rst]
  port :stall_frn_fdis_iu6_i1_act => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :act]
  port :force_t => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :thold_b]
  port :d_mode => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :sg]
  port :delay_lclkr => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :delay_lclkr]
  port :mpw1_b => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :mpw1_b]
  port :mpw2_b => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :mpw2_b]
  port :stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scin => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :scin]
  port :stall_frn_fdis_iu6_i1_s3_dep_hit_d => [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :din]
  port [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :scout] => :stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scout
  port [:stall_frn_fdis_iu6_i1_s3_dep_hit_latch, :dout] => :stall_frn_fdis_iu6_i1_s3_dep_hit_l2

  instance :perf_iu5_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_stall_latch, :vd]
  port :gnd => [:perf_iu5_stall_latch, :gd]
  port :clk => [:perf_iu5_stall_latch, :clk]
  port :rst => [:perf_iu5_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_stall_latch, :act]
  port :force_t => [:perf_iu5_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_stall_latch, :mpw2_b]
  port :perf_iu5_stall_latch_scin => [:perf_iu5_stall_latch, :scin]
  port :perf_iu5_stall_d => [:perf_iu5_stall_latch, :din]
  port [:perf_iu5_stall_latch, :scout] => :perf_iu5_stall_latch_scout
  port [:perf_iu5_stall_latch, :dout] => :perf_iu5_stall_l2

  instance :perf_iu5_cpl_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_cpl_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_cpl_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_cpl_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_cpl_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_cpl_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_cpl_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_cpl_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_cpl_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_cpl_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_cpl_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_cpl_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_cpl_credit_stall_latch, :mpw2_b]
  port :perf_iu5_cpl_credit_stall_latch_scin => [:perf_iu5_cpl_credit_stall_latch, :scin]
  port :perf_iu5_cpl_credit_stall_d => [:perf_iu5_cpl_credit_stall_latch, :din]
  port [:perf_iu5_cpl_credit_stall_latch, :scout] => :perf_iu5_cpl_credit_stall_latch_scout
  port [:perf_iu5_cpl_credit_stall_latch, :dout] => :perf_iu5_cpl_credit_stall_l2

  instance :perf_iu5_gpr_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_gpr_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_gpr_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_gpr_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_gpr_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_gpr_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_gpr_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_gpr_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_gpr_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_gpr_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_gpr_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_gpr_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_gpr_credit_stall_latch, :mpw2_b]
  port :perf_iu5_gpr_credit_stall_latch_scin => [:perf_iu5_gpr_credit_stall_latch, :scin]
  port :perf_iu5_gpr_credit_stall_d => [:perf_iu5_gpr_credit_stall_latch, :din]
  port [:perf_iu5_gpr_credit_stall_latch, :scout] => :perf_iu5_gpr_credit_stall_latch_scout
  port [:perf_iu5_gpr_credit_stall_latch, :dout] => :perf_iu5_gpr_credit_stall_l2

  instance :perf_iu5_cr_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_cr_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_cr_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_cr_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_cr_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_cr_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_cr_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_cr_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_cr_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_cr_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_cr_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_cr_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_cr_credit_stall_latch, :mpw2_b]
  port :perf_iu5_cr_credit_stall_latch_scin => [:perf_iu5_cr_credit_stall_latch, :scin]
  port :perf_iu5_cr_credit_stall_d => [:perf_iu5_cr_credit_stall_latch, :din]
  port [:perf_iu5_cr_credit_stall_latch, :scout] => :perf_iu5_cr_credit_stall_latch_scout
  port [:perf_iu5_cr_credit_stall_latch, :dout] => :perf_iu5_cr_credit_stall_l2

  instance :perf_iu5_lr_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_lr_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_lr_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_lr_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_lr_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_lr_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_lr_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_lr_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_lr_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_lr_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_lr_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_lr_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_lr_credit_stall_latch, :mpw2_b]
  port :perf_iu5_lr_credit_stall_latch_scin => [:perf_iu5_lr_credit_stall_latch, :scin]
  port :perf_iu5_lr_credit_stall_d => [:perf_iu5_lr_credit_stall_latch, :din]
  port [:perf_iu5_lr_credit_stall_latch, :scout] => :perf_iu5_lr_credit_stall_latch_scout
  port [:perf_iu5_lr_credit_stall_latch, :dout] => :perf_iu5_lr_credit_stall_l2

  instance :perf_iu5_ctr_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_ctr_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_ctr_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_ctr_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_ctr_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_ctr_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_ctr_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_ctr_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_ctr_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_ctr_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_ctr_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_ctr_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_ctr_credit_stall_latch, :mpw2_b]
  port :perf_iu5_ctr_credit_stall_latch_scin => [:perf_iu5_ctr_credit_stall_latch, :scin]
  port :perf_iu5_ctr_credit_stall_d => [:perf_iu5_ctr_credit_stall_latch, :din]
  port [:perf_iu5_ctr_credit_stall_latch, :scout] => :perf_iu5_ctr_credit_stall_latch_scout
  port [:perf_iu5_ctr_credit_stall_latch, :dout] => :perf_iu5_ctr_credit_stall_l2

  instance :perf_iu5_xer_credit_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_xer_credit_stall_latch, :vd]
  port :gnd => [:perf_iu5_xer_credit_stall_latch, :gd]
  port :clk => [:perf_iu5_xer_credit_stall_latch, :clk]
  port :rst => [:perf_iu5_xer_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_xer_credit_stall_latch, :act]
  port :force_t => [:perf_iu5_xer_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_xer_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_xer_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_xer_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_xer_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_xer_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_xer_credit_stall_latch, :mpw2_b]
  port :perf_iu5_xer_credit_stall_latch_scin => [:perf_iu5_xer_credit_stall_latch, :scin]
  port :perf_iu5_xer_credit_stall_d => [:perf_iu5_xer_credit_stall_latch, :din]
  port [:perf_iu5_xer_credit_stall_latch, :scout] => :perf_iu5_xer_credit_stall_latch_scout
  port [:perf_iu5_xer_credit_stall_latch, :dout] => :perf_iu5_xer_credit_stall_l2

  instance :perf_iu5_br_hold_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_br_hold_stall_latch, :vd]
  port :gnd => [:perf_iu5_br_hold_stall_latch, :gd]
  port :clk => [:perf_iu5_br_hold_stall_latch, :clk]
  port :rst => [:perf_iu5_br_hold_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_br_hold_stall_latch, :act]
  port :force_t => [:perf_iu5_br_hold_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_br_hold_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_br_hold_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_br_hold_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_br_hold_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_br_hold_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_br_hold_stall_latch, :mpw2_b]
  port :perf_iu5_br_hold_stall_latch_scin => [:perf_iu5_br_hold_stall_latch, :scin]
  port :perf_iu5_br_hold_stall_d => [:perf_iu5_br_hold_stall_latch, :din]
  port [:perf_iu5_br_hold_stall_latch, :scout] => :perf_iu5_br_hold_stall_latch_scout
  port [:perf_iu5_br_hold_stall_latch, :dout] => :perf_iu5_br_hold_stall_l2

  instance :perf_iu5_axu_hold_stall_latch, TriRlmlatchP
  port :vdd => [:perf_iu5_axu_hold_stall_latch, :vd]
  port :gnd => [:perf_iu5_axu_hold_stall_latch, :gd]
  port :clk => [:perf_iu5_axu_hold_stall_latch, :clk]
  port :rst => [:perf_iu5_axu_hold_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu5_axu_hold_stall_latch, :act]
  port :force_t => [:perf_iu5_axu_hold_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu5_axu_hold_stall_latch, :thold_b]
  port :d_mode => [:perf_iu5_axu_hold_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu5_axu_hold_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu5_axu_hold_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu5_axu_hold_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu5_axu_hold_stall_latch, :mpw2_b]
  port :perf_iu5_axu_hold_stall_latch_scin => [:perf_iu5_axu_hold_stall_latch, :scin]
  port :perf_iu5_axu_hold_stall_d => [:perf_iu5_axu_hold_stall_latch, :din]
  port [:perf_iu5_axu_hold_stall_latch, :scout] => :perf_iu5_axu_hold_stall_latch_scout
  port [:perf_iu5_axu_hold_stall_latch, :dout] => :perf_iu5_axu_hold_stall_l2

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    frn_fdis_iu6_i0_vld <= mux((fdis_frn_iu6_stall_l2[15] == lit(0, width: 1)), frn_fdis_iu6_i0_vld_l2, stall_frn_fdis_iu6_i0_vld_l2)
    frn_fdis_iu6_i0_itag <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_itag_l2, stall_frn_fdis_iu6_i0_itag_l2)
    frn_fdis_iu6_i0_ucode <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ucode_l2, stall_frn_fdis_iu6_i0_ucode_l2)
    frn_fdis_iu6_i0_ucode_cnt <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ucode_cnt_l2, stall_frn_fdis_iu6_i0_ucode_cnt_l2)
    frn_fdis_iu6_i0_2ucode <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_2ucode_l2, stall_frn_fdis_iu6_i0_2ucode_l2)
    frn_fdis_iu6_i0_fuse_nop <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_fuse_nop_l2, stall_frn_fdis_iu6_i0_fuse_nop_l2)
    frn_fdis_iu6_i0_rte_lq <= mux((fdis_frn_iu6_stall_l2[13] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_lq_l2, stall_frn_fdis_iu6_i0_rte_lq_l2)
    frn_fdis_iu6_i0_rte_sq <= mux((fdis_frn_iu6_stall_l2[11] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_sq_l2, stall_frn_fdis_iu6_i0_rte_sq_l2)
    frn_fdis_iu6_i0_rte_fx0 <= mux((fdis_frn_iu6_stall_l2[9] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_fx0_l2, stall_frn_fdis_iu6_i0_rte_fx0_l2)
    frn_fdis_iu6_i0_rte_fx1 <= mux((fdis_frn_iu6_stall_l2[7] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_fx1_l2, stall_frn_fdis_iu6_i0_rte_fx1_l2)
    frn_fdis_iu6_i0_rte_axu0 <= mux((fdis_frn_iu6_stall_l2[5] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_axu0_l2, stall_frn_fdis_iu6_i0_rte_axu0_l2)
    frn_fdis_iu6_i0_rte_axu1 <= mux((fdis_frn_iu6_stall_l2[3] == lit(0, width: 1)), frn_fdis_iu6_i0_rte_axu1_l2, stall_frn_fdis_iu6_i0_rte_axu1_l2)
    frn_fdis_iu6_i0_valop <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_valop_l2, stall_frn_fdis_iu6_i0_valop_l2)
    frn_fdis_iu6_i0_ord <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ord_l2, stall_frn_fdis_iu6_i0_ord_l2)
    frn_fdis_iu6_i0_cord <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_cord_l2, stall_frn_fdis_iu6_i0_cord_l2)
    frn_fdis_iu6_i0_error <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_error_l2, stall_frn_fdis_iu6_i0_error_l2)
    frn_fdis_iu6_i0_btb_entry <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_btb_entry_l2, stall_frn_fdis_iu6_i0_btb_entry_l2)
    frn_fdis_iu6_i0_btb_hist <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_btb_hist_l2, stall_frn_fdis_iu6_i0_btb_hist_l2)
    frn_fdis_iu6_i0_bta_val <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bta_val_l2, stall_frn_fdis_iu6_i0_bta_val_l2)
    frn_fdis_iu6_i0_fusion <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_fusion_l2, stall_frn_fdis_iu6_i0_fusion_l2)
    frn_fdis_iu6_i0_spec <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_spec_l2, stall_frn_fdis_iu6_i0_spec_l2)
    frn_fdis_iu6_i0_type_fp <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_type_fp_l2, stall_frn_fdis_iu6_i0_type_fp_l2)
    frn_fdis_iu6_i0_type_ap <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_type_ap_l2, stall_frn_fdis_iu6_i0_type_ap_l2)
    frn_fdis_iu6_i0_type_spv <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_type_spv_l2, stall_frn_fdis_iu6_i0_type_spv_l2)
    frn_fdis_iu6_i0_type_st <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_type_st_l2, stall_frn_fdis_iu6_i0_type_st_l2)
    frn_fdis_iu6_i0_async_block <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_async_block_l2, stall_frn_fdis_iu6_i0_async_block_l2)
    frn_fdis_iu6_i0_np1_flush <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_np1_flush_l2, stall_frn_fdis_iu6_i0_np1_flush_l2)
    frn_fdis_iu6_i0_core_block <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_core_block_l2, stall_frn_fdis_iu6_i0_core_block_l2)
    frn_fdis_iu6_i0_isram <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_isram_l2, stall_frn_fdis_iu6_i0_isram_l2)
    frn_fdis_iu6_i0_isload <= mux((fdis_frn_iu6_stall_l2[1] == lit(0, width: 1)), frn_fdis_iu6_i0_isload_l2, stall_frn_fdis_iu6_i0_isload_l2)
    frn_fdis_iu6_i0_isstore <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_isstore_l2, stall_frn_fdis_iu6_i0_isstore_l2)
    frn_fdis_iu6_i0_instr <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_instr_l2, stall_frn_fdis_iu6_i0_instr_l2)
    frn_fdis_iu6_i0_ifar <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ifar_l2, stall_frn_fdis_iu6_i0_ifar_l2)
    frn_fdis_iu6_i0_bta <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bta_l2, stall_frn_fdis_iu6_i0_bta_l2)
    frn_fdis_iu6_i0_br_pred <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_br_pred_l2, stall_frn_fdis_iu6_i0_br_pred_l2)
    frn_fdis_iu6_i0_bh_update <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bh_update_l2, stall_frn_fdis_iu6_i0_bh_update_l2)
    frn_fdis_iu6_i0_bh0_hist <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bh0_hist_l2, stall_frn_fdis_iu6_i0_bh0_hist_l2)
    frn_fdis_iu6_i0_bh1_hist <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bh1_hist_l2, stall_frn_fdis_iu6_i0_bh1_hist_l2)
    frn_fdis_iu6_i0_bh2_hist <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_bh2_hist_l2, stall_frn_fdis_iu6_i0_bh2_hist_l2)
    frn_fdis_iu6_i0_gshare <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_gshare_l2, stall_frn_fdis_iu6_i0_gshare_l2)
    frn_fdis_iu6_i0_ls_ptr <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ls_ptr_l2, stall_frn_fdis_iu6_i0_ls_ptr_l2)
    frn_fdis_iu6_i0_match <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_match_l2, stall_frn_fdis_iu6_i0_match_l2)
    frn_fdis_iu6_i0_ilat <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_ilat_l2, stall_frn_fdis_iu6_i0_ilat_l2)
    frn_fdis_iu6_i0_t1_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t1_v_l2, stall_frn_fdis_iu6_i0_t1_v_l2)
    frn_fdis_iu6_i0_t1_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t1_t_l2, stall_frn_fdis_iu6_i0_t1_t_l2)
    frn_fdis_iu6_i0_t1_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t1_a_l2, stall_frn_fdis_iu6_i0_t1_a_l2)
    frn_fdis_iu6_i0_t1_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t1_p_l2, stall_frn_fdis_iu6_i0_t1_p_l2)
    frn_fdis_iu6_i0_t2_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t2_v_l2, stall_frn_fdis_iu6_i0_t2_v_l2)
    frn_fdis_iu6_i0_t2_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t2_a_l2, stall_frn_fdis_iu6_i0_t2_a_l2)
    frn_fdis_iu6_i0_t2_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t2_p_l2, stall_frn_fdis_iu6_i0_t2_p_l2)
    frn_fdis_iu6_i0_t2_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t2_t_l2, stall_frn_fdis_iu6_i0_t2_t_l2)
    frn_fdis_iu6_i0_t3_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t3_v_l2, stall_frn_fdis_iu6_i0_t3_v_l2)
    frn_fdis_iu6_i0_t3_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t3_a_l2, stall_frn_fdis_iu6_i0_t3_a_l2)
    frn_fdis_iu6_i0_t3_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t3_p_l2, stall_frn_fdis_iu6_i0_t3_p_l2)
    frn_fdis_iu6_i0_t3_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_t3_t_l2, stall_frn_fdis_iu6_i0_t3_t_l2)
    frn_fdis_iu6_i0_s1_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s1_v_l2, stall_frn_fdis_iu6_i0_s1_v_l2)
    frn_fdis_iu6_i0_s1_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s1_a_l2, stall_frn_fdis_iu6_i0_s1_a_l2)
    frn_fdis_iu6_i0_s1_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s1_p_l2, stall_frn_fdis_iu6_i0_s1_p_l2)
    frn_fdis_iu6_i0_s1_itag <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s1_itag_l2, stall_frn_fdis_iu6_i0_s1_itag_l2)
    frn_fdis_iu6_i0_s1_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s1_t_l2, stall_frn_fdis_iu6_i0_s1_t_l2)
    frn_fdis_iu6_i0_s2_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s2_v_l2, stall_frn_fdis_iu6_i0_s2_v_l2)
    frn_fdis_iu6_i0_s2_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s2_a_l2, stall_frn_fdis_iu6_i0_s2_a_l2)
    frn_fdis_iu6_i0_s2_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s2_p_l2, stall_frn_fdis_iu6_i0_s2_p_l2)
    frn_fdis_iu6_i0_s2_itag <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s2_itag_l2, stall_frn_fdis_iu6_i0_s2_itag_l2)
    frn_fdis_iu6_i0_s2_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s2_t_l2, stall_frn_fdis_iu6_i0_s2_t_l2)
    frn_fdis_iu6_i0_s3_v <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s3_v_l2, stall_frn_fdis_iu6_i0_s3_v_l2)
    frn_fdis_iu6_i0_s3_a <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s3_a_l2, stall_frn_fdis_iu6_i0_s3_a_l2)
    frn_fdis_iu6_i0_s3_p <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s3_p_l2, stall_frn_fdis_iu6_i0_s3_p_l2)
    frn_fdis_iu6_i0_s3_itag <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s3_itag_l2, stall_frn_fdis_iu6_i0_s3_itag_l2)
    frn_fdis_iu6_i0_s3_t <= mux((fdis_frn_iu6_stall_l2[17] == lit(0, width: 1)), frn_fdis_iu6_i0_s3_t_l2, stall_frn_fdis_iu6_i0_s3_t_l2)
    frn_fdis_iu6_i1_vld <= mux((fdis_frn_iu6_stall_l2[14] == lit(0, width: 1)), frn_fdis_iu6_i1_vld_l2, stall_frn_fdis_iu6_i1_vld_l2)
    frn_fdis_iu6_i1_itag <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_itag_l2, stall_frn_fdis_iu6_i1_itag_l2)
    frn_fdis_iu6_i1_ucode <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ucode_l2, stall_frn_fdis_iu6_i1_ucode_l2)
    frn_fdis_iu6_i1_ucode_cnt <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ucode_cnt_l2, stall_frn_fdis_iu6_i1_ucode_cnt_l2)
    frn_fdis_iu6_i1_fuse_nop <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_fuse_nop_l2, stall_frn_fdis_iu6_i1_fuse_nop_l2)
    frn_fdis_iu6_i1_rte_lq <= mux((fdis_frn_iu6_stall_l2[12] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_lq_l2, stall_frn_fdis_iu6_i1_rte_lq_l2)
    frn_fdis_iu6_i1_rte_sq <= mux((fdis_frn_iu6_stall_l2[10] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_sq_l2, stall_frn_fdis_iu6_i1_rte_sq_l2)
    frn_fdis_iu6_i1_rte_fx0 <= mux((fdis_frn_iu6_stall_l2[8] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_fx0_l2, stall_frn_fdis_iu6_i1_rte_fx0_l2)
    frn_fdis_iu6_i1_rte_fx1 <= mux((fdis_frn_iu6_stall_l2[6] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_fx1_l2, stall_frn_fdis_iu6_i1_rte_fx1_l2)
    frn_fdis_iu6_i1_rte_axu0 <= mux((fdis_frn_iu6_stall_l2[4] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_axu0_l2, stall_frn_fdis_iu6_i1_rte_axu0_l2)
    frn_fdis_iu6_i1_rte_axu1 <= mux((fdis_frn_iu6_stall_l2[2] == lit(0, width: 1)), frn_fdis_iu6_i1_rte_axu1_l2, stall_frn_fdis_iu6_i1_rte_axu1_l2)
    frn_fdis_iu6_i1_valop <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_valop_l2, stall_frn_fdis_iu6_i1_valop_l2)
    frn_fdis_iu6_i1_ord <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ord_l2, stall_frn_fdis_iu6_i1_ord_l2)
    frn_fdis_iu6_i1_cord <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_cord_l2, stall_frn_fdis_iu6_i1_cord_l2)
    frn_fdis_iu6_i1_error <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_error_l2, stall_frn_fdis_iu6_i1_error_l2)
    frn_fdis_iu6_i1_btb_entry <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_btb_entry_l2, stall_frn_fdis_iu6_i1_btb_entry_l2)
    frn_fdis_iu6_i1_btb_hist <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_btb_hist_l2, stall_frn_fdis_iu6_i1_btb_hist_l2)
    frn_fdis_iu6_i1_bta_val <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bta_val_l2, stall_frn_fdis_iu6_i1_bta_val_l2)
    frn_fdis_iu6_i1_fusion <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_fusion_l2, stall_frn_fdis_iu6_i1_fusion_l2)
    frn_fdis_iu6_i1_spec <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_spec_l2, stall_frn_fdis_iu6_i1_spec_l2)
    frn_fdis_iu6_i1_type_fp <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_type_fp_l2, stall_frn_fdis_iu6_i1_type_fp_l2)
    frn_fdis_iu6_i1_type_ap <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_type_ap_l2, stall_frn_fdis_iu6_i1_type_ap_l2)
    frn_fdis_iu6_i1_type_spv <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_type_spv_l2, stall_frn_fdis_iu6_i1_type_spv_l2)
    frn_fdis_iu6_i1_type_st <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_type_st_l2, stall_frn_fdis_iu6_i1_type_st_l2)
    frn_fdis_iu6_i1_async_block <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_async_block_l2, stall_frn_fdis_iu6_i1_async_block_l2)
    frn_fdis_iu6_i1_np1_flush <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_np1_flush_l2, stall_frn_fdis_iu6_i1_np1_flush_l2)
    frn_fdis_iu6_i1_core_block <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_core_block_l2, stall_frn_fdis_iu6_i1_core_block_l2)
    frn_fdis_iu6_i1_isram <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_isram_l2, stall_frn_fdis_iu6_i1_isram_l2)
    frn_fdis_iu6_i1_isload <= mux((fdis_frn_iu6_stall_l2[0] == lit(0, width: 1)), frn_fdis_iu6_i1_isload_l2, stall_frn_fdis_iu6_i1_isload_l2)
    frn_fdis_iu6_i1_isstore <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_isstore_l2, stall_frn_fdis_iu6_i1_isstore_l2)
    frn_fdis_iu6_i1_instr <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_instr_l2, stall_frn_fdis_iu6_i1_instr_l2)
    frn_fdis_iu6_i1_ifar <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ifar_l2, stall_frn_fdis_iu6_i1_ifar_l2)
    frn_fdis_iu6_i1_bta <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bta_l2, stall_frn_fdis_iu6_i1_bta_l2)
    frn_fdis_iu6_i1_br_pred <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_br_pred_l2, stall_frn_fdis_iu6_i1_br_pred_l2)
    frn_fdis_iu6_i1_bh_update <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bh_update_l2, stall_frn_fdis_iu6_i1_bh_update_l2)
    frn_fdis_iu6_i1_bh0_hist <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bh0_hist_l2, stall_frn_fdis_iu6_i1_bh0_hist_l2)
    frn_fdis_iu6_i1_bh1_hist <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bh1_hist_l2, stall_frn_fdis_iu6_i1_bh1_hist_l2)
    frn_fdis_iu6_i1_bh2_hist <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_bh2_hist_l2, stall_frn_fdis_iu6_i1_bh2_hist_l2)
    frn_fdis_iu6_i1_gshare <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_gshare_l2, stall_frn_fdis_iu6_i1_gshare_l2)
    frn_fdis_iu6_i1_ls_ptr <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ls_ptr_l2, stall_frn_fdis_iu6_i1_ls_ptr_l2)
    frn_fdis_iu6_i1_match <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_match_l2, stall_frn_fdis_iu6_i1_match_l2)
    frn_fdis_iu6_i1_ilat <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_ilat_l2, stall_frn_fdis_iu6_i1_ilat_l2)
    frn_fdis_iu6_i1_t1_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t1_v_l2, stall_frn_fdis_iu6_i1_t1_v_l2)
    frn_fdis_iu6_i1_t1_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t1_t_l2, stall_frn_fdis_iu6_i1_t1_t_l2)
    frn_fdis_iu6_i1_t1_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t1_a_l2, stall_frn_fdis_iu6_i1_t1_a_l2)
    frn_fdis_iu6_i1_t1_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t1_p_l2, stall_frn_fdis_iu6_i1_t1_p_l2)
    frn_fdis_iu6_i1_t2_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t2_v_l2, stall_frn_fdis_iu6_i1_t2_v_l2)
    frn_fdis_iu6_i1_t2_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t2_a_l2, stall_frn_fdis_iu6_i1_t2_a_l2)
    frn_fdis_iu6_i1_t2_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t2_p_l2, stall_frn_fdis_iu6_i1_t2_p_l2)
    frn_fdis_iu6_i1_t2_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t2_t_l2, stall_frn_fdis_iu6_i1_t2_t_l2)
    frn_fdis_iu6_i1_t3_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t3_v_l2, stall_frn_fdis_iu6_i1_t3_v_l2)
    frn_fdis_iu6_i1_t3_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t3_a_l2, stall_frn_fdis_iu6_i1_t3_a_l2)
    frn_fdis_iu6_i1_t3_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t3_p_l2, stall_frn_fdis_iu6_i1_t3_p_l2)
    frn_fdis_iu6_i1_t3_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_t3_t_l2, stall_frn_fdis_iu6_i1_t3_t_l2)
    frn_fdis_iu6_i1_s1_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_v_l2, stall_frn_fdis_iu6_i1_s1_v_l2)
    frn_fdis_iu6_i1_s1_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_a_l2, stall_frn_fdis_iu6_i1_s1_a_l2)
    frn_fdis_iu6_i1_s1_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_p_l2, stall_frn_fdis_iu6_i1_s1_p_l2)
    frn_fdis_iu6_i1_s1_itag <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_itag_l2, stall_frn_fdis_iu6_i1_s1_itag_l2)
    frn_fdis_iu6_i1_s1_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_t_l2, stall_frn_fdis_iu6_i1_s1_t_l2)
    frn_fdis_iu6_i1_s1_dep_hit <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s1_dep_hit_l2, stall_frn_fdis_iu6_i1_s1_dep_hit_l2)
    frn_fdis_iu6_i1_s2_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_v_l2, stall_frn_fdis_iu6_i1_s2_v_l2)
    frn_fdis_iu6_i1_s2_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_a_l2, stall_frn_fdis_iu6_i1_s2_a_l2)
    frn_fdis_iu6_i1_s2_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_p_l2, stall_frn_fdis_iu6_i1_s2_p_l2)
    frn_fdis_iu6_i1_s2_itag <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_itag_l2, stall_frn_fdis_iu6_i1_s2_itag_l2)
    frn_fdis_iu6_i1_s2_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_t_l2, stall_frn_fdis_iu6_i1_s2_t_l2)
    frn_fdis_iu6_i1_s2_dep_hit <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s2_dep_hit_l2, stall_frn_fdis_iu6_i1_s2_dep_hit_l2)
    frn_fdis_iu6_i1_s3_v <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_v_l2, stall_frn_fdis_iu6_i1_s3_v_l2)
    frn_fdis_iu6_i1_s3_a <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_a_l2, stall_frn_fdis_iu6_i1_s3_a_l2)
    frn_fdis_iu6_i1_s3_p <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_p_l2, stall_frn_fdis_iu6_i1_s3_p_l2)
    frn_fdis_iu6_i1_s3_itag <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_itag_l2, stall_frn_fdis_iu6_i1_s3_itag_l2)
    frn_fdis_iu6_i1_s3_t <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_t_l2, stall_frn_fdis_iu6_i1_s3_t_l2)
    frn_fdis_iu6_i1_s3_dep_hit <= mux((fdis_frn_iu6_stall_l2[16] == lit(0, width: 1)), frn_fdis_iu6_i1_s3_dep_hit_l2, stall_frn_fdis_iu6_i1_s3_dep_hit_l2)
    fdis_frn_iu6_stall_d <= (((frn_fdis_iu6_i0_vld_l2 | fdis_frn_iu6_stall_l2[18]) & fdis_frn_iu6_stall) & (~cp_flush_l2)).replicate(19)
    fdis_frn_iu6_stall_dly <= (fdis_frn_iu6_stall_l2[18] & frn_fdis_iu6_i0_vld_l2)
    stall_frn_fdis_iu6_i0_act <= (~fdis_frn_iu6_stall_l2[18])
    stall_frn_fdis_iu6_i0_vld_d <= frn_fdis_iu6_i0_vld_l2
    stall_frn_fdis_iu6_i0_itag_d <= frn_fdis_iu6_i0_itag_l2
    stall_frn_fdis_iu6_i0_ucode_d <= frn_fdis_iu6_i0_ucode_l2
    stall_frn_fdis_iu6_i0_ucode_cnt_d <= frn_fdis_iu6_i0_ucode_cnt_l2
    stall_frn_fdis_iu6_i0_2ucode_d <= frn_fdis_iu6_i0_2ucode_l2
    stall_frn_fdis_iu6_i0_fuse_nop_d <= frn_fdis_iu6_i0_fuse_nop_l2
    stall_frn_fdis_iu6_i0_rte_lq_d <= frn_fdis_iu6_i0_rte_lq_l2
    stall_frn_fdis_iu6_i0_rte_sq_d <= frn_fdis_iu6_i0_rte_sq_l2
    stall_frn_fdis_iu6_i0_rte_fx0_d <= frn_fdis_iu6_i0_rte_fx0_l2
    stall_frn_fdis_iu6_i0_rte_fx1_d <= frn_fdis_iu6_i0_rte_fx1_l2
    stall_frn_fdis_iu6_i0_rte_axu0_d <= frn_fdis_iu6_i0_rte_axu0_l2
    stall_frn_fdis_iu6_i0_rte_axu1_d <= frn_fdis_iu6_i0_rte_axu1_l2
    stall_frn_fdis_iu6_i0_valop_d <= frn_fdis_iu6_i0_valop_l2
    stall_frn_fdis_iu6_i0_ord_d <= frn_fdis_iu6_i0_ord_l2
    stall_frn_fdis_iu6_i0_cord_d <= frn_fdis_iu6_i0_cord_l2
    stall_frn_fdis_iu6_i0_error_d <= frn_fdis_iu6_i0_error_l2
    stall_frn_fdis_iu6_i0_btb_entry_d <= frn_fdis_iu6_i0_btb_entry_l2
    stall_frn_fdis_iu6_i0_btb_hist_d <= frn_fdis_iu6_i0_btb_hist_l2
    stall_frn_fdis_iu6_i0_bta_val_d <= frn_fdis_iu6_i0_bta_val_l2
    stall_frn_fdis_iu6_i0_fusion_d <= frn_fdis_iu6_i0_fusion_l2
    stall_frn_fdis_iu6_i0_spec_d <= frn_fdis_iu6_i0_spec_l2
    stall_frn_fdis_iu6_i0_type_fp_d <= frn_fdis_iu6_i0_type_fp_l2
    stall_frn_fdis_iu6_i0_type_ap_d <= frn_fdis_iu6_i0_type_ap_l2
    stall_frn_fdis_iu6_i0_type_spv_d <= frn_fdis_iu6_i0_type_spv_l2
    stall_frn_fdis_iu6_i0_type_st_d <= frn_fdis_iu6_i0_type_st_l2
    stall_frn_fdis_iu6_i0_async_block_d <= frn_fdis_iu6_i0_async_block_l2
    stall_frn_fdis_iu6_i0_np1_flush_d <= frn_fdis_iu6_i0_np1_flush_l2
    stall_frn_fdis_iu6_i0_core_block_d <= frn_fdis_iu6_i0_core_block_l2
    stall_frn_fdis_iu6_i0_isram_d <= frn_fdis_iu6_i0_isram_l2
    stall_frn_fdis_iu6_i0_isload_d <= frn_fdis_iu6_i0_isload_l2
    stall_frn_fdis_iu6_i0_isstore_d <= frn_fdis_iu6_i0_isstore_l2
    stall_frn_fdis_iu6_i0_instr_d <= frn_fdis_iu6_i0_instr_l2
    stall_frn_fdis_iu6_i0_ifar_d <= frn_fdis_iu6_i0_ifar_l2
    stall_frn_fdis_iu6_i0_bta_d <= frn_fdis_iu6_i0_bta_l2
    stall_frn_fdis_iu6_i0_br_pred_d <= frn_fdis_iu6_i0_br_pred_l2
    stall_frn_fdis_iu6_i0_bh_update_d <= frn_fdis_iu6_i0_bh_update_l2
    stall_frn_fdis_iu6_i0_bh0_hist_d <= frn_fdis_iu6_i0_bh0_hist_l2
    stall_frn_fdis_iu6_i0_bh1_hist_d <= frn_fdis_iu6_i0_bh1_hist_l2
    stall_frn_fdis_iu6_i0_bh2_hist_d <= frn_fdis_iu6_i0_bh2_hist_l2
    stall_frn_fdis_iu6_i0_gshare_d <= frn_fdis_iu6_i0_gshare_l2
    stall_frn_fdis_iu6_i0_ls_ptr_d <= frn_fdis_iu6_i0_ls_ptr_l2
    stall_frn_fdis_iu6_i0_match_d <= frn_fdis_iu6_i0_match_l2
    stall_frn_fdis_iu6_i0_ilat_d <= frn_fdis_iu6_i0_ilat_l2
    stall_frn_fdis_iu6_i0_t1_v_d <= frn_fdis_iu6_i0_t1_v_l2
    stall_frn_fdis_iu6_i0_t1_t_d <= frn_fdis_iu6_i0_t1_t_l2
    stall_frn_fdis_iu6_i0_t1_a_d <= frn_fdis_iu6_i0_t1_a_l2
    stall_frn_fdis_iu6_i0_t1_p_d <= frn_fdis_iu6_i0_t1_p_l2
    stall_frn_fdis_iu6_i0_t2_v_d <= frn_fdis_iu6_i0_t2_v_l2
    stall_frn_fdis_iu6_i0_t2_a_d <= frn_fdis_iu6_i0_t2_a_l2
    stall_frn_fdis_iu6_i0_t2_p_d <= frn_fdis_iu6_i0_t2_p_l2
    stall_frn_fdis_iu6_i0_t2_t_d <= frn_fdis_iu6_i0_t2_t_l2
    stall_frn_fdis_iu6_i0_t3_v_d <= frn_fdis_iu6_i0_t3_v_l2
    stall_frn_fdis_iu6_i0_t3_a_d <= frn_fdis_iu6_i0_t3_a_l2
    stall_frn_fdis_iu6_i0_t3_p_d <= frn_fdis_iu6_i0_t3_p_l2
    stall_frn_fdis_iu6_i0_t3_t_d <= frn_fdis_iu6_i0_t3_t_l2
    stall_frn_fdis_iu6_i0_s1_v_d <= frn_fdis_iu6_i0_s1_v_l2
    stall_frn_fdis_iu6_i0_s1_a_d <= frn_fdis_iu6_i0_s1_a_l2
    stall_frn_fdis_iu6_i0_s1_p_d <= frn_fdis_iu6_i0_s1_p_l2
    stall_frn_fdis_iu6_i0_s1_itag_d <= frn_fdis_iu6_i0_s1_itag_l2
    stall_frn_fdis_iu6_i0_s1_t_d <= frn_fdis_iu6_i0_s1_t_l2
    stall_frn_fdis_iu6_i0_s2_v_d <= frn_fdis_iu6_i0_s2_v_l2
    stall_frn_fdis_iu6_i0_s2_a_d <= frn_fdis_iu6_i0_s2_a_l2
    stall_frn_fdis_iu6_i0_s2_p_d <= frn_fdis_iu6_i0_s2_p_l2
    stall_frn_fdis_iu6_i0_s2_itag_d <= frn_fdis_iu6_i0_s2_itag_l2
    stall_frn_fdis_iu6_i0_s2_t_d <= frn_fdis_iu6_i0_s2_t_l2
    stall_frn_fdis_iu6_i0_s3_v_d <= frn_fdis_iu6_i0_s3_v_l2
    stall_frn_fdis_iu6_i0_s3_a_d <= frn_fdis_iu6_i0_s3_a_l2
    stall_frn_fdis_iu6_i0_s3_p_d <= frn_fdis_iu6_i0_s3_p_l2
    stall_frn_fdis_iu6_i0_s3_itag_d <= frn_fdis_iu6_i0_s3_itag_l2
    stall_frn_fdis_iu6_i0_s3_t_d <= frn_fdis_iu6_i0_s3_t_l2
    stall_frn_fdis_iu6_i1_act <= (~fdis_frn_iu6_stall_l2[18])
    stall_frn_fdis_iu6_i1_vld_d <= frn_fdis_iu6_i1_vld_l2
    stall_frn_fdis_iu6_i1_itag_d <= frn_fdis_iu6_i1_itag_l2
    stall_frn_fdis_iu6_i1_ucode_d <= frn_fdis_iu6_i1_ucode_l2
    stall_frn_fdis_iu6_i1_ucode_cnt_d <= frn_fdis_iu6_i1_ucode_cnt_l2
    stall_frn_fdis_iu6_i1_fuse_nop_d <= frn_fdis_iu6_i1_fuse_nop_l2
    stall_frn_fdis_iu6_i1_rte_lq_d <= frn_fdis_iu6_i1_rte_lq_l2
    stall_frn_fdis_iu6_i1_rte_sq_d <= frn_fdis_iu6_i1_rte_sq_l2
    stall_frn_fdis_iu6_i1_rte_fx0_d <= frn_fdis_iu6_i1_rte_fx0_l2
    stall_frn_fdis_iu6_i1_rte_fx1_d <= frn_fdis_iu6_i1_rte_fx1_l2
    stall_frn_fdis_iu6_i1_rte_axu0_d <= frn_fdis_iu6_i1_rte_axu0_l2
    stall_frn_fdis_iu6_i1_rte_axu1_d <= frn_fdis_iu6_i1_rte_axu1_l2
    stall_frn_fdis_iu6_i1_valop_d <= frn_fdis_iu6_i1_valop_l2
    stall_frn_fdis_iu6_i1_ord_d <= frn_fdis_iu6_i1_ord_l2
    stall_frn_fdis_iu6_i1_cord_d <= frn_fdis_iu6_i1_cord_l2
    stall_frn_fdis_iu6_i1_error_d <= frn_fdis_iu6_i1_error_l2
    stall_frn_fdis_iu6_i1_btb_entry_d <= frn_fdis_iu6_i1_btb_entry_l2
    stall_frn_fdis_iu6_i1_btb_hist_d <= frn_fdis_iu6_i1_btb_hist_l2
    stall_frn_fdis_iu6_i1_bta_val_d <= frn_fdis_iu6_i1_bta_val_l2
    stall_frn_fdis_iu6_i1_fusion_d <= frn_fdis_iu6_i1_fusion_l2
    stall_frn_fdis_iu6_i1_spec_d <= frn_fdis_iu6_i1_spec_l2
    stall_frn_fdis_iu6_i1_type_fp_d <= frn_fdis_iu6_i1_type_fp_l2
    stall_frn_fdis_iu6_i1_type_ap_d <= frn_fdis_iu6_i1_type_ap_l2
    stall_frn_fdis_iu6_i1_type_spv_d <= frn_fdis_iu6_i1_type_spv_l2
    stall_frn_fdis_iu6_i1_type_st_d <= frn_fdis_iu6_i1_type_st_l2
    stall_frn_fdis_iu6_i1_async_block_d <= frn_fdis_iu6_i1_async_block_l2
    stall_frn_fdis_iu6_i1_np1_flush_d <= frn_fdis_iu6_i1_np1_flush_l2
    stall_frn_fdis_iu6_i1_core_block_d <= frn_fdis_iu6_i1_core_block_l2
    stall_frn_fdis_iu6_i1_isram_d <= frn_fdis_iu6_i1_isram_l2
    stall_frn_fdis_iu6_i1_isload_d <= frn_fdis_iu6_i1_isload_l2
    stall_frn_fdis_iu6_i1_isstore_d <= frn_fdis_iu6_i1_isstore_l2
    stall_frn_fdis_iu6_i1_instr_d <= frn_fdis_iu6_i1_instr_l2
    stall_frn_fdis_iu6_i1_ifar_d <= frn_fdis_iu6_i1_ifar_l2
    stall_frn_fdis_iu6_i1_bta_d <= frn_fdis_iu6_i1_bta_l2
    stall_frn_fdis_iu6_i1_br_pred_d <= frn_fdis_iu6_i1_br_pred_l2
    stall_frn_fdis_iu6_i1_bh_update_d <= frn_fdis_iu6_i1_bh_update_l2
    stall_frn_fdis_iu6_i1_bh0_hist_d <= frn_fdis_iu6_i1_bh0_hist_l2
    stall_frn_fdis_iu6_i1_bh1_hist_d <= frn_fdis_iu6_i1_bh1_hist_l2
    stall_frn_fdis_iu6_i1_bh2_hist_d <= frn_fdis_iu6_i1_bh2_hist_l2
    stall_frn_fdis_iu6_i1_gshare_d <= frn_fdis_iu6_i1_gshare_l2
    stall_frn_fdis_iu6_i1_ls_ptr_d <= frn_fdis_iu6_i1_ls_ptr_l2
    stall_frn_fdis_iu6_i1_match_d <= frn_fdis_iu6_i1_match_l2
    stall_frn_fdis_iu6_i1_ilat_d <= frn_fdis_iu6_i1_ilat_l2
    stall_frn_fdis_iu6_i1_t1_v_d <= frn_fdis_iu6_i1_t1_v_l2
    stall_frn_fdis_iu6_i1_t1_t_d <= frn_fdis_iu6_i1_t1_t_l2
    stall_frn_fdis_iu6_i1_t1_a_d <= frn_fdis_iu6_i1_t1_a_l2
    stall_frn_fdis_iu6_i1_t1_p_d <= frn_fdis_iu6_i1_t1_p_l2
    stall_frn_fdis_iu6_i1_t2_v_d <= frn_fdis_iu6_i1_t2_v_l2
    stall_frn_fdis_iu6_i1_t2_a_d <= frn_fdis_iu6_i1_t2_a_l2
    stall_frn_fdis_iu6_i1_t2_p_d <= frn_fdis_iu6_i1_t2_p_l2
    stall_frn_fdis_iu6_i1_t2_t_d <= frn_fdis_iu6_i1_t2_t_l2
    stall_frn_fdis_iu6_i1_t3_v_d <= frn_fdis_iu6_i1_t3_v_l2
    stall_frn_fdis_iu6_i1_t3_a_d <= frn_fdis_iu6_i1_t3_a_l2
    stall_frn_fdis_iu6_i1_t3_p_d <= frn_fdis_iu6_i1_t3_p_l2
    stall_frn_fdis_iu6_i1_t3_t_d <= frn_fdis_iu6_i1_t3_t_l2
    stall_frn_fdis_iu6_i1_s1_v_d <= frn_fdis_iu6_i1_s1_v_l2
    stall_frn_fdis_iu6_i1_s1_a_d <= frn_fdis_iu6_i1_s1_a_l2
    stall_frn_fdis_iu6_i1_s1_p_d <= frn_fdis_iu6_i1_s1_p_l2
    stall_frn_fdis_iu6_i1_s1_itag_d <= frn_fdis_iu6_i1_s1_itag_l2
    stall_frn_fdis_iu6_i1_s1_t_d <= frn_fdis_iu6_i1_s1_t_l2
    stall_frn_fdis_iu6_i1_s1_dep_hit_d <= frn_fdis_iu6_i1_s1_dep_hit_l2
    stall_frn_fdis_iu6_i1_s2_v_d <= frn_fdis_iu6_i1_s2_v_l2
    stall_frn_fdis_iu6_i1_s2_a_d <= frn_fdis_iu6_i1_s2_a_l2
    stall_frn_fdis_iu6_i1_s2_p_d <= frn_fdis_iu6_i1_s2_p_l2
    stall_frn_fdis_iu6_i1_s2_itag_d <= frn_fdis_iu6_i1_s2_itag_l2
    stall_frn_fdis_iu6_i1_s2_t_d <= frn_fdis_iu6_i1_s2_t_l2
    stall_frn_fdis_iu6_i1_s2_dep_hit_d <= frn_fdis_iu6_i1_s2_dep_hit_l2
    stall_frn_fdis_iu6_i1_s3_v_d <= frn_fdis_iu6_i1_s3_v_l2
    stall_frn_fdis_iu6_i1_s3_a_d <= frn_fdis_iu6_i1_s3_a_l2
    stall_frn_fdis_iu6_i1_s3_p_d <= frn_fdis_iu6_i1_s3_p_l2
    stall_frn_fdis_iu6_i1_s3_itag_d <= frn_fdis_iu6_i1_s3_itag_l2
    stall_frn_fdis_iu6_i1_s3_t_d <= frn_fdis_iu6_i1_s3_t_l2
    stall_frn_fdis_iu6_i1_s3_dep_hit_d <= frn_fdis_iu6_i1_s3_dep_hit_l2
    inc_0 <= (fdec_frn_iu5_i0_vld & send_instructions)
    inc_1 <= (fdec_frn_iu5_i1_vld & send_instructions)
    next_itag_0_d <= mux((cp_flush_l2 == lit(1, width: 1)), cp_rn_i0_itag, i0_itag_next)
    next_itag_1_d <= mux((cp_flush_l2 == lit(1, width: 1)), cp_rn_i1_itag, i1_itag_next)
    cp_flush_d <= cp_flush
    cp_flush_into_uc_d <= cp_flush_into_uc
    _br_iu_hold_d_1 = (((br_iu_redirect | br_iu_hold_l2) | (send_instructions & fdec_frn_iu5_i0_np1_flush)) | ((send_instructions & fdec_frn_iu5_i1_vld) & fdec_frn_iu5_i1_np1_flush))
    br_iu_hold_d <= (_br_iu_hold_d_1 & (~cp_flush_l2))
    _gpr_send_cnt_2 = (((fdec_frn_iu5_i0_t1_v & (~fdec_frn_iu5_i0_t1_t[2])) & (~fdec_frn_iu5_i0_t1_t[1])) & (~fdec_frn_iu5_i0_t1_t[0]))
    _gpr_send_cnt_3 = (((fdec_frn_iu5_i1_t1_v & (~fdec_frn_iu5_i1_t1_t[2])) & (~fdec_frn_iu5_i1_t1_t[1])) & (~fdec_frn_iu5_i1_t1_t[0]))
    gpr_send_cnt <= cat(_gpr_send_cnt_2, _gpr_send_cnt_3)
    _cr_send_cnt_4 = (((fdec_frn_iu5_i0_t3_v & (~fdec_frn_iu5_i0_t3_t[2])) & (~fdec_frn_iu5_i0_t3_t[1])) & fdec_frn_iu5_i0_t3_t[0])
    _cr_send_cnt_5 = (((fdec_frn_iu5_i0_t1_v & (~fdec_frn_iu5_i0_t1_t[2])) & (~fdec_frn_iu5_i0_t1_t[1])) & fdec_frn_iu5_i0_t1_t[0])
    _cr_send_cnt_6 = (((fdec_frn_iu5_i1_t3_v & (~fdec_frn_iu5_i1_t3_t[2])) & (~fdec_frn_iu5_i1_t3_t[1])) & fdec_frn_iu5_i1_t3_t[0])
    _cr_send_cnt_7 = (((fdec_frn_iu5_i1_t1_v & (~fdec_frn_iu5_i1_t1_t[2])) & (~fdec_frn_iu5_i1_t1_t[1])) & fdec_frn_iu5_i1_t1_t[0])
    cr_send_cnt <= cat((_cr_send_cnt_4 | _cr_send_cnt_5), (_cr_send_cnt_6 | _cr_send_cnt_7))
    cr_send_t1_cnt <= cat(_cr_send_cnt_5, _cr_send_cnt_7)
    cr_send_t3_cnt <= cat(_cr_send_cnt_4, _cr_send_cnt_6)
    _lr_send_cnt_8 = (((fdec_frn_iu5_i0_t3_v & (~fdec_frn_iu5_i0_t3_t[2])) & fdec_frn_iu5_i0_t3_t[1]) & (~fdec_frn_iu5_i0_t3_t[0]))
    _lr_send_cnt_9 = (((fdec_frn_iu5_i1_t3_v & (~fdec_frn_iu5_i1_t3_t[2])) & fdec_frn_iu5_i1_t3_t[1]) & (~fdec_frn_iu5_i1_t3_t[0]))
    lr_send_cnt <= cat(_lr_send_cnt_8, _lr_send_cnt_9)
    _ctr_send_cnt_10 = (((fdec_frn_iu5_i0_t2_v & (~fdec_frn_iu5_i0_t2_t[2])) & fdec_frn_iu5_i0_t2_t[1]) & fdec_frn_iu5_i0_t2_t[0])
    _ctr_send_cnt_11 = (((fdec_frn_iu5_i1_t2_v & (~fdec_frn_iu5_i1_t2_t[2])) & fdec_frn_iu5_i1_t2_t[1]) & fdec_frn_iu5_i1_t2_t[0])
    ctr_send_cnt <= cat(_ctr_send_cnt_10, _ctr_send_cnt_11)
    _xer_send_cnt_12 = (((fdec_frn_iu5_i0_t2_v & fdec_frn_iu5_i0_t2_t[2]) & (~fdec_frn_iu5_i0_t2_t[1])) & (~fdec_frn_iu5_i0_t2_t[0]))
    _xer_send_cnt_13 = (((fdec_frn_iu5_i1_t2_v & fdec_frn_iu5_i1_t2_t[2]) & (~fdec_frn_iu5_i1_t2_t[1])) & (~fdec_frn_iu5_i1_t2_t[0]))
    xer_send_cnt <= cat(_xer_send_cnt_12, _xer_send_cnt_13)
    ucode_send_cnt <= cat(fdec_frn_iu5_i0_ucode[1], fdec_frn_iu5_i1_ucode[1])
    cp_credit_cnt_mux <= ((high_pri_mask_l2.replicate(6).resize(7) & cp_high_credit_cnt_l2) | ((~high_pri_mask_l2).replicate(6).resize(7) & cp_med_credit_cnt_l2))
    _cpl_credit_ok_14 = (((~fdec_frn_iu5_i0_vld) & (~fdec_frn_iu5_i1_vld)) | ((fdec_frn_iu5_i0_vld ^ fdec_frn_iu5_i1_vld) & reduce_or(cp_credit_cnt_mux)))
    cpl_credit_ok <= (_cpl_credit_ok_14 | reduce_or(cp_credit_cnt_mux[6..1]))
    _gpr_send_ok_15 = (((~gpr_send_cnt[1]) & (~gpr_send_cnt[0])) | ((gpr_send_cnt[1] ^ gpr_send_cnt[0]) & next_gpr_0_v))
    gpr_send_ok <= (_gpr_send_ok_15 | (next_gpr_0_v & next_gpr_1_v))
    cr_send_ok <= ((((~cr_send_cnt[1]) & (~cr_send_cnt[0])) | ((cr_send_cnt[1] ^ cr_send_cnt[0]) & next_cr_0_v)) | (next_cr_0_v & next_cr_1_v))
    lr_send_ok <= ((((~lr_send_cnt[1]) & (~lr_send_cnt[0])) | ((lr_send_cnt[1] ^ lr_send_cnt[0]) & next_lr_0_v)) | (next_lr_0_v & next_lr_1_v))
    _ctr_send_ok_16 = (((~ctr_send_cnt[1]) & (~ctr_send_cnt[0])) | ((ctr_send_cnt[1] ^ ctr_send_cnt[0]) & next_ctr_0_v))
    ctr_send_ok <= (_ctr_send_ok_16 | (next_ctr_0_v & next_ctr_1_v))
    _xer_send_ok_17 = (((~xer_send_cnt[1]) & (~xer_send_cnt[0])) | ((xer_send_cnt[1] ^ xer_send_cnt[0]) & next_xer_0_v))
    xer_send_ok <= (_xer_send_ok_17 | (next_xer_0_v & next_xer_1_v))
    _cp_empty_ok_18 = ((fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_core_block) | (fdec_frn_iu5_i1_vld & fdec_frn_iu5_i1_core_block))
    _cp_empty_ok_19 = ((~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_core_block)) & (~(fdec_frn_iu5_i1_vld & fdec_frn_iu5_i1_core_block)))
    cp_empty_ok <= ((_cp_empty_ok_18 & cp_rn_empty_l2) | _cp_empty_ok_19)
    _send_instructions_20 = ((((((cpl_credit_ok & gpr_send_ok) & cr_send_ok) & lr_send_ok) & ctr_send_ok) & xer_send_ok) & cp_empty_ok)
    _send_instructions_21 = (((_send_instructions_20 & au_iu_iu5_axu0_send_ok) & au_iu_iu5_axu1_send_ok) & fdec_frn_iu5_i0_vld)
    send_instructions <= (_send_instructions_21 & (~hold_instructions_l2))
    hold_instructions_d <= (((fdis_frn_iu6_stall_d[18] & frn_fdis_iu6_i0_vld_d) | br_iu_hold_d) | cp_flush_d)
    iu_au_iu5_send_ok <= (_send_instructions_20 & (~fdis_frn_iu6_stall_dly))
    iu_au_iu5_next_itag_i0 <= next_itag_0_l2
    iu_au_iu5_next_itag_i1 <= next_itag_1_l2
    high_cnt_plus2_temp <= (cp_high_credit_cnt_l2 + lit(2, width: 7)).resize(7)
    high_cnt_plus2 <= mux((high_cnt_plus2_temp > spr_cpcr3_cp_cnt), spr_cpcr3_cp_cnt, high_cnt_plus2_temp)
    high_cnt_plus1_temp <= (cp_high_credit_cnt_l2 + lit(1, width: 7)).resize(7)
    high_cnt_plus1 <= mux((high_cnt_plus1_temp > spr_cpcr3_cp_cnt), spr_cpcr3_cp_cnt, high_cnt_plus1_temp)
    high_cnt_minus1_temp <= (cp_high_credit_cnt_l2 - lit(1, width: 7))
    high_cnt_minus1 <= mux((high_cnt_minus1_temp[6] == lit(1, width: 1)), lit(0, width: 7), high_cnt_minus1_temp)
    high_cnt_minus2_temp <= (cp_high_credit_cnt_l2 - lit(2, width: 7))
    high_cnt_minus2 <= mux((high_cnt_minus2_temp[6] == lit(1, width: 1)), lit(0, width: 7), high_cnt_minus2_temp)
    med_cnt_plus2_temp <= (cp_med_credit_cnt_l2 + lit(2, width: 7)).resize(7)
    med_cnt_plus2 <= mux((med_cnt_plus2_temp > spr_cpcr5_cp_cnt), spr_cpcr5_cp_cnt, med_cnt_plus2_temp)
    med_cnt_plus1_temp <= (cp_med_credit_cnt_l2 + lit(1, width: 7)).resize(7)
    med_cnt_plus1 <= mux((med_cnt_plus1_temp > spr_cpcr5_cp_cnt), spr_cpcr5_cp_cnt, med_cnt_plus1_temp)
    med_cnt_minus1_temp <= (cp_med_credit_cnt_l2 - lit(1, width: 7))
    med_cnt_minus1 <= mux((med_cnt_minus1_temp[6] == lit(1, width: 1)), lit(0, width: 7), med_cnt_minus1_temp)
    med_cnt_minus2_temp <= (cp_med_credit_cnt_l2 - lit(2, width: 7))
    med_cnt_minus2 <= mux((med_cnt_minus2_temp[6] == lit(1, width: 1)), lit(0, width: 7), med_cnt_minus2_temp)
    _cp_high_credit_cnt_d_22 = mux((spr_single_issue == lit(1, width: 1)), lit(2, width: 7), mux((spr_cpcr_we == lit(1, width: 1)), (spr_cpcr3_cp_cnt - lit(1, width: 7)), spr_cpcr3_cp_cnt))
    _cp_high_credit_cnt_d_23 = mux(((cp_rn_i0_v == lit(1, width: 1)) & (cp_rn_i1_v == lit(1, width: 1))), high_cnt_plus2, cp_high_credit_cnt_l2)
    _cp_high_credit_cnt_d_24 = mux(((cp_rn_i0_v == lit(1, width: 1)) ^ (cp_rn_i1_v == lit(1, width: 1))), high_cnt_plus1, _cp_high_credit_cnt_d_23)
    _cp_high_credit_cnt_d_25 = ((fdec_frn_iu5_i1_vld == lit(1, width: 1)) & ((cp_rn_i0_v == lit(1, width: 1)) ^ (cp_rn_i1_v == lit(1, width: 1))))
    _cp_high_credit_cnt_d_26 = ((fdec_frn_iu5_i1_vld == lit(0, width: 1)) & ((cp_rn_i0_v == lit(1, width: 1)) & (cp_rn_i1_v == lit(1, width: 1))))
    _cp_high_credit_cnt_d_27 = mux(((cp_rn_i0_v == lit(0, width: 1)) & (cp_rn_i1_v == lit(0, width: 1))), mux((fdec_frn_iu5_i1_vld == lit(1, width: 1)), high_cnt_minus2, high_cnt_minus1), cp_high_credit_cnt_l2)
    _cp_high_credit_cnt_d_28 = mux(_cp_high_credit_cnt_d_25, high_cnt_minus1, mux(_cp_high_credit_cnt_d_26, high_cnt_plus1, _cp_high_credit_cnt_d_27))
    _cp_high_credit_cnt_d_29 = case_expr(send_instructions, {
      0 => _cp_high_credit_cnt_d_24,
      1 => _cp_high_credit_cnt_d_28
    }, default: cp_high_credit_cnt_l2, width: 7)
    cp_high_credit_cnt_d <= mux(((spr_cpcr_we == lit(1, width: 1)) | (cp_flush_l2 == lit(1, width: 1))), _cp_high_credit_cnt_d_22, _cp_high_credit_cnt_d_29)
    _cp_med_credit_cnt_d_30 = mux((spr_single_issue == lit(1, width: 1)), lit(2, width: 7), mux((spr_cpcr_we == lit(1, width: 1)), (spr_cpcr5_cp_cnt - lit(1, width: 7)), spr_cpcr5_cp_cnt))
    _cp_med_credit_cnt_d_31 = mux(((cp_rn_i0_v == lit(1, width: 1)) & (cp_rn_i1_v == lit(1, width: 1))), med_cnt_plus2, cp_med_credit_cnt_l2)
    _cp_med_credit_cnt_d_32 = mux(((cp_rn_i0_v == lit(1, width: 1)) ^ (cp_rn_i1_v == lit(1, width: 1))), med_cnt_plus1, _cp_med_credit_cnt_d_31)
    _cp_med_credit_cnt_d_33 = mux(((cp_rn_i0_v == lit(0, width: 1)) & (cp_rn_i1_v == lit(0, width: 1))), mux((fdec_frn_iu5_i1_vld == lit(1, width: 1)), med_cnt_minus2, med_cnt_minus1), cp_med_credit_cnt_l2)
    _cp_med_credit_cnt_d_34 = mux(_cp_high_credit_cnt_d_25, med_cnt_minus1, mux(_cp_high_credit_cnt_d_26, med_cnt_plus1, _cp_med_credit_cnt_d_33))
    _cp_med_credit_cnt_d_35 = case_expr(send_instructions, {
      0 => _cp_med_credit_cnt_d_32,
      1 => _cp_med_credit_cnt_d_34
    }, default: cp_med_credit_cnt_l2, width: 7)
    cp_med_credit_cnt_d <= mux(((spr_cpcr_we == lit(1, width: 1)) | (cp_flush_l2 == lit(1, width: 1))), _cp_med_credit_cnt_d_30, _cp_med_credit_cnt_d_35)
    _ucode_cnt_d_36 = ((send_instructions == lit(1, width: 1)) & ((ucode_send_cnt[1] == lit(1, width: 1)) | (ucode_send_cnt[0] == lit(1, width: 1))))
    _ucode_cnt_d_37 = mux(((cp_flush_l2 == lit(1, width: 1)) & (cp_flush_into_uc_l2 == lit(1, width: 1))), ucode_cnt_save_l2, mux(_ucode_cnt_d_36, (ucode_cnt_l2 + lit(1, width: 3)).resize(3), ucode_cnt_l2))
    ucode_cnt_d <= mux(((cp_flush_l2 == lit(1, width: 1)) & (cp_flush_into_uc_l2 == lit(0, width: 1))), (ucode_cnt_save_l2 - lit(1, width: 3)), _ucode_cnt_d_37)
    ucode_cnt_save_d <= mux((cp_rn_uc_credit_free == lit(1, width: 1)), (ucode_cnt_save_l2 + lit(1, width: 3)).resize(3), ucode_cnt_save_l2)
    ucode_cnt_i0 <= mux((ucode_send_cnt[1] == lit(1, width: 1)), (ucode_cnt_l2 + lit(1, width: 3)).resize(3), ucode_cnt_l2)
    ucode_cnt_i1 <= mux((ucode_send_cnt[0] == lit(1, width: 1)), (ucode_cnt_l2 + lit(1, width: 3)).resize(3), ucode_cnt_l2)
    frn_fdec_iu5_stall <= ((((~_send_instructions_20) | br_iu_hold_l2) | au_iu_iu5_stall) | (fdec_frn_iu5_i0_vld & fdis_frn_iu6_stall_dly))
    frn_fdis_iu6_i0_act <= (fdec_frn_iu5_i0_vld & (~fdis_frn_iu6_stall_dly))
    frn_fdis_iu6_i0_vld_d <= (((send_instructions & fdec_frn_iu5_i0_vld) | (frn_fdis_iu6_i0_vld_l2 & fdis_frn_iu6_stall_dly)) & (~cp_flush_l2))
    frn_fdis_iu6_i0_itag_d <= next_itag_0_l2
    frn_fdis_iu6_i0_ucode_d <= fdec_frn_iu5_i0_ucode
    frn_fdis_iu6_i0_ucode_cnt_d <= ucode_cnt_i0
    frn_fdis_iu6_i0_2ucode_d <= fdec_frn_iu5_i0_2ucode
    frn_fdis_iu6_i0_fuse_nop_d <= fdec_frn_iu5_i0_fuse_nop
    frn_fdis_iu6_i0_rte_fx0_d <= fdec_frn_iu5_i0_rte_fx0
    frn_fdis_iu6_i0_rte_fx1_d <= fdec_frn_iu5_i0_rte_fx1
    frn_fdis_iu6_i0_rte_lq_d <= fdec_frn_iu5_i0_rte_lq
    frn_fdis_iu6_i0_rte_sq_d <= fdec_frn_iu5_i0_rte_sq
    frn_fdis_iu6_i0_rte_axu0_d <= fdec_frn_iu5_i0_rte_axu0
    frn_fdis_iu6_i0_rte_axu1_d <= fdec_frn_iu5_i0_rte_axu1
    frn_fdis_iu6_i0_valop_d <= fdec_frn_iu5_i0_valop
    frn_fdis_iu6_i0_ord_d <= fdec_frn_iu5_i0_ord
    frn_fdis_iu6_i0_cord_d <= fdec_frn_iu5_i0_cord
    frn_fdis_iu6_i0_error_d <= fdec_frn_iu5_i0_error
    frn_fdis_iu6_i0_btb_entry_d <= fdec_frn_iu5_i0_btb_entry
    frn_fdis_iu6_i0_btb_hist_d <= fdec_frn_iu5_i0_btb_hist
    frn_fdis_iu6_i0_bta_val_d <= fdec_frn_iu5_i0_bta_val
    frn_fdis_iu6_i0_fusion_d <= fdec_frn_iu5_i0_fusion
    frn_fdis_iu6_i0_spec_d <= fdec_frn_iu5_i0_spec
    frn_fdis_iu6_i0_type_fp_d <= fdec_frn_iu5_i0_type_fp
    frn_fdis_iu6_i0_type_ap_d <= fdec_frn_iu5_i0_type_ap
    frn_fdis_iu6_i0_type_spv_d <= fdec_frn_iu5_i0_type_spv
    frn_fdis_iu6_i0_type_st_d <= fdec_frn_iu5_i0_type_st
    frn_fdis_iu6_i0_async_block_d <= fdec_frn_iu5_i0_async_block
    frn_fdis_iu6_i0_np1_flush_d <= fdec_frn_iu5_i0_np1_flush
    frn_fdis_iu6_i0_core_block_d <= fdec_frn_iu5_i0_core_block
    frn_fdis_iu6_i0_isram_d <= fdec_frn_iu5_i0_isram
    frn_fdis_iu6_i0_isload_d <= (fdec_frn_iu5_i0_rte_lq & fdec_frn_iu5_i0_isload)
    frn_fdis_iu6_i0_isstore_d <= (fdec_frn_iu5_i0_rte_sq & fdec_frn_iu5_i0_isstore)
    frn_fdis_iu6_i0_instr_d <= fdec_frn_iu5_i0_instr
    frn_fdis_iu6_i0_ifar_d <= fdec_frn_iu5_i0_ifar
    frn_fdis_iu6_i0_bta_d <= fdec_frn_iu5_i0_bta
    frn_fdis_iu6_i0_br_pred_d <= fdec_frn_iu5_i0_br_pred
    frn_fdis_iu6_i0_bh_update_d <= fdec_frn_iu5_i0_bh_update
    frn_fdis_iu6_i0_bh0_hist_d <= fdec_frn_iu5_i0_bh0_hist
    frn_fdis_iu6_i0_bh1_hist_d <= fdec_frn_iu5_i0_bh1_hist
    frn_fdis_iu6_i0_bh2_hist_d <= fdec_frn_iu5_i0_bh2_hist
    frn_fdis_iu6_i0_gshare_d <= fdec_frn_iu5_i0_gshare
    frn_fdis_iu6_i0_ls_ptr_d <= fdec_frn_iu5_i0_ls_ptr
    frn_fdis_iu6_i0_match_d <= fdec_frn_iu5_i0_match
    frn_fdis_iu6_i0_ilat_d <= fdec_frn_iu5_i0_ilat
    frn_fdis_iu6_i0_t1_v_d <= (fdec_frn_iu5_i0_t1_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_t1_t_d <= fdec_frn_iu5_i0_t1_t
    frn_fdis_iu6_i0_t1_a_d <= fdec_frn_iu5_i0_t1_a
    _frn_fdis_iu6_i0_t1_p_d_38 = (((fdec_frn_iu5_i0_t1_t == lit(0, width: 3)).replicate(6) & next_gpr_0) | ((fdec_frn_iu5_i0_t1_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1), next_cr_0)))
    _frn_fdis_iu6_i0_t1_p_d_39 = (_frn_fdis_iu6_i0_t1_p_d_38 | ((fdec_frn_iu5_i0_t1_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i0_t1_p))
    frn_fdis_iu6_i0_t1_p_d <= (_frn_fdis_iu6_i0_t1_p_d_39 | ((fdec_frn_iu5_i0_t1_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i0_t1_p))
    frn_fdis_iu6_i0_t2_v_d <= (fdec_frn_iu5_i0_t2_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_t2_a_d <= fdec_frn_iu5_i0_t2_a
    _frn_fdis_iu6_i0_t2_p_d_40 = ((fdec_frn_iu5_i0_t2_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), next_ctr_0))
    _frn_fdis_iu6_i0_t2_p_d_41 = ((fdec_frn_iu5_i0_t2_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), next_xer_0))
    _frn_fdis_iu6_i0_t2_p_d_42 = ((_frn_fdis_iu6_i0_t2_p_d_40 | _frn_fdis_iu6_i0_t2_p_d_41) | ((fdec_frn_iu5_i0_t2_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i0_t2_p))
    frn_fdis_iu6_i0_t2_p_d <= (_frn_fdis_iu6_i0_t2_p_d_42 | ((fdec_frn_iu5_i0_t2_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i0_t2_p))
    frn_fdis_iu6_i0_t2_t_d <= fdec_frn_iu5_i0_t2_t
    frn_fdis_iu6_i0_t3_v_d <= (fdec_frn_iu5_i0_t3_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_t3_a_d <= fdec_frn_iu5_i0_t3_a
    _frn_fdis_iu6_i0_t3_p_d_43 = ((fdec_frn_iu5_i0_t3_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), next_lr_0))
    frn_fdis_iu6_i0_t3_p_d <= (_frn_fdis_iu6_i0_t3_p_d_43 | ((fdec_frn_iu5_i0_t3_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1), next_cr_0)))
    frn_fdis_iu6_i0_t3_t_d <= fdec_frn_iu5_i0_t3_t
    frn_fdis_iu6_i0_s1_v_d <= (fdec_frn_iu5_i0_s1_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_s1_a_d <= fdec_frn_iu5_i0_s1_a
    _frn_fdis_iu6_i0_s1_p_d_44 = ((fdec_frn_iu5_i0_s1_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i0_src1_p))
    _frn_fdis_iu6_i0_s1_p_d_45 = (((fdec_frn_iu5_i0_s1_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i0_src1_p) | _frn_fdis_iu6_i0_s1_p_d_44)
    _frn_fdis_iu6_i0_s1_p_d_46 = ((fdec_frn_iu5_i0_s1_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i0_src1_p))
    _frn_fdis_iu6_i0_s1_p_d_47 = ((fdec_frn_iu5_i0_s1_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i0_src1_p))
    _frn_fdis_iu6_i0_s1_p_d_48 = ((fdec_frn_iu5_i0_s1_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i0_src1_p))
    _frn_fdis_iu6_i0_s1_p_d_49 = (((_frn_fdis_iu6_i0_s1_p_d_45 | _frn_fdis_iu6_i0_s1_p_d_46) | _frn_fdis_iu6_i0_s1_p_d_47) | _frn_fdis_iu6_i0_s1_p_d_48)
    _frn_fdis_iu6_i0_s1_p_d_50 = (_frn_fdis_iu6_i0_s1_p_d_49 | ((fdec_frn_iu5_i0_s1_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i0_s1_p))
    frn_fdis_iu6_i0_s1_p_d <= (_frn_fdis_iu6_i0_s1_p_d_50 | ((fdec_frn_iu5_i0_s1_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i0_s1_p))
    _frn_fdis_iu6_i0_s1_itag_d_51 = (((fdec_frn_iu5_i0_s1_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i0_src1_itag) | ((fdec_frn_iu5_i0_s1_t == lit(1, width: 3)).replicate(7) & cr_iu5_i0_src1_itag))
    _frn_fdis_iu6_i0_s1_itag_d_52 = (_frn_fdis_iu6_i0_s1_itag_d_51 | ((fdec_frn_iu5_i0_s1_t == lit(2, width: 3)).replicate(7) & lr_iu5_i0_src1_itag))
    _frn_fdis_iu6_i0_s1_itag_d_53 = (_frn_fdis_iu6_i0_s1_itag_d_52 | ((fdec_frn_iu5_i0_s1_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i0_src1_itag))
    _frn_fdis_iu6_i0_s1_itag_d_54 = (_frn_fdis_iu6_i0_s1_itag_d_53 | ((fdec_frn_iu5_i0_s1_t == lit(4, width: 3)).replicate(7) & xer_iu5_i0_src1_itag))
    _frn_fdis_iu6_i0_s1_itag_d_55 = (_frn_fdis_iu6_i0_s1_itag_d_54 | ((fdec_frn_iu5_i0_s1_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i0_s1_itag))
    frn_fdis_iu6_i0_s1_itag_d <= (_frn_fdis_iu6_i0_s1_itag_d_55 | ((fdec_frn_iu5_i0_s1_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i0_s1_itag))
    frn_fdis_iu6_i0_s1_t_d <= fdec_frn_iu5_i0_s1_t
    frn_fdis_iu6_i0_s2_v_d <= (fdec_frn_iu5_i0_s2_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_s2_a_d <= fdec_frn_iu5_i0_s2_a
    _frn_fdis_iu6_i0_s2_p_d_56 = ((fdec_frn_iu5_i0_s2_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i0_src2_p))
    _frn_fdis_iu6_i0_s2_p_d_57 = (((fdec_frn_iu5_i0_s2_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i0_src2_p) | _frn_fdis_iu6_i0_s2_p_d_56)
    _frn_fdis_iu6_i0_s2_p_d_58 = ((fdec_frn_iu5_i0_s2_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i0_src2_p))
    _frn_fdis_iu6_i0_s2_p_d_59 = ((fdec_frn_iu5_i0_s2_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i0_src2_p))
    _frn_fdis_iu6_i0_s2_p_d_60 = ((fdec_frn_iu5_i0_s2_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i0_src2_p))
    _frn_fdis_iu6_i0_s2_p_d_61 = (((_frn_fdis_iu6_i0_s2_p_d_57 | _frn_fdis_iu6_i0_s2_p_d_58) | _frn_fdis_iu6_i0_s2_p_d_59) | _frn_fdis_iu6_i0_s2_p_d_60)
    _frn_fdis_iu6_i0_s2_p_d_62 = (_frn_fdis_iu6_i0_s2_p_d_61 | ((fdec_frn_iu5_i0_s2_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i0_s2_p))
    frn_fdis_iu6_i0_s2_p_d <= (_frn_fdis_iu6_i0_s2_p_d_62 | ((fdec_frn_iu5_i0_s2_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i0_s2_p))
    _frn_fdis_iu6_i0_s2_itag_d_63 = (((fdec_frn_iu5_i0_s2_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i0_src2_itag) | ((fdec_frn_iu5_i0_s2_t == lit(1, width: 3)).replicate(7) & cr_iu5_i0_src2_itag))
    _frn_fdis_iu6_i0_s2_itag_d_64 = (_frn_fdis_iu6_i0_s2_itag_d_63 | ((fdec_frn_iu5_i0_s2_t == lit(2, width: 3)).replicate(7) & lr_iu5_i0_src2_itag))
    _frn_fdis_iu6_i0_s2_itag_d_65 = (_frn_fdis_iu6_i0_s2_itag_d_64 | ((fdec_frn_iu5_i0_s2_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i0_src2_itag))
    _frn_fdis_iu6_i0_s2_itag_d_66 = (_frn_fdis_iu6_i0_s2_itag_d_65 | ((fdec_frn_iu5_i0_s2_t == lit(4, width: 3)).replicate(7) & xer_iu5_i0_src2_itag))
    _frn_fdis_iu6_i0_s2_itag_d_67 = (_frn_fdis_iu6_i0_s2_itag_d_66 | ((fdec_frn_iu5_i0_s2_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i0_s2_itag))
    frn_fdis_iu6_i0_s2_itag_d <= (_frn_fdis_iu6_i0_s2_itag_d_67 | ((fdec_frn_iu5_i0_s2_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i0_s2_itag))
    frn_fdis_iu6_i0_s2_t_d <= fdec_frn_iu5_i0_s2_t
    frn_fdis_iu6_i0_s3_v_d <= (fdec_frn_iu5_i0_s3_v & (send_instructions & fdec_frn_iu5_i0_vld))
    frn_fdis_iu6_i0_s3_a_d <= fdec_frn_iu5_i0_s3_a
    _frn_fdis_iu6_i0_s3_p_d_68 = ((fdec_frn_iu5_i0_s3_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i0_src3_p))
    _frn_fdis_iu6_i0_s3_p_d_69 = (((fdec_frn_iu5_i0_s3_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i0_src3_p) | _frn_fdis_iu6_i0_s3_p_d_68)
    _frn_fdis_iu6_i0_s3_p_d_70 = ((fdec_frn_iu5_i0_s3_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i0_src3_p))
    _frn_fdis_iu6_i0_s3_p_d_71 = ((fdec_frn_iu5_i0_s3_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i0_src3_p))
    _frn_fdis_iu6_i0_s3_p_d_72 = ((fdec_frn_iu5_i0_s3_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i0_src3_p))
    _frn_fdis_iu6_i0_s3_p_d_73 = (((_frn_fdis_iu6_i0_s3_p_d_69 | _frn_fdis_iu6_i0_s3_p_d_70) | _frn_fdis_iu6_i0_s3_p_d_71) | _frn_fdis_iu6_i0_s3_p_d_72)
    _frn_fdis_iu6_i0_s3_p_d_74 = (_frn_fdis_iu6_i0_s3_p_d_73 | ((fdec_frn_iu5_i0_s3_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i0_s3_p))
    frn_fdis_iu6_i0_s3_p_d <= (_frn_fdis_iu6_i0_s3_p_d_74 | ((fdec_frn_iu5_i0_s3_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i0_s3_p))
    _frn_fdis_iu6_i0_s3_itag_d_75 = (((fdec_frn_iu5_i0_s3_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i0_src3_itag) | ((fdec_frn_iu5_i0_s3_t == lit(1, width: 3)).replicate(7) & cr_iu5_i0_src3_itag))
    _frn_fdis_iu6_i0_s3_itag_d_76 = (_frn_fdis_iu6_i0_s3_itag_d_75 | ((fdec_frn_iu5_i0_s3_t == lit(2, width: 3)).replicate(7) & lr_iu5_i0_src3_itag))
    _frn_fdis_iu6_i0_s3_itag_d_77 = (_frn_fdis_iu6_i0_s3_itag_d_76 | ((fdec_frn_iu5_i0_s3_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i0_src3_itag))
    _frn_fdis_iu6_i0_s3_itag_d_78 = (_frn_fdis_iu6_i0_s3_itag_d_77 | ((fdec_frn_iu5_i0_s3_t == lit(4, width: 3)).replicate(7) & xer_iu5_i0_src3_itag))
    _frn_fdis_iu6_i0_s3_itag_d_79 = (_frn_fdis_iu6_i0_s3_itag_d_78 | ((fdec_frn_iu5_i0_s3_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i0_s3_itag))
    frn_fdis_iu6_i0_s3_itag_d <= (_frn_fdis_iu6_i0_s3_itag_d_79 | ((fdec_frn_iu5_i0_s3_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i0_s3_itag))
    frn_fdis_iu6_i0_s3_t_d <= fdec_frn_iu5_i0_s3_t
    frn_fdis_iu6_i1_act <= (fdec_frn_iu5_i0_vld & (~fdis_frn_iu6_stall_dly))
    _frn_fdis_iu6_i1_vld_d_80 = ((send_instructions & fdec_frn_iu5_i1_vld) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_vld_d <= ((_frn_fdis_iu6_i1_vld_d_80 | (frn_fdis_iu6_i1_vld_l2 & fdis_frn_iu6_stall_dly)) & (~cp_flush_l2))
    frn_fdis_iu6_i1_itag_d <= next_itag_1_l2
    frn_fdis_iu6_i1_ucode_d <= fdec_frn_iu5_i1_ucode
    frn_fdis_iu6_i1_ucode_cnt_d <= ucode_cnt_i1
    frn_fdis_iu6_i1_fuse_nop_d <= fdec_frn_iu5_i1_fuse_nop
    frn_fdis_iu6_i1_rte_fx0_d <= ((fdec_frn_iu5_i1_rte_fx0 & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_rte_fx1_d <= ((fdec_frn_iu5_i1_rte_fx1 & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_rte_lq_d <= ((fdec_frn_iu5_i1_rte_lq & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_rte_sq_d <= ((fdec_frn_iu5_i1_rte_sq & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_rte_axu0_d <= ((fdec_frn_iu5_i1_rte_axu0 & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_rte_axu1_d <= ((fdec_frn_iu5_i1_rte_axu1 & (~spr_single_issue)) & (~(fdec_frn_iu5_i0_vld & fdec_frn_iu5_i0_np1_flush)))
    frn_fdis_iu6_i1_valop_d <= fdec_frn_iu5_i1_valop
    frn_fdis_iu6_i1_ord_d <= fdec_frn_iu5_i1_ord
    frn_fdis_iu6_i1_cord_d <= fdec_frn_iu5_i1_cord
    frn_fdis_iu6_i1_error_d <= fdec_frn_iu5_i1_error
    frn_fdis_iu6_i1_btb_entry_d <= fdec_frn_iu5_i1_btb_entry
    frn_fdis_iu6_i1_btb_hist_d <= fdec_frn_iu5_i1_btb_hist
    frn_fdis_iu6_i1_bta_val_d <= fdec_frn_iu5_i1_bta_val
    frn_fdis_iu6_i1_fusion_d <= fdec_frn_iu5_i1_fusion
    frn_fdis_iu6_i1_spec_d <= fdec_frn_iu5_i1_spec
    frn_fdis_iu6_i1_type_fp_d <= fdec_frn_iu5_i1_type_fp
    frn_fdis_iu6_i1_type_ap_d <= fdec_frn_iu5_i1_type_ap
    frn_fdis_iu6_i1_type_spv_d <= fdec_frn_iu5_i1_type_spv
    frn_fdis_iu6_i1_type_st_d <= fdec_frn_iu5_i1_type_st
    frn_fdis_iu6_i1_async_block_d <= fdec_frn_iu5_i1_async_block
    frn_fdis_iu6_i1_np1_flush_d <= fdec_frn_iu5_i1_np1_flush
    frn_fdis_iu6_i1_core_block_d <= fdec_frn_iu5_i1_core_block
    frn_fdis_iu6_i1_isram_d <= fdec_frn_iu5_i1_isram
    frn_fdis_iu6_i1_isload_d <= (fdec_frn_iu5_i1_rte_lq & fdec_frn_iu5_i1_isload)
    frn_fdis_iu6_i1_isstore_d <= (fdec_frn_iu5_i1_rte_sq & fdec_frn_iu5_i1_isstore)
    frn_fdis_iu6_i1_instr_d <= fdec_frn_iu5_i1_instr
    frn_fdis_iu6_i1_ifar_d <= fdec_frn_iu5_i1_ifar
    frn_fdis_iu6_i1_bta_d <= fdec_frn_iu5_i1_bta
    frn_fdis_iu6_i1_br_pred_d <= fdec_frn_iu5_i1_br_pred
    frn_fdis_iu6_i1_bh_update_d <= fdec_frn_iu5_i1_bh_update
    frn_fdis_iu6_i1_bh0_hist_d <= fdec_frn_iu5_i1_bh0_hist
    frn_fdis_iu6_i1_bh1_hist_d <= fdec_frn_iu5_i1_bh1_hist
    frn_fdis_iu6_i1_bh2_hist_d <= fdec_frn_iu5_i1_bh2_hist
    frn_fdis_iu6_i1_gshare_d <= fdec_frn_iu5_i1_gshare
    frn_fdis_iu6_i1_ls_ptr_d <= fdec_frn_iu5_i1_ls_ptr
    frn_fdis_iu6_i1_match_d <= fdec_frn_iu5_i1_match
    frn_fdis_iu6_i1_ilat_d <= fdec_frn_iu5_i1_ilat
    frn_fdis_iu6_i1_t1_v_d <= (fdec_frn_iu5_i1_t1_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_t1_t_d <= fdec_frn_iu5_i1_t1_t
    frn_fdis_iu6_i1_t1_a_d <= fdec_frn_iu5_i1_t1_a
    frn_fdis_iu6_i1_t2_v_d <= (fdec_frn_iu5_i1_t2_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_t2_a_d <= fdec_frn_iu5_i1_t2_a
    _frn_fdis_iu6_i1_t1_p_d_81 = (((fdec_frn_iu5_i0_t1_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t1_t == lit(0, width: 3))) & (fdec_frn_iu5_i1_t1_t == lit(0, width: 3)))
    _frn_fdis_iu6_i1_t1_p_d_82 = (((fdec_frn_iu5_i0_t1_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t1_t == lit(1, width: 3))) & (fdec_frn_iu5_i1_t1_t == lit(1, width: 3)))
    _frn_fdis_iu6_i1_t1_p_d_83 = (((fdec_frn_iu5_i0_t1_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t1_t == lit(7, width: 3))) & (fdec_frn_iu5_i1_t1_t == lit(7, width: 3)))
    _frn_fdis_iu6_i1_t1_p_d_84 = mux(((fdec_frn_iu5_i1_t1_t == lit(6, width: 3)) | (fdec_frn_iu5_i1_t1_t == lit(7, width: 3))), au_iu_iu5_i0_t1_p, fdec_frn_iu5_i1_t1_a)
    _frn_fdis_iu6_i1_t1_p_d_85 = mux((fdec_frn_iu5_i1_t1_t == lit(1, width: 3)), cat(lit(0, width: 1), next_cr_0), mux(_frn_fdis_iu6_i1_t1_p_d_83, au_iu_iu5_i1_t1_p, _frn_fdis_iu6_i1_t1_p_d_84))
    _frn_fdis_iu6_i1_t1_p_d_86 = mux((fdec_frn_iu5_i1_t1_t == lit(0, width: 3)), next_gpr_0, mux(_frn_fdis_iu6_i1_t1_p_d_82, cat(lit(0, width: 1), next_cr_1), _frn_fdis_iu6_i1_t1_p_d_85))
    frn_fdis_iu6_i1_t1_p_d <= mux(_frn_fdis_iu6_i1_t1_p_d_81, next_gpr_1, _frn_fdis_iu6_i1_t1_p_d_86)
    _frn_fdis_iu6_i1_t2_p_d_87 = (((fdec_frn_iu5_i0_t2_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t2_t == lit(3, width: 3))) & (fdec_frn_iu5_i1_t2_t == lit(3, width: 3)))
    _frn_fdis_iu6_i1_t2_p_d_88 = (((fdec_frn_iu5_i0_t2_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t2_t == lit(4, width: 3))) & (fdec_frn_iu5_i1_t2_t == lit(4, width: 3)))
    _frn_fdis_iu6_i1_t2_p_d_89 = (((fdec_frn_iu5_i0_t2_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t2_t == lit(6, width: 3))) & (fdec_frn_iu5_i1_t2_t == lit(6, width: 3)))
    _frn_fdis_iu6_i1_t2_p_d_90 = mux(_frn_fdis_iu6_i1_t2_p_d_89, au_iu_iu5_i1_t2_p, mux((fdec_frn_iu5_i1_t2_t == lit(6, width: 3)), au_iu_iu5_i0_t2_p, fdec_frn_iu5_i1_t2_a))
    _frn_fdis_iu6_i1_t2_p_d_91 = case_expr(fdec_frn_iu5_i1_t2_t, {
      3 => cat(lit(0, width: 3), next_ctr_0),
      4 => cat(lit(0, width: 2), next_xer_0)
    }, default: _frn_fdis_iu6_i1_t2_p_d_90, width: 6)
    frn_fdis_iu6_i1_t2_p_d <= mux(_frn_fdis_iu6_i1_t2_p_d_87, cat(lit(0, width: 3), next_ctr_1), mux(_frn_fdis_iu6_i1_t2_p_d_88, cat(lit(0, width: 2), next_xer_1), _frn_fdis_iu6_i1_t2_p_d_91))
    frn_fdis_iu6_i1_t2_t_d <= fdec_frn_iu5_i1_t2_t
    frn_fdis_iu6_i1_t3_v_d <= (fdec_frn_iu5_i1_t3_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_t3_a_d <= fdec_frn_iu5_i1_t3_a
    _frn_fdis_iu6_i1_t3_p_d_92 = (((fdec_frn_iu5_i0_t3_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t3_t == lit(2, width: 3))) & (fdec_frn_iu5_i1_t3_t == lit(2, width: 3)))
    _frn_fdis_iu6_i1_t3_p_d_93 = (((fdec_frn_iu5_i0_t3_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t3_t == lit(1, width: 3))) & (fdec_frn_iu5_i1_t3_t == lit(1, width: 3)))
    _frn_fdis_iu6_i1_t3_p_d_94 = (((fdec_frn_iu5_i0_t1_v == lit(1, width: 1)) & (fdec_frn_iu5_i0_t1_t == lit(1, width: 3))) & (fdec_frn_iu5_i1_t3_t == lit(1, width: 3)))
    _frn_fdis_iu6_i1_t3_p_d_95 = case_expr(fdec_frn_iu5_i1_t3_t, {
      2 => cat(lit(0, width: 3), next_lr_0),
      1 => cat(lit(0, width: 1), next_cr_0)
    }, default: fdec_frn_iu5_i1_t3_a, width: 6)
    _frn_fdis_iu6_i1_t3_p_d_96 = mux(_frn_fdis_iu6_i1_t3_p_d_93, cat(lit(0, width: 1), next_cr_1), mux(_frn_fdis_iu6_i1_t3_p_d_94, cat(lit(0, width: 1), next_cr_1), _frn_fdis_iu6_i1_t3_p_d_95))
    frn_fdis_iu6_i1_t3_p_d <= mux(_frn_fdis_iu6_i1_t3_p_d_92, cat(lit(0, width: 3), next_lr_1), _frn_fdis_iu6_i1_t3_p_d_96)
    frn_fdis_iu6_i1_t3_t_d <= fdec_frn_iu5_i1_t3_t
    frn_fdis_iu6_i1_s1_v_d <= (fdec_frn_iu5_i1_s1_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_s1_a_d <= fdec_frn_iu5_i1_s1_a
    _frn_fdis_iu6_i1_s1_p_d_97 = ((fdec_frn_iu5_i1_s1_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i1_src1_p))
    _frn_fdis_iu6_i1_s1_p_d_98 = (((fdec_frn_iu5_i1_s1_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i1_src1_p) | _frn_fdis_iu6_i1_s1_p_d_97)
    _frn_fdis_iu6_i1_s1_p_d_99 = ((fdec_frn_iu5_i1_s1_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i1_src1_p))
    _frn_fdis_iu6_i1_s1_p_d_100 = ((fdec_frn_iu5_i1_s1_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i1_src1_p))
    _frn_fdis_iu6_i1_s1_p_d_101 = ((fdec_frn_iu5_i1_s1_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i1_src1_p))
    _frn_fdis_iu6_i1_s1_p_d_102 = (((_frn_fdis_iu6_i1_s1_p_d_98 | _frn_fdis_iu6_i1_s1_p_d_99) | _frn_fdis_iu6_i1_s1_p_d_100) | _frn_fdis_iu6_i1_s1_p_d_101)
    _frn_fdis_iu6_i1_s1_p_d_103 = (_frn_fdis_iu6_i1_s1_p_d_102 | ((fdec_frn_iu5_i1_s1_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i1_s1_p))
    frn_fdis_iu6_i1_s1_p_d <= (_frn_fdis_iu6_i1_s1_p_d_103 | ((fdec_frn_iu5_i1_s1_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i1_s1_p))
    _frn_fdis_iu6_i1_s1_itag_d_104 = (((fdec_frn_iu5_i1_s1_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i1_src1_itag) | ((fdec_frn_iu5_i1_s1_t == lit(1, width: 3)).replicate(7) & cr_iu5_i1_src1_itag))
    _frn_fdis_iu6_i1_s1_itag_d_105 = (_frn_fdis_iu6_i1_s1_itag_d_104 | ((fdec_frn_iu5_i1_s1_t == lit(2, width: 3)).replicate(7) & lr_iu5_i1_src1_itag))
    _frn_fdis_iu6_i1_s1_itag_d_106 = (_frn_fdis_iu6_i1_s1_itag_d_105 | ((fdec_frn_iu5_i1_s1_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i1_src1_itag))
    _frn_fdis_iu6_i1_s1_itag_d_107 = (_frn_fdis_iu6_i1_s1_itag_d_106 | ((fdec_frn_iu5_i1_s1_t == lit(4, width: 3)).replicate(7) & xer_iu5_i1_src1_itag))
    _frn_fdis_iu6_i1_s1_itag_d_108 = (_frn_fdis_iu6_i1_s1_itag_d_107 | ((fdec_frn_iu5_i1_s1_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i1_s1_itag))
    frn_fdis_iu6_i1_s1_itag_d <= (_frn_fdis_iu6_i1_s1_itag_d_108 | ((fdec_frn_iu5_i1_s1_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i1_s1_itag))
    frn_fdis_iu6_i1_s1_t_d <= fdec_frn_iu5_i1_s1_t
    _frn_fdis_iu6_i1_s1_dep_hit_d_109 = (((fdec_frn_iu5_i1_s1_t == lit(0, width: 3)) & gpr_s1_dep_hit) | ((fdec_frn_iu5_i1_s1_t == lit(1, width: 3)) & cr_s1_dep_hit))
    _frn_fdis_iu6_i1_s1_dep_hit_d_110 = (_frn_fdis_iu6_i1_s1_dep_hit_d_109 | ((fdec_frn_iu5_i1_s1_t == lit(2, width: 3)) & lr_s1_dep_hit))
    _frn_fdis_iu6_i1_s1_dep_hit_d_111 = (_frn_fdis_iu6_i1_s1_dep_hit_d_110 | ((fdec_frn_iu5_i1_s1_t == lit(3, width: 3)) & ctr_s1_dep_hit))
    _frn_fdis_iu6_i1_s1_dep_hit_d_112 = (_frn_fdis_iu6_i1_s1_dep_hit_d_111 | ((fdec_frn_iu5_i1_s1_t == lit(4, width: 3)) & xer_s1_dep_hit))
    _frn_fdis_iu6_i1_s1_dep_hit_d_113 = (_frn_fdis_iu6_i1_s1_dep_hit_d_112 | ((fdec_frn_iu5_i1_s1_t == lit(6, width: 3)) & au_iu_iu5_i1_s1_dep_hit))
    frn_fdis_iu6_i1_s1_dep_hit_d <= (_frn_fdis_iu6_i1_s1_dep_hit_d_113 | ((fdec_frn_iu5_i1_s1_t == lit(7, width: 3)) & au_iu_iu5_i1_s1_dep_hit))
    frn_fdis_iu6_i1_s2_v_d <= (fdec_frn_iu5_i1_s2_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_s2_a_d <= fdec_frn_iu5_i1_s2_a
    _frn_fdis_iu6_i1_s2_p_d_114 = ((fdec_frn_iu5_i1_s2_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i1_src2_p))
    _frn_fdis_iu6_i1_s2_p_d_115 = (((fdec_frn_iu5_i1_s2_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i1_src2_p) | _frn_fdis_iu6_i1_s2_p_d_114)
    _frn_fdis_iu6_i1_s2_p_d_116 = ((fdec_frn_iu5_i1_s2_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i1_src2_p))
    _frn_fdis_iu6_i1_s2_p_d_117 = ((fdec_frn_iu5_i1_s2_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i1_src2_p))
    _frn_fdis_iu6_i1_s2_p_d_118 = ((fdec_frn_iu5_i1_s2_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i1_src2_p))
    _frn_fdis_iu6_i1_s2_p_d_119 = (((_frn_fdis_iu6_i1_s2_p_d_115 | _frn_fdis_iu6_i1_s2_p_d_116) | _frn_fdis_iu6_i1_s2_p_d_117) | _frn_fdis_iu6_i1_s2_p_d_118)
    _frn_fdis_iu6_i1_s2_p_d_120 = (_frn_fdis_iu6_i1_s2_p_d_119 | ((fdec_frn_iu5_i1_s2_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i1_s2_p))
    frn_fdis_iu6_i1_s2_p_d <= (_frn_fdis_iu6_i1_s2_p_d_120 | ((fdec_frn_iu5_i1_s2_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i1_s2_p))
    _frn_fdis_iu6_i1_s2_itag_d_121 = (((fdec_frn_iu5_i1_s2_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i1_src2_itag) | ((fdec_frn_iu5_i1_s2_t == lit(1, width: 3)).replicate(7) & cr_iu5_i1_src2_itag))
    _frn_fdis_iu6_i1_s2_itag_d_122 = (_frn_fdis_iu6_i1_s2_itag_d_121 | ((fdec_frn_iu5_i1_s2_t == lit(2, width: 3)).replicate(7) & lr_iu5_i1_src2_itag))
    _frn_fdis_iu6_i1_s2_itag_d_123 = (_frn_fdis_iu6_i1_s2_itag_d_122 | ((fdec_frn_iu5_i1_s2_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i1_src2_itag))
    _frn_fdis_iu6_i1_s2_itag_d_124 = (_frn_fdis_iu6_i1_s2_itag_d_123 | ((fdec_frn_iu5_i1_s2_t == lit(4, width: 3)).replicate(7) & xer_iu5_i1_src2_itag))
    _frn_fdis_iu6_i1_s2_itag_d_125 = (_frn_fdis_iu6_i1_s2_itag_d_124 | ((fdec_frn_iu5_i1_s2_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i1_s2_itag))
    frn_fdis_iu6_i1_s2_itag_d <= (_frn_fdis_iu6_i1_s2_itag_d_125 | ((fdec_frn_iu5_i1_s2_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i1_s2_itag))
    frn_fdis_iu6_i1_s2_t_d <= fdec_frn_iu5_i1_s2_t
    _frn_fdis_iu6_i1_s2_dep_hit_d_126 = (((fdec_frn_iu5_i1_s2_t == lit(0, width: 3)) & gpr_s2_dep_hit) | ((fdec_frn_iu5_i1_s2_t == lit(1, width: 3)) & cr_s2_dep_hit))
    _frn_fdis_iu6_i1_s2_dep_hit_d_127 = (_frn_fdis_iu6_i1_s2_dep_hit_d_126 | ((fdec_frn_iu5_i1_s2_t == lit(2, width: 3)) & lr_s2_dep_hit))
    _frn_fdis_iu6_i1_s2_dep_hit_d_128 = (_frn_fdis_iu6_i1_s2_dep_hit_d_127 | ((fdec_frn_iu5_i1_s2_t == lit(3, width: 3)) & ctr_s2_dep_hit))
    _frn_fdis_iu6_i1_s2_dep_hit_d_129 = (_frn_fdis_iu6_i1_s2_dep_hit_d_128 | ((fdec_frn_iu5_i1_s2_t == lit(4, width: 3)) & xer_s2_dep_hit))
    _frn_fdis_iu6_i1_s2_dep_hit_d_130 = (_frn_fdis_iu6_i1_s2_dep_hit_d_129 | ((fdec_frn_iu5_i1_s2_t == lit(6, width: 3)) & au_iu_iu5_i1_s2_dep_hit))
    frn_fdis_iu6_i1_s2_dep_hit_d <= (_frn_fdis_iu6_i1_s2_dep_hit_d_130 | ((fdec_frn_iu5_i1_s2_t == lit(7, width: 3)) & au_iu_iu5_i1_s2_dep_hit))
    frn_fdis_iu6_i1_s3_v_d <= (fdec_frn_iu5_i1_s3_v & (send_instructions & fdec_frn_iu5_i1_vld))
    frn_fdis_iu6_i1_s3_a_d <= fdec_frn_iu5_i1_s3_a
    _frn_fdis_iu6_i1_s3_p_d_131 = ((fdec_frn_iu5_i1_s3_t == lit(1, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(1), cr_iu5_i1_src3_p))
    _frn_fdis_iu6_i1_s3_p_d_132 = (((fdec_frn_iu5_i1_s3_t == lit(0, width: 3)).replicate(6) & gpr_iu5_i1_src3_p) | _frn_fdis_iu6_i1_s3_p_d_131)
    _frn_fdis_iu6_i1_s3_p_d_133 = ((fdec_frn_iu5_i1_s3_t == lit(2, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), lr_iu5_i1_src3_p))
    _frn_fdis_iu6_i1_s3_p_d_134 = ((fdec_frn_iu5_i1_s3_t == lit(3, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(3), ctr_iu5_i1_src3_p))
    _frn_fdis_iu6_i1_s3_p_d_135 = ((fdec_frn_iu5_i1_s3_t == lit(4, width: 3)).replicate(6) & cat(lit(0, width: 1).replicate(2), xer_iu5_i1_src3_p))
    _frn_fdis_iu6_i1_s3_p_d_136 = (((_frn_fdis_iu6_i1_s3_p_d_132 | _frn_fdis_iu6_i1_s3_p_d_133) | _frn_fdis_iu6_i1_s3_p_d_134) | _frn_fdis_iu6_i1_s3_p_d_135)
    _frn_fdis_iu6_i1_s3_p_d_137 = (_frn_fdis_iu6_i1_s3_p_d_136 | ((fdec_frn_iu5_i1_s3_t == lit(6, width: 3)).replicate(6) & au_iu_iu5_i1_s3_p))
    frn_fdis_iu6_i1_s3_p_d <= (_frn_fdis_iu6_i1_s3_p_d_137 | ((fdec_frn_iu5_i1_s3_t == lit(7, width: 3)).replicate(6) & au_iu_iu5_i1_s3_p))
    _frn_fdis_iu6_i1_s3_itag_d_138 = (((fdec_frn_iu5_i1_s3_t == lit(0, width: 3)).replicate(7) & gpr_iu5_i1_src3_itag) | ((fdec_frn_iu5_i1_s3_t == lit(1, width: 3)).replicate(7) & cr_iu5_i1_src3_itag))
    _frn_fdis_iu6_i1_s3_itag_d_139 = (_frn_fdis_iu6_i1_s3_itag_d_138 | ((fdec_frn_iu5_i1_s3_t == lit(2, width: 3)).replicate(7) & lr_iu5_i1_src3_itag))
    _frn_fdis_iu6_i1_s3_itag_d_140 = (_frn_fdis_iu6_i1_s3_itag_d_139 | ((fdec_frn_iu5_i1_s3_t == lit(3, width: 3)).replicate(7) & ctr_iu5_i1_src3_itag))
    _frn_fdis_iu6_i1_s3_itag_d_141 = (_frn_fdis_iu6_i1_s3_itag_d_140 | ((fdec_frn_iu5_i1_s3_t == lit(4, width: 3)).replicate(7) & xer_iu5_i1_src3_itag))
    _frn_fdis_iu6_i1_s3_itag_d_142 = (_frn_fdis_iu6_i1_s3_itag_d_141 | ((fdec_frn_iu5_i1_s3_t == lit(6, width: 3)).replicate(7) & au_iu_iu5_i1_s3_itag))
    frn_fdis_iu6_i1_s3_itag_d <= (_frn_fdis_iu6_i1_s3_itag_d_142 | ((fdec_frn_iu5_i1_s3_t == lit(7, width: 3)).replicate(7) & au_iu_iu5_i1_s3_itag))
    frn_fdis_iu6_i1_s3_t_d <= fdec_frn_iu5_i1_s3_t
    _frn_fdis_iu6_i1_s3_dep_hit_d_143 = (((fdec_frn_iu5_i1_s3_t == lit(0, width: 3)) & gpr_s3_dep_hit) | ((fdec_frn_iu5_i1_s3_t == lit(1, width: 3)) & cr_s3_dep_hit))
    _frn_fdis_iu6_i1_s3_dep_hit_d_144 = (_frn_fdis_iu6_i1_s3_dep_hit_d_143 | ((fdec_frn_iu5_i1_s3_t == lit(2, width: 3)) & lr_s3_dep_hit))
    _frn_fdis_iu6_i1_s3_dep_hit_d_145 = (_frn_fdis_iu6_i1_s3_dep_hit_d_144 | ((fdec_frn_iu5_i1_s3_t == lit(3, width: 3)) & ctr_s3_dep_hit))
    _frn_fdis_iu6_i1_s3_dep_hit_d_146 = (_frn_fdis_iu6_i1_s3_dep_hit_d_145 | ((fdec_frn_iu5_i1_s3_t == lit(4, width: 3)) & xer_s3_dep_hit))
    _frn_fdis_iu6_i1_s3_dep_hit_d_147 = (_frn_fdis_iu6_i1_s3_dep_hit_d_146 | ((fdec_frn_iu5_i1_s3_t == lit(6, width: 3)) & au_iu_iu5_i1_s3_dep_hit))
    frn_fdis_iu6_i1_s3_dep_hit_d <= (_frn_fdis_iu6_i1_s3_dep_hit_d_147 | ((fdec_frn_iu5_i1_s3_t == lit(7, width: 3)) & au_iu_iu5_i1_s3_dep_hit))
    gpr_cp_i0_wr_v <= (cp_rn_i0_t1_v & (cp_rn_i0_t1_t == lit(0, width: 3)))
    gpr_cp_i0_wr_a <= cp_rn_i0_t1_a
    gpr_cp_i0_wr_p <= cp_rn_i0_t1_p
    gpr_cp_i0_wr_itag <= cp_rn_i0_itag
    gpr_cp_i1_wr_v <= (cp_rn_i1_t1_v & (cp_rn_i1_t1_t == lit(0, width: 3)))
    gpr_cp_i1_wr_a <= cp_rn_i1_t1_a
    gpr_cp_i1_wr_p <= cp_rn_i1_t1_p
    gpr_cp_i1_wr_itag <= cp_rn_i1_itag
    gpr_spec_i0_wr_v <= (send_instructions & (~(gpr_send_cnt == lit(0, width: 2))))
    gpr_spec_i0_wr_v_fast <= (~(gpr_send_cnt == lit(0, width: 2)))
    gpr_spec_i0_wr_a <= ((gpr_send_cnt[1].replicate(6) & fdec_frn_iu5_i0_t1_a) | (((~gpr_send_cnt[1]) & gpr_send_cnt[0]).replicate(6) & fdec_frn_iu5_i1_t1_a))
    gpr_spec_i0_wr_p <= next_gpr_0
    gpr_spec_i0_wr_itag <= ((gpr_send_cnt[1].replicate(7) & next_itag_0_l2) | (((~gpr_send_cnt[1]) & gpr_send_cnt[0]).replicate(7) & next_itag_1_l2))
    gpr_spec_i1_wr_v <= (send_instructions & (gpr_send_cnt == lit(3, width: 2)))
    gpr_spec_i1_wr_v_fast <= (gpr_send_cnt == lit(3, width: 2))
    gpr_spec_i1_wr_a <= fdec_frn_iu5_i1_t1_a
    gpr_spec_i1_wr_p <= next_gpr_1
    gpr_spec_i1_wr_itag <= next_itag_1_l2
    gpr_s1_dep_hit <= ((gpr_spec_i0_wr_v_fast & gpr_send_cnt[1]) & (gpr_spec_i0_wr_a == fdec_frn_iu5_i1_s1_a))
    gpr_s2_dep_hit <= ((gpr_spec_i0_wr_v_fast & gpr_send_cnt[1]) & (gpr_spec_i0_wr_a == fdec_frn_iu5_i1_s2_a))
    gpr_s3_dep_hit <= ((gpr_spec_i0_wr_v_fast & gpr_send_cnt[1]) & (gpr_spec_i0_wr_a == fdec_frn_iu5_i1_s3_a))
    cr_cp_i0_wr_v <= ((cp_rn_i0_t1_v & (cp_rn_i0_t1_t == lit(1, width: 3))) | (cp_rn_i0_t3_v & (cp_rn_i0_t3_t == lit(1, width: 3))))
    cr_cp_i0_wr_a <= (((cp_rn_i0_t1_v & (cp_rn_i0_t1_t == lit(1, width: 3))).replicate(5) & cp_rn_i0_t1_a[4..0]) | ((cp_rn_i0_t3_v & (cp_rn_i0_t3_t == lit(1, width: 3))).replicate(5) & cp_rn_i0_t3_a[4..0]))
    cr_cp_i0_wr_p <= (((cp_rn_i0_t1_v & (cp_rn_i0_t1_t == lit(1, width: 3))).replicate(5) & cp_rn_i0_t1_p[4..0]) | ((cp_rn_i0_t3_v & (cp_rn_i0_t3_t == lit(1, width: 3))).replicate(5) & cp_rn_i0_t3_p[4..0]))
    cr_cp_i0_wr_itag <= cp_rn_i0_itag
    cr_cp_i1_wr_v <= ((cp_rn_i1_t1_v & (cp_rn_i1_t1_t == lit(1, width: 3))) | (cp_rn_i1_t3_v & (cp_rn_i1_t3_t == lit(1, width: 3))))
    cr_cp_i1_wr_a <= (((cp_rn_i1_t1_v & (cp_rn_i1_t1_t == lit(1, width: 3))).replicate(5) & cp_rn_i1_t1_a[4..0]) | ((cp_rn_i1_t3_v & (cp_rn_i1_t3_t == lit(1, width: 3))).replicate(5) & cp_rn_i1_t3_a[4..0]))
    cr_cp_i1_wr_p <= (((cp_rn_i1_t1_v & (cp_rn_i1_t1_t == lit(1, width: 3))).replicate(5) & cp_rn_i1_t1_p[4..0]) | ((cp_rn_i1_t3_v & (cp_rn_i1_t3_t == lit(1, width: 3))).replicate(5) & cp_rn_i1_t3_p[4..0]))
    cr_cp_i1_wr_itag <= cp_rn_i1_itag
    cr_spec_i0_wr_v <= (send_instructions & (~(cr_send_cnt == lit(0, width: 2))))
    cr_spec_i0_wr_v_fast <= (~(cr_send_cnt == lit(0, width: 2)))
    _cr_spec_i0_wr_a_148 = ((cr_send_t1_cnt[1].replicate(5) & fdec_frn_iu5_i0_t1_a[4..0]) | (cr_send_t3_cnt[1].replicate(5) & fdec_frn_iu5_i0_t3_a[4..0]))
    _cr_spec_i0_wr_a_149 = ((cr_send_t1_cnt[0].replicate(5) & fdec_frn_iu5_i1_t1_a[4..0]) | (cr_send_t3_cnt[0].replicate(5) & fdec_frn_iu5_i1_t3_a[4..0]))
    cr_spec_i0_wr_a <= ((cr_send_cnt[1].replicate(5) & _cr_spec_i0_wr_a_148) | (((~cr_send_cnt[1]) & cr_send_cnt[0]).replicate(5) & _cr_spec_i0_wr_a_149))
    cr_spec_i0_wr_p <= next_cr_0
    _cr_spec_i0_wr_itag_150 = ((cr_send_t1_cnt[1].replicate(7) & next_itag_0_l2) | (cr_send_t3_cnt[1].replicate(7) & next_itag_0_l2))
    _cr_spec_i0_wr_itag_151 = ((cr_send_t1_cnt[0].replicate(7) & next_itag_1_l2) | (cr_send_t3_cnt[0].replicate(7) & next_itag_1_l2))
    cr_spec_i0_wr_itag <= ((cr_send_cnt[1].replicate(7) & _cr_spec_i0_wr_itag_150) | (((~cr_send_cnt[1]) & cr_send_cnt[0]).replicate(7) & _cr_spec_i0_wr_itag_151))
    cr_spec_i1_wr_v <= (send_instructions & (cr_send_cnt == lit(3, width: 2)))
    cr_spec_i1_wr_v_fast <= (cr_send_cnt == lit(3, width: 2))
    cr_spec_i1_wr_a <= fdec_frn_iu5_i1_t3_a[4..0]
    cr_spec_i1_wr_p <= next_cr_1
    cr_spec_i1_wr_itag <= next_itag_1_l2
    cr_s1_dep_hit <= ((cr_spec_i0_wr_v_fast & cr_send_cnt[1]) & (cr_spec_i0_wr_a == fdec_frn_iu5_i1_s1_a[4..0]))
    cr_s2_dep_hit <= ((cr_spec_i0_wr_v_fast & cr_send_cnt[1]) & (cr_spec_i0_wr_a == fdec_frn_iu5_i1_s2_a[4..0]))
    cr_s3_dep_hit <= ((cr_spec_i0_wr_v_fast & cr_send_cnt[1]) & (cr_spec_i0_wr_a == fdec_frn_iu5_i1_s3_a[4..0]))
    lr_cp_i0_wr_v <= (cp_rn_i0_t3_v & (cp_rn_i0_t3_t == lit(2, width: 3)))
    lr_cp_i0_wr_a <= cp_rn_i0_t3_a[2..0]
    lr_cp_i0_wr_p <= cp_rn_i0_t3_p[2..0]
    lr_cp_i0_wr_itag <= cp_rn_i0_itag
    lr_cp_i1_wr_v <= (cp_rn_i1_t3_v & (cp_rn_i1_t3_t == lit(2, width: 3)))
    lr_cp_i1_wr_a <= cp_rn_i1_t3_a[2..0]
    lr_cp_i1_wr_p <= cp_rn_i1_t3_p[2..0]
    lr_cp_i1_wr_itag <= cp_rn_i1_itag
    lr_spec_i0_wr_v <= (send_instructions & (~(lr_send_cnt == lit(0, width: 2))))
    lr_spec_i0_wr_v_fast <= (~(lr_send_cnt == lit(0, width: 2)))
    lr_spec_i0_wr_a <= ((lr_send_cnt[1].replicate(3) & fdec_frn_iu5_i0_t3_a[2..0]) | (((~lr_send_cnt[1]) & lr_send_cnt[0]).replicate(3) & fdec_frn_iu5_i1_t3_a[2..0]))
    lr_spec_i0_wr_p <= next_lr_0
    lr_spec_i0_wr_itag <= ((lr_send_cnt[1].replicate(7) & next_itag_0_l2) | (((~lr_send_cnt[1]) & lr_send_cnt[0]).replicate(7) & next_itag_1_l2))
    lr_spec_i1_wr_v <= (send_instructions & (lr_send_cnt == lit(3, width: 2)))
    lr_spec_i1_wr_v_fast <= (lr_send_cnt == lit(3, width: 2))
    lr_spec_i1_wr_a <= fdec_frn_iu5_i1_t3_a[2..0]
    lr_spec_i1_wr_p <= next_lr_1
    lr_spec_i1_wr_itag <= next_itag_1_l2
    lr_s1_dep_hit <= ((lr_spec_i0_wr_v_fast & lr_send_cnt[1]) & (lr_spec_i0_wr_a == fdec_frn_iu5_i1_s1_a[2..0]))
    lr_s2_dep_hit <= ((lr_spec_i0_wr_v_fast & lr_send_cnt[1]) & (lr_spec_i0_wr_a == fdec_frn_iu5_i1_s2_a[2..0]))
    lr_s3_dep_hit <= ((lr_spec_i0_wr_v_fast & lr_send_cnt[1]) & (lr_spec_i0_wr_a == fdec_frn_iu5_i1_s3_a[2..0]))
    ctr_cp_i0_wr_v <= (cp_rn_i0_t2_v & (cp_rn_i0_t2_t == lit(3, width: 3)))
    ctr_cp_i0_wr_a <= cp_rn_i0_t2_a[2..0]
    ctr_cp_i0_wr_p <= cp_rn_i0_t2_p[2..0]
    ctr_cp_i0_wr_itag <= cp_rn_i0_itag
    ctr_cp_i1_wr_v <= (cp_rn_i1_t2_v & (cp_rn_i1_t2_t == lit(3, width: 3)))
    ctr_cp_i1_wr_a <= cp_rn_i1_t2_a[2..0]
    ctr_cp_i1_wr_p <= cp_rn_i1_t2_p[2..0]
    ctr_cp_i1_wr_itag <= cp_rn_i1_itag
    ctr_spec_i0_wr_v <= (send_instructions & (~(ctr_send_cnt == lit(0, width: 2))))
    ctr_spec_i0_wr_v_fast <= (~(ctr_send_cnt == lit(0, width: 2)))
    ctr_spec_i0_wr_a <= ((ctr_send_cnt[1].replicate(3) & fdec_frn_iu5_i0_t2_a[2..0]) | (((~ctr_send_cnt[1]) & ctr_send_cnt[0]).replicate(3) & fdec_frn_iu5_i1_t2_a[2..0]))
    ctr_spec_i0_wr_p <= next_ctr_0
    ctr_spec_i0_wr_itag <= ((ctr_send_cnt[1].replicate(7) & next_itag_0_l2) | (((~ctr_send_cnt[1]) & ctr_send_cnt[0]).replicate(7) & next_itag_1_l2))
    ctr_spec_i1_wr_v <= (send_instructions & (ctr_send_cnt == lit(3, width: 2)))
    ctr_spec_i1_wr_v_fast <= (ctr_send_cnt == lit(3, width: 2))
    ctr_spec_i1_wr_a <= fdec_frn_iu5_i1_t2_a[2..0]
    ctr_spec_i1_wr_p <= next_ctr_1
    ctr_spec_i1_wr_itag <= next_itag_1_l2
    ctr_s1_dep_hit <= ((ctr_spec_i0_wr_v_fast & ctr_send_cnt[1]) & (ctr_spec_i0_wr_a == fdec_frn_iu5_i1_s1_a[2..0]))
    ctr_s2_dep_hit <= ((ctr_spec_i0_wr_v_fast & ctr_send_cnt[1]) & (ctr_spec_i0_wr_a == fdec_frn_iu5_i1_s2_a[2..0]))
    ctr_s3_dep_hit <= ((ctr_spec_i0_wr_v_fast & ctr_send_cnt[1]) & (ctr_spec_i0_wr_a == fdec_frn_iu5_i1_s3_a[2..0]))
    xer_cp_i0_wr_v <= (cp_rn_i0_t2_v & (cp_rn_i0_t2_t == lit(4, width: 3)))
    xer_cp_i0_wr_a <= cp_rn_i0_t2_a[3..0]
    xer_cp_i0_wr_p <= cp_rn_i0_t2_p[3..0]
    xer_cp_i0_wr_itag <= cp_rn_i0_itag
    xer_cp_i1_wr_v <= (cp_rn_i1_t2_v & (cp_rn_i1_t2_t == lit(4, width: 3)))
    xer_cp_i1_wr_a <= cp_rn_i1_t2_a[3..0]
    xer_cp_i1_wr_p <= cp_rn_i1_t2_p[3..0]
    xer_cp_i1_wr_itag <= cp_rn_i1_itag
    xer_spec_i0_wr_v <= (send_instructions & (~(xer_send_cnt == lit(0, width: 2))))
    xer_spec_i0_wr_v_fast <= (~(xer_send_cnt == lit(0, width: 2)))
    xer_spec_i0_wr_a <= ((xer_send_cnt[1].replicate(4) & fdec_frn_iu5_i0_t2_a[3..0]) | (((~xer_send_cnt[1]) & xer_send_cnt[0]).replicate(4) & fdec_frn_iu5_i1_t2_a[3..0]))
    xer_spec_i0_wr_p <= next_xer_0
    xer_spec_i0_wr_itag <= ((xer_send_cnt[1].replicate(7) & next_itag_0_l2) | (((~xer_send_cnt[1]) & xer_send_cnt[0]).replicate(7) & next_itag_1_l2))
    xer_spec_i1_wr_v <= (send_instructions & (xer_send_cnt == lit(3, width: 2)))
    xer_spec_i1_wr_v_fast <= (xer_send_cnt == lit(3, width: 2))
    xer_spec_i1_wr_a <= fdec_frn_iu5_i1_t2_a[3..0]
    xer_spec_i1_wr_p <= next_xer_1
    xer_spec_i1_wr_itag <= next_itag_1_l2
    xer_s1_dep_hit <= ((xer_spec_i0_wr_v_fast & xer_send_cnt[1]) & (xer_spec_i0_wr_a == fdec_frn_iu5_i1_s1_a[3..0]))
    xer_s2_dep_hit <= ((xer_spec_i0_wr_v_fast & xer_send_cnt[1]) & (xer_spec_i0_wr_a == fdec_frn_iu5_i1_s2_a[3..0]))
    xer_s3_dep_hit <= ((xer_spec_i0_wr_v_fast & xer_send_cnt[1]) & (xer_spec_i0_wr_a == fdec_frn_iu5_i1_s3_a[3..0]))
    perf_iu5_stall_d <= ((((~_send_instructions_20) | br_iu_hold_l2) | au_iu_iu5_stall) | (fdec_frn_iu5_i0_vld & fdis_frn_iu6_stall_dly))
    perf_iu5_cpl_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~cpl_credit_ok))
    perf_iu5_gpr_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~gpr_send_ok))
    perf_iu5_cr_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~cr_send_ok))
    perf_iu5_lr_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~lr_send_ok))
    perf_iu5_ctr_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~ctr_send_ok))
    perf_iu5_xer_credit_stall_d <= (fdec_frn_iu5_i0_vld & (~xer_send_ok))
    perf_iu5_br_hold_stall_d <= (fdec_frn_iu5_i0_vld & br_iu_hold_l2)
    perf_iu5_axu_hold_stall_d <= (fdec_frn_iu5_i0_vld & au_iu_iu5_stall)
    perf_iu5_stall <= perf_iu5_stall_l2
    perf_iu5_cpl_credit_stall <= perf_iu5_cpl_credit_stall_l2
    perf_iu5_gpr_credit_stall <= perf_iu5_gpr_credit_stall_l2
    perf_iu5_cr_credit_stall <= perf_iu5_cr_credit_stall_l2
    perf_iu5_lr_credit_stall <= perf_iu5_lr_credit_stall_l2
    perf_iu5_ctr_credit_stall <= perf_iu5_ctr_credit_stall_l2
    perf_iu5_xer_credit_stall <= perf_iu5_xer_credit_stall_l2
    perf_iu5_br_hold_stall <= perf_iu5_br_hold_stall_l2
    perf_iu5_axu_hold_stall <= perf_iu5_axu_hold_stall_l2
    _siv_152 = cat(
      next_itag_0_latch_scout[5..0], next_itag_1_latch_scout, cp_high_credit_cnt_latch_scout,
      cp_med_credit_cnt_latch_scout, ucode_cnt_latch_scout, ucode_cnt_save_latch_scout,
      cp_flush_latch_scout, cp_flush_into_uc_latch_scout, br_iu_hold_latch_scout,
      cp_rn_empty_latch_scout, hold_instructions_latch_scout, high_pri_mask_latch_scout,
      fdis_frn_iu6_stall_latch_scout, frn_fdis_iu6_i0_vld_latch_scout,
      frn_fdis_iu6_i0_itag_latch_scout, frn_fdis_iu6_i0_ucode_latch_scout,
      frn_fdis_iu6_i0_ucode_cnt_latch_scout, frn_fdis_iu6_i0_2ucode_latch_scout,
      frn_fdis_iu6_i0_fuse_nop_latch_scout, frn_fdis_iu6_i0_rte_lq_latch_scout,
      frn_fdis_iu6_i0_rte_sq_latch_scout, frn_fdis_iu6_i0_rte_fx0_latch_scout,
      frn_fdis_iu6_i0_rte_fx1_latch_scout, frn_fdis_iu6_i0_rte_axu0_latch_scout,
      frn_fdis_iu6_i0_rte_axu1_latch_scout, frn_fdis_iu6_i0_valop_latch_scout,
      frn_fdis_iu6_i0_ord_latch_scout, frn_fdis_iu6_i0_cord_latch_scout,
      frn_fdis_iu6_i0_error_latch_scout, frn_fdis_iu6_i0_btb_entry_latch_scout,
      frn_fdis_iu6_i0_btb_hist_latch_scout, frn_fdis_iu6_i0_bta_val_latch_scout,
      frn_fdis_iu6_i0_fusion_latch_scout, frn_fdis_iu6_i0_spec_latch_scout,
      frn_fdis_iu6_i0_type_fp_latch_scout, frn_fdis_iu6_i0_type_ap_latch_scout,
      frn_fdis_iu6_i0_type_spv_latch_scout, frn_fdis_iu6_i0_type_st_latch_scout,
      frn_fdis_iu6_i0_async_block_latch_scout, frn_fdis_iu6_i0_np1_flush_latch_scout,
      frn_fdis_iu6_i0_core_block_latch_scout, frn_fdis_iu6_i0_isram_latch_scout,
      frn_fdis_iu6_i0_isload_latch_scout, frn_fdis_iu6_i0_isstore_latch_scout,
      frn_fdis_iu6_i0_instr_latch_scout, frn_fdis_iu6_i0_ifar_latch_scout,
      frn_fdis_iu6_i0_bta_latch_scout, frn_fdis_iu6_i0_br_pred_latch_scout,
      frn_fdis_iu6_i0_bh_update_latch_scout, frn_fdis_iu6_i0_bh0_hist_latch_scout,
      frn_fdis_iu6_i0_bh1_hist_latch_scout, frn_fdis_iu6_i0_bh2_hist_latch_scout,
      frn_fdis_iu6_i0_gshare_latch_scout, frn_fdis_iu6_i0_ls_ptr_latch_scout,
      frn_fdis_iu6_i0_match_latch_scout, frn_fdis_iu6_i0_ilat_latch_scout,
      frn_fdis_iu6_i0_t1_v_latch_scout, frn_fdis_iu6_i0_t1_t_latch_scout,
      frn_fdis_iu6_i0_t1_a_latch_scout, frn_fdis_iu6_i0_t1_p_latch_scout,
      frn_fdis_iu6_i0_t2_v_latch_scout, frn_fdis_iu6_i0_t2_a_latch_scout,
      frn_fdis_iu6_i0_t2_p_latch_scout, frn_fdis_iu6_i0_t2_t_latch_scout,
      frn_fdis_iu6_i0_t3_v_latch_scout, frn_fdis_iu6_i0_t3_a_latch_scout,
      frn_fdis_iu6_i0_t3_p_latch_scout, frn_fdis_iu6_i0_t3_t_latch_scout,
      frn_fdis_iu6_i0_s1_v_latch_scout, frn_fdis_iu6_i0_s1_a_latch_scout,
      frn_fdis_iu6_i0_s1_p_latch_scout, frn_fdis_iu6_i0_s1_itag_latch_scout,
      frn_fdis_iu6_i0_s1_t_latch_scout, frn_fdis_iu6_i0_s2_v_latch_scout,
      frn_fdis_iu6_i0_s2_a_latch_scout, frn_fdis_iu6_i0_s2_p_latch_scout,
      frn_fdis_iu6_i0_s2_itag_latch_scout, frn_fdis_iu6_i0_s2_t_latch_scout,
      frn_fdis_iu6_i0_s3_v_latch_scout, frn_fdis_iu6_i0_s3_a_latch_scout,
      frn_fdis_iu6_i0_s3_p_latch_scout, frn_fdis_iu6_i0_s3_itag_latch_scout,
      frn_fdis_iu6_i0_s3_t_latch_scout, frn_fdis_iu6_i1_vld_latch_scout,
      frn_fdis_iu6_i1_itag_latch_scout, frn_fdis_iu6_i1_ucode_latch_scout,
      frn_fdis_iu6_i1_ucode_cnt_latch_scout, frn_fdis_iu6_i1_fuse_nop_latch_scout,
      frn_fdis_iu6_i1_rte_lq_latch_scout, frn_fdis_iu6_i1_rte_sq_latch_scout,
      frn_fdis_iu6_i1_rte_fx0_latch_scout, frn_fdis_iu6_i1_rte_fx1_latch_scout,
      frn_fdis_iu6_i1_rte_axu0_latch_scout, frn_fdis_iu6_i1_rte_axu1_latch_scout,
      frn_fdis_iu6_i1_valop_latch_scout, frn_fdis_iu6_i1_ord_latch_scout,
      frn_fdis_iu6_i1_cord_latch_scout, frn_fdis_iu6_i1_error_latch_scout,
      frn_fdis_iu6_i1_btb_entry_latch_scout, frn_fdis_iu6_i1_btb_hist_latch_scout,
      frn_fdis_iu6_i1_bta_val_latch_scout, frn_fdis_iu6_i1_fusion_latch_scout,
      frn_fdis_iu6_i1_spec_latch_scout, frn_fdis_iu6_i1_type_fp_latch_scout,
      frn_fdis_iu6_i1_type_ap_latch_scout, frn_fdis_iu6_i1_type_spv_latch_scout,
      frn_fdis_iu6_i1_type_st_latch_scout, frn_fdis_iu6_i1_async_block_latch_scout,
      frn_fdis_iu6_i1_np1_flush_latch_scout, frn_fdis_iu6_i1_core_block_latch_scout,
      frn_fdis_iu6_i1_isram_latch_scout, frn_fdis_iu6_i1_isload_latch_scout,
      frn_fdis_iu6_i1_isstore_latch_scout, frn_fdis_iu6_i1_instr_latch_scout,
      frn_fdis_iu6_i1_ifar_latch_scout, frn_fdis_iu6_i1_bta_latch_scout,
      frn_fdis_iu6_i1_br_pred_latch_scout, frn_fdis_iu6_i1_bh_update_latch_scout,
      frn_fdis_iu6_i1_bh0_hist_latch_scout, frn_fdis_iu6_i1_bh1_hist_latch_scout,
      frn_fdis_iu6_i1_bh2_hist_latch_scout, frn_fdis_iu6_i1_gshare_latch_scout,
      frn_fdis_iu6_i1_ls_ptr_latch_scout, frn_fdis_iu6_i1_match_latch_scout,
      frn_fdis_iu6_i1_ilat_latch_scout, frn_fdis_iu6_i1_t1_v_latch_scout,
      frn_fdis_iu6_i1_t1_t_latch_scout, frn_fdis_iu6_i1_t1_a_latch_scout,
      frn_fdis_iu6_i1_t1_p_latch_scout, frn_fdis_iu6_i1_t2_v_latch_scout,
      frn_fdis_iu6_i1_t2_a_latch_scout, frn_fdis_iu6_i1_t2_p_latch_scout,
      frn_fdis_iu6_i1_t2_t_latch_scout, frn_fdis_iu6_i1_t3_v_latch_scout,
      frn_fdis_iu6_i1_t3_a_latch_scout, frn_fdis_iu6_i1_t3_p_latch_scout,
      frn_fdis_iu6_i1_t3_t_latch_scout, frn_fdis_iu6_i1_s1_v_latch_scout,
      frn_fdis_iu6_i1_s1_a_latch_scout, frn_fdis_iu6_i1_s1_p_latch_scout,
      frn_fdis_iu6_i1_s1_itag_latch_scout, frn_fdis_iu6_i1_s1_t_latch_scout,
      frn_fdis_iu6_i1_s1_dep_hit_latch_scout, frn_fdis_iu6_i1_s2_v_latch_scout,
      frn_fdis_iu6_i1_s2_a_latch_scout, frn_fdis_iu6_i1_s2_p_latch_scout,
      frn_fdis_iu6_i1_s2_itag_latch_scout, frn_fdis_iu6_i1_s2_t_latch_scout,
      frn_fdis_iu6_i1_s2_dep_hit_latch_scout, frn_fdis_iu6_i1_s3_v_latch_scout,
      frn_fdis_iu6_i1_s3_a_latch_scout, frn_fdis_iu6_i1_s3_p_latch_scout,
      frn_fdis_iu6_i1_s3_itag_latch_scout, frn_fdis_iu6_i1_s3_t_latch_scout,
      frn_fdis_iu6_i1_s3_dep_hit_latch_scout, stall_frn_fdis_iu6_i0_vld_latch_scout,
      stall_frn_fdis_iu6_i0_itag_latch_scout, stall_frn_fdis_iu6_i0_ucode_latch_scout,
      stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout, stall_frn_fdis_iu6_i0_fuse_nop_latch_scout,
      stall_frn_fdis_iu6_i0_2ucode_latch_scout, stall_frn_fdis_iu6_i0_rte_lq_latch_scout,
      stall_frn_fdis_iu6_i0_rte_sq_latch_scout, stall_frn_fdis_iu6_i0_rte_fx0_latch_scout,
      stall_frn_fdis_iu6_i0_rte_fx1_latch_scout, stall_frn_fdis_iu6_i0_rte_axu0_latch_scout,
      stall_frn_fdis_iu6_i0_rte_axu1_latch_scout, stall_frn_fdis_iu6_i0_valop_latch_scout,
      stall_frn_fdis_iu6_i0_ord_latch_scout, stall_frn_fdis_iu6_i0_cord_latch_scout,
      stall_frn_fdis_iu6_i0_error_latch_scout, stall_frn_fdis_iu6_i0_btb_entry_latch_scout,
      stall_frn_fdis_iu6_i0_btb_hist_latch_scout, stall_frn_fdis_iu6_i0_bta_val_latch_scout,
      stall_frn_fdis_iu6_i0_fusion_latch_scout, stall_frn_fdis_iu6_i0_spec_latch_scout,
      stall_frn_fdis_iu6_i0_type_fp_latch_scout, stall_frn_fdis_iu6_i0_type_ap_latch_scout,
      stall_frn_fdis_iu6_i0_type_spv_latch_scout, stall_frn_fdis_iu6_i0_type_st_latch_scout,
      stall_frn_fdis_iu6_i0_async_block_latch_scout, stall_frn_fdis_iu6_i0_np1_flush_latch_scout,
      stall_frn_fdis_iu6_i0_core_block_latch_scout, stall_frn_fdis_iu6_i0_isram_latch_scout,
      stall_frn_fdis_iu6_i0_isload_latch_scout, stall_frn_fdis_iu6_i0_isstore_latch_scout,
      stall_frn_fdis_iu6_i0_instr_latch_scout, stall_frn_fdis_iu6_i0_ifar_latch_scout,
      stall_frn_fdis_iu6_i0_bta_latch_scout, stall_frn_fdis_iu6_i0_br_pred_latch_scout,
      stall_frn_fdis_iu6_i0_bh_update_latch_scout, stall_frn_fdis_iu6_i0_bh0_hist_latch_scout,
      stall_frn_fdis_iu6_i0_bh1_hist_latch_scout, stall_frn_fdis_iu6_i0_bh2_hist_latch_scout,
      stall_frn_fdis_iu6_i0_gshare_latch_scout, stall_frn_fdis_iu6_i0_ls_ptr_latch_scout,
      stall_frn_fdis_iu6_i0_match_latch_scout, stall_frn_fdis_iu6_i0_ilat_latch_scout,
      stall_frn_fdis_iu6_i0_t1_v_latch_scout, stall_frn_fdis_iu6_i0_t1_t_latch_scout,
      stall_frn_fdis_iu6_i0_t1_a_latch_scout, stall_frn_fdis_iu6_i0_t1_p_latch_scout,
      stall_frn_fdis_iu6_i0_t2_v_latch_scout, stall_frn_fdis_iu6_i0_t2_a_latch_scout,
      stall_frn_fdis_iu6_i0_t2_p_latch_scout, stall_frn_fdis_iu6_i0_t2_t_latch_scout,
      stall_frn_fdis_iu6_i0_t3_v_latch_scout, stall_frn_fdis_iu6_i0_t3_a_latch_scout,
      stall_frn_fdis_iu6_i0_t3_p_latch_scout, stall_frn_fdis_iu6_i0_t3_t_latch_scout,
      stall_frn_fdis_iu6_i0_s1_v_latch_scout, stall_frn_fdis_iu6_i0_s1_a_latch_scout,
      stall_frn_fdis_iu6_i0_s1_p_latch_scout, stall_frn_fdis_iu6_i0_s1_itag_latch_scout,
      stall_frn_fdis_iu6_i0_s1_t_latch_scout, stall_frn_fdis_iu6_i0_s2_v_latch_scout,
      stall_frn_fdis_iu6_i0_s2_a_latch_scout, stall_frn_fdis_iu6_i0_s2_p_latch_scout,
      stall_frn_fdis_iu6_i0_s2_itag_latch_scout, stall_frn_fdis_iu6_i0_s2_t_latch_scout,
      stall_frn_fdis_iu6_i0_s3_v_latch_scout, stall_frn_fdis_iu6_i0_s3_a_latch_scout,
      stall_frn_fdis_iu6_i0_s3_p_latch_scout, stall_frn_fdis_iu6_i0_s3_itag_latch_scout,
      stall_frn_fdis_iu6_i0_s3_t_latch_scout, stall_frn_fdis_iu6_i1_vld_latch_scout,
      stall_frn_fdis_iu6_i1_itag_latch_scout, stall_frn_fdis_iu6_i1_ucode_latch_scout,
      stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout, stall_frn_fdis_iu6_i1_fuse_nop_latch_scout,
      stall_frn_fdis_iu6_i1_rte_lq_latch_scout, stall_frn_fdis_iu6_i1_rte_sq_latch_scout,
      stall_frn_fdis_iu6_i1_rte_fx0_latch_scout, stall_frn_fdis_iu6_i1_rte_fx1_latch_scout,
      stall_frn_fdis_iu6_i1_rte_axu0_latch_scout, stall_frn_fdis_iu6_i1_rte_axu1_latch_scout,
      stall_frn_fdis_iu6_i1_valop_latch_scout, stall_frn_fdis_iu6_i1_ord_latch_scout,
      stall_frn_fdis_iu6_i1_cord_latch_scout, stall_frn_fdis_iu6_i1_error_latch_scout,
      stall_frn_fdis_iu6_i1_btb_entry_latch_scout, stall_frn_fdis_iu6_i1_btb_hist_latch_scout,
      stall_frn_fdis_iu6_i1_bta_val_latch_scout, stall_frn_fdis_iu6_i1_fusion_latch_scout,
      stall_frn_fdis_iu6_i1_spec_latch_scout, stall_frn_fdis_iu6_i1_type_fp_latch_scout,
      stall_frn_fdis_iu6_i1_type_ap_latch_scout, stall_frn_fdis_iu6_i1_type_spv_latch_scout,
      stall_frn_fdis_iu6_i1_type_st_latch_scout, stall_frn_fdis_iu6_i1_async_block_latch_scout,
      stall_frn_fdis_iu6_i1_np1_flush_latch_scout, stall_frn_fdis_iu6_i1_core_block_latch_scout,
      stall_frn_fdis_iu6_i1_isram_latch_scout, stall_frn_fdis_iu6_i1_isload_latch_scout,
      stall_frn_fdis_iu6_i1_isstore_latch_scout, stall_frn_fdis_iu6_i1_instr_latch_scout,
      stall_frn_fdis_iu6_i1_ifar_latch_scout, stall_frn_fdis_iu6_i1_bta_latch_scout,
      stall_frn_fdis_iu6_i1_br_pred_latch_scout, stall_frn_fdis_iu6_i1_bh_update_latch_scout,
      stall_frn_fdis_iu6_i1_bh0_hist_latch_scout, stall_frn_fdis_iu6_i1_bh1_hist_latch_scout,
      stall_frn_fdis_iu6_i1_bh2_hist_latch_scout, stall_frn_fdis_iu6_i1_gshare_latch_scout,
      stall_frn_fdis_iu6_i1_ls_ptr_latch_scout, stall_frn_fdis_iu6_i1_match_latch_scout,
      stall_frn_fdis_iu6_i1_ilat_latch_scout, stall_frn_fdis_iu6_i1_t1_v_latch_scout,
      stall_frn_fdis_iu6_i1_t1_t_latch_scout, stall_frn_fdis_iu6_i1_t1_a_latch_scout,
      stall_frn_fdis_iu6_i1_t1_p_latch_scout, stall_frn_fdis_iu6_i1_t2_v_latch_scout,
      stall_frn_fdis_iu6_i1_t2_a_latch_scout, stall_frn_fdis_iu6_i1_t2_p_latch_scout,
      stall_frn_fdis_iu6_i1_t2_t_latch_scout, stall_frn_fdis_iu6_i1_t3_v_latch_scout,
      stall_frn_fdis_iu6_i1_t3_a_latch_scout, stall_frn_fdis_iu6_i1_t3_p_latch_scout,
      stall_frn_fdis_iu6_i1_t3_t_latch_scout, stall_frn_fdis_iu6_i1_s1_v_latch_scout,
      stall_frn_fdis_iu6_i1_s1_a_latch_scout, stall_frn_fdis_iu6_i1_s1_p_latch_scout,
      stall_frn_fdis_iu6_i1_s1_itag_latch_scout, stall_frn_fdis_iu6_i1_s1_t_latch_scout,
      stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scout, stall_frn_fdis_iu6_i1_s2_v_latch_scout,
      stall_frn_fdis_iu6_i1_s2_a_latch_scout, stall_frn_fdis_iu6_i1_s2_p_latch_scout,
      stall_frn_fdis_iu6_i1_s2_itag_latch_scout, stall_frn_fdis_iu6_i1_s2_t_latch_scout,
      stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scout, stall_frn_fdis_iu6_i1_s3_v_latch_scout,
      stall_frn_fdis_iu6_i1_s3_a_latch_scout, stall_frn_fdis_iu6_i1_s3_p_latch_scout,
      stall_frn_fdis_iu6_i1_s3_itag_latch_scout, stall_frn_fdis_iu6_i1_s3_t_latch_scout,
      stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scout, perf_iu5_stall_latch_scout,
      perf_iu5_cpl_credit_stall_latch_scout, perf_iu5_gpr_credit_stall_latch_scout,
      perf_iu5_cr_credit_stall_latch_scout, perf_iu5_lr_credit_stall_latch_scout,
      perf_iu5_ctr_credit_stall_latch_scout, perf_iu5_xer_credit_stall_latch_scout,
      perf_iu5_br_hold_stall_latch_scout, perf_iu5_axu_hold_stall_latch_scout
    )
    siv <= cat(_siv_152, func_scan_in)
    func_scan_out <= xer_rn_map_func_scan_out
    iu6_i0_itag_inc_inc <= cat(inc_0, inc_1)
    iu6_i1_itag_inc_inc <= cat(inc_0, inc_1)
    gpr_rn_map_func_scan_in <= map_siv_4_4
    cr_rn_map_func_scan_in <= map_siv_3_3
    cr_rn_map_src1_a <= fdec_frn_iu5_i0_s1_a[4..0]
    cr_rn_map_src2_a <= fdec_frn_iu5_i0_s2_a[4..0]
    cr_rn_map_src3_a <= fdec_frn_iu5_i0_s3_a[4..0]
    cr_rn_map_src4_a <= fdec_frn_iu5_i1_s1_a[4..0]
    cr_rn_map_src5_a <= fdec_frn_iu5_i1_s2_a[4..0]
    cr_rn_map_src6_a <= fdec_frn_iu5_i1_s3_a[4..0]
    lr_rn_map_func_scan_in <= map_siv_2_2
    lr_rn_map_src1_a <= fdec_frn_iu5_i0_s1_a[2..0]
    lr_rn_map_src2_a <= fdec_frn_iu5_i0_s2_a[2..0]
    lr_rn_map_src3_a <= fdec_frn_iu5_i0_s3_a[2..0]
    lr_rn_map_src4_a <= fdec_frn_iu5_i1_s1_a[2..0]
    lr_rn_map_src5_a <= fdec_frn_iu5_i1_s2_a[2..0]
    lr_rn_map_src6_a <= fdec_frn_iu5_i1_s3_a[2..0]
    ctr_rn_map_func_scan_in <= map_siv_1_1
    ctr_rn_map_src1_a <= fdec_frn_iu5_i0_s1_a[2..0]
    ctr_rn_map_src2_a <= fdec_frn_iu5_i0_s2_a[2..0]
    ctr_rn_map_src3_a <= fdec_frn_iu5_i0_s3_a[2..0]
    ctr_rn_map_src4_a <= fdec_frn_iu5_i1_s1_a[2..0]
    ctr_rn_map_src5_a <= fdec_frn_iu5_i1_s2_a[2..0]
    ctr_rn_map_src6_a <= fdec_frn_iu5_i1_s3_a[2..0]
    xer_rn_map_func_scan_in <= map_siv_0_0
    xer_rn_map_src1_a <= fdec_frn_iu5_i0_s1_a[3..0]
    xer_rn_map_src2_a <= fdec_frn_iu5_i0_s2_a[3..0]
    xer_rn_map_src3_a <= fdec_frn_iu5_i0_s3_a[3..0]
    xer_rn_map_src4_a <= fdec_frn_iu5_i1_s1_a[3..0]
    xer_rn_map_src5_a <= fdec_frn_iu5_i1_s2_a[3..0]
    xer_rn_map_src6_a <= fdec_frn_iu5_i1_s3_a[3..0]
    next_itag_0_latch_scin <= cat(next_itag_0_latch_scout[5..0], next_itag_1_latch_scout[6])
    next_itag_1_latch_scin <= cat(next_itag_1_latch_scout[5..0], cp_high_credit_cnt_latch_scout[6])
    cp_high_credit_cnt_latch_scin <= cat(cp_high_credit_cnt_latch_scout[5..0], cp_med_credit_cnt_latch_scout[6])
    cp_med_credit_cnt_latch_scin <= cat(cp_med_credit_cnt_latch_scout[5..0], ucode_cnt_latch_scout[2])
    ucode_cnt_latch_scin <= cat(ucode_cnt_latch_scout[1..0], ucode_cnt_save_latch_scout[2])
    ucode_cnt_save_latch_scin <= cat(ucode_cnt_save_latch_scout[1..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= cp_flush_into_uc_latch_scout
    cp_flush_into_uc_latch_scin <= br_iu_hold_latch_scout
    br_iu_hold_latch_scin <= cp_rn_empty_latch_scout
    hold_instructions_latch_scin <= high_pri_mask_latch_scout
    cp_rn_empty_latch_scin <= hold_instructions_latch_scout
    high_pri_mask_latch_scin <= fdis_frn_iu6_stall_latch_scout[18]
    fdis_frn_iu6_stall_latch_scin <= cat(fdis_frn_iu6_stall_latch_scout[17..0], frn_fdis_iu6_i0_vld_latch_scout)
    frn_fdis_iu6_i0_vld_latch_scin <= frn_fdis_iu6_i0_itag_latch_scout[6]
    frn_fdis_iu6_i0_itag_latch_scin <= cat(frn_fdis_iu6_i0_itag_latch_scout[5..0], frn_fdis_iu6_i0_ucode_latch_scout[2])
    frn_fdis_iu6_i0_ucode_latch_scin <= cat(frn_fdis_iu6_i0_ucode_latch_scout[1..0], frn_fdis_iu6_i0_ucode_cnt_latch_scout[2])
    frn_fdis_iu6_i0_ucode_cnt_latch_scin <= cat(frn_fdis_iu6_i0_ucode_cnt_latch_scout[1..0], frn_fdis_iu6_i0_2ucode_latch_scout)
    frn_fdis_iu6_i0_2ucode_latch_scin <= frn_fdis_iu6_i0_fuse_nop_latch_scout
    frn_fdis_iu6_i0_fuse_nop_latch_scin <= frn_fdis_iu6_i0_rte_lq_latch_scout
    frn_fdis_iu6_i0_rte_lq_latch_scin <= frn_fdis_iu6_i0_rte_sq_latch_scout
    frn_fdis_iu6_i0_rte_sq_latch_scin <= frn_fdis_iu6_i0_rte_fx0_latch_scout
    frn_fdis_iu6_i0_rte_fx0_latch_scin <= frn_fdis_iu6_i0_rte_fx1_latch_scout
    frn_fdis_iu6_i0_rte_fx1_latch_scin <= frn_fdis_iu6_i0_rte_axu0_latch_scout
    frn_fdis_iu6_i0_rte_axu0_latch_scin <= frn_fdis_iu6_i0_rte_axu1_latch_scout
    frn_fdis_iu6_i0_rte_axu1_latch_scin <= frn_fdis_iu6_i0_valop_latch_scout
    frn_fdis_iu6_i0_valop_latch_scin <= frn_fdis_iu6_i0_ord_latch_scout
    frn_fdis_iu6_i0_ord_latch_scin <= frn_fdis_iu6_i0_cord_latch_scout
    frn_fdis_iu6_i0_cord_latch_scin <= frn_fdis_iu6_i0_error_latch_scout[2]
    frn_fdis_iu6_i0_error_latch_scin <= cat(frn_fdis_iu6_i0_error_latch_scout[1..0], frn_fdis_iu6_i0_btb_entry_latch_scout)
    frn_fdis_iu6_i0_btb_entry_latch_scin <= frn_fdis_iu6_i0_btb_hist_latch_scout[1]
    frn_fdis_iu6_i0_btb_hist_latch_scin <= cat(frn_fdis_iu6_i0_btb_hist_latch_scout[0], frn_fdis_iu6_i0_bta_val_latch_scout)
    frn_fdis_iu6_i0_bta_val_latch_scin <= frn_fdis_iu6_i0_fusion_latch_scout[19]
    frn_fdis_iu6_i0_fusion_latch_scin <= cat(frn_fdis_iu6_i0_fusion_latch_scout[18..0], frn_fdis_iu6_i0_spec_latch_scout)
    frn_fdis_iu6_i0_spec_latch_scin <= frn_fdis_iu6_i0_type_fp_latch_scout
    frn_fdis_iu6_i0_type_fp_latch_scin <= frn_fdis_iu6_i0_type_ap_latch_scout
    frn_fdis_iu6_i0_type_ap_latch_scin <= frn_fdis_iu6_i0_type_spv_latch_scout
    frn_fdis_iu6_i0_type_spv_latch_scin <= frn_fdis_iu6_i0_type_st_latch_scout
    frn_fdis_iu6_i0_type_st_latch_scin <= frn_fdis_iu6_i0_async_block_latch_scout
    frn_fdis_iu6_i0_async_block_latch_scin <= frn_fdis_iu6_i0_np1_flush_latch_scout
    frn_fdis_iu6_i0_np1_flush_latch_scin <= frn_fdis_iu6_i0_core_block_latch_scout
    frn_fdis_iu6_i0_core_block_latch_scin <= frn_fdis_iu6_i0_isram_latch_scout
    frn_fdis_iu6_i0_isram_latch_scin <= frn_fdis_iu6_i0_isload_latch_scout
    frn_fdis_iu6_i0_isload_latch_scin <= frn_fdis_iu6_i0_isstore_latch_scout
    frn_fdis_iu6_i0_isstore_latch_scin <= frn_fdis_iu6_i0_instr_latch_scout[31]
    frn_fdis_iu6_i0_instr_latch_scin <= cat(frn_fdis_iu6_i0_instr_latch_scout[30..0], frn_fdis_iu6_i0_ifar_latch_scout[19])
    frn_fdis_iu6_i0_ifar_latch_scin <= cat(frn_fdis_iu6_i0_ifar_latch_scout[18..0], frn_fdis_iu6_i0_bta_latch_scout[19])
    frn_fdis_iu6_i0_bta_latch_scin <= cat(frn_fdis_iu6_i0_bta_latch_scout[18..0], frn_fdis_iu6_i0_br_pred_latch_scout)
    frn_fdis_iu6_i0_br_pred_latch_scin <= frn_fdis_iu6_i0_bh_update_latch_scout
    frn_fdis_iu6_i0_bh_update_latch_scin <= frn_fdis_iu6_i0_bh0_hist_latch_scout[1]
    frn_fdis_iu6_i0_bh0_hist_latch_scin <= cat(frn_fdis_iu6_i0_bh0_hist_latch_scout[0], frn_fdis_iu6_i0_bh1_hist_latch_scout[1])
    frn_fdis_iu6_i0_bh1_hist_latch_scin <= cat(frn_fdis_iu6_i0_bh1_hist_latch_scout[0], frn_fdis_iu6_i0_bh2_hist_latch_scout[1])
    frn_fdis_iu6_i0_bh2_hist_latch_scin <= cat(frn_fdis_iu6_i0_bh2_hist_latch_scout[0], frn_fdis_iu6_i0_gshare_latch_scout[17])
    frn_fdis_iu6_i0_gshare_latch_scin <= cat(frn_fdis_iu6_i0_gshare_latch_scout[16..0], frn_fdis_iu6_i0_ls_ptr_latch_scout[2])
    frn_fdis_iu6_i0_ls_ptr_latch_scin <= cat(frn_fdis_iu6_i0_ls_ptr_latch_scout[1..0], frn_fdis_iu6_i0_match_latch_scout)
    frn_fdis_iu6_i0_match_latch_scin <= frn_fdis_iu6_i0_ilat_latch_scout[3]
    frn_fdis_iu6_i0_ilat_latch_scin <= cat(frn_fdis_iu6_i0_ilat_latch_scout[2..0], frn_fdis_iu6_i0_t1_v_latch_scout)
    frn_fdis_iu6_i0_t1_v_latch_scin <= frn_fdis_iu6_i0_t1_t_latch_scout[2]
    frn_fdis_iu6_i0_t1_t_latch_scin <= cat(frn_fdis_iu6_i0_t1_t_latch_scout[1..0], frn_fdis_iu6_i0_t1_a_latch_scout[5])
    frn_fdis_iu6_i0_t1_a_latch_scin <= cat(frn_fdis_iu6_i0_t1_a_latch_scout[4..0], frn_fdis_iu6_i0_t1_p_latch_scout[5])
    frn_fdis_iu6_i0_t1_p_latch_scin <= cat(frn_fdis_iu6_i0_t1_p_latch_scout[4..0], frn_fdis_iu6_i0_t2_v_latch_scout)
    frn_fdis_iu6_i0_t2_v_latch_scin <= frn_fdis_iu6_i0_t2_a_latch_scout[5]
    frn_fdis_iu6_i0_t2_a_latch_scin <= cat(frn_fdis_iu6_i0_t2_a_latch_scout[4..0], frn_fdis_iu6_i0_t2_p_latch_scout[5])
    frn_fdis_iu6_i0_t2_p_latch_scin <= cat(frn_fdis_iu6_i0_t2_p_latch_scout[4..0], frn_fdis_iu6_i0_t2_t_latch_scout[2])
    frn_fdis_iu6_i0_t2_t_latch_scin <= cat(frn_fdis_iu6_i0_t2_t_latch_scout[1..0], frn_fdis_iu6_i0_t3_v_latch_scout)
    frn_fdis_iu6_i0_t3_v_latch_scin <= frn_fdis_iu6_i0_t3_a_latch_scout[5]
    frn_fdis_iu6_i0_t3_a_latch_scin <= cat(frn_fdis_iu6_i0_t3_a_latch_scout[4..0], frn_fdis_iu6_i0_t3_p_latch_scout[5])
    frn_fdis_iu6_i0_t3_p_latch_scin <= cat(frn_fdis_iu6_i0_t3_p_latch_scout[4..0], frn_fdis_iu6_i0_t3_t_latch_scout[2])
    frn_fdis_iu6_i0_t3_t_latch_scin <= cat(frn_fdis_iu6_i0_t3_t_latch_scout[1..0], frn_fdis_iu6_i0_s1_v_latch_scout)
    frn_fdis_iu6_i0_s1_v_latch_scin <= frn_fdis_iu6_i0_s1_a_latch_scout[5]
    frn_fdis_iu6_i0_s1_a_latch_scin <= cat(frn_fdis_iu6_i0_s1_a_latch_scout[4..0], frn_fdis_iu6_i0_s1_p_latch_scout[5])
    frn_fdis_iu6_i0_s1_p_latch_scin <= cat(frn_fdis_iu6_i0_s1_p_latch_scout[4..0], frn_fdis_iu6_i0_s1_itag_latch_scout[6])
    frn_fdis_iu6_i0_s1_itag_latch_scin <= cat(frn_fdis_iu6_i0_s1_itag_latch_scout[5..0], frn_fdis_iu6_i0_s1_t_latch_scout[2])
    frn_fdis_iu6_i0_s1_t_latch_scin <= cat(frn_fdis_iu6_i0_s1_t_latch_scout[1..0], frn_fdis_iu6_i0_s2_v_latch_scout)
    frn_fdis_iu6_i0_s2_v_latch_scin <= frn_fdis_iu6_i0_s2_a_latch_scout[5]
    frn_fdis_iu6_i0_s2_a_latch_scin <= cat(frn_fdis_iu6_i0_s2_a_latch_scout[4..0], frn_fdis_iu6_i0_s2_p_latch_scout[5])
    frn_fdis_iu6_i0_s2_p_latch_scin <= cat(frn_fdis_iu6_i0_s2_p_latch_scout[4..0], frn_fdis_iu6_i0_s2_itag_latch_scout[6])
    frn_fdis_iu6_i0_s2_itag_latch_scin <= cat(frn_fdis_iu6_i0_s2_itag_latch_scout[5..0], frn_fdis_iu6_i0_s2_t_latch_scout[2])
    frn_fdis_iu6_i0_s2_t_latch_scin <= cat(frn_fdis_iu6_i0_s2_t_latch_scout[1..0], frn_fdis_iu6_i0_s3_v_latch_scout)
    frn_fdis_iu6_i0_s3_v_latch_scin <= frn_fdis_iu6_i0_s3_a_latch_scout[5]
    frn_fdis_iu6_i0_s3_a_latch_scin <= cat(frn_fdis_iu6_i0_s3_a_latch_scout[4..0], frn_fdis_iu6_i0_s3_p_latch_scout[5])
    frn_fdis_iu6_i0_s3_p_latch_scin <= cat(frn_fdis_iu6_i0_s3_p_latch_scout[4..0], frn_fdis_iu6_i0_s3_itag_latch_scout[6])
    frn_fdis_iu6_i0_s3_itag_latch_scin <= cat(frn_fdis_iu6_i0_s3_itag_latch_scout[5..0], frn_fdis_iu6_i0_s3_t_latch_scout[2])
    frn_fdis_iu6_i0_s3_t_latch_scin <= cat(frn_fdis_iu6_i0_s3_t_latch_scout[1..0], frn_fdis_iu6_i1_vld_latch_scout)
    frn_fdis_iu6_i1_vld_latch_scin <= frn_fdis_iu6_i1_itag_latch_scout[6]
    frn_fdis_iu6_i1_itag_latch_scin <= cat(frn_fdis_iu6_i1_itag_latch_scout[5..0], frn_fdis_iu6_i1_ucode_latch_scout[2])
    frn_fdis_iu6_i1_ucode_latch_scin <= cat(frn_fdis_iu6_i1_ucode_latch_scout[1..0], frn_fdis_iu6_i1_ucode_cnt_latch_scout[2])
    frn_fdis_iu6_i1_ucode_cnt_latch_scin <= cat(frn_fdis_iu6_i1_ucode_cnt_latch_scout[1..0], frn_fdis_iu6_i1_fuse_nop_latch_scout)
    frn_fdis_iu6_i1_fuse_nop_latch_scin <= frn_fdis_iu6_i1_rte_lq_latch_scout
    frn_fdis_iu6_i1_rte_lq_latch_scin <= frn_fdis_iu6_i1_rte_sq_latch_scout
    frn_fdis_iu6_i1_rte_sq_latch_scin <= frn_fdis_iu6_i1_rte_fx0_latch_scout
    frn_fdis_iu6_i1_rte_fx0_latch_scin <= frn_fdis_iu6_i1_rte_fx1_latch_scout
    frn_fdis_iu6_i1_rte_fx1_latch_scin <= frn_fdis_iu6_i1_rte_axu0_latch_scout
    frn_fdis_iu6_i1_rte_axu0_latch_scin <= frn_fdis_iu6_i1_rte_axu1_latch_scout
    frn_fdis_iu6_i1_rte_axu1_latch_scin <= frn_fdis_iu6_i1_valop_latch_scout
    frn_fdis_iu6_i1_valop_latch_scin <= frn_fdis_iu6_i1_ord_latch_scout
    frn_fdis_iu6_i1_ord_latch_scin <= frn_fdis_iu6_i1_cord_latch_scout
    frn_fdis_iu6_i1_cord_latch_scin <= frn_fdis_iu6_i1_error_latch_scout[2]
    frn_fdis_iu6_i1_error_latch_scin <= cat(frn_fdis_iu6_i1_error_latch_scout[1..0], frn_fdis_iu6_i1_btb_entry_latch_scout)
    frn_fdis_iu6_i1_btb_entry_latch_scin <= frn_fdis_iu6_i1_btb_hist_latch_scout[1]
    frn_fdis_iu6_i1_btb_hist_latch_scin <= cat(frn_fdis_iu6_i1_btb_hist_latch_scout[0], frn_fdis_iu6_i1_bta_val_latch_scout)
    frn_fdis_iu6_i1_bta_val_latch_scin <= frn_fdis_iu6_i1_fusion_latch_scout[19]
    frn_fdis_iu6_i1_fusion_latch_scin <= cat(frn_fdis_iu6_i1_fusion_latch_scout[18..0], frn_fdis_iu6_i1_spec_latch_scout)
    frn_fdis_iu6_i1_spec_latch_scin <= frn_fdis_iu6_i1_type_fp_latch_scout
    frn_fdis_iu6_i1_type_fp_latch_scin <= frn_fdis_iu6_i1_type_ap_latch_scout
    frn_fdis_iu6_i1_type_ap_latch_scin <= frn_fdis_iu6_i1_type_spv_latch_scout
    frn_fdis_iu6_i1_type_spv_latch_scin <= frn_fdis_iu6_i1_type_st_latch_scout
    frn_fdis_iu6_i1_type_st_latch_scin <= frn_fdis_iu6_i1_async_block_latch_scout
    frn_fdis_iu6_i1_async_block_latch_scin <= frn_fdis_iu6_i1_np1_flush_latch_scout
    frn_fdis_iu6_i1_np1_flush_latch_scin <= frn_fdis_iu6_i1_core_block_latch_scout
    frn_fdis_iu6_i1_core_block_latch_scin <= frn_fdis_iu6_i1_isram_latch_scout
    frn_fdis_iu6_i1_isram_latch_scin <= frn_fdis_iu6_i1_isload_latch_scout
    frn_fdis_iu6_i1_isload_latch_scin <= frn_fdis_iu6_i1_isstore_latch_scout
    frn_fdis_iu6_i1_isstore_latch_scin <= frn_fdis_iu6_i1_instr_latch_scout[31]
    frn_fdis_iu6_i1_instr_latch_scin <= cat(frn_fdis_iu6_i1_instr_latch_scout[30..0], frn_fdis_iu6_i1_ifar_latch_scout[19])
    frn_fdis_iu6_i1_ifar_latch_scin <= cat(frn_fdis_iu6_i1_ifar_latch_scout[18..0], frn_fdis_iu6_i1_bta_latch_scout[19])
    frn_fdis_iu6_i1_bta_latch_scin <= cat(frn_fdis_iu6_i1_bta_latch_scout[18..0], frn_fdis_iu6_i1_br_pred_latch_scout)
    frn_fdis_iu6_i1_br_pred_latch_scin <= frn_fdis_iu6_i1_bh_update_latch_scout
    frn_fdis_iu6_i1_bh_update_latch_scin <= frn_fdis_iu6_i1_bh0_hist_latch_scout[1]
    frn_fdis_iu6_i1_bh0_hist_latch_scin <= cat(frn_fdis_iu6_i1_bh0_hist_latch_scout[0], frn_fdis_iu6_i1_bh1_hist_latch_scout[1])
    frn_fdis_iu6_i1_bh1_hist_latch_scin <= cat(frn_fdis_iu6_i1_bh1_hist_latch_scout[0], frn_fdis_iu6_i1_bh2_hist_latch_scout[1])
    frn_fdis_iu6_i1_bh2_hist_latch_scin <= cat(frn_fdis_iu6_i1_bh2_hist_latch_scout[0], frn_fdis_iu6_i1_gshare_latch_scout[17])
    frn_fdis_iu6_i1_gshare_latch_scin <= cat(frn_fdis_iu6_i1_gshare_latch_scout[16..0], frn_fdis_iu6_i1_ls_ptr_latch_scout[2])
    frn_fdis_iu6_i1_ls_ptr_latch_scin <= cat(frn_fdis_iu6_i1_ls_ptr_latch_scout[1..0], frn_fdis_iu6_i1_match_latch_scout)
    frn_fdis_iu6_i1_match_latch_scin <= frn_fdis_iu6_i1_ilat_latch_scout[3]
    frn_fdis_iu6_i1_ilat_latch_scin <= cat(frn_fdis_iu6_i1_ilat_latch_scout[2..0], frn_fdis_iu6_i1_t1_v_latch_scout)
    frn_fdis_iu6_i1_t1_v_latch_scin <= frn_fdis_iu6_i1_t1_t_latch_scout[2]
    frn_fdis_iu6_i1_t1_t_latch_scin <= cat(frn_fdis_iu6_i1_t1_t_latch_scout[1..0], frn_fdis_iu6_i1_t1_a_latch_scout[5])
    frn_fdis_iu6_i1_t1_a_latch_scin <= cat(frn_fdis_iu6_i1_t1_a_latch_scout[4..0], frn_fdis_iu6_i1_t1_p_latch_scout[5])
    frn_fdis_iu6_i1_t1_p_latch_scin <= cat(frn_fdis_iu6_i1_t1_p_latch_scout[4..0], frn_fdis_iu6_i1_t2_v_latch_scout)
    frn_fdis_iu6_i1_t2_v_latch_scin <= frn_fdis_iu6_i1_t2_a_latch_scout[5]
    frn_fdis_iu6_i1_t2_a_latch_scin <= cat(frn_fdis_iu6_i1_t2_a_latch_scout[4..0], frn_fdis_iu6_i1_t2_p_latch_scout[5])
    frn_fdis_iu6_i1_t2_p_latch_scin <= cat(frn_fdis_iu6_i1_t2_p_latch_scout[4..0], frn_fdis_iu6_i1_t2_t_latch_scout[2])
    frn_fdis_iu6_i1_t2_t_latch_scin <= cat(frn_fdis_iu6_i1_t2_t_latch_scout[1..0], frn_fdis_iu6_i1_t3_v_latch_scout)
    frn_fdis_iu6_i1_t3_v_latch_scin <= frn_fdis_iu6_i1_t3_a_latch_scout[5]
    frn_fdis_iu6_i1_t3_a_latch_scin <= cat(frn_fdis_iu6_i1_t3_a_latch_scout[4..0], frn_fdis_iu6_i1_t3_p_latch_scout[5])
    frn_fdis_iu6_i1_t3_p_latch_scin <= cat(frn_fdis_iu6_i1_t3_p_latch_scout[4..0], frn_fdis_iu6_i1_t3_t_latch_scout[2])
    frn_fdis_iu6_i1_t3_t_latch_scin <= cat(frn_fdis_iu6_i1_t3_t_latch_scout[1..0], frn_fdis_iu6_i1_s1_v_latch_scout)
    frn_fdis_iu6_i1_s1_v_latch_scin <= frn_fdis_iu6_i1_s1_a_latch_scout[5]
    frn_fdis_iu6_i1_s1_a_latch_scin <= cat(frn_fdis_iu6_i1_s1_a_latch_scout[4..0], frn_fdis_iu6_i1_s1_p_latch_scout[5])
    frn_fdis_iu6_i1_s1_p_latch_scin <= cat(frn_fdis_iu6_i1_s1_p_latch_scout[4..0], frn_fdis_iu6_i1_s1_itag_latch_scout[6])
    frn_fdis_iu6_i1_s1_itag_latch_scin <= cat(frn_fdis_iu6_i1_s1_itag_latch_scout[5..0], frn_fdis_iu6_i1_s1_t_latch_scout[2])
    frn_fdis_iu6_i1_s1_t_latch_scin <= cat(frn_fdis_iu6_i1_s1_t_latch_scout[1..0], frn_fdis_iu6_i1_s1_dep_hit_latch_scout)
    frn_fdis_iu6_i1_s1_dep_hit_latch_scin <= frn_fdis_iu6_i1_s2_v_latch_scout
    frn_fdis_iu6_i1_s2_v_latch_scin <= frn_fdis_iu6_i1_s2_a_latch_scout[5]
    frn_fdis_iu6_i1_s2_a_latch_scin <= cat(frn_fdis_iu6_i1_s2_a_latch_scout[4..0], frn_fdis_iu6_i1_s2_p_latch_scout[5])
    frn_fdis_iu6_i1_s2_p_latch_scin <= cat(frn_fdis_iu6_i1_s2_p_latch_scout[4..0], frn_fdis_iu6_i1_s2_itag_latch_scout[6])
    frn_fdis_iu6_i1_s2_itag_latch_scin <= cat(frn_fdis_iu6_i1_s2_itag_latch_scout[5..0], frn_fdis_iu6_i1_s2_t_latch_scout[2])
    frn_fdis_iu6_i1_s2_t_latch_scin <= cat(frn_fdis_iu6_i1_s2_t_latch_scout[1..0], frn_fdis_iu6_i1_s2_dep_hit_latch_scout)
    frn_fdis_iu6_i1_s2_dep_hit_latch_scin <= frn_fdis_iu6_i1_s3_v_latch_scout
    frn_fdis_iu6_i1_s3_v_latch_scin <= frn_fdis_iu6_i1_s3_a_latch_scout[5]
    frn_fdis_iu6_i1_s3_a_latch_scin <= cat(frn_fdis_iu6_i1_s3_a_latch_scout[4..0], frn_fdis_iu6_i1_s3_p_latch_scout[5])
    frn_fdis_iu6_i1_s3_p_latch_scin <= cat(frn_fdis_iu6_i1_s3_p_latch_scout[4..0], frn_fdis_iu6_i1_s3_itag_latch_scout[6])
    frn_fdis_iu6_i1_s3_itag_latch_scin <= cat(frn_fdis_iu6_i1_s3_itag_latch_scout[5..0], frn_fdis_iu6_i1_s3_t_latch_scout[2])
    frn_fdis_iu6_i1_s3_t_latch_scin <= cat(frn_fdis_iu6_i1_s3_t_latch_scout[1..0], frn_fdis_iu6_i1_s3_dep_hit_latch_scout)
    frn_fdis_iu6_i1_s3_dep_hit_latch_scin <= stall_frn_fdis_iu6_i0_vld_latch_scout
    stall_frn_fdis_iu6_i0_vld_latch_scin <= stall_frn_fdis_iu6_i0_itag_latch_scout[6]
    stall_frn_fdis_iu6_i0_itag_latch_scin <= cat(stall_frn_fdis_iu6_i0_itag_latch_scout[5..0], stall_frn_fdis_iu6_i0_ucode_latch_scout[2])
    stall_frn_fdis_iu6_i0_ucode_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_ucode_latch_scout[1..0], stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout[2]
    )
    stall_frn_fdis_iu6_i0_ucode_cnt_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout[1..0], stall_frn_fdis_iu6_i0_fuse_nop_latch_scout
    )
    stall_frn_fdis_iu6_i0_2ucode_latch_scin <= stall_frn_fdis_iu6_i0_rte_lq_latch_scout
    stall_frn_fdis_iu6_i0_fuse_nop_latch_scin <= stall_frn_fdis_iu6_i0_2ucode_latch_scout
    stall_frn_fdis_iu6_i0_rte_lq_latch_scin <= stall_frn_fdis_iu6_i0_rte_sq_latch_scout
    stall_frn_fdis_iu6_i0_rte_sq_latch_scin <= stall_frn_fdis_iu6_i0_rte_fx0_latch_scout
    stall_frn_fdis_iu6_i0_rte_fx0_latch_scin <= stall_frn_fdis_iu6_i0_rte_fx1_latch_scout
    stall_frn_fdis_iu6_i0_rte_fx1_latch_scin <= stall_frn_fdis_iu6_i0_rte_axu0_latch_scout
    stall_frn_fdis_iu6_i0_rte_axu0_latch_scin <= stall_frn_fdis_iu6_i0_rte_axu1_latch_scout
    stall_frn_fdis_iu6_i0_rte_axu1_latch_scin <= stall_frn_fdis_iu6_i0_valop_latch_scout
    stall_frn_fdis_iu6_i0_valop_latch_scin <= stall_frn_fdis_iu6_i0_ord_latch_scout
    stall_frn_fdis_iu6_i0_ord_latch_scin <= stall_frn_fdis_iu6_i0_cord_latch_scout
    stall_frn_fdis_iu6_i0_cord_latch_scin <= stall_frn_fdis_iu6_i0_error_latch_scout[2]
    stall_frn_fdis_iu6_i0_error_latch_scin <= cat(stall_frn_fdis_iu6_i0_error_latch_scout[1..0], stall_frn_fdis_iu6_i0_btb_entry_latch_scout)
    stall_frn_fdis_iu6_i0_btb_entry_latch_scin <= stall_frn_fdis_iu6_i0_btb_hist_latch_scout[1]
    stall_frn_fdis_iu6_i0_btb_hist_latch_scin <= cat(stall_frn_fdis_iu6_i0_btb_hist_latch_scout[0], stall_frn_fdis_iu6_i0_bta_val_latch_scout)
    stall_frn_fdis_iu6_i0_bta_val_latch_scin <= stall_frn_fdis_iu6_i0_fusion_latch_scout[19]
    stall_frn_fdis_iu6_i0_fusion_latch_scin <= cat(stall_frn_fdis_iu6_i0_fusion_latch_scout[18..0], stall_frn_fdis_iu6_i0_spec_latch_scout)
    stall_frn_fdis_iu6_i0_spec_latch_scin <= stall_frn_fdis_iu6_i0_type_fp_latch_scout
    stall_frn_fdis_iu6_i0_type_fp_latch_scin <= stall_frn_fdis_iu6_i0_type_ap_latch_scout
    stall_frn_fdis_iu6_i0_type_ap_latch_scin <= stall_frn_fdis_iu6_i0_type_spv_latch_scout
    stall_frn_fdis_iu6_i0_type_spv_latch_scin <= stall_frn_fdis_iu6_i0_type_st_latch_scout
    stall_frn_fdis_iu6_i0_type_st_latch_scin <= stall_frn_fdis_iu6_i0_async_block_latch_scout
    stall_frn_fdis_iu6_i0_async_block_latch_scin <= stall_frn_fdis_iu6_i0_np1_flush_latch_scout
    stall_frn_fdis_iu6_i0_np1_flush_latch_scin <= stall_frn_fdis_iu6_i0_core_block_latch_scout
    stall_frn_fdis_iu6_i0_core_block_latch_scin <= stall_frn_fdis_iu6_i0_isram_latch_scout
    stall_frn_fdis_iu6_i0_isram_latch_scin <= stall_frn_fdis_iu6_i0_isload_latch_scout
    stall_frn_fdis_iu6_i0_isload_latch_scin <= stall_frn_fdis_iu6_i0_isstore_latch_scout
    stall_frn_fdis_iu6_i0_isstore_latch_scin <= stall_frn_fdis_iu6_i0_instr_latch_scout[31]
    stall_frn_fdis_iu6_i0_instr_latch_scin <= cat(stall_frn_fdis_iu6_i0_instr_latch_scout[30..0], stall_frn_fdis_iu6_i0_ifar_latch_scout[19])
    stall_frn_fdis_iu6_i0_ifar_latch_scin <= cat(stall_frn_fdis_iu6_i0_ifar_latch_scout[18..0], stall_frn_fdis_iu6_i0_bta_latch_scout[19])
    stall_frn_fdis_iu6_i0_bta_latch_scin <= cat(stall_frn_fdis_iu6_i0_bta_latch_scout[18..0], stall_frn_fdis_iu6_i0_br_pred_latch_scout)
    stall_frn_fdis_iu6_i0_br_pred_latch_scin <= stall_frn_fdis_iu6_i0_bh_update_latch_scout
    stall_frn_fdis_iu6_i0_bh_update_latch_scin <= stall_frn_fdis_iu6_i0_bh0_hist_latch_scout[1]
    stall_frn_fdis_iu6_i0_bh0_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_bh0_hist_latch_scout[0], stall_frn_fdis_iu6_i0_bh1_hist_latch_scout[1]
    )
    stall_frn_fdis_iu6_i0_bh1_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_bh1_hist_latch_scout[0], stall_frn_fdis_iu6_i0_bh2_hist_latch_scout[1]
    )
    stall_frn_fdis_iu6_i0_bh2_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_bh2_hist_latch_scout[0], stall_frn_fdis_iu6_i0_gshare_latch_scout[17]
    )
    stall_frn_fdis_iu6_i0_gshare_latch_scin <= cat(
      stall_frn_fdis_iu6_i0_gshare_latch_scout[16..0], stall_frn_fdis_iu6_i0_ls_ptr_latch_scout[2]
    )
    stall_frn_fdis_iu6_i0_ls_ptr_latch_scin <= cat(stall_frn_fdis_iu6_i0_ls_ptr_latch_scout[1..0], stall_frn_fdis_iu6_i0_match_latch_scout)
    stall_frn_fdis_iu6_i0_match_latch_scin <= stall_frn_fdis_iu6_i0_ilat_latch_scout[3]
    stall_frn_fdis_iu6_i0_ilat_latch_scin <= cat(stall_frn_fdis_iu6_i0_ilat_latch_scout[2..0], stall_frn_fdis_iu6_i0_t1_v_latch_scout)
    stall_frn_fdis_iu6_i0_t1_v_latch_scin <= stall_frn_fdis_iu6_i0_t1_t_latch_scout[2]
    stall_frn_fdis_iu6_i0_t1_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_t1_t_latch_scout[1..0], stall_frn_fdis_iu6_i0_t1_a_latch_scout[5])
    stall_frn_fdis_iu6_i0_t1_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_t1_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_t1_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_t1_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_t1_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_t2_v_latch_scout)
    stall_frn_fdis_iu6_i0_t2_v_latch_scin <= stall_frn_fdis_iu6_i0_t2_a_latch_scout[5]
    stall_frn_fdis_iu6_i0_t2_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_t2_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_t2_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_t2_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_t2_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_t2_t_latch_scout[2])
    stall_frn_fdis_iu6_i0_t2_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_t2_t_latch_scout[1..0], stall_frn_fdis_iu6_i0_t3_v_latch_scout)
    stall_frn_fdis_iu6_i0_t3_v_latch_scin <= stall_frn_fdis_iu6_i0_t3_a_latch_scout[5]
    stall_frn_fdis_iu6_i0_t3_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_t3_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_t3_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_t3_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_t3_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_t3_t_latch_scout[2])
    stall_frn_fdis_iu6_i0_t3_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_t3_t_latch_scout[1..0], stall_frn_fdis_iu6_i0_s1_v_latch_scout)
    stall_frn_fdis_iu6_i0_s1_v_latch_scin <= stall_frn_fdis_iu6_i0_s1_a_latch_scout[5]
    stall_frn_fdis_iu6_i0_s1_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_s1_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_s1_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_s1_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_s1_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_s1_itag_latch_scout[6])
    stall_frn_fdis_iu6_i0_s1_itag_latch_scin <= cat(stall_frn_fdis_iu6_i0_s1_itag_latch_scout[5..0], stall_frn_fdis_iu6_i0_s1_t_latch_scout[2])
    stall_frn_fdis_iu6_i0_s1_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_s1_t_latch_scout[1..0], stall_frn_fdis_iu6_i0_s2_v_latch_scout)
    stall_frn_fdis_iu6_i0_s2_v_latch_scin <= stall_frn_fdis_iu6_i0_s2_a_latch_scout[5]
    stall_frn_fdis_iu6_i0_s2_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_s2_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_s2_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_s2_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_s2_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_s2_itag_latch_scout[6])
    stall_frn_fdis_iu6_i0_s2_itag_latch_scin <= cat(stall_frn_fdis_iu6_i0_s2_itag_latch_scout[5..0], stall_frn_fdis_iu6_i0_s2_t_latch_scout[2])
    stall_frn_fdis_iu6_i0_s2_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_s2_t_latch_scout[1..0], stall_frn_fdis_iu6_i0_s3_v_latch_scout)
    stall_frn_fdis_iu6_i0_s3_v_latch_scin <= stall_frn_fdis_iu6_i0_s3_a_latch_scout[5]
    stall_frn_fdis_iu6_i0_s3_a_latch_scin <= cat(stall_frn_fdis_iu6_i0_s3_a_latch_scout[4..0], stall_frn_fdis_iu6_i0_s3_p_latch_scout[5])
    stall_frn_fdis_iu6_i0_s3_p_latch_scin <= cat(stall_frn_fdis_iu6_i0_s3_p_latch_scout[4..0], stall_frn_fdis_iu6_i0_s3_itag_latch_scout[6])
    stall_frn_fdis_iu6_i0_s3_itag_latch_scin <= cat(stall_frn_fdis_iu6_i0_s3_itag_latch_scout[5..0], stall_frn_fdis_iu6_i0_s3_t_latch_scout[2])
    stall_frn_fdis_iu6_i0_s3_t_latch_scin <= cat(stall_frn_fdis_iu6_i0_s3_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_vld_latch_scout)
    stall_frn_fdis_iu6_i1_vld_latch_scin <= stall_frn_fdis_iu6_i1_itag_latch_scout[6]
    stall_frn_fdis_iu6_i1_itag_latch_scin <= cat(stall_frn_fdis_iu6_i1_itag_latch_scout[5..0], stall_frn_fdis_iu6_i1_ucode_latch_scout[2])
    stall_frn_fdis_iu6_i1_ucode_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_ucode_latch_scout[1..0], stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout[2]
    )
    stall_frn_fdis_iu6_i1_ucode_cnt_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout[1..0], stall_frn_fdis_iu6_i1_fuse_nop_latch_scout
    )
    stall_frn_fdis_iu6_i1_fuse_nop_latch_scin <= stall_frn_fdis_iu6_i1_rte_lq_latch_scout
    stall_frn_fdis_iu6_i1_rte_lq_latch_scin <= stall_frn_fdis_iu6_i1_rte_sq_latch_scout
    stall_frn_fdis_iu6_i1_rte_sq_latch_scin <= stall_frn_fdis_iu6_i1_rte_fx0_latch_scout
    stall_frn_fdis_iu6_i1_rte_fx0_latch_scin <= stall_frn_fdis_iu6_i1_rte_fx1_latch_scout
    stall_frn_fdis_iu6_i1_rte_fx1_latch_scin <= stall_frn_fdis_iu6_i1_rte_axu0_latch_scout
    stall_frn_fdis_iu6_i1_rte_axu0_latch_scin <= stall_frn_fdis_iu6_i1_rte_axu1_latch_scout
    stall_frn_fdis_iu6_i1_rte_axu1_latch_scin <= stall_frn_fdis_iu6_i1_valop_latch_scout
    stall_frn_fdis_iu6_i1_valop_latch_scin <= stall_frn_fdis_iu6_i1_ord_latch_scout
    stall_frn_fdis_iu6_i1_ord_latch_scin <= stall_frn_fdis_iu6_i1_cord_latch_scout
    stall_frn_fdis_iu6_i1_cord_latch_scin <= stall_frn_fdis_iu6_i1_error_latch_scout[2]
    stall_frn_fdis_iu6_i1_error_latch_scin <= cat(stall_frn_fdis_iu6_i1_error_latch_scout[1..0], stall_frn_fdis_iu6_i1_btb_entry_latch_scout)
    stall_frn_fdis_iu6_i1_btb_entry_latch_scin <= stall_frn_fdis_iu6_i1_btb_hist_latch_scout[1]
    stall_frn_fdis_iu6_i1_btb_hist_latch_scin <= cat(stall_frn_fdis_iu6_i1_btb_hist_latch_scout[0], stall_frn_fdis_iu6_i1_bta_val_latch_scout)
    stall_frn_fdis_iu6_i1_bta_val_latch_scin <= stall_frn_fdis_iu6_i1_fusion_latch_scout[19]
    stall_frn_fdis_iu6_i1_fusion_latch_scin <= cat(stall_frn_fdis_iu6_i1_fusion_latch_scout[18..0], stall_frn_fdis_iu6_i1_spec_latch_scout)
    stall_frn_fdis_iu6_i1_spec_latch_scin <= stall_frn_fdis_iu6_i1_type_fp_latch_scout
    stall_frn_fdis_iu6_i1_type_fp_latch_scin <= stall_frn_fdis_iu6_i1_type_ap_latch_scout
    stall_frn_fdis_iu6_i1_type_ap_latch_scin <= stall_frn_fdis_iu6_i1_type_spv_latch_scout
    stall_frn_fdis_iu6_i1_type_spv_latch_scin <= stall_frn_fdis_iu6_i1_type_st_latch_scout
    stall_frn_fdis_iu6_i1_type_st_latch_scin <= stall_frn_fdis_iu6_i1_async_block_latch_scout
    stall_frn_fdis_iu6_i1_async_block_latch_scin <= stall_frn_fdis_iu6_i1_np1_flush_latch_scout
    stall_frn_fdis_iu6_i1_np1_flush_latch_scin <= stall_frn_fdis_iu6_i1_core_block_latch_scout
    stall_frn_fdis_iu6_i1_core_block_latch_scin <= stall_frn_fdis_iu6_i1_isram_latch_scout
    stall_frn_fdis_iu6_i1_isram_latch_scin <= stall_frn_fdis_iu6_i1_isload_latch_scout
    stall_frn_fdis_iu6_i1_isload_latch_scin <= stall_frn_fdis_iu6_i1_isstore_latch_scout
    stall_frn_fdis_iu6_i1_isstore_latch_scin <= stall_frn_fdis_iu6_i1_instr_latch_scout[31]
    stall_frn_fdis_iu6_i1_instr_latch_scin <= cat(stall_frn_fdis_iu6_i1_instr_latch_scout[30..0], stall_frn_fdis_iu6_i1_ifar_latch_scout[19])
    stall_frn_fdis_iu6_i1_ifar_latch_scin <= cat(stall_frn_fdis_iu6_i1_ifar_latch_scout[18..0], stall_frn_fdis_iu6_i1_bta_latch_scout[19])
    stall_frn_fdis_iu6_i1_bta_latch_scin <= cat(stall_frn_fdis_iu6_i1_bta_latch_scout[18..0], stall_frn_fdis_iu6_i1_br_pred_latch_scout)
    stall_frn_fdis_iu6_i1_br_pred_latch_scin <= stall_frn_fdis_iu6_i1_bh_update_latch_scout
    stall_frn_fdis_iu6_i1_bh_update_latch_scin <= stall_frn_fdis_iu6_i1_bh0_hist_latch_scout[1]
    stall_frn_fdis_iu6_i1_bh0_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_bh0_hist_latch_scout[0], stall_frn_fdis_iu6_i1_bh1_hist_latch_scout[1]
    )
    stall_frn_fdis_iu6_i1_bh1_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_bh1_hist_latch_scout[0], stall_frn_fdis_iu6_i1_bh2_hist_latch_scout[1]
    )
    stall_frn_fdis_iu6_i1_bh2_hist_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_bh2_hist_latch_scout[0], stall_frn_fdis_iu6_i1_gshare_latch_scout[17]
    )
    stall_frn_fdis_iu6_i1_gshare_latch_scin <= cat(
      stall_frn_fdis_iu6_i1_gshare_latch_scout[16..0], stall_frn_fdis_iu6_i1_ls_ptr_latch_scout[2]
    )
    stall_frn_fdis_iu6_i1_ls_ptr_latch_scin <= cat(stall_frn_fdis_iu6_i1_ls_ptr_latch_scout[1..0], stall_frn_fdis_iu6_i1_match_latch_scout)
    stall_frn_fdis_iu6_i1_match_latch_scin <= stall_frn_fdis_iu6_i1_ilat_latch_scout[3]
    stall_frn_fdis_iu6_i1_ilat_latch_scin <= cat(stall_frn_fdis_iu6_i1_ilat_latch_scout[2..0], stall_frn_fdis_iu6_i1_t1_v_latch_scout)
    stall_frn_fdis_iu6_i1_t1_v_latch_scin <= stall_frn_fdis_iu6_i1_t1_t_latch_scout[2]
    stall_frn_fdis_iu6_i1_t1_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_t1_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_t1_a_latch_scout[5])
    stall_frn_fdis_iu6_i1_t1_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_t1_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_t1_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_t1_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_t1_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_t2_v_latch_scout)
    stall_frn_fdis_iu6_i1_t2_v_latch_scin <= stall_frn_fdis_iu6_i1_t2_a_latch_scout[5]
    stall_frn_fdis_iu6_i1_t2_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_t2_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_t2_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_t2_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_t2_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_t2_t_latch_scout[2])
    stall_frn_fdis_iu6_i1_t2_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_t2_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_t3_v_latch_scout)
    stall_frn_fdis_iu6_i1_t3_v_latch_scin <= stall_frn_fdis_iu6_i1_t3_a_latch_scout[5]
    stall_frn_fdis_iu6_i1_t3_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_t3_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_t3_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_t3_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_t3_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_t3_t_latch_scout[2])
    stall_frn_fdis_iu6_i1_t3_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_t3_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_s1_v_latch_scout)
    stall_frn_fdis_iu6_i1_s1_v_latch_scin <= stall_frn_fdis_iu6_i1_s1_a_latch_scout[5]
    stall_frn_fdis_iu6_i1_s1_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_s1_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_s1_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_s1_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_s1_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_s1_itag_latch_scout[6])
    stall_frn_fdis_iu6_i1_s1_itag_latch_scin <= cat(stall_frn_fdis_iu6_i1_s1_itag_latch_scout[5..0], stall_frn_fdis_iu6_i1_s1_t_latch_scout[2])
    stall_frn_fdis_iu6_i1_s1_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_s1_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scout)
    stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scin <= stall_frn_fdis_iu6_i1_s2_v_latch_scout
    stall_frn_fdis_iu6_i1_s2_v_latch_scin <= stall_frn_fdis_iu6_i1_s2_a_latch_scout[5]
    stall_frn_fdis_iu6_i1_s2_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_s2_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_s2_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_s2_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_s2_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_s2_itag_latch_scout[6])
    stall_frn_fdis_iu6_i1_s2_itag_latch_scin <= cat(stall_frn_fdis_iu6_i1_s2_itag_latch_scout[5..0], stall_frn_fdis_iu6_i1_s2_t_latch_scout[2])
    stall_frn_fdis_iu6_i1_s2_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_s2_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scout)
    stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scin <= stall_frn_fdis_iu6_i1_s3_v_latch_scout
    stall_frn_fdis_iu6_i1_s3_v_latch_scin <= stall_frn_fdis_iu6_i1_s3_a_latch_scout[5]
    stall_frn_fdis_iu6_i1_s3_a_latch_scin <= cat(stall_frn_fdis_iu6_i1_s3_a_latch_scout[4..0], stall_frn_fdis_iu6_i1_s3_p_latch_scout[5])
    stall_frn_fdis_iu6_i1_s3_p_latch_scin <= cat(stall_frn_fdis_iu6_i1_s3_p_latch_scout[4..0], stall_frn_fdis_iu6_i1_s3_itag_latch_scout[6])
    stall_frn_fdis_iu6_i1_s3_itag_latch_scin <= cat(stall_frn_fdis_iu6_i1_s3_itag_latch_scout[5..0], stall_frn_fdis_iu6_i1_s3_t_latch_scout[2])
    stall_frn_fdis_iu6_i1_s3_t_latch_scin <= cat(stall_frn_fdis_iu6_i1_s3_t_latch_scout[1..0], stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scout)
    stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scin <= perf_iu5_stall_latch_scout
    perf_iu5_stall_latch_scin <= perf_iu5_cpl_credit_stall_latch_scout
    perf_iu5_cpl_credit_stall_latch_scin <= perf_iu5_gpr_credit_stall_latch_scout
    perf_iu5_gpr_credit_stall_latch_scin <= perf_iu5_cr_credit_stall_latch_scout
    perf_iu5_cr_credit_stall_latch_scin <= perf_iu5_lr_credit_stall_latch_scout
    perf_iu5_lr_credit_stall_latch_scin <= perf_iu5_ctr_credit_stall_latch_scout
    perf_iu5_ctr_credit_stall_latch_scin <= perf_iu5_xer_credit_stall_latch_scout
    perf_iu5_xer_credit_stall_latch_scin <= perf_iu5_br_hold_stall_latch_scout
    perf_iu5_br_hold_stall_latch_scin <= perf_iu5_axu_hold_stall_latch_scout
    perf_iu5_axu_hold_stall_latch_scin <= func_scan_in
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    map_siv_0_0 <= ctr_rn_map_func_scan_out
    map_siv_1_1 <= lr_rn_map_func_scan_out
    map_siv_2_2 <= cr_rn_map_func_scan_out
    map_siv_3_3 <= gpr_rn_map_func_scan_out
    map_siv_4_4 <= next_itag_0_latch_scout[6]
    map_siv <= cat(map_siv_4_4, map_siv_3_3, map_siv_2_2, map_siv_1_1, map_siv_0_0)
    map_sov <= cat(
      gpr_rn_map_func_scan_out, cr_rn_map_func_scan_out, lr_rn_map_func_scan_out,
      ctr_rn_map_func_scan_out, xer_rn_map_func_scan_out
    )
    sov <= cat(
      next_itag_0_latch_scout, next_itag_1_latch_scout, cp_high_credit_cnt_latch_scout,
      cp_med_credit_cnt_latch_scout, ucode_cnt_latch_scout, ucode_cnt_save_latch_scout,
      cp_flush_latch_scout, cp_flush_into_uc_latch_scout, br_iu_hold_latch_scout,
      cp_rn_empty_latch_scout, hold_instructions_latch_scout, high_pri_mask_latch_scout,
      fdis_frn_iu6_stall_latch_scout, frn_fdis_iu6_i0_vld_latch_scout,
      frn_fdis_iu6_i0_itag_latch_scout, frn_fdis_iu6_i0_ucode_latch_scout,
      frn_fdis_iu6_i0_ucode_cnt_latch_scout, frn_fdis_iu6_i0_2ucode_latch_scout,
      frn_fdis_iu6_i0_fuse_nop_latch_scout, frn_fdis_iu6_i0_rte_lq_latch_scout,
      frn_fdis_iu6_i0_rte_sq_latch_scout, frn_fdis_iu6_i0_rte_fx0_latch_scout,
      frn_fdis_iu6_i0_rte_fx1_latch_scout, frn_fdis_iu6_i0_rte_axu0_latch_scout,
      frn_fdis_iu6_i0_rte_axu1_latch_scout, frn_fdis_iu6_i0_valop_latch_scout,
      frn_fdis_iu6_i0_ord_latch_scout, frn_fdis_iu6_i0_cord_latch_scout,
      frn_fdis_iu6_i0_error_latch_scout, frn_fdis_iu6_i0_btb_entry_latch_scout,
      frn_fdis_iu6_i0_btb_hist_latch_scout, frn_fdis_iu6_i0_bta_val_latch_scout,
      frn_fdis_iu6_i0_fusion_latch_scout, frn_fdis_iu6_i0_spec_latch_scout,
      frn_fdis_iu6_i0_type_fp_latch_scout, frn_fdis_iu6_i0_type_ap_latch_scout,
      frn_fdis_iu6_i0_type_spv_latch_scout, frn_fdis_iu6_i0_type_st_latch_scout,
      frn_fdis_iu6_i0_async_block_latch_scout, frn_fdis_iu6_i0_np1_flush_latch_scout,
      frn_fdis_iu6_i0_core_block_latch_scout, frn_fdis_iu6_i0_isram_latch_scout,
      frn_fdis_iu6_i0_isload_latch_scout, frn_fdis_iu6_i0_isstore_latch_scout,
      frn_fdis_iu6_i0_instr_latch_scout, frn_fdis_iu6_i0_ifar_latch_scout,
      frn_fdis_iu6_i0_bta_latch_scout, frn_fdis_iu6_i0_br_pred_latch_scout,
      frn_fdis_iu6_i0_bh_update_latch_scout, frn_fdis_iu6_i0_bh0_hist_latch_scout,
      frn_fdis_iu6_i0_bh1_hist_latch_scout, frn_fdis_iu6_i0_bh2_hist_latch_scout,
      frn_fdis_iu6_i0_gshare_latch_scout, frn_fdis_iu6_i0_ls_ptr_latch_scout,
      frn_fdis_iu6_i0_match_latch_scout, frn_fdis_iu6_i0_ilat_latch_scout,
      frn_fdis_iu6_i0_t1_v_latch_scout, frn_fdis_iu6_i0_t1_t_latch_scout,
      frn_fdis_iu6_i0_t1_a_latch_scout, frn_fdis_iu6_i0_t1_p_latch_scout,
      frn_fdis_iu6_i0_t2_v_latch_scout, frn_fdis_iu6_i0_t2_a_latch_scout,
      frn_fdis_iu6_i0_t2_p_latch_scout, frn_fdis_iu6_i0_t2_t_latch_scout,
      frn_fdis_iu6_i0_t3_v_latch_scout, frn_fdis_iu6_i0_t3_a_latch_scout,
      frn_fdis_iu6_i0_t3_p_latch_scout, frn_fdis_iu6_i0_t3_t_latch_scout,
      frn_fdis_iu6_i0_s1_v_latch_scout, frn_fdis_iu6_i0_s1_a_latch_scout,
      frn_fdis_iu6_i0_s1_p_latch_scout, frn_fdis_iu6_i0_s1_itag_latch_scout,
      frn_fdis_iu6_i0_s1_t_latch_scout, frn_fdis_iu6_i0_s2_v_latch_scout,
      frn_fdis_iu6_i0_s2_a_latch_scout, frn_fdis_iu6_i0_s2_p_latch_scout,
      frn_fdis_iu6_i0_s2_itag_latch_scout, frn_fdis_iu6_i0_s2_t_latch_scout,
      frn_fdis_iu6_i0_s3_v_latch_scout, frn_fdis_iu6_i0_s3_a_latch_scout,
      frn_fdis_iu6_i0_s3_p_latch_scout, frn_fdis_iu6_i0_s3_itag_latch_scout,
      frn_fdis_iu6_i0_s3_t_latch_scout, frn_fdis_iu6_i1_vld_latch_scout,
      frn_fdis_iu6_i1_itag_latch_scout, frn_fdis_iu6_i1_ucode_latch_scout,
      frn_fdis_iu6_i1_ucode_cnt_latch_scout, frn_fdis_iu6_i1_fuse_nop_latch_scout,
      frn_fdis_iu6_i1_rte_lq_latch_scout, frn_fdis_iu6_i1_rte_sq_latch_scout,
      frn_fdis_iu6_i1_rte_fx0_latch_scout, frn_fdis_iu6_i1_rte_fx1_latch_scout,
      frn_fdis_iu6_i1_rte_axu0_latch_scout, frn_fdis_iu6_i1_rte_axu1_latch_scout,
      frn_fdis_iu6_i1_valop_latch_scout, frn_fdis_iu6_i1_ord_latch_scout,
      frn_fdis_iu6_i1_cord_latch_scout, frn_fdis_iu6_i1_error_latch_scout,
      frn_fdis_iu6_i1_btb_entry_latch_scout, frn_fdis_iu6_i1_btb_hist_latch_scout,
      frn_fdis_iu6_i1_bta_val_latch_scout, frn_fdis_iu6_i1_fusion_latch_scout,
      frn_fdis_iu6_i1_spec_latch_scout, frn_fdis_iu6_i1_type_fp_latch_scout,
      frn_fdis_iu6_i1_type_ap_latch_scout, frn_fdis_iu6_i1_type_spv_latch_scout,
      frn_fdis_iu6_i1_type_st_latch_scout, frn_fdis_iu6_i1_async_block_latch_scout,
      frn_fdis_iu6_i1_np1_flush_latch_scout, frn_fdis_iu6_i1_core_block_latch_scout,
      frn_fdis_iu6_i1_isram_latch_scout, frn_fdis_iu6_i1_isload_latch_scout,
      frn_fdis_iu6_i1_isstore_latch_scout, frn_fdis_iu6_i1_instr_latch_scout,
      frn_fdis_iu6_i1_ifar_latch_scout, frn_fdis_iu6_i1_bta_latch_scout,
      frn_fdis_iu6_i1_br_pred_latch_scout, frn_fdis_iu6_i1_bh_update_latch_scout,
      frn_fdis_iu6_i1_bh0_hist_latch_scout, frn_fdis_iu6_i1_bh1_hist_latch_scout,
      frn_fdis_iu6_i1_bh2_hist_latch_scout, frn_fdis_iu6_i1_gshare_latch_scout,
      frn_fdis_iu6_i1_ls_ptr_latch_scout, frn_fdis_iu6_i1_match_latch_scout,
      frn_fdis_iu6_i1_ilat_latch_scout, frn_fdis_iu6_i1_t1_v_latch_scout,
      frn_fdis_iu6_i1_t1_t_latch_scout, frn_fdis_iu6_i1_t1_a_latch_scout,
      frn_fdis_iu6_i1_t1_p_latch_scout, frn_fdis_iu6_i1_t2_v_latch_scout,
      frn_fdis_iu6_i1_t2_a_latch_scout, frn_fdis_iu6_i1_t2_p_latch_scout,
      frn_fdis_iu6_i1_t2_t_latch_scout, frn_fdis_iu6_i1_t3_v_latch_scout,
      frn_fdis_iu6_i1_t3_a_latch_scout, frn_fdis_iu6_i1_t3_p_latch_scout,
      frn_fdis_iu6_i1_t3_t_latch_scout, frn_fdis_iu6_i1_s1_v_latch_scout,
      frn_fdis_iu6_i1_s1_a_latch_scout, frn_fdis_iu6_i1_s1_p_latch_scout,
      frn_fdis_iu6_i1_s1_itag_latch_scout, frn_fdis_iu6_i1_s1_t_latch_scout,
      frn_fdis_iu6_i1_s1_dep_hit_latch_scout, frn_fdis_iu6_i1_s2_v_latch_scout,
      frn_fdis_iu6_i1_s2_a_latch_scout, frn_fdis_iu6_i1_s2_p_latch_scout,
      frn_fdis_iu6_i1_s2_itag_latch_scout, frn_fdis_iu6_i1_s2_t_latch_scout,
      frn_fdis_iu6_i1_s2_dep_hit_latch_scout, frn_fdis_iu6_i1_s3_v_latch_scout,
      frn_fdis_iu6_i1_s3_a_latch_scout, frn_fdis_iu6_i1_s3_p_latch_scout,
      frn_fdis_iu6_i1_s3_itag_latch_scout, frn_fdis_iu6_i1_s3_t_latch_scout,
      frn_fdis_iu6_i1_s3_dep_hit_latch_scout, stall_frn_fdis_iu6_i0_vld_latch_scout,
      stall_frn_fdis_iu6_i0_itag_latch_scout, stall_frn_fdis_iu6_i0_ucode_latch_scout,
      stall_frn_fdis_iu6_i0_ucode_cnt_latch_scout, stall_frn_fdis_iu6_i0_fuse_nop_latch_scout,
      stall_frn_fdis_iu6_i0_2ucode_latch_scout, stall_frn_fdis_iu6_i0_rte_lq_latch_scout,
      stall_frn_fdis_iu6_i0_rte_sq_latch_scout, stall_frn_fdis_iu6_i0_rte_fx0_latch_scout,
      stall_frn_fdis_iu6_i0_rte_fx1_latch_scout, stall_frn_fdis_iu6_i0_rte_axu0_latch_scout,
      stall_frn_fdis_iu6_i0_rte_axu1_latch_scout, stall_frn_fdis_iu6_i0_valop_latch_scout,
      stall_frn_fdis_iu6_i0_ord_latch_scout, stall_frn_fdis_iu6_i0_cord_latch_scout,
      stall_frn_fdis_iu6_i0_error_latch_scout, stall_frn_fdis_iu6_i0_btb_entry_latch_scout,
      stall_frn_fdis_iu6_i0_btb_hist_latch_scout, stall_frn_fdis_iu6_i0_bta_val_latch_scout,
      stall_frn_fdis_iu6_i0_fusion_latch_scout, stall_frn_fdis_iu6_i0_spec_latch_scout,
      stall_frn_fdis_iu6_i0_type_fp_latch_scout, stall_frn_fdis_iu6_i0_type_ap_latch_scout,
      stall_frn_fdis_iu6_i0_type_spv_latch_scout, stall_frn_fdis_iu6_i0_type_st_latch_scout,
      stall_frn_fdis_iu6_i0_async_block_latch_scout, stall_frn_fdis_iu6_i0_np1_flush_latch_scout,
      stall_frn_fdis_iu6_i0_core_block_latch_scout, stall_frn_fdis_iu6_i0_isram_latch_scout,
      stall_frn_fdis_iu6_i0_isload_latch_scout, stall_frn_fdis_iu6_i0_isstore_latch_scout,
      stall_frn_fdis_iu6_i0_instr_latch_scout, stall_frn_fdis_iu6_i0_ifar_latch_scout,
      stall_frn_fdis_iu6_i0_bta_latch_scout, stall_frn_fdis_iu6_i0_br_pred_latch_scout,
      stall_frn_fdis_iu6_i0_bh_update_latch_scout, stall_frn_fdis_iu6_i0_bh0_hist_latch_scout,
      stall_frn_fdis_iu6_i0_bh1_hist_latch_scout, stall_frn_fdis_iu6_i0_bh2_hist_latch_scout,
      stall_frn_fdis_iu6_i0_gshare_latch_scout, stall_frn_fdis_iu6_i0_ls_ptr_latch_scout,
      stall_frn_fdis_iu6_i0_match_latch_scout, stall_frn_fdis_iu6_i0_ilat_latch_scout,
      stall_frn_fdis_iu6_i0_t1_v_latch_scout, stall_frn_fdis_iu6_i0_t1_t_latch_scout,
      stall_frn_fdis_iu6_i0_t1_a_latch_scout, stall_frn_fdis_iu6_i0_t1_p_latch_scout,
      stall_frn_fdis_iu6_i0_t2_v_latch_scout, stall_frn_fdis_iu6_i0_t2_a_latch_scout,
      stall_frn_fdis_iu6_i0_t2_p_latch_scout, stall_frn_fdis_iu6_i0_t2_t_latch_scout,
      stall_frn_fdis_iu6_i0_t3_v_latch_scout, stall_frn_fdis_iu6_i0_t3_a_latch_scout,
      stall_frn_fdis_iu6_i0_t3_p_latch_scout, stall_frn_fdis_iu6_i0_t3_t_latch_scout,
      stall_frn_fdis_iu6_i0_s1_v_latch_scout, stall_frn_fdis_iu6_i0_s1_a_latch_scout,
      stall_frn_fdis_iu6_i0_s1_p_latch_scout, stall_frn_fdis_iu6_i0_s1_itag_latch_scout,
      stall_frn_fdis_iu6_i0_s1_t_latch_scout, stall_frn_fdis_iu6_i0_s2_v_latch_scout,
      stall_frn_fdis_iu6_i0_s2_a_latch_scout, stall_frn_fdis_iu6_i0_s2_p_latch_scout,
      stall_frn_fdis_iu6_i0_s2_itag_latch_scout, stall_frn_fdis_iu6_i0_s2_t_latch_scout,
      stall_frn_fdis_iu6_i0_s3_v_latch_scout, stall_frn_fdis_iu6_i0_s3_a_latch_scout,
      stall_frn_fdis_iu6_i0_s3_p_latch_scout, stall_frn_fdis_iu6_i0_s3_itag_latch_scout,
      stall_frn_fdis_iu6_i0_s3_t_latch_scout, stall_frn_fdis_iu6_i1_vld_latch_scout,
      stall_frn_fdis_iu6_i1_itag_latch_scout, stall_frn_fdis_iu6_i1_ucode_latch_scout,
      stall_frn_fdis_iu6_i1_ucode_cnt_latch_scout, stall_frn_fdis_iu6_i1_fuse_nop_latch_scout,
      stall_frn_fdis_iu6_i1_rte_lq_latch_scout, stall_frn_fdis_iu6_i1_rte_sq_latch_scout,
      stall_frn_fdis_iu6_i1_rte_fx0_latch_scout, stall_frn_fdis_iu6_i1_rte_fx1_latch_scout,
      stall_frn_fdis_iu6_i1_rte_axu0_latch_scout, stall_frn_fdis_iu6_i1_rte_axu1_latch_scout,
      stall_frn_fdis_iu6_i1_valop_latch_scout, stall_frn_fdis_iu6_i1_ord_latch_scout,
      stall_frn_fdis_iu6_i1_cord_latch_scout, stall_frn_fdis_iu6_i1_error_latch_scout,
      stall_frn_fdis_iu6_i1_btb_entry_latch_scout, stall_frn_fdis_iu6_i1_btb_hist_latch_scout,
      stall_frn_fdis_iu6_i1_bta_val_latch_scout, stall_frn_fdis_iu6_i1_fusion_latch_scout,
      stall_frn_fdis_iu6_i1_spec_latch_scout, stall_frn_fdis_iu6_i1_type_fp_latch_scout,
      stall_frn_fdis_iu6_i1_type_ap_latch_scout, stall_frn_fdis_iu6_i1_type_spv_latch_scout,
      stall_frn_fdis_iu6_i1_type_st_latch_scout, stall_frn_fdis_iu6_i1_async_block_latch_scout,
      stall_frn_fdis_iu6_i1_np1_flush_latch_scout, stall_frn_fdis_iu6_i1_core_block_latch_scout,
      stall_frn_fdis_iu6_i1_isram_latch_scout, stall_frn_fdis_iu6_i1_isload_latch_scout,
      stall_frn_fdis_iu6_i1_isstore_latch_scout, stall_frn_fdis_iu6_i1_instr_latch_scout,
      stall_frn_fdis_iu6_i1_ifar_latch_scout, stall_frn_fdis_iu6_i1_bta_latch_scout,
      stall_frn_fdis_iu6_i1_br_pred_latch_scout, stall_frn_fdis_iu6_i1_bh_update_latch_scout,
      stall_frn_fdis_iu6_i1_bh0_hist_latch_scout, stall_frn_fdis_iu6_i1_bh1_hist_latch_scout,
      stall_frn_fdis_iu6_i1_bh2_hist_latch_scout, stall_frn_fdis_iu6_i1_gshare_latch_scout,
      stall_frn_fdis_iu6_i1_ls_ptr_latch_scout, stall_frn_fdis_iu6_i1_match_latch_scout,
      stall_frn_fdis_iu6_i1_ilat_latch_scout, stall_frn_fdis_iu6_i1_t1_v_latch_scout,
      stall_frn_fdis_iu6_i1_t1_t_latch_scout, stall_frn_fdis_iu6_i1_t1_a_latch_scout,
      stall_frn_fdis_iu6_i1_t1_p_latch_scout, stall_frn_fdis_iu6_i1_t2_v_latch_scout,
      stall_frn_fdis_iu6_i1_t2_a_latch_scout, stall_frn_fdis_iu6_i1_t2_p_latch_scout,
      stall_frn_fdis_iu6_i1_t2_t_latch_scout, stall_frn_fdis_iu6_i1_t3_v_latch_scout,
      stall_frn_fdis_iu6_i1_t3_a_latch_scout, stall_frn_fdis_iu6_i1_t3_p_latch_scout,
      stall_frn_fdis_iu6_i1_t3_t_latch_scout, stall_frn_fdis_iu6_i1_s1_v_latch_scout,
      stall_frn_fdis_iu6_i1_s1_a_latch_scout, stall_frn_fdis_iu6_i1_s1_p_latch_scout,
      stall_frn_fdis_iu6_i1_s1_itag_latch_scout, stall_frn_fdis_iu6_i1_s1_t_latch_scout,
      stall_frn_fdis_iu6_i1_s1_dep_hit_latch_scout, stall_frn_fdis_iu6_i1_s2_v_latch_scout,
      stall_frn_fdis_iu6_i1_s2_a_latch_scout, stall_frn_fdis_iu6_i1_s2_p_latch_scout,
      stall_frn_fdis_iu6_i1_s2_itag_latch_scout, stall_frn_fdis_iu6_i1_s2_t_latch_scout,
      stall_frn_fdis_iu6_i1_s2_dep_hit_latch_scout, stall_frn_fdis_iu6_i1_s3_v_latch_scout,
      stall_frn_fdis_iu6_i1_s3_a_latch_scout, stall_frn_fdis_iu6_i1_s3_p_latch_scout,
      stall_frn_fdis_iu6_i1_s3_itag_latch_scout, stall_frn_fdis_iu6_i1_s3_t_latch_scout,
      stall_frn_fdis_iu6_i1_s3_dep_hit_latch_scout, perf_iu5_stall_latch_scout,
      perf_iu5_cpl_credit_stall_latch_scout, perf_iu5_gpr_credit_stall_latch_scout,
      perf_iu5_cr_credit_stall_latch_scout, perf_iu5_lr_credit_stall_latch_scout,
      perf_iu5_ctr_credit_stall_latch_scout, perf_iu5_xer_credit_stall_latch_scout,
      perf_iu5_br_hold_stall_latch_scout, perf_iu5_axu_hold_stall_latch_scout
    )
  end
end

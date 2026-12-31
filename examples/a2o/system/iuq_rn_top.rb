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
# //* NAME: iuq_rn_top.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_rn_top.v:42 (fixed configuration)
class IuqRnTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn_top"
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
  input :func_scan_in, width: 2
  output :func_scan_out, width: 2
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
  input :spr_high_pri_mask
  input :spr_cpcr_we
  input :spr_cpcr3_cp_cnt, width: 7
  input :spr_cpcr5_cp_cnt, width: 7
  input :spr_single_issue
  output :frn_fdec_iu5_stall
  input :fdis_frn_iu6_stall
  input :cp_rn_i0_axu_exception_val
  input :cp_rn_i0_axu_exception, width: 4
  input :cp_rn_i1_axu_exception_val
  input :cp_rn_i1_axu_exception, width: 4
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

  wire :au_iu_iu5_stall
  wire :iu_au_iu5_send_ok
  wire :iu_au_iu5_next_itag_i0, width: 7
  wire :iu_au_iu5_next_itag_i1, width: 7
  wire :au_iu_iu5_axu0_send_ok
  wire :au_iu_iu5_axu1_send_ok
  wire :au_iu_iu5_i0_t1_p, width: 6
  wire :au_iu_iu5_i0_t2_p, width: 6
  wire :au_iu_iu5_i0_t3_p, width: 6
  wire :au_iu_iu5_i0_s1_p, width: 6
  wire :au_iu_iu5_i0_s2_p, width: 6
  wire :au_iu_iu5_i0_s3_p, width: 6
  wire :au_iu_iu5_i0_s1_itag, width: 7
  wire :au_iu_iu5_i0_s2_itag, width: 7
  wire :au_iu_iu5_i0_s3_itag, width: 7
  wire :au_iu_iu5_i1_t1_p, width: 6
  wire :au_iu_iu5_i1_t2_p, width: 6
  wire :au_iu_iu5_i1_t3_p, width: 6
  wire :au_iu_iu5_i1_s1_p, width: 6
  wire :au_iu_iu5_i1_s2_p, width: 6
  wire :au_iu_iu5_i1_s3_p, width: 6
  wire :au_iu_iu5_i1_s1_itag, width: 7
  wire :au_iu_iu5_i1_s2_itag, width: 7
  wire :au_iu_iu5_i1_s3_itag, width: 7
  wire :au_iu_iu5_i1_s1_dep_hit
  wire :au_iu_iu5_i1_s2_dep_hit
  wire :au_iu_iu5_i1_s3_dep_hit
  wire :fx_rn0_func_scan_in
  wire :fx_rn0_func_scan_out
  wire :axu_rn0_func_scan_in
  wire :axu_rn0_func_scan_out
  wire :axu_rn0_iu_au_iu5_i0_gshare, width: 10
  wire :axu_rn0_iu_au_iu5_i1_gshare, width: 10
  wire :axu_rn0_spr_single_issue

  instance :fx_rn0, IuqRn
  port :vdd => [:fx_rn0, :vdd]
  port :gnd => [:fx_rn0, :gnd]
  port :clk => [:fx_rn0, :clk]
  port :rst => [:fx_rn0, :rst]
  port :pc_iu_func_sl_thold_2 => [:fx_rn0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:fx_rn0, :pc_iu_sg_2]
  port :clkoff_b => [:fx_rn0, :clkoff_b]
  port :act_dis => [:fx_rn0, :act_dis]
  port :tc_ac_ccflush_dc => [:fx_rn0, :tc_ac_ccflush_dc]
  port :d_mode => [:fx_rn0, :d_mode]
  port :delay_lclkr => [:fx_rn0, :delay_lclkr]
  port :mpw1_b => [:fx_rn0, :mpw1_b]
  port :mpw2_b => [:fx_rn0, :mpw2_b]
  port :fx_rn0_func_scan_in => [:fx_rn0, :func_scan_in]
  port [:fx_rn0, :func_scan_out] => :fx_rn0_func_scan_out
  port :spr_high_pri_mask => [:fx_rn0, :spr_high_pri_mask]
  port :spr_cpcr_we => [:fx_rn0, :spr_cpcr_we]
  port :spr_cpcr3_cp_cnt => [:fx_rn0, :spr_cpcr3_cp_cnt]
  port :spr_cpcr5_cp_cnt => [:fx_rn0, :spr_cpcr5_cp_cnt]
  port :spr_single_issue => [:fx_rn0, :spr_single_issue]
  port :pc_iu_event_bus_enable => [:fx_rn0, :pc_iu_event_bus_enable]
  port [:fx_rn0, :perf_iu5_stall] => :perf_iu5_stall
  port [:fx_rn0, :perf_iu5_cpl_credit_stall] => :perf_iu5_cpl_credit_stall
  port [:fx_rn0, :perf_iu5_gpr_credit_stall] => :perf_iu5_gpr_credit_stall
  port [:fx_rn0, :perf_iu5_cr_credit_stall] => :perf_iu5_cr_credit_stall
  port [:fx_rn0, :perf_iu5_lr_credit_stall] => :perf_iu5_lr_credit_stall
  port [:fx_rn0, :perf_iu5_ctr_credit_stall] => :perf_iu5_ctr_credit_stall
  port [:fx_rn0, :perf_iu5_xer_credit_stall] => :perf_iu5_xer_credit_stall
  port [:fx_rn0, :perf_iu5_br_hold_stall] => :perf_iu5_br_hold_stall
  port [:fx_rn0, :perf_iu5_axu_hold_stall] => :perf_iu5_axu_hold_stall
  port :fdec_frn_iu5_i0_vld => [:fx_rn0, :fdec_frn_iu5_i0_vld]
  port :fdec_frn_iu5_i0_ucode => [:fx_rn0, :fdec_frn_iu5_i0_ucode]
  port :fdec_frn_iu5_i0_2ucode => [:fx_rn0, :fdec_frn_iu5_i0_2ucode]
  port :fdec_frn_iu5_i0_fuse_nop => [:fx_rn0, :fdec_frn_iu5_i0_fuse_nop]
  port :fdec_frn_iu5_i0_rte_lq => [:fx_rn0, :fdec_frn_iu5_i0_rte_lq]
  port :fdec_frn_iu5_i0_rte_sq => [:fx_rn0, :fdec_frn_iu5_i0_rte_sq]
  port :fdec_frn_iu5_i0_rte_fx0 => [:fx_rn0, :fdec_frn_iu5_i0_rte_fx0]
  port :fdec_frn_iu5_i0_rte_fx1 => [:fx_rn0, :fdec_frn_iu5_i0_rte_fx1]
  port :fdec_frn_iu5_i0_rte_axu0 => [:fx_rn0, :fdec_frn_iu5_i0_rte_axu0]
  port :fdec_frn_iu5_i0_rte_axu1 => [:fx_rn0, :fdec_frn_iu5_i0_rte_axu1]
  port :fdec_frn_iu5_i0_valop => [:fx_rn0, :fdec_frn_iu5_i0_valop]
  port :fdec_frn_iu5_i0_ord => [:fx_rn0, :fdec_frn_iu5_i0_ord]
  port :fdec_frn_iu5_i0_cord => [:fx_rn0, :fdec_frn_iu5_i0_cord]
  port :fdec_frn_iu5_i0_error => [:fx_rn0, :fdec_frn_iu5_i0_error]
  port :fdec_frn_iu5_i0_btb_entry => [:fx_rn0, :fdec_frn_iu5_i0_btb_entry]
  port :fdec_frn_iu5_i0_btb_hist => [:fx_rn0, :fdec_frn_iu5_i0_btb_hist]
  port :fdec_frn_iu5_i0_bta_val => [:fx_rn0, :fdec_frn_iu5_i0_bta_val]
  port :fdec_frn_iu5_i0_fusion => [:fx_rn0, :fdec_frn_iu5_i0_fusion]
  port :fdec_frn_iu5_i0_spec => [:fx_rn0, :fdec_frn_iu5_i0_spec]
  port :fdec_frn_iu5_i0_type_fp => [:fx_rn0, :fdec_frn_iu5_i0_type_fp]
  port :fdec_frn_iu5_i0_type_ap => [:fx_rn0, :fdec_frn_iu5_i0_type_ap]
  port :fdec_frn_iu5_i0_type_spv => [:fx_rn0, :fdec_frn_iu5_i0_type_spv]
  port :fdec_frn_iu5_i0_type_st => [:fx_rn0, :fdec_frn_iu5_i0_type_st]
  port :fdec_frn_iu5_i0_async_block => [:fx_rn0, :fdec_frn_iu5_i0_async_block]
  port :fdec_frn_iu5_i0_np1_flush => [:fx_rn0, :fdec_frn_iu5_i0_np1_flush]
  port :fdec_frn_iu5_i0_core_block => [:fx_rn0, :fdec_frn_iu5_i0_core_block]
  port :fdec_frn_iu5_i0_isram => [:fx_rn0, :fdec_frn_iu5_i0_isram]
  port :fdec_frn_iu5_i0_isload => [:fx_rn0, :fdec_frn_iu5_i0_isload]
  port :fdec_frn_iu5_i0_isstore => [:fx_rn0, :fdec_frn_iu5_i0_isstore]
  port :fdec_frn_iu5_i0_instr => [:fx_rn0, :fdec_frn_iu5_i0_instr]
  port :fdec_frn_iu5_i0_ifar => [:fx_rn0, :fdec_frn_iu5_i0_ifar]
  port :fdec_frn_iu5_i0_bta => [:fx_rn0, :fdec_frn_iu5_i0_bta]
  port :fdec_frn_iu5_i0_br_pred => [:fx_rn0, :fdec_frn_iu5_i0_br_pred]
  port :fdec_frn_iu5_i0_bh_update => [:fx_rn0, :fdec_frn_iu5_i0_bh_update]
  port :fdec_frn_iu5_i0_bh0_hist => [:fx_rn0, :fdec_frn_iu5_i0_bh0_hist]
  port :fdec_frn_iu5_i0_bh1_hist => [:fx_rn0, :fdec_frn_iu5_i0_bh1_hist]
  port :fdec_frn_iu5_i0_bh2_hist => [:fx_rn0, :fdec_frn_iu5_i0_bh2_hist]
  port :fdec_frn_iu5_i0_gshare => [:fx_rn0, :fdec_frn_iu5_i0_gshare]
  port :fdec_frn_iu5_i0_ls_ptr => [:fx_rn0, :fdec_frn_iu5_i0_ls_ptr]
  port :fdec_frn_iu5_i0_match => [:fx_rn0, :fdec_frn_iu5_i0_match]
  port :fdec_frn_iu5_i0_ilat => [:fx_rn0, :fdec_frn_iu5_i0_ilat]
  port :fdec_frn_iu5_i0_t1_v => [:fx_rn0, :fdec_frn_iu5_i0_t1_v]
  port :fdec_frn_iu5_i0_t1_t => [:fx_rn0, :fdec_frn_iu5_i0_t1_t]
  port :fdec_frn_iu5_i0_t1_a => [:fx_rn0, :fdec_frn_iu5_i0_t1_a]
  port :fdec_frn_iu5_i0_t2_v => [:fx_rn0, :fdec_frn_iu5_i0_t2_v]
  port :fdec_frn_iu5_i0_t2_a => [:fx_rn0, :fdec_frn_iu5_i0_t2_a]
  port :fdec_frn_iu5_i0_t2_t => [:fx_rn0, :fdec_frn_iu5_i0_t2_t]
  port :fdec_frn_iu5_i0_t3_v => [:fx_rn0, :fdec_frn_iu5_i0_t3_v]
  port :fdec_frn_iu5_i0_t3_a => [:fx_rn0, :fdec_frn_iu5_i0_t3_a]
  port :fdec_frn_iu5_i0_t3_t => [:fx_rn0, :fdec_frn_iu5_i0_t3_t]
  port :fdec_frn_iu5_i0_s1_v => [:fx_rn0, :fdec_frn_iu5_i0_s1_v]
  port :fdec_frn_iu5_i0_s1_a => [:fx_rn0, :fdec_frn_iu5_i0_s1_a]
  port :fdec_frn_iu5_i0_s1_t => [:fx_rn0, :fdec_frn_iu5_i0_s1_t]
  port :fdec_frn_iu5_i0_s2_v => [:fx_rn0, :fdec_frn_iu5_i0_s2_v]
  port :fdec_frn_iu5_i0_s2_a => [:fx_rn0, :fdec_frn_iu5_i0_s2_a]
  port :fdec_frn_iu5_i0_s2_t => [:fx_rn0, :fdec_frn_iu5_i0_s2_t]
  port :fdec_frn_iu5_i0_s3_v => [:fx_rn0, :fdec_frn_iu5_i0_s3_v]
  port :fdec_frn_iu5_i0_s3_a => [:fx_rn0, :fdec_frn_iu5_i0_s3_a]
  port :fdec_frn_iu5_i0_s3_t => [:fx_rn0, :fdec_frn_iu5_i0_s3_t]
  port :fdec_frn_iu5_i1_vld => [:fx_rn0, :fdec_frn_iu5_i1_vld]
  port :fdec_frn_iu5_i1_ucode => [:fx_rn0, :fdec_frn_iu5_i1_ucode]
  port :fdec_frn_iu5_i1_fuse_nop => [:fx_rn0, :fdec_frn_iu5_i1_fuse_nop]
  port :fdec_frn_iu5_i1_rte_lq => [:fx_rn0, :fdec_frn_iu5_i1_rte_lq]
  port :fdec_frn_iu5_i1_rte_sq => [:fx_rn0, :fdec_frn_iu5_i1_rte_sq]
  port :fdec_frn_iu5_i1_rte_fx0 => [:fx_rn0, :fdec_frn_iu5_i1_rte_fx0]
  port :fdec_frn_iu5_i1_rte_fx1 => [:fx_rn0, :fdec_frn_iu5_i1_rte_fx1]
  port :fdec_frn_iu5_i1_rte_axu0 => [:fx_rn0, :fdec_frn_iu5_i1_rte_axu0]
  port :fdec_frn_iu5_i1_rte_axu1 => [:fx_rn0, :fdec_frn_iu5_i1_rte_axu1]
  port :fdec_frn_iu5_i1_valop => [:fx_rn0, :fdec_frn_iu5_i1_valop]
  port :fdec_frn_iu5_i1_ord => [:fx_rn0, :fdec_frn_iu5_i1_ord]
  port :fdec_frn_iu5_i1_cord => [:fx_rn0, :fdec_frn_iu5_i1_cord]
  port :fdec_frn_iu5_i1_error => [:fx_rn0, :fdec_frn_iu5_i1_error]
  port :fdec_frn_iu5_i1_btb_entry => [:fx_rn0, :fdec_frn_iu5_i1_btb_entry]
  port :fdec_frn_iu5_i1_btb_hist => [:fx_rn0, :fdec_frn_iu5_i1_btb_hist]
  port :fdec_frn_iu5_i1_bta_val => [:fx_rn0, :fdec_frn_iu5_i1_bta_val]
  port :fdec_frn_iu5_i1_fusion => [:fx_rn0, :fdec_frn_iu5_i1_fusion]
  port :fdec_frn_iu5_i1_spec => [:fx_rn0, :fdec_frn_iu5_i1_spec]
  port :fdec_frn_iu5_i1_type_fp => [:fx_rn0, :fdec_frn_iu5_i1_type_fp]
  port :fdec_frn_iu5_i1_type_ap => [:fx_rn0, :fdec_frn_iu5_i1_type_ap]
  port :fdec_frn_iu5_i1_type_spv => [:fx_rn0, :fdec_frn_iu5_i1_type_spv]
  port :fdec_frn_iu5_i1_type_st => [:fx_rn0, :fdec_frn_iu5_i1_type_st]
  port :fdec_frn_iu5_i1_async_block => [:fx_rn0, :fdec_frn_iu5_i1_async_block]
  port :fdec_frn_iu5_i1_np1_flush => [:fx_rn0, :fdec_frn_iu5_i1_np1_flush]
  port :fdec_frn_iu5_i1_core_block => [:fx_rn0, :fdec_frn_iu5_i1_core_block]
  port :fdec_frn_iu5_i1_isram => [:fx_rn0, :fdec_frn_iu5_i1_isram]
  port :fdec_frn_iu5_i1_isload => [:fx_rn0, :fdec_frn_iu5_i1_isload]
  port :fdec_frn_iu5_i1_isstore => [:fx_rn0, :fdec_frn_iu5_i1_isstore]
  port :fdec_frn_iu5_i1_instr => [:fx_rn0, :fdec_frn_iu5_i1_instr]
  port :fdec_frn_iu5_i1_ifar => [:fx_rn0, :fdec_frn_iu5_i1_ifar]
  port :fdec_frn_iu5_i1_bta => [:fx_rn0, :fdec_frn_iu5_i1_bta]
  port :fdec_frn_iu5_i1_br_pred => [:fx_rn0, :fdec_frn_iu5_i1_br_pred]
  port :fdec_frn_iu5_i1_bh_update => [:fx_rn0, :fdec_frn_iu5_i1_bh_update]
  port :fdec_frn_iu5_i1_bh0_hist => [:fx_rn0, :fdec_frn_iu5_i1_bh0_hist]
  port :fdec_frn_iu5_i1_bh1_hist => [:fx_rn0, :fdec_frn_iu5_i1_bh1_hist]
  port :fdec_frn_iu5_i1_bh2_hist => [:fx_rn0, :fdec_frn_iu5_i1_bh2_hist]
  port :fdec_frn_iu5_i1_gshare => [:fx_rn0, :fdec_frn_iu5_i1_gshare]
  port :fdec_frn_iu5_i1_ls_ptr => [:fx_rn0, :fdec_frn_iu5_i1_ls_ptr]
  port :fdec_frn_iu5_i1_match => [:fx_rn0, :fdec_frn_iu5_i1_match]
  port :fdec_frn_iu5_i1_ilat => [:fx_rn0, :fdec_frn_iu5_i1_ilat]
  port :fdec_frn_iu5_i1_t1_v => [:fx_rn0, :fdec_frn_iu5_i1_t1_v]
  port :fdec_frn_iu5_i1_t1_t => [:fx_rn0, :fdec_frn_iu5_i1_t1_t]
  port :fdec_frn_iu5_i1_t1_a => [:fx_rn0, :fdec_frn_iu5_i1_t1_a]
  port :fdec_frn_iu5_i1_t2_v => [:fx_rn0, :fdec_frn_iu5_i1_t2_v]
  port :fdec_frn_iu5_i1_t2_a => [:fx_rn0, :fdec_frn_iu5_i1_t2_a]
  port :fdec_frn_iu5_i1_t2_t => [:fx_rn0, :fdec_frn_iu5_i1_t2_t]
  port :fdec_frn_iu5_i1_t3_v => [:fx_rn0, :fdec_frn_iu5_i1_t3_v]
  port :fdec_frn_iu5_i1_t3_a => [:fx_rn0, :fdec_frn_iu5_i1_t3_a]
  port :fdec_frn_iu5_i1_t3_t => [:fx_rn0, :fdec_frn_iu5_i1_t3_t]
  port :fdec_frn_iu5_i1_s1_v => [:fx_rn0, :fdec_frn_iu5_i1_s1_v]
  port :fdec_frn_iu5_i1_s1_a => [:fx_rn0, :fdec_frn_iu5_i1_s1_a]
  port :fdec_frn_iu5_i1_s1_t => [:fx_rn0, :fdec_frn_iu5_i1_s1_t]
  port :fdec_frn_iu5_i1_s2_v => [:fx_rn0, :fdec_frn_iu5_i1_s2_v]
  port :fdec_frn_iu5_i1_s2_a => [:fx_rn0, :fdec_frn_iu5_i1_s2_a]
  port :fdec_frn_iu5_i1_s2_t => [:fx_rn0, :fdec_frn_iu5_i1_s2_t]
  port :fdec_frn_iu5_i1_s3_v => [:fx_rn0, :fdec_frn_iu5_i1_s3_v]
  port :fdec_frn_iu5_i1_s3_a => [:fx_rn0, :fdec_frn_iu5_i1_s3_a]
  port :fdec_frn_iu5_i1_s3_t => [:fx_rn0, :fdec_frn_iu5_i1_s3_t]
  port [:fx_rn0, :frn_fdec_iu5_stall] => :frn_fdec_iu5_stall
  port :au_iu_iu5_stall => [:fx_rn0, :au_iu_iu5_stall]
  port :fdis_frn_iu6_stall => [:fx_rn0, :fdis_frn_iu6_stall]
  port :cp_rn_empty => [:fx_rn0, :cp_rn_empty]
  port :cp_rn_i0_v => [:fx_rn0, :cp_rn_i0_v]
  port :cp_rn_i0_itag => [:fx_rn0, :cp_rn_i0_itag]
  port :cp_rn_i0_t1_v => [:fx_rn0, :cp_rn_i0_t1_v]
  port :cp_rn_i0_t1_t => [:fx_rn0, :cp_rn_i0_t1_t]
  port :cp_rn_i0_t1_p => [:fx_rn0, :cp_rn_i0_t1_p]
  port :cp_rn_i0_t1_a => [:fx_rn0, :cp_rn_i0_t1_a]
  port :cp_rn_i0_t2_v => [:fx_rn0, :cp_rn_i0_t2_v]
  port :cp_rn_i0_t2_t => [:fx_rn0, :cp_rn_i0_t2_t]
  port :cp_rn_i0_t2_p => [:fx_rn0, :cp_rn_i0_t2_p]
  port :cp_rn_i0_t2_a => [:fx_rn0, :cp_rn_i0_t2_a]
  port :cp_rn_i0_t3_v => [:fx_rn0, :cp_rn_i0_t3_v]
  port :cp_rn_i0_t3_t => [:fx_rn0, :cp_rn_i0_t3_t]
  port :cp_rn_i0_t3_p => [:fx_rn0, :cp_rn_i0_t3_p]
  port :cp_rn_i0_t3_a => [:fx_rn0, :cp_rn_i0_t3_a]
  port :cp_rn_i1_v => [:fx_rn0, :cp_rn_i1_v]
  port :cp_rn_i1_itag => [:fx_rn0, :cp_rn_i1_itag]
  port :cp_rn_i1_t1_v => [:fx_rn0, :cp_rn_i1_t1_v]
  port :cp_rn_i1_t1_t => [:fx_rn0, :cp_rn_i1_t1_t]
  port :cp_rn_i1_t1_p => [:fx_rn0, :cp_rn_i1_t1_p]
  port :cp_rn_i1_t1_a => [:fx_rn0, :cp_rn_i1_t1_a]
  port :cp_rn_i1_t2_v => [:fx_rn0, :cp_rn_i1_t2_v]
  port :cp_rn_i1_t2_t => [:fx_rn0, :cp_rn_i1_t2_t]
  port :cp_rn_i1_t2_p => [:fx_rn0, :cp_rn_i1_t2_p]
  port :cp_rn_i1_t2_a => [:fx_rn0, :cp_rn_i1_t2_a]
  port :cp_rn_i1_t3_v => [:fx_rn0, :cp_rn_i1_t3_v]
  port :cp_rn_i1_t3_t => [:fx_rn0, :cp_rn_i1_t3_t]
  port :cp_rn_i1_t3_p => [:fx_rn0, :cp_rn_i1_t3_p]
  port :cp_rn_i1_t3_a => [:fx_rn0, :cp_rn_i1_t3_a]
  port :cp_flush => [:fx_rn0, :cp_flush]
  port :cp_flush_into_uc => [:fx_rn0, :cp_flush_into_uc]
  port :br_iu_redirect => [:fx_rn0, :br_iu_redirect]
  port :cp_rn_uc_credit_free => [:fx_rn0, :cp_rn_uc_credit_free]
  port [:fx_rn0, :iu_au_iu5_send_ok] => :iu_au_iu5_send_ok
  port [:fx_rn0, :iu_au_iu5_next_itag_i0] => :iu_au_iu5_next_itag_i0
  port [:fx_rn0, :iu_au_iu5_next_itag_i1] => :iu_au_iu5_next_itag_i1
  port :au_iu_iu5_axu0_send_ok => [:fx_rn0, :au_iu_iu5_axu0_send_ok]
  port :au_iu_iu5_axu1_send_ok => [:fx_rn0, :au_iu_iu5_axu1_send_ok]
  port :au_iu_iu5_i0_t1_p => [:fx_rn0, :au_iu_iu5_i0_t1_p]
  port :au_iu_iu5_i0_t2_p => [:fx_rn0, :au_iu_iu5_i0_t2_p]
  port :au_iu_iu5_i0_t3_p => [:fx_rn0, :au_iu_iu5_i0_t3_p]
  port :au_iu_iu5_i0_s1_p => [:fx_rn0, :au_iu_iu5_i0_s1_p]
  port :au_iu_iu5_i0_s2_p => [:fx_rn0, :au_iu_iu5_i0_s2_p]
  port :au_iu_iu5_i0_s3_p => [:fx_rn0, :au_iu_iu5_i0_s3_p]
  port :au_iu_iu5_i0_s1_itag => [:fx_rn0, :au_iu_iu5_i0_s1_itag]
  port :au_iu_iu5_i0_s2_itag => [:fx_rn0, :au_iu_iu5_i0_s2_itag]
  port :au_iu_iu5_i0_s3_itag => [:fx_rn0, :au_iu_iu5_i0_s3_itag]
  port :au_iu_iu5_i1_t1_p => [:fx_rn0, :au_iu_iu5_i1_t1_p]
  port :au_iu_iu5_i1_t2_p => [:fx_rn0, :au_iu_iu5_i1_t2_p]
  port :au_iu_iu5_i1_t3_p => [:fx_rn0, :au_iu_iu5_i1_t3_p]
  port :au_iu_iu5_i1_s1_p => [:fx_rn0, :au_iu_iu5_i1_s1_p]
  port :au_iu_iu5_i1_s2_p => [:fx_rn0, :au_iu_iu5_i1_s2_p]
  port :au_iu_iu5_i1_s3_p => [:fx_rn0, :au_iu_iu5_i1_s3_p]
  port :au_iu_iu5_i1_s1_dep_hit => [:fx_rn0, :au_iu_iu5_i1_s1_dep_hit]
  port :au_iu_iu5_i1_s2_dep_hit => [:fx_rn0, :au_iu_iu5_i1_s2_dep_hit]
  port :au_iu_iu5_i1_s3_dep_hit => [:fx_rn0, :au_iu_iu5_i1_s3_dep_hit]
  port :au_iu_iu5_i1_s1_itag => [:fx_rn0, :au_iu_iu5_i1_s1_itag]
  port :au_iu_iu5_i1_s2_itag => [:fx_rn0, :au_iu_iu5_i1_s2_itag]
  port :au_iu_iu5_i1_s3_itag => [:fx_rn0, :au_iu_iu5_i1_s3_itag]
  port [:fx_rn0, :frn_fdis_iu6_i0_vld] => :frn_fdis_iu6_i0_vld
  port [:fx_rn0, :frn_fdis_iu6_i0_itag] => :frn_fdis_iu6_i0_itag
  port [:fx_rn0, :frn_fdis_iu6_i0_ucode] => :frn_fdis_iu6_i0_ucode
  port [:fx_rn0, :frn_fdis_iu6_i0_ucode_cnt] => :frn_fdis_iu6_i0_ucode_cnt
  port [:fx_rn0, :frn_fdis_iu6_i0_2ucode] => :frn_fdis_iu6_i0_2ucode
  port [:fx_rn0, :frn_fdis_iu6_i0_fuse_nop] => :frn_fdis_iu6_i0_fuse_nop
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_lq] => :frn_fdis_iu6_i0_rte_lq
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_sq] => :frn_fdis_iu6_i0_rte_sq
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_fx0] => :frn_fdis_iu6_i0_rte_fx0
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_fx1] => :frn_fdis_iu6_i0_rte_fx1
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_axu0] => :frn_fdis_iu6_i0_rte_axu0
  port [:fx_rn0, :frn_fdis_iu6_i0_rte_axu1] => :frn_fdis_iu6_i0_rte_axu1
  port [:fx_rn0, :frn_fdis_iu6_i0_valop] => :frn_fdis_iu6_i0_valop
  port [:fx_rn0, :frn_fdis_iu6_i0_ord] => :frn_fdis_iu6_i0_ord
  port [:fx_rn0, :frn_fdis_iu6_i0_cord] => :frn_fdis_iu6_i0_cord
  port [:fx_rn0, :frn_fdis_iu6_i0_error] => :frn_fdis_iu6_i0_error
  port [:fx_rn0, :frn_fdis_iu6_i0_btb_entry] => :frn_fdis_iu6_i0_btb_entry
  port [:fx_rn0, :frn_fdis_iu6_i0_btb_hist] => :frn_fdis_iu6_i0_btb_hist
  port [:fx_rn0, :frn_fdis_iu6_i0_bta_val] => :frn_fdis_iu6_i0_bta_val
  port [:fx_rn0, :frn_fdis_iu6_i0_fusion] => :frn_fdis_iu6_i0_fusion
  port [:fx_rn0, :frn_fdis_iu6_i0_spec] => :frn_fdis_iu6_i0_spec
  port [:fx_rn0, :frn_fdis_iu6_i0_type_fp] => :frn_fdis_iu6_i0_type_fp
  port [:fx_rn0, :frn_fdis_iu6_i0_type_ap] => :frn_fdis_iu6_i0_type_ap
  port [:fx_rn0, :frn_fdis_iu6_i0_type_spv] => :frn_fdis_iu6_i0_type_spv
  port [:fx_rn0, :frn_fdis_iu6_i0_type_st] => :frn_fdis_iu6_i0_type_st
  port [:fx_rn0, :frn_fdis_iu6_i0_async_block] => :frn_fdis_iu6_i0_async_block
  port [:fx_rn0, :frn_fdis_iu6_i0_np1_flush] => :frn_fdis_iu6_i0_np1_flush
  port [:fx_rn0, :frn_fdis_iu6_i0_core_block] => :frn_fdis_iu6_i0_core_block
  port [:fx_rn0, :frn_fdis_iu6_i0_isram] => :frn_fdis_iu6_i0_isram
  port [:fx_rn0, :frn_fdis_iu6_i0_isload] => :frn_fdis_iu6_i0_isload
  port [:fx_rn0, :frn_fdis_iu6_i0_isstore] => :frn_fdis_iu6_i0_isstore
  port [:fx_rn0, :frn_fdis_iu6_i0_instr] => :frn_fdis_iu6_i0_instr
  port [:fx_rn0, :frn_fdis_iu6_i0_ifar] => :frn_fdis_iu6_i0_ifar
  port [:fx_rn0, :frn_fdis_iu6_i0_bta] => :frn_fdis_iu6_i0_bta
  port [:fx_rn0, :frn_fdis_iu6_i0_br_pred] => :frn_fdis_iu6_i0_br_pred
  port [:fx_rn0, :frn_fdis_iu6_i0_bh_update] => :frn_fdis_iu6_i0_bh_update
  port [:fx_rn0, :frn_fdis_iu6_i0_bh0_hist] => :frn_fdis_iu6_i0_bh0_hist
  port [:fx_rn0, :frn_fdis_iu6_i0_bh1_hist] => :frn_fdis_iu6_i0_bh1_hist
  port [:fx_rn0, :frn_fdis_iu6_i0_bh2_hist] => :frn_fdis_iu6_i0_bh2_hist
  port [:fx_rn0, :frn_fdis_iu6_i0_gshare] => :frn_fdis_iu6_i0_gshare
  port [:fx_rn0, :frn_fdis_iu6_i0_ls_ptr] => :frn_fdis_iu6_i0_ls_ptr
  port [:fx_rn0, :frn_fdis_iu6_i0_match] => :frn_fdis_iu6_i0_match
  port [:fx_rn0, :frn_fdis_iu6_i0_ilat] => :frn_fdis_iu6_i0_ilat
  port [:fx_rn0, :frn_fdis_iu6_i0_t1_v] => :frn_fdis_iu6_i0_t1_v
  port [:fx_rn0, :frn_fdis_iu6_i0_t1_t] => :frn_fdis_iu6_i0_t1_t
  port [:fx_rn0, :frn_fdis_iu6_i0_t1_a] => :frn_fdis_iu6_i0_t1_a
  port [:fx_rn0, :frn_fdis_iu6_i0_t1_p] => :frn_fdis_iu6_i0_t1_p
  port [:fx_rn0, :frn_fdis_iu6_i0_t2_v] => :frn_fdis_iu6_i0_t2_v
  port [:fx_rn0, :frn_fdis_iu6_i0_t2_a] => :frn_fdis_iu6_i0_t2_a
  port [:fx_rn0, :frn_fdis_iu6_i0_t2_p] => :frn_fdis_iu6_i0_t2_p
  port [:fx_rn0, :frn_fdis_iu6_i0_t2_t] => :frn_fdis_iu6_i0_t2_t
  port [:fx_rn0, :frn_fdis_iu6_i0_t3_v] => :frn_fdis_iu6_i0_t3_v
  port [:fx_rn0, :frn_fdis_iu6_i0_t3_a] => :frn_fdis_iu6_i0_t3_a
  port [:fx_rn0, :frn_fdis_iu6_i0_t3_p] => :frn_fdis_iu6_i0_t3_p
  port [:fx_rn0, :frn_fdis_iu6_i0_t3_t] => :frn_fdis_iu6_i0_t3_t
  port [:fx_rn0, :frn_fdis_iu6_i0_s1_v] => :frn_fdis_iu6_i0_s1_v
  port [:fx_rn0, :frn_fdis_iu6_i0_s1_a] => :frn_fdis_iu6_i0_s1_a
  port [:fx_rn0, :frn_fdis_iu6_i0_s1_p] => :frn_fdis_iu6_i0_s1_p
  port [:fx_rn0, :frn_fdis_iu6_i0_s1_itag] => :frn_fdis_iu6_i0_s1_itag
  port [:fx_rn0, :frn_fdis_iu6_i0_s1_t] => :frn_fdis_iu6_i0_s1_t
  port [:fx_rn0, :frn_fdis_iu6_i0_s2_v] => :frn_fdis_iu6_i0_s2_v
  port [:fx_rn0, :frn_fdis_iu6_i0_s2_a] => :frn_fdis_iu6_i0_s2_a
  port [:fx_rn0, :frn_fdis_iu6_i0_s2_p] => :frn_fdis_iu6_i0_s2_p
  port [:fx_rn0, :frn_fdis_iu6_i0_s2_itag] => :frn_fdis_iu6_i0_s2_itag
  port [:fx_rn0, :frn_fdis_iu6_i0_s2_t] => :frn_fdis_iu6_i0_s2_t
  port [:fx_rn0, :frn_fdis_iu6_i0_s3_v] => :frn_fdis_iu6_i0_s3_v
  port [:fx_rn0, :frn_fdis_iu6_i0_s3_a] => :frn_fdis_iu6_i0_s3_a
  port [:fx_rn0, :frn_fdis_iu6_i0_s3_p] => :frn_fdis_iu6_i0_s3_p
  port [:fx_rn0, :frn_fdis_iu6_i0_s3_itag] => :frn_fdis_iu6_i0_s3_itag
  port [:fx_rn0, :frn_fdis_iu6_i0_s3_t] => :frn_fdis_iu6_i0_s3_t
  port [:fx_rn0, :frn_fdis_iu6_i1_vld] => :frn_fdis_iu6_i1_vld
  port [:fx_rn0, :frn_fdis_iu6_i1_itag] => :frn_fdis_iu6_i1_itag
  port [:fx_rn0, :frn_fdis_iu6_i1_ucode] => :frn_fdis_iu6_i1_ucode
  port [:fx_rn0, :frn_fdis_iu6_i1_ucode_cnt] => :frn_fdis_iu6_i1_ucode_cnt
  port [:fx_rn0, :frn_fdis_iu6_i1_fuse_nop] => :frn_fdis_iu6_i1_fuse_nop
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_lq] => :frn_fdis_iu6_i1_rte_lq
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_sq] => :frn_fdis_iu6_i1_rte_sq
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_fx0] => :frn_fdis_iu6_i1_rte_fx0
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_fx1] => :frn_fdis_iu6_i1_rte_fx1
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_axu0] => :frn_fdis_iu6_i1_rte_axu0
  port [:fx_rn0, :frn_fdis_iu6_i1_rte_axu1] => :frn_fdis_iu6_i1_rte_axu1
  port [:fx_rn0, :frn_fdis_iu6_i1_valop] => :frn_fdis_iu6_i1_valop
  port [:fx_rn0, :frn_fdis_iu6_i1_ord] => :frn_fdis_iu6_i1_ord
  port [:fx_rn0, :frn_fdis_iu6_i1_cord] => :frn_fdis_iu6_i1_cord
  port [:fx_rn0, :frn_fdis_iu6_i1_error] => :frn_fdis_iu6_i1_error
  port [:fx_rn0, :frn_fdis_iu6_i1_btb_entry] => :frn_fdis_iu6_i1_btb_entry
  port [:fx_rn0, :frn_fdis_iu6_i1_btb_hist] => :frn_fdis_iu6_i1_btb_hist
  port [:fx_rn0, :frn_fdis_iu6_i1_bta_val] => :frn_fdis_iu6_i1_bta_val
  port [:fx_rn0, :frn_fdis_iu6_i1_fusion] => :frn_fdis_iu6_i1_fusion
  port [:fx_rn0, :frn_fdis_iu6_i1_spec] => :frn_fdis_iu6_i1_spec
  port [:fx_rn0, :frn_fdis_iu6_i1_type_fp] => :frn_fdis_iu6_i1_type_fp
  port [:fx_rn0, :frn_fdis_iu6_i1_type_ap] => :frn_fdis_iu6_i1_type_ap
  port [:fx_rn0, :frn_fdis_iu6_i1_type_spv] => :frn_fdis_iu6_i1_type_spv
  port [:fx_rn0, :frn_fdis_iu6_i1_type_st] => :frn_fdis_iu6_i1_type_st
  port [:fx_rn0, :frn_fdis_iu6_i1_async_block] => :frn_fdis_iu6_i1_async_block
  port [:fx_rn0, :frn_fdis_iu6_i1_np1_flush] => :frn_fdis_iu6_i1_np1_flush
  port [:fx_rn0, :frn_fdis_iu6_i1_core_block] => :frn_fdis_iu6_i1_core_block
  port [:fx_rn0, :frn_fdis_iu6_i1_isram] => :frn_fdis_iu6_i1_isram
  port [:fx_rn0, :frn_fdis_iu6_i1_isload] => :frn_fdis_iu6_i1_isload
  port [:fx_rn0, :frn_fdis_iu6_i1_isstore] => :frn_fdis_iu6_i1_isstore
  port [:fx_rn0, :frn_fdis_iu6_i1_instr] => :frn_fdis_iu6_i1_instr
  port [:fx_rn0, :frn_fdis_iu6_i1_ifar] => :frn_fdis_iu6_i1_ifar
  port [:fx_rn0, :frn_fdis_iu6_i1_bta] => :frn_fdis_iu6_i1_bta
  port [:fx_rn0, :frn_fdis_iu6_i1_br_pred] => :frn_fdis_iu6_i1_br_pred
  port [:fx_rn0, :frn_fdis_iu6_i1_bh_update] => :frn_fdis_iu6_i1_bh_update
  port [:fx_rn0, :frn_fdis_iu6_i1_bh0_hist] => :frn_fdis_iu6_i1_bh0_hist
  port [:fx_rn0, :frn_fdis_iu6_i1_bh1_hist] => :frn_fdis_iu6_i1_bh1_hist
  port [:fx_rn0, :frn_fdis_iu6_i1_bh2_hist] => :frn_fdis_iu6_i1_bh2_hist
  port [:fx_rn0, :frn_fdis_iu6_i1_gshare] => :frn_fdis_iu6_i1_gshare
  port [:fx_rn0, :frn_fdis_iu6_i1_ls_ptr] => :frn_fdis_iu6_i1_ls_ptr
  port [:fx_rn0, :frn_fdis_iu6_i1_match] => :frn_fdis_iu6_i1_match
  port [:fx_rn0, :frn_fdis_iu6_i1_ilat] => :frn_fdis_iu6_i1_ilat
  port [:fx_rn0, :frn_fdis_iu6_i1_t1_v] => :frn_fdis_iu6_i1_t1_v
  port [:fx_rn0, :frn_fdis_iu6_i1_t1_t] => :frn_fdis_iu6_i1_t1_t
  port [:fx_rn0, :frn_fdis_iu6_i1_t1_a] => :frn_fdis_iu6_i1_t1_a
  port [:fx_rn0, :frn_fdis_iu6_i1_t1_p] => :frn_fdis_iu6_i1_t1_p
  port [:fx_rn0, :frn_fdis_iu6_i1_t2_v] => :frn_fdis_iu6_i1_t2_v
  port [:fx_rn0, :frn_fdis_iu6_i1_t2_a] => :frn_fdis_iu6_i1_t2_a
  port [:fx_rn0, :frn_fdis_iu6_i1_t2_p] => :frn_fdis_iu6_i1_t2_p
  port [:fx_rn0, :frn_fdis_iu6_i1_t2_t] => :frn_fdis_iu6_i1_t2_t
  port [:fx_rn0, :frn_fdis_iu6_i1_t3_v] => :frn_fdis_iu6_i1_t3_v
  port [:fx_rn0, :frn_fdis_iu6_i1_t3_a] => :frn_fdis_iu6_i1_t3_a
  port [:fx_rn0, :frn_fdis_iu6_i1_t3_p] => :frn_fdis_iu6_i1_t3_p
  port [:fx_rn0, :frn_fdis_iu6_i1_t3_t] => :frn_fdis_iu6_i1_t3_t
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_v] => :frn_fdis_iu6_i1_s1_v
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_a] => :frn_fdis_iu6_i1_s1_a
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_p] => :frn_fdis_iu6_i1_s1_p
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_itag] => :frn_fdis_iu6_i1_s1_itag
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_t] => :frn_fdis_iu6_i1_s1_t
  port [:fx_rn0, :frn_fdis_iu6_i1_s1_dep_hit] => :frn_fdis_iu6_i1_s1_dep_hit
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_v] => :frn_fdis_iu6_i1_s2_v
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_a] => :frn_fdis_iu6_i1_s2_a
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_p] => :frn_fdis_iu6_i1_s2_p
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_itag] => :frn_fdis_iu6_i1_s2_itag
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_t] => :frn_fdis_iu6_i1_s2_t
  port [:fx_rn0, :frn_fdis_iu6_i1_s2_dep_hit] => :frn_fdis_iu6_i1_s2_dep_hit
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_v] => :frn_fdis_iu6_i1_s3_v
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_a] => :frn_fdis_iu6_i1_s3_a
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_p] => :frn_fdis_iu6_i1_s3_p
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_itag] => :frn_fdis_iu6_i1_s3_itag
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_t] => :frn_fdis_iu6_i1_s3_t
  port [:fx_rn0, :frn_fdis_iu6_i1_s3_dep_hit] => :frn_fdis_iu6_i1_s3_dep_hit

  instance :axu_rn0, IuqAxuFuRn
  port :vdd => [:axu_rn0, :vdd]
  port :gnd => [:axu_rn0, :gnd]
  port :clk => [:axu_rn0, :clk]
  port :rst => [:axu_rn0, :rst]
  port :pc_iu_func_sl_thold_2 => [:axu_rn0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:axu_rn0, :pc_iu_sg_2]
  port :clkoff_b => [:axu_rn0, :clkoff_b]
  port :act_dis => [:axu_rn0, :act_dis]
  port :tc_ac_ccflush_dc => [:axu_rn0, :tc_ac_ccflush_dc]
  port :d_mode => [:axu_rn0, :d_mode]
  port :delay_lclkr => [:axu_rn0, :delay_lclkr]
  port :mpw1_b => [:axu_rn0, :mpw1_b]
  port :mpw2_b => [:axu_rn0, :mpw2_b]
  port :axu_rn0_func_scan_in => [:axu_rn0, :func_scan_in]
  port [:axu_rn0, :func_scan_out] => :axu_rn0_func_scan_out
  port :fdec_frn_iu5_i0_vld => [:axu_rn0, :iu_au_iu5_i0_vld]
  port :fdec_frn_iu5_i0_ucode => [:axu_rn0, :iu_au_iu5_i0_ucode]
  port :fdec_frn_iu5_i0_rte_lq => [:axu_rn0, :iu_au_iu5_i0_rte_lq]
  port :fdec_frn_iu5_i0_rte_sq => [:axu_rn0, :iu_au_iu5_i0_rte_sq]
  port :fdec_frn_iu5_i0_rte_fx0 => [:axu_rn0, :iu_au_iu5_i0_rte_fx0]
  port :fdec_frn_iu5_i0_rte_fx1 => [:axu_rn0, :iu_au_iu5_i0_rte_fx1]
  port :fdec_frn_iu5_i0_rte_axu0 => [:axu_rn0, :iu_au_iu5_i0_rte_axu0]
  port :fdec_frn_iu5_i0_rte_axu1 => [:axu_rn0, :iu_au_iu5_i0_rte_axu1]
  port :fdec_frn_iu5_i0_ord => [:axu_rn0, :iu_au_iu5_i0_ord]
  port :fdec_frn_iu5_i0_cord => [:axu_rn0, :iu_au_iu5_i0_cord]
  port :fdec_frn_iu5_i0_instr => [:axu_rn0, :iu_au_iu5_i0_instr]
  port :fdec_frn_iu5_i0_ifar => [:axu_rn0, :iu_au_iu5_i0_ifar]
  port :axu_rn0_iu_au_iu5_i0_gshare => [:axu_rn0, :iu_au_iu5_i0_gshare]
  port :fdec_frn_iu5_i0_ilat => [:axu_rn0, :iu_au_iu5_i0_ilat]
  port :fdec_frn_iu5_i0_isload => [:axu_rn0, :iu_au_iu5_i0_isload]
  port :fdec_frn_iu5_i0_t1_v => [:axu_rn0, :iu_au_iu5_i0_t1_v]
  port :fdec_frn_iu5_i0_t1_t => [:axu_rn0, :iu_au_iu5_i0_t1_t]
  port :fdec_frn_iu5_i0_t1_a => [:axu_rn0, :iu_au_iu5_i0_t1_a]
  port :fdec_frn_iu5_i0_t2_v => [:axu_rn0, :iu_au_iu5_i0_t2_v]
  port :fdec_frn_iu5_i0_t2_t => [:axu_rn0, :iu_au_iu5_i0_t2_t]
  port :fdec_frn_iu5_i0_t2_a => [:axu_rn0, :iu_au_iu5_i0_t2_a]
  port :fdec_frn_iu5_i0_t3_v => [:axu_rn0, :iu_au_iu5_i0_t3_v]
  port :fdec_frn_iu5_i0_t3_t => [:axu_rn0, :iu_au_iu5_i0_t3_t]
  port :fdec_frn_iu5_i0_t3_a => [:axu_rn0, :iu_au_iu5_i0_t3_a]
  port :fdec_frn_iu5_i0_s1_v => [:axu_rn0, :iu_au_iu5_i0_s1_v]
  port :fdec_frn_iu5_i0_s1_t => [:axu_rn0, :iu_au_iu5_i0_s1_t]
  port :fdec_frn_iu5_i0_s1_a => [:axu_rn0, :iu_au_iu5_i0_s1_a]
  port :fdec_frn_iu5_i0_s2_v => [:axu_rn0, :iu_au_iu5_i0_s2_v]
  port :fdec_frn_iu5_i0_s2_t => [:axu_rn0, :iu_au_iu5_i0_s2_t]
  port :fdec_frn_iu5_i0_s2_a => [:axu_rn0, :iu_au_iu5_i0_s2_a]
  port :fdec_frn_iu5_i0_s3_v => [:axu_rn0, :iu_au_iu5_i0_s3_v]
  port :fdec_frn_iu5_i0_s3_t => [:axu_rn0, :iu_au_iu5_i0_s3_t]
  port :fdec_frn_iu5_i0_s3_a => [:axu_rn0, :iu_au_iu5_i0_s3_a]
  port :fdec_frn_iu5_i1_vld => [:axu_rn0, :iu_au_iu5_i1_vld]
  port :fdec_frn_iu5_i1_ucode => [:axu_rn0, :iu_au_iu5_i1_ucode]
  port :fdec_frn_iu5_i1_rte_lq => [:axu_rn0, :iu_au_iu5_i1_rte_lq]
  port :fdec_frn_iu5_i1_rte_sq => [:axu_rn0, :iu_au_iu5_i1_rte_sq]
  port :fdec_frn_iu5_i1_rte_fx0 => [:axu_rn0, :iu_au_iu5_i1_rte_fx0]
  port :fdec_frn_iu5_i1_rte_fx1 => [:axu_rn0, :iu_au_iu5_i1_rte_fx1]
  port :fdec_frn_iu5_i1_rte_axu0 => [:axu_rn0, :iu_au_iu5_i1_rte_axu0]
  port :fdec_frn_iu5_i1_rte_axu1 => [:axu_rn0, :iu_au_iu5_i1_rte_axu1]
  port :fdec_frn_iu5_i1_ord => [:axu_rn0, :iu_au_iu5_i1_ord]
  port :fdec_frn_iu5_i1_cord => [:axu_rn0, :iu_au_iu5_i1_cord]
  port :fdec_frn_iu5_i1_instr => [:axu_rn0, :iu_au_iu5_i1_instr]
  port :fdec_frn_iu5_i1_ifar => [:axu_rn0, :iu_au_iu5_i1_ifar]
  port :axu_rn0_iu_au_iu5_i1_gshare => [:axu_rn0, :iu_au_iu5_i1_gshare]
  port :fdec_frn_iu5_i1_ilat => [:axu_rn0, :iu_au_iu5_i1_ilat]
  port :fdec_frn_iu5_i1_isload => [:axu_rn0, :iu_au_iu5_i1_isload]
  port :fdec_frn_iu5_i1_t1_v => [:axu_rn0, :iu_au_iu5_i1_t1_v]
  port :fdec_frn_iu5_i1_t1_t => [:axu_rn0, :iu_au_iu5_i1_t1_t]
  port :fdec_frn_iu5_i1_t1_a => [:axu_rn0, :iu_au_iu5_i1_t1_a]
  port :fdec_frn_iu5_i1_t2_v => [:axu_rn0, :iu_au_iu5_i1_t2_v]
  port :fdec_frn_iu5_i1_t2_t => [:axu_rn0, :iu_au_iu5_i1_t2_t]
  port :fdec_frn_iu5_i1_t2_a => [:axu_rn0, :iu_au_iu5_i1_t2_a]
  port :fdec_frn_iu5_i1_t3_v => [:axu_rn0, :iu_au_iu5_i1_t3_v]
  port :fdec_frn_iu5_i1_t3_t => [:axu_rn0, :iu_au_iu5_i1_t3_t]
  port :fdec_frn_iu5_i1_t3_a => [:axu_rn0, :iu_au_iu5_i1_t3_a]
  port :fdec_frn_iu5_i1_s1_v => [:axu_rn0, :iu_au_iu5_i1_s1_v]
  port :fdec_frn_iu5_i1_s1_t => [:axu_rn0, :iu_au_iu5_i1_s1_t]
  port :fdec_frn_iu5_i1_s1_a => [:axu_rn0, :iu_au_iu5_i1_s1_a]
  port :fdec_frn_iu5_i1_s2_v => [:axu_rn0, :iu_au_iu5_i1_s2_v]
  port :fdec_frn_iu5_i1_s2_t => [:axu_rn0, :iu_au_iu5_i1_s2_t]
  port :fdec_frn_iu5_i1_s2_a => [:axu_rn0, :iu_au_iu5_i1_s2_a]
  port :fdec_frn_iu5_i1_s3_v => [:axu_rn0, :iu_au_iu5_i1_s3_v]
  port :fdec_frn_iu5_i1_s3_t => [:axu_rn0, :iu_au_iu5_i1_s3_t]
  port :fdec_frn_iu5_i1_s3_a => [:axu_rn0, :iu_au_iu5_i1_s3_a]
  port :axu_rn0_spr_single_issue => [:axu_rn0, :spr_single_issue]
  port [:axu_rn0, :au_iu_iu5_stall] => :au_iu_iu5_stall
  port :cp_rn_i0_axu_exception_val => [:axu_rn0, :cp_rn_i0_axu_exception_val]
  port :cp_rn_i0_axu_exception => [:axu_rn0, :cp_rn_i0_axu_exception]
  port :cp_rn_i0_itag => [:axu_rn0, :cp_rn_i0_itag]
  port :cp_rn_i0_t1_v => [:axu_rn0, :cp_rn_i0_t1_v]
  port :cp_rn_i0_t1_t => [:axu_rn0, :cp_rn_i0_t1_t]
  port :cp_rn_i0_t1_p => [:axu_rn0, :cp_rn_i0_t1_p]
  port :cp_rn_i0_t1_a => [:axu_rn0, :cp_rn_i0_t1_a]
  port :cp_rn_i0_t2_v => [:axu_rn0, :cp_rn_i0_t2_v]
  port :cp_rn_i0_t2_t => [:axu_rn0, :cp_rn_i0_t2_t]
  port :cp_rn_i0_t2_p => [:axu_rn0, :cp_rn_i0_t2_p]
  port :cp_rn_i0_t2_a => [:axu_rn0, :cp_rn_i0_t2_a]
  port :cp_rn_i0_t3_v => [:axu_rn0, :cp_rn_i0_t3_v]
  port :cp_rn_i0_t3_t => [:axu_rn0, :cp_rn_i0_t3_t]
  port :cp_rn_i0_t3_p => [:axu_rn0, :cp_rn_i0_t3_p]
  port :cp_rn_i0_t3_a => [:axu_rn0, :cp_rn_i0_t3_a]
  port :cp_rn_i1_axu_exception_val => [:axu_rn0, :cp_rn_i1_axu_exception_val]
  port :cp_rn_i1_axu_exception => [:axu_rn0, :cp_rn_i1_axu_exception]
  port :cp_rn_i1_itag => [:axu_rn0, :cp_rn_i1_itag]
  port :cp_rn_i1_t1_v => [:axu_rn0, :cp_rn_i1_t1_v]
  port :cp_rn_i1_t1_t => [:axu_rn0, :cp_rn_i1_t1_t]
  port :cp_rn_i1_t1_p => [:axu_rn0, :cp_rn_i1_t1_p]
  port :cp_rn_i1_t1_a => [:axu_rn0, :cp_rn_i1_t1_a]
  port :cp_rn_i1_t2_v => [:axu_rn0, :cp_rn_i1_t2_v]
  port :cp_rn_i1_t2_t => [:axu_rn0, :cp_rn_i1_t2_t]
  port :cp_rn_i1_t2_p => [:axu_rn0, :cp_rn_i1_t2_p]
  port :cp_rn_i1_t2_a => [:axu_rn0, :cp_rn_i1_t2_a]
  port :cp_rn_i1_t3_v => [:axu_rn0, :cp_rn_i1_t3_v]
  port :cp_rn_i1_t3_t => [:axu_rn0, :cp_rn_i1_t3_t]
  port :cp_rn_i1_t3_p => [:axu_rn0, :cp_rn_i1_t3_p]
  port :cp_rn_i1_t3_a => [:axu_rn0, :cp_rn_i1_t3_a]
  port :cp_flush => [:axu_rn0, :cp_flush]
  port :br_iu_redirect => [:axu_rn0, :br_iu_redirect]
  port :iu_au_iu5_send_ok => [:axu_rn0, :iu_au_iu5_send_ok]
  port :iu_au_iu5_next_itag_i0 => [:axu_rn0, :iu_au_iu5_next_itag_i0]
  port :iu_au_iu5_next_itag_i1 => [:axu_rn0, :iu_au_iu5_next_itag_i1]
  port [:axu_rn0, :au_iu_iu5_axu0_send_ok] => :au_iu_iu5_axu0_send_ok
  port [:axu_rn0, :au_iu_iu5_axu1_send_ok] => :au_iu_iu5_axu1_send_ok
  port [:axu_rn0, :au_iu_iu5_i0_t1_p] => :au_iu_iu5_i0_t1_p
  port [:axu_rn0, :au_iu_iu5_i0_t2_p] => :au_iu_iu5_i0_t2_p
  port [:axu_rn0, :au_iu_iu5_i0_t3_p] => :au_iu_iu5_i0_t3_p
  port [:axu_rn0, :au_iu_iu5_i0_s1_p] => :au_iu_iu5_i0_s1_p
  port [:axu_rn0, :au_iu_iu5_i0_s2_p] => :au_iu_iu5_i0_s2_p
  port [:axu_rn0, :au_iu_iu5_i0_s3_p] => :au_iu_iu5_i0_s3_p
  port [:axu_rn0, :au_iu_iu5_i0_s1_itag] => :au_iu_iu5_i0_s1_itag
  port [:axu_rn0, :au_iu_iu5_i0_s2_itag] => :au_iu_iu5_i0_s2_itag
  port [:axu_rn0, :au_iu_iu5_i0_s3_itag] => :au_iu_iu5_i0_s3_itag
  port [:axu_rn0, :au_iu_iu5_i1_t1_p] => :au_iu_iu5_i1_t1_p
  port [:axu_rn0, :au_iu_iu5_i1_t2_p] => :au_iu_iu5_i1_t2_p
  port [:axu_rn0, :au_iu_iu5_i1_t3_p] => :au_iu_iu5_i1_t3_p
  port [:axu_rn0, :au_iu_iu5_i1_s1_p] => :au_iu_iu5_i1_s1_p
  port [:axu_rn0, :au_iu_iu5_i1_s2_p] => :au_iu_iu5_i1_s2_p
  port [:axu_rn0, :au_iu_iu5_i1_s3_p] => :au_iu_iu5_i1_s3_p
  port [:axu_rn0, :au_iu_iu5_i1_s1_dep_hit] => :au_iu_iu5_i1_s1_dep_hit
  port [:axu_rn0, :au_iu_iu5_i1_s2_dep_hit] => :au_iu_iu5_i1_s2_dep_hit
  port [:axu_rn0, :au_iu_iu5_i1_s3_dep_hit] => :au_iu_iu5_i1_s3_dep_hit
  port [:axu_rn0, :au_iu_iu5_i1_s1_itag] => :au_iu_iu5_i1_s1_itag
  port [:axu_rn0, :au_iu_iu5_i1_s2_itag] => :au_iu_iu5_i1_s2_itag
  port [:axu_rn0, :au_iu_iu5_i1_s3_itag] => :au_iu_iu5_i1_s3_itag

  behavior do
    fx_rn0_func_scan_in <= func_scan_in[1]
    axu_rn0_func_scan_in <= func_scan_in[0]
    axu_rn0_iu_au_iu5_i0_gshare <= fdec_frn_iu5_i0_gshare[17..8]
    axu_rn0_iu_au_iu5_i1_gshare <= fdec_frn_iu5_i1_gshare[17..8]
    axu_rn0_spr_single_issue <= lit(0, width: 1)
    func_scan_out <= cat(fx_rn0_func_scan_out, axu_rn0_func_scan_out)
  end
end

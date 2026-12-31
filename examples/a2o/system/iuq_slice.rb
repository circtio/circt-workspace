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
# //* NAME: iuq_slice.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_slice.v:42 (fixed configuration)
class IuqSlice < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_slice"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in, width: 7
  output :scan_out, width: 7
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
  input :cp_iu_iu4_flush
  input :cp_flush_into_uc
  input :xu_iu_epcr_dgtmi
  input :xu_iu_msrp_uclep
  input :xu_iu_msr_pr
  input :xu_iu_msr_gs
  input :xu_iu_msr_ucle
  input :xu_iu_ccr2_ucode_dis
  input :spr_high_pri_mask
  input :spr_cpcr_we
  input :spr_cpcr3_cp_cnt, width: 7
  input :spr_cpcr5_cp_cnt, width: 7
  input :spr_single_issue
  input :spr_dec_mask, width: 32
  input :spr_dec_match, width: 32
  input :iu_au_config_iucr, width: 8
  input :mm_iu_tlbwe_binv
  output :ib_rm_rdy
  input :rm_ib_iu3_val
  input :rm_ib_iu3_instr, width: 36
  input :uc_ib_iu3_invalid, width: 4
  output :ib_ic_need_fetch, width: 4
  input :bp_ib_iu3_ifar, width: 20
  input :bp_ib_iu3_val, width: 4
  input :bp_ib_iu3_0_instr, width: 70
  input :bp_ib_iu3_1_instr, width: 70
  input :bp_ib_iu3_2_instr, width: 70
  input :bp_ib_iu3_3_instr, width: 70
  input :bp_ib_iu3_bta, width: 20
  output :ib_uc_rdy
  input :uc_ib_val, width: 2
  input :uc_ib_done
  input :uc_ib_instr0, width: 32
  input :uc_ib_instr1, width: 32
  input :uc_ib_ifar0, width: 20
  input :uc_ib_ifar1, width: 20
  input :uc_ib_ext0, width: 4
  input :uc_ib_ext1, width: 4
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
  input :iu_flush
  input :cp_flush
  input :br_iu_redirect
  input :uc_ib_iu3_flush_all
  input :cp_rn_uc_credit_free
  input :fdis_frn_iu6_stall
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
  output :frn_fdis_iu6_i0_btb_entry
  output :frn_fdis_iu6_i0_btb_hist, width: 2
  output :frn_fdis_iu6_i0_bta_val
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
  output :frn_fdis_iu6_i1_btb_entry
  output :frn_fdis_iu6_i1_btb_hist, width: 2
  output :frn_fdis_iu6_i1_bta_val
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

  wire :ib_id_iu4_0_valid
  wire :ib_id_iu4_0_ifar, width: 20
  wire :ib_id_iu4_0_bta, width: 20
  wire :ib_id_iu4_0_instr, width: 70
  wire :ib_id_iu4_0_ucode, width: 3
  wire :ib_id_iu4_0_ucode_ext, width: 4
  wire :ib_id_iu4_0_isram
  wire :ib_id_iu4_0_fuse_val
  wire :ib_id_iu4_0_fuse_data, width: 32
  wire :ib_id_iu4_1_valid
  wire :ib_id_iu4_1_ifar, width: 20
  wire :ib_id_iu4_1_bta, width: 20
  wire :ib_id_iu4_1_instr, width: 70
  wire :ib_id_iu4_1_ucode, width: 3
  wire :ib_id_iu4_1_ucode_ext, width: 4
  wire :ib_id_iu4_1_isram
  wire :ib_id_iu4_1_fuse_val
  wire :ib_id_iu4_1_fuse_data, width: 32
  wire :id_ib_iu4_stall
  wire :fdec_frn_iu5_i0_vld
  wire :fdec_frn_iu5_i0_ucode, width: 3
  wire :fdec_frn_iu5_i0_2ucode
  wire :fdec_frn_iu5_i0_fuse_nop
  wire :fdec_frn_iu5_i0_rte_lq
  wire :fdec_frn_iu5_i0_rte_sq
  wire :fdec_frn_iu5_i0_rte_fx0
  wire :fdec_frn_iu5_i0_rte_fx1
  wire :fdec_frn_iu5_i0_rte_axu0
  wire :fdec_frn_iu5_i0_rte_axu1
  wire :fdec_frn_iu5_i0_valop
  wire :fdec_frn_iu5_i0_ord
  wire :fdec_frn_iu5_i0_cord
  wire :fdec_frn_iu5_i0_error, width: 3
  wire :fdec_frn_iu5_i0_fusion, width: 20
  wire :fdec_frn_iu5_i0_spec
  wire :fdec_frn_iu5_i0_type_fp
  wire :fdec_frn_iu5_i0_type_ap
  wire :fdec_frn_iu5_i0_type_spv
  wire :fdec_frn_iu5_i0_type_st
  wire :fdec_frn_iu5_i0_async_block
  wire :fdec_frn_iu5_i0_np1_flush
  wire :fdec_frn_iu5_i0_core_block
  wire :fdec_frn_iu5_i0_isram
  wire :fdec_frn_iu5_i0_isload
  wire :fdec_frn_iu5_i0_isstore
  wire :fdec_frn_iu5_i0_instr, width: 32
  wire :fdec_frn_iu5_i0_ifar, width: 20
  wire :fdec_frn_iu5_i0_bta, width: 20
  wire :fdec_frn_iu5_i0_ilat, width: 4
  wire :fdec_frn_iu5_i0_t1_v
  wire :fdec_frn_iu5_i0_t1_t, width: 3
  wire :fdec_frn_iu5_i0_t1_a, width: 6
  wire :fdec_frn_iu5_i0_t2_v
  wire :fdec_frn_iu5_i0_t2_a, width: 6
  wire :fdec_frn_iu5_i0_t2_t, width: 3
  wire :fdec_frn_iu5_i0_t3_v
  wire :fdec_frn_iu5_i0_t3_a, width: 6
  wire :fdec_frn_iu5_i0_t3_t, width: 3
  wire :fdec_frn_iu5_i0_s1_v
  wire :fdec_frn_iu5_i0_s1_a, width: 6
  wire :fdec_frn_iu5_i0_s1_t, width: 3
  wire :fdec_frn_iu5_i0_s2_v
  wire :fdec_frn_iu5_i0_s2_a, width: 6
  wire :fdec_frn_iu5_i0_s2_t, width: 3
  wire :fdec_frn_iu5_i0_s3_v
  wire :fdec_frn_iu5_i0_s3_a, width: 6
  wire :fdec_frn_iu5_i0_s3_t, width: 3
  wire :fdec_frn_iu5_i0_br_pred
  wire :fdec_frn_iu5_i0_bh_update
  wire :fdec_frn_iu5_i0_bh0_hist, width: 2
  wire :fdec_frn_iu5_i0_bh1_hist, width: 2
  wire :fdec_frn_iu5_i0_bh2_hist, width: 2
  wire :fdec_frn_iu5_i0_gshare, width: 18
  wire :fdec_frn_iu5_i0_ls_ptr, width: 3
  wire :fdec_frn_iu5_i0_match
  wire :fdec_frn_iu5_i0_btb_entry
  wire :fdec_frn_iu5_i0_btb_hist, width: 2
  wire :fdec_frn_iu5_i0_bta_val
  wire :fdec_frn_iu5_i1_vld
  wire :fdec_frn_iu5_i1_ucode, width: 3
  wire :fdec_frn_iu5_i1_fuse_nop
  wire :fdec_frn_iu5_i1_rte_lq
  wire :fdec_frn_iu5_i1_rte_sq
  wire :fdec_frn_iu5_i1_rte_fx0
  wire :fdec_frn_iu5_i1_rte_fx1
  wire :fdec_frn_iu5_i1_rte_axu0
  wire :fdec_frn_iu5_i1_rte_axu1
  wire :fdec_frn_iu5_i1_valop
  wire :fdec_frn_iu5_i1_ord
  wire :fdec_frn_iu5_i1_cord
  wire :fdec_frn_iu5_i1_error, width: 3
  wire :fdec_frn_iu5_i1_fusion, width: 20
  wire :fdec_frn_iu5_i1_spec
  wire :fdec_frn_iu5_i1_type_fp
  wire :fdec_frn_iu5_i1_type_ap
  wire :fdec_frn_iu5_i1_type_spv
  wire :fdec_frn_iu5_i1_type_st
  wire :fdec_frn_iu5_i1_async_block
  wire :fdec_frn_iu5_i1_np1_flush
  wire :fdec_frn_iu5_i1_core_block
  wire :fdec_frn_iu5_i1_isram
  wire :fdec_frn_iu5_i1_isload
  wire :fdec_frn_iu5_i1_isstore
  wire :fdec_frn_iu5_i1_instr, width: 32
  wire :fdec_frn_iu5_i1_ifar, width: 20
  wire :fdec_frn_iu5_i1_bta, width: 20
  wire :fdec_frn_iu5_i1_ilat, width: 4
  wire :fdec_frn_iu5_i1_t1_v
  wire :fdec_frn_iu5_i1_t1_t, width: 3
  wire :fdec_frn_iu5_i1_t1_a, width: 6
  wire :fdec_frn_iu5_i1_t2_v
  wire :fdec_frn_iu5_i1_t2_a, width: 6
  wire :fdec_frn_iu5_i1_t2_t, width: 3
  wire :fdec_frn_iu5_i1_t3_v
  wire :fdec_frn_iu5_i1_t3_a, width: 6
  wire :fdec_frn_iu5_i1_t3_t, width: 3
  wire :fdec_frn_iu5_i1_s1_v
  wire :fdec_frn_iu5_i1_s1_a, width: 6
  wire :fdec_frn_iu5_i1_s1_t, width: 3
  wire :fdec_frn_iu5_i1_s2_v
  wire :fdec_frn_iu5_i1_s2_a, width: 6
  wire :fdec_frn_iu5_i1_s2_t, width: 3
  wire :fdec_frn_iu5_i1_s3_v
  wire :fdec_frn_iu5_i1_s3_a, width: 6
  wire :fdec_frn_iu5_i1_s3_t, width: 3
  wire :fdec_frn_iu5_i1_br_pred
  wire :fdec_frn_iu5_i1_bh_update
  wire :fdec_frn_iu5_i1_bh0_hist, width: 2
  wire :fdec_frn_iu5_i1_bh1_hist, width: 2
  wire :fdec_frn_iu5_i1_bh2_hist, width: 2
  wire :fdec_frn_iu5_i1_gshare, width: 18
  wire :fdec_frn_iu5_i1_ls_ptr, width: 3
  wire :fdec_frn_iu5_i1_match
  wire :fdec_frn_iu5_i1_btb_entry
  wire :fdec_frn_iu5_i1_btb_hist, width: 2
  wire :fdec_frn_iu5_i1_bta_val
  wire :frn_fdec_iu5_stall
  wire :iuq_ibuf0_scan_in
  wire :iuq_ibuf0_scan_out
  wire :dec_top0_scan_in, width: 4
  wire :dec_top0_scan_out, width: 4
  wire :rn_top0_func_scan_in, width: 2
  wire :rn_top0_func_scan_out, width: 2

  instance :iuq_ibuf0, IuqIbuf
  port :vdd => [:iuq_ibuf0, :vdd]
  port :gnd => [:iuq_ibuf0, :gnd]
  port :clk => [:iuq_ibuf0, :clk]
  port :rst => [:iuq_ibuf0, :rst]
  port :pc_iu_sg_2 => [:iuq_ibuf0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:iuq_ibuf0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:iuq_ibuf0, :clkoff_b]
  port :act_dis => [:iuq_ibuf0, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_ibuf0, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_ibuf0, :d_mode]
  port :delay_lclkr => [:iuq_ibuf0, :delay_lclkr]
  port :mpw1_b => [:iuq_ibuf0, :mpw1_b]
  port :mpw2_b => [:iuq_ibuf0, :mpw2_b]
  port :iuq_ibuf0_scan_in => [:iuq_ibuf0, :scan_in]
  port [:iuq_ibuf0, :scan_out] => :iuq_ibuf0_scan_out
  port [:iuq_ibuf0, :ib_rm_rdy] => :ib_rm_rdy
  port :rm_ib_iu3_val => [:iuq_ibuf0, :rm_ib_iu3_val]
  port :rm_ib_iu3_instr => [:iuq_ibuf0, :rm_ib_iu3_instr]
  port :uc_ib_iu3_invalid => [:iuq_ibuf0, :uc_ib_iu3_invalid]
  port :iu_flush => [:iuq_ibuf0, :cp_iu_iu3_flush]
  port :cp_flush_into_uc => [:iuq_ibuf0, :cp_flush_into_uc]
  port :br_iu_redirect => [:iuq_ibuf0, :br_iu_redirect]
  port :id_ib_iu4_stall => [:iuq_ibuf0, :id_ib_iu4_stall]
  port :uc_ib_iu3_flush_all => [:iuq_ibuf0, :uc_ib_iu3_flush_all]
  port [:iuq_ibuf0, :ib_ic_need_fetch] => :ib_ic_need_fetch
  port :bp_ib_iu3_ifar => [:iuq_ibuf0, :bp_ib_iu3_ifar]
  port :bp_ib_iu3_val => [:iuq_ibuf0, :bp_ib_iu3_val]
  port :bp_ib_iu3_0_instr => [:iuq_ibuf0, :bp_ib_iu3_0_instr]
  port :bp_ib_iu3_1_instr => [:iuq_ibuf0, :bp_ib_iu3_1_instr]
  port :bp_ib_iu3_2_instr => [:iuq_ibuf0, :bp_ib_iu3_2_instr]
  port :bp_ib_iu3_3_instr => [:iuq_ibuf0, :bp_ib_iu3_3_instr]
  port :bp_ib_iu3_bta => [:iuq_ibuf0, :bp_ib_iu3_bta]
  port [:iuq_ibuf0, :ib_uc_rdy] => :ib_uc_rdy
  port :uc_ib_val => [:iuq_ibuf0, :uc_ib_val]
  port :uc_ib_done => [:iuq_ibuf0, :uc_ib_done]
  port :uc_ib_instr0 => [:iuq_ibuf0, :uc_ib_instr0]
  port :uc_ib_instr1 => [:iuq_ibuf0, :uc_ib_instr1]
  port :uc_ib_ifar0 => [:iuq_ibuf0, :uc_ib_ifar0]
  port :uc_ib_ifar1 => [:iuq_ibuf0, :uc_ib_ifar1]
  port :uc_ib_ext0 => [:iuq_ibuf0, :uc_ib_ext0]
  port :uc_ib_ext1 => [:iuq_ibuf0, :uc_ib_ext1]
  port [:iuq_ibuf0, :ib_id_iu4_0_valid] => :ib_id_iu4_0_valid
  port [:iuq_ibuf0, :ib_id_iu4_0_ifar] => :ib_id_iu4_0_ifar
  port [:iuq_ibuf0, :ib_id_iu4_0_bta] => :ib_id_iu4_0_bta
  port [:iuq_ibuf0, :ib_id_iu4_0_instr] => :ib_id_iu4_0_instr
  port [:iuq_ibuf0, :ib_id_iu4_0_ucode] => :ib_id_iu4_0_ucode
  port [:iuq_ibuf0, :ib_id_iu4_0_ucode_ext] => :ib_id_iu4_0_ucode_ext
  port [:iuq_ibuf0, :ib_id_iu4_0_isram] => :ib_id_iu4_0_isram
  port [:iuq_ibuf0, :ib_id_iu4_0_fuse_val] => :ib_id_iu4_0_fuse_val
  port [:iuq_ibuf0, :ib_id_iu4_0_fuse_data] => :ib_id_iu4_0_fuse_data
  port [:iuq_ibuf0, :ib_id_iu4_1_valid] => :ib_id_iu4_1_valid
  port [:iuq_ibuf0, :ib_id_iu4_1_ifar] => :ib_id_iu4_1_ifar
  port [:iuq_ibuf0, :ib_id_iu4_1_bta] => :ib_id_iu4_1_bta
  port [:iuq_ibuf0, :ib_id_iu4_1_instr] => :ib_id_iu4_1_instr
  port [:iuq_ibuf0, :ib_id_iu4_1_ucode] => :ib_id_iu4_1_ucode
  port [:iuq_ibuf0, :ib_id_iu4_1_ucode_ext] => :ib_id_iu4_1_ucode_ext
  port [:iuq_ibuf0, :ib_id_iu4_1_isram] => :ib_id_iu4_1_isram
  port [:iuq_ibuf0, :ib_id_iu4_1_fuse_val] => :ib_id_iu4_1_fuse_val
  port [:iuq_ibuf0, :ib_id_iu4_1_fuse_data] => :ib_id_iu4_1_fuse_data

  instance :dec_top0, IuqDecTop
  port :vdd => [:dec_top0, :vdd]
  port :gnd => [:dec_top0, :gnd]
  port :clk => [:dec_top0, :clk]
  port :rst => [:dec_top0, :rst]
  port :pc_iu_sg_2 => [:dec_top0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:dec_top0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:dec_top0, :clkoff_b]
  port :act_dis => [:dec_top0, :act_dis]
  port :tc_ac_ccflush_dc => [:dec_top0, :tc_ac_ccflush_dc]
  port :d_mode => [:dec_top0, :d_mode]
  port :delay_lclkr => [:dec_top0, :delay_lclkr]
  port :mpw1_b => [:dec_top0, :mpw1_b]
  port :mpw2_b => [:dec_top0, :mpw2_b]
  port :dec_top0_scan_in => [:dec_top0, :scan_in]
  port [:dec_top0, :scan_out] => :dec_top0_scan_out
  port :xu_iu_epcr_dgtmi => [:dec_top0, :xu_iu_epcr_dgtmi]
  port :tc_ac_ccflush_dc => [:dec_top0, :xu_iu_msrp_uclep]
  port :xu_iu_msr_pr => [:dec_top0, :xu_iu_msr_pr]
  port :xu_iu_msr_gs => [:dec_top0, :xu_iu_msr_gs]
  port :xu_iu_msr_ucle => [:dec_top0, :xu_iu_msr_ucle]
  port :xu_iu_ccr2_ucode_dis => [:dec_top0, :xu_iu_ccr2_ucode_dis]
  port :spr_dec_mask => [:dec_top0, :spr_dec_mask]
  port :spr_dec_match => [:dec_top0, :spr_dec_match]
  port :iu_au_config_iucr => [:dec_top0, :iu_au_config_iucr]
  port :mm_iu_tlbwe_binv => [:dec_top0, :mm_iu_tlbwe_binv]
  port :cp_iu_iu4_flush => [:dec_top0, :cp_iu_iu4_flush]
  port :uc_ib_iu3_flush_all => [:dec_top0, :uc_ib_iu3_flush_all]
  port :br_iu_redirect => [:dec_top0, :br_iu_redirect]
  port :ib_id_iu4_0_valid => [:dec_top0, :ib_id_iu4_0_valid]
  port :ib_id_iu4_0_ifar => [:dec_top0, :ib_id_iu4_0_ifar]
  port :ib_id_iu4_0_bta => [:dec_top0, :ib_id_iu4_0_bta]
  port :ib_id_iu4_0_instr => [:dec_top0, :ib_id_iu4_0_instr]
  port :ib_id_iu4_0_ucode => [:dec_top0, :ib_id_iu4_0_ucode]
  port :ib_id_iu4_0_ucode_ext => [:dec_top0, :ib_id_iu4_0_ucode_ext]
  port :ib_id_iu4_0_isram => [:dec_top0, :ib_id_iu4_0_isram]
  port :ib_id_iu4_0_fuse_data => [:dec_top0, :ib_id_iu4_0_fuse_data]
  port :ib_id_iu4_0_fuse_val => [:dec_top0, :ib_id_iu4_0_fuse_val]
  port :ib_id_iu4_1_valid => [:dec_top0, :ib_id_iu4_1_valid]
  port :ib_id_iu4_1_ifar => [:dec_top0, :ib_id_iu4_1_ifar]
  port :ib_id_iu4_1_bta => [:dec_top0, :ib_id_iu4_1_bta]
  port :ib_id_iu4_1_instr => [:dec_top0, :ib_id_iu4_1_instr]
  port :ib_id_iu4_1_ucode => [:dec_top0, :ib_id_iu4_1_ucode]
  port :ib_id_iu4_1_ucode_ext => [:dec_top0, :ib_id_iu4_1_ucode_ext]
  port :ib_id_iu4_1_isram => [:dec_top0, :ib_id_iu4_1_isram]
  port :ib_id_iu4_1_fuse_data => [:dec_top0, :ib_id_iu4_1_fuse_data]
  port :ib_id_iu4_1_fuse_val => [:dec_top0, :ib_id_iu4_1_fuse_val]
  port [:dec_top0, :id_ib_iu4_stall] => :id_ib_iu4_stall
  port [:dec_top0, :fdec_frn_iu5_i0_vld] => :fdec_frn_iu5_i0_vld
  port [:dec_top0, :fdec_frn_iu5_i0_ucode] => :fdec_frn_iu5_i0_ucode
  port [:dec_top0, :fdec_frn_iu5_i0_2ucode] => :fdec_frn_iu5_i0_2ucode
  port [:dec_top0, :fdec_frn_iu5_i0_fuse_nop] => :fdec_frn_iu5_i0_fuse_nop
  port [:dec_top0, :fdec_frn_iu5_i0_rte_lq] => :fdec_frn_iu5_i0_rte_lq
  port [:dec_top0, :fdec_frn_iu5_i0_rte_sq] => :fdec_frn_iu5_i0_rte_sq
  port [:dec_top0, :fdec_frn_iu5_i0_rte_fx0] => :fdec_frn_iu5_i0_rte_fx0
  port [:dec_top0, :fdec_frn_iu5_i0_rte_fx1] => :fdec_frn_iu5_i0_rte_fx1
  port [:dec_top0, :fdec_frn_iu5_i0_rte_axu0] => :fdec_frn_iu5_i0_rte_axu0
  port [:dec_top0, :fdec_frn_iu5_i0_rte_axu1] => :fdec_frn_iu5_i0_rte_axu1
  port [:dec_top0, :fdec_frn_iu5_i0_valop] => :fdec_frn_iu5_i0_valop
  port [:dec_top0, :fdec_frn_iu5_i0_ord] => :fdec_frn_iu5_i0_ord
  port [:dec_top0, :fdec_frn_iu5_i0_cord] => :fdec_frn_iu5_i0_cord
  port [:dec_top0, :fdec_frn_iu5_i0_error] => :fdec_frn_iu5_i0_error
  port [:dec_top0, :fdec_frn_iu5_i0_fusion] => :fdec_frn_iu5_i0_fusion
  port [:dec_top0, :fdec_frn_iu5_i0_spec] => :fdec_frn_iu5_i0_spec
  port [:dec_top0, :fdec_frn_iu5_i0_type_fp] => :fdec_frn_iu5_i0_type_fp
  port [:dec_top0, :fdec_frn_iu5_i0_type_ap] => :fdec_frn_iu5_i0_type_ap
  port [:dec_top0, :fdec_frn_iu5_i0_type_spv] => :fdec_frn_iu5_i0_type_spv
  port [:dec_top0, :fdec_frn_iu5_i0_type_st] => :fdec_frn_iu5_i0_type_st
  port [:dec_top0, :fdec_frn_iu5_i0_async_block] => :fdec_frn_iu5_i0_async_block
  port [:dec_top0, :fdec_frn_iu5_i0_np1_flush] => :fdec_frn_iu5_i0_np1_flush
  port [:dec_top0, :fdec_frn_iu5_i0_core_block] => :fdec_frn_iu5_i0_core_block
  port [:dec_top0, :fdec_frn_iu5_i0_isram] => :fdec_frn_iu5_i0_isram
  port [:dec_top0, :fdec_frn_iu5_i0_isload] => :fdec_frn_iu5_i0_isload
  port [:dec_top0, :fdec_frn_iu5_i0_isstore] => :fdec_frn_iu5_i0_isstore
  port [:dec_top0, :fdec_frn_iu5_i0_instr] => :fdec_frn_iu5_i0_instr
  port [:dec_top0, :fdec_frn_iu5_i0_ifar] => :fdec_frn_iu5_i0_ifar
  port [:dec_top0, :fdec_frn_iu5_i0_bta] => :fdec_frn_iu5_i0_bta
  port [:dec_top0, :fdec_frn_iu5_i0_ilat] => :fdec_frn_iu5_i0_ilat
  port [:dec_top0, :fdec_frn_iu5_i0_t1_v] => :fdec_frn_iu5_i0_t1_v
  port [:dec_top0, :fdec_frn_iu5_i0_t1_t] => :fdec_frn_iu5_i0_t1_t
  port [:dec_top0, :fdec_frn_iu5_i0_t1_a] => :fdec_frn_iu5_i0_t1_a
  port [:dec_top0, :fdec_frn_iu5_i0_t2_v] => :fdec_frn_iu5_i0_t2_v
  port [:dec_top0, :fdec_frn_iu5_i0_t2_a] => :fdec_frn_iu5_i0_t2_a
  port [:dec_top0, :fdec_frn_iu5_i0_t2_t] => :fdec_frn_iu5_i0_t2_t
  port [:dec_top0, :fdec_frn_iu5_i0_t3_v] => :fdec_frn_iu5_i0_t3_v
  port [:dec_top0, :fdec_frn_iu5_i0_t3_a] => :fdec_frn_iu5_i0_t3_a
  port [:dec_top0, :fdec_frn_iu5_i0_t3_t] => :fdec_frn_iu5_i0_t3_t
  port [:dec_top0, :fdec_frn_iu5_i0_s1_v] => :fdec_frn_iu5_i0_s1_v
  port [:dec_top0, :fdec_frn_iu5_i0_s1_a] => :fdec_frn_iu5_i0_s1_a
  port [:dec_top0, :fdec_frn_iu5_i0_s1_t] => :fdec_frn_iu5_i0_s1_t
  port [:dec_top0, :fdec_frn_iu5_i0_s2_v] => :fdec_frn_iu5_i0_s2_v
  port [:dec_top0, :fdec_frn_iu5_i0_s2_a] => :fdec_frn_iu5_i0_s2_a
  port [:dec_top0, :fdec_frn_iu5_i0_s2_t] => :fdec_frn_iu5_i0_s2_t
  port [:dec_top0, :fdec_frn_iu5_i0_s3_v] => :fdec_frn_iu5_i0_s3_v
  port [:dec_top0, :fdec_frn_iu5_i0_s3_a] => :fdec_frn_iu5_i0_s3_a
  port [:dec_top0, :fdec_frn_iu5_i0_s3_t] => :fdec_frn_iu5_i0_s3_t
  port [:dec_top0, :fdec_frn_iu5_i0_br_pred] => :fdec_frn_iu5_i0_br_pred
  port [:dec_top0, :fdec_frn_iu5_i0_bh_update] => :fdec_frn_iu5_i0_bh_update
  port [:dec_top0, :fdec_frn_iu5_i0_bh0_hist] => :fdec_frn_iu5_i0_bh0_hist
  port [:dec_top0, :fdec_frn_iu5_i0_bh1_hist] => :fdec_frn_iu5_i0_bh1_hist
  port [:dec_top0, :fdec_frn_iu5_i0_bh2_hist] => :fdec_frn_iu5_i0_bh2_hist
  port [:dec_top0, :fdec_frn_iu5_i0_gshare] => :fdec_frn_iu5_i0_gshare
  port [:dec_top0, :fdec_frn_iu5_i0_ls_ptr] => :fdec_frn_iu5_i0_ls_ptr
  port [:dec_top0, :fdec_frn_iu5_i0_match] => :fdec_frn_iu5_i0_match
  port [:dec_top0, :fdec_frn_iu5_i0_btb_entry] => :fdec_frn_iu5_i0_btb_entry
  port [:dec_top0, :fdec_frn_iu5_i0_btb_hist] => :fdec_frn_iu5_i0_btb_hist
  port [:dec_top0, :fdec_frn_iu5_i0_bta_val] => :fdec_frn_iu5_i0_bta_val
  port [:dec_top0, :fdec_frn_iu5_i1_vld] => :fdec_frn_iu5_i1_vld
  port [:dec_top0, :fdec_frn_iu5_i1_ucode] => :fdec_frn_iu5_i1_ucode
  port [:dec_top0, :fdec_frn_iu5_i1_fuse_nop] => :fdec_frn_iu5_i1_fuse_nop
  port [:dec_top0, :fdec_frn_iu5_i1_rte_lq] => :fdec_frn_iu5_i1_rte_lq
  port [:dec_top0, :fdec_frn_iu5_i1_rte_sq] => :fdec_frn_iu5_i1_rte_sq
  port [:dec_top0, :fdec_frn_iu5_i1_rte_fx0] => :fdec_frn_iu5_i1_rte_fx0
  port [:dec_top0, :fdec_frn_iu5_i1_rte_fx1] => :fdec_frn_iu5_i1_rte_fx1
  port [:dec_top0, :fdec_frn_iu5_i1_rte_axu0] => :fdec_frn_iu5_i1_rte_axu0
  port [:dec_top0, :fdec_frn_iu5_i1_rte_axu1] => :fdec_frn_iu5_i1_rte_axu1
  port [:dec_top0, :fdec_frn_iu5_i1_valop] => :fdec_frn_iu5_i1_valop
  port [:dec_top0, :fdec_frn_iu5_i1_ord] => :fdec_frn_iu5_i1_ord
  port [:dec_top0, :fdec_frn_iu5_i1_cord] => :fdec_frn_iu5_i1_cord
  port [:dec_top0, :fdec_frn_iu5_i1_error] => :fdec_frn_iu5_i1_error
  port [:dec_top0, :fdec_frn_iu5_i1_fusion] => :fdec_frn_iu5_i1_fusion
  port [:dec_top0, :fdec_frn_iu5_i1_spec] => :fdec_frn_iu5_i1_spec
  port [:dec_top0, :fdec_frn_iu5_i1_type_fp] => :fdec_frn_iu5_i1_type_fp
  port [:dec_top0, :fdec_frn_iu5_i1_type_ap] => :fdec_frn_iu5_i1_type_ap
  port [:dec_top0, :fdec_frn_iu5_i1_type_spv] => :fdec_frn_iu5_i1_type_spv
  port [:dec_top0, :fdec_frn_iu5_i1_type_st] => :fdec_frn_iu5_i1_type_st
  port [:dec_top0, :fdec_frn_iu5_i1_async_block] => :fdec_frn_iu5_i1_async_block
  port [:dec_top0, :fdec_frn_iu5_i1_np1_flush] => :fdec_frn_iu5_i1_np1_flush
  port [:dec_top0, :fdec_frn_iu5_i1_core_block] => :fdec_frn_iu5_i1_core_block
  port [:dec_top0, :fdec_frn_iu5_i1_isram] => :fdec_frn_iu5_i1_isram
  port [:dec_top0, :fdec_frn_iu5_i1_isload] => :fdec_frn_iu5_i1_isload
  port [:dec_top0, :fdec_frn_iu5_i1_isstore] => :fdec_frn_iu5_i1_isstore
  port [:dec_top0, :fdec_frn_iu5_i1_instr] => :fdec_frn_iu5_i1_instr
  port [:dec_top0, :fdec_frn_iu5_i1_ifar] => :fdec_frn_iu5_i1_ifar
  port [:dec_top0, :fdec_frn_iu5_i1_bta] => :fdec_frn_iu5_i1_bta
  port [:dec_top0, :fdec_frn_iu5_i1_ilat] => :fdec_frn_iu5_i1_ilat
  port [:dec_top0, :fdec_frn_iu5_i1_t1_v] => :fdec_frn_iu5_i1_t1_v
  port [:dec_top0, :fdec_frn_iu5_i1_t1_t] => :fdec_frn_iu5_i1_t1_t
  port [:dec_top0, :fdec_frn_iu5_i1_t1_a] => :fdec_frn_iu5_i1_t1_a
  port [:dec_top0, :fdec_frn_iu5_i1_t2_v] => :fdec_frn_iu5_i1_t2_v
  port [:dec_top0, :fdec_frn_iu5_i1_t2_a] => :fdec_frn_iu5_i1_t2_a
  port [:dec_top0, :fdec_frn_iu5_i1_t2_t] => :fdec_frn_iu5_i1_t2_t
  port [:dec_top0, :fdec_frn_iu5_i1_t3_v] => :fdec_frn_iu5_i1_t3_v
  port [:dec_top0, :fdec_frn_iu5_i1_t3_a] => :fdec_frn_iu5_i1_t3_a
  port [:dec_top0, :fdec_frn_iu5_i1_t3_t] => :fdec_frn_iu5_i1_t3_t
  port [:dec_top0, :fdec_frn_iu5_i1_s1_v] => :fdec_frn_iu5_i1_s1_v
  port [:dec_top0, :fdec_frn_iu5_i1_s1_a] => :fdec_frn_iu5_i1_s1_a
  port [:dec_top0, :fdec_frn_iu5_i1_s1_t] => :fdec_frn_iu5_i1_s1_t
  port [:dec_top0, :fdec_frn_iu5_i1_s2_v] => :fdec_frn_iu5_i1_s2_v
  port [:dec_top0, :fdec_frn_iu5_i1_s2_a] => :fdec_frn_iu5_i1_s2_a
  port [:dec_top0, :fdec_frn_iu5_i1_s2_t] => :fdec_frn_iu5_i1_s2_t
  port [:dec_top0, :fdec_frn_iu5_i1_s3_v] => :fdec_frn_iu5_i1_s3_v
  port [:dec_top0, :fdec_frn_iu5_i1_s3_a] => :fdec_frn_iu5_i1_s3_a
  port [:dec_top0, :fdec_frn_iu5_i1_s3_t] => :fdec_frn_iu5_i1_s3_t
  port [:dec_top0, :fdec_frn_iu5_i1_br_pred] => :fdec_frn_iu5_i1_br_pred
  port [:dec_top0, :fdec_frn_iu5_i1_bh_update] => :fdec_frn_iu5_i1_bh_update
  port [:dec_top0, :fdec_frn_iu5_i1_bh0_hist] => :fdec_frn_iu5_i1_bh0_hist
  port [:dec_top0, :fdec_frn_iu5_i1_bh1_hist] => :fdec_frn_iu5_i1_bh1_hist
  port [:dec_top0, :fdec_frn_iu5_i1_bh2_hist] => :fdec_frn_iu5_i1_bh2_hist
  port [:dec_top0, :fdec_frn_iu5_i1_gshare] => :fdec_frn_iu5_i1_gshare
  port [:dec_top0, :fdec_frn_iu5_i1_ls_ptr] => :fdec_frn_iu5_i1_ls_ptr
  port [:dec_top0, :fdec_frn_iu5_i1_match] => :fdec_frn_iu5_i1_match
  port [:dec_top0, :fdec_frn_iu5_i1_btb_entry] => :fdec_frn_iu5_i1_btb_entry
  port [:dec_top0, :fdec_frn_iu5_i1_btb_hist] => :fdec_frn_iu5_i1_btb_hist
  port [:dec_top0, :fdec_frn_iu5_i1_bta_val] => :fdec_frn_iu5_i1_bta_val
  port :frn_fdec_iu5_stall => [:dec_top0, :frn_fdec_iu5_stall]

  instance :rn_top0, IuqRnTop
  port :vdd => [:rn_top0, :vdd]
  port :gnd => [:rn_top0, :gnd]
  port :clk => [:rn_top0, :clk]
  port :rst => [:rn_top0, :rst]
  port :pc_iu_func_sl_thold_2 => [:rn_top0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:rn_top0, :pc_iu_sg_2]
  port :clkoff_b => [:rn_top0, :clkoff_b]
  port :act_dis => [:rn_top0, :act_dis]
  port :tc_ac_ccflush_dc => [:rn_top0, :tc_ac_ccflush_dc]
  port :d_mode => [:rn_top0, :d_mode]
  port :delay_lclkr => [:rn_top0, :delay_lclkr]
  port :mpw1_b => [:rn_top0, :mpw1_b]
  port :mpw2_b => [:rn_top0, :mpw2_b]
  port :rn_top0_func_scan_in => [:rn_top0, :func_scan_in]
  port [:rn_top0, :func_scan_out] => :rn_top0_func_scan_out
  port :pc_iu_event_bus_enable => [:rn_top0, :pc_iu_event_bus_enable]
  port [:rn_top0, :perf_iu5_stall] => :perf_iu5_stall
  port [:rn_top0, :perf_iu5_cpl_credit_stall] => :perf_iu5_cpl_credit_stall
  port [:rn_top0, :perf_iu5_gpr_credit_stall] => :perf_iu5_gpr_credit_stall
  port [:rn_top0, :perf_iu5_cr_credit_stall] => :perf_iu5_cr_credit_stall
  port [:rn_top0, :perf_iu5_lr_credit_stall] => :perf_iu5_lr_credit_stall
  port [:rn_top0, :perf_iu5_ctr_credit_stall] => :perf_iu5_ctr_credit_stall
  port [:rn_top0, :perf_iu5_xer_credit_stall] => :perf_iu5_xer_credit_stall
  port [:rn_top0, :perf_iu5_br_hold_stall] => :perf_iu5_br_hold_stall
  port [:rn_top0, :perf_iu5_axu_hold_stall] => :perf_iu5_axu_hold_stall
  port :fdec_frn_iu5_i0_vld => [:rn_top0, :fdec_frn_iu5_i0_vld]
  port :fdec_frn_iu5_i0_ucode => [:rn_top0, :fdec_frn_iu5_i0_ucode]
  port :fdec_frn_iu5_i0_2ucode => [:rn_top0, :fdec_frn_iu5_i0_2ucode]
  port :fdec_frn_iu5_i0_fuse_nop => [:rn_top0, :fdec_frn_iu5_i0_fuse_nop]
  port :fdec_frn_iu5_i0_rte_lq => [:rn_top0, :fdec_frn_iu5_i0_rte_lq]
  port :fdec_frn_iu5_i0_rte_sq => [:rn_top0, :fdec_frn_iu5_i0_rte_sq]
  port :fdec_frn_iu5_i0_rte_fx0 => [:rn_top0, :fdec_frn_iu5_i0_rte_fx0]
  port :fdec_frn_iu5_i0_rte_fx1 => [:rn_top0, :fdec_frn_iu5_i0_rte_fx1]
  port :fdec_frn_iu5_i0_rte_axu0 => [:rn_top0, :fdec_frn_iu5_i0_rte_axu0]
  port :fdec_frn_iu5_i0_rte_axu1 => [:rn_top0, :fdec_frn_iu5_i0_rte_axu1]
  port :fdec_frn_iu5_i0_valop => [:rn_top0, :fdec_frn_iu5_i0_valop]
  port :fdec_frn_iu5_i0_ord => [:rn_top0, :fdec_frn_iu5_i0_ord]
  port :fdec_frn_iu5_i0_cord => [:rn_top0, :fdec_frn_iu5_i0_cord]
  port :fdec_frn_iu5_i0_error => [:rn_top0, :fdec_frn_iu5_i0_error]
  port :fdec_frn_iu5_i0_btb_entry => [:rn_top0, :fdec_frn_iu5_i0_btb_entry]
  port :fdec_frn_iu5_i0_btb_hist => [:rn_top0, :fdec_frn_iu5_i0_btb_hist]
  port :fdec_frn_iu5_i0_bta_val => [:rn_top0, :fdec_frn_iu5_i0_bta_val]
  port :fdec_frn_iu5_i0_fusion => [:rn_top0, :fdec_frn_iu5_i0_fusion]
  port :fdec_frn_iu5_i0_spec => [:rn_top0, :fdec_frn_iu5_i0_spec]
  port :fdec_frn_iu5_i0_type_fp => [:rn_top0, :fdec_frn_iu5_i0_type_fp]
  port :fdec_frn_iu5_i0_type_ap => [:rn_top0, :fdec_frn_iu5_i0_type_ap]
  port :fdec_frn_iu5_i0_type_spv => [:rn_top0, :fdec_frn_iu5_i0_type_spv]
  port :fdec_frn_iu5_i0_type_st => [:rn_top0, :fdec_frn_iu5_i0_type_st]
  port :fdec_frn_iu5_i0_async_block => [:rn_top0, :fdec_frn_iu5_i0_async_block]
  port :fdec_frn_iu5_i0_np1_flush => [:rn_top0, :fdec_frn_iu5_i0_np1_flush]
  port :fdec_frn_iu5_i0_core_block => [:rn_top0, :fdec_frn_iu5_i0_core_block]
  port :fdec_frn_iu5_i0_isram => [:rn_top0, :fdec_frn_iu5_i0_isram]
  port :fdec_frn_iu5_i0_isload => [:rn_top0, :fdec_frn_iu5_i0_isload]
  port :fdec_frn_iu5_i0_isstore => [:rn_top0, :fdec_frn_iu5_i0_isstore]
  port :fdec_frn_iu5_i0_instr => [:rn_top0, :fdec_frn_iu5_i0_instr]
  port :fdec_frn_iu5_i0_ifar => [:rn_top0, :fdec_frn_iu5_i0_ifar]
  port :fdec_frn_iu5_i0_bta => [:rn_top0, :fdec_frn_iu5_i0_bta]
  port :fdec_frn_iu5_i0_br_pred => [:rn_top0, :fdec_frn_iu5_i0_br_pred]
  port :fdec_frn_iu5_i0_bh_update => [:rn_top0, :fdec_frn_iu5_i0_bh_update]
  port :fdec_frn_iu5_i0_bh0_hist => [:rn_top0, :fdec_frn_iu5_i0_bh0_hist]
  port :fdec_frn_iu5_i0_bh1_hist => [:rn_top0, :fdec_frn_iu5_i0_bh1_hist]
  port :fdec_frn_iu5_i0_bh2_hist => [:rn_top0, :fdec_frn_iu5_i0_bh2_hist]
  port :fdec_frn_iu5_i0_gshare => [:rn_top0, :fdec_frn_iu5_i0_gshare]
  port :fdec_frn_iu5_i0_ls_ptr => [:rn_top0, :fdec_frn_iu5_i0_ls_ptr]
  port :fdec_frn_iu5_i0_match => [:rn_top0, :fdec_frn_iu5_i0_match]
  port :fdec_frn_iu5_i0_ilat => [:rn_top0, :fdec_frn_iu5_i0_ilat]
  port :fdec_frn_iu5_i0_t1_v => [:rn_top0, :fdec_frn_iu5_i0_t1_v]
  port :fdec_frn_iu5_i0_t1_t => [:rn_top0, :fdec_frn_iu5_i0_t1_t]
  port :fdec_frn_iu5_i0_t1_a => [:rn_top0, :fdec_frn_iu5_i0_t1_a]
  port :fdec_frn_iu5_i0_t2_v => [:rn_top0, :fdec_frn_iu5_i0_t2_v]
  port :fdec_frn_iu5_i0_t2_a => [:rn_top0, :fdec_frn_iu5_i0_t2_a]
  port :fdec_frn_iu5_i0_t2_t => [:rn_top0, :fdec_frn_iu5_i0_t2_t]
  port :fdec_frn_iu5_i0_t3_v => [:rn_top0, :fdec_frn_iu5_i0_t3_v]
  port :fdec_frn_iu5_i0_t3_a => [:rn_top0, :fdec_frn_iu5_i0_t3_a]
  port :fdec_frn_iu5_i0_t3_t => [:rn_top0, :fdec_frn_iu5_i0_t3_t]
  port :fdec_frn_iu5_i0_s1_v => [:rn_top0, :fdec_frn_iu5_i0_s1_v]
  port :fdec_frn_iu5_i0_s1_a => [:rn_top0, :fdec_frn_iu5_i0_s1_a]
  port :fdec_frn_iu5_i0_s1_t => [:rn_top0, :fdec_frn_iu5_i0_s1_t]
  port :fdec_frn_iu5_i0_s2_v => [:rn_top0, :fdec_frn_iu5_i0_s2_v]
  port :fdec_frn_iu5_i0_s2_a => [:rn_top0, :fdec_frn_iu5_i0_s2_a]
  port :fdec_frn_iu5_i0_s2_t => [:rn_top0, :fdec_frn_iu5_i0_s2_t]
  port :fdec_frn_iu5_i0_s3_v => [:rn_top0, :fdec_frn_iu5_i0_s3_v]
  port :fdec_frn_iu5_i0_s3_a => [:rn_top0, :fdec_frn_iu5_i0_s3_a]
  port :fdec_frn_iu5_i0_s3_t => [:rn_top0, :fdec_frn_iu5_i0_s3_t]
  port :fdec_frn_iu5_i1_vld => [:rn_top0, :fdec_frn_iu5_i1_vld]
  port :fdec_frn_iu5_i1_ucode => [:rn_top0, :fdec_frn_iu5_i1_ucode]
  port :fdec_frn_iu5_i1_fuse_nop => [:rn_top0, :fdec_frn_iu5_i1_fuse_nop]
  port :fdec_frn_iu5_i1_rte_lq => [:rn_top0, :fdec_frn_iu5_i1_rte_lq]
  port :fdec_frn_iu5_i1_rte_sq => [:rn_top0, :fdec_frn_iu5_i1_rte_sq]
  port :fdec_frn_iu5_i1_rte_fx0 => [:rn_top0, :fdec_frn_iu5_i1_rte_fx0]
  port :fdec_frn_iu5_i1_rte_fx1 => [:rn_top0, :fdec_frn_iu5_i1_rte_fx1]
  port :fdec_frn_iu5_i1_rte_axu0 => [:rn_top0, :fdec_frn_iu5_i1_rte_axu0]
  port :fdec_frn_iu5_i1_rte_axu1 => [:rn_top0, :fdec_frn_iu5_i1_rte_axu1]
  port :fdec_frn_iu5_i1_valop => [:rn_top0, :fdec_frn_iu5_i1_valop]
  port :fdec_frn_iu5_i1_ord => [:rn_top0, :fdec_frn_iu5_i1_ord]
  port :fdec_frn_iu5_i1_cord => [:rn_top0, :fdec_frn_iu5_i1_cord]
  port :fdec_frn_iu5_i1_error => [:rn_top0, :fdec_frn_iu5_i1_error]
  port :fdec_frn_iu5_i1_btb_entry => [:rn_top0, :fdec_frn_iu5_i1_btb_entry]
  port :fdec_frn_iu5_i1_btb_hist => [:rn_top0, :fdec_frn_iu5_i1_btb_hist]
  port :fdec_frn_iu5_i1_bta_val => [:rn_top0, :fdec_frn_iu5_i1_bta_val]
  port :fdec_frn_iu5_i1_fusion => [:rn_top0, :fdec_frn_iu5_i1_fusion]
  port :fdec_frn_iu5_i1_spec => [:rn_top0, :fdec_frn_iu5_i1_spec]
  port :fdec_frn_iu5_i1_type_fp => [:rn_top0, :fdec_frn_iu5_i1_type_fp]
  port :fdec_frn_iu5_i1_type_ap => [:rn_top0, :fdec_frn_iu5_i1_type_ap]
  port :fdec_frn_iu5_i1_type_spv => [:rn_top0, :fdec_frn_iu5_i1_type_spv]
  port :fdec_frn_iu5_i1_type_st => [:rn_top0, :fdec_frn_iu5_i1_type_st]
  port :fdec_frn_iu5_i1_async_block => [:rn_top0, :fdec_frn_iu5_i1_async_block]
  port :fdec_frn_iu5_i1_np1_flush => [:rn_top0, :fdec_frn_iu5_i1_np1_flush]
  port :fdec_frn_iu5_i1_core_block => [:rn_top0, :fdec_frn_iu5_i1_core_block]
  port :fdec_frn_iu5_i1_isram => [:rn_top0, :fdec_frn_iu5_i1_isram]
  port :fdec_frn_iu5_i1_isload => [:rn_top0, :fdec_frn_iu5_i1_isload]
  port :fdec_frn_iu5_i1_isstore => [:rn_top0, :fdec_frn_iu5_i1_isstore]
  port :fdec_frn_iu5_i1_instr => [:rn_top0, :fdec_frn_iu5_i1_instr]
  port :fdec_frn_iu5_i1_ifar => [:rn_top0, :fdec_frn_iu5_i1_ifar]
  port :fdec_frn_iu5_i1_bta => [:rn_top0, :fdec_frn_iu5_i1_bta]
  port :fdec_frn_iu5_i1_br_pred => [:rn_top0, :fdec_frn_iu5_i1_br_pred]
  port :fdec_frn_iu5_i1_bh_update => [:rn_top0, :fdec_frn_iu5_i1_bh_update]
  port :fdec_frn_iu5_i1_bh0_hist => [:rn_top0, :fdec_frn_iu5_i1_bh0_hist]
  port :fdec_frn_iu5_i1_bh1_hist => [:rn_top0, :fdec_frn_iu5_i1_bh1_hist]
  port :fdec_frn_iu5_i1_bh2_hist => [:rn_top0, :fdec_frn_iu5_i1_bh2_hist]
  port :fdec_frn_iu5_i1_gshare => [:rn_top0, :fdec_frn_iu5_i1_gshare]
  port :fdec_frn_iu5_i1_ls_ptr => [:rn_top0, :fdec_frn_iu5_i1_ls_ptr]
  port :fdec_frn_iu5_i1_match => [:rn_top0, :fdec_frn_iu5_i1_match]
  port :fdec_frn_iu5_i1_ilat => [:rn_top0, :fdec_frn_iu5_i1_ilat]
  port :fdec_frn_iu5_i1_t1_v => [:rn_top0, :fdec_frn_iu5_i1_t1_v]
  port :fdec_frn_iu5_i1_t1_t => [:rn_top0, :fdec_frn_iu5_i1_t1_t]
  port :fdec_frn_iu5_i1_t1_a => [:rn_top0, :fdec_frn_iu5_i1_t1_a]
  port :fdec_frn_iu5_i1_t2_v => [:rn_top0, :fdec_frn_iu5_i1_t2_v]
  port :fdec_frn_iu5_i1_t2_a => [:rn_top0, :fdec_frn_iu5_i1_t2_a]
  port :fdec_frn_iu5_i1_t2_t => [:rn_top0, :fdec_frn_iu5_i1_t2_t]
  port :fdec_frn_iu5_i1_t3_v => [:rn_top0, :fdec_frn_iu5_i1_t3_v]
  port :fdec_frn_iu5_i1_t3_a => [:rn_top0, :fdec_frn_iu5_i1_t3_a]
  port :fdec_frn_iu5_i1_t3_t => [:rn_top0, :fdec_frn_iu5_i1_t3_t]
  port :fdec_frn_iu5_i1_s1_v => [:rn_top0, :fdec_frn_iu5_i1_s1_v]
  port :fdec_frn_iu5_i1_s1_a => [:rn_top0, :fdec_frn_iu5_i1_s1_a]
  port :fdec_frn_iu5_i1_s1_t => [:rn_top0, :fdec_frn_iu5_i1_s1_t]
  port :fdec_frn_iu5_i1_s2_v => [:rn_top0, :fdec_frn_iu5_i1_s2_v]
  port :fdec_frn_iu5_i1_s2_a => [:rn_top0, :fdec_frn_iu5_i1_s2_a]
  port :fdec_frn_iu5_i1_s2_t => [:rn_top0, :fdec_frn_iu5_i1_s2_t]
  port :fdec_frn_iu5_i1_s3_v => [:rn_top0, :fdec_frn_iu5_i1_s3_v]
  port :fdec_frn_iu5_i1_s3_a => [:rn_top0, :fdec_frn_iu5_i1_s3_a]
  port :fdec_frn_iu5_i1_s3_t => [:rn_top0, :fdec_frn_iu5_i1_s3_t]
  port :spr_high_pri_mask => [:rn_top0, :spr_high_pri_mask]
  port :spr_cpcr_we => [:rn_top0, :spr_cpcr_we]
  port :spr_cpcr3_cp_cnt => [:rn_top0, :spr_cpcr3_cp_cnt]
  port :spr_cpcr5_cp_cnt => [:rn_top0, :spr_cpcr5_cp_cnt]
  port :spr_single_issue => [:rn_top0, :spr_single_issue]
  port [:rn_top0, :frn_fdec_iu5_stall] => :frn_fdec_iu5_stall
  port :fdis_frn_iu6_stall => [:rn_top0, :fdis_frn_iu6_stall]
  port :cp_rn_i0_axu_exception_val => [:rn_top0, :cp_rn_i0_axu_exception_val]
  port :cp_rn_i0_axu_exception => [:rn_top0, :cp_rn_i0_axu_exception]
  port :cp_rn_i1_axu_exception_val => [:rn_top0, :cp_rn_i1_axu_exception_val]
  port :cp_rn_i1_axu_exception => [:rn_top0, :cp_rn_i1_axu_exception]
  port :cp_rn_empty => [:rn_top0, :cp_rn_empty]
  port :cp_rn_i0_v => [:rn_top0, :cp_rn_i0_v]
  port :cp_rn_i0_itag => [:rn_top0, :cp_rn_i0_itag]
  port :cp_rn_i0_t1_v => [:rn_top0, :cp_rn_i0_t1_v]
  port :cp_rn_i0_t1_t => [:rn_top0, :cp_rn_i0_t1_t]
  port :cp_rn_i0_t1_p => [:rn_top0, :cp_rn_i0_t1_p]
  port :cp_rn_i0_t1_a => [:rn_top0, :cp_rn_i0_t1_a]
  port :cp_rn_i0_t2_v => [:rn_top0, :cp_rn_i0_t2_v]
  port :cp_rn_i0_t2_t => [:rn_top0, :cp_rn_i0_t2_t]
  port :cp_rn_i0_t2_p => [:rn_top0, :cp_rn_i0_t2_p]
  port :cp_rn_i0_t2_a => [:rn_top0, :cp_rn_i0_t2_a]
  port :cp_rn_i0_t3_v => [:rn_top0, :cp_rn_i0_t3_v]
  port :cp_rn_i0_t3_t => [:rn_top0, :cp_rn_i0_t3_t]
  port :cp_rn_i0_t3_p => [:rn_top0, :cp_rn_i0_t3_p]
  port :cp_rn_i0_t3_a => [:rn_top0, :cp_rn_i0_t3_a]
  port :cp_rn_i1_v => [:rn_top0, :cp_rn_i1_v]
  port :cp_rn_i1_itag => [:rn_top0, :cp_rn_i1_itag]
  port :cp_rn_i1_t1_v => [:rn_top0, :cp_rn_i1_t1_v]
  port :cp_rn_i1_t1_t => [:rn_top0, :cp_rn_i1_t1_t]
  port :cp_rn_i1_t1_p => [:rn_top0, :cp_rn_i1_t1_p]
  port :cp_rn_i1_t1_a => [:rn_top0, :cp_rn_i1_t1_a]
  port :cp_rn_i1_t2_v => [:rn_top0, :cp_rn_i1_t2_v]
  port :cp_rn_i1_t2_t => [:rn_top0, :cp_rn_i1_t2_t]
  port :cp_rn_i1_t2_p => [:rn_top0, :cp_rn_i1_t2_p]
  port :cp_rn_i1_t2_a => [:rn_top0, :cp_rn_i1_t2_a]
  port :cp_rn_i1_t3_v => [:rn_top0, :cp_rn_i1_t3_v]
  port :cp_rn_i1_t3_t => [:rn_top0, :cp_rn_i1_t3_t]
  port :cp_rn_i1_t3_p => [:rn_top0, :cp_rn_i1_t3_p]
  port :cp_rn_i1_t3_a => [:rn_top0, :cp_rn_i1_t3_a]
  port :cp_flush => [:rn_top0, :cp_flush]
  port :cp_flush_into_uc => [:rn_top0, :cp_flush_into_uc]
  port :br_iu_redirect => [:rn_top0, :br_iu_redirect]
  port :cp_rn_uc_credit_free => [:rn_top0, :cp_rn_uc_credit_free]
  port [:rn_top0, :frn_fdis_iu6_i0_vld] => :frn_fdis_iu6_i0_vld
  port [:rn_top0, :frn_fdis_iu6_i0_itag] => :frn_fdis_iu6_i0_itag
  port [:rn_top0, :frn_fdis_iu6_i0_ucode] => :frn_fdis_iu6_i0_ucode
  port [:rn_top0, :frn_fdis_iu6_i0_ucode_cnt] => :frn_fdis_iu6_i0_ucode_cnt
  port [:rn_top0, :frn_fdis_iu6_i0_2ucode] => :frn_fdis_iu6_i0_2ucode
  port [:rn_top0, :frn_fdis_iu6_i0_fuse_nop] => :frn_fdis_iu6_i0_fuse_nop
  port [:rn_top0, :frn_fdis_iu6_i0_rte_lq] => :frn_fdis_iu6_i0_rte_lq
  port [:rn_top0, :frn_fdis_iu6_i0_rte_sq] => :frn_fdis_iu6_i0_rte_sq
  port [:rn_top0, :frn_fdis_iu6_i0_rte_fx0] => :frn_fdis_iu6_i0_rte_fx0
  port [:rn_top0, :frn_fdis_iu6_i0_rte_fx1] => :frn_fdis_iu6_i0_rte_fx1
  port [:rn_top0, :frn_fdis_iu6_i0_rte_axu0] => :frn_fdis_iu6_i0_rte_axu0
  port [:rn_top0, :frn_fdis_iu6_i0_rte_axu1] => :frn_fdis_iu6_i0_rte_axu1
  port [:rn_top0, :frn_fdis_iu6_i0_valop] => :frn_fdis_iu6_i0_valop
  port [:rn_top0, :frn_fdis_iu6_i0_ord] => :frn_fdis_iu6_i0_ord
  port [:rn_top0, :frn_fdis_iu6_i0_cord] => :frn_fdis_iu6_i0_cord
  port [:rn_top0, :frn_fdis_iu6_i0_error] => :frn_fdis_iu6_i0_error
  port [:rn_top0, :frn_fdis_iu6_i0_btb_entry] => :frn_fdis_iu6_i0_btb_entry
  port [:rn_top0, :frn_fdis_iu6_i0_btb_hist] => :frn_fdis_iu6_i0_btb_hist
  port [:rn_top0, :frn_fdis_iu6_i0_bta_val] => :frn_fdis_iu6_i0_bta_val
  port [:rn_top0, :frn_fdis_iu6_i0_fusion] => :frn_fdis_iu6_i0_fusion
  port [:rn_top0, :frn_fdis_iu6_i0_spec] => :frn_fdis_iu6_i0_spec
  port [:rn_top0, :frn_fdis_iu6_i0_type_fp] => :frn_fdis_iu6_i0_type_fp
  port [:rn_top0, :frn_fdis_iu6_i0_type_ap] => :frn_fdis_iu6_i0_type_ap
  port [:rn_top0, :frn_fdis_iu6_i0_type_spv] => :frn_fdis_iu6_i0_type_spv
  port [:rn_top0, :frn_fdis_iu6_i0_type_st] => :frn_fdis_iu6_i0_type_st
  port [:rn_top0, :frn_fdis_iu6_i0_async_block] => :frn_fdis_iu6_i0_async_block
  port [:rn_top0, :frn_fdis_iu6_i0_np1_flush] => :frn_fdis_iu6_i0_np1_flush
  port [:rn_top0, :frn_fdis_iu6_i0_core_block] => :frn_fdis_iu6_i0_core_block
  port [:rn_top0, :frn_fdis_iu6_i0_isram] => :frn_fdis_iu6_i0_isram
  port [:rn_top0, :frn_fdis_iu6_i0_isload] => :frn_fdis_iu6_i0_isload
  port [:rn_top0, :frn_fdis_iu6_i0_isstore] => :frn_fdis_iu6_i0_isstore
  port [:rn_top0, :frn_fdis_iu6_i0_instr] => :frn_fdis_iu6_i0_instr
  port [:rn_top0, :frn_fdis_iu6_i0_ifar] => :frn_fdis_iu6_i0_ifar
  port [:rn_top0, :frn_fdis_iu6_i0_bta] => :frn_fdis_iu6_i0_bta
  port [:rn_top0, :frn_fdis_iu6_i0_br_pred] => :frn_fdis_iu6_i0_br_pred
  port [:rn_top0, :frn_fdis_iu6_i0_bh_update] => :frn_fdis_iu6_i0_bh_update
  port [:rn_top0, :frn_fdis_iu6_i0_bh0_hist] => :frn_fdis_iu6_i0_bh0_hist
  port [:rn_top0, :frn_fdis_iu6_i0_bh1_hist] => :frn_fdis_iu6_i0_bh1_hist
  port [:rn_top0, :frn_fdis_iu6_i0_bh2_hist] => :frn_fdis_iu6_i0_bh2_hist
  port [:rn_top0, :frn_fdis_iu6_i0_gshare] => :frn_fdis_iu6_i0_gshare
  port [:rn_top0, :frn_fdis_iu6_i0_ls_ptr] => :frn_fdis_iu6_i0_ls_ptr
  port [:rn_top0, :frn_fdis_iu6_i0_match] => :frn_fdis_iu6_i0_match
  port [:rn_top0, :frn_fdis_iu6_i0_ilat] => :frn_fdis_iu6_i0_ilat
  port [:rn_top0, :frn_fdis_iu6_i0_t1_v] => :frn_fdis_iu6_i0_t1_v
  port [:rn_top0, :frn_fdis_iu6_i0_t1_t] => :frn_fdis_iu6_i0_t1_t
  port [:rn_top0, :frn_fdis_iu6_i0_t1_a] => :frn_fdis_iu6_i0_t1_a
  port [:rn_top0, :frn_fdis_iu6_i0_t1_p] => :frn_fdis_iu6_i0_t1_p
  port [:rn_top0, :frn_fdis_iu6_i0_t2_v] => :frn_fdis_iu6_i0_t2_v
  port [:rn_top0, :frn_fdis_iu6_i0_t2_a] => :frn_fdis_iu6_i0_t2_a
  port [:rn_top0, :frn_fdis_iu6_i0_t2_p] => :frn_fdis_iu6_i0_t2_p
  port [:rn_top0, :frn_fdis_iu6_i0_t2_t] => :frn_fdis_iu6_i0_t2_t
  port [:rn_top0, :frn_fdis_iu6_i0_t3_v] => :frn_fdis_iu6_i0_t3_v
  port [:rn_top0, :frn_fdis_iu6_i0_t3_a] => :frn_fdis_iu6_i0_t3_a
  port [:rn_top0, :frn_fdis_iu6_i0_t3_p] => :frn_fdis_iu6_i0_t3_p
  port [:rn_top0, :frn_fdis_iu6_i0_t3_t] => :frn_fdis_iu6_i0_t3_t
  port [:rn_top0, :frn_fdis_iu6_i0_s1_v] => :frn_fdis_iu6_i0_s1_v
  port [:rn_top0, :frn_fdis_iu6_i0_s1_a] => :frn_fdis_iu6_i0_s1_a
  port [:rn_top0, :frn_fdis_iu6_i0_s1_p] => :frn_fdis_iu6_i0_s1_p
  port [:rn_top0, :frn_fdis_iu6_i0_s1_itag] => :frn_fdis_iu6_i0_s1_itag
  port [:rn_top0, :frn_fdis_iu6_i0_s1_t] => :frn_fdis_iu6_i0_s1_t
  port [:rn_top0, :frn_fdis_iu6_i0_s2_v] => :frn_fdis_iu6_i0_s2_v
  port [:rn_top0, :frn_fdis_iu6_i0_s2_a] => :frn_fdis_iu6_i0_s2_a
  port [:rn_top0, :frn_fdis_iu6_i0_s2_p] => :frn_fdis_iu6_i0_s2_p
  port [:rn_top0, :frn_fdis_iu6_i0_s2_itag] => :frn_fdis_iu6_i0_s2_itag
  port [:rn_top0, :frn_fdis_iu6_i0_s2_t] => :frn_fdis_iu6_i0_s2_t
  port [:rn_top0, :frn_fdis_iu6_i0_s3_v] => :frn_fdis_iu6_i0_s3_v
  port [:rn_top0, :frn_fdis_iu6_i0_s3_a] => :frn_fdis_iu6_i0_s3_a
  port [:rn_top0, :frn_fdis_iu6_i0_s3_p] => :frn_fdis_iu6_i0_s3_p
  port [:rn_top0, :frn_fdis_iu6_i0_s3_itag] => :frn_fdis_iu6_i0_s3_itag
  port [:rn_top0, :frn_fdis_iu6_i0_s3_t] => :frn_fdis_iu6_i0_s3_t
  port [:rn_top0, :frn_fdis_iu6_i1_vld] => :frn_fdis_iu6_i1_vld
  port [:rn_top0, :frn_fdis_iu6_i1_itag] => :frn_fdis_iu6_i1_itag
  port [:rn_top0, :frn_fdis_iu6_i1_ucode] => :frn_fdis_iu6_i1_ucode
  port [:rn_top0, :frn_fdis_iu6_i1_ucode_cnt] => :frn_fdis_iu6_i1_ucode_cnt
  port [:rn_top0, :frn_fdis_iu6_i1_fuse_nop] => :frn_fdis_iu6_i1_fuse_nop
  port [:rn_top0, :frn_fdis_iu6_i1_rte_lq] => :frn_fdis_iu6_i1_rte_lq
  port [:rn_top0, :frn_fdis_iu6_i1_rte_sq] => :frn_fdis_iu6_i1_rte_sq
  port [:rn_top0, :frn_fdis_iu6_i1_rte_fx0] => :frn_fdis_iu6_i1_rte_fx0
  port [:rn_top0, :frn_fdis_iu6_i1_rte_fx1] => :frn_fdis_iu6_i1_rte_fx1
  port [:rn_top0, :frn_fdis_iu6_i1_rte_axu0] => :frn_fdis_iu6_i1_rte_axu0
  port [:rn_top0, :frn_fdis_iu6_i1_rte_axu1] => :frn_fdis_iu6_i1_rte_axu1
  port [:rn_top0, :frn_fdis_iu6_i1_valop] => :frn_fdis_iu6_i1_valop
  port [:rn_top0, :frn_fdis_iu6_i1_ord] => :frn_fdis_iu6_i1_ord
  port [:rn_top0, :frn_fdis_iu6_i1_cord] => :frn_fdis_iu6_i1_cord
  port [:rn_top0, :frn_fdis_iu6_i1_error] => :frn_fdis_iu6_i1_error
  port [:rn_top0, :frn_fdis_iu6_i1_btb_entry] => :frn_fdis_iu6_i1_btb_entry
  port [:rn_top0, :frn_fdis_iu6_i1_btb_hist] => :frn_fdis_iu6_i1_btb_hist
  port [:rn_top0, :frn_fdis_iu6_i1_bta_val] => :frn_fdis_iu6_i1_bta_val
  port [:rn_top0, :frn_fdis_iu6_i1_fusion] => :frn_fdis_iu6_i1_fusion
  port [:rn_top0, :frn_fdis_iu6_i1_spec] => :frn_fdis_iu6_i1_spec
  port [:rn_top0, :frn_fdis_iu6_i1_type_fp] => :frn_fdis_iu6_i1_type_fp
  port [:rn_top0, :frn_fdis_iu6_i1_type_ap] => :frn_fdis_iu6_i1_type_ap
  port [:rn_top0, :frn_fdis_iu6_i1_type_spv] => :frn_fdis_iu6_i1_type_spv
  port [:rn_top0, :frn_fdis_iu6_i1_type_st] => :frn_fdis_iu6_i1_type_st
  port [:rn_top0, :frn_fdis_iu6_i1_async_block] => :frn_fdis_iu6_i1_async_block
  port [:rn_top0, :frn_fdis_iu6_i1_np1_flush] => :frn_fdis_iu6_i1_np1_flush
  port [:rn_top0, :frn_fdis_iu6_i1_core_block] => :frn_fdis_iu6_i1_core_block
  port [:rn_top0, :frn_fdis_iu6_i1_isram] => :frn_fdis_iu6_i1_isram
  port [:rn_top0, :frn_fdis_iu6_i1_isload] => :frn_fdis_iu6_i1_isload
  port [:rn_top0, :frn_fdis_iu6_i1_isstore] => :frn_fdis_iu6_i1_isstore
  port [:rn_top0, :frn_fdis_iu6_i1_instr] => :frn_fdis_iu6_i1_instr
  port [:rn_top0, :frn_fdis_iu6_i1_ifar] => :frn_fdis_iu6_i1_ifar
  port [:rn_top0, :frn_fdis_iu6_i1_bta] => :frn_fdis_iu6_i1_bta
  port [:rn_top0, :frn_fdis_iu6_i1_br_pred] => :frn_fdis_iu6_i1_br_pred
  port [:rn_top0, :frn_fdis_iu6_i1_bh_update] => :frn_fdis_iu6_i1_bh_update
  port [:rn_top0, :frn_fdis_iu6_i1_bh0_hist] => :frn_fdis_iu6_i1_bh0_hist
  port [:rn_top0, :frn_fdis_iu6_i1_bh1_hist] => :frn_fdis_iu6_i1_bh1_hist
  port [:rn_top0, :frn_fdis_iu6_i1_bh2_hist] => :frn_fdis_iu6_i1_bh2_hist
  port [:rn_top0, :frn_fdis_iu6_i1_gshare] => :frn_fdis_iu6_i1_gshare
  port [:rn_top0, :frn_fdis_iu6_i1_ls_ptr] => :frn_fdis_iu6_i1_ls_ptr
  port [:rn_top0, :frn_fdis_iu6_i1_match] => :frn_fdis_iu6_i1_match
  port [:rn_top0, :frn_fdis_iu6_i1_ilat] => :frn_fdis_iu6_i1_ilat
  port [:rn_top0, :frn_fdis_iu6_i1_t1_v] => :frn_fdis_iu6_i1_t1_v
  port [:rn_top0, :frn_fdis_iu6_i1_t1_t] => :frn_fdis_iu6_i1_t1_t
  port [:rn_top0, :frn_fdis_iu6_i1_t1_a] => :frn_fdis_iu6_i1_t1_a
  port [:rn_top0, :frn_fdis_iu6_i1_t1_p] => :frn_fdis_iu6_i1_t1_p
  port [:rn_top0, :frn_fdis_iu6_i1_t2_v] => :frn_fdis_iu6_i1_t2_v
  port [:rn_top0, :frn_fdis_iu6_i1_t2_a] => :frn_fdis_iu6_i1_t2_a
  port [:rn_top0, :frn_fdis_iu6_i1_t2_p] => :frn_fdis_iu6_i1_t2_p
  port [:rn_top0, :frn_fdis_iu6_i1_t2_t] => :frn_fdis_iu6_i1_t2_t
  port [:rn_top0, :frn_fdis_iu6_i1_t3_v] => :frn_fdis_iu6_i1_t3_v
  port [:rn_top0, :frn_fdis_iu6_i1_t3_a] => :frn_fdis_iu6_i1_t3_a
  port [:rn_top0, :frn_fdis_iu6_i1_t3_p] => :frn_fdis_iu6_i1_t3_p
  port [:rn_top0, :frn_fdis_iu6_i1_t3_t] => :frn_fdis_iu6_i1_t3_t
  port [:rn_top0, :frn_fdis_iu6_i1_s1_v] => :frn_fdis_iu6_i1_s1_v
  port [:rn_top0, :frn_fdis_iu6_i1_s1_a] => :frn_fdis_iu6_i1_s1_a
  port [:rn_top0, :frn_fdis_iu6_i1_s1_p] => :frn_fdis_iu6_i1_s1_p
  port [:rn_top0, :frn_fdis_iu6_i1_s1_itag] => :frn_fdis_iu6_i1_s1_itag
  port [:rn_top0, :frn_fdis_iu6_i1_s1_t] => :frn_fdis_iu6_i1_s1_t
  port [:rn_top0, :frn_fdis_iu6_i1_s1_dep_hit] => :frn_fdis_iu6_i1_s1_dep_hit
  port [:rn_top0, :frn_fdis_iu6_i1_s2_v] => :frn_fdis_iu6_i1_s2_v
  port [:rn_top0, :frn_fdis_iu6_i1_s2_a] => :frn_fdis_iu6_i1_s2_a
  port [:rn_top0, :frn_fdis_iu6_i1_s2_p] => :frn_fdis_iu6_i1_s2_p
  port [:rn_top0, :frn_fdis_iu6_i1_s2_itag] => :frn_fdis_iu6_i1_s2_itag
  port [:rn_top0, :frn_fdis_iu6_i1_s2_t] => :frn_fdis_iu6_i1_s2_t
  port [:rn_top0, :frn_fdis_iu6_i1_s2_dep_hit] => :frn_fdis_iu6_i1_s2_dep_hit
  port [:rn_top0, :frn_fdis_iu6_i1_s3_v] => :frn_fdis_iu6_i1_s3_v
  port [:rn_top0, :frn_fdis_iu6_i1_s3_a] => :frn_fdis_iu6_i1_s3_a
  port [:rn_top0, :frn_fdis_iu6_i1_s3_p] => :frn_fdis_iu6_i1_s3_p
  port [:rn_top0, :frn_fdis_iu6_i1_s3_itag] => :frn_fdis_iu6_i1_s3_itag
  port [:rn_top0, :frn_fdis_iu6_i1_s3_t] => :frn_fdis_iu6_i1_s3_t
  port [:rn_top0, :frn_fdis_iu6_i1_s3_dep_hit] => :frn_fdis_iu6_i1_s3_dep_hit

  behavior do
    iuq_ibuf0_scan_in <= scan_in[0]
    dec_top0_scan_in <= scan_in[6..3]
    rn_top0_func_scan_in <= scan_in[2..1]
    scan_out <= cat(dec_top0_scan_out, rn_top0_func_scan_out, iuq_ibuf0_scan_out)
  end
end

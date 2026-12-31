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
# //* NAME: iuq_slice_top.vhdl
# //*********************************************************************

# dev/verilog/work/iuq_slice_top.v:40 (fixed configuration)
class IuqSliceTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_slice_top"
  end

  input :clk
  input :rst
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :pc_iu_func_slp_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in, width: 8
  output :scan_out, width: 8
  output :iu_pc_fx0_credit_ok
  output :iu_pc_fx1_credit_ok
  output :iu_pc_axu0_credit_ok
  output :iu_pc_axu1_credit_ok
  output :iu_pc_lq_credit_ok
  output :iu_pc_sq_credit_ok
  input :pc_iu_event_bus_enable
  output :slice_ic_t0_perf_events, width: 21
  input :spr_dec_mask, width: 32
  input :spr_dec_match, width: 32
  input :xu_iu_ccr2_ucode_dis
  input :mm_iu_tlbwe_binv
  input :rm_ib_iu3_instr, width: 36
  input :bp_ib_iu3_t0_ifar, width: 20
  input :bp_ib_iu3_t0_0_instr, width: 70
  input :bp_ib_iu3_t0_1_instr, width: 70
  input :bp_ib_iu3_t0_2_instr, width: 70
  input :bp_ib_iu3_t0_3_instr, width: 70
  input :bp_ib_iu3_t0_bta, width: 20
  input :cp_iu_iu4_flush
  input :cp_flush_into_uc
  input :xu_iu_epcr_dgtmi
  input :xu_iu_msrp_uclep
  input :xu_iu_msr_pr
  input :xu_iu_msr_gs
  input :xu_iu_msr_ucle
  input :spr_single_issue
  input :cp_dis_ivax
  input :mm_iu_flush_req
  output :dp_cp_hold_req
  input :mm_iu_hold_done
  input :mm_iu_bus_snoop_hold_req
  output :dp_cp_bus_snoop_hold_req
  input :mm_iu_bus_snoop_hold_done
  input :mm_iu_tlbi_complete
  input :rv_iu_fx0_credit_free
  input :rv_iu_fx1_credit_free
  input :lq_iu_credit_free
  input :sq_iu_credit_free
  input :axu0_iu_credit_free
  input :axu1_iu_credit_free
  output :ib_rm_rdy
  input :rm_ib_iu3_val
  output :ib_uc_rdy
  input :uc_ib_done
  input :iu_flush
  input :cp_flush
  input :br_iu_redirect
  input :uc_ib_iu3_flush_all
  input :cp_rn_uc_credit_free
  input :xu_iu_run_thread
  output :iu_xu_credits_returned
  input :spr_cpcr_we
  input :spr_t0_cpcr2_fx0_cnt, width: 5
  input :spr_t0_cpcr2_fx1_cnt, width: 5
  input :spr_t0_cpcr2_lq_cnt, width: 5
  input :spr_t0_cpcr2_sq_cnt, width: 5
  input :spr_t0_cpcr3_fu0_cnt, width: 5
  input :spr_t0_cpcr3_fu1_cnt, width: 5
  input :spr_t0_cpcr3_cp_cnt, width: 7
  input :spr_t0_cpcr4_fx0_cnt, width: 5
  input :spr_t0_cpcr4_fx1_cnt, width: 5
  input :spr_t0_cpcr4_lq_cnt, width: 5
  input :spr_t0_cpcr4_sq_cnt, width: 5
  input :spr_t0_cpcr5_fu0_cnt, width: 5
  input :spr_t0_cpcr5_fu1_cnt, width: 5
  input :spr_t0_cpcr5_cp_cnt, width: 7
  input :spr_cpcr0_fx0_cnt, width: 5
  input :spr_cpcr0_fx1_cnt, width: 5
  input :spr_cpcr0_lq_cnt, width: 5
  input :spr_cpcr0_sq_cnt, width: 5
  input :spr_cpcr1_fu0_cnt, width: 5
  input :spr_cpcr1_fu1_cnt, width: 5
  input :spr_high_pri_mask
  input :spr_med_pri_mask
  input :spr_t0_low_pri_count, width: 6
  input :iu_au_t0_config_iucr, width: 8
  input :uc_ib_iu3_t0_invalid, width: 4
  input :uc_ib_t0_val, width: 2
  input :uc_ib_t0_instr0, width: 32
  input :uc_ib_t0_instr1, width: 32
  input :uc_ib_t0_ifar0, width: 20
  input :uc_ib_t0_ifar1, width: 20
  input :uc_ib_t0_ext0, width: 4
  input :uc_ib_t0_ext1, width: 4
  input :cp_rn_empty
  input :cp_rn_t0_i0_axu_exception_val
  input :cp_rn_t0_i0_axu_exception, width: 4
  input :cp_rn_t0_i1_axu_exception_val
  input :cp_rn_t0_i1_axu_exception, width: 4
  input :cp_rn_t0_i0_v
  input :cp_rn_t0_i0_itag, width: 7
  input :cp_rn_t0_i0_t1_v
  input :cp_rn_t0_i0_t1_t, width: 3
  input :cp_rn_t0_i0_t1_p, width: 6
  input :cp_rn_t0_i0_t1_a, width: 6
  input :cp_rn_t0_i0_t2_v
  input :cp_rn_t0_i0_t2_t, width: 3
  input :cp_rn_t0_i0_t2_p, width: 6
  input :cp_rn_t0_i0_t2_a, width: 6
  input :cp_rn_t0_i0_t3_v
  input :cp_rn_t0_i0_t3_t, width: 3
  input :cp_rn_t0_i0_t3_p, width: 6
  input :cp_rn_t0_i0_t3_a, width: 6
  input :cp_rn_t0_i1_v
  input :cp_rn_t0_i1_itag, width: 7
  input :cp_rn_t0_i1_t1_v
  input :cp_rn_t0_i1_t1_t, width: 3
  input :cp_rn_t0_i1_t1_p, width: 6
  input :cp_rn_t0_i1_t1_a, width: 6
  input :cp_rn_t0_i1_t2_v
  input :cp_rn_t0_i1_t2_t, width: 3
  input :cp_rn_t0_i1_t2_p, width: 6
  input :cp_rn_t0_i1_t2_a, width: 6
  input :cp_rn_t0_i1_t3_v
  input :cp_rn_t0_i1_t3_t, width: 3
  input :cp_rn_t0_i1_t3_p, width: 6
  input :cp_rn_t0_i1_t3_a, width: 6
  output :iu_rv_iu6_t0_i0_vld
  output :iu_rv_iu6_t0_i0_act
  output :iu_rv_iu6_t0_i0_itag, width: 7
  output :iu_rv_iu6_t0_i0_ucode, width: 3
  output :iu_rv_iu6_t0_i0_ucode_cnt, width: 3
  output :iu_rv_iu6_t0_i0_2ucode
  output :iu_rv_iu6_t0_i0_fuse_nop
  output :iu_rv_iu6_t0_i0_rte_lq
  output :iu_rv_iu6_t0_i0_rte_sq
  output :iu_rv_iu6_t0_i0_rte_fx0
  output :iu_rv_iu6_t0_i0_rte_fx1
  output :iu_rv_iu6_t0_i0_rte_axu0
  output :iu_rv_iu6_t0_i0_rte_axu1
  output :iu_rv_iu6_t0_i0_valop
  output :iu_rv_iu6_t0_i0_ord
  output :iu_rv_iu6_t0_i0_cord
  output :iu_rv_iu6_t0_i0_error, width: 3
  output :iu_rv_iu6_t0_i0_btb_entry
  output :iu_rv_iu6_t0_i0_btb_hist, width: 2
  output :iu_rv_iu6_t0_i0_bta_val
  output :iu_rv_iu6_t0_i0_fusion, width: 20
  output :iu_rv_iu6_t0_i0_spec
  output :iu_rv_iu6_t0_i0_type_fp
  output :iu_rv_iu6_t0_i0_type_ap
  output :iu_rv_iu6_t0_i0_type_spv
  output :iu_rv_iu6_t0_i0_type_st
  output :iu_rv_iu6_t0_i0_async_block
  output :iu_rv_iu6_t0_i0_np1_flush
  output :iu_rv_iu6_t0_i0_isram
  output :iu_rv_iu6_t0_i0_isload
  output :iu_rv_iu6_t0_i0_isstore
  output :iu_rv_iu6_t0_i0_instr, width: 32
  output :iu_rv_iu6_t0_i0_ifar, width: 20
  output :iu_rv_iu6_t0_i0_bta, width: 20
  output :iu_rv_iu6_t0_i0_br_pred
  output :iu_rv_iu6_t0_i0_bh_update
  output :iu_rv_iu6_t0_i0_bh0_hist, width: 2
  output :iu_rv_iu6_t0_i0_bh1_hist, width: 2
  output :iu_rv_iu6_t0_i0_bh2_hist, width: 2
  output :iu_rv_iu6_t0_i0_gshare, width: 18
  output :iu_rv_iu6_t0_i0_ls_ptr, width: 3
  output :iu_rv_iu6_t0_i0_match
  output :iu_rv_iu6_t0_i0_ilat, width: 4
  output :iu_rv_iu6_t0_i0_t1_v
  output :iu_rv_iu6_t0_i0_t1_t, width: 3
  output :iu_rv_iu6_t0_i0_t1_a, width: 6
  output :iu_rv_iu6_t0_i0_t1_p, width: 6
  output :iu_rv_iu6_t0_i0_t2_v
  output :iu_rv_iu6_t0_i0_t2_a, width: 6
  output :iu_rv_iu6_t0_i0_t2_p, width: 6
  output :iu_rv_iu6_t0_i0_t2_t, width: 3
  output :iu_rv_iu6_t0_i0_t3_v
  output :iu_rv_iu6_t0_i0_t3_a, width: 6
  output :iu_rv_iu6_t0_i0_t3_p, width: 6
  output :iu_rv_iu6_t0_i0_t3_t, width: 3
  output :iu_rv_iu6_t0_i0_s1_v
  output :iu_rv_iu6_t0_i0_s1_a, width: 6
  output :iu_rv_iu6_t0_i0_s1_p, width: 6
  output :iu_rv_iu6_t0_i0_s1_itag, width: 7
  output :iu_rv_iu6_t0_i0_s1_t, width: 3
  output :iu_rv_iu6_t0_i0_s2_v
  output :iu_rv_iu6_t0_i0_s2_a, width: 6
  output :iu_rv_iu6_t0_i0_s2_p, width: 6
  output :iu_rv_iu6_t0_i0_s2_itag, width: 7
  output :iu_rv_iu6_t0_i0_s2_t, width: 3
  output :iu_rv_iu6_t0_i0_s3_v
  output :iu_rv_iu6_t0_i0_s3_a, width: 6
  output :iu_rv_iu6_t0_i0_s3_p, width: 6
  output :iu_rv_iu6_t0_i0_s3_itag, width: 7
  output :iu_rv_iu6_t0_i0_s3_t, width: 3
  output :iu_rv_iu6_t0_i1_vld
  output :iu_rv_iu6_t0_i1_act
  output :iu_rv_iu6_t0_i1_itag, width: 7
  output :iu_rv_iu6_t0_i1_ucode, width: 3
  output :iu_rv_iu6_t0_i1_ucode_cnt, width: 3
  output :iu_rv_iu6_t0_i1_fuse_nop
  output :iu_rv_iu6_t0_i1_rte_lq
  output :iu_rv_iu6_t0_i1_rte_sq
  output :iu_rv_iu6_t0_i1_rte_fx0
  output :iu_rv_iu6_t0_i1_rte_fx1
  output :iu_rv_iu6_t0_i1_rte_axu0
  output :iu_rv_iu6_t0_i1_rte_axu1
  output :iu_rv_iu6_t0_i1_valop
  output :iu_rv_iu6_t0_i1_ord
  output :iu_rv_iu6_t0_i1_cord
  output :iu_rv_iu6_t0_i1_error, width: 3
  output :iu_rv_iu6_t0_i1_btb_entry
  output :iu_rv_iu6_t0_i1_btb_hist, width: 2
  output :iu_rv_iu6_t0_i1_bta_val
  output :iu_rv_iu6_t0_i1_fusion, width: 20
  output :iu_rv_iu6_t0_i1_spec
  output :iu_rv_iu6_t0_i1_type_fp
  output :iu_rv_iu6_t0_i1_type_ap
  output :iu_rv_iu6_t0_i1_type_spv
  output :iu_rv_iu6_t0_i1_type_st
  output :iu_rv_iu6_t0_i1_async_block
  output :iu_rv_iu6_t0_i1_np1_flush
  output :iu_rv_iu6_t0_i1_isram
  output :iu_rv_iu6_t0_i1_isload
  output :iu_rv_iu6_t0_i1_isstore
  output :iu_rv_iu6_t0_i1_instr, width: 32
  output :iu_rv_iu6_t0_i1_ifar, width: 20
  output :iu_rv_iu6_t0_i1_bta, width: 20
  output :iu_rv_iu6_t0_i1_br_pred
  output :iu_rv_iu6_t0_i1_bh_update
  output :iu_rv_iu6_t0_i1_bh0_hist, width: 2
  output :iu_rv_iu6_t0_i1_bh1_hist, width: 2
  output :iu_rv_iu6_t0_i1_bh2_hist, width: 2
  output :iu_rv_iu6_t0_i1_gshare, width: 18
  output :iu_rv_iu6_t0_i1_ls_ptr, width: 3
  output :iu_rv_iu6_t0_i1_match
  output :iu_rv_iu6_t0_i1_ilat, width: 4
  output :iu_rv_iu6_t0_i1_t1_v
  output :iu_rv_iu6_t0_i1_t1_t, width: 3
  output :iu_rv_iu6_t0_i1_t1_a, width: 6
  output :iu_rv_iu6_t0_i1_t1_p, width: 6
  output :iu_rv_iu6_t0_i1_t2_v
  output :iu_rv_iu6_t0_i1_t2_a, width: 6
  output :iu_rv_iu6_t0_i1_t2_p, width: 6
  output :iu_rv_iu6_t0_i1_t2_t, width: 3
  output :iu_rv_iu6_t0_i1_t3_v
  output :iu_rv_iu6_t0_i1_t3_a, width: 6
  output :iu_rv_iu6_t0_i1_t3_p, width: 6
  output :iu_rv_iu6_t0_i1_t3_t, width: 3
  output :iu_rv_iu6_t0_i1_s1_v
  output :iu_rv_iu6_t0_i1_s1_a, width: 6
  output :iu_rv_iu6_t0_i1_s1_p, width: 6
  output :iu_rv_iu6_t0_i1_s1_itag, width: 7
  output :iu_rv_iu6_t0_i1_s1_t, width: 3
  output :iu_rv_iu6_t0_i1_s1_dep_hit
  output :iu_rv_iu6_t0_i1_s2_v
  output :iu_rv_iu6_t0_i1_s2_a, width: 6
  output :iu_rv_iu6_t0_i1_s2_p, width: 6
  output :iu_rv_iu6_t0_i1_s2_itag, width: 7
  output :iu_rv_iu6_t0_i1_s2_t, width: 3
  output :iu_rv_iu6_t0_i1_s2_dep_hit
  output :iu_rv_iu6_t0_i1_s3_v
  output :iu_rv_iu6_t0_i1_s3_a, width: 6
  output :iu_rv_iu6_t0_i1_s3_p, width: 6
  output :iu_rv_iu6_t0_i1_s3_itag, width: 7
  output :iu_rv_iu6_t0_i1_s3_t, width: 3
  output :iu_rv_iu6_t0_i1_s3_dep_hit
  output :ib_ic_t0_need_fetch, width: 4
  input :bp_ib_iu3_t0_val, width: 4

  wire :frn_fdis_iu6_t0_i0_vld
  wire :frn_fdis_iu6_t0_i0_itag, width: 7
  wire :frn_fdis_iu6_t0_i0_ucode, width: 3
  wire :frn_fdis_iu6_t0_i0_ucode_cnt, width: 3
  wire :frn_fdis_iu6_t0_i0_2ucode
  wire :frn_fdis_iu6_t0_i0_fuse_nop
  wire :frn_fdis_iu6_t0_i0_rte_lq
  wire :frn_fdis_iu6_t0_i0_rte_sq
  wire :frn_fdis_iu6_t0_i0_rte_fx0
  wire :frn_fdis_iu6_t0_i0_rte_fx1
  wire :frn_fdis_iu6_t0_i0_rte_axu0
  wire :frn_fdis_iu6_t0_i0_rte_axu1
  wire :frn_fdis_iu6_t0_i0_valop
  wire :frn_fdis_iu6_t0_i0_ord
  wire :frn_fdis_iu6_t0_i0_cord
  wire :frn_fdis_iu6_t0_i0_error, width: 3
  wire :frn_fdis_iu6_t0_i0_btb_entry
  wire :frn_fdis_iu6_t0_i0_btb_hist, width: 2
  wire :frn_fdis_iu6_t0_i0_bta_val
  wire :frn_fdis_iu6_t0_i0_fusion, width: 20
  wire :frn_fdis_iu6_t0_i0_spec
  wire :frn_fdis_iu6_t0_i0_type_fp
  wire :frn_fdis_iu6_t0_i0_type_ap
  wire :frn_fdis_iu6_t0_i0_type_spv
  wire :frn_fdis_iu6_t0_i0_type_st
  wire :frn_fdis_iu6_t0_i0_async_block
  wire :frn_fdis_iu6_t0_i0_np1_flush
  wire :frn_fdis_iu6_t0_i0_core_block
  wire :frn_fdis_iu6_t0_i0_isram
  wire :frn_fdis_iu6_t0_i0_isload
  wire :frn_fdis_iu6_t0_i0_isstore
  wire :frn_fdis_iu6_t0_i0_instr, width: 32
  wire :frn_fdis_iu6_t0_i0_ifar, width: 20
  wire :frn_fdis_iu6_t0_i0_bta, width: 20
  wire :frn_fdis_iu6_t0_i0_br_pred
  wire :frn_fdis_iu6_t0_i0_bh_update
  wire :frn_fdis_iu6_t0_i0_bh0_hist, width: 2
  wire :frn_fdis_iu6_t0_i0_bh1_hist, width: 2
  wire :frn_fdis_iu6_t0_i0_bh2_hist, width: 2
  wire :frn_fdis_iu6_t0_i0_gshare, width: 18
  wire :frn_fdis_iu6_t0_i0_ls_ptr, width: 3
  wire :frn_fdis_iu6_t0_i0_match
  wire :frn_fdis_iu6_t0_i0_ilat, width: 4
  wire :frn_fdis_iu6_t0_i0_t1_v
  wire :frn_fdis_iu6_t0_i0_t1_t, width: 3
  wire :frn_fdis_iu6_t0_i0_t1_a, width: 6
  wire :frn_fdis_iu6_t0_i0_t1_p, width: 6
  wire :frn_fdis_iu6_t0_i0_t2_v
  wire :frn_fdis_iu6_t0_i0_t2_a, width: 6
  wire :frn_fdis_iu6_t0_i0_t2_p, width: 6
  wire :frn_fdis_iu6_t0_i0_t2_t, width: 3
  wire :frn_fdis_iu6_t0_i0_t3_v
  wire :frn_fdis_iu6_t0_i0_t3_a, width: 6
  wire :frn_fdis_iu6_t0_i0_t3_p, width: 6
  wire :frn_fdis_iu6_t0_i0_t3_t, width: 3
  wire :frn_fdis_iu6_t0_i0_s1_v
  wire :frn_fdis_iu6_t0_i0_s1_a, width: 6
  wire :frn_fdis_iu6_t0_i0_s1_p, width: 6
  wire :frn_fdis_iu6_t0_i0_s1_itag, width: 7
  wire :frn_fdis_iu6_t0_i0_s1_t, width: 3
  wire :frn_fdis_iu6_t0_i0_s2_v
  wire :frn_fdis_iu6_t0_i0_s2_a, width: 6
  wire :frn_fdis_iu6_t0_i0_s2_p, width: 6
  wire :frn_fdis_iu6_t0_i0_s2_itag, width: 7
  wire :frn_fdis_iu6_t0_i0_s2_t, width: 3
  wire :frn_fdis_iu6_t0_i0_s3_v
  wire :frn_fdis_iu6_t0_i0_s3_a, width: 6
  wire :frn_fdis_iu6_t0_i0_s3_p, width: 6
  wire :frn_fdis_iu6_t0_i0_s3_itag, width: 7
  wire :frn_fdis_iu6_t0_i0_s3_t, width: 3
  wire :frn_fdis_iu6_t0_i1_vld
  wire :frn_fdis_iu6_t0_i1_itag, width: 7
  wire :frn_fdis_iu6_t0_i1_ucode, width: 3
  wire :frn_fdis_iu6_t0_i1_ucode_cnt, width: 3
  wire :frn_fdis_iu6_t0_i1_fuse_nop
  wire :frn_fdis_iu6_t0_i1_rte_lq
  wire :frn_fdis_iu6_t0_i1_rte_sq
  wire :frn_fdis_iu6_t0_i1_rte_fx0
  wire :frn_fdis_iu6_t0_i1_rte_fx1
  wire :frn_fdis_iu6_t0_i1_rte_axu0
  wire :frn_fdis_iu6_t0_i1_rte_axu1
  wire :frn_fdis_iu6_t0_i1_valop
  wire :frn_fdis_iu6_t0_i1_ord
  wire :frn_fdis_iu6_t0_i1_cord
  wire :frn_fdis_iu6_t0_i1_error, width: 3
  wire :frn_fdis_iu6_t0_i1_btb_entry
  wire :frn_fdis_iu6_t0_i1_btb_hist, width: 2
  wire :frn_fdis_iu6_t0_i1_bta_val
  wire :frn_fdis_iu6_t0_i1_fusion, width: 20
  wire :frn_fdis_iu6_t0_i1_spec
  wire :frn_fdis_iu6_t0_i1_type_fp
  wire :frn_fdis_iu6_t0_i1_type_ap
  wire :frn_fdis_iu6_t0_i1_type_spv
  wire :frn_fdis_iu6_t0_i1_type_st
  wire :frn_fdis_iu6_t0_i1_async_block
  wire :frn_fdis_iu6_t0_i1_np1_flush
  wire :frn_fdis_iu6_t0_i1_core_block
  wire :frn_fdis_iu6_t0_i1_isram
  wire :frn_fdis_iu6_t0_i1_isload
  wire :frn_fdis_iu6_t0_i1_isstore
  wire :frn_fdis_iu6_t0_i1_instr, width: 32
  wire :frn_fdis_iu6_t0_i1_ifar, width: 20
  wire :frn_fdis_iu6_t0_i1_bta, width: 20
  wire :frn_fdis_iu6_t0_i1_br_pred
  wire :frn_fdis_iu6_t0_i1_bh_update
  wire :frn_fdis_iu6_t0_i1_bh0_hist, width: 2
  wire :frn_fdis_iu6_t0_i1_bh1_hist, width: 2
  wire :frn_fdis_iu6_t0_i1_bh2_hist, width: 2
  wire :frn_fdis_iu6_t0_i1_gshare, width: 18
  wire :frn_fdis_iu6_t0_i1_ls_ptr, width: 3
  wire :frn_fdis_iu6_t0_i1_match
  wire :frn_fdis_iu6_t0_i1_ilat, width: 4
  wire :frn_fdis_iu6_t0_i1_t1_v
  wire :frn_fdis_iu6_t0_i1_t1_t, width: 3
  wire :frn_fdis_iu6_t0_i1_t1_a, width: 6
  wire :frn_fdis_iu6_t0_i1_t1_p, width: 6
  wire :frn_fdis_iu6_t0_i1_t2_v
  wire :frn_fdis_iu6_t0_i1_t2_a, width: 6
  wire :frn_fdis_iu6_t0_i1_t2_p, width: 6
  wire :frn_fdis_iu6_t0_i1_t2_t, width: 3
  wire :frn_fdis_iu6_t0_i1_t3_v
  wire :frn_fdis_iu6_t0_i1_t3_a, width: 6
  wire :frn_fdis_iu6_t0_i1_t3_p, width: 6
  wire :frn_fdis_iu6_t0_i1_t3_t, width: 3
  wire :frn_fdis_iu6_t0_i1_s1_v
  wire :frn_fdis_iu6_t0_i1_s1_a, width: 6
  wire :frn_fdis_iu6_t0_i1_s1_p, width: 6
  wire :frn_fdis_iu6_t0_i1_s1_itag, width: 7
  wire :frn_fdis_iu6_t0_i1_s1_t, width: 3
  wire :frn_fdis_iu6_t0_i1_s1_dep_hit
  wire :frn_fdis_iu6_t0_i1_s2_v
  wire :frn_fdis_iu6_t0_i1_s2_a, width: 6
  wire :frn_fdis_iu6_t0_i1_s2_p, width: 6
  wire :frn_fdis_iu6_t0_i1_s2_itag, width: 7
  wire :frn_fdis_iu6_t0_i1_s2_t, width: 3
  wire :frn_fdis_iu6_t0_i1_s2_dep_hit
  wire :frn_fdis_iu6_t0_i1_s3_v
  wire :frn_fdis_iu6_t0_i1_s3_a, width: 6
  wire :frn_fdis_iu6_t0_i1_s3_p, width: 6
  wire :frn_fdis_iu6_t0_i1_s3_itag, width: 7
  wire :frn_fdis_iu6_t0_i1_s3_t, width: 3
  wire :frn_fdis_iu6_t0_i1_s3_dep_hit
  wire :fdis_frn_iu6_stall
  wire :perf_iu5_stall
  wire :perf_iu5_cpl_credit_stall
  wire :perf_iu5_gpr_credit_stall
  wire :perf_iu5_cr_credit_stall
  wire :perf_iu5_lr_credit_stall
  wire :perf_iu5_ctr_credit_stall
  wire :perf_iu5_xer_credit_stall
  wire :perf_iu5_br_hold_stall
  wire :perf_iu5_axu_hold_stall
  wire :perf_iu6_stall
  wire :perf_iu6_dispatch_fx0
  wire :perf_iu6_dispatch_fx1
  wire :perf_iu6_dispatch_lq
  wire :perf_iu6_dispatch_axu0
  wire :perf_iu6_dispatch_axu1
  wire :perf_iu6_fx0_credit_stall
  wire :perf_iu6_fx1_credit_stall
  wire :perf_iu6_lq_credit_stall
  wire :perf_iu6_sq_credit_stall
  wire :perf_iu6_axu0_credit_stall
  wire :perf_iu6_axu1_credit_stall
  wire :vdd
  wire :gnd
  wire :slice0_scan_in, width: 7
  wire :slice0_scan_out, width: 7
  wire :slice0_perf_iu5_stall
  wire :slice0_perf_iu5_cpl_credit_stall
  wire :slice0_perf_iu5_gpr_credit_stall
  wire :slice0_perf_iu5_cr_credit_stall
  wire :slice0_perf_iu5_lr_credit_stall
  wire :slice0_perf_iu5_ctr_credit_stall
  wire :slice0_perf_iu5_xer_credit_stall
  wire :slice0_perf_iu5_br_hold_stall
  wire :slice0_perf_iu5_axu_hold_stall
  wire :slice0_ib_rm_rdy
  wire :slice0_ib_uc_rdy
  wire :dispatch_scan_in
  wire :dispatch_scan_out

  instance :slice0, IuqSlice
  port :vdd => [:slice0, :vdd]
  port :gnd => [:slice0, :gnd]
  port :clk => [:slice0, :clk]
  port :rst => [:slice0, :rst]
  port :pc_iu_sg_2 => [:slice0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:slice0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:slice0, :clkoff_b]
  port :act_dis => [:slice0, :act_dis]
  port :tc_ac_ccflush_dc => [:slice0, :tc_ac_ccflush_dc]
  port :d_mode => [:slice0, :d_mode]
  port :delay_lclkr => [:slice0, :delay_lclkr]
  port :mpw1_b => [:slice0, :mpw1_b]
  port :mpw2_b => [:slice0, :mpw2_b]
  port :slice0_scan_in => [:slice0, :scan_in]
  port [:slice0, :scan_out] => :slice0_scan_out
  port :pc_iu_event_bus_enable => [:slice0, :pc_iu_event_bus_enable]
  port [:slice0, :perf_iu5_stall] => :slice0_perf_iu5_stall
  port [:slice0, :perf_iu5_cpl_credit_stall] => :slice0_perf_iu5_cpl_credit_stall
  port [:slice0, :perf_iu5_gpr_credit_stall] => :slice0_perf_iu5_gpr_credit_stall
  port [:slice0, :perf_iu5_cr_credit_stall] => :slice0_perf_iu5_cr_credit_stall
  port [:slice0, :perf_iu5_lr_credit_stall] => :slice0_perf_iu5_lr_credit_stall
  port [:slice0, :perf_iu5_ctr_credit_stall] => :slice0_perf_iu5_ctr_credit_stall
  port [:slice0, :perf_iu5_xer_credit_stall] => :slice0_perf_iu5_xer_credit_stall
  port [:slice0, :perf_iu5_br_hold_stall] => :slice0_perf_iu5_br_hold_stall
  port [:slice0, :perf_iu5_axu_hold_stall] => :slice0_perf_iu5_axu_hold_stall
  port :cp_iu_iu4_flush => [:slice0, :cp_iu_iu4_flush]
  port :cp_flush_into_uc => [:slice0, :cp_flush_into_uc]
  port :xu_iu_epcr_dgtmi => [:slice0, :xu_iu_epcr_dgtmi]
  port :xu_iu_msrp_uclep => [:slice0, :xu_iu_msrp_uclep]
  port :xu_iu_msr_pr => [:slice0, :xu_iu_msr_pr]
  port :xu_iu_msr_gs => [:slice0, :xu_iu_msr_gs]
  port :xu_iu_msr_ucle => [:slice0, :xu_iu_msr_ucle]
  port :xu_iu_ccr2_ucode_dis => [:slice0, :xu_iu_ccr2_ucode_dis]
  port :spr_high_pri_mask => [:slice0, :spr_high_pri_mask]
  port :spr_cpcr_we => [:slice0, :spr_cpcr_we]
  port :spr_t0_cpcr3_cp_cnt => [:slice0, :spr_cpcr3_cp_cnt]
  port :spr_t0_cpcr5_cp_cnt => [:slice0, :spr_cpcr5_cp_cnt]
  port :spr_single_issue => [:slice0, :spr_single_issue]
  port :spr_dec_mask => [:slice0, :spr_dec_mask]
  port :spr_dec_match => [:slice0, :spr_dec_match]
  port :iu_au_t0_config_iucr => [:slice0, :iu_au_config_iucr]
  port :mm_iu_tlbwe_binv => [:slice0, :mm_iu_tlbwe_binv]
  port [:slice0, :ib_rm_rdy] => :slice0_ib_rm_rdy
  port :rm_ib_iu3_val => [:slice0, :rm_ib_iu3_val]
  port :rm_ib_iu3_instr => [:slice0, :rm_ib_iu3_instr]
  port :uc_ib_iu3_t0_invalid => [:slice0, :uc_ib_iu3_invalid]
  port [:slice0, :ib_ic_need_fetch] => :ib_ic_t0_need_fetch
  port :bp_ib_iu3_t0_ifar => [:slice0, :bp_ib_iu3_ifar]
  port :bp_ib_iu3_t0_val => [:slice0, :bp_ib_iu3_val]
  port :bp_ib_iu3_t0_0_instr => [:slice0, :bp_ib_iu3_0_instr]
  port :bp_ib_iu3_t0_1_instr => [:slice0, :bp_ib_iu3_1_instr]
  port :bp_ib_iu3_t0_2_instr => [:slice0, :bp_ib_iu3_2_instr]
  port :bp_ib_iu3_t0_3_instr => [:slice0, :bp_ib_iu3_3_instr]
  port :bp_ib_iu3_t0_bta => [:slice0, :bp_ib_iu3_bta]
  port [:slice0, :ib_uc_rdy] => :slice0_ib_uc_rdy
  port :uc_ib_t0_val => [:slice0, :uc_ib_val]
  port :uc_ib_done => [:slice0, :uc_ib_done]
  port :uc_ib_t0_instr0 => [:slice0, :uc_ib_instr0]
  port :uc_ib_t0_instr1 => [:slice0, :uc_ib_instr1]
  port :uc_ib_t0_ifar0 => [:slice0, :uc_ib_ifar0]
  port :uc_ib_t0_ifar1 => [:slice0, :uc_ib_ifar1]
  port :uc_ib_t0_ext0 => [:slice0, :uc_ib_ext0]
  port :uc_ib_t0_ext1 => [:slice0, :uc_ib_ext1]
  port :cp_rn_t0_i0_axu_exception_val => [:slice0, :cp_rn_i0_axu_exception_val]
  port :cp_rn_t0_i0_axu_exception => [:slice0, :cp_rn_i0_axu_exception]
  port :cp_rn_t0_i1_axu_exception_val => [:slice0, :cp_rn_i1_axu_exception_val]
  port :cp_rn_t0_i1_axu_exception => [:slice0, :cp_rn_i1_axu_exception]
  port :cp_rn_empty => [:slice0, :cp_rn_empty]
  port :cp_rn_t0_i0_v => [:slice0, :cp_rn_i0_v]
  port :cp_rn_t0_i0_itag => [:slice0, :cp_rn_i0_itag]
  port :cp_rn_t0_i0_t1_v => [:slice0, :cp_rn_i0_t1_v]
  port :cp_rn_t0_i0_t1_t => [:slice0, :cp_rn_i0_t1_t]
  port :cp_rn_t0_i0_t1_p => [:slice0, :cp_rn_i0_t1_p]
  port :cp_rn_t0_i0_t1_a => [:slice0, :cp_rn_i0_t1_a]
  port :cp_rn_t0_i0_t2_v => [:slice0, :cp_rn_i0_t2_v]
  port :cp_rn_t0_i0_t2_t => [:slice0, :cp_rn_i0_t2_t]
  port :cp_rn_t0_i0_t2_p => [:slice0, :cp_rn_i0_t2_p]
  port :cp_rn_t0_i0_t2_a => [:slice0, :cp_rn_i0_t2_a]
  port :cp_rn_t0_i0_t3_v => [:slice0, :cp_rn_i0_t3_v]
  port :cp_rn_t0_i0_t3_t => [:slice0, :cp_rn_i0_t3_t]
  port :cp_rn_t0_i0_t3_p => [:slice0, :cp_rn_i0_t3_p]
  port :cp_rn_t0_i0_t3_a => [:slice0, :cp_rn_i0_t3_a]
  port :cp_rn_t0_i1_v => [:slice0, :cp_rn_i1_v]
  port :cp_rn_t0_i1_itag => [:slice0, :cp_rn_i1_itag]
  port :cp_rn_t0_i1_t1_v => [:slice0, :cp_rn_i1_t1_v]
  port :cp_rn_t0_i1_t1_t => [:slice0, :cp_rn_i1_t1_t]
  port :cp_rn_t0_i1_t1_p => [:slice0, :cp_rn_i1_t1_p]
  port :cp_rn_t0_i1_t1_a => [:slice0, :cp_rn_i1_t1_a]
  port :cp_rn_t0_i1_t2_v => [:slice0, :cp_rn_i1_t2_v]
  port :cp_rn_t0_i1_t2_t => [:slice0, :cp_rn_i1_t2_t]
  port :cp_rn_t0_i1_t2_p => [:slice0, :cp_rn_i1_t2_p]
  port :cp_rn_t0_i1_t2_a => [:slice0, :cp_rn_i1_t2_a]
  port :cp_rn_t0_i1_t3_v => [:slice0, :cp_rn_i1_t3_v]
  port :cp_rn_t0_i1_t3_t => [:slice0, :cp_rn_i1_t3_t]
  port :cp_rn_t0_i1_t3_p => [:slice0, :cp_rn_i1_t3_p]
  port :cp_rn_t0_i1_t3_a => [:slice0, :cp_rn_i1_t3_a]
  port :iu_flush => [:slice0, :iu_flush]
  port :cp_flush => [:slice0, :cp_flush]
  port :br_iu_redirect => [:slice0, :br_iu_redirect]
  port :uc_ib_iu3_flush_all => [:slice0, :uc_ib_iu3_flush_all]
  port :cp_rn_uc_credit_free => [:slice0, :cp_rn_uc_credit_free]
  port :fdis_frn_iu6_stall => [:slice0, :fdis_frn_iu6_stall]
  port [:slice0, :frn_fdis_iu6_i0_vld] => :frn_fdis_iu6_t0_i0_vld
  port [:slice0, :frn_fdis_iu6_i0_itag] => :frn_fdis_iu6_t0_i0_itag
  port [:slice0, :frn_fdis_iu6_i0_ucode] => :frn_fdis_iu6_t0_i0_ucode
  port [:slice0, :frn_fdis_iu6_i0_ucode_cnt] => :frn_fdis_iu6_t0_i0_ucode_cnt
  port [:slice0, :frn_fdis_iu6_i0_2ucode] => :frn_fdis_iu6_t0_i0_2ucode
  port [:slice0, :frn_fdis_iu6_i0_fuse_nop] => :frn_fdis_iu6_t0_i0_fuse_nop
  port [:slice0, :frn_fdis_iu6_i0_rte_lq] => :frn_fdis_iu6_t0_i0_rte_lq
  port [:slice0, :frn_fdis_iu6_i0_rte_sq] => :frn_fdis_iu6_t0_i0_rte_sq
  port [:slice0, :frn_fdis_iu6_i0_rte_fx0] => :frn_fdis_iu6_t0_i0_rte_fx0
  port [:slice0, :frn_fdis_iu6_i0_rte_fx1] => :frn_fdis_iu6_t0_i0_rte_fx1
  port [:slice0, :frn_fdis_iu6_i0_rte_axu0] => :frn_fdis_iu6_t0_i0_rte_axu0
  port [:slice0, :frn_fdis_iu6_i0_rte_axu1] => :frn_fdis_iu6_t0_i0_rte_axu1
  port [:slice0, :frn_fdis_iu6_i0_valop] => :frn_fdis_iu6_t0_i0_valop
  port [:slice0, :frn_fdis_iu6_i0_ord] => :frn_fdis_iu6_t0_i0_ord
  port [:slice0, :frn_fdis_iu6_i0_cord] => :frn_fdis_iu6_t0_i0_cord
  port [:slice0, :frn_fdis_iu6_i0_error] => :frn_fdis_iu6_t0_i0_error
  port [:slice0, :frn_fdis_iu6_i0_fusion] => :frn_fdis_iu6_t0_i0_fusion
  port [:slice0, :frn_fdis_iu6_i0_spec] => :frn_fdis_iu6_t0_i0_spec
  port [:slice0, :frn_fdis_iu6_i0_type_fp] => :frn_fdis_iu6_t0_i0_type_fp
  port [:slice0, :frn_fdis_iu6_i0_type_ap] => :frn_fdis_iu6_t0_i0_type_ap
  port [:slice0, :frn_fdis_iu6_i0_type_spv] => :frn_fdis_iu6_t0_i0_type_spv
  port [:slice0, :frn_fdis_iu6_i0_type_st] => :frn_fdis_iu6_t0_i0_type_st
  port [:slice0, :frn_fdis_iu6_i0_async_block] => :frn_fdis_iu6_t0_i0_async_block
  port [:slice0, :frn_fdis_iu6_i0_np1_flush] => :frn_fdis_iu6_t0_i0_np1_flush
  port [:slice0, :frn_fdis_iu6_i0_core_block] => :frn_fdis_iu6_t0_i0_core_block
  port [:slice0, :frn_fdis_iu6_i0_isram] => :frn_fdis_iu6_t0_i0_isram
  port [:slice0, :frn_fdis_iu6_i0_isload] => :frn_fdis_iu6_t0_i0_isload
  port [:slice0, :frn_fdis_iu6_i0_isstore] => :frn_fdis_iu6_t0_i0_isstore
  port [:slice0, :frn_fdis_iu6_i0_instr] => :frn_fdis_iu6_t0_i0_instr
  port [:slice0, :frn_fdis_iu6_i0_ifar] => :frn_fdis_iu6_t0_i0_ifar
  port [:slice0, :frn_fdis_iu6_i0_bta] => :frn_fdis_iu6_t0_i0_bta
  port [:slice0, :frn_fdis_iu6_i0_br_pred] => :frn_fdis_iu6_t0_i0_br_pred
  port [:slice0, :frn_fdis_iu6_i0_bh_update] => :frn_fdis_iu6_t0_i0_bh_update
  port [:slice0, :frn_fdis_iu6_i0_bh0_hist] => :frn_fdis_iu6_t0_i0_bh0_hist
  port [:slice0, :frn_fdis_iu6_i0_bh1_hist] => :frn_fdis_iu6_t0_i0_bh1_hist
  port [:slice0, :frn_fdis_iu6_i0_bh2_hist] => :frn_fdis_iu6_t0_i0_bh2_hist
  port [:slice0, :frn_fdis_iu6_i0_gshare] => :frn_fdis_iu6_t0_i0_gshare
  port [:slice0, :frn_fdis_iu6_i0_ls_ptr] => :frn_fdis_iu6_t0_i0_ls_ptr
  port [:slice0, :frn_fdis_iu6_i0_match] => :frn_fdis_iu6_t0_i0_match
  port [:slice0, :frn_fdis_iu6_i0_btb_entry] => :frn_fdis_iu6_t0_i0_btb_entry
  port [:slice0, :frn_fdis_iu6_i0_btb_hist] => :frn_fdis_iu6_t0_i0_btb_hist
  port [:slice0, :frn_fdis_iu6_i0_bta_val] => :frn_fdis_iu6_t0_i0_bta_val
  port [:slice0, :frn_fdis_iu6_i0_ilat] => :frn_fdis_iu6_t0_i0_ilat
  port [:slice0, :frn_fdis_iu6_i0_t1_v] => :frn_fdis_iu6_t0_i0_t1_v
  port [:slice0, :frn_fdis_iu6_i0_t1_t] => :frn_fdis_iu6_t0_i0_t1_t
  port [:slice0, :frn_fdis_iu6_i0_t1_a] => :frn_fdis_iu6_t0_i0_t1_a
  port [:slice0, :frn_fdis_iu6_i0_t1_p] => :frn_fdis_iu6_t0_i0_t1_p
  port [:slice0, :frn_fdis_iu6_i0_t2_v] => :frn_fdis_iu6_t0_i0_t2_v
  port [:slice0, :frn_fdis_iu6_i0_t2_a] => :frn_fdis_iu6_t0_i0_t2_a
  port [:slice0, :frn_fdis_iu6_i0_t2_p] => :frn_fdis_iu6_t0_i0_t2_p
  port [:slice0, :frn_fdis_iu6_i0_t2_t] => :frn_fdis_iu6_t0_i0_t2_t
  port [:slice0, :frn_fdis_iu6_i0_t3_v] => :frn_fdis_iu6_t0_i0_t3_v
  port [:slice0, :frn_fdis_iu6_i0_t3_a] => :frn_fdis_iu6_t0_i0_t3_a
  port [:slice0, :frn_fdis_iu6_i0_t3_p] => :frn_fdis_iu6_t0_i0_t3_p
  port [:slice0, :frn_fdis_iu6_i0_t3_t] => :frn_fdis_iu6_t0_i0_t3_t
  port [:slice0, :frn_fdis_iu6_i0_s1_v] => :frn_fdis_iu6_t0_i0_s1_v
  port [:slice0, :frn_fdis_iu6_i0_s1_a] => :frn_fdis_iu6_t0_i0_s1_a
  port [:slice0, :frn_fdis_iu6_i0_s1_p] => :frn_fdis_iu6_t0_i0_s1_p
  port [:slice0, :frn_fdis_iu6_i0_s1_itag] => :frn_fdis_iu6_t0_i0_s1_itag
  port [:slice0, :frn_fdis_iu6_i0_s1_t] => :frn_fdis_iu6_t0_i0_s1_t
  port [:slice0, :frn_fdis_iu6_i0_s2_v] => :frn_fdis_iu6_t0_i0_s2_v
  port [:slice0, :frn_fdis_iu6_i0_s2_a] => :frn_fdis_iu6_t0_i0_s2_a
  port [:slice0, :frn_fdis_iu6_i0_s2_p] => :frn_fdis_iu6_t0_i0_s2_p
  port [:slice0, :frn_fdis_iu6_i0_s2_itag] => :frn_fdis_iu6_t0_i0_s2_itag
  port [:slice0, :frn_fdis_iu6_i0_s2_t] => :frn_fdis_iu6_t0_i0_s2_t
  port [:slice0, :frn_fdis_iu6_i0_s3_v] => :frn_fdis_iu6_t0_i0_s3_v
  port [:slice0, :frn_fdis_iu6_i0_s3_a] => :frn_fdis_iu6_t0_i0_s3_a
  port [:slice0, :frn_fdis_iu6_i0_s3_p] => :frn_fdis_iu6_t0_i0_s3_p
  port [:slice0, :frn_fdis_iu6_i0_s3_itag] => :frn_fdis_iu6_t0_i0_s3_itag
  port [:slice0, :frn_fdis_iu6_i0_s3_t] => :frn_fdis_iu6_t0_i0_s3_t
  port [:slice0, :frn_fdis_iu6_i1_vld] => :frn_fdis_iu6_t0_i1_vld
  port [:slice0, :frn_fdis_iu6_i1_itag] => :frn_fdis_iu6_t0_i1_itag
  port [:slice0, :frn_fdis_iu6_i1_ucode] => :frn_fdis_iu6_t0_i1_ucode
  port [:slice0, :frn_fdis_iu6_i1_ucode_cnt] => :frn_fdis_iu6_t0_i1_ucode_cnt
  port [:slice0, :frn_fdis_iu6_i1_fuse_nop] => :frn_fdis_iu6_t0_i1_fuse_nop
  port [:slice0, :frn_fdis_iu6_i1_rte_lq] => :frn_fdis_iu6_t0_i1_rte_lq
  port [:slice0, :frn_fdis_iu6_i1_rte_sq] => :frn_fdis_iu6_t0_i1_rte_sq
  port [:slice0, :frn_fdis_iu6_i1_rte_fx0] => :frn_fdis_iu6_t0_i1_rte_fx0
  port [:slice0, :frn_fdis_iu6_i1_rte_fx1] => :frn_fdis_iu6_t0_i1_rte_fx1
  port [:slice0, :frn_fdis_iu6_i1_rte_axu0] => :frn_fdis_iu6_t0_i1_rte_axu0
  port [:slice0, :frn_fdis_iu6_i1_rte_axu1] => :frn_fdis_iu6_t0_i1_rte_axu1
  port [:slice0, :frn_fdis_iu6_i1_valop] => :frn_fdis_iu6_t0_i1_valop
  port [:slice0, :frn_fdis_iu6_i1_ord] => :frn_fdis_iu6_t0_i1_ord
  port [:slice0, :frn_fdis_iu6_i1_cord] => :frn_fdis_iu6_t0_i1_cord
  port [:slice0, :frn_fdis_iu6_i1_error] => :frn_fdis_iu6_t0_i1_error
  port [:slice0, :frn_fdis_iu6_i1_fusion] => :frn_fdis_iu6_t0_i1_fusion
  port [:slice0, :frn_fdis_iu6_i1_spec] => :frn_fdis_iu6_t0_i1_spec
  port [:slice0, :frn_fdis_iu6_i1_type_fp] => :frn_fdis_iu6_t0_i1_type_fp
  port [:slice0, :frn_fdis_iu6_i1_type_ap] => :frn_fdis_iu6_t0_i1_type_ap
  port [:slice0, :frn_fdis_iu6_i1_type_spv] => :frn_fdis_iu6_t0_i1_type_spv
  port [:slice0, :frn_fdis_iu6_i1_type_st] => :frn_fdis_iu6_t0_i1_type_st
  port [:slice0, :frn_fdis_iu6_i1_async_block] => :frn_fdis_iu6_t0_i1_async_block
  port [:slice0, :frn_fdis_iu6_i1_np1_flush] => :frn_fdis_iu6_t0_i1_np1_flush
  port [:slice0, :frn_fdis_iu6_i1_core_block] => :frn_fdis_iu6_t0_i1_core_block
  port [:slice0, :frn_fdis_iu6_i1_isram] => :frn_fdis_iu6_t0_i1_isram
  port [:slice0, :frn_fdis_iu6_i1_isload] => :frn_fdis_iu6_t0_i1_isload
  port [:slice0, :frn_fdis_iu6_i1_isstore] => :frn_fdis_iu6_t0_i1_isstore
  port [:slice0, :frn_fdis_iu6_i1_instr] => :frn_fdis_iu6_t0_i1_instr
  port [:slice0, :frn_fdis_iu6_i1_ifar] => :frn_fdis_iu6_t0_i1_ifar
  port [:slice0, :frn_fdis_iu6_i1_bta] => :frn_fdis_iu6_t0_i1_bta
  port [:slice0, :frn_fdis_iu6_i1_br_pred] => :frn_fdis_iu6_t0_i1_br_pred
  port [:slice0, :frn_fdis_iu6_i1_bh_update] => :frn_fdis_iu6_t0_i1_bh_update
  port [:slice0, :frn_fdis_iu6_i1_bh0_hist] => :frn_fdis_iu6_t0_i1_bh0_hist
  port [:slice0, :frn_fdis_iu6_i1_bh1_hist] => :frn_fdis_iu6_t0_i1_bh1_hist
  port [:slice0, :frn_fdis_iu6_i1_bh2_hist] => :frn_fdis_iu6_t0_i1_bh2_hist
  port [:slice0, :frn_fdis_iu6_i1_gshare] => :frn_fdis_iu6_t0_i1_gshare
  port [:slice0, :frn_fdis_iu6_i1_ls_ptr] => :frn_fdis_iu6_t0_i1_ls_ptr
  port [:slice0, :frn_fdis_iu6_i1_match] => :frn_fdis_iu6_t0_i1_match
  port [:slice0, :frn_fdis_iu6_i1_btb_entry] => :frn_fdis_iu6_t0_i1_btb_entry
  port [:slice0, :frn_fdis_iu6_i1_btb_hist] => :frn_fdis_iu6_t0_i1_btb_hist
  port [:slice0, :frn_fdis_iu6_i1_bta_val] => :frn_fdis_iu6_t0_i1_bta_val
  port [:slice0, :frn_fdis_iu6_i1_ilat] => :frn_fdis_iu6_t0_i1_ilat
  port [:slice0, :frn_fdis_iu6_i1_t1_v] => :frn_fdis_iu6_t0_i1_t1_v
  port [:slice0, :frn_fdis_iu6_i1_t1_t] => :frn_fdis_iu6_t0_i1_t1_t
  port [:slice0, :frn_fdis_iu6_i1_t1_a] => :frn_fdis_iu6_t0_i1_t1_a
  port [:slice0, :frn_fdis_iu6_i1_t1_p] => :frn_fdis_iu6_t0_i1_t1_p
  port [:slice0, :frn_fdis_iu6_i1_t2_v] => :frn_fdis_iu6_t0_i1_t2_v
  port [:slice0, :frn_fdis_iu6_i1_t2_a] => :frn_fdis_iu6_t0_i1_t2_a
  port [:slice0, :frn_fdis_iu6_i1_t2_p] => :frn_fdis_iu6_t0_i1_t2_p
  port [:slice0, :frn_fdis_iu6_i1_t2_t] => :frn_fdis_iu6_t0_i1_t2_t
  port [:slice0, :frn_fdis_iu6_i1_t3_v] => :frn_fdis_iu6_t0_i1_t3_v
  port [:slice0, :frn_fdis_iu6_i1_t3_a] => :frn_fdis_iu6_t0_i1_t3_a
  port [:slice0, :frn_fdis_iu6_i1_t3_p] => :frn_fdis_iu6_t0_i1_t3_p
  port [:slice0, :frn_fdis_iu6_i1_t3_t] => :frn_fdis_iu6_t0_i1_t3_t
  port [:slice0, :frn_fdis_iu6_i1_s1_v] => :frn_fdis_iu6_t0_i1_s1_v
  port [:slice0, :frn_fdis_iu6_i1_s1_a] => :frn_fdis_iu6_t0_i1_s1_a
  port [:slice0, :frn_fdis_iu6_i1_s1_p] => :frn_fdis_iu6_t0_i1_s1_p
  port [:slice0, :frn_fdis_iu6_i1_s1_itag] => :frn_fdis_iu6_t0_i1_s1_itag
  port [:slice0, :frn_fdis_iu6_i1_s1_t] => :frn_fdis_iu6_t0_i1_s1_t
  port [:slice0, :frn_fdis_iu6_i1_s1_dep_hit] => :frn_fdis_iu6_t0_i1_s1_dep_hit
  port [:slice0, :frn_fdis_iu6_i1_s2_v] => :frn_fdis_iu6_t0_i1_s2_v
  port [:slice0, :frn_fdis_iu6_i1_s2_a] => :frn_fdis_iu6_t0_i1_s2_a
  port [:slice0, :frn_fdis_iu6_i1_s2_p] => :frn_fdis_iu6_t0_i1_s2_p
  port [:slice0, :frn_fdis_iu6_i1_s2_itag] => :frn_fdis_iu6_t0_i1_s2_itag
  port [:slice0, :frn_fdis_iu6_i1_s2_t] => :frn_fdis_iu6_t0_i1_s2_t
  port [:slice0, :frn_fdis_iu6_i1_s2_dep_hit] => :frn_fdis_iu6_t0_i1_s2_dep_hit
  port [:slice0, :frn_fdis_iu6_i1_s3_v] => :frn_fdis_iu6_t0_i1_s3_v
  port [:slice0, :frn_fdis_iu6_i1_s3_a] => :frn_fdis_iu6_t0_i1_s3_a
  port [:slice0, :frn_fdis_iu6_i1_s3_p] => :frn_fdis_iu6_t0_i1_s3_p
  port [:slice0, :frn_fdis_iu6_i1_s3_itag] => :frn_fdis_iu6_t0_i1_s3_itag
  port [:slice0, :frn_fdis_iu6_i1_s3_t] => :frn_fdis_iu6_t0_i1_s3_t
  port [:slice0, :frn_fdis_iu6_i1_s3_dep_hit] => :frn_fdis_iu6_t0_i1_s3_dep_hit

  instance :dispatch, IuqDispatch
  port :vdd => [:dispatch, :vdd]
  port :gnd => [:dispatch, :gnd]
  port :clk => [:dispatch, :clk]
  port :rst => [:dispatch, :rst]
  port :pc_iu_sg_2 => [:dispatch, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:dispatch, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:dispatch, :pc_iu_func_slp_sl_thold_2]
  port :clkoff_b => [:dispatch, :clkoff_b]
  port :act_dis => [:dispatch, :act_dis]
  port :tc_ac_ccflush_dc => [:dispatch, :tc_ac_ccflush_dc]
  port :d_mode => [:dispatch, :d_mode]
  port :delay_lclkr => [:dispatch, :delay_lclkr]
  port :mpw1_b => [:dispatch, :mpw1_b]
  port :mpw2_b => [:dispatch, :mpw2_b]
  port :dispatch_scan_in => [:dispatch, :scan_in]
  port [:dispatch, :scan_out] => :dispatch_scan_out
  port :spr_cpcr_we => [:dispatch, :spr_cpcr_we]
  port :spr_t0_cpcr2_fx0_cnt => [:dispatch, :spr_t0_cpcr2_fx0_cnt]
  port :spr_t0_cpcr2_fx1_cnt => [:dispatch, :spr_t0_cpcr2_fx1_cnt]
  port :spr_t0_cpcr2_lq_cnt => [:dispatch, :spr_t0_cpcr2_lq_cnt]
  port :spr_t0_cpcr2_sq_cnt => [:dispatch, :spr_t0_cpcr2_sq_cnt]
  port :spr_t0_cpcr3_fu0_cnt => [:dispatch, :spr_t0_cpcr3_fu0_cnt]
  port :spr_t0_cpcr3_fu1_cnt => [:dispatch, :spr_t0_cpcr3_fu1_cnt]
  port :spr_t0_cpcr4_fx0_cnt => [:dispatch, :spr_t0_cpcr4_fx0_cnt]
  port :spr_t0_cpcr4_fx1_cnt => [:dispatch, :spr_t0_cpcr4_fx1_cnt]
  port :spr_t0_cpcr4_lq_cnt => [:dispatch, :spr_t0_cpcr4_lq_cnt]
  port :spr_t0_cpcr4_sq_cnt => [:dispatch, :spr_t0_cpcr4_sq_cnt]
  port :spr_t0_cpcr5_fu0_cnt => [:dispatch, :spr_t0_cpcr5_fu0_cnt]
  port :spr_t0_cpcr5_fu1_cnt => [:dispatch, :spr_t0_cpcr5_fu1_cnt]
  port :spr_cpcr0_fx0_cnt => [:dispatch, :spr_cpcr0_fx0_cnt]
  port :spr_cpcr0_fx1_cnt => [:dispatch, :spr_cpcr0_fx1_cnt]
  port :spr_cpcr0_lq_cnt => [:dispatch, :spr_cpcr0_lq_cnt]
  port :spr_cpcr0_sq_cnt => [:dispatch, :spr_cpcr0_sq_cnt]
  port :spr_cpcr1_fu0_cnt => [:dispatch, :spr_cpcr1_fu0_cnt]
  port :spr_cpcr1_fu1_cnt => [:dispatch, :spr_cpcr1_fu1_cnt]
  port :spr_high_pri_mask => [:dispatch, :spr_high_pri_mask]
  port :spr_med_pri_mask => [:dispatch, :spr_med_pri_mask]
  port :spr_t0_low_pri_count => [:dispatch, :spr_t0_low_pri_count]
  port :pc_iu_event_bus_enable => [:dispatch, :pc_iu_event_bus_enable]
  port [:dispatch, :perf_iu6_stall] => :perf_iu6_stall
  port [:dispatch, :perf_iu6_dispatch_fx0] => :perf_iu6_dispatch_fx0
  port [:dispatch, :perf_iu6_dispatch_fx1] => :perf_iu6_dispatch_fx1
  port [:dispatch, :perf_iu6_dispatch_lq] => :perf_iu6_dispatch_lq
  port [:dispatch, :perf_iu6_dispatch_axu0] => :perf_iu6_dispatch_axu0
  port [:dispatch, :perf_iu6_dispatch_axu1] => :perf_iu6_dispatch_axu1
  port [:dispatch, :perf_iu6_fx0_credit_stall] => :perf_iu6_fx0_credit_stall
  port [:dispatch, :perf_iu6_fx1_credit_stall] => :perf_iu6_fx1_credit_stall
  port [:dispatch, :perf_iu6_lq_credit_stall] => :perf_iu6_lq_credit_stall
  port [:dispatch, :perf_iu6_sq_credit_stall] => :perf_iu6_sq_credit_stall
  port [:dispatch, :perf_iu6_axu0_credit_stall] => :perf_iu6_axu0_credit_stall
  port [:dispatch, :perf_iu6_axu1_credit_stall] => :perf_iu6_axu1_credit_stall
  port [:dispatch, :iu_pc_fx0_credit_ok] => :iu_pc_fx0_credit_ok
  port [:dispatch, :iu_pc_fx1_credit_ok] => :iu_pc_fx1_credit_ok
  port [:dispatch, :iu_pc_axu0_credit_ok] => :iu_pc_axu0_credit_ok
  port [:dispatch, :iu_pc_axu1_credit_ok] => :iu_pc_axu1_credit_ok
  port [:dispatch, :iu_pc_lq_credit_ok] => :iu_pc_lq_credit_ok
  port [:dispatch, :iu_pc_sq_credit_ok] => :iu_pc_sq_credit_ok
  port :rv_iu_fx0_credit_free => [:dispatch, :rv_iu_fx0_credit_free]
  port :rv_iu_fx1_credit_free => [:dispatch, :rv_iu_fx1_credit_free]
  port :lq_iu_credit_free => [:dispatch, :lq_iu_credit_free]
  port :sq_iu_credit_free => [:dispatch, :sq_iu_credit_free]
  port :axu0_iu_credit_free => [:dispatch, :axu0_iu_credit_free]
  port :axu1_iu_credit_free => [:dispatch, :axu1_iu_credit_free]
  port :cp_flush => [:dispatch, :cp_flush]
  port :xu_iu_run_thread => [:dispatch, :xu_iu_run_thread]
  port [:dispatch, :iu_xu_credits_returned] => :iu_xu_credits_returned
  port :frn_fdis_iu6_t0_i0_vld => [:dispatch, :frn_fdis_iu6_t0_i0_vld]
  port :frn_fdis_iu6_t0_i0_itag => [:dispatch, :frn_fdis_iu6_t0_i0_itag]
  port :frn_fdis_iu6_t0_i0_ucode => [:dispatch, :frn_fdis_iu6_t0_i0_ucode]
  port :frn_fdis_iu6_t0_i0_ucode_cnt => [:dispatch, :frn_fdis_iu6_t0_i0_ucode_cnt]
  port :frn_fdis_iu6_t0_i0_2ucode => [:dispatch, :frn_fdis_iu6_t0_i0_2ucode]
  port :frn_fdis_iu6_t0_i0_fuse_nop => [:dispatch, :frn_fdis_iu6_t0_i0_fuse_nop]
  port :frn_fdis_iu6_t0_i0_rte_lq => [:dispatch, :frn_fdis_iu6_t0_i0_rte_lq]
  port :frn_fdis_iu6_t0_i0_rte_sq => [:dispatch, :frn_fdis_iu6_t0_i0_rte_sq]
  port :frn_fdis_iu6_t0_i0_rte_fx0 => [:dispatch, :frn_fdis_iu6_t0_i0_rte_fx0]
  port :frn_fdis_iu6_t0_i0_rte_fx1 => [:dispatch, :frn_fdis_iu6_t0_i0_rte_fx1]
  port :frn_fdis_iu6_t0_i0_rte_axu0 => [:dispatch, :frn_fdis_iu6_t0_i0_rte_axu0]
  port :frn_fdis_iu6_t0_i0_rte_axu1 => [:dispatch, :frn_fdis_iu6_t0_i0_rte_axu1]
  port :frn_fdis_iu6_t0_i0_valop => [:dispatch, :frn_fdis_iu6_t0_i0_valop]
  port :frn_fdis_iu6_t0_i0_ord => [:dispatch, :frn_fdis_iu6_t0_i0_ord]
  port :frn_fdis_iu6_t0_i0_cord => [:dispatch, :frn_fdis_iu6_t0_i0_cord]
  port :frn_fdis_iu6_t0_i0_error => [:dispatch, :frn_fdis_iu6_t0_i0_error]
  port :frn_fdis_iu6_t0_i0_btb_entry => [:dispatch, :frn_fdis_iu6_t0_i0_btb_entry]
  port :frn_fdis_iu6_t0_i0_btb_hist => [:dispatch, :frn_fdis_iu6_t0_i0_btb_hist]
  port :frn_fdis_iu6_t0_i0_bta_val => [:dispatch, :frn_fdis_iu6_t0_i0_bta_val]
  port :frn_fdis_iu6_t0_i0_fusion => [:dispatch, :frn_fdis_iu6_t0_i0_fusion]
  port :frn_fdis_iu6_t0_i0_spec => [:dispatch, :frn_fdis_iu6_t0_i0_spec]
  port :frn_fdis_iu6_t0_i0_type_fp => [:dispatch, :frn_fdis_iu6_t0_i0_type_fp]
  port :frn_fdis_iu6_t0_i0_type_ap => [:dispatch, :frn_fdis_iu6_t0_i0_type_ap]
  port :frn_fdis_iu6_t0_i0_type_spv => [:dispatch, :frn_fdis_iu6_t0_i0_type_spv]
  port :frn_fdis_iu6_t0_i0_type_st => [:dispatch, :frn_fdis_iu6_t0_i0_type_st]
  port :frn_fdis_iu6_t0_i0_async_block => [:dispatch, :frn_fdis_iu6_t0_i0_async_block]
  port :frn_fdis_iu6_t0_i0_np1_flush => [:dispatch, :frn_fdis_iu6_t0_i0_np1_flush]
  port :frn_fdis_iu6_t0_i0_core_block => [:dispatch, :frn_fdis_iu6_t0_i0_core_block]
  port :frn_fdis_iu6_t0_i0_isram => [:dispatch, :frn_fdis_iu6_t0_i0_isram]
  port :frn_fdis_iu6_t0_i0_isload => [:dispatch, :frn_fdis_iu6_t0_i0_isload]
  port :frn_fdis_iu6_t0_i0_isstore => [:dispatch, :frn_fdis_iu6_t0_i0_isstore]
  port :frn_fdis_iu6_t0_i0_instr => [:dispatch, :frn_fdis_iu6_t0_i0_instr]
  port :frn_fdis_iu6_t0_i0_ifar => [:dispatch, :frn_fdis_iu6_t0_i0_ifar]
  port :frn_fdis_iu6_t0_i0_bta => [:dispatch, :frn_fdis_iu6_t0_i0_bta]
  port :frn_fdis_iu6_t0_i0_br_pred => [:dispatch, :frn_fdis_iu6_t0_i0_br_pred]
  port :frn_fdis_iu6_t0_i0_bh_update => [:dispatch, :frn_fdis_iu6_t0_i0_bh_update]
  port :frn_fdis_iu6_t0_i0_bh0_hist => [:dispatch, :frn_fdis_iu6_t0_i0_bh0_hist]
  port :frn_fdis_iu6_t0_i0_bh1_hist => [:dispatch, :frn_fdis_iu6_t0_i0_bh1_hist]
  port :frn_fdis_iu6_t0_i0_bh2_hist => [:dispatch, :frn_fdis_iu6_t0_i0_bh2_hist]
  port :frn_fdis_iu6_t0_i0_gshare => [:dispatch, :frn_fdis_iu6_t0_i0_gshare]
  port :frn_fdis_iu6_t0_i0_ls_ptr => [:dispatch, :frn_fdis_iu6_t0_i0_ls_ptr]
  port :frn_fdis_iu6_t0_i0_match => [:dispatch, :frn_fdis_iu6_t0_i0_match]
  port :frn_fdis_iu6_t0_i0_ilat => [:dispatch, :frn_fdis_iu6_t0_i0_ilat]
  port :frn_fdis_iu6_t0_i0_t1_v => [:dispatch, :frn_fdis_iu6_t0_i0_t1_v]
  port :frn_fdis_iu6_t0_i0_t1_t => [:dispatch, :frn_fdis_iu6_t0_i0_t1_t]
  port :frn_fdis_iu6_t0_i0_t1_a => [:dispatch, :frn_fdis_iu6_t0_i0_t1_a]
  port :frn_fdis_iu6_t0_i0_t1_p => [:dispatch, :frn_fdis_iu6_t0_i0_t1_p]
  port :frn_fdis_iu6_t0_i0_t2_v => [:dispatch, :frn_fdis_iu6_t0_i0_t2_v]
  port :frn_fdis_iu6_t0_i0_t2_a => [:dispatch, :frn_fdis_iu6_t0_i0_t2_a]
  port :frn_fdis_iu6_t0_i0_t2_p => [:dispatch, :frn_fdis_iu6_t0_i0_t2_p]
  port :frn_fdis_iu6_t0_i0_t2_t => [:dispatch, :frn_fdis_iu6_t0_i0_t2_t]
  port :frn_fdis_iu6_t0_i0_t3_v => [:dispatch, :frn_fdis_iu6_t0_i0_t3_v]
  port :frn_fdis_iu6_t0_i0_t3_a => [:dispatch, :frn_fdis_iu6_t0_i0_t3_a]
  port :frn_fdis_iu6_t0_i0_t3_p => [:dispatch, :frn_fdis_iu6_t0_i0_t3_p]
  port :frn_fdis_iu6_t0_i0_t3_t => [:dispatch, :frn_fdis_iu6_t0_i0_t3_t]
  port :frn_fdis_iu6_t0_i0_s1_v => [:dispatch, :frn_fdis_iu6_t0_i0_s1_v]
  port :frn_fdis_iu6_t0_i0_s1_a => [:dispatch, :frn_fdis_iu6_t0_i0_s1_a]
  port :frn_fdis_iu6_t0_i0_s1_p => [:dispatch, :frn_fdis_iu6_t0_i0_s1_p]
  port :frn_fdis_iu6_t0_i0_s1_itag => [:dispatch, :frn_fdis_iu6_t0_i0_s1_itag]
  port :frn_fdis_iu6_t0_i0_s1_t => [:dispatch, :frn_fdis_iu6_t0_i0_s1_t]
  port :frn_fdis_iu6_t0_i0_s2_v => [:dispatch, :frn_fdis_iu6_t0_i0_s2_v]
  port :frn_fdis_iu6_t0_i0_s2_a => [:dispatch, :frn_fdis_iu6_t0_i0_s2_a]
  port :frn_fdis_iu6_t0_i0_s2_p => [:dispatch, :frn_fdis_iu6_t0_i0_s2_p]
  port :frn_fdis_iu6_t0_i0_s2_itag => [:dispatch, :frn_fdis_iu6_t0_i0_s2_itag]
  port :frn_fdis_iu6_t0_i0_s2_t => [:dispatch, :frn_fdis_iu6_t0_i0_s2_t]
  port :frn_fdis_iu6_t0_i0_s3_v => [:dispatch, :frn_fdis_iu6_t0_i0_s3_v]
  port :frn_fdis_iu6_t0_i0_s3_a => [:dispatch, :frn_fdis_iu6_t0_i0_s3_a]
  port :frn_fdis_iu6_t0_i0_s3_p => [:dispatch, :frn_fdis_iu6_t0_i0_s3_p]
  port :frn_fdis_iu6_t0_i0_s3_itag => [:dispatch, :frn_fdis_iu6_t0_i0_s3_itag]
  port :frn_fdis_iu6_t0_i0_s3_t => [:dispatch, :frn_fdis_iu6_t0_i0_s3_t]
  port :frn_fdis_iu6_t0_i1_vld => [:dispatch, :frn_fdis_iu6_t0_i1_vld]
  port :frn_fdis_iu6_t0_i1_itag => [:dispatch, :frn_fdis_iu6_t0_i1_itag]
  port :frn_fdis_iu6_t0_i1_ucode => [:dispatch, :frn_fdis_iu6_t0_i1_ucode]
  port :frn_fdis_iu6_t0_i1_ucode_cnt => [:dispatch, :frn_fdis_iu6_t0_i1_ucode_cnt]
  port :frn_fdis_iu6_t0_i1_fuse_nop => [:dispatch, :frn_fdis_iu6_t0_i1_fuse_nop]
  port :frn_fdis_iu6_t0_i1_rte_lq => [:dispatch, :frn_fdis_iu6_t0_i1_rte_lq]
  port :frn_fdis_iu6_t0_i1_rte_sq => [:dispatch, :frn_fdis_iu6_t0_i1_rte_sq]
  port :frn_fdis_iu6_t0_i1_rte_fx0 => [:dispatch, :frn_fdis_iu6_t0_i1_rte_fx0]
  port :frn_fdis_iu6_t0_i1_rte_fx1 => [:dispatch, :frn_fdis_iu6_t0_i1_rte_fx1]
  port :frn_fdis_iu6_t0_i1_rte_axu0 => [:dispatch, :frn_fdis_iu6_t0_i1_rte_axu0]
  port :frn_fdis_iu6_t0_i1_rte_axu1 => [:dispatch, :frn_fdis_iu6_t0_i1_rte_axu1]
  port :frn_fdis_iu6_t0_i1_valop => [:dispatch, :frn_fdis_iu6_t0_i1_valop]
  port :frn_fdis_iu6_t0_i1_ord => [:dispatch, :frn_fdis_iu6_t0_i1_ord]
  port :frn_fdis_iu6_t0_i1_cord => [:dispatch, :frn_fdis_iu6_t0_i1_cord]
  port :frn_fdis_iu6_t0_i1_error => [:dispatch, :frn_fdis_iu6_t0_i1_error]
  port :frn_fdis_iu6_t0_i1_btb_entry => [:dispatch, :frn_fdis_iu6_t0_i1_btb_entry]
  port :frn_fdis_iu6_t0_i1_btb_hist => [:dispatch, :frn_fdis_iu6_t0_i1_btb_hist]
  port :frn_fdis_iu6_t0_i1_bta_val => [:dispatch, :frn_fdis_iu6_t0_i1_bta_val]
  port :frn_fdis_iu6_t0_i1_fusion => [:dispatch, :frn_fdis_iu6_t0_i1_fusion]
  port :frn_fdis_iu6_t0_i1_spec => [:dispatch, :frn_fdis_iu6_t0_i1_spec]
  port :frn_fdis_iu6_t0_i1_type_fp => [:dispatch, :frn_fdis_iu6_t0_i1_type_fp]
  port :frn_fdis_iu6_t0_i1_type_ap => [:dispatch, :frn_fdis_iu6_t0_i1_type_ap]
  port :frn_fdis_iu6_t0_i1_type_spv => [:dispatch, :frn_fdis_iu6_t0_i1_type_spv]
  port :frn_fdis_iu6_t0_i1_type_st => [:dispatch, :frn_fdis_iu6_t0_i1_type_st]
  port :frn_fdis_iu6_t0_i1_async_block => [:dispatch, :frn_fdis_iu6_t0_i1_async_block]
  port :frn_fdis_iu6_t0_i1_np1_flush => [:dispatch, :frn_fdis_iu6_t0_i1_np1_flush]
  port :frn_fdis_iu6_t0_i1_core_block => [:dispatch, :frn_fdis_iu6_t0_i1_core_block]
  port :frn_fdis_iu6_t0_i1_isram => [:dispatch, :frn_fdis_iu6_t0_i1_isram]
  port :frn_fdis_iu6_t0_i1_isload => [:dispatch, :frn_fdis_iu6_t0_i1_isload]
  port :frn_fdis_iu6_t0_i1_isstore => [:dispatch, :frn_fdis_iu6_t0_i1_isstore]
  port :frn_fdis_iu6_t0_i1_instr => [:dispatch, :frn_fdis_iu6_t0_i1_instr]
  port :frn_fdis_iu6_t0_i1_ifar => [:dispatch, :frn_fdis_iu6_t0_i1_ifar]
  port :frn_fdis_iu6_t0_i1_bta => [:dispatch, :frn_fdis_iu6_t0_i1_bta]
  port :frn_fdis_iu6_t0_i1_br_pred => [:dispatch, :frn_fdis_iu6_t0_i1_br_pred]
  port :frn_fdis_iu6_t0_i1_bh_update => [:dispatch, :frn_fdis_iu6_t0_i1_bh_update]
  port :frn_fdis_iu6_t0_i1_bh0_hist => [:dispatch, :frn_fdis_iu6_t0_i1_bh0_hist]
  port :frn_fdis_iu6_t0_i1_bh1_hist => [:dispatch, :frn_fdis_iu6_t0_i1_bh1_hist]
  port :frn_fdis_iu6_t0_i1_bh2_hist => [:dispatch, :frn_fdis_iu6_t0_i1_bh2_hist]
  port :frn_fdis_iu6_t0_i1_gshare => [:dispatch, :frn_fdis_iu6_t0_i1_gshare]
  port :frn_fdis_iu6_t0_i1_ls_ptr => [:dispatch, :frn_fdis_iu6_t0_i1_ls_ptr]
  port :frn_fdis_iu6_t0_i1_match => [:dispatch, :frn_fdis_iu6_t0_i1_match]
  port :frn_fdis_iu6_t0_i1_ilat => [:dispatch, :frn_fdis_iu6_t0_i1_ilat]
  port :frn_fdis_iu6_t0_i1_t1_v => [:dispatch, :frn_fdis_iu6_t0_i1_t1_v]
  port :frn_fdis_iu6_t0_i1_t1_t => [:dispatch, :frn_fdis_iu6_t0_i1_t1_t]
  port :frn_fdis_iu6_t0_i1_t1_a => [:dispatch, :frn_fdis_iu6_t0_i1_t1_a]
  port :frn_fdis_iu6_t0_i1_t1_p => [:dispatch, :frn_fdis_iu6_t0_i1_t1_p]
  port :frn_fdis_iu6_t0_i1_t2_v => [:dispatch, :frn_fdis_iu6_t0_i1_t2_v]
  port :frn_fdis_iu6_t0_i1_t2_a => [:dispatch, :frn_fdis_iu6_t0_i1_t2_a]
  port :frn_fdis_iu6_t0_i1_t2_p => [:dispatch, :frn_fdis_iu6_t0_i1_t2_p]
  port :frn_fdis_iu6_t0_i1_t2_t => [:dispatch, :frn_fdis_iu6_t0_i1_t2_t]
  port :frn_fdis_iu6_t0_i1_t3_v => [:dispatch, :frn_fdis_iu6_t0_i1_t3_v]
  port :frn_fdis_iu6_t0_i1_t3_a => [:dispatch, :frn_fdis_iu6_t0_i1_t3_a]
  port :frn_fdis_iu6_t0_i1_t3_p => [:dispatch, :frn_fdis_iu6_t0_i1_t3_p]
  port :frn_fdis_iu6_t0_i1_t3_t => [:dispatch, :frn_fdis_iu6_t0_i1_t3_t]
  port :frn_fdis_iu6_t0_i1_s1_v => [:dispatch, :frn_fdis_iu6_t0_i1_s1_v]
  port :frn_fdis_iu6_t0_i1_s1_a => [:dispatch, :frn_fdis_iu6_t0_i1_s1_a]
  port :frn_fdis_iu6_t0_i1_s1_p => [:dispatch, :frn_fdis_iu6_t0_i1_s1_p]
  port :frn_fdis_iu6_t0_i1_s1_itag => [:dispatch, :frn_fdis_iu6_t0_i1_s1_itag]
  port :frn_fdis_iu6_t0_i1_s1_t => [:dispatch, :frn_fdis_iu6_t0_i1_s1_t]
  port :frn_fdis_iu6_t0_i1_s1_dep_hit => [:dispatch, :frn_fdis_iu6_t0_i1_s1_dep_hit]
  port :frn_fdis_iu6_t0_i1_s2_v => [:dispatch, :frn_fdis_iu6_t0_i1_s2_v]
  port :frn_fdis_iu6_t0_i1_s2_a => [:dispatch, :frn_fdis_iu6_t0_i1_s2_a]
  port :frn_fdis_iu6_t0_i1_s2_p => [:dispatch, :frn_fdis_iu6_t0_i1_s2_p]
  port :frn_fdis_iu6_t0_i1_s2_itag => [:dispatch, :frn_fdis_iu6_t0_i1_s2_itag]
  port :frn_fdis_iu6_t0_i1_s2_t => [:dispatch, :frn_fdis_iu6_t0_i1_s2_t]
  port :frn_fdis_iu6_t0_i1_s2_dep_hit => [:dispatch, :frn_fdis_iu6_t0_i1_s2_dep_hit]
  port :frn_fdis_iu6_t0_i1_s3_v => [:dispatch, :frn_fdis_iu6_t0_i1_s3_v]
  port :frn_fdis_iu6_t0_i1_s3_a => [:dispatch, :frn_fdis_iu6_t0_i1_s3_a]
  port :frn_fdis_iu6_t0_i1_s3_p => [:dispatch, :frn_fdis_iu6_t0_i1_s3_p]
  port :frn_fdis_iu6_t0_i1_s3_itag => [:dispatch, :frn_fdis_iu6_t0_i1_s3_itag]
  port :frn_fdis_iu6_t0_i1_s3_t => [:dispatch, :frn_fdis_iu6_t0_i1_s3_t]
  port :frn_fdis_iu6_t0_i1_s3_dep_hit => [:dispatch, :frn_fdis_iu6_t0_i1_s3_dep_hit]
  port :cp_dis_ivax => [:dispatch, :cp_dis_ivax]
  port :mm_iu_flush_req => [:dispatch, :mm_iu_flush_req]
  port [:dispatch, :dp_cp_hold_req] => :dp_cp_hold_req
  port :mm_iu_hold_done => [:dispatch, :mm_iu_hold_done]
  port :mm_iu_bus_snoop_hold_req => [:dispatch, :mm_iu_bus_snoop_hold_req]
  port [:dispatch, :dp_cp_bus_snoop_hold_req] => :dp_cp_bus_snoop_hold_req
  port :mm_iu_bus_snoop_hold_done => [:dispatch, :mm_iu_bus_snoop_hold_done]
  port :mm_iu_tlbi_complete => [:dispatch, :mm_iu_tlbi_complete]
  port [:dispatch, :fdis_frn_iu6_stall] => :fdis_frn_iu6_stall
  port [:dispatch, :iu_rv_iu6_t0_i0_vld] => :iu_rv_iu6_t0_i0_vld
  port [:dispatch, :iu_rv_iu6_t0_i0_act] => :iu_rv_iu6_t0_i0_act
  port [:dispatch, :iu_rv_iu6_t0_i0_itag] => :iu_rv_iu6_t0_i0_itag
  port [:dispatch, :iu_rv_iu6_t0_i0_ucode] => :iu_rv_iu6_t0_i0_ucode
  port [:dispatch, :iu_rv_iu6_t0_i0_ucode_cnt] => :iu_rv_iu6_t0_i0_ucode_cnt
  port [:dispatch, :iu_rv_iu6_t0_i0_2ucode] => :iu_rv_iu6_t0_i0_2ucode
  port [:dispatch, :iu_rv_iu6_t0_i0_fuse_nop] => :iu_rv_iu6_t0_i0_fuse_nop
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_lq] => :iu_rv_iu6_t0_i0_rte_lq
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_sq] => :iu_rv_iu6_t0_i0_rte_sq
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_fx0] => :iu_rv_iu6_t0_i0_rte_fx0
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_fx1] => :iu_rv_iu6_t0_i0_rte_fx1
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_axu0] => :iu_rv_iu6_t0_i0_rte_axu0
  port [:dispatch, :iu_rv_iu6_t0_i0_rte_axu1] => :iu_rv_iu6_t0_i0_rte_axu1
  port [:dispatch, :iu_rv_iu6_t0_i0_valop] => :iu_rv_iu6_t0_i0_valop
  port [:dispatch, :iu_rv_iu6_t0_i0_ord] => :iu_rv_iu6_t0_i0_ord
  port [:dispatch, :iu_rv_iu6_t0_i0_cord] => :iu_rv_iu6_t0_i0_cord
  port [:dispatch, :iu_rv_iu6_t0_i0_error] => :iu_rv_iu6_t0_i0_error
  port [:dispatch, :iu_rv_iu6_t0_i0_btb_entry] => :iu_rv_iu6_t0_i0_btb_entry
  port [:dispatch, :iu_rv_iu6_t0_i0_btb_hist] => :iu_rv_iu6_t0_i0_btb_hist
  port [:dispatch, :iu_rv_iu6_t0_i0_bta_val] => :iu_rv_iu6_t0_i0_bta_val
  port [:dispatch, :iu_rv_iu6_t0_i0_fusion] => :iu_rv_iu6_t0_i0_fusion
  port [:dispatch, :iu_rv_iu6_t0_i0_spec] => :iu_rv_iu6_t0_i0_spec
  port [:dispatch, :iu_rv_iu6_t0_i0_type_fp] => :iu_rv_iu6_t0_i0_type_fp
  port [:dispatch, :iu_rv_iu6_t0_i0_type_ap] => :iu_rv_iu6_t0_i0_type_ap
  port [:dispatch, :iu_rv_iu6_t0_i0_type_spv] => :iu_rv_iu6_t0_i0_type_spv
  port [:dispatch, :iu_rv_iu6_t0_i0_type_st] => :iu_rv_iu6_t0_i0_type_st
  port [:dispatch, :iu_rv_iu6_t0_i0_async_block] => :iu_rv_iu6_t0_i0_async_block
  port [:dispatch, :iu_rv_iu6_t0_i0_np1_flush] => :iu_rv_iu6_t0_i0_np1_flush
  port [:dispatch, :iu_rv_iu6_t0_i0_isram] => :iu_rv_iu6_t0_i0_isram
  port [:dispatch, :iu_rv_iu6_t0_i0_isload] => :iu_rv_iu6_t0_i0_isload
  port [:dispatch, :iu_rv_iu6_t0_i0_isstore] => :iu_rv_iu6_t0_i0_isstore
  port [:dispatch, :iu_rv_iu6_t0_i0_instr] => :iu_rv_iu6_t0_i0_instr
  port [:dispatch, :iu_rv_iu6_t0_i0_ifar] => :iu_rv_iu6_t0_i0_ifar
  port [:dispatch, :iu_rv_iu6_t0_i0_bta] => :iu_rv_iu6_t0_i0_bta
  port [:dispatch, :iu_rv_iu6_t0_i0_br_pred] => :iu_rv_iu6_t0_i0_br_pred
  port [:dispatch, :iu_rv_iu6_t0_i0_bh_update] => :iu_rv_iu6_t0_i0_bh_update
  port [:dispatch, :iu_rv_iu6_t0_i0_bh0_hist] => :iu_rv_iu6_t0_i0_bh0_hist
  port [:dispatch, :iu_rv_iu6_t0_i0_bh1_hist] => :iu_rv_iu6_t0_i0_bh1_hist
  port [:dispatch, :iu_rv_iu6_t0_i0_bh2_hist] => :iu_rv_iu6_t0_i0_bh2_hist
  port [:dispatch, :iu_rv_iu6_t0_i0_gshare] => :iu_rv_iu6_t0_i0_gshare
  port [:dispatch, :iu_rv_iu6_t0_i0_ls_ptr] => :iu_rv_iu6_t0_i0_ls_ptr
  port [:dispatch, :iu_rv_iu6_t0_i0_match] => :iu_rv_iu6_t0_i0_match
  port [:dispatch, :iu_rv_iu6_t0_i0_ilat] => :iu_rv_iu6_t0_i0_ilat
  port [:dispatch, :iu_rv_iu6_t0_i0_t1_v] => :iu_rv_iu6_t0_i0_t1_v
  port [:dispatch, :iu_rv_iu6_t0_i0_t1_t] => :iu_rv_iu6_t0_i0_t1_t
  port [:dispatch, :iu_rv_iu6_t0_i0_t1_a] => :iu_rv_iu6_t0_i0_t1_a
  port [:dispatch, :iu_rv_iu6_t0_i0_t1_p] => :iu_rv_iu6_t0_i0_t1_p
  port [:dispatch, :iu_rv_iu6_t0_i0_t2_v] => :iu_rv_iu6_t0_i0_t2_v
  port [:dispatch, :iu_rv_iu6_t0_i0_t2_a] => :iu_rv_iu6_t0_i0_t2_a
  port [:dispatch, :iu_rv_iu6_t0_i0_t2_p] => :iu_rv_iu6_t0_i0_t2_p
  port [:dispatch, :iu_rv_iu6_t0_i0_t2_t] => :iu_rv_iu6_t0_i0_t2_t
  port [:dispatch, :iu_rv_iu6_t0_i0_t3_v] => :iu_rv_iu6_t0_i0_t3_v
  port [:dispatch, :iu_rv_iu6_t0_i0_t3_a] => :iu_rv_iu6_t0_i0_t3_a
  port [:dispatch, :iu_rv_iu6_t0_i0_t3_p] => :iu_rv_iu6_t0_i0_t3_p
  port [:dispatch, :iu_rv_iu6_t0_i0_t3_t] => :iu_rv_iu6_t0_i0_t3_t
  port [:dispatch, :iu_rv_iu6_t0_i0_s1_v] => :iu_rv_iu6_t0_i0_s1_v
  port [:dispatch, :iu_rv_iu6_t0_i0_s1_a] => :iu_rv_iu6_t0_i0_s1_a
  port [:dispatch, :iu_rv_iu6_t0_i0_s1_p] => :iu_rv_iu6_t0_i0_s1_p
  port [:dispatch, :iu_rv_iu6_t0_i0_s1_itag] => :iu_rv_iu6_t0_i0_s1_itag
  port [:dispatch, :iu_rv_iu6_t0_i0_s1_t] => :iu_rv_iu6_t0_i0_s1_t
  port [:dispatch, :iu_rv_iu6_t0_i0_s2_v] => :iu_rv_iu6_t0_i0_s2_v
  port [:dispatch, :iu_rv_iu6_t0_i0_s2_a] => :iu_rv_iu6_t0_i0_s2_a
  port [:dispatch, :iu_rv_iu6_t0_i0_s2_p] => :iu_rv_iu6_t0_i0_s2_p
  port [:dispatch, :iu_rv_iu6_t0_i0_s2_itag] => :iu_rv_iu6_t0_i0_s2_itag
  port [:dispatch, :iu_rv_iu6_t0_i0_s2_t] => :iu_rv_iu6_t0_i0_s2_t
  port [:dispatch, :iu_rv_iu6_t0_i0_s3_v] => :iu_rv_iu6_t0_i0_s3_v
  port [:dispatch, :iu_rv_iu6_t0_i0_s3_a] => :iu_rv_iu6_t0_i0_s3_a
  port [:dispatch, :iu_rv_iu6_t0_i0_s3_p] => :iu_rv_iu6_t0_i0_s3_p
  port [:dispatch, :iu_rv_iu6_t0_i0_s3_itag] => :iu_rv_iu6_t0_i0_s3_itag
  port [:dispatch, :iu_rv_iu6_t0_i0_s3_t] => :iu_rv_iu6_t0_i0_s3_t
  port [:dispatch, :iu_rv_iu6_t0_i1_vld] => :iu_rv_iu6_t0_i1_vld
  port [:dispatch, :iu_rv_iu6_t0_i1_act] => :iu_rv_iu6_t0_i1_act
  port [:dispatch, :iu_rv_iu6_t0_i1_itag] => :iu_rv_iu6_t0_i1_itag
  port [:dispatch, :iu_rv_iu6_t0_i1_ucode] => :iu_rv_iu6_t0_i1_ucode
  port [:dispatch, :iu_rv_iu6_t0_i1_ucode_cnt] => :iu_rv_iu6_t0_i1_ucode_cnt
  port [:dispatch, :iu_rv_iu6_t0_i1_fuse_nop] => :iu_rv_iu6_t0_i1_fuse_nop
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_lq] => :iu_rv_iu6_t0_i1_rte_lq
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_sq] => :iu_rv_iu6_t0_i1_rte_sq
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_fx0] => :iu_rv_iu6_t0_i1_rte_fx0
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_fx1] => :iu_rv_iu6_t0_i1_rte_fx1
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_axu0] => :iu_rv_iu6_t0_i1_rte_axu0
  port [:dispatch, :iu_rv_iu6_t0_i1_rte_axu1] => :iu_rv_iu6_t0_i1_rte_axu1
  port [:dispatch, :iu_rv_iu6_t0_i1_valop] => :iu_rv_iu6_t0_i1_valop
  port [:dispatch, :iu_rv_iu6_t0_i1_ord] => :iu_rv_iu6_t0_i1_ord
  port [:dispatch, :iu_rv_iu6_t0_i1_cord] => :iu_rv_iu6_t0_i1_cord
  port [:dispatch, :iu_rv_iu6_t0_i1_error] => :iu_rv_iu6_t0_i1_error
  port [:dispatch, :iu_rv_iu6_t0_i1_btb_entry] => :iu_rv_iu6_t0_i1_btb_entry
  port [:dispatch, :iu_rv_iu6_t0_i1_btb_hist] => :iu_rv_iu6_t0_i1_btb_hist
  port [:dispatch, :iu_rv_iu6_t0_i1_bta_val] => :iu_rv_iu6_t0_i1_bta_val
  port [:dispatch, :iu_rv_iu6_t0_i1_fusion] => :iu_rv_iu6_t0_i1_fusion
  port [:dispatch, :iu_rv_iu6_t0_i1_spec] => :iu_rv_iu6_t0_i1_spec
  port [:dispatch, :iu_rv_iu6_t0_i1_type_fp] => :iu_rv_iu6_t0_i1_type_fp
  port [:dispatch, :iu_rv_iu6_t0_i1_type_ap] => :iu_rv_iu6_t0_i1_type_ap
  port [:dispatch, :iu_rv_iu6_t0_i1_type_spv] => :iu_rv_iu6_t0_i1_type_spv
  port [:dispatch, :iu_rv_iu6_t0_i1_type_st] => :iu_rv_iu6_t0_i1_type_st
  port [:dispatch, :iu_rv_iu6_t0_i1_async_block] => :iu_rv_iu6_t0_i1_async_block
  port [:dispatch, :iu_rv_iu6_t0_i1_np1_flush] => :iu_rv_iu6_t0_i1_np1_flush
  port [:dispatch, :iu_rv_iu6_t0_i1_isram] => :iu_rv_iu6_t0_i1_isram
  port [:dispatch, :iu_rv_iu6_t0_i1_isload] => :iu_rv_iu6_t0_i1_isload
  port [:dispatch, :iu_rv_iu6_t0_i1_isstore] => :iu_rv_iu6_t0_i1_isstore
  port [:dispatch, :iu_rv_iu6_t0_i1_instr] => :iu_rv_iu6_t0_i1_instr
  port [:dispatch, :iu_rv_iu6_t0_i1_ifar] => :iu_rv_iu6_t0_i1_ifar
  port [:dispatch, :iu_rv_iu6_t0_i1_bta] => :iu_rv_iu6_t0_i1_bta
  port [:dispatch, :iu_rv_iu6_t0_i1_br_pred] => :iu_rv_iu6_t0_i1_br_pred
  port [:dispatch, :iu_rv_iu6_t0_i1_bh_update] => :iu_rv_iu6_t0_i1_bh_update
  port [:dispatch, :iu_rv_iu6_t0_i1_bh0_hist] => :iu_rv_iu6_t0_i1_bh0_hist
  port [:dispatch, :iu_rv_iu6_t0_i1_bh1_hist] => :iu_rv_iu6_t0_i1_bh1_hist
  port [:dispatch, :iu_rv_iu6_t0_i1_bh2_hist] => :iu_rv_iu6_t0_i1_bh2_hist
  port [:dispatch, :iu_rv_iu6_t0_i1_gshare] => :iu_rv_iu6_t0_i1_gshare
  port [:dispatch, :iu_rv_iu6_t0_i1_ls_ptr] => :iu_rv_iu6_t0_i1_ls_ptr
  port [:dispatch, :iu_rv_iu6_t0_i1_match] => :iu_rv_iu6_t0_i1_match
  port [:dispatch, :iu_rv_iu6_t0_i1_ilat] => :iu_rv_iu6_t0_i1_ilat
  port [:dispatch, :iu_rv_iu6_t0_i1_t1_v] => :iu_rv_iu6_t0_i1_t1_v
  port [:dispatch, :iu_rv_iu6_t0_i1_t1_t] => :iu_rv_iu6_t0_i1_t1_t
  port [:dispatch, :iu_rv_iu6_t0_i1_t1_a] => :iu_rv_iu6_t0_i1_t1_a
  port [:dispatch, :iu_rv_iu6_t0_i1_t1_p] => :iu_rv_iu6_t0_i1_t1_p
  port [:dispatch, :iu_rv_iu6_t0_i1_t2_v] => :iu_rv_iu6_t0_i1_t2_v
  port [:dispatch, :iu_rv_iu6_t0_i1_t2_a] => :iu_rv_iu6_t0_i1_t2_a
  port [:dispatch, :iu_rv_iu6_t0_i1_t2_p] => :iu_rv_iu6_t0_i1_t2_p
  port [:dispatch, :iu_rv_iu6_t0_i1_t2_t] => :iu_rv_iu6_t0_i1_t2_t
  port [:dispatch, :iu_rv_iu6_t0_i1_t3_v] => :iu_rv_iu6_t0_i1_t3_v
  port [:dispatch, :iu_rv_iu6_t0_i1_t3_a] => :iu_rv_iu6_t0_i1_t3_a
  port [:dispatch, :iu_rv_iu6_t0_i1_t3_p] => :iu_rv_iu6_t0_i1_t3_p
  port [:dispatch, :iu_rv_iu6_t0_i1_t3_t] => :iu_rv_iu6_t0_i1_t3_t
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_v] => :iu_rv_iu6_t0_i1_s1_v
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_a] => :iu_rv_iu6_t0_i1_s1_a
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_p] => :iu_rv_iu6_t0_i1_s1_p
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_itag] => :iu_rv_iu6_t0_i1_s1_itag
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_t] => :iu_rv_iu6_t0_i1_s1_t
  port [:dispatch, :iu_rv_iu6_t0_i1_s1_dep_hit] => :iu_rv_iu6_t0_i1_s1_dep_hit
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_v] => :iu_rv_iu6_t0_i1_s2_v
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_a] => :iu_rv_iu6_t0_i1_s2_a
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_p] => :iu_rv_iu6_t0_i1_s2_p
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_itag] => :iu_rv_iu6_t0_i1_s2_itag
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_t] => :iu_rv_iu6_t0_i1_s2_t
  port [:dispatch, :iu_rv_iu6_t0_i1_s2_dep_hit] => :iu_rv_iu6_t0_i1_s2_dep_hit
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_v] => :iu_rv_iu6_t0_i1_s3_v
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_a] => :iu_rv_iu6_t0_i1_s3_a
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_p] => :iu_rv_iu6_t0_i1_s3_p
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_itag] => :iu_rv_iu6_t0_i1_s3_itag
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_t] => :iu_rv_iu6_t0_i1_s3_t
  port [:dispatch, :iu_rv_iu6_t0_i1_s3_dep_hit] => :iu_rv_iu6_t0_i1_s3_dep_hit

  behavior do
    vdd <= lit(1, width: 1)
    gnd <= lit(0, width: 1)
    slice_ic_t0_perf_events <= cat(
      perf_iu5_stall, perf_iu5_cpl_credit_stall, perf_iu5_gpr_credit_stall, perf_iu5_cr_credit_stall,
      perf_iu5_lr_credit_stall, perf_iu5_ctr_credit_stall, perf_iu5_xer_credit_stall,
      perf_iu5_br_hold_stall, perf_iu5_axu_hold_stall, perf_iu6_stall, perf_iu6_dispatch_fx0,
      perf_iu6_dispatch_fx1, perf_iu6_dispatch_lq, perf_iu6_dispatch_axu0, perf_iu6_dispatch_axu1,
      perf_iu6_fx0_credit_stall, perf_iu6_fx1_credit_stall, perf_iu6_lq_credit_stall,
      perf_iu6_sq_credit_stall, perf_iu6_axu0_credit_stall, perf_iu6_axu1_credit_stall
    )
    slice0_scan_in <= scan_in[6..0]
    perf_iu5_stall <= slice0_perf_iu5_stall
    perf_iu5_cpl_credit_stall <= slice0_perf_iu5_cpl_credit_stall
    perf_iu5_gpr_credit_stall <= slice0_perf_iu5_gpr_credit_stall
    perf_iu5_cr_credit_stall <= slice0_perf_iu5_cr_credit_stall
    perf_iu5_lr_credit_stall <= slice0_perf_iu5_lr_credit_stall
    perf_iu5_ctr_credit_stall <= slice0_perf_iu5_ctr_credit_stall
    perf_iu5_xer_credit_stall <= slice0_perf_iu5_xer_credit_stall
    perf_iu5_br_hold_stall <= slice0_perf_iu5_br_hold_stall
    perf_iu5_axu_hold_stall <= slice0_perf_iu5_axu_hold_stall
    ib_rm_rdy <= slice0_ib_rm_rdy
    ib_uc_rdy <= slice0_ib_uc_rdy
    dispatch_scan_in <= scan_in[7]
    scan_out <= cat(dispatch_scan_out, slice0_scan_out)
  end
end

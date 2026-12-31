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
# //* NAME: iuq_dispatch.vhdl
# //*

# dev/verilog/work/iuq_dispatch.v:40 (fixed configuration)
class IuqDispatch < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_dispatch"
  end

  input :vdd
  input :gnd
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
  input :scan_in
  output :scan_out
  input :spr_cpcr_we
  input :spr_t0_cpcr2_fx0_cnt, width: 5
  input :spr_t0_cpcr2_fx1_cnt, width: 5
  input :spr_t0_cpcr2_lq_cnt, width: 5
  input :spr_t0_cpcr2_sq_cnt, width: 5
  input :spr_t0_cpcr3_fu0_cnt, width: 5
  input :spr_t0_cpcr3_fu1_cnt, width: 5
  input :spr_t0_cpcr4_fx0_cnt, width: 5
  input :spr_t0_cpcr4_fx1_cnt, width: 5
  input :spr_t0_cpcr4_lq_cnt, width: 5
  input :spr_t0_cpcr4_sq_cnt, width: 5
  input :spr_t0_cpcr5_fu0_cnt, width: 5
  input :spr_t0_cpcr5_fu1_cnt, width: 5
  input :spr_cpcr0_fx0_cnt, width: 5
  input :spr_cpcr0_fx1_cnt, width: 5
  input :spr_cpcr0_lq_cnt, width: 5
  input :spr_cpcr0_sq_cnt, width: 5
  input :spr_cpcr1_fu0_cnt, width: 5
  input :spr_cpcr1_fu1_cnt, width: 5
  input :spr_high_pri_mask
  input :spr_med_pri_mask
  input :spr_t0_low_pri_count, width: 6
  input :pc_iu_event_bus_enable
  output :perf_iu6_stall
  output :perf_iu6_dispatch_fx0
  output :perf_iu6_dispatch_fx1
  output :perf_iu6_dispatch_lq
  output :perf_iu6_dispatch_axu0
  output :perf_iu6_dispatch_axu1
  output :perf_iu6_fx0_credit_stall
  output :perf_iu6_fx1_credit_stall
  output :perf_iu6_lq_credit_stall
  output :perf_iu6_sq_credit_stall
  output :perf_iu6_axu0_credit_stall
  output :perf_iu6_axu1_credit_stall
  output :iu_pc_fx0_credit_ok
  output :iu_pc_fx1_credit_ok
  output :iu_pc_axu0_credit_ok
  output :iu_pc_axu1_credit_ok
  output :iu_pc_lq_credit_ok
  output :iu_pc_sq_credit_ok
  input :rv_iu_fx0_credit_free
  input :rv_iu_fx1_credit_free
  input :lq_iu_credit_free
  input :sq_iu_credit_free
  input :axu0_iu_credit_free
  input :axu1_iu_credit_free
  input :cp_flush
  input :xu_iu_run_thread
  output :iu_xu_credits_returned
  input :frn_fdis_iu6_t0_i0_vld
  input :frn_fdis_iu6_t0_i0_itag, width: 7
  input :frn_fdis_iu6_t0_i0_ucode, width: 3
  input :frn_fdis_iu6_t0_i0_ucode_cnt, width: 3
  input :frn_fdis_iu6_t0_i0_2ucode
  input :frn_fdis_iu6_t0_i0_fuse_nop
  input :frn_fdis_iu6_t0_i0_rte_lq
  input :frn_fdis_iu6_t0_i0_rte_sq
  input :frn_fdis_iu6_t0_i0_rte_fx0
  input :frn_fdis_iu6_t0_i0_rte_fx1
  input :frn_fdis_iu6_t0_i0_rte_axu0
  input :frn_fdis_iu6_t0_i0_rte_axu1
  input :frn_fdis_iu6_t0_i0_valop
  input :frn_fdis_iu6_t0_i0_ord
  input :frn_fdis_iu6_t0_i0_cord
  input :frn_fdis_iu6_t0_i0_error, width: 3
  input :frn_fdis_iu6_t0_i0_btb_entry
  input :frn_fdis_iu6_t0_i0_btb_hist, width: 2
  input :frn_fdis_iu6_t0_i0_bta_val
  input :frn_fdis_iu6_t0_i0_fusion, width: 20
  input :frn_fdis_iu6_t0_i0_spec
  input :frn_fdis_iu6_t0_i0_type_fp
  input :frn_fdis_iu6_t0_i0_type_ap
  input :frn_fdis_iu6_t0_i0_type_spv
  input :frn_fdis_iu6_t0_i0_type_st
  input :frn_fdis_iu6_t0_i0_async_block
  input :frn_fdis_iu6_t0_i0_np1_flush
  input :frn_fdis_iu6_t0_i0_core_block
  input :frn_fdis_iu6_t0_i0_isram
  input :frn_fdis_iu6_t0_i0_isload
  input :frn_fdis_iu6_t0_i0_isstore
  input :frn_fdis_iu6_t0_i0_instr, width: 32
  input :frn_fdis_iu6_t0_i0_ifar, width: 20
  input :frn_fdis_iu6_t0_i0_bta, width: 20
  input :frn_fdis_iu6_t0_i0_br_pred
  input :frn_fdis_iu6_t0_i0_bh_update
  input :frn_fdis_iu6_t0_i0_bh0_hist, width: 2
  input :frn_fdis_iu6_t0_i0_bh1_hist, width: 2
  input :frn_fdis_iu6_t0_i0_bh2_hist, width: 2
  input :frn_fdis_iu6_t0_i0_gshare, width: 18
  input :frn_fdis_iu6_t0_i0_ls_ptr, width: 3
  input :frn_fdis_iu6_t0_i0_match
  input :frn_fdis_iu6_t0_i0_ilat, width: 4
  input :frn_fdis_iu6_t0_i0_t1_v
  input :frn_fdis_iu6_t0_i0_t1_t, width: 3
  input :frn_fdis_iu6_t0_i0_t1_a, width: 6
  input :frn_fdis_iu6_t0_i0_t1_p, width: 6
  input :frn_fdis_iu6_t0_i0_t2_v
  input :frn_fdis_iu6_t0_i0_t2_a, width: 6
  input :frn_fdis_iu6_t0_i0_t2_p, width: 6
  input :frn_fdis_iu6_t0_i0_t2_t, width: 3
  input :frn_fdis_iu6_t0_i0_t3_v
  input :frn_fdis_iu6_t0_i0_t3_a, width: 6
  input :frn_fdis_iu6_t0_i0_t3_p, width: 6
  input :frn_fdis_iu6_t0_i0_t3_t, width: 3
  input :frn_fdis_iu6_t0_i0_s1_v
  input :frn_fdis_iu6_t0_i0_s1_a, width: 6
  input :frn_fdis_iu6_t0_i0_s1_p, width: 6
  input :frn_fdis_iu6_t0_i0_s1_itag, width: 7
  input :frn_fdis_iu6_t0_i0_s1_t, width: 3
  input :frn_fdis_iu6_t0_i0_s2_v
  input :frn_fdis_iu6_t0_i0_s2_a, width: 6
  input :frn_fdis_iu6_t0_i0_s2_p, width: 6
  input :frn_fdis_iu6_t0_i0_s2_itag, width: 7
  input :frn_fdis_iu6_t0_i0_s2_t, width: 3
  input :frn_fdis_iu6_t0_i0_s3_v
  input :frn_fdis_iu6_t0_i0_s3_a, width: 6
  input :frn_fdis_iu6_t0_i0_s3_p, width: 6
  input :frn_fdis_iu6_t0_i0_s3_itag, width: 7
  input :frn_fdis_iu6_t0_i0_s3_t, width: 3
  input :frn_fdis_iu6_t0_i1_vld
  input :frn_fdis_iu6_t0_i1_itag, width: 7
  input :frn_fdis_iu6_t0_i1_ucode, width: 3
  input :frn_fdis_iu6_t0_i1_ucode_cnt, width: 3
  input :frn_fdis_iu6_t0_i1_fuse_nop
  input :frn_fdis_iu6_t0_i1_rte_lq
  input :frn_fdis_iu6_t0_i1_rte_sq
  input :frn_fdis_iu6_t0_i1_rte_fx0
  input :frn_fdis_iu6_t0_i1_rte_fx1
  input :frn_fdis_iu6_t0_i1_rte_axu0
  input :frn_fdis_iu6_t0_i1_rte_axu1
  input :frn_fdis_iu6_t0_i1_valop
  input :frn_fdis_iu6_t0_i1_ord
  input :frn_fdis_iu6_t0_i1_cord
  input :frn_fdis_iu6_t0_i1_error, width: 3
  input :frn_fdis_iu6_t0_i1_btb_entry
  input :frn_fdis_iu6_t0_i1_btb_hist, width: 2
  input :frn_fdis_iu6_t0_i1_bta_val
  input :frn_fdis_iu6_t0_i1_fusion, width: 20
  input :frn_fdis_iu6_t0_i1_spec
  input :frn_fdis_iu6_t0_i1_type_fp
  input :frn_fdis_iu6_t0_i1_type_ap
  input :frn_fdis_iu6_t0_i1_type_spv
  input :frn_fdis_iu6_t0_i1_type_st
  input :frn_fdis_iu6_t0_i1_async_block
  input :frn_fdis_iu6_t0_i1_np1_flush
  input :frn_fdis_iu6_t0_i1_core_block
  input :frn_fdis_iu6_t0_i1_isram
  input :frn_fdis_iu6_t0_i1_isload
  input :frn_fdis_iu6_t0_i1_isstore
  input :frn_fdis_iu6_t0_i1_instr, width: 32
  input :frn_fdis_iu6_t0_i1_ifar, width: 20
  input :frn_fdis_iu6_t0_i1_bta, width: 20
  input :frn_fdis_iu6_t0_i1_br_pred
  input :frn_fdis_iu6_t0_i1_bh_update
  input :frn_fdis_iu6_t0_i1_bh0_hist, width: 2
  input :frn_fdis_iu6_t0_i1_bh1_hist, width: 2
  input :frn_fdis_iu6_t0_i1_bh2_hist, width: 2
  input :frn_fdis_iu6_t0_i1_gshare, width: 18
  input :frn_fdis_iu6_t0_i1_ls_ptr, width: 3
  input :frn_fdis_iu6_t0_i1_match
  input :frn_fdis_iu6_t0_i1_ilat, width: 4
  input :frn_fdis_iu6_t0_i1_t1_v
  input :frn_fdis_iu6_t0_i1_t1_t, width: 3
  input :frn_fdis_iu6_t0_i1_t1_a, width: 6
  input :frn_fdis_iu6_t0_i1_t1_p, width: 6
  input :frn_fdis_iu6_t0_i1_t2_v
  input :frn_fdis_iu6_t0_i1_t2_a, width: 6
  input :frn_fdis_iu6_t0_i1_t2_p, width: 6
  input :frn_fdis_iu6_t0_i1_t2_t, width: 3
  input :frn_fdis_iu6_t0_i1_t3_v
  input :frn_fdis_iu6_t0_i1_t3_a, width: 6
  input :frn_fdis_iu6_t0_i1_t3_p, width: 6
  input :frn_fdis_iu6_t0_i1_t3_t, width: 3
  input :frn_fdis_iu6_t0_i1_s1_v
  input :frn_fdis_iu6_t0_i1_s1_a, width: 6
  input :frn_fdis_iu6_t0_i1_s1_p, width: 6
  input :frn_fdis_iu6_t0_i1_s1_itag, width: 7
  input :frn_fdis_iu6_t0_i1_s1_t, width: 3
  input :frn_fdis_iu6_t0_i1_s1_dep_hit
  input :frn_fdis_iu6_t0_i1_s2_v
  input :frn_fdis_iu6_t0_i1_s2_a, width: 6
  input :frn_fdis_iu6_t0_i1_s2_p, width: 6
  input :frn_fdis_iu6_t0_i1_s2_itag, width: 7
  input :frn_fdis_iu6_t0_i1_s2_t, width: 3
  input :frn_fdis_iu6_t0_i1_s2_dep_hit
  input :frn_fdis_iu6_t0_i1_s3_v
  input :frn_fdis_iu6_t0_i1_s3_a, width: 6
  input :frn_fdis_iu6_t0_i1_s3_p, width: 6
  input :frn_fdis_iu6_t0_i1_s3_itag, width: 7
  input :frn_fdis_iu6_t0_i1_s3_t, width: 3
  input :frn_fdis_iu6_t0_i1_s3_dep_hit
  input :cp_dis_ivax
  input :mm_iu_flush_req
  output :dp_cp_hold_req
  input :mm_iu_hold_done
  input :mm_iu_bus_snoop_hold_req
  output :dp_cp_bus_snoop_hold_req
  input :mm_iu_bus_snoop_hold_done
  input :mm_iu_tlbi_complete
  output :fdis_frn_iu6_stall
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

  wire :siv, width: 151
  wire :sov, width: 151
  wire :tiup
  wire :mm_hold_req_d
  wire :mm_hold_req_l2
  wire :mm_hold_done_d
  wire :mm_hold_done_l2
  wire :hold_req_d
  wire :hold_req_l2
  wire :hold_done_d
  wire :hold_done_l2
  wire :mm_bus_snoop_hold_req_d
  wire :mm_bus_snoop_hold_req_l2
  wire :mm_bus_snoop_hold_done_d
  wire :mm_bus_snoop_hold_done_l2
  wire :ivax_hold_req_d
  wire :ivax_hold_req_l2
  wire :mm_iu_flush_req_d
  wire :mm_iu_flush_req_l2
  wire :mm_iu_hold_done_l2
  wire :mm_iu_bus_snoop_hold_req_d
  wire :mm_iu_bus_snoop_hold_req_l2
  wire :mm_iu_bus_snoop_hold_done_l2
  wire :in_ucode_d
  wire :in_ucode_l2
  wire :in_fusion_d
  wire :in_fusion_l2
  wire :hold_instructions_d
  wire :hold_instructions_l2
  wire :fx0_high_credit_cnt_plus1_temp, width: 5
  wire :fx0_high_credit_cnt_plus1, width: 5
  wire :fx0_high_credit_cnt_minus1_temp, width: 5
  wire :fx0_high_credit_cnt_minus1, width: 5
  wire :fx0_high_credit_cnt_minus2_temp, width: 5
  wire :fx0_high_credit_cnt_minus2, width: 5
  wire :fx0_high_credit_cnt_d, width: 5
  wire :fx0_high_credit_cnt_l2, width: 5
  wire :fx1_high_credit_cnt_plus1_temp, width: 5
  wire :fx1_high_credit_cnt_plus1, width: 5
  wire :fx1_high_credit_cnt_minus1_temp, width: 5
  wire :fx1_high_credit_cnt_minus1, width: 5
  wire :fx1_high_credit_cnt_minus2_temp, width: 5
  wire :fx1_high_credit_cnt_minus2, width: 5
  wire :fx1_high_credit_cnt_d, width: 5
  wire :fx1_high_credit_cnt_l2, width: 5
  wire :lq_cmdq_high_credit_cnt_plus1_temp, width: 5
  wire :lq_cmdq_high_credit_cnt_plus1, width: 5
  wire :lq_cmdq_high_credit_cnt_minus1_temp, width: 5
  wire :lq_cmdq_high_credit_cnt_minus1, width: 5
  wire :lq_cmdq_high_credit_cnt_minus2_temp, width: 5
  wire :lq_cmdq_high_credit_cnt_minus2, width: 5
  wire :lq_cmdq_high_credit_cnt_d, width: 5
  wire :lq_cmdq_high_credit_cnt_l2, width: 5
  wire :sq_cmdq_high_credit_cnt_plus1_temp, width: 5
  wire :sq_cmdq_high_credit_cnt_plus1, width: 5
  wire :sq_cmdq_high_credit_cnt_minus1_temp, width: 5
  wire :sq_cmdq_high_credit_cnt_minus1, width: 5
  wire :sq_cmdq_high_credit_cnt_minus2_temp, width: 5
  wire :sq_cmdq_high_credit_cnt_minus2, width: 5
  wire :sq_cmdq_high_credit_cnt_d, width: 5
  wire :sq_cmdq_high_credit_cnt_l2, width: 5
  wire :fu0_high_credit_cnt_plus1_temp, width: 5
  wire :fu0_high_credit_cnt_plus1, width: 5
  wire :fu0_high_credit_cnt_minus1_temp, width: 5
  wire :fu0_high_credit_cnt_minus1, width: 5
  wire :fu0_high_credit_cnt_minus2_temp, width: 5
  wire :fu0_high_credit_cnt_minus2, width: 5
  wire :fu0_high_credit_cnt_d, width: 5
  wire :fu0_high_credit_cnt_l2, width: 5
  wire :fu1_high_credit_cnt_plus1_temp, width: 5
  wire :fu1_high_credit_cnt_plus1, width: 5
  wire :fu1_high_credit_cnt_minus1_temp, width: 5
  wire :fu1_high_credit_cnt_minus1, width: 5
  wire :fu1_high_credit_cnt_minus2_temp, width: 5
  wire :fu1_high_credit_cnt_minus2, width: 5
  wire :fu1_high_credit_cnt_d, width: 5
  wire :fu1_high_credit_cnt_l2, width: 5
  wire :fx0_med_credit_cnt_plus1_temp, width: 5
  wire :fx0_med_credit_cnt_plus1, width: 5
  wire :fx0_med_credit_cnt_minus1_temp, width: 5
  wire :fx0_med_credit_cnt_minus1, width: 5
  wire :fx0_med_credit_cnt_minus2_temp, width: 5
  wire :fx0_med_credit_cnt_minus2, width: 5
  wire :fx0_med_credit_cnt_d, width: 5
  wire :fx0_med_credit_cnt_l2, width: 5
  wire :fx1_med_credit_cnt_plus1_temp, width: 5
  wire :fx1_med_credit_cnt_plus1, width: 5
  wire :fx1_med_credit_cnt_minus1_temp, width: 5
  wire :fx1_med_credit_cnt_minus1, width: 5
  wire :fx1_med_credit_cnt_minus2_temp, width: 5
  wire :fx1_med_credit_cnt_minus2, width: 5
  wire :fx1_med_credit_cnt_d, width: 5
  wire :fx1_med_credit_cnt_l2, width: 5
  wire :lq_cmdq_med_credit_cnt_plus1_temp, width: 5
  wire :lq_cmdq_med_credit_cnt_plus1, width: 5
  wire :lq_cmdq_med_credit_cnt_minus1_temp, width: 5
  wire :lq_cmdq_med_credit_cnt_minus1, width: 5
  wire :lq_cmdq_med_credit_cnt_minus2_temp, width: 5
  wire :lq_cmdq_med_credit_cnt_minus2, width: 5
  wire :lq_cmdq_med_credit_cnt_d, width: 5
  wire :lq_cmdq_med_credit_cnt_l2, width: 5
  wire :sq_cmdq_med_credit_cnt_plus1_temp, width: 5
  wire :sq_cmdq_med_credit_cnt_plus1, width: 5
  wire :sq_cmdq_med_credit_cnt_minus1_temp, width: 5
  wire :sq_cmdq_med_credit_cnt_minus1, width: 5
  wire :sq_cmdq_med_credit_cnt_minus2_temp, width: 5
  wire :sq_cmdq_med_credit_cnt_minus2, width: 5
  wire :sq_cmdq_med_credit_cnt_d, width: 5
  wire :sq_cmdq_med_credit_cnt_l2, width: 5
  wire :fu0_med_credit_cnt_plus1_temp, width: 5
  wire :fu0_med_credit_cnt_plus1, width: 5
  wire :fu0_med_credit_cnt_minus1_temp, width: 5
  wire :fu0_med_credit_cnt_minus1, width: 5
  wire :fu0_med_credit_cnt_minus2_temp, width: 5
  wire :fu0_med_credit_cnt_minus2, width: 5
  wire :fu0_med_credit_cnt_d, width: 5
  wire :fu0_med_credit_cnt_l2, width: 5
  wire :fu1_med_credit_cnt_plus1_temp, width: 5
  wire :fu1_med_credit_cnt_plus1, width: 5
  wire :fu1_med_credit_cnt_minus1_temp, width: 5
  wire :fu1_med_credit_cnt_minus1, width: 5
  wire :fu1_med_credit_cnt_minus2_temp, width: 5
  wire :fu1_med_credit_cnt_minus2, width: 5
  wire :fu1_med_credit_cnt_d, width: 5
  wire :fu1_med_credit_cnt_l2, width: 5
  wire :fx0_credit_cnt_mux, width: 5
  wire :fx1_credit_cnt_mux, width: 5
  wire :lq_cmdq_credit_cnt_mux, width: 5
  wire :sq_cmdq_credit_cnt_mux, width: 5
  wire :fu0_credit_cnt_mux, width: 5
  wire :fu1_credit_cnt_mux, width: 5
  wire :fx0_total_credit_cnt_d, width: 5
  wire :fx0_total_credit_cnt_l2, width: 5
  wire :fx1_total_credit_cnt_d, width: 5
  wire :fx1_total_credit_cnt_l2, width: 5
  wire :lq_cmdq_total_credit_cnt_d, width: 5
  wire :lq_cmdq_total_credit_cnt_l2, width: 5
  wire :sq_cmdq_total_credit_cnt_d, width: 5
  wire :sq_cmdq_total_credit_cnt_l2, width: 5
  wire :fu0_total_credit_cnt_d, width: 5
  wire :fu0_total_credit_cnt_l2, width: 5
  wire :fu1_total_credit_cnt_d, width: 5
  wire :fu1_total_credit_cnt_l2, width: 5
  wire :total_pri_mask_d
  wire :total_pri_mask_l2
  wire :high_pri_mask_d
  wire :high_pri_mask_l2
  wire :med_pri_mask_d
  wire :med_pri_mask_l2
  wire :low_pri_mask_d
  wire :low_pri_mask_l2
  wire :low_pri_cnt_d, width: 8
  wire :low_pri_cnt_l2, width: 8
  wire :low_pri_max_d, width: 6
  wire :low_pri_max_l2, width: 6
  wire :low_pri_cnt_act
  wire :low_pri_en
  wire :perf_iu6_stall_d
  wire :perf_iu6_stall_l2
  wire :perf_iu6_dispatch_fx0_d, width: 2
  wire :perf_iu6_dispatch_fx0_l2, width: 2
  wire :perf_iu6_dispatch_fx1_d, width: 2
  wire :perf_iu6_dispatch_fx1_l2, width: 2
  wire :perf_iu6_dispatch_lq_d, width: 2
  wire :perf_iu6_dispatch_lq_l2, width: 2
  wire :perf_iu6_dispatch_axu0_d, width: 2
  wire :perf_iu6_dispatch_axu0_l2, width: 2
  wire :perf_iu6_dispatch_axu1_d, width: 2
  wire :perf_iu6_dispatch_axu1_l2, width: 2
  wire :perf_iu6_fx0_credit_stall_d
  wire :perf_iu6_fx0_credit_stall_l2
  wire :perf_iu6_fx1_credit_stall_d
  wire :perf_iu6_fx1_credit_stall_l2
  wire :perf_iu6_lq_credit_stall_d
  wire :perf_iu6_lq_credit_stall_l2
  wire :perf_iu6_sq_credit_stall_d
  wire :perf_iu6_sq_credit_stall_l2
  wire :perf_iu6_axu0_credit_stall_d
  wire :perf_iu6_axu0_credit_stall_l2
  wire :perf_iu6_axu1_credit_stall_d
  wire :perf_iu6_axu1_credit_stall_l2
  wire :iu_pc_fx0_credit_ok_d
  wire :iu_pc_fx0_credit_ok_l2
  wire :iu_pc_fx1_credit_ok_d
  wire :iu_pc_fx1_credit_ok_l2
  wire :iu_pc_lq_credit_ok_d
  wire :iu_pc_lq_credit_ok_l2
  wire :iu_pc_sq_credit_ok_d
  wire :iu_pc_sq_credit_ok_l2
  wire :iu_pc_axu0_credit_ok_d
  wire :iu_pc_axu0_credit_ok_l2
  wire :iu_pc_axu1_credit_ok_d
  wire :iu_pc_axu1_credit_ok_l2
  wire :fx0_credit_cnt_minus_1, width: 2
  wire :fx0_credit_cnt_minus_2, width: 2
  wire :fx0_credit_cnt_plus_1, width: 2
  wire :fx0_credit_cnt_zero, width: 2
  wire :fx1_credit_cnt_minus_1, width: 2
  wire :fx1_credit_cnt_minus_2, width: 2
  wire :fx1_credit_cnt_plus_1, width: 2
  wire :fx1_credit_cnt_zero, width: 2
  wire :lq_cmdq_credit_cnt_minus_1, width: 2
  wire :lq_cmdq_credit_cnt_minus_2, width: 2
  wire :lq_cmdq_credit_cnt_plus_1, width: 2
  wire :lq_cmdq_credit_cnt_zero, width: 2
  wire :sq_cmdq_credit_cnt_minus_1, width: 2
  wire :sq_cmdq_credit_cnt_minus_2, width: 2
  wire :sq_cmdq_credit_cnt_plus_1, width: 2
  wire :sq_cmdq_credit_cnt_zero, width: 2
  wire :fu0_credit_cnt_minus_1, width: 2
  wire :fu0_credit_cnt_minus_2, width: 2
  wire :fu0_credit_cnt_plus_1, width: 2
  wire :fu0_credit_cnt_zero, width: 2
  wire :fu1_credit_cnt_minus_1, width: 2
  wire :fu1_credit_cnt_minus_2, width: 2
  wire :fu1_credit_cnt_plus_1, width: 2
  wire :fu1_credit_cnt_zero, width: 2
  wire :cp_flush_l2
  wire :xu_iu_run_thread_l2
  wire :iu_xu_credits_returned_d
  wire :iu_xu_credits_returned_l2
  wire :last_thread_d
  wire :last_thread_l2
  wire :last_thread_act
  wire :dual_issue_use_fx0_d, width: 2
  wire :dual_issue_use_fx0_l2, width: 2
  wire :fx0_send_cnt, width: 2
  wire :fx1_send_cnt, width: 2
  wire :lq_cmdq_send_cnt, width: 2
  wire :sq_cmdq_send_cnt, width: 2
  wire :fu0_send_cnt, width: 2
  wire :fu1_send_cnt, width: 2
  wire :core_block_ok
  wire :fx0_local_credit_ok
  wire :fx1_local_credit_ok
  wire :lq_cmdq_local_credit_ok
  wire :sq_cmdq_local_credit_ok
  wire :fu0_local_credit_ok
  wire :fu1_local_credit_ok
  wire :fx0_credit_ok
  wire :fx1_credit_ok
  wire :lq_cmdq_credit_ok
  wire :sq_cmdq_credit_ok
  wire :fu0_credit_ok
  wire :fu1_credit_ok
  wire :fx0_both_credit_ok
  wire :fx1_both_credit_ok
  wire :lq_cmdq_both_credit_ok
  wire :sq_cmdq_both_credit_ok
  wire :fu0_both_credit_ok
  wire :fu1_both_credit_ok
  wire :core_block
  wire :send_instructions_all
  wire :send_instructions_local
  wire :send_instructions
  wire :iu_rv_iu6_i0_vld_int
  wire :iu_rv_iu6_i1_vld_int
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_func_slp_sl_thold_1
  wire :pc_iu_func_slp_sl_thold_0
  wire :pc_iu_func_slp_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :spr_high_fx0_cnt, width: 5
  wire :spr_high_fx1_cnt, width: 5
  wire :spr_high_lq_cnt, width: 5
  wire :spr_high_sq_cnt, width: 5
  wire :spr_high_fu0_cnt, width: 5
  wire :spr_high_fu1_cnt, width: 5
  wire :spr_med_fx0_cnt, width: 5
  wire :spr_med_fx1_cnt, width: 5
  wire :spr_med_lq_cnt, width: 5
  wire :spr_med_sq_cnt, width: 5
  wire :spr_med_fu0_cnt, width: 5
  wire :spr_med_fu1_cnt, width: 5
  wire :spr_low_pri_count, width: 6
  wire :frn_fdis_iu6_i0_vld
  wire :frn_fdis_iu6_i0_itag, width: 7
  wire :frn_fdis_iu6_i0_ucode, width: 3
  wire :frn_fdis_iu6_i0_ucode_cnt, width: 3
  wire :frn_fdis_iu6_i0_2ucode
  wire :frn_fdis_iu6_i0_fuse_nop
  wire :frn_fdis_iu6_i0_rte_lq
  wire :frn_fdis_iu6_i0_rte_sq
  wire :frn_fdis_iu6_i0_rte_fx0
  wire :frn_fdis_iu6_i0_rte_fx1
  wire :frn_fdis_iu6_i0_rte_axu0
  wire :frn_fdis_iu6_i0_rte_axu1
  wire :frn_fdis_iu6_i0_valop
  wire :frn_fdis_iu6_i0_ord
  wire :frn_fdis_iu6_i0_cord
  wire :frn_fdis_iu6_i0_error, width: 3
  wire :frn_fdis_iu6_i0_btb_entry
  wire :frn_fdis_iu6_i0_btb_hist, width: 2
  wire :frn_fdis_iu6_i0_bta_val
  wire :frn_fdis_iu6_i0_fusion, width: 20
  wire :frn_fdis_iu6_i0_spec
  wire :frn_fdis_iu6_i0_type_fp
  wire :frn_fdis_iu6_i0_type_ap
  wire :frn_fdis_iu6_i0_type_spv
  wire :frn_fdis_iu6_i0_type_st
  wire :frn_fdis_iu6_i0_async_block
  wire :frn_fdis_iu6_i0_np1_flush
  wire :frn_fdis_iu6_i0_core_block
  wire :frn_fdis_iu6_i0_isram
  wire :frn_fdis_iu6_i0_isload
  wire :frn_fdis_iu6_i0_isstore
  wire :frn_fdis_iu6_i0_instr, width: 32
  wire :frn_fdis_iu6_i0_ifar, width: 20
  wire :frn_fdis_iu6_i0_bta, width: 20
  wire :frn_fdis_iu6_i0_br_pred
  wire :frn_fdis_iu6_i0_bh_update
  wire :frn_fdis_iu6_i0_bh0_hist, width: 2
  wire :frn_fdis_iu6_i0_bh1_hist, width: 2
  wire :frn_fdis_iu6_i0_bh2_hist, width: 2
  wire :frn_fdis_iu6_i0_gshare, width: 18
  wire :frn_fdis_iu6_i0_ls_ptr, width: 3
  wire :frn_fdis_iu6_i0_match
  wire :frn_fdis_iu6_i0_ilat, width: 4
  wire :frn_fdis_iu6_i0_t1_v
  wire :frn_fdis_iu6_i0_t1_t, width: 3
  wire :frn_fdis_iu6_i0_t1_a, width: 6
  wire :frn_fdis_iu6_i0_t1_p, width: 6
  wire :frn_fdis_iu6_i0_t2_v
  wire :frn_fdis_iu6_i0_t2_a, width: 6
  wire :frn_fdis_iu6_i0_t2_p, width: 6
  wire :frn_fdis_iu6_i0_t2_t, width: 3
  wire :frn_fdis_iu6_i0_t3_v
  wire :frn_fdis_iu6_i0_t3_a, width: 6
  wire :frn_fdis_iu6_i0_t3_p, width: 6
  wire :frn_fdis_iu6_i0_t3_t, width: 3
  wire :frn_fdis_iu6_i0_s1_v
  wire :frn_fdis_iu6_i0_s1_a, width: 6
  wire :frn_fdis_iu6_i0_s1_p, width: 6
  wire :frn_fdis_iu6_i0_s1_itag, width: 7
  wire :frn_fdis_iu6_i0_s1_t, width: 3
  wire :frn_fdis_iu6_i0_s1_dep_hit
  wire :frn_fdis_iu6_i0_s2_v
  wire :frn_fdis_iu6_i0_s2_a, width: 6
  wire :frn_fdis_iu6_i0_s2_p, width: 6
  wire :frn_fdis_iu6_i0_s2_itag, width: 7
  wire :frn_fdis_iu6_i0_s2_t, width: 3
  wire :frn_fdis_iu6_i0_s2_dep_hit
  wire :frn_fdis_iu6_i0_s3_v
  wire :frn_fdis_iu6_i0_s3_a, width: 6
  wire :frn_fdis_iu6_i0_s3_p, width: 6
  wire :frn_fdis_iu6_i0_s3_itag, width: 7
  wire :frn_fdis_iu6_i0_s3_t, width: 3
  wire :frn_fdis_iu6_i0_s3_dep_hit
  wire :frn_fdis_iu6_i1_vld
  wire :frn_fdis_iu6_i1_itag, width: 7
  wire :frn_fdis_iu6_i1_ucode, width: 3
  wire :frn_fdis_iu6_i1_ucode_cnt, width: 3
  wire :frn_fdis_iu6_i1_fuse_nop
  wire :frn_fdis_iu6_i1_rte_lq
  wire :frn_fdis_iu6_i1_rte_sq
  wire :frn_fdis_iu6_i1_rte_fx0
  wire :frn_fdis_iu6_i1_rte_fx1
  wire :frn_fdis_iu6_i1_rte_axu0
  wire :frn_fdis_iu6_i1_rte_axu1
  wire :frn_fdis_iu6_i1_valop
  wire :frn_fdis_iu6_i1_ord
  wire :frn_fdis_iu6_i1_cord
  wire :frn_fdis_iu6_i1_error, width: 3
  wire :frn_fdis_iu6_i1_btb_entry
  wire :frn_fdis_iu6_i1_btb_hist, width: 2
  wire :frn_fdis_iu6_i1_bta_val
  wire :frn_fdis_iu6_i1_fusion, width: 20
  wire :frn_fdis_iu6_i1_spec
  wire :frn_fdis_iu6_i1_type_fp
  wire :frn_fdis_iu6_i1_type_ap
  wire :frn_fdis_iu6_i1_type_spv
  wire :frn_fdis_iu6_i1_type_st
  wire :frn_fdis_iu6_i1_async_block
  wire :frn_fdis_iu6_i1_np1_flush
  wire :frn_fdis_iu6_i1_core_block
  wire :frn_fdis_iu6_i1_isram
  wire :frn_fdis_iu6_i1_isload
  wire :frn_fdis_iu6_i1_isstore
  wire :frn_fdis_iu6_i1_instr, width: 32
  wire :frn_fdis_iu6_i1_ifar, width: 20
  wire :frn_fdis_iu6_i1_bta, width: 20
  wire :frn_fdis_iu6_i1_br_pred
  wire :frn_fdis_iu6_i1_bh_update
  wire :frn_fdis_iu6_i1_bh0_hist, width: 2
  wire :frn_fdis_iu6_i1_bh1_hist, width: 2
  wire :frn_fdis_iu6_i1_bh2_hist, width: 2
  wire :frn_fdis_iu6_i1_gshare, width: 18
  wire :frn_fdis_iu6_i1_ls_ptr, width: 3
  wire :frn_fdis_iu6_i1_match
  wire :frn_fdis_iu6_i1_ilat, width: 4
  wire :frn_fdis_iu6_i1_t1_v
  wire :frn_fdis_iu6_i1_t1_t, width: 3
  wire :frn_fdis_iu6_i1_t1_a, width: 6
  wire :frn_fdis_iu6_i1_t1_p, width: 6
  wire :frn_fdis_iu6_i1_t2_v
  wire :frn_fdis_iu6_i1_t2_a, width: 6
  wire :frn_fdis_iu6_i1_t2_p, width: 6
  wire :frn_fdis_iu6_i1_t2_t, width: 3
  wire :frn_fdis_iu6_i1_t3_v
  wire :frn_fdis_iu6_i1_t3_a, width: 6
  wire :frn_fdis_iu6_i1_t3_p, width: 6
  wire :frn_fdis_iu6_i1_t3_t, width: 3
  wire :frn_fdis_iu6_i1_s1_v
  wire :frn_fdis_iu6_i1_s1_a, width: 6
  wire :frn_fdis_iu6_i1_s1_p, width: 6
  wire :frn_fdis_iu6_i1_s1_itag, width: 7
  wire :frn_fdis_iu6_i1_s1_t, width: 3
  wire :frn_fdis_iu6_i1_s1_dep_hit
  wire :frn_fdis_iu6_i1_s2_v
  wire :frn_fdis_iu6_i1_s2_a, width: 6
  wire :frn_fdis_iu6_i1_s2_p, width: 6
  wire :frn_fdis_iu6_i1_s2_itag, width: 7
  wire :frn_fdis_iu6_i1_s2_t, width: 3
  wire :frn_fdis_iu6_i1_s2_dep_hit
  wire :frn_fdis_iu6_i1_s3_v
  wire :frn_fdis_iu6_i1_s3_a, width: 6
  wire :frn_fdis_iu6_i1_s3_p, width: 6
  wire :frn_fdis_iu6_i1_s3_itag, width: 7
  wire :frn_fdis_iu6_i1_s3_t, width: 3
  wire :frn_fdis_iu6_i1_s3_dep_hit
  wire :fx0_send_cnt_zero
  wire :fx0_send_cnt_one
  wire :fx1_send_cnt_zero
  wire :fx1_send_cnt_one
  wire :fu0_send_cnt_zero
  wire :fu0_send_cnt_one
  wire :fu1_send_cnt_zero
  wire :fu1_send_cnt_one
  wire :lq_cmdq_send_cnt_zero
  wire :lq_cmdq_send_cnt_one
  wire :sq_cmdq_send_cnt_zero
  wire :sq_cmdq_send_cnt_one
  wire :funcslp_force
  wire :fx0_send_cnt_t0_zero_y
  wire :fx0_send_cnt_t0_zero_a
  wire :fx0_send_cnt_t0_zero_b
  wire :fx0_send_cnt_t0_one_y
  wire :fx0_send_cnt_t0_one_a
  wire :fx0_send_cnt_t0_one_b
  wire :fx1_send_cnt_t0_zero_y
  wire :fx1_send_cnt_t0_zero_a
  wire :fx1_send_cnt_t0_zero_b
  wire :fx1_send_cnt_t0_one_y
  wire :fx1_send_cnt_t0_one_a
  wire :fx1_send_cnt_t0_one_b
  wire :fu0_send_cnt_t0_zero_y
  wire :fu0_send_cnt_t0_zero_a
  wire :fu0_send_cnt_t0_zero_b
  wire :fu0_send_cnt_t0_one_y
  wire :fu0_send_cnt_t0_one_a
  wire :fu0_send_cnt_t0_one_b
  wire :fu1_send_cnt_t0_zero_y
  wire :fu1_send_cnt_t0_zero_a
  wire :fu1_send_cnt_t0_zero_b
  wire :fu1_send_cnt_t0_one_y
  wire :fu1_send_cnt_t0_one_a
  wire :fu1_send_cnt_t0_one_b
  wire :lq_cmdq_send_cnt_t0_zero_y
  wire :lq_cmdq_send_cnt_t0_zero_a
  wire :lq_cmdq_send_cnt_t0_zero_b
  wire :lq_cmdq_send_cnt_t0_one_y
  wire :lq_cmdq_send_cnt_t0_one_a
  wire :lq_cmdq_send_cnt_t0_one_b
  wire :sq_cmdq_send_cnt_t0_zero_y
  wire :sq_cmdq_send_cnt_t0_zero_a
  wire :sq_cmdq_send_cnt_t0_zero_b
  wire :sq_cmdq_send_cnt_t0_one_y
  wire :sq_cmdq_send_cnt_t0_one_a
  wire :sq_cmdq_send_cnt_t0_one_b
  wire :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_dout, width: 5
  wire :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scin, width: 5
  wire :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout, width: 5
  wire :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_dout, width: 5
  wire :fx0_total_credit_cnt_latch_scin, width: 5
  wire :fx0_total_credit_cnt_latch_scout, width: 5
  wire :fx1_total_credit_cnt_latch_scin, width: 5
  wire :fx1_total_credit_cnt_latch_scout, width: 5
  wire :lq_cmdq_total_cnt_latch_scin, width: 5
  wire :lq_cmdq_total_cnt_latch_scout, width: 5
  wire :sq_cmdq_total_cnt_latch_scin, width: 5
  wire :sq_cmdq_total_cnt_latch_scout, width: 5
  wire :fu0_total_credit_cnt_latch_scin, width: 5
  wire :fu0_total_credit_cnt_latch_scout, width: 5
  wire :fu1_total_credit_cnt_latch_scin, width: 5
  wire :fu1_total_credit_cnt_latch_scout, width: 5
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :xu_iu_run_thread_latch_scin
  wire :xu_iu_run_thread_latch_scout
  wire :iu_xu_credits_returned_latch_scin
  wire :iu_xu_credits_returned_latch_scout
  wire :dual_issue_use_fx0_latch_scin, width: 2
  wire :dual_issue_use_fx0_latch_scout, width: 2
  wire :last_thread_latch_scin
  wire :last_thread_latch_scout
  wire :mm_hold_req_latch_scin
  wire :mm_hold_req_latch_scout
  wire :mm_hold_done_latch_scin
  wire :mm_hold_done_latch_scout
  wire :mm_bus_snoop_hold_req_latch_scin
  wire :mm_bus_snoop_hold_req_latch_scout
  wire :mm_bus_snoop_hold_done_latch_scin
  wire :mm_bus_snoop_hold_done_latch_scout
  wire :hold_instructions_latch_scin
  wire :hold_instructions_latch_scout
  wire :hold_req_latch_scin
  wire :hold_req_latch_scout
  wire :ivax_hold_req_latch_scin
  wire :ivax_hold_req_latch_scout
  wire :hold_done_latch_scin
  wire :hold_done_latch_scout
  wire :mm_iu_flush_req_latch_scin
  wire :mm_iu_flush_req_latch_scout
  wire :mm_iu_hold_done_latch_scin
  wire :mm_iu_hold_done_latch_scout
  wire :mm_iu_bus_snoop_hold_req_latch_scin
  wire :mm_iu_bus_snoop_hold_req_latch_scout
  wire :mm_iu_bus_snoop_hold_done_latch_scin
  wire :mm_iu_bus_snoop_hold_done_latch_scout
  wire :in_ucode_latch_scin
  wire :in_ucode_latch_scout
  wire :in_fusion_latch_scin
  wire :in_fusion_latch_scout
  wire :total_pri_mask_latch_scin
  wire :total_pri_mask_latch_scout
  wire :high_pri_mask_latch_scin
  wire :high_pri_mask_latch_scout
  wire :med_pri_mask_latch_scin
  wire :med_pri_mask_latch_scout
  wire :low_pri_mask_latch_scin
  wire :low_pri_mask_latch_scout
  wire :low_pri_counts_thread_latches_0_low_pri_cnt_latch_scin, width: 8
  wire :low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout, width: 8
  wire :low_pri_counts_thread_latches_0_low_pri_cnt_latch_dout, width: 8
  wire :low_pri_counts_thread_latches_0_low_pri_max_latch_scin, width: 6
  wire :low_pri_counts_thread_latches_0_low_pri_max_latch_scout, width: 6
  wire :low_pri_counts_thread_latches_0_low_pri_max_latch_dout, width: 6
  wire :perf_iu6_stall_latch_scin
  wire :perf_iu6_stall_latch_scout
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scin, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_dout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scin, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_dout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scin, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_dout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scin, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_dout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scin, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout, width: 2
  wire :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_dout, width: 2
  wire :perf_iu6_fx0_credit_stall_latch_scin
  wire :perf_iu6_fx0_credit_stall_latch_scout
  wire :perf_iu6_fx1_credit_stall_latch_scin
  wire :perf_iu6_fx1_credit_stall_latch_scout
  wire :perf_iu6_lq_credit_stall_latch_scin
  wire :perf_iu6_lq_credit_stall_latch_scout
  wire :perf_iu6_sq_credit_stall_latch_scin
  wire :perf_iu6_sq_credit_stall_latch_scout
  wire :perf_iu6_axu0_credit_stall_latch_scin
  wire :perf_iu6_axu0_credit_stall_latch_scout
  wire :perf_iu6_axu1_credit_stall_latch_scin
  wire :perf_iu6_axu1_credit_stall_latch_scout
  wire :iu_pc_fx0_credit_ok_latch_scin
  wire :iu_pc_fx0_credit_ok_latch_scout
  wire :iu_pc_fx1_credit_ok_latch_scin
  wire :iu_pc_fx1_credit_ok_latch_scout
  wire :iu_pc_lq_credit_ok_latch_scin
  wire :iu_pc_lq_credit_ok_latch_scout
  wire :iu_pc_sq_credit_ok_latch_scin
  wire :iu_pc_sq_credit_ok_latch_scout
  wire :iu_pc_axu0_credit_ok_latch_scin
  wire :iu_pc_axu0_credit_ok_latch_scout
  wire :iu_pc_axu1_credit_ok_latch_scin
  wire :iu_pc_axu1_credit_ok_latch_scout
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :fx0_credit_cnt_minus_1_1_1
  wire :fx0_credit_cnt_minus_2_1_1
  wire :fx0_credit_cnt_plus_1_1_1
  wire :fx0_credit_cnt_zero_1_1
  wire :fx1_credit_cnt_minus_1_1_1
  wire :fx1_credit_cnt_minus_2_1_1
  wire :fx1_credit_cnt_plus_1_1_1
  wire :fx1_credit_cnt_zero_1_1
  wire :lq_cmdq_credit_cnt_minus_1_1_1
  wire :lq_cmdq_credit_cnt_minus_2_1_1
  wire :lq_cmdq_credit_cnt_plus_1_1_1
  wire :lq_cmdq_credit_cnt_zero_1_1
  wire :sq_cmdq_credit_cnt_minus_1_1_1
  wire :sq_cmdq_credit_cnt_minus_2_1_1
  wire :sq_cmdq_credit_cnt_plus_1_1_1
  wire :sq_cmdq_credit_cnt_zero_1_1
  wire :fu0_credit_cnt_minus_1_1_1
  wire :fu0_credit_cnt_minus_2_1_1
  wire :fu0_credit_cnt_plus_1_1_1
  wire :fu0_credit_cnt_zero_1_1
  wire :fu1_credit_cnt_minus_1_1_1
  wire :fu1_credit_cnt_minus_2_1_1
  wire :fu1_credit_cnt_plus_1_1_1
  wire :fu1_credit_cnt_zero_1_1
  wire :perf_iu6_dispatch_fx0_d_0_0
  wire :perf_iu6_dispatch_fx0_d_1_1
  wire :perf_iu6_dispatch_fx1_d_0_0
  wire :perf_iu6_dispatch_fx1_d_1_1
  wire :perf_iu6_dispatch_lq_d_0_0
  wire :perf_iu6_dispatch_lq_d_1_1
  wire :perf_iu6_dispatch_axu0_d_0_0
  wire :perf_iu6_dispatch_axu0_d_1_1
  wire :perf_iu6_dispatch_axu1_d_0_0
  wire :perf_iu6_dispatch_axu1_d_1_1

  instance :fx0_send_cnt_t0_zero, TriNor2
  port [:fx0_send_cnt_t0_zero, :y] => :fx0_send_cnt_t0_zero_y
  port :fx0_send_cnt_t0_zero_a => [:fx0_send_cnt_t0_zero, :a]
  port :fx0_send_cnt_t0_zero_b => [:fx0_send_cnt_t0_zero, :b]

  instance :fx0_send_cnt_t0_one, TriXor2
  port [:fx0_send_cnt_t0_one, :y] => :fx0_send_cnt_t0_one_y
  port :fx0_send_cnt_t0_one_a => [:fx0_send_cnt_t0_one, :a]
  port :fx0_send_cnt_t0_one_b => [:fx0_send_cnt_t0_one, :b]

  instance :fx1_send_cnt_t0_zero, TriNor2
  port [:fx1_send_cnt_t0_zero, :y] => :fx1_send_cnt_t0_zero_y
  port :fx1_send_cnt_t0_zero_a => [:fx1_send_cnt_t0_zero, :a]
  port :fx1_send_cnt_t0_zero_b => [:fx1_send_cnt_t0_zero, :b]

  instance :fx1_send_cnt_t0_one, TriXor2
  port [:fx1_send_cnt_t0_one, :y] => :fx1_send_cnt_t0_one_y
  port :fx1_send_cnt_t0_one_a => [:fx1_send_cnt_t0_one, :a]
  port :fx1_send_cnt_t0_one_b => [:fx1_send_cnt_t0_one, :b]

  instance :fu0_send_cnt_t0_zero, TriNor2
  port [:fu0_send_cnt_t0_zero, :y] => :fu0_send_cnt_t0_zero_y
  port :fu0_send_cnt_t0_zero_a => [:fu0_send_cnt_t0_zero, :a]
  port :fu0_send_cnt_t0_zero_b => [:fu0_send_cnt_t0_zero, :b]

  instance :fu0_send_cnt_t0_one, TriXor2
  port [:fu0_send_cnt_t0_one, :y] => :fu0_send_cnt_t0_one_y
  port :fu0_send_cnt_t0_one_a => [:fu0_send_cnt_t0_one, :a]
  port :fu0_send_cnt_t0_one_b => [:fu0_send_cnt_t0_one, :b]

  instance :fu1_send_cnt_t0_zero, TriNor2
  port [:fu1_send_cnt_t0_zero, :y] => :fu1_send_cnt_t0_zero_y
  port :fu1_send_cnt_t0_zero_a => [:fu1_send_cnt_t0_zero, :a]
  port :fu1_send_cnt_t0_zero_b => [:fu1_send_cnt_t0_zero, :b]

  instance :fu1_send_cnt_t0_one, TriXor2
  port [:fu1_send_cnt_t0_one, :y] => :fu1_send_cnt_t0_one_y
  port :fu1_send_cnt_t0_one_a => [:fu1_send_cnt_t0_one, :a]
  port :fu1_send_cnt_t0_one_b => [:fu1_send_cnt_t0_one, :b]

  instance :lq_cmdq_send_cnt_t0_zero, TriNor2
  port [:lq_cmdq_send_cnt_t0_zero, :y] => :lq_cmdq_send_cnt_t0_zero_y
  port :lq_cmdq_send_cnt_t0_zero_a => [:lq_cmdq_send_cnt_t0_zero, :a]
  port :lq_cmdq_send_cnt_t0_zero_b => [:lq_cmdq_send_cnt_t0_zero, :b]

  instance :lq_cmdq_send_cnt_t0_one, TriXor2
  port [:lq_cmdq_send_cnt_t0_one, :y] => :lq_cmdq_send_cnt_t0_one_y
  port :lq_cmdq_send_cnt_t0_one_a => [:lq_cmdq_send_cnt_t0_one, :a]
  port :lq_cmdq_send_cnt_t0_one_b => [:lq_cmdq_send_cnt_t0_one, :b]

  instance :sq_cmdq_send_cnt_t0_zero, TriNor2
  port [:sq_cmdq_send_cnt_t0_zero, :y] => :sq_cmdq_send_cnt_t0_zero_y
  port :sq_cmdq_send_cnt_t0_zero_a => [:sq_cmdq_send_cnt_t0_zero, :a]
  port :sq_cmdq_send_cnt_t0_zero_b => [:sq_cmdq_send_cnt_t0_zero, :b]

  instance :sq_cmdq_send_cnt_t0_one, TriXor2
  port [:sq_cmdq_send_cnt_t0_one, :y] => :sq_cmdq_send_cnt_t0_one_y
  port :sq_cmdq_send_cnt_t0_one_a => [:sq_cmdq_send_cnt_t0_one, :a]
  port :sq_cmdq_send_cnt_t0_one_b => [:sq_cmdq_send_cnt_t0_one, :b]

  instance :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, TriRlmregP126
  port :vdd => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :scin]
  port :fx0_high_credit_cnt_d => [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fx0_high_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, TriRlmregP126
  port :vdd => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :scin]
  port :fx1_high_credit_cnt_d => [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fx1_high_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, TriRlmregP127
  port :vdd => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scin => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :scin]
  port :lq_cmdq_high_credit_cnt_d => [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :scout] => :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout
  port [:xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch, :dout] => :xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_dout

  instance :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, TriRlmregP126
  port :vdd => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scin => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :scin]
  port :sq_cmdq_high_credit_cnt_d => [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :scout] => :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout
  port [:xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch, :dout] => :xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, TriRlmregP126
  port :vdd => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :scin]
  port :fu0_high_credit_cnt_d => [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fu0_high_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, TriRlmregP128
  port :vdd => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :scin]
  port :fu1_high_credit_cnt_d => [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fu1_high_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, TriRlmregP129
  port :vdd => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :scin]
  port :fx0_med_credit_cnt_d => [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fx0_med_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, TriRlmregP129
  port :vdd => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :scin]
  port :fx1_med_credit_cnt_d => [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fx1_med_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, TriRlmregP130
  port :vdd => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scin => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :scin]
  port :lq_cmdq_med_credit_cnt_d => [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :scout] => :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout
  port [:xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch, :dout] => :xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_dout

  instance :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, TriRlmregP129
  port :vdd => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scin => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :scin]
  port :sq_cmdq_med_credit_cnt_d => [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :scout] => :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout
  port [:xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch, :dout] => :xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, TriRlmregP129
  port :vdd => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :scin]
  port :fu0_med_credit_cnt_d => [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fu0_med_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_dout

  instance :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, TriRlmregP19
  port :vdd => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :vd]
  port :gnd => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :gd]
  port :clk => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :clk]
  port :rst => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :rst]
  port :tiup => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :act]
  port :force_t => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :thold_b]
  port :d_mode => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :sg]
  port :delay_lclkr => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :mpw2_b]
  port :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scin => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :scin]
  port :fu1_med_credit_cnt_d => [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :din]
  port [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :scout] => :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout
  port [:xhdl7_thread_latches_0_fu1_med_credit_cnt_latch, :dout] => :xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_dout

  instance :fx0_total_credit_cnt_latch, TriRlmregP131
  port :vdd => [:fx0_total_credit_cnt_latch, :vd]
  port :gnd => [:fx0_total_credit_cnt_latch, :gd]
  port :clk => [:fx0_total_credit_cnt_latch, :clk]
  port :rst => [:fx0_total_credit_cnt_latch, :rst]
  port :tiup => [:fx0_total_credit_cnt_latch, :act]
  port :force_t => [:fx0_total_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fx0_total_credit_cnt_latch, :thold_b]
  port :d_mode => [:fx0_total_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:fx0_total_credit_cnt_latch, :sg]
  port :delay_lclkr => [:fx0_total_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:fx0_total_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:fx0_total_credit_cnt_latch, :mpw2_b]
  port :fx0_total_credit_cnt_latch_scin => [:fx0_total_credit_cnt_latch, :scin]
  port :fx0_total_credit_cnt_d => [:fx0_total_credit_cnt_latch, :din]
  port [:fx0_total_credit_cnt_latch, :scout] => :fx0_total_credit_cnt_latch_scout
  port [:fx0_total_credit_cnt_latch, :dout] => :fx0_total_credit_cnt_l2

  instance :fx1_total_credit_cnt_latch, TriRlmregP131
  port :vdd => [:fx1_total_credit_cnt_latch, :vd]
  port :gnd => [:fx1_total_credit_cnt_latch, :gd]
  port :clk => [:fx1_total_credit_cnt_latch, :clk]
  port :rst => [:fx1_total_credit_cnt_latch, :rst]
  port :tiup => [:fx1_total_credit_cnt_latch, :act]
  port :force_t => [:fx1_total_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fx1_total_credit_cnt_latch, :thold_b]
  port :d_mode => [:fx1_total_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:fx1_total_credit_cnt_latch, :sg]
  port :delay_lclkr => [:fx1_total_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:fx1_total_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:fx1_total_credit_cnt_latch, :mpw2_b]
  port :fx1_total_credit_cnt_latch_scin => [:fx1_total_credit_cnt_latch, :scin]
  port :fx1_total_credit_cnt_d => [:fx1_total_credit_cnt_latch, :din]
  port [:fx1_total_credit_cnt_latch, :scout] => :fx1_total_credit_cnt_latch_scout
  port [:fx1_total_credit_cnt_latch, :dout] => :fx1_total_credit_cnt_l2

  instance :lq_cmdq_total_cnt_latch, TriRlmregP132
  port :vdd => [:lq_cmdq_total_cnt_latch, :vd]
  port :gnd => [:lq_cmdq_total_cnt_latch, :gd]
  port :clk => [:lq_cmdq_total_cnt_latch, :clk]
  port :rst => [:lq_cmdq_total_cnt_latch, :rst]
  port :tiup => [:lq_cmdq_total_cnt_latch, :act]
  port :force_t => [:lq_cmdq_total_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:lq_cmdq_total_cnt_latch, :thold_b]
  port :d_mode => [:lq_cmdq_total_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:lq_cmdq_total_cnt_latch, :sg]
  port :delay_lclkr => [:lq_cmdq_total_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:lq_cmdq_total_cnt_latch, :mpw1_b]
  port :mpw2_b => [:lq_cmdq_total_cnt_latch, :mpw2_b]
  port :lq_cmdq_total_cnt_latch_scin => [:lq_cmdq_total_cnt_latch, :scin]
  port :lq_cmdq_total_credit_cnt_d => [:lq_cmdq_total_cnt_latch, :din]
  port [:lq_cmdq_total_cnt_latch, :scout] => :lq_cmdq_total_cnt_latch_scout
  port [:lq_cmdq_total_cnt_latch, :dout] => :lq_cmdq_total_credit_cnt_l2

  instance :sq_cmdq_total_cnt_latch, TriRlmregP131
  port :vdd => [:sq_cmdq_total_cnt_latch, :vd]
  port :gnd => [:sq_cmdq_total_cnt_latch, :gd]
  port :clk => [:sq_cmdq_total_cnt_latch, :clk]
  port :rst => [:sq_cmdq_total_cnt_latch, :rst]
  port :tiup => [:sq_cmdq_total_cnt_latch, :act]
  port :force_t => [:sq_cmdq_total_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:sq_cmdq_total_cnt_latch, :thold_b]
  port :d_mode => [:sq_cmdq_total_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:sq_cmdq_total_cnt_latch, :sg]
  port :delay_lclkr => [:sq_cmdq_total_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:sq_cmdq_total_cnt_latch, :mpw1_b]
  port :mpw2_b => [:sq_cmdq_total_cnt_latch, :mpw2_b]
  port :sq_cmdq_total_cnt_latch_scin => [:sq_cmdq_total_cnt_latch, :scin]
  port :sq_cmdq_total_credit_cnt_d => [:sq_cmdq_total_cnt_latch, :din]
  port [:sq_cmdq_total_cnt_latch, :scout] => :sq_cmdq_total_cnt_latch_scout
  port [:sq_cmdq_total_cnt_latch, :dout] => :sq_cmdq_total_credit_cnt_l2

  instance :fu0_total_credit_cnt_latch, TriRlmregP131
  port :vdd => [:fu0_total_credit_cnt_latch, :vd]
  port :gnd => [:fu0_total_credit_cnt_latch, :gd]
  port :clk => [:fu0_total_credit_cnt_latch, :clk]
  port :rst => [:fu0_total_credit_cnt_latch, :rst]
  port :tiup => [:fu0_total_credit_cnt_latch, :act]
  port :force_t => [:fu0_total_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fu0_total_credit_cnt_latch, :thold_b]
  port :d_mode => [:fu0_total_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:fu0_total_credit_cnt_latch, :sg]
  port :delay_lclkr => [:fu0_total_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:fu0_total_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:fu0_total_credit_cnt_latch, :mpw2_b]
  port :fu0_total_credit_cnt_latch_scin => [:fu0_total_credit_cnt_latch, :scin]
  port :fu0_total_credit_cnt_d => [:fu0_total_credit_cnt_latch, :din]
  port [:fu0_total_credit_cnt_latch, :scout] => :fu0_total_credit_cnt_latch_scout
  port [:fu0_total_credit_cnt_latch, :dout] => :fu0_total_credit_cnt_l2

  instance :fu1_total_credit_cnt_latch, TriRlmregP19
  port :vdd => [:fu1_total_credit_cnt_latch, :vd]
  port :gnd => [:fu1_total_credit_cnt_latch, :gd]
  port :clk => [:fu1_total_credit_cnt_latch, :clk]
  port :rst => [:fu1_total_credit_cnt_latch, :rst]
  port :tiup => [:fu1_total_credit_cnt_latch, :act]
  port :force_t => [:fu1_total_credit_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fu1_total_credit_cnt_latch, :thold_b]
  port :d_mode => [:fu1_total_credit_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:fu1_total_credit_cnt_latch, :sg]
  port :delay_lclkr => [:fu1_total_credit_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:fu1_total_credit_cnt_latch, :mpw1_b]
  port :mpw2_b => [:fu1_total_credit_cnt_latch, :mpw2_b]
  port :fu1_total_credit_cnt_latch_scin => [:fu1_total_credit_cnt_latch, :scin]
  port :fu1_total_credit_cnt_d => [:fu1_total_credit_cnt_latch, :din]
  port [:fu1_total_credit_cnt_latch, :scout] => :fu1_total_credit_cnt_latch_scout
  port [:fu1_total_credit_cnt_latch, :dout] => :fu1_total_credit_cnt_l2

  instance :cp_flush_latch, TriRlmregP29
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
  port :cp_flush => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_l2

  instance :xu_iu_run_thread_latch, TriRlmregP29
  port :vdd => [:xu_iu_run_thread_latch, :vd]
  port :gnd => [:xu_iu_run_thread_latch, :gd]
  port :clk => [:xu_iu_run_thread_latch, :clk]
  port :rst => [:xu_iu_run_thread_latch, :rst]
  port :tiup => [:xu_iu_run_thread_latch, :act]
  port :force_t => [:xu_iu_run_thread_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xu_iu_run_thread_latch, :thold_b]
  port :d_mode => [:xu_iu_run_thread_latch, :d_mode]
  port :pc_iu_sg_0 => [:xu_iu_run_thread_latch, :sg]
  port :delay_lclkr => [:xu_iu_run_thread_latch, :delay_lclkr]
  port :mpw1_b => [:xu_iu_run_thread_latch, :mpw1_b]
  port :mpw2_b => [:xu_iu_run_thread_latch, :mpw2_b]
  port :xu_iu_run_thread_latch_scin => [:xu_iu_run_thread_latch, :scin]
  port :xu_iu_run_thread => [:xu_iu_run_thread_latch, :din]
  port [:xu_iu_run_thread_latch, :scout] => :xu_iu_run_thread_latch_scout
  port [:xu_iu_run_thread_latch, :dout] => :xu_iu_run_thread_l2

  instance :iu_xu_credits_returned_latch, TriRlmlatchP
  port :vdd => [:iu_xu_credits_returned_latch, :vd]
  port :gnd => [:iu_xu_credits_returned_latch, :gd]
  port :clk => [:iu_xu_credits_returned_latch, :clk]
  port :rst => [:iu_xu_credits_returned_latch, :rst]
  port :tiup => [:iu_xu_credits_returned_latch, :act]
  port :force_t => [:iu_xu_credits_returned_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_xu_credits_returned_latch, :thold_b]
  port :d_mode => [:iu_xu_credits_returned_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_xu_credits_returned_latch, :sg]
  port :delay_lclkr => [:iu_xu_credits_returned_latch, :delay_lclkr]
  port :mpw1_b => [:iu_xu_credits_returned_latch, :mpw1_b]
  port :mpw2_b => [:iu_xu_credits_returned_latch, :mpw2_b]
  port :iu_xu_credits_returned_latch_scin => [:iu_xu_credits_returned_latch, :scin]
  port :iu_xu_credits_returned_d => [:iu_xu_credits_returned_latch, :din]
  port [:iu_xu_credits_returned_latch, :scout] => :iu_xu_credits_returned_latch_scout
  port [:iu_xu_credits_returned_latch, :dout] => :iu_xu_credits_returned_l2

  instance :dual_issue_use_fx0_latch, TriRlmregP13
  port :vdd => [:dual_issue_use_fx0_latch, :vd]
  port :gnd => [:dual_issue_use_fx0_latch, :gd]
  port :clk => [:dual_issue_use_fx0_latch, :clk]
  port :rst => [:dual_issue_use_fx0_latch, :rst]
  port :tiup => [:dual_issue_use_fx0_latch, :act]
  port :force_t => [:dual_issue_use_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:dual_issue_use_fx0_latch, :thold_b]
  port :d_mode => [:dual_issue_use_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:dual_issue_use_fx0_latch, :sg]
  port :delay_lclkr => [:dual_issue_use_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:dual_issue_use_fx0_latch, :mpw1_b]
  port :mpw2_b => [:dual_issue_use_fx0_latch, :mpw2_b]
  port :dual_issue_use_fx0_latch_scin => [:dual_issue_use_fx0_latch, :scin]
  port :dual_issue_use_fx0_d => [:dual_issue_use_fx0_latch, :din]
  port [:dual_issue_use_fx0_latch, :scout] => :dual_issue_use_fx0_latch_scout
  port [:dual_issue_use_fx0_latch, :dout] => :dual_issue_use_fx0_l2

  instance :last_thread_latch, TriRlmregP133
  port :vdd => [:last_thread_latch, :vd]
  port :gnd => [:last_thread_latch, :gd]
  port :clk => [:last_thread_latch, :clk]
  port :rst => [:last_thread_latch, :rst]
  port :last_thread_act => [:last_thread_latch, :act]
  port :force_t => [:last_thread_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:last_thread_latch, :thold_b]
  port :d_mode => [:last_thread_latch, :d_mode]
  port :pc_iu_sg_0 => [:last_thread_latch, :sg]
  port :delay_lclkr => [:last_thread_latch, :delay_lclkr]
  port :mpw1_b => [:last_thread_latch, :mpw1_b]
  port :mpw2_b => [:last_thread_latch, :mpw2_b]
  port :last_thread_latch_scin => [:last_thread_latch, :scin]
  port :last_thread_d => [:last_thread_latch, :din]
  port [:last_thread_latch, :scout] => :last_thread_latch_scout
  port [:last_thread_latch, :dout] => :last_thread_l2

  instance :mm_hold_req_latch, TriRlmregP29
  port :vdd => [:mm_hold_req_latch, :vd]
  port :gnd => [:mm_hold_req_latch, :gd]
  port :clk => [:mm_hold_req_latch, :clk]
  port :rst => [:mm_hold_req_latch, :rst]
  port :tiup => [:mm_hold_req_latch, :act]
  port :funcslp_force => [:mm_hold_req_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_hold_req_latch, :thold_b]
  port :d_mode => [:mm_hold_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_hold_req_latch, :sg]
  port :delay_lclkr => [:mm_hold_req_latch, :delay_lclkr]
  port :mpw1_b => [:mm_hold_req_latch, :mpw1_b]
  port :mpw2_b => [:mm_hold_req_latch, :mpw2_b]
  port :mm_hold_req_latch_scin => [:mm_hold_req_latch, :scin]
  port :mm_hold_req_d => [:mm_hold_req_latch, :din]
  port [:mm_hold_req_latch, :scout] => :mm_hold_req_latch_scout
  port [:mm_hold_req_latch, :dout] => :mm_hold_req_l2

  instance :mm_hold_done_latch, TriRlmregP29
  port :vdd => [:mm_hold_done_latch, :vd]
  port :gnd => [:mm_hold_done_latch, :gd]
  port :clk => [:mm_hold_done_latch, :clk]
  port :rst => [:mm_hold_done_latch, :rst]
  port :tiup => [:mm_hold_done_latch, :act]
  port :funcslp_force => [:mm_hold_done_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_hold_done_latch, :thold_b]
  port :d_mode => [:mm_hold_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_hold_done_latch, :sg]
  port :delay_lclkr => [:mm_hold_done_latch, :delay_lclkr]
  port :mpw1_b => [:mm_hold_done_latch, :mpw1_b]
  port :mpw2_b => [:mm_hold_done_latch, :mpw2_b]
  port :mm_hold_done_latch_scin => [:mm_hold_done_latch, :scin]
  port :mm_hold_done_d => [:mm_hold_done_latch, :din]
  port [:mm_hold_done_latch, :scout] => :mm_hold_done_latch_scout
  port [:mm_hold_done_latch, :dout] => :mm_hold_done_l2

  instance :mm_bus_snoop_hold_req_latch, TriRlmregP29
  port :vdd => [:mm_bus_snoop_hold_req_latch, :vd]
  port :gnd => [:mm_bus_snoop_hold_req_latch, :gd]
  port :clk => [:mm_bus_snoop_hold_req_latch, :clk]
  port :rst => [:mm_bus_snoop_hold_req_latch, :rst]
  port :tiup => [:mm_bus_snoop_hold_req_latch, :act]
  port :funcslp_force => [:mm_bus_snoop_hold_req_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_bus_snoop_hold_req_latch, :thold_b]
  port :d_mode => [:mm_bus_snoop_hold_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_bus_snoop_hold_req_latch, :sg]
  port :delay_lclkr => [:mm_bus_snoop_hold_req_latch, :delay_lclkr]
  port :mpw1_b => [:mm_bus_snoop_hold_req_latch, :mpw1_b]
  port :mpw2_b => [:mm_bus_snoop_hold_req_latch, :mpw2_b]
  port :mm_bus_snoop_hold_req_latch_scin => [:mm_bus_snoop_hold_req_latch, :scin]
  port :mm_bus_snoop_hold_req_d => [:mm_bus_snoop_hold_req_latch, :din]
  port [:mm_bus_snoop_hold_req_latch, :scout] => :mm_bus_snoop_hold_req_latch_scout
  port [:mm_bus_snoop_hold_req_latch, :dout] => :mm_bus_snoop_hold_req_l2

  instance :mm_bus_snoop_hold_done_latch, TriRlmregP29
  port :vdd => [:mm_bus_snoop_hold_done_latch, :vd]
  port :gnd => [:mm_bus_snoop_hold_done_latch, :gd]
  port :clk => [:mm_bus_snoop_hold_done_latch, :clk]
  port :rst => [:mm_bus_snoop_hold_done_latch, :rst]
  port :tiup => [:mm_bus_snoop_hold_done_latch, :act]
  port :funcslp_force => [:mm_bus_snoop_hold_done_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_bus_snoop_hold_done_latch, :thold_b]
  port :d_mode => [:mm_bus_snoop_hold_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_bus_snoop_hold_done_latch, :sg]
  port :delay_lclkr => [:mm_bus_snoop_hold_done_latch, :delay_lclkr]
  port :mpw1_b => [:mm_bus_snoop_hold_done_latch, :mpw1_b]
  port :mpw2_b => [:mm_bus_snoop_hold_done_latch, :mpw2_b]
  port :mm_bus_snoop_hold_done_latch_scin => [:mm_bus_snoop_hold_done_latch, :scin]
  port :mm_bus_snoop_hold_done_d => [:mm_bus_snoop_hold_done_latch, :din]
  port [:mm_bus_snoop_hold_done_latch, :scout] => :mm_bus_snoop_hold_done_latch_scout
  port [:mm_bus_snoop_hold_done_latch, :dout] => :mm_bus_snoop_hold_done_l2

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

  instance :hold_req_latch, TriRlmregP29
  port :vdd => [:hold_req_latch, :vd]
  port :gnd => [:hold_req_latch, :gd]
  port :clk => [:hold_req_latch, :clk]
  port :rst => [:hold_req_latch, :rst]
  port :tiup => [:hold_req_latch, :act]
  port :force_t => [:hold_req_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:hold_req_latch, :thold_b]
  port :d_mode => [:hold_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:hold_req_latch, :sg]
  port :delay_lclkr => [:hold_req_latch, :delay_lclkr]
  port :mpw1_b => [:hold_req_latch, :mpw1_b]
  port :mpw2_b => [:hold_req_latch, :mpw2_b]
  port :hold_req_latch_scin => [:hold_req_latch, :scin]
  port :hold_req_d => [:hold_req_latch, :din]
  port [:hold_req_latch, :scout] => :hold_req_latch_scout
  port [:hold_req_latch, :dout] => :hold_req_l2

  instance :ivax_hold_req_latch, TriRlmregP29
  port :vdd => [:ivax_hold_req_latch, :vd]
  port :gnd => [:ivax_hold_req_latch, :gd]
  port :clk => [:ivax_hold_req_latch, :clk]
  port :rst => [:ivax_hold_req_latch, :rst]
  port :tiup => [:ivax_hold_req_latch, :act]
  port :force_t => [:ivax_hold_req_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ivax_hold_req_latch, :thold_b]
  port :d_mode => [:ivax_hold_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:ivax_hold_req_latch, :sg]
  port :delay_lclkr => [:ivax_hold_req_latch, :delay_lclkr]
  port :mpw1_b => [:ivax_hold_req_latch, :mpw1_b]
  port :mpw2_b => [:ivax_hold_req_latch, :mpw2_b]
  port :ivax_hold_req_latch_scin => [:ivax_hold_req_latch, :scin]
  port :ivax_hold_req_d => [:ivax_hold_req_latch, :din]
  port [:ivax_hold_req_latch, :scout] => :ivax_hold_req_latch_scout
  port [:ivax_hold_req_latch, :dout] => :ivax_hold_req_l2

  instance :hold_done_latch, TriRlmregP29
  port :vdd => [:hold_done_latch, :vd]
  port :gnd => [:hold_done_latch, :gd]
  port :clk => [:hold_done_latch, :clk]
  port :rst => [:hold_done_latch, :rst]
  port :tiup => [:hold_done_latch, :act]
  port :force_t => [:hold_done_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:hold_done_latch, :thold_b]
  port :d_mode => [:hold_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:hold_done_latch, :sg]
  port :delay_lclkr => [:hold_done_latch, :delay_lclkr]
  port :mpw1_b => [:hold_done_latch, :mpw1_b]
  port :mpw2_b => [:hold_done_latch, :mpw2_b]
  port :hold_done_latch_scin => [:hold_done_latch, :scin]
  port :hold_done_d => [:hold_done_latch, :din]
  port [:hold_done_latch, :scout] => :hold_done_latch_scout
  port [:hold_done_latch, :dout] => :hold_done_l2

  instance :mm_iu_flush_req_latch, TriRlmregP29
  port :vdd => [:mm_iu_flush_req_latch, :vd]
  port :gnd => [:mm_iu_flush_req_latch, :gd]
  port :clk => [:mm_iu_flush_req_latch, :clk]
  port :rst => [:mm_iu_flush_req_latch, :rst]
  port :tiup => [:mm_iu_flush_req_latch, :act]
  port :funcslp_force => [:mm_iu_flush_req_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_iu_flush_req_latch, :thold_b]
  port :d_mode => [:mm_iu_flush_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_iu_flush_req_latch, :sg]
  port :delay_lclkr => [:mm_iu_flush_req_latch, :delay_lclkr]
  port :mpw1_b => [:mm_iu_flush_req_latch, :mpw1_b]
  port :mpw2_b => [:mm_iu_flush_req_latch, :mpw2_b]
  port :mm_iu_flush_req_latch_scin => [:mm_iu_flush_req_latch, :scin]
  port :mm_iu_flush_req_d => [:mm_iu_flush_req_latch, :din]
  port [:mm_iu_flush_req_latch, :scout] => :mm_iu_flush_req_latch_scout
  port [:mm_iu_flush_req_latch, :dout] => :mm_iu_flush_req_l2

  instance :mm_iu_hold_done_latch, TriRlmregP29
  port :vdd => [:mm_iu_hold_done_latch, :vd]
  port :gnd => [:mm_iu_hold_done_latch, :gd]
  port :clk => [:mm_iu_hold_done_latch, :clk]
  port :rst => [:mm_iu_hold_done_latch, :rst]
  port :tiup => [:mm_iu_hold_done_latch, :act]
  port :funcslp_force => [:mm_iu_hold_done_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_iu_hold_done_latch, :thold_b]
  port :d_mode => [:mm_iu_hold_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_iu_hold_done_latch, :sg]
  port :delay_lclkr => [:mm_iu_hold_done_latch, :delay_lclkr]
  port :mpw1_b => [:mm_iu_hold_done_latch, :mpw1_b]
  port :mpw2_b => [:mm_iu_hold_done_latch, :mpw2_b]
  port :mm_iu_hold_done_latch_scin => [:mm_iu_hold_done_latch, :scin]
  port :mm_iu_hold_done => [:mm_iu_hold_done_latch, :din]
  port [:mm_iu_hold_done_latch, :scout] => :mm_iu_hold_done_latch_scout
  port [:mm_iu_hold_done_latch, :dout] => :mm_iu_hold_done_l2

  instance :mm_iu_bus_snoop_hold_req_latch, TriRlmregP29
  port :vdd => [:mm_iu_bus_snoop_hold_req_latch, :vd]
  port :gnd => [:mm_iu_bus_snoop_hold_req_latch, :gd]
  port :clk => [:mm_iu_bus_snoop_hold_req_latch, :clk]
  port :rst => [:mm_iu_bus_snoop_hold_req_latch, :rst]
  port :tiup => [:mm_iu_bus_snoop_hold_req_latch, :act]
  port :funcslp_force => [:mm_iu_bus_snoop_hold_req_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_iu_bus_snoop_hold_req_latch, :thold_b]
  port :d_mode => [:mm_iu_bus_snoop_hold_req_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_iu_bus_snoop_hold_req_latch, :sg]
  port :delay_lclkr => [:mm_iu_bus_snoop_hold_req_latch, :delay_lclkr]
  port :mpw1_b => [:mm_iu_bus_snoop_hold_req_latch, :mpw1_b]
  port :mpw2_b => [:mm_iu_bus_snoop_hold_req_latch, :mpw2_b]
  port :mm_iu_bus_snoop_hold_req_latch_scin => [:mm_iu_bus_snoop_hold_req_latch, :scin]
  port :mm_iu_bus_snoop_hold_req_d => [:mm_iu_bus_snoop_hold_req_latch, :din]
  port [:mm_iu_bus_snoop_hold_req_latch, :scout] => :mm_iu_bus_snoop_hold_req_latch_scout
  port [:mm_iu_bus_snoop_hold_req_latch, :dout] => :mm_iu_bus_snoop_hold_req_l2

  instance :mm_iu_bus_snoop_hold_done_latch, TriRlmregP29
  port :vdd => [:mm_iu_bus_snoop_hold_done_latch, :vd]
  port :gnd => [:mm_iu_bus_snoop_hold_done_latch, :gd]
  port :clk => [:mm_iu_bus_snoop_hold_done_latch, :clk]
  port :rst => [:mm_iu_bus_snoop_hold_done_latch, :rst]
  port :tiup => [:mm_iu_bus_snoop_hold_done_latch, :act]
  port :funcslp_force => [:mm_iu_bus_snoop_hold_done_latch, :force_t]
  port :pc_iu_func_slp_sl_thold_0_b => [:mm_iu_bus_snoop_hold_done_latch, :thold_b]
  port :d_mode => [:mm_iu_bus_snoop_hold_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:mm_iu_bus_snoop_hold_done_latch, :sg]
  port :delay_lclkr => [:mm_iu_bus_snoop_hold_done_latch, :delay_lclkr]
  port :mpw1_b => [:mm_iu_bus_snoop_hold_done_latch, :mpw1_b]
  port :mpw2_b => [:mm_iu_bus_snoop_hold_done_latch, :mpw2_b]
  port :mm_iu_bus_snoop_hold_done_latch_scin => [:mm_iu_bus_snoop_hold_done_latch, :scin]
  port :mm_iu_bus_snoop_hold_done => [:mm_iu_bus_snoop_hold_done_latch, :din]
  port [:mm_iu_bus_snoop_hold_done_latch, :scout] => :mm_iu_bus_snoop_hold_done_latch_scout
  port [:mm_iu_bus_snoop_hold_done_latch, :dout] => :mm_iu_bus_snoop_hold_done_l2

  instance :in_ucode_latch, TriRlmregP29
  port :vdd => [:in_ucode_latch, :vd]
  port :gnd => [:in_ucode_latch, :gd]
  port :clk => [:in_ucode_latch, :clk]
  port :rst => [:in_ucode_latch, :rst]
  port :tiup => [:in_ucode_latch, :act]
  port :force_t => [:in_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:in_ucode_latch, :thold_b]
  port :d_mode => [:in_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:in_ucode_latch, :sg]
  port :delay_lclkr => [:in_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:in_ucode_latch, :mpw1_b]
  port :mpw2_b => [:in_ucode_latch, :mpw2_b]
  port :in_ucode_latch_scin => [:in_ucode_latch, :scin]
  port :in_ucode_d => [:in_ucode_latch, :din]
  port [:in_ucode_latch, :scout] => :in_ucode_latch_scout
  port [:in_ucode_latch, :dout] => :in_ucode_l2

  instance :in_fusion_latch, TriRlmregP29
  port :vdd => [:in_fusion_latch, :vd]
  port :gnd => [:in_fusion_latch, :gd]
  port :clk => [:in_fusion_latch, :clk]
  port :rst => [:in_fusion_latch, :rst]
  port :tiup => [:in_fusion_latch, :act]
  port :force_t => [:in_fusion_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:in_fusion_latch, :thold_b]
  port :d_mode => [:in_fusion_latch, :d_mode]
  port :pc_iu_sg_0 => [:in_fusion_latch, :sg]
  port :delay_lclkr => [:in_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:in_fusion_latch, :mpw1_b]
  port :mpw2_b => [:in_fusion_latch, :mpw2_b]
  port :in_fusion_latch_scin => [:in_fusion_latch, :scin]
  port :in_fusion_d => [:in_fusion_latch, :din]
  port [:in_fusion_latch, :scout] => :in_fusion_latch_scout
  port [:in_fusion_latch, :dout] => :in_fusion_l2

  instance :total_pri_mask_latch, TriRlmregP29
  port :vdd => [:total_pri_mask_latch, :vd]
  port :gnd => [:total_pri_mask_latch, :gd]
  port :clk => [:total_pri_mask_latch, :clk]
  port :rst => [:total_pri_mask_latch, :rst]
  port :tiup => [:total_pri_mask_latch, :act]
  port :force_t => [:total_pri_mask_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:total_pri_mask_latch, :thold_b]
  port :d_mode => [:total_pri_mask_latch, :d_mode]
  port :pc_iu_sg_0 => [:total_pri_mask_latch, :sg]
  port :delay_lclkr => [:total_pri_mask_latch, :delay_lclkr]
  port :mpw1_b => [:total_pri_mask_latch, :mpw1_b]
  port :mpw2_b => [:total_pri_mask_latch, :mpw2_b]
  port :total_pri_mask_latch_scin => [:total_pri_mask_latch, :scin]
  port :total_pri_mask_d => [:total_pri_mask_latch, :din]
  port [:total_pri_mask_latch, :scout] => :total_pri_mask_latch_scout
  port [:total_pri_mask_latch, :dout] => :total_pri_mask_l2

  instance :high_pri_mask_latch, TriRlmregP29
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
  port :high_pri_mask_d => [:high_pri_mask_latch, :din]
  port [:high_pri_mask_latch, :scout] => :high_pri_mask_latch_scout
  port [:high_pri_mask_latch, :dout] => :high_pri_mask_l2

  instance :med_pri_mask_latch, TriRlmregP29
  port :vdd => [:med_pri_mask_latch, :vd]
  port :gnd => [:med_pri_mask_latch, :gd]
  port :clk => [:med_pri_mask_latch, :clk]
  port :rst => [:med_pri_mask_latch, :rst]
  port :tiup => [:med_pri_mask_latch, :act]
  port :force_t => [:med_pri_mask_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:med_pri_mask_latch, :thold_b]
  port :d_mode => [:med_pri_mask_latch, :d_mode]
  port :pc_iu_sg_0 => [:med_pri_mask_latch, :sg]
  port :delay_lclkr => [:med_pri_mask_latch, :delay_lclkr]
  port :mpw1_b => [:med_pri_mask_latch, :mpw1_b]
  port :mpw2_b => [:med_pri_mask_latch, :mpw2_b]
  port :med_pri_mask_latch_scin => [:med_pri_mask_latch, :scin]
  port :med_pri_mask_d => [:med_pri_mask_latch, :din]
  port [:med_pri_mask_latch, :scout] => :med_pri_mask_latch_scout
  port [:med_pri_mask_latch, :dout] => :med_pri_mask_l2

  instance :low_pri_mask_latch, TriRlmregP29
  port :vdd => [:low_pri_mask_latch, :vd]
  port :gnd => [:low_pri_mask_latch, :gd]
  port :clk => [:low_pri_mask_latch, :clk]
  port :rst => [:low_pri_mask_latch, :rst]
  port :tiup => [:low_pri_mask_latch, :act]
  port :force_t => [:low_pri_mask_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:low_pri_mask_latch, :thold_b]
  port :d_mode => [:low_pri_mask_latch, :d_mode]
  port :pc_iu_sg_0 => [:low_pri_mask_latch, :sg]
  port :delay_lclkr => [:low_pri_mask_latch, :delay_lclkr]
  port :mpw1_b => [:low_pri_mask_latch, :mpw1_b]
  port :mpw2_b => [:low_pri_mask_latch, :mpw2_b]
  port :low_pri_mask_latch_scin => [:low_pri_mask_latch, :scin]
  port :low_pri_mask_d => [:low_pri_mask_latch, :din]
  port [:low_pri_mask_latch, :scout] => :low_pri_mask_latch_scout
  port [:low_pri_mask_latch, :dout] => :low_pri_mask_l2

  instance :low_pri_counts_thread_latches_0_low_pri_cnt_latch, TriRlmregP16
  port :vdd => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :vd]
  port :gnd => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :gd]
  port :clk => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :clk]
  port :rst => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :rst]
  port :low_pri_cnt_act => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :act]
  port :force_t => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :thold_b]
  port :d_mode => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :sg]
  port :delay_lclkr => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :mpw1_b]
  port :mpw2_b => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :mpw2_b]
  port :low_pri_counts_thread_latches_0_low_pri_cnt_latch_scin => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :scin]
  port :low_pri_cnt_d => [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :din]
  port [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :scout] => :low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout
  port [:low_pri_counts_thread_latches_0_low_pri_cnt_latch, :dout] => :low_pri_counts_thread_latches_0_low_pri_cnt_latch_dout

  instance :low_pri_counts_thread_latches_0_low_pri_max_latch, TriRlmregP3
  port :vdd => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :vd]
  port :gnd => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :gd]
  port :clk => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :clk]
  port :rst => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :rst]
  port :tiup => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :act]
  port :force_t => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :thold_b]
  port :d_mode => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :d_mode]
  port :pc_iu_sg_0 => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :sg]
  port :delay_lclkr => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :delay_lclkr]
  port :mpw1_b => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :mpw1_b]
  port :mpw2_b => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :mpw2_b]
  port :low_pri_counts_thread_latches_0_low_pri_max_latch_scin => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :scin]
  port :low_pri_max_d => [:low_pri_counts_thread_latches_0_low_pri_max_latch, :din]
  port [:low_pri_counts_thread_latches_0_low_pri_max_latch, :scout] => :low_pri_counts_thread_latches_0_low_pri_max_latch_scout
  port [:low_pri_counts_thread_latches_0_low_pri_max_latch, :dout] => :low_pri_counts_thread_latches_0_low_pri_max_latch_dout

  instance :perf_iu6_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_stall_latch, :vd]
  port :gnd => [:perf_iu6_stall_latch, :gd]
  port :clk => [:perf_iu6_stall_latch, :clk]
  port :rst => [:perf_iu6_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_stall_latch, :act]
  port :force_t => [:perf_iu6_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_stall_latch, :mpw2_b]
  port :perf_iu6_stall_latch_scin => [:perf_iu6_stall_latch, :scin]
  port :perf_iu6_stall_d => [:perf_iu6_stall_latch, :din]
  port [:perf_iu6_stall_latch, :scout] => :perf_iu6_stall_latch_scout
  port [:perf_iu6_stall_latch, :dout] => :perf_iu6_stall_l2

  instance :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, TriRlmregP13
  port :vdd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :vd]
  port :gnd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :gd]
  port :clk => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :clk]
  port :rst => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :act]
  port :force_t => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :thold_b]
  port :d_mode => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :sg]
  port :delay_lclkr => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :delay_lclkr]
  port :mpw1_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :mpw1_b]
  port :mpw2_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :mpw2_b]
  port :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scin => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :scin]
  port :perf_iu6_dispatch_fx0_d => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :din]
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :scout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch, :dout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_dout

  instance :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, TriRlmregP13
  port :vdd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :vd]
  port :gnd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :gd]
  port :clk => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :clk]
  port :rst => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :act]
  port :force_t => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :thold_b]
  port :d_mode => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :sg]
  port :delay_lclkr => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :delay_lclkr]
  port :mpw1_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :mpw1_b]
  port :mpw2_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :mpw2_b]
  port :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scin => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :scin]
  port :perf_iu6_dispatch_fx1_d => [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :din]
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :scout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch, :dout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_dout

  instance :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, TriRlmregP13
  port :vdd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :vd]
  port :gnd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :gd]
  port :clk => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :clk]
  port :rst => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :act]
  port :force_t => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :thold_b]
  port :d_mode => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :sg]
  port :delay_lclkr => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :delay_lclkr]
  port :mpw1_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :mpw1_b]
  port :mpw2_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :mpw2_b]
  port :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scin => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :scin]
  port :perf_iu6_dispatch_lq_d => [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :din]
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :scout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch, :dout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_dout

  instance :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, TriRlmregP13
  port :vdd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :vd]
  port :gnd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :gd]
  port :clk => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :clk]
  port :rst => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :act]
  port :force_t => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :thold_b]
  port :d_mode => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :sg]
  port :delay_lclkr => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :delay_lclkr]
  port :mpw1_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :mpw1_b]
  port :mpw2_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :mpw2_b]
  port :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scin => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :scin]
  port :perf_iu6_dispatch_axu0_d => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :din]
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :scout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch, :dout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_dout

  instance :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, TriRlmregP13
  port :vdd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :vd]
  port :gnd => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :gd]
  port :clk => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :clk]
  port :rst => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :act]
  port :force_t => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :thold_b]
  port :d_mode => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :sg]
  port :delay_lclkr => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :delay_lclkr]
  port :mpw1_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :mpw1_b]
  port :mpw2_b => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :mpw2_b]
  port :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scin => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :scin]
  port :perf_iu6_dispatch_axu1_d => [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :din]
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :scout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout
  port [:perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch, :dout] => :perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_dout

  instance :perf_iu6_fx0_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_fx0_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_fx0_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_fx0_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_fx0_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_fx0_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_fx0_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_fx0_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_fx0_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_fx0_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_fx0_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_fx0_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_fx0_credit_stall_latch, :mpw2_b]
  port :perf_iu6_fx0_credit_stall_latch_scin => [:perf_iu6_fx0_credit_stall_latch, :scin]
  port :perf_iu6_fx0_credit_stall_d => [:perf_iu6_fx0_credit_stall_latch, :din]
  port [:perf_iu6_fx0_credit_stall_latch, :scout] => :perf_iu6_fx0_credit_stall_latch_scout
  port [:perf_iu6_fx0_credit_stall_latch, :dout] => :perf_iu6_fx0_credit_stall_l2

  instance :perf_iu6_fx1_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_fx1_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_fx1_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_fx1_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_fx1_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_fx1_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_fx1_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_fx1_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_fx1_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_fx1_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_fx1_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_fx1_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_fx1_credit_stall_latch, :mpw2_b]
  port :perf_iu6_fx1_credit_stall_latch_scin => [:perf_iu6_fx1_credit_stall_latch, :scin]
  port :perf_iu6_fx1_credit_stall_d => [:perf_iu6_fx1_credit_stall_latch, :din]
  port [:perf_iu6_fx1_credit_stall_latch, :scout] => :perf_iu6_fx1_credit_stall_latch_scout
  port [:perf_iu6_fx1_credit_stall_latch, :dout] => :perf_iu6_fx1_credit_stall_l2

  instance :perf_iu6_lq_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_lq_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_lq_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_lq_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_lq_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_lq_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_lq_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_lq_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_lq_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_lq_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_lq_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_lq_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_lq_credit_stall_latch, :mpw2_b]
  port :perf_iu6_lq_credit_stall_latch_scin => [:perf_iu6_lq_credit_stall_latch, :scin]
  port :perf_iu6_lq_credit_stall_d => [:perf_iu6_lq_credit_stall_latch, :din]
  port [:perf_iu6_lq_credit_stall_latch, :scout] => :perf_iu6_lq_credit_stall_latch_scout
  port [:perf_iu6_lq_credit_stall_latch, :dout] => :perf_iu6_lq_credit_stall_l2

  instance :perf_iu6_sq_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_sq_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_sq_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_sq_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_sq_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_sq_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_sq_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_sq_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_sq_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_sq_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_sq_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_sq_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_sq_credit_stall_latch, :mpw2_b]
  port :perf_iu6_sq_credit_stall_latch_scin => [:perf_iu6_sq_credit_stall_latch, :scin]
  port :perf_iu6_sq_credit_stall_d => [:perf_iu6_sq_credit_stall_latch, :din]
  port [:perf_iu6_sq_credit_stall_latch, :scout] => :perf_iu6_sq_credit_stall_latch_scout
  port [:perf_iu6_sq_credit_stall_latch, :dout] => :perf_iu6_sq_credit_stall_l2

  instance :perf_iu6_axu0_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_axu0_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_axu0_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_axu0_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_axu0_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_axu0_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_axu0_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_axu0_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_axu0_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_axu0_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_axu0_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_axu0_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_axu0_credit_stall_latch, :mpw2_b]
  port :perf_iu6_axu0_credit_stall_latch_scin => [:perf_iu6_axu0_credit_stall_latch, :scin]
  port :perf_iu6_axu0_credit_stall_d => [:perf_iu6_axu0_credit_stall_latch, :din]
  port [:perf_iu6_axu0_credit_stall_latch, :scout] => :perf_iu6_axu0_credit_stall_latch_scout
  port [:perf_iu6_axu0_credit_stall_latch, :dout] => :perf_iu6_axu0_credit_stall_l2

  instance :perf_iu6_axu1_credit_stall_latch, TriRlmregP29
  port :vdd => [:perf_iu6_axu1_credit_stall_latch, :vd]
  port :gnd => [:perf_iu6_axu1_credit_stall_latch, :gd]
  port :clk => [:perf_iu6_axu1_credit_stall_latch, :clk]
  port :rst => [:perf_iu6_axu1_credit_stall_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_iu6_axu1_credit_stall_latch, :act]
  port :force_t => [:perf_iu6_axu1_credit_stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_iu6_axu1_credit_stall_latch, :thold_b]
  port :d_mode => [:perf_iu6_axu1_credit_stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_iu6_axu1_credit_stall_latch, :sg]
  port :delay_lclkr => [:perf_iu6_axu1_credit_stall_latch, :delay_lclkr]
  port :mpw1_b => [:perf_iu6_axu1_credit_stall_latch, :mpw1_b]
  port :mpw2_b => [:perf_iu6_axu1_credit_stall_latch, :mpw2_b]
  port :perf_iu6_axu1_credit_stall_latch_scin => [:perf_iu6_axu1_credit_stall_latch, :scin]
  port :perf_iu6_axu1_credit_stall_d => [:perf_iu6_axu1_credit_stall_latch, :din]
  port [:perf_iu6_axu1_credit_stall_latch, :scout] => :perf_iu6_axu1_credit_stall_latch_scout
  port [:perf_iu6_axu1_credit_stall_latch, :dout] => :perf_iu6_axu1_credit_stall_l2

  instance :iu_pc_fx0_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_fx0_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_fx0_credit_ok_latch, :gd]
  port :clk => [:iu_pc_fx0_credit_ok_latch, :clk]
  port :rst => [:iu_pc_fx0_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_fx0_credit_ok_latch, :act]
  port :force_t => [:iu_pc_fx0_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_fx0_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_fx0_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_fx0_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_fx0_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_fx0_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_fx0_credit_ok_latch, :mpw2_b]
  port :iu_pc_fx0_credit_ok_latch_scin => [:iu_pc_fx0_credit_ok_latch, :scin]
  port :iu_pc_fx0_credit_ok_d => [:iu_pc_fx0_credit_ok_latch, :din]
  port [:iu_pc_fx0_credit_ok_latch, :scout] => :iu_pc_fx0_credit_ok_latch_scout
  port [:iu_pc_fx0_credit_ok_latch, :dout] => :iu_pc_fx0_credit_ok_l2

  instance :iu_pc_fx1_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_fx1_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_fx1_credit_ok_latch, :gd]
  port :clk => [:iu_pc_fx1_credit_ok_latch, :clk]
  port :rst => [:iu_pc_fx1_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_fx1_credit_ok_latch, :act]
  port :force_t => [:iu_pc_fx1_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_fx1_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_fx1_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_fx1_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_fx1_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_fx1_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_fx1_credit_ok_latch, :mpw2_b]
  port :iu_pc_fx1_credit_ok_latch_scin => [:iu_pc_fx1_credit_ok_latch, :scin]
  port :iu_pc_fx1_credit_ok_d => [:iu_pc_fx1_credit_ok_latch, :din]
  port [:iu_pc_fx1_credit_ok_latch, :scout] => :iu_pc_fx1_credit_ok_latch_scout
  port [:iu_pc_fx1_credit_ok_latch, :dout] => :iu_pc_fx1_credit_ok_l2

  instance :iu_pc_lq_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_lq_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_lq_credit_ok_latch, :gd]
  port :clk => [:iu_pc_lq_credit_ok_latch, :clk]
  port :rst => [:iu_pc_lq_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_lq_credit_ok_latch, :act]
  port :force_t => [:iu_pc_lq_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_lq_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_lq_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_lq_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_lq_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_lq_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_lq_credit_ok_latch, :mpw2_b]
  port :iu_pc_lq_credit_ok_latch_scin => [:iu_pc_lq_credit_ok_latch, :scin]
  port :iu_pc_lq_credit_ok_d => [:iu_pc_lq_credit_ok_latch, :din]
  port [:iu_pc_lq_credit_ok_latch, :scout] => :iu_pc_lq_credit_ok_latch_scout
  port [:iu_pc_lq_credit_ok_latch, :dout] => :iu_pc_lq_credit_ok_l2

  instance :iu_pc_sq_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_sq_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_sq_credit_ok_latch, :gd]
  port :clk => [:iu_pc_sq_credit_ok_latch, :clk]
  port :rst => [:iu_pc_sq_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_sq_credit_ok_latch, :act]
  port :force_t => [:iu_pc_sq_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_sq_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_sq_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_sq_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_sq_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_sq_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_sq_credit_ok_latch, :mpw2_b]
  port :iu_pc_sq_credit_ok_latch_scin => [:iu_pc_sq_credit_ok_latch, :scin]
  port :iu_pc_sq_credit_ok_d => [:iu_pc_sq_credit_ok_latch, :din]
  port [:iu_pc_sq_credit_ok_latch, :scout] => :iu_pc_sq_credit_ok_latch_scout
  port [:iu_pc_sq_credit_ok_latch, :dout] => :iu_pc_sq_credit_ok_l2

  instance :iu_pc_axu0_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_axu0_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_axu0_credit_ok_latch, :gd]
  port :clk => [:iu_pc_axu0_credit_ok_latch, :clk]
  port :rst => [:iu_pc_axu0_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_axu0_credit_ok_latch, :act]
  port :force_t => [:iu_pc_axu0_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_axu0_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_axu0_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_axu0_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_axu0_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_axu0_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_axu0_credit_ok_latch, :mpw2_b]
  port :iu_pc_axu0_credit_ok_latch_scin => [:iu_pc_axu0_credit_ok_latch, :scin]
  port :iu_pc_axu0_credit_ok_d => [:iu_pc_axu0_credit_ok_latch, :din]
  port [:iu_pc_axu0_credit_ok_latch, :scout] => :iu_pc_axu0_credit_ok_latch_scout
  port [:iu_pc_axu0_credit_ok_latch, :dout] => :iu_pc_axu0_credit_ok_l2

  instance :iu_pc_axu1_credit_ok_latch, TriRlmregP29
  port :vdd => [:iu_pc_axu1_credit_ok_latch, :vd]
  port :gnd => [:iu_pc_axu1_credit_ok_latch, :gd]
  port :clk => [:iu_pc_axu1_credit_ok_latch, :clk]
  port :rst => [:iu_pc_axu1_credit_ok_latch, :rst]
  port :tiup => [:iu_pc_axu1_credit_ok_latch, :act]
  port :force_t => [:iu_pc_axu1_credit_ok_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_axu1_credit_ok_latch, :thold_b]
  port :d_mode => [:iu_pc_axu1_credit_ok_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_axu1_credit_ok_latch, :sg]
  port :delay_lclkr => [:iu_pc_axu1_credit_ok_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_axu1_credit_ok_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_axu1_credit_ok_latch, :mpw2_b]
  port :iu_pc_axu1_credit_ok_latch_scin => [:iu_pc_axu1_credit_ok_latch, :scin]
  port :iu_pc_axu1_credit_ok_d => [:iu_pc_axu1_credit_ok_latch, :din]
  port [:iu_pc_axu1_credit_ok_latch, :scout] => :iu_pc_axu1_credit_ok_latch_scout
  port [:iu_pc_axu1_credit_ok_latch, :dout] => :iu_pc_axu1_credit_ok_l2

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_sl, TriLcbor
  port :clkoff_b => [:perv_lcbor_sl, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor_sl, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor_sl, :sg]
  port :act_dis => [:perv_lcbor_sl, :act_dis]
  port [:perv_lcbor_sl, :force_t] => :force_t
  port [:perv_lcbor_sl, :thold_b] => :pc_iu_func_sl_thold_0_b

  instance :perv_lcbor_slp_sl, TriLcbor
  port :clkoff_b => [:perv_lcbor_slp_sl, :clkoff_b]
  port :pc_iu_func_slp_sl_thold_0 => [:perv_lcbor_slp_sl, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor_slp_sl, :sg]
  port :act_dis => [:perv_lcbor_slp_sl, :act_dis]
  port [:perv_lcbor_slp_sl, :force_t] => :funcslp_force
  port [:perv_lcbor_slp_sl, :thold_b] => :pc_iu_func_slp_sl_thold_0_b

  behavior do
    spr_high_fx0_cnt <= spr_t0_cpcr2_fx0_cnt
    spr_high_fx1_cnt <= spr_t0_cpcr2_fx1_cnt
    spr_high_lq_cnt <= spr_t0_cpcr2_lq_cnt
    spr_high_sq_cnt <= spr_t0_cpcr2_sq_cnt
    spr_high_fu0_cnt <= spr_t0_cpcr3_fu0_cnt
    spr_high_fu1_cnt <= spr_t0_cpcr3_fu1_cnt
    spr_med_fx0_cnt <= spr_t0_cpcr4_fx0_cnt
    spr_med_fx1_cnt <= spr_t0_cpcr4_fx1_cnt
    spr_med_lq_cnt <= spr_t0_cpcr4_lq_cnt
    spr_med_sq_cnt <= spr_t0_cpcr4_sq_cnt
    spr_med_fu0_cnt <= spr_t0_cpcr5_fu0_cnt
    spr_med_fu1_cnt <= spr_t0_cpcr5_fu1_cnt
    spr_low_pri_count <= spr_t0_low_pri_count
    frn_fdis_iu6_i0_vld <= frn_fdis_iu6_t0_i0_vld
    frn_fdis_iu6_i0_itag <= frn_fdis_iu6_t0_i0_itag
    frn_fdis_iu6_i0_ucode <= frn_fdis_iu6_t0_i0_ucode
    frn_fdis_iu6_i0_ucode_cnt <= frn_fdis_iu6_t0_i0_ucode_cnt
    frn_fdis_iu6_i0_2ucode <= frn_fdis_iu6_t0_i0_2ucode
    frn_fdis_iu6_i0_fuse_nop <= frn_fdis_iu6_t0_i0_fuse_nop
    frn_fdis_iu6_i0_rte_lq <= frn_fdis_iu6_t0_i0_rte_lq
    frn_fdis_iu6_i0_rte_sq <= frn_fdis_iu6_t0_i0_rte_sq
    frn_fdis_iu6_i0_rte_fx0 <= frn_fdis_iu6_t0_i0_rte_fx0
    frn_fdis_iu6_i0_rte_fx1 <= frn_fdis_iu6_t0_i0_rte_fx1
    frn_fdis_iu6_i0_rte_axu0 <= frn_fdis_iu6_t0_i0_rte_axu0
    frn_fdis_iu6_i0_rte_axu1 <= frn_fdis_iu6_t0_i0_rte_axu1
    frn_fdis_iu6_i0_valop <= frn_fdis_iu6_t0_i0_valop
    frn_fdis_iu6_i0_ord <= frn_fdis_iu6_t0_i0_ord
    frn_fdis_iu6_i0_cord <= frn_fdis_iu6_t0_i0_cord
    frn_fdis_iu6_i0_error <= frn_fdis_iu6_t0_i0_error
    frn_fdis_iu6_i0_btb_entry <= frn_fdis_iu6_t0_i0_btb_entry
    frn_fdis_iu6_i0_btb_hist <= frn_fdis_iu6_t0_i0_btb_hist
    frn_fdis_iu6_i0_bta_val <= frn_fdis_iu6_t0_i0_bta_val
    frn_fdis_iu6_i0_fusion <= frn_fdis_iu6_t0_i0_fusion
    frn_fdis_iu6_i0_spec <= frn_fdis_iu6_t0_i0_spec
    frn_fdis_iu6_i0_type_fp <= frn_fdis_iu6_t0_i0_type_fp
    frn_fdis_iu6_i0_type_ap <= frn_fdis_iu6_t0_i0_type_ap
    frn_fdis_iu6_i0_type_spv <= frn_fdis_iu6_t0_i0_type_spv
    frn_fdis_iu6_i0_type_st <= frn_fdis_iu6_t0_i0_type_st
    frn_fdis_iu6_i0_async_block <= frn_fdis_iu6_t0_i0_async_block
    frn_fdis_iu6_i0_np1_flush <= frn_fdis_iu6_t0_i0_np1_flush
    frn_fdis_iu6_i0_core_block <= frn_fdis_iu6_t0_i0_core_block
    frn_fdis_iu6_i0_isram <= frn_fdis_iu6_t0_i0_isram
    frn_fdis_iu6_i0_isload <= frn_fdis_iu6_t0_i0_isload
    frn_fdis_iu6_i0_isstore <= frn_fdis_iu6_t0_i0_isstore
    frn_fdis_iu6_i0_instr <= frn_fdis_iu6_t0_i0_instr
    frn_fdis_iu6_i0_ifar <= frn_fdis_iu6_t0_i0_ifar
    frn_fdis_iu6_i0_bta <= frn_fdis_iu6_t0_i0_bta
    frn_fdis_iu6_i0_br_pred <= frn_fdis_iu6_t0_i0_br_pred
    frn_fdis_iu6_i0_bh_update <= frn_fdis_iu6_t0_i0_bh_update
    frn_fdis_iu6_i0_bh0_hist <= frn_fdis_iu6_t0_i0_bh0_hist
    frn_fdis_iu6_i0_bh1_hist <= frn_fdis_iu6_t0_i0_bh1_hist
    frn_fdis_iu6_i0_bh2_hist <= frn_fdis_iu6_t0_i0_bh2_hist
    frn_fdis_iu6_i0_gshare <= frn_fdis_iu6_t0_i0_gshare
    frn_fdis_iu6_i0_ls_ptr <= frn_fdis_iu6_t0_i0_ls_ptr
    frn_fdis_iu6_i0_match <= frn_fdis_iu6_t0_i0_match
    frn_fdis_iu6_i0_ilat <= frn_fdis_iu6_t0_i0_ilat
    frn_fdis_iu6_i0_t1_v <= frn_fdis_iu6_t0_i0_t1_v
    frn_fdis_iu6_i0_t1_t <= frn_fdis_iu6_t0_i0_t1_t
    frn_fdis_iu6_i0_t1_a <= frn_fdis_iu6_t0_i0_t1_a
    frn_fdis_iu6_i0_t1_p <= frn_fdis_iu6_t0_i0_t1_p
    frn_fdis_iu6_i0_t2_v <= frn_fdis_iu6_t0_i0_t2_v
    frn_fdis_iu6_i0_t2_a <= frn_fdis_iu6_t0_i0_t2_a
    frn_fdis_iu6_i0_t2_p <= frn_fdis_iu6_t0_i0_t2_p
    frn_fdis_iu6_i0_t2_t <= frn_fdis_iu6_t0_i0_t2_t
    frn_fdis_iu6_i0_t3_v <= frn_fdis_iu6_t0_i0_t3_v
    frn_fdis_iu6_i0_t3_a <= frn_fdis_iu6_t0_i0_t3_a
    frn_fdis_iu6_i0_t3_p <= frn_fdis_iu6_t0_i0_t3_p
    frn_fdis_iu6_i0_t3_t <= frn_fdis_iu6_t0_i0_t3_t
    frn_fdis_iu6_i0_s1_v <= frn_fdis_iu6_t0_i0_s1_v
    frn_fdis_iu6_i0_s1_a <= frn_fdis_iu6_t0_i0_s1_a
    frn_fdis_iu6_i0_s1_p <= frn_fdis_iu6_t0_i0_s1_p
    frn_fdis_iu6_i0_s1_itag <= frn_fdis_iu6_t0_i0_s1_itag
    frn_fdis_iu6_i0_s1_t <= frn_fdis_iu6_t0_i0_s1_t
    frn_fdis_iu6_i0_s2_v <= frn_fdis_iu6_t0_i0_s2_v
    frn_fdis_iu6_i0_s2_a <= frn_fdis_iu6_t0_i0_s2_a
    frn_fdis_iu6_i0_s2_p <= frn_fdis_iu6_t0_i0_s2_p
    frn_fdis_iu6_i0_s2_itag <= frn_fdis_iu6_t0_i0_s2_itag
    frn_fdis_iu6_i0_s2_t <= frn_fdis_iu6_t0_i0_s2_t
    frn_fdis_iu6_i0_s3_v <= frn_fdis_iu6_t0_i0_s3_v
    frn_fdis_iu6_i0_s3_a <= frn_fdis_iu6_t0_i0_s3_a
    frn_fdis_iu6_i0_s3_p <= frn_fdis_iu6_t0_i0_s3_p
    frn_fdis_iu6_i0_s3_itag <= frn_fdis_iu6_t0_i0_s3_itag
    frn_fdis_iu6_i0_s3_t <= frn_fdis_iu6_t0_i0_s3_t
    frn_fdis_iu6_i1_vld <= frn_fdis_iu6_t0_i1_vld
    frn_fdis_iu6_i1_itag <= frn_fdis_iu6_t0_i1_itag
    frn_fdis_iu6_i1_ucode <= frn_fdis_iu6_t0_i1_ucode
    frn_fdis_iu6_i1_ucode_cnt <= frn_fdis_iu6_t0_i1_ucode_cnt
    frn_fdis_iu6_i1_fuse_nop <= frn_fdis_iu6_t0_i1_fuse_nop
    frn_fdis_iu6_i1_rte_lq <= frn_fdis_iu6_t0_i1_rte_lq
    frn_fdis_iu6_i1_rte_sq <= frn_fdis_iu6_t0_i1_rte_sq
    frn_fdis_iu6_i1_rte_fx0 <= frn_fdis_iu6_t0_i1_rte_fx0
    frn_fdis_iu6_i1_rte_fx1 <= frn_fdis_iu6_t0_i1_rte_fx1
    frn_fdis_iu6_i1_rte_axu0 <= frn_fdis_iu6_t0_i1_rte_axu0
    frn_fdis_iu6_i1_rte_axu1 <= frn_fdis_iu6_t0_i1_rte_axu1
    frn_fdis_iu6_i1_valop <= frn_fdis_iu6_t0_i1_valop
    frn_fdis_iu6_i1_ord <= frn_fdis_iu6_t0_i1_ord
    frn_fdis_iu6_i1_cord <= frn_fdis_iu6_t0_i1_cord
    frn_fdis_iu6_i1_error <= frn_fdis_iu6_t0_i1_error
    frn_fdis_iu6_i1_btb_entry <= frn_fdis_iu6_t0_i1_btb_entry
    frn_fdis_iu6_i1_btb_hist <= frn_fdis_iu6_t0_i1_btb_hist
    frn_fdis_iu6_i1_bta_val <= frn_fdis_iu6_t0_i1_bta_val
    frn_fdis_iu6_i1_fusion <= frn_fdis_iu6_t0_i1_fusion
    frn_fdis_iu6_i1_spec <= frn_fdis_iu6_t0_i1_spec
    frn_fdis_iu6_i1_type_fp <= frn_fdis_iu6_t0_i1_type_fp
    frn_fdis_iu6_i1_type_ap <= frn_fdis_iu6_t0_i1_type_ap
    frn_fdis_iu6_i1_type_spv <= frn_fdis_iu6_t0_i1_type_spv
    frn_fdis_iu6_i1_type_st <= frn_fdis_iu6_t0_i1_type_st
    frn_fdis_iu6_i1_async_block <= frn_fdis_iu6_t0_i1_async_block
    frn_fdis_iu6_i1_np1_flush <= frn_fdis_iu6_t0_i1_np1_flush
    frn_fdis_iu6_i1_core_block <= frn_fdis_iu6_t0_i1_core_block
    frn_fdis_iu6_i1_isram <= frn_fdis_iu6_t0_i1_isram
    frn_fdis_iu6_i1_isload <= frn_fdis_iu6_t0_i1_isload
    frn_fdis_iu6_i1_isstore <= frn_fdis_iu6_t0_i1_isstore
    frn_fdis_iu6_i1_instr <= frn_fdis_iu6_t0_i1_instr
    frn_fdis_iu6_i1_ifar <= frn_fdis_iu6_t0_i1_ifar
    frn_fdis_iu6_i1_bta <= frn_fdis_iu6_t0_i1_bta
    frn_fdis_iu6_i1_br_pred <= frn_fdis_iu6_t0_i1_br_pred
    frn_fdis_iu6_i1_bh_update <= frn_fdis_iu6_t0_i1_bh_update
    frn_fdis_iu6_i1_bh0_hist <= frn_fdis_iu6_t0_i1_bh0_hist
    frn_fdis_iu6_i1_bh1_hist <= frn_fdis_iu6_t0_i1_bh1_hist
    frn_fdis_iu6_i1_bh2_hist <= frn_fdis_iu6_t0_i1_bh2_hist
    frn_fdis_iu6_i1_gshare <= frn_fdis_iu6_t0_i1_gshare
    frn_fdis_iu6_i1_ls_ptr <= frn_fdis_iu6_t0_i1_ls_ptr
    frn_fdis_iu6_i1_match <= frn_fdis_iu6_t0_i1_match
    frn_fdis_iu6_i1_ilat <= frn_fdis_iu6_t0_i1_ilat
    frn_fdis_iu6_i1_t1_v <= frn_fdis_iu6_t0_i1_t1_v
    frn_fdis_iu6_i1_t1_t <= frn_fdis_iu6_t0_i1_t1_t
    frn_fdis_iu6_i1_t1_a <= frn_fdis_iu6_t0_i1_t1_a
    frn_fdis_iu6_i1_t1_p <= frn_fdis_iu6_t0_i1_t1_p
    frn_fdis_iu6_i1_t2_v <= frn_fdis_iu6_t0_i1_t2_v
    frn_fdis_iu6_i1_t2_a <= frn_fdis_iu6_t0_i1_t2_a
    frn_fdis_iu6_i1_t2_p <= frn_fdis_iu6_t0_i1_t2_p
    frn_fdis_iu6_i1_t2_t <= frn_fdis_iu6_t0_i1_t2_t
    frn_fdis_iu6_i1_t3_v <= frn_fdis_iu6_t0_i1_t3_v
    frn_fdis_iu6_i1_t3_a <= frn_fdis_iu6_t0_i1_t3_a
    frn_fdis_iu6_i1_t3_p <= frn_fdis_iu6_t0_i1_t3_p
    frn_fdis_iu6_i1_t3_t <= frn_fdis_iu6_t0_i1_t3_t
    frn_fdis_iu6_i1_s1_v <= frn_fdis_iu6_t0_i1_s1_v
    frn_fdis_iu6_i1_s1_a <= frn_fdis_iu6_t0_i1_s1_a
    frn_fdis_iu6_i1_s1_p <= frn_fdis_iu6_t0_i1_s1_p
    frn_fdis_iu6_i1_s1_itag <= frn_fdis_iu6_t0_i1_s1_itag
    frn_fdis_iu6_i1_s1_t <= frn_fdis_iu6_t0_i1_s1_t
    frn_fdis_iu6_i1_s1_dep_hit <= frn_fdis_iu6_t0_i1_s1_dep_hit
    frn_fdis_iu6_i1_s2_v <= frn_fdis_iu6_t0_i1_s2_v
    frn_fdis_iu6_i1_s2_a <= frn_fdis_iu6_t0_i1_s2_a
    frn_fdis_iu6_i1_s2_p <= frn_fdis_iu6_t0_i1_s2_p
    frn_fdis_iu6_i1_s2_itag <= frn_fdis_iu6_t0_i1_s2_itag
    frn_fdis_iu6_i1_s2_t <= frn_fdis_iu6_t0_i1_s2_t
    frn_fdis_iu6_i1_s2_dep_hit <= frn_fdis_iu6_t0_i1_s2_dep_hit
    frn_fdis_iu6_i1_s3_v <= frn_fdis_iu6_t0_i1_s3_v
    frn_fdis_iu6_i1_s3_a <= frn_fdis_iu6_t0_i1_s3_a
    frn_fdis_iu6_i1_s3_p <= frn_fdis_iu6_t0_i1_s3_p
    frn_fdis_iu6_i1_s3_itag <= frn_fdis_iu6_t0_i1_s3_itag
    frn_fdis_iu6_i1_s3_t <= frn_fdis_iu6_t0_i1_s3_t
    frn_fdis_iu6_i1_s3_dep_hit <= frn_fdis_iu6_t0_i1_s3_dep_hit
    tiup <= lit(1, width: 1)
    dp_cp_hold_req <= (mm_iu_flush_req_l2 & (~(in_ucode_l2 | in_fusion_l2)))
    dp_cp_bus_snoop_hold_req <= (mm_iu_bus_snoop_hold_req_l2 & (~(in_ucode_l2 | in_fusion_l2)))
    mm_iu_flush_req_d <= (mm_iu_flush_req | (mm_iu_flush_req_l2 & (in_ucode_l2 | in_fusion_l2)))
    mm_iu_bus_snoop_hold_req_d <= (mm_iu_bus_snoop_hold_req | (mm_iu_bus_snoop_hold_req_l2 & (in_ucode_l2 | in_fusion_l2)))
    _in_ucode_d_1 = (((iu_rv_iu6_i0_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i0_ucode[1] == lit(1, width: 1))) & (iu_rv_iu6_i1_vld_int == lit(0, width: 1)))
    _in_ucode_d_2 = (((iu_rv_iu6_i0_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i0_ucode[0] == lit(1, width: 1))) & (iu_rv_iu6_i1_vld_int == lit(0, width: 1)))
    _in_ucode_d_3 = mux(((iu_rv_iu6_i1_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i1_ucode[0] == lit(1, width: 1))), lit(0, width: 1), in_ucode_l2)
    _in_ucode_d_4 = mux(((iu_rv_iu6_i1_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i1_ucode[1] == lit(1, width: 1))), lit(1, width: 1), mux(_in_ucode_d_2, lit(0, width: 1), _in_ucode_d_3))
    in_ucode_d <= mux((cp_flush_l2 == lit(1, width: 1)), lit(0, width: 1), mux(_in_ucode_d_1, lit(1, width: 1), _in_ucode_d_4))
    _in_fusion_d_5 = (((iu_rv_iu6_i0_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i0_fuse_nop == lit(1, width: 1))) & (iu_rv_iu6_i1_vld_int == lit(0, width: 1)))
    _in_fusion_d_6 = (((iu_rv_iu6_i0_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i0_fuse_nop == lit(0, width: 1))) & (iu_rv_iu6_i1_vld_int == lit(0, width: 1)))
    _in_fusion_d_7 = mux(((iu_rv_iu6_i1_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i1_fuse_nop == lit(0, width: 1))), lit(0, width: 1), in_fusion_l2)
    _in_fusion_d_8 = mux(((iu_rv_iu6_i1_vld_int == lit(1, width: 1)) & (frn_fdis_iu6_i1_fuse_nop == lit(1, width: 1))), lit(1, width: 1), mux(_in_fusion_d_6, lit(0, width: 1), _in_fusion_d_7))
    in_fusion_d <= mux((cp_flush_l2 == lit(1, width: 1)), lit(0, width: 1), mux(_in_fusion_d_5, lit(1, width: 1), _in_fusion_d_8))
    mm_hold_req_d <= ((mm_iu_flush_req_l2 & (~(in_ucode_l2 | in_fusion_l2))) | (mm_hold_req_l2 & (~mm_hold_done_l2)))
    mm_hold_done_d <= mm_iu_hold_done_l2
    mm_bus_snoop_hold_req_d <= ((mm_iu_bus_snoop_hold_req_l2 & (~(in_ucode_l2 | in_fusion_l2))) | (mm_bus_snoop_hold_req_l2 & (~mm_bus_snoop_hold_done_l2)))
    mm_bus_snoop_hold_done_d <= mm_iu_bus_snoop_hold_done_l2
    hold_req_d <= ((send_instructions & core_block) | (hold_req_l2 & (~hold_done_l2)))
    hold_done_d <= cp_flush_l2
    ivax_hold_req_d <= (cp_dis_ivax | (ivax_hold_req_l2 & (~mm_iu_tlbi_complete)))
    fx0_send_cnt <= cat(
      (frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1])),
      (frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0]))
    )
    fx1_send_cnt <= cat(
      (frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1]))),
      (frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0])))
    )
    lq_cmdq_send_cnt <= cat(frn_fdis_iu6_i0_rte_lq, frn_fdis_iu6_i1_rte_lq)
    sq_cmdq_send_cnt <= cat(frn_fdis_iu6_i0_rte_sq, frn_fdis_iu6_i1_rte_sq)
    fu0_send_cnt <= cat(
      (frn_fdis_iu6_i0_rte_axu0 & (~(frn_fdis_iu6_i0_rte_lq & frn_fdis_iu6_i0_isload))),
      (frn_fdis_iu6_i1_rte_axu0 & (~(frn_fdis_iu6_i1_rte_lq & frn_fdis_iu6_i1_isload)))
    )
    fu1_send_cnt <= cat(
      (frn_fdis_iu6_i0_rte_axu1 & (~(frn_fdis_iu6_i0_rte_lq & frn_fdis_iu6_i0_isload))),
      (frn_fdis_iu6_i1_rte_axu1 & (~(frn_fdis_iu6_i1_rte_lq & frn_fdis_iu6_i1_isload)))
    )
    core_block <= (frn_fdis_iu6_i0_core_block | frn_fdis_iu6_i1_core_block)
    _fx0_credit_cnt_mux_9 = ((total_pri_mask_l2.replicate(5) & fx0_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & fx0_high_credit_cnt_l2))
    fx0_credit_cnt_mux <= (_fx0_credit_cnt_mux_9 | (med_pri_mask_l2.replicate(5) & fx0_med_credit_cnt_l2))
    _fx1_credit_cnt_mux_10 = ((total_pri_mask_l2.replicate(5) & fx1_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & fx1_high_credit_cnt_l2))
    fx1_credit_cnt_mux <= (_fx1_credit_cnt_mux_10 | (med_pri_mask_l2.replicate(5) & fx1_med_credit_cnt_l2))
    _lq_cmdq_credit_cnt_mux_11 = ((total_pri_mask_l2.replicate(5) & lq_cmdq_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & lq_cmdq_high_credit_cnt_l2))
    lq_cmdq_credit_cnt_mux <= (_lq_cmdq_credit_cnt_mux_11 | (med_pri_mask_l2.replicate(5) & lq_cmdq_med_credit_cnt_l2))
    _sq_cmdq_credit_cnt_mux_12 = ((total_pri_mask_l2.replicate(5) & sq_cmdq_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & sq_cmdq_high_credit_cnt_l2))
    sq_cmdq_credit_cnt_mux <= (_sq_cmdq_credit_cnt_mux_12 | (med_pri_mask_l2.replicate(5) & sq_cmdq_med_credit_cnt_l2))
    _fu0_credit_cnt_mux_13 = ((total_pri_mask_l2.replicate(5) & fu0_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & fu0_high_credit_cnt_l2))
    fu0_credit_cnt_mux <= (_fu0_credit_cnt_mux_13 | (med_pri_mask_l2.replicate(5) & fu0_med_credit_cnt_l2))
    _fu1_credit_cnt_mux_14 = ((total_pri_mask_l2.replicate(5) & fu1_total_credit_cnt_l2) | (high_pri_mask_l2.replicate(5) & fu1_high_credit_cnt_l2))
    fu1_credit_cnt_mux <= (_fu1_credit_cnt_mux_14 | (med_pri_mask_l2.replicate(5) & fu1_med_credit_cnt_l2))
    core_block_ok <= lit(1, width: 1)
    fx0_local_credit_ok <= ((fx0_send_cnt_zero | (fx0_send_cnt_one & reduce_or(fx0_credit_cnt_mux))) | reduce_or(fx0_credit_cnt_mux[4..1]))
    fx1_local_credit_ok <= ((fx1_send_cnt_zero | (fx1_send_cnt_one & reduce_or(fx1_credit_cnt_mux))) | reduce_or(fx1_credit_cnt_mux[4..1]))
    lq_cmdq_local_credit_ok <= ((lq_cmdq_send_cnt_zero | (lq_cmdq_send_cnt_one & reduce_or(lq_cmdq_credit_cnt_mux))) | reduce_or(lq_cmdq_credit_cnt_mux[4..1]))
    sq_cmdq_local_credit_ok <= ((sq_cmdq_send_cnt_zero | (sq_cmdq_send_cnt_one & reduce_or(sq_cmdq_credit_cnt_mux))) | reduce_or(sq_cmdq_credit_cnt_mux[4..1]))
    fu0_local_credit_ok <= ((fu0_send_cnt_zero | (fu0_send_cnt_one & reduce_or(fu0_credit_cnt_mux))) | reduce_or(fu0_credit_cnt_mux[4..1]))
    fu1_local_credit_ok <= ((fu1_send_cnt_zero | (fu1_send_cnt_one & reduce_or(fu1_credit_cnt_mux))) | reduce_or(fu1_credit_cnt_mux[4..1]))
    fx0_credit_ok <= ((fx0_send_cnt_zero | (fx0_send_cnt_one & reduce_or(fx0_total_credit_cnt_l2))) | reduce_or(fx0_total_credit_cnt_l2[4..1]))
    fx1_credit_ok <= ((fx1_send_cnt_zero | (fx1_send_cnt_one & reduce_or(fx1_total_credit_cnt_l2))) | reduce_or(fx1_total_credit_cnt_l2[4..1]))
    lq_cmdq_credit_ok <= ((lq_cmdq_send_cnt_zero | (lq_cmdq_send_cnt_one & reduce_or(lq_cmdq_total_credit_cnt_l2))) | reduce_or(lq_cmdq_total_credit_cnt_l2[4..1]))
    sq_cmdq_credit_ok <= ((sq_cmdq_send_cnt_zero | (sq_cmdq_send_cnt_one & reduce_or(sq_cmdq_total_credit_cnt_l2))) | reduce_or(sq_cmdq_total_credit_cnt_l2[4..1]))
    fu0_credit_ok <= ((fu0_send_cnt_zero | (fu0_send_cnt_one & reduce_or(fu0_total_credit_cnt_l2))) | reduce_or(fu0_total_credit_cnt_l2[4..1]))
    fu1_credit_ok <= ((fu1_send_cnt_zero | (fu1_send_cnt_one & reduce_or(fu1_total_credit_cnt_l2))) | reduce_or(fu1_total_credit_cnt_l2[4..1]))
    fx0_both_credit_ok <= lit(0, width: 1)
    fx1_both_credit_ok <= lit(0, width: 1)
    lq_cmdq_both_credit_ok <= lit(0, width: 1)
    sq_cmdq_both_credit_ok <= lit(0, width: 1)
    fu0_both_credit_ok <= lit(0, width: 1)
    fu1_both_credit_ok <= lit(0, width: 1)
    _send_instructions_all_15 = ((((fx0_both_credit_ok & fx1_both_credit_ok) & lq_cmdq_both_credit_ok) & sq_cmdq_both_credit_ok) & fu0_both_credit_ok)
    _send_instructions_all_16 = ((((core_block_ok & fx0_local_credit_ok) & fx1_local_credit_ok) & lq_cmdq_local_credit_ok) & sq_cmdq_local_credit_ok)
    _send_instructions_all_17 = (((_send_instructions_all_16 & fu0_local_credit_ok) & fu1_local_credit_ok) & (low_pri_mask_l2 & frn_fdis_iu6_i0_vld))
    send_instructions_all <= (((_send_instructions_all_15 & fu1_both_credit_ok) & _send_instructions_all_17) & (~(reduce_or(core_block) | hold_instructions_l2)))
    _send_instructions_local_18 = (((((fx0_credit_ok & fx1_credit_ok) & lq_cmdq_credit_ok) & sq_cmdq_credit_ok) & fu0_credit_ok) & fu1_credit_ok)
    send_instructions_local <= ((_send_instructions_local_18 & _send_instructions_all_17) & (frn_fdis_iu6_i0_ucode[2] | (~hold_instructions_l2)))
    hold_instructions_d <= reduce_or(((mm_hold_req_d | hold_req_d) | ivax_hold_req_d))
    send_instructions <= ((send_instructions_all | send_instructions_local) & frn_fdis_iu6_i0_vld)
    fdis_frn_iu6_stall <= (frn_fdis_iu6_i0_vld & (~send_instructions))
    last_thread_act <= reduce_or(send_instructions)
    last_thread_d <= last_thread_l2
    fx0_high_credit_cnt_plus1_temp <= (fx0_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fx0_high_credit_cnt_minus1_temp <= (fx0_high_credit_cnt_l2 - lit(1, width: 5))
    fx0_high_credit_cnt_minus2_temp <= (fx0_high_credit_cnt_l2 - lit(2, width: 5))
    fx0_med_credit_cnt_plus1_temp <= (fx0_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fx0_med_credit_cnt_minus1_temp <= (fx0_med_credit_cnt_l2 - lit(1, width: 5))
    fx0_med_credit_cnt_minus2_temp <= (fx0_med_credit_cnt_l2 - lit(2, width: 5))
    fx1_high_credit_cnt_plus1_temp <= (fx1_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fx1_high_credit_cnt_minus1_temp <= (fx1_high_credit_cnt_l2 - lit(1, width: 5))
    fx1_high_credit_cnt_minus2_temp <= (fx1_high_credit_cnt_l2 - lit(2, width: 5))
    fx1_med_credit_cnt_plus1_temp <= (fx1_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fx1_med_credit_cnt_minus1_temp <= (fx1_med_credit_cnt_l2 - lit(1, width: 5))
    fx1_med_credit_cnt_minus2_temp <= (fx1_med_credit_cnt_l2 - lit(2, width: 5))
    lq_cmdq_high_credit_cnt_plus1_temp <= (lq_cmdq_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    lq_cmdq_high_credit_cnt_minus1_temp <= (lq_cmdq_high_credit_cnt_l2 - lit(1, width: 5))
    lq_cmdq_high_credit_cnt_minus2_temp <= (lq_cmdq_high_credit_cnt_l2 - lit(2, width: 5))
    lq_cmdq_med_credit_cnt_plus1_temp <= (lq_cmdq_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    lq_cmdq_med_credit_cnt_minus1_temp <= (lq_cmdq_med_credit_cnt_l2 - lit(1, width: 5))
    lq_cmdq_med_credit_cnt_minus2_temp <= (lq_cmdq_med_credit_cnt_l2 - lit(2, width: 5))
    sq_cmdq_high_credit_cnt_plus1_temp <= (sq_cmdq_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    sq_cmdq_high_credit_cnt_minus1_temp <= (sq_cmdq_high_credit_cnt_l2 - lit(1, width: 5))
    sq_cmdq_high_credit_cnt_minus2_temp <= (sq_cmdq_high_credit_cnt_l2 - lit(2, width: 5))
    sq_cmdq_med_credit_cnt_plus1_temp <= (sq_cmdq_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    sq_cmdq_med_credit_cnt_minus1_temp <= (sq_cmdq_med_credit_cnt_l2 - lit(1, width: 5))
    sq_cmdq_med_credit_cnt_minus2_temp <= (sq_cmdq_med_credit_cnt_l2 - lit(2, width: 5))
    fu0_high_credit_cnt_plus1_temp <= (fu0_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fu0_high_credit_cnt_minus1_temp <= (fu0_high_credit_cnt_l2 - lit(1, width: 5))
    fu0_high_credit_cnt_minus2_temp <= (fu0_high_credit_cnt_l2 - lit(2, width: 5))
    fu0_med_credit_cnt_plus1_temp <= (fu0_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fu0_med_credit_cnt_minus1_temp <= (fu0_med_credit_cnt_l2 - lit(1, width: 5))
    fu0_med_credit_cnt_minus2_temp <= (fu0_med_credit_cnt_l2 - lit(2, width: 5))
    fu1_high_credit_cnt_plus1_temp <= (fu1_high_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fu1_high_credit_cnt_minus1_temp <= (fu1_high_credit_cnt_l2 - lit(1, width: 5))
    fu1_high_credit_cnt_minus2_temp <= (fu1_high_credit_cnt_l2 - lit(2, width: 5))
    fu1_med_credit_cnt_plus1_temp <= (fu1_med_credit_cnt_l2 + lit(1, width: 5)).resize(5)
    fu1_med_credit_cnt_minus1_temp <= (fu1_med_credit_cnt_l2 - lit(1, width: 5))
    fu1_med_credit_cnt_minus2_temp <= (fu1_med_credit_cnt_l2 - lit(2, width: 5))
    _fx0_high_credit_cnt_plus1_19 = mux((fx0_high_credit_cnt_plus1_temp > spr_high_fx0_cnt), spr_high_fx0_cnt, fx0_high_credit_cnt_plus1_temp)
    fx0_high_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx0_cnt, _fx0_high_credit_cnt_plus1_19)
    _fx0_high_credit_cnt_minus1_20 = mux((fx0_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx0_high_credit_cnt_minus1_temp)
    fx0_high_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx0_cnt, _fx0_high_credit_cnt_minus1_20)
    _fx0_high_credit_cnt_minus2_21 = mux((fx0_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx0_high_credit_cnt_minus2_temp)
    fx0_high_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx0_cnt, _fx0_high_credit_cnt_minus2_21)
    _fx0_med_credit_cnt_plus1_22 = mux((fx0_med_credit_cnt_plus1_temp > spr_med_fx0_cnt), spr_med_fx0_cnt, fx0_med_credit_cnt_plus1_temp)
    fx0_med_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx0_cnt, _fx0_med_credit_cnt_plus1_22)
    _fx0_med_credit_cnt_minus1_23 = mux((fx0_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx0_med_credit_cnt_minus1_temp)
    fx0_med_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx0_cnt, _fx0_med_credit_cnt_minus1_23)
    _fx0_med_credit_cnt_minus2_24 = mux((fx0_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx0_med_credit_cnt_minus2_temp)
    fx0_med_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx0_cnt, _fx0_med_credit_cnt_minus2_24)
    _fx1_high_credit_cnt_plus1_25 = mux((fx1_high_credit_cnt_plus1_temp > spr_high_fx1_cnt), spr_high_fx1_cnt, fx1_high_credit_cnt_plus1_temp)
    fx1_high_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx1_cnt, _fx1_high_credit_cnt_plus1_25)
    _fx1_high_credit_cnt_minus1_26 = mux((fx1_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx1_high_credit_cnt_minus1_temp)
    fx1_high_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx1_cnt, _fx1_high_credit_cnt_minus1_26)
    _fx1_high_credit_cnt_minus2_27 = mux((fx1_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx1_high_credit_cnt_minus2_temp)
    fx1_high_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx1_cnt, _fx1_high_credit_cnt_minus2_27)
    _fx1_med_credit_cnt_plus1_28 = mux((fx1_med_credit_cnt_plus1_temp > spr_med_fx1_cnt), spr_med_fx1_cnt, fx1_med_credit_cnt_plus1_temp)
    fx1_med_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx1_cnt, _fx1_med_credit_cnt_plus1_28)
    _fx1_med_credit_cnt_minus1_29 = mux((fx1_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx1_med_credit_cnt_minus1_temp)
    fx1_med_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx1_cnt, _fx1_med_credit_cnt_minus1_29)
    _fx1_med_credit_cnt_minus2_30 = mux((fx1_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fx1_med_credit_cnt_minus2_temp)
    fx1_med_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx1_cnt, _fx1_med_credit_cnt_minus2_30)
    _lq_cmdq_high_credit_cnt_plus1_31 = mux((lq_cmdq_high_credit_cnt_plus1_temp > spr_high_lq_cnt), spr_high_lq_cnt, lq_cmdq_high_credit_cnt_plus1_temp)
    lq_cmdq_high_credit_cnt_plus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_lq_cnt, _lq_cmdq_high_credit_cnt_plus1_31)
    _lq_cmdq_high_credit_cnt_minus1_32 = mux((lq_cmdq_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), lq_cmdq_high_credit_cnt_minus1_temp)
    lq_cmdq_high_credit_cnt_minus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_lq_cnt, _lq_cmdq_high_credit_cnt_minus1_32)
    _lq_cmdq_high_credit_cnt_minus2_33 = mux((lq_cmdq_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), lq_cmdq_high_credit_cnt_minus2_temp)
    lq_cmdq_high_credit_cnt_minus2 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_lq_cnt, _lq_cmdq_high_credit_cnt_minus2_33)
    _lq_cmdq_med_credit_cnt_plus1_34 = mux((lq_cmdq_med_credit_cnt_plus1_temp > spr_med_lq_cnt), spr_med_lq_cnt, lq_cmdq_med_credit_cnt_plus1_temp)
    lq_cmdq_med_credit_cnt_plus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_lq_cnt, _lq_cmdq_med_credit_cnt_plus1_34)
    _lq_cmdq_med_credit_cnt_minus1_35 = mux((lq_cmdq_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), lq_cmdq_med_credit_cnt_minus1_temp)
    lq_cmdq_med_credit_cnt_minus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_lq_cnt, _lq_cmdq_med_credit_cnt_minus1_35)
    _lq_cmdq_med_credit_cnt_minus2_36 = mux((lq_cmdq_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), lq_cmdq_med_credit_cnt_minus2_temp)
    lq_cmdq_med_credit_cnt_minus2 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_lq_cnt, _lq_cmdq_med_credit_cnt_minus2_36)
    _sq_cmdq_high_credit_cnt_plus1_37 = mux((sq_cmdq_high_credit_cnt_plus1_temp > spr_high_sq_cnt), spr_high_sq_cnt, sq_cmdq_high_credit_cnt_plus1_temp)
    sq_cmdq_high_credit_cnt_plus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_sq_cnt, _sq_cmdq_high_credit_cnt_plus1_37)
    _sq_cmdq_high_credit_cnt_minus1_38 = mux((sq_cmdq_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), sq_cmdq_high_credit_cnt_minus1_temp)
    sq_cmdq_high_credit_cnt_minus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_sq_cnt, _sq_cmdq_high_credit_cnt_minus1_38)
    _sq_cmdq_high_credit_cnt_minus2_39 = mux((sq_cmdq_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), sq_cmdq_high_credit_cnt_minus2_temp)
    sq_cmdq_high_credit_cnt_minus2 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_high_sq_cnt, _sq_cmdq_high_credit_cnt_minus2_39)
    _sq_cmdq_med_credit_cnt_plus1_40 = mux((sq_cmdq_med_credit_cnt_plus1_temp > spr_med_sq_cnt), spr_med_sq_cnt, sq_cmdq_med_credit_cnt_plus1_temp)
    sq_cmdq_med_credit_cnt_plus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_sq_cnt, _sq_cmdq_med_credit_cnt_plus1_40)
    _sq_cmdq_med_credit_cnt_minus1_41 = mux((sq_cmdq_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), sq_cmdq_med_credit_cnt_minus1_temp)
    sq_cmdq_med_credit_cnt_minus1 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_sq_cnt, _sq_cmdq_med_credit_cnt_minus1_41)
    _sq_cmdq_med_credit_cnt_minus2_42 = mux((sq_cmdq_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), sq_cmdq_med_credit_cnt_minus2_temp)
    sq_cmdq_med_credit_cnt_minus2 <= mux((spr_cpcr_we == lit(1, width: 1)), spr_med_sq_cnt, _sq_cmdq_med_credit_cnt_minus2_42)
    _fu0_high_credit_cnt_plus1_43 = mux((fu0_high_credit_cnt_plus1_temp > spr_high_fu0_cnt), spr_high_fu0_cnt, fu0_high_credit_cnt_plus1_temp)
    fu0_high_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu0_cnt, _fu0_high_credit_cnt_plus1_43)
    _fu0_high_credit_cnt_minus1_44 = mux((fu0_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu0_high_credit_cnt_minus1_temp)
    fu0_high_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu0_cnt, _fu0_high_credit_cnt_minus1_44)
    _fu0_high_credit_cnt_minus2_45 = mux((fu0_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu0_high_credit_cnt_minus2_temp)
    fu0_high_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu0_cnt, _fu0_high_credit_cnt_minus2_45)
    _fu0_med_credit_cnt_plus1_46 = mux((fu0_med_credit_cnt_plus1_temp > spr_med_fu0_cnt), spr_med_fu0_cnt, fu0_med_credit_cnt_plus1_temp)
    fu0_med_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu0_cnt, _fu0_med_credit_cnt_plus1_46)
    _fu0_med_credit_cnt_minus1_47 = mux((fu0_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu0_med_credit_cnt_minus1_temp)
    fu0_med_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu0_cnt, _fu0_med_credit_cnt_minus1_47)
    _fu0_med_credit_cnt_minus2_48 = mux((fu0_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu0_med_credit_cnt_minus2_temp)
    fu0_med_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu0_cnt, _fu0_med_credit_cnt_minus2_48)
    _fu1_high_credit_cnt_plus1_49 = mux((fu1_high_credit_cnt_plus1_temp > spr_high_fu1_cnt), spr_high_fu1_cnt, fu1_high_credit_cnt_plus1_temp)
    fu1_high_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu1_cnt, _fu1_high_credit_cnt_plus1_49)
    _fu1_high_credit_cnt_minus1_50 = mux((fu1_high_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu1_high_credit_cnt_minus1_temp)
    fu1_high_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu1_cnt, _fu1_high_credit_cnt_minus1_50)
    _fu1_high_credit_cnt_minus2_51 = mux((fu1_high_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu1_high_credit_cnt_minus2_temp)
    fu1_high_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu1_cnt, _fu1_high_credit_cnt_minus2_51)
    _fu1_med_credit_cnt_plus1_52 = mux((fu1_med_credit_cnt_plus1_temp > spr_med_fu1_cnt), spr_med_fu1_cnt, fu1_med_credit_cnt_plus1_temp)
    fu1_med_credit_cnt_plus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu1_cnt, _fu1_med_credit_cnt_plus1_52)
    _fu1_med_credit_cnt_minus1_53 = mux((fu1_med_credit_cnt_minus1_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu1_med_credit_cnt_minus1_temp)
    fu1_med_credit_cnt_minus1 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu1_cnt, _fu1_med_credit_cnt_minus1_53)
    _fu1_med_credit_cnt_minus2_54 = mux((fu1_med_credit_cnt_minus2_temp[4] == lit(1, width: 1)), lit(0, width: 5), fu1_med_credit_cnt_minus2_temp)
    fu1_med_credit_cnt_minus2 <= mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu1_cnt, _fu1_med_credit_cnt_minus2_54)
    _fx0_high_credit_cnt_d_55 = (((send_instructions == lit(1, width: 1)) & (fx0_send_cnt == lit(3, width: 2))) & (rv_iu_fx0_credit_free == lit(0, width: 1)))
    _fx0_high_credit_cnt_d_56 = ((frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1])) == lit(1, width: 1))
    _fx0_high_credit_cnt_d_57 = ((frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0])) == lit(1, width: 1))
    _fx0_high_credit_cnt_d_58 = ((_fx0_high_credit_cnt_d_56 ^ _fx0_high_credit_cnt_d_57) & (rv_iu_fx0_credit_free == lit(0, width: 1)))
    _fx0_high_credit_cnt_d_59 = (_fx0_high_credit_cnt_d_58 | ((fx0_send_cnt == lit(3, width: 2)) & (rv_iu_fx0_credit_free == lit(1, width: 1))))
    _fx0_high_credit_cnt_d_60 = ((rv_iu_fx0_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (fx0_send_cnt == lit(0, width: 2))))
    _fx0_high_credit_cnt_d_61 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx0_cnt, fx0_high_credit_cnt_l2)
    _fx0_high_credit_cnt_d_62 = mux(((send_instructions == lit(1, width: 1)) & _fx0_high_credit_cnt_d_59), fx0_high_credit_cnt_minus1, mux(_fx0_high_credit_cnt_d_60, fx0_high_credit_cnt_plus1, _fx0_high_credit_cnt_d_61))
    fx0_high_credit_cnt_d <= mux(_fx0_high_credit_cnt_d_55, fx0_high_credit_cnt_minus2, _fx0_high_credit_cnt_d_62)
    _fx0_med_credit_cnt_d_63 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx0_cnt, fx0_med_credit_cnt_l2)
    _fx0_med_credit_cnt_d_64 = mux(((send_instructions == lit(1, width: 1)) & _fx0_high_credit_cnt_d_59), fx0_med_credit_cnt_minus1, mux(_fx0_high_credit_cnt_d_60, fx0_med_credit_cnt_plus1, _fx0_med_credit_cnt_d_63))
    fx0_med_credit_cnt_d <= mux(_fx0_high_credit_cnt_d_55, fx0_med_credit_cnt_minus2, _fx0_med_credit_cnt_d_64)
    _fx1_high_credit_cnt_d_65 = (((send_instructions == lit(1, width: 1)) & (fx1_send_cnt == lit(3, width: 2))) & (rv_iu_fx1_credit_free == lit(0, width: 1)))
    _fx1_high_credit_cnt_d_66 = ((frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1]))) == lit(1, width: 1))
    _fx1_high_credit_cnt_d_67 = ((frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0]))) == lit(1, width: 1))
    _fx1_high_credit_cnt_d_68 = ((_fx1_high_credit_cnt_d_66 ^ _fx1_high_credit_cnt_d_67) & (rv_iu_fx1_credit_free == lit(0, width: 1)))
    _fx1_high_credit_cnt_d_69 = (_fx1_high_credit_cnt_d_68 | ((fx1_send_cnt == lit(3, width: 2)) & (rv_iu_fx1_credit_free == lit(1, width: 1))))
    _fx1_high_credit_cnt_d_70 = ((rv_iu_fx1_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (fx1_send_cnt == lit(0, width: 2))))
    _fx1_high_credit_cnt_d_71 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fx1_cnt, fx1_high_credit_cnt_l2)
    _fx1_high_credit_cnt_d_72 = mux(((send_instructions == lit(1, width: 1)) & _fx1_high_credit_cnt_d_69), fx1_high_credit_cnt_minus1, mux(_fx1_high_credit_cnt_d_70, fx1_high_credit_cnt_plus1, _fx1_high_credit_cnt_d_71))
    fx1_high_credit_cnt_d <= mux(_fx1_high_credit_cnt_d_65, fx1_high_credit_cnt_minus2, _fx1_high_credit_cnt_d_72)
    _fx1_med_credit_cnt_d_73 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fx1_cnt, fx1_med_credit_cnt_l2)
    _fx1_med_credit_cnt_d_74 = mux(((send_instructions == lit(1, width: 1)) & _fx1_high_credit_cnt_d_69), fx1_med_credit_cnt_minus1, mux(_fx1_high_credit_cnt_d_70, fx1_med_credit_cnt_plus1, _fx1_med_credit_cnt_d_73))
    fx1_med_credit_cnt_d <= mux(_fx1_high_credit_cnt_d_65, fx1_med_credit_cnt_minus2, _fx1_med_credit_cnt_d_74)
    _lq_cmdq_high_credit_cnt_d_75 = (((send_instructions == lit(1, width: 1)) & (lq_cmdq_send_cnt == lit(3, width: 2))) & (lq_iu_credit_free == lit(0, width: 1)))
    _lq_cmdq_high_credit_cnt_d_76 = (((lq_cmdq_send_cnt[1] == lit(1, width: 1)) ^ (lq_cmdq_send_cnt[0] == lit(1, width: 1))) & (lq_iu_credit_free == lit(0, width: 1)))
    _lq_cmdq_high_credit_cnt_d_77 = (_lq_cmdq_high_credit_cnt_d_76 | ((lq_cmdq_send_cnt == lit(3, width: 2)) & (lq_iu_credit_free == lit(1, width: 1))))
    _lq_cmdq_high_credit_cnt_d_78 = ((lq_iu_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (lq_cmdq_send_cnt == lit(0, width: 2))))
    _lq_cmdq_high_credit_cnt_d_79 = mux(_lq_cmdq_high_credit_cnt_d_78, lq_cmdq_high_credit_cnt_plus1, mux((spr_cpcr_we == lit(1, width: 1)), spr_high_lq_cnt, lq_cmdq_high_credit_cnt_l2))
    _lq_cmdq_high_credit_cnt_d_80 = mux(((send_instructions == lit(1, width: 1)) & _lq_cmdq_high_credit_cnt_d_77), lq_cmdq_high_credit_cnt_minus1, _lq_cmdq_high_credit_cnt_d_79)
    lq_cmdq_high_credit_cnt_d <= mux(_lq_cmdq_high_credit_cnt_d_75, lq_cmdq_high_credit_cnt_minus2, _lq_cmdq_high_credit_cnt_d_80)
    _lq_cmdq_med_credit_cnt_d_81 = mux(_lq_cmdq_high_credit_cnt_d_78, lq_cmdq_med_credit_cnt_plus1, mux((spr_cpcr_we == lit(1, width: 1)), spr_med_lq_cnt, lq_cmdq_med_credit_cnt_l2))
    _lq_cmdq_med_credit_cnt_d_82 = mux(((send_instructions == lit(1, width: 1)) & _lq_cmdq_high_credit_cnt_d_77), lq_cmdq_med_credit_cnt_minus1, _lq_cmdq_med_credit_cnt_d_81)
    lq_cmdq_med_credit_cnt_d <= mux(_lq_cmdq_high_credit_cnt_d_75, lq_cmdq_med_credit_cnt_minus2, _lq_cmdq_med_credit_cnt_d_82)
    _sq_cmdq_high_credit_cnt_d_83 = (((send_instructions == lit(1, width: 1)) & (sq_cmdq_send_cnt == lit(3, width: 2))) & (sq_iu_credit_free == lit(0, width: 1)))
    _sq_cmdq_high_credit_cnt_d_84 = (((sq_cmdq_send_cnt[1] == lit(1, width: 1)) ^ (sq_cmdq_send_cnt[0] == lit(1, width: 1))) & (sq_iu_credit_free == lit(0, width: 1)))
    _sq_cmdq_high_credit_cnt_d_85 = (_sq_cmdq_high_credit_cnt_d_84 | ((sq_cmdq_send_cnt == lit(3, width: 2)) & (sq_iu_credit_free == lit(1, width: 1))))
    _sq_cmdq_high_credit_cnt_d_86 = ((sq_iu_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (sq_cmdq_send_cnt == lit(0, width: 2))))
    _sq_cmdq_high_credit_cnt_d_87 = mux(_sq_cmdq_high_credit_cnt_d_86, sq_cmdq_high_credit_cnt_plus1, mux((spr_cpcr_we == lit(1, width: 1)), spr_high_sq_cnt, sq_cmdq_high_credit_cnt_l2))
    _sq_cmdq_high_credit_cnt_d_88 = mux(((send_instructions == lit(1, width: 1)) & _sq_cmdq_high_credit_cnt_d_85), sq_cmdq_high_credit_cnt_minus1, _sq_cmdq_high_credit_cnt_d_87)
    sq_cmdq_high_credit_cnt_d <= mux(_sq_cmdq_high_credit_cnt_d_83, sq_cmdq_high_credit_cnt_minus2, _sq_cmdq_high_credit_cnt_d_88)
    _sq_cmdq_med_credit_cnt_d_89 = mux(_sq_cmdq_high_credit_cnt_d_86, sq_cmdq_med_credit_cnt_plus1, mux((spr_cpcr_we == lit(1, width: 1)), spr_med_sq_cnt, sq_cmdq_med_credit_cnt_l2))
    _sq_cmdq_med_credit_cnt_d_90 = mux(((send_instructions == lit(1, width: 1)) & _sq_cmdq_high_credit_cnt_d_85), sq_cmdq_med_credit_cnt_minus1, _sq_cmdq_med_credit_cnt_d_89)
    sq_cmdq_med_credit_cnt_d <= mux(_sq_cmdq_high_credit_cnt_d_83, sq_cmdq_med_credit_cnt_minus2, _sq_cmdq_med_credit_cnt_d_90)
    _fu0_high_credit_cnt_d_91 = (((send_instructions == lit(1, width: 1)) & (fu0_send_cnt == lit(3, width: 2))) & (axu0_iu_credit_free == lit(0, width: 1)))
    _fu0_high_credit_cnt_d_92 = (((fu0_send_cnt[1] == lit(1, width: 1)) ^ (fu0_send_cnt[0] == lit(1, width: 1))) & (axu0_iu_credit_free == lit(0, width: 1)))
    _fu0_high_credit_cnt_d_93 = (_fu0_high_credit_cnt_d_92 | ((fu0_send_cnt == lit(3, width: 2)) & (axu0_iu_credit_free == lit(1, width: 1))))
    _fu0_high_credit_cnt_d_94 = ((axu0_iu_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (fu0_send_cnt == lit(0, width: 2))))
    _fu0_high_credit_cnt_d_95 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu0_cnt, fu0_high_credit_cnt_l2)
    _fu0_high_credit_cnt_d_96 = mux(((send_instructions == lit(1, width: 1)) & _fu0_high_credit_cnt_d_93), fu0_high_credit_cnt_minus1, mux(_fu0_high_credit_cnt_d_94, fu0_high_credit_cnt_plus1, _fu0_high_credit_cnt_d_95))
    fu0_high_credit_cnt_d <= mux(_fu0_high_credit_cnt_d_91, fu0_high_credit_cnt_minus2, _fu0_high_credit_cnt_d_96)
    _fu0_med_credit_cnt_d_97 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu0_cnt, fu0_med_credit_cnt_l2)
    _fu0_med_credit_cnt_d_98 = mux(((send_instructions == lit(1, width: 1)) & _fu0_high_credit_cnt_d_93), fu0_med_credit_cnt_minus1, mux(_fu0_high_credit_cnt_d_94, fu0_med_credit_cnt_plus1, _fu0_med_credit_cnt_d_97))
    fu0_med_credit_cnt_d <= mux(_fu0_high_credit_cnt_d_91, fu0_med_credit_cnt_minus2, _fu0_med_credit_cnt_d_98)
    _fu1_high_credit_cnt_d_99 = (((send_instructions == lit(1, width: 1)) & (fu1_send_cnt == lit(3, width: 2))) & (axu1_iu_credit_free == lit(0, width: 1)))
    _fu1_high_credit_cnt_d_100 = (((fu1_send_cnt[1] == lit(1, width: 1)) ^ (fu1_send_cnt[0] == lit(1, width: 1))) & (axu1_iu_credit_free == lit(0, width: 1)))
    _fu1_high_credit_cnt_d_101 = (_fu1_high_credit_cnt_d_100 | ((fu1_send_cnt == lit(3, width: 2)) & (axu1_iu_credit_free == lit(1, width: 1))))
    _fu1_high_credit_cnt_d_102 = ((axu1_iu_credit_free == lit(1, width: 1)) & ((send_instructions == lit(0, width: 1)) | (fu1_send_cnt == lit(0, width: 2))))
    _fu1_high_credit_cnt_d_103 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_high_fu1_cnt, fu1_high_credit_cnt_l2)
    _fu1_high_credit_cnt_d_104 = mux(((send_instructions == lit(1, width: 1)) & _fu1_high_credit_cnt_d_101), fu1_high_credit_cnt_minus1, mux(_fu1_high_credit_cnt_d_102, fu1_high_credit_cnt_plus1, _fu1_high_credit_cnt_d_103))
    fu1_high_credit_cnt_d <= mux(_fu1_high_credit_cnt_d_99, fu1_high_credit_cnt_minus2, _fu1_high_credit_cnt_d_104)
    _fu1_med_credit_cnt_d_105 = mux(((spr_cpcr_we == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_med_fu1_cnt, fu1_med_credit_cnt_l2)
    _fu1_med_credit_cnt_d_106 = mux(((send_instructions == lit(1, width: 1)) & _fu1_high_credit_cnt_d_101), fu1_med_credit_cnt_minus1, mux(_fu1_high_credit_cnt_d_102, fu1_med_credit_cnt_plus1, _fu1_med_credit_cnt_d_105))
    fu1_med_credit_cnt_d <= mux(_fu1_high_credit_cnt_d_99, fu1_med_credit_cnt_minus2, _fu1_med_credit_cnt_d_106)
    _fx0_total_credit_cnt_d_107 = ((fx0_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fx0_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _fx0_total_credit_cnt_d_108 = ((_fx0_total_credit_cnt_d_107 | (fx0_credit_cnt_zero_1_1 & lit(0, width: 1))) | (fx0_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _fx0_total_credit_cnt_d_109 = ((fx0_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (fx0_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fx0_total_credit_cnt_d_110 = ((fx0_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fx0_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fx0_total_credit_cnt_d_111 = mux((fx0_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (fx0_total_credit_cnt_l2 - lit(4, width: 5)), fx0_total_credit_cnt_l2)
    _fx0_total_credit_cnt_d_112 = mux(_fx0_total_credit_cnt_d_110, (fx0_total_credit_cnt_l2 - lit(3, width: 5)), _fx0_total_credit_cnt_d_111)
    _fx0_total_credit_cnt_d_113 = mux((_fx0_total_credit_cnt_d_109 | (fx0_credit_cnt_zero_1_1 & lit(0, width: 1))), (fx0_total_credit_cnt_l2 - lit(2, width: 5)), _fx0_total_credit_cnt_d_112)
    _fx0_total_credit_cnt_d_114 = mux(_fx0_total_credit_cnt_d_108, (fx0_total_credit_cnt_l2 - lit(1, width: 5)), _fx0_total_credit_cnt_d_113)
    _fx0_total_credit_cnt_d_115 = mux(((fx0_credit_cnt_zero_1_1 & lit(0, width: 1)) | (fx0_credit_cnt_plus_1_1_1 & lit(1, width: 1))), (fx0_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _fx0_total_credit_cnt_d_114)
    _fx0_total_credit_cnt_d_116 = mux((fx0_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (fx0_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _fx0_total_credit_cnt_d_115)
    fx0_total_credit_cnt_d <= mux(((reduce_or(spr_cpcr_we) == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_cpcr0_fx0_cnt, _fx0_total_credit_cnt_d_116)
    _fx1_total_credit_cnt_d_117 = ((fx1_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fx1_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _fx1_total_credit_cnt_d_118 = ((_fx1_total_credit_cnt_d_117 | (fx1_credit_cnt_zero_1_1 & lit(0, width: 1))) | (fx1_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _fx1_total_credit_cnt_d_119 = ((fx1_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (fx1_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fx1_total_credit_cnt_d_120 = ((fx1_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fx1_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fx1_total_credit_cnt_d_121 = mux((fx1_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (fx1_total_credit_cnt_l2 - lit(4, width: 5)), fx1_total_credit_cnt_l2)
    _fx1_total_credit_cnt_d_122 = mux(_fx1_total_credit_cnt_d_120, (fx1_total_credit_cnt_l2 - lit(3, width: 5)), _fx1_total_credit_cnt_d_121)
    _fx1_total_credit_cnt_d_123 = mux((_fx1_total_credit_cnt_d_119 | (fx1_credit_cnt_zero_1_1 & lit(0, width: 1))), (fx1_total_credit_cnt_l2 - lit(2, width: 5)), _fx1_total_credit_cnt_d_122)
    _fx1_total_credit_cnt_d_124 = mux(_fx1_total_credit_cnt_d_118, (fx1_total_credit_cnt_l2 - lit(1, width: 5)), _fx1_total_credit_cnt_d_123)
    _fx1_total_credit_cnt_d_125 = mux(((fx1_credit_cnt_zero_1_1 & lit(0, width: 1)) | (fx1_credit_cnt_plus_1_1_1 & lit(1, width: 1))), (fx1_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _fx1_total_credit_cnt_d_124)
    _fx1_total_credit_cnt_d_126 = mux((fx1_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (fx1_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _fx1_total_credit_cnt_d_125)
    fx1_total_credit_cnt_d <= mux(((reduce_or(spr_cpcr_we) == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_cpcr0_fx1_cnt, _fx1_total_credit_cnt_d_126)
    _lq_cmdq_total_credit_cnt_d_127 = ((lq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1)) | (lq_cmdq_credit_cnt_plus_1_1_1 & lit(1, width: 1)))
    _lq_cmdq_total_credit_cnt_d_128 = ((lq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (lq_cmdq_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _lq_cmdq_total_credit_cnt_d_129 = ((_lq_cmdq_total_credit_cnt_d_128 | (lq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1))) | (lq_cmdq_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _lq_cmdq_total_credit_cnt_d_130 = ((lq_cmdq_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (lq_cmdq_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _lq_cmdq_total_credit_cnt_d_131 = ((lq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (lq_cmdq_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _lq_cmdq_total_credit_cnt_d_132 = mux((lq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (lq_cmdq_total_credit_cnt_l2 - lit(4, width: 5)), lq_cmdq_total_credit_cnt_l2)
    _lq_cmdq_total_credit_cnt_d_133 = mux(_lq_cmdq_total_credit_cnt_d_131, (lq_cmdq_total_credit_cnt_l2 - lit(3, width: 5)), _lq_cmdq_total_credit_cnt_d_132)
    _lq_cmdq_total_credit_cnt_d_134 = mux((_lq_cmdq_total_credit_cnt_d_130 | (lq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1))), (lq_cmdq_total_credit_cnt_l2 - lit(2, width: 5)), _lq_cmdq_total_credit_cnt_d_133)
    _lq_cmdq_total_credit_cnt_d_135 = mux(_lq_cmdq_total_credit_cnt_d_129, (lq_cmdq_total_credit_cnt_l2 - lit(1, width: 5)), _lq_cmdq_total_credit_cnt_d_134)
    _lq_cmdq_total_credit_cnt_d_136 = mux(_lq_cmdq_total_credit_cnt_d_127, (lq_cmdq_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _lq_cmdq_total_credit_cnt_d_135)
    _lq_cmdq_total_credit_cnt_d_137 = mux((lq_cmdq_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (lq_cmdq_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _lq_cmdq_total_credit_cnt_d_136)
    lq_cmdq_total_credit_cnt_d <= mux((reduce_or(spr_cpcr_we) == lit(1, width: 1)), spr_cpcr0_lq_cnt, _lq_cmdq_total_credit_cnt_d_137)
    _sq_cmdq_total_credit_cnt_d_138 = ((sq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1)) | (sq_cmdq_credit_cnt_plus_1_1_1 & lit(1, width: 1)))
    _sq_cmdq_total_credit_cnt_d_139 = ((sq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (sq_cmdq_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _sq_cmdq_total_credit_cnt_d_140 = ((_sq_cmdq_total_credit_cnt_d_139 | (sq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1))) | (sq_cmdq_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _sq_cmdq_total_credit_cnt_d_141 = ((sq_cmdq_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (sq_cmdq_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _sq_cmdq_total_credit_cnt_d_142 = ((sq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (sq_cmdq_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _sq_cmdq_total_credit_cnt_d_143 = mux((sq_cmdq_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (sq_cmdq_total_credit_cnt_l2 - lit(4, width: 5)), sq_cmdq_total_credit_cnt_l2)
    _sq_cmdq_total_credit_cnt_d_144 = mux(_sq_cmdq_total_credit_cnt_d_142, (sq_cmdq_total_credit_cnt_l2 - lit(3, width: 5)), _sq_cmdq_total_credit_cnt_d_143)
    _sq_cmdq_total_credit_cnt_d_145 = mux((_sq_cmdq_total_credit_cnt_d_141 | (sq_cmdq_credit_cnt_zero_1_1 & lit(0, width: 1))), (sq_cmdq_total_credit_cnt_l2 - lit(2, width: 5)), _sq_cmdq_total_credit_cnt_d_144)
    _sq_cmdq_total_credit_cnt_d_146 = mux(_sq_cmdq_total_credit_cnt_d_140, (sq_cmdq_total_credit_cnt_l2 - lit(1, width: 5)), _sq_cmdq_total_credit_cnt_d_145)
    _sq_cmdq_total_credit_cnt_d_147 = mux(_sq_cmdq_total_credit_cnt_d_138, (sq_cmdq_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _sq_cmdq_total_credit_cnt_d_146)
    _sq_cmdq_total_credit_cnt_d_148 = mux((sq_cmdq_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (sq_cmdq_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _sq_cmdq_total_credit_cnt_d_147)
    sq_cmdq_total_credit_cnt_d <= mux((reduce_or(spr_cpcr_we) == lit(1, width: 1)), spr_cpcr0_sq_cnt, _sq_cmdq_total_credit_cnt_d_148)
    _fu0_total_credit_cnt_d_149 = ((fu0_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fu0_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _fu0_total_credit_cnt_d_150 = ((_fu0_total_credit_cnt_d_149 | (fu0_credit_cnt_zero_1_1 & lit(0, width: 1))) | (fu0_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _fu0_total_credit_cnt_d_151 = ((fu0_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (fu0_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fu0_total_credit_cnt_d_152 = ((fu0_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fu0_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fu0_total_credit_cnt_d_153 = mux((fu0_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (fu0_total_credit_cnt_l2 - lit(4, width: 5)), fu0_total_credit_cnt_l2)
    _fu0_total_credit_cnt_d_154 = mux(_fu0_total_credit_cnt_d_152, (fu0_total_credit_cnt_l2 - lit(3, width: 5)), _fu0_total_credit_cnt_d_153)
    _fu0_total_credit_cnt_d_155 = mux((_fu0_total_credit_cnt_d_151 | (fu0_credit_cnt_zero_1_1 & lit(0, width: 1))), (fu0_total_credit_cnt_l2 - lit(2, width: 5)), _fu0_total_credit_cnt_d_154)
    _fu0_total_credit_cnt_d_156 = mux(_fu0_total_credit_cnt_d_150, (fu0_total_credit_cnt_l2 - lit(1, width: 5)), _fu0_total_credit_cnt_d_155)
    _fu0_total_credit_cnt_d_157 = mux(((fu0_credit_cnt_zero_1_1 & lit(0, width: 1)) | (fu0_credit_cnt_plus_1_1_1 & lit(1, width: 1))), (fu0_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _fu0_total_credit_cnt_d_156)
    _fu0_total_credit_cnt_d_158 = mux((fu0_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (fu0_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _fu0_total_credit_cnt_d_157)
    fu0_total_credit_cnt_d <= mux(((reduce_or(spr_cpcr_we) == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_cpcr1_fu0_cnt, _fu0_total_credit_cnt_d_158)
    _fu1_total_credit_cnt_d_159 = ((fu1_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fu1_credit_cnt_minus_1_1_1 & lit(1, width: 1)))
    _fu1_total_credit_cnt_d_160 = ((_fu1_total_credit_cnt_d_159 | (fu1_credit_cnt_zero_1_1 & lit(0, width: 1))) | (fu1_credit_cnt_plus_1_1_1 & lit(0, width: 1)))
    _fu1_total_credit_cnt_d_161 = ((fu1_credit_cnt_minus_2_1_1 & lit(1, width: 1)) | (fu1_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fu1_total_credit_cnt_d_162 = ((fu1_credit_cnt_minus_2_1_1 & lit(0, width: 1)) | (fu1_credit_cnt_minus_1_1_1 & lit(0, width: 1)))
    _fu1_total_credit_cnt_d_163 = mux((fu1_credit_cnt_minus_2_1_1 & lit(0, width: 1)), (fu1_total_credit_cnt_l2 - lit(4, width: 5)), fu1_total_credit_cnt_l2)
    _fu1_total_credit_cnt_d_164 = mux(_fu1_total_credit_cnt_d_162, (fu1_total_credit_cnt_l2 - lit(3, width: 5)), _fu1_total_credit_cnt_d_163)
    _fu1_total_credit_cnt_d_165 = mux((_fu1_total_credit_cnt_d_161 | (fu1_credit_cnt_zero_1_1 & lit(0, width: 1))), (fu1_total_credit_cnt_l2 - lit(2, width: 5)), _fu1_total_credit_cnt_d_164)
    _fu1_total_credit_cnt_d_166 = mux(_fu1_total_credit_cnt_d_160, (fu1_total_credit_cnt_l2 - lit(1, width: 5)), _fu1_total_credit_cnt_d_165)
    _fu1_total_credit_cnt_d_167 = mux(((fu1_credit_cnt_zero_1_1 & lit(0, width: 1)) | (fu1_credit_cnt_plus_1_1_1 & lit(1, width: 1))), (fu1_total_credit_cnt_l2 + lit(1, width: 5)).resize(5), _fu1_total_credit_cnt_d_166)
    _fu1_total_credit_cnt_d_168 = mux((fu1_credit_cnt_plus_1_1_1 & lit(0, width: 1)), (fu1_total_credit_cnt_l2 + lit(2, width: 5)).resize(5), _fu1_total_credit_cnt_d_167)
    fu1_total_credit_cnt_d <= mux(((reduce_or(spr_cpcr_we) == lit(1, width: 1)) | (reduce_and(cp_flush_l2) == lit(1, width: 1))), spr_cpcr1_fu1_cnt, _fu1_total_credit_cnt_d_168)
    _iu_xu_credits_returned_d_169 = ((fx0_total_credit_cnt_l2 == spr_cpcr0_fx0_cnt) & (fx1_total_credit_cnt_l2 == spr_cpcr0_fx1_cnt))
    _iu_xu_credits_returned_d_170 = ((_iu_xu_credits_returned_d_169 & (lq_cmdq_total_credit_cnt_l2 == spr_cpcr0_lq_cnt)) & (sq_cmdq_total_credit_cnt_l2 == spr_cpcr0_sq_cnt))
    iu_xu_credits_returned_d <= ((_iu_xu_credits_returned_d_170 & (fu0_total_credit_cnt_l2 == spr_cpcr1_fu0_cnt)) & (fu1_total_credit_cnt_l2 == spr_cpcr1_fu1_cnt))
    iu_xu_credits_returned <= iu_xu_credits_returned_l2
    total_pri_mask_d <= (spr_high_pri_mask | spr_med_pri_mask)
    high_pri_mask_d <= lit(0, width: 1)
    med_pri_mask_d <= (((~spr_high_pri_mask) & (~spr_med_pri_mask)) & low_pri_en)
    low_pri_mask_d <= ((spr_high_pri_mask | spr_med_pri_mask) | (((~spr_high_pri_mask) & (~spr_med_pri_mask)) & low_pri_en))
    low_pri_max_d <= spr_low_pri_count
    low_pri_cnt_d <= mux(iu_rv_iu6_i0_vld_int, lit(0, width: 8), (low_pri_cnt_l2 + lit(1, width: 8)).resize(8))
    low_pri_cnt_act <= ((((low_pri_cnt_l2[7..2] != low_pri_max_l2) | iu_rv_iu6_i0_vld_int) & (~spr_high_pri_mask)) & (~spr_med_pri_mask))
    low_pri_en <= ((((low_pri_max_l2 == low_pri_cnt_l2[7..2]) & (~iu_rv_iu6_i0_vld_int)) & (~spr_high_pri_mask)) & (~spr_med_pri_mask))
    dual_issue_use_fx0_d <= mux((fx0_total_credit_cnt_l2 == fx1_total_credit_cnt_l2), lit(2, width: 2), mux((fx0_total_credit_cnt_l2 < fx1_total_credit_cnt_l2), lit(0, width: 2), lit(3, width: 2)))
    iu_rv_iu6_i0_vld_int <= (send_instructions & frn_fdis_iu6_i0_vld)
    iu_rv_iu6_i1_vld_int <= (send_instructions & frn_fdis_iu6_i1_vld)
    iu_rv_iu6_t0_i0_vld <= iu_rv_iu6_i0_vld_int
    iu_rv_iu6_t0_i0_act <= frn_fdis_iu6_i0_vld
    iu_rv_iu6_t0_i0_itag <= frn_fdis_iu6_i0_itag
    iu_rv_iu6_t0_i0_rte_lq <= frn_fdis_iu6_i0_rte_lq
    iu_rv_iu6_t0_i0_rte_sq <= frn_fdis_iu6_i0_rte_sq
    iu_rv_iu6_t0_i0_rte_fx0 <= ((frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1])) & frn_fdis_iu6_i0_rte_fx0)
    iu_rv_iu6_t0_i0_rte_fx1 <= ((frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1]))) & frn_fdis_iu6_i0_rte_fx1)
    iu_rv_iu6_t0_i0_rte_axu0 <= frn_fdis_iu6_i0_rte_axu0
    iu_rv_iu6_t0_i0_rte_axu1 <= frn_fdis_iu6_i0_rte_axu1
    iu_rv_iu6_t0_i0_ucode <= frn_fdis_iu6_i0_ucode
    iu_rv_iu6_t0_i0_ucode_cnt <= frn_fdis_iu6_i0_ucode_cnt
    iu_rv_iu6_t0_i0_2ucode <= frn_fdis_iu6_i0_2ucode
    iu_rv_iu6_t0_i0_fuse_nop <= frn_fdis_iu6_i0_fuse_nop
    iu_rv_iu6_t0_i0_valop <= frn_fdis_iu6_i0_valop
    iu_rv_iu6_t0_i0_ord <= frn_fdis_iu6_i0_ord
    iu_rv_iu6_t0_i0_cord <= frn_fdis_iu6_i0_cord
    iu_rv_iu6_t0_i0_error <= frn_fdis_iu6_i0_error
    iu_rv_iu6_t0_i0_btb_entry <= frn_fdis_iu6_i0_btb_entry
    iu_rv_iu6_t0_i0_btb_hist <= frn_fdis_iu6_i0_btb_hist
    iu_rv_iu6_t0_i0_bta_val <= frn_fdis_iu6_i0_bta_val
    iu_rv_iu6_t0_i0_fusion <= frn_fdis_iu6_i0_fusion
    iu_rv_iu6_t0_i0_spec <= frn_fdis_iu6_i0_spec
    iu_rv_iu6_t0_i0_type_fp <= frn_fdis_iu6_i0_type_fp
    iu_rv_iu6_t0_i0_type_ap <= frn_fdis_iu6_i0_type_ap
    iu_rv_iu6_t0_i0_type_spv <= frn_fdis_iu6_i0_type_spv
    iu_rv_iu6_t0_i0_type_st <= frn_fdis_iu6_i0_type_st
    iu_rv_iu6_t0_i0_async_block <= frn_fdis_iu6_i0_async_block
    iu_rv_iu6_t0_i0_np1_flush <= frn_fdis_iu6_i0_np1_flush
    iu_rv_iu6_t0_i0_isram <= frn_fdis_iu6_i0_isram
    iu_rv_iu6_t0_i0_isload <= frn_fdis_iu6_i0_isload
    iu_rv_iu6_t0_i0_isstore <= frn_fdis_iu6_i0_isstore
    iu_rv_iu6_t0_i0_instr <= frn_fdis_iu6_i0_instr
    iu_rv_iu6_t0_i0_ifar <= frn_fdis_iu6_i0_ifar
    iu_rv_iu6_t0_i0_bta <= frn_fdis_iu6_i0_bta
    iu_rv_iu6_t0_i0_br_pred <= frn_fdis_iu6_i0_br_pred
    iu_rv_iu6_t0_i0_bh_update <= frn_fdis_iu6_i0_bh_update
    iu_rv_iu6_t0_i0_bh0_hist <= frn_fdis_iu6_i0_bh0_hist
    iu_rv_iu6_t0_i0_bh1_hist <= frn_fdis_iu6_i0_bh1_hist
    iu_rv_iu6_t0_i0_bh2_hist <= frn_fdis_iu6_i0_bh2_hist
    iu_rv_iu6_t0_i0_gshare <= frn_fdis_iu6_i0_gshare
    iu_rv_iu6_t0_i0_ls_ptr <= frn_fdis_iu6_i0_ls_ptr
    iu_rv_iu6_t0_i0_match <= frn_fdis_iu6_i0_match
    iu_rv_iu6_t0_i0_ilat <= frn_fdis_iu6_i0_ilat
    iu_rv_iu6_t0_i0_t1_v <= frn_fdis_iu6_i0_t1_v
    iu_rv_iu6_t0_i0_t1_t <= frn_fdis_iu6_i0_t1_t
    iu_rv_iu6_t0_i0_t1_a <= frn_fdis_iu6_i0_t1_a
    iu_rv_iu6_t0_i0_t1_p <= frn_fdis_iu6_i0_t1_p
    iu_rv_iu6_t0_i0_t2_v <= frn_fdis_iu6_i0_t2_v
    iu_rv_iu6_t0_i0_t2_a <= frn_fdis_iu6_i0_t2_a
    iu_rv_iu6_t0_i0_t2_p <= frn_fdis_iu6_i0_t2_p
    iu_rv_iu6_t0_i0_t2_t <= frn_fdis_iu6_i0_t2_t
    iu_rv_iu6_t0_i0_t3_v <= frn_fdis_iu6_i0_t3_v
    iu_rv_iu6_t0_i0_t3_a <= frn_fdis_iu6_i0_t3_a
    iu_rv_iu6_t0_i0_t3_p <= frn_fdis_iu6_i0_t3_p
    iu_rv_iu6_t0_i0_t3_t <= frn_fdis_iu6_i0_t3_t
    iu_rv_iu6_t0_i0_s1_v <= frn_fdis_iu6_i0_s1_v
    iu_rv_iu6_t0_i0_s1_a <= frn_fdis_iu6_i0_s1_a
    iu_rv_iu6_t0_i0_s1_p <= frn_fdis_iu6_i0_s1_p
    iu_rv_iu6_t0_i0_s1_itag <= frn_fdis_iu6_i0_s1_itag
    iu_rv_iu6_t0_i0_s1_t <= frn_fdis_iu6_i0_s1_t
    iu_rv_iu6_t0_i0_s2_v <= frn_fdis_iu6_i0_s2_v
    iu_rv_iu6_t0_i0_s2_a <= frn_fdis_iu6_i0_s2_a
    iu_rv_iu6_t0_i0_s2_p <= frn_fdis_iu6_i0_s2_p
    iu_rv_iu6_t0_i0_s2_itag <= frn_fdis_iu6_i0_s2_itag
    iu_rv_iu6_t0_i0_s2_t <= frn_fdis_iu6_i0_s2_t
    iu_rv_iu6_t0_i0_s3_v <= frn_fdis_iu6_i0_s3_v
    iu_rv_iu6_t0_i0_s3_a <= frn_fdis_iu6_i0_s3_a
    iu_rv_iu6_t0_i0_s3_p <= frn_fdis_iu6_i0_s3_p
    iu_rv_iu6_t0_i0_s3_itag <= frn_fdis_iu6_i0_s3_itag
    iu_rv_iu6_t0_i0_s3_t <= frn_fdis_iu6_i0_s3_t
    iu_rv_iu6_t0_i1_vld <= iu_rv_iu6_i1_vld_int
    iu_rv_iu6_t0_i1_act <= frn_fdis_iu6_i1_vld
    iu_rv_iu6_t0_i1_itag <= frn_fdis_iu6_i1_itag
    iu_rv_iu6_t0_i1_rte_lq <= frn_fdis_iu6_i1_rte_lq
    iu_rv_iu6_t0_i1_rte_sq <= frn_fdis_iu6_i1_rte_sq
    iu_rv_iu6_t0_i1_rte_fx0 <= ((frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0])) & frn_fdis_iu6_i1_rte_fx0)
    iu_rv_iu6_t0_i1_rte_fx1 <= ((frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0]))) & frn_fdis_iu6_i1_rte_fx1)
    iu_rv_iu6_t0_i1_rte_axu0 <= frn_fdis_iu6_i1_rte_axu0
    iu_rv_iu6_t0_i1_rte_axu1 <= frn_fdis_iu6_i1_rte_axu1
    iu_rv_iu6_t0_i1_ucode <= frn_fdis_iu6_i1_ucode
    iu_rv_iu6_t0_i1_ucode_cnt <= frn_fdis_iu6_i1_ucode_cnt
    iu_rv_iu6_t0_i1_fuse_nop <= frn_fdis_iu6_i1_fuse_nop
    iu_rv_iu6_t0_i1_valop <= frn_fdis_iu6_i1_valop
    iu_rv_iu6_t0_i1_ord <= frn_fdis_iu6_i1_ord
    iu_rv_iu6_t0_i1_cord <= frn_fdis_iu6_i1_cord
    iu_rv_iu6_t0_i1_error <= frn_fdis_iu6_i1_error
    iu_rv_iu6_t0_i1_btb_entry <= frn_fdis_iu6_i1_btb_entry
    iu_rv_iu6_t0_i1_btb_hist <= frn_fdis_iu6_i1_btb_hist
    iu_rv_iu6_t0_i1_bta_val <= frn_fdis_iu6_i1_bta_val
    iu_rv_iu6_t0_i1_fusion <= frn_fdis_iu6_i1_fusion
    iu_rv_iu6_t0_i1_spec <= frn_fdis_iu6_i1_spec
    iu_rv_iu6_t0_i1_type_fp <= frn_fdis_iu6_i1_type_fp
    iu_rv_iu6_t0_i1_type_ap <= frn_fdis_iu6_i1_type_ap
    iu_rv_iu6_t0_i1_type_spv <= frn_fdis_iu6_i1_type_spv
    iu_rv_iu6_t0_i1_type_st <= frn_fdis_iu6_i1_type_st
    iu_rv_iu6_t0_i1_async_block <= frn_fdis_iu6_i1_async_block
    iu_rv_iu6_t0_i1_np1_flush <= frn_fdis_iu6_i1_np1_flush
    iu_rv_iu6_t0_i1_isram <= frn_fdis_iu6_i1_isram
    iu_rv_iu6_t0_i1_isload <= frn_fdis_iu6_i1_isload
    iu_rv_iu6_t0_i1_isstore <= frn_fdis_iu6_i1_isstore
    iu_rv_iu6_t0_i1_instr <= frn_fdis_iu6_i1_instr
    iu_rv_iu6_t0_i1_ifar <= frn_fdis_iu6_i1_ifar
    iu_rv_iu6_t0_i1_bta <= frn_fdis_iu6_i1_bta
    iu_rv_iu6_t0_i1_br_pred <= frn_fdis_iu6_i1_br_pred
    iu_rv_iu6_t0_i1_bh_update <= frn_fdis_iu6_i1_bh_update
    iu_rv_iu6_t0_i1_bh0_hist <= frn_fdis_iu6_i1_bh0_hist
    iu_rv_iu6_t0_i1_bh1_hist <= frn_fdis_iu6_i1_bh1_hist
    iu_rv_iu6_t0_i1_bh2_hist <= frn_fdis_iu6_i1_bh2_hist
    iu_rv_iu6_t0_i1_gshare <= frn_fdis_iu6_i1_gshare
    iu_rv_iu6_t0_i1_ls_ptr <= frn_fdis_iu6_i1_ls_ptr
    iu_rv_iu6_t0_i1_match <= frn_fdis_iu6_i1_match
    iu_rv_iu6_t0_i1_ilat <= frn_fdis_iu6_i1_ilat
    iu_rv_iu6_t0_i1_t1_v <= frn_fdis_iu6_i1_t1_v
    iu_rv_iu6_t0_i1_t1_t <= frn_fdis_iu6_i1_t1_t
    iu_rv_iu6_t0_i1_t1_a <= frn_fdis_iu6_i1_t1_a
    iu_rv_iu6_t0_i1_t1_p <= frn_fdis_iu6_i1_t1_p
    iu_rv_iu6_t0_i1_t2_v <= frn_fdis_iu6_i1_t2_v
    iu_rv_iu6_t0_i1_t2_a <= frn_fdis_iu6_i1_t2_a
    iu_rv_iu6_t0_i1_t2_p <= frn_fdis_iu6_i1_t2_p
    iu_rv_iu6_t0_i1_t2_t <= frn_fdis_iu6_i1_t2_t
    iu_rv_iu6_t0_i1_t3_v <= frn_fdis_iu6_i1_t3_v
    iu_rv_iu6_t0_i1_t3_a <= frn_fdis_iu6_i1_t3_a
    iu_rv_iu6_t0_i1_t3_p <= frn_fdis_iu6_i1_t3_p
    iu_rv_iu6_t0_i1_t3_t <= frn_fdis_iu6_i1_t3_t
    iu_rv_iu6_t0_i1_s1_v <= frn_fdis_iu6_i1_s1_v
    iu_rv_iu6_t0_i1_s1_a <= frn_fdis_iu6_i1_s1_a
    iu_rv_iu6_t0_i1_s1_p <= frn_fdis_iu6_i1_s1_p
    iu_rv_iu6_t0_i1_s1_itag <= frn_fdis_iu6_i1_s1_itag
    iu_rv_iu6_t0_i1_s1_t <= frn_fdis_iu6_i1_s1_t
    iu_rv_iu6_t0_i1_s1_dep_hit <= frn_fdis_iu6_i1_s1_dep_hit
    iu_rv_iu6_t0_i1_s2_v <= frn_fdis_iu6_i1_s2_v
    iu_rv_iu6_t0_i1_s2_a <= frn_fdis_iu6_i1_s2_a
    iu_rv_iu6_t0_i1_s2_p <= frn_fdis_iu6_i1_s2_p
    iu_rv_iu6_t0_i1_s2_itag <= frn_fdis_iu6_i1_s2_itag
    iu_rv_iu6_t0_i1_s2_t <= frn_fdis_iu6_i1_s2_t
    iu_rv_iu6_t0_i1_s2_dep_hit <= frn_fdis_iu6_i1_s2_dep_hit
    iu_rv_iu6_t0_i1_s3_v <= frn_fdis_iu6_i1_s3_v
    iu_rv_iu6_t0_i1_s3_a <= frn_fdis_iu6_i1_s3_a
    iu_rv_iu6_t0_i1_s3_p <= frn_fdis_iu6_i1_s3_p
    iu_rv_iu6_t0_i1_s3_itag <= frn_fdis_iu6_i1_s3_itag
    iu_rv_iu6_t0_i1_s3_t <= frn_fdis_iu6_i1_s3_t
    iu_rv_iu6_t0_i1_s3_dep_hit <= frn_fdis_iu6_i1_s3_dep_hit
    perf_iu6_stall_d <= (frn_fdis_iu6_i0_vld & (~send_instructions))
    perf_iu6_fx0_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~fx0_credit_ok) | (~fx0_local_credit_ok)))
    perf_iu6_fx1_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~fx1_credit_ok) | (~fx1_local_credit_ok)))
    perf_iu6_lq_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~lq_cmdq_credit_ok) | (~lq_cmdq_local_credit_ok)))
    perf_iu6_sq_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~sq_cmdq_credit_ok) | (~sq_cmdq_local_credit_ok)))
    perf_iu6_axu0_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~fu0_credit_ok) | (~fu0_local_credit_ok)))
    perf_iu6_axu1_credit_stall_d <= (frn_fdis_iu6_i0_vld & ((~fu1_credit_ok) | (~fu1_local_credit_ok)))
    iu_pc_fx0_credit_ok_d <= (fx0_credit_ok & fx0_local_credit_ok)
    iu_pc_fx1_credit_ok_d <= (fx1_credit_ok & fx1_local_credit_ok)
    iu_pc_lq_credit_ok_d <= (lq_cmdq_credit_ok & lq_cmdq_local_credit_ok)
    iu_pc_sq_credit_ok_d <= (sq_cmdq_credit_ok & sq_cmdq_local_credit_ok)
    iu_pc_axu0_credit_ok_d <= (fu0_credit_ok & fu0_local_credit_ok)
    iu_pc_axu1_credit_ok_d <= (fu1_credit_ok & fu1_local_credit_ok)
    perf_iu6_stall <= perf_iu6_stall_l2
    perf_iu6_dispatch_fx0 <= perf_iu6_dispatch_fx0_l2[1]
    perf_iu6_dispatch_fx1 <= perf_iu6_dispatch_fx1_l2[1]
    perf_iu6_dispatch_lq <= perf_iu6_dispatch_lq_l2[1]
    perf_iu6_dispatch_axu0 <= perf_iu6_dispatch_axu0_l2[1]
    perf_iu6_dispatch_axu1 <= perf_iu6_dispatch_axu1_l2[1]
    perf_iu6_fx0_credit_stall <= perf_iu6_fx0_credit_stall_l2
    perf_iu6_fx1_credit_stall <= perf_iu6_fx1_credit_stall_l2
    perf_iu6_lq_credit_stall <= perf_iu6_lq_credit_stall_l2
    perf_iu6_sq_credit_stall <= perf_iu6_sq_credit_stall_l2
    perf_iu6_axu0_credit_stall <= perf_iu6_axu0_credit_stall_l2
    perf_iu6_axu1_credit_stall <= perf_iu6_axu1_credit_stall_l2
    iu_pc_fx0_credit_ok <= iu_pc_fx0_credit_ok_l2
    iu_pc_fx1_credit_ok <= iu_pc_fx1_credit_ok_l2
    iu_pc_axu0_credit_ok <= iu_pc_axu0_credit_ok_l2
    iu_pc_axu1_credit_ok <= iu_pc_axu1_credit_ok_l2
    iu_pc_lq_credit_ok <= iu_pc_lq_credit_ok_l2
    iu_pc_sq_credit_ok <= iu_pc_sq_credit_ok_l2
    _siv_171 = cat(
      xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout,
      xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout,
      xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout,
      xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout,
      xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout, fx0_total_credit_cnt_latch_scout,
      fx1_total_credit_cnt_latch_scout, lq_cmdq_total_cnt_latch_scout, sq_cmdq_total_cnt_latch_scout,
      fu0_total_credit_cnt_latch_scout, fu1_total_credit_cnt_latch_scout, cp_flush_latch_scout,
      xu_iu_run_thread_latch_scout, iu_xu_credits_returned_latch_scout,
      dual_issue_use_fx0_latch_scout, last_thread_latch_scout, mm_hold_req_latch_scout,
      mm_hold_done_latch_scout, mm_bus_snoop_hold_req_latch_scout, mm_bus_snoop_hold_done_latch_scout,
      hold_instructions_latch_scout, hold_req_latch_scout, hold_done_latch_scout,
      ivax_hold_req_latch_scout, mm_iu_flush_req_latch_scout, mm_iu_hold_done_latch_scout,
      mm_iu_bus_snoop_hold_req_latch_scout, mm_iu_bus_snoop_hold_done_latch_scout,
      in_ucode_latch_scout, in_fusion_latch_scout, total_pri_mask_latch_scout,
      high_pri_mask_latch_scout, med_pri_mask_latch_scout, low_pri_mask_latch_scout,
      low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout,
      low_pri_counts_thread_latches_0_low_pri_max_latch_scout, perf_iu6_stall_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout,
      perf_iu6_fx0_credit_stall_latch_scout, perf_iu6_fx1_credit_stall_latch_scout,
      perf_iu6_lq_credit_stall_latch_scout, perf_iu6_sq_credit_stall_latch_scout,
      perf_iu6_axu0_credit_stall_latch_scout, perf_iu6_axu1_credit_stall_latch_scout,
      iu_pc_fx0_credit_ok_latch_scout, iu_pc_fx1_credit_ok_latch_scout,
      iu_pc_lq_credit_ok_latch_scout, iu_pc_sq_credit_ok_latch_scout,
      iu_pc_axu0_credit_ok_latch_scout, iu_pc_axu1_credit_ok_latch_scout
    )
    siv <= cat(_siv_171, scan_in)
    scan_out <= xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout[4]
    fx0_send_cnt_zero <= fx0_send_cnt_t0_zero_y
    fx0_send_cnt_t0_zero_a <= (frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1]))
    fx0_send_cnt_t0_zero_b <= (frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0]))
    fx0_send_cnt_one <= fx0_send_cnt_t0_one_y
    fx0_send_cnt_t0_one_a <= (frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1]))
    fx0_send_cnt_t0_one_b <= (frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0]))
    fx1_send_cnt_zero <= fx1_send_cnt_t0_zero_y
    fx1_send_cnt_t0_zero_a <= (frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1])))
    fx1_send_cnt_t0_zero_b <= (frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0])))
    fx1_send_cnt_one <= fx1_send_cnt_t0_one_y
    fx1_send_cnt_t0_one_a <= (frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1])))
    fx1_send_cnt_t0_one_b <= (frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0])))
    fu0_send_cnt_zero <= fu0_send_cnt_t0_zero_y
    fu0_send_cnt_t0_zero_a <= fu0_send_cnt[1]
    fu0_send_cnt_t0_zero_b <= fu0_send_cnt[0]
    fu0_send_cnt_one <= fu0_send_cnt_t0_one_y
    fu0_send_cnt_t0_one_a <= fu0_send_cnt[1]
    fu0_send_cnt_t0_one_b <= fu0_send_cnt[0]
    fu1_send_cnt_zero <= fu1_send_cnt_t0_zero_y
    fu1_send_cnt_t0_zero_a <= fu1_send_cnt[1]
    fu1_send_cnt_t0_zero_b <= fu1_send_cnt[0]
    fu1_send_cnt_one <= fu1_send_cnt_t0_one_y
    fu1_send_cnt_t0_one_a <= fu1_send_cnt[1]
    fu1_send_cnt_t0_one_b <= fu1_send_cnt[0]
    lq_cmdq_send_cnt_zero <= lq_cmdq_send_cnt_t0_zero_y
    lq_cmdq_send_cnt_t0_zero_a <= lq_cmdq_send_cnt[1]
    lq_cmdq_send_cnt_t0_zero_b <= lq_cmdq_send_cnt[0]
    lq_cmdq_send_cnt_one <= lq_cmdq_send_cnt_t0_one_y
    lq_cmdq_send_cnt_t0_one_a <= lq_cmdq_send_cnt[1]
    lq_cmdq_send_cnt_t0_one_b <= lq_cmdq_send_cnt[0]
    sq_cmdq_send_cnt_zero <= sq_cmdq_send_cnt_t0_zero_y
    sq_cmdq_send_cnt_t0_zero_a <= sq_cmdq_send_cnt[1]
    sq_cmdq_send_cnt_t0_zero_b <= sq_cmdq_send_cnt[0]
    sq_cmdq_send_cnt_one <= sq_cmdq_send_cnt_t0_one_y
    sq_cmdq_send_cnt_t0_one_a <= sq_cmdq_send_cnt[1]
    sq_cmdq_send_cnt_t0_one_b <= sq_cmdq_send_cnt[0]
    xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout[4]
    )
    fx0_high_credit_cnt_l2 <= xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_dout
    xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout[4]
    )
    fx1_high_credit_cnt_l2 <= xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_dout
    xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout[4]
    )
    lq_cmdq_high_credit_cnt_l2 <= xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_dout
    xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout[4]
    )
    sq_cmdq_high_credit_cnt_l2 <= xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_dout
    xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout[4]
    )
    fu0_high_credit_cnt_l2 <= xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_dout
    xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout[4]
    )
    fu1_high_credit_cnt_l2 <= xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_dout
    xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout[4]
    )
    fx0_med_credit_cnt_l2 <= xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_dout
    xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout[4]
    )
    fx1_med_credit_cnt_l2 <= xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_dout
    xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout[4]
    )
    lq_cmdq_med_credit_cnt_l2 <= xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_dout
    xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout[4]
    )
    sq_cmdq_med_credit_cnt_l2 <= xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_dout
    xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout[3..0],
      xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout[4]
    )
    fu0_med_credit_cnt_l2 <= xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_dout
    xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scin <= cat(
      xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout[3..0],
      fx0_total_credit_cnt_latch_scout[4]
    )
    fu1_med_credit_cnt_l2 <= xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_dout
    fx0_total_credit_cnt_latch_scin <= cat(fx0_total_credit_cnt_latch_scout[3..0], fx1_total_credit_cnt_latch_scout[4])
    fx1_total_credit_cnt_latch_scin <= cat(fx1_total_credit_cnt_latch_scout[3..0], lq_cmdq_total_cnt_latch_scout[4])
    lq_cmdq_total_cnt_latch_scin <= cat(lq_cmdq_total_cnt_latch_scout[3..0], sq_cmdq_total_cnt_latch_scout[4])
    sq_cmdq_total_cnt_latch_scin <= cat(sq_cmdq_total_cnt_latch_scout[3..0], fu0_total_credit_cnt_latch_scout[4])
    fu0_total_credit_cnt_latch_scin <= cat(fu0_total_credit_cnt_latch_scout[3..0], fu1_total_credit_cnt_latch_scout[4])
    fu1_total_credit_cnt_latch_scin <= cat(fu1_total_credit_cnt_latch_scout[3..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= xu_iu_run_thread_latch_scout
    xu_iu_run_thread_latch_scin <= iu_xu_credits_returned_latch_scout
    iu_xu_credits_returned_latch_scin <= dual_issue_use_fx0_latch_scout[1]
    dual_issue_use_fx0_latch_scin <= cat(dual_issue_use_fx0_latch_scout[0], last_thread_latch_scout)
    last_thread_latch_scin <= mm_hold_req_latch_scout
    mm_hold_req_latch_scin <= mm_hold_done_latch_scout
    mm_hold_done_latch_scin <= mm_bus_snoop_hold_req_latch_scout
    mm_bus_snoop_hold_req_latch_scin <= mm_bus_snoop_hold_done_latch_scout
    mm_bus_snoop_hold_done_latch_scin <= hold_instructions_latch_scout
    hold_instructions_latch_scin <= hold_req_latch_scout
    hold_req_latch_scin <= hold_done_latch_scout
    ivax_hold_req_latch_scin <= mm_iu_flush_req_latch_scout
    hold_done_latch_scin <= ivax_hold_req_latch_scout
    mm_iu_flush_req_latch_scin <= mm_iu_hold_done_latch_scout
    mm_iu_hold_done_latch_scin <= mm_iu_bus_snoop_hold_req_latch_scout
    mm_iu_bus_snoop_hold_req_latch_scin <= mm_iu_bus_snoop_hold_done_latch_scout
    mm_iu_bus_snoop_hold_done_latch_scin <= in_ucode_latch_scout
    in_ucode_latch_scin <= in_fusion_latch_scout
    in_fusion_latch_scin <= total_pri_mask_latch_scout
    total_pri_mask_latch_scin <= high_pri_mask_latch_scout
    high_pri_mask_latch_scin <= med_pri_mask_latch_scout
    med_pri_mask_latch_scin <= low_pri_mask_latch_scout
    low_pri_mask_latch_scin <= low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout[7]
    low_pri_counts_thread_latches_0_low_pri_cnt_latch_scin <= cat(
      low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout[6..0],
      low_pri_counts_thread_latches_0_low_pri_max_latch_scout[5]
    )
    low_pri_cnt_l2 <= low_pri_counts_thread_latches_0_low_pri_cnt_latch_dout
    low_pri_counts_thread_latches_0_low_pri_max_latch_scin <= cat(low_pri_counts_thread_latches_0_low_pri_max_latch_scout[4..0], perf_iu6_stall_latch_scout)
    low_pri_max_l2 <= low_pri_counts_thread_latches_0_low_pri_max_latch_dout
    perf_iu6_stall_latch_scin <= perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout[1]
    perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scin <= cat(
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout[0],
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout[1]
    )
    perf_iu6_dispatch_fx0_l2 <= perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_dout
    perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scin <= cat(
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout[0],
      perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout[1]
    )
    perf_iu6_dispatch_fx1_l2 <= perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_dout
    perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scin <= cat(
      perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout[0],
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout[1]
    )
    perf_iu6_dispatch_lq_l2 <= perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_dout
    perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scin <= cat(
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout[0],
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout[1]
    )
    perf_iu6_dispatch_axu0_l2 <= perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_dout
    perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scin <= cat(
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout[0],
      perf_iu6_fx0_credit_stall_latch_scout
    )
    perf_iu6_dispatch_axu1_l2 <= perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_dout
    perf_iu6_fx0_credit_stall_latch_scin <= perf_iu6_fx1_credit_stall_latch_scout
    perf_iu6_fx1_credit_stall_latch_scin <= perf_iu6_lq_credit_stall_latch_scout
    perf_iu6_lq_credit_stall_latch_scin <= perf_iu6_sq_credit_stall_latch_scout
    perf_iu6_sq_credit_stall_latch_scin <= perf_iu6_axu0_credit_stall_latch_scout
    perf_iu6_axu0_credit_stall_latch_scin <= perf_iu6_axu1_credit_stall_latch_scout
    perf_iu6_axu1_credit_stall_latch_scin <= iu_pc_fx0_credit_ok_latch_scout
    iu_pc_fx0_credit_ok_latch_scin <= iu_pc_fx1_credit_ok_latch_scout
    iu_pc_fx1_credit_ok_latch_scin <= iu_pc_lq_credit_ok_latch_scout
    iu_pc_lq_credit_ok_latch_scin <= iu_pc_sq_credit_ok_latch_scout
    iu_pc_sq_credit_ok_latch_scin <= iu_pc_axu0_credit_ok_latch_scout
    iu_pc_axu0_credit_ok_latch_scin <= iu_pc_axu1_credit_ok_latch_scout
    iu_pc_axu1_credit_ok_latch_scin <= scan_in
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_func_slp_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_func_slp_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[2]
    fx0_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _fx0_high_credit_cnt_d_59)
    fx0_credit_cnt_minus_1 <= cat(fx0_credit_cnt_minus_1_1_1, lit(0, width: 1))
    fx0_credit_cnt_minus_2_1_1 <= _fx0_high_credit_cnt_d_55
    fx0_credit_cnt_minus_2 <= cat(fx0_credit_cnt_minus_2_1_1, lit(0, width: 1))
    fx0_credit_cnt_plus_1_1_1 <= _fx0_high_credit_cnt_d_60
    fx0_credit_cnt_plus_1 <= cat(fx0_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _fx0_credit_cnt_zero_1_1_172 = mux(((send_instructions == lit(1, width: 1)) & _fx0_high_credit_cnt_d_59), lit(0, width: 1), (~_fx0_high_credit_cnt_d_60))
    fx0_credit_cnt_zero_1_1 <= mux(_fx0_high_credit_cnt_d_55, lit(0, width: 1), _fx0_credit_cnt_zero_1_1_172)
    fx0_credit_cnt_zero <= cat(fx0_credit_cnt_zero_1_1, lit(1, width: 1))
    fx1_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _fx1_high_credit_cnt_d_69)
    fx1_credit_cnt_minus_1 <= cat(fx1_credit_cnt_minus_1_1_1, lit(0, width: 1))
    fx1_credit_cnt_minus_2_1_1 <= _fx1_high_credit_cnt_d_65
    fx1_credit_cnt_minus_2 <= cat(fx1_credit_cnt_minus_2_1_1, lit(0, width: 1))
    fx1_credit_cnt_plus_1_1_1 <= _fx1_high_credit_cnt_d_70
    fx1_credit_cnt_plus_1 <= cat(fx1_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _fx1_credit_cnt_zero_1_1_173 = mux(((send_instructions == lit(1, width: 1)) & _fx1_high_credit_cnt_d_69), lit(0, width: 1), (~_fx1_high_credit_cnt_d_70))
    fx1_credit_cnt_zero_1_1 <= mux(_fx1_high_credit_cnt_d_65, lit(0, width: 1), _fx1_credit_cnt_zero_1_1_173)
    fx1_credit_cnt_zero <= cat(fx1_credit_cnt_zero_1_1, lit(1, width: 1))
    lq_cmdq_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _lq_cmdq_high_credit_cnt_d_77)
    lq_cmdq_credit_cnt_minus_1 <= cat(lq_cmdq_credit_cnt_minus_1_1_1, lit(0, width: 1))
    lq_cmdq_credit_cnt_minus_2_1_1 <= _lq_cmdq_high_credit_cnt_d_75
    lq_cmdq_credit_cnt_minus_2 <= cat(lq_cmdq_credit_cnt_minus_2_1_1, lit(0, width: 1))
    lq_cmdq_credit_cnt_plus_1_1_1 <= _lq_cmdq_high_credit_cnt_d_78
    lq_cmdq_credit_cnt_plus_1 <= cat(lq_cmdq_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _lq_cmdq_credit_cnt_zero_1_1_174 = mux(((send_instructions == lit(1, width: 1)) & _lq_cmdq_high_credit_cnt_d_77), lit(0, width: 1), (~_lq_cmdq_high_credit_cnt_d_78))
    lq_cmdq_credit_cnt_zero_1_1 <= mux(_lq_cmdq_high_credit_cnt_d_75, lit(0, width: 1), _lq_cmdq_credit_cnt_zero_1_1_174)
    lq_cmdq_credit_cnt_zero <= cat(lq_cmdq_credit_cnt_zero_1_1, lit(1, width: 1))
    sq_cmdq_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _sq_cmdq_high_credit_cnt_d_85)
    sq_cmdq_credit_cnt_minus_1 <= cat(sq_cmdq_credit_cnt_minus_1_1_1, lit(0, width: 1))
    sq_cmdq_credit_cnt_minus_2_1_1 <= _sq_cmdq_high_credit_cnt_d_83
    sq_cmdq_credit_cnt_minus_2 <= cat(sq_cmdq_credit_cnt_minus_2_1_1, lit(0, width: 1))
    sq_cmdq_credit_cnt_plus_1_1_1 <= _sq_cmdq_high_credit_cnt_d_86
    sq_cmdq_credit_cnt_plus_1 <= cat(sq_cmdq_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _sq_cmdq_credit_cnt_zero_1_1_175 = mux(((send_instructions == lit(1, width: 1)) & _sq_cmdq_high_credit_cnt_d_85), lit(0, width: 1), (~_sq_cmdq_high_credit_cnt_d_86))
    sq_cmdq_credit_cnt_zero_1_1 <= mux(_sq_cmdq_high_credit_cnt_d_83, lit(0, width: 1), _sq_cmdq_credit_cnt_zero_1_1_175)
    sq_cmdq_credit_cnt_zero <= cat(sq_cmdq_credit_cnt_zero_1_1, lit(1, width: 1))
    fu0_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _fu0_high_credit_cnt_d_93)
    fu0_credit_cnt_minus_1 <= cat(fu0_credit_cnt_minus_1_1_1, lit(0, width: 1))
    fu0_credit_cnt_minus_2_1_1 <= _fu0_high_credit_cnt_d_91
    fu0_credit_cnt_minus_2 <= cat(fu0_credit_cnt_minus_2_1_1, lit(0, width: 1))
    fu0_credit_cnt_plus_1_1_1 <= _fu0_high_credit_cnt_d_94
    fu0_credit_cnt_plus_1 <= cat(fu0_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _fu0_credit_cnt_zero_1_1_176 = mux(((send_instructions == lit(1, width: 1)) & _fu0_high_credit_cnt_d_93), lit(0, width: 1), (~_fu0_high_credit_cnt_d_94))
    fu0_credit_cnt_zero_1_1 <= mux(_fu0_high_credit_cnt_d_91, lit(0, width: 1), _fu0_credit_cnt_zero_1_1_176)
    fu0_credit_cnt_zero <= cat(fu0_credit_cnt_zero_1_1, lit(1, width: 1))
    fu1_credit_cnt_minus_1_1_1 <= ((send_instructions == lit(1, width: 1)) & _fu1_high_credit_cnt_d_101)
    fu1_credit_cnt_minus_1 <= cat(fu1_credit_cnt_minus_1_1_1, lit(0, width: 1))
    fu1_credit_cnt_minus_2_1_1 <= _fu1_high_credit_cnt_d_99
    fu1_credit_cnt_minus_2 <= cat(fu1_credit_cnt_minus_2_1_1, lit(0, width: 1))
    fu1_credit_cnt_plus_1_1_1 <= _fu1_high_credit_cnt_d_102
    fu1_credit_cnt_plus_1 <= cat(fu1_credit_cnt_plus_1_1_1, lit(0, width: 1))
    _fu1_credit_cnt_zero_1_1_177 = mux(((send_instructions == lit(1, width: 1)) & _fu1_high_credit_cnt_d_101), lit(0, width: 1), (~_fu1_high_credit_cnt_d_102))
    fu1_credit_cnt_zero_1_1 <= mux(_fu1_high_credit_cnt_d_99, lit(0, width: 1), _fu1_credit_cnt_zero_1_1_177)
    fu1_credit_cnt_zero <= cat(fu1_credit_cnt_zero_1_1, lit(1, width: 1))
    _perf_iu6_dispatch_fx0_d_0_0_178 = (iu_rv_iu6_i0_vld_int & (frn_fdis_iu6_i0_rte_fx0 & ((~frn_fdis_iu6_i0_rte_fx1) | dual_issue_use_fx0_l2[1])))
    _perf_iu6_dispatch_fx0_d_0_0_179 = (iu_rv_iu6_i1_vld_int & (frn_fdis_iu6_i1_rte_fx0 & ((~frn_fdis_iu6_i1_rte_fx1) | dual_issue_use_fx0_l2[0])))
    _perf_iu6_dispatch_fx0_d_0_0_180 = ((~(_perf_iu6_dispatch_fx0_d_0_0_178 & frn_fdis_iu6_i0_rte_fx0)) & (~(_perf_iu6_dispatch_fx0_d_0_0_179 & frn_fdis_iu6_i1_rte_fx0)))
    _perf_iu6_dispatch_fx0_d_0_0_181 = ((~(_perf_iu6_dispatch_fx0_d_0_0_178 & frn_fdis_iu6_i0_rte_fx0)) & (_perf_iu6_dispatch_fx0_d_0_0_179 & frn_fdis_iu6_i1_rte_fx0))
    _perf_iu6_dispatch_fx0_d_0_0_182 = ((_perf_iu6_dispatch_fx0_d_0_0_180 & perf_iu6_dispatch_fx0_l2[0]) | (_perf_iu6_dispatch_fx0_d_0_0_181 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_fx0_d_0_0_183 = ((_perf_iu6_dispatch_fx0_d_0_0_178 & frn_fdis_iu6_i0_rte_fx0) & (~(_perf_iu6_dispatch_fx0_d_0_0_179 & frn_fdis_iu6_i1_rte_fx0)))
    _perf_iu6_dispatch_fx0_d_0_0_184 = (_perf_iu6_dispatch_fx0_d_0_0_182 | (_perf_iu6_dispatch_fx0_d_0_0_183 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_fx0_d_0_0_185 = ((_perf_iu6_dispatch_fx0_d_0_0_178 & frn_fdis_iu6_i0_rte_fx0) & (_perf_iu6_dispatch_fx0_d_0_0_179 & frn_fdis_iu6_i1_rte_fx0))
    perf_iu6_dispatch_fx0_d_0_0 <= (_perf_iu6_dispatch_fx0_d_0_0_184 | (_perf_iu6_dispatch_fx0_d_0_0_185 & perf_iu6_dispatch_fx0_l2[0]))
    _perf_iu6_dispatch_fx0_d_1_1_186 = (((_perf_iu6_dispatch_fx0_d_0_0_179 & frn_fdis_iu6_i1_rte_fx0) & perf_iu6_dispatch_fx0_l2[0]) | ((_perf_iu6_dispatch_fx0_d_0_0_178 & frn_fdis_iu6_i0_rte_fx0) & perf_iu6_dispatch_fx0_l2[0]))
    perf_iu6_dispatch_fx0_d_1_1 <= (_perf_iu6_dispatch_fx0_d_1_1_186 | _perf_iu6_dispatch_fx0_d_0_0_185)
    perf_iu6_dispatch_fx0_d <= cat(perf_iu6_dispatch_fx0_d_1_1, perf_iu6_dispatch_fx0_d_0_0)
    _perf_iu6_dispatch_fx1_d_0_0_187 = (iu_rv_iu6_i0_vld_int & (frn_fdis_iu6_i0_rte_fx1 & ((~frn_fdis_iu6_i0_rte_fx0) | (~dual_issue_use_fx0_l2[1]))))
    _perf_iu6_dispatch_fx1_d_0_0_188 = (iu_rv_iu6_i1_vld_int & (frn_fdis_iu6_i1_rte_fx1 & ((~frn_fdis_iu6_i1_rte_fx0) | (~dual_issue_use_fx0_l2[0]))))
    _perf_iu6_dispatch_fx1_d_0_0_189 = ((~(_perf_iu6_dispatch_fx1_d_0_0_187 & frn_fdis_iu6_i0_rte_fx1)) & (~(_perf_iu6_dispatch_fx1_d_0_0_188 & frn_fdis_iu6_i1_rte_fx1)))
    _perf_iu6_dispatch_fx1_d_0_0_190 = ((~(_perf_iu6_dispatch_fx1_d_0_0_187 & frn_fdis_iu6_i0_rte_fx1)) & (_perf_iu6_dispatch_fx1_d_0_0_188 & frn_fdis_iu6_i1_rte_fx1))
    _perf_iu6_dispatch_fx1_d_0_0_191 = ((_perf_iu6_dispatch_fx1_d_0_0_189 & perf_iu6_dispatch_fx1_l2[0]) | (_perf_iu6_dispatch_fx1_d_0_0_190 & (~perf_iu6_dispatch_fx1_l2[0])))
    _perf_iu6_dispatch_fx1_d_0_0_192 = ((_perf_iu6_dispatch_fx1_d_0_0_187 & frn_fdis_iu6_i0_rte_fx1) & (~(_perf_iu6_dispatch_fx1_d_0_0_188 & frn_fdis_iu6_i1_rte_fx1)))
    _perf_iu6_dispatch_fx1_d_0_0_193 = (_perf_iu6_dispatch_fx1_d_0_0_191 | (_perf_iu6_dispatch_fx1_d_0_0_192 & (~perf_iu6_dispatch_fx1_l2[0])))
    _perf_iu6_dispatch_fx1_d_0_0_194 = ((_perf_iu6_dispatch_fx1_d_0_0_187 & frn_fdis_iu6_i0_rte_fx1) & (_perf_iu6_dispatch_fx1_d_0_0_188 & frn_fdis_iu6_i1_rte_fx1))
    perf_iu6_dispatch_fx1_d_0_0 <= (_perf_iu6_dispatch_fx1_d_0_0_193 | (_perf_iu6_dispatch_fx1_d_0_0_194 & perf_iu6_dispatch_fx1_l2[0]))
    _perf_iu6_dispatch_fx1_d_1_1_195 = (((_perf_iu6_dispatch_fx1_d_0_0_188 & frn_fdis_iu6_i1_rte_fx1) & perf_iu6_dispatch_fx1_l2[0]) | ((_perf_iu6_dispatch_fx1_d_0_0_187 & frn_fdis_iu6_i0_rte_fx1) & perf_iu6_dispatch_fx1_l2[0]))
    perf_iu6_dispatch_fx1_d_1_1 <= (_perf_iu6_dispatch_fx1_d_1_1_195 | _perf_iu6_dispatch_fx1_d_0_0_194)
    perf_iu6_dispatch_fx1_d <= cat(perf_iu6_dispatch_fx1_d_1_1, perf_iu6_dispatch_fx1_d_0_0)
    _perf_iu6_dispatch_lq_d_0_0_196 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_lq)) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_lq)))
    _perf_iu6_dispatch_lq_d_0_0_197 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_lq)) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_lq))
    _perf_iu6_dispatch_lq_d_0_0_198 = ((_perf_iu6_dispatch_lq_d_0_0_196 & perf_iu6_dispatch_fx0_l2[0]) | (_perf_iu6_dispatch_lq_d_0_0_197 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_lq_d_0_0_199 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_lq) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_lq)))
    _perf_iu6_dispatch_lq_d_0_0_200 = (_perf_iu6_dispatch_lq_d_0_0_198 | (_perf_iu6_dispatch_lq_d_0_0_199 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_lq_d_0_0_201 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_lq) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_lq))
    perf_iu6_dispatch_lq_d_0_0 <= (_perf_iu6_dispatch_lq_d_0_0_200 | (_perf_iu6_dispatch_lq_d_0_0_201 & perf_iu6_dispatch_fx0_l2[0]))
    _perf_iu6_dispatch_lq_d_1_1_202 = (((iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_lq) & perf_iu6_dispatch_fx1_l2[0]) | ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_lq) & perf_iu6_dispatch_fx1_l2[0]))
    perf_iu6_dispatch_lq_d_1_1 <= (_perf_iu6_dispatch_lq_d_1_1_202 | _perf_iu6_dispatch_lq_d_0_0_201)
    perf_iu6_dispatch_lq_d <= cat(perf_iu6_dispatch_lq_d_1_1, perf_iu6_dispatch_lq_d_0_0)
    _perf_iu6_dispatch_axu0_d_0_0_203 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu0)) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu0)))
    _perf_iu6_dispatch_axu0_d_0_0_204 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu0)) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu0))
    _perf_iu6_dispatch_axu0_d_0_0_205 = ((_perf_iu6_dispatch_axu0_d_0_0_203 & perf_iu6_dispatch_fx0_l2[0]) | (_perf_iu6_dispatch_axu0_d_0_0_204 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_axu0_d_0_0_206 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu0) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu0)))
    _perf_iu6_dispatch_axu0_d_0_0_207 = (_perf_iu6_dispatch_axu0_d_0_0_205 | (_perf_iu6_dispatch_axu0_d_0_0_206 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_axu0_d_0_0_208 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu0) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu0))
    perf_iu6_dispatch_axu0_d_0_0 <= (_perf_iu6_dispatch_axu0_d_0_0_207 | (_perf_iu6_dispatch_axu0_d_0_0_208 & perf_iu6_dispatch_fx0_l2[0]))
    _perf_iu6_dispatch_axu0_d_1_1_209 = (((iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu0) & perf_iu6_dispatch_fx1_l2[0]) | ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu0) & perf_iu6_dispatch_fx1_l2[0]))
    perf_iu6_dispatch_axu0_d_1_1 <= (_perf_iu6_dispatch_axu0_d_1_1_209 | _perf_iu6_dispatch_axu0_d_0_0_208)
    perf_iu6_dispatch_axu0_d <= cat(perf_iu6_dispatch_axu0_d_1_1, perf_iu6_dispatch_axu0_d_0_0)
    _perf_iu6_dispatch_axu1_d_0_0_210 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu1)) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu1)))
    _perf_iu6_dispatch_axu1_d_0_0_211 = ((~(iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu1)) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu1))
    _perf_iu6_dispatch_axu1_d_0_0_212 = ((_perf_iu6_dispatch_axu1_d_0_0_210 & perf_iu6_dispatch_fx0_l2[0]) | (_perf_iu6_dispatch_axu1_d_0_0_211 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_axu1_d_0_0_213 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu1) & (~(iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu1)))
    _perf_iu6_dispatch_axu1_d_0_0_214 = (_perf_iu6_dispatch_axu1_d_0_0_212 | (_perf_iu6_dispatch_axu1_d_0_0_213 & (~perf_iu6_dispatch_fx0_l2[0])))
    _perf_iu6_dispatch_axu1_d_0_0_215 = ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu1) & (iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu1))
    perf_iu6_dispatch_axu1_d_0_0 <= (_perf_iu6_dispatch_axu1_d_0_0_214 | (_perf_iu6_dispatch_axu1_d_0_0_215 & perf_iu6_dispatch_fx0_l2[0]))
    _perf_iu6_dispatch_axu1_d_1_1_216 = (((iu_rv_iu6_i1_vld_int & frn_fdis_iu6_i1_rte_axu1) & perf_iu6_dispatch_fx1_l2[0]) | ((iu_rv_iu6_i0_vld_int & frn_fdis_iu6_i0_rte_axu1) & perf_iu6_dispatch_fx1_l2[0]))
    perf_iu6_dispatch_axu1_d_1_1 <= (_perf_iu6_dispatch_axu1_d_1_1_216 | _perf_iu6_dispatch_axu1_d_0_0_215)
    perf_iu6_dispatch_axu1_d <= cat(perf_iu6_dispatch_axu1_d_1_1, perf_iu6_dispatch_axu1_d_0_0)
    sov <= cat(
      xhdl7_thread_latches_0_fx0_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fx1_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_lq_cmdq_high_cnt_latch_scout,
      xhdl7_thread_latches_0_sq_cmdq_high_cnt_latch_scout,
      xhdl7_thread_latches_0_fu0_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fu1_high_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fx0_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fx1_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_lq_cmdq_med_cnt_latch_scout,
      xhdl7_thread_latches_0_sq_cmdq_med_cnt_latch_scout,
      xhdl7_thread_latches_0_fu0_med_credit_cnt_latch_scout,
      xhdl7_thread_latches_0_fu1_med_credit_cnt_latch_scout, fx0_total_credit_cnt_latch_scout,
      fx1_total_credit_cnt_latch_scout, lq_cmdq_total_cnt_latch_scout, sq_cmdq_total_cnt_latch_scout,
      fu0_total_credit_cnt_latch_scout, fu1_total_credit_cnt_latch_scout, cp_flush_latch_scout,
      xu_iu_run_thread_latch_scout, iu_xu_credits_returned_latch_scout,
      dual_issue_use_fx0_latch_scout, last_thread_latch_scout, mm_hold_req_latch_scout,
      mm_hold_done_latch_scout, mm_bus_snoop_hold_req_latch_scout, mm_bus_snoop_hold_done_latch_scout,
      hold_instructions_latch_scout, hold_req_latch_scout, hold_done_latch_scout,
      ivax_hold_req_latch_scout, mm_iu_flush_req_latch_scout, mm_iu_hold_done_latch_scout,
      mm_iu_bus_snoop_hold_req_latch_scout, mm_iu_bus_snoop_hold_done_latch_scout,
      in_ucode_latch_scout, in_fusion_latch_scout, total_pri_mask_latch_scout,
      high_pri_mask_latch_scout, med_pri_mask_latch_scout, low_pri_mask_latch_scout,
      low_pri_counts_thread_latches_0_low_pri_cnt_latch_scout,
      low_pri_counts_thread_latches_0_low_pri_max_latch_scout, perf_iu6_stall_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx0_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_fx1_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_lq_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu0_latch_scout,
      perf_counts_thread_latches_0_perf_iu6_dispatch_axu1_latch_scout,
      perf_iu6_fx0_credit_stall_latch_scout, perf_iu6_fx1_credit_stall_latch_scout,
      perf_iu6_lq_credit_stall_latch_scout, perf_iu6_sq_credit_stall_latch_scout,
      perf_iu6_axu0_credit_stall_latch_scout, perf_iu6_axu1_credit_stall_latch_scout,
      iu_pc_fx0_credit_ok_latch_scout, iu_pc_fx1_credit_ok_latch_scout,
      iu_pc_lq_credit_ok_latch_scout, iu_pc_sq_credit_ok_latch_scout,
      iu_pc_axu0_credit_ok_latch_scout, iu_pc_axu1_credit_ok_latch_scout
    )
  end
end

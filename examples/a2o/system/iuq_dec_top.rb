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
# //* NAME: iuq_dec_top.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_dec_top.v:42 (fixed configuration)
class IuqDecTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_dec_top"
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
  input :scan_in, width: 4
  output :scan_out, width: 4
  input :xu_iu_epcr_dgtmi
  input :xu_iu_msrp_uclep
  input :xu_iu_msr_pr
  input :xu_iu_msr_gs
  input :xu_iu_msr_ucle
  input :xu_iu_ccr2_ucode_dis
  input :spr_dec_mask, width: 32
  input :spr_dec_match, width: 32
  input :iu_au_config_iucr, width: 8
  input :mm_iu_tlbwe_binv
  input :cp_iu_iu4_flush
  input :uc_ib_iu3_flush_all
  input :br_iu_redirect
  input :ib_id_iu4_0_valid
  input :ib_id_iu4_0_ifar, width: 20
  input :ib_id_iu4_0_bta, width: 20
  input :ib_id_iu4_0_instr, width: 70
  input :ib_id_iu4_0_ucode, width: 3
  input :ib_id_iu4_0_ucode_ext, width: 4
  input :ib_id_iu4_0_isram
  input :ib_id_iu4_0_fuse_data, width: 32
  input :ib_id_iu4_0_fuse_val
  input :ib_id_iu4_1_valid
  input :ib_id_iu4_1_ifar, width: 20
  input :ib_id_iu4_1_bta, width: 20
  input :ib_id_iu4_1_instr, width: 70
  input :ib_id_iu4_1_ucode, width: 3
  input :ib_id_iu4_1_ucode_ext, width: 4
  input :ib_id_iu4_1_isram
  input :ib_id_iu4_1_fuse_data, width: 32
  input :ib_id_iu4_1_fuse_val
  output :id_ib_iu4_stall
  output :fdec_frn_iu5_i0_vld
  output :fdec_frn_iu5_i0_ucode, width: 3
  output :fdec_frn_iu5_i0_2ucode
  output :fdec_frn_iu5_i0_fuse_nop
  output :fdec_frn_iu5_i0_rte_lq
  output :fdec_frn_iu5_i0_rte_sq
  output :fdec_frn_iu5_i0_rte_fx0
  output :fdec_frn_iu5_i0_rte_fx1
  output :fdec_frn_iu5_i0_rte_axu0
  output :fdec_frn_iu5_i0_rte_axu1
  output :fdec_frn_iu5_i0_valop
  output :fdec_frn_iu5_i0_ord
  output :fdec_frn_iu5_i0_cord
  output :fdec_frn_iu5_i0_error, width: 3
  output :fdec_frn_iu5_i0_fusion, width: 20
  output :fdec_frn_iu5_i0_spec
  output :fdec_frn_iu5_i0_type_fp
  output :fdec_frn_iu5_i0_type_ap
  output :fdec_frn_iu5_i0_type_spv
  output :fdec_frn_iu5_i0_type_st
  output :fdec_frn_iu5_i0_async_block
  output :fdec_frn_iu5_i0_np1_flush
  output :fdec_frn_iu5_i0_core_block
  output :fdec_frn_iu5_i0_isram
  output :fdec_frn_iu5_i0_isload
  output :fdec_frn_iu5_i0_isstore
  output :fdec_frn_iu5_i0_instr, width: 32
  output :fdec_frn_iu5_i0_ifar, width: 20
  output :fdec_frn_iu5_i0_bta, width: 20
  output :fdec_frn_iu5_i0_ilat, width: 4
  output :fdec_frn_iu5_i0_t1_v
  output :fdec_frn_iu5_i0_t1_t, width: 3
  output :fdec_frn_iu5_i0_t1_a, width: 6
  output :fdec_frn_iu5_i0_t2_v
  output :fdec_frn_iu5_i0_t2_a, width: 6
  output :fdec_frn_iu5_i0_t2_t, width: 3
  output :fdec_frn_iu5_i0_t3_v
  output :fdec_frn_iu5_i0_t3_a, width: 6
  output :fdec_frn_iu5_i0_t3_t, width: 3
  output :fdec_frn_iu5_i0_s1_v
  output :fdec_frn_iu5_i0_s1_a, width: 6
  output :fdec_frn_iu5_i0_s1_t, width: 3
  output :fdec_frn_iu5_i0_s2_v
  output :fdec_frn_iu5_i0_s2_a, width: 6
  output :fdec_frn_iu5_i0_s2_t, width: 3
  output :fdec_frn_iu5_i0_s3_v
  output :fdec_frn_iu5_i0_s3_a, width: 6
  output :fdec_frn_iu5_i0_s3_t, width: 3
  output :fdec_frn_iu5_i0_br_pred
  output :fdec_frn_iu5_i0_bh_update
  output :fdec_frn_iu5_i0_bh0_hist, width: 2
  output :fdec_frn_iu5_i0_bh1_hist, width: 2
  output :fdec_frn_iu5_i0_bh2_hist, width: 2
  output :fdec_frn_iu5_i0_gshare, width: 18
  output :fdec_frn_iu5_i0_ls_ptr, width: 3
  output :fdec_frn_iu5_i0_match
  output :fdec_frn_iu5_i0_btb_entry
  output :fdec_frn_iu5_i0_btb_hist, width: 2
  output :fdec_frn_iu5_i0_bta_val
  output :fdec_frn_iu5_i1_vld
  output :fdec_frn_iu5_i1_ucode, width: 3
  output :fdec_frn_iu5_i1_fuse_nop
  output :fdec_frn_iu5_i1_rte_lq
  output :fdec_frn_iu5_i1_rte_sq
  output :fdec_frn_iu5_i1_rte_fx0
  output :fdec_frn_iu5_i1_rte_fx1
  output :fdec_frn_iu5_i1_rte_axu0
  output :fdec_frn_iu5_i1_rte_axu1
  output :fdec_frn_iu5_i1_valop
  output :fdec_frn_iu5_i1_ord
  output :fdec_frn_iu5_i1_cord
  output :fdec_frn_iu5_i1_error, width: 3
  output :fdec_frn_iu5_i1_fusion, width: 20
  output :fdec_frn_iu5_i1_spec
  output :fdec_frn_iu5_i1_type_fp
  output :fdec_frn_iu5_i1_type_ap
  output :fdec_frn_iu5_i1_type_spv
  output :fdec_frn_iu5_i1_type_st
  output :fdec_frn_iu5_i1_async_block
  output :fdec_frn_iu5_i1_np1_flush
  output :fdec_frn_iu5_i1_core_block
  output :fdec_frn_iu5_i1_isram
  output :fdec_frn_iu5_i1_isload
  output :fdec_frn_iu5_i1_isstore
  output :fdec_frn_iu5_i1_instr, width: 32
  output :fdec_frn_iu5_i1_ifar, width: 20
  output :fdec_frn_iu5_i1_bta, width: 20
  output :fdec_frn_iu5_i1_ilat, width: 4
  output :fdec_frn_iu5_i1_t1_v
  output :fdec_frn_iu5_i1_t1_t, width: 3
  output :fdec_frn_iu5_i1_t1_a, width: 6
  output :fdec_frn_iu5_i1_t2_v
  output :fdec_frn_iu5_i1_t2_a, width: 6
  output :fdec_frn_iu5_i1_t2_t, width: 3
  output :fdec_frn_iu5_i1_t3_v
  output :fdec_frn_iu5_i1_t3_a, width: 6
  output :fdec_frn_iu5_i1_t3_t, width: 3
  output :fdec_frn_iu5_i1_s1_v
  output :fdec_frn_iu5_i1_s1_a, width: 6
  output :fdec_frn_iu5_i1_s1_t, width: 3
  output :fdec_frn_iu5_i1_s2_v
  output :fdec_frn_iu5_i1_s2_a, width: 6
  output :fdec_frn_iu5_i1_s2_t, width: 3
  output :fdec_frn_iu5_i1_s3_v
  output :fdec_frn_iu5_i1_s3_a, width: 6
  output :fdec_frn_iu5_i1_s3_t, width: 3
  output :fdec_frn_iu5_i1_br_pred
  output :fdec_frn_iu5_i1_bh_update
  output :fdec_frn_iu5_i1_bh0_hist, width: 2
  output :fdec_frn_iu5_i1_bh1_hist, width: 2
  output :fdec_frn_iu5_i1_bh2_hist, width: 2
  output :fdec_frn_iu5_i1_gshare, width: 18
  output :fdec_frn_iu5_i1_ls_ptr, width: 3
  output :fdec_frn_iu5_i1_match
  output :fdec_frn_iu5_i1_btb_entry
  output :fdec_frn_iu5_i1_btb_hist, width: 2
  output :fdec_frn_iu5_i1_bta_val
  input :frn_fdec_iu5_stall

  wire :au_iu_iu4_i0_i_dec_b
  wire :au_iu_iu4_i0_ucode, width: 3
  wire :au_iu_iu4_i0_t1_v
  wire :au_iu_iu4_i0_t1_t, width: 3
  wire :au_iu_iu4_i0_t1_a, width: 6
  wire :au_iu_iu4_i0_t2_v
  wire :au_iu_iu4_i0_t2_a, width: 6
  wire :au_iu_iu4_i0_t2_t, width: 3
  wire :au_iu_iu4_i0_t3_v
  wire :au_iu_iu4_i0_t3_a, width: 6
  wire :au_iu_iu4_i0_t3_t, width: 3
  wire :au_iu_iu4_i0_s1_v
  wire :au_iu_iu4_i0_s1_a, width: 6
  wire :au_iu_iu4_i0_s1_t, width: 3
  wire :au_iu_iu4_i0_s2_v
  wire :au_iu_iu4_i0_s2_a, width: 6
  wire :au_iu_iu4_i0_s2_t, width: 3
  wire :au_iu_iu4_i0_s3_v
  wire :au_iu_iu4_i0_s3_a, width: 6
  wire :au_iu_iu4_i0_s3_t, width: 3
  wire :au_iu_iu4_i0_ilat, width: 3
  wire :au_iu_iu4_i0_ord
  wire :au_iu_iu4_i0_cord
  wire :au_iu_iu4_i0_spec
  wire :au_iu_iu4_i0_type_fp
  wire :au_iu_iu4_i0_type_ap
  wire :au_iu_iu4_i0_type_spv
  wire :au_iu_iu4_i0_type_st
  wire :au_iu_iu4_i0_async_block
  wire :au_iu_iu4_i0_isload
  wire :au_iu_iu4_i0_isstore
  wire :au_iu_iu4_i0_rte_lq
  wire :au_iu_iu4_i0_rte_sq
  wire :au_iu_iu4_i0_rte_axu0
  wire :au_iu_iu4_i0_rte_axu1
  wire :au_iu_iu4_i0_no_ram
  wire :au_iu_iu4_i1_i_dec_b
  wire :au_iu_iu4_i1_ucode, width: 3
  wire :au_iu_iu4_i1_t1_v
  wire :au_iu_iu4_i1_t1_t, width: 3
  wire :au_iu_iu4_i1_t1_a, width: 6
  wire :au_iu_iu4_i1_t2_v
  wire :au_iu_iu4_i1_t2_a, width: 6
  wire :au_iu_iu4_i1_t2_t, width: 3
  wire :au_iu_iu4_i1_t3_v
  wire :au_iu_iu4_i1_t3_a, width: 6
  wire :au_iu_iu4_i1_t3_t, width: 3
  wire :au_iu_iu4_i1_s1_v
  wire :au_iu_iu4_i1_s1_a, width: 6
  wire :au_iu_iu4_i1_s1_t, width: 3
  wire :au_iu_iu4_i1_s2_v
  wire :au_iu_iu4_i1_s2_a, width: 6
  wire :au_iu_iu4_i1_s2_t, width: 3
  wire :au_iu_iu4_i1_s3_v
  wire :au_iu_iu4_i1_s3_a, width: 6
  wire :au_iu_iu4_i1_s3_t, width: 3
  wire :au_iu_iu4_i1_ilat, width: 3
  wire :au_iu_iu4_i1_ord
  wire :au_iu_iu4_i1_cord
  wire :au_iu_iu4_i1_spec
  wire :au_iu_iu4_i1_type_fp
  wire :au_iu_iu4_i1_type_ap
  wire :au_iu_iu4_i1_type_spv
  wire :au_iu_iu4_i1_type_st
  wire :au_iu_iu4_i1_async_block
  wire :au_iu_iu4_i1_isload
  wire :au_iu_iu4_i1_isstore
  wire :au_iu_iu4_i1_rte_lq
  wire :au_iu_iu4_i1_rte_sq
  wire :au_iu_iu4_i1_rte_axu0
  wire :au_iu_iu4_i1_rte_axu1
  wire :au_iu_iu4_i1_no_ram
  wire :fdec_frn_iu5_i0_vld_int
  wire :iu5_stall
  wire :fx_dec0_scan_in
  wire :fx_dec0_scan_out
  wire :fx_dec1_scan_in
  wire :fx_dec1_scan_out
  wire :axu_dec0_i_dec_si
  wire :axu_dec0_i_dec_so
  wire :axu_dec0_iu_au_iu4_instr, width: 32
  wire :axu_dec0_iu_au_iu4_2ucode
  wire :axu_dec0_iu_au_ucode_restart
  wire :axu_dec1_i_dec_si
  wire :axu_dec1_i_dec_so
  wire :axu_dec1_iu_au_iu4_instr, width: 32
  wire :axu_dec1_iu_au_iu4_2ucode
  wire :axu_dec1_iu_au_ucode_restart

  instance :fx_dec0, IuqIdec
  port :vdd => [:fx_dec0, :vdd]
  port :gnd => [:fx_dec0, :gnd]
  port :clk => [:fx_dec0, :clk]
  port :rst => [:fx_dec0, :rst]
  port :pc_iu_sg_2 => [:fx_dec0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:fx_dec0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:fx_dec0, :clkoff_b]
  port :act_dis => [:fx_dec0, :act_dis]
  port :tc_ac_ccflush_dc => [:fx_dec0, :tc_ac_ccflush_dc]
  port :d_mode => [:fx_dec0, :d_mode]
  port :delay_lclkr => [:fx_dec0, :delay_lclkr]
  port :mpw1_b => [:fx_dec0, :mpw1_b]
  port :mpw2_b => [:fx_dec0, :mpw2_b]
  port :fx_dec0_scan_in => [:fx_dec0, :scan_in]
  port [:fx_dec0, :scan_out] => :fx_dec0_scan_out
  port :xu_iu_epcr_dgtmi => [:fx_dec0, :xu_iu_epcr_dgtmi]
  port :xu_iu_msrp_uclep => [:fx_dec0, :xu_iu_msrp_uclep]
  port :xu_iu_msr_pr => [:fx_dec0, :xu_iu_msr_pr]
  port :xu_iu_msr_gs => [:fx_dec0, :xu_iu_msr_gs]
  port :xu_iu_msr_ucle => [:fx_dec0, :xu_iu_msr_ucle]
  port :xu_iu_ccr2_ucode_dis => [:fx_dec0, :xu_iu_ccr2_ucode_dis]
  port :mm_iu_tlbwe_binv => [:fx_dec0, :mm_iu_tlbwe_binv]
  port :spr_dec_mask => [:fx_dec0, :spr_dec_mask]
  port :spr_dec_match => [:fx_dec0, :spr_dec_match]
  port :cp_iu_iu4_flush => [:fx_dec0, :cp_iu_iu4_flush]
  port :uc_ib_iu3_flush_all => [:fx_dec0, :uc_ib_iu3_flush_all]
  port :br_iu_redirect => [:fx_dec0, :br_iu_redirect]
  port :ib_id_iu4_0_valid => [:fx_dec0, :ib_id_iu4_valid]
  port :ib_id_iu4_0_ifar => [:fx_dec0, :ib_id_iu4_ifar]
  port :ib_id_iu4_0_bta => [:fx_dec0, :ib_id_iu4_bta]
  port :ib_id_iu4_0_instr => [:fx_dec0, :ib_id_iu4_instr]
  port :ib_id_iu4_0_ucode => [:fx_dec0, :ib_id_iu4_ucode]
  port :ib_id_iu4_0_ucode_ext => [:fx_dec0, :ib_id_iu4_ucode_ext]
  port :ib_id_iu4_0_isram => [:fx_dec0, :ib_id_iu4_isram]
  port :ib_id_iu4_0_fuse_val => [:fx_dec0, :ib_id_iu4_fuse_val]
  port :ib_id_iu4_0_fuse_data => [:fx_dec0, :ib_id_iu4_fuse_data]
  port :au_iu_iu4_i0_i_dec_b => [:fx_dec0, :au_iu_iu4_i_dec_b]
  port :au_iu_iu4_i0_ucode => [:fx_dec0, :au_iu_iu4_ucode]
  port :au_iu_iu4_i0_t1_v => [:fx_dec0, :au_iu_iu4_t1_v]
  port :au_iu_iu4_i0_t1_t => [:fx_dec0, :au_iu_iu4_t1_t]
  port :au_iu_iu4_i0_t1_a => [:fx_dec0, :au_iu_iu4_t1_a]
  port :au_iu_iu4_i0_t2_v => [:fx_dec0, :au_iu_iu4_t2_v]
  port :au_iu_iu4_i0_t2_a => [:fx_dec0, :au_iu_iu4_t2_a]
  port :au_iu_iu4_i0_t2_t => [:fx_dec0, :au_iu_iu4_t2_t]
  port :au_iu_iu4_i0_t3_v => [:fx_dec0, :au_iu_iu4_t3_v]
  port :au_iu_iu4_i0_t3_a => [:fx_dec0, :au_iu_iu4_t3_a]
  port :au_iu_iu4_i0_t3_t => [:fx_dec0, :au_iu_iu4_t3_t]
  port :au_iu_iu4_i0_s1_v => [:fx_dec0, :au_iu_iu4_s1_v]
  port :au_iu_iu4_i0_s1_a => [:fx_dec0, :au_iu_iu4_s1_a]
  port :au_iu_iu4_i0_s1_t => [:fx_dec0, :au_iu_iu4_s1_t]
  port :au_iu_iu4_i0_s2_v => [:fx_dec0, :au_iu_iu4_s2_v]
  port :au_iu_iu4_i0_s2_a => [:fx_dec0, :au_iu_iu4_s2_a]
  port :au_iu_iu4_i0_s2_t => [:fx_dec0, :au_iu_iu4_s2_t]
  port :au_iu_iu4_i0_s3_v => [:fx_dec0, :au_iu_iu4_s3_v]
  port :au_iu_iu4_i0_s3_a => [:fx_dec0, :au_iu_iu4_s3_a]
  port :au_iu_iu4_i0_s3_t => [:fx_dec0, :au_iu_iu4_s3_t]
  port :au_iu_iu4_i0_ilat => [:fx_dec0, :au_iu_iu4_ilat]
  port :au_iu_iu4_i0_ord => [:fx_dec0, :au_iu_iu4_ord]
  port :au_iu_iu4_i0_cord => [:fx_dec0, :au_iu_iu4_cord]
  port :au_iu_iu4_i0_spec => [:fx_dec0, :au_iu_iu4_spec]
  port :au_iu_iu4_i0_type_fp => [:fx_dec0, :au_iu_iu4_type_fp]
  port :au_iu_iu4_i0_type_ap => [:fx_dec0, :au_iu_iu4_type_ap]
  port :au_iu_iu4_i0_type_spv => [:fx_dec0, :au_iu_iu4_type_spv]
  port :au_iu_iu4_i0_type_st => [:fx_dec0, :au_iu_iu4_type_st]
  port :au_iu_iu4_i0_async_block => [:fx_dec0, :au_iu_iu4_async_block]
  port :au_iu_iu4_i0_isload => [:fx_dec0, :au_iu_iu4_isload]
  port :au_iu_iu4_i0_isstore => [:fx_dec0, :au_iu_iu4_isstore]
  port :au_iu_iu4_i0_rte_lq => [:fx_dec0, :au_iu_iu4_rte_lq]
  port :au_iu_iu4_i0_rte_sq => [:fx_dec0, :au_iu_iu4_rte_sq]
  port :au_iu_iu4_i0_rte_axu0 => [:fx_dec0, :au_iu_iu4_rte_axu0]
  port :au_iu_iu4_i0_rte_axu1 => [:fx_dec0, :au_iu_iu4_rte_axu1]
  port :au_iu_iu4_i0_no_ram => [:fx_dec0, :au_iu_iu4_no_ram]
  port [:fx_dec0, :fdec_frn_iu5_ix_vld] => :fdec_frn_iu5_i0_vld_int
  port [:fx_dec0, :fdec_frn_iu5_ix_ucode] => :fdec_frn_iu5_i0_ucode
  port [:fx_dec0, :fdec_frn_iu5_ix_2ucode] => :fdec_frn_iu5_i0_2ucode
  port [:fx_dec0, :fdec_frn_iu5_ix_fuse_nop] => :fdec_frn_iu5_i0_fuse_nop
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_lq] => :fdec_frn_iu5_i0_rte_lq
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_sq] => :fdec_frn_iu5_i0_rte_sq
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_fx0] => :fdec_frn_iu5_i0_rte_fx0
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_fx1] => :fdec_frn_iu5_i0_rte_fx1
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_axu0] => :fdec_frn_iu5_i0_rte_axu0
  port [:fx_dec0, :fdec_frn_iu5_ix_rte_axu1] => :fdec_frn_iu5_i0_rte_axu1
  port [:fx_dec0, :fdec_frn_iu5_ix_valop] => :fdec_frn_iu5_i0_valop
  port [:fx_dec0, :fdec_frn_iu5_ix_ord] => :fdec_frn_iu5_i0_ord
  port [:fx_dec0, :fdec_frn_iu5_ix_cord] => :fdec_frn_iu5_i0_cord
  port [:fx_dec0, :fdec_frn_iu5_ix_error] => :fdec_frn_iu5_i0_error
  port [:fx_dec0, :fdec_frn_iu5_ix_fusion] => :fdec_frn_iu5_i0_fusion
  port [:fx_dec0, :fdec_frn_iu5_ix_spec] => :fdec_frn_iu5_i0_spec
  port [:fx_dec0, :fdec_frn_iu5_ix_type_fp] => :fdec_frn_iu5_i0_type_fp
  port [:fx_dec0, :fdec_frn_iu5_ix_type_ap] => :fdec_frn_iu5_i0_type_ap
  port [:fx_dec0, :fdec_frn_iu5_ix_type_spv] => :fdec_frn_iu5_i0_type_spv
  port [:fx_dec0, :fdec_frn_iu5_ix_type_st] => :fdec_frn_iu5_i0_type_st
  port [:fx_dec0, :fdec_frn_iu5_ix_async_block] => :fdec_frn_iu5_i0_async_block
  port [:fx_dec0, :fdec_frn_iu5_ix_np1_flush] => :fdec_frn_iu5_i0_np1_flush
  port [:fx_dec0, :fdec_frn_iu5_ix_core_block] => :fdec_frn_iu5_i0_core_block
  port [:fx_dec0, :fdec_frn_iu5_ix_isram] => :fdec_frn_iu5_i0_isram
  port [:fx_dec0, :fdec_frn_iu5_ix_isload] => :fdec_frn_iu5_i0_isload
  port [:fx_dec0, :fdec_frn_iu5_ix_isstore] => :fdec_frn_iu5_i0_isstore
  port [:fx_dec0, :fdec_frn_iu5_ix_instr] => :fdec_frn_iu5_i0_instr
  port [:fx_dec0, :fdec_frn_iu5_ix_ifar] => :fdec_frn_iu5_i0_ifar
  port [:fx_dec0, :fdec_frn_iu5_ix_bta] => :fdec_frn_iu5_i0_bta
  port [:fx_dec0, :fdec_frn_iu5_ix_ilat] => :fdec_frn_iu5_i0_ilat
  port [:fx_dec0, :fdec_frn_iu5_ix_t1_v] => :fdec_frn_iu5_i0_t1_v
  port [:fx_dec0, :fdec_frn_iu5_ix_t1_t] => :fdec_frn_iu5_i0_t1_t
  port [:fx_dec0, :fdec_frn_iu5_ix_t1_a] => :fdec_frn_iu5_i0_t1_a
  port [:fx_dec0, :fdec_frn_iu5_ix_t2_v] => :fdec_frn_iu5_i0_t2_v
  port [:fx_dec0, :fdec_frn_iu5_ix_t2_a] => :fdec_frn_iu5_i0_t2_a
  port [:fx_dec0, :fdec_frn_iu5_ix_t2_t] => :fdec_frn_iu5_i0_t2_t
  port [:fx_dec0, :fdec_frn_iu5_ix_t3_v] => :fdec_frn_iu5_i0_t3_v
  port [:fx_dec0, :fdec_frn_iu5_ix_t3_a] => :fdec_frn_iu5_i0_t3_a
  port [:fx_dec0, :fdec_frn_iu5_ix_t3_t] => :fdec_frn_iu5_i0_t3_t
  port [:fx_dec0, :fdec_frn_iu5_ix_s1_v] => :fdec_frn_iu5_i0_s1_v
  port [:fx_dec0, :fdec_frn_iu5_ix_s1_a] => :fdec_frn_iu5_i0_s1_a
  port [:fx_dec0, :fdec_frn_iu5_ix_s1_t] => :fdec_frn_iu5_i0_s1_t
  port [:fx_dec0, :fdec_frn_iu5_ix_s2_v] => :fdec_frn_iu5_i0_s2_v
  port [:fx_dec0, :fdec_frn_iu5_ix_s2_a] => :fdec_frn_iu5_i0_s2_a
  port [:fx_dec0, :fdec_frn_iu5_ix_s2_t] => :fdec_frn_iu5_i0_s2_t
  port [:fx_dec0, :fdec_frn_iu5_ix_s3_v] => :fdec_frn_iu5_i0_s3_v
  port [:fx_dec0, :fdec_frn_iu5_ix_s3_a] => :fdec_frn_iu5_i0_s3_a
  port [:fx_dec0, :fdec_frn_iu5_ix_s3_t] => :fdec_frn_iu5_i0_s3_t
  port [:fx_dec0, :fdec_frn_iu5_ix_br_pred] => :fdec_frn_iu5_i0_br_pred
  port [:fx_dec0, :fdec_frn_iu5_ix_bh_update] => :fdec_frn_iu5_i0_bh_update
  port [:fx_dec0, :fdec_frn_iu5_ix_bh0_hist] => :fdec_frn_iu5_i0_bh0_hist
  port [:fx_dec0, :fdec_frn_iu5_ix_bh1_hist] => :fdec_frn_iu5_i0_bh1_hist
  port [:fx_dec0, :fdec_frn_iu5_ix_bh2_hist] => :fdec_frn_iu5_i0_bh2_hist
  port [:fx_dec0, :fdec_frn_iu5_ix_gshare] => :fdec_frn_iu5_i0_gshare
  port [:fx_dec0, :fdec_frn_iu5_ix_ls_ptr] => :fdec_frn_iu5_i0_ls_ptr
  port [:fx_dec0, :fdec_frn_iu5_ix_match] => :fdec_frn_iu5_i0_match
  port [:fx_dec0, :fdec_frn_iu5_ix_btb_entry] => :fdec_frn_iu5_i0_btb_entry
  port [:fx_dec0, :fdec_frn_iu5_ix_btb_hist] => :fdec_frn_iu5_i0_btb_hist
  port [:fx_dec0, :fdec_frn_iu5_ix_bta_val] => :fdec_frn_iu5_i0_bta_val
  port :iu5_stall => [:fx_dec0, :frn_fdec_iu5_stall]

  instance :fx_dec1, IuqIdec
  port :vdd => [:fx_dec1, :vdd]
  port :gnd => [:fx_dec1, :gnd]
  port :clk => [:fx_dec1, :clk]
  port :rst => [:fx_dec1, :rst]
  port :pc_iu_sg_2 => [:fx_dec1, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:fx_dec1, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:fx_dec1, :clkoff_b]
  port :act_dis => [:fx_dec1, :act_dis]
  port :tc_ac_ccflush_dc => [:fx_dec1, :tc_ac_ccflush_dc]
  port :d_mode => [:fx_dec1, :d_mode]
  port :delay_lclkr => [:fx_dec1, :delay_lclkr]
  port :mpw1_b => [:fx_dec1, :mpw1_b]
  port :mpw2_b => [:fx_dec1, :mpw2_b]
  port :fx_dec1_scan_in => [:fx_dec1, :scan_in]
  port [:fx_dec1, :scan_out] => :fx_dec1_scan_out
  port :xu_iu_epcr_dgtmi => [:fx_dec1, :xu_iu_epcr_dgtmi]
  port :xu_iu_msrp_uclep => [:fx_dec1, :xu_iu_msrp_uclep]
  port :xu_iu_msr_pr => [:fx_dec1, :xu_iu_msr_pr]
  port :xu_iu_msr_gs => [:fx_dec1, :xu_iu_msr_gs]
  port :xu_iu_msr_ucle => [:fx_dec1, :xu_iu_msr_ucle]
  port :xu_iu_ccr2_ucode_dis => [:fx_dec1, :xu_iu_ccr2_ucode_dis]
  port :mm_iu_tlbwe_binv => [:fx_dec1, :mm_iu_tlbwe_binv]
  port :spr_dec_mask => [:fx_dec1, :spr_dec_mask]
  port :spr_dec_match => [:fx_dec1, :spr_dec_match]
  port :cp_iu_iu4_flush => [:fx_dec1, :cp_iu_iu4_flush]
  port :uc_ib_iu3_flush_all => [:fx_dec1, :uc_ib_iu3_flush_all]
  port :br_iu_redirect => [:fx_dec1, :br_iu_redirect]
  port :ib_id_iu4_1_valid => [:fx_dec1, :ib_id_iu4_valid]
  port :ib_id_iu4_1_ifar => [:fx_dec1, :ib_id_iu4_ifar]
  port :ib_id_iu4_1_bta => [:fx_dec1, :ib_id_iu4_bta]
  port :ib_id_iu4_1_instr => [:fx_dec1, :ib_id_iu4_instr]
  port :ib_id_iu4_1_ucode => [:fx_dec1, :ib_id_iu4_ucode]
  port :ib_id_iu4_1_ucode_ext => [:fx_dec1, :ib_id_iu4_ucode_ext]
  port :ib_id_iu4_1_isram => [:fx_dec1, :ib_id_iu4_isram]
  port :ib_id_iu4_1_fuse_val => [:fx_dec1, :ib_id_iu4_fuse_val]
  port :ib_id_iu4_1_fuse_data => [:fx_dec1, :ib_id_iu4_fuse_data]
  port :au_iu_iu4_i1_i_dec_b => [:fx_dec1, :au_iu_iu4_i_dec_b]
  port :au_iu_iu4_i1_ucode => [:fx_dec1, :au_iu_iu4_ucode]
  port :au_iu_iu4_i1_t1_v => [:fx_dec1, :au_iu_iu4_t1_v]
  port :au_iu_iu4_i1_t1_t => [:fx_dec1, :au_iu_iu4_t1_t]
  port :au_iu_iu4_i1_t1_a => [:fx_dec1, :au_iu_iu4_t1_a]
  port :au_iu_iu4_i1_t2_v => [:fx_dec1, :au_iu_iu4_t2_v]
  port :au_iu_iu4_i1_t2_a => [:fx_dec1, :au_iu_iu4_t2_a]
  port :au_iu_iu4_i1_t2_t => [:fx_dec1, :au_iu_iu4_t2_t]
  port :au_iu_iu4_i1_t3_v => [:fx_dec1, :au_iu_iu4_t3_v]
  port :au_iu_iu4_i1_t3_a => [:fx_dec1, :au_iu_iu4_t3_a]
  port :au_iu_iu4_i1_t3_t => [:fx_dec1, :au_iu_iu4_t3_t]
  port :au_iu_iu4_i1_s1_v => [:fx_dec1, :au_iu_iu4_s1_v]
  port :au_iu_iu4_i1_s1_a => [:fx_dec1, :au_iu_iu4_s1_a]
  port :au_iu_iu4_i1_s1_t => [:fx_dec1, :au_iu_iu4_s1_t]
  port :au_iu_iu4_i1_s2_v => [:fx_dec1, :au_iu_iu4_s2_v]
  port :au_iu_iu4_i1_s2_a => [:fx_dec1, :au_iu_iu4_s2_a]
  port :au_iu_iu4_i1_s2_t => [:fx_dec1, :au_iu_iu4_s2_t]
  port :au_iu_iu4_i1_s3_v => [:fx_dec1, :au_iu_iu4_s3_v]
  port :au_iu_iu4_i1_s3_a => [:fx_dec1, :au_iu_iu4_s3_a]
  port :au_iu_iu4_i1_s3_t => [:fx_dec1, :au_iu_iu4_s3_t]
  port :au_iu_iu4_i1_ilat => [:fx_dec1, :au_iu_iu4_ilat]
  port :au_iu_iu4_i1_ord => [:fx_dec1, :au_iu_iu4_ord]
  port :au_iu_iu4_i1_cord => [:fx_dec1, :au_iu_iu4_cord]
  port :au_iu_iu4_i1_spec => [:fx_dec1, :au_iu_iu4_spec]
  port :au_iu_iu4_i1_type_fp => [:fx_dec1, :au_iu_iu4_type_fp]
  port :au_iu_iu4_i1_type_ap => [:fx_dec1, :au_iu_iu4_type_ap]
  port :au_iu_iu4_i1_type_spv => [:fx_dec1, :au_iu_iu4_type_spv]
  port :au_iu_iu4_i1_type_st => [:fx_dec1, :au_iu_iu4_type_st]
  port :au_iu_iu4_i1_async_block => [:fx_dec1, :au_iu_iu4_async_block]
  port :au_iu_iu4_i1_isload => [:fx_dec1, :au_iu_iu4_isload]
  port :au_iu_iu4_i1_isstore => [:fx_dec1, :au_iu_iu4_isstore]
  port :au_iu_iu4_i1_rte_lq => [:fx_dec1, :au_iu_iu4_rte_lq]
  port :au_iu_iu4_i1_rte_sq => [:fx_dec1, :au_iu_iu4_rte_sq]
  port :au_iu_iu4_i1_rte_axu0 => [:fx_dec1, :au_iu_iu4_rte_axu0]
  port :au_iu_iu4_i1_rte_axu1 => [:fx_dec1, :au_iu_iu4_rte_axu1]
  port :au_iu_iu4_i1_no_ram => [:fx_dec1, :au_iu_iu4_no_ram]
  port [:fx_dec1, :fdec_frn_iu5_ix_vld] => :fdec_frn_iu5_i1_vld
  port [:fx_dec1, :fdec_frn_iu5_ix_ucode] => :fdec_frn_iu5_i1_ucode
  port [:fx_dec1, :fdec_frn_iu5_ix_fuse_nop] => :fdec_frn_iu5_i1_fuse_nop
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_lq] => :fdec_frn_iu5_i1_rte_lq
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_sq] => :fdec_frn_iu5_i1_rte_sq
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_fx0] => :fdec_frn_iu5_i1_rte_fx0
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_fx1] => :fdec_frn_iu5_i1_rte_fx1
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_axu0] => :fdec_frn_iu5_i1_rte_axu0
  port [:fx_dec1, :fdec_frn_iu5_ix_rte_axu1] => :fdec_frn_iu5_i1_rte_axu1
  port [:fx_dec1, :fdec_frn_iu5_ix_valop] => :fdec_frn_iu5_i1_valop
  port [:fx_dec1, :fdec_frn_iu5_ix_ord] => :fdec_frn_iu5_i1_ord
  port [:fx_dec1, :fdec_frn_iu5_ix_cord] => :fdec_frn_iu5_i1_cord
  port [:fx_dec1, :fdec_frn_iu5_ix_error] => :fdec_frn_iu5_i1_error
  port [:fx_dec1, :fdec_frn_iu5_ix_fusion] => :fdec_frn_iu5_i1_fusion
  port [:fx_dec1, :fdec_frn_iu5_ix_spec] => :fdec_frn_iu5_i1_spec
  port [:fx_dec1, :fdec_frn_iu5_ix_type_fp] => :fdec_frn_iu5_i1_type_fp
  port [:fx_dec1, :fdec_frn_iu5_ix_type_ap] => :fdec_frn_iu5_i1_type_ap
  port [:fx_dec1, :fdec_frn_iu5_ix_type_spv] => :fdec_frn_iu5_i1_type_spv
  port [:fx_dec1, :fdec_frn_iu5_ix_type_st] => :fdec_frn_iu5_i1_type_st
  port [:fx_dec1, :fdec_frn_iu5_ix_async_block] => :fdec_frn_iu5_i1_async_block
  port [:fx_dec1, :fdec_frn_iu5_ix_np1_flush] => :fdec_frn_iu5_i1_np1_flush
  port [:fx_dec1, :fdec_frn_iu5_ix_core_block] => :fdec_frn_iu5_i1_core_block
  port [:fx_dec1, :fdec_frn_iu5_ix_isram] => :fdec_frn_iu5_i1_isram
  port [:fx_dec1, :fdec_frn_iu5_ix_isload] => :fdec_frn_iu5_i1_isload
  port [:fx_dec1, :fdec_frn_iu5_ix_isstore] => :fdec_frn_iu5_i1_isstore
  port [:fx_dec1, :fdec_frn_iu5_ix_instr] => :fdec_frn_iu5_i1_instr
  port [:fx_dec1, :fdec_frn_iu5_ix_ifar] => :fdec_frn_iu5_i1_ifar
  port [:fx_dec1, :fdec_frn_iu5_ix_bta] => :fdec_frn_iu5_i1_bta
  port [:fx_dec1, :fdec_frn_iu5_ix_ilat] => :fdec_frn_iu5_i1_ilat
  port [:fx_dec1, :fdec_frn_iu5_ix_t1_v] => :fdec_frn_iu5_i1_t1_v
  port [:fx_dec1, :fdec_frn_iu5_ix_t1_t] => :fdec_frn_iu5_i1_t1_t
  port [:fx_dec1, :fdec_frn_iu5_ix_t1_a] => :fdec_frn_iu5_i1_t1_a
  port [:fx_dec1, :fdec_frn_iu5_ix_t2_v] => :fdec_frn_iu5_i1_t2_v
  port [:fx_dec1, :fdec_frn_iu5_ix_t2_a] => :fdec_frn_iu5_i1_t2_a
  port [:fx_dec1, :fdec_frn_iu5_ix_t2_t] => :fdec_frn_iu5_i1_t2_t
  port [:fx_dec1, :fdec_frn_iu5_ix_t3_v] => :fdec_frn_iu5_i1_t3_v
  port [:fx_dec1, :fdec_frn_iu5_ix_t3_a] => :fdec_frn_iu5_i1_t3_a
  port [:fx_dec1, :fdec_frn_iu5_ix_t3_t] => :fdec_frn_iu5_i1_t3_t
  port [:fx_dec1, :fdec_frn_iu5_ix_s1_v] => :fdec_frn_iu5_i1_s1_v
  port [:fx_dec1, :fdec_frn_iu5_ix_s1_a] => :fdec_frn_iu5_i1_s1_a
  port [:fx_dec1, :fdec_frn_iu5_ix_s1_t] => :fdec_frn_iu5_i1_s1_t
  port [:fx_dec1, :fdec_frn_iu5_ix_s2_v] => :fdec_frn_iu5_i1_s2_v
  port [:fx_dec1, :fdec_frn_iu5_ix_s2_a] => :fdec_frn_iu5_i1_s2_a
  port [:fx_dec1, :fdec_frn_iu5_ix_s2_t] => :fdec_frn_iu5_i1_s2_t
  port [:fx_dec1, :fdec_frn_iu5_ix_s3_v] => :fdec_frn_iu5_i1_s3_v
  port [:fx_dec1, :fdec_frn_iu5_ix_s3_a] => :fdec_frn_iu5_i1_s3_a
  port [:fx_dec1, :fdec_frn_iu5_ix_s3_t] => :fdec_frn_iu5_i1_s3_t
  port [:fx_dec1, :fdec_frn_iu5_ix_br_pred] => :fdec_frn_iu5_i1_br_pred
  port [:fx_dec1, :fdec_frn_iu5_ix_bh_update] => :fdec_frn_iu5_i1_bh_update
  port [:fx_dec1, :fdec_frn_iu5_ix_bh0_hist] => :fdec_frn_iu5_i1_bh0_hist
  port [:fx_dec1, :fdec_frn_iu5_ix_bh1_hist] => :fdec_frn_iu5_i1_bh1_hist
  port [:fx_dec1, :fdec_frn_iu5_ix_bh2_hist] => :fdec_frn_iu5_i1_bh2_hist
  port [:fx_dec1, :fdec_frn_iu5_ix_gshare] => :fdec_frn_iu5_i1_gshare
  port [:fx_dec1, :fdec_frn_iu5_ix_ls_ptr] => :fdec_frn_iu5_i1_ls_ptr
  port [:fx_dec1, :fdec_frn_iu5_ix_match] => :fdec_frn_iu5_i1_match
  port [:fx_dec1, :fdec_frn_iu5_ix_btb_entry] => :fdec_frn_iu5_i1_btb_entry
  port [:fx_dec1, :fdec_frn_iu5_ix_btb_hist] => :fdec_frn_iu5_i1_btb_hist
  port [:fx_dec1, :fdec_frn_iu5_ix_bta_val] => :fdec_frn_iu5_i1_bta_val
  port :iu5_stall => [:fx_dec1, :frn_fdec_iu5_stall]

  instance :axu_dec0, IuqAxuFuDec
  port :clk => [:axu_dec0, :clk]
  port :rst => [:axu_dec0, :rst]
  port :vdd => [:axu_dec0, :vdd]
  port :gnd => [:axu_dec0, :gnd]
  port :axu_dec0_i_dec_si => [:axu_dec0, :i_dec_si]
  port [:axu_dec0, :i_dec_so] => :axu_dec0_i_dec_so
  port :pc_iu_sg_2 => [:axu_dec0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:axu_dec0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:axu_dec0, :clkoff_b]
  port :act_dis => [:axu_dec0, :act_dis]
  port :tc_ac_ccflush_dc => [:axu_dec0, :tc_ac_ccflush_dc]
  port :d_mode => [:axu_dec0, :d_mode]
  port :delay_lclkr => [:axu_dec0, :delay_lclkr]
  port :mpw1_b => [:axu_dec0, :mpw1_b]
  port :mpw2_b => [:axu_dec0, :mpw2_b]
  port :ib_id_iu4_0_isram => [:axu_dec0, :iu_au_iu4_isram]
  port :ib_id_iu4_0_valid => [:axu_dec0, :iu_au_iu4_instr_v]
  port :axu_dec0_iu_au_iu4_instr => [:axu_dec0, :iu_au_iu4_instr]
  port :ib_id_iu4_0_ucode_ext => [:axu_dec0, :iu_au_iu4_ucode_ext]
  port :ib_id_iu4_0_ucode => [:axu_dec0, :iu_au_iu4_ucode]
  port :axu_dec0_iu_au_iu4_2ucode => [:axu_dec0, :iu_au_iu4_2ucode]
  port :axu_dec0_iu_au_ucode_restart => [:axu_dec0, :iu_au_ucode_restart]
  port :iu_au_config_iucr => [:axu_dec0, :iu_au_config_iucr]
  port [:axu_dec0, :au_iu_iu4_i_dec_b] => :au_iu_iu4_i0_i_dec_b
  port [:axu_dec0, :au_iu_iu4_ucode] => :au_iu_iu4_i0_ucode
  port [:axu_dec0, :au_iu_iu4_t1_v] => :au_iu_iu4_i0_t1_v
  port [:axu_dec0, :au_iu_iu4_t1_t] => :au_iu_iu4_i0_t1_t
  port [:axu_dec0, :au_iu_iu4_t1_a] => :au_iu_iu4_i0_t1_a
  port [:axu_dec0, :au_iu_iu4_t2_v] => :au_iu_iu4_i0_t2_v
  port [:axu_dec0, :au_iu_iu4_t2_a] => :au_iu_iu4_i0_t2_a
  port [:axu_dec0, :au_iu_iu4_t2_t] => :au_iu_iu4_i0_t2_t
  port [:axu_dec0, :au_iu_iu4_t3_v] => :au_iu_iu4_i0_t3_v
  port [:axu_dec0, :au_iu_iu4_t3_a] => :au_iu_iu4_i0_t3_a
  port [:axu_dec0, :au_iu_iu4_t3_t] => :au_iu_iu4_i0_t3_t
  port [:axu_dec0, :au_iu_iu4_s1_v] => :au_iu_iu4_i0_s1_v
  port [:axu_dec0, :au_iu_iu4_s1_a] => :au_iu_iu4_i0_s1_a
  port [:axu_dec0, :au_iu_iu4_s1_t] => :au_iu_iu4_i0_s1_t
  port [:axu_dec0, :au_iu_iu4_s2_v] => :au_iu_iu4_i0_s2_v
  port [:axu_dec0, :au_iu_iu4_s2_a] => :au_iu_iu4_i0_s2_a
  port [:axu_dec0, :au_iu_iu4_s2_t] => :au_iu_iu4_i0_s2_t
  port [:axu_dec0, :au_iu_iu4_s3_v] => :au_iu_iu4_i0_s3_v
  port [:axu_dec0, :au_iu_iu4_s3_a] => :au_iu_iu4_i0_s3_a
  port [:axu_dec0, :au_iu_iu4_s3_t] => :au_iu_iu4_i0_s3_t
  port [:axu_dec0, :au_iu_iu4_ilat] => :au_iu_iu4_i0_ilat
  port [:axu_dec0, :au_iu_iu4_ord] => :au_iu_iu4_i0_ord
  port [:axu_dec0, :au_iu_iu4_cord] => :au_iu_iu4_i0_cord
  port [:axu_dec0, :au_iu_iu4_spec] => :au_iu_iu4_i0_spec
  port [:axu_dec0, :au_iu_iu4_type_fp] => :au_iu_iu4_i0_type_fp
  port [:axu_dec0, :au_iu_iu4_type_ap] => :au_iu_iu4_i0_type_ap
  port [:axu_dec0, :au_iu_iu4_type_spv] => :au_iu_iu4_i0_type_spv
  port [:axu_dec0, :au_iu_iu4_type_st] => :au_iu_iu4_i0_type_st
  port [:axu_dec0, :au_iu_iu4_async_block] => :au_iu_iu4_i0_async_block
  port [:axu_dec0, :au_iu_iu4_isload] => :au_iu_iu4_i0_isload
  port [:axu_dec0, :au_iu_iu4_isstore] => :au_iu_iu4_i0_isstore
  port [:axu_dec0, :au_iu_iu4_rte_lq] => :au_iu_iu4_i0_rte_lq
  port [:axu_dec0, :au_iu_iu4_rte_sq] => :au_iu_iu4_i0_rte_sq
  port [:axu_dec0, :au_iu_iu4_rte_axu0] => :au_iu_iu4_i0_rte_axu0
  port [:axu_dec0, :au_iu_iu4_rte_axu1] => :au_iu_iu4_i0_rte_axu1
  port [:axu_dec0, :au_iu_iu4_no_ram] => :au_iu_iu4_i0_no_ram

  instance :axu_dec1, IuqAxuFuDec
  port :clk => [:axu_dec1, :clk]
  port :rst => [:axu_dec1, :rst]
  port :vdd => [:axu_dec1, :vdd]
  port :gnd => [:axu_dec1, :gnd]
  port :axu_dec1_i_dec_si => [:axu_dec1, :i_dec_si]
  port [:axu_dec1, :i_dec_so] => :axu_dec1_i_dec_so
  port :pc_iu_sg_2 => [:axu_dec1, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:axu_dec1, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:axu_dec1, :clkoff_b]
  port :act_dis => [:axu_dec1, :act_dis]
  port :tc_ac_ccflush_dc => [:axu_dec1, :tc_ac_ccflush_dc]
  port :d_mode => [:axu_dec1, :d_mode]
  port :delay_lclkr => [:axu_dec1, :delay_lclkr]
  port :mpw1_b => [:axu_dec1, :mpw1_b]
  port :mpw2_b => [:axu_dec1, :mpw2_b]
  port :ib_id_iu4_1_isram => [:axu_dec1, :iu_au_iu4_isram]
  port :ib_id_iu4_1_valid => [:axu_dec1, :iu_au_iu4_instr_v]
  port :axu_dec1_iu_au_iu4_instr => [:axu_dec1, :iu_au_iu4_instr]
  port :ib_id_iu4_1_ucode_ext => [:axu_dec1, :iu_au_iu4_ucode_ext]
  port :ib_id_iu4_1_ucode => [:axu_dec1, :iu_au_iu4_ucode]
  port :axu_dec1_iu_au_iu4_2ucode => [:axu_dec1, :iu_au_iu4_2ucode]
  port :axu_dec1_iu_au_ucode_restart => [:axu_dec1, :iu_au_ucode_restart]
  port :iu_au_config_iucr => [:axu_dec1, :iu_au_config_iucr]
  port [:axu_dec1, :au_iu_iu4_i_dec_b] => :au_iu_iu4_i1_i_dec_b
  port [:axu_dec1, :au_iu_iu4_ucode] => :au_iu_iu4_i1_ucode
  port [:axu_dec1, :au_iu_iu4_t1_v] => :au_iu_iu4_i1_t1_v
  port [:axu_dec1, :au_iu_iu4_t1_t] => :au_iu_iu4_i1_t1_t
  port [:axu_dec1, :au_iu_iu4_t1_a] => :au_iu_iu4_i1_t1_a
  port [:axu_dec1, :au_iu_iu4_t2_v] => :au_iu_iu4_i1_t2_v
  port [:axu_dec1, :au_iu_iu4_t2_a] => :au_iu_iu4_i1_t2_a
  port [:axu_dec1, :au_iu_iu4_t2_t] => :au_iu_iu4_i1_t2_t
  port [:axu_dec1, :au_iu_iu4_t3_v] => :au_iu_iu4_i1_t3_v
  port [:axu_dec1, :au_iu_iu4_t3_a] => :au_iu_iu4_i1_t3_a
  port [:axu_dec1, :au_iu_iu4_t3_t] => :au_iu_iu4_i1_t3_t
  port [:axu_dec1, :au_iu_iu4_s1_v] => :au_iu_iu4_i1_s1_v
  port [:axu_dec1, :au_iu_iu4_s1_a] => :au_iu_iu4_i1_s1_a
  port [:axu_dec1, :au_iu_iu4_s1_t] => :au_iu_iu4_i1_s1_t
  port [:axu_dec1, :au_iu_iu4_s2_v] => :au_iu_iu4_i1_s2_v
  port [:axu_dec1, :au_iu_iu4_s2_a] => :au_iu_iu4_i1_s2_a
  port [:axu_dec1, :au_iu_iu4_s2_t] => :au_iu_iu4_i1_s2_t
  port [:axu_dec1, :au_iu_iu4_s3_v] => :au_iu_iu4_i1_s3_v
  port [:axu_dec1, :au_iu_iu4_s3_a] => :au_iu_iu4_i1_s3_a
  port [:axu_dec1, :au_iu_iu4_s3_t] => :au_iu_iu4_i1_s3_t
  port [:axu_dec1, :au_iu_iu4_ilat] => :au_iu_iu4_i1_ilat
  port [:axu_dec1, :au_iu_iu4_ord] => :au_iu_iu4_i1_ord
  port [:axu_dec1, :au_iu_iu4_cord] => :au_iu_iu4_i1_cord
  port [:axu_dec1, :au_iu_iu4_spec] => :au_iu_iu4_i1_spec
  port [:axu_dec1, :au_iu_iu4_type_fp] => :au_iu_iu4_i1_type_fp
  port [:axu_dec1, :au_iu_iu4_type_ap] => :au_iu_iu4_i1_type_ap
  port [:axu_dec1, :au_iu_iu4_type_spv] => :au_iu_iu4_i1_type_spv
  port [:axu_dec1, :au_iu_iu4_type_st] => :au_iu_iu4_i1_type_st
  port [:axu_dec1, :au_iu_iu4_async_block] => :au_iu_iu4_i1_async_block
  port [:axu_dec1, :au_iu_iu4_isload] => :au_iu_iu4_i1_isload
  port [:axu_dec1, :au_iu_iu4_isstore] => :au_iu_iu4_i1_isstore
  port [:axu_dec1, :au_iu_iu4_rte_lq] => :au_iu_iu4_i1_rte_lq
  port [:axu_dec1, :au_iu_iu4_rte_sq] => :au_iu_iu4_i1_rte_sq
  port [:axu_dec1, :au_iu_iu4_rte_axu0] => :au_iu_iu4_i1_rte_axu0
  port [:axu_dec1, :au_iu_iu4_rte_axu1] => :au_iu_iu4_i1_rte_axu1
  port [:axu_dec1, :au_iu_iu4_no_ram] => :au_iu_iu4_i1_no_ram

  behavior do
    iu5_stall <= (frn_fdec_iu5_stall & fdec_frn_iu5_i0_vld_int)
    id_ib_iu4_stall <= iu5_stall
    fdec_frn_iu5_i0_vld <= fdec_frn_iu5_i0_vld_int
    fx_dec0_scan_in <= scan_in[3]
    fx_dec1_scan_in <= scan_in[2]
    axu_dec0_i_dec_si <= scan_in[1]
    axu_dec0_iu_au_iu4_instr <= ib_id_iu4_0_instr[69..38]
    axu_dec0_iu_au_iu4_2ucode <= lit(0, width: 1)
    axu_dec0_iu_au_ucode_restart <= lit(0, width: 1)
    axu_dec1_i_dec_si <= scan_in[0]
    axu_dec1_iu_au_iu4_instr <= ib_id_iu4_1_instr[69..38]
    axu_dec1_iu_au_iu4_2ucode <= lit(0, width: 1)
    axu_dec1_iu_au_ucode_restart <= lit(0, width: 1)
    scan_out <= cat(fx_dec0_scan_out, fx_dec1_scan_out, axu_dec0_i_dec_so, axu_dec1_i_dec_so)
  end
end

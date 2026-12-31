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
# // *********************************************************************
# //
# // This is the ENTITY for iuq_spr
# //
# //
# // *********************************************************************

# dev/verilog/work/iuq_spr.v:40 (fixed configuration)
class IuqSpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_spr"
  end

  input :vdd
  input :gnd
  input :iu_slowspr_val_in
  input :iu_slowspr_rw_in
  input :iu_slowspr_etid_in, width: 2
  input :iu_slowspr_addr_in, width: 10
  input :iu_slowspr_data_in, width: 64
  input :iu_slowspr_done_in
  output :iu_slowspr_val_out
  output :iu_slowspr_rw_out
  output :iu_slowspr_etid_out, width: 2
  output :iu_slowspr_addr_out, width: 10
  output :iu_slowspr_data_out, width: 64
  output :iu_slowspr_done_out
  input :cp_flush
  output :spr_ic_bp_config, width: 4
  output :spr_bp_config, width: 6
  output :spr_bp_size, width: 2
  output :spr_dec_mask, width: 32
  output :spr_dec_match, width: 32
  output :spr_single_issue
  output :iu_au_t0_config_iucr, width: 8
  output :spr_high_pri_mask
  output :spr_med_pri_mask
  output :spr_t0_low_pri_count, width: 6
  input :xu_iu_raise_iss_pri
  input :xu_iu_pri_val
  input :xu_iu_pri, width: 3
  input :spr_msr_gs
  input :spr_msr_pr
  output :spr_ivpr, width: 52
  output :spr_givpr, width: 52
  output :spr_iac1, width: 62
  output :spr_iac2, width: 62
  output :spr_iac3, width: 62
  output :spr_iac4, width: 62
  output :spr_cpcr_we
  output :spr_t0_cpcr2_fx0_cnt, width: 5
  output :spr_t0_cpcr2_fx1_cnt, width: 5
  output :spr_t0_cpcr2_lq_cnt, width: 5
  output :spr_t0_cpcr2_sq_cnt, width: 5
  output :spr_t0_cpcr3_fu0_cnt, width: 5
  output :spr_t0_cpcr3_fu1_cnt, width: 5
  output :spr_t0_cpcr3_cp_cnt, width: 7
  output :spr_t0_cpcr4_fx0_cnt, width: 5
  output :spr_t0_cpcr4_fx1_cnt, width: 5
  output :spr_t0_cpcr4_lq_cnt, width: 5
  output :spr_t0_cpcr4_sq_cnt, width: 5
  output :spr_t0_cpcr5_fu0_cnt, width: 5
  output :spr_t0_cpcr5_fu1_cnt, width: 5
  output :spr_t0_cpcr5_cp_cnt, width: 7
  output :spr_cpcr0_fx0_cnt, width: 5
  output :spr_cpcr0_fx1_cnt, width: 5
  output :spr_cpcr0_lq_cnt, width: 5
  output :spr_cpcr0_sq_cnt, width: 5
  output :spr_cpcr1_fu0_cnt, width: 5
  output :spr_cpcr1_fu1_cnt, width: 5
  input :iu_spr_eheir_update
  input :iu_spr_t0_eheir, width: 32
  output :spr_ic_idir_read
  output :spr_ic_idir_way, width: 2
  output :spr_ic_idir_row, width: 7
  input :ic_spr_idir_done
  input :ic_spr_idir_lru, width: 3
  input :ic_spr_idir_parity, width: 4
  input :ic_spr_idir_endian
  input :ic_spr_idir_valid
  input :ic_spr_idir_tag, width: 29
  output :spr_ic_icbi_ack_en
  output :spr_ic_cls
  output :spr_ic_clockgate_dis
  output :spr_ic_prefetch_dis
  output :spr_perf_event_mux_ctrls, width: 48
  output :spr_cp_perf_event_mux_ctrls, width: 32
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
  input :scan_in
  output :scan_out

  wire :slowspr_val_act
  wire :slowspr_val_d
  wire :slowspr_val_l2
  wire :slowspr_rw_d
  wire :slowspr_rw_l2
  wire :slowspr_etid_d, width: 2
  wire :slowspr_etid_l2, width: 2
  wire :slowspr_addr_d, width: 10
  wire :slowspr_addr_l2, width: 10
  wire :slowspr_data_d, width: 64
  wire :slowspr_data_l2, width: 64
  wire :slowspr_done_d
  wire :slowspr_done_l2
  wire :iu_slowspr_done
  wire :iu_slowspr_data, width: 64
  wire :ivpr_sel
  wire :ivpr_wren
  wire :ivpr_rden
  wire :ivpr_d, width: 52
  wire :ivpr_l2, width: 52
  wire :givpr_sel
  wire :givpr_wren
  wire :givpr_rden
  wire :givpr_d, width: 52
  wire :givpr_l2, width: 52
  wire :immr0_sel
  wire :immr0_wren
  wire :immr0_rden
  wire :immr0_d, width: 32
  wire :immr0_l2, width: 32
  wire :imr0_sel
  wire :imr0_wren
  wire :imr0_rden
  wire :imr0_d, width: 32
  wire :imr0_l2, width: 32
  wire :iulfsr_sel
  wire :iulfsr_wren
  wire :iulfsr_rden
  wire :iulfsr_d, width: 32
  wire :iulfsr_l2, width: 32
  wire :iulfsr, width: 28
  wire :iulfsr_act
  wire :iudbg0_sel
  wire :iudbg0_wren
  wire :iudbg0_rden
  wire :iudbg0_d, width: 9
  wire :iudbg0_l2, width: 9
  wire :iudbg0, width: 32
  wire :iudbg0_exec_wren
  wire :iudbg0_exec_d
  wire :iudbg0_exec_l2
  wire :iudbg0_done_wren
  wire :iudbg0_done_d
  wire :iudbg0_done_l2
  wire :iudbg1_sel
  wire :iudbg1_wren
  wire :iudbg1_rden
  wire :iudbg1_d, width: 11
  wire :iudbg1_l2, width: 11
  wire :iudbg1, width: 32
  wire :iudbg2_sel
  wire :iudbg2_wren
  wire :iudbg2_rden
  wire :iudbg2_d, width: 29
  wire :iudbg2_l2, width: 29
  wire :iudbg2, width: 32
  wire :iullcr_sel
  wire :iullcr_wren
  wire :iullcr_rden
  wire :iullcr_d, width: 18
  wire :iullcr_l2, width: 18
  wire :iullcr, width: 32
  wire :iucr0_sel
  wire :iucr0_wren
  wire :iucr0_rden
  wire :iucr0_d, width: 16
  wire :iucr0_l2, width: 16
  wire :iucr0, width: 32
  wire :eheir_sel
  wire :eheir_wren
  wire :eheir_rden
  wire :eheir_d, width: 32
  wire :eheir_l2, width: 32
  wire :eheir, width: 32
  wire :iucr1_sel
  wire :iucr1_wren
  wire :iucr1_rden
  wire :iucr1_d, width: 14
  wire :iucr1_l2, width: 14
  wire :iucr1, width: 32
  wire :iucr2_sel
  wire :iucr2_wren
  wire :iucr2_rden
  wire :iucr2_d, width: 8
  wire :iucr2_l2, width: 8
  wire :iucr2, width: 32
  wire :ppr32_sel
  wire :ppr32_wren
  wire :ppr32_rden
  wire :ppr32_d, width: 3
  wire :ppr32_l2, width: 3
  wire :ppr32, width: 32
  wire :iac1_sel
  wire :iac1_wren
  wire :iac1_rden
  wire :iac1_d, width: 62
  wire :iac1_l2, width: 62
  wire :iac1, width: 64
  wire :iac2_sel
  wire :iac2_wren
  wire :iac2_rden
  wire :iac2_d, width: 62
  wire :iac2_l2, width: 62
  wire :iac2, width: 64
  wire :iac3_sel
  wire :iac3_wren
  wire :iac3_rden
  wire :iac3_d, width: 62
  wire :iac3_l2, width: 62
  wire :iac3, width: 64
  wire :iac4_sel
  wire :iac4_wren
  wire :iac4_rden
  wire :iac4_d, width: 62
  wire :iac4_l2, width: 62
  wire :iac4, width: 64
  wire :spr_cpcr_we_d
  wire :spr_cpcr_we_l2
  wire :cpcr0_sel
  wire :cpcr0_wren
  wire :cpcr0_rden
  wire :cpcr0_d, width: 32
  wire :cpcr0_l2, width: 32
  wire :cpcr0, width: 32
  wire :cpcr1_sel
  wire :cpcr1_wren
  wire :cpcr1_rden
  wire :cpcr1_d, width: 32
  wire :cpcr1_l2, width: 32
  wire :cpcr1, width: 32
  wire :cpcr2_sel
  wire :cpcr2_wren
  wire :cpcr2_rden
  wire :cpcr2_d, width: 32
  wire :cpcr2_l2, width: 32
  wire :cpcr2, width: 32
  wire :cpcr3_sel
  wire :cpcr3_wren
  wire :cpcr3_rden
  wire :cpcr3_d, width: 32
  wire :cpcr3_l2, width: 32
  wire :cpcr3, width: 32
  wire :cpcr4_sel
  wire :cpcr4_wren
  wire :cpcr4_rden
  wire :cpcr4_d, width: 32
  wire :cpcr4_l2, width: 32
  wire :cpcr4, width: 32
  wire :cpcr5_sel
  wire :cpcr5_wren
  wire :cpcr5_rden
  wire :cpcr5_d, width: 32
  wire :cpcr5_l2, width: 32
  wire :cpcr5, width: 32
  wire :hi_pri
  wire :lo_pri
  wire :priv_mode
  wire :hypv_mode
  wire :cp_flush_l2
  wire :spr_msr_gs_l2
  wire :spr_msr_pr_l2
  wire :xu_iu_pri_val_l2
  wire :xu_iu_pri_l2, width: 3
  wire :iesr3_sel
  wire :iesr3_wren
  wire :iesr3_rden
  wire :iesr3_d, width: 32
  wire :iesr3_l2, width: 32
  wire :iesr1_sel
  wire :iesr1_wren
  wire :iesr1_rden
  wire :iesr1_d, width: 24
  wire :iesr1_l2, width: 24
  wire :iesr2_sel
  wire :iesr2_wren
  wire :iesr2_rden
  wire :iesr2_d, width: 24
  wire :iesr2_l2, width: 24
  wire :xu_iu_raise_iss_pri_l2
  wire :tiup
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :siv, width: 950
  wire :sov, width: 950
  wire :slowspr_tid, width: 4
  wire :slowspr_val_reg_scin
  wire :slowspr_val_reg_scout
  wire :slowspr_rw_reg_scin
  wire :slowspr_rw_reg_scout
  wire :slowspr_etid_reg_scin, width: 2
  wire :slowspr_etid_reg_scout, width: 2
  wire :slowspr_addr_reg_scin, width: 10
  wire :slowspr_addr_reg_scout, width: 10
  wire :slowspr_data_reg_scin, width: 64
  wire :slowspr_data_reg_scout, width: 64
  wire :slowspr_done_reg_scin
  wire :slowspr_done_reg_scout
  wire :ivpr_reg_scin, width: 52
  wire :ivpr_reg_scout, width: 52
  wire :givpr_reg_scin, width: 52
  wire :givpr_reg_scout, width: 52
  wire :immr0a_reg_scin, width: 16
  wire :immr0a_reg_din, width: 16
  wire :immr0a_reg_scout, width: 16
  wire :immr0a_reg_dout, width: 16
  wire :immr0b_reg_scin, width: 16
  wire :immr0b_reg_din, width: 16
  wire :immr0b_reg_scout, width: 16
  wire :immr0b_reg_dout, width: 16
  wire :imr0_reg_scin, width: 32
  wire :imr0_reg_scout, width: 32
  wire :iucr0_reg_scin, width: 16
  wire :iucr0_reg_scout, width: 16
  wire :xhdl1_thread_regs_0_eheir_reg_scin, width: 32
  wire :xhdl1_thread_regs_0_eheir_reg_scout, width: 32
  wire :xhdl1_thread_regs_0_eheir_reg_dout, width: 32
  wire :xhdl1_thread_regs_0_iucr1_reg_scin, width: 14
  wire :xhdl1_thread_regs_0_iucr1_reg_scout, width: 14
  wire :xhdl1_thread_regs_0_iucr1_reg_dout, width: 14
  wire :xhdl1_thread_regs_0_iucr2_reg_scin, width: 8
  wire :xhdl1_thread_regs_0_iucr2_reg_scout, width: 8
  wire :xhdl1_thread_regs_0_iucr2_reg_dout, width: 8
  wire :xhdl1_thread_regs_0_ppr32_reg_scin, width: 3
  wire :xhdl1_thread_regs_0_ppr32_reg_scout, width: 3
  wire :xhdl1_thread_regs_0_ppr32_reg_dout, width: 3
  wire :xhdl1_thread_regs_0_cpcr2_reg_scin, width: 32
  wire :xhdl1_thread_regs_0_cpcr2_reg_scout, width: 32
  wire :xhdl1_thread_regs_0_cpcr2_reg_dout, width: 32
  wire :xhdl1_thread_regs_0_cpcr3_reg_scin, width: 32
  wire :xhdl1_thread_regs_0_cpcr3_reg_scout, width: 32
  wire :xhdl1_thread_regs_0_cpcr3_reg_dout, width: 32
  wire :xhdl1_thread_regs_0_cpcr4_reg_scin, width: 32
  wire :xhdl1_thread_regs_0_cpcr4_reg_scout, width: 32
  wire :xhdl1_thread_regs_0_cpcr4_reg_dout, width: 32
  wire :xhdl1_thread_regs_0_cpcr5_reg_scin, width: 32
  wire :xhdl1_thread_regs_0_cpcr5_reg_scout, width: 32
  wire :xhdl1_thread_regs_0_cpcr5_reg_dout, width: 32
  wire :cpcr_we_reg_scin
  wire :cpcr_we_reg_scout
  wire :cpcr0_reg_scin, width: 32
  wire :cpcr0_reg_scout, width: 32
  wire :cpcr1_reg_scin, width: 32
  wire :cpcr1_reg_scout, width: 32
  wire :iac1_reg_scin, width: 62
  wire :iac1_reg_scout, width: 62
  wire :iac2_reg_scin, width: 62
  wire :iac2_reg_scout, width: 62
  wire :iac3_reg_scin, width: 62
  wire :iac3_reg_scout, width: 62
  wire :iac4_reg_scin, width: 62
  wire :iac4_reg_scout, width: 62
  wire :iulfsr_reg_scin, width: 32
  wire :iulfsr_reg_scout, width: 32
  wire :iudbg0_reg_scin, width: 9
  wire :iudbg0_reg_scout, width: 9
  wire :iudbg0_done_reg_scin
  wire :iudbg0_done_reg_scout
  wire :iudbg0_exec_reg_scin
  wire :iudbg0_exec_reg_scout
  wire :iudbg1_reg_scin, width: 11
  wire :iudbg1_reg_scout, width: 11
  wire :iudbg2_reg_scin, width: 29
  wire :iudbg2_reg_scout, width: 29
  wire :iullcr_reg_scin, width: 18
  wire :iullcr_reg_scout, width: 18
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :spr_msr_gs_latch_scin
  wire :spr_msr_gs_latch_scout
  wire :spr_msr_pr_latch_scin
  wire :spr_msr_pr_latch_scout
  wire :xu_iu_pri_reg_scin, width: 3
  wire :xu_iu_pri_reg_scout, width: 3
  wire :xu_iu_pri_val_reg_scin
  wire :xu_iu_pri_val_reg_scout
  wire :iesr3_reg_scin, width: 32
  wire :iesr3_reg_scout, width: 32
  wire :iesr1_reg_scin, width: 24
  wire :iesr1_reg_scout, width: 24
  wire :iesr2_reg_scin, width: 24
  wire :iesr2_reg_scout, width: 24
  wire :raise_iss_pri_reg_scin
  wire :raise_iss_pri_reg_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :iu_slowspr_data_31_0, width: 32
  wire :iu_slowspr_data_63_32, width: 32
  wire :iac1_2_2
  wire :iac1_3_3
  wire :iac1_4_4
  wire :iac1_5_5
  wire :iac1_6_6
  wire :iac1_7_7
  wire :iac1_8_8
  wire :iac1_9_9
  wire :iac1_10_10
  wire :iac1_11_11
  wire :iac1_12_12
  wire :iac1_13_13
  wire :iac1_14_14
  wire :iac1_15_15
  wire :iac1_16_16
  wire :iac1_17_17
  wire :iac1_18_18
  wire :iac1_19_19
  wire :iac1_20_20
  wire :iac1_21_21
  wire :iac1_22_22
  wire :iac1_23_23
  wire :iac1_24_24
  wire :iac1_25_25
  wire :iac1_26_26
  wire :iac1_27_27
  wire :iac1_28_28
  wire :iac1_29_29
  wire :iac1_30_30
  wire :iac1_31_31
  wire :iac1_32_32
  wire :iac1_33_33
  wire :iac1_34_34
  wire :iac1_35_35
  wire :iac1_36_36
  wire :iac1_37_37
  wire :iac1_38_38
  wire :iac1_39_39
  wire :iac1_40_40
  wire :iac1_41_41
  wire :iac1_42_42
  wire :iac1_43_43
  wire :iac1_44_44
  wire :iac1_45_45
  wire :iac1_46_46
  wire :iac1_47_47
  wire :iac1_48_48
  wire :iac1_49_49
  wire :iac1_50_50
  wire :iac1_51_51
  wire :iac1_52_52
  wire :iac1_53_53
  wire :iac1_54_54
  wire :iac1_55_55
  wire :iac1_56_56
  wire :iac1_57_57
  wire :iac1_58_58
  wire :iac1_59_59
  wire :iac1_60_60
  wire :iac1_61_61
  wire :iac1_62_62
  wire :iac1_63_63
  wire :iac2_2_2
  wire :iac2_3_3
  wire :iac2_4_4
  wire :iac2_5_5
  wire :iac2_6_6
  wire :iac2_7_7
  wire :iac2_8_8
  wire :iac2_9_9
  wire :iac2_10_10
  wire :iac2_11_11
  wire :iac2_12_12
  wire :iac2_13_13
  wire :iac2_14_14
  wire :iac2_15_15
  wire :iac2_16_16
  wire :iac2_17_17
  wire :iac2_18_18
  wire :iac2_19_19
  wire :iac2_20_20
  wire :iac2_21_21
  wire :iac2_22_22
  wire :iac2_23_23
  wire :iac2_24_24
  wire :iac2_25_25
  wire :iac2_26_26
  wire :iac2_27_27
  wire :iac2_28_28
  wire :iac2_29_29
  wire :iac2_30_30
  wire :iac2_31_31
  wire :iac2_32_32
  wire :iac2_33_33
  wire :iac2_34_34
  wire :iac2_35_35
  wire :iac2_36_36
  wire :iac2_37_37
  wire :iac2_38_38
  wire :iac2_39_39
  wire :iac2_40_40
  wire :iac2_41_41
  wire :iac2_42_42
  wire :iac2_43_43
  wire :iac2_44_44
  wire :iac2_45_45
  wire :iac2_46_46
  wire :iac2_47_47
  wire :iac2_48_48
  wire :iac2_49_49
  wire :iac2_50_50
  wire :iac2_51_51
  wire :iac2_52_52
  wire :iac2_53_53
  wire :iac2_54_54
  wire :iac2_55_55
  wire :iac2_56_56
  wire :iac2_57_57
  wire :iac2_58_58
  wire :iac2_59_59
  wire :iac2_60_60
  wire :iac2_61_61
  wire :iac2_62_62
  wire :iac2_63_63
  wire :iac3_2_2
  wire :iac3_3_3
  wire :iac3_4_4
  wire :iac3_5_5
  wire :iac3_6_6
  wire :iac3_7_7
  wire :iac3_8_8
  wire :iac3_9_9
  wire :iac3_10_10
  wire :iac3_11_11
  wire :iac3_12_12
  wire :iac3_13_13
  wire :iac3_14_14
  wire :iac3_15_15
  wire :iac3_16_16
  wire :iac3_17_17
  wire :iac3_18_18
  wire :iac3_19_19
  wire :iac3_20_20
  wire :iac3_21_21
  wire :iac3_22_22
  wire :iac3_23_23
  wire :iac3_24_24
  wire :iac3_25_25
  wire :iac3_26_26
  wire :iac3_27_27
  wire :iac3_28_28
  wire :iac3_29_29
  wire :iac3_30_30
  wire :iac3_31_31
  wire :iac3_32_32
  wire :iac3_33_33
  wire :iac3_34_34
  wire :iac3_35_35
  wire :iac3_36_36
  wire :iac3_37_37
  wire :iac3_38_38
  wire :iac3_39_39
  wire :iac3_40_40
  wire :iac3_41_41
  wire :iac3_42_42
  wire :iac3_43_43
  wire :iac3_44_44
  wire :iac3_45_45
  wire :iac3_46_46
  wire :iac3_47_47
  wire :iac3_48_48
  wire :iac3_49_49
  wire :iac3_50_50
  wire :iac3_51_51
  wire :iac3_52_52
  wire :iac3_53_53
  wire :iac3_54_54
  wire :iac3_55_55
  wire :iac3_56_56
  wire :iac3_57_57
  wire :iac3_58_58
  wire :iac3_59_59
  wire :iac3_60_60
  wire :iac3_61_61
  wire :iac3_62_62
  wire :iac3_63_63
  wire :iac4_2_2
  wire :iac4_3_3
  wire :iac4_4_4
  wire :iac4_5_5
  wire :iac4_6_6
  wire :iac4_7_7
  wire :iac4_8_8
  wire :iac4_9_9
  wire :iac4_10_10
  wire :iac4_11_11
  wire :iac4_12_12
  wire :iac4_13_13
  wire :iac4_14_14
  wire :iac4_15_15
  wire :iac4_16_16
  wire :iac4_17_17
  wire :iac4_18_18
  wire :iac4_19_19
  wire :iac4_20_20
  wire :iac4_21_21
  wire :iac4_22_22
  wire :iac4_23_23
  wire :iac4_24_24
  wire :iac4_25_25
  wire :iac4_26_26
  wire :iac4_27_27
  wire :iac4_28_28
  wire :iac4_29_29
  wire :iac4_30_30
  wire :iac4_31_31
  wire :iac4_32_32
  wire :iac4_33_33
  wire :iac4_34_34
  wire :iac4_35_35
  wire :iac4_36_36
  wire :iac4_37_37
  wire :iac4_38_38
  wire :iac4_39_39
  wire :iac4_40_40
  wire :iac4_41_41
  wire :iac4_42_42
  wire :iac4_43_43
  wire :iac4_44_44
  wire :iac4_45_45
  wire :iac4_46_46
  wire :iac4_47_47
  wire :iac4_48_48
  wire :iac4_49_49
  wire :iac4_50_50
  wire :iac4_51_51
  wire :iac4_52_52
  wire :iac4_53_53
  wire :iac4_54_54
  wire :iac4_55_55
  wire :iac4_56_56
  wire :iac4_57_57
  wire :iac4_58_58
  wire :iac4_59_59
  wire :iac4_60_60
  wire :iac4_61_61
  wire :iac4_62_62
  wire :iac4_63_63

  instance :slowspr_val_reg, TriRlmlatchP
  port :vdd => [:slowspr_val_reg, :vd]
  port :gnd => [:slowspr_val_reg, :gd]
  port :clk => [:slowspr_val_reg, :clk]
  port :rst => [:slowspr_val_reg, :rst]
  port :slowspr_val_act => [:slowspr_val_reg, :act]
  port :force_t => [:slowspr_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_val_reg, :thold_b]
  port :d_mode => [:slowspr_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_val_reg, :sg]
  port :delay_lclkr => [:slowspr_val_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_val_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_val_reg, :mpw2_b]
  port :slowspr_val_reg_scin => [:slowspr_val_reg, :scin]
  port :slowspr_val_d => [:slowspr_val_reg, :din]
  port [:slowspr_val_reg, :scout] => :slowspr_val_reg_scout
  port [:slowspr_val_reg, :dout] => :slowspr_val_l2

  instance :slowspr_rw_reg, TriRlmlatchP
  port :vdd => [:slowspr_rw_reg, :vd]
  port :gnd => [:slowspr_rw_reg, :gd]
  port :clk => [:slowspr_rw_reg, :clk]
  port :rst => [:slowspr_rw_reg, :rst]
  port :slowspr_val_d => [:slowspr_rw_reg, :act]
  port :force_t => [:slowspr_rw_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_rw_reg, :thold_b]
  port :d_mode => [:slowspr_rw_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_rw_reg, :sg]
  port :delay_lclkr => [:slowspr_rw_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_rw_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_rw_reg, :mpw2_b]
  port :slowspr_rw_reg_scin => [:slowspr_rw_reg, :scin]
  port :slowspr_rw_d => [:slowspr_rw_reg, :din]
  port [:slowspr_rw_reg, :scout] => :slowspr_rw_reg_scout
  port [:slowspr_rw_reg, :dout] => :slowspr_rw_l2

  instance :slowspr_etid_reg, TriRlmregP13
  port :vdd => [:slowspr_etid_reg, :vd]
  port :gnd => [:slowspr_etid_reg, :gd]
  port :clk => [:slowspr_etid_reg, :clk]
  port :rst => [:slowspr_etid_reg, :rst]
  port :slowspr_val_d => [:slowspr_etid_reg, :act]
  port :force_t => [:slowspr_etid_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_etid_reg, :thold_b]
  port :d_mode => [:slowspr_etid_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_etid_reg, :sg]
  port :delay_lclkr => [:slowspr_etid_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_etid_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_etid_reg, :mpw2_b]
  port :slowspr_etid_reg_scin => [:slowspr_etid_reg, :scin]
  port :slowspr_etid_d => [:slowspr_etid_reg, :din]
  port [:slowspr_etid_reg, :scout] => :slowspr_etid_reg_scout
  port [:slowspr_etid_reg, :dout] => :slowspr_etid_l2

  instance :slowspr_addr_reg, TriRlmregP15
  port :vdd => [:slowspr_addr_reg, :vd]
  port :gnd => [:slowspr_addr_reg, :gd]
  port :clk => [:slowspr_addr_reg, :clk]
  port :rst => [:slowspr_addr_reg, :rst]
  port :slowspr_val_d => [:slowspr_addr_reg, :act]
  port :force_t => [:slowspr_addr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_addr_reg, :thold_b]
  port :d_mode => [:slowspr_addr_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_addr_reg, :sg]
  port :delay_lclkr => [:slowspr_addr_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_addr_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_addr_reg, :mpw2_b]
  port :slowspr_addr_reg_scin => [:slowspr_addr_reg, :scin]
  port :slowspr_addr_d => [:slowspr_addr_reg, :din]
  port [:slowspr_addr_reg, :scout] => :slowspr_addr_reg_scout
  port [:slowspr_addr_reg, :dout] => :slowspr_addr_l2

  instance :slowspr_data_reg, TriRlmregP
  port :vdd => [:slowspr_data_reg, :vd]
  port :gnd => [:slowspr_data_reg, :gd]
  port :clk => [:slowspr_data_reg, :clk]
  port :rst => [:slowspr_data_reg, :rst]
  port :slowspr_val_d => [:slowspr_data_reg, :act]
  port :force_t => [:slowspr_data_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_data_reg, :thold_b]
  port :d_mode => [:slowspr_data_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_data_reg, :sg]
  port :delay_lclkr => [:slowspr_data_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_data_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_data_reg, :mpw2_b]
  port :slowspr_data_reg_scin => [:slowspr_data_reg, :scin]
  port :slowspr_data_d => [:slowspr_data_reg, :din]
  port [:slowspr_data_reg, :scout] => :slowspr_data_reg_scout
  port [:slowspr_data_reg, :dout] => :slowspr_data_l2

  instance :slowspr_done_reg, TriRlmlatchP
  port :vdd => [:slowspr_done_reg, :vd]
  port :gnd => [:slowspr_done_reg, :gd]
  port :clk => [:slowspr_done_reg, :clk]
  port :rst => [:slowspr_done_reg, :rst]
  port :slowspr_val_d => [:slowspr_done_reg, :act]
  port :force_t => [:slowspr_done_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:slowspr_done_reg, :thold_b]
  port :d_mode => [:slowspr_done_reg, :d_mode]
  port :pc_iu_sg_0 => [:slowspr_done_reg, :sg]
  port :delay_lclkr => [:slowspr_done_reg, :delay_lclkr]
  port :mpw1_b => [:slowspr_done_reg, :mpw1_b]
  port :mpw2_b => [:slowspr_done_reg, :mpw2_b]
  port :slowspr_done_reg_scin => [:slowspr_done_reg, :scin]
  port :slowspr_done_d => [:slowspr_done_reg, :din]
  port [:slowspr_done_reg, :scout] => :slowspr_done_reg_scout
  port [:slowspr_done_reg, :dout] => :slowspr_done_l2

  instance :ivpr_reg, TriRlmregP56
  port :vdd => [:ivpr_reg, :vd]
  port :gnd => [:ivpr_reg, :gd]
  port :clk => [:ivpr_reg, :clk]
  port :rst => [:ivpr_reg, :rst]
  port :ivpr_wren => [:ivpr_reg, :act]
  port :force_t => [:ivpr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ivpr_reg, :thold_b]
  port :d_mode => [:ivpr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ivpr_reg, :sg]
  port :delay_lclkr => [:ivpr_reg, :delay_lclkr]
  port :mpw1_b => [:ivpr_reg, :mpw1_b]
  port :mpw2_b => [:ivpr_reg, :mpw2_b]
  port :ivpr_reg_scin => [:ivpr_reg, :scin]
  port :ivpr_d => [:ivpr_reg, :din]
  port [:ivpr_reg, :scout] => :ivpr_reg_scout
  port [:ivpr_reg, :dout] => :ivpr_l2

  instance :givpr_reg, TriRlmregP56
  port :vdd => [:givpr_reg, :vd]
  port :gnd => [:givpr_reg, :gd]
  port :clk => [:givpr_reg, :clk]
  port :rst => [:givpr_reg, :rst]
  port :givpr_wren => [:givpr_reg, :act]
  port :force_t => [:givpr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:givpr_reg, :thold_b]
  port :d_mode => [:givpr_reg, :d_mode]
  port :pc_iu_sg_0 => [:givpr_reg, :sg]
  port :delay_lclkr => [:givpr_reg, :delay_lclkr]
  port :mpw1_b => [:givpr_reg, :mpw1_b]
  port :mpw2_b => [:givpr_reg, :mpw2_b]
  port :givpr_reg_scin => [:givpr_reg, :scin]
  port :givpr_d => [:givpr_reg, :din]
  port [:givpr_reg, :scout] => :givpr_reg_scout
  port [:givpr_reg, :dout] => :givpr_l2

  instance :immr0a_reg, TriRlmregP99
  port :vdd => [:immr0a_reg, :vd]
  port :gnd => [:immr0a_reg, :gd]
  port :clk => [:immr0a_reg, :clk]
  port :rst => [:immr0a_reg, :rst]
  port :immr0_wren => [:immr0a_reg, :act]
  port :force_t => [:immr0a_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:immr0a_reg, :thold_b]
  port :d_mode => [:immr0a_reg, :d_mode]
  port :pc_iu_sg_0 => [:immr0a_reg, :sg]
  port :delay_lclkr => [:immr0a_reg, :delay_lclkr]
  port :mpw1_b => [:immr0a_reg, :mpw1_b]
  port :mpw2_b => [:immr0a_reg, :mpw2_b]
  port :immr0a_reg_scin => [:immr0a_reg, :scin]
  port :immr0a_reg_din => [:immr0a_reg, :din]
  port [:immr0a_reg, :scout] => :immr0a_reg_scout
  port [:immr0a_reg, :dout] => :immr0a_reg_dout

  instance :immr0b_reg, TriRlmregP99
  port :vdd => [:immr0b_reg, :vd]
  port :gnd => [:immr0b_reg, :gd]
  port :clk => [:immr0b_reg, :clk]
  port :rst => [:immr0b_reg, :rst]
  port :immr0_wren => [:immr0b_reg, :act]
  port :force_t => [:immr0b_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:immr0b_reg, :thold_b]
  port :d_mode => [:immr0b_reg, :d_mode]
  port :pc_iu_sg_0 => [:immr0b_reg, :sg]
  port :delay_lclkr => [:immr0b_reg, :delay_lclkr]
  port :mpw1_b => [:immr0b_reg, :mpw1_b]
  port :mpw2_b => [:immr0b_reg, :mpw2_b]
  port :immr0b_reg_scin => [:immr0b_reg, :scin]
  port :immr0b_reg_din => [:immr0b_reg, :din]
  port [:immr0b_reg, :scout] => :immr0b_reg_scout
  port [:immr0b_reg, :dout] => :immr0b_reg_dout

  instance :imr0_reg, TriRlmregP26
  port :vdd => [:imr0_reg, :vd]
  port :gnd => [:imr0_reg, :gd]
  port :clk => [:imr0_reg, :clk]
  port :rst => [:imr0_reg, :rst]
  port :imr0_wren => [:imr0_reg, :act]
  port :force_t => [:imr0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:imr0_reg, :thold_b]
  port :d_mode => [:imr0_reg, :d_mode]
  port :pc_iu_sg_0 => [:imr0_reg, :sg]
  port :delay_lclkr => [:imr0_reg, :delay_lclkr]
  port :mpw1_b => [:imr0_reg, :mpw1_b]
  port :mpw2_b => [:imr0_reg, :mpw2_b]
  port :imr0_reg_scin => [:imr0_reg, :scin]
  port :imr0_d => [:imr0_reg, :din]
  port [:imr0_reg, :scout] => :imr0_reg_scout
  port [:imr0_reg, :dout] => :imr0_l2

  instance :iucr0_reg, TriRlmregP100
  port :vdd => [:iucr0_reg, :vd]
  port :gnd => [:iucr0_reg, :gd]
  port :clk => [:iucr0_reg, :clk]
  port :rst => [:iucr0_reg, :rst]
  port :iucr0_wren => [:iucr0_reg, :act]
  port :force_t => [:iucr0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iucr0_reg, :thold_b]
  port :d_mode => [:iucr0_reg, :d_mode]
  port :pc_iu_sg_0 => [:iucr0_reg, :sg]
  port :delay_lclkr => [:iucr0_reg, :delay_lclkr]
  port :mpw1_b => [:iucr0_reg, :mpw1_b]
  port :mpw2_b => [:iucr0_reg, :mpw2_b]
  port :iucr0_reg_scin => [:iucr0_reg, :scin]
  port :iucr0_d => [:iucr0_reg, :din]
  port [:iucr0_reg, :scout] => :iucr0_reg_scout
  port [:iucr0_reg, :dout] => :iucr0_l2

  instance :xhdl1_thread_regs_0_eheir_reg, TriRlmregP26
  port :vdd => [:xhdl1_thread_regs_0_eheir_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_eheir_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_eheir_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_eheir_reg, :rst]
  port :eheir_wren => [:xhdl1_thread_regs_0_eheir_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_eheir_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_eheir_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_eheir_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_eheir_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_eheir_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_eheir_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_eheir_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_eheir_reg_scin => [:xhdl1_thread_regs_0_eheir_reg, :scin]
  port :eheir_d => [:xhdl1_thread_regs_0_eheir_reg, :din]
  port [:xhdl1_thread_regs_0_eheir_reg, :scout] => :xhdl1_thread_regs_0_eheir_reg_scout
  port [:xhdl1_thread_regs_0_eheir_reg, :dout] => :xhdl1_thread_regs_0_eheir_reg_dout

  instance :xhdl1_thread_regs_0_iucr1_reg, TriRlmregP101
  port :vdd => [:xhdl1_thread_regs_0_iucr1_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_iucr1_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_iucr1_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_iucr1_reg, :rst]
  port :iucr1_wren => [:xhdl1_thread_regs_0_iucr1_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_iucr1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_iucr1_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_iucr1_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_iucr1_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_iucr1_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_iucr1_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_iucr1_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_iucr1_reg_scin => [:xhdl1_thread_regs_0_iucr1_reg, :scin]
  port :iucr1_d => [:xhdl1_thread_regs_0_iucr1_reg, :din]
  port [:xhdl1_thread_regs_0_iucr1_reg, :scout] => :xhdl1_thread_regs_0_iucr1_reg_scout
  port [:xhdl1_thread_regs_0_iucr1_reg, :dout] => :xhdl1_thread_regs_0_iucr1_reg_dout

  instance :xhdl1_thread_regs_0_iucr2_reg, TriRlmregP16
  port :vdd => [:xhdl1_thread_regs_0_iucr2_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_iucr2_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_iucr2_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_iucr2_reg, :rst]
  port :iucr2_wren => [:xhdl1_thread_regs_0_iucr2_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_iucr2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_iucr2_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_iucr2_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_iucr2_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_iucr2_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_iucr2_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_iucr2_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_iucr2_reg_scin => [:xhdl1_thread_regs_0_iucr2_reg, :scin]
  port :iucr2_d => [:xhdl1_thread_regs_0_iucr2_reg, :din]
  port [:xhdl1_thread_regs_0_iucr2_reg, :scout] => :xhdl1_thread_regs_0_iucr2_reg_scout
  port [:xhdl1_thread_regs_0_iucr2_reg, :dout] => :xhdl1_thread_regs_0_iucr2_reg_dout

  instance :xhdl1_thread_regs_0_ppr32_reg, TriRlmregP102
  port :vdd => [:xhdl1_thread_regs_0_ppr32_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_ppr32_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_ppr32_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_ppr32_reg, :rst]
  port :ppr32_wren => [:xhdl1_thread_regs_0_ppr32_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_ppr32_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_ppr32_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_ppr32_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_ppr32_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_ppr32_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_ppr32_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_ppr32_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_ppr32_reg_scin => [:xhdl1_thread_regs_0_ppr32_reg, :scin]
  port :ppr32_d => [:xhdl1_thread_regs_0_ppr32_reg, :din]
  port [:xhdl1_thread_regs_0_ppr32_reg, :scout] => :xhdl1_thread_regs_0_ppr32_reg_scout
  port [:xhdl1_thread_regs_0_ppr32_reg, :dout] => :xhdl1_thread_regs_0_ppr32_reg_dout

  instance :xhdl1_thread_regs_0_cpcr2_reg, TriRlmregP103
  port :vdd => [:xhdl1_thread_regs_0_cpcr2_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_cpcr2_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_cpcr2_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_cpcr2_reg, :rst]
  port :cpcr2_wren => [:xhdl1_thread_regs_0_cpcr2_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_cpcr2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_cpcr2_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_cpcr2_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_cpcr2_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_cpcr2_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_cpcr2_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_cpcr2_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_cpcr2_reg_scin => [:xhdl1_thread_regs_0_cpcr2_reg, :scin]
  port :cpcr2_d => [:xhdl1_thread_regs_0_cpcr2_reg, :din]
  port [:xhdl1_thread_regs_0_cpcr2_reg, :scout] => :xhdl1_thread_regs_0_cpcr2_reg_scout
  port [:xhdl1_thread_regs_0_cpcr2_reg, :dout] => :xhdl1_thread_regs_0_cpcr2_reg_dout

  instance :xhdl1_thread_regs_0_cpcr3_reg, TriRlmregP104
  port :vdd => [:xhdl1_thread_regs_0_cpcr3_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_cpcr3_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_cpcr3_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_cpcr3_reg, :rst]
  port :cpcr3_wren => [:xhdl1_thread_regs_0_cpcr3_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_cpcr3_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_cpcr3_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_cpcr3_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_cpcr3_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_cpcr3_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_cpcr3_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_cpcr3_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_cpcr3_reg_scin => [:xhdl1_thread_regs_0_cpcr3_reg, :scin]
  port :cpcr3_d => [:xhdl1_thread_regs_0_cpcr3_reg, :din]
  port [:xhdl1_thread_regs_0_cpcr3_reg, :scout] => :xhdl1_thread_regs_0_cpcr3_reg_scout
  port [:xhdl1_thread_regs_0_cpcr3_reg, :dout] => :xhdl1_thread_regs_0_cpcr3_reg_dout

  instance :xhdl1_thread_regs_0_cpcr4_reg, TriRlmregP105
  port :vdd => [:xhdl1_thread_regs_0_cpcr4_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_cpcr4_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_cpcr4_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_cpcr4_reg, :rst]
  port :cpcr4_wren => [:xhdl1_thread_regs_0_cpcr4_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_cpcr4_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_cpcr4_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_cpcr4_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_cpcr4_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_cpcr4_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_cpcr4_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_cpcr4_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_cpcr4_reg_scin => [:xhdl1_thread_regs_0_cpcr4_reg, :scin]
  port :cpcr4_d => [:xhdl1_thread_regs_0_cpcr4_reg, :din]
  port [:xhdl1_thread_regs_0_cpcr4_reg, :scout] => :xhdl1_thread_regs_0_cpcr4_reg_scout
  port [:xhdl1_thread_regs_0_cpcr4_reg, :dout] => :xhdl1_thread_regs_0_cpcr4_reg_dout

  instance :xhdl1_thread_regs_0_cpcr5_reg, TriRlmregP106
  port :vdd => [:xhdl1_thread_regs_0_cpcr5_reg, :vd]
  port :gnd => [:xhdl1_thread_regs_0_cpcr5_reg, :gd]
  port :clk => [:xhdl1_thread_regs_0_cpcr5_reg, :clk]
  port :rst => [:xhdl1_thread_regs_0_cpcr5_reg, :rst]
  port :cpcr5_wren => [:xhdl1_thread_regs_0_cpcr5_reg, :act]
  port :force_t => [:xhdl1_thread_regs_0_cpcr5_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl1_thread_regs_0_cpcr5_reg, :thold_b]
  port :d_mode => [:xhdl1_thread_regs_0_cpcr5_reg, :d_mode]
  port :pc_iu_sg_0 => [:xhdl1_thread_regs_0_cpcr5_reg, :sg]
  port :delay_lclkr => [:xhdl1_thread_regs_0_cpcr5_reg, :delay_lclkr]
  port :mpw1_b => [:xhdl1_thread_regs_0_cpcr5_reg, :mpw1_b]
  port :mpw2_b => [:xhdl1_thread_regs_0_cpcr5_reg, :mpw2_b]
  port :xhdl1_thread_regs_0_cpcr5_reg_scin => [:xhdl1_thread_regs_0_cpcr5_reg, :scin]
  port :cpcr5_d => [:xhdl1_thread_regs_0_cpcr5_reg, :din]
  port [:xhdl1_thread_regs_0_cpcr5_reg, :scout] => :xhdl1_thread_regs_0_cpcr5_reg_scout
  port [:xhdl1_thread_regs_0_cpcr5_reg, :dout] => :xhdl1_thread_regs_0_cpcr5_reg_dout

  instance :cpcr_we_reg, TriRlmregP29
  port :vdd => [:cpcr_we_reg, :vd]
  port :gnd => [:cpcr_we_reg, :gd]
  port :clk => [:cpcr_we_reg, :clk]
  port :rst => [:cpcr_we_reg, :rst]
  port :tiup => [:cpcr_we_reg, :act]
  port :force_t => [:cpcr_we_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cpcr_we_reg, :thold_b]
  port :d_mode => [:cpcr_we_reg, :d_mode]
  port :pc_iu_sg_0 => [:cpcr_we_reg, :sg]
  port :delay_lclkr => [:cpcr_we_reg, :delay_lclkr]
  port :mpw1_b => [:cpcr_we_reg, :mpw1_b]
  port :mpw2_b => [:cpcr_we_reg, :mpw2_b]
  port :cpcr_we_reg_scin => [:cpcr_we_reg, :scin]
  port :spr_cpcr_we_d => [:cpcr_we_reg, :din]
  port [:cpcr_we_reg, :scout] => :cpcr_we_reg_scout
  port [:cpcr_we_reg, :dout] => :spr_cpcr_we_l2

  instance :cpcr0_reg, TriRlmregP107
  port :vdd => [:cpcr0_reg, :vd]
  port :gnd => [:cpcr0_reg, :gd]
  port :clk => [:cpcr0_reg, :clk]
  port :rst => [:cpcr0_reg, :rst]
  port :cpcr0_wren => [:cpcr0_reg, :act]
  port :force_t => [:cpcr0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cpcr0_reg, :thold_b]
  port :d_mode => [:cpcr0_reg, :d_mode]
  port :pc_iu_sg_0 => [:cpcr0_reg, :sg]
  port :delay_lclkr => [:cpcr0_reg, :delay_lclkr]
  port :mpw1_b => [:cpcr0_reg, :mpw1_b]
  port :mpw2_b => [:cpcr0_reg, :mpw2_b]
  port :cpcr0_reg_scin => [:cpcr0_reg, :scin]
  port :cpcr0_d => [:cpcr0_reg, :din]
  port [:cpcr0_reg, :scout] => :cpcr0_reg_scout
  port [:cpcr0_reg, :dout] => :cpcr0_l2

  instance :cpcr1_reg, TriRlmregP108
  port :vdd => [:cpcr1_reg, :vd]
  port :gnd => [:cpcr1_reg, :gd]
  port :clk => [:cpcr1_reg, :clk]
  port :rst => [:cpcr1_reg, :rst]
  port :cpcr1_wren => [:cpcr1_reg, :act]
  port :force_t => [:cpcr1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cpcr1_reg, :thold_b]
  port :d_mode => [:cpcr1_reg, :d_mode]
  port :pc_iu_sg_0 => [:cpcr1_reg, :sg]
  port :delay_lclkr => [:cpcr1_reg, :delay_lclkr]
  port :mpw1_b => [:cpcr1_reg, :mpw1_b]
  port :mpw2_b => [:cpcr1_reg, :mpw2_b]
  port :cpcr1_reg_scin => [:cpcr1_reg, :scin]
  port :cpcr1_d => [:cpcr1_reg, :din]
  port [:cpcr1_reg, :scout] => :cpcr1_reg_scout
  port [:cpcr1_reg, :dout] => :cpcr1_l2

  instance :iac1_reg, TriRlmregP24
  port :vdd => [:iac1_reg, :vd]
  port :gnd => [:iac1_reg, :gd]
  port :clk => [:iac1_reg, :clk]
  port :rst => [:iac1_reg, :rst]
  port :iac1_wren => [:iac1_reg, :act]
  port :force_t => [:iac1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iac1_reg, :thold_b]
  port :d_mode => [:iac1_reg, :d_mode]
  port :pc_iu_sg_0 => [:iac1_reg, :sg]
  port :delay_lclkr => [:iac1_reg, :delay_lclkr]
  port :mpw1_b => [:iac1_reg, :mpw1_b]
  port :mpw2_b => [:iac1_reg, :mpw2_b]
  port :iac1_reg_scin => [:iac1_reg, :scin]
  port :iac1_d => [:iac1_reg, :din]
  port [:iac1_reg, :scout] => :iac1_reg_scout
  port [:iac1_reg, :dout] => :iac1_l2

  instance :iac2_reg, TriRlmregP24
  port :vdd => [:iac2_reg, :vd]
  port :gnd => [:iac2_reg, :gd]
  port :clk => [:iac2_reg, :clk]
  port :rst => [:iac2_reg, :rst]
  port :iac2_wren => [:iac2_reg, :act]
  port :force_t => [:iac2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iac2_reg, :thold_b]
  port :d_mode => [:iac2_reg, :d_mode]
  port :pc_iu_sg_0 => [:iac2_reg, :sg]
  port :delay_lclkr => [:iac2_reg, :delay_lclkr]
  port :mpw1_b => [:iac2_reg, :mpw1_b]
  port :mpw2_b => [:iac2_reg, :mpw2_b]
  port :iac2_reg_scin => [:iac2_reg, :scin]
  port :iac2_d => [:iac2_reg, :din]
  port [:iac2_reg, :scout] => :iac2_reg_scout
  port [:iac2_reg, :dout] => :iac2_l2

  instance :iac3_reg, TriRlmregP24
  port :vdd => [:iac3_reg, :vd]
  port :gnd => [:iac3_reg, :gd]
  port :clk => [:iac3_reg, :clk]
  port :rst => [:iac3_reg, :rst]
  port :iac3_wren => [:iac3_reg, :act]
  port :force_t => [:iac3_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iac3_reg, :thold_b]
  port :d_mode => [:iac3_reg, :d_mode]
  port :pc_iu_sg_0 => [:iac3_reg, :sg]
  port :delay_lclkr => [:iac3_reg, :delay_lclkr]
  port :mpw1_b => [:iac3_reg, :mpw1_b]
  port :mpw2_b => [:iac3_reg, :mpw2_b]
  port :iac3_reg_scin => [:iac3_reg, :scin]
  port :iac3_d => [:iac3_reg, :din]
  port [:iac3_reg, :scout] => :iac3_reg_scout
  port [:iac3_reg, :dout] => :iac3_l2

  instance :iac4_reg, TriRlmregP24
  port :vdd => [:iac4_reg, :vd]
  port :gnd => [:iac4_reg, :gd]
  port :clk => [:iac4_reg, :clk]
  port :rst => [:iac4_reg, :rst]
  port :iac4_wren => [:iac4_reg, :act]
  port :force_t => [:iac4_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iac4_reg, :thold_b]
  port :d_mode => [:iac4_reg, :d_mode]
  port :pc_iu_sg_0 => [:iac4_reg, :sg]
  port :delay_lclkr => [:iac4_reg, :delay_lclkr]
  port :mpw1_b => [:iac4_reg, :mpw1_b]
  port :mpw2_b => [:iac4_reg, :mpw2_b]
  port :iac4_reg_scin => [:iac4_reg, :scin]
  port :iac4_d => [:iac4_reg, :din]
  port [:iac4_reg, :scout] => :iac4_reg_scout
  port [:iac4_reg, :dout] => :iac4_l2

  instance :iulfsr_reg, TriSerRlmregP
  port :vdd => [:iulfsr_reg, :vd]
  port :gnd => [:iulfsr_reg, :gd]
  port :clk => [:iulfsr_reg, :clk]
  port :rst => [:iulfsr_reg, :rst]
  port :iulfsr_act => [:iulfsr_reg, :act]
  port :force_t => [:iulfsr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iulfsr_reg, :thold_b]
  port :d_mode => [:iulfsr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iulfsr_reg, :sg]
  port :delay_lclkr => [:iulfsr_reg, :delay_lclkr]
  port :mpw1_b => [:iulfsr_reg, :mpw1_b]
  port :mpw2_b => [:iulfsr_reg, :mpw2_b]
  port :iulfsr_reg_scin => [:iulfsr_reg, :scin]
  port :iulfsr_d => [:iulfsr_reg, :din]
  port [:iulfsr_reg, :scout] => :iulfsr_reg_scout
  port [:iulfsr_reg, :dout] => :iulfsr_l2

  instance :iudbg0_reg, TriSerRlmregP109
  port :vdd => [:iudbg0_reg, :vd]
  port :gnd => [:iudbg0_reg, :gd]
  port :clk => [:iudbg0_reg, :clk]
  port :rst => [:iudbg0_reg, :rst]
  port :iudbg0_wren => [:iudbg0_reg, :act]
  port :force_t => [:iudbg0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iudbg0_reg, :thold_b]
  port :d_mode => [:iudbg0_reg, :d_mode]
  port :pc_iu_sg_0 => [:iudbg0_reg, :sg]
  port :delay_lclkr => [:iudbg0_reg, :delay_lclkr]
  port :mpw1_b => [:iudbg0_reg, :mpw1_b]
  port :mpw2_b => [:iudbg0_reg, :mpw2_b]
  port :iudbg0_reg_scin => [:iudbg0_reg, :scin]
  port :iudbg0_d => [:iudbg0_reg, :din]
  port [:iudbg0_reg, :scout] => :iudbg0_reg_scout
  port [:iudbg0_reg, :dout] => :iudbg0_l2

  instance :iudbg0_done_reg, TriRlmlatchP
  port :vdd => [:iudbg0_done_reg, :vd]
  port :gnd => [:iudbg0_done_reg, :gd]
  port :clk => [:iudbg0_done_reg, :clk]
  port :rst => [:iudbg0_done_reg, :rst]
  port :iudbg0_done_wren => [:iudbg0_done_reg, :act]
  port :force_t => [:iudbg0_done_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iudbg0_done_reg, :thold_b]
  port :d_mode => [:iudbg0_done_reg, :d_mode]
  port :pc_iu_sg_0 => [:iudbg0_done_reg, :sg]
  port :delay_lclkr => [:iudbg0_done_reg, :delay_lclkr]
  port :mpw1_b => [:iudbg0_done_reg, :mpw1_b]
  port :mpw2_b => [:iudbg0_done_reg, :mpw2_b]
  port :iudbg0_done_reg_scin => [:iudbg0_done_reg, :scin]
  port :iudbg0_done_d => [:iudbg0_done_reg, :din]
  port [:iudbg0_done_reg, :scout] => :iudbg0_done_reg_scout
  port [:iudbg0_done_reg, :dout] => :iudbg0_done_l2

  instance :iudbg0_exec_reg, TriRlmlatchP
  port :vdd => [:iudbg0_exec_reg, :vd]
  port :gnd => [:iudbg0_exec_reg, :gd]
  port :clk => [:iudbg0_exec_reg, :clk]
  port :rst => [:iudbg0_exec_reg, :rst]
  port :iudbg0_exec_wren => [:iudbg0_exec_reg, :act]
  port :force_t => [:iudbg0_exec_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iudbg0_exec_reg, :thold_b]
  port :d_mode => [:iudbg0_exec_reg, :d_mode]
  port :pc_iu_sg_0 => [:iudbg0_exec_reg, :sg]
  port :delay_lclkr => [:iudbg0_exec_reg, :delay_lclkr]
  port :mpw1_b => [:iudbg0_exec_reg, :mpw1_b]
  port :mpw2_b => [:iudbg0_exec_reg, :mpw2_b]
  port :iudbg0_exec_reg_scin => [:iudbg0_exec_reg, :scin]
  port :iudbg0_exec_d => [:iudbg0_exec_reg, :din]
  port [:iudbg0_exec_reg, :scout] => :iudbg0_exec_reg_scout
  port [:iudbg0_exec_reg, :dout] => :iudbg0_exec_l2

  instance :iudbg1_reg, TriSerRlmregP110
  port :vdd => [:iudbg1_reg, :vd]
  port :gnd => [:iudbg1_reg, :gd]
  port :clk => [:iudbg1_reg, :clk]
  port :rst => [:iudbg1_reg, :rst]
  port :iudbg1_wren => [:iudbg1_reg, :act]
  port :force_t => [:iudbg1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iudbg1_reg, :thold_b]
  port :d_mode => [:iudbg1_reg, :d_mode]
  port :pc_iu_sg_0 => [:iudbg1_reg, :sg]
  port :delay_lclkr => [:iudbg1_reg, :delay_lclkr]
  port :mpw1_b => [:iudbg1_reg, :mpw1_b]
  port :mpw2_b => [:iudbg1_reg, :mpw2_b]
  port :iudbg1_reg_scin => [:iudbg1_reg, :scin]
  port :iudbg1_d => [:iudbg1_reg, :din]
  port [:iudbg1_reg, :scout] => :iudbg1_reg_scout
  port [:iudbg1_reg, :dout] => :iudbg1_l2

  instance :iudbg2_reg, TriSerRlmregP111
  port :vdd => [:iudbg2_reg, :vd]
  port :gnd => [:iudbg2_reg, :gd]
  port :clk => [:iudbg2_reg, :clk]
  port :rst => [:iudbg2_reg, :rst]
  port :iudbg2_wren => [:iudbg2_reg, :act]
  port :force_t => [:iudbg2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iudbg2_reg, :thold_b]
  port :d_mode => [:iudbg2_reg, :d_mode]
  port :pc_iu_sg_0 => [:iudbg2_reg, :sg]
  port :delay_lclkr => [:iudbg2_reg, :delay_lclkr]
  port :mpw1_b => [:iudbg2_reg, :mpw1_b]
  port :mpw2_b => [:iudbg2_reg, :mpw2_b]
  port :iudbg2_reg_scin => [:iudbg2_reg, :scin]
  port :iudbg2_d => [:iudbg2_reg, :din]
  port [:iudbg2_reg, :scout] => :iudbg2_reg_scout
  port [:iudbg2_reg, :dout] => :iudbg2_l2

  instance :iullcr_reg, TriSerRlmregP112
  port :vdd => [:iullcr_reg, :vd]
  port :gnd => [:iullcr_reg, :gd]
  port :clk => [:iullcr_reg, :clk]
  port :rst => [:iullcr_reg, :rst]
  port :iullcr_wren => [:iullcr_reg, :act]
  port :force_t => [:iullcr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iullcr_reg, :thold_b]
  port :d_mode => [:iullcr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iullcr_reg, :sg]
  port :delay_lclkr => [:iullcr_reg, :delay_lclkr]
  port :mpw1_b => [:iullcr_reg, :mpw1_b]
  port :mpw2_b => [:iullcr_reg, :mpw2_b]
  port :iullcr_reg_scin => [:iullcr_reg, :scin]
  port :iullcr_d => [:iullcr_reg, :din]
  port [:iullcr_reg, :scout] => :iullcr_reg_scout
  port [:iullcr_reg, :dout] => :iullcr_l2

  instance :cp_flush_latch, TriSerRlmregP113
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

  instance :spr_msr_gs_latch, TriSerRlmregP113
  port :vdd => [:spr_msr_gs_latch, :vd]
  port :gnd => [:spr_msr_gs_latch, :gd]
  port :clk => [:spr_msr_gs_latch, :clk]
  port :rst => [:spr_msr_gs_latch, :rst]
  port :tiup => [:spr_msr_gs_latch, :act]
  port :force_t => [:spr_msr_gs_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msr_gs_latch, :thold_b]
  port :d_mode => [:spr_msr_gs_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msr_gs_latch, :sg]
  port :delay_lclkr => [:spr_msr_gs_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_gs_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_gs_latch, :mpw2_b]
  port :spr_msr_gs_latch_scin => [:spr_msr_gs_latch, :scin]
  port :spr_msr_gs => [:spr_msr_gs_latch, :din]
  port [:spr_msr_gs_latch, :scout] => :spr_msr_gs_latch_scout
  port [:spr_msr_gs_latch, :dout] => :spr_msr_gs_l2

  instance :spr_msr_pr_latch, TriSerRlmregP113
  port :vdd => [:spr_msr_pr_latch, :vd]
  port :gnd => [:spr_msr_pr_latch, :gd]
  port :clk => [:spr_msr_pr_latch, :clk]
  port :rst => [:spr_msr_pr_latch, :rst]
  port :tiup => [:spr_msr_pr_latch, :act]
  port :force_t => [:spr_msr_pr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msr_pr_latch, :thold_b]
  port :d_mode => [:spr_msr_pr_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msr_pr_latch, :sg]
  port :delay_lclkr => [:spr_msr_pr_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_pr_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_pr_latch, :mpw2_b]
  port :spr_msr_pr_latch_scin => [:spr_msr_pr_latch, :scin]
  port :spr_msr_pr => [:spr_msr_pr_latch, :din]
  port [:spr_msr_pr_latch, :scout] => :spr_msr_pr_latch_scout
  port [:spr_msr_pr_latch, :dout] => :spr_msr_pr_l2

  instance :xu_iu_pri_reg, TriSerRlmregP114
  port :vdd => [:xu_iu_pri_reg, :vd]
  port :gnd => [:xu_iu_pri_reg, :gd]
  port :clk => [:xu_iu_pri_reg, :clk]
  port :rst => [:xu_iu_pri_reg, :rst]
  port :tiup => [:xu_iu_pri_reg, :act]
  port :force_t => [:xu_iu_pri_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xu_iu_pri_reg, :thold_b]
  port :d_mode => [:xu_iu_pri_reg, :d_mode]
  port :pc_iu_sg_0 => [:xu_iu_pri_reg, :sg]
  port :delay_lclkr => [:xu_iu_pri_reg, :delay_lclkr]
  port :mpw1_b => [:xu_iu_pri_reg, :mpw1_b]
  port :mpw2_b => [:xu_iu_pri_reg, :mpw2_b]
  port :xu_iu_pri_reg_scin => [:xu_iu_pri_reg, :scin]
  port :xu_iu_pri => [:xu_iu_pri_reg, :din]
  port [:xu_iu_pri_reg, :scout] => :xu_iu_pri_reg_scout
  port [:xu_iu_pri_reg, :dout] => :xu_iu_pri_l2

  instance :xu_iu_pri_val_reg, TriSerRlmregP113
  port :vdd => [:xu_iu_pri_val_reg, :vd]
  port :gnd => [:xu_iu_pri_val_reg, :gd]
  port :clk => [:xu_iu_pri_val_reg, :clk]
  port :rst => [:xu_iu_pri_val_reg, :rst]
  port :tiup => [:xu_iu_pri_val_reg, :act]
  port :force_t => [:xu_iu_pri_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xu_iu_pri_val_reg, :thold_b]
  port :d_mode => [:xu_iu_pri_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:xu_iu_pri_val_reg, :sg]
  port :delay_lclkr => [:xu_iu_pri_val_reg, :delay_lclkr]
  port :mpw1_b => [:xu_iu_pri_val_reg, :mpw1_b]
  port :mpw2_b => [:xu_iu_pri_val_reg, :mpw2_b]
  port :xu_iu_pri_val_reg_scin => [:xu_iu_pri_val_reg, :scin]
  port :xu_iu_pri_val => [:xu_iu_pri_val_reg, :din]
  port [:xu_iu_pri_val_reg, :scout] => :xu_iu_pri_val_reg_scout
  port [:xu_iu_pri_val_reg, :dout] => :xu_iu_pri_val_l2

  instance :iesr3_reg, TriSerRlmregP115
  port :vdd => [:iesr3_reg, :vd]
  port :gnd => [:iesr3_reg, :gd]
  port :clk => [:iesr3_reg, :clk]
  port :rst => [:iesr3_reg, :rst]
  port :iesr3_wren => [:iesr3_reg, :act]
  port :force_t => [:iesr3_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iesr3_reg, :thold_b]
  port :d_mode => [:iesr3_reg, :d_mode]
  port :pc_iu_sg_0 => [:iesr3_reg, :sg]
  port :delay_lclkr => [:iesr3_reg, :delay_lclkr]
  port :mpw1_b => [:iesr3_reg, :mpw1_b]
  port :mpw2_b => [:iesr3_reg, :mpw2_b]
  port :iesr3_reg_scin => [:iesr3_reg, :scin]
  port :iesr3_d => [:iesr3_reg, :din]
  port [:iesr3_reg, :scout] => :iesr3_reg_scout
  port [:iesr3_reg, :dout] => :iesr3_l2

  instance :iesr1_reg, TriSerRlmregP116
  port :vdd => [:iesr1_reg, :vd]
  port :gnd => [:iesr1_reg, :gd]
  port :clk => [:iesr1_reg, :clk]
  port :rst => [:iesr1_reg, :rst]
  port :iesr1_wren => [:iesr1_reg, :act]
  port :force_t => [:iesr1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iesr1_reg, :thold_b]
  port :d_mode => [:iesr1_reg, :d_mode]
  port :pc_iu_sg_0 => [:iesr1_reg, :sg]
  port :delay_lclkr => [:iesr1_reg, :delay_lclkr]
  port :mpw1_b => [:iesr1_reg, :mpw1_b]
  port :mpw2_b => [:iesr1_reg, :mpw2_b]
  port :iesr1_reg_scin => [:iesr1_reg, :scin]
  port :iesr1_d => [:iesr1_reg, :din]
  port [:iesr1_reg, :scout] => :iesr1_reg_scout
  port [:iesr1_reg, :dout] => :iesr1_l2

  instance :iesr2_reg, TriSerRlmregP116
  port :vdd => [:iesr2_reg, :vd]
  port :gnd => [:iesr2_reg, :gd]
  port :clk => [:iesr2_reg, :clk]
  port :rst => [:iesr2_reg, :rst]
  port :iesr2_wren => [:iesr2_reg, :act]
  port :force_t => [:iesr2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iesr2_reg, :thold_b]
  port :d_mode => [:iesr2_reg, :d_mode]
  port :pc_iu_sg_0 => [:iesr2_reg, :sg]
  port :delay_lclkr => [:iesr2_reg, :delay_lclkr]
  port :mpw1_b => [:iesr2_reg, :mpw1_b]
  port :mpw2_b => [:iesr2_reg, :mpw2_b]
  port :iesr2_reg_scin => [:iesr2_reg, :scin]
  port :iesr2_d => [:iesr2_reg, :din]
  port [:iesr2_reg, :scout] => :iesr2_reg_scout
  port [:iesr2_reg, :dout] => :iesr2_l2

  instance :raise_iss_pri_reg, TriSerRlmregP113
  port :vdd => [:raise_iss_pri_reg, :vd]
  port :gnd => [:raise_iss_pri_reg, :gd]
  port :clk => [:raise_iss_pri_reg, :clk]
  port :rst => [:raise_iss_pri_reg, :rst]
  port :tiup => [:raise_iss_pri_reg, :act]
  port :force_t => [:raise_iss_pri_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:raise_iss_pri_reg, :thold_b]
  port :d_mode => [:raise_iss_pri_reg, :d_mode]
  port :pc_iu_sg_0 => [:raise_iss_pri_reg, :sg]
  port :delay_lclkr => [:raise_iss_pri_reg, :delay_lclkr]
  port :mpw1_b => [:raise_iss_pri_reg, :mpw1_b]
  port :mpw2_b => [:raise_iss_pri_reg, :mpw2_b]
  port :raise_iss_pri_reg_scin => [:raise_iss_pri_reg, :scin]
  port :xu_iu_raise_iss_pri => [:raise_iss_pri_reg, :din]
  port [:raise_iss_pri_reg, :scout] => :raise_iss_pri_reg_scout
  port [:raise_iss_pri_reg, :dout] => :xu_iu_raise_iss_pri_l2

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
    tiup <= lit(1, width: 1)
    slowspr_val_d <= (iu_slowspr_val_in & (~reduce_or((slowspr_tid[3] & cp_flush_l2))))
    slowspr_rw_d <= iu_slowspr_rw_in
    slowspr_etid_d <= iu_slowspr_etid_in
    slowspr_addr_d <= iu_slowspr_addr_in
    slowspr_data_d <= iu_slowspr_data_in
    slowspr_done_d <= iu_slowspr_done_in
    slowspr_tid <= case_expr(iu_slowspr_etid_in, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4),
      3 => lit(1, width: 4)
    }, default: lit(0, width: 4), width: 4)
    iu_slowspr_val_out <= slowspr_val_l2
    iu_slowspr_rw_out <= slowspr_rw_l2
    iu_slowspr_etid_out <= slowspr_etid_l2
    iu_slowspr_addr_out <= slowspr_addr_l2
    iu_slowspr_data_out <= (slowspr_data_l2 | iu_slowspr_data)
    iu_slowspr_done_out <= (slowspr_done_l2 | iu_slowspr_done)
    spr_dec_mask <= immr0_l2
    spr_dec_match <= imr0_l2
    spr_ic_clockgate_dis <= iucr0_l2[15]
    spr_ic_prefetch_dis <= iucr0_l2[14]
    spr_ic_cls <= iucr0_l2[13]
    spr_ic_icbi_ack_en <= iucr0_l2[12]
    spr_ic_bp_config <= iucr0_l2[7..4]
    spr_bp_config <= cat(iucr0_l2[3..0], iucr0_l2[9..8])
    spr_single_issue <= lit(0, width: 1)
    iu_au_t0_config_iucr <= iucr2_l2
    spr_ivpr <= ivpr_l2
    spr_givpr <= givpr_l2
    spr_iac1 <= iac1_l2
    spr_iac2 <= iac2_l2
    spr_iac3 <= iac3_l2
    spr_iac4 <= iac4_l2
    spr_cpcr_we <= spr_cpcr_we_l2
    spr_t0_cpcr2_fx0_cnt <= cpcr2_l2[28..24]
    spr_t0_cpcr2_fx1_cnt <= cpcr2_l2[20..16]
    spr_t0_cpcr2_lq_cnt <= cpcr2_l2[12..8]
    spr_t0_cpcr2_sq_cnt <= cpcr2_l2[4..0]
    spr_t0_cpcr3_fu0_cnt <= cpcr3_l2[20..16]
    spr_t0_cpcr3_fu1_cnt <= cpcr3_l2[12..8]
    spr_t0_cpcr3_cp_cnt <= cpcr3_l2[6..0]
    spr_t0_cpcr4_fx0_cnt <= cpcr4_l2[28..24]
    spr_t0_cpcr4_fx1_cnt <= cpcr4_l2[20..16]
    spr_t0_cpcr4_lq_cnt <= cpcr4_l2[12..8]
    spr_t0_cpcr4_sq_cnt <= cpcr4_l2[4..0]
    spr_t0_cpcr5_fu0_cnt <= cpcr5_l2[20..16]
    spr_t0_cpcr5_fu1_cnt <= cpcr5_l2[12..8]
    spr_t0_cpcr5_cp_cnt <= cpcr5_l2[6..0]
    spr_cpcr0_fx0_cnt <= cpcr0_l2[28..24]
    spr_cpcr0_fx1_cnt <= cpcr0_l2[20..16]
    spr_cpcr0_lq_cnt <= cpcr0_l2[12..8]
    spr_cpcr0_sq_cnt <= cpcr0_l2[4..0]
    spr_cpcr1_fu0_cnt <= cpcr1_l2[20..16]
    spr_cpcr1_fu1_cnt <= cpcr1_l2[12..8]
    spr_t0_low_pri_count <= iucr1_l2[5..0]
    spr_bp_size <= lit(0, width: 2)
    spr_ic_idir_read <= iudbg0_exec_l2
    spr_ic_idir_way <= iudbg0_l2[8..7]
    spr_ic_idir_row <= iudbg0_l2[6..0]
    spr_perf_event_mux_ctrls <= cat(iesr1_l2, iesr2_l2)
    spr_cp_perf_event_mux_ctrls <= iesr3_l2
    slowspr_val_act <= (slowspr_val_d | slowspr_val_l2)
    ivpr_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(63, width: 10)))
    givpr_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x1bf, width: 10)))
    immr0_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x371, width: 10)))
    imr0_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x370, width: 10)))
    iulfsr_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x37b, width: 10)))
    iudbg0_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x378, width: 10)))
    iudbg1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x379, width: 10)))
    iudbg2_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x37a, width: 10)))
    iullcr_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x37c, width: 10)))
    iucr0_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x3f3, width: 10)))
    cpcr0_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x330, width: 10)))
    cpcr1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x331, width: 10)))
    eheir_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(52, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    iucr1_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x373, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    iucr2_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x374, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    ppr32_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x382, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    cpcr2_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x332, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    cpcr3_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x334, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    cpcr4_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x335, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    cpcr5_sel <= ((slowspr_val_l2 & (slowspr_addr_l2 == lit(0x336, width: 10))) & (slowspr_etid_l2 == lit(0, width: 2)))
    iac1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x138, width: 10)))
    iac2_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x139, width: 10)))
    iac3_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x13a, width: 10)))
    iac4_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x13b, width: 10)))
    iesr3_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x39c, width: 10)))
    iesr1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x392, width: 10)))
    iesr2_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x393, width: 10)))
    _iu_slowspr_done_1 = (((((((ivpr_sel | givpr_sel) | immr0_sel) | imr0_sel) | iulfsr_sel) | iullcr_sel) | iucr0_sel) | iudbg0_sel)
    _iu_slowspr_done_2 = ((((_iu_slowspr_done_1 | iudbg1_sel) | iudbg2_sel) | reduce_or(eheir_sel)) | reduce_or(iucr1_sel))
    _iu_slowspr_done_3 = (((((_iu_slowspr_done_2 | reduce_or(iucr2_sel)) | reduce_or(ppr32_sel)) | iac1_sel) | iac2_sel) | iac3_sel)
    _iu_slowspr_done_4 = (((((_iu_slowspr_done_3 | iac4_sel) | cpcr0_sel) | cpcr1_sel) | reduce_or(cpcr2_sel)) | reduce_or(cpcr3_sel))
    _iu_slowspr_done_5 = ((((_iu_slowspr_done_4 | reduce_or(cpcr4_sel)) | reduce_or(cpcr5_sel)) | iesr3_sel) | iesr1_sel)
    iu_slowspr_done <= (_iu_slowspr_done_5 | iesr2_sel)
    priv_mode <= (~spr_msr_pr_l2)
    hypv_mode <= ((~spr_msr_pr_l2) & (~spr_msr_gs_l2))
    _lo_pri_6 = (((ppr32_l2 == lit(0, width: 3)) | (ppr32_l2 == lit(1, width: 3))) | (ppr32_l2 == lit(2, width: 3)))
    lo_pri <= ((~xu_iu_raise_iss_pri_l2) & _lo_pri_6)
    _hi_pri_7 = ((ppr32_l2 == lit(5, width: 3)) & ((iucr1_l2[13..12] == lit(0, width: 2)) | (iucr1_l2[13..12] == lit(1, width: 2))))
    _hi_pri_8 = (((iucr1_l2[13..12] == lit(0, width: 2)) | (iucr1_l2[13..12] == lit(1, width: 2))) | (iucr1_l2[13..12] == lit(2, width: 2)))
    _hi_pri_9 = ((((ppr32_l2 == lit(4, width: 3)) & (iucr1_l2[13..12] == lit(0, width: 2))) | _hi_pri_7) | ((ppr32_l2 == lit(6, width: 3)) & _hi_pri_8))
    hi_pri <= (_hi_pri_9 | (ppr32_l2 == lit(7, width: 3)))
    spr_high_pri_mask <= hi_pri
    spr_med_pri_mask <= ((~hi_pri) & (~lo_pri))
    iudbg0_exec_wren <= (iudbg0_wren | iudbg0_exec_l2)
    iudbg0_done_wren <= (iudbg0_wren | ic_spr_idir_done)
    iudbg1_wren <= ic_spr_idir_done
    iudbg2_wren <= ic_spr_idir_done
    ivpr_wren <= (ivpr_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    givpr_wren <= (givpr_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    immr0_wren <= (immr0_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    imr0_wren <= (imr0_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iulfsr_wren <= (iulfsr_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iudbg0_wren <= (iudbg0_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iullcr_wren <= (iullcr_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iucr0_wren <= (iucr0_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    eheir_wren <= (((slowspr_rw_l2 == lit(0, width: 1)) & eheir_sel) | iu_spr_eheir_update)
    iucr1_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & iucr1_sel)
    iucr2_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & iucr2_sel)
    iac1_wren <= (iac1_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iac2_wren <= (iac2_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iac3_wren <= (iac3_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iac4_wren <= (iac4_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    cpcr0_wren <= (cpcr0_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    cpcr1_wren <= (cpcr1_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    cpcr2_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & cpcr2_sel)
    cpcr3_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & cpcr3_sel)
    cpcr4_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & cpcr4_sel)
    cpcr5_wren <= ((slowspr_rw_l2 == lit(0, width: 1)).replicate(1) & cpcr5_sel)
    iesr3_wren <= (iesr3_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iesr1_wren <= (iesr1_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    iesr2_wren <= (iesr2_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    _ppr32_wren_10 = ((((ppr32_d == lit(1, width: 3)) & priv_mode) | (ppr32_d == lit(2, width: 3))) | (ppr32_d == lit(3, width: 3)))
    _ppr32_wren_11 = ((_ppr32_wren_10 | (ppr32_d == lit(4, width: 3))) | ((ppr32_d == lit(5, width: 3)) & priv_mode))
    _ppr32_wren_12 = ((_ppr32_wren_11 | ((ppr32_d == lit(6, width: 3)) & priv_mode)) | ((ppr32_d == lit(7, width: 3)) & hypv_mode))
    ppr32_wren <= (((ppr32_sel & (slowspr_rw_l2 == lit(0, width: 1))) | xu_iu_pri_val_l2) & _ppr32_wren_12)
    ivpr_d <= slowspr_data_l2[63..12]
    givpr_d <= slowspr_data_l2[63..12]
    immr0_d <= (lit(0xffffffff, width: 32) & slowspr_data_l2[31..0])
    imr0_d <= (lit(0xffffffff, width: 32) & slowspr_data_l2[31..0])
    iulfsr <= iulfsr_l2[31..4]
    _iulfsr_d_13 = cat(
      (((((iulfsr[0] ^ iulfsr[1]) ^ iulfsr[2]) ^ iulfsr[3]) ^ iulfsr[4]) ^ iulfsr[20]), iulfsr[27..1],
      iulfsr_l2[3..0]
    )
    iulfsr_d <= mux((iulfsr_wren == lit(1, width: 1)), (lit(0xffffffff, width: 32) & slowspr_data_l2[31..0]), _iulfsr_d_13)
    iulfsr_act <= iulfsr_wren
    iudbg0_d <= (lit(0x1ff, width: 9) & slowspr_data_l2[14..6])
    iudbg0_exec_d <= mux((iudbg0_wren == lit(1, width: 1)), slowspr_data_l2[1], lit(0, width: 1))
    iudbg0_done_d <= mux((iudbg0_wren == lit(1, width: 1)), slowspr_data_l2[0], ic_spr_idir_done)
    _iudbg1_d_14 = cat(
      ic_spr_idir_lru, ic_spr_idir_parity, ic_spr_idir_endian, lit(0, width: 2), ic_spr_idir_valid
    )
    iudbg1_d <= (lit(0x7f9, width: 11) & _iudbg1_d_14)
    iudbg2_d <= (lit(0x1fffffff, width: 29) & ic_spr_idir_tag)
    iullcr_d <= (lit(0x3c3f1, width: 18) & slowspr_data_l2[17..0])
    iucr0_d <= (lit(0xf3ff, width: 16) & cat(slowspr_data_l2[15..14], iucr0_l2[13], slowspr_data_l2[12..0]))
    eheir_d <= mux((iu_spr_eheir_update == lit(1, width: 1)), iu_spr_t0_eheir, slowspr_data_l2[31..0])
    iucr1_d <= (lit(0x303f, width: 14) & slowspr_data_l2[13..0])
    iucr2_d <= (lit(255, width: 8) & slowspr_data_l2[31..24])
    ppr32_d <= mux((xu_iu_pri_val_l2 == lit(1, width: 1)), (lit(7, width: 3) & xu_iu_pri_l2), (lit(7, width: 3) & slowspr_data_l2[20..18]))
    _spr_cpcr_we_d_15 = (((((~slowspr_etid_l2[0]) & cpcr0_wren) | ((~slowspr_etid_l2[0]) & cpcr1_wren)) | cpcr2_wren) | cpcr3_wren)
    spr_cpcr_we_d <= ((_spr_cpcr_we_d_15 | cpcr4_wren) | cpcr5_wren)
    cpcr0_d <= cat(
      lit(0, width: 3), slowspr_data_l2[28..24], lit(0, width: 3), slowspr_data_l2[20..16],
      lit(0, width: 3), slowspr_data_l2[12..8], lit(0, width: 3), slowspr_data_l2[4..0]
    )
    cpcr1_d <= cat(
      lit(0, width: 11), slowspr_data_l2[20..16], lit(0, width: 3), slowspr_data_l2[12..8],
      lit(0, width: 8)
    )
    cpcr2_d <= cat(
      lit(0, width: 3), slowspr_data_l2[28..24], lit(0, width: 3), slowspr_data_l2[20..16],
      lit(0, width: 3), slowspr_data_l2[12..8], lit(0, width: 3), slowspr_data_l2[4..0]
    )
    cpcr3_d <= cat(
      lit(0, width: 11), slowspr_data_l2[20..16], lit(0, width: 3), slowspr_data_l2[12..8],
      lit(0, width: 1), slowspr_data_l2[6..0]
    )
    cpcr4_d <= cat(
      lit(0, width: 3), slowspr_data_l2[28..24], lit(0, width: 3), slowspr_data_l2[20..16],
      lit(0, width: 3), slowspr_data_l2[12..8], lit(0, width: 3), slowspr_data_l2[4..0]
    )
    cpcr5_d <= cat(
      lit(0, width: 11), slowspr_data_l2[20..16], lit(0, width: 3), slowspr_data_l2[12..8],
      lit(0, width: 1), slowspr_data_l2[6..0]
    )
    iac1_d <= slowspr_data_l2[63..2]
    iac2_d <= slowspr_data_l2[63..2]
    iac3_d <= slowspr_data_l2[63..2]
    iac4_d <= slowspr_data_l2[63..2]
    iesr3_d <= slowspr_data_l2[31..0]
    iesr1_d <= (lit(0xffffff, width: 24) & slowspr_data_l2[31..8])
    iesr2_d <= (lit(0xffffff, width: 24) & slowspr_data_l2[31..8])
    ivpr_rden <= (ivpr_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    givpr_rden <= (givpr_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    immr0_rden <= (immr0_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    imr0_rden <= (imr0_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iulfsr_rden <= (iulfsr_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iudbg0_rden <= (iudbg0_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iudbg1_rden <= (iudbg1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iudbg2_rden <= (iudbg2_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iullcr_rden <= (iullcr_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iucr0_rden <= (iucr0_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    eheir_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & eheir_sel)
    iucr1_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & iucr1_sel)
    iucr2_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & iucr2_sel)
    ppr32_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & ppr32_sel)
    iac1_rden <= (iac1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iac2_rden <= (iac2_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iac3_rden <= (iac3_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iac4_rden <= (iac4_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    cpcr0_rden <= (cpcr0_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    cpcr1_rden <= (cpcr1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    cpcr2_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & cpcr2_sel)
    cpcr3_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & cpcr3_sel)
    cpcr4_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & cpcr4_sel)
    cpcr5_rden <= ((slowspr_rw_l2 == lit(1, width: 1)).replicate(1) & cpcr5_sel)
    iesr3_rden <= (iesr3_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iesr1_rden <= (iesr1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iesr2_rden <= (iesr2_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    iudbg0 <= cat(lit(0, width: 17), iudbg0_l2, lit(0, width: 4), iudbg0_exec_l2, iudbg0_done_l2)
    iudbg1 <= cat(lit(0, width: 21), iudbg1_l2)
    iudbg2 <= cat(lit(0, width: 3), iudbg2_l2)
    iullcr <= cat(lit(0, width: 14), iullcr_l2)
    iucr0 <= cat(lit(0, width: 16), iucr0_l2)
    eheir <= (eheir_rden.replicate(32) & eheir_l2)
    iucr1 <= (iucr1_rden.replicate(32) & cat(lit(0, width: 18), iucr1_l2))
    iucr2 <= (iucr2_rden.replicate(32) & cat(iucr2_l2, lit(0, width: 24)))
    ppr32 <= (ppr32_rden.replicate(32) & cat(lit(0, width: 11), ppr32_l2, lit(0, width: 18)))
    _cpcr0_16 = cat(
      lit(0, width: 3), cpcr0_l2[28..24], lit(0, width: 3), cpcr0_l2[20..16], lit(0, width: 3),
      cpcr0_l2[12..8], lit(0, width: 3), cpcr0_l2[4..0]
    )
    cpcr0 <= (cpcr0_rden.replicate(32) & _cpcr0_16)
    cpcr1 <= (cpcr1_rden.replicate(32) & cat(lit(0, width: 11), cpcr1_l2[20..16], lit(0, width: 3), cpcr1_l2[12..8], lit(0, width: 8)))
    _cpcr2_17 = cat(
      lit(0, width: 3), cpcr2_l2[28..24], lit(0, width: 3), cpcr2_l2[20..16], lit(0, width: 3),
      cpcr2_l2[12..8], lit(0, width: 3), cpcr2_l2[4..0]
    )
    cpcr2 <= (cpcr2_rden.replicate(32) & _cpcr2_17)
    _cpcr3_18 = cat(
      lit(0, width: 11), cpcr3_l2[20..16], lit(0, width: 3), cpcr3_l2[12..8], lit(0, width: 1),
      cpcr3_l2[6..0]
    )
    cpcr3 <= (cpcr3_rden.replicate(32) & _cpcr3_18)
    _cpcr4_19 = cat(
      lit(0, width: 3), cpcr4_l2[28..24], lit(0, width: 3), cpcr4_l2[20..16], lit(0, width: 3),
      cpcr4_l2[12..8], lit(0, width: 3), cpcr4_l2[4..0]
    )
    cpcr4 <= (cpcr4_rden.replicate(32) & _cpcr4_19)
    _cpcr5_20 = cat(
      lit(0, width: 11), cpcr5_l2[20..16], lit(0, width: 3), cpcr5_l2[12..8], lit(0, width: 1),
      cpcr5_l2[6..0]
    )
    cpcr5 <= (cpcr5_rden.replicate(32) & _cpcr5_20)
    _siv_21 = cat(
      slowspr_val_reg_scout, slowspr_rw_reg_scout, slowspr_etid_reg_scout, slowspr_addr_reg_scout,
      slowspr_data_reg_scout, slowspr_done_reg_scout, ivpr_reg_scout, givpr_reg_scout,
      immr0a_reg_scout, immr0b_reg_scout, imr0_reg_scout, iucr0_reg_scout,
      xhdl1_thread_regs_0_eheir_reg_scout, xhdl1_thread_regs_0_iucr1_reg_scout,
      xhdl1_thread_regs_0_iucr2_reg_scout, xhdl1_thread_regs_0_ppr32_reg_scout, iac1_reg_scout,
      iac2_reg_scout, iac3_reg_scout, iac4_reg_scout, cpcr_we_reg_scout, cpcr0_reg_scout,
      cpcr1_reg_scout, xhdl1_thread_regs_0_cpcr2_reg_scout, xhdl1_thread_regs_0_cpcr3_reg_scout,
      xhdl1_thread_regs_0_cpcr4_reg_scout, xhdl1_thread_regs_0_cpcr5_reg_scout, iulfsr_reg_scout,
      iudbg0_reg_scout, iudbg1_reg_scout, iudbg2_reg_scout, iudbg0_exec_reg_scout,
      iudbg0_done_reg_scout, iullcr_reg_scout, cp_flush_latch_scout, spr_msr_gs_latch_scout,
      spr_msr_pr_latch_scout, xu_iu_pri_reg_scout, xu_iu_pri_val_reg_scout, iesr3_reg_scout,
      iesr1_reg_scout, iesr2_reg_scout
    )
    siv <= cat(scan_in, _siv_21)
    scan_out <= raise_iss_pri_reg_scout
    slowspr_val_reg_scin <= scan_in
    slowspr_rw_reg_scin <= slowspr_val_reg_scout
    slowspr_etid_reg_scin <= cat(slowspr_rw_reg_scout, slowspr_etid_reg_scout[1])
    slowspr_addr_reg_scin <= cat(slowspr_etid_reg_scout[0], slowspr_addr_reg_scout[9..1])
    slowspr_data_reg_scin <= cat(slowspr_addr_reg_scout[0], slowspr_data_reg_scout[63..1])
    slowspr_done_reg_scin <= slowspr_data_reg_scout[0]
    ivpr_reg_scin <= cat(slowspr_done_reg_scout, ivpr_reg_scout[51..1])
    givpr_reg_scin <= cat(ivpr_reg_scout[0], givpr_reg_scout[51..1])
    immr0a_reg_scin <= cat(givpr_reg_scout[0], immr0a_reg_scout[15..1])
    immr0a_reg_din <= immr0_d[31..16]
    immr0b_reg_scin <= cat(immr0a_reg_scout[0], immr0b_reg_scout[15..1])
    immr0b_reg_din <= immr0_d[15..0]
    imr0_reg_scin <= cat(immr0b_reg_scout[0], imr0_reg_scout[31..1])
    iucr0_reg_scin <= cat(imr0_reg_scout[0], iucr0_reg_scout[15..1])
    xhdl1_thread_regs_0_eheir_reg_scin <= cat(iucr0_reg_scout[0], xhdl1_thread_regs_0_eheir_reg_scout[31..1])
    eheir_l2 <= xhdl1_thread_regs_0_eheir_reg_dout
    xhdl1_thread_regs_0_iucr1_reg_scin <= cat(xhdl1_thread_regs_0_eheir_reg_scout[0], xhdl1_thread_regs_0_iucr1_reg_scout[13..1])
    iucr1_l2 <= xhdl1_thread_regs_0_iucr1_reg_dout
    xhdl1_thread_regs_0_iucr2_reg_scin <= cat(xhdl1_thread_regs_0_iucr1_reg_scout[0], xhdl1_thread_regs_0_iucr2_reg_scout[7..1])
    iucr2_l2 <= xhdl1_thread_regs_0_iucr2_reg_dout
    xhdl1_thread_regs_0_ppr32_reg_scin <= cat(xhdl1_thread_regs_0_iucr2_reg_scout[0], xhdl1_thread_regs_0_ppr32_reg_scout[2..1])
    ppr32_l2 <= xhdl1_thread_regs_0_ppr32_reg_dout
    xhdl1_thread_regs_0_cpcr2_reg_scin <= cat(cpcr1_reg_scout[0], xhdl1_thread_regs_0_cpcr2_reg_scout[31..1])
    cpcr2_l2 <= xhdl1_thread_regs_0_cpcr2_reg_dout
    xhdl1_thread_regs_0_cpcr3_reg_scin <= cat(xhdl1_thread_regs_0_cpcr2_reg_scout[0], xhdl1_thread_regs_0_cpcr3_reg_scout[31..1])
    cpcr3_l2 <= xhdl1_thread_regs_0_cpcr3_reg_dout
    xhdl1_thread_regs_0_cpcr4_reg_scin <= cat(xhdl1_thread_regs_0_cpcr3_reg_scout[0], xhdl1_thread_regs_0_cpcr4_reg_scout[31..1])
    cpcr4_l2 <= xhdl1_thread_regs_0_cpcr4_reg_dout
    xhdl1_thread_regs_0_cpcr5_reg_scin <= cat(xhdl1_thread_regs_0_cpcr4_reg_scout[0], xhdl1_thread_regs_0_cpcr5_reg_scout[31..1])
    cpcr5_l2 <= xhdl1_thread_regs_0_cpcr5_reg_dout
    cpcr_we_reg_scin <= iac4_reg_scout[0]
    cpcr0_reg_scin <= cat(cpcr_we_reg_scout, cpcr0_reg_scout[31..1])
    cpcr1_reg_scin <= cat(cpcr0_reg_scout[0], cpcr1_reg_scout[31..1])
    iac1_reg_scin <= cat(xhdl1_thread_regs_0_ppr32_reg_scout[0], iac1_reg_scout[61..1])
    iac2_reg_scin <= cat(iac1_reg_scout[0], iac2_reg_scout[61..1])
    iac3_reg_scin <= cat(iac2_reg_scout[0], iac3_reg_scout[61..1])
    iac4_reg_scin <= cat(iac3_reg_scout[0], iac4_reg_scout[61..1])
    iulfsr_reg_scin <= cat(xhdl1_thread_regs_0_cpcr5_reg_scout[0], iulfsr_reg_scout[31..1])
    iudbg0_reg_scin <= cat(iulfsr_reg_scout[0], iudbg0_reg_scout[8..1])
    iudbg0_done_reg_scin <= iudbg0_exec_reg_scout
    iudbg0_exec_reg_scin <= iudbg2_reg_scout[0]
    iudbg1_reg_scin <= cat(iudbg0_reg_scout[0], iudbg1_reg_scout[10..1])
    iudbg2_reg_scin <= cat(iudbg1_reg_scout[0], iudbg2_reg_scout[28..1])
    iullcr_reg_scin <= cat(iudbg0_done_reg_scout, iullcr_reg_scout[17..1])
    cp_flush_latch_scin <= iullcr_reg_scout[0]
    spr_msr_gs_latch_scin <= cp_flush_latch_scout
    spr_msr_pr_latch_scin <= spr_msr_gs_latch_scout
    xu_iu_pri_reg_scin <= cat(spr_msr_pr_latch_scout, xu_iu_pri_reg_scout[2..1])
    xu_iu_pri_val_reg_scin <= xu_iu_pri_reg_scout[0]
    iesr3_reg_scin <= cat(xu_iu_pri_val_reg_scout, iesr3_reg_scout[31..1])
    iesr1_reg_scin <= cat(iesr3_reg_scout[0], iesr1_reg_scout[23..1])
    iesr2_reg_scin <= cat(iesr1_reg_scout[0], iesr2_reg_scout[23..1])
    raise_iss_pri_reg_scin <= iesr2_reg_scout[0]
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    _iu_slowspr_data_31_0_22 = cat(
      iac1_31_31, iac1_30_30, iac1_29_29, iac1_28_28, iac1_27_27, iac1_26_26, iac1_25_25, iac1_24_24,
      iac1_23_23, iac1_22_22, iac1_21_21, iac1_20_20, iac1_19_19, iac1_18_18, iac1_17_17, iac1_16_16,
      iac1_15_15, iac1_14_14, iac1_13_13, iac1_12_12, iac1_11_11, iac1_10_10, iac1_9_9, iac1_8_8,
      iac1_7_7, iac1_6_6, iac1_5_5, iac1_4_4, iac1_3_3, iac1_2_2, lit(0, width: 2)
    )
    _iu_slowspr_data_31_0_23 = cat(
      iac2_31_31, iac2_30_30, iac2_29_29, iac2_28_28, iac2_27_27, iac2_26_26, iac2_25_25, iac2_24_24,
      iac2_23_23, iac2_22_22, iac2_21_21, iac2_20_20, iac2_19_19, iac2_18_18, iac2_17_17, iac2_16_16,
      iac2_15_15, iac2_14_14, iac2_13_13, iac2_12_12, iac2_11_11, iac2_10_10, iac2_9_9, iac2_8_8,
      iac2_7_7, iac2_6_6, iac2_5_5, iac2_4_4, iac2_3_3, iac2_2_2, lit(0, width: 2)
    )
    _iu_slowspr_data_31_0_24 = cat(
      iac3_31_31, iac3_30_30, iac3_29_29, iac3_28_28, iac3_27_27, iac3_26_26, iac3_25_25, iac3_24_24,
      iac3_23_23, iac3_22_22, iac3_21_21, iac3_20_20, iac3_19_19, iac3_18_18, iac3_17_17, iac3_16_16,
      iac3_15_15, iac3_14_14, iac3_13_13, iac3_12_12, iac3_11_11, iac3_10_10, iac3_9_9, iac3_8_8,
      iac3_7_7, iac3_6_6, iac3_5_5, iac3_4_4, iac3_3_3, iac3_2_2, lit(0, width: 2)
    )
    _iu_slowspr_data_31_0_25 = cat(
      iac4_31_31, iac4_30_30, iac4_29_29, iac4_28_28, iac4_27_27, iac4_26_26, iac4_25_25, iac4_24_24,
      iac4_23_23, iac4_22_22, iac4_21_21, iac4_20_20, iac4_19_19, iac4_18_18, iac4_17_17, iac4_16_16,
      iac4_15_15, iac4_14_14, iac4_13_13, iac4_12_12, iac4_11_11, iac4_10_10, iac4_9_9, iac4_8_8,
      iac4_7_7, iac4_6_6, iac4_5_5, iac4_4_4, iac4_3_3, iac4_2_2, lit(0, width: 2)
    )
    _iu_slowspr_data_31_0_26 = mux((iesr1_rden == lit(1, width: 1)), cat(iesr1_l2, lit(0, width: 8)), mux((iesr2_rden == lit(1, width: 1)), cat(iesr2_l2, lit(0, width: 8)), lit(0, width: 32)))
    _iu_slowspr_data_31_0_27 = mux((iac4_rden == lit(1, width: 1)), _iu_slowspr_data_31_0_25, mux((iesr3_rden == lit(1, width: 1)), iesr3_l2, _iu_slowspr_data_31_0_26))
    _iu_slowspr_data_31_0_28 = mux((iac2_rden == lit(1, width: 1)), _iu_slowspr_data_31_0_23, mux((iac3_rden == lit(1, width: 1)), _iu_slowspr_data_31_0_24, _iu_slowspr_data_31_0_27))
    _iu_slowspr_data_31_0_29 = mux((cpcr5_rden == lit(1, width: 1)), cpcr5, mux((iac1_rden == lit(1, width: 1)), _iu_slowspr_data_31_0_22, _iu_slowspr_data_31_0_28))
    _iu_slowspr_data_31_0_30 = mux((cpcr3_rden == lit(1, width: 1)), cpcr3, mux((cpcr4_rden == lit(1, width: 1)), cpcr4, _iu_slowspr_data_31_0_29))
    _iu_slowspr_data_31_0_31 = mux((cpcr1_rden == lit(1, width: 1)), cpcr1, mux((cpcr2_rden == lit(1, width: 1)), cpcr2, _iu_slowspr_data_31_0_30))
    _iu_slowspr_data_31_0_32 = mux((ppr32_rden == lit(1, width: 1)), ppr32, mux((cpcr0_rden == lit(1, width: 1)), cpcr0, _iu_slowspr_data_31_0_31))
    _iu_slowspr_data_31_0_33 = mux((iucr1_rden == lit(1, width: 1)), iucr1, mux((iucr2_rden == lit(1, width: 1)), iucr2, _iu_slowspr_data_31_0_32))
    _iu_slowspr_data_31_0_34 = mux((iucr0_rden == lit(1, width: 1)), iucr0, mux((eheir_rden == lit(1, width: 1)), eheir, _iu_slowspr_data_31_0_33))
    _iu_slowspr_data_31_0_35 = mux((iudbg2_rden == lit(1, width: 1)), iudbg2, mux((iullcr_rden == lit(1, width: 1)), iullcr, _iu_slowspr_data_31_0_34))
    _iu_slowspr_data_31_0_36 = mux((iudbg0_rden == lit(1, width: 1)), iudbg0, mux((iudbg1_rden == lit(1, width: 1)), iudbg1, _iu_slowspr_data_31_0_35))
    _iu_slowspr_data_31_0_37 = mux((imr0_rden == lit(1, width: 1)), imr0_l2, mux((iulfsr_rden == lit(1, width: 1)), iulfsr_l2, _iu_slowspr_data_31_0_36))
    _iu_slowspr_data_31_0_38 = mux((givpr_rden == lit(1, width: 1)), cat(givpr_l2[19..0], lit(0, width: 12)), mux((immr0_rden == lit(1, width: 1)), immr0_l2, _iu_slowspr_data_31_0_37))
    iu_slowspr_data_31_0 <= mux((ivpr_rden == lit(1, width: 1)), cat(ivpr_l2[19..0], lit(0, width: 12)), _iu_slowspr_data_31_0_38)
    _iu_slowspr_data_63_32_39 = cat(
      iac1_63_63, iac1_62_62, iac1_61_61, iac1_60_60, iac1_59_59, iac1_58_58, iac1_57_57, iac1_56_56,
      iac1_55_55, iac1_54_54, iac1_53_53, iac1_52_52, iac1_51_51, iac1_50_50, iac1_49_49, iac1_48_48,
      iac1_47_47, iac1_46_46, iac1_45_45, iac1_44_44, iac1_43_43, iac1_42_42, iac1_41_41, iac1_40_40,
      iac1_39_39, iac1_38_38, iac1_37_37, iac1_36_36, iac1_35_35, iac1_34_34, iac1_33_33, iac1_32_32
    )
    _iu_slowspr_data_63_32_40 = cat(
      iac2_63_63, iac2_62_62, iac2_61_61, iac2_60_60, iac2_59_59, iac2_58_58, iac2_57_57, iac2_56_56,
      iac2_55_55, iac2_54_54, iac2_53_53, iac2_52_52, iac2_51_51, iac2_50_50, iac2_49_49, iac2_48_48,
      iac2_47_47, iac2_46_46, iac2_45_45, iac2_44_44, iac2_43_43, iac2_42_42, iac2_41_41, iac2_40_40,
      iac2_39_39, iac2_38_38, iac2_37_37, iac2_36_36, iac2_35_35, iac2_34_34, iac2_33_33, iac2_32_32
    )
    _iu_slowspr_data_63_32_41 = cat(
      iac3_63_63, iac3_62_62, iac3_61_61, iac3_60_60, iac3_59_59, iac3_58_58, iac3_57_57, iac3_56_56,
      iac3_55_55, iac3_54_54, iac3_53_53, iac3_52_52, iac3_51_51, iac3_50_50, iac3_49_49, iac3_48_48,
      iac3_47_47, iac3_46_46, iac3_45_45, iac3_44_44, iac3_43_43, iac3_42_42, iac3_41_41, iac3_40_40,
      iac3_39_39, iac3_38_38, iac3_37_37, iac3_36_36, iac3_35_35, iac3_34_34, iac3_33_33, iac3_32_32
    )
    _iu_slowspr_data_63_32_42 = cat(
      iac4_63_63, iac4_62_62, iac4_61_61, iac4_60_60, iac4_59_59, iac4_58_58, iac4_57_57, iac4_56_56,
      iac4_55_55, iac4_54_54, iac4_53_53, iac4_52_52, iac4_51_51, iac4_50_50, iac4_49_49, iac4_48_48,
      iac4_47_47, iac4_46_46, iac4_45_45, iac4_44_44, iac4_43_43, iac4_42_42, iac4_41_41, iac4_40_40,
      iac4_39_39, iac4_38_38, iac4_37_37, iac4_36_36, iac4_35_35, iac4_34_34, iac4_33_33, iac4_32_32
    )
    _iu_slowspr_data_63_32_43 = mux((iac3_rden == lit(1, width: 1)), _iu_slowspr_data_63_32_41, mux((iac4_rden == lit(1, width: 1)), _iu_slowspr_data_63_32_42, lit(0, width: 32)))
    _iu_slowspr_data_63_32_44 = mux((iac1_rden == lit(1, width: 1)), _iu_slowspr_data_63_32_39, mux((iac2_rden == lit(1, width: 1)), _iu_slowspr_data_63_32_40, _iu_slowspr_data_63_32_43))
    iu_slowspr_data_63_32 <= mux((ivpr_rden == lit(1, width: 1)), ivpr_l2[51..20], mux((givpr_rden == lit(1, width: 1)), givpr_l2[51..20], _iu_slowspr_data_63_32_44))
    iu_slowspr_data <= cat(iu_slowspr_data_63_32, iu_slowspr_data_31_0)
    iac1_2_2 <= iac1_l2[0]
    iac1_3_3 <= iac1_l2[1]
    iac1_4_4 <= iac1_l2[2]
    iac1_5_5 <= iac1_l2[3]
    iac1_6_6 <= iac1_l2[4]
    iac1_7_7 <= iac1_l2[5]
    iac1_8_8 <= iac1_l2[6]
    iac1_9_9 <= iac1_l2[7]
    iac1_10_10 <= iac1_l2[8]
    iac1_11_11 <= iac1_l2[9]
    iac1_12_12 <= iac1_l2[10]
    iac1_13_13 <= iac1_l2[11]
    iac1_14_14 <= iac1_l2[12]
    iac1_15_15 <= iac1_l2[13]
    iac1_16_16 <= iac1_l2[14]
    iac1_17_17 <= iac1_l2[15]
    iac1_18_18 <= iac1_l2[16]
    iac1_19_19 <= iac1_l2[17]
    iac1_20_20 <= iac1_l2[18]
    iac1_21_21 <= iac1_l2[19]
    iac1_22_22 <= iac1_l2[20]
    iac1_23_23 <= iac1_l2[21]
    iac1_24_24 <= iac1_l2[22]
    iac1_25_25 <= iac1_l2[23]
    iac1_26_26 <= iac1_l2[24]
    iac1_27_27 <= iac1_l2[25]
    iac1_28_28 <= iac1_l2[26]
    iac1_29_29 <= iac1_l2[27]
    iac1_30_30 <= iac1_l2[28]
    iac1_31_31 <= iac1_l2[29]
    iac1_32_32 <= iac1_l2[30]
    iac1_33_33 <= iac1_l2[31]
    iac1_34_34 <= iac1_l2[32]
    iac1_35_35 <= iac1_l2[33]
    iac1_36_36 <= iac1_l2[34]
    iac1_37_37 <= iac1_l2[35]
    iac1_38_38 <= iac1_l2[36]
    iac1_39_39 <= iac1_l2[37]
    iac1_40_40 <= iac1_l2[38]
    iac1_41_41 <= iac1_l2[39]
    iac1_42_42 <= iac1_l2[40]
    iac1_43_43 <= iac1_l2[41]
    iac1_44_44 <= iac1_l2[42]
    iac1_45_45 <= iac1_l2[43]
    iac1_46_46 <= iac1_l2[44]
    iac1_47_47 <= iac1_l2[45]
    iac1_48_48 <= iac1_l2[46]
    iac1_49_49 <= iac1_l2[47]
    iac1_50_50 <= iac1_l2[48]
    iac1_51_51 <= iac1_l2[49]
    iac1_52_52 <= iac1_l2[50]
    iac1_53_53 <= iac1_l2[51]
    iac1_54_54 <= iac1_l2[52]
    iac1_55_55 <= iac1_l2[53]
    iac1_56_56 <= iac1_l2[54]
    iac1_57_57 <= iac1_l2[55]
    iac1_58_58 <= iac1_l2[56]
    iac1_59_59 <= iac1_l2[57]
    iac1_60_60 <= iac1_l2[58]
    iac1_61_61 <= iac1_l2[59]
    iac1_62_62 <= iac1_l2[60]
    iac1_63_63 <= iac1_l2[61]
    iac1 <= cat(
      iac1_63_63, iac1_62_62, iac1_61_61, iac1_60_60, iac1_59_59, iac1_58_58, iac1_57_57, iac1_56_56,
      iac1_55_55, iac1_54_54, iac1_53_53, iac1_52_52, iac1_51_51, iac1_50_50, iac1_49_49, iac1_48_48,
      iac1_47_47, iac1_46_46, iac1_45_45, iac1_44_44, iac1_43_43, iac1_42_42, iac1_41_41, iac1_40_40,
      iac1_39_39, iac1_38_38, iac1_37_37, iac1_36_36, iac1_35_35, iac1_34_34, iac1_33_33, iac1_32_32,
      iac1_31_31, iac1_30_30, iac1_29_29, iac1_28_28, iac1_27_27, iac1_26_26, iac1_25_25, iac1_24_24,
      iac1_23_23, iac1_22_22, iac1_21_21, iac1_20_20, iac1_19_19, iac1_18_18, iac1_17_17, iac1_16_16,
      iac1_15_15, iac1_14_14, iac1_13_13, iac1_12_12, iac1_11_11, iac1_10_10, iac1_9_9, iac1_8_8,
      iac1_7_7, iac1_6_6, iac1_5_5, iac1_4_4, iac1_3_3, iac1_2_2, lit(0, width: 2)
    )
    iac2_2_2 <= iac2_l2[0]
    iac2_3_3 <= iac2_l2[1]
    iac2_4_4 <= iac2_l2[2]
    iac2_5_5 <= iac2_l2[3]
    iac2_6_6 <= iac2_l2[4]
    iac2_7_7 <= iac2_l2[5]
    iac2_8_8 <= iac2_l2[6]
    iac2_9_9 <= iac2_l2[7]
    iac2_10_10 <= iac2_l2[8]
    iac2_11_11 <= iac2_l2[9]
    iac2_12_12 <= iac2_l2[10]
    iac2_13_13 <= iac2_l2[11]
    iac2_14_14 <= iac2_l2[12]
    iac2_15_15 <= iac2_l2[13]
    iac2_16_16 <= iac2_l2[14]
    iac2_17_17 <= iac2_l2[15]
    iac2_18_18 <= iac2_l2[16]
    iac2_19_19 <= iac2_l2[17]
    iac2_20_20 <= iac2_l2[18]
    iac2_21_21 <= iac2_l2[19]
    iac2_22_22 <= iac2_l2[20]
    iac2_23_23 <= iac2_l2[21]
    iac2_24_24 <= iac2_l2[22]
    iac2_25_25 <= iac2_l2[23]
    iac2_26_26 <= iac2_l2[24]
    iac2_27_27 <= iac2_l2[25]
    iac2_28_28 <= iac2_l2[26]
    iac2_29_29 <= iac2_l2[27]
    iac2_30_30 <= iac2_l2[28]
    iac2_31_31 <= iac2_l2[29]
    iac2_32_32 <= iac2_l2[30]
    iac2_33_33 <= iac2_l2[31]
    iac2_34_34 <= iac2_l2[32]
    iac2_35_35 <= iac2_l2[33]
    iac2_36_36 <= iac2_l2[34]
    iac2_37_37 <= iac2_l2[35]
    iac2_38_38 <= iac2_l2[36]
    iac2_39_39 <= iac2_l2[37]
    iac2_40_40 <= iac2_l2[38]
    iac2_41_41 <= iac2_l2[39]
    iac2_42_42 <= iac2_l2[40]
    iac2_43_43 <= iac2_l2[41]
    iac2_44_44 <= iac2_l2[42]
    iac2_45_45 <= iac2_l2[43]
    iac2_46_46 <= iac2_l2[44]
    iac2_47_47 <= iac2_l2[45]
    iac2_48_48 <= iac2_l2[46]
    iac2_49_49 <= iac2_l2[47]
    iac2_50_50 <= iac2_l2[48]
    iac2_51_51 <= iac2_l2[49]
    iac2_52_52 <= iac2_l2[50]
    iac2_53_53 <= iac2_l2[51]
    iac2_54_54 <= iac2_l2[52]
    iac2_55_55 <= iac2_l2[53]
    iac2_56_56 <= iac2_l2[54]
    iac2_57_57 <= iac2_l2[55]
    iac2_58_58 <= iac2_l2[56]
    iac2_59_59 <= iac2_l2[57]
    iac2_60_60 <= iac2_l2[58]
    iac2_61_61 <= iac2_l2[59]
    iac2_62_62 <= iac2_l2[60]
    iac2_63_63 <= iac2_l2[61]
    iac2 <= cat(
      iac2_63_63, iac2_62_62, iac2_61_61, iac2_60_60, iac2_59_59, iac2_58_58, iac2_57_57, iac2_56_56,
      iac2_55_55, iac2_54_54, iac2_53_53, iac2_52_52, iac2_51_51, iac2_50_50, iac2_49_49, iac2_48_48,
      iac2_47_47, iac2_46_46, iac2_45_45, iac2_44_44, iac2_43_43, iac2_42_42, iac2_41_41, iac2_40_40,
      iac2_39_39, iac2_38_38, iac2_37_37, iac2_36_36, iac2_35_35, iac2_34_34, iac2_33_33, iac2_32_32,
      iac2_31_31, iac2_30_30, iac2_29_29, iac2_28_28, iac2_27_27, iac2_26_26, iac2_25_25, iac2_24_24,
      iac2_23_23, iac2_22_22, iac2_21_21, iac2_20_20, iac2_19_19, iac2_18_18, iac2_17_17, iac2_16_16,
      iac2_15_15, iac2_14_14, iac2_13_13, iac2_12_12, iac2_11_11, iac2_10_10, iac2_9_9, iac2_8_8,
      iac2_7_7, iac2_6_6, iac2_5_5, iac2_4_4, iac2_3_3, iac2_2_2, lit(0, width: 2)
    )
    iac3_2_2 <= iac3_l2[0]
    iac3_3_3 <= iac3_l2[1]
    iac3_4_4 <= iac3_l2[2]
    iac3_5_5 <= iac3_l2[3]
    iac3_6_6 <= iac3_l2[4]
    iac3_7_7 <= iac3_l2[5]
    iac3_8_8 <= iac3_l2[6]
    iac3_9_9 <= iac3_l2[7]
    iac3_10_10 <= iac3_l2[8]
    iac3_11_11 <= iac3_l2[9]
    iac3_12_12 <= iac3_l2[10]
    iac3_13_13 <= iac3_l2[11]
    iac3_14_14 <= iac3_l2[12]
    iac3_15_15 <= iac3_l2[13]
    iac3_16_16 <= iac3_l2[14]
    iac3_17_17 <= iac3_l2[15]
    iac3_18_18 <= iac3_l2[16]
    iac3_19_19 <= iac3_l2[17]
    iac3_20_20 <= iac3_l2[18]
    iac3_21_21 <= iac3_l2[19]
    iac3_22_22 <= iac3_l2[20]
    iac3_23_23 <= iac3_l2[21]
    iac3_24_24 <= iac3_l2[22]
    iac3_25_25 <= iac3_l2[23]
    iac3_26_26 <= iac3_l2[24]
    iac3_27_27 <= iac3_l2[25]
    iac3_28_28 <= iac3_l2[26]
    iac3_29_29 <= iac3_l2[27]
    iac3_30_30 <= iac3_l2[28]
    iac3_31_31 <= iac3_l2[29]
    iac3_32_32 <= iac3_l2[30]
    iac3_33_33 <= iac3_l2[31]
    iac3_34_34 <= iac3_l2[32]
    iac3_35_35 <= iac3_l2[33]
    iac3_36_36 <= iac3_l2[34]
    iac3_37_37 <= iac3_l2[35]
    iac3_38_38 <= iac3_l2[36]
    iac3_39_39 <= iac3_l2[37]
    iac3_40_40 <= iac3_l2[38]
    iac3_41_41 <= iac3_l2[39]
    iac3_42_42 <= iac3_l2[40]
    iac3_43_43 <= iac3_l2[41]
    iac3_44_44 <= iac3_l2[42]
    iac3_45_45 <= iac3_l2[43]
    iac3_46_46 <= iac3_l2[44]
    iac3_47_47 <= iac3_l2[45]
    iac3_48_48 <= iac3_l2[46]
    iac3_49_49 <= iac3_l2[47]
    iac3_50_50 <= iac3_l2[48]
    iac3_51_51 <= iac3_l2[49]
    iac3_52_52 <= iac3_l2[50]
    iac3_53_53 <= iac3_l2[51]
    iac3_54_54 <= iac3_l2[52]
    iac3_55_55 <= iac3_l2[53]
    iac3_56_56 <= iac3_l2[54]
    iac3_57_57 <= iac3_l2[55]
    iac3_58_58 <= iac3_l2[56]
    iac3_59_59 <= iac3_l2[57]
    iac3_60_60 <= iac3_l2[58]
    iac3_61_61 <= iac3_l2[59]
    iac3_62_62 <= iac3_l2[60]
    iac3_63_63 <= iac3_l2[61]
    iac3 <= cat(
      iac3_63_63, iac3_62_62, iac3_61_61, iac3_60_60, iac3_59_59, iac3_58_58, iac3_57_57, iac3_56_56,
      iac3_55_55, iac3_54_54, iac3_53_53, iac3_52_52, iac3_51_51, iac3_50_50, iac3_49_49, iac3_48_48,
      iac3_47_47, iac3_46_46, iac3_45_45, iac3_44_44, iac3_43_43, iac3_42_42, iac3_41_41, iac3_40_40,
      iac3_39_39, iac3_38_38, iac3_37_37, iac3_36_36, iac3_35_35, iac3_34_34, iac3_33_33, iac3_32_32,
      iac3_31_31, iac3_30_30, iac3_29_29, iac3_28_28, iac3_27_27, iac3_26_26, iac3_25_25, iac3_24_24,
      iac3_23_23, iac3_22_22, iac3_21_21, iac3_20_20, iac3_19_19, iac3_18_18, iac3_17_17, iac3_16_16,
      iac3_15_15, iac3_14_14, iac3_13_13, iac3_12_12, iac3_11_11, iac3_10_10, iac3_9_9, iac3_8_8,
      iac3_7_7, iac3_6_6, iac3_5_5, iac3_4_4, iac3_3_3, iac3_2_2, lit(0, width: 2)
    )
    iac4_2_2 <= iac4_l2[0]
    iac4_3_3 <= iac4_l2[1]
    iac4_4_4 <= iac4_l2[2]
    iac4_5_5 <= iac4_l2[3]
    iac4_6_6 <= iac4_l2[4]
    iac4_7_7 <= iac4_l2[5]
    iac4_8_8 <= iac4_l2[6]
    iac4_9_9 <= iac4_l2[7]
    iac4_10_10 <= iac4_l2[8]
    iac4_11_11 <= iac4_l2[9]
    iac4_12_12 <= iac4_l2[10]
    iac4_13_13 <= iac4_l2[11]
    iac4_14_14 <= iac4_l2[12]
    iac4_15_15 <= iac4_l2[13]
    iac4_16_16 <= iac4_l2[14]
    iac4_17_17 <= iac4_l2[15]
    iac4_18_18 <= iac4_l2[16]
    iac4_19_19 <= iac4_l2[17]
    iac4_20_20 <= iac4_l2[18]
    iac4_21_21 <= iac4_l2[19]
    iac4_22_22 <= iac4_l2[20]
    iac4_23_23 <= iac4_l2[21]
    iac4_24_24 <= iac4_l2[22]
    iac4_25_25 <= iac4_l2[23]
    iac4_26_26 <= iac4_l2[24]
    iac4_27_27 <= iac4_l2[25]
    iac4_28_28 <= iac4_l2[26]
    iac4_29_29 <= iac4_l2[27]
    iac4_30_30 <= iac4_l2[28]
    iac4_31_31 <= iac4_l2[29]
    iac4_32_32 <= iac4_l2[30]
    iac4_33_33 <= iac4_l2[31]
    iac4_34_34 <= iac4_l2[32]
    iac4_35_35 <= iac4_l2[33]
    iac4_36_36 <= iac4_l2[34]
    iac4_37_37 <= iac4_l2[35]
    iac4_38_38 <= iac4_l2[36]
    iac4_39_39 <= iac4_l2[37]
    iac4_40_40 <= iac4_l2[38]
    iac4_41_41 <= iac4_l2[39]
    iac4_42_42 <= iac4_l2[40]
    iac4_43_43 <= iac4_l2[41]
    iac4_44_44 <= iac4_l2[42]
    iac4_45_45 <= iac4_l2[43]
    iac4_46_46 <= iac4_l2[44]
    iac4_47_47 <= iac4_l2[45]
    iac4_48_48 <= iac4_l2[46]
    iac4_49_49 <= iac4_l2[47]
    iac4_50_50 <= iac4_l2[48]
    iac4_51_51 <= iac4_l2[49]
    iac4_52_52 <= iac4_l2[50]
    iac4_53_53 <= iac4_l2[51]
    iac4_54_54 <= iac4_l2[52]
    iac4_55_55 <= iac4_l2[53]
    iac4_56_56 <= iac4_l2[54]
    iac4_57_57 <= iac4_l2[55]
    iac4_58_58 <= iac4_l2[56]
    iac4_59_59 <= iac4_l2[57]
    iac4_60_60 <= iac4_l2[58]
    iac4_61_61 <= iac4_l2[59]
    iac4_62_62 <= iac4_l2[60]
    iac4_63_63 <= iac4_l2[61]
    iac4 <= cat(
      iac4_63_63, iac4_62_62, iac4_61_61, iac4_60_60, iac4_59_59, iac4_58_58, iac4_57_57, iac4_56_56,
      iac4_55_55, iac4_54_54, iac4_53_53, iac4_52_52, iac4_51_51, iac4_50_50, iac4_49_49, iac4_48_48,
      iac4_47_47, iac4_46_46, iac4_45_45, iac4_44_44, iac4_43_43, iac4_42_42, iac4_41_41, iac4_40_40,
      iac4_39_39, iac4_38_38, iac4_37_37, iac4_36_36, iac4_35_35, iac4_34_34, iac4_33_33, iac4_32_32,
      iac4_31_31, iac4_30_30, iac4_29_29, iac4_28_28, iac4_27_27, iac4_26_26, iac4_25_25, iac4_24_24,
      iac4_23_23, iac4_22_22, iac4_21_21, iac4_20_20, iac4_19_19, iac4_18_18, iac4_17_17, iac4_16_16,
      iac4_15_15, iac4_14_14, iac4_13_13, iac4_12_12, iac4_11_11, iac4_10_10, iac4_9_9, iac4_8_8,
      iac4_7_7, iac4_6_6, iac4_5_5, iac4_4_4, iac4_3_3, iac4_2_2, lit(0, width: 2)
    )
    sov <= cat(
      slowspr_val_reg_scout, slowspr_rw_reg_scout, slowspr_etid_reg_scout, slowspr_addr_reg_scout,
      slowspr_data_reg_scout, slowspr_done_reg_scout, ivpr_reg_scout, givpr_reg_scout,
      immr0a_reg_scout, immr0b_reg_scout, imr0_reg_scout, iucr0_reg_scout,
      xhdl1_thread_regs_0_eheir_reg_scout, xhdl1_thread_regs_0_iucr1_reg_scout,
      xhdl1_thread_regs_0_iucr2_reg_scout, xhdl1_thread_regs_0_ppr32_reg_scout, iac1_reg_scout,
      iac2_reg_scout, iac3_reg_scout, iac4_reg_scout, cpcr_we_reg_scout, cpcr0_reg_scout,
      cpcr1_reg_scout, xhdl1_thread_regs_0_cpcr2_reg_scout, xhdl1_thread_regs_0_cpcr3_reg_scout,
      xhdl1_thread_regs_0_cpcr4_reg_scout, xhdl1_thread_regs_0_cpcr5_reg_scout, iulfsr_reg_scout,
      iudbg0_reg_scout, iudbg1_reg_scout, iudbg2_reg_scout, iudbg0_exec_reg_scout,
      iudbg0_done_reg_scout, iullcr_reg_scout, cp_flush_latch_scout, spr_msr_gs_latch_scout,
      spr_msr_pr_latch_scout, xu_iu_pri_reg_scout, xu_iu_pri_val_reg_scout, iesr3_reg_scout,
      iesr1_reg_scout, iesr2_reg_scout, raise_iss_pri_reg_scout
    )
    immr0_l2 <= cat(immr0a_reg_dout, immr0b_reg_dout)
  end
end

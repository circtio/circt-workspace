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
# //********************************************************************
# //* TITLE: Memory Management Unit Special Purpose Registers
# //*********************************************************************

# dev/verilog/work/mmq_spr.v:38 (fixed configuration)
class MmqSpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_spr"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :cp_flush
  output :cp_flush_p1, width: 2
  input :tc_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :ac_func_scan_in, width: 2
  output :ac_func_scan_out, width: 2
  input :ac_bcfg_scan_in
  output :ac_bcfg_scan_out
  input :pc_sg_2
  input :pc_func_sl_thold_2
  input :pc_func_slp_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_cfg_sl_thold_2
  input :pc_cfg_slp_sl_thold_2
  input :pc_fce_2
  input :xu_mm_ccr2_notlb_b
  input :mmucr2_act_override, width: 2
  input :tlb_delayed_act, width: 2
  input :cp_mm_except_taken_t0, width: 6
  input :cp_mm_except_taken_t1, width: 6
  output :cp_mm_perf_except_taken_q, width: 7
  output :mm_iu_ierat_pid0, width: 14
  output :mm_iu_ierat_pid1, width: 14
  output :mm_iu_ierat_mmucr0_0, width: 20
  output :mm_iu_ierat_mmucr0_1, width: 20
  input :iu_mm_ierat_mmucr0, width: 18
  input :iu_mm_ierat_mmucr0_we, width: 2
  output :mm_iu_ierat_mmucr1, width: 9
  input :iu_mm_ierat_mmucr1, width: 4
  input :iu_mm_ierat_mmucr1_we, width: 2
  output :mm_xu_derat_pid0, width: 14
  output :mm_xu_derat_pid1, width: 14
  output :mm_xu_derat_mmucr0_0, width: 20
  output :mm_xu_derat_mmucr0_1, width: 20
  input :xu_mm_derat_mmucr0, width: 18
  input :xu_mm_derat_mmucr0_we, width: 2
  output :mm_xu_derat_mmucr1, width: 10
  input :xu_mm_derat_mmucr1, width: 5
  input :xu_mm_derat_mmucr1_we, width: 2
  output :pid0, width: 14
  output :pid1, width: 14
  output :mmucr0_0, width: 20
  output :mmucr0_1, width: 20
  output :mmucr1, width: 32
  output :mmucr2, width: 32
  output :mmucr3_0, width: 15
  output :tstmode4k_0, width: 3
  output :mmucr3_1, width: 15
  output :tstmode4k_1, width: 3
  output :mmucfg_lrat
  output :mmucfg_twc
  output :tlb0cfg_pt
  output :tlb0cfg_ind
  output :tlb0cfg_gtwe
  output :mmq_spr_event_mux_ctrls, width: 48
  output :mas0_0_atsel
  output :mas0_0_esel, width: 3
  output :mas0_0_hes
  output :mas0_0_wq, width: 2
  output :mas1_0_v
  output :mas1_0_iprot
  output :mas1_0_tid, width: 14
  output :mas1_0_ind
  output :mas1_0_ts
  output :mas1_0_tsize, width: 4
  output :mas2_0_epn, width: 52
  output :mas2_0_wimge, width: 5
  output :mas3_0_rpnl, width: 21
  output :mas3_0_ubits, width: 4
  output :mas3_0_usxwr, width: 6
  output :mas5_0_sgs
  output :mas5_0_slpid, width: 8
  output :mas6_0_spid, width: 14
  output :mas6_0_isize, width: 4
  output :mas6_0_sind
  output :mas6_0_sas
  output :mas7_0_rpnu, width: 10
  output :mas8_0_tgs
  output :mas8_0_vf
  output :mas8_0_tlpid, width: 8
  output :mas0_1_atsel
  output :mas0_1_esel, width: 3
  output :mas0_1_hes
  output :mas0_1_wq, width: 2
  output :mas1_1_v
  output :mas1_1_iprot
  output :mas1_1_tid, width: 14
  output :mas1_1_ind
  output :mas1_1_ts
  output :mas1_1_tsize, width: 4
  output :mas2_1_epn, width: 52
  output :mas2_1_wimge, width: 5
  output :mas3_1_rpnl, width: 21
  output :mas3_1_ubits, width: 4
  output :mas3_1_usxwr, width: 6
  output :mas5_1_sgs
  output :mas5_1_slpid, width: 8
  output :mas6_1_spid, width: 14
  output :mas6_1_isize, width: 4
  output :mas6_1_sind
  output :mas6_1_sas
  output :mas7_1_rpnu, width: 10
  output :mas8_1_tgs
  output :mas8_1_vf
  output :mas8_1_tlpid, width: 8
  input :tlb_mas0_esel, width: 3
  input :tlb_mas1_v
  input :tlb_mas1_iprot
  input :tlb_mas1_tid, width: 14
  input :tlb_mas1_tid_error, width: 14
  input :tlb_mas1_ind
  input :tlb_mas1_ts
  input :tlb_mas1_ts_error
  input :tlb_mas1_tsize, width: 4
  input :tlb_mas2_epn, width: 52
  input :tlb_mas2_epn_error, width: 52
  input :tlb_mas2_wimge, width: 5
  input :tlb_mas3_rpnl, width: 20
  input :tlb_mas3_ubits, width: 4
  input :tlb_mas3_usxwr, width: 6
  input :tlb_mas7_rpnu, width: 10
  input :tlb_mas8_tgs
  input :tlb_mas8_vf
  input :tlb_mas8_tlpid, width: 8
  input :tlb_mmucr1_een, width: 9
  input :tlb_mmucr1_we
  input :tlb_mmucr3_thdid, width: 4
  input :tlb_mmucr3_resvattr
  input :tlb_mmucr3_wlc, width: 2
  input :tlb_mmucr3_class, width: 2
  input :tlb_mmucr3_extclass, width: 2
  input :tlb_mmucr3_rc, width: 2
  input :tlb_mmucr3_x
  input :tlb_mas_tlbre
  input :tlb_mas_tlbsx_hit
  input :tlb_mas_tlbsx_miss
  input :tlb_mas_dtlb_error
  input :tlb_mas_itlb_error
  input :tlb_mas_thdid, width: 2
  output :mmucsr0_tlb0fi
  input :mmq_inval_tlb0fi_done
  input :lrat_mmucr3_x
  input :lrat_mas0_esel, width: 3
  input :lrat_mas1_v
  input :lrat_mas1_tsize, width: 4
  input :lrat_mas2_epn, width: 52
  input :lrat_mas3_rpnl, width: 20
  input :lrat_mas7_rpnu, width: 10
  input :lrat_mas8_tlpid, width: 8
  input :lrat_mas_tlbre
  input :lrat_mas_tlbsx_hit
  input :lrat_mas_tlbsx_miss
  input :lrat_mas_thdid, width: 2
  input :lrat_tag4_hit_entry, width: 3
  input :tlb_lper_lpn, width: 30
  input :tlb_lper_lps, width: 4
  input :tlb_lper_we, width: 2
  output :lpidr, width: 8
  output :ac_an_lpar_id, width: 8
  output :spr_dbg_match_64b
  output :spr_dbg_match_any_mmu
  output :spr_dbg_match_any_mas
  output :spr_dbg_match_pid
  output :spr_dbg_match_lpidr
  output :spr_dbg_match_mmucr0
  output :spr_dbg_match_mmucr1
  output :spr_dbg_match_mmucr2
  output :spr_dbg_match_mmucr3
  output :spr_dbg_match_mmucsr0
  output :spr_dbg_match_mmucfg
  output :spr_dbg_match_tlb0cfg
  output :spr_dbg_match_tlb0ps
  output :spr_dbg_match_lratcfg
  output :spr_dbg_match_lratps
  output :spr_dbg_match_eptcfg
  output :spr_dbg_match_lper
  output :spr_dbg_match_lperu
  output :spr_dbg_match_mas0
  output :spr_dbg_match_mas1
  output :spr_dbg_match_mas2
  output :spr_dbg_match_mas2u
  output :spr_dbg_match_mas3
  output :spr_dbg_match_mas4
  output :spr_dbg_match_mas5
  output :spr_dbg_match_mas6
  output :spr_dbg_match_mas7
  output :spr_dbg_match_mas8
  output :spr_dbg_match_mas01_64b
  output :spr_dbg_match_mas56_64b
  output :spr_dbg_match_mas73_64b
  output :spr_dbg_match_mas81_64b
  output :spr_dbg_slowspr_val_int
  output :spr_dbg_slowspr_rw_int
  output :spr_dbg_slowspr_etid_int, width: 2
  output :spr_dbg_slowspr_addr_int, width: 10
  output :spr_dbg_slowspr_val_out
  output :spr_dbg_slowspr_done_out
  output :spr_dbg_slowspr_data_out, width: 64
  input :xu_mm_slowspr_val
  input :xu_mm_slowspr_rw
  input :xu_mm_slowspr_etid, width: 2
  input :xu_mm_slowspr_addr, width: 10
  input :xu_mm_slowspr_data, width: 64
  input :xu_mm_slowspr_done
  output :mm_iu_slowspr_val
  output :mm_iu_slowspr_rw
  output :mm_iu_slowspr_etid, width: 2
  output :mm_iu_slowspr_addr, width: 10
  output :mm_iu_slowspr_data, width: 64
  output :mm_iu_slowspr_done

  wire :spr_match_any_mmu
  wire :spr_match_any_mmu_q
  wire :spr_match_pid0
  wire :spr_match_pid0_q
  wire :spr_match_mmucr0_0
  wire :spr_match_mmucr0_0_q
  wire :spr_match_mmucr3_0
  wire :spr_match_mmucr3_0_q
  wire :spr_match_pid1
  wire :spr_match_pid1_q
  wire :spr_match_mmucr0_1
  wire :spr_match_mmucr0_1_q
  wire :spr_match_mmucr3_1
  wire :spr_match_mmucr3_1_q
  wire :spr_match_mmucr1
  wire :spr_match_mmucr1_q
  wire :spr_match_mmucr2
  wire :spr_match_mmucr2_q
  wire :spr_match_lpidr
  wire :spr_match_lpidr_q
  wire :spr_match_mesr1
  wire :spr_match_mesr1_q
  wire :spr_match_mesr2
  wire :spr_match_mesr2_q
  wire :spr_match_mmucsr0
  wire :spr_match_mmucsr0_q
  wire :spr_match_mmucfg
  wire :spr_match_mmucfg_q
  wire :spr_match_tlb0cfg
  wire :spr_match_tlb0cfg_q
  wire :spr_match_tlb0ps
  wire :spr_match_tlb0ps_q
  wire :spr_match_lratcfg
  wire :spr_match_lratcfg_q
  wire :spr_match_lratps
  wire :spr_match_lratps_q
  wire :spr_match_eptcfg
  wire :spr_match_eptcfg_q
  wire :spr_match_lper_0
  wire :spr_match_lper_0_q
  wire :spr_match_lperu_0
  wire :spr_match_lperu_0_q
  wire :spr_match_lper_1
  wire :spr_match_lper_1_q
  wire :spr_match_lperu_1
  wire :spr_match_lperu_1_q
  wire :spr_match_mas0_0
  wire :spr_match_mas0_0_q
  wire :spr_match_mas1_0
  wire :spr_match_mas1_0_q
  wire :spr_match_mas2_0
  wire :spr_match_mas2_0_q
  wire :spr_match_mas2u_0
  wire :spr_match_mas2u_0_q
  wire :spr_match_mas3_0
  wire :spr_match_mas3_0_q
  wire :spr_match_mas4_0
  wire :spr_match_mas4_0_q
  wire :spr_match_mas5_0
  wire :spr_match_mas5_0_q
  wire :spr_match_mas6_0
  wire :spr_match_mas6_0_q
  wire :spr_match_mas7_0
  wire :spr_match_mas7_0_q
  wire :spr_match_mas8_0
  wire :spr_match_mas8_0_q
  wire :spr_match_mas01_64b_0
  wire :spr_match_mas01_64b_0_q
  wire :spr_match_mas56_64b_0
  wire :spr_match_mas56_64b_0_q
  wire :spr_match_mas73_64b_0
  wire :spr_match_mas73_64b_0_q
  wire :spr_match_mas81_64b_0
  wire :spr_match_mas81_64b_0_q
  wire :spr_match_mas0_1
  wire :spr_match_mas0_1_q
  wire :spr_match_mas1_1
  wire :spr_match_mas1_1_q
  wire :spr_match_mas2_1
  wire :spr_match_mas2_1_q
  wire :spr_match_mas2u_1
  wire :spr_match_mas2u_1_q
  wire :spr_match_mas3_1
  wire :spr_match_mas3_1_q
  wire :spr_match_mas4_1
  wire :spr_match_mas4_1_q
  wire :spr_match_mas5_1
  wire :spr_match_mas5_1_q
  wire :spr_match_mas6_1
  wire :spr_match_mas6_1_q
  wire :spr_match_mas7_1
  wire :spr_match_mas7_1_q
  wire :spr_match_mas8_1
  wire :spr_match_mas8_1_q
  wire :spr_match_mas01_64b_1
  wire :spr_match_mas01_64b_1_q
  wire :spr_match_mas56_64b_1
  wire :spr_match_mas56_64b_1_q
  wire :spr_match_mas73_64b_1
  wire :spr_match_mas73_64b_1_q
  wire :spr_match_mas81_64b_1
  wire :spr_match_mas81_64b_1_q
  wire :spr_mas_data_out, width: 64
  wire :spr_mas_data_out_q, width: 64
  wire :spr_match_any_mas
  wire :spr_match_any_mas_q
  wire :spr_match_mas2_64b
  wire :spr_match_mas01_64b
  wire :spr_match_mas56_64b
  wire :spr_match_mas73_64b
  wire :spr_match_mas81_64b
  wire :spr_match_64b
  wire :spr_match_64b_q
  wire :spr_ctl_in_d, width: 3
  wire :spr_ctl_in_q, width: 3
  wire :spr_etid_in_d, width: 2
  wire :spr_etid_in_q, width: 2
  wire :spr_addr_in_d, width: 10
  wire :spr_addr_in_q, width: 10
  wire :spr_data_in_d, width: 64
  wire :spr_data_in_q, width: 64
  wire :spr_addr_in_clone_d, width: 10
  wire :spr_addr_in_clone_q, width: 10
  wire :spr_ctl_int_d, width: 3
  wire :spr_ctl_int_q, width: 3
  wire :spr_etid_int_d, width: 2
  wire :spr_etid_int_q, width: 2
  wire :spr_addr_int_d, width: 10
  wire :spr_addr_int_q, width: 10
  wire :spr_data_int_d, width: 64
  wire :spr_data_int_q, width: 64
  wire :spr_ctl_out_d, width: 3
  wire :spr_ctl_out_q, width: 3
  wire :spr_etid_out_d, width: 2
  wire :spr_etid_out_q, width: 2
  wire :spr_addr_out_d, width: 10
  wire :spr_addr_out_q, width: 10
  wire :spr_data_out_d, width: 64
  wire :spr_data_out_q, width: 64
  wire :spr_etid_onehot, width: 4
  wire :spr_etid_in_onehot, width: 4
  wire :spr_etid_int_onehot, width: 4
  wire :spr_etid_flushed, width: 4
  wire :spr_etid_in_flushed, width: 4
  wire :spr_etid_int_flushed, width: 4
  wire :spr_val_flushed
  wire :spr_val_in_flushed
  wire :spr_val_int_flushed
  wire :pid0_d, width: 14
  wire :pid0_q, width: 14
  wire :mmucr0_0_d, width: 20
  wire :mmucr0_0_q, width: 20
  wire :mmucr3_0_d, width: 15
  wire :mmucr3_0_q, width: 15
  wire :tstmode4k_0_d, width: 4
  wire :tstmode4k_0_q, width: 4
  wire :pid1_d, width: 14
  wire :pid1_q, width: 14
  wire :mmucr0_1_d, width: 20
  wire :mmucr0_1_q, width: 20
  wire :mmucr3_1_d, width: 15
  wire :mmucr3_1_q, width: 15
  wire :tstmode4k_1_d, width: 4
  wire :tstmode4k_1_q, width: 4
  wire :mmucr1_d, width: 32
  wire :mmucr1_q, width: 32
  wire :mmucr2_d, width: 32
  wire :mmucr2_q, width: 32
  wire :lpidr_d, width: 8
  wire :lpidr_q, width: 8
  wire :mesr1_d, width: 24
  wire :mesr1_q, width: 24
  wire :mesr2_d, width: 24
  wire :mesr2_q, width: 24
  wire :mas0_0_atsel_d
  wire :mas0_0_atsel_q
  wire :mas0_0_esel_d, width: 3
  wire :mas0_0_esel_q, width: 3
  wire :mas0_0_hes_d
  wire :mas0_0_hes_q
  wire :mas0_0_wq_d, width: 2
  wire :mas0_0_wq_q, width: 2
  wire :mas1_0_v_d
  wire :mas1_0_v_q
  wire :mas1_0_iprot_d
  wire :mas1_0_iprot_q
  wire :mas1_0_tid_d, width: 14
  wire :mas1_0_tid_q, width: 14
  wire :mas1_0_ind_d
  wire :mas1_0_ind_q
  wire :mas1_0_ts_d
  wire :mas1_0_ts_q
  wire :mas1_0_tsize_d, width: 4
  wire :mas1_0_tsize_q, width: 4
  wire :mas2_0_epn_d, width: 52
  wire :mas2_0_epn_q, width: 52
  wire :mas2_0_wimge_d, width: 5
  wire :mas2_0_wimge_q, width: 5
  wire :mas3_0_rpnl_d, width: 21
  wire :mas3_0_rpnl_q, width: 21
  wire :mas3_0_ubits_d, width: 4
  wire :mas3_0_ubits_q, width: 4
  wire :mas3_0_usxwr_d, width: 6
  wire :mas3_0_usxwr_q, width: 6
  wire :mas4_0_indd_d
  wire :mas4_0_indd_q
  wire :mas4_0_tsized_d, width: 4
  wire :mas4_0_tsized_q, width: 4
  wire :mas4_0_wimged_d, width: 5
  wire :mas4_0_wimged_q, width: 5
  wire :mas5_0_sgs_d
  wire :mas5_0_sgs_q
  wire :mas5_0_slpid_d, width: 8
  wire :mas5_0_slpid_q, width: 8
  wire :mas6_0_spid_d, width: 14
  wire :mas6_0_spid_q, width: 14
  wire :mas6_0_isize_d, width: 4
  wire :mas6_0_isize_q, width: 4
  wire :mas6_0_sind_d
  wire :mas6_0_sind_q
  wire :mas6_0_sas_d
  wire :mas6_0_sas_q
  wire :mas7_0_rpnu_d, width: 10
  wire :mas7_0_rpnu_q, width: 10
  wire :mas8_0_tgs_d
  wire :mas8_0_tgs_q
  wire :mas8_0_vf_d
  wire :mas8_0_vf_q
  wire :mas8_0_tlpid_d, width: 8
  wire :mas8_0_tlpid_q, width: 8
  wire :mas0_1_atsel_d
  wire :mas0_1_atsel_q
  wire :mas0_1_esel_d, width: 3
  wire :mas0_1_esel_q, width: 3
  wire :mas0_1_hes_d
  wire :mas0_1_hes_q
  wire :mas0_1_wq_d, width: 2
  wire :mas0_1_wq_q, width: 2
  wire :mas1_1_v_d
  wire :mas1_1_v_q
  wire :mas1_1_iprot_d
  wire :mas1_1_iprot_q
  wire :mas1_1_tid_d, width: 14
  wire :mas1_1_tid_q, width: 14
  wire :mas1_1_ind_d
  wire :mas1_1_ind_q
  wire :mas1_1_ts_d
  wire :mas1_1_ts_q
  wire :mas1_1_tsize_d, width: 4
  wire :mas1_1_tsize_q, width: 4
  wire :mas2_1_epn_d, width: 52
  wire :mas2_1_epn_q, width: 52
  wire :mas2_1_wimge_d, width: 5
  wire :mas2_1_wimge_q, width: 5
  wire :mas3_1_rpnl_d, width: 21
  wire :mas3_1_rpnl_q, width: 21
  wire :mas3_1_ubits_d, width: 4
  wire :mas3_1_ubits_q, width: 4
  wire :mas3_1_usxwr_d, width: 6
  wire :mas3_1_usxwr_q, width: 6
  wire :mas4_1_indd_d
  wire :mas4_1_indd_q
  wire :mas4_1_tsized_d, width: 4
  wire :mas4_1_tsized_q, width: 4
  wire :mas4_1_wimged_d, width: 5
  wire :mas4_1_wimged_q, width: 5
  wire :mas5_1_sgs_d
  wire :mas5_1_sgs_q
  wire :mas5_1_slpid_d, width: 8
  wire :mas5_1_slpid_q, width: 8
  wire :mas6_1_spid_d, width: 14
  wire :mas6_1_spid_q, width: 14
  wire :mas6_1_isize_d, width: 4
  wire :mas6_1_isize_q, width: 4
  wire :mas6_1_sind_d
  wire :mas6_1_sind_q
  wire :mas6_1_sas_d
  wire :mas6_1_sas_q
  wire :mas7_1_rpnu_d, width: 10
  wire :mas7_1_rpnu_q, width: 10
  wire :mas8_1_tgs_d
  wire :mas8_1_tgs_q
  wire :mas8_1_vf_d
  wire :mas8_1_vf_q
  wire :mas8_1_tlpid_d, width: 8
  wire :mas8_1_tlpid_q, width: 8
  wire :mmucsr0_tlb0fi_d
  wire :mmucsr0_tlb0fi_q
  wire :lper_0_alpn_d, width: 30
  wire :lper_0_alpn_q, width: 30
  wire :lper_0_lps_d, width: 4
  wire :lper_0_lps_q, width: 4
  wire :lper_1_alpn_d, width: 30
  wire :lper_1_alpn_q, width: 30
  wire :lper_1_lps_d, width: 4
  wire :lper_1_lps_q, width: 4
  wire :iu_mm_ierat_mmucr0_q, width: 18
  wire :iu_mm_ierat_mmucr0_we_q, width: 2
  wire :xu_mm_derat_mmucr0_q, width: 18
  wire :xu_mm_derat_mmucr0_we_q, width: 2
  wire :iu_mm_ierat_mmucr1_q, width: 4
  wire :iu_mm_ierat_mmucr1_we_d, width: 2
  wire :iu_mm_ierat_mmucr1_we_q, width: 2
  wire :xu_mm_derat_mmucr1_q, width: 5
  wire :xu_mm_derat_mmucr1_we_d, width: 2
  wire :xu_mm_derat_mmucr1_we_q, width: 2
  wire :tlb_mas_dtlb_error_upd, width: 2
  wire :tlb_mas_itlb_error_upd, width: 2
  wire :tlb_lper_we_upd, width: 2
  wire :tlb_mmucr1_we_upd, width: 2
  wire :iu_mm_ierat_mmucr1_we_upd, width: 2
  wire :xu_mm_derat_mmucr1_we_upd, width: 2
  wire :tlb_mas1_0_ts_error_upd
  wire :tlb_mas1_0_tid_error_upd, width: 14
  wire :tlb_mas2_0_epn_error_upd, width: 52
  wire :tlb_lper_0_lpn_upd, width: 30
  wire :tlb_lper_0_lps_upd, width: 4
  wire :tlb_mmucr1_0_een_upd, width: 9
  wire :ierat_mmucr1_0_een_upd, width: 4
  wire :derat_mmucr1_0_een_upd, width: 5
  wire :tlb_mas1_1_ts_error_upd
  wire :tlb_mas1_1_tid_error_upd, width: 14
  wire :tlb_mas2_1_epn_error_upd, width: 52
  wire :tlb_lper_1_lpn_upd, width: 30
  wire :tlb_lper_1_lps_upd, width: 4
  wire :tlb_mmucr1_1_een_upd, width: 9
  wire :ierat_mmucr1_1_een_upd, width: 4
  wire :derat_mmucr1_1_een_upd, width: 5
  wire :cp_mm_except_taken_t0_d, width: 6
  wire :cp_mm_except_taken_t0_q, width: 6
  wire :tlb_mas_dtlb_error_pending_d, width: 2
  wire :tlb_mas_dtlb_error_pending_q, width: 2
  wire :tlb_mas_itlb_error_pending_d, width: 2
  wire :tlb_mas_itlb_error_pending_q, width: 2
  wire :tlb_lper_we_pending_d, width: 2
  wire :tlb_lper_we_pending_q, width: 2
  wire :tlb_mmucr1_we_pending_d, width: 2
  wire :tlb_mmucr1_we_pending_q, width: 2
  wire :ierat_mmucr1_we_pending_d, width: 2
  wire :ierat_mmucr1_we_pending_q, width: 2
  wire :derat_mmucr1_we_pending_d, width: 2
  wire :derat_mmucr1_we_pending_q, width: 2
  wire :tlb_mas1_0_ts_error_d
  wire :tlb_mas1_0_ts_error_q
  wire :tlb_mas1_0_tid_error_d, width: 14
  wire :tlb_mas1_0_tid_error_q, width: 14
  wire :tlb_mas2_0_epn_error_d, width: 52
  wire :tlb_mas2_0_epn_error_q, width: 52
  wire :tlb_lper_0_lpn_d, width: 30
  wire :tlb_lper_0_lpn_q, width: 30
  wire :tlb_lper_0_lps_d, width: 4
  wire :tlb_lper_0_lps_q, width: 4
  wire :tlb_mmucr1_0_een_d, width: 9
  wire :tlb_mmucr1_0_een_q, width: 9
  wire :ierat_mmucr1_0_een_d, width: 4
  wire :ierat_mmucr1_0_een_q, width: 4
  wire :derat_mmucr1_0_een_d, width: 5
  wire :derat_mmucr1_0_een_q, width: 5
  wire :cp_mm_except_taken_t1_d, width: 6
  wire :cp_mm_except_taken_t1_q, width: 6
  wire :tlb_mas1_1_ts_error_d
  wire :tlb_mas1_1_ts_error_q
  wire :tlb_mas1_1_tid_error_d, width: 14
  wire :tlb_mas1_1_tid_error_q, width: 14
  wire :tlb_mas2_1_epn_error_d, width: 52
  wire :tlb_mas2_1_epn_error_q, width: 52
  wire :tlb_lper_1_lpn_d, width: 30
  wire :tlb_lper_1_lpn_q, width: 30
  wire :tlb_lper_1_lps_d, width: 4
  wire :tlb_lper_1_lps_q, width: 4
  wire :tlb_mmucr1_1_een_d, width: 9
  wire :tlb_mmucr1_1_een_q, width: 9
  wire :ierat_mmucr1_1_een_d, width: 4
  wire :ierat_mmucr1_1_een_q, width: 4
  wire :derat_mmucr1_1_een_d, width: 5
  wire :derat_mmucr1_1_een_q, width: 5
  wire :spare_a_q, width: 32
  wire :spare_b_q, width: 64
  wire :unused_dc, width: 14
  wire :unused_dc_threads, width: 3
  wire :tri_regk_unused_scan, width: 53
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_fce_1
  wire :pc_fce_0
  wire :pc_func_sl_thold_1
  wire :pc_func_sl_thold_0
  wire :pc_func_sl_thold_0_b
  wire :pc_func_slp_sl_thold_1
  wire :pc_func_slp_sl_thold_0
  wire :pc_func_slp_sl_thold_0_b
  wire :pc_func_sl_force
  wire :pc_func_slp_sl_force
  wire :pc_cfg_sl_thold_1
  wire :pc_cfg_sl_thold_0
  wire :pc_cfg_slp_sl_force
  wire :pc_cfg_slp_sl_thold_1
  wire :pc_cfg_slp_sl_thold_0
  wire :pc_cfg_slp_sl_thold_0_b
  wire :pc_func_slp_nsl_thold_1
  wire :pc_func_slp_nsl_thold_0
  wire :pc_func_slp_nsl_thold_0_b
  wire :pc_func_slp_nsl_force
  wire :siv_0, width: 682
  wire :sov_0, width: 682
  wire :siv_1, width: 582
  wire :sov_1, width: 582
  wire :bsiv, width: 143
  wire :bsov, width: 143
  wire :mmucfg_q, width: 2
  wire :tlb0cfg_q, width: 3
  wire :bcfg_spare_q, width: 16
  wire :pc_cfg_sl_thold_0_b
  wire :pc_cfg_sl_force
  wire :lcb_dclk
  wire :lcb_lclk
  wire :mmucfg_q_b, width: 2
  wire :tlb0cfg_q_b, width: 3
  wire :bcfg_spare_q_b, width: 16
  wire :cat_emf_act_d, width: 2
  wire :cat_emf_act_q, width: 2
  wire :spr_mmu_act_d, width: 3
  wire :spr_mmu_act_q, width: 3
  wire :spr_val_act_d, width: 4
  wire :spr_val_act_q, width: 4
  wire :spr_val_act
  wire :spr_match_act
  wire :spr_match_mas_act
  wire :spr_mas_data_out_act
  wire :mas_update_pending_act, width: 2
  wire :cswitch_q, width: 4
  wire :cp_flush_d, width: 2
  wire :cp_flush_q, width: 2
  wire :cp_flush_p1_d, width: 2
  wire :cp_flush_p1_q, width: 2
  wire :bin_2bit, width: 8
  wire :tidn
  wire :tiup
  wire :cp_flush_latch_delay_lclkr
  wire :cp_flush_latch_mpw1_b
  wire :cp_flush_latch_scin, width: 2
  wire :cp_flush_latch_scout, width: 2
  wire :cp_flush_latch_dout, width: 2
  wire :cp_flush_p1_latch_delay_lclkr
  wire :cp_flush_p1_latch_mpw1_b
  wire :cp_flush_p1_latch_scin, width: 2
  wire :cp_flush_p1_latch_scout, width: 2
  wire :cp_flush_p1_latch_dout, width: 2
  wire :spr_ctl_in_latch_delay_lclkr
  wire :spr_ctl_in_latch_mpw1_b
  wire :spr_ctl_in_latch_scin, width: 3
  wire :spr_ctl_in_latch_scout, width: 3
  wire :spr_ctl_in_latch_dout, width: 3
  wire :spr_etid_in_latch_delay_lclkr
  wire :spr_etid_in_latch_mpw1_b
  wire :spr_etid_in_latch_scin, width: 2
  wire :spr_etid_in_latch_scout, width: 2
  wire :spr_etid_in_latch_dout, width: 2
  wire :spr_addr_in_latch_delay_lclkr
  wire :spr_addr_in_latch_mpw1_b
  wire :spr_addr_in_latch_scin, width: 10
  wire :spr_addr_in_latch_scout, width: 10
  wire :spr_addr_in_latch_dout, width: 10
  wire :spr_addr_in_clone_latch_delay_lclkr
  wire :spr_addr_in_clone_latch_mpw1_b
  wire :spr_addr_in_clone_latch_scin, width: 10
  wire :spr_addr_in_clone_latch_scout, width: 10
  wire :spr_addr_in_clone_latch_dout, width: 10
  wire :spr_data_in_latch_delay_lclkr
  wire :spr_data_in_latch_mpw1_b
  wire :spr_data_in_latch_scin, width: 64
  wire :spr_data_in_latch_scout, width: 64
  wire :spr_data_in_latch_dout, width: 64
  wire :spr_ctl_int_latch_delay_lclkr
  wire :spr_ctl_int_latch_mpw1_b
  wire :spr_ctl_int_latch_scin, width: 3
  wire :spr_ctl_int_latch_scout, width: 3
  wire :spr_ctl_int_latch_dout, width: 3
  wire :spr_etid_int_latch_delay_lclkr
  wire :spr_etid_int_latch_mpw1_b
  wire :spr_etid_int_latch_scin, width: 2
  wire :spr_etid_int_latch_scout, width: 2
  wire :spr_etid_int_latch_dout, width: 2
  wire :spr_addr_int_latch_delay_lclkr
  wire :spr_addr_int_latch_mpw1_b
  wire :spr_addr_int_latch_scin, width: 10
  wire :spr_addr_int_latch_scout, width: 10
  wire :spr_addr_int_latch_dout, width: 10
  wire :spr_data_int_latch_delay_lclkr
  wire :spr_data_int_latch_mpw1_b
  wire :spr_data_int_latch_scin, width: 64
  wire :spr_data_int_latch_scout, width: 64
  wire :spr_data_int_latch_dout, width: 64
  wire :spr_ctl_out_latch_delay_lclkr
  wire :spr_ctl_out_latch_mpw1_b
  wire :spr_ctl_out_latch_scin, width: 3
  wire :spr_ctl_out_latch_scout, width: 3
  wire :spr_ctl_out_latch_dout, width: 3
  wire :spr_etid_out_latch_delay_lclkr
  wire :spr_etid_out_latch_mpw1_b
  wire :spr_etid_out_latch_scin, width: 2
  wire :spr_etid_out_latch_scout, width: 2
  wire :spr_etid_out_latch_dout, width: 2
  wire :spr_addr_out_latch_delay_lclkr
  wire :spr_addr_out_latch_mpw1_b
  wire :spr_addr_out_latch_scin, width: 10
  wire :spr_addr_out_latch_scout, width: 10
  wire :spr_addr_out_latch_dout, width: 10
  wire :spr_data_out_latch_delay_lclkr
  wire :spr_data_out_latch_mpw1_b
  wire :spr_data_out_latch_scin, width: 64
  wire :spr_data_out_latch_scout, width: 64
  wire :spr_data_out_latch_dout, width: 64
  wire :spr_match_any_mmu_latch_delay_lclkr
  wire :spr_match_any_mmu_latch_mpw1_b
  wire :spr_match_any_mmu_latch_scin
  wire :spr_match_any_mmu_latch_scout
  wire :spr_match_pid0_latch_delay_lclkr
  wire :spr_match_pid0_latch_mpw1_b
  wire :spr_match_pid0_latch_scin
  wire :spr_match_pid0_latch_scout
  wire :spr_match_pid1_latch_delay_lclkr
  wire :spr_match_pid1_latch_mpw1_b
  wire :spr_match_pid1_latch_scin
  wire :spr_match_pid1_latch_scout
  wire :spr_match_mmucr0_0_latch_delay_lclkr
  wire :spr_match_mmucr0_0_latch_mpw1_b
  wire :spr_match_mmucr0_0_latch_scin
  wire :spr_match_mmucr0_0_latch_scout
  wire :spr_match_mmucr0_1_latch_delay_lclkr
  wire :spr_match_mmucr0_1_latch_mpw1_b
  wire :spr_match_mmucr0_1_latch_scin
  wire :spr_match_mmucr0_1_latch_scout
  wire :spr_match_mmucr1_latch_delay_lclkr
  wire :spr_match_mmucr1_latch_mpw1_b
  wire :spr_match_mmucr1_latch_scin
  wire :spr_match_mmucr1_latch_scout
  wire :spr_match_mmucr2_latch_delay_lclkr
  wire :spr_match_mmucr2_latch_mpw1_b
  wire :spr_match_mmucr2_latch_scin
  wire :spr_match_mmucr2_latch_scout
  wire :spr_match_mmucr3_0_latch_delay_lclkr
  wire :spr_match_mmucr3_0_latch_mpw1_b
  wire :spr_match_mmucr3_0_latch_scin
  wire :spr_match_mmucr3_0_latch_scout
  wire :spr_match_mmucr3_1_latch_delay_lclkr
  wire :spr_match_mmucr3_1_latch_mpw1_b
  wire :spr_match_mmucr3_1_latch_scin
  wire :spr_match_mmucr3_1_latch_scout
  wire :spr_match_lpidr_latch_delay_lclkr
  wire :spr_match_lpidr_latch_mpw1_b
  wire :spr_match_lpidr_latch_scin
  wire :spr_match_lpidr_latch_scout
  wire :spr_match_mesr1_latch_delay_lclkr
  wire :spr_match_mesr1_latch_mpw1_b
  wire :spr_match_mesr1_latch_scin
  wire :spr_match_mesr1_latch_scout
  wire :spr_match_mesr2_latch_delay_lclkr
  wire :spr_match_mesr2_latch_mpw1_b
  wire :spr_match_mesr2_latch_scin
  wire :spr_match_mesr2_latch_scout
  wire :spr_match_mmucsr0_latch_delay_lclkr
  wire :spr_match_mmucsr0_latch_mpw1_b
  wire :spr_match_mmucsr0_latch_scin
  wire :spr_match_mmucsr0_latch_scout
  wire :spr_match_mmucfg_latch_delay_lclkr
  wire :spr_match_mmucfg_latch_mpw1_b
  wire :spr_match_mmucfg_latch_scin
  wire :spr_match_mmucfg_latch_scout
  wire :spr_match_tlb0cfg_latch_delay_lclkr
  wire :spr_match_tlb0cfg_latch_mpw1_b
  wire :spr_match_tlb0cfg_latch_scin
  wire :spr_match_tlb0cfg_latch_scout
  wire :spr_match_tlb0ps_latch_delay_lclkr
  wire :spr_match_tlb0ps_latch_mpw1_b
  wire :spr_match_tlb0ps_latch_scin
  wire :spr_match_tlb0ps_latch_scout
  wire :spr_match_lratcfg_latch_delay_lclkr
  wire :spr_match_lratcfg_latch_mpw1_b
  wire :spr_match_lratcfg_latch_scin
  wire :spr_match_lratcfg_latch_scout
  wire :spr_match_lratps_latch_delay_lclkr
  wire :spr_match_lratps_latch_mpw1_b
  wire :spr_match_lratps_latch_scin
  wire :spr_match_lratps_latch_scout
  wire :spr_match_eptcfg_latch_delay_lclkr
  wire :spr_match_eptcfg_latch_mpw1_b
  wire :spr_match_eptcfg_latch_scin
  wire :spr_match_eptcfg_latch_scout
  wire :spr_match_lper_0_latch_delay_lclkr
  wire :spr_match_lper_0_latch_mpw1_b
  wire :spr_match_lper_0_latch_scin
  wire :spr_match_lper_0_latch_scout
  wire :spr_match_lperu_0_latch_delay_lclkr
  wire :spr_match_lperu_0_latch_mpw1_b
  wire :spr_match_lperu_0_latch_scin
  wire :spr_match_lperu_0_latch_scout
  wire :spr_match_lper_1_latch_delay_lclkr
  wire :spr_match_lper_1_latch_mpw1_b
  wire :spr_match_lper_1_latch_scin
  wire :spr_match_lper_1_latch_scout
  wire :spr_match_lperu_1_latch_delay_lclkr
  wire :spr_match_lperu_1_latch_mpw1_b
  wire :spr_match_lperu_1_latch_scin
  wire :spr_match_lperu_1_latch_scout
  wire :spr_match_mas0_0_latch_delay_lclkr
  wire :spr_match_mas0_0_latch_mpw1_b
  wire :spr_match_mas0_0_latch_scin
  wire :spr_match_mas0_0_latch_scout
  wire :spr_match_mas1_0_latch_delay_lclkr
  wire :spr_match_mas1_0_latch_mpw1_b
  wire :spr_match_mas1_0_latch_scin
  wire :spr_match_mas1_0_latch_scout
  wire :spr_match_mas2_0_latch_delay_lclkr
  wire :spr_match_mas2_0_latch_mpw1_b
  wire :spr_match_mas2_0_latch_scin
  wire :spr_match_mas2_0_latch_scout
  wire :spr_match_mas3_0_latch_delay_lclkr
  wire :spr_match_mas3_0_latch_mpw1_b
  wire :spr_match_mas3_0_latch_scin
  wire :spr_match_mas3_0_latch_scout
  wire :spr_match_mas4_0_latch_delay_lclkr
  wire :spr_match_mas4_0_latch_mpw1_b
  wire :spr_match_mas4_0_latch_scin
  wire :spr_match_mas4_0_latch_scout
  wire :spr_match_mas5_0_latch_delay_lclkr
  wire :spr_match_mas5_0_latch_mpw1_b
  wire :spr_match_mas5_0_latch_scin
  wire :spr_match_mas5_0_latch_scout
  wire :spr_match_mas6_0_latch_delay_lclkr
  wire :spr_match_mas6_0_latch_mpw1_b
  wire :spr_match_mas6_0_latch_scin
  wire :spr_match_mas6_0_latch_scout
  wire :spr_match_mas7_0_latch_delay_lclkr
  wire :spr_match_mas7_0_latch_mpw1_b
  wire :spr_match_mas7_0_latch_scin
  wire :spr_match_mas7_0_latch_scout
  wire :spr_match_mas8_0_latch_delay_lclkr
  wire :spr_match_mas8_0_latch_mpw1_b
  wire :spr_match_mas8_0_latch_scin
  wire :spr_match_mas8_0_latch_scout
  wire :spr_match_mas2u_0_latch_delay_lclkr
  wire :spr_match_mas2u_0_latch_mpw1_b
  wire :spr_match_mas2u_0_latch_scin
  wire :spr_match_mas2u_0_latch_scout
  wire :spr_match_mas01_64b_0_latch_delay_lclkr
  wire :spr_match_mas01_64b_0_latch_mpw1_b
  wire :spr_match_mas01_64b_0_latch_scin
  wire :spr_match_mas01_64b_0_latch_scout
  wire :spr_match_mas56_64b_0_latch_delay_lclkr
  wire :spr_match_mas56_64b_0_latch_mpw1_b
  wire :spr_match_mas56_64b_0_latch_scin
  wire :spr_match_mas56_64b_0_latch_scout
  wire :spr_match_mas73_64b_0_latch_delay_lclkr
  wire :spr_match_mas73_64b_0_latch_mpw1_b
  wire :spr_match_mas73_64b_0_latch_scin
  wire :spr_match_mas73_64b_0_latch_scout
  wire :spr_match_mas81_64b_0_latch_delay_lclkr
  wire :spr_match_mas81_64b_0_latch_mpw1_b
  wire :spr_match_mas81_64b_0_latch_scin
  wire :spr_match_mas81_64b_0_latch_scout
  wire :spr_match_mas0_1_latch_delay_lclkr
  wire :spr_match_mas0_1_latch_mpw1_b
  wire :spr_match_mas0_1_latch_scin
  wire :spr_match_mas0_1_latch_scout
  wire :spr_match_mas1_1_latch_delay_lclkr
  wire :spr_match_mas1_1_latch_mpw1_b
  wire :spr_match_mas1_1_latch_scin
  wire :spr_match_mas1_1_latch_scout
  wire :spr_match_mas2_1_latch_delay_lclkr
  wire :spr_match_mas2_1_latch_mpw1_b
  wire :spr_match_mas2_1_latch_scin
  wire :spr_match_mas2_1_latch_scout
  wire :spr_match_mas3_1_latch_delay_lclkr
  wire :spr_match_mas3_1_latch_mpw1_b
  wire :spr_match_mas3_1_latch_scin
  wire :spr_match_mas3_1_latch_scout
  wire :spr_match_mas4_1_latch_delay_lclkr
  wire :spr_match_mas4_1_latch_mpw1_b
  wire :spr_match_mas4_1_latch_scin
  wire :spr_match_mas4_1_latch_scout
  wire :spr_match_mas5_1_latch_delay_lclkr
  wire :spr_match_mas5_1_latch_mpw1_b
  wire :spr_match_mas5_1_latch_scin
  wire :spr_match_mas5_1_latch_scout
  wire :spr_match_mas6_1_latch_delay_lclkr
  wire :spr_match_mas6_1_latch_mpw1_b
  wire :spr_match_mas6_1_latch_scin
  wire :spr_match_mas6_1_latch_scout
  wire :spr_match_mas7_1_latch_delay_lclkr
  wire :spr_match_mas7_1_latch_mpw1_b
  wire :spr_match_mas7_1_latch_scin
  wire :spr_match_mas7_1_latch_scout
  wire :spr_match_mas8_1_latch_delay_lclkr
  wire :spr_match_mas8_1_latch_mpw1_b
  wire :spr_match_mas8_1_latch_scin
  wire :spr_match_mas8_1_latch_scout
  wire :spr_match_mas2u_1_latch_delay_lclkr
  wire :spr_match_mas2u_1_latch_mpw1_b
  wire :spr_match_mas2u_1_latch_scin
  wire :spr_match_mas2u_1_latch_scout
  wire :spr_match_mas01_64b_1_latch_delay_lclkr
  wire :spr_match_mas01_64b_1_latch_mpw1_b
  wire :spr_match_mas01_64b_1_latch_scin
  wire :spr_match_mas01_64b_1_latch_scout
  wire :spr_match_mas56_64b_1_latch_delay_lclkr
  wire :spr_match_mas56_64b_1_latch_mpw1_b
  wire :spr_match_mas56_64b_1_latch_scin
  wire :spr_match_mas56_64b_1_latch_scout
  wire :spr_match_mas73_64b_1_latch_delay_lclkr
  wire :spr_match_mas73_64b_1_latch_mpw1_b
  wire :spr_match_mas73_64b_1_latch_scin
  wire :spr_match_mas73_64b_1_latch_scout
  wire :spr_match_mas81_64b_1_latch_delay_lclkr
  wire :spr_match_mas81_64b_1_latch_mpw1_b
  wire :spr_match_mas81_64b_1_latch_scin
  wire :spr_match_mas81_64b_1_latch_scout
  wire :spr_match_64b_latch_delay_lclkr
  wire :spr_match_64b_latch_mpw1_b
  wire :spr_match_64b_latch_scin
  wire :spr_match_64b_latch_scout
  wire :spr_mas_data_out_latch_delay_lclkr
  wire :spr_mas_data_out_latch_mpw1_b
  wire :spr_mas_data_out_latch_scin, width: 64
  wire :spr_mas_data_out_latch_scout, width: 64
  wire :spr_mas_data_out_latch_dout, width: 64
  wire :spr_match_any_mas_latch_delay_lclkr
  wire :spr_match_any_mas_latch_mpw1_b
  wire :spr_match_any_mas_latch_scin
  wire :spr_match_any_mas_latch_scout
  wire :pid0_latch_act
  wire :pid0_latch_delay_lclkr
  wire :pid0_latch_mpw1_b
  wire :pid0_latch_scin, width: 14
  wire :pid0_latch_scout, width: 14
  wire :pid0_latch_dout, width: 14
  wire :pid1_latch_act
  wire :pid1_latch_delay_lclkr
  wire :pid1_latch_mpw1_b
  wire :pid1_latch_scin, width: 14
  wire :pid1_latch_scout, width: 14
  wire :pid1_latch_dout, width: 14
  wire :mmucr0_0_latch_delay_lclkr
  wire :mmucr0_0_latch_mpw1_b
  wire :mmucr0_0_latch_scin, width: 20
  wire :mmucr0_0_latch_scout, width: 20
  wire :mmucr0_0_latch_dout, width: 20
  wire :mmucr0_1_latch_delay_lclkr
  wire :mmucr0_1_latch_mpw1_b
  wire :mmucr0_1_latch_scin, width: 20
  wire :mmucr0_1_latch_scout, width: 20
  wire :mmucr0_1_latch_dout, width: 20
  wire :mmucr1_latch_delay_lclkr
  wire :mmucr1_latch_mpw1_b
  wire :mmucr1_latch_scin, width: 32
  wire :mmucr1_latch_scout, width: 32
  wire :mmucr1_latch_dout, width: 32
  wire :mmucr2_latch_delay_lclkr
  wire :mmucr2_latch_mpw1_b
  wire :mmucr2_latch_scin, width: 32
  wire :mmucr2_latch_scout, width: 32
  wire :mmucr2_latch_dout, width: 32
  wire :mmucr3_0_latch_act
  wire :mmucr3_0_latch_delay_lclkr
  wire :mmucr3_0_latch_mpw1_b
  wire :mmucr3_0_latch_scin, width: 15
  wire :mmucr3_0_latch_scout, width: 15
  wire :mmucr3_0_latch_dout, width: 15
  wire :tstmode4k_0_latch_act
  wire :tstmode4k_0_latch_delay_lclkr
  wire :tstmode4k_0_latch_mpw1_b
  wire :tstmode4k_0_latch_scin, width: 4
  wire :tstmode4k_0_latch_scout, width: 4
  wire :mmucr3_1_latch_act
  wire :mmucr3_1_latch_delay_lclkr
  wire :mmucr3_1_latch_mpw1_b
  wire :mmucr3_1_latch_scin, width: 15
  wire :mmucr3_1_latch_scout, width: 15
  wire :mmucr3_1_latch_dout, width: 15
  wire :tstmode4k_1_latch_act
  wire :tstmode4k_1_latch_delay_lclkr
  wire :tstmode4k_1_latch_mpw1_b
  wire :tstmode4k_1_latch_scin, width: 4
  wire :tstmode4k_1_latch_scout, width: 4
  wire :lpidr_latch_act
  wire :lpidr_latch_delay_lclkr
  wire :lpidr_latch_mpw1_b
  wire :lpidr_latch_scin, width: 8
  wire :lpidr_latch_scout, width: 8
  wire :lpidr_latch_dout, width: 8
  wire :mesr1_latch_act
  wire :mesr1_latch_delay_lclkr
  wire :mesr1_latch_mpw1_b
  wire :mesr1_latch_scin, width: 24
  wire :mesr1_latch_scout, width: 24
  wire :mesr2_latch_act
  wire :mesr2_latch_delay_lclkr
  wire :mesr2_latch_mpw1_b
  wire :mesr2_latch_scin, width: 24
  wire :mesr2_latch_scout, width: 24
  wire :mas0_0_atsel_latch_act
  wire :mas0_0_atsel_latch_delay_lclkr
  wire :mas0_0_atsel_latch_mpw1_b
  wire :mas0_0_atsel_latch_scin
  wire :mas0_0_atsel_latch_scout
  wire :mas0_0_esel_latch_act
  wire :mas0_0_esel_latch_delay_lclkr
  wire :mas0_0_esel_latch_mpw1_b
  wire :mas0_0_esel_latch_scin, width: 3
  wire :mas0_0_esel_latch_scout, width: 3
  wire :mas0_0_esel_latch_dout, width: 3
  wire :mas0_0_hes_latch_act
  wire :mas0_0_hes_latch_delay_lclkr
  wire :mas0_0_hes_latch_mpw1_b
  wire :mas0_0_hes_latch_scin
  wire :mas0_0_hes_latch_scout
  wire :mas0_0_wq_latch_act
  wire :mas0_0_wq_latch_delay_lclkr
  wire :mas0_0_wq_latch_mpw1_b
  wire :mas0_0_wq_latch_scin, width: 2
  wire :mas0_0_wq_latch_scout, width: 2
  wire :mas0_0_wq_latch_dout, width: 2
  wire :mas1_0_v_latch_act
  wire :mas1_0_v_latch_delay_lclkr
  wire :mas1_0_v_latch_mpw1_b
  wire :mas1_0_v_latch_scin
  wire :mas1_0_v_latch_scout
  wire :mas1_0_iprot_latch_act
  wire :mas1_0_iprot_latch_delay_lclkr
  wire :mas1_0_iprot_latch_mpw1_b
  wire :mas1_0_iprot_latch_scin
  wire :mas1_0_iprot_latch_scout
  wire :mas1_0_tid_latch_act
  wire :mas1_0_tid_latch_delay_lclkr
  wire :mas1_0_tid_latch_mpw1_b
  wire :mas1_0_tid_latch_scin, width: 14
  wire :mas1_0_tid_latch_scout, width: 14
  wire :mas1_0_tid_latch_dout, width: 14
  wire :mas1_0_ind_latch_act
  wire :mas1_0_ind_latch_delay_lclkr
  wire :mas1_0_ind_latch_mpw1_b
  wire :mas1_0_ind_latch_scin
  wire :mas1_0_ind_latch_scout
  wire :mas1_0_ts_latch_act
  wire :mas1_0_ts_latch_delay_lclkr
  wire :mas1_0_ts_latch_mpw1_b
  wire :mas1_0_ts_latch_scin
  wire :mas1_0_ts_latch_scout
  wire :mas1_0_tsize_latch_act
  wire :mas1_0_tsize_latch_delay_lclkr
  wire :mas1_0_tsize_latch_mpw1_b
  wire :mas1_0_tsize_latch_scin, width: 4
  wire :mas1_0_tsize_latch_scout, width: 4
  wire :mas1_0_tsize_latch_dout, width: 4
  wire :mas2_0_epn_latch_act
  wire :mas2_0_epn_latch_delay_lclkr
  wire :mas2_0_epn_latch_mpw1_b
  wire :mas2_0_epn_latch_scin, width: 52
  wire :mas2_0_epn_latch_scout, width: 52
  wire :mas2_0_epn_latch_dout, width: 52
  wire :mas2_0_wimge_latch_act
  wire :mas2_0_wimge_latch_delay_lclkr
  wire :mas2_0_wimge_latch_mpw1_b
  wire :mas2_0_wimge_latch_scin, width: 5
  wire :mas2_0_wimge_latch_scout, width: 5
  wire :mas2_0_wimge_latch_dout, width: 5
  wire :mas3_0_rpnl_latch_act
  wire :mas3_0_rpnl_latch_delay_lclkr
  wire :mas3_0_rpnl_latch_mpw1_b
  wire :mas3_0_rpnl_latch_scin, width: 21
  wire :mas3_0_rpnl_latch_scout, width: 21
  wire :mas3_0_rpnl_latch_dout, width: 21
  wire :mas3_0_ubits_latch_act
  wire :mas3_0_ubits_latch_delay_lclkr
  wire :mas3_0_ubits_latch_mpw1_b
  wire :mas3_0_ubits_latch_scin, width: 4
  wire :mas3_0_ubits_latch_scout, width: 4
  wire :mas3_0_ubits_latch_dout, width: 4
  wire :mas3_0_usxwr_latch_act
  wire :mas3_0_usxwr_latch_delay_lclkr
  wire :mas3_0_usxwr_latch_mpw1_b
  wire :mas3_0_usxwr_latch_scin, width: 6
  wire :mas3_0_usxwr_latch_scout, width: 6
  wire :mas3_0_usxwr_latch_dout, width: 6
  wire :mas4_0_indd_latch_act
  wire :mas4_0_indd_latch_delay_lclkr
  wire :mas4_0_indd_latch_mpw1_b
  wire :mas4_0_indd_latch_scin
  wire :mas4_0_indd_latch_scout
  wire :mas4_0_tsized_latch_act
  wire :mas4_0_tsized_latch_delay_lclkr
  wire :mas4_0_tsized_latch_mpw1_b
  wire :mas4_0_tsized_latch_scin, width: 4
  wire :mas4_0_tsized_latch_scout, width: 4
  wire :mas4_0_tsized_latch_dout, width: 4
  wire :mas4_0_wimged_latch_act
  wire :mas4_0_wimged_latch_delay_lclkr
  wire :mas4_0_wimged_latch_mpw1_b
  wire :mas4_0_wimged_latch_scin, width: 5
  wire :mas4_0_wimged_latch_scout, width: 5
  wire :mas4_0_wimged_latch_dout, width: 5
  wire :mas5_0_sgs_latch_act
  wire :mas5_0_sgs_latch_delay_lclkr
  wire :mas5_0_sgs_latch_mpw1_b
  wire :mas5_0_sgs_latch_scin
  wire :mas5_0_sgs_latch_scout
  wire :mas5_0_slpid_latch_act
  wire :mas5_0_slpid_latch_delay_lclkr
  wire :mas5_0_slpid_latch_mpw1_b
  wire :mas5_0_slpid_latch_scin, width: 8
  wire :mas5_0_slpid_latch_scout, width: 8
  wire :mas5_0_slpid_latch_dout, width: 8
  wire :mas6_0_spid_latch_act
  wire :mas6_0_spid_latch_delay_lclkr
  wire :mas6_0_spid_latch_mpw1_b
  wire :mas6_0_spid_latch_scin, width: 14
  wire :mas6_0_spid_latch_scout, width: 14
  wire :mas6_0_spid_latch_dout, width: 14
  wire :mas6_0_isize_latch_act
  wire :mas6_0_isize_latch_delay_lclkr
  wire :mas6_0_isize_latch_mpw1_b
  wire :mas6_0_isize_latch_scin, width: 4
  wire :mas6_0_isize_latch_scout, width: 4
  wire :mas6_0_isize_latch_dout, width: 4
  wire :mas6_0_sind_latch_act
  wire :mas6_0_sind_latch_delay_lclkr
  wire :mas6_0_sind_latch_mpw1_b
  wire :mas6_0_sind_latch_scin
  wire :mas6_0_sind_latch_scout
  wire :mas6_0_sas_latch_act
  wire :mas6_0_sas_latch_delay_lclkr
  wire :mas6_0_sas_latch_mpw1_b
  wire :mas6_0_sas_latch_scin
  wire :mas6_0_sas_latch_scout
  wire :mas7_0_rpnu_latch_act
  wire :mas7_0_rpnu_latch_delay_lclkr
  wire :mas7_0_rpnu_latch_mpw1_b
  wire :mas7_0_rpnu_latch_scin, width: 10
  wire :mas7_0_rpnu_latch_scout, width: 10
  wire :mas7_0_rpnu_latch_dout, width: 10
  wire :mas8_0_tgs_latch_act
  wire :mas8_0_tgs_latch_delay_lclkr
  wire :mas8_0_tgs_latch_mpw1_b
  wire :mas8_0_tgs_latch_scin
  wire :mas8_0_tgs_latch_scout
  wire :mas8_0_vf_latch_act
  wire :mas8_0_vf_latch_delay_lclkr
  wire :mas8_0_vf_latch_mpw1_b
  wire :mas8_0_vf_latch_scin
  wire :mas8_0_vf_latch_scout
  wire :mas8_0_tlpid_latch_act
  wire :mas8_0_tlpid_latch_delay_lclkr
  wire :mas8_0_tlpid_latch_mpw1_b
  wire :mas8_0_tlpid_latch_scin, width: 8
  wire :mas8_0_tlpid_latch_scout, width: 8
  wire :mas8_0_tlpid_latch_dout, width: 8
  wire :mas0_1_atsel_latch_act
  wire :mas0_1_atsel_latch_delay_lclkr
  wire :mas0_1_atsel_latch_mpw1_b
  wire :mas0_1_atsel_latch_scin
  wire :mas0_1_atsel_latch_scout
  wire :mas0_1_esel_latch_act
  wire :mas0_1_esel_latch_delay_lclkr
  wire :mas0_1_esel_latch_mpw1_b
  wire :mas0_1_esel_latch_scin, width: 3
  wire :mas0_1_esel_latch_scout, width: 3
  wire :mas0_1_esel_latch_dout, width: 3
  wire :mas0_1_hes_latch_act
  wire :mas0_1_hes_latch_delay_lclkr
  wire :mas0_1_hes_latch_mpw1_b
  wire :mas0_1_hes_latch_scin
  wire :mas0_1_hes_latch_scout
  wire :mas0_1_wq_latch_act
  wire :mas0_1_wq_latch_delay_lclkr
  wire :mas0_1_wq_latch_mpw1_b
  wire :mas0_1_wq_latch_scin, width: 2
  wire :mas0_1_wq_latch_scout, width: 2
  wire :mas0_1_wq_latch_dout, width: 2
  wire :mas1_1_v_latch_act
  wire :mas1_1_v_latch_delay_lclkr
  wire :mas1_1_v_latch_mpw1_b
  wire :mas1_1_v_latch_scin
  wire :mas1_1_v_latch_scout
  wire :mas1_1_iprot_latch_act
  wire :mas1_1_iprot_latch_delay_lclkr
  wire :mas1_1_iprot_latch_mpw1_b
  wire :mas1_1_iprot_latch_scin
  wire :mas1_1_iprot_latch_scout
  wire :mas1_1_tid_latch_act
  wire :mas1_1_tid_latch_delay_lclkr
  wire :mas1_1_tid_latch_mpw1_b
  wire :mas1_1_tid_latch_scin, width: 14
  wire :mas1_1_tid_latch_scout, width: 14
  wire :mas1_1_tid_latch_dout, width: 14
  wire :mas1_1_ind_latch_act
  wire :mas1_1_ind_latch_delay_lclkr
  wire :mas1_1_ind_latch_mpw1_b
  wire :mas1_1_ind_latch_scin
  wire :mas1_1_ind_latch_scout
  wire :mas1_1_ts_latch_act
  wire :mas1_1_ts_latch_delay_lclkr
  wire :mas1_1_ts_latch_mpw1_b
  wire :mas1_1_ts_latch_scin
  wire :mas1_1_ts_latch_scout
  wire :mas1_1_tsize_latch_act
  wire :mas1_1_tsize_latch_delay_lclkr
  wire :mas1_1_tsize_latch_mpw1_b
  wire :mas1_1_tsize_latch_scin, width: 4
  wire :mas1_1_tsize_latch_scout, width: 4
  wire :mas1_1_tsize_latch_dout, width: 4
  wire :mas2_1_epn_latch_act
  wire :mas2_1_epn_latch_delay_lclkr
  wire :mas2_1_epn_latch_mpw1_b
  wire :mas2_1_epn_latch_scin, width: 52
  wire :mas2_1_epn_latch_scout, width: 52
  wire :mas2_1_epn_latch_dout, width: 52
  wire :mas2_1_wimge_latch_act
  wire :mas2_1_wimge_latch_delay_lclkr
  wire :mas2_1_wimge_latch_mpw1_b
  wire :mas2_1_wimge_latch_scin, width: 5
  wire :mas2_1_wimge_latch_scout, width: 5
  wire :mas2_1_wimge_latch_dout, width: 5
  wire :mas3_1_rpnl_latch_act
  wire :mas3_1_rpnl_latch_delay_lclkr
  wire :mas3_1_rpnl_latch_mpw1_b
  wire :mas3_1_rpnl_latch_scin, width: 21
  wire :mas3_1_rpnl_latch_scout, width: 21
  wire :mas3_1_rpnl_latch_dout, width: 21
  wire :mas3_1_ubits_latch_act
  wire :mas3_1_ubits_latch_delay_lclkr
  wire :mas3_1_ubits_latch_mpw1_b
  wire :mas3_1_ubits_latch_scin, width: 4
  wire :mas3_1_ubits_latch_scout, width: 4
  wire :mas3_1_ubits_latch_dout, width: 4
  wire :mas3_1_usxwr_latch_act
  wire :mas3_1_usxwr_latch_delay_lclkr
  wire :mas3_1_usxwr_latch_mpw1_b
  wire :mas3_1_usxwr_latch_scin, width: 6
  wire :mas3_1_usxwr_latch_scout, width: 6
  wire :mas3_1_usxwr_latch_dout, width: 6
  wire :mas4_1_indd_latch_act
  wire :mas4_1_indd_latch_delay_lclkr
  wire :mas4_1_indd_latch_mpw1_b
  wire :mas4_1_indd_latch_scin
  wire :mas4_1_indd_latch_scout
  wire :mas4_1_tsized_latch_act
  wire :mas4_1_tsized_latch_delay_lclkr
  wire :mas4_1_tsized_latch_mpw1_b
  wire :mas4_1_tsized_latch_scin, width: 4
  wire :mas4_1_tsized_latch_scout, width: 4
  wire :mas4_1_tsized_latch_dout, width: 4
  wire :mas4_1_wimged_latch_act
  wire :mas4_1_wimged_latch_delay_lclkr
  wire :mas4_1_wimged_latch_mpw1_b
  wire :mas4_1_wimged_latch_scin, width: 5
  wire :mas4_1_wimged_latch_scout, width: 5
  wire :mas4_1_wimged_latch_dout, width: 5
  wire :mas5_1_sgs_latch_act
  wire :mas5_1_sgs_latch_delay_lclkr
  wire :mas5_1_sgs_latch_mpw1_b
  wire :mas5_1_sgs_latch_scin
  wire :mas5_1_sgs_latch_scout
  wire :mas5_1_slpid_latch_act
  wire :mas5_1_slpid_latch_delay_lclkr
  wire :mas5_1_slpid_latch_mpw1_b
  wire :mas5_1_slpid_latch_scin, width: 8
  wire :mas5_1_slpid_latch_scout, width: 8
  wire :mas5_1_slpid_latch_dout, width: 8
  wire :mas6_1_spid_latch_act
  wire :mas6_1_spid_latch_delay_lclkr
  wire :mas6_1_spid_latch_mpw1_b
  wire :mas6_1_spid_latch_scin, width: 14
  wire :mas6_1_spid_latch_scout, width: 14
  wire :mas6_1_spid_latch_dout, width: 14
  wire :mas6_1_isize_latch_act
  wire :mas6_1_isize_latch_delay_lclkr
  wire :mas6_1_isize_latch_mpw1_b
  wire :mas6_1_isize_latch_scin, width: 4
  wire :mas6_1_isize_latch_scout, width: 4
  wire :mas6_1_isize_latch_dout, width: 4
  wire :mas6_1_sind_latch_act
  wire :mas6_1_sind_latch_delay_lclkr
  wire :mas6_1_sind_latch_mpw1_b
  wire :mas6_1_sind_latch_scin
  wire :mas6_1_sind_latch_scout
  wire :mas6_1_sas_latch_act
  wire :mas6_1_sas_latch_delay_lclkr
  wire :mas6_1_sas_latch_mpw1_b
  wire :mas6_1_sas_latch_scin
  wire :mas6_1_sas_latch_scout
  wire :mas7_1_rpnu_latch_act
  wire :mas7_1_rpnu_latch_delay_lclkr
  wire :mas7_1_rpnu_latch_mpw1_b
  wire :mas7_1_rpnu_latch_scin, width: 10
  wire :mas7_1_rpnu_latch_scout, width: 10
  wire :mas7_1_rpnu_latch_dout, width: 10
  wire :mas8_1_tgs_latch_act
  wire :mas8_1_tgs_latch_delay_lclkr
  wire :mas8_1_tgs_latch_mpw1_b
  wire :mas8_1_tgs_latch_scin
  wire :mas8_1_tgs_latch_scout
  wire :mas8_1_vf_latch_act
  wire :mas8_1_vf_latch_delay_lclkr
  wire :mas8_1_vf_latch_mpw1_b
  wire :mas8_1_vf_latch_scin
  wire :mas8_1_vf_latch_scout
  wire :mas8_1_tlpid_latch_act
  wire :mas8_1_tlpid_latch_delay_lclkr
  wire :mas8_1_tlpid_latch_mpw1_b
  wire :mas8_1_tlpid_latch_scin, width: 8
  wire :mas8_1_tlpid_latch_scout, width: 8
  wire :mas8_1_tlpid_latch_dout, width: 8
  wire :mmucsr0_tlb0fi_latch_delay_lclkr
  wire :mmucsr0_tlb0fi_latch_mpw1_b
  wire :mmucsr0_tlb0fi_latch_scin
  wire :mmucsr0_tlb0fi_latch_scout
  wire :lper_0_alpn_latch_act
  wire :lper_0_alpn_latch_delay_lclkr
  wire :lper_0_alpn_latch_mpw1_b
  wire :lper_0_alpn_latch_scin, width: 30
  wire :lper_0_alpn_latch_scout, width: 30
  wire :lper_0_lps_latch_act
  wire :lper_0_lps_latch_delay_lclkr
  wire :lper_0_lps_latch_mpw1_b
  wire :lper_0_lps_latch_scin, width: 4
  wire :lper_0_lps_latch_scout, width: 4
  wire :lper_1_alpn_latch_act
  wire :lper_1_alpn_latch_delay_lclkr
  wire :lper_1_alpn_latch_mpw1_b
  wire :lper_1_alpn_latch_scin, width: 30
  wire :lper_1_alpn_latch_scout, width: 30
  wire :lper_1_lps_latch_act
  wire :lper_1_lps_latch_delay_lclkr
  wire :lper_1_lps_latch_mpw1_b
  wire :lper_1_lps_latch_scin, width: 4
  wire :lper_1_lps_latch_scout, width: 4
  wire :spr_mmu_act_latch_delay_lclkr
  wire :spr_mmu_act_latch_mpw1_b
  wire :spr_mmu_act_latch_scin, width: 3
  wire :spr_mmu_act_latch_scout, width: 3
  wire :spr_val_act_latch_delay_lclkr
  wire :spr_val_act_latch_mpw1_b
  wire :spr_val_act_latch_scin, width: 4
  wire :spr_val_act_latch_scout, width: 4
  wire :cp_mm_except_taken_t0_latch_delay_lclkr
  wire :cp_mm_except_taken_t0_latch_mpw1_b
  wire :cp_mm_except_taken_t0_latch_scin, width: 6
  wire :cp_mm_except_taken_t0_latch_scout, width: 6
  wire :tlb_mas_dtlb_error_pending_latch_delay_lclkr
  wire :tlb_mas_dtlb_error_pending_latch_mpw1_b
  wire :tlb_mas_dtlb_error_pending_latch_scin, width: 2
  wire :tlb_mas_dtlb_error_pending_latch_scout, width: 2
  wire :tlb_mas_itlb_error_pending_latch_delay_lclkr
  wire :tlb_mas_itlb_error_pending_latch_mpw1_b
  wire :tlb_mas_itlb_error_pending_latch_scin, width: 2
  wire :tlb_mas_itlb_error_pending_latch_scout, width: 2
  wire :tlb_lper_we_pending_latch_delay_lclkr
  wire :tlb_lper_we_pending_latch_mpw1_b
  wire :tlb_lper_we_pending_latch_scin, width: 2
  wire :tlb_lper_we_pending_latch_scout, width: 2
  wire :tlb_mmucr1_we_pending_latch_delay_lclkr
  wire :tlb_mmucr1_we_pending_latch_mpw1_b
  wire :tlb_mmucr1_we_pending_latch_scin, width: 2
  wire :tlb_mmucr1_we_pending_latch_scout, width: 2
  wire :ierat_mmucr1_we_pending_latch_delay_lclkr
  wire :ierat_mmucr1_we_pending_latch_mpw1_b
  wire :ierat_mmucr1_we_pending_latch_scin, width: 2
  wire :ierat_mmucr1_we_pending_latch_scout, width: 2
  wire :derat_mmucr1_we_pending_latch_delay_lclkr
  wire :derat_mmucr1_we_pending_latch_mpw1_b
  wire :derat_mmucr1_we_pending_latch_scin, width: 2
  wire :derat_mmucr1_we_pending_latch_scout, width: 2
  wire :tlb_mas1_0_ts_error_latch_act
  wire :tlb_mas1_0_ts_error_latch_delay_lclkr
  wire :tlb_mas1_0_ts_error_latch_mpw1_b
  wire :tlb_mas1_0_ts_error_latch_scin
  wire :tlb_mas1_0_ts_error_latch_scout
  wire :tlb_mas1_0_tid_error_latch_act
  wire :tlb_mas1_0_tid_error_latch_delay_lclkr
  wire :tlb_mas1_0_tid_error_latch_mpw1_b
  wire :tlb_mas1_0_tid_error_latch_scin, width: 14
  wire :tlb_mas1_0_tid_error_latch_scout, width: 14
  wire :tlb_mas2_0_epn_error_latch_act
  wire :tlb_mas2_0_epn_error_latch_delay_lclkr
  wire :tlb_mas2_0_epn_error_latch_mpw1_b
  wire :tlb_mas2_0_epn_error_latch_scin, width: 52
  wire :tlb_mas2_0_epn_error_latch_scout, width: 52
  wire :tlb_lper_0_lpn_latch_act
  wire :tlb_lper_0_lpn_latch_delay_lclkr
  wire :tlb_lper_0_lpn_latch_mpw1_b
  wire :tlb_lper_0_lpn_latch_scin, width: 30
  wire :tlb_lper_0_lpn_latch_scout, width: 30
  wire :tlb_lper_0_lps_latch_act
  wire :tlb_lper_0_lps_latch_delay_lclkr
  wire :tlb_lper_0_lps_latch_mpw1_b
  wire :tlb_lper_0_lps_latch_scin, width: 4
  wire :tlb_lper_0_lps_latch_scout, width: 4
  wire :tlb_mmucr1_0_een_latch_act
  wire :tlb_mmucr1_0_een_latch_delay_lclkr
  wire :tlb_mmucr1_0_een_latch_mpw1_b
  wire :tlb_mmucr1_0_een_latch_scin, width: 9
  wire :tlb_mmucr1_0_een_latch_scout, width: 9
  wire :ierat_mmucr1_0_een_latch_act
  wire :ierat_mmucr1_0_een_latch_delay_lclkr
  wire :ierat_mmucr1_0_een_latch_mpw1_b
  wire :ierat_mmucr1_0_een_latch_scin, width: 4
  wire :ierat_mmucr1_0_een_latch_scout, width: 4
  wire :derat_mmucr1_0_een_latch_act
  wire :derat_mmucr1_0_een_latch_delay_lclkr
  wire :derat_mmucr1_0_een_latch_mpw1_b
  wire :derat_mmucr1_0_een_latch_scin, width: 5
  wire :derat_mmucr1_0_een_latch_scout, width: 5
  wire :cp_mm_except_taken_t1_latch_delay_lclkr
  wire :cp_mm_except_taken_t1_latch_mpw1_b
  wire :cp_mm_except_taken_t1_latch_scin, width: 6
  wire :cp_mm_except_taken_t1_latch_scout, width: 6
  wire :tlb_mas1_1_ts_error_latch_act
  wire :tlb_mas1_1_ts_error_latch_delay_lclkr
  wire :tlb_mas1_1_ts_error_latch_mpw1_b
  wire :tlb_mas1_1_ts_error_latch_scin
  wire :tlb_mas1_1_ts_error_latch_scout
  wire :tlb_mas1_1_tid_error_latch_act
  wire :tlb_mas1_1_tid_error_latch_delay_lclkr
  wire :tlb_mas1_1_tid_error_latch_mpw1_b
  wire :tlb_mas1_1_tid_error_latch_scin, width: 14
  wire :tlb_mas1_1_tid_error_latch_scout, width: 14
  wire :tlb_mas2_1_epn_error_latch_act
  wire :tlb_mas2_1_epn_error_latch_delay_lclkr
  wire :tlb_mas2_1_epn_error_latch_mpw1_b
  wire :tlb_mas2_1_epn_error_latch_scin, width: 52
  wire :tlb_mas2_1_epn_error_latch_scout, width: 52
  wire :tlb_lper_1_lpn_latch_act
  wire :tlb_lper_1_lpn_latch_delay_lclkr
  wire :tlb_lper_1_lpn_latch_mpw1_b
  wire :tlb_lper_1_lpn_latch_scin, width: 30
  wire :tlb_lper_1_lpn_latch_scout, width: 30
  wire :tlb_lper_1_lps_latch_act
  wire :tlb_lper_1_lps_latch_delay_lclkr
  wire :tlb_lper_1_lps_latch_mpw1_b
  wire :tlb_lper_1_lps_latch_scin, width: 4
  wire :tlb_lper_1_lps_latch_scout, width: 4
  wire :tlb_mmucr1_1_een_latch_act
  wire :tlb_mmucr1_1_een_latch_delay_lclkr
  wire :tlb_mmucr1_1_een_latch_mpw1_b
  wire :tlb_mmucr1_1_een_latch_scin, width: 9
  wire :tlb_mmucr1_1_een_latch_scout, width: 9
  wire :ierat_mmucr1_1_een_latch_act
  wire :ierat_mmucr1_1_een_latch_delay_lclkr
  wire :ierat_mmucr1_1_een_latch_mpw1_b
  wire :ierat_mmucr1_1_een_latch_scin, width: 4
  wire :ierat_mmucr1_1_een_latch_scout, width: 4
  wire :derat_mmucr1_1_een_latch_act
  wire :derat_mmucr1_1_een_latch_delay_lclkr
  wire :derat_mmucr1_1_een_latch_mpw1_b
  wire :derat_mmucr1_1_een_latch_scin, width: 5
  wire :derat_mmucr1_1_een_latch_scout, width: 5
  wire :cswitch_latch_delay_lclkr
  wire :cswitch_latch_mpw1_b
  wire :cswitch_latch_scin, width: 4
  wire :cswitch_latch_scout, width: 4
  wire :cat_emf_act_latch_delay_lclkr
  wire :cat_emf_act_latch_mpw1_b
  wire :cat_emf_act_latch_scin, width: 2
  wire :cat_emf_act_latch_scout, width: 2
  wire :spare_a_latch_delay_lclkr
  wire :spare_a_latch_mpw1_b
  wire :spare_a_latch_scin, width: 32
  wire :spare_a_latch_scout, width: 32
  wire :spare_b_latch_delay_lclkr
  wire :spare_b_latch_mpw1_b
  wire :spare_b_latch_scin, width: 64
  wire :spare_b_latch_scout, width: 64
  wire :iu_mm_ierat_mmucr0_latch_delay_lclkr
  wire :iu_mm_ierat_mmucr0_latch_mpw1_b
  wire :iu_mm_ierat_mmucr0_latch_scin, width: 18
  wire :iu_mm_ierat_mmucr0_latch_scout, width: 18
  wire :xu_mm_derat_mmucr0_latch_delay_lclkr
  wire :xu_mm_derat_mmucr0_latch_mpw1_b
  wire :xu_mm_derat_mmucr0_latch_scin, width: 18
  wire :xu_mm_derat_mmucr0_latch_scout, width: 18
  wire :iu_mm_ierat_mmucr1_latch_delay_lclkr
  wire :iu_mm_ierat_mmucr1_latch_mpw1_b
  wire :iu_mm_ierat_mmucr1_latch_scin, width: 4
  wire :iu_mm_ierat_mmucr1_latch_scout, width: 4
  wire :xu_mm_derat_mmucr1_latch_delay_lclkr
  wire :xu_mm_derat_mmucr1_latch_mpw1_b
  wire :xu_mm_derat_mmucr1_latch_scin, width: 5
  wire :xu_mm_derat_mmucr1_latch_scout, width: 5
  wire :iu_mm_ierat_mmucr1_we_latch_delay_lclkr
  wire :iu_mm_ierat_mmucr1_we_latch_mpw1_b
  wire :iu_mm_ierat_mmucr1_we_latch_scin, width: 2
  wire :iu_mm_ierat_mmucr1_we_latch_scout, width: 2
  wire :xu_mm_derat_mmucr1_we_latch_delay_lclkr
  wire :xu_mm_derat_mmucr1_we_latch_mpw1_b
  wire :xu_mm_derat_mmucr1_we_latch_scin, width: 2
  wire :xu_mm_derat_mmucr1_we_latch_scout, width: 2
  wire :iu_mm_ierat_mmucr0_we_latch_delay_lclkr
  wire :iu_mm_ierat_mmucr0_we_latch_mpw1_b
  wire :iu_mm_ierat_mmucr0_we_latch_scin, width: 2
  wire :iu_mm_ierat_mmucr0_we_latch_scout, width: 2
  wire :xu_mm_derat_mmucr0_we_latch_delay_lclkr
  wire :xu_mm_derat_mmucr0_we_latch_mpw1_b
  wire :xu_mm_derat_mmucr0_we_latch_scin, width: 2
  wire :xu_mm_derat_mmucr0_we_latch_scout, width: 2
  wire :fpga_bcfg_gen_mmucfg_47to48_latch_delay_lclkr
  wire :fpga_bcfg_gen_mmucfg_47to48_latch_mpw1_b
  wire :fpga_bcfg_gen_mmucfg_47to48_latch_scin, width: 2
  wire :fpga_bcfg_gen_mmucfg_47to48_latch_scout, width: 2
  wire :fpga_bcfg_gen_mmucfg_47to48_latch_dout, width: 2
  wire :fpga_bcfg_gen_tlb0cfg_45to47_latch_delay_lclkr
  wire :fpga_bcfg_gen_tlb0cfg_45to47_latch_mpw1_b
  wire :fpga_bcfg_gen_tlb0cfg_45to47_latch_scin, width: 3
  wire :fpga_bcfg_gen_tlb0cfg_45to47_latch_scout, width: 3
  wire :fpga_bcfg_gen_tlb0cfg_45to47_latch_dout, width: 3
  wire :fpga_bcfg_gen_bcfg_spare_latch_delay_lclkr
  wire :fpga_bcfg_gen_bcfg_spare_latch_mpw1_b
  wire :fpga_bcfg_gen_bcfg_spare_latch_scin, width: 16
  wire :fpga_bcfg_gen_bcfg_spare_latch_scout, width: 16
  wire :perv_2to1_reg_din, width: 7
  wire :perv_2to1_reg_q, width: 7
  wire :perv_1to0_reg_din, width: 7
  wire :perv_1to0_reg_q, width: 7
  wire :cat_emf_act_d_0_0
  wire :cat_emf_act_d_1_1
  wire :spr_mmu_act_d_0_0
  wire :spr_mmu_act_d_1_1
  wire :spr_mmu_act_d_2_2
  wire :spr_val_act_d_0_0
  wire :spr_val_act_d_1_1
  wire :spr_val_act_d_2_2
  wire :spr_etid_onehot_0_0
  wire :spr_etid_onehot_1_1
  wire :spr_etid_onehot_2_2
  wire :spr_etid_onehot_3_3
  wire :spr_etid_in_onehot_0_0
  wire :spr_etid_in_onehot_1_1
  wire :spr_etid_in_onehot_2_2
  wire :spr_etid_in_onehot_3_3
  wire :spr_etid_int_onehot_0_0
  wire :spr_etid_int_onehot_1_1
  wire :spr_etid_int_onehot_2_2
  wire :spr_etid_int_onehot_3_3
  wire :spr_etid_flushed_3_3
  wire :spr_etid_in_flushed_3_3
  wire :spr_etid_int_flushed_3_3
  wire :unused_dc_threads_0_0
  wire :unused_dc_threads_1_1
  wire :unused_dc_threads_2_2
  wire :spr_ctl_in_d_2_2
  wire :spr_ctl_int_d_1_0, width: 2
  wire :spr_ctl_int_d_2_2
  wire :mmucr1_d_8_0, width: 9
  wire :mmucr1_d_9_9
  wire :mmucr1_d_10_10
  wire :mmucr1_d_11_11
  wire :mmucr1_d_13_12, width: 2
  wire :mmucr1_d_14_14
  wire :mmucr1_d_31_15, width: 17
  wire :tstmode4k_0_d_1_0, width: 2
  wire :tstmode4k_0_d_2_2
  wire :tstmode4k_0_d_3_3
  wire :tstmode4k_1_d_1_0, width: 2
  wire :tstmode4k_1_d_2_2
  wire :tstmode4k_1_d_3_3
  wire :tlb_mas_dtlb_error_upd_0_0
  wire :tlb_mas_dtlb_error_upd_1_1
  wire :tlb_mas_itlb_error_upd_0_0
  wire :tlb_mas_itlb_error_upd_1_1
  wire :tlb_lper_we_upd_0_0
  wire :tlb_lper_we_upd_1_1
  wire :tlb_mmucr1_we_upd_0_0
  wire :tlb_mmucr1_we_upd_1_1
  wire :iu_mm_ierat_mmucr1_we_upd_0_0
  wire :iu_mm_ierat_mmucr1_we_upd_1_1
  wire :xu_mm_derat_mmucr1_we_upd_0_0
  wire :xu_mm_derat_mmucr1_we_upd_1_1
  wire :tlb_mas_dtlb_error_pending_d_0_0
  wire :tlb_mas_dtlb_error_pending_d_1_1
  wire :tlb_mas_itlb_error_pending_d_0_0
  wire :tlb_mas_itlb_error_pending_d_1_1
  wire :tlb_lper_we_pending_d_0_0
  wire :tlb_lper_we_pending_d_1_1
  wire :tlb_mmucr1_we_pending_d_0_0
  wire :tlb_mmucr1_we_pending_d_1_1
  wire :ierat_mmucr1_we_pending_d_0_0
  wire :ierat_mmucr1_we_pending_d_1_1
  wire :derat_mmucr1_we_pending_d_0_0
  wire :derat_mmucr1_we_pending_d_1_1
  wire :lper_0_alpn_d_19_0, width: 20
  wire :lper_0_alpn_d_29_20, width: 10
  wire :lper_1_alpn_d_19_0, width: 20
  wire :lper_1_alpn_d_29_20, width: 10
  wire :mas2_0_epn_d_19_0, width: 20
  wire :mas2_0_epn_d_51_20, width: 32
  wire :mas2_1_epn_d_19_0, width: 20
  wire :mas2_1_epn_d_51_20, width: 32
  wire :spr_ctl_out_d_0_0
  wire :spr_ctl_out_d_1_1
  wire :spr_ctl_out_d_2_2
  wire :spr_data_out_d_31_0, width: 32
  wire :spr_data_out_d_63_32, width: 32
  wire :spr_mas_data_out_31_0, width: 32
  wire :spr_mas_data_out_63_32, width: 32
  wire :cp_mm_perf_except_taken_q_4_0, width: 5
  wire :cp_mm_perf_except_taken_q_5_5
  wire :cp_mm_perf_except_taken_q_6_6
  wire :unused_dc_1_1
  wire :unused_dc_2_2
  wire :unused_dc_12_12
  wire :unused_dc_13_13
  wire :ac_func_scan_out_0_0
  wire :ac_func_scan_out_1_1

  instance :cp_flush_latch, TriRlmregP13
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :pc_func_slp_sl_force => [:cp_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_flush_latch, :d_mode]
  port :pc_sg_0 => [:cp_flush_latch, :sg]
  port :cp_flush_latch_delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :cp_flush_latch_mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_latch_dout

  instance :cp_flush_p1_latch, TriRlmregP13
  port :vdd => [:cp_flush_p1_latch, :vd]
  port :gnd => [:cp_flush_p1_latch, :gd]
  port :clk => [:cp_flush_p1_latch, :clk]
  port :rst => [:cp_flush_p1_latch, :rst]
  port :tiup => [:cp_flush_p1_latch, :act]
  port :pc_func_slp_sl_force => [:cp_flush_p1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_flush_p1_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_flush_p1_latch, :d_mode]
  port :pc_sg_0 => [:cp_flush_p1_latch, :sg]
  port :cp_flush_p1_latch_delay_lclkr => [:cp_flush_p1_latch, :delay_lclkr]
  port :cp_flush_p1_latch_mpw1_b => [:cp_flush_p1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_flush_p1_latch, :mpw2_b]
  port :cp_flush_p1_latch_scin => [:cp_flush_p1_latch, :scin]
  port :cp_flush_p1_d => [:cp_flush_p1_latch, :din]
  port [:cp_flush_p1_latch, :scout] => :cp_flush_p1_latch_scout
  port [:cp_flush_p1_latch, :dout] => :cp_flush_p1_latch_dout

  instance :spr_ctl_in_latch, TriRlmregP22
  port :vdd => [:spr_ctl_in_latch, :vd]
  port :gnd => [:spr_ctl_in_latch, :gd]
  port :clk => [:spr_ctl_in_latch, :clk]
  port :rst => [:spr_ctl_in_latch, :rst]
  port :tiup => [:spr_ctl_in_latch, :act]
  port :pc_func_slp_sl_force => [:spr_ctl_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_ctl_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_ctl_in_latch, :d_mode]
  port :pc_sg_0 => [:spr_ctl_in_latch, :sg]
  port :spr_ctl_in_latch_delay_lclkr => [:spr_ctl_in_latch, :delay_lclkr]
  port :spr_ctl_in_latch_mpw1_b => [:spr_ctl_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_ctl_in_latch, :mpw2_b]
  port :spr_ctl_in_latch_scin => [:spr_ctl_in_latch, :scin]
  port :spr_ctl_in_d => [:spr_ctl_in_latch, :din]
  port [:spr_ctl_in_latch, :scout] => :spr_ctl_in_latch_scout
  port [:spr_ctl_in_latch, :dout] => :spr_ctl_in_latch_dout

  instance :spr_etid_in_latch, TriRlmregP13
  port :vdd => [:spr_etid_in_latch, :vd]
  port :gnd => [:spr_etid_in_latch, :gd]
  port :clk => [:spr_etid_in_latch, :clk]
  port :rst => [:spr_etid_in_latch, :rst]
  port :tiup => [:spr_etid_in_latch, :act]
  port :pc_func_slp_sl_force => [:spr_etid_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_etid_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_etid_in_latch, :d_mode]
  port :pc_sg_0 => [:spr_etid_in_latch, :sg]
  port :spr_etid_in_latch_delay_lclkr => [:spr_etid_in_latch, :delay_lclkr]
  port :spr_etid_in_latch_mpw1_b => [:spr_etid_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_etid_in_latch, :mpw2_b]
  port :spr_etid_in_latch_scin => [:spr_etid_in_latch, :scin]
  port :spr_etid_in_d => [:spr_etid_in_latch, :din]
  port [:spr_etid_in_latch, :scout] => :spr_etid_in_latch_scout
  port [:spr_etid_in_latch, :dout] => :spr_etid_in_latch_dout

  instance :spr_addr_in_latch, TriRlmregP15
  port :vdd => [:spr_addr_in_latch, :vd]
  port :gnd => [:spr_addr_in_latch, :gd]
  port :clk => [:spr_addr_in_latch, :clk]
  port :rst => [:spr_addr_in_latch, :rst]
  port :tiup => [:spr_addr_in_latch, :act]
  port :pc_func_slp_sl_force => [:spr_addr_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_addr_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_addr_in_latch, :d_mode]
  port :pc_sg_0 => [:spr_addr_in_latch, :sg]
  port :spr_addr_in_latch_delay_lclkr => [:spr_addr_in_latch, :delay_lclkr]
  port :spr_addr_in_latch_mpw1_b => [:spr_addr_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_addr_in_latch, :mpw2_b]
  port :spr_addr_in_latch_scin => [:spr_addr_in_latch, :scin]
  port :spr_addr_in_d => [:spr_addr_in_latch, :din]
  port [:spr_addr_in_latch, :scout] => :spr_addr_in_latch_scout
  port [:spr_addr_in_latch, :dout] => :spr_addr_in_latch_dout

  instance :spr_addr_in_clone_latch, TriRlmregP15
  port :vdd => [:spr_addr_in_clone_latch, :vd]
  port :gnd => [:spr_addr_in_clone_latch, :gd]
  port :clk => [:spr_addr_in_clone_latch, :clk]
  port :rst => [:spr_addr_in_clone_latch, :rst]
  port :tiup => [:spr_addr_in_clone_latch, :act]
  port :pc_func_slp_sl_force => [:spr_addr_in_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_addr_in_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_addr_in_clone_latch, :d_mode]
  port :pc_sg_0 => [:spr_addr_in_clone_latch, :sg]
  port :spr_addr_in_clone_latch_delay_lclkr => [:spr_addr_in_clone_latch, :delay_lclkr]
  port :spr_addr_in_clone_latch_mpw1_b => [:spr_addr_in_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_addr_in_clone_latch, :mpw2_b]
  port :spr_addr_in_clone_latch_scin => [:spr_addr_in_clone_latch, :scin]
  port :spr_addr_in_clone_d => [:spr_addr_in_clone_latch, :din]
  port [:spr_addr_in_clone_latch, :scout] => :spr_addr_in_clone_latch_scout
  port [:spr_addr_in_clone_latch, :dout] => :spr_addr_in_clone_latch_dout

  instance :spr_data_in_latch, TriRlmregP
  port :vdd => [:spr_data_in_latch, :vd]
  port :gnd => [:spr_data_in_latch, :gd]
  port :clk => [:spr_data_in_latch, :clk]
  port :rst => [:spr_data_in_latch, :rst]
  port :tiup => [:spr_data_in_latch, :act]
  port :pc_func_slp_sl_force => [:spr_data_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_data_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_data_in_latch, :d_mode]
  port :pc_sg_0 => [:spr_data_in_latch, :sg]
  port :spr_data_in_latch_delay_lclkr => [:spr_data_in_latch, :delay_lclkr]
  port :spr_data_in_latch_mpw1_b => [:spr_data_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_data_in_latch, :mpw2_b]
  port :spr_data_in_latch_scin => [:spr_data_in_latch, :scin]
  port :spr_data_in_d => [:spr_data_in_latch, :din]
  port [:spr_data_in_latch, :scout] => :spr_data_in_latch_scout
  port [:spr_data_in_latch, :dout] => :spr_data_in_latch_dout

  instance :spr_ctl_int_latch, TriRlmregP22
  port :vdd => [:spr_ctl_int_latch, :vd]
  port :gnd => [:spr_ctl_int_latch, :gd]
  port :clk => [:spr_ctl_int_latch, :clk]
  port :rst => [:spr_ctl_int_latch, :rst]
  port :spr_val_act => [:spr_ctl_int_latch, :act]
  port :pc_func_slp_sl_force => [:spr_ctl_int_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_ctl_int_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_ctl_int_latch, :d_mode]
  port :pc_sg_0 => [:spr_ctl_int_latch, :sg]
  port :spr_ctl_int_latch_delay_lclkr => [:spr_ctl_int_latch, :delay_lclkr]
  port :spr_ctl_int_latch_mpw1_b => [:spr_ctl_int_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_ctl_int_latch, :mpw2_b]
  port :spr_ctl_int_latch_scin => [:spr_ctl_int_latch, :scin]
  port :spr_ctl_int_d => [:spr_ctl_int_latch, :din]
  port [:spr_ctl_int_latch, :scout] => :spr_ctl_int_latch_scout
  port [:spr_ctl_int_latch, :dout] => :spr_ctl_int_latch_dout

  instance :spr_etid_int_latch, TriRlmregP13
  port :vdd => [:spr_etid_int_latch, :vd]
  port :gnd => [:spr_etid_int_latch, :gd]
  port :clk => [:spr_etid_int_latch, :clk]
  port :rst => [:spr_etid_int_latch, :rst]
  port :spr_val_act => [:spr_etid_int_latch, :act]
  port :pc_func_slp_sl_force => [:spr_etid_int_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_etid_int_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_etid_int_latch, :d_mode]
  port :pc_sg_0 => [:spr_etid_int_latch, :sg]
  port :spr_etid_int_latch_delay_lclkr => [:spr_etid_int_latch, :delay_lclkr]
  port :spr_etid_int_latch_mpw1_b => [:spr_etid_int_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_etid_int_latch, :mpw2_b]
  port :spr_etid_int_latch_scin => [:spr_etid_int_latch, :scin]
  port :spr_etid_int_d => [:spr_etid_int_latch, :din]
  port [:spr_etid_int_latch, :scout] => :spr_etid_int_latch_scout
  port [:spr_etid_int_latch, :dout] => :spr_etid_int_latch_dout

  instance :spr_addr_int_latch, TriRlmregP15
  port :vdd => [:spr_addr_int_latch, :vd]
  port :gnd => [:spr_addr_int_latch, :gd]
  port :clk => [:spr_addr_int_latch, :clk]
  port :rst => [:spr_addr_int_latch, :rst]
  port :spr_val_act => [:spr_addr_int_latch, :act]
  port :pc_func_slp_sl_force => [:spr_addr_int_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_addr_int_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_addr_int_latch, :d_mode]
  port :pc_sg_0 => [:spr_addr_int_latch, :sg]
  port :spr_addr_int_latch_delay_lclkr => [:spr_addr_int_latch, :delay_lclkr]
  port :spr_addr_int_latch_mpw1_b => [:spr_addr_int_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_addr_int_latch, :mpw2_b]
  port :spr_addr_int_latch_scin => [:spr_addr_int_latch, :scin]
  port :spr_addr_int_d => [:spr_addr_int_latch, :din]
  port [:spr_addr_int_latch, :scout] => :spr_addr_int_latch_scout
  port [:spr_addr_int_latch, :dout] => :spr_addr_int_latch_dout

  instance :spr_data_int_latch, TriRlmregP
  port :vdd => [:spr_data_int_latch, :vd]
  port :gnd => [:spr_data_int_latch, :gd]
  port :clk => [:spr_data_int_latch, :clk]
  port :rst => [:spr_data_int_latch, :rst]
  port :spr_val_act => [:spr_data_int_latch, :act]
  port :pc_func_slp_sl_force => [:spr_data_int_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_data_int_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_data_int_latch, :d_mode]
  port :pc_sg_0 => [:spr_data_int_latch, :sg]
  port :spr_data_int_latch_delay_lclkr => [:spr_data_int_latch, :delay_lclkr]
  port :spr_data_int_latch_mpw1_b => [:spr_data_int_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_data_int_latch, :mpw2_b]
  port :spr_data_int_latch_scin => [:spr_data_int_latch, :scin]
  port :spr_data_int_d => [:spr_data_int_latch, :din]
  port [:spr_data_int_latch, :scout] => :spr_data_int_latch_scout
  port [:spr_data_int_latch, :dout] => :spr_data_int_latch_dout

  instance :spr_ctl_out_latch, TriRlmregP22
  port :vdd => [:spr_ctl_out_latch, :vd]
  port :gnd => [:spr_ctl_out_latch, :gd]
  port :clk => [:spr_ctl_out_latch, :clk]
  port :rst => [:spr_ctl_out_latch, :rst]
  port :spr_val_act => [:spr_ctl_out_latch, :act]
  port :pc_func_slp_sl_force => [:spr_ctl_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_ctl_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_ctl_out_latch, :d_mode]
  port :pc_sg_0 => [:spr_ctl_out_latch, :sg]
  port :spr_ctl_out_latch_delay_lclkr => [:spr_ctl_out_latch, :delay_lclkr]
  port :spr_ctl_out_latch_mpw1_b => [:spr_ctl_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_ctl_out_latch, :mpw2_b]
  port :spr_ctl_out_latch_scin => [:spr_ctl_out_latch, :scin]
  port :spr_ctl_out_d => [:spr_ctl_out_latch, :din]
  port [:spr_ctl_out_latch, :scout] => :spr_ctl_out_latch_scout
  port [:spr_ctl_out_latch, :dout] => :spr_ctl_out_latch_dout

  instance :spr_etid_out_latch, TriRlmregP13
  port :vdd => [:spr_etid_out_latch, :vd]
  port :gnd => [:spr_etid_out_latch, :gd]
  port :clk => [:spr_etid_out_latch, :clk]
  port :rst => [:spr_etid_out_latch, :rst]
  port :spr_val_act => [:spr_etid_out_latch, :act]
  port :pc_func_slp_sl_force => [:spr_etid_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_etid_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_etid_out_latch, :d_mode]
  port :pc_sg_0 => [:spr_etid_out_latch, :sg]
  port :spr_etid_out_latch_delay_lclkr => [:spr_etid_out_latch, :delay_lclkr]
  port :spr_etid_out_latch_mpw1_b => [:spr_etid_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_etid_out_latch, :mpw2_b]
  port :spr_etid_out_latch_scin => [:spr_etid_out_latch, :scin]
  port :spr_etid_out_d => [:spr_etid_out_latch, :din]
  port [:spr_etid_out_latch, :scout] => :spr_etid_out_latch_scout
  port [:spr_etid_out_latch, :dout] => :spr_etid_out_latch_dout

  instance :spr_addr_out_latch, TriRlmregP15
  port :vdd => [:spr_addr_out_latch, :vd]
  port :gnd => [:spr_addr_out_latch, :gd]
  port :clk => [:spr_addr_out_latch, :clk]
  port :rst => [:spr_addr_out_latch, :rst]
  port :spr_val_act => [:spr_addr_out_latch, :act]
  port :pc_func_slp_sl_force => [:spr_addr_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_addr_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_addr_out_latch, :d_mode]
  port :pc_sg_0 => [:spr_addr_out_latch, :sg]
  port :spr_addr_out_latch_delay_lclkr => [:spr_addr_out_latch, :delay_lclkr]
  port :spr_addr_out_latch_mpw1_b => [:spr_addr_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_addr_out_latch, :mpw2_b]
  port :spr_addr_out_latch_scin => [:spr_addr_out_latch, :scin]
  port :spr_addr_out_d => [:spr_addr_out_latch, :din]
  port [:spr_addr_out_latch, :scout] => :spr_addr_out_latch_scout
  port [:spr_addr_out_latch, :dout] => :spr_addr_out_latch_dout

  instance :spr_data_out_latch, TriRlmregP
  port :vdd => [:spr_data_out_latch, :vd]
  port :gnd => [:spr_data_out_latch, :gd]
  port :clk => [:spr_data_out_latch, :clk]
  port :rst => [:spr_data_out_latch, :rst]
  port :spr_val_act => [:spr_data_out_latch, :act]
  port :pc_func_slp_sl_force => [:spr_data_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_data_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_data_out_latch, :d_mode]
  port :pc_sg_0 => [:spr_data_out_latch, :sg]
  port :spr_data_out_latch_delay_lclkr => [:spr_data_out_latch, :delay_lclkr]
  port :spr_data_out_latch_mpw1_b => [:spr_data_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_data_out_latch, :mpw2_b]
  port :spr_data_out_latch_scin => [:spr_data_out_latch, :scin]
  port :spr_data_out_d => [:spr_data_out_latch, :din]
  port [:spr_data_out_latch, :scout] => :spr_data_out_latch_scout
  port [:spr_data_out_latch, :dout] => :spr_data_out_latch_dout

  instance :spr_match_any_mmu_latch, TriRlmlatchP
  port :vdd => [:spr_match_any_mmu_latch, :vd]
  port :gnd => [:spr_match_any_mmu_latch, :gd]
  port :clk => [:spr_match_any_mmu_latch, :clk]
  port :rst => [:spr_match_any_mmu_latch, :rst]
  port :spr_match_act => [:spr_match_any_mmu_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_any_mmu_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_any_mmu_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_any_mmu_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_any_mmu_latch, :sg]
  port :spr_match_any_mmu_latch_delay_lclkr => [:spr_match_any_mmu_latch, :delay_lclkr]
  port :spr_match_any_mmu_latch_mpw1_b => [:spr_match_any_mmu_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_any_mmu_latch, :mpw2_b]
  port :spr_match_any_mmu_latch_scin => [:spr_match_any_mmu_latch, :scin]
  port :spr_match_any_mmu => [:spr_match_any_mmu_latch, :din]
  port [:spr_match_any_mmu_latch, :scout] => :spr_match_any_mmu_latch_scout
  port [:spr_match_any_mmu_latch, :dout] => :spr_match_any_mmu_q

  instance :spr_match_pid0_latch, TriRlmlatchP
  port :vdd => [:spr_match_pid0_latch, :vd]
  port :gnd => [:spr_match_pid0_latch, :gd]
  port :clk => [:spr_match_pid0_latch, :clk]
  port :rst => [:spr_match_pid0_latch, :rst]
  port :spr_match_act => [:spr_match_pid0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_pid0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_pid0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_pid0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_pid0_latch, :sg]
  port :spr_match_pid0_latch_delay_lclkr => [:spr_match_pid0_latch, :delay_lclkr]
  port :spr_match_pid0_latch_mpw1_b => [:spr_match_pid0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_pid0_latch, :mpw2_b]
  port :spr_match_pid0_latch_scin => [:spr_match_pid0_latch, :scin]
  port :spr_match_pid0 => [:spr_match_pid0_latch, :din]
  port [:spr_match_pid0_latch, :scout] => :spr_match_pid0_latch_scout
  port [:spr_match_pid0_latch, :dout] => :spr_match_pid0_q

  instance :spr_match_pid1_latch, TriRlmlatchP
  port :vdd => [:spr_match_pid1_latch, :vd]
  port :gnd => [:spr_match_pid1_latch, :gd]
  port :clk => [:spr_match_pid1_latch, :clk]
  port :rst => [:spr_match_pid1_latch, :rst]
  port :spr_match_act => [:spr_match_pid1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_pid1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_pid1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_pid1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_pid1_latch, :sg]
  port :spr_match_pid1_latch_delay_lclkr => [:spr_match_pid1_latch, :delay_lclkr]
  port :spr_match_pid1_latch_mpw1_b => [:spr_match_pid1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_pid1_latch, :mpw2_b]
  port :spr_match_pid1_latch_scin => [:spr_match_pid1_latch, :scin]
  port :spr_match_pid1 => [:spr_match_pid1_latch, :din]
  port [:spr_match_pid1_latch, :scout] => :spr_match_pid1_latch_scout
  port [:spr_match_pid1_latch, :dout] => :spr_match_pid1_q

  instance :spr_match_mmucr0_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr0_0_latch, :vd]
  port :gnd => [:spr_match_mmucr0_0_latch, :gd]
  port :clk => [:spr_match_mmucr0_0_latch, :clk]
  port :rst => [:spr_match_mmucr0_0_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr0_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr0_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr0_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr0_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr0_0_latch, :sg]
  port :spr_match_mmucr0_0_latch_delay_lclkr => [:spr_match_mmucr0_0_latch, :delay_lclkr]
  port :spr_match_mmucr0_0_latch_mpw1_b => [:spr_match_mmucr0_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr0_0_latch, :mpw2_b]
  port :spr_match_mmucr0_0_latch_scin => [:spr_match_mmucr0_0_latch, :scin]
  port :spr_match_mmucr0_0 => [:spr_match_mmucr0_0_latch, :din]
  port [:spr_match_mmucr0_0_latch, :scout] => :spr_match_mmucr0_0_latch_scout
  port [:spr_match_mmucr0_0_latch, :dout] => :spr_match_mmucr0_0_q

  instance :spr_match_mmucr0_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr0_1_latch, :vd]
  port :gnd => [:spr_match_mmucr0_1_latch, :gd]
  port :clk => [:spr_match_mmucr0_1_latch, :clk]
  port :rst => [:spr_match_mmucr0_1_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr0_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr0_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr0_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr0_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr0_1_latch, :sg]
  port :spr_match_mmucr0_1_latch_delay_lclkr => [:spr_match_mmucr0_1_latch, :delay_lclkr]
  port :spr_match_mmucr0_1_latch_mpw1_b => [:spr_match_mmucr0_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr0_1_latch, :mpw2_b]
  port :spr_match_mmucr0_1_latch_scin => [:spr_match_mmucr0_1_latch, :scin]
  port :spr_match_mmucr0_1 => [:spr_match_mmucr0_1_latch, :din]
  port [:spr_match_mmucr0_1_latch, :scout] => :spr_match_mmucr0_1_latch_scout
  port [:spr_match_mmucr0_1_latch, :dout] => :spr_match_mmucr0_1_q

  instance :spr_match_mmucr1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr1_latch, :vd]
  port :gnd => [:spr_match_mmucr1_latch, :gd]
  port :clk => [:spr_match_mmucr1_latch, :clk]
  port :rst => [:spr_match_mmucr1_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr1_latch, :sg]
  port :spr_match_mmucr1_latch_delay_lclkr => [:spr_match_mmucr1_latch, :delay_lclkr]
  port :spr_match_mmucr1_latch_mpw1_b => [:spr_match_mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr1_latch, :mpw2_b]
  port :spr_match_mmucr1_latch_scin => [:spr_match_mmucr1_latch, :scin]
  port :spr_match_mmucr1 => [:spr_match_mmucr1_latch, :din]
  port [:spr_match_mmucr1_latch, :scout] => :spr_match_mmucr1_latch_scout
  port [:spr_match_mmucr1_latch, :dout] => :spr_match_mmucr1_q

  instance :spr_match_mmucr2_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr2_latch, :vd]
  port :gnd => [:spr_match_mmucr2_latch, :gd]
  port :clk => [:spr_match_mmucr2_latch, :clk]
  port :rst => [:spr_match_mmucr2_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr2_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr2_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr2_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr2_latch, :sg]
  port :spr_match_mmucr2_latch_delay_lclkr => [:spr_match_mmucr2_latch, :delay_lclkr]
  port :spr_match_mmucr2_latch_mpw1_b => [:spr_match_mmucr2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr2_latch, :mpw2_b]
  port :spr_match_mmucr2_latch_scin => [:spr_match_mmucr2_latch, :scin]
  port :spr_match_mmucr2 => [:spr_match_mmucr2_latch, :din]
  port [:spr_match_mmucr2_latch, :scout] => :spr_match_mmucr2_latch_scout
  port [:spr_match_mmucr2_latch, :dout] => :spr_match_mmucr2_q

  instance :spr_match_mmucr3_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr3_0_latch, :vd]
  port :gnd => [:spr_match_mmucr3_0_latch, :gd]
  port :clk => [:spr_match_mmucr3_0_latch, :clk]
  port :rst => [:spr_match_mmucr3_0_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr3_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr3_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr3_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr3_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr3_0_latch, :sg]
  port :spr_match_mmucr3_0_latch_delay_lclkr => [:spr_match_mmucr3_0_latch, :delay_lclkr]
  port :spr_match_mmucr3_0_latch_mpw1_b => [:spr_match_mmucr3_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr3_0_latch, :mpw2_b]
  port :spr_match_mmucr3_0_latch_scin => [:spr_match_mmucr3_0_latch, :scin]
  port :spr_match_mmucr3_0 => [:spr_match_mmucr3_0_latch, :din]
  port [:spr_match_mmucr3_0_latch, :scout] => :spr_match_mmucr3_0_latch_scout
  port [:spr_match_mmucr3_0_latch, :dout] => :spr_match_mmucr3_0_q

  instance :spr_match_mmucr3_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucr3_1_latch, :vd]
  port :gnd => [:spr_match_mmucr3_1_latch, :gd]
  port :clk => [:spr_match_mmucr3_1_latch, :clk]
  port :rst => [:spr_match_mmucr3_1_latch, :rst]
  port :spr_match_act => [:spr_match_mmucr3_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucr3_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucr3_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucr3_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucr3_1_latch, :sg]
  port :spr_match_mmucr3_1_latch_delay_lclkr => [:spr_match_mmucr3_1_latch, :delay_lclkr]
  port :spr_match_mmucr3_1_latch_mpw1_b => [:spr_match_mmucr3_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucr3_1_latch, :mpw2_b]
  port :spr_match_mmucr3_1_latch_scin => [:spr_match_mmucr3_1_latch, :scin]
  port :spr_match_mmucr3_1 => [:spr_match_mmucr3_1_latch, :din]
  port [:spr_match_mmucr3_1_latch, :scout] => :spr_match_mmucr3_1_latch_scout
  port [:spr_match_mmucr3_1_latch, :dout] => :spr_match_mmucr3_1_q

  instance :spr_match_lpidr_latch, TriRlmlatchP
  port :vdd => [:spr_match_lpidr_latch, :vd]
  port :gnd => [:spr_match_lpidr_latch, :gd]
  port :clk => [:spr_match_lpidr_latch, :clk]
  port :rst => [:spr_match_lpidr_latch, :rst]
  port :spr_match_act => [:spr_match_lpidr_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lpidr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lpidr_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lpidr_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lpidr_latch, :sg]
  port :spr_match_lpidr_latch_delay_lclkr => [:spr_match_lpidr_latch, :delay_lclkr]
  port :spr_match_lpidr_latch_mpw1_b => [:spr_match_lpidr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lpidr_latch, :mpw2_b]
  port :spr_match_lpidr_latch_scin => [:spr_match_lpidr_latch, :scin]
  port :spr_match_lpidr => [:spr_match_lpidr_latch, :din]
  port [:spr_match_lpidr_latch, :scout] => :spr_match_lpidr_latch_scout
  port [:spr_match_lpidr_latch, :dout] => :spr_match_lpidr_q

  instance :spr_match_mesr1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mesr1_latch, :vd]
  port :gnd => [:spr_match_mesr1_latch, :gd]
  port :clk => [:spr_match_mesr1_latch, :clk]
  port :rst => [:spr_match_mesr1_latch, :rst]
  port :spr_match_act => [:spr_match_mesr1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mesr1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mesr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mesr1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mesr1_latch, :sg]
  port :spr_match_mesr1_latch_delay_lclkr => [:spr_match_mesr1_latch, :delay_lclkr]
  port :spr_match_mesr1_latch_mpw1_b => [:spr_match_mesr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mesr1_latch, :mpw2_b]
  port :spr_match_mesr1_latch_scin => [:spr_match_mesr1_latch, :scin]
  port :spr_match_mesr1 => [:spr_match_mesr1_latch, :din]
  port [:spr_match_mesr1_latch, :scout] => :spr_match_mesr1_latch_scout
  port [:spr_match_mesr1_latch, :dout] => :spr_match_mesr1_q

  instance :spr_match_mesr2_latch, TriRlmlatchP
  port :vdd => [:spr_match_mesr2_latch, :vd]
  port :gnd => [:spr_match_mesr2_latch, :gd]
  port :clk => [:spr_match_mesr2_latch, :clk]
  port :rst => [:spr_match_mesr2_latch, :rst]
  port :spr_match_act => [:spr_match_mesr2_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mesr2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mesr2_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mesr2_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mesr2_latch, :sg]
  port :spr_match_mesr2_latch_delay_lclkr => [:spr_match_mesr2_latch, :delay_lclkr]
  port :spr_match_mesr2_latch_mpw1_b => [:spr_match_mesr2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mesr2_latch, :mpw2_b]
  port :spr_match_mesr2_latch_scin => [:spr_match_mesr2_latch, :scin]
  port :spr_match_mesr2 => [:spr_match_mesr2_latch, :din]
  port [:spr_match_mesr2_latch, :scout] => :spr_match_mesr2_latch_scout
  port [:spr_match_mesr2_latch, :dout] => :spr_match_mesr2_q

  instance :spr_match_mmucsr0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucsr0_latch, :vd]
  port :gnd => [:spr_match_mmucsr0_latch, :gd]
  port :clk => [:spr_match_mmucsr0_latch, :clk]
  port :rst => [:spr_match_mmucsr0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mmucsr0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucsr0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucsr0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucsr0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucsr0_latch, :sg]
  port :spr_match_mmucsr0_latch_delay_lclkr => [:spr_match_mmucsr0_latch, :delay_lclkr]
  port :spr_match_mmucsr0_latch_mpw1_b => [:spr_match_mmucsr0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucsr0_latch, :mpw2_b]
  port :spr_match_mmucsr0_latch_scin => [:spr_match_mmucsr0_latch, :scin]
  port :spr_match_mmucsr0 => [:spr_match_mmucsr0_latch, :din]
  port [:spr_match_mmucsr0_latch, :scout] => :spr_match_mmucsr0_latch_scout
  port [:spr_match_mmucsr0_latch, :dout] => :spr_match_mmucsr0_q

  instance :spr_match_mmucfg_latch, TriRlmlatchP
  port :vdd => [:spr_match_mmucfg_latch, :vd]
  port :gnd => [:spr_match_mmucfg_latch, :gd]
  port :clk => [:spr_match_mmucfg_latch, :clk]
  port :rst => [:spr_match_mmucfg_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mmucfg_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mmucfg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mmucfg_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mmucfg_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mmucfg_latch, :sg]
  port :spr_match_mmucfg_latch_delay_lclkr => [:spr_match_mmucfg_latch, :delay_lclkr]
  port :spr_match_mmucfg_latch_mpw1_b => [:spr_match_mmucfg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mmucfg_latch, :mpw2_b]
  port :spr_match_mmucfg_latch_scin => [:spr_match_mmucfg_latch, :scin]
  port :spr_match_mmucfg => [:spr_match_mmucfg_latch, :din]
  port [:spr_match_mmucfg_latch, :scout] => :spr_match_mmucfg_latch_scout
  port [:spr_match_mmucfg_latch, :dout] => :spr_match_mmucfg_q

  instance :spr_match_tlb0cfg_latch, TriRlmlatchP
  port :vdd => [:spr_match_tlb0cfg_latch, :vd]
  port :gnd => [:spr_match_tlb0cfg_latch, :gd]
  port :clk => [:spr_match_tlb0cfg_latch, :clk]
  port :rst => [:spr_match_tlb0cfg_latch, :rst]
  port :spr_match_mas_act => [:spr_match_tlb0cfg_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_tlb0cfg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_tlb0cfg_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_tlb0cfg_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_tlb0cfg_latch, :sg]
  port :spr_match_tlb0cfg_latch_delay_lclkr => [:spr_match_tlb0cfg_latch, :delay_lclkr]
  port :spr_match_tlb0cfg_latch_mpw1_b => [:spr_match_tlb0cfg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_tlb0cfg_latch, :mpw2_b]
  port :spr_match_tlb0cfg_latch_scin => [:spr_match_tlb0cfg_latch, :scin]
  port :spr_match_tlb0cfg => [:spr_match_tlb0cfg_latch, :din]
  port [:spr_match_tlb0cfg_latch, :scout] => :spr_match_tlb0cfg_latch_scout
  port [:spr_match_tlb0cfg_latch, :dout] => :spr_match_tlb0cfg_q

  instance :spr_match_tlb0ps_latch, TriRlmlatchP
  port :vdd => [:spr_match_tlb0ps_latch, :vd]
  port :gnd => [:spr_match_tlb0ps_latch, :gd]
  port :clk => [:spr_match_tlb0ps_latch, :clk]
  port :rst => [:spr_match_tlb0ps_latch, :rst]
  port :spr_match_mas_act => [:spr_match_tlb0ps_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_tlb0ps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_tlb0ps_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_tlb0ps_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_tlb0ps_latch, :sg]
  port :spr_match_tlb0ps_latch_delay_lclkr => [:spr_match_tlb0ps_latch, :delay_lclkr]
  port :spr_match_tlb0ps_latch_mpw1_b => [:spr_match_tlb0ps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_tlb0ps_latch, :mpw2_b]
  port :spr_match_tlb0ps_latch_scin => [:spr_match_tlb0ps_latch, :scin]
  port :spr_match_tlb0ps => [:spr_match_tlb0ps_latch, :din]
  port [:spr_match_tlb0ps_latch, :scout] => :spr_match_tlb0ps_latch_scout
  port [:spr_match_tlb0ps_latch, :dout] => :spr_match_tlb0ps_q

  instance :spr_match_lratcfg_latch, TriRlmlatchP
  port :vdd => [:spr_match_lratcfg_latch, :vd]
  port :gnd => [:spr_match_lratcfg_latch, :gd]
  port :clk => [:spr_match_lratcfg_latch, :clk]
  port :rst => [:spr_match_lratcfg_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lratcfg_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lratcfg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lratcfg_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lratcfg_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lratcfg_latch, :sg]
  port :spr_match_lratcfg_latch_delay_lclkr => [:spr_match_lratcfg_latch, :delay_lclkr]
  port :spr_match_lratcfg_latch_mpw1_b => [:spr_match_lratcfg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lratcfg_latch, :mpw2_b]
  port :spr_match_lratcfg_latch_scin => [:spr_match_lratcfg_latch, :scin]
  port :spr_match_lratcfg => [:spr_match_lratcfg_latch, :din]
  port [:spr_match_lratcfg_latch, :scout] => :spr_match_lratcfg_latch_scout
  port [:spr_match_lratcfg_latch, :dout] => :spr_match_lratcfg_q

  instance :spr_match_lratps_latch, TriRlmlatchP
  port :vdd => [:spr_match_lratps_latch, :vd]
  port :gnd => [:spr_match_lratps_latch, :gd]
  port :clk => [:spr_match_lratps_latch, :clk]
  port :rst => [:spr_match_lratps_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lratps_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lratps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lratps_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lratps_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lratps_latch, :sg]
  port :spr_match_lratps_latch_delay_lclkr => [:spr_match_lratps_latch, :delay_lclkr]
  port :spr_match_lratps_latch_mpw1_b => [:spr_match_lratps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lratps_latch, :mpw2_b]
  port :spr_match_lratps_latch_scin => [:spr_match_lratps_latch, :scin]
  port :spr_match_lratps => [:spr_match_lratps_latch, :din]
  port [:spr_match_lratps_latch, :scout] => :spr_match_lratps_latch_scout
  port [:spr_match_lratps_latch, :dout] => :spr_match_lratps_q

  instance :spr_match_eptcfg_latch, TriRlmlatchP
  port :vdd => [:spr_match_eptcfg_latch, :vd]
  port :gnd => [:spr_match_eptcfg_latch, :gd]
  port :clk => [:spr_match_eptcfg_latch, :clk]
  port :rst => [:spr_match_eptcfg_latch, :rst]
  port :spr_match_mas_act => [:spr_match_eptcfg_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_eptcfg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_eptcfg_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_eptcfg_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_eptcfg_latch, :sg]
  port :spr_match_eptcfg_latch_delay_lclkr => [:spr_match_eptcfg_latch, :delay_lclkr]
  port :spr_match_eptcfg_latch_mpw1_b => [:spr_match_eptcfg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_eptcfg_latch, :mpw2_b]
  port :spr_match_eptcfg_latch_scin => [:spr_match_eptcfg_latch, :scin]
  port :spr_match_eptcfg => [:spr_match_eptcfg_latch, :din]
  port [:spr_match_eptcfg_latch, :scout] => :spr_match_eptcfg_latch_scout
  port [:spr_match_eptcfg_latch, :dout] => :spr_match_eptcfg_q

  instance :spr_match_lper_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_lper_0_latch, :vd]
  port :gnd => [:spr_match_lper_0_latch, :gd]
  port :clk => [:spr_match_lper_0_latch, :clk]
  port :rst => [:spr_match_lper_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lper_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lper_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lper_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lper_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lper_0_latch, :sg]
  port :spr_match_lper_0_latch_delay_lclkr => [:spr_match_lper_0_latch, :delay_lclkr]
  port :spr_match_lper_0_latch_mpw1_b => [:spr_match_lper_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lper_0_latch, :mpw2_b]
  port :spr_match_lper_0_latch_scin => [:spr_match_lper_0_latch, :scin]
  port :spr_match_lper_0 => [:spr_match_lper_0_latch, :din]
  port [:spr_match_lper_0_latch, :scout] => :spr_match_lper_0_latch_scout
  port [:spr_match_lper_0_latch, :dout] => :spr_match_lper_0_q

  instance :spr_match_lperu_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_lperu_0_latch, :vd]
  port :gnd => [:spr_match_lperu_0_latch, :gd]
  port :clk => [:spr_match_lperu_0_latch, :clk]
  port :rst => [:spr_match_lperu_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lperu_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lperu_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lperu_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lperu_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lperu_0_latch, :sg]
  port :spr_match_lperu_0_latch_delay_lclkr => [:spr_match_lperu_0_latch, :delay_lclkr]
  port :spr_match_lperu_0_latch_mpw1_b => [:spr_match_lperu_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lperu_0_latch, :mpw2_b]
  port :spr_match_lperu_0_latch_scin => [:spr_match_lperu_0_latch, :scin]
  port :spr_match_lperu_0 => [:spr_match_lperu_0_latch, :din]
  port [:spr_match_lperu_0_latch, :scout] => :spr_match_lperu_0_latch_scout
  port [:spr_match_lperu_0_latch, :dout] => :spr_match_lperu_0_q

  instance :spr_match_lper_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_lper_1_latch, :vd]
  port :gnd => [:spr_match_lper_1_latch, :gd]
  port :clk => [:spr_match_lper_1_latch, :clk]
  port :rst => [:spr_match_lper_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lper_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lper_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lper_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lper_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lper_1_latch, :sg]
  port :spr_match_lper_1_latch_delay_lclkr => [:spr_match_lper_1_latch, :delay_lclkr]
  port :spr_match_lper_1_latch_mpw1_b => [:spr_match_lper_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lper_1_latch, :mpw2_b]
  port :spr_match_lper_1_latch_scin => [:spr_match_lper_1_latch, :scin]
  port :spr_match_lper_1 => [:spr_match_lper_1_latch, :din]
  port [:spr_match_lper_1_latch, :scout] => :spr_match_lper_1_latch_scout
  port [:spr_match_lper_1_latch, :dout] => :spr_match_lper_1_q

  instance :spr_match_lperu_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_lperu_1_latch, :vd]
  port :gnd => [:spr_match_lperu_1_latch, :gd]
  port :clk => [:spr_match_lperu_1_latch, :clk]
  port :rst => [:spr_match_lperu_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_lperu_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_lperu_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_lperu_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_lperu_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_lperu_1_latch, :sg]
  port :spr_match_lperu_1_latch_delay_lclkr => [:spr_match_lperu_1_latch, :delay_lclkr]
  port :spr_match_lperu_1_latch_mpw1_b => [:spr_match_lperu_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_lperu_1_latch, :mpw2_b]
  port :spr_match_lperu_1_latch_scin => [:spr_match_lperu_1_latch, :scin]
  port :spr_match_lperu_1 => [:spr_match_lperu_1_latch, :din]
  port [:spr_match_lperu_1_latch, :scout] => :spr_match_lperu_1_latch_scout
  port [:spr_match_lperu_1_latch, :dout] => :spr_match_lperu_1_q

  instance :spr_match_mas0_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas0_0_latch, :vd]
  port :gnd => [:spr_match_mas0_0_latch, :gd]
  port :clk => [:spr_match_mas0_0_latch, :clk]
  port :rst => [:spr_match_mas0_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas0_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas0_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas0_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas0_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas0_0_latch, :sg]
  port :spr_match_mas0_0_latch_delay_lclkr => [:spr_match_mas0_0_latch, :delay_lclkr]
  port :spr_match_mas0_0_latch_mpw1_b => [:spr_match_mas0_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas0_0_latch, :mpw2_b]
  port :spr_match_mas0_0_latch_scin => [:spr_match_mas0_0_latch, :scin]
  port :spr_match_mas0_0 => [:spr_match_mas0_0_latch, :din]
  port [:spr_match_mas0_0_latch, :scout] => :spr_match_mas0_0_latch_scout
  port [:spr_match_mas0_0_latch, :dout] => :spr_match_mas0_0_q

  instance :spr_match_mas1_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas1_0_latch, :vd]
  port :gnd => [:spr_match_mas1_0_latch, :gd]
  port :clk => [:spr_match_mas1_0_latch, :clk]
  port :rst => [:spr_match_mas1_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas1_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas1_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas1_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas1_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas1_0_latch, :sg]
  port :spr_match_mas1_0_latch_delay_lclkr => [:spr_match_mas1_0_latch, :delay_lclkr]
  port :spr_match_mas1_0_latch_mpw1_b => [:spr_match_mas1_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas1_0_latch, :mpw2_b]
  port :spr_match_mas1_0_latch_scin => [:spr_match_mas1_0_latch, :scin]
  port :spr_match_mas1_0 => [:spr_match_mas1_0_latch, :din]
  port [:spr_match_mas1_0_latch, :scout] => :spr_match_mas1_0_latch_scout
  port [:spr_match_mas1_0_latch, :dout] => :spr_match_mas1_0_q

  instance :spr_match_mas2_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas2_0_latch, :vd]
  port :gnd => [:spr_match_mas2_0_latch, :gd]
  port :clk => [:spr_match_mas2_0_latch, :clk]
  port :rst => [:spr_match_mas2_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas2_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas2_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas2_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas2_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas2_0_latch, :sg]
  port :spr_match_mas2_0_latch_delay_lclkr => [:spr_match_mas2_0_latch, :delay_lclkr]
  port :spr_match_mas2_0_latch_mpw1_b => [:spr_match_mas2_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas2_0_latch, :mpw2_b]
  port :spr_match_mas2_0_latch_scin => [:spr_match_mas2_0_latch, :scin]
  port :spr_match_mas2_0 => [:spr_match_mas2_0_latch, :din]
  port [:spr_match_mas2_0_latch, :scout] => :spr_match_mas2_0_latch_scout
  port [:spr_match_mas2_0_latch, :dout] => :spr_match_mas2_0_q

  instance :spr_match_mas3_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas3_0_latch, :vd]
  port :gnd => [:spr_match_mas3_0_latch, :gd]
  port :clk => [:spr_match_mas3_0_latch, :clk]
  port :rst => [:spr_match_mas3_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas3_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas3_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas3_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas3_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas3_0_latch, :sg]
  port :spr_match_mas3_0_latch_delay_lclkr => [:spr_match_mas3_0_latch, :delay_lclkr]
  port :spr_match_mas3_0_latch_mpw1_b => [:spr_match_mas3_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas3_0_latch, :mpw2_b]
  port :spr_match_mas3_0_latch_scin => [:spr_match_mas3_0_latch, :scin]
  port :spr_match_mas3_0 => [:spr_match_mas3_0_latch, :din]
  port [:spr_match_mas3_0_latch, :scout] => :spr_match_mas3_0_latch_scout
  port [:spr_match_mas3_0_latch, :dout] => :spr_match_mas3_0_q

  instance :spr_match_mas4_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas4_0_latch, :vd]
  port :gnd => [:spr_match_mas4_0_latch, :gd]
  port :clk => [:spr_match_mas4_0_latch, :clk]
  port :rst => [:spr_match_mas4_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas4_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas4_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas4_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas4_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas4_0_latch, :sg]
  port :spr_match_mas4_0_latch_delay_lclkr => [:spr_match_mas4_0_latch, :delay_lclkr]
  port :spr_match_mas4_0_latch_mpw1_b => [:spr_match_mas4_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas4_0_latch, :mpw2_b]
  port :spr_match_mas4_0_latch_scin => [:spr_match_mas4_0_latch, :scin]
  port :spr_match_mas4_0 => [:spr_match_mas4_0_latch, :din]
  port [:spr_match_mas4_0_latch, :scout] => :spr_match_mas4_0_latch_scout
  port [:spr_match_mas4_0_latch, :dout] => :spr_match_mas4_0_q

  instance :spr_match_mas5_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas5_0_latch, :vd]
  port :gnd => [:spr_match_mas5_0_latch, :gd]
  port :clk => [:spr_match_mas5_0_latch, :clk]
  port :rst => [:spr_match_mas5_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas5_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas5_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas5_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas5_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas5_0_latch, :sg]
  port :spr_match_mas5_0_latch_delay_lclkr => [:spr_match_mas5_0_latch, :delay_lclkr]
  port :spr_match_mas5_0_latch_mpw1_b => [:spr_match_mas5_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas5_0_latch, :mpw2_b]
  port :spr_match_mas5_0_latch_scin => [:spr_match_mas5_0_latch, :scin]
  port :spr_match_mas5_0 => [:spr_match_mas5_0_latch, :din]
  port [:spr_match_mas5_0_latch, :scout] => :spr_match_mas5_0_latch_scout
  port [:spr_match_mas5_0_latch, :dout] => :spr_match_mas5_0_q

  instance :spr_match_mas6_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas6_0_latch, :vd]
  port :gnd => [:spr_match_mas6_0_latch, :gd]
  port :clk => [:spr_match_mas6_0_latch, :clk]
  port :rst => [:spr_match_mas6_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas6_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas6_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas6_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas6_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas6_0_latch, :sg]
  port :spr_match_mas6_0_latch_delay_lclkr => [:spr_match_mas6_0_latch, :delay_lclkr]
  port :spr_match_mas6_0_latch_mpw1_b => [:spr_match_mas6_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas6_0_latch, :mpw2_b]
  port :spr_match_mas6_0_latch_scin => [:spr_match_mas6_0_latch, :scin]
  port :spr_match_mas6_0 => [:spr_match_mas6_0_latch, :din]
  port [:spr_match_mas6_0_latch, :scout] => :spr_match_mas6_0_latch_scout
  port [:spr_match_mas6_0_latch, :dout] => :spr_match_mas6_0_q

  instance :spr_match_mas7_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas7_0_latch, :vd]
  port :gnd => [:spr_match_mas7_0_latch, :gd]
  port :clk => [:spr_match_mas7_0_latch, :clk]
  port :rst => [:spr_match_mas7_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas7_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas7_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas7_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas7_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas7_0_latch, :sg]
  port :spr_match_mas7_0_latch_delay_lclkr => [:spr_match_mas7_0_latch, :delay_lclkr]
  port :spr_match_mas7_0_latch_mpw1_b => [:spr_match_mas7_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas7_0_latch, :mpw2_b]
  port :spr_match_mas7_0_latch_scin => [:spr_match_mas7_0_latch, :scin]
  port :spr_match_mas7_0 => [:spr_match_mas7_0_latch, :din]
  port [:spr_match_mas7_0_latch, :scout] => :spr_match_mas7_0_latch_scout
  port [:spr_match_mas7_0_latch, :dout] => :spr_match_mas7_0_q

  instance :spr_match_mas8_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas8_0_latch, :vd]
  port :gnd => [:spr_match_mas8_0_latch, :gd]
  port :clk => [:spr_match_mas8_0_latch, :clk]
  port :rst => [:spr_match_mas8_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas8_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas8_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas8_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas8_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas8_0_latch, :sg]
  port :spr_match_mas8_0_latch_delay_lclkr => [:spr_match_mas8_0_latch, :delay_lclkr]
  port :spr_match_mas8_0_latch_mpw1_b => [:spr_match_mas8_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas8_0_latch, :mpw2_b]
  port :spr_match_mas8_0_latch_scin => [:spr_match_mas8_0_latch, :scin]
  port :spr_match_mas8_0 => [:spr_match_mas8_0_latch, :din]
  port [:spr_match_mas8_0_latch, :scout] => :spr_match_mas8_0_latch_scout
  port [:spr_match_mas8_0_latch, :dout] => :spr_match_mas8_0_q

  instance :spr_match_mas2u_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas2u_0_latch, :vd]
  port :gnd => [:spr_match_mas2u_0_latch, :gd]
  port :clk => [:spr_match_mas2u_0_latch, :clk]
  port :rst => [:spr_match_mas2u_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas2u_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas2u_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas2u_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas2u_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas2u_0_latch, :sg]
  port :spr_match_mas2u_0_latch_delay_lclkr => [:spr_match_mas2u_0_latch, :delay_lclkr]
  port :spr_match_mas2u_0_latch_mpw1_b => [:spr_match_mas2u_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas2u_0_latch, :mpw2_b]
  port :spr_match_mas2u_0_latch_scin => [:spr_match_mas2u_0_latch, :scin]
  port :spr_match_mas2u_0 => [:spr_match_mas2u_0_latch, :din]
  port [:spr_match_mas2u_0_latch, :scout] => :spr_match_mas2u_0_latch_scout
  port [:spr_match_mas2u_0_latch, :dout] => :spr_match_mas2u_0_q

  instance :spr_match_mas01_64b_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas01_64b_0_latch, :vd]
  port :gnd => [:spr_match_mas01_64b_0_latch, :gd]
  port :clk => [:spr_match_mas01_64b_0_latch, :clk]
  port :rst => [:spr_match_mas01_64b_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas01_64b_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas01_64b_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas01_64b_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas01_64b_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas01_64b_0_latch, :sg]
  port :spr_match_mas01_64b_0_latch_delay_lclkr => [:spr_match_mas01_64b_0_latch, :delay_lclkr]
  port :spr_match_mas01_64b_0_latch_mpw1_b => [:spr_match_mas01_64b_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas01_64b_0_latch, :mpw2_b]
  port :spr_match_mas01_64b_0_latch_scin => [:spr_match_mas01_64b_0_latch, :scin]
  port :spr_match_mas01_64b_0 => [:spr_match_mas01_64b_0_latch, :din]
  port [:spr_match_mas01_64b_0_latch, :scout] => :spr_match_mas01_64b_0_latch_scout
  port [:spr_match_mas01_64b_0_latch, :dout] => :spr_match_mas01_64b_0_q

  instance :spr_match_mas56_64b_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas56_64b_0_latch, :vd]
  port :gnd => [:spr_match_mas56_64b_0_latch, :gd]
  port :clk => [:spr_match_mas56_64b_0_latch, :clk]
  port :rst => [:spr_match_mas56_64b_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas56_64b_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas56_64b_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas56_64b_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas56_64b_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas56_64b_0_latch, :sg]
  port :spr_match_mas56_64b_0_latch_delay_lclkr => [:spr_match_mas56_64b_0_latch, :delay_lclkr]
  port :spr_match_mas56_64b_0_latch_mpw1_b => [:spr_match_mas56_64b_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas56_64b_0_latch, :mpw2_b]
  port :spr_match_mas56_64b_0_latch_scin => [:spr_match_mas56_64b_0_latch, :scin]
  port :spr_match_mas56_64b_0 => [:spr_match_mas56_64b_0_latch, :din]
  port [:spr_match_mas56_64b_0_latch, :scout] => :spr_match_mas56_64b_0_latch_scout
  port [:spr_match_mas56_64b_0_latch, :dout] => :spr_match_mas56_64b_0_q

  instance :spr_match_mas73_64b_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas73_64b_0_latch, :vd]
  port :gnd => [:spr_match_mas73_64b_0_latch, :gd]
  port :clk => [:spr_match_mas73_64b_0_latch, :clk]
  port :rst => [:spr_match_mas73_64b_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas73_64b_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas73_64b_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas73_64b_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas73_64b_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas73_64b_0_latch, :sg]
  port :spr_match_mas73_64b_0_latch_delay_lclkr => [:spr_match_mas73_64b_0_latch, :delay_lclkr]
  port :spr_match_mas73_64b_0_latch_mpw1_b => [:spr_match_mas73_64b_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas73_64b_0_latch, :mpw2_b]
  port :spr_match_mas73_64b_0_latch_scin => [:spr_match_mas73_64b_0_latch, :scin]
  port :spr_match_mas73_64b_0 => [:spr_match_mas73_64b_0_latch, :din]
  port [:spr_match_mas73_64b_0_latch, :scout] => :spr_match_mas73_64b_0_latch_scout
  port [:spr_match_mas73_64b_0_latch, :dout] => :spr_match_mas73_64b_0_q

  instance :spr_match_mas81_64b_0_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas81_64b_0_latch, :vd]
  port :gnd => [:spr_match_mas81_64b_0_latch, :gd]
  port :clk => [:spr_match_mas81_64b_0_latch, :clk]
  port :rst => [:spr_match_mas81_64b_0_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas81_64b_0_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas81_64b_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas81_64b_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas81_64b_0_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas81_64b_0_latch, :sg]
  port :spr_match_mas81_64b_0_latch_delay_lclkr => [:spr_match_mas81_64b_0_latch, :delay_lclkr]
  port :spr_match_mas81_64b_0_latch_mpw1_b => [:spr_match_mas81_64b_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas81_64b_0_latch, :mpw2_b]
  port :spr_match_mas81_64b_0_latch_scin => [:spr_match_mas81_64b_0_latch, :scin]
  port :spr_match_mas81_64b_0 => [:spr_match_mas81_64b_0_latch, :din]
  port [:spr_match_mas81_64b_0_latch, :scout] => :spr_match_mas81_64b_0_latch_scout
  port [:spr_match_mas81_64b_0_latch, :dout] => :spr_match_mas81_64b_0_q

  instance :spr_match_mas0_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas0_1_latch, :vd]
  port :gnd => [:spr_match_mas0_1_latch, :gd]
  port :clk => [:spr_match_mas0_1_latch, :clk]
  port :rst => [:spr_match_mas0_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas0_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas0_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas0_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas0_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas0_1_latch, :sg]
  port :spr_match_mas0_1_latch_delay_lclkr => [:spr_match_mas0_1_latch, :delay_lclkr]
  port :spr_match_mas0_1_latch_mpw1_b => [:spr_match_mas0_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas0_1_latch, :mpw2_b]
  port :spr_match_mas0_1_latch_scin => [:spr_match_mas0_1_latch, :scin]
  port :spr_match_mas0_1 => [:spr_match_mas0_1_latch, :din]
  port [:spr_match_mas0_1_latch, :scout] => :spr_match_mas0_1_latch_scout
  port [:spr_match_mas0_1_latch, :dout] => :spr_match_mas0_1_q

  instance :spr_match_mas1_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas1_1_latch, :vd]
  port :gnd => [:spr_match_mas1_1_latch, :gd]
  port :clk => [:spr_match_mas1_1_latch, :clk]
  port :rst => [:spr_match_mas1_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas1_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas1_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas1_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas1_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas1_1_latch, :sg]
  port :spr_match_mas1_1_latch_delay_lclkr => [:spr_match_mas1_1_latch, :delay_lclkr]
  port :spr_match_mas1_1_latch_mpw1_b => [:spr_match_mas1_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas1_1_latch, :mpw2_b]
  port :spr_match_mas1_1_latch_scin => [:spr_match_mas1_1_latch, :scin]
  port :spr_match_mas1_1 => [:spr_match_mas1_1_latch, :din]
  port [:spr_match_mas1_1_latch, :scout] => :spr_match_mas1_1_latch_scout
  port [:spr_match_mas1_1_latch, :dout] => :spr_match_mas1_1_q

  instance :spr_match_mas2_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas2_1_latch, :vd]
  port :gnd => [:spr_match_mas2_1_latch, :gd]
  port :clk => [:spr_match_mas2_1_latch, :clk]
  port :rst => [:spr_match_mas2_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas2_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas2_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas2_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas2_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas2_1_latch, :sg]
  port :spr_match_mas2_1_latch_delay_lclkr => [:spr_match_mas2_1_latch, :delay_lclkr]
  port :spr_match_mas2_1_latch_mpw1_b => [:spr_match_mas2_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas2_1_latch, :mpw2_b]
  port :spr_match_mas2_1_latch_scin => [:spr_match_mas2_1_latch, :scin]
  port :spr_match_mas2_1 => [:spr_match_mas2_1_latch, :din]
  port [:spr_match_mas2_1_latch, :scout] => :spr_match_mas2_1_latch_scout
  port [:spr_match_mas2_1_latch, :dout] => :spr_match_mas2_1_q

  instance :spr_match_mas3_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas3_1_latch, :vd]
  port :gnd => [:spr_match_mas3_1_latch, :gd]
  port :clk => [:spr_match_mas3_1_latch, :clk]
  port :rst => [:spr_match_mas3_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas3_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas3_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas3_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas3_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas3_1_latch, :sg]
  port :spr_match_mas3_1_latch_delay_lclkr => [:spr_match_mas3_1_latch, :delay_lclkr]
  port :spr_match_mas3_1_latch_mpw1_b => [:spr_match_mas3_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas3_1_latch, :mpw2_b]
  port :spr_match_mas3_1_latch_scin => [:spr_match_mas3_1_latch, :scin]
  port :spr_match_mas3_1 => [:spr_match_mas3_1_latch, :din]
  port [:spr_match_mas3_1_latch, :scout] => :spr_match_mas3_1_latch_scout
  port [:spr_match_mas3_1_latch, :dout] => :spr_match_mas3_1_q

  instance :spr_match_mas4_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas4_1_latch, :vd]
  port :gnd => [:spr_match_mas4_1_latch, :gd]
  port :clk => [:spr_match_mas4_1_latch, :clk]
  port :rst => [:spr_match_mas4_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas4_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas4_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas4_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas4_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas4_1_latch, :sg]
  port :spr_match_mas4_1_latch_delay_lclkr => [:spr_match_mas4_1_latch, :delay_lclkr]
  port :spr_match_mas4_1_latch_mpw1_b => [:spr_match_mas4_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas4_1_latch, :mpw2_b]
  port :spr_match_mas4_1_latch_scin => [:spr_match_mas4_1_latch, :scin]
  port :spr_match_mas4_1 => [:spr_match_mas4_1_latch, :din]
  port [:spr_match_mas4_1_latch, :scout] => :spr_match_mas4_1_latch_scout
  port [:spr_match_mas4_1_latch, :dout] => :spr_match_mas4_1_q

  instance :spr_match_mas5_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas5_1_latch, :vd]
  port :gnd => [:spr_match_mas5_1_latch, :gd]
  port :clk => [:spr_match_mas5_1_latch, :clk]
  port :rst => [:spr_match_mas5_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas5_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas5_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas5_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas5_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas5_1_latch, :sg]
  port :spr_match_mas5_1_latch_delay_lclkr => [:spr_match_mas5_1_latch, :delay_lclkr]
  port :spr_match_mas5_1_latch_mpw1_b => [:spr_match_mas5_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas5_1_latch, :mpw2_b]
  port :spr_match_mas5_1_latch_scin => [:spr_match_mas5_1_latch, :scin]
  port :spr_match_mas5_1 => [:spr_match_mas5_1_latch, :din]
  port [:spr_match_mas5_1_latch, :scout] => :spr_match_mas5_1_latch_scout
  port [:spr_match_mas5_1_latch, :dout] => :spr_match_mas5_1_q

  instance :spr_match_mas6_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas6_1_latch, :vd]
  port :gnd => [:spr_match_mas6_1_latch, :gd]
  port :clk => [:spr_match_mas6_1_latch, :clk]
  port :rst => [:spr_match_mas6_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas6_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas6_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas6_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas6_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas6_1_latch, :sg]
  port :spr_match_mas6_1_latch_delay_lclkr => [:spr_match_mas6_1_latch, :delay_lclkr]
  port :spr_match_mas6_1_latch_mpw1_b => [:spr_match_mas6_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas6_1_latch, :mpw2_b]
  port :spr_match_mas6_1_latch_scin => [:spr_match_mas6_1_latch, :scin]
  port :spr_match_mas6_1 => [:spr_match_mas6_1_latch, :din]
  port [:spr_match_mas6_1_latch, :scout] => :spr_match_mas6_1_latch_scout
  port [:spr_match_mas6_1_latch, :dout] => :spr_match_mas6_1_q

  instance :spr_match_mas7_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas7_1_latch, :vd]
  port :gnd => [:spr_match_mas7_1_latch, :gd]
  port :clk => [:spr_match_mas7_1_latch, :clk]
  port :rst => [:spr_match_mas7_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas7_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas7_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas7_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas7_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas7_1_latch, :sg]
  port :spr_match_mas7_1_latch_delay_lclkr => [:spr_match_mas7_1_latch, :delay_lclkr]
  port :spr_match_mas7_1_latch_mpw1_b => [:spr_match_mas7_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas7_1_latch, :mpw2_b]
  port :spr_match_mas7_1_latch_scin => [:spr_match_mas7_1_latch, :scin]
  port :spr_match_mas7_1 => [:spr_match_mas7_1_latch, :din]
  port [:spr_match_mas7_1_latch, :scout] => :spr_match_mas7_1_latch_scout
  port [:spr_match_mas7_1_latch, :dout] => :spr_match_mas7_1_q

  instance :spr_match_mas8_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas8_1_latch, :vd]
  port :gnd => [:spr_match_mas8_1_latch, :gd]
  port :clk => [:spr_match_mas8_1_latch, :clk]
  port :rst => [:spr_match_mas8_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas8_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas8_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas8_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas8_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas8_1_latch, :sg]
  port :spr_match_mas8_1_latch_delay_lclkr => [:spr_match_mas8_1_latch, :delay_lclkr]
  port :spr_match_mas8_1_latch_mpw1_b => [:spr_match_mas8_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas8_1_latch, :mpw2_b]
  port :spr_match_mas8_1_latch_scin => [:spr_match_mas8_1_latch, :scin]
  port :spr_match_mas8_1 => [:spr_match_mas8_1_latch, :din]
  port [:spr_match_mas8_1_latch, :scout] => :spr_match_mas8_1_latch_scout
  port [:spr_match_mas8_1_latch, :dout] => :spr_match_mas8_1_q

  instance :spr_match_mas2u_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas2u_1_latch, :vd]
  port :gnd => [:spr_match_mas2u_1_latch, :gd]
  port :clk => [:spr_match_mas2u_1_latch, :clk]
  port :rst => [:spr_match_mas2u_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas2u_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas2u_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas2u_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas2u_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas2u_1_latch, :sg]
  port :spr_match_mas2u_1_latch_delay_lclkr => [:spr_match_mas2u_1_latch, :delay_lclkr]
  port :spr_match_mas2u_1_latch_mpw1_b => [:spr_match_mas2u_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas2u_1_latch, :mpw2_b]
  port :spr_match_mas2u_1_latch_scin => [:spr_match_mas2u_1_latch, :scin]
  port :spr_match_mas2u_1 => [:spr_match_mas2u_1_latch, :din]
  port [:spr_match_mas2u_1_latch, :scout] => :spr_match_mas2u_1_latch_scout
  port [:spr_match_mas2u_1_latch, :dout] => :spr_match_mas2u_1_q

  instance :spr_match_mas01_64b_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas01_64b_1_latch, :vd]
  port :gnd => [:spr_match_mas01_64b_1_latch, :gd]
  port :clk => [:spr_match_mas01_64b_1_latch, :clk]
  port :rst => [:spr_match_mas01_64b_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas01_64b_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas01_64b_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas01_64b_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas01_64b_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas01_64b_1_latch, :sg]
  port :spr_match_mas01_64b_1_latch_delay_lclkr => [:spr_match_mas01_64b_1_latch, :delay_lclkr]
  port :spr_match_mas01_64b_1_latch_mpw1_b => [:spr_match_mas01_64b_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas01_64b_1_latch, :mpw2_b]
  port :spr_match_mas01_64b_1_latch_scin => [:spr_match_mas01_64b_1_latch, :scin]
  port :spr_match_mas01_64b_1 => [:spr_match_mas01_64b_1_latch, :din]
  port [:spr_match_mas01_64b_1_latch, :scout] => :spr_match_mas01_64b_1_latch_scout
  port [:spr_match_mas01_64b_1_latch, :dout] => :spr_match_mas01_64b_1_q

  instance :spr_match_mas56_64b_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas56_64b_1_latch, :vd]
  port :gnd => [:spr_match_mas56_64b_1_latch, :gd]
  port :clk => [:spr_match_mas56_64b_1_latch, :clk]
  port :rst => [:spr_match_mas56_64b_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas56_64b_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas56_64b_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas56_64b_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas56_64b_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas56_64b_1_latch, :sg]
  port :spr_match_mas56_64b_1_latch_delay_lclkr => [:spr_match_mas56_64b_1_latch, :delay_lclkr]
  port :spr_match_mas56_64b_1_latch_mpw1_b => [:spr_match_mas56_64b_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas56_64b_1_latch, :mpw2_b]
  port :spr_match_mas56_64b_1_latch_scin => [:spr_match_mas56_64b_1_latch, :scin]
  port :spr_match_mas56_64b_1 => [:spr_match_mas56_64b_1_latch, :din]
  port [:spr_match_mas56_64b_1_latch, :scout] => :spr_match_mas56_64b_1_latch_scout
  port [:spr_match_mas56_64b_1_latch, :dout] => :spr_match_mas56_64b_1_q

  instance :spr_match_mas73_64b_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas73_64b_1_latch, :vd]
  port :gnd => [:spr_match_mas73_64b_1_latch, :gd]
  port :clk => [:spr_match_mas73_64b_1_latch, :clk]
  port :rst => [:spr_match_mas73_64b_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas73_64b_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas73_64b_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas73_64b_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas73_64b_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas73_64b_1_latch, :sg]
  port :spr_match_mas73_64b_1_latch_delay_lclkr => [:spr_match_mas73_64b_1_latch, :delay_lclkr]
  port :spr_match_mas73_64b_1_latch_mpw1_b => [:spr_match_mas73_64b_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas73_64b_1_latch, :mpw2_b]
  port :spr_match_mas73_64b_1_latch_scin => [:spr_match_mas73_64b_1_latch, :scin]
  port :spr_match_mas73_64b_1 => [:spr_match_mas73_64b_1_latch, :din]
  port [:spr_match_mas73_64b_1_latch, :scout] => :spr_match_mas73_64b_1_latch_scout
  port [:spr_match_mas73_64b_1_latch, :dout] => :spr_match_mas73_64b_1_q

  instance :spr_match_mas81_64b_1_latch, TriRlmlatchP
  port :vdd => [:spr_match_mas81_64b_1_latch, :vd]
  port :gnd => [:spr_match_mas81_64b_1_latch, :gd]
  port :clk => [:spr_match_mas81_64b_1_latch, :clk]
  port :rst => [:spr_match_mas81_64b_1_latch, :rst]
  port :spr_match_mas_act => [:spr_match_mas81_64b_1_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_mas81_64b_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_mas81_64b_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_mas81_64b_1_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_mas81_64b_1_latch, :sg]
  port :spr_match_mas81_64b_1_latch_delay_lclkr => [:spr_match_mas81_64b_1_latch, :delay_lclkr]
  port :spr_match_mas81_64b_1_latch_mpw1_b => [:spr_match_mas81_64b_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_mas81_64b_1_latch, :mpw2_b]
  port :spr_match_mas81_64b_1_latch_scin => [:spr_match_mas81_64b_1_latch, :scin]
  port :spr_match_mas81_64b_1 => [:spr_match_mas81_64b_1_latch, :din]
  port [:spr_match_mas81_64b_1_latch, :scout] => :spr_match_mas81_64b_1_latch_scout
  port [:spr_match_mas81_64b_1_latch, :dout] => :spr_match_mas81_64b_1_q

  instance :spr_match_64b_latch, TriRlmlatchP
  port :vdd => [:spr_match_64b_latch, :vd]
  port :gnd => [:spr_match_64b_latch, :gd]
  port :clk => [:spr_match_64b_latch, :clk]
  port :rst => [:spr_match_64b_latch, :rst]
  port :spr_match_mas_act => [:spr_match_64b_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_64b_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_64b_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_64b_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_64b_latch, :sg]
  port :spr_match_64b_latch_delay_lclkr => [:spr_match_64b_latch, :delay_lclkr]
  port :spr_match_64b_latch_mpw1_b => [:spr_match_64b_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_64b_latch, :mpw2_b]
  port :spr_match_64b_latch_scin => [:spr_match_64b_latch, :scin]
  port :spr_match_64b => [:spr_match_64b_latch, :din]
  port [:spr_match_64b_latch, :scout] => :spr_match_64b_latch_scout
  port [:spr_match_64b_latch, :dout] => :spr_match_64b_q

  instance :spr_mas_data_out_latch, TriRlmregP
  port :vdd => [:spr_mas_data_out_latch, :vd]
  port :gnd => [:spr_mas_data_out_latch, :gd]
  port :clk => [:spr_mas_data_out_latch, :clk]
  port :rst => [:spr_mas_data_out_latch, :rst]
  port :spr_mas_data_out_act => [:spr_mas_data_out_latch, :act]
  port :pc_func_slp_sl_force => [:spr_mas_data_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_mas_data_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_mas_data_out_latch, :d_mode]
  port :pc_sg_0 => [:spr_mas_data_out_latch, :sg]
  port :spr_mas_data_out_latch_delay_lclkr => [:spr_mas_data_out_latch, :delay_lclkr]
  port :spr_mas_data_out_latch_mpw1_b => [:spr_mas_data_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_mas_data_out_latch, :mpw2_b]
  port :spr_mas_data_out_latch_scin => [:spr_mas_data_out_latch, :scin]
  port :spr_mas_data_out => [:spr_mas_data_out_latch, :din]
  port [:spr_mas_data_out_latch, :scout] => :spr_mas_data_out_latch_scout
  port [:spr_mas_data_out_latch, :dout] => :spr_mas_data_out_latch_dout

  instance :spr_match_any_mas_latch, TriRlmlatchP
  port :vdd => [:spr_match_any_mas_latch, :vd]
  port :gnd => [:spr_match_any_mas_latch, :gd]
  port :clk => [:spr_match_any_mas_latch, :clk]
  port :rst => [:spr_match_any_mas_latch, :rst]
  port :spr_match_mas_act => [:spr_match_any_mas_latch, :act]
  port :pc_func_slp_sl_force => [:spr_match_any_mas_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_match_any_mas_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_match_any_mas_latch, :d_mode]
  port :pc_sg_0 => [:spr_match_any_mas_latch, :sg]
  port :spr_match_any_mas_latch_delay_lclkr => [:spr_match_any_mas_latch, :delay_lclkr]
  port :spr_match_any_mas_latch_mpw1_b => [:spr_match_any_mas_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_match_any_mas_latch, :mpw2_b]
  port :spr_match_any_mas_latch_scin => [:spr_match_any_mas_latch, :scin]
  port :spr_match_any_mas => [:spr_match_any_mas_latch, :din]
  port [:spr_match_any_mas_latch, :scout] => :spr_match_any_mas_latch_scout
  port [:spr_match_any_mas_latch, :dout] => :spr_match_any_mas_q

  instance :pid0_latch, TriRlmregP54
  port :vdd => [:pid0_latch, :vd]
  port :gnd => [:pid0_latch, :gd]
  port :clk => [:pid0_latch, :clk]
  port :rst => [:pid0_latch, :rst]
  port :pid0_latch_act => [:pid0_latch, :act]
  port :pc_func_slp_sl_force => [:pid0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pid0_latch, :thold_b]
  port :lcb_d_mode_dc => [:pid0_latch, :d_mode]
  port :pc_sg_0 => [:pid0_latch, :sg]
  port :pid0_latch_delay_lclkr => [:pid0_latch, :delay_lclkr]
  port :pid0_latch_mpw1_b => [:pid0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pid0_latch, :mpw2_b]
  port :pid0_latch_scin => [:pid0_latch, :scin]
  port :pid0_d => [:pid0_latch, :din]
  port [:pid0_latch, :scout] => :pid0_latch_scout
  port [:pid0_latch, :dout] => :pid0_latch_dout

  instance :pid1_latch, TriRlmregP54
  port :vdd => [:pid1_latch, :vd]
  port :gnd => [:pid1_latch, :gd]
  port :clk => [:pid1_latch, :clk]
  port :rst => [:pid1_latch, :rst]
  port :pid1_latch_act => [:pid1_latch, :act]
  port :pc_func_slp_sl_force => [:pid1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pid1_latch, :thold_b]
  port :lcb_d_mode_dc => [:pid1_latch, :d_mode]
  port :pc_sg_0 => [:pid1_latch, :sg]
  port :pid1_latch_delay_lclkr => [:pid1_latch, :delay_lclkr]
  port :pid1_latch_mpw1_b => [:pid1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pid1_latch, :mpw2_b]
  port :pid1_latch_scin => [:pid1_latch, :scin]
  port :pid1_d => [:pid1_latch, :din]
  port [:pid1_latch, :scout] => :pid1_latch_scout
  port [:pid1_latch, :dout] => :pid1_latch_dout

  instance :mmucr0_0_latch, TriRlmregP30
  port :vdd => [:mmucr0_0_latch, :vd]
  port :gnd => [:mmucr0_0_latch, :gd]
  port :clk => [:mmucr0_0_latch, :clk]
  port :rst => [:mmucr0_0_latch, :rst]
  port :tiup => [:mmucr0_0_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr0_0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr0_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr0_0_latch, :d_mode]
  port :pc_sg_0 => [:mmucr0_0_latch, :sg]
  port :mmucr0_0_latch_delay_lclkr => [:mmucr0_0_latch, :delay_lclkr]
  port :mmucr0_0_latch_mpw1_b => [:mmucr0_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr0_0_latch, :mpw2_b]
  port :mmucr0_0_latch_scin => [:mmucr0_0_latch, :scin]
  port :mmucr0_0_d => [:mmucr0_0_latch, :din]
  port [:mmucr0_0_latch, :scout] => :mmucr0_0_latch_scout
  port [:mmucr0_0_latch, :dout] => :mmucr0_0_latch_dout

  instance :mmucr0_1_latch, TriRlmregP30
  port :vdd => [:mmucr0_1_latch, :vd]
  port :gnd => [:mmucr0_1_latch, :gd]
  port :clk => [:mmucr0_1_latch, :clk]
  port :rst => [:mmucr0_1_latch, :rst]
  port :tiup => [:mmucr0_1_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr0_1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr0_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr0_1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr0_1_latch, :sg]
  port :mmucr0_1_latch_delay_lclkr => [:mmucr0_1_latch, :delay_lclkr]
  port :mmucr0_1_latch_mpw1_b => [:mmucr0_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr0_1_latch, :mpw2_b]
  port :mmucr0_1_latch_scin => [:mmucr0_1_latch, :scin]
  port :mmucr0_1_d => [:mmucr0_1_latch, :din]
  port [:mmucr0_1_latch, :scout] => :mmucr0_1_latch_scout
  port [:mmucr0_1_latch, :dout] => :mmucr0_1_latch_dout

  instance :mmucr1_latch, TriRlmregP63
  port :vdd => [:mmucr1_latch, :vd]
  port :gnd => [:mmucr1_latch, :gd]
  port :clk => [:mmucr1_latch, :clk]
  port :rst => [:mmucr1_latch, :rst]
  port :tiup => [:mmucr1_latch, :act]
  port :pc_cfg_slp_sl_force => [:mmucr1_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_latch, :sg]
  port :mmucr1_latch_delay_lclkr => [:mmucr1_latch, :delay_lclkr]
  port :mmucr1_latch_mpw1_b => [:mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_latch, :mpw2_b]
  port :mmucr1_latch_scin => [:mmucr1_latch, :scin]
  port :mmucr1_d => [:mmucr1_latch, :din]
  port [:mmucr1_latch, :scout] => :mmucr1_latch_scout
  port [:mmucr1_latch, :dout] => :mmucr1_latch_dout

  instance :mmucr2_latch, TriRlmregP64
  port :vdd => [:mmucr2_latch, :vd]
  port :gnd => [:mmucr2_latch, :gd]
  port :clk => [:mmucr2_latch, :clk]
  port :rst => [:mmucr2_latch, :rst]
  port :tiup => [:mmucr2_latch, :act]
  port :pc_cfg_slp_sl_force => [:mmucr2_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mmucr2_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr2_latch, :d_mode]
  port :pc_sg_0 => [:mmucr2_latch, :sg]
  port :mmucr2_latch_delay_lclkr => [:mmucr2_latch, :delay_lclkr]
  port :mmucr2_latch_mpw1_b => [:mmucr2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr2_latch, :mpw2_b]
  port :mmucr2_latch_scin => [:mmucr2_latch, :scin]
  port :mmucr2_d => [:mmucr2_latch, :din]
  port [:mmucr2_latch, :scout] => :mmucr2_latch_scout
  port [:mmucr2_latch, :dout] => :mmucr2_latch_dout

  instance :mmucr3_0_latch, TriRlmregP65
  port :vdd => [:mmucr3_0_latch, :vd]
  port :gnd => [:mmucr3_0_latch, :gd]
  port :clk => [:mmucr3_0_latch, :clk]
  port :rst => [:mmucr3_0_latch, :rst]
  port :mmucr3_0_latch_act => [:mmucr3_0_latch, :act]
  port :pc_cfg_slp_sl_force => [:mmucr3_0_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mmucr3_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr3_0_latch, :d_mode]
  port :pc_sg_0 => [:mmucr3_0_latch, :sg]
  port :mmucr3_0_latch_delay_lclkr => [:mmucr3_0_latch, :delay_lclkr]
  port :mmucr3_0_latch_mpw1_b => [:mmucr3_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr3_0_latch, :mpw2_b]
  port :mmucr3_0_latch_scin => [:mmucr3_0_latch, :scin]
  port :mmucr3_0_d => [:mmucr3_0_latch, :din]
  port [:mmucr3_0_latch, :scout] => :mmucr3_0_latch_scout
  port [:mmucr3_0_latch, :dout] => :mmucr3_0_latch_dout

  instance :tstmode4k_0_latch, TriRlmregP14
  port :vdd => [:tstmode4k_0_latch, :vd]
  port :gnd => [:tstmode4k_0_latch, :gd]
  port :clk => [:tstmode4k_0_latch, :clk]
  port :rst => [:tstmode4k_0_latch, :rst]
  port :tstmode4k_0_latch_act => [:tstmode4k_0_latch, :act]
  port :pc_cfg_slp_sl_force => [:tstmode4k_0_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:tstmode4k_0_latch, :thold_b]
  port :lcb_d_mode_dc => [:tstmode4k_0_latch, :d_mode]
  port :pc_sg_0 => [:tstmode4k_0_latch, :sg]
  port :tstmode4k_0_latch_delay_lclkr => [:tstmode4k_0_latch, :delay_lclkr]
  port :tstmode4k_0_latch_mpw1_b => [:tstmode4k_0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tstmode4k_0_latch, :mpw2_b]
  port :tstmode4k_0_latch_scin => [:tstmode4k_0_latch, :scin]
  port :tstmode4k_0_d => [:tstmode4k_0_latch, :din]
  port [:tstmode4k_0_latch, :scout] => :tstmode4k_0_latch_scout
  port [:tstmode4k_0_latch, :dout] => :tstmode4k_0_q

  instance :mmucr3_1_latch, TriRlmregP65
  port :vdd => [:mmucr3_1_latch, :vd]
  port :gnd => [:mmucr3_1_latch, :gd]
  port :clk => [:mmucr3_1_latch, :clk]
  port :rst => [:mmucr3_1_latch, :rst]
  port :mmucr3_1_latch_act => [:mmucr3_1_latch, :act]
  port :pc_cfg_slp_sl_force => [:mmucr3_1_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mmucr3_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr3_1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr3_1_latch, :sg]
  port :mmucr3_1_latch_delay_lclkr => [:mmucr3_1_latch, :delay_lclkr]
  port :mmucr3_1_latch_mpw1_b => [:mmucr3_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr3_1_latch, :mpw2_b]
  port :mmucr3_1_latch_scin => [:mmucr3_1_latch, :scin]
  port :mmucr3_1_d => [:mmucr3_1_latch, :din]
  port [:mmucr3_1_latch, :scout] => :mmucr3_1_latch_scout
  port [:mmucr3_1_latch, :dout] => :mmucr3_1_latch_dout

  instance :tstmode4k_1_latch, TriRlmregP14
  port :vdd => [:tstmode4k_1_latch, :vd]
  port :gnd => [:tstmode4k_1_latch, :gd]
  port :clk => [:tstmode4k_1_latch, :clk]
  port :rst => [:tstmode4k_1_latch, :rst]
  port :tstmode4k_1_latch_act => [:tstmode4k_1_latch, :act]
  port :pc_cfg_slp_sl_force => [:tstmode4k_1_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:tstmode4k_1_latch, :thold_b]
  port :lcb_d_mode_dc => [:tstmode4k_1_latch, :d_mode]
  port :pc_sg_0 => [:tstmode4k_1_latch, :sg]
  port :tstmode4k_1_latch_delay_lclkr => [:tstmode4k_1_latch, :delay_lclkr]
  port :tstmode4k_1_latch_mpw1_b => [:tstmode4k_1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tstmode4k_1_latch, :mpw2_b]
  port :tstmode4k_1_latch_scin => [:tstmode4k_1_latch, :scin]
  port :tstmode4k_1_d => [:tstmode4k_1_latch, :din]
  port [:tstmode4k_1_latch, :scout] => :tstmode4k_1_latch_scout
  port [:tstmode4k_1_latch, :dout] => :tstmode4k_1_q

  instance :lpidr_latch, TriRlmregP16
  port :vdd => [:lpidr_latch, :vd]
  port :gnd => [:lpidr_latch, :gd]
  port :clk => [:lpidr_latch, :clk]
  port :rst => [:lpidr_latch, :rst]
  port :lpidr_latch_act => [:lpidr_latch, :act]
  port :pc_func_slp_sl_force => [:lpidr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lpidr_latch, :thold_b]
  port :lcb_d_mode_dc => [:lpidr_latch, :d_mode]
  port :pc_sg_0 => [:lpidr_latch, :sg]
  port :lpidr_latch_delay_lclkr => [:lpidr_latch, :delay_lclkr]
  port :lpidr_latch_mpw1_b => [:lpidr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lpidr_latch, :mpw2_b]
  port :lpidr_latch_scin => [:lpidr_latch, :scin]
  port :lpidr_d => [:lpidr_latch, :din]
  port [:lpidr_latch, :scout] => :lpidr_latch_scout
  port [:lpidr_latch, :dout] => :lpidr_latch_dout

  instance :mesr1_latch, TriRlmregP66
  port :vdd => [:mesr1_latch, :vd]
  port :gnd => [:mesr1_latch, :gd]
  port :clk => [:mesr1_latch, :clk]
  port :rst => [:mesr1_latch, :rst]
  port :mesr1_latch_act => [:mesr1_latch, :act]
  port :pc_func_slp_sl_force => [:mesr1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mesr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mesr1_latch, :d_mode]
  port :pc_sg_0 => [:mesr1_latch, :sg]
  port :mesr1_latch_delay_lclkr => [:mesr1_latch, :delay_lclkr]
  port :mesr1_latch_mpw1_b => [:mesr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mesr1_latch, :mpw2_b]
  port :mesr1_latch_scin => [:mesr1_latch, :scin]
  port :mesr1_d => [:mesr1_latch, :din]
  port [:mesr1_latch, :scout] => :mesr1_latch_scout
  port [:mesr1_latch, :dout] => :mesr1_q

  instance :mesr2_latch, TriRlmregP66
  port :vdd => [:mesr2_latch, :vd]
  port :gnd => [:mesr2_latch, :gd]
  port :clk => [:mesr2_latch, :clk]
  port :rst => [:mesr2_latch, :rst]
  port :mesr2_latch_act => [:mesr2_latch, :act]
  port :pc_func_slp_sl_force => [:mesr2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mesr2_latch, :thold_b]
  port :lcb_d_mode_dc => [:mesr2_latch, :d_mode]
  port :pc_sg_0 => [:mesr2_latch, :sg]
  port :mesr2_latch_delay_lclkr => [:mesr2_latch, :delay_lclkr]
  port :mesr2_latch_mpw1_b => [:mesr2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mesr2_latch, :mpw2_b]
  port :mesr2_latch_scin => [:mesr2_latch, :scin]
  port :mesr2_d => [:mesr2_latch, :din]
  port [:mesr2_latch, :scout] => :mesr2_latch_scout
  port [:mesr2_latch, :dout] => :mesr2_q

  instance :mas0_0_atsel_latch, TriRlmlatchP
  port :vdd => [:mas0_0_atsel_latch, :vd]
  port :gnd => [:mas0_0_atsel_latch, :gd]
  port :clk => [:mas0_0_atsel_latch, :clk]
  port :rst => [:mas0_0_atsel_latch, :rst]
  port :mas0_0_atsel_latch_act => [:mas0_0_atsel_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_0_atsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_0_atsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_0_atsel_latch, :d_mode]
  port :pc_sg_0 => [:mas0_0_atsel_latch, :sg]
  port :mas0_0_atsel_latch_delay_lclkr => [:mas0_0_atsel_latch, :delay_lclkr]
  port :mas0_0_atsel_latch_mpw1_b => [:mas0_0_atsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_0_atsel_latch, :mpw2_b]
  port :mas0_0_atsel_latch_scin => [:mas0_0_atsel_latch, :scin]
  port :mas0_0_atsel_d => [:mas0_0_atsel_latch, :din]
  port [:mas0_0_atsel_latch, :scout] => :mas0_0_atsel_latch_scout
  port [:mas0_0_atsel_latch, :dout] => :mas0_0_atsel_q

  instance :mas0_0_esel_latch, TriRlmregP22
  port :vdd => [:mas0_0_esel_latch, :vd]
  port :gnd => [:mas0_0_esel_latch, :gd]
  port :clk => [:mas0_0_esel_latch, :clk]
  port :rst => [:mas0_0_esel_latch, :rst]
  port :mas0_0_esel_latch_act => [:mas0_0_esel_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_0_esel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_0_esel_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_0_esel_latch, :d_mode]
  port :pc_sg_0 => [:mas0_0_esel_latch, :sg]
  port :mas0_0_esel_latch_delay_lclkr => [:mas0_0_esel_latch, :delay_lclkr]
  port :mas0_0_esel_latch_mpw1_b => [:mas0_0_esel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_0_esel_latch, :mpw2_b]
  port :mas0_0_esel_latch_scin => [:mas0_0_esel_latch, :scin]
  port :mas0_0_esel_d => [:mas0_0_esel_latch, :din]
  port [:mas0_0_esel_latch, :scout] => :mas0_0_esel_latch_scout
  port [:mas0_0_esel_latch, :dout] => :mas0_0_esel_latch_dout

  instance :mas0_0_hes_latch, TriRlmlatchP
  port :vdd => [:mas0_0_hes_latch, :vd]
  port :gnd => [:mas0_0_hes_latch, :gd]
  port :clk => [:mas0_0_hes_latch, :clk]
  port :rst => [:mas0_0_hes_latch, :rst]
  port :mas0_0_hes_latch_act => [:mas0_0_hes_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_0_hes_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_0_hes_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_0_hes_latch, :d_mode]
  port :pc_sg_0 => [:mas0_0_hes_latch, :sg]
  port :mas0_0_hes_latch_delay_lclkr => [:mas0_0_hes_latch, :delay_lclkr]
  port :mas0_0_hes_latch_mpw1_b => [:mas0_0_hes_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_0_hes_latch, :mpw2_b]
  port :mas0_0_hes_latch_scin => [:mas0_0_hes_latch, :scin]
  port :mas0_0_hes_d => [:mas0_0_hes_latch, :din]
  port [:mas0_0_hes_latch, :scout] => :mas0_0_hes_latch_scout
  port [:mas0_0_hes_latch, :dout] => :mas0_0_hes_q

  instance :mas0_0_wq_latch, TriRlmregP13
  port :vdd => [:mas0_0_wq_latch, :vd]
  port :gnd => [:mas0_0_wq_latch, :gd]
  port :clk => [:mas0_0_wq_latch, :clk]
  port :rst => [:mas0_0_wq_latch, :rst]
  port :mas0_0_wq_latch_act => [:mas0_0_wq_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_0_wq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_0_wq_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_0_wq_latch, :d_mode]
  port :pc_sg_0 => [:mas0_0_wq_latch, :sg]
  port :mas0_0_wq_latch_delay_lclkr => [:mas0_0_wq_latch, :delay_lclkr]
  port :mas0_0_wq_latch_mpw1_b => [:mas0_0_wq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_0_wq_latch, :mpw2_b]
  port :mas0_0_wq_latch_scin => [:mas0_0_wq_latch, :scin]
  port :mas0_0_wq_d => [:mas0_0_wq_latch, :din]
  port [:mas0_0_wq_latch, :scout] => :mas0_0_wq_latch_scout
  port [:mas0_0_wq_latch, :dout] => :mas0_0_wq_latch_dout

  instance :mas1_0_v_latch, TriRlmlatchP
  port :vdd => [:mas1_0_v_latch, :vd]
  port :gnd => [:mas1_0_v_latch, :gd]
  port :clk => [:mas1_0_v_latch, :clk]
  port :rst => [:mas1_0_v_latch, :rst]
  port :mas1_0_v_latch_act => [:mas1_0_v_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_v_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_v_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_v_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_v_latch, :sg]
  port :mas1_0_v_latch_delay_lclkr => [:mas1_0_v_latch, :delay_lclkr]
  port :mas1_0_v_latch_mpw1_b => [:mas1_0_v_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_v_latch, :mpw2_b]
  port :mas1_0_v_latch_scin => [:mas1_0_v_latch, :scin]
  port :mas1_0_v_d => [:mas1_0_v_latch, :din]
  port [:mas1_0_v_latch, :scout] => :mas1_0_v_latch_scout
  port [:mas1_0_v_latch, :dout] => :mas1_0_v_q

  instance :mas1_0_iprot_latch, TriRlmlatchP
  port :vdd => [:mas1_0_iprot_latch, :vd]
  port :gnd => [:mas1_0_iprot_latch, :gd]
  port :clk => [:mas1_0_iprot_latch, :clk]
  port :rst => [:mas1_0_iprot_latch, :rst]
  port :mas1_0_iprot_latch_act => [:mas1_0_iprot_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_iprot_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_iprot_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_iprot_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_iprot_latch, :sg]
  port :mas1_0_iprot_latch_delay_lclkr => [:mas1_0_iprot_latch, :delay_lclkr]
  port :mas1_0_iprot_latch_mpw1_b => [:mas1_0_iprot_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_iprot_latch, :mpw2_b]
  port :mas1_0_iprot_latch_scin => [:mas1_0_iprot_latch, :scin]
  port :mas1_0_iprot_d => [:mas1_0_iprot_latch, :din]
  port [:mas1_0_iprot_latch, :scout] => :mas1_0_iprot_latch_scout
  port [:mas1_0_iprot_latch, :dout] => :mas1_0_iprot_q

  instance :mas1_0_tid_latch, TriRlmregP54
  port :vdd => [:mas1_0_tid_latch, :vd]
  port :gnd => [:mas1_0_tid_latch, :gd]
  port :clk => [:mas1_0_tid_latch, :clk]
  port :rst => [:mas1_0_tid_latch, :rst]
  port :mas1_0_tid_latch_act => [:mas1_0_tid_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_tid_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_tid_latch, :sg]
  port :mas1_0_tid_latch_delay_lclkr => [:mas1_0_tid_latch, :delay_lclkr]
  port :mas1_0_tid_latch_mpw1_b => [:mas1_0_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_tid_latch, :mpw2_b]
  port :mas1_0_tid_latch_scin => [:mas1_0_tid_latch, :scin]
  port :mas1_0_tid_d => [:mas1_0_tid_latch, :din]
  port [:mas1_0_tid_latch, :scout] => :mas1_0_tid_latch_scout
  port [:mas1_0_tid_latch, :dout] => :mas1_0_tid_latch_dout

  instance :mas1_0_ind_latch, TriRlmlatchP
  port :vdd => [:mas1_0_ind_latch, :vd]
  port :gnd => [:mas1_0_ind_latch, :gd]
  port :clk => [:mas1_0_ind_latch, :clk]
  port :rst => [:mas1_0_ind_latch, :rst]
  port :mas1_0_ind_latch_act => [:mas1_0_ind_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_ind_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_ind_latch, :sg]
  port :mas1_0_ind_latch_delay_lclkr => [:mas1_0_ind_latch, :delay_lclkr]
  port :mas1_0_ind_latch_mpw1_b => [:mas1_0_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_ind_latch, :mpw2_b]
  port :mas1_0_ind_latch_scin => [:mas1_0_ind_latch, :scin]
  port :mas1_0_ind_d => [:mas1_0_ind_latch, :din]
  port [:mas1_0_ind_latch, :scout] => :mas1_0_ind_latch_scout
  port [:mas1_0_ind_latch, :dout] => :mas1_0_ind_q

  instance :mas1_0_ts_latch, TriRlmlatchP
  port :vdd => [:mas1_0_ts_latch, :vd]
  port :gnd => [:mas1_0_ts_latch, :gd]
  port :clk => [:mas1_0_ts_latch, :clk]
  port :rst => [:mas1_0_ts_latch, :rst]
  port :mas1_0_ts_latch_act => [:mas1_0_ts_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_ts_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_ts_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_ts_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_ts_latch, :sg]
  port :mas1_0_ts_latch_delay_lclkr => [:mas1_0_ts_latch, :delay_lclkr]
  port :mas1_0_ts_latch_mpw1_b => [:mas1_0_ts_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_ts_latch, :mpw2_b]
  port :mas1_0_ts_latch_scin => [:mas1_0_ts_latch, :scin]
  port :mas1_0_ts_d => [:mas1_0_ts_latch, :din]
  port [:mas1_0_ts_latch, :scout] => :mas1_0_ts_latch_scout
  port [:mas1_0_ts_latch, :dout] => :mas1_0_ts_q

  instance :mas1_0_tsize_latch, TriRlmregP14
  port :vdd => [:mas1_0_tsize_latch, :vd]
  port :gnd => [:mas1_0_tsize_latch, :gd]
  port :clk => [:mas1_0_tsize_latch, :clk]
  port :rst => [:mas1_0_tsize_latch, :rst]
  port :mas1_0_tsize_latch_act => [:mas1_0_tsize_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_0_tsize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_0_tsize_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_0_tsize_latch, :d_mode]
  port :pc_sg_0 => [:mas1_0_tsize_latch, :sg]
  port :mas1_0_tsize_latch_delay_lclkr => [:mas1_0_tsize_latch, :delay_lclkr]
  port :mas1_0_tsize_latch_mpw1_b => [:mas1_0_tsize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_0_tsize_latch, :mpw2_b]
  port :mas1_0_tsize_latch_scin => [:mas1_0_tsize_latch, :scin]
  port :mas1_0_tsize_d => [:mas1_0_tsize_latch, :din]
  port [:mas1_0_tsize_latch, :scout] => :mas1_0_tsize_latch_scout
  port [:mas1_0_tsize_latch, :dout] => :mas1_0_tsize_latch_dout

  instance :mas2_0_epn_latch, TriRlmregP56
  port :vdd => [:mas2_0_epn_latch, :vd]
  port :gnd => [:mas2_0_epn_latch, :gd]
  port :clk => [:mas2_0_epn_latch, :clk]
  port :rst => [:mas2_0_epn_latch, :rst]
  port :mas2_0_epn_latch_act => [:mas2_0_epn_latch, :act]
  port :pc_func_slp_sl_force => [:mas2_0_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas2_0_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas2_0_epn_latch, :d_mode]
  port :pc_sg_0 => [:mas2_0_epn_latch, :sg]
  port :mas2_0_epn_latch_delay_lclkr => [:mas2_0_epn_latch, :delay_lclkr]
  port :mas2_0_epn_latch_mpw1_b => [:mas2_0_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas2_0_epn_latch, :mpw2_b]
  port :mas2_0_epn_latch_scin => [:mas2_0_epn_latch, :scin]
  port :mas2_0_epn_d => [:mas2_0_epn_latch, :din]
  port [:mas2_0_epn_latch, :scout] => :mas2_0_epn_latch_scout
  port [:mas2_0_epn_latch, :dout] => :mas2_0_epn_latch_dout

  instance :mas2_0_wimge_latch, TriRlmregP19
  port :vdd => [:mas2_0_wimge_latch, :vd]
  port :gnd => [:mas2_0_wimge_latch, :gd]
  port :clk => [:mas2_0_wimge_latch, :clk]
  port :rst => [:mas2_0_wimge_latch, :rst]
  port :mas2_0_wimge_latch_act => [:mas2_0_wimge_latch, :act]
  port :pc_func_slp_sl_force => [:mas2_0_wimge_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas2_0_wimge_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas2_0_wimge_latch, :d_mode]
  port :pc_sg_0 => [:mas2_0_wimge_latch, :sg]
  port :mas2_0_wimge_latch_delay_lclkr => [:mas2_0_wimge_latch, :delay_lclkr]
  port :mas2_0_wimge_latch_mpw1_b => [:mas2_0_wimge_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas2_0_wimge_latch, :mpw2_b]
  port :mas2_0_wimge_latch_scin => [:mas2_0_wimge_latch, :scin]
  port :mas2_0_wimge_d => [:mas2_0_wimge_latch, :din]
  port [:mas2_0_wimge_latch, :scout] => :mas2_0_wimge_latch_scout
  port [:mas2_0_wimge_latch, :dout] => :mas2_0_wimge_latch_dout

  instance :mas3_0_rpnl_latch, TriRlmregP67
  port :vdd => [:mas3_0_rpnl_latch, :vd]
  port :gnd => [:mas3_0_rpnl_latch, :gd]
  port :clk => [:mas3_0_rpnl_latch, :clk]
  port :rst => [:mas3_0_rpnl_latch, :rst]
  port :mas3_0_rpnl_latch_act => [:mas3_0_rpnl_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_0_rpnl_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_0_rpnl_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_0_rpnl_latch, :d_mode]
  port :pc_sg_0 => [:mas3_0_rpnl_latch, :sg]
  port :mas3_0_rpnl_latch_delay_lclkr => [:mas3_0_rpnl_latch, :delay_lclkr]
  port :mas3_0_rpnl_latch_mpw1_b => [:mas3_0_rpnl_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_0_rpnl_latch, :mpw2_b]
  port :mas3_0_rpnl_latch_scin => [:mas3_0_rpnl_latch, :scin]
  port :mas3_0_rpnl_d => [:mas3_0_rpnl_latch, :din]
  port [:mas3_0_rpnl_latch, :scout] => :mas3_0_rpnl_latch_scout
  port [:mas3_0_rpnl_latch, :dout] => :mas3_0_rpnl_latch_dout

  instance :mas3_0_ubits_latch, TriRlmregP14
  port :vdd => [:mas3_0_ubits_latch, :vd]
  port :gnd => [:mas3_0_ubits_latch, :gd]
  port :clk => [:mas3_0_ubits_latch, :clk]
  port :rst => [:mas3_0_ubits_latch, :rst]
  port :mas3_0_ubits_latch_act => [:mas3_0_ubits_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_0_ubits_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_0_ubits_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_0_ubits_latch, :d_mode]
  port :pc_sg_0 => [:mas3_0_ubits_latch, :sg]
  port :mas3_0_ubits_latch_delay_lclkr => [:mas3_0_ubits_latch, :delay_lclkr]
  port :mas3_0_ubits_latch_mpw1_b => [:mas3_0_ubits_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_0_ubits_latch, :mpw2_b]
  port :mas3_0_ubits_latch_scin => [:mas3_0_ubits_latch, :scin]
  port :mas3_0_ubits_d => [:mas3_0_ubits_latch, :din]
  port [:mas3_0_ubits_latch, :scout] => :mas3_0_ubits_latch_scout
  port [:mas3_0_ubits_latch, :dout] => :mas3_0_ubits_latch_dout

  instance :mas3_0_usxwr_latch, TriRlmregP3
  port :vdd => [:mas3_0_usxwr_latch, :vd]
  port :gnd => [:mas3_0_usxwr_latch, :gd]
  port :clk => [:mas3_0_usxwr_latch, :clk]
  port :rst => [:mas3_0_usxwr_latch, :rst]
  port :mas3_0_usxwr_latch_act => [:mas3_0_usxwr_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_0_usxwr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_0_usxwr_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_0_usxwr_latch, :d_mode]
  port :pc_sg_0 => [:mas3_0_usxwr_latch, :sg]
  port :mas3_0_usxwr_latch_delay_lclkr => [:mas3_0_usxwr_latch, :delay_lclkr]
  port :mas3_0_usxwr_latch_mpw1_b => [:mas3_0_usxwr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_0_usxwr_latch, :mpw2_b]
  port :mas3_0_usxwr_latch_scin => [:mas3_0_usxwr_latch, :scin]
  port :mas3_0_usxwr_d => [:mas3_0_usxwr_latch, :din]
  port [:mas3_0_usxwr_latch, :scout] => :mas3_0_usxwr_latch_scout
  port [:mas3_0_usxwr_latch, :dout] => :mas3_0_usxwr_latch_dout

  instance :mas4_0_indd_latch, TriRlmlatchP
  port :vdd => [:mas4_0_indd_latch, :vd]
  port :gnd => [:mas4_0_indd_latch, :gd]
  port :clk => [:mas4_0_indd_latch, :clk]
  port :rst => [:mas4_0_indd_latch, :rst]
  port :mas4_0_indd_latch_act => [:mas4_0_indd_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_0_indd_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_0_indd_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_0_indd_latch, :d_mode]
  port :pc_sg_0 => [:mas4_0_indd_latch, :sg]
  port :mas4_0_indd_latch_delay_lclkr => [:mas4_0_indd_latch, :delay_lclkr]
  port :mas4_0_indd_latch_mpw1_b => [:mas4_0_indd_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_0_indd_latch, :mpw2_b]
  port :mas4_0_indd_latch_scin => [:mas4_0_indd_latch, :scin]
  port :mas4_0_indd_d => [:mas4_0_indd_latch, :din]
  port [:mas4_0_indd_latch, :scout] => :mas4_0_indd_latch_scout
  port [:mas4_0_indd_latch, :dout] => :mas4_0_indd_q

  instance :mas4_0_tsized_latch, TriRlmregP68
  port :vdd => [:mas4_0_tsized_latch, :vd]
  port :gnd => [:mas4_0_tsized_latch, :gd]
  port :clk => [:mas4_0_tsized_latch, :clk]
  port :rst => [:mas4_0_tsized_latch, :rst]
  port :mas4_0_tsized_latch_act => [:mas4_0_tsized_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_0_tsized_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_0_tsized_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_0_tsized_latch, :d_mode]
  port :pc_sg_0 => [:mas4_0_tsized_latch, :sg]
  port :mas4_0_tsized_latch_delay_lclkr => [:mas4_0_tsized_latch, :delay_lclkr]
  port :mas4_0_tsized_latch_mpw1_b => [:mas4_0_tsized_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_0_tsized_latch, :mpw2_b]
  port :mas4_0_tsized_latch_scin => [:mas4_0_tsized_latch, :scin]
  port :mas4_0_tsized_d => [:mas4_0_tsized_latch, :din]
  port [:mas4_0_tsized_latch, :scout] => :mas4_0_tsized_latch_scout
  port [:mas4_0_tsized_latch, :dout] => :mas4_0_tsized_latch_dout

  instance :mas4_0_wimged_latch, TriRlmregP19
  port :vdd => [:mas4_0_wimged_latch, :vd]
  port :gnd => [:mas4_0_wimged_latch, :gd]
  port :clk => [:mas4_0_wimged_latch, :clk]
  port :rst => [:mas4_0_wimged_latch, :rst]
  port :mas4_0_wimged_latch_act => [:mas4_0_wimged_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_0_wimged_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_0_wimged_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_0_wimged_latch, :d_mode]
  port :pc_sg_0 => [:mas4_0_wimged_latch, :sg]
  port :mas4_0_wimged_latch_delay_lclkr => [:mas4_0_wimged_latch, :delay_lclkr]
  port :mas4_0_wimged_latch_mpw1_b => [:mas4_0_wimged_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_0_wimged_latch, :mpw2_b]
  port :mas4_0_wimged_latch_scin => [:mas4_0_wimged_latch, :scin]
  port :mas4_0_wimged_d => [:mas4_0_wimged_latch, :din]
  port [:mas4_0_wimged_latch, :scout] => :mas4_0_wimged_latch_scout
  port [:mas4_0_wimged_latch, :dout] => :mas4_0_wimged_latch_dout

  instance :mas5_0_sgs_latch, TriRlmlatchP
  port :vdd => [:mas5_0_sgs_latch, :vd]
  port :gnd => [:mas5_0_sgs_latch, :gd]
  port :clk => [:mas5_0_sgs_latch, :clk]
  port :rst => [:mas5_0_sgs_latch, :rst]
  port :mas5_0_sgs_latch_act => [:mas5_0_sgs_latch, :act]
  port :pc_func_slp_sl_force => [:mas5_0_sgs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas5_0_sgs_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas5_0_sgs_latch, :d_mode]
  port :pc_sg_0 => [:mas5_0_sgs_latch, :sg]
  port :mas5_0_sgs_latch_delay_lclkr => [:mas5_0_sgs_latch, :delay_lclkr]
  port :mas5_0_sgs_latch_mpw1_b => [:mas5_0_sgs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas5_0_sgs_latch, :mpw2_b]
  port :mas5_0_sgs_latch_scin => [:mas5_0_sgs_latch, :scin]
  port :mas5_0_sgs_d => [:mas5_0_sgs_latch, :din]
  port [:mas5_0_sgs_latch, :scout] => :mas5_0_sgs_latch_scout
  port [:mas5_0_sgs_latch, :dout] => :mas5_0_sgs_q

  instance :mas5_0_slpid_latch, TriRlmregP16
  port :vdd => [:mas5_0_slpid_latch, :vd]
  port :gnd => [:mas5_0_slpid_latch, :gd]
  port :clk => [:mas5_0_slpid_latch, :clk]
  port :rst => [:mas5_0_slpid_latch, :rst]
  port :mas5_0_slpid_latch_act => [:mas5_0_slpid_latch, :act]
  port :pc_func_slp_sl_force => [:mas5_0_slpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas5_0_slpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas5_0_slpid_latch, :d_mode]
  port :pc_sg_0 => [:mas5_0_slpid_latch, :sg]
  port :mas5_0_slpid_latch_delay_lclkr => [:mas5_0_slpid_latch, :delay_lclkr]
  port :mas5_0_slpid_latch_mpw1_b => [:mas5_0_slpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas5_0_slpid_latch, :mpw2_b]
  port :mas5_0_slpid_latch_scin => [:mas5_0_slpid_latch, :scin]
  port :mas5_0_slpid_d => [:mas5_0_slpid_latch, :din]
  port [:mas5_0_slpid_latch, :scout] => :mas5_0_slpid_latch_scout
  port [:mas5_0_slpid_latch, :dout] => :mas5_0_slpid_latch_dout

  instance :mas6_0_spid_latch, TriRlmregP54
  port :vdd => [:mas6_0_spid_latch, :vd]
  port :gnd => [:mas6_0_spid_latch, :gd]
  port :clk => [:mas6_0_spid_latch, :clk]
  port :rst => [:mas6_0_spid_latch, :rst]
  port :mas6_0_spid_latch_act => [:mas6_0_spid_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_0_spid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_0_spid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_0_spid_latch, :d_mode]
  port :pc_sg_0 => [:mas6_0_spid_latch, :sg]
  port :mas6_0_spid_latch_delay_lclkr => [:mas6_0_spid_latch, :delay_lclkr]
  port :mas6_0_spid_latch_mpw1_b => [:mas6_0_spid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_0_spid_latch, :mpw2_b]
  port :mas6_0_spid_latch_scin => [:mas6_0_spid_latch, :scin]
  port :mas6_0_spid_d => [:mas6_0_spid_latch, :din]
  port [:mas6_0_spid_latch, :scout] => :mas6_0_spid_latch_scout
  port [:mas6_0_spid_latch, :dout] => :mas6_0_spid_latch_dout

  instance :mas6_0_isize_latch, TriRlmregP14
  port :vdd => [:mas6_0_isize_latch, :vd]
  port :gnd => [:mas6_0_isize_latch, :gd]
  port :clk => [:mas6_0_isize_latch, :clk]
  port :rst => [:mas6_0_isize_latch, :rst]
  port :mas6_0_isize_latch_act => [:mas6_0_isize_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_0_isize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_0_isize_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_0_isize_latch, :d_mode]
  port :pc_sg_0 => [:mas6_0_isize_latch, :sg]
  port :mas6_0_isize_latch_delay_lclkr => [:mas6_0_isize_latch, :delay_lclkr]
  port :mas6_0_isize_latch_mpw1_b => [:mas6_0_isize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_0_isize_latch, :mpw2_b]
  port :mas6_0_isize_latch_scin => [:mas6_0_isize_latch, :scin]
  port :mas6_0_isize_d => [:mas6_0_isize_latch, :din]
  port [:mas6_0_isize_latch, :scout] => :mas6_0_isize_latch_scout
  port [:mas6_0_isize_latch, :dout] => :mas6_0_isize_latch_dout

  instance :mas6_0_sind_latch, TriRlmlatchP
  port :vdd => [:mas6_0_sind_latch, :vd]
  port :gnd => [:mas6_0_sind_latch, :gd]
  port :clk => [:mas6_0_sind_latch, :clk]
  port :rst => [:mas6_0_sind_latch, :rst]
  port :mas6_0_sind_latch_act => [:mas6_0_sind_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_0_sind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_0_sind_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_0_sind_latch, :d_mode]
  port :pc_sg_0 => [:mas6_0_sind_latch, :sg]
  port :mas6_0_sind_latch_delay_lclkr => [:mas6_0_sind_latch, :delay_lclkr]
  port :mas6_0_sind_latch_mpw1_b => [:mas6_0_sind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_0_sind_latch, :mpw2_b]
  port :mas6_0_sind_latch_scin => [:mas6_0_sind_latch, :scin]
  port :mas6_0_sind_d => [:mas6_0_sind_latch, :din]
  port [:mas6_0_sind_latch, :scout] => :mas6_0_sind_latch_scout
  port [:mas6_0_sind_latch, :dout] => :mas6_0_sind_q

  instance :mas6_0_sas_latch, TriRlmlatchP
  port :vdd => [:mas6_0_sas_latch, :vd]
  port :gnd => [:mas6_0_sas_latch, :gd]
  port :clk => [:mas6_0_sas_latch, :clk]
  port :rst => [:mas6_0_sas_latch, :rst]
  port :mas6_0_sas_latch_act => [:mas6_0_sas_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_0_sas_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_0_sas_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_0_sas_latch, :d_mode]
  port :pc_sg_0 => [:mas6_0_sas_latch, :sg]
  port :mas6_0_sas_latch_delay_lclkr => [:mas6_0_sas_latch, :delay_lclkr]
  port :mas6_0_sas_latch_mpw1_b => [:mas6_0_sas_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_0_sas_latch, :mpw2_b]
  port :mas6_0_sas_latch_scin => [:mas6_0_sas_latch, :scin]
  port :mas6_0_sas_d => [:mas6_0_sas_latch, :din]
  port [:mas6_0_sas_latch, :scout] => :mas6_0_sas_latch_scout
  port [:mas6_0_sas_latch, :dout] => :mas6_0_sas_q

  instance :mas7_0_rpnu_latch, TriRlmregP15
  port :vdd => [:mas7_0_rpnu_latch, :vd]
  port :gnd => [:mas7_0_rpnu_latch, :gd]
  port :clk => [:mas7_0_rpnu_latch, :clk]
  port :rst => [:mas7_0_rpnu_latch, :rst]
  port :mas7_0_rpnu_latch_act => [:mas7_0_rpnu_latch, :act]
  port :pc_func_slp_sl_force => [:mas7_0_rpnu_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas7_0_rpnu_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas7_0_rpnu_latch, :d_mode]
  port :pc_sg_0 => [:mas7_0_rpnu_latch, :sg]
  port :mas7_0_rpnu_latch_delay_lclkr => [:mas7_0_rpnu_latch, :delay_lclkr]
  port :mas7_0_rpnu_latch_mpw1_b => [:mas7_0_rpnu_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas7_0_rpnu_latch, :mpw2_b]
  port :mas7_0_rpnu_latch_scin => [:mas7_0_rpnu_latch, :scin]
  port :mas7_0_rpnu_d => [:mas7_0_rpnu_latch, :din]
  port [:mas7_0_rpnu_latch, :scout] => :mas7_0_rpnu_latch_scout
  port [:mas7_0_rpnu_latch, :dout] => :mas7_0_rpnu_latch_dout

  instance :mas8_0_tgs_latch, TriRlmlatchP
  port :vdd => [:mas8_0_tgs_latch, :vd]
  port :gnd => [:mas8_0_tgs_latch, :gd]
  port :clk => [:mas8_0_tgs_latch, :clk]
  port :rst => [:mas8_0_tgs_latch, :rst]
  port :mas8_0_tgs_latch_act => [:mas8_0_tgs_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_0_tgs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_0_tgs_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_0_tgs_latch, :d_mode]
  port :pc_sg_0 => [:mas8_0_tgs_latch, :sg]
  port :mas8_0_tgs_latch_delay_lclkr => [:mas8_0_tgs_latch, :delay_lclkr]
  port :mas8_0_tgs_latch_mpw1_b => [:mas8_0_tgs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_0_tgs_latch, :mpw2_b]
  port :mas8_0_tgs_latch_scin => [:mas8_0_tgs_latch, :scin]
  port :mas8_0_tgs_d => [:mas8_0_tgs_latch, :din]
  port [:mas8_0_tgs_latch, :scout] => :mas8_0_tgs_latch_scout
  port [:mas8_0_tgs_latch, :dout] => :mas8_0_tgs_q

  instance :mas8_0_vf_latch, TriRlmlatchP
  port :vdd => [:mas8_0_vf_latch, :vd]
  port :gnd => [:mas8_0_vf_latch, :gd]
  port :clk => [:mas8_0_vf_latch, :clk]
  port :rst => [:mas8_0_vf_latch, :rst]
  port :mas8_0_vf_latch_act => [:mas8_0_vf_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_0_vf_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_0_vf_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_0_vf_latch, :d_mode]
  port :pc_sg_0 => [:mas8_0_vf_latch, :sg]
  port :mas8_0_vf_latch_delay_lclkr => [:mas8_0_vf_latch, :delay_lclkr]
  port :mas8_0_vf_latch_mpw1_b => [:mas8_0_vf_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_0_vf_latch, :mpw2_b]
  port :mas8_0_vf_latch_scin => [:mas8_0_vf_latch, :scin]
  port :mas8_0_vf_d => [:mas8_0_vf_latch, :din]
  port [:mas8_0_vf_latch, :scout] => :mas8_0_vf_latch_scout
  port [:mas8_0_vf_latch, :dout] => :mas8_0_vf_q

  instance :mas8_0_tlpid_latch, TriRlmregP16
  port :vdd => [:mas8_0_tlpid_latch, :vd]
  port :gnd => [:mas8_0_tlpid_latch, :gd]
  port :clk => [:mas8_0_tlpid_latch, :clk]
  port :rst => [:mas8_0_tlpid_latch, :rst]
  port :mas8_0_tlpid_latch_act => [:mas8_0_tlpid_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_0_tlpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_0_tlpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_0_tlpid_latch, :d_mode]
  port :pc_sg_0 => [:mas8_0_tlpid_latch, :sg]
  port :mas8_0_tlpid_latch_delay_lclkr => [:mas8_0_tlpid_latch, :delay_lclkr]
  port :mas8_0_tlpid_latch_mpw1_b => [:mas8_0_tlpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_0_tlpid_latch, :mpw2_b]
  port :mas8_0_tlpid_latch_scin => [:mas8_0_tlpid_latch, :scin]
  port :mas8_0_tlpid_d => [:mas8_0_tlpid_latch, :din]
  port [:mas8_0_tlpid_latch, :scout] => :mas8_0_tlpid_latch_scout
  port [:mas8_0_tlpid_latch, :dout] => :mas8_0_tlpid_latch_dout

  instance :mas0_1_atsel_latch, TriRlmlatchP
  port :vdd => [:mas0_1_atsel_latch, :vd]
  port :gnd => [:mas0_1_atsel_latch, :gd]
  port :clk => [:mas0_1_atsel_latch, :clk]
  port :rst => [:mas0_1_atsel_latch, :rst]
  port :mas0_1_atsel_latch_act => [:mas0_1_atsel_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_1_atsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_1_atsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_1_atsel_latch, :d_mode]
  port :pc_sg_0 => [:mas0_1_atsel_latch, :sg]
  port :mas0_1_atsel_latch_delay_lclkr => [:mas0_1_atsel_latch, :delay_lclkr]
  port :mas0_1_atsel_latch_mpw1_b => [:mas0_1_atsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_1_atsel_latch, :mpw2_b]
  port :mas0_1_atsel_latch_scin => [:mas0_1_atsel_latch, :scin]
  port :mas0_1_atsel_d => [:mas0_1_atsel_latch, :din]
  port [:mas0_1_atsel_latch, :scout] => :mas0_1_atsel_latch_scout
  port [:mas0_1_atsel_latch, :dout] => :mas0_1_atsel_q

  instance :mas0_1_esel_latch, TriRlmregP22
  port :vdd => [:mas0_1_esel_latch, :vd]
  port :gnd => [:mas0_1_esel_latch, :gd]
  port :clk => [:mas0_1_esel_latch, :clk]
  port :rst => [:mas0_1_esel_latch, :rst]
  port :mas0_1_esel_latch_act => [:mas0_1_esel_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_1_esel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_1_esel_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_1_esel_latch, :d_mode]
  port :pc_sg_0 => [:mas0_1_esel_latch, :sg]
  port :mas0_1_esel_latch_delay_lclkr => [:mas0_1_esel_latch, :delay_lclkr]
  port :mas0_1_esel_latch_mpw1_b => [:mas0_1_esel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_1_esel_latch, :mpw2_b]
  port :mas0_1_esel_latch_scin => [:mas0_1_esel_latch, :scin]
  port :mas0_1_esel_d => [:mas0_1_esel_latch, :din]
  port [:mas0_1_esel_latch, :scout] => :mas0_1_esel_latch_scout
  port [:mas0_1_esel_latch, :dout] => :mas0_1_esel_latch_dout

  instance :mas0_1_hes_latch, TriRlmlatchP
  port :vdd => [:mas0_1_hes_latch, :vd]
  port :gnd => [:mas0_1_hes_latch, :gd]
  port :clk => [:mas0_1_hes_latch, :clk]
  port :rst => [:mas0_1_hes_latch, :rst]
  port :mas0_1_hes_latch_act => [:mas0_1_hes_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_1_hes_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_1_hes_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_1_hes_latch, :d_mode]
  port :pc_sg_0 => [:mas0_1_hes_latch, :sg]
  port :mas0_1_hes_latch_delay_lclkr => [:mas0_1_hes_latch, :delay_lclkr]
  port :mas0_1_hes_latch_mpw1_b => [:mas0_1_hes_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_1_hes_latch, :mpw2_b]
  port :mas0_1_hes_latch_scin => [:mas0_1_hes_latch, :scin]
  port :mas0_1_hes_d => [:mas0_1_hes_latch, :din]
  port [:mas0_1_hes_latch, :scout] => :mas0_1_hes_latch_scout
  port [:mas0_1_hes_latch, :dout] => :mas0_1_hes_q

  instance :mas0_1_wq_latch, TriRlmregP13
  port :vdd => [:mas0_1_wq_latch, :vd]
  port :gnd => [:mas0_1_wq_latch, :gd]
  port :clk => [:mas0_1_wq_latch, :clk]
  port :rst => [:mas0_1_wq_latch, :rst]
  port :mas0_1_wq_latch_act => [:mas0_1_wq_latch, :act]
  port :pc_func_slp_sl_force => [:mas0_1_wq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas0_1_wq_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas0_1_wq_latch, :d_mode]
  port :pc_sg_0 => [:mas0_1_wq_latch, :sg]
  port :mas0_1_wq_latch_delay_lclkr => [:mas0_1_wq_latch, :delay_lclkr]
  port :mas0_1_wq_latch_mpw1_b => [:mas0_1_wq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas0_1_wq_latch, :mpw2_b]
  port :mas0_1_wq_latch_scin => [:mas0_1_wq_latch, :scin]
  port :mas0_1_wq_d => [:mas0_1_wq_latch, :din]
  port [:mas0_1_wq_latch, :scout] => :mas0_1_wq_latch_scout
  port [:mas0_1_wq_latch, :dout] => :mas0_1_wq_latch_dout

  instance :mas1_1_v_latch, TriRlmlatchP
  port :vdd => [:mas1_1_v_latch, :vd]
  port :gnd => [:mas1_1_v_latch, :gd]
  port :clk => [:mas1_1_v_latch, :clk]
  port :rst => [:mas1_1_v_latch, :rst]
  port :mas1_1_v_latch_act => [:mas1_1_v_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_v_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_v_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_v_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_v_latch, :sg]
  port :mas1_1_v_latch_delay_lclkr => [:mas1_1_v_latch, :delay_lclkr]
  port :mas1_1_v_latch_mpw1_b => [:mas1_1_v_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_v_latch, :mpw2_b]
  port :mas1_1_v_latch_scin => [:mas1_1_v_latch, :scin]
  port :mas1_1_v_d => [:mas1_1_v_latch, :din]
  port [:mas1_1_v_latch, :scout] => :mas1_1_v_latch_scout
  port [:mas1_1_v_latch, :dout] => :mas1_1_v_q

  instance :mas1_1_iprot_latch, TriRlmlatchP
  port :vdd => [:mas1_1_iprot_latch, :vd]
  port :gnd => [:mas1_1_iprot_latch, :gd]
  port :clk => [:mas1_1_iprot_latch, :clk]
  port :rst => [:mas1_1_iprot_latch, :rst]
  port :mas1_1_iprot_latch_act => [:mas1_1_iprot_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_iprot_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_iprot_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_iprot_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_iprot_latch, :sg]
  port :mas1_1_iprot_latch_delay_lclkr => [:mas1_1_iprot_latch, :delay_lclkr]
  port :mas1_1_iprot_latch_mpw1_b => [:mas1_1_iprot_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_iprot_latch, :mpw2_b]
  port :mas1_1_iprot_latch_scin => [:mas1_1_iprot_latch, :scin]
  port :mas1_1_iprot_d => [:mas1_1_iprot_latch, :din]
  port [:mas1_1_iprot_latch, :scout] => :mas1_1_iprot_latch_scout
  port [:mas1_1_iprot_latch, :dout] => :mas1_1_iprot_q

  instance :mas1_1_tid_latch, TriRlmregP54
  port :vdd => [:mas1_1_tid_latch, :vd]
  port :gnd => [:mas1_1_tid_latch, :gd]
  port :clk => [:mas1_1_tid_latch, :clk]
  port :rst => [:mas1_1_tid_latch, :rst]
  port :mas1_1_tid_latch_act => [:mas1_1_tid_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_tid_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_tid_latch, :sg]
  port :mas1_1_tid_latch_delay_lclkr => [:mas1_1_tid_latch, :delay_lclkr]
  port :mas1_1_tid_latch_mpw1_b => [:mas1_1_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_tid_latch, :mpw2_b]
  port :mas1_1_tid_latch_scin => [:mas1_1_tid_latch, :scin]
  port :mas1_1_tid_d => [:mas1_1_tid_latch, :din]
  port [:mas1_1_tid_latch, :scout] => :mas1_1_tid_latch_scout
  port [:mas1_1_tid_latch, :dout] => :mas1_1_tid_latch_dout

  instance :mas1_1_ind_latch, TriRlmlatchP
  port :vdd => [:mas1_1_ind_latch, :vd]
  port :gnd => [:mas1_1_ind_latch, :gd]
  port :clk => [:mas1_1_ind_latch, :clk]
  port :rst => [:mas1_1_ind_latch, :rst]
  port :mas1_1_ind_latch_act => [:mas1_1_ind_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_ind_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_ind_latch, :sg]
  port :mas1_1_ind_latch_delay_lclkr => [:mas1_1_ind_latch, :delay_lclkr]
  port :mas1_1_ind_latch_mpw1_b => [:mas1_1_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_ind_latch, :mpw2_b]
  port :mas1_1_ind_latch_scin => [:mas1_1_ind_latch, :scin]
  port :mas1_1_ind_d => [:mas1_1_ind_latch, :din]
  port [:mas1_1_ind_latch, :scout] => :mas1_1_ind_latch_scout
  port [:mas1_1_ind_latch, :dout] => :mas1_1_ind_q

  instance :mas1_1_ts_latch, TriRlmlatchP
  port :vdd => [:mas1_1_ts_latch, :vd]
  port :gnd => [:mas1_1_ts_latch, :gd]
  port :clk => [:mas1_1_ts_latch, :clk]
  port :rst => [:mas1_1_ts_latch, :rst]
  port :mas1_1_ts_latch_act => [:mas1_1_ts_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_ts_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_ts_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_ts_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_ts_latch, :sg]
  port :mas1_1_ts_latch_delay_lclkr => [:mas1_1_ts_latch, :delay_lclkr]
  port :mas1_1_ts_latch_mpw1_b => [:mas1_1_ts_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_ts_latch, :mpw2_b]
  port :mas1_1_ts_latch_scin => [:mas1_1_ts_latch, :scin]
  port :mas1_1_ts_d => [:mas1_1_ts_latch, :din]
  port [:mas1_1_ts_latch, :scout] => :mas1_1_ts_latch_scout
  port [:mas1_1_ts_latch, :dout] => :mas1_1_ts_q

  instance :mas1_1_tsize_latch, TriRlmregP14
  port :vdd => [:mas1_1_tsize_latch, :vd]
  port :gnd => [:mas1_1_tsize_latch, :gd]
  port :clk => [:mas1_1_tsize_latch, :clk]
  port :rst => [:mas1_1_tsize_latch, :rst]
  port :mas1_1_tsize_latch_act => [:mas1_1_tsize_latch, :act]
  port :pc_func_slp_sl_force => [:mas1_1_tsize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas1_1_tsize_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas1_1_tsize_latch, :d_mode]
  port :pc_sg_0 => [:mas1_1_tsize_latch, :sg]
  port :mas1_1_tsize_latch_delay_lclkr => [:mas1_1_tsize_latch, :delay_lclkr]
  port :mas1_1_tsize_latch_mpw1_b => [:mas1_1_tsize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas1_1_tsize_latch, :mpw2_b]
  port :mas1_1_tsize_latch_scin => [:mas1_1_tsize_latch, :scin]
  port :mas1_1_tsize_d => [:mas1_1_tsize_latch, :din]
  port [:mas1_1_tsize_latch, :scout] => :mas1_1_tsize_latch_scout
  port [:mas1_1_tsize_latch, :dout] => :mas1_1_tsize_latch_dout

  instance :mas2_1_epn_latch, TriRlmregP56
  port :vdd => [:mas2_1_epn_latch, :vd]
  port :gnd => [:mas2_1_epn_latch, :gd]
  port :clk => [:mas2_1_epn_latch, :clk]
  port :rst => [:mas2_1_epn_latch, :rst]
  port :mas2_1_epn_latch_act => [:mas2_1_epn_latch, :act]
  port :pc_func_slp_sl_force => [:mas2_1_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas2_1_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas2_1_epn_latch, :d_mode]
  port :pc_sg_0 => [:mas2_1_epn_latch, :sg]
  port :mas2_1_epn_latch_delay_lclkr => [:mas2_1_epn_latch, :delay_lclkr]
  port :mas2_1_epn_latch_mpw1_b => [:mas2_1_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas2_1_epn_latch, :mpw2_b]
  port :mas2_1_epn_latch_scin => [:mas2_1_epn_latch, :scin]
  port :mas2_1_epn_d => [:mas2_1_epn_latch, :din]
  port [:mas2_1_epn_latch, :scout] => :mas2_1_epn_latch_scout
  port [:mas2_1_epn_latch, :dout] => :mas2_1_epn_latch_dout

  instance :mas2_1_wimge_latch, TriRlmregP19
  port :vdd => [:mas2_1_wimge_latch, :vd]
  port :gnd => [:mas2_1_wimge_latch, :gd]
  port :clk => [:mas2_1_wimge_latch, :clk]
  port :rst => [:mas2_1_wimge_latch, :rst]
  port :mas2_1_wimge_latch_act => [:mas2_1_wimge_latch, :act]
  port :pc_func_slp_sl_force => [:mas2_1_wimge_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas2_1_wimge_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas2_1_wimge_latch, :d_mode]
  port :pc_sg_0 => [:mas2_1_wimge_latch, :sg]
  port :mas2_1_wimge_latch_delay_lclkr => [:mas2_1_wimge_latch, :delay_lclkr]
  port :mas2_1_wimge_latch_mpw1_b => [:mas2_1_wimge_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas2_1_wimge_latch, :mpw2_b]
  port :mas2_1_wimge_latch_scin => [:mas2_1_wimge_latch, :scin]
  port :mas2_1_wimge_d => [:mas2_1_wimge_latch, :din]
  port [:mas2_1_wimge_latch, :scout] => :mas2_1_wimge_latch_scout
  port [:mas2_1_wimge_latch, :dout] => :mas2_1_wimge_latch_dout

  instance :mas3_1_rpnl_latch, TriRlmregP67
  port :vdd => [:mas3_1_rpnl_latch, :vd]
  port :gnd => [:mas3_1_rpnl_latch, :gd]
  port :clk => [:mas3_1_rpnl_latch, :clk]
  port :rst => [:mas3_1_rpnl_latch, :rst]
  port :mas3_1_rpnl_latch_act => [:mas3_1_rpnl_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_1_rpnl_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_1_rpnl_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_1_rpnl_latch, :d_mode]
  port :pc_sg_0 => [:mas3_1_rpnl_latch, :sg]
  port :mas3_1_rpnl_latch_delay_lclkr => [:mas3_1_rpnl_latch, :delay_lclkr]
  port :mas3_1_rpnl_latch_mpw1_b => [:mas3_1_rpnl_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_1_rpnl_latch, :mpw2_b]
  port :mas3_1_rpnl_latch_scin => [:mas3_1_rpnl_latch, :scin]
  port :mas3_1_rpnl_d => [:mas3_1_rpnl_latch, :din]
  port [:mas3_1_rpnl_latch, :scout] => :mas3_1_rpnl_latch_scout
  port [:mas3_1_rpnl_latch, :dout] => :mas3_1_rpnl_latch_dout

  instance :mas3_1_ubits_latch, TriRlmregP14
  port :vdd => [:mas3_1_ubits_latch, :vd]
  port :gnd => [:mas3_1_ubits_latch, :gd]
  port :clk => [:mas3_1_ubits_latch, :clk]
  port :rst => [:mas3_1_ubits_latch, :rst]
  port :mas3_1_ubits_latch_act => [:mas3_1_ubits_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_1_ubits_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_1_ubits_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_1_ubits_latch, :d_mode]
  port :pc_sg_0 => [:mas3_1_ubits_latch, :sg]
  port :mas3_1_ubits_latch_delay_lclkr => [:mas3_1_ubits_latch, :delay_lclkr]
  port :mas3_1_ubits_latch_mpw1_b => [:mas3_1_ubits_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_1_ubits_latch, :mpw2_b]
  port :mas3_1_ubits_latch_scin => [:mas3_1_ubits_latch, :scin]
  port :mas3_1_ubits_d => [:mas3_1_ubits_latch, :din]
  port [:mas3_1_ubits_latch, :scout] => :mas3_1_ubits_latch_scout
  port [:mas3_1_ubits_latch, :dout] => :mas3_1_ubits_latch_dout

  instance :mas3_1_usxwr_latch, TriRlmregP3
  port :vdd => [:mas3_1_usxwr_latch, :vd]
  port :gnd => [:mas3_1_usxwr_latch, :gd]
  port :clk => [:mas3_1_usxwr_latch, :clk]
  port :rst => [:mas3_1_usxwr_latch, :rst]
  port :mas3_1_usxwr_latch_act => [:mas3_1_usxwr_latch, :act]
  port :pc_func_slp_sl_force => [:mas3_1_usxwr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas3_1_usxwr_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas3_1_usxwr_latch, :d_mode]
  port :pc_sg_0 => [:mas3_1_usxwr_latch, :sg]
  port :mas3_1_usxwr_latch_delay_lclkr => [:mas3_1_usxwr_latch, :delay_lclkr]
  port :mas3_1_usxwr_latch_mpw1_b => [:mas3_1_usxwr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas3_1_usxwr_latch, :mpw2_b]
  port :mas3_1_usxwr_latch_scin => [:mas3_1_usxwr_latch, :scin]
  port :mas3_1_usxwr_d => [:mas3_1_usxwr_latch, :din]
  port [:mas3_1_usxwr_latch, :scout] => :mas3_1_usxwr_latch_scout
  port [:mas3_1_usxwr_latch, :dout] => :mas3_1_usxwr_latch_dout

  instance :mas4_1_indd_latch, TriRlmlatchP
  port :vdd => [:mas4_1_indd_latch, :vd]
  port :gnd => [:mas4_1_indd_latch, :gd]
  port :clk => [:mas4_1_indd_latch, :clk]
  port :rst => [:mas4_1_indd_latch, :rst]
  port :mas4_1_indd_latch_act => [:mas4_1_indd_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_1_indd_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_1_indd_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_1_indd_latch, :d_mode]
  port :pc_sg_0 => [:mas4_1_indd_latch, :sg]
  port :mas4_1_indd_latch_delay_lclkr => [:mas4_1_indd_latch, :delay_lclkr]
  port :mas4_1_indd_latch_mpw1_b => [:mas4_1_indd_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_1_indd_latch, :mpw2_b]
  port :mas4_1_indd_latch_scin => [:mas4_1_indd_latch, :scin]
  port :mas4_1_indd_d => [:mas4_1_indd_latch, :din]
  port [:mas4_1_indd_latch, :scout] => :mas4_1_indd_latch_scout
  port [:mas4_1_indd_latch, :dout] => :mas4_1_indd_q

  instance :mas4_1_tsized_latch, TriRlmregP68
  port :vdd => [:mas4_1_tsized_latch, :vd]
  port :gnd => [:mas4_1_tsized_latch, :gd]
  port :clk => [:mas4_1_tsized_latch, :clk]
  port :rst => [:mas4_1_tsized_latch, :rst]
  port :mas4_1_tsized_latch_act => [:mas4_1_tsized_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_1_tsized_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_1_tsized_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_1_tsized_latch, :d_mode]
  port :pc_sg_0 => [:mas4_1_tsized_latch, :sg]
  port :mas4_1_tsized_latch_delay_lclkr => [:mas4_1_tsized_latch, :delay_lclkr]
  port :mas4_1_tsized_latch_mpw1_b => [:mas4_1_tsized_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_1_tsized_latch, :mpw2_b]
  port :mas4_1_tsized_latch_scin => [:mas4_1_tsized_latch, :scin]
  port :mas4_1_tsized_d => [:mas4_1_tsized_latch, :din]
  port [:mas4_1_tsized_latch, :scout] => :mas4_1_tsized_latch_scout
  port [:mas4_1_tsized_latch, :dout] => :mas4_1_tsized_latch_dout

  instance :mas4_1_wimged_latch, TriRlmregP19
  port :vdd => [:mas4_1_wimged_latch, :vd]
  port :gnd => [:mas4_1_wimged_latch, :gd]
  port :clk => [:mas4_1_wimged_latch, :clk]
  port :rst => [:mas4_1_wimged_latch, :rst]
  port :mas4_1_wimged_latch_act => [:mas4_1_wimged_latch, :act]
  port :pc_cfg_slp_sl_force => [:mas4_1_wimged_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:mas4_1_wimged_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas4_1_wimged_latch, :d_mode]
  port :pc_sg_0 => [:mas4_1_wimged_latch, :sg]
  port :mas4_1_wimged_latch_delay_lclkr => [:mas4_1_wimged_latch, :delay_lclkr]
  port :mas4_1_wimged_latch_mpw1_b => [:mas4_1_wimged_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas4_1_wimged_latch, :mpw2_b]
  port :mas4_1_wimged_latch_scin => [:mas4_1_wimged_latch, :scin]
  port :mas4_1_wimged_d => [:mas4_1_wimged_latch, :din]
  port [:mas4_1_wimged_latch, :scout] => :mas4_1_wimged_latch_scout
  port [:mas4_1_wimged_latch, :dout] => :mas4_1_wimged_latch_dout

  instance :mas5_1_sgs_latch, TriRlmlatchP
  port :vdd => [:mas5_1_sgs_latch, :vd]
  port :gnd => [:mas5_1_sgs_latch, :gd]
  port :clk => [:mas5_1_sgs_latch, :clk]
  port :rst => [:mas5_1_sgs_latch, :rst]
  port :mas5_1_sgs_latch_act => [:mas5_1_sgs_latch, :act]
  port :pc_func_slp_sl_force => [:mas5_1_sgs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas5_1_sgs_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas5_1_sgs_latch, :d_mode]
  port :pc_sg_0 => [:mas5_1_sgs_latch, :sg]
  port :mas5_1_sgs_latch_delay_lclkr => [:mas5_1_sgs_latch, :delay_lclkr]
  port :mas5_1_sgs_latch_mpw1_b => [:mas5_1_sgs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas5_1_sgs_latch, :mpw2_b]
  port :mas5_1_sgs_latch_scin => [:mas5_1_sgs_latch, :scin]
  port :mas5_1_sgs_d => [:mas5_1_sgs_latch, :din]
  port [:mas5_1_sgs_latch, :scout] => :mas5_1_sgs_latch_scout
  port [:mas5_1_sgs_latch, :dout] => :mas5_1_sgs_q

  instance :mas5_1_slpid_latch, TriRlmregP16
  port :vdd => [:mas5_1_slpid_latch, :vd]
  port :gnd => [:mas5_1_slpid_latch, :gd]
  port :clk => [:mas5_1_slpid_latch, :clk]
  port :rst => [:mas5_1_slpid_latch, :rst]
  port :mas5_1_slpid_latch_act => [:mas5_1_slpid_latch, :act]
  port :pc_func_slp_sl_force => [:mas5_1_slpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas5_1_slpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas5_1_slpid_latch, :d_mode]
  port :pc_sg_0 => [:mas5_1_slpid_latch, :sg]
  port :mas5_1_slpid_latch_delay_lclkr => [:mas5_1_slpid_latch, :delay_lclkr]
  port :mas5_1_slpid_latch_mpw1_b => [:mas5_1_slpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas5_1_slpid_latch, :mpw2_b]
  port :mas5_1_slpid_latch_scin => [:mas5_1_slpid_latch, :scin]
  port :mas5_1_slpid_d => [:mas5_1_slpid_latch, :din]
  port [:mas5_1_slpid_latch, :scout] => :mas5_1_slpid_latch_scout
  port [:mas5_1_slpid_latch, :dout] => :mas5_1_slpid_latch_dout

  instance :mas6_1_spid_latch, TriRlmregP54
  port :vdd => [:mas6_1_spid_latch, :vd]
  port :gnd => [:mas6_1_spid_latch, :gd]
  port :clk => [:mas6_1_spid_latch, :clk]
  port :rst => [:mas6_1_spid_latch, :rst]
  port :mas6_1_spid_latch_act => [:mas6_1_spid_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_1_spid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_1_spid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_1_spid_latch, :d_mode]
  port :pc_sg_0 => [:mas6_1_spid_latch, :sg]
  port :mas6_1_spid_latch_delay_lclkr => [:mas6_1_spid_latch, :delay_lclkr]
  port :mas6_1_spid_latch_mpw1_b => [:mas6_1_spid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_1_spid_latch, :mpw2_b]
  port :mas6_1_spid_latch_scin => [:mas6_1_spid_latch, :scin]
  port :mas6_1_spid_d => [:mas6_1_spid_latch, :din]
  port [:mas6_1_spid_latch, :scout] => :mas6_1_spid_latch_scout
  port [:mas6_1_spid_latch, :dout] => :mas6_1_spid_latch_dout

  instance :mas6_1_isize_latch, TriRlmregP14
  port :vdd => [:mas6_1_isize_latch, :vd]
  port :gnd => [:mas6_1_isize_latch, :gd]
  port :clk => [:mas6_1_isize_latch, :clk]
  port :rst => [:mas6_1_isize_latch, :rst]
  port :mas6_1_isize_latch_act => [:mas6_1_isize_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_1_isize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_1_isize_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_1_isize_latch, :d_mode]
  port :pc_sg_0 => [:mas6_1_isize_latch, :sg]
  port :mas6_1_isize_latch_delay_lclkr => [:mas6_1_isize_latch, :delay_lclkr]
  port :mas6_1_isize_latch_mpw1_b => [:mas6_1_isize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_1_isize_latch, :mpw2_b]
  port :mas6_1_isize_latch_scin => [:mas6_1_isize_latch, :scin]
  port :mas6_1_isize_d => [:mas6_1_isize_latch, :din]
  port [:mas6_1_isize_latch, :scout] => :mas6_1_isize_latch_scout
  port [:mas6_1_isize_latch, :dout] => :mas6_1_isize_latch_dout

  instance :mas6_1_sind_latch, TriRlmlatchP
  port :vdd => [:mas6_1_sind_latch, :vd]
  port :gnd => [:mas6_1_sind_latch, :gd]
  port :clk => [:mas6_1_sind_latch, :clk]
  port :rst => [:mas6_1_sind_latch, :rst]
  port :mas6_1_sind_latch_act => [:mas6_1_sind_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_1_sind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_1_sind_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_1_sind_latch, :d_mode]
  port :pc_sg_0 => [:mas6_1_sind_latch, :sg]
  port :mas6_1_sind_latch_delay_lclkr => [:mas6_1_sind_latch, :delay_lclkr]
  port :mas6_1_sind_latch_mpw1_b => [:mas6_1_sind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_1_sind_latch, :mpw2_b]
  port :mas6_1_sind_latch_scin => [:mas6_1_sind_latch, :scin]
  port :mas6_1_sind_d => [:mas6_1_sind_latch, :din]
  port [:mas6_1_sind_latch, :scout] => :mas6_1_sind_latch_scout
  port [:mas6_1_sind_latch, :dout] => :mas6_1_sind_q

  instance :mas6_1_sas_latch, TriRlmlatchP
  port :vdd => [:mas6_1_sas_latch, :vd]
  port :gnd => [:mas6_1_sas_latch, :gd]
  port :clk => [:mas6_1_sas_latch, :clk]
  port :rst => [:mas6_1_sas_latch, :rst]
  port :mas6_1_sas_latch_act => [:mas6_1_sas_latch, :act]
  port :pc_func_slp_sl_force => [:mas6_1_sas_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas6_1_sas_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas6_1_sas_latch, :d_mode]
  port :pc_sg_0 => [:mas6_1_sas_latch, :sg]
  port :mas6_1_sas_latch_delay_lclkr => [:mas6_1_sas_latch, :delay_lclkr]
  port :mas6_1_sas_latch_mpw1_b => [:mas6_1_sas_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas6_1_sas_latch, :mpw2_b]
  port :mas6_1_sas_latch_scin => [:mas6_1_sas_latch, :scin]
  port :mas6_1_sas_d => [:mas6_1_sas_latch, :din]
  port [:mas6_1_sas_latch, :scout] => :mas6_1_sas_latch_scout
  port [:mas6_1_sas_latch, :dout] => :mas6_1_sas_q

  instance :mas7_1_rpnu_latch, TriRlmregP15
  port :vdd => [:mas7_1_rpnu_latch, :vd]
  port :gnd => [:mas7_1_rpnu_latch, :gd]
  port :clk => [:mas7_1_rpnu_latch, :clk]
  port :rst => [:mas7_1_rpnu_latch, :rst]
  port :mas7_1_rpnu_latch_act => [:mas7_1_rpnu_latch, :act]
  port :pc_func_slp_sl_force => [:mas7_1_rpnu_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas7_1_rpnu_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas7_1_rpnu_latch, :d_mode]
  port :pc_sg_0 => [:mas7_1_rpnu_latch, :sg]
  port :mas7_1_rpnu_latch_delay_lclkr => [:mas7_1_rpnu_latch, :delay_lclkr]
  port :mas7_1_rpnu_latch_mpw1_b => [:mas7_1_rpnu_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas7_1_rpnu_latch, :mpw2_b]
  port :mas7_1_rpnu_latch_scin => [:mas7_1_rpnu_latch, :scin]
  port :mas7_1_rpnu_d => [:mas7_1_rpnu_latch, :din]
  port [:mas7_1_rpnu_latch, :scout] => :mas7_1_rpnu_latch_scout
  port [:mas7_1_rpnu_latch, :dout] => :mas7_1_rpnu_latch_dout

  instance :mas8_1_tgs_latch, TriRlmlatchP
  port :vdd => [:mas8_1_tgs_latch, :vd]
  port :gnd => [:mas8_1_tgs_latch, :gd]
  port :clk => [:mas8_1_tgs_latch, :clk]
  port :rst => [:mas8_1_tgs_latch, :rst]
  port :mas8_1_tgs_latch_act => [:mas8_1_tgs_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_1_tgs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_1_tgs_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_1_tgs_latch, :d_mode]
  port :pc_sg_0 => [:mas8_1_tgs_latch, :sg]
  port :mas8_1_tgs_latch_delay_lclkr => [:mas8_1_tgs_latch, :delay_lclkr]
  port :mas8_1_tgs_latch_mpw1_b => [:mas8_1_tgs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_1_tgs_latch, :mpw2_b]
  port :mas8_1_tgs_latch_scin => [:mas8_1_tgs_latch, :scin]
  port :mas8_1_tgs_d => [:mas8_1_tgs_latch, :din]
  port [:mas8_1_tgs_latch, :scout] => :mas8_1_tgs_latch_scout
  port [:mas8_1_tgs_latch, :dout] => :mas8_1_tgs_q

  instance :mas8_1_vf_latch, TriRlmlatchP
  port :vdd => [:mas8_1_vf_latch, :vd]
  port :gnd => [:mas8_1_vf_latch, :gd]
  port :clk => [:mas8_1_vf_latch, :clk]
  port :rst => [:mas8_1_vf_latch, :rst]
  port :mas8_1_vf_latch_act => [:mas8_1_vf_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_1_vf_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_1_vf_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_1_vf_latch, :d_mode]
  port :pc_sg_0 => [:mas8_1_vf_latch, :sg]
  port :mas8_1_vf_latch_delay_lclkr => [:mas8_1_vf_latch, :delay_lclkr]
  port :mas8_1_vf_latch_mpw1_b => [:mas8_1_vf_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_1_vf_latch, :mpw2_b]
  port :mas8_1_vf_latch_scin => [:mas8_1_vf_latch, :scin]
  port :mas8_1_vf_d => [:mas8_1_vf_latch, :din]
  port [:mas8_1_vf_latch, :scout] => :mas8_1_vf_latch_scout
  port [:mas8_1_vf_latch, :dout] => :mas8_1_vf_q

  instance :mas8_1_tlpid_latch, TriRlmregP16
  port :vdd => [:mas8_1_tlpid_latch, :vd]
  port :gnd => [:mas8_1_tlpid_latch, :gd]
  port :clk => [:mas8_1_tlpid_latch, :clk]
  port :rst => [:mas8_1_tlpid_latch, :rst]
  port :mas8_1_tlpid_latch_act => [:mas8_1_tlpid_latch, :act]
  port :pc_func_slp_sl_force => [:mas8_1_tlpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mas8_1_tlpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:mas8_1_tlpid_latch, :d_mode]
  port :pc_sg_0 => [:mas8_1_tlpid_latch, :sg]
  port :mas8_1_tlpid_latch_delay_lclkr => [:mas8_1_tlpid_latch, :delay_lclkr]
  port :mas8_1_tlpid_latch_mpw1_b => [:mas8_1_tlpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mas8_1_tlpid_latch, :mpw2_b]
  port :mas8_1_tlpid_latch_scin => [:mas8_1_tlpid_latch, :scin]
  port :mas8_1_tlpid_d => [:mas8_1_tlpid_latch, :din]
  port [:mas8_1_tlpid_latch, :scout] => :mas8_1_tlpid_latch_scout
  port [:mas8_1_tlpid_latch, :dout] => :mas8_1_tlpid_latch_dout

  instance :mmucsr0_tlb0fi_latch, TriRlmlatchP
  port :vdd => [:mmucsr0_tlb0fi_latch, :vd]
  port :gnd => [:mmucsr0_tlb0fi_latch, :gd]
  port :clk => [:mmucsr0_tlb0fi_latch, :clk]
  port :rst => [:mmucsr0_tlb0fi_latch, :rst]
  port :tiup => [:mmucsr0_tlb0fi_latch, :act]
  port :pc_func_slp_sl_force => [:mmucsr0_tlb0fi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucsr0_tlb0fi_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucsr0_tlb0fi_latch, :d_mode]
  port :pc_sg_0 => [:mmucsr0_tlb0fi_latch, :sg]
  port :mmucsr0_tlb0fi_latch_delay_lclkr => [:mmucsr0_tlb0fi_latch, :delay_lclkr]
  port :mmucsr0_tlb0fi_latch_mpw1_b => [:mmucsr0_tlb0fi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucsr0_tlb0fi_latch, :mpw2_b]
  port :mmucsr0_tlb0fi_latch_scin => [:mmucsr0_tlb0fi_latch, :scin]
  port :mmucsr0_tlb0fi_d => [:mmucsr0_tlb0fi_latch, :din]
  port [:mmucsr0_tlb0fi_latch, :scout] => :mmucsr0_tlb0fi_latch_scout
  port [:mmucsr0_tlb0fi_latch, :dout] => :mmucsr0_tlb0fi_q

  instance :lper_0_alpn_latch, TriRlmregP69
  port :vdd => [:lper_0_alpn_latch, :vd]
  port :gnd => [:lper_0_alpn_latch, :gd]
  port :clk => [:lper_0_alpn_latch, :clk]
  port :rst => [:lper_0_alpn_latch, :rst]
  port :lper_0_alpn_latch_act => [:lper_0_alpn_latch, :act]
  port :pc_func_slp_sl_force => [:lper_0_alpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lper_0_alpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lper_0_alpn_latch, :d_mode]
  port :pc_sg_0 => [:lper_0_alpn_latch, :sg]
  port :lper_0_alpn_latch_delay_lclkr => [:lper_0_alpn_latch, :delay_lclkr]
  port :lper_0_alpn_latch_mpw1_b => [:lper_0_alpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lper_0_alpn_latch, :mpw2_b]
  port :lper_0_alpn_latch_scin => [:lper_0_alpn_latch, :scin]
  port :lper_0_alpn_d => [:lper_0_alpn_latch, :din]
  port [:lper_0_alpn_latch, :scout] => :lper_0_alpn_latch_scout
  port [:lper_0_alpn_latch, :dout] => :lper_0_alpn_q

  instance :lper_0_lps_latch, TriRlmregP14
  port :vdd => [:lper_0_lps_latch, :vd]
  port :gnd => [:lper_0_lps_latch, :gd]
  port :clk => [:lper_0_lps_latch, :clk]
  port :rst => [:lper_0_lps_latch, :rst]
  port :lper_0_lps_latch_act => [:lper_0_lps_latch, :act]
  port :pc_func_slp_sl_force => [:lper_0_lps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lper_0_lps_latch, :thold_b]
  port :lcb_d_mode_dc => [:lper_0_lps_latch, :d_mode]
  port :pc_sg_0 => [:lper_0_lps_latch, :sg]
  port :lper_0_lps_latch_delay_lclkr => [:lper_0_lps_latch, :delay_lclkr]
  port :lper_0_lps_latch_mpw1_b => [:lper_0_lps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lper_0_lps_latch, :mpw2_b]
  port :lper_0_lps_latch_scin => [:lper_0_lps_latch, :scin]
  port :lper_0_lps_d => [:lper_0_lps_latch, :din]
  port [:lper_0_lps_latch, :scout] => :lper_0_lps_latch_scout
  port [:lper_0_lps_latch, :dout] => :lper_0_lps_q

  instance :lper_1_alpn_latch, TriRlmregP69
  port :vdd => [:lper_1_alpn_latch, :vd]
  port :gnd => [:lper_1_alpn_latch, :gd]
  port :clk => [:lper_1_alpn_latch, :clk]
  port :rst => [:lper_1_alpn_latch, :rst]
  port :lper_1_alpn_latch_act => [:lper_1_alpn_latch, :act]
  port :pc_func_slp_sl_force => [:lper_1_alpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lper_1_alpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lper_1_alpn_latch, :d_mode]
  port :pc_sg_0 => [:lper_1_alpn_latch, :sg]
  port :lper_1_alpn_latch_delay_lclkr => [:lper_1_alpn_latch, :delay_lclkr]
  port :lper_1_alpn_latch_mpw1_b => [:lper_1_alpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lper_1_alpn_latch, :mpw2_b]
  port :lper_1_alpn_latch_scin => [:lper_1_alpn_latch, :scin]
  port :lper_1_alpn_d => [:lper_1_alpn_latch, :din]
  port [:lper_1_alpn_latch, :scout] => :lper_1_alpn_latch_scout
  port [:lper_1_alpn_latch, :dout] => :lper_1_alpn_q

  instance :lper_1_lps_latch, TriRlmregP14
  port :vdd => [:lper_1_lps_latch, :vd]
  port :gnd => [:lper_1_lps_latch, :gd]
  port :clk => [:lper_1_lps_latch, :clk]
  port :rst => [:lper_1_lps_latch, :rst]
  port :lper_1_lps_latch_act => [:lper_1_lps_latch, :act]
  port :pc_func_slp_sl_force => [:lper_1_lps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lper_1_lps_latch, :thold_b]
  port :lcb_d_mode_dc => [:lper_1_lps_latch, :d_mode]
  port :pc_sg_0 => [:lper_1_lps_latch, :sg]
  port :lper_1_lps_latch_delay_lclkr => [:lper_1_lps_latch, :delay_lclkr]
  port :lper_1_lps_latch_mpw1_b => [:lper_1_lps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lper_1_lps_latch, :mpw2_b]
  port :lper_1_lps_latch_scin => [:lper_1_lps_latch, :scin]
  port :lper_1_lps_d => [:lper_1_lps_latch, :din]
  port [:lper_1_lps_latch, :scout] => :lper_1_lps_latch_scout
  port [:lper_1_lps_latch, :dout] => :lper_1_lps_q

  instance :spr_mmu_act_latch, TriRlmregP22
  port :vdd => [:spr_mmu_act_latch, :vd]
  port :gnd => [:spr_mmu_act_latch, :gd]
  port :clk => [:spr_mmu_act_latch, :clk]
  port :rst => [:spr_mmu_act_latch, :rst]
  port :tiup => [:spr_mmu_act_latch, :act]
  port :pc_func_slp_sl_force => [:spr_mmu_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_mmu_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_mmu_act_latch, :d_mode]
  port :pc_sg_0 => [:spr_mmu_act_latch, :sg]
  port :spr_mmu_act_latch_delay_lclkr => [:spr_mmu_act_latch, :delay_lclkr]
  port :spr_mmu_act_latch_mpw1_b => [:spr_mmu_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_mmu_act_latch, :mpw2_b]
  port :spr_mmu_act_latch_scin => [:spr_mmu_act_latch, :scin]
  port :spr_mmu_act_d => [:spr_mmu_act_latch, :din]
  port [:spr_mmu_act_latch, :scout] => :spr_mmu_act_latch_scout
  port [:spr_mmu_act_latch, :dout] => :spr_mmu_act_q

  instance :spr_val_act_latch, TriRlmregP14
  port :vdd => [:spr_val_act_latch, :vd]
  port :gnd => [:spr_val_act_latch, :gd]
  port :clk => [:spr_val_act_latch, :clk]
  port :rst => [:spr_val_act_latch, :rst]
  port :tiup => [:spr_val_act_latch, :act]
  port :pc_func_slp_sl_force => [:spr_val_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_val_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_val_act_latch, :d_mode]
  port :pc_sg_0 => [:spr_val_act_latch, :sg]
  port :spr_val_act_latch_delay_lclkr => [:spr_val_act_latch, :delay_lclkr]
  port :spr_val_act_latch_mpw1_b => [:spr_val_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_val_act_latch, :mpw2_b]
  port :spr_val_act_latch_scin => [:spr_val_act_latch, :scin]
  port :spr_val_act_d => [:spr_val_act_latch, :din]
  port [:spr_val_act_latch, :scout] => :spr_val_act_latch_scout
  port [:spr_val_act_latch, :dout] => :spr_val_act_q

  instance :cp_mm_except_taken_t0_latch, TriRlmregP3
  port :vdd => [:cp_mm_except_taken_t0_latch, :vd]
  port :gnd => [:cp_mm_except_taken_t0_latch, :gd]
  port :clk => [:cp_mm_except_taken_t0_latch, :clk]
  port :rst => [:cp_mm_except_taken_t0_latch, :rst]
  port :tiup => [:cp_mm_except_taken_t0_latch, :act]
  port :pc_func_slp_sl_force => [:cp_mm_except_taken_t0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_mm_except_taken_t0_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_mm_except_taken_t0_latch, :d_mode]
  port :pc_sg_0 => [:cp_mm_except_taken_t0_latch, :sg]
  port :cp_mm_except_taken_t0_latch_delay_lclkr => [:cp_mm_except_taken_t0_latch, :delay_lclkr]
  port :cp_mm_except_taken_t0_latch_mpw1_b => [:cp_mm_except_taken_t0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_mm_except_taken_t0_latch, :mpw2_b]
  port :cp_mm_except_taken_t0_latch_scin => [:cp_mm_except_taken_t0_latch, :scin]
  port :cp_mm_except_taken_t0_d => [:cp_mm_except_taken_t0_latch, :din]
  port [:cp_mm_except_taken_t0_latch, :scout] => :cp_mm_except_taken_t0_latch_scout
  port [:cp_mm_except_taken_t0_latch, :dout] => :cp_mm_except_taken_t0_q

  instance :tlb_mas_dtlb_error_pending_latch, TriRlmregP13
  port :vdd => [:tlb_mas_dtlb_error_pending_latch, :vd]
  port :gnd => [:tlb_mas_dtlb_error_pending_latch, :gd]
  port :clk => [:tlb_mas_dtlb_error_pending_latch, :clk]
  port :rst => [:tlb_mas_dtlb_error_pending_latch, :rst]
  port :tiup => [:tlb_mas_dtlb_error_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas_dtlb_error_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas_dtlb_error_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas_dtlb_error_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas_dtlb_error_pending_latch, :sg]
  port :tlb_mas_dtlb_error_pending_latch_delay_lclkr => [:tlb_mas_dtlb_error_pending_latch, :delay_lclkr]
  port :tlb_mas_dtlb_error_pending_latch_mpw1_b => [:tlb_mas_dtlb_error_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas_dtlb_error_pending_latch, :mpw2_b]
  port :tlb_mas_dtlb_error_pending_latch_scin => [:tlb_mas_dtlb_error_pending_latch, :scin]
  port :tlb_mas_dtlb_error_pending_d => [:tlb_mas_dtlb_error_pending_latch, :din]
  port [:tlb_mas_dtlb_error_pending_latch, :scout] => :tlb_mas_dtlb_error_pending_latch_scout
  port [:tlb_mas_dtlb_error_pending_latch, :dout] => :tlb_mas_dtlb_error_pending_q

  instance :tlb_mas_itlb_error_pending_latch, TriRlmregP13
  port :vdd => [:tlb_mas_itlb_error_pending_latch, :vd]
  port :gnd => [:tlb_mas_itlb_error_pending_latch, :gd]
  port :clk => [:tlb_mas_itlb_error_pending_latch, :clk]
  port :rst => [:tlb_mas_itlb_error_pending_latch, :rst]
  port :tiup => [:tlb_mas_itlb_error_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas_itlb_error_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas_itlb_error_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas_itlb_error_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas_itlb_error_pending_latch, :sg]
  port :tlb_mas_itlb_error_pending_latch_delay_lclkr => [:tlb_mas_itlb_error_pending_latch, :delay_lclkr]
  port :tlb_mas_itlb_error_pending_latch_mpw1_b => [:tlb_mas_itlb_error_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas_itlb_error_pending_latch, :mpw2_b]
  port :tlb_mas_itlb_error_pending_latch_scin => [:tlb_mas_itlb_error_pending_latch, :scin]
  port :tlb_mas_itlb_error_pending_d => [:tlb_mas_itlb_error_pending_latch, :din]
  port [:tlb_mas_itlb_error_pending_latch, :scout] => :tlb_mas_itlb_error_pending_latch_scout
  port [:tlb_mas_itlb_error_pending_latch, :dout] => :tlb_mas_itlb_error_pending_q

  instance :tlb_lper_we_pending_latch, TriRlmregP13
  port :vdd => [:tlb_lper_we_pending_latch, :vd]
  port :gnd => [:tlb_lper_we_pending_latch, :gd]
  port :clk => [:tlb_lper_we_pending_latch, :clk]
  port :rst => [:tlb_lper_we_pending_latch, :rst]
  port :tiup => [:tlb_lper_we_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_lper_we_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_lper_we_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_lper_we_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_lper_we_pending_latch, :sg]
  port :tlb_lper_we_pending_latch_delay_lclkr => [:tlb_lper_we_pending_latch, :delay_lclkr]
  port :tlb_lper_we_pending_latch_mpw1_b => [:tlb_lper_we_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_lper_we_pending_latch, :mpw2_b]
  port :tlb_lper_we_pending_latch_scin => [:tlb_lper_we_pending_latch, :scin]
  port :tlb_lper_we_pending_d => [:tlb_lper_we_pending_latch, :din]
  port [:tlb_lper_we_pending_latch, :scout] => :tlb_lper_we_pending_latch_scout
  port [:tlb_lper_we_pending_latch, :dout] => :tlb_lper_we_pending_q

  instance :tlb_mmucr1_we_pending_latch, TriRlmregP13
  port :vdd => [:tlb_mmucr1_we_pending_latch, :vd]
  port :gnd => [:tlb_mmucr1_we_pending_latch, :gd]
  port :clk => [:tlb_mmucr1_we_pending_latch, :clk]
  port :rst => [:tlb_mmucr1_we_pending_latch, :rst]
  port :tiup => [:tlb_mmucr1_we_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mmucr1_we_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mmucr1_we_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mmucr1_we_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mmucr1_we_pending_latch, :sg]
  port :tlb_mmucr1_we_pending_latch_delay_lclkr => [:tlb_mmucr1_we_pending_latch, :delay_lclkr]
  port :tlb_mmucr1_we_pending_latch_mpw1_b => [:tlb_mmucr1_we_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mmucr1_we_pending_latch, :mpw2_b]
  port :tlb_mmucr1_we_pending_latch_scin => [:tlb_mmucr1_we_pending_latch, :scin]
  port :tlb_mmucr1_we_pending_d => [:tlb_mmucr1_we_pending_latch, :din]
  port [:tlb_mmucr1_we_pending_latch, :scout] => :tlb_mmucr1_we_pending_latch_scout
  port [:tlb_mmucr1_we_pending_latch, :dout] => :tlb_mmucr1_we_pending_q

  instance :ierat_mmucr1_we_pending_latch, TriRlmregP13
  port :vdd => [:ierat_mmucr1_we_pending_latch, :vd]
  port :gnd => [:ierat_mmucr1_we_pending_latch, :gd]
  port :clk => [:ierat_mmucr1_we_pending_latch, :clk]
  port :rst => [:ierat_mmucr1_we_pending_latch, :rst]
  port :tiup => [:ierat_mmucr1_we_pending_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_mmucr1_we_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_mmucr1_we_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_mmucr1_we_pending_latch, :d_mode]
  port :pc_sg_0 => [:ierat_mmucr1_we_pending_latch, :sg]
  port :ierat_mmucr1_we_pending_latch_delay_lclkr => [:ierat_mmucr1_we_pending_latch, :delay_lclkr]
  port :ierat_mmucr1_we_pending_latch_mpw1_b => [:ierat_mmucr1_we_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_mmucr1_we_pending_latch, :mpw2_b]
  port :ierat_mmucr1_we_pending_latch_scin => [:ierat_mmucr1_we_pending_latch, :scin]
  port :ierat_mmucr1_we_pending_d => [:ierat_mmucr1_we_pending_latch, :din]
  port [:ierat_mmucr1_we_pending_latch, :scout] => :ierat_mmucr1_we_pending_latch_scout
  port [:ierat_mmucr1_we_pending_latch, :dout] => :ierat_mmucr1_we_pending_q

  instance :derat_mmucr1_we_pending_latch, TriRlmregP13
  port :vdd => [:derat_mmucr1_we_pending_latch, :vd]
  port :gnd => [:derat_mmucr1_we_pending_latch, :gd]
  port :clk => [:derat_mmucr1_we_pending_latch, :clk]
  port :rst => [:derat_mmucr1_we_pending_latch, :rst]
  port :tiup => [:derat_mmucr1_we_pending_latch, :act]
  port :pc_func_slp_sl_force => [:derat_mmucr1_we_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_mmucr1_we_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_mmucr1_we_pending_latch, :d_mode]
  port :pc_sg_0 => [:derat_mmucr1_we_pending_latch, :sg]
  port :derat_mmucr1_we_pending_latch_delay_lclkr => [:derat_mmucr1_we_pending_latch, :delay_lclkr]
  port :derat_mmucr1_we_pending_latch_mpw1_b => [:derat_mmucr1_we_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_mmucr1_we_pending_latch, :mpw2_b]
  port :derat_mmucr1_we_pending_latch_scin => [:derat_mmucr1_we_pending_latch, :scin]
  port :derat_mmucr1_we_pending_d => [:derat_mmucr1_we_pending_latch, :din]
  port [:derat_mmucr1_we_pending_latch, :scout] => :derat_mmucr1_we_pending_latch_scout
  port [:derat_mmucr1_we_pending_latch, :dout] => :derat_mmucr1_we_pending_q

  instance :tlb_mas1_0_ts_error_latch, TriRlmlatchP
  port :vdd => [:tlb_mas1_0_ts_error_latch, :vd]
  port :gnd => [:tlb_mas1_0_ts_error_latch, :gd]
  port :clk => [:tlb_mas1_0_ts_error_latch, :clk]
  port :rst => [:tlb_mas1_0_ts_error_latch, :rst]
  port :tlb_mas1_0_ts_error_latch_act => [:tlb_mas1_0_ts_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas1_0_ts_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas1_0_ts_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas1_0_ts_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas1_0_ts_error_latch, :sg]
  port :tlb_mas1_0_ts_error_latch_delay_lclkr => [:tlb_mas1_0_ts_error_latch, :delay_lclkr]
  port :tlb_mas1_0_ts_error_latch_mpw1_b => [:tlb_mas1_0_ts_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas1_0_ts_error_latch, :mpw2_b]
  port :tlb_mas1_0_ts_error_latch_scin => [:tlb_mas1_0_ts_error_latch, :scin]
  port :tlb_mas1_0_ts_error_d => [:tlb_mas1_0_ts_error_latch, :din]
  port [:tlb_mas1_0_ts_error_latch, :scout] => :tlb_mas1_0_ts_error_latch_scout
  port [:tlb_mas1_0_ts_error_latch, :dout] => :tlb_mas1_0_ts_error_q

  instance :tlb_mas1_0_tid_error_latch, TriRlmregP54
  port :vdd => [:tlb_mas1_0_tid_error_latch, :vd]
  port :gnd => [:tlb_mas1_0_tid_error_latch, :gd]
  port :clk => [:tlb_mas1_0_tid_error_latch, :clk]
  port :rst => [:tlb_mas1_0_tid_error_latch, :rst]
  port :tlb_mas1_0_tid_error_latch_act => [:tlb_mas1_0_tid_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas1_0_tid_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas1_0_tid_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas1_0_tid_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas1_0_tid_error_latch, :sg]
  port :tlb_mas1_0_tid_error_latch_delay_lclkr => [:tlb_mas1_0_tid_error_latch, :delay_lclkr]
  port :tlb_mas1_0_tid_error_latch_mpw1_b => [:tlb_mas1_0_tid_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas1_0_tid_error_latch, :mpw2_b]
  port :tlb_mas1_0_tid_error_latch_scin => [:tlb_mas1_0_tid_error_latch, :scin]
  port :tlb_mas1_0_tid_error_d => [:tlb_mas1_0_tid_error_latch, :din]
  port [:tlb_mas1_0_tid_error_latch, :scout] => :tlb_mas1_0_tid_error_latch_scout
  port [:tlb_mas1_0_tid_error_latch, :dout] => :tlb_mas1_0_tid_error_q

  instance :tlb_mas2_0_epn_error_latch, TriRlmregP56
  port :vdd => [:tlb_mas2_0_epn_error_latch, :vd]
  port :gnd => [:tlb_mas2_0_epn_error_latch, :gd]
  port :clk => [:tlb_mas2_0_epn_error_latch, :clk]
  port :rst => [:tlb_mas2_0_epn_error_latch, :rst]
  port :tlb_mas2_0_epn_error_latch_act => [:tlb_mas2_0_epn_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas2_0_epn_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas2_0_epn_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas2_0_epn_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas2_0_epn_error_latch, :sg]
  port :tlb_mas2_0_epn_error_latch_delay_lclkr => [:tlb_mas2_0_epn_error_latch, :delay_lclkr]
  port :tlb_mas2_0_epn_error_latch_mpw1_b => [:tlb_mas2_0_epn_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas2_0_epn_error_latch, :mpw2_b]
  port :tlb_mas2_0_epn_error_latch_scin => [:tlb_mas2_0_epn_error_latch, :scin]
  port :tlb_mas2_0_epn_error_d => [:tlb_mas2_0_epn_error_latch, :din]
  port [:tlb_mas2_0_epn_error_latch, :scout] => :tlb_mas2_0_epn_error_latch_scout
  port [:tlb_mas2_0_epn_error_latch, :dout] => :tlb_mas2_0_epn_error_q

  instance :tlb_lper_0_lpn_latch, TriRlmregP69
  port :vdd => [:tlb_lper_0_lpn_latch, :vd]
  port :gnd => [:tlb_lper_0_lpn_latch, :gd]
  port :clk => [:tlb_lper_0_lpn_latch, :clk]
  port :rst => [:tlb_lper_0_lpn_latch, :rst]
  port :tlb_lper_0_lpn_latch_act => [:tlb_lper_0_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_lper_0_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_lper_0_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_lper_0_lpn_latch, :d_mode]
  port :pc_sg_0 => [:tlb_lper_0_lpn_latch, :sg]
  port :tlb_lper_0_lpn_latch_delay_lclkr => [:tlb_lper_0_lpn_latch, :delay_lclkr]
  port :tlb_lper_0_lpn_latch_mpw1_b => [:tlb_lper_0_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_lper_0_lpn_latch, :mpw2_b]
  port :tlb_lper_0_lpn_latch_scin => [:tlb_lper_0_lpn_latch, :scin]
  port :tlb_lper_0_lpn_d => [:tlb_lper_0_lpn_latch, :din]
  port [:tlb_lper_0_lpn_latch, :scout] => :tlb_lper_0_lpn_latch_scout
  port [:tlb_lper_0_lpn_latch, :dout] => :tlb_lper_0_lpn_q

  instance :tlb_lper_0_lps_latch, TriRlmregP14
  port :vdd => [:tlb_lper_0_lps_latch, :vd]
  port :gnd => [:tlb_lper_0_lps_latch, :gd]
  port :clk => [:tlb_lper_0_lps_latch, :clk]
  port :rst => [:tlb_lper_0_lps_latch, :rst]
  port :tlb_lper_0_lps_latch_act => [:tlb_lper_0_lps_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_lper_0_lps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_lper_0_lps_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_lper_0_lps_latch, :d_mode]
  port :pc_sg_0 => [:tlb_lper_0_lps_latch, :sg]
  port :tlb_lper_0_lps_latch_delay_lclkr => [:tlb_lper_0_lps_latch, :delay_lclkr]
  port :tlb_lper_0_lps_latch_mpw1_b => [:tlb_lper_0_lps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_lper_0_lps_latch, :mpw2_b]
  port :tlb_lper_0_lps_latch_scin => [:tlb_lper_0_lps_latch, :scin]
  port :tlb_lper_0_lps_d => [:tlb_lper_0_lps_latch, :din]
  port [:tlb_lper_0_lps_latch, :scout] => :tlb_lper_0_lps_latch_scout
  port [:tlb_lper_0_lps_latch, :dout] => :tlb_lper_0_lps_q

  instance :tlb_mmucr1_0_een_latch, TriRlmregP17
  port :vdd => [:tlb_mmucr1_0_een_latch, :vd]
  port :gnd => [:tlb_mmucr1_0_een_latch, :gd]
  port :clk => [:tlb_mmucr1_0_een_latch, :clk]
  port :rst => [:tlb_mmucr1_0_een_latch, :rst]
  port :tlb_mmucr1_0_een_latch_act => [:tlb_mmucr1_0_een_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mmucr1_0_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mmucr1_0_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mmucr1_0_een_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mmucr1_0_een_latch, :sg]
  port :tlb_mmucr1_0_een_latch_delay_lclkr => [:tlb_mmucr1_0_een_latch, :delay_lclkr]
  port :tlb_mmucr1_0_een_latch_mpw1_b => [:tlb_mmucr1_0_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mmucr1_0_een_latch, :mpw2_b]
  port :tlb_mmucr1_0_een_latch_scin => [:tlb_mmucr1_0_een_latch, :scin]
  port :tlb_mmucr1_0_een_d => [:tlb_mmucr1_0_een_latch, :din]
  port [:tlb_mmucr1_0_een_latch, :scout] => :tlb_mmucr1_0_een_latch_scout
  port [:tlb_mmucr1_0_een_latch, :dout] => :tlb_mmucr1_0_een_q

  instance :ierat_mmucr1_0_een_latch, TriRlmregP14
  port :vdd => [:ierat_mmucr1_0_een_latch, :vd]
  port :gnd => [:ierat_mmucr1_0_een_latch, :gd]
  port :clk => [:ierat_mmucr1_0_een_latch, :clk]
  port :rst => [:ierat_mmucr1_0_een_latch, :rst]
  port :ierat_mmucr1_0_een_latch_act => [:ierat_mmucr1_0_een_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_mmucr1_0_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_mmucr1_0_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_mmucr1_0_een_latch, :d_mode]
  port :pc_sg_0 => [:ierat_mmucr1_0_een_latch, :sg]
  port :ierat_mmucr1_0_een_latch_delay_lclkr => [:ierat_mmucr1_0_een_latch, :delay_lclkr]
  port :ierat_mmucr1_0_een_latch_mpw1_b => [:ierat_mmucr1_0_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_mmucr1_0_een_latch, :mpw2_b]
  port :ierat_mmucr1_0_een_latch_scin => [:ierat_mmucr1_0_een_latch, :scin]
  port :ierat_mmucr1_0_een_d => [:ierat_mmucr1_0_een_latch, :din]
  port [:ierat_mmucr1_0_een_latch, :scout] => :ierat_mmucr1_0_een_latch_scout
  port [:ierat_mmucr1_0_een_latch, :dout] => :ierat_mmucr1_0_een_q

  instance :derat_mmucr1_0_een_latch, TriRlmregP19
  port :vdd => [:derat_mmucr1_0_een_latch, :vd]
  port :gnd => [:derat_mmucr1_0_een_latch, :gd]
  port :clk => [:derat_mmucr1_0_een_latch, :clk]
  port :rst => [:derat_mmucr1_0_een_latch, :rst]
  port :derat_mmucr1_0_een_latch_act => [:derat_mmucr1_0_een_latch, :act]
  port :pc_func_slp_sl_force => [:derat_mmucr1_0_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_mmucr1_0_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_mmucr1_0_een_latch, :d_mode]
  port :pc_sg_0 => [:derat_mmucr1_0_een_latch, :sg]
  port :derat_mmucr1_0_een_latch_delay_lclkr => [:derat_mmucr1_0_een_latch, :delay_lclkr]
  port :derat_mmucr1_0_een_latch_mpw1_b => [:derat_mmucr1_0_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_mmucr1_0_een_latch, :mpw2_b]
  port :derat_mmucr1_0_een_latch_scin => [:derat_mmucr1_0_een_latch, :scin]
  port :derat_mmucr1_0_een_d => [:derat_mmucr1_0_een_latch, :din]
  port [:derat_mmucr1_0_een_latch, :scout] => :derat_mmucr1_0_een_latch_scout
  port [:derat_mmucr1_0_een_latch, :dout] => :derat_mmucr1_0_een_q

  instance :cp_mm_except_taken_t1_latch, TriRlmregP3
  port :vdd => [:cp_mm_except_taken_t1_latch, :vd]
  port :gnd => [:cp_mm_except_taken_t1_latch, :gd]
  port :clk => [:cp_mm_except_taken_t1_latch, :clk]
  port :rst => [:cp_mm_except_taken_t1_latch, :rst]
  port :tiup => [:cp_mm_except_taken_t1_latch, :act]
  port :pc_func_slp_sl_force => [:cp_mm_except_taken_t1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_mm_except_taken_t1_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_mm_except_taken_t1_latch, :d_mode]
  port :pc_sg_0 => [:cp_mm_except_taken_t1_latch, :sg]
  port :cp_mm_except_taken_t1_latch_delay_lclkr => [:cp_mm_except_taken_t1_latch, :delay_lclkr]
  port :cp_mm_except_taken_t1_latch_mpw1_b => [:cp_mm_except_taken_t1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_mm_except_taken_t1_latch, :mpw2_b]
  port :cp_mm_except_taken_t1_latch_scin => [:cp_mm_except_taken_t1_latch, :scin]
  port :cp_mm_except_taken_t1_d => [:cp_mm_except_taken_t1_latch, :din]
  port [:cp_mm_except_taken_t1_latch, :scout] => :cp_mm_except_taken_t1_latch_scout
  port [:cp_mm_except_taken_t1_latch, :dout] => :cp_mm_except_taken_t1_q

  instance :tlb_mas1_1_ts_error_latch, TriRlmlatchP
  port :vdd => [:tlb_mas1_1_ts_error_latch, :vd]
  port :gnd => [:tlb_mas1_1_ts_error_latch, :gd]
  port :clk => [:tlb_mas1_1_ts_error_latch, :clk]
  port :rst => [:tlb_mas1_1_ts_error_latch, :rst]
  port :tlb_mas1_1_ts_error_latch_act => [:tlb_mas1_1_ts_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas1_1_ts_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas1_1_ts_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas1_1_ts_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas1_1_ts_error_latch, :sg]
  port :tlb_mas1_1_ts_error_latch_delay_lclkr => [:tlb_mas1_1_ts_error_latch, :delay_lclkr]
  port :tlb_mas1_1_ts_error_latch_mpw1_b => [:tlb_mas1_1_ts_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas1_1_ts_error_latch, :mpw2_b]
  port :tlb_mas1_1_ts_error_latch_scin => [:tlb_mas1_1_ts_error_latch, :scin]
  port :tlb_mas1_1_ts_error_d => [:tlb_mas1_1_ts_error_latch, :din]
  port [:tlb_mas1_1_ts_error_latch, :scout] => :tlb_mas1_1_ts_error_latch_scout
  port [:tlb_mas1_1_ts_error_latch, :dout] => :tlb_mas1_1_ts_error_q

  instance :tlb_mas1_1_tid_error_latch, TriRlmregP54
  port :vdd => [:tlb_mas1_1_tid_error_latch, :vd]
  port :gnd => [:tlb_mas1_1_tid_error_latch, :gd]
  port :clk => [:tlb_mas1_1_tid_error_latch, :clk]
  port :rst => [:tlb_mas1_1_tid_error_latch, :rst]
  port :tlb_mas1_1_tid_error_latch_act => [:tlb_mas1_1_tid_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas1_1_tid_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas1_1_tid_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas1_1_tid_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas1_1_tid_error_latch, :sg]
  port :tlb_mas1_1_tid_error_latch_delay_lclkr => [:tlb_mas1_1_tid_error_latch, :delay_lclkr]
  port :tlb_mas1_1_tid_error_latch_mpw1_b => [:tlb_mas1_1_tid_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas1_1_tid_error_latch, :mpw2_b]
  port :tlb_mas1_1_tid_error_latch_scin => [:tlb_mas1_1_tid_error_latch, :scin]
  port :tlb_mas1_1_tid_error_d => [:tlb_mas1_1_tid_error_latch, :din]
  port [:tlb_mas1_1_tid_error_latch, :scout] => :tlb_mas1_1_tid_error_latch_scout
  port [:tlb_mas1_1_tid_error_latch, :dout] => :tlb_mas1_1_tid_error_q

  instance :tlb_mas2_1_epn_error_latch, TriRlmregP56
  port :vdd => [:tlb_mas2_1_epn_error_latch, :vd]
  port :gnd => [:tlb_mas2_1_epn_error_latch, :gd]
  port :clk => [:tlb_mas2_1_epn_error_latch, :clk]
  port :rst => [:tlb_mas2_1_epn_error_latch, :rst]
  port :tlb_mas2_1_epn_error_latch_act => [:tlb_mas2_1_epn_error_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mas2_1_epn_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mas2_1_epn_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mas2_1_epn_error_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mas2_1_epn_error_latch, :sg]
  port :tlb_mas2_1_epn_error_latch_delay_lclkr => [:tlb_mas2_1_epn_error_latch, :delay_lclkr]
  port :tlb_mas2_1_epn_error_latch_mpw1_b => [:tlb_mas2_1_epn_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mas2_1_epn_error_latch, :mpw2_b]
  port :tlb_mas2_1_epn_error_latch_scin => [:tlb_mas2_1_epn_error_latch, :scin]
  port :tlb_mas2_1_epn_error_d => [:tlb_mas2_1_epn_error_latch, :din]
  port [:tlb_mas2_1_epn_error_latch, :scout] => :tlb_mas2_1_epn_error_latch_scout
  port [:tlb_mas2_1_epn_error_latch, :dout] => :tlb_mas2_1_epn_error_q

  instance :tlb_lper_1_lpn_latch, TriRlmregP69
  port :vdd => [:tlb_lper_1_lpn_latch, :vd]
  port :gnd => [:tlb_lper_1_lpn_latch, :gd]
  port :clk => [:tlb_lper_1_lpn_latch, :clk]
  port :rst => [:tlb_lper_1_lpn_latch, :rst]
  port :tlb_lper_1_lpn_latch_act => [:tlb_lper_1_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_lper_1_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_lper_1_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_lper_1_lpn_latch, :d_mode]
  port :pc_sg_0 => [:tlb_lper_1_lpn_latch, :sg]
  port :tlb_lper_1_lpn_latch_delay_lclkr => [:tlb_lper_1_lpn_latch, :delay_lclkr]
  port :tlb_lper_1_lpn_latch_mpw1_b => [:tlb_lper_1_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_lper_1_lpn_latch, :mpw2_b]
  port :tlb_lper_1_lpn_latch_scin => [:tlb_lper_1_lpn_latch, :scin]
  port :tlb_lper_1_lpn_d => [:tlb_lper_1_lpn_latch, :din]
  port [:tlb_lper_1_lpn_latch, :scout] => :tlb_lper_1_lpn_latch_scout
  port [:tlb_lper_1_lpn_latch, :dout] => :tlb_lper_1_lpn_q

  instance :tlb_lper_1_lps_latch, TriRlmregP14
  port :vdd => [:tlb_lper_1_lps_latch, :vd]
  port :gnd => [:tlb_lper_1_lps_latch, :gd]
  port :clk => [:tlb_lper_1_lps_latch, :clk]
  port :rst => [:tlb_lper_1_lps_latch, :rst]
  port :tlb_lper_1_lps_latch_act => [:tlb_lper_1_lps_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_lper_1_lps_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_lper_1_lps_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_lper_1_lps_latch, :d_mode]
  port :pc_sg_0 => [:tlb_lper_1_lps_latch, :sg]
  port :tlb_lper_1_lps_latch_delay_lclkr => [:tlb_lper_1_lps_latch, :delay_lclkr]
  port :tlb_lper_1_lps_latch_mpw1_b => [:tlb_lper_1_lps_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_lper_1_lps_latch, :mpw2_b]
  port :tlb_lper_1_lps_latch_scin => [:tlb_lper_1_lps_latch, :scin]
  port :tlb_lper_1_lps_d => [:tlb_lper_1_lps_latch, :din]
  port [:tlb_lper_1_lps_latch, :scout] => :tlb_lper_1_lps_latch_scout
  port [:tlb_lper_1_lps_latch, :dout] => :tlb_lper_1_lps_q

  instance :tlb_mmucr1_1_een_latch, TriRlmregP17
  port :vdd => [:tlb_mmucr1_1_een_latch, :vd]
  port :gnd => [:tlb_mmucr1_1_een_latch, :gd]
  port :clk => [:tlb_mmucr1_1_een_latch, :clk]
  port :rst => [:tlb_mmucr1_1_een_latch, :rst]
  port :tlb_mmucr1_1_een_latch_act => [:tlb_mmucr1_1_een_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_mmucr1_1_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_mmucr1_1_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_mmucr1_1_een_latch, :d_mode]
  port :pc_sg_0 => [:tlb_mmucr1_1_een_latch, :sg]
  port :tlb_mmucr1_1_een_latch_delay_lclkr => [:tlb_mmucr1_1_een_latch, :delay_lclkr]
  port :tlb_mmucr1_1_een_latch_mpw1_b => [:tlb_mmucr1_1_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_mmucr1_1_een_latch, :mpw2_b]
  port :tlb_mmucr1_1_een_latch_scin => [:tlb_mmucr1_1_een_latch, :scin]
  port :tlb_mmucr1_1_een_d => [:tlb_mmucr1_1_een_latch, :din]
  port [:tlb_mmucr1_1_een_latch, :scout] => :tlb_mmucr1_1_een_latch_scout
  port [:tlb_mmucr1_1_een_latch, :dout] => :tlb_mmucr1_1_een_q

  instance :ierat_mmucr1_1_een_latch, TriRlmregP14
  port :vdd => [:ierat_mmucr1_1_een_latch, :vd]
  port :gnd => [:ierat_mmucr1_1_een_latch, :gd]
  port :clk => [:ierat_mmucr1_1_een_latch, :clk]
  port :rst => [:ierat_mmucr1_1_een_latch, :rst]
  port :ierat_mmucr1_1_een_latch_act => [:ierat_mmucr1_1_een_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_mmucr1_1_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_mmucr1_1_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_mmucr1_1_een_latch, :d_mode]
  port :pc_sg_0 => [:ierat_mmucr1_1_een_latch, :sg]
  port :ierat_mmucr1_1_een_latch_delay_lclkr => [:ierat_mmucr1_1_een_latch, :delay_lclkr]
  port :ierat_mmucr1_1_een_latch_mpw1_b => [:ierat_mmucr1_1_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_mmucr1_1_een_latch, :mpw2_b]
  port :ierat_mmucr1_1_een_latch_scin => [:ierat_mmucr1_1_een_latch, :scin]
  port :ierat_mmucr1_1_een_d => [:ierat_mmucr1_1_een_latch, :din]
  port [:ierat_mmucr1_1_een_latch, :scout] => :ierat_mmucr1_1_een_latch_scout
  port [:ierat_mmucr1_1_een_latch, :dout] => :ierat_mmucr1_1_een_q

  instance :derat_mmucr1_1_een_latch, TriRlmregP19
  port :vdd => [:derat_mmucr1_1_een_latch, :vd]
  port :gnd => [:derat_mmucr1_1_een_latch, :gd]
  port :clk => [:derat_mmucr1_1_een_latch, :clk]
  port :rst => [:derat_mmucr1_1_een_latch, :rst]
  port :derat_mmucr1_1_een_latch_act => [:derat_mmucr1_1_een_latch, :act]
  port :pc_func_slp_sl_force => [:derat_mmucr1_1_een_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_mmucr1_1_een_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_mmucr1_1_een_latch, :d_mode]
  port :pc_sg_0 => [:derat_mmucr1_1_een_latch, :sg]
  port :derat_mmucr1_1_een_latch_delay_lclkr => [:derat_mmucr1_1_een_latch, :delay_lclkr]
  port :derat_mmucr1_1_een_latch_mpw1_b => [:derat_mmucr1_1_een_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_mmucr1_1_een_latch, :mpw2_b]
  port :derat_mmucr1_1_een_latch_scin => [:derat_mmucr1_1_een_latch, :scin]
  port :derat_mmucr1_1_een_d => [:derat_mmucr1_1_een_latch, :din]
  port [:derat_mmucr1_1_een_latch, :scout] => :derat_mmucr1_1_een_latch_scout
  port [:derat_mmucr1_1_een_latch, :dout] => :derat_mmucr1_1_een_q

  instance :cswitch_latch, TriRlmregP70
  port :vdd => [:cswitch_latch, :vd]
  port :gnd => [:cswitch_latch, :gd]
  port :clk => [:cswitch_latch, :clk]
  port :rst => [:cswitch_latch, :rst]
  port :tiup => [:cswitch_latch, :act]
  port :pc_func_slp_sl_force => [:cswitch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cswitch_latch, :thold_b]
  port :lcb_d_mode_dc => [:cswitch_latch, :d_mode]
  port :pc_sg_0 => [:cswitch_latch, :sg]
  port :cswitch_latch_delay_lclkr => [:cswitch_latch, :delay_lclkr]
  port :cswitch_latch_mpw1_b => [:cswitch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cswitch_latch, :mpw2_b]
  port :cswitch_latch_scin => [:cswitch_latch, :scin]
  port :cswitch_q => [:cswitch_latch, :din]
  port [:cswitch_latch, :scout] => :cswitch_latch_scout
  port [:cswitch_latch, :dout] => :cswitch_q

  instance :cat_emf_act_latch, TriRlmregP13
  port :vdd => [:cat_emf_act_latch, :vd]
  port :gnd => [:cat_emf_act_latch, :gd]
  port :clk => [:cat_emf_act_latch, :clk]
  port :rst => [:cat_emf_act_latch, :rst]
  port :tiup => [:cat_emf_act_latch, :act]
  port :pc_func_slp_sl_force => [:cat_emf_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cat_emf_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:cat_emf_act_latch, :d_mode]
  port :pc_sg_0 => [:cat_emf_act_latch, :sg]
  port :cat_emf_act_latch_delay_lclkr => [:cat_emf_act_latch, :delay_lclkr]
  port :cat_emf_act_latch_mpw1_b => [:cat_emf_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cat_emf_act_latch, :mpw2_b]
  port :cat_emf_act_latch_scin => [:cat_emf_act_latch, :scin]
  port :cat_emf_act_d => [:cat_emf_act_latch, :din]
  port [:cat_emf_act_latch, :scout] => :cat_emf_act_latch_scout
  port [:cat_emf_act_latch, :dout] => :cat_emf_act_q

  instance :spare_a_latch, TriRlmregP26
  port :vdd => [:spare_a_latch, :vd]
  port :gnd => [:spare_a_latch, :gd]
  port :clk => [:spare_a_latch, :clk]
  port :rst => [:spare_a_latch, :rst]
  port :tiup => [:spare_a_latch, :act]
  port :pc_func_slp_sl_force => [:spare_a_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_a_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_a_latch, :d_mode]
  port :pc_sg_0 => [:spare_a_latch, :sg]
  port :spare_a_latch_delay_lclkr => [:spare_a_latch, :delay_lclkr]
  port :spare_a_latch_mpw1_b => [:spare_a_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_a_latch, :mpw2_b]
  port :spare_a_latch_scin => [:spare_a_latch, :scin]
  port :spare_a_q => [:spare_a_latch, :din]
  port [:spare_a_latch, :scout] => :spare_a_latch_scout
  port [:spare_a_latch, :dout] => :spare_a_q

  instance :spare_b_latch, TriRlmregP
  port :vdd => [:spare_b_latch, :vd]
  port :gnd => [:spare_b_latch, :gd]
  port :clk => [:spare_b_latch, :clk]
  port :rst => [:spare_b_latch, :rst]
  port :tiup => [:spare_b_latch, :act]
  port :pc_func_slp_sl_force => [:spare_b_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_b_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_b_latch, :d_mode]
  port :pc_sg_0 => [:spare_b_latch, :sg]
  port :spare_b_latch_delay_lclkr => [:spare_b_latch, :delay_lclkr]
  port :spare_b_latch_mpw1_b => [:spare_b_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_b_latch, :mpw2_b]
  port :spare_b_latch_scin => [:spare_b_latch, :scin]
  port :spare_b_q => [:spare_b_latch, :din]
  port [:spare_b_latch, :scout] => :spare_b_latch_scout
  port [:spare_b_latch, :dout] => :spare_b_q

  instance :iu_mm_ierat_mmucr0_latch, TriRegk71
  port :vdd => [:iu_mm_ierat_mmucr0_latch, :vd]
  port :gnd => [:iu_mm_ierat_mmucr0_latch, :gd]
  port :clk => [:iu_mm_ierat_mmucr0_latch, :clk]
  port :rst => [:iu_mm_ierat_mmucr0_latch, :rst]
  port :tiup => [:iu_mm_ierat_mmucr0_latch, :act]
  port :pc_func_slp_nsl_force => [:iu_mm_ierat_mmucr0_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:iu_mm_ierat_mmucr0_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_mm_ierat_mmucr0_latch, :d_mode]
  port :pc_sg_0 => [:iu_mm_ierat_mmucr0_latch, :sg]
  port :iu_mm_ierat_mmucr0_latch_delay_lclkr => [:iu_mm_ierat_mmucr0_latch, :delay_lclkr]
  port :iu_mm_ierat_mmucr0_latch_mpw1_b => [:iu_mm_ierat_mmucr0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_mm_ierat_mmucr0_latch, :mpw2_b]
  port :iu_mm_ierat_mmucr0_latch_scin => [:iu_mm_ierat_mmucr0_latch, :scin]
  port :iu_mm_ierat_mmucr0 => [:iu_mm_ierat_mmucr0_latch, :din]
  port [:iu_mm_ierat_mmucr0_latch, :scout] => :iu_mm_ierat_mmucr0_latch_scout
  port [:iu_mm_ierat_mmucr0_latch, :dout] => :iu_mm_ierat_mmucr0_q

  instance :xu_mm_derat_mmucr0_latch, TriRegk71
  port :vdd => [:xu_mm_derat_mmucr0_latch, :vd]
  port :gnd => [:xu_mm_derat_mmucr0_latch, :gd]
  port :clk => [:xu_mm_derat_mmucr0_latch, :clk]
  port :rst => [:xu_mm_derat_mmucr0_latch, :rst]
  port :tiup => [:xu_mm_derat_mmucr0_latch, :act]
  port :pc_func_slp_nsl_force => [:xu_mm_derat_mmucr0_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:xu_mm_derat_mmucr0_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_derat_mmucr0_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_derat_mmucr0_latch, :sg]
  port :xu_mm_derat_mmucr0_latch_delay_lclkr => [:xu_mm_derat_mmucr0_latch, :delay_lclkr]
  port :xu_mm_derat_mmucr0_latch_mpw1_b => [:xu_mm_derat_mmucr0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_derat_mmucr0_latch, :mpw2_b]
  port :xu_mm_derat_mmucr0_latch_scin => [:xu_mm_derat_mmucr0_latch, :scin]
  port :xu_mm_derat_mmucr0 => [:xu_mm_derat_mmucr0_latch, :din]
  port [:xu_mm_derat_mmucr0_latch, :scout] => :xu_mm_derat_mmucr0_latch_scout
  port [:xu_mm_derat_mmucr0_latch, :dout] => :xu_mm_derat_mmucr0_q

  instance :iu_mm_ierat_mmucr1_latch, TriRegk72
  port :vdd => [:iu_mm_ierat_mmucr1_latch, :vd]
  port :gnd => [:iu_mm_ierat_mmucr1_latch, :gd]
  port :clk => [:iu_mm_ierat_mmucr1_latch, :clk]
  port :rst => [:iu_mm_ierat_mmucr1_latch, :rst]
  port :tiup => [:iu_mm_ierat_mmucr1_latch, :act]
  port :pc_func_slp_nsl_force => [:iu_mm_ierat_mmucr1_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:iu_mm_ierat_mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_mm_ierat_mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:iu_mm_ierat_mmucr1_latch, :sg]
  port :iu_mm_ierat_mmucr1_latch_delay_lclkr => [:iu_mm_ierat_mmucr1_latch, :delay_lclkr]
  port :iu_mm_ierat_mmucr1_latch_mpw1_b => [:iu_mm_ierat_mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_mm_ierat_mmucr1_latch, :mpw2_b]
  port :iu_mm_ierat_mmucr1_latch_scin => [:iu_mm_ierat_mmucr1_latch, :scin]
  port :iu_mm_ierat_mmucr1 => [:iu_mm_ierat_mmucr1_latch, :din]
  port [:iu_mm_ierat_mmucr1_latch, :scout] => :iu_mm_ierat_mmucr1_latch_scout
  port [:iu_mm_ierat_mmucr1_latch, :dout] => :iu_mm_ierat_mmucr1_q

  instance :xu_mm_derat_mmucr1_latch, TriRegk73
  port :vdd => [:xu_mm_derat_mmucr1_latch, :vd]
  port :gnd => [:xu_mm_derat_mmucr1_latch, :gd]
  port :clk => [:xu_mm_derat_mmucr1_latch, :clk]
  port :rst => [:xu_mm_derat_mmucr1_latch, :rst]
  port :tiup => [:xu_mm_derat_mmucr1_latch, :act]
  port :pc_func_slp_nsl_force => [:xu_mm_derat_mmucr1_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:xu_mm_derat_mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_derat_mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_derat_mmucr1_latch, :sg]
  port :xu_mm_derat_mmucr1_latch_delay_lclkr => [:xu_mm_derat_mmucr1_latch, :delay_lclkr]
  port :xu_mm_derat_mmucr1_latch_mpw1_b => [:xu_mm_derat_mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_derat_mmucr1_latch, :mpw2_b]
  port :xu_mm_derat_mmucr1_latch_scin => [:xu_mm_derat_mmucr1_latch, :scin]
  port :xu_mm_derat_mmucr1 => [:xu_mm_derat_mmucr1_latch, :din]
  port [:xu_mm_derat_mmucr1_latch, :scout] => :xu_mm_derat_mmucr1_latch_scout
  port [:xu_mm_derat_mmucr1_latch, :dout] => :xu_mm_derat_mmucr1_q

  instance :iu_mm_ierat_mmucr1_we_latch, TriRegk60
  port :vdd => [:iu_mm_ierat_mmucr1_we_latch, :vd]
  port :gnd => [:iu_mm_ierat_mmucr1_we_latch, :gd]
  port :clk => [:iu_mm_ierat_mmucr1_we_latch, :clk]
  port :rst => [:iu_mm_ierat_mmucr1_we_latch, :rst]
  port :tiup => [:iu_mm_ierat_mmucr1_we_latch, :act]
  port :pc_func_slp_nsl_force => [:iu_mm_ierat_mmucr1_we_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:iu_mm_ierat_mmucr1_we_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_mm_ierat_mmucr1_we_latch, :d_mode]
  port :pc_sg_0 => [:iu_mm_ierat_mmucr1_we_latch, :sg]
  port :iu_mm_ierat_mmucr1_we_latch_delay_lclkr => [:iu_mm_ierat_mmucr1_we_latch, :delay_lclkr]
  port :iu_mm_ierat_mmucr1_we_latch_mpw1_b => [:iu_mm_ierat_mmucr1_we_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_mm_ierat_mmucr1_we_latch, :mpw2_b]
  port :iu_mm_ierat_mmucr1_we_latch_scin => [:iu_mm_ierat_mmucr1_we_latch, :scin]
  port :iu_mm_ierat_mmucr1_we_d => [:iu_mm_ierat_mmucr1_we_latch, :din]
  port [:iu_mm_ierat_mmucr1_we_latch, :scout] => :iu_mm_ierat_mmucr1_we_latch_scout
  port [:iu_mm_ierat_mmucr1_we_latch, :dout] => :iu_mm_ierat_mmucr1_we_q

  instance :xu_mm_derat_mmucr1_we_latch, TriRegk60
  port :vdd => [:xu_mm_derat_mmucr1_we_latch, :vd]
  port :gnd => [:xu_mm_derat_mmucr1_we_latch, :gd]
  port :clk => [:xu_mm_derat_mmucr1_we_latch, :clk]
  port :rst => [:xu_mm_derat_mmucr1_we_latch, :rst]
  port :tiup => [:xu_mm_derat_mmucr1_we_latch, :act]
  port :pc_func_slp_nsl_force => [:xu_mm_derat_mmucr1_we_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:xu_mm_derat_mmucr1_we_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_derat_mmucr1_we_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_derat_mmucr1_we_latch, :sg]
  port :xu_mm_derat_mmucr1_we_latch_delay_lclkr => [:xu_mm_derat_mmucr1_we_latch, :delay_lclkr]
  port :xu_mm_derat_mmucr1_we_latch_mpw1_b => [:xu_mm_derat_mmucr1_we_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_derat_mmucr1_we_latch, :mpw2_b]
  port :xu_mm_derat_mmucr1_we_latch_scin => [:xu_mm_derat_mmucr1_we_latch, :scin]
  port :xu_mm_derat_mmucr1_we_d => [:xu_mm_derat_mmucr1_we_latch, :din]
  port [:xu_mm_derat_mmucr1_we_latch, :scout] => :xu_mm_derat_mmucr1_we_latch_scout
  port [:xu_mm_derat_mmucr1_we_latch, :dout] => :xu_mm_derat_mmucr1_we_q

  instance :iu_mm_ierat_mmucr0_we_latch, TriRegk60
  port :vdd => [:iu_mm_ierat_mmucr0_we_latch, :vd]
  port :gnd => [:iu_mm_ierat_mmucr0_we_latch, :gd]
  port :clk => [:iu_mm_ierat_mmucr0_we_latch, :clk]
  port :rst => [:iu_mm_ierat_mmucr0_we_latch, :rst]
  port :tiup => [:iu_mm_ierat_mmucr0_we_latch, :act]
  port :pc_func_slp_nsl_force => [:iu_mm_ierat_mmucr0_we_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:iu_mm_ierat_mmucr0_we_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_mm_ierat_mmucr0_we_latch, :d_mode]
  port :pc_sg_0 => [:iu_mm_ierat_mmucr0_we_latch, :sg]
  port :iu_mm_ierat_mmucr0_we_latch_delay_lclkr => [:iu_mm_ierat_mmucr0_we_latch, :delay_lclkr]
  port :iu_mm_ierat_mmucr0_we_latch_mpw1_b => [:iu_mm_ierat_mmucr0_we_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_mm_ierat_mmucr0_we_latch, :mpw2_b]
  port :iu_mm_ierat_mmucr0_we_latch_scin => [:iu_mm_ierat_mmucr0_we_latch, :scin]
  port :iu_mm_ierat_mmucr0_we => [:iu_mm_ierat_mmucr0_we_latch, :din]
  port [:iu_mm_ierat_mmucr0_we_latch, :scout] => :iu_mm_ierat_mmucr0_we_latch_scout
  port [:iu_mm_ierat_mmucr0_we_latch, :dout] => :iu_mm_ierat_mmucr0_we_q

  instance :xu_mm_derat_mmucr0_we_latch, TriRegk60
  port :vdd => [:xu_mm_derat_mmucr0_we_latch, :vd]
  port :gnd => [:xu_mm_derat_mmucr0_we_latch, :gd]
  port :clk => [:xu_mm_derat_mmucr0_we_latch, :clk]
  port :rst => [:xu_mm_derat_mmucr0_we_latch, :rst]
  port :tiup => [:xu_mm_derat_mmucr0_we_latch, :act]
  port :pc_func_slp_nsl_force => [:xu_mm_derat_mmucr0_we_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:xu_mm_derat_mmucr0_we_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_derat_mmucr0_we_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_derat_mmucr0_we_latch, :sg]
  port :xu_mm_derat_mmucr0_we_latch_delay_lclkr => [:xu_mm_derat_mmucr0_we_latch, :delay_lclkr]
  port :xu_mm_derat_mmucr0_we_latch_mpw1_b => [:xu_mm_derat_mmucr0_we_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_derat_mmucr0_we_latch, :mpw2_b]
  port :xu_mm_derat_mmucr0_we_latch_scin => [:xu_mm_derat_mmucr0_we_latch, :scin]
  port :xu_mm_derat_mmucr0_we => [:xu_mm_derat_mmucr0_we_latch, :din]
  port [:xu_mm_derat_mmucr0_we_latch, :scout] => :xu_mm_derat_mmucr0_we_latch_scout
  port [:xu_mm_derat_mmucr0_we_latch, :dout] => :xu_mm_derat_mmucr0_we_q

  instance :fpga_bcfg_gen_mmucfg_47to48_latch, TriRlmregP74
  port :vdd => [:fpga_bcfg_gen_mmucfg_47to48_latch, :vd]
  port :gnd => [:fpga_bcfg_gen_mmucfg_47to48_latch, :gd]
  port :clk => [:fpga_bcfg_gen_mmucfg_47to48_latch, :clk]
  port :rst => [:fpga_bcfg_gen_mmucfg_47to48_latch, :rst]
  port :tiup => [:fpga_bcfg_gen_mmucfg_47to48_latch, :act]
  port :pc_cfg_slp_sl_force => [:fpga_bcfg_gen_mmucfg_47to48_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:fpga_bcfg_gen_mmucfg_47to48_latch, :thold_b]
  port :lcb_d_mode_dc => [:fpga_bcfg_gen_mmucfg_47to48_latch, :d_mode]
  port :pc_sg_0 => [:fpga_bcfg_gen_mmucfg_47to48_latch, :sg]
  port :fpga_bcfg_gen_mmucfg_47to48_latch_delay_lclkr => [:fpga_bcfg_gen_mmucfg_47to48_latch, :delay_lclkr]
  port :fpga_bcfg_gen_mmucfg_47to48_latch_mpw1_b => [:fpga_bcfg_gen_mmucfg_47to48_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:fpga_bcfg_gen_mmucfg_47to48_latch, :mpw2_b]
  port :fpga_bcfg_gen_mmucfg_47to48_latch_scin => [:fpga_bcfg_gen_mmucfg_47to48_latch, :scin]
  port :mmucfg_q => [:fpga_bcfg_gen_mmucfg_47to48_latch, :din]
  port [:fpga_bcfg_gen_mmucfg_47to48_latch, :scout] => :fpga_bcfg_gen_mmucfg_47to48_latch_scout
  port [:fpga_bcfg_gen_mmucfg_47to48_latch, :dout] => :fpga_bcfg_gen_mmucfg_47to48_latch_dout

  instance :fpga_bcfg_gen_tlb0cfg_45to47_latch, TriRlmregP75
  port :vdd => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :vd]
  port :gnd => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :gd]
  port :clk => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :clk]
  port :rst => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :rst]
  port :tiup => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :act]
  port :pc_cfg_slp_sl_force => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :thold_b]
  port :lcb_d_mode_dc => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :d_mode]
  port :pc_sg_0 => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :sg]
  port :fpga_bcfg_gen_tlb0cfg_45to47_latch_delay_lclkr => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :delay_lclkr]
  port :fpga_bcfg_gen_tlb0cfg_45to47_latch_mpw1_b => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :mpw2_b]
  port :fpga_bcfg_gen_tlb0cfg_45to47_latch_scin => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :scin]
  port :tlb0cfg_q => [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :din]
  port [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :scout] => :fpga_bcfg_gen_tlb0cfg_45to47_latch_scout
  port [:fpga_bcfg_gen_tlb0cfg_45to47_latch, :dout] => :fpga_bcfg_gen_tlb0cfg_45to47_latch_dout

  instance :fpga_bcfg_gen_bcfg_spare_latch, TriRlmregP47
  port :vdd => [:fpga_bcfg_gen_bcfg_spare_latch, :vd]
  port :gnd => [:fpga_bcfg_gen_bcfg_spare_latch, :gd]
  port :clk => [:fpga_bcfg_gen_bcfg_spare_latch, :clk]
  port :rst => [:fpga_bcfg_gen_bcfg_spare_latch, :rst]
  port :tiup => [:fpga_bcfg_gen_bcfg_spare_latch, :act]
  port :pc_cfg_slp_sl_force => [:fpga_bcfg_gen_bcfg_spare_latch, :force_t]
  port :pc_cfg_slp_sl_thold_0_b => [:fpga_bcfg_gen_bcfg_spare_latch, :thold_b]
  port :lcb_d_mode_dc => [:fpga_bcfg_gen_bcfg_spare_latch, :d_mode]
  port :pc_sg_0 => [:fpga_bcfg_gen_bcfg_spare_latch, :sg]
  port :fpga_bcfg_gen_bcfg_spare_latch_delay_lclkr => [:fpga_bcfg_gen_bcfg_spare_latch, :delay_lclkr]
  port :fpga_bcfg_gen_bcfg_spare_latch_mpw1_b => [:fpga_bcfg_gen_bcfg_spare_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:fpga_bcfg_gen_bcfg_spare_latch, :mpw2_b]
  port :fpga_bcfg_gen_bcfg_spare_latch_scin => [:fpga_bcfg_gen_bcfg_spare_latch, :scin]
  port :bcfg_spare_q => [:fpga_bcfg_gen_bcfg_spare_latch, :din]
  port [:fpga_bcfg_gen_bcfg_spare_latch, :scout] => :fpga_bcfg_gen_bcfg_spare_latch_scout
  port [:fpga_bcfg_gen_bcfg_spare_latch, :dout] => :bcfg_spare_q

  instance :perv_2to1_reg, TriPlat18
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat18
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_sl, :clkoff_b]
  port :pc_func_sl_thold_0 => [:perv_lcbor_func_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_sl, :act_dis]
  port [:perv_lcbor_func_sl, :force_t] => :pc_func_sl_force
  port [:perv_lcbor_func_sl, :thold_b] => :pc_func_sl_thold_0_b

  instance :perv_lcbor_func_slp_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_slp_sl, :clkoff_b]
  port :pc_func_slp_sl_thold_0 => [:perv_lcbor_func_slp_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_slp_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_lcbor_func_slp_sl, :force_t] => :pc_func_slp_sl_force
  port [:perv_lcbor_func_slp_sl, :thold_b] => :pc_func_slp_sl_thold_0_b

  instance :perv_lcbor_cfg_slp_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_cfg_slp_sl, :clkoff_b]
  port :pc_cfg_slp_sl_thold_0 => [:perv_lcbor_cfg_slp_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_cfg_slp_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_cfg_slp_sl, :act_dis]
  port [:perv_lcbor_cfg_slp_sl, :force_t] => :pc_cfg_slp_sl_force
  port [:perv_lcbor_cfg_slp_sl, :thold_b] => :pc_cfg_slp_sl_thold_0_b

  instance :perv_lcbor_func_slp_nsl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_slp_nsl, :clkoff_b]
  port :pc_func_slp_nsl_thold_0 => [:perv_lcbor_func_slp_nsl, :thold]
  port :pc_fce_0 => [:perv_lcbor_func_slp_nsl, :sg]
  port :tidn => [:perv_lcbor_func_slp_nsl, :act_dis]
  port [:perv_lcbor_func_slp_nsl, :force_t] => :pc_func_slp_nsl_force
  port [:perv_lcbor_func_slp_nsl, :thold_b] => :pc_func_slp_nsl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    spr_val_act <= ((((spr_val_act_q[3] | spr_val_act_q[2]) | spr_val_act_q[1]) | spr_val_act_q[0]) | mmucr2_act_override[1])
    spr_match_act <= ((spr_val_act_q[3] | spr_val_act_q[2]) | mmucr2_act_override[1])
    spr_match_mas_act <= ((spr_val_act_q[3] | spr_val_act_q[2]) | mmucr2_act_override[0])
    spr_mas_data_out_act <= (spr_val_act_q[3] | mmucr2_act_override[0])
    _mas_update_pending_act_1 = (((cat_emf_act_q | tlb_mas_dtlb_error_pending_q) | tlb_mas_itlb_error_pending_q) | tlb_lper_we_pending_q)
    mas_update_pending_act <= (((_mas_update_pending_act_1 | tlb_mmucr1_we_pending_q) | ierat_mmucr1_we_pending_q) | derat_mmucr1_we_pending_q)
    iu_mm_ierat_mmucr1_we_d <= iu_mm_ierat_mmucr1_we
    xu_mm_derat_mmucr1_we_d <= xu_mm_derat_mmucr1_we
    cp_flush_p1_d <= cp_flush_q
    cp_flush_p1 <= cp_flush_p1_q
    spr_val_flushed <= reduce_or(spr_etid_flushed)
    spr_val_in_flushed <= reduce_or(spr_etid_in_flushed)
    spr_val_int_flushed <= reduce_or(spr_etid_int_flushed)
    spr_etid_in_d <= xu_mm_slowspr_etid
    spr_addr_in_d <= xu_mm_slowspr_addr
    spr_addr_in_clone_d <= xu_mm_slowspr_addr
    spr_data_in_d <= xu_mm_slowspr_data
    spr_etid_int_d <= spr_etid_in_q
    spr_addr_int_d <= spr_addr_in_q
    spr_data_int_d <= spr_data_in_q
    _spr_match_any_mmu_2 = (((spr_addr_in_q == lit(48, width: 10)) | (spr_addr_in_q == lit(0x3fc, width: 10))) | (spr_addr_in_q == lit(0x3fd, width: 10)))
    _spr_match_any_mmu_3 = ((_spr_match_any_mmu_2 | (spr_addr_in_q == lit(0x3fe, width: 10))) | (spr_addr_in_q == lit(0x3ff, width: 10)))
    _spr_match_any_mmu_4 = ((_spr_match_any_mmu_3 | (spr_addr_in_q == lit(0x152, width: 10))) | (spr_addr_in_q == lit(0x394, width: 10)))
    _spr_match_any_mmu_5 = ((_spr_match_any_mmu_4 | (spr_addr_in_q == lit(0x395, width: 10))) | (spr_addr_in_clone_q == lit(0x270, width: 10)))
    _spr_match_any_mmu_6 = ((_spr_match_any_mmu_5 | (spr_addr_in_clone_q == lit(0x271, width: 10))) | (spr_addr_in_clone_q == lit(0x272, width: 10)))
    _spr_match_any_mmu_7 = ((_spr_match_any_mmu_6 | (spr_addr_in_clone_q == lit(0x273, width: 10))) | (spr_addr_in_clone_q == lit(0x274, width: 10)))
    _spr_match_any_mmu_8 = ((_spr_match_any_mmu_7 | (spr_addr_in_clone_q == lit(0x153, width: 10))) | (spr_addr_in_clone_q == lit(0x276, width: 10)))
    _spr_match_any_mmu_9 = ((_spr_match_any_mmu_8 | (spr_addr_in_clone_q == lit(0x3b0, width: 10))) | (spr_addr_in_clone_q == lit(0x155, width: 10)))
    _spr_match_any_mmu_10 = ((_spr_match_any_mmu_9 | (spr_addr_in_clone_q == lit(0x277, width: 10))) | (spr_addr_in_clone_q == lit(0x175, width: 10)))
    _spr_match_any_mmu_11 = ((_spr_match_any_mmu_10 | (spr_addr_in_clone_q == lit(0x15c, width: 10))) | (spr_addr_in_clone_q == lit(0x174, width: 10)))
    _spr_match_any_mmu_12 = ((_spr_match_any_mmu_11 | (spr_addr_in_clone_q == lit(0x15d, width: 10))) | (spr_addr_in_clone_q == lit(0x3f7, width: 10)))
    _spr_match_any_mmu_13 = ((_spr_match_any_mmu_12 | (spr_addr_in_clone_q == lit(0x3f4, width: 10))) | (spr_addr_in_clone_q == lit(0x2b0, width: 10)))
    _spr_match_any_mmu_14 = ((_spr_match_any_mmu_13 | (spr_addr_in_clone_q == lit(0x158, width: 10))) | (spr_addr_in_clone_q == lit(0x156, width: 10)))
    _spr_match_any_mmu_15 = ((_spr_match_any_mmu_14 | (spr_addr_in_clone_q == lit(0x157, width: 10))) | (spr_addr_in_clone_q == lit(0x15e, width: 10)))
    _spr_match_any_mmu_16 = ((_spr_match_any_mmu_15 | (spr_addr_in_clone_q == lit(56, width: 10))) | (spr_addr_in_clone_q == lit(57, width: 10)))
    spr_match_any_mmu <= (spr_ctl_in_q[2] & _spr_match_any_mmu_16)
    spr_match_pid0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_q == lit(48, width: 10)))
    spr_match_mmucr0_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_q == lit(0x3fc, width: 10)))
    spr_match_mmucr3_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_q == lit(0x3ff, width: 10)))
    spr_match_pid1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_q == lit(48, width: 10)))
    spr_match_mmucr0_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_q == lit(0x3fc, width: 10)))
    spr_match_mmucr3_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_q == lit(0x3ff, width: 10)))
    spr_match_mmucr1 <= (spr_ctl_in_q[2] & (spr_addr_in_q == lit(0x3fd, width: 10)))
    spr_match_mmucr2 <= (spr_ctl_in_q[2] & (spr_addr_in_q == lit(0x3fe, width: 10)))
    spr_match_lpidr <= (spr_ctl_in_q[2] & (spr_addr_in_q == lit(0x152, width: 10)))
    spr_match_mesr1 <= (spr_ctl_in_q[2] & (spr_addr_in_q == lit(0x394, width: 10)))
    spr_match_mesr2 <= (spr_ctl_in_q[2] & (spr_addr_in_q == lit(0x395, width: 10)))
    spr_match_mmucsr0 <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x3f4, width: 10)))
    spr_match_mmucfg <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x3f7, width: 10)))
    spr_match_tlb0cfg <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x2b0, width: 10)))
    spr_match_tlb0ps <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x158, width: 10)))
    spr_match_lratcfg <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x156, width: 10)))
    spr_match_lratps <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x157, width: 10)))
    spr_match_eptcfg <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x15e, width: 10)))
    spr_match_lper_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(56, width: 10)))
    spr_match_lperu_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(57, width: 10)))
    spr_match_lper_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(56, width: 10)))
    spr_match_lperu_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(57, width: 10)))
    _spr_match_any_mas_17 = ((spr_addr_in_clone_q == lit(0x270, width: 10)) | (spr_addr_in_clone_q == lit(0x271, width: 10)))
    _spr_match_any_mas_18 = ((_spr_match_any_mas_17 | (spr_addr_in_clone_q == lit(0x272, width: 10))) | (spr_addr_in_clone_q == lit(0x277, width: 10)))
    _spr_match_any_mas_19 = ((_spr_match_any_mas_18 | (spr_addr_in_clone_q == lit(0x273, width: 10))) | (spr_addr_in_clone_q == lit(0x274, width: 10)))
    _spr_match_any_mas_20 = ((_spr_match_any_mas_19 | (spr_addr_in_clone_q == lit(0x153, width: 10))) | (spr_addr_in_clone_q == lit(0x276, width: 10)))
    _spr_match_any_mas_21 = ((_spr_match_any_mas_20 | (spr_addr_in_clone_q == lit(0x3b0, width: 10))) | (spr_addr_in_clone_q == lit(0x155, width: 10)))
    _spr_match_any_mas_22 = ((_spr_match_any_mas_21 | (spr_addr_in_clone_q == lit(0x175, width: 10))) | (spr_addr_in_clone_q == lit(0x15c, width: 10)))
    _spr_match_any_mas_23 = ((_spr_match_any_mas_22 | (spr_addr_in_clone_q == lit(0x174, width: 10))) | (spr_addr_in_clone_q == lit(0x15d, width: 10)))
    spr_match_any_mas <= (spr_ctl_in_q[2] & _spr_match_any_mas_23)
    spr_match_mas0_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x270, width: 10)))
    spr_match_mas1_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x271, width: 10)))
    spr_match_mas2_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x272, width: 10)))
    spr_match_mas2u_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x277, width: 10)))
    spr_match_mas3_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x273, width: 10)))
    spr_match_mas4_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x274, width: 10)))
    spr_match_mas5_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x153, width: 10)))
    spr_match_mas6_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x276, width: 10)))
    spr_match_mas7_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x3b0, width: 10)))
    spr_match_mas8_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x155, width: 10)))
    spr_match_mas01_64b_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x175, width: 10)))
    spr_match_mas56_64b_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x15c, width: 10)))
    spr_match_mas73_64b_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x174, width: 10)))
    spr_match_mas81_64b_0 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(0, width: 2))) & (spr_addr_in_clone_q == lit(0x15d, width: 10)))
    spr_match_mas0_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x270, width: 10)))
    spr_match_mas1_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x271, width: 10)))
    spr_match_mas2_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x272, width: 10)))
    spr_match_mas2u_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x277, width: 10)))
    spr_match_mas3_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x273, width: 10)))
    spr_match_mas4_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x274, width: 10)))
    spr_match_mas5_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x153, width: 10)))
    spr_match_mas6_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x276, width: 10)))
    spr_match_mas7_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x3b0, width: 10)))
    spr_match_mas8_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x155, width: 10)))
    spr_match_mas01_64b_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x175, width: 10)))
    spr_match_mas56_64b_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x15c, width: 10)))
    spr_match_mas73_64b_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x174, width: 10)))
    spr_match_mas81_64b_1 <= ((spr_ctl_in_q[2] & (spr_etid_in_q == lit(1, width: 2))) & (spr_addr_in_clone_q == lit(0x15d, width: 10)))
    spr_match_mas2_64b <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x272, width: 10)))
    spr_match_mas01_64b <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x175, width: 10)))
    spr_match_mas56_64b <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x15c, width: 10)))
    spr_match_mas73_64b <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x174, width: 10)))
    spr_match_mas81_64b <= (spr_ctl_in_q[2] & (spr_addr_in_clone_q == lit(0x15d, width: 10)))
    spr_match_64b <= ((((spr_match_mas2_64b | spr_match_mas01_64b) | spr_match_mas56_64b) | spr_match_mas73_64b) | spr_match_mas81_64b)
    pid0_d <= mux(((spr_match_pid0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13..0], pid0_q)
    pid1_d <= mux(((spr_match_pid1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13..0], pid1_q)
    _mmucr0_0_d_24 = cat(
      spr_data_int_q[31], reduce_or(spr_data_int_q[13..0]), spr_data_int_q[29..26],
      spr_data_int_q[13..0]
    )
    _mmucr0_0_d_25 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_0_q[13..12], xu_mm_derat_mmucr0_q[11..0]
    )
    _mmucr0_0_d_26 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), xu_mm_derat_mmucr0_q[13..12], mmucr0_0_q[11..8],
      xu_mm_derat_mmucr0_q[7..0]
    )
    _mmucr0_0_d_27 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_0_q[13..8], xu_mm_derat_mmucr0_q[7..0]
    )
    _mmucr0_0_d_28 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_0_q[13..12], iu_mm_ierat_mmucr0_q[11..0]
    )
    _mmucr0_0_d_29 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), iu_mm_ierat_mmucr0_q[13..12], mmucr0_0_q[11..8],
      iu_mm_ierat_mmucr0_q[7..0]
    )
    _mmucr0_0_d_30 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(2, width: 2), mmucr0_0_q[13..8], iu_mm_ierat_mmucr0_q[7..0]
    )
    _mmucr0_0_d_31 = mux(((iu_mm_ierat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(3, width: 2))), cat(iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), iu_mm_ierat_mmucr0_q[13..0]), mux((iu_mm_ierat_mmucr0_we_q[1] == lit(1, width: 1)), _mmucr0_0_d_30, mmucr0_0_q))
    _mmucr0_0_d_32 = mux(((iu_mm_ierat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(2, width: 2))), _mmucr0_0_d_29, _mmucr0_0_d_31)
    _mmucr0_0_d_33 = mux(((iu_mm_ierat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(1, width: 2))), _mmucr0_0_d_28, _mmucr0_0_d_32)
    _mmucr0_0_d_34 = mux(((xu_mm_derat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(3, width: 2))), cat(xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), xu_mm_derat_mmucr0_q[13..0]), mux((xu_mm_derat_mmucr0_we_q[1] == lit(1, width: 1)), _mmucr0_0_d_27, _mmucr0_0_d_33))
    _mmucr0_0_d_35 = mux(((xu_mm_derat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(2, width: 2))), _mmucr0_0_d_26, _mmucr0_0_d_34)
    _mmucr0_0_d_36 = mux(((xu_mm_derat_mmucr0_we_q[1] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(1, width: 2))), _mmucr0_0_d_25, _mmucr0_0_d_35)
    mmucr0_0_d <= mux(((spr_match_mmucr0_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), _mmucr0_0_d_24, _mmucr0_0_d_36)
    _mmucr0_1_d_37 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_1_q[13..12], xu_mm_derat_mmucr0_q[11..0]
    )
    _mmucr0_1_d_38 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), xu_mm_derat_mmucr0_q[13..12], mmucr0_1_q[11..8],
      xu_mm_derat_mmucr0_q[7..0]
    )
    _mmucr0_1_d_39 = cat(
      xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_1_q[13..8], xu_mm_derat_mmucr0_q[7..0]
    )
    _mmucr0_1_d_40 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), mmucr0_1_q[13..12], iu_mm_ierat_mmucr0_q[11..0]
    )
    _mmucr0_1_d_41 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), iu_mm_ierat_mmucr0_q[13..12], mmucr0_1_q[11..8],
      iu_mm_ierat_mmucr0_q[7..0]
    )
    _mmucr0_1_d_42 = cat(
      iu_mm_ierat_mmucr0_q[17..14], lit(2, width: 2), mmucr0_1_q[13..8], iu_mm_ierat_mmucr0_q[7..0]
    )
    _mmucr0_1_d_43 = mux(((iu_mm_ierat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(3, width: 2))), cat(iu_mm_ierat_mmucr0_q[17..14], lit(3, width: 2), iu_mm_ierat_mmucr0_q[13..0]), mux((iu_mm_ierat_mmucr0_we_q[0] == lit(1, width: 1)), _mmucr0_1_d_42, mmucr0_1_q))
    _mmucr0_1_d_44 = mux(((iu_mm_ierat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(2, width: 2))), _mmucr0_1_d_41, _mmucr0_1_d_43)
    _mmucr0_1_d_45 = mux(((iu_mm_ierat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[19..18] == lit(1, width: 2))), _mmucr0_1_d_40, _mmucr0_1_d_44)
    _mmucr0_1_d_46 = mux(((xu_mm_derat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(3, width: 2))), cat(xu_mm_derat_mmucr0_q[17..14], lit(3, width: 2), xu_mm_derat_mmucr0_q[13..0]), mux((xu_mm_derat_mmucr0_we_q[0] == lit(1, width: 1)), _mmucr0_1_d_39, _mmucr0_1_d_45))
    _mmucr0_1_d_47 = mux(((xu_mm_derat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(2, width: 2))), _mmucr0_1_d_38, _mmucr0_1_d_46)
    _mmucr0_1_d_48 = mux(((xu_mm_derat_mmucr0_we_q[0] == lit(1, width: 1)) & (mmucr1_q[17..16] == lit(1, width: 2))), _mmucr0_1_d_37, _mmucr0_1_d_47)
    mmucr0_1_d <= mux(((spr_match_mmucr0_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), _mmucr0_0_d_24, _mmucr0_1_d_48)
    mmucr2_d <= mux(((spr_match_mmucr2_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..0], mmucr2_q)
    _mmucr3_0_d_49 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) | (tlb_mas_tlbre == lit(1, width: 1))) & (tlb_mas_thdid[1] == lit(1, width: 1)))
    _mmucr3_0_d_50 = cat(
      tlb_mmucr3_x, tlb_mmucr3_rc, tlb_mmucr3_extclass, tlb_mmucr3_class, tlb_mmucr3_wlc,
      tlb_mmucr3_resvattr, lit(0, width: 1), tlb_mmucr3_thdid[3..2], lit(0, width: 1).replicate(2)
    )
    _mmucr3_0_d_51 = (((lrat_mas_tlbsx_hit == lit(1, width: 1)) | (lrat_mas_tlbre == lit(1, width: 1))) & (lrat_mas_thdid[1] == lit(1, width: 1)))
    _mmucr3_0_d_52 = cat(
      lrat_mmucr3_x, lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), lit(0, width: 2),
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), lit(1, width: 1).replicate(2),
      lit(0, width: 1).replicate(2)
    )
    mmucr3_0_d <= mux(((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), cat(spr_data_int_q[14..2], lit(0, width: 1).replicate(2)), mux(_mmucr3_0_d_49, _mmucr3_0_d_50, mux(_mmucr3_0_d_51, _mmucr3_0_d_52, mmucr3_0_q)))
    _mmucr3_1_d_53 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) | (tlb_mas_tlbre == lit(1, width: 1))) & (tlb_mas_thdid[0] == lit(1, width: 1)))
    _mmucr3_1_d_54 = (((lrat_mas_tlbsx_hit == lit(1, width: 1)) | (lrat_mas_tlbre == lit(1, width: 1))) & (lrat_mas_thdid[0] == lit(1, width: 1)))
    mmucr3_1_d <= mux(((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), cat(spr_data_int_q[14..2], lit(0, width: 1).replicate(2)), mux(_mmucr3_1_d_53, _mmucr3_0_d_50, mux(_mmucr3_1_d_54, _mmucr3_0_d_52, mmucr3_1_q)))
    lpidr_d <= mux(((spr_match_lpidr_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[7..0], lpidr_q)
    mesr1_d <= mux(((spr_match_mesr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..8], mesr1_q)
    mesr2_d <= mux(((spr_match_mesr2_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..8], mesr2_q)
    _mmucsr0_tlb0fi_d_55 = (((mmucsr0_tlb0fi_q == lit(0, width: 1)) & (spr_match_mmucsr0_q == lit(1, width: 1))) & (spr_ctl_int_q[1] == lit(0, width: 1)))
    mmucsr0_tlb0fi_d <= mux((_mmucsr0_tlb0fi_d_55 & (spr_data_int_q[2] == lit(1, width: 1))), lit(1, width: 1), mux((mmq_inval_tlb0fi_done == lit(1, width: 1)), lit(0, width: 1), mmucsr0_tlb0fi_q))
    cp_mm_except_taken_t0_d <= cp_mm_except_taken_t0
    _tlb_mas1_0_ts_error_d_56 = (((tlb_mas_dtlb_error == lit(1, width: 1)) | (tlb_mas_itlb_error == lit(1, width: 1))) & (tlb_mas_thdid[1] == lit(1, width: 1)))
    tlb_mas1_0_ts_error_d <= mux(_tlb_mas1_0_ts_error_d_56, tlb_mas1_ts_error, tlb_mas1_0_ts_error_q)
    tlb_mas1_0_tid_error_d <= mux(_tlb_mas1_0_ts_error_d_56, tlb_mas1_tid_error, tlb_mas1_0_tid_error_q)
    tlb_mas2_0_epn_error_d <= mux(_tlb_mas1_0_ts_error_d_56, tlb_mas2_epn_error, tlb_mas2_0_epn_error_q)
    tlb_lper_0_lpn_d <= mux((tlb_lper_we[1] == lit(1, width: 1)), tlb_lper_lpn, tlb_lper_0_lpn_q)
    tlb_lper_0_lps_d <= mux((tlb_lper_we[1] == lit(1, width: 1)), tlb_lper_lps, tlb_lper_0_lps_q)
    _tlb_mmucr1_0_een_d_57 = (((tlb_mmucr1_we_pending_q[1] == lit(0, width: 1)) & (tlb_mmucr1_we == lit(1, width: 1))) & (tlb_mas_thdid[1] == lit(1, width: 1)))
    tlb_mmucr1_0_een_d <= mux(_tlb_mmucr1_0_een_d_57, tlb_mmucr1_een, tlb_mmucr1_0_een_q)
    _ierat_mmucr1_0_een_d_58 = ((ierat_mmucr1_we_pending_q[1] == lit(0, width: 1)) & (iu_mm_ierat_mmucr1_we_q[1] == lit(1, width: 1)))
    ierat_mmucr1_0_een_d <= mux(_ierat_mmucr1_0_een_d_58, iu_mm_ierat_mmucr1_q, ierat_mmucr1_0_een_q)
    _derat_mmucr1_0_een_d_59 = ((derat_mmucr1_we_pending_q[1] == lit(0, width: 1)) & (xu_mm_derat_mmucr1_we_q[1] == lit(1, width: 1)))
    derat_mmucr1_0_een_d <= mux(_derat_mmucr1_0_een_d_59, xu_mm_derat_mmucr1_q, derat_mmucr1_0_een_q)
    tlb_mas1_0_ts_error_upd <= tlb_mas1_0_ts_error_q
    tlb_mas1_0_tid_error_upd <= tlb_mas1_0_tid_error_q
    tlb_mas2_0_epn_error_upd <= tlb_mas2_0_epn_error_q
    tlb_lper_0_lpn_upd <= tlb_lper_0_lpn_q
    tlb_lper_0_lps_upd <= tlb_lper_0_lps_q
    tlb_mmucr1_0_een_upd <= tlb_mmucr1_0_een_q
    ierat_mmucr1_0_een_upd <= ierat_mmucr1_0_een_q
    derat_mmucr1_0_een_upd <= derat_mmucr1_0_een_q
    cp_mm_except_taken_t1_d <= cp_mm_except_taken_t1
    _tlb_mas1_1_ts_error_d_60 = (((tlb_mas_dtlb_error == lit(1, width: 1)) | (tlb_mas_itlb_error == lit(1, width: 1))) & (tlb_mas_thdid[0] == lit(1, width: 1)))
    tlb_mas1_1_ts_error_d <= mux(_tlb_mas1_1_ts_error_d_60, tlb_mas1_ts_error, tlb_mas1_1_ts_error_q)
    tlb_mas1_1_tid_error_d <= mux(_tlb_mas1_1_ts_error_d_60, tlb_mas1_tid_error, tlb_mas1_1_tid_error_q)
    tlb_mas2_1_epn_error_d <= mux(_tlb_mas1_1_ts_error_d_60, tlb_mas2_epn_error, tlb_mas2_1_epn_error_q)
    tlb_lper_1_lpn_d <= mux((tlb_lper_we[0] == lit(1, width: 1)), tlb_lper_lpn, tlb_lper_1_lpn_q)
    tlb_lper_1_lps_d <= mux((tlb_lper_we[0] == lit(1, width: 1)), tlb_lper_lps, tlb_lper_1_lps_q)
    _tlb_mmucr1_1_een_d_61 = (((tlb_mmucr1_we_pending_q[0] == lit(0, width: 1)) & (tlb_mmucr1_we == lit(1, width: 1))) & (tlb_mas_thdid[0] == lit(1, width: 1)))
    tlb_mmucr1_1_een_d <= mux(_tlb_mmucr1_1_een_d_61, tlb_mmucr1_een, tlb_mmucr1_1_een_q)
    _ierat_mmucr1_1_een_d_62 = ((ierat_mmucr1_we_pending_q[0] == lit(0, width: 1)) & (iu_mm_ierat_mmucr1_we_q[0] == lit(1, width: 1)))
    ierat_mmucr1_1_een_d <= mux(_ierat_mmucr1_1_een_d_62, iu_mm_ierat_mmucr1_q, ierat_mmucr1_1_een_q)
    _derat_mmucr1_1_een_d_63 = ((derat_mmucr1_we_pending_q[0] == lit(0, width: 1)) & (xu_mm_derat_mmucr1_we_q[0] == lit(1, width: 1)))
    derat_mmucr1_1_een_d <= mux(_derat_mmucr1_1_een_d_63, xu_mm_derat_mmucr1_q, derat_mmucr1_1_een_q)
    tlb_mas1_1_ts_error_upd <= tlb_mas1_1_ts_error_q
    tlb_mas1_1_tid_error_upd <= tlb_mas1_1_tid_error_q
    tlb_mas2_1_epn_error_upd <= tlb_mas2_1_epn_error_q
    tlb_lper_1_lpn_upd <= tlb_lper_1_lpn_q
    tlb_lper_1_lps_upd <= tlb_lper_1_lps_q
    tlb_mmucr1_1_een_upd <= tlb_mmucr1_1_een_q
    ierat_mmucr1_1_een_upd <= ierat_mmucr1_1_een_q
    derat_mmucr1_1_een_upd <= derat_mmucr1_1_een_q
    lper_0_lps_d <= mux(((spr_match_lper_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[3..0], mux((tlb_lper_we_upd_1_1 == lit(1, width: 1)), tlb_lper_0_lps_upd, lper_0_lps_q))
    lper_1_lps_d <= mux(((spr_match_lper_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[3..0], mux((tlb_lper_we_upd_0_0 == lit(1, width: 1)), tlb_lper_1_lps_upd, lper_1_lps_q))
    _mas1_0_v_d_64 = (((spr_match_mas1_0_q == lit(1, width: 1)) | (spr_match_mas01_64b_0_q == lit(1, width: 1))) | (spr_match_mas81_64b_0_q == lit(1, width: 1)))
    _mas1_0_v_d_65 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))) | (tlb_mas_dtlb_error_upd_1_1 == lit(1, width: 1)))
    _mas1_0_v_d_66 = mux(((lrat_mas_tlbre == lit(1, width: 1)) & (lrat_mas_thdid[1] == lit(1, width: 1))), lrat_mas1_v, mas1_0_v_q)
    _mas1_0_v_d_67 = mux(((lrat_mas_tlbsx_hit == lit(1, width: 1)) & (lrat_mas_thdid[1] == lit(1, width: 1))), lit(1, width: 1), _mas1_0_v_d_66)
    _mas1_0_v_d_68 = mux(((lrat_mas_tlbsx_miss == lit(1, width: 1)) & (lrat_mas_thdid[1] == lit(1, width: 1))), lit(0, width: 1), _mas1_0_v_d_67)
    _mas1_0_v_d_69 = mux(((tlb_mas_tlbre == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))), tlb_mas1_v, _mas1_0_v_d_68)
    _mas1_0_v_d_70 = mux((_mas1_0_v_d_65 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(1, width: 1), _mas1_0_v_d_69)
    _mas1_0_v_d_71 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))), lit(0, width: 1), _mas1_0_v_d_70)
    mas1_0_v_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas1_0_v_d_71)
    _mas1_0_iprot_d_72 = (((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))) | (tlb_mas_dtlb_error_upd_1_1 == lit(1, width: 1)))
    _mas1_0_iprot_d_73 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 1), mux(_mmucr3_0_d_49, tlb_mas1_iprot, mux(_mmucr3_0_d_51, lit(0, width: 1), mas1_0_iprot_q)))
    mas1_0_iprot_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[30], _mas1_0_iprot_d_73)
    _mas1_0_tid_d_74 = ((tlb_mas_dtlb_error_upd_1_1 == lit(1, width: 1)) | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1)))
    _mas1_0_tid_d_75 = mux(_mas1_0_tid_d_74, tlb_mas1_0_tid_error_upd, mux(_mmucr3_0_d_49, tlb_mas1_tid, mux(_mmucr3_0_d_51, lit(0, width: 14), mas1_0_tid_q)))
    _mas1_0_tid_d_76 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))), mas6_0_spid_q, _mas1_0_tid_d_75)
    mas1_0_tid_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[29..16], _mas1_0_tid_d_76)
    _mas1_0_ind_d_77 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), mas4_0_indd_q, mux(_mmucr3_0_d_49, tlb_mas1_ind, mux(_mmucr3_0_d_51, lit(0, width: 1), mas1_0_ind_q)))
    mas1_0_ind_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13], _mas1_0_ind_d_77)
    _mas1_0_ts_d_78 = mux(_mas1_0_tid_d_74, tlb_mas1_0_ts_error_upd, mux(_mmucr3_0_d_49, tlb_mas1_ts, mux(_mmucr3_0_d_51, lit(0, width: 1), mas1_0_ts_q)))
    _mas1_0_ts_d_79 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))), mas6_0_sas_q, _mas1_0_ts_d_78)
    mas1_0_ts_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[12], _mas1_0_ts_d_79)
    _mas1_0_tsize_d_80 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), mas4_0_tsized_q, mux(_mmucr3_0_d_49, tlb_mas1_tsize, mux(_mmucr3_0_d_51, lrat_mas1_tsize, mas1_0_tsize_q)))
    mas1_0_tsize_d <= mux((_mas1_0_v_d_64 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[11..8], _mas1_0_tsize_d_80)
    _mas2_0_wimge_d_81 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), mas4_0_wimged_q, mux(_mmucr3_0_d_49, tlb_mas2_wimge, mux(_mmucr3_0_d_51, lit(0, width: 5), mas2_0_wimge_q)))
    mas2_0_wimge_d <= mux(((spr_match_mas2_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[4..0], _mas2_0_wimge_d_81)
    _mas3_0_rpnl_d_82 = (((spr_match_mas3_0_q == lit(1, width: 1)) | (spr_match_mas73_64b_0_q == lit(1, width: 1))) & (spr_ctl_int_q[1] == lit(0, width: 1)))
    _mas3_0_rpnl_d_83 = mux(_mmucr3_0_d_49, cat(tlb_mas3_rpnl, (tlb_mas3_usxwr[0] & tlb_mas1_ind)), mux(_mmucr3_0_d_51, cat(lrat_mas3_rpnl, lit(0, width: 1)), mas3_0_rpnl_q))
    _mas3_0_rpnl_d_84 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 21), _mas3_0_rpnl_d_83)
    mas3_0_rpnl_d <= mux(_mas3_0_rpnl_d_82, spr_data_int_q[31..11], _mas3_0_rpnl_d_84)
    _mas3_0_ubits_d_85 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 4), mux(_mmucr3_0_d_49, tlb_mas3_ubits, mux(_mmucr3_0_d_51, lit(0, width: 4), mas3_0_ubits_q)))
    mas3_0_ubits_d <= mux(_mas3_0_rpnl_d_82, spr_data_int_q[9..6], _mas3_0_ubits_d_85)
    _mas3_0_usxwr_d_86 = mux(_mmucr3_0_d_49, cat(tlb_mas3_usxwr[5..1], (tlb_mas3_usxwr[0] & (~tlb_mas1_ind))), mux(_mmucr3_0_d_51, lit(0, width: 6), mas3_0_usxwr_q))
    _mas3_0_usxwr_d_87 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 6), _mas3_0_usxwr_d_86)
    mas3_0_usxwr_d <= mux(_mas3_0_rpnl_d_82, spr_data_int_q[5..0], _mas3_0_usxwr_d_87)
    mas4_0_indd_d <= mux(((spr_match_mas4_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[15], mas4_0_indd_q)
    mas4_0_tsized_d <= mux(((spr_match_mas4_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[11..8], mas4_0_tsized_q)
    mas4_0_wimged_d <= mux(((spr_match_mas4_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[4..0], mas4_0_wimged_q)
    _mas6_0_spid_d_88 = (((spr_match_mas6_0_q == lit(1, width: 1)) | (spr_match_mas56_64b_0_q == lit(1, width: 1))) & (spr_ctl_int_q[1] == lit(0, width: 1)))
    mas6_0_spid_d <= mux(_mas6_0_spid_d_88, spr_data_int_q[29..16], mux(_mas1_0_tid_d_74, tlb_mas1_0_tid_error_upd, mas6_0_spid_q))
    mas6_0_isize_d <= mux(_mas6_0_spid_d_88, spr_data_int_q[11..8], mux(_mas1_0_tid_d_74, mas4_0_tsized_q, mas6_0_isize_q))
    mas6_0_sind_d <= mux(_mas6_0_spid_d_88, spr_data_int_q[1], mux(_mas1_0_tid_d_74, mas4_0_indd_q, mas6_0_sind_q))
    mas6_0_sas_d <= mux(_mas6_0_spid_d_88, spr_data_int_q[0], mux(_mas1_0_tid_d_74, tlb_mas1_0_ts_error_upd, mas6_0_sas_q))
    _mas1_1_v_d_89 = (((spr_match_mas1_1_q == lit(1, width: 1)) | (spr_match_mas01_64b_1_q == lit(1, width: 1))) | (spr_match_mas81_64b_1_q == lit(1, width: 1)))
    _mas1_1_v_d_90 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))) | (tlb_mas_dtlb_error_upd_0_0 == lit(1, width: 1)))
    _mas1_1_v_d_91 = mux(((lrat_mas_tlbre == lit(1, width: 1)) & (lrat_mas_thdid[0] == lit(1, width: 1))), lrat_mas1_v, mas1_1_v_q)
    _mas1_1_v_d_92 = mux(((lrat_mas_tlbsx_hit == lit(1, width: 1)) & (lrat_mas_thdid[0] == lit(1, width: 1))), lit(1, width: 1), _mas1_1_v_d_91)
    _mas1_1_v_d_93 = mux(((lrat_mas_tlbsx_miss == lit(1, width: 1)) & (lrat_mas_thdid[0] == lit(1, width: 1))), lit(0, width: 1), _mas1_1_v_d_92)
    _mas1_1_v_d_94 = mux(((tlb_mas_tlbre == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))), tlb_mas1_v, _mas1_1_v_d_93)
    _mas1_1_v_d_95 = mux((_mas1_1_v_d_90 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(1, width: 1), _mas1_1_v_d_94)
    _mas1_1_v_d_96 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))), lit(0, width: 1), _mas1_1_v_d_95)
    mas1_1_v_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas1_1_v_d_96)
    _mas1_1_iprot_d_97 = (((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))) | (tlb_mas_dtlb_error_upd_0_0 == lit(1, width: 1)))
    _mas1_1_iprot_d_98 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 1), mux(_mmucr3_1_d_53, tlb_mas1_iprot, mux(_mmucr3_1_d_54, lit(0, width: 1), mas1_1_iprot_q)))
    mas1_1_iprot_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[30], _mas1_1_iprot_d_98)
    _mas1_1_tid_d_99 = ((tlb_mas_dtlb_error_upd_0_0 == lit(1, width: 1)) | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1)))
    _mas1_1_tid_d_100 = mux(_mas1_1_tid_d_99, tlb_mas1_1_tid_error_upd, mux(_mmucr3_1_d_53, tlb_mas1_tid, mux(_mmucr3_1_d_54, lit(0, width: 14), mas1_1_tid_q)))
    _mas1_1_tid_d_101 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))), mas6_1_spid_q, _mas1_1_tid_d_100)
    mas1_1_tid_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[29..16], _mas1_1_tid_d_101)
    _mas1_1_ind_d_102 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), mas4_1_indd_q, mux(_mmucr3_1_d_53, tlb_mas1_ind, mux(_mmucr3_1_d_54, lit(0, width: 1), mas1_1_ind_q)))
    mas1_1_ind_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13], _mas1_1_ind_d_102)
    _mas1_1_ts_d_103 = mux(_mas1_1_tid_d_99, tlb_mas1_1_ts_error_upd, mux(_mmucr3_1_d_53, tlb_mas1_ts, mux(_mmucr3_1_d_54, lit(0, width: 1), mas1_1_ts_q)))
    _mas1_1_ts_d_104 = mux(((tlb_mas_tlbsx_miss == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))), mas6_1_sas_q, _mas1_1_ts_d_103)
    mas1_1_ts_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[12], _mas1_1_ts_d_104)
    _mas1_1_tsize_d_105 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), mas4_1_tsized_q, mux(_mmucr3_1_d_53, tlb_mas1_tsize, mux(_mmucr3_1_d_54, lrat_mas1_tsize, mas1_1_tsize_q)))
    mas1_1_tsize_d <= mux((_mas1_1_v_d_89 & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[11..8], _mas1_1_tsize_d_105)
    _mas2_1_wimge_d_106 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), mas4_1_wimged_q, mux(_mmucr3_1_d_53, tlb_mas2_wimge, mux(_mmucr3_1_d_54, lit(0, width: 5), mas2_1_wimge_q)))
    mas2_1_wimge_d <= mux(((spr_match_mas2_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[4..0], _mas2_1_wimge_d_106)
    _mas3_1_rpnl_d_107 = (((spr_match_mas3_1_q == lit(1, width: 1)) | (spr_match_mas73_64b_1_q == lit(1, width: 1))) & (spr_ctl_int_q[1] == lit(0, width: 1)))
    _mas3_1_rpnl_d_108 = mux(_mmucr3_1_d_53, cat(tlb_mas3_rpnl, (tlb_mas3_usxwr[0] & tlb_mas1_ind)), mux(_mmucr3_1_d_54, cat(lrat_mas3_rpnl, lit(0, width: 1)), mas3_1_rpnl_q))
    _mas3_1_rpnl_d_109 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 21), _mas3_1_rpnl_d_108)
    mas3_1_rpnl_d <= mux(_mas3_1_rpnl_d_107, spr_data_int_q[31..11], _mas3_1_rpnl_d_109)
    _mas3_1_ubits_d_110 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 4), mux(_mmucr3_1_d_53, tlb_mas3_ubits, mux(_mmucr3_1_d_54, lit(0, width: 4), mas3_1_ubits_q)))
    mas3_1_ubits_d <= mux(_mas3_1_rpnl_d_107, spr_data_int_q[9..6], _mas3_1_ubits_d_110)
    _mas3_1_usxwr_d_111 = mux(_mmucr3_1_d_53, cat(tlb_mas3_usxwr[5..1], (tlb_mas3_usxwr[0] & (~tlb_mas1_ind))), mux(_mmucr3_1_d_54, lit(0, width: 6), mas3_1_usxwr_q))
    _mas3_1_usxwr_d_112 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 6), _mas3_1_usxwr_d_111)
    mas3_1_usxwr_d <= mux(_mas3_1_rpnl_d_107, spr_data_int_q[5..0], _mas3_1_usxwr_d_112)
    mas4_1_indd_d <= mux(((spr_match_mas4_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[15], mas4_1_indd_q)
    mas4_1_tsized_d <= mux(((spr_match_mas4_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[11..8], mas4_1_tsized_q)
    mas4_1_wimged_d <= mux(((spr_match_mas4_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[4..0], mas4_1_wimged_q)
    _mas6_1_spid_d_113 = (((spr_match_mas6_1_q == lit(1, width: 1)) | (spr_match_mas56_64b_1_q == lit(1, width: 1))) & (spr_ctl_int_q[1] == lit(0, width: 1)))
    mas6_1_spid_d <= mux(_mas6_1_spid_d_113, spr_data_int_q[29..16], mux(_mas1_1_tid_d_99, tlb_mas1_1_tid_error_upd, mas6_1_spid_q))
    mas6_1_isize_d <= mux(_mas6_1_spid_d_113, spr_data_int_q[11..8], mux(_mas1_1_tid_d_99, mas4_1_tsized_q, mas6_1_isize_q))
    mas6_1_sind_d <= mux(_mas6_1_spid_d_113, spr_data_int_q[1], mux(_mas1_1_tid_d_99, mas4_1_indd_q, mas6_1_sind_q))
    mas6_1_sas_d <= mux(_mas6_1_spid_d_113, spr_data_int_q[0], mux(_mas1_1_tid_d_99, tlb_mas1_1_ts_error_upd, mas6_1_sas_q))
    _mas0_0_atsel_d_114 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) | (tlb_mas_tlbsx_miss == lit(1, width: 1))) & (tlb_mas_thdid[1] == lit(1, width: 1)))
    _mas0_0_atsel_d_115 = ((_mas0_0_atsel_d_114 | (tlb_mas_dtlb_error_upd_1_1 == lit(1, width: 1))) | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1)))
    _mas0_0_atsel_d_116 = (((lrat_mas_tlbsx_hit == lit(1, width: 1)) | (lrat_mas_tlbsx_miss == lit(1, width: 1))) & (lrat_mas_thdid[1] == lit(1, width: 1)))
    _mas0_0_atsel_d_117 = mux(_mas0_0_atsel_d_115, lit(0, width: 1), mux(_mas0_0_atsel_d_116, lit(1, width: 1), mas0_0_atsel_q))
    _mas0_0_atsel_d_118 = mux(((spr_match_mas01_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], _mas0_0_atsel_d_117)
    mas0_0_atsel_d <= mux(((spr_match_mas0_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas0_0_atsel_d_118)
    _mas0_0_esel_d_119 = mux(((lrat_mas_tlbsx_hit == lit(1, width: 1)) & (lrat_mas_thdid[1] == lit(1, width: 1))), lrat_mas0_esel, mas0_0_esel_q)
    _mas0_0_esel_d_120 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 3), _mas0_0_esel_d_119)
    _mas0_0_esel_d_121 = mux(((tlb_mas_tlbsx_hit == lit(1, width: 1)) & (tlb_mas_thdid[1] == lit(1, width: 1))), tlb_mas0_esel, _mas0_0_esel_d_120)
    _mas0_0_esel_d_122 = mux(((spr_match_mas01_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[50..48], _mas0_0_esel_d_121)
    mas0_0_esel_d <= mux(((spr_match_mas0_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[18..16], _mas0_0_esel_d_122)
    _mas0_0_hes_d_123 = mux(((spr_match_mas01_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[46], mux(_mas0_0_atsel_d_115, lit(1, width: 1), mas0_0_hes_q))
    mas0_0_hes_d <= mux(((spr_match_mas0_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[14], _mas0_0_hes_d_123)
    _mas0_0_wq_d_124 = mux(_mas0_0_atsel_d_115, lit(1, width: 2), mux(_mas0_0_atsel_d_116, lit(0, width: 2), mas0_0_wq_q))
    _mas0_0_wq_d_125 = mux(((spr_match_mas01_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[45..44], _mas0_0_wq_d_124)
    mas0_0_wq_d <= mux(((spr_match_mas0_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13..12], _mas0_0_wq_d_125)
    _mas5_0_sgs_d_126 = mux(((spr_match_mas56_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], mas5_0_sgs_q)
    mas5_0_sgs_d <= mux(((spr_match_mas5_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas5_0_sgs_d_126)
    _mas5_0_slpid_d_127 = mux(((spr_match_mas56_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[39..32], mas5_0_slpid_q)
    mas5_0_slpid_d <= mux(((spr_match_mas5_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[7..0], _mas5_0_slpid_d_127)
    _mas7_0_rpnu_d_128 = mux(((spr_match_mas73_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[41..32], mux(_mmucr3_0_d_49, tlb_mas7_rpnu, mux(_mmucr3_0_d_51, lrat_mas7_rpnu, mas7_0_rpnu_q)))
    _mas7_0_rpnu_d_129 = mux((_mas1_0_iprot_d_72 | (tlb_mas_itlb_error_upd_1_1 == lit(1, width: 1))), lit(0, width: 10), _mas7_0_rpnu_d_128)
    mas7_0_rpnu_d <= mux(((spr_match_mas7_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[9..0], _mas7_0_rpnu_d_129)
    _mas8_0_tgs_d_130 = mux(((spr_match_mas81_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], mux(_mmucr3_0_d_49, tlb_mas8_tgs, mux(_mmucr3_0_d_51, lit(0, width: 1), mas8_0_tgs_q)))
    mas8_0_tgs_d <= mux(((spr_match_mas8_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas8_0_tgs_d_130)
    _mas8_0_vf_d_131 = mux(((spr_match_mas81_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[62], mux(_mmucr3_0_d_49, tlb_mas8_vf, mux(_mmucr3_0_d_51, lit(0, width: 1), mas8_0_vf_q)))
    mas8_0_vf_d <= mux(((spr_match_mas8_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[30], _mas8_0_vf_d_131)
    _mas8_0_tlpid_d_132 = mux(((spr_match_mas81_64b_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[39..32], mux(_mmucr3_0_d_49, tlb_mas8_tlpid, mux(_mmucr3_0_d_51, lrat_mas8_tlpid, mas8_0_tlpid_q)))
    mas8_0_tlpid_d <= mux(((spr_match_mas8_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[7..0], _mas8_0_tlpid_d_132)
    _mas0_1_atsel_d_133 = (((tlb_mas_tlbsx_hit == lit(1, width: 1)) | (tlb_mas_tlbsx_miss == lit(1, width: 1))) & (tlb_mas_thdid[0] == lit(1, width: 1)))
    _mas0_1_atsel_d_134 = ((_mas0_1_atsel_d_133 | (tlb_mas_dtlb_error_upd_0_0 == lit(1, width: 1))) | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1)))
    _mas0_1_atsel_d_135 = (((lrat_mas_tlbsx_hit == lit(1, width: 1)) | (lrat_mas_tlbsx_miss == lit(1, width: 1))) & (lrat_mas_thdid[0] == lit(1, width: 1)))
    _mas0_1_atsel_d_136 = mux(_mas0_1_atsel_d_134, lit(0, width: 1), mux(_mas0_1_atsel_d_135, lit(1, width: 1), mas0_1_atsel_q))
    _mas0_1_atsel_d_137 = mux(((spr_match_mas01_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], _mas0_1_atsel_d_136)
    mas0_1_atsel_d <= mux(((spr_match_mas0_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas0_1_atsel_d_137)
    _mas0_1_esel_d_138 = mux(((lrat_mas_tlbsx_hit == lit(1, width: 1)) & (lrat_mas_thdid[0] == lit(1, width: 1))), lrat_mas0_esel, mas0_1_esel_q)
    _mas0_1_esel_d_139 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 3), _mas0_1_esel_d_138)
    _mas0_1_esel_d_140 = mux(((tlb_mas_tlbsx_hit == lit(1, width: 1)) & (tlb_mas_thdid[0] == lit(1, width: 1))), tlb_mas0_esel, _mas0_1_esel_d_139)
    _mas0_1_esel_d_141 = mux(((spr_match_mas01_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[50..48], _mas0_1_esel_d_140)
    mas0_1_esel_d <= mux(((spr_match_mas0_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[18..16], _mas0_1_esel_d_141)
    _mas0_1_hes_d_142 = mux(((spr_match_mas01_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[46], mux(_mas0_1_atsel_d_134, lit(1, width: 1), mas0_1_hes_q))
    mas0_1_hes_d <= mux(((spr_match_mas0_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[14], _mas0_1_hes_d_142)
    _mas0_1_wq_d_143 = mux(_mas0_1_atsel_d_134, lit(1, width: 2), mux(_mas0_1_atsel_d_135, lit(0, width: 2), mas0_1_wq_q))
    _mas0_1_wq_d_144 = mux(((spr_match_mas01_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[45..44], _mas0_1_wq_d_143)
    mas0_1_wq_d <= mux(((spr_match_mas0_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13..12], _mas0_1_wq_d_144)
    _mas5_1_sgs_d_145 = mux(((spr_match_mas56_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], mas5_1_sgs_q)
    mas5_1_sgs_d <= mux(((spr_match_mas5_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas5_1_sgs_d_145)
    _mas5_1_slpid_d_146 = mux(((spr_match_mas56_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[39..32], mas5_1_slpid_q)
    mas5_1_slpid_d <= mux(((spr_match_mas5_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[7..0], _mas5_1_slpid_d_146)
    _mas7_1_rpnu_d_147 = mux(((spr_match_mas73_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[41..32], mux(_mmucr3_1_d_53, tlb_mas7_rpnu, mux(_mmucr3_1_d_54, lrat_mas7_rpnu, mas7_1_rpnu_q)))
    _mas7_1_rpnu_d_148 = mux((_mas1_1_iprot_d_97 | (tlb_mas_itlb_error_upd_0_0 == lit(1, width: 1))), lit(0, width: 10), _mas7_1_rpnu_d_147)
    mas7_1_rpnu_d <= mux(((spr_match_mas7_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[9..0], _mas7_1_rpnu_d_148)
    _mas8_1_tgs_d_149 = mux(((spr_match_mas81_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63], mux(_mmucr3_1_d_53, tlb_mas8_tgs, mux(_mmucr3_1_d_54, lit(0, width: 1), mas8_1_tgs_q)))
    mas8_1_tgs_d <= mux(((spr_match_mas8_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31], _mas8_1_tgs_d_149)
    _mas8_1_vf_d_150 = mux(((spr_match_mas81_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[62], mux(_mmucr3_1_d_53, tlb_mas8_vf, mux(_mmucr3_1_d_54, lit(0, width: 1), mas8_1_vf_q)))
    mas8_1_vf_d <= mux(((spr_match_mas8_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[30], _mas8_1_vf_d_150)
    _mas8_1_tlpid_d_151 = mux(((spr_match_mas81_64b_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[39..32], mux(_mmucr3_1_d_53, tlb_mas8_tlpid, mux(_mmucr3_1_d_54, lrat_mas8_tlpid, mas8_1_tlpid_q)))
    mas8_1_tlpid_d <= mux(((spr_match_mas8_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[7..0], _mas8_1_tlpid_d_151)
    spr_etid_out_d <= spr_etid_int_q
    spr_addr_out_d <= spr_addr_int_q
    mm_iu_slowspr_val <= spr_ctl_out_q[2]
    mm_iu_slowspr_rw <= spr_ctl_out_q[1]
    mm_iu_slowspr_etid <= spr_etid_out_q
    mm_iu_slowspr_addr <= spr_addr_out_q
    mm_iu_slowspr_data <= spr_data_out_q
    mm_iu_slowspr_done <= spr_ctl_out_q[0]
    mm_iu_ierat_pid0 <= pid0_q
    mm_iu_ierat_mmucr0_0 <= mmucr0_0_q
    mm_iu_ierat_mmucr1 <= cat(mmucr1_q[31], mmucr1_q[29..26], mmucr1_q[25..24], mmucr1_q[19..18])
    mm_xu_derat_pid0 <= pid0_q
    mm_xu_derat_mmucr0_0 <= mmucr0_0_q
    mm_xu_derat_mmucr1 <= cat(mmucr1_q[30], mmucr1_q[29..26], mmucr1_q[23..22], mmucr1_q[17..15])
    mm_iu_ierat_pid1 <= pid1_q
    mm_iu_ierat_mmucr0_1 <= mmucr0_1_q
    mm_xu_derat_pid1 <= pid1_q
    mm_xu_derat_mmucr0_1 <= mmucr0_1_q
    pid0 <= pid0_q
    mmucr0_0 <= mmucr0_0_q
    mmucr1 <= mmucr1_q
    mmucr2 <= mmucr2_q
    mmucr3_0 <= mmucr3_0_q
    tstmode4k_0 <= tstmode4k_0_q[2..0]
    pid1 <= pid1_q
    mmucr0_1 <= mmucr0_1_q
    mmucr3_1 <= mmucr3_1_q
    tstmode4k_1 <= tstmode4k_1_q[2..0]
    lpidr <= lpidr_q
    ac_an_lpar_id <= lpidr_q
    mmucfg_lrat <= mmucfg_q[1]
    mmucfg_twc <= mmucfg_q[0]
    tlb0cfg_pt <= tlb0cfg_q[2]
    tlb0cfg_ind <= tlb0cfg_q[1]
    tlb0cfg_gtwe <= tlb0cfg_q[0]
    mmq_spr_event_mux_ctrls <= cat(mesr1_q, mesr2_q)
    mas0_0_atsel <= mas0_0_atsel_q
    mas0_0_esel <= mas0_0_esel_q
    mas0_0_hes <= mas0_0_hes_q
    mas0_0_wq <= mas0_0_wq_q
    mas1_0_v <= mas1_0_v_q
    mas1_0_iprot <= mas1_0_iprot_q
    mas1_0_tid <= mas1_0_tid_q
    mas1_0_ind <= mas1_0_ind_q
    mas1_0_ts <= mas1_0_ts_q
    mas1_0_tsize <= mas1_0_tsize_q
    mas2_0_epn <= mas2_0_epn_q
    mas2_0_wimge <= mas2_0_wimge_q
    mas3_0_rpnl <= mas3_0_rpnl_q
    mas3_0_ubits <= mas3_0_ubits_q
    mas3_0_usxwr <= mas3_0_usxwr_q
    mas5_0_sgs <= mas5_0_sgs_q
    mas5_0_slpid <= mas5_0_slpid_q
    mas6_0_spid <= mas6_0_spid_q
    mas6_0_isize <= mas6_0_isize_q
    mas6_0_sind <= mas6_0_sind_q
    mas6_0_sas <= mas6_0_sas_q
    mas7_0_rpnu <= mas7_0_rpnu_q
    mas8_0_tgs <= mas8_0_tgs_q
    mas8_0_vf <= mas8_0_vf_q
    mas8_0_tlpid <= mas8_0_tlpid_q
    mas0_1_atsel <= mas0_1_atsel_q
    mas0_1_esel <= mas0_1_esel_q
    mas0_1_hes <= mas0_1_hes_q
    mas0_1_wq <= mas0_1_wq_q
    mas1_1_v <= mas1_1_v_q
    mas1_1_iprot <= mas1_1_iprot_q
    mas1_1_tid <= mas1_1_tid_q
    mas1_1_ind <= mas1_1_ind_q
    mas1_1_ts <= mas1_1_ts_q
    mas1_1_tsize <= mas1_1_tsize_q
    mas2_1_epn <= mas2_1_epn_q
    mas2_1_wimge <= mas2_1_wimge_q
    mas3_1_rpnl <= mas3_1_rpnl_q
    mas3_1_ubits <= mas3_1_ubits_q
    mas3_1_usxwr <= mas3_1_usxwr_q
    mas5_1_sgs <= mas5_1_sgs_q
    mas5_1_slpid <= mas5_1_slpid_q
    mas6_1_spid <= mas6_1_spid_q
    mas6_1_isize <= mas6_1_isize_q
    mas6_1_sind <= mas6_1_sind_q
    mas6_1_sas <= mas6_1_sas_q
    mas7_1_rpnu <= mas7_1_rpnu_q
    mas8_1_tgs <= mas8_1_tgs_q
    mas8_1_vf <= mas8_1_vf_q
    mas8_1_tlpid <= mas8_1_tlpid_q
    mmucsr0_tlb0fi <= mmucsr0_tlb0fi_q
    spr_dbg_slowspr_val_int <= spr_ctl_int_q[2]
    spr_dbg_slowspr_rw_int <= spr_ctl_int_q[1]
    spr_dbg_slowspr_etid_int <= spr_etid_int_q
    spr_dbg_slowspr_addr_int <= spr_addr_int_q
    spr_dbg_slowspr_val_out <= spr_ctl_out_q[2]
    spr_dbg_slowspr_done_out <= spr_ctl_out_q[0]
    spr_dbg_slowspr_data_out <= spr_data_out_q
    spr_dbg_match_64b <= spr_match_64b_q
    spr_dbg_match_any_mmu <= spr_match_any_mmu_q
    spr_dbg_match_any_mas <= spr_match_any_mas_q
    spr_dbg_match_mmucr1 <= spr_match_mmucr1_q
    spr_dbg_match_mmucr2 <= spr_match_mmucr2_q
    spr_dbg_match_lpidr <= spr_match_lpidr_q
    spr_dbg_match_mmucsr0 <= spr_match_mmucsr0_q
    spr_dbg_match_mmucfg <= spr_match_mmucfg_q
    spr_dbg_match_tlb0cfg <= spr_match_tlb0cfg_q
    spr_dbg_match_tlb0ps <= spr_match_tlb0ps_q
    spr_dbg_match_lratcfg <= spr_match_lratcfg
    spr_dbg_match_lratps <= spr_match_lratps_q
    spr_dbg_match_eptcfg <= spr_match_eptcfg_q
    spr_dbg_match_pid <= (spr_match_pid0_q | spr_match_pid1_q)
    spr_dbg_match_mmucr0 <= (spr_match_mmucr0_0_q | spr_match_mmucr0_1_q)
    spr_dbg_match_mmucr3 <= (spr_match_mmucr3_0_q | spr_match_mmucr3_1_q)
    spr_dbg_match_lper <= (spr_match_lper_0_q | spr_match_lper_1_q)
    spr_dbg_match_lperu <= (spr_match_lperu_0_q | spr_match_lperu_1_q)
    spr_dbg_match_mas0 <= (spr_match_mas0_0_q | spr_match_mas0_1_q)
    spr_dbg_match_mas1 <= (spr_match_mas1_0_q | spr_match_mas1_1_q)
    spr_dbg_match_mas2 <= (spr_match_mas2_0_q | spr_match_mas2_1_q)
    spr_dbg_match_mas2u <= (spr_match_mas2u_0_q | spr_match_mas2u_1_q)
    spr_dbg_match_mas3 <= (spr_match_mas3_0_q | spr_match_mas3_1_q)
    spr_dbg_match_mas4 <= (spr_match_mas4_0_q | spr_match_mas4_1_q)
    spr_dbg_match_mas5 <= (spr_match_mas5_0_q | spr_match_mas5_1_q)
    spr_dbg_match_mas6 <= (spr_match_mas6_0_q | spr_match_mas6_1_q)
    spr_dbg_match_mas7 <= (spr_match_mas7_0_q | spr_match_mas7_1_q)
    spr_dbg_match_mas8 <= (spr_match_mas8_0_q | spr_match_mas8_1_q)
    spr_dbg_match_mas01_64b <= (spr_match_mas01_64b_0_q | spr_match_mas01_64b_1_q)
    spr_dbg_match_mas56_64b <= (spr_match_mas56_64b_0_q | spr_match_mas56_64b_1_q)
    spr_dbg_match_mas73_64b <= (spr_match_mas73_64b_0_q | spr_match_mas73_64b_1_q)
    spr_dbg_match_mas81_64b <= (spr_match_mas81_64b_0_q | spr_match_mas81_64b_1_q)
    _siv_0_152 = cat(
      cp_flush_latch_scout[0], cp_flush_p1_latch_scout, spr_ctl_in_latch_scout,
      spr_etid_in_latch_scout, spr_addr_in_latch_scout, spr_data_in_latch_scout,
      spr_ctl_int_latch_scout, spr_etid_int_latch_scout, spr_addr_int_latch_scout,
      spr_data_int_latch_scout, spr_ctl_out_latch_scout, spr_etid_out_latch_scout,
      spr_addr_out_latch_scout, spr_data_out_latch_scout, spr_match_any_mmu_latch_scout,
      spr_match_pid0_latch_scout, spr_match_pid1_latch_scout, spr_match_mmucr0_0_latch_scout,
      spr_match_mmucr0_1_latch_scout, spr_match_mmucr1_latch_scout, spr_match_mmucr2_latch_scout,
      spr_match_mmucr3_0_latch_scout, spr_match_mmucr3_1_latch_scout, spr_match_lpidr_latch_scout,
      spr_match_mesr1_latch_scout, spr_match_mesr2_latch_scout, pid0_latch_scout, pid1_latch_scout,
      mmucr0_0_latch_scout, mmucr0_1_latch_scout, lpidr_latch_scout, mesr1_latch_scout,
      mesr2_latch_scout, spare_a_latch_scout, spr_mmu_act_latch_scout, spr_val_act_latch_scout,
      cp_mm_except_taken_t0_latch_scout, tlb_mas_dtlb_error_pending_latch_scout,
      tlb_mas_itlb_error_pending_latch_scout, tlb_lper_we_pending_latch_scout,
      tlb_mmucr1_we_pending_latch_scout, ierat_mmucr1_we_pending_latch_scout,
      derat_mmucr1_we_pending_latch_scout, tlb_mas1_0_ts_error_latch_scout,
      tlb_mas1_0_tid_error_latch_scout, tlb_mas2_0_epn_error_latch_scout, tlb_lper_0_lpn_latch_scout,
      tlb_lper_0_lps_latch_scout, tlb_mmucr1_0_een_latch_scout, ierat_mmucr1_0_een_latch_scout,
      derat_mmucr1_0_een_latch_scout, cp_mm_except_taken_t1_latch_scout,
      tlb_mas1_1_ts_error_latch_scout, tlb_mas1_1_tid_error_latch_scout,
      tlb_mas2_1_epn_error_latch_scout, tlb_lper_1_lpn_latch_scout, tlb_lper_1_lps_latch_scout,
      tlb_mmucr1_1_een_latch_scout, ierat_mmucr1_1_een_latch_scout, derat_mmucr1_1_een_latch_scout,
      cswitch_latch_scout
    )
    siv_0 <= cat(_siv_0_152, ac_func_scan_in[1])
    _siv_1_153 = cat(
      spr_match_mmucfg_latch_scout, spr_match_tlb0cfg_latch_scout, spr_match_tlb0ps_latch_scout,
      spr_match_lratcfg_latch_scout, spr_match_lratps_latch_scout, spr_match_eptcfg_latch_scout,
      spr_match_lper_0_latch_scout, spr_match_lper_1_latch_scout, spr_match_lperu_0_latch_scout,
      spr_match_lperu_1_latch_scout, spr_match_mas0_0_latch_scout, spr_match_mas1_0_latch_scout,
      spr_match_mas2_0_latch_scout, spr_match_mas2u_0_latch_scout, spr_match_mas3_0_latch_scout,
      spr_match_mas4_0_latch_scout, spr_match_mas5_0_latch_scout, spr_match_mas6_0_latch_scout,
      spr_match_mas7_0_latch_scout, spr_match_mas8_0_latch_scout, spr_match_mas01_64b_0_latch_scout,
      spr_match_mas56_64b_0_latch_scout, spr_match_mas73_64b_0_latch_scout,
      spr_match_mas81_64b_0_latch_scout, spr_match_mas0_1_latch_scout, spr_match_mas1_1_latch_scout,
      spr_match_mas2_1_latch_scout, spr_match_mas2u_1_latch_scout, spr_match_mas3_1_latch_scout,
      spr_match_mas4_1_latch_scout, spr_match_mas5_1_latch_scout, spr_match_mas6_1_latch_scout,
      spr_match_mas7_1_latch_scout, spr_match_mas8_1_latch_scout, spr_match_mas01_64b_1_latch_scout,
      spr_match_mas56_64b_1_latch_scout, spr_match_mas73_64b_1_latch_scout,
      spr_match_mas81_64b_1_latch_scout, spr_match_64b_latch_scout, spr_addr_in_clone_latch_scout,
      spr_mas_data_out_latch_scout, spr_match_any_mas_latch_scout, mas0_0_atsel_latch_scout,
      mas0_0_esel_latch_scout, mas0_0_hes_latch_scout, mas0_0_wq_latch_scout, mas1_0_v_latch_scout,
      mas1_0_iprot_latch_scout, mas1_0_tid_latch_scout, mas1_0_ind_latch_scout, mas1_0_ts_latch_scout,
      mas1_0_tsize_latch_scout, mas2_0_epn_latch_scout, mas2_0_wimge_latch_scout,
      mas3_0_rpnl_latch_scout, mas3_0_ubits_latch_scout, mas3_0_usxwr_latch_scout,
      mas5_0_sgs_latch_scout, mas5_0_slpid_latch_scout, mas6_0_spid_latch_scout,
      mas6_0_isize_latch_scout, mas6_0_sind_latch_scout, mas6_0_sas_latch_scout,
      mas7_0_rpnu_latch_scout, mas8_0_tgs_latch_scout, mas8_0_vf_latch_scout,
      mas8_0_tlpid_latch_scout, mas0_1_atsel_latch_scout, mas0_1_esel_latch_scout,
      mas0_1_hes_latch_scout, mas0_1_wq_latch_scout, mas1_1_v_latch_scout, mas1_1_iprot_latch_scout,
      mas1_1_tid_latch_scout, mas1_1_ind_latch_scout, mas1_1_ts_latch_scout, mas1_1_tsize_latch_scout,
      mas2_1_epn_latch_scout, mas2_1_wimge_latch_scout, mas3_1_rpnl_latch_scout,
      mas3_1_ubits_latch_scout, mas3_1_usxwr_latch_scout, mas5_1_sgs_latch_scout,
      mas5_1_slpid_latch_scout, mas6_1_spid_latch_scout, mas6_1_isize_latch_scout,
      mas6_1_sind_latch_scout, mas6_1_sas_latch_scout, mas7_1_rpnu_latch_scout,
      mas8_1_tgs_latch_scout, mas8_1_vf_latch_scout, mas8_1_tlpid_latch_scout,
      mmucsr0_tlb0fi_latch_scout, lper_0_alpn_latch_scout, lper_0_lps_latch_scout,
      lper_1_alpn_latch_scout, lper_1_lps_latch_scout, spare_b_latch_scout, cat_emf_act_latch_scout
    )
    siv_1 <= cat(_siv_1_153, ac_func_scan_in[0])
    _bsiv_154 = cat(
      fpga_bcfg_gen_mmucfg_47to48_latch_scout[0], fpga_bcfg_gen_tlb0cfg_45to47_latch_scout,
      mmucr1_latch_scout, mmucr2_latch_scout, mmucr3_0_latch_scout, tstmode4k_0_latch_scout,
      mmucr3_1_latch_scout, tstmode4k_1_latch_scout, mas4_0_indd_latch_scout,
      mas4_0_tsized_latch_scout, mas4_0_wimged_latch_scout, mas4_1_indd_latch_scout,
      mas4_1_tsized_latch_scout, mas4_1_wimged_latch_scout, fpga_bcfg_gen_bcfg_spare_latch_scout
    )
    bsiv <= cat(_bsiv_154, ac_bcfg_scan_in)
    ac_bcfg_scan_out <= fpga_bcfg_gen_mmucfg_47to48_latch_scout[1]
    cp_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_flush_latch_scin <= cat(cp_flush_latch_scout[0], cp_flush_p1_latch_scout[1])
    cp_flush_q <= cp_flush_latch_dout
    cp_flush_p1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_flush_p1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_flush_p1_latch_scin <= cat(cp_flush_p1_latch_scout[0], spr_ctl_in_latch_scout[2])
    cp_flush_p1_q <= cp_flush_p1_latch_dout
    spr_ctl_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_ctl_in_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_ctl_in_latch_scin <= cat(spr_ctl_in_latch_scout[1..0], spr_etid_in_latch_scout[1])
    spr_ctl_in_q <= spr_ctl_in_latch_dout
    spr_etid_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_etid_in_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_etid_in_latch_scin <= cat(spr_etid_in_latch_scout[0], spr_addr_in_latch_scout[9])
    spr_etid_in_q <= spr_etid_in_latch_dout
    spr_addr_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_addr_in_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_addr_in_latch_scin <= cat(spr_addr_in_latch_scout[8..0], spr_data_in_latch_scout[63])
    spr_addr_in_q <= spr_addr_in_latch_dout
    spr_addr_in_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_addr_in_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_addr_in_clone_latch_scin <= cat(spr_addr_in_clone_latch_scout[8..0], spr_mas_data_out_latch_scout[63])
    spr_addr_in_clone_q <= spr_addr_in_clone_latch_dout
    spr_data_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_data_in_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_data_in_latch_scin <= cat(spr_data_in_latch_scout[62..0], spr_ctl_int_latch_scout[2])
    spr_data_in_q <= spr_data_in_latch_dout
    spr_ctl_int_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_ctl_int_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_ctl_int_latch_scin <= cat(spr_ctl_int_latch_scout[1..0], spr_etid_int_latch_scout[1])
    spr_ctl_int_q <= spr_ctl_int_latch_dout
    spr_etid_int_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_etid_int_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_etid_int_latch_scin <= cat(spr_etid_int_latch_scout[0], spr_addr_int_latch_scout[9])
    spr_etid_int_q <= spr_etid_int_latch_dout
    spr_addr_int_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_addr_int_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_addr_int_latch_scin <= cat(spr_addr_int_latch_scout[8..0], spr_data_int_latch_scout[63])
    spr_addr_int_q <= spr_addr_int_latch_dout
    spr_data_int_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_data_int_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_data_int_latch_scin <= cat(spr_data_int_latch_scout[62..0], spr_ctl_out_latch_scout[2])
    spr_data_int_q <= spr_data_int_latch_dout
    spr_ctl_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_ctl_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_ctl_out_latch_scin <= cat(spr_ctl_out_latch_scout[1..0], spr_etid_out_latch_scout[1])
    spr_ctl_out_q <= spr_ctl_out_latch_dout
    spr_etid_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_etid_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_etid_out_latch_scin <= cat(spr_etid_out_latch_scout[0], spr_addr_out_latch_scout[9])
    spr_etid_out_q <= spr_etid_out_latch_dout
    spr_addr_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_addr_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_addr_out_latch_scin <= cat(spr_addr_out_latch_scout[8..0], spr_data_out_latch_scout[63])
    spr_addr_out_q <= spr_addr_out_latch_dout
    spr_data_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_data_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_data_out_latch_scin <= cat(spr_data_out_latch_scout[62..0], spr_match_any_mmu_latch_scout)
    spr_data_out_q <= spr_data_out_latch_dout
    spr_match_any_mmu_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_any_mmu_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_any_mmu_latch_scin <= spr_match_pid0_latch_scout
    spr_match_pid0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_pid0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_pid0_latch_scin <= spr_match_pid1_latch_scout
    spr_match_pid1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_pid1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_pid1_latch_scin <= spr_match_mmucr0_0_latch_scout
    spr_match_mmucr0_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr0_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr0_0_latch_scin <= spr_match_mmucr0_1_latch_scout
    spr_match_mmucr0_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr0_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr0_1_latch_scin <= spr_match_mmucr1_latch_scout
    spr_match_mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr1_latch_scin <= spr_match_mmucr2_latch_scout
    spr_match_mmucr2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr2_latch_scin <= spr_match_mmucr3_0_latch_scout
    spr_match_mmucr3_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr3_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr3_0_latch_scin <= spr_match_mmucr3_1_latch_scout
    spr_match_mmucr3_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucr3_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucr3_1_latch_scin <= spr_match_lpidr_latch_scout
    spr_match_lpidr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lpidr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lpidr_latch_scin <= spr_match_mesr1_latch_scout
    spr_match_mesr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mesr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mesr1_latch_scin <= spr_match_mesr2_latch_scout
    spr_match_mesr2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mesr2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mesr2_latch_scin <= pid0_latch_scout[13]
    spr_match_mmucsr0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucsr0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucsr0_latch_scin <= spr_match_mmucfg_latch_scout
    spr_match_mmucfg_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mmucfg_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mmucfg_latch_scin <= spr_match_tlb0cfg_latch_scout
    spr_match_tlb0cfg_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_tlb0cfg_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_tlb0cfg_latch_scin <= spr_match_tlb0ps_latch_scout
    spr_match_tlb0ps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_tlb0ps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_tlb0ps_latch_scin <= spr_match_lratcfg_latch_scout
    spr_match_lratcfg_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lratcfg_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lratcfg_latch_scin <= spr_match_lratps_latch_scout
    spr_match_lratps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lratps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lratps_latch_scin <= spr_match_eptcfg_latch_scout
    spr_match_eptcfg_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_eptcfg_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_eptcfg_latch_scin <= spr_match_lper_0_latch_scout
    spr_match_lper_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lper_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lper_0_latch_scin <= spr_match_lper_1_latch_scout
    spr_match_lperu_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lperu_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lperu_0_latch_scin <= spr_match_lperu_1_latch_scout
    spr_match_lper_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lper_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lper_1_latch_scin <= spr_match_lperu_0_latch_scout
    spr_match_lperu_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_lperu_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_lperu_1_latch_scin <= spr_match_mas0_0_latch_scout
    spr_match_mas0_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas0_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas0_0_latch_scin <= spr_match_mas1_0_latch_scout
    spr_match_mas1_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas1_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas1_0_latch_scin <= spr_match_mas2_0_latch_scout
    spr_match_mas2_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas2_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas2_0_latch_scin <= spr_match_mas2u_0_latch_scout
    spr_match_mas3_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas3_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas3_0_latch_scin <= spr_match_mas4_0_latch_scout
    spr_match_mas4_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas4_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas4_0_latch_scin <= spr_match_mas5_0_latch_scout
    spr_match_mas5_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas5_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas5_0_latch_scin <= spr_match_mas6_0_latch_scout
    spr_match_mas6_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas6_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas6_0_latch_scin <= spr_match_mas7_0_latch_scout
    spr_match_mas7_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas7_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas7_0_latch_scin <= spr_match_mas8_0_latch_scout
    spr_match_mas8_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas8_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas8_0_latch_scin <= spr_match_mas01_64b_0_latch_scout
    spr_match_mas2u_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas2u_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas2u_0_latch_scin <= spr_match_mas3_0_latch_scout
    spr_match_mas01_64b_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas01_64b_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas01_64b_0_latch_scin <= spr_match_mas56_64b_0_latch_scout
    spr_match_mas56_64b_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas56_64b_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas56_64b_0_latch_scin <= spr_match_mas73_64b_0_latch_scout
    spr_match_mas73_64b_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas73_64b_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas73_64b_0_latch_scin <= spr_match_mas81_64b_0_latch_scout
    spr_match_mas81_64b_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas81_64b_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas81_64b_0_latch_scin <= spr_match_mas0_1_latch_scout
    spr_match_mas0_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas0_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas0_1_latch_scin <= spr_match_mas1_1_latch_scout
    spr_match_mas1_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas1_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas1_1_latch_scin <= spr_match_mas2_1_latch_scout
    spr_match_mas2_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas2_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas2_1_latch_scin <= spr_match_mas2u_1_latch_scout
    spr_match_mas3_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas3_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas3_1_latch_scin <= spr_match_mas4_1_latch_scout
    spr_match_mas4_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas4_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas4_1_latch_scin <= spr_match_mas5_1_latch_scout
    spr_match_mas5_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas5_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas5_1_latch_scin <= spr_match_mas6_1_latch_scout
    spr_match_mas6_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas6_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas6_1_latch_scin <= spr_match_mas7_1_latch_scout
    spr_match_mas7_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas7_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas7_1_latch_scin <= spr_match_mas8_1_latch_scout
    spr_match_mas8_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas8_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas8_1_latch_scin <= spr_match_mas01_64b_1_latch_scout
    spr_match_mas2u_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas2u_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas2u_1_latch_scin <= spr_match_mas3_1_latch_scout
    spr_match_mas01_64b_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas01_64b_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas01_64b_1_latch_scin <= spr_match_mas56_64b_1_latch_scout
    spr_match_mas56_64b_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas56_64b_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas56_64b_1_latch_scin <= spr_match_mas73_64b_1_latch_scout
    spr_match_mas73_64b_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas73_64b_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas73_64b_1_latch_scin <= spr_match_mas81_64b_1_latch_scout
    spr_match_mas81_64b_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_mas81_64b_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_mas81_64b_1_latch_scin <= spr_match_64b_latch_scout
    spr_match_64b_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_64b_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_64b_latch_scin <= spr_addr_in_clone_latch_scout[9]
    spr_mas_data_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_mas_data_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_mas_data_out_latch_scin <= cat(spr_mas_data_out_latch_scout[62..0], spr_match_any_mas_latch_scout)
    spr_mas_data_out_q <= spr_mas_data_out_latch_dout
    spr_match_any_mas_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_match_any_mas_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_match_any_mas_latch_scin <= mas0_0_atsel_latch_scout
    pid0_latch_act <= spr_mmu_act_q[2]
    pid0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pid0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pid0_latch_scin <= cat(pid0_latch_scout[12..0], pid1_latch_scout[13])
    pid0_q <= pid0_latch_dout
    pid1_latch_act <= spr_mmu_act_q[1]
    pid1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pid1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pid1_latch_scin <= cat(pid1_latch_scout[12..0], mmucr0_0_latch_scout[19])
    pid1_q <= pid1_latch_dout
    mmucr0_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr0_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr0_0_latch_scin <= cat(mmucr0_0_latch_scout[18..0], mmucr0_1_latch_scout[19])
    mmucr0_0_q <= mmucr0_0_latch_dout
    mmucr0_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr0_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr0_1_latch_scin <= cat(mmucr0_1_latch_scout[18..0], lpidr_latch_scout[7])
    mmucr0_1_q <= mmucr0_1_latch_dout
    mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_latch_scin <= cat(mmucr1_latch_scout[30..0], mmucr2_latch_scout[31])
    mmucr1_q <= mmucr1_latch_dout
    mmucr2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr2_latch_scin <= cat(mmucr2_latch_scout[30..0], mmucr3_0_latch_scout[14])
    mmucr2_q <= mmucr2_latch_dout
    mmucr3_0_latch_act <= cat_emf_act_q[1]
    mmucr3_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr3_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr3_0_latch_scin <= cat(mmucr3_0_latch_scout[13..0], tstmode4k_0_latch_scout[3])
    mmucr3_0_q <= mmucr3_0_latch_dout
    tstmode4k_0_latch_act <= cat_emf_act_q[1]
    tstmode4k_0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tstmode4k_0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tstmode4k_0_latch_scin <= cat(tstmode4k_0_latch_scout[2..0], mmucr3_1_latch_scout[14])
    mmucr3_1_latch_act <= cat_emf_act_q[0]
    mmucr3_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr3_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr3_1_latch_scin <= cat(mmucr3_1_latch_scout[13..0], tstmode4k_1_latch_scout[3])
    mmucr3_1_q <= mmucr3_1_latch_dout
    tstmode4k_1_latch_act <= cat_emf_act_q[0]
    tstmode4k_1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tstmode4k_1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tstmode4k_1_latch_scin <= cat(tstmode4k_1_latch_scout[2..0], mas4_0_indd_latch_scout)
    lpidr_latch_act <= spr_mmu_act_q[0]
    lpidr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lpidr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lpidr_latch_scin <= cat(lpidr_latch_scout[6..0], mesr1_latch_scout[23])
    lpidr_q <= lpidr_latch_dout
    mesr1_latch_act <= spr_mmu_act_q[0]
    mesr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mesr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mesr1_latch_scin <= cat(mesr1_latch_scout[22..0], mesr2_latch_scout[23])
    mesr2_latch_act <= spr_mmu_act_q[0]
    mesr2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mesr2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mesr2_latch_scin <= cat(mesr2_latch_scout[22..0], spare_a_latch_scout[31])
    mas0_0_atsel_latch_act <= mas_update_pending_act[1]
    mas0_0_atsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_0_atsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_0_atsel_latch_scin <= mas0_0_esel_latch_scout[2]
    mas0_0_esel_latch_act <= mas_update_pending_act[1]
    mas0_0_esel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_0_esel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_0_esel_latch_scin <= cat(mas0_0_esel_latch_scout[1..0], mas0_0_hes_latch_scout)
    mas0_0_esel_q <= mas0_0_esel_latch_dout
    mas0_0_hes_latch_act <= mas_update_pending_act[1]
    mas0_0_hes_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_0_hes_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_0_hes_latch_scin <= mas0_0_wq_latch_scout[1]
    mas0_0_wq_latch_act <= mas_update_pending_act[1]
    mas0_0_wq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_0_wq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_0_wq_latch_scin <= cat(mas0_0_wq_latch_scout[0], mas1_0_v_latch_scout)
    mas0_0_wq_q <= mas0_0_wq_latch_dout
    mas1_0_v_latch_act <= mas_update_pending_act[1]
    mas1_0_v_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_v_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_v_latch_scin <= mas1_0_iprot_latch_scout
    mas1_0_iprot_latch_act <= mas_update_pending_act[1]
    mas1_0_iprot_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_iprot_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_iprot_latch_scin <= mas1_0_tid_latch_scout[13]
    mas1_0_tid_latch_act <= mas_update_pending_act[1]
    mas1_0_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_tid_latch_scin <= cat(mas1_0_tid_latch_scout[12..0], mas1_0_ind_latch_scout)
    mas1_0_tid_q <= mas1_0_tid_latch_dout
    mas1_0_ind_latch_act <= mas_update_pending_act[1]
    mas1_0_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_ind_latch_scin <= mas1_0_ts_latch_scout
    mas1_0_ts_latch_act <= mas_update_pending_act[1]
    mas1_0_ts_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_ts_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_ts_latch_scin <= mas1_0_tsize_latch_scout[3]
    mas1_0_tsize_latch_act <= mas_update_pending_act[1]
    mas1_0_tsize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_0_tsize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_0_tsize_latch_scin <= cat(mas1_0_tsize_latch_scout[2..0], mas2_0_epn_latch_scout[51])
    mas1_0_tsize_q <= mas1_0_tsize_latch_dout
    mas2_0_epn_latch_act <= mas_update_pending_act[1]
    mas2_0_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas2_0_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas2_0_epn_latch_scin <= cat(mas2_0_epn_latch_scout[50..0], mas2_0_wimge_latch_scout[4])
    mas2_0_epn_q <= mas2_0_epn_latch_dout
    mas2_0_wimge_latch_act <= mas_update_pending_act[1]
    mas2_0_wimge_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas2_0_wimge_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas2_0_wimge_latch_scin <= cat(mas2_0_wimge_latch_scout[3..0], mas3_0_rpnl_latch_scout[20])
    mas2_0_wimge_q <= mas2_0_wimge_latch_dout
    mas3_0_rpnl_latch_act <= mas_update_pending_act[1]
    mas3_0_rpnl_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_0_rpnl_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_0_rpnl_latch_scin <= cat(mas3_0_rpnl_latch_scout[19..0], mas3_0_ubits_latch_scout[3])
    mas3_0_rpnl_q <= mas3_0_rpnl_latch_dout
    mas3_0_ubits_latch_act <= mas_update_pending_act[1]
    mas3_0_ubits_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_0_ubits_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_0_ubits_latch_scin <= cat(mas3_0_ubits_latch_scout[2..0], mas3_0_usxwr_latch_scout[5])
    mas3_0_ubits_q <= mas3_0_ubits_latch_dout
    mas3_0_usxwr_latch_act <= mas_update_pending_act[1]
    mas3_0_usxwr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_0_usxwr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_0_usxwr_latch_scin <= cat(mas3_0_usxwr_latch_scout[4..0], mas5_0_sgs_latch_scout)
    mas3_0_usxwr_q <= mas3_0_usxwr_latch_dout
    mas4_0_indd_latch_act <= cat_emf_act_q[1]
    mas4_0_indd_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_0_indd_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_0_indd_latch_scin <= mas4_0_tsized_latch_scout[3]
    mas4_0_tsized_latch_act <= cat_emf_act_q[1]
    mas4_0_tsized_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_0_tsized_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_0_tsized_latch_scin <= cat(mas4_0_tsized_latch_scout[2..0], mas4_0_wimged_latch_scout[4])
    mas4_0_tsized_q <= mas4_0_tsized_latch_dout
    mas4_0_wimged_latch_act <= cat_emf_act_q[1]
    mas4_0_wimged_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_0_wimged_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_0_wimged_latch_scin <= cat(mas4_0_wimged_latch_scout[3..0], mas4_1_indd_latch_scout)
    mas4_0_wimged_q <= mas4_0_wimged_latch_dout
    mas5_0_sgs_latch_act <= cat_emf_act_q[1]
    mas5_0_sgs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas5_0_sgs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas5_0_sgs_latch_scin <= mas5_0_slpid_latch_scout[7]
    mas5_0_slpid_latch_act <= cat_emf_act_q[1]
    mas5_0_slpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas5_0_slpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas5_0_slpid_latch_scin <= cat(mas5_0_slpid_latch_scout[6..0], mas6_0_spid_latch_scout[13])
    mas5_0_slpid_q <= mas5_0_slpid_latch_dout
    mas6_0_spid_latch_act <= mas_update_pending_act[1]
    mas6_0_spid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_0_spid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_0_spid_latch_scin <= cat(mas6_0_spid_latch_scout[12..0], mas6_0_isize_latch_scout[3])
    mas6_0_spid_q <= mas6_0_spid_latch_dout
    mas6_0_isize_latch_act <= mas_update_pending_act[1]
    mas6_0_isize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_0_isize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_0_isize_latch_scin <= cat(mas6_0_isize_latch_scout[2..0], mas6_0_sind_latch_scout)
    mas6_0_isize_q <= mas6_0_isize_latch_dout
    mas6_0_sind_latch_act <= mas_update_pending_act[1]
    mas6_0_sind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_0_sind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_0_sind_latch_scin <= mas6_0_sas_latch_scout
    mas6_0_sas_latch_act <= mas_update_pending_act[1]
    mas6_0_sas_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_0_sas_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_0_sas_latch_scin <= mas7_0_rpnu_latch_scout[9]
    mas7_0_rpnu_latch_act <= mas_update_pending_act[1]
    mas7_0_rpnu_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas7_0_rpnu_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas7_0_rpnu_latch_scin <= cat(mas7_0_rpnu_latch_scout[8..0], mas8_0_tgs_latch_scout)
    mas7_0_rpnu_q <= mas7_0_rpnu_latch_dout
    mas8_0_tgs_latch_act <= cat_emf_act_q[1]
    mas8_0_tgs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_0_tgs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_0_tgs_latch_scin <= mas8_0_vf_latch_scout
    mas8_0_vf_latch_act <= cat_emf_act_q[1]
    mas8_0_vf_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_0_vf_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_0_vf_latch_scin <= mas8_0_tlpid_latch_scout[7]
    mas8_0_tlpid_latch_act <= cat_emf_act_q[1]
    mas8_0_tlpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_0_tlpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_0_tlpid_latch_scin <= cat(mas8_0_tlpid_latch_scout[6..0], mas0_1_atsel_latch_scout)
    mas8_0_tlpid_q <= mas8_0_tlpid_latch_dout
    mas0_1_atsel_latch_act <= mas_update_pending_act[0]
    mas0_1_atsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_1_atsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_1_atsel_latch_scin <= mas0_1_esel_latch_scout[2]
    mas0_1_esel_latch_act <= mas_update_pending_act[0]
    mas0_1_esel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_1_esel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_1_esel_latch_scin <= cat(mas0_1_esel_latch_scout[1..0], mas0_1_hes_latch_scout)
    mas0_1_esel_q <= mas0_1_esel_latch_dout
    mas0_1_hes_latch_act <= mas_update_pending_act[0]
    mas0_1_hes_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_1_hes_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_1_hes_latch_scin <= mas0_1_wq_latch_scout[1]
    mas0_1_wq_latch_act <= mas_update_pending_act[0]
    mas0_1_wq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas0_1_wq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas0_1_wq_latch_scin <= cat(mas0_1_wq_latch_scout[0], mas1_1_v_latch_scout)
    mas0_1_wq_q <= mas0_1_wq_latch_dout
    mas1_1_v_latch_act <= mas_update_pending_act[0]
    mas1_1_v_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_v_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_v_latch_scin <= mas1_1_iprot_latch_scout
    mas1_1_iprot_latch_act <= mas_update_pending_act[0]
    mas1_1_iprot_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_iprot_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_iprot_latch_scin <= mas1_1_tid_latch_scout[13]
    mas1_1_tid_latch_act <= mas_update_pending_act[0]
    mas1_1_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_tid_latch_scin <= cat(mas1_1_tid_latch_scout[12..0], mas1_1_ind_latch_scout)
    mas1_1_tid_q <= mas1_1_tid_latch_dout
    mas1_1_ind_latch_act <= mas_update_pending_act[0]
    mas1_1_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_ind_latch_scin <= mas1_1_ts_latch_scout
    mas1_1_ts_latch_act <= mas_update_pending_act[0]
    mas1_1_ts_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_ts_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_ts_latch_scin <= mas1_1_tsize_latch_scout[3]
    mas1_1_tsize_latch_act <= mas_update_pending_act[0]
    mas1_1_tsize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas1_1_tsize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas1_1_tsize_latch_scin <= cat(mas1_1_tsize_latch_scout[2..0], mas2_1_epn_latch_scout[51])
    mas1_1_tsize_q <= mas1_1_tsize_latch_dout
    mas2_1_epn_latch_act <= mas_update_pending_act[0]
    mas2_1_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas2_1_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas2_1_epn_latch_scin <= cat(mas2_1_epn_latch_scout[50..0], mas2_1_wimge_latch_scout[4])
    mas2_1_epn_q <= mas2_1_epn_latch_dout
    mas2_1_wimge_latch_act <= mas_update_pending_act[0]
    mas2_1_wimge_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas2_1_wimge_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas2_1_wimge_latch_scin <= cat(mas2_1_wimge_latch_scout[3..0], mas3_1_rpnl_latch_scout[20])
    mas2_1_wimge_q <= mas2_1_wimge_latch_dout
    mas3_1_rpnl_latch_act <= mas_update_pending_act[0]
    mas3_1_rpnl_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_1_rpnl_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_1_rpnl_latch_scin <= cat(mas3_1_rpnl_latch_scout[19..0], mas3_1_ubits_latch_scout[3])
    mas3_1_rpnl_q <= mas3_1_rpnl_latch_dout
    mas3_1_ubits_latch_act <= mas_update_pending_act[0]
    mas3_1_ubits_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_1_ubits_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_1_ubits_latch_scin <= cat(mas3_1_ubits_latch_scout[2..0], mas3_1_usxwr_latch_scout[5])
    mas3_1_ubits_q <= mas3_1_ubits_latch_dout
    mas3_1_usxwr_latch_act <= mas_update_pending_act[0]
    mas3_1_usxwr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas3_1_usxwr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas3_1_usxwr_latch_scin <= cat(mas3_1_usxwr_latch_scout[4..0], mas5_1_sgs_latch_scout)
    mas3_1_usxwr_q <= mas3_1_usxwr_latch_dout
    mas4_1_indd_latch_act <= cat_emf_act_q[0]
    mas4_1_indd_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_1_indd_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_1_indd_latch_scin <= mas4_1_tsized_latch_scout[3]
    mas4_1_tsized_latch_act <= cat_emf_act_q[0]
    mas4_1_tsized_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_1_tsized_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_1_tsized_latch_scin <= cat(mas4_1_tsized_latch_scout[2..0], mas4_1_wimged_latch_scout[4])
    mas4_1_tsized_q <= mas4_1_tsized_latch_dout
    mas4_1_wimged_latch_act <= cat_emf_act_q[0]
    mas4_1_wimged_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas4_1_wimged_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas4_1_wimged_latch_scin <= cat(mas4_1_wimged_latch_scout[3..0], fpga_bcfg_gen_bcfg_spare_latch_scout[15])
    mas4_1_wimged_q <= mas4_1_wimged_latch_dout
    mas5_1_sgs_latch_act <= cat_emf_act_q[0]
    mas5_1_sgs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas5_1_sgs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas5_1_sgs_latch_scin <= mas5_1_slpid_latch_scout[7]
    mas5_1_slpid_latch_act <= cat_emf_act_q[0]
    mas5_1_slpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas5_1_slpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas5_1_slpid_latch_scin <= cat(mas5_1_slpid_latch_scout[6..0], mas6_1_spid_latch_scout[13])
    mas5_1_slpid_q <= mas5_1_slpid_latch_dout
    mas6_1_spid_latch_act <= mas_update_pending_act[0]
    mas6_1_spid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_1_spid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_1_spid_latch_scin <= cat(mas6_1_spid_latch_scout[12..0], mas6_1_isize_latch_scout[3])
    mas6_1_spid_q <= mas6_1_spid_latch_dout
    mas6_1_isize_latch_act <= mas_update_pending_act[0]
    mas6_1_isize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_1_isize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_1_isize_latch_scin <= cat(mas6_1_isize_latch_scout[2..0], mas6_1_sind_latch_scout)
    mas6_1_isize_q <= mas6_1_isize_latch_dout
    mas6_1_sind_latch_act <= mas_update_pending_act[0]
    mas6_1_sind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_1_sind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_1_sind_latch_scin <= mas6_1_sas_latch_scout
    mas6_1_sas_latch_act <= mas_update_pending_act[0]
    mas6_1_sas_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas6_1_sas_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas6_1_sas_latch_scin <= mas7_1_rpnu_latch_scout[9]
    mas7_1_rpnu_latch_act <= mas_update_pending_act[0]
    mas7_1_rpnu_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas7_1_rpnu_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas7_1_rpnu_latch_scin <= cat(mas7_1_rpnu_latch_scout[8..0], mas8_1_tgs_latch_scout)
    mas7_1_rpnu_q <= mas7_1_rpnu_latch_dout
    mas8_1_tgs_latch_act <= cat_emf_act_q[0]
    mas8_1_tgs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_1_tgs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_1_tgs_latch_scin <= mas8_1_vf_latch_scout
    mas8_1_vf_latch_act <= cat_emf_act_q[0]
    mas8_1_vf_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_1_vf_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_1_vf_latch_scin <= mas8_1_tlpid_latch_scout[7]
    mas8_1_tlpid_latch_act <= cat_emf_act_q[0]
    mas8_1_tlpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mas8_1_tlpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mas8_1_tlpid_latch_scin <= cat(mas8_1_tlpid_latch_scout[6..0], mmucsr0_tlb0fi_latch_scout)
    mas8_1_tlpid_q <= mas8_1_tlpid_latch_dout
    mmucsr0_tlb0fi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucsr0_tlb0fi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucsr0_tlb0fi_latch_scin <= lper_0_alpn_latch_scout[29]
    lper_0_alpn_latch_act <= mas_update_pending_act[1]
    lper_0_alpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lper_0_alpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lper_0_alpn_latch_scin <= cat(lper_0_alpn_latch_scout[28..0], lper_0_lps_latch_scout[3])
    lper_0_lps_latch_act <= mas_update_pending_act[1]
    lper_0_lps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lper_0_lps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lper_0_lps_latch_scin <= cat(lper_0_lps_latch_scout[2..0], lper_1_alpn_latch_scout[29])
    lper_1_alpn_latch_act <= mas_update_pending_act[0]
    lper_1_alpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lper_1_alpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lper_1_alpn_latch_scin <= cat(lper_1_alpn_latch_scout[28..0], lper_1_lps_latch_scout[3])
    lper_1_lps_latch_act <= mas_update_pending_act[0]
    lper_1_lps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lper_1_lps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lper_1_lps_latch_scin <= cat(lper_1_lps_latch_scout[2..0], spare_b_latch_scout[63])
    spr_mmu_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_mmu_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_mmu_act_latch_scin <= cat(spr_mmu_act_latch_scout[1..0], spr_val_act_latch_scout[3])
    spr_val_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_val_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_val_act_latch_scin <= cat(spr_val_act_latch_scout[2..0], cp_mm_except_taken_t0_latch_scout[5])
    cp_mm_except_taken_t0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_mm_except_taken_t0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_mm_except_taken_t0_latch_scin <= cat(cp_mm_except_taken_t0_latch_scout[4..0], tlb_mas_dtlb_error_pending_latch_scout[1])
    tlb_mas_dtlb_error_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas_dtlb_error_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas_dtlb_error_pending_latch_scin <= cat(tlb_mas_dtlb_error_pending_latch_scout[0], tlb_mas_itlb_error_pending_latch_scout[1])
    tlb_mas_itlb_error_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas_itlb_error_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas_itlb_error_pending_latch_scin <= cat(tlb_mas_itlb_error_pending_latch_scout[0], tlb_lper_we_pending_latch_scout[1])
    tlb_lper_we_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_lper_we_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_lper_we_pending_latch_scin <= cat(tlb_lper_we_pending_latch_scout[0], tlb_mmucr1_we_pending_latch_scout[1])
    tlb_mmucr1_we_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mmucr1_we_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mmucr1_we_pending_latch_scin <= cat(tlb_mmucr1_we_pending_latch_scout[0], ierat_mmucr1_we_pending_latch_scout[1])
    ierat_mmucr1_we_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_mmucr1_we_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_mmucr1_we_pending_latch_scin <= cat(ierat_mmucr1_we_pending_latch_scout[0], derat_mmucr1_we_pending_latch_scout[1])
    derat_mmucr1_we_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_mmucr1_we_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_mmucr1_we_pending_latch_scin <= cat(derat_mmucr1_we_pending_latch_scout[0], tlb_mas1_0_ts_error_latch_scout)
    tlb_mas1_0_ts_error_latch_act <= cat_emf_act_q[1]
    tlb_mas1_0_ts_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas1_0_ts_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas1_0_ts_error_latch_scin <= tlb_mas1_0_tid_error_latch_scout[13]
    tlb_mas1_0_tid_error_latch_act <= cat_emf_act_q[1]
    tlb_mas1_0_tid_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas1_0_tid_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas1_0_tid_error_latch_scin <= cat(tlb_mas1_0_tid_error_latch_scout[12..0], tlb_mas2_0_epn_error_latch_scout[51])
    tlb_mas2_0_epn_error_latch_act <= cat_emf_act_q[1]
    tlb_mas2_0_epn_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas2_0_epn_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas2_0_epn_error_latch_scin <= cat(tlb_mas2_0_epn_error_latch_scout[50..0], tlb_lper_0_lpn_latch_scout[29])
    tlb_lper_0_lpn_latch_act <= cat_emf_act_q[1]
    tlb_lper_0_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_lper_0_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_lper_0_lpn_latch_scin <= cat(tlb_lper_0_lpn_latch_scout[28..0], tlb_lper_0_lps_latch_scout[3])
    tlb_lper_0_lps_latch_act <= cat_emf_act_q[1]
    tlb_lper_0_lps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_lper_0_lps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_lper_0_lps_latch_scin <= cat(tlb_lper_0_lps_latch_scout[2..0], tlb_mmucr1_0_een_latch_scout[8])
    tlb_mmucr1_0_een_latch_act <= cat_emf_act_q[1]
    tlb_mmucr1_0_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mmucr1_0_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mmucr1_0_een_latch_scin <= cat(tlb_mmucr1_0_een_latch_scout[7..0], ierat_mmucr1_0_een_latch_scout[3])
    ierat_mmucr1_0_een_latch_act <= iu_mm_ierat_mmucr1_we_q[1]
    ierat_mmucr1_0_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_mmucr1_0_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_mmucr1_0_een_latch_scin <= cat(ierat_mmucr1_0_een_latch_scout[2..0], derat_mmucr1_0_een_latch_scout[4])
    derat_mmucr1_0_een_latch_act <= xu_mm_derat_mmucr1_we_q[1]
    derat_mmucr1_0_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_mmucr1_0_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_mmucr1_0_een_latch_scin <= cat(derat_mmucr1_0_een_latch_scout[3..0], cp_mm_except_taken_t1_latch_scout[5])
    cp_mm_except_taken_t1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_mm_except_taken_t1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_mm_except_taken_t1_latch_scin <= cat(cp_mm_except_taken_t1_latch_scout[4..0], tlb_mas1_1_ts_error_latch_scout)
    tlb_mas1_1_ts_error_latch_act <= cat_emf_act_q[0]
    tlb_mas1_1_ts_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas1_1_ts_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas1_1_ts_error_latch_scin <= tlb_mas1_1_tid_error_latch_scout[13]
    tlb_mas1_1_tid_error_latch_act <= cat_emf_act_q[0]
    tlb_mas1_1_tid_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas1_1_tid_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas1_1_tid_error_latch_scin <= cat(tlb_mas1_1_tid_error_latch_scout[12..0], tlb_mas2_1_epn_error_latch_scout[51])
    tlb_mas2_1_epn_error_latch_act <= cat_emf_act_q[0]
    tlb_mas2_1_epn_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mas2_1_epn_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mas2_1_epn_error_latch_scin <= cat(tlb_mas2_1_epn_error_latch_scout[50..0], tlb_lper_1_lpn_latch_scout[29])
    tlb_lper_1_lpn_latch_act <= cat_emf_act_q[0]
    tlb_lper_1_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_lper_1_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_lper_1_lpn_latch_scin <= cat(tlb_lper_1_lpn_latch_scout[28..0], tlb_lper_1_lps_latch_scout[3])
    tlb_lper_1_lps_latch_act <= cat_emf_act_q[0]
    tlb_lper_1_lps_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_lper_1_lps_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_lper_1_lps_latch_scin <= cat(tlb_lper_1_lps_latch_scout[2..0], tlb_mmucr1_1_een_latch_scout[8])
    tlb_mmucr1_1_een_latch_act <= cat_emf_act_q[0]
    tlb_mmucr1_1_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_mmucr1_1_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_mmucr1_1_een_latch_scin <= cat(tlb_mmucr1_1_een_latch_scout[7..0], ierat_mmucr1_1_een_latch_scout[3])
    ierat_mmucr1_1_een_latch_act <= iu_mm_ierat_mmucr1_we_q[0]
    ierat_mmucr1_1_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_mmucr1_1_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_mmucr1_1_een_latch_scin <= cat(ierat_mmucr1_1_een_latch_scout[2..0], derat_mmucr1_1_een_latch_scout[4])
    derat_mmucr1_1_een_latch_act <= xu_mm_derat_mmucr1_we_q[0]
    derat_mmucr1_1_een_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_mmucr1_1_een_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_mmucr1_1_een_latch_scin <= cat(derat_mmucr1_1_een_latch_scout[3..0], cswitch_latch_scout[3])
    cswitch_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cswitch_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cswitch_latch_scin <= cat(cswitch_latch_scout[2..0], ac_func_scan_in[1])
    cat_emf_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cat_emf_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cat_emf_act_latch_scin <= cat(cat_emf_act_latch_scout[0], ac_func_scan_in[0])
    spare_a_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_a_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_a_latch_scin <= cat(spare_a_latch_scout[30..0], spr_mmu_act_latch_scout[2])
    spare_b_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_b_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_b_latch_scin <= cat(spare_b_latch_scout[62..0], cat_emf_act_latch_scout[1])
    iu_mm_ierat_mmucr0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    iu_mm_ierat_mmucr0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    iu_mm_ierat_mmucr0_latch_scin <= iu_mm_ierat_mmucr0_latch_scout
    xu_mm_derat_mmucr0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_derat_mmucr0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_derat_mmucr0_latch_scin <= xu_mm_derat_mmucr0_latch_scout
    iu_mm_ierat_mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    iu_mm_ierat_mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    iu_mm_ierat_mmucr1_latch_scin <= iu_mm_ierat_mmucr1_latch_scout
    xu_mm_derat_mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_derat_mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_derat_mmucr1_latch_scin <= xu_mm_derat_mmucr1_latch_scout
    iu_mm_ierat_mmucr1_we_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    iu_mm_ierat_mmucr1_we_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    iu_mm_ierat_mmucr1_we_latch_scin <= iu_mm_ierat_mmucr1_we_latch_scout
    xu_mm_derat_mmucr1_we_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_derat_mmucr1_we_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_derat_mmucr1_we_latch_scin <= xu_mm_derat_mmucr1_we_latch_scout
    iu_mm_ierat_mmucr0_we_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    iu_mm_ierat_mmucr0_we_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    iu_mm_ierat_mmucr0_we_latch_scin <= iu_mm_ierat_mmucr0_we_latch_scout
    xu_mm_derat_mmucr0_we_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_derat_mmucr0_we_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_derat_mmucr0_we_latch_scin <= xu_mm_derat_mmucr0_we_latch_scout
    fpga_bcfg_gen_mmucfg_47to48_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    fpga_bcfg_gen_mmucfg_47to48_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    fpga_bcfg_gen_mmucfg_47to48_latch_scin <= cat(fpga_bcfg_gen_mmucfg_47to48_latch_scout[0], fpga_bcfg_gen_tlb0cfg_45to47_latch_scout[2])
    mmucfg_q <= fpga_bcfg_gen_mmucfg_47to48_latch_dout
    fpga_bcfg_gen_tlb0cfg_45to47_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    fpga_bcfg_gen_tlb0cfg_45to47_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    fpga_bcfg_gen_tlb0cfg_45to47_latch_scin <= cat(fpga_bcfg_gen_tlb0cfg_45to47_latch_scout[1..0], mmucr1_latch_scout[31])
    tlb0cfg_q <= fpga_bcfg_gen_tlb0cfg_45to47_latch_dout
    fpga_bcfg_gen_bcfg_spare_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    fpga_bcfg_gen_bcfg_spare_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    fpga_bcfg_gen_bcfg_spare_latch_scin <= cat(fpga_bcfg_gen_bcfg_spare_latch_scout[14..0], ac_bcfg_scan_in)
    perv_2to1_reg_din <= cat(
      pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_cfg_sl_thold_2, pc_cfg_slp_sl_thold_2,
      pc_func_slp_nsl_thold_2, pc_sg_2, pc_fce_2
    )
    pc_fce_1 <= perv_2to1_reg_q[0]
    pc_sg_1 <= perv_2to1_reg_q[1]
    pc_func_slp_nsl_thold_1 <= perv_2to1_reg_q[2]
    pc_cfg_slp_sl_thold_1 <= perv_2to1_reg_q[3]
    pc_cfg_sl_thold_1 <= perv_2to1_reg_q[4]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[5]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[6]
    perv_1to0_reg_din <= cat(
      pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_cfg_sl_thold_1, pc_cfg_slp_sl_thold_1,
      pc_func_slp_nsl_thold_1, pc_sg_1, pc_fce_1
    )
    pc_fce_0 <= perv_1to0_reg_q[0]
    pc_sg_0 <= perv_1to0_reg_q[1]
    pc_func_slp_nsl_thold_0 <= perv_1to0_reg_q[2]
    pc_cfg_slp_sl_thold_0 <= perv_1to0_reg_q[3]
    pc_cfg_sl_thold_0 <= perv_1to0_reg_q[4]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[5]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[6]
    bin_2bit <= lit(27, width: 8)
    cat_emf_act_d_0_0 <= (((spr_match_any_mmu & (spr_etid_in_q == lit(1, width: 2))) | mmucr2_act_override[0]) | (tlb_delayed_act[0] & xu_mm_ccr2_notlb_b))
    cat_emf_act_d_1_1 <= (((spr_match_any_mmu & (spr_etid_in_q == lit(0, width: 2))) | mmucr2_act_override[0]) | (tlb_delayed_act[1] & xu_mm_ccr2_notlb_b))
    cat_emf_act_d <= cat(cat_emf_act_d_1_1, cat_emf_act_d_0_0)
    spr_mmu_act_d_0_0 <= (spr_match_any_mmu | mmucr2_act_override[1])
    spr_mmu_act_d_1_1 <= ((spr_match_any_mmu & (spr_etid_in_q == lit(1, width: 2))) | mmucr2_act_override[1])
    spr_mmu_act_d_2_2 <= ((spr_match_any_mmu & (spr_etid_in_q == lit(0, width: 2))) | mmucr2_act_override[1])
    spr_mmu_act_d <= cat(spr_mmu_act_d_2_2, spr_mmu_act_d_1_1, spr_mmu_act_d_0_0)
    spr_val_act_d_0_0 <= spr_val_act_q[1]
    spr_val_act_d_1_1 <= spr_val_act_q[2]
    spr_val_act_d_2_2 <= spr_val_act_q[3]
    spr_val_act_d <= cat(xu_mm_slowspr_val, spr_val_act_d_2_2, spr_val_act_d_1_1, spr_val_act_d_0_0)
    spr_etid_onehot_0_0 <= (xu_mm_slowspr_etid == lit(3, width: 2))
    spr_etid_onehot_1_1 <= (xu_mm_slowspr_etid == lit(2, width: 2))
    spr_etid_onehot_2_2 <= (xu_mm_slowspr_etid == lit(1, width: 2))
    spr_etid_onehot_3_3 <= (xu_mm_slowspr_etid == lit(0, width: 2))
    spr_etid_onehot <= cat(spr_etid_onehot_3_3, spr_etid_onehot_2_2, spr_etid_onehot_1_1, spr_etid_onehot_0_0)
    spr_etid_in_onehot_0_0 <= (spr_etid_in_q == lit(3, width: 2))
    spr_etid_in_onehot_1_1 <= (spr_etid_in_q == lit(2, width: 2))
    spr_etid_in_onehot_2_2 <= (spr_etid_in_q == lit(1, width: 2))
    spr_etid_in_onehot_3_3 <= (spr_etid_in_q == lit(0, width: 2))
    spr_etid_in_onehot <= cat(
      spr_etid_in_onehot_3_3, spr_etid_in_onehot_2_2, spr_etid_in_onehot_1_1, spr_etid_in_onehot_0_0
    )
    spr_etid_int_onehot_0_0 <= (spr_etid_int_q == lit(3, width: 2))
    spr_etid_int_onehot_1_1 <= (spr_etid_int_q == lit(2, width: 2))
    spr_etid_int_onehot_2_2 <= (spr_etid_int_q == lit(1, width: 2))
    spr_etid_int_onehot_3_3 <= (spr_etid_int_q == lit(0, width: 2))
    spr_etid_int_onehot <= cat(
      spr_etid_int_onehot_3_3, spr_etid_int_onehot_2_2, spr_etid_int_onehot_1_1,
      spr_etid_int_onehot_0_0
    )
    spr_etid_flushed_3_3 <= (cp_flush_q[1] & spr_etid_onehot_3_3)
    spr_etid_flushed <= cat(spr_etid_flushed_3_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    spr_etid_in_flushed_3_3 <= (cp_flush_q[1] & spr_etid_in_onehot_3_3)
    spr_etid_in_flushed <= cat(spr_etid_in_flushed_3_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    spr_etid_int_flushed_3_3 <= (cp_flush_q[1] & spr_etid_int_onehot_3_3)
    spr_etid_int_flushed <= cat(spr_etid_int_flushed_3_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    unused_dc_threads_0_0 <= ((spr_etid_onehot_0_0 | spr_etid_in_onehot_0_0) | spr_etid_int_onehot_0_0)
    unused_dc_threads_1_1 <= ((spr_etid_onehot_1_1 | spr_etid_in_onehot_1_1) | spr_etid_int_onehot_1_1)
    unused_dc_threads_2_2 <= ((spr_etid_onehot_2_2 | spr_etid_in_onehot_2_2) | spr_etid_int_onehot_2_2)
    unused_dc_threads <= cat(unused_dc_threads_2_2, unused_dc_threads_1_1, unused_dc_threads_0_0)
    cp_flush_d <= cat(cp_flush, tidn)
    spr_ctl_in_d_2_2 <= (xu_mm_slowspr_val & (~spr_val_flushed))
    spr_ctl_in_d <= cat(spr_ctl_in_d_2_2, xu_mm_slowspr_rw, xu_mm_slowspr_done)
    spr_ctl_int_d_1_0 <= spr_ctl_in_q[1..0]
    spr_ctl_int_d_2_2 <= (spr_ctl_in_q[2] & (~spr_val_in_flushed))
    spr_ctl_int_d <= cat(spr_ctl_int_d_2_2, spr_ctl_int_d_1_0)
    _mmucr1_d_8_0_155 = (((spr_match_mmucr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(1, width: 1))) & (cswitch_q[3] == lit(0, width: 1)))
    _mmucr1_d_8_0_156 = (((spr_match_mmucr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))) & (cswitch_q[3] == lit(1, width: 1)))
    _mmucr1_d_8_0_157 = mux(((iu_mm_ierat_mmucr1_we_upd_0_0 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), cat(lit(0, width: 5), ierat_mmucr1_1_een_upd), mmucr1_q[8..0])
    _mmucr1_d_8_0_158 = mux(((iu_mm_ierat_mmucr1_we_upd_1_1 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), cat(lit(0, width: 5), ierat_mmucr1_0_een_upd), _mmucr1_d_8_0_157)
    _mmucr1_d_8_0_159 = mux(((xu_mm_derat_mmucr1_we_upd_0_0 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), cat(lit(0, width: 4), derat_mmucr1_1_een_upd), _mmucr1_d_8_0_158)
    _mmucr1_d_8_0_160 = mux(((xu_mm_derat_mmucr1_we_upd_1_1 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), cat(lit(0, width: 4), derat_mmucr1_0_een_upd), _mmucr1_d_8_0_159)
    _mmucr1_d_8_0_161 = mux(((tlb_mmucr1_we_upd_0_0 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), tlb_mmucr1_1_een_upd, _mmucr1_d_8_0_160)
    _mmucr1_d_8_0_162 = mux(((tlb_mmucr1_we_upd_1_1 == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), tlb_mmucr1_0_een_upd, _mmucr1_d_8_0_161)
    mmucr1_d_8_0 <= mux(_mmucr1_d_8_0_155, lit(0, width: 9), mux(_mmucr1_d_8_0_156, spr_data_int_q[8..0], _mmucr1_d_8_0_162))
    _mmucr1_d_9_9_163 = mux(((reduce_or(tlb_mmucr1_we_upd) == lit(1, width: 1)) & (mmucr1_q[11..9] == lit(0, width: 3))), lit(1, width: 1), mmucr1_q[9])
    mmucr1_d_9_9 <= mux(_mmucr1_d_8_0_155, lit(0, width: 1), mux(_mmucr1_d_8_0_156, spr_data_int_q[9], _mmucr1_d_9_9_163))
    _mmucr1_d_10_10_164 = ((reduce_or(xu_mm_derat_mmucr1_we_upd) == lit(1, width: 1)) & (reduce_or(tlb_mmucr1_we_upd) == lit(0, width: 1)))
    _mmucr1_d_10_10_165 = mux((_mmucr1_d_10_10_164 & (mmucr1_q[11..9] == lit(0, width: 3))), lit(1, width: 1), mmucr1_q[10])
    mmucr1_d_10_10 <= mux(_mmucr1_d_8_0_155, lit(0, width: 1), mux(_mmucr1_d_8_0_156, spr_data_int_q[10], _mmucr1_d_10_10_165))
    _mmucr1_d_11_11_166 = ((reduce_or(iu_mm_ierat_mmucr1_we_upd) == lit(1, width: 1)) & (reduce_or(xu_mm_derat_mmucr1_we_upd) == lit(0, width: 1)))
    _mmucr1_d_11_11_167 = ((_mmucr1_d_11_11_166 & (reduce_or(tlb_mmucr1_we_upd) == lit(0, width: 1))) & (mmucr1_q[11..9] == lit(0, width: 3)))
    _mmucr1_d_11_11_168 = mux(_mmucr1_d_8_0_156, spr_data_int_q[11], mux(_mmucr1_d_11_11_167, lit(1, width: 1), mmucr1_q[11]))
    mmucr1_d_11_11 <= mux(_mmucr1_d_8_0_155, lit(0, width: 1), _mmucr1_d_11_11_168)
    mmucr1_d_13_12 <= mux(((spr_match_mmucr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[13..12], mmucr1_q[13..12])
    mmucr1_d_14_14 <= mux(((spr_match_mmucr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), (spr_data_int_q[14] & (~cswitch_q[2])), mmucr1_q[14])
    mmucr1_d_31_15 <= mux(((spr_match_mmucr1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..15], mmucr1_q[31..15])
    mmucr1_d <= cat(
      mmucr1_d_31_15, mmucr1_d_14_14, mmucr1_d_13_12, mmucr1_d_11_11, mmucr1_d_10_10, mmucr1_d_9_9,
      mmucr1_d_8_0
    )
    _tstmode4k_0_d_1_0_169 = (((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))) & (tstmode4k_0_q[3] == lit(1, width: 1)))
    _tstmode4k_0_d_1_0_170 = mux(((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 2), tstmode4k_0_q[1..0])
    tstmode4k_0_d_1_0 <= mux((_tstmode4k_0_d_1_0_169 & (spr_data_int_q[31..20] == lit(0xc3b, width: 12))), spr_data_int_q[17..16], _tstmode4k_0_d_1_0_170)
    _tstmode4k_0_d_2_2_171 = mux(((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 1), tstmode4k_0_q[2])
    tstmode4k_0_d_2_2 <= mux((_tstmode4k_0_d_1_0_169 & (spr_data_int_q[31..20] == lit(0xc3b, width: 12))), lit(1, width: 1), _tstmode4k_0_d_2_2_171)
    _tstmode4k_0_d_3_3_172 = (((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))) & (spr_data_int_q[31..16] == lit(0x5a69, width: 16)))
    _tstmode4k_0_d_3_3_173 = mux(((spr_match_mmucr3_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 1), tstmode4k_0_q[3])
    tstmode4k_0_d_3_3 <= mux(_tstmode4k_0_d_3_3_172, lit(1, width: 1), _tstmode4k_0_d_3_3_173)
    tstmode4k_0_d <= cat(tstmode4k_0_d_3_3, tstmode4k_0_d_2_2, tstmode4k_0_d_1_0)
    _tstmode4k_1_d_1_0_174 = (((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))) & (tstmode4k_1_q[3] == lit(1, width: 1)))
    _tstmode4k_1_d_1_0_175 = mux(((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 2), tstmode4k_1_q[1..0])
    tstmode4k_1_d_1_0 <= mux((_tstmode4k_1_d_1_0_174 & (spr_data_int_q[31..20] == lit(0xc3b, width: 12))), spr_data_int_q[17..16], _tstmode4k_1_d_1_0_175)
    _tstmode4k_1_d_2_2_176 = mux(((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 1), tstmode4k_1_q[2])
    tstmode4k_1_d_2_2 <= mux((_tstmode4k_1_d_1_0_174 & (spr_data_int_q[31..20] == lit(0xc3b, width: 12))), lit(1, width: 1), _tstmode4k_1_d_2_2_176)
    _tstmode4k_1_d_3_3_177 = (((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))) & (spr_data_int_q[31..16] == lit(0x5a69, width: 16)))
    _tstmode4k_1_d_3_3_178 = mux(((spr_match_mmucr3_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), lit(0, width: 1), tstmode4k_1_q[3])
    tstmode4k_1_d_3_3 <= mux(_tstmode4k_1_d_3_3_177, lit(1, width: 1), _tstmode4k_1_d_3_3_178)
    tstmode4k_1_d <= cat(tstmode4k_1_d_3_3, tstmode4k_1_d_2_2, tstmode4k_1_d_1_0)
    tlb_mas_dtlb_error_upd_0_0 <= ((tlb_mas_dtlb_error_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[4..0] == lit(24, width: 5)).replicate(1))
    tlb_mas_dtlb_error_upd_1_1 <= ((tlb_mas_dtlb_error_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[4..0] == lit(24, width: 5)).replicate(1))
    tlb_mas_dtlb_error_upd <= cat(tlb_mas_dtlb_error_upd_1_1, tlb_mas_dtlb_error_upd_0_0)
    tlb_mas_itlb_error_upd_0_0 <= ((tlb_mas_itlb_error_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[4..0] == lit(8, width: 5)).replicate(1))
    tlb_mas_itlb_error_upd_1_1 <= ((tlb_mas_itlb_error_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[4..0] == lit(8, width: 5)).replicate(1))
    tlb_mas_itlb_error_upd <= cat(tlb_mas_itlb_error_upd_1_1, tlb_mas_itlb_error_upd_0_0)
    tlb_lper_we_upd_0_0 <= ((tlb_lper_we_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[3..0] == lit(2, width: 4)).replicate(1))
    tlb_lper_we_upd_1_1 <= ((tlb_lper_we_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[3..0] == lit(2, width: 4)).replicate(1))
    tlb_lper_we_upd <= cat(tlb_lper_we_upd_1_1, tlb_lper_we_upd_0_0)
    tlb_mmucr1_we_upd_0_0 <= ((tlb_mmucr1_we_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4)).replicate(1))
    tlb_mmucr1_we_upd_1_1 <= ((tlb_mmucr1_we_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4)).replicate(1))
    tlb_mmucr1_we_upd <= cat(tlb_mmucr1_we_upd_1_1, tlb_mmucr1_we_upd_0_0)
    iu_mm_ierat_mmucr1_we_upd_0_0 <= ((ierat_mmucr1_we_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4)).replicate(1))
    iu_mm_ierat_mmucr1_we_upd_1_1 <= ((ierat_mmucr1_we_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4)).replicate(1))
    iu_mm_ierat_mmucr1_we_upd <= cat(iu_mm_ierat_mmucr1_we_upd_1_1, iu_mm_ierat_mmucr1_we_upd_0_0)
    xu_mm_derat_mmucr1_we_upd_0_0 <= ((derat_mmucr1_we_pending_q[0] & cp_mm_except_taken_t1_q[5]) & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4)).replicate(1))
    xu_mm_derat_mmucr1_we_upd_1_1 <= ((derat_mmucr1_we_pending_q[1] & cp_mm_except_taken_t0_q[5]) & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4)).replicate(1))
    xu_mm_derat_mmucr1_we_upd <= cat(xu_mm_derat_mmucr1_we_upd_1_1, xu_mm_derat_mmucr1_we_upd_0_0)
    _tlb_mas_dtlb_error_pending_d_0_0_179 = ((tlb_mas_dtlb_error_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[5] == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_0_0_180 = ((tlb_mas_dtlb_error_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_0_0_181 = ((tlb_mas_dtlb_error_pending_q[0] == lit(0, width: 1)) & (tlb_mas_dtlb_error == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_0_0_182 = mux((_tlb_mas_dtlb_error_pending_d_0_0_181 & (tlb_mas_thdid[0] == lit(1, width: 1))), lit(1, width: 1), tlb_mas_dtlb_error_pending_q[0])
    _tlb_mas_dtlb_error_pending_d_0_0_183 = mux(_tlb_mas_dtlb_error_pending_d_0_0_180, lit(0, width: 1), _tlb_mas_dtlb_error_pending_d_0_0_182)
    tlb_mas_dtlb_error_pending_d_0_0 <= mux((_tlb_mas_dtlb_error_pending_d_0_0_179 & (cp_mm_except_taken_t1_q[4..0] == lit(24, width: 5))), lit(0, width: 1), _tlb_mas_dtlb_error_pending_d_0_0_183)
    _tlb_mas_dtlb_error_pending_d_1_1_184 = ((tlb_mas_dtlb_error_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_1_1_185 = ((tlb_mas_dtlb_error_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_1_1_186 = ((tlb_mas_dtlb_error_pending_q[1] == lit(0, width: 1)) & (tlb_mas_dtlb_error == lit(1, width: 1)))
    _tlb_mas_dtlb_error_pending_d_1_1_187 = mux((_tlb_mas_dtlb_error_pending_d_1_1_186 & (tlb_mas_thdid[1] == lit(1, width: 1))), lit(1, width: 1), tlb_mas_dtlb_error_pending_q[1])
    _tlb_mas_dtlb_error_pending_d_1_1_188 = mux(_tlb_mas_dtlb_error_pending_d_1_1_185, lit(0, width: 1), _tlb_mas_dtlb_error_pending_d_1_1_187)
    tlb_mas_dtlb_error_pending_d_1_1 <= mux((_tlb_mas_dtlb_error_pending_d_1_1_184 & (cp_mm_except_taken_t0_q[4..0] == lit(24, width: 5))), lit(0, width: 1), _tlb_mas_dtlb_error_pending_d_1_1_188)
    tlb_mas_dtlb_error_pending_d <= cat(tlb_mas_dtlb_error_pending_d_1_1, tlb_mas_dtlb_error_pending_d_0_0)
    _tlb_mas_itlb_error_pending_d_0_0_189 = ((tlb_mas_itlb_error_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[5] == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_0_0_190 = ((tlb_mas_itlb_error_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_0_0_191 = ((tlb_mas_itlb_error_pending_q[0] == lit(0, width: 1)) & (tlb_mas_itlb_error == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_0_0_192 = mux((_tlb_mas_itlb_error_pending_d_0_0_191 & (tlb_mas_thdid[0] == lit(1, width: 1))), lit(1, width: 1), tlb_mas_itlb_error_pending_q[0])
    _tlb_mas_itlb_error_pending_d_0_0_193 = mux(_tlb_mas_itlb_error_pending_d_0_0_190, lit(0, width: 1), _tlb_mas_itlb_error_pending_d_0_0_192)
    tlb_mas_itlb_error_pending_d_0_0 <= mux((_tlb_mas_itlb_error_pending_d_0_0_189 & (cp_mm_except_taken_t1_q[4..0] == lit(8, width: 5))), lit(0, width: 1), _tlb_mas_itlb_error_pending_d_0_0_193)
    _tlb_mas_itlb_error_pending_d_1_1_194 = ((tlb_mas_itlb_error_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_1_1_195 = ((tlb_mas_itlb_error_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_1_1_196 = ((tlb_mas_itlb_error_pending_q[1] == lit(0, width: 1)) & (tlb_mas_itlb_error == lit(1, width: 1)))
    _tlb_mas_itlb_error_pending_d_1_1_197 = mux((_tlb_mas_itlb_error_pending_d_1_1_196 & (tlb_mas_thdid[1] == lit(1, width: 1))), lit(1, width: 1), tlb_mas_itlb_error_pending_q[1])
    _tlb_mas_itlb_error_pending_d_1_1_198 = mux(_tlb_mas_itlb_error_pending_d_1_1_195, lit(0, width: 1), _tlb_mas_itlb_error_pending_d_1_1_197)
    tlb_mas_itlb_error_pending_d_1_1 <= mux((_tlb_mas_itlb_error_pending_d_1_1_194 & (cp_mm_except_taken_t0_q[4..0] == lit(8, width: 5))), lit(0, width: 1), _tlb_mas_itlb_error_pending_d_1_1_198)
    tlb_mas_itlb_error_pending_d <= cat(tlb_mas_itlb_error_pending_d_1_1, tlb_mas_itlb_error_pending_d_0_0)
    _tlb_lper_we_pending_d_0_0_199 = ((tlb_lper_we_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[5] == lit(1, width: 1)))
    _tlb_lper_we_pending_d_0_0_200 = mux(((tlb_lper_we_pending_q[0] == lit(0, width: 1)) & (tlb_lper_we[0] == lit(1, width: 1))), lit(1, width: 1), tlb_lper_we_pending_q[0])
    _tlb_lper_we_pending_d_0_0_201 = mux(((tlb_lper_we_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1))), lit(0, width: 1), _tlb_lper_we_pending_d_0_0_200)
    tlb_lper_we_pending_d_0_0 <= mux((_tlb_lper_we_pending_d_0_0_199 & (cp_mm_except_taken_t1_q[3..0] == lit(2, width: 4))), lit(0, width: 1), _tlb_lper_we_pending_d_0_0_201)
    _tlb_lper_we_pending_d_1_1_202 = ((tlb_lper_we_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _tlb_lper_we_pending_d_1_1_203 = mux(((tlb_lper_we_pending_q[1] == lit(0, width: 1)) & (tlb_lper_we[1] == lit(1, width: 1))), lit(1, width: 1), tlb_lper_we_pending_q[1])
    _tlb_lper_we_pending_d_1_1_204 = mux(((tlb_lper_we_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1))), lit(0, width: 1), _tlb_lper_we_pending_d_1_1_203)
    tlb_lper_we_pending_d_1_1 <= mux((_tlb_lper_we_pending_d_1_1_202 & (cp_mm_except_taken_t0_q[3..0] == lit(2, width: 4))), lit(0, width: 1), _tlb_lper_we_pending_d_1_1_204)
    tlb_lper_we_pending_d <= cat(tlb_lper_we_pending_d_1_1, tlb_lper_we_pending_d_0_0)
    _tlb_mmucr1_we_pending_d_0_0_205 = ((tlb_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[5] == lit(1, width: 1)))
    _tlb_mmucr1_we_pending_d_0_0_206 = mux(((tlb_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_mmucr1_1_een_d_61, lit(1, width: 1), tlb_mmucr1_we_pending_q[0]))
    tlb_mmucr1_we_pending_d_0_0 <= mux((_tlb_mmucr1_we_pending_d_0_0_205 & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _tlb_mmucr1_we_pending_d_0_0_206)
    _tlb_mmucr1_we_pending_d_1_1_207 = ((tlb_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _tlb_mmucr1_we_pending_d_1_1_208 = mux(((tlb_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_mmucr1_0_een_d_57, lit(1, width: 1), tlb_mmucr1_we_pending_q[1]))
    tlb_mmucr1_we_pending_d_1_1 <= mux((_tlb_mmucr1_we_pending_d_1_1_207 & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _tlb_mmucr1_we_pending_d_1_1_208)
    tlb_mmucr1_we_pending_d <= cat(tlb_mmucr1_we_pending_d_1_1, tlb_mmucr1_we_pending_d_0_0)
    _ierat_mmucr1_we_pending_d_0_0_209 = ((ierat_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[5] == lit(1, width: 1)))
    _ierat_mmucr1_we_pending_d_0_0_210 = mux(((ierat_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1))), lit(0, width: 1), mux(_ierat_mmucr1_1_een_d_62, lit(1, width: 1), ierat_mmucr1_we_pending_q[0]))
    ierat_mmucr1_we_pending_d_0_0 <= mux((_ierat_mmucr1_we_pending_d_0_0_209 & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _ierat_mmucr1_we_pending_d_0_0_210)
    _ierat_mmucr1_we_pending_d_1_1_211 = ((ierat_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _ierat_mmucr1_we_pending_d_1_1_212 = mux(((ierat_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1))), lit(0, width: 1), mux(_ierat_mmucr1_0_een_d_58, lit(1, width: 1), ierat_mmucr1_we_pending_q[1]))
    ierat_mmucr1_we_pending_d_1_1 <= mux((_ierat_mmucr1_we_pending_d_1_1_211 & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _ierat_mmucr1_we_pending_d_1_1_212)
    ierat_mmucr1_we_pending_d <= cat(ierat_mmucr1_we_pending_d_1_1, ierat_mmucr1_we_pending_d_0_0)
    _derat_mmucr1_we_pending_d_0_0_213 = ((derat_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_mm_except_taken_t1_q[4] == lit(1, width: 1)))
    _derat_mmucr1_we_pending_d_0_0_214 = mux(((derat_mmucr1_we_pending_q[0] == lit(1, width: 1)) & (cp_flush_p1_q[0] == lit(1, width: 1))), lit(0, width: 1), mux(_derat_mmucr1_1_een_d_63, lit(1, width: 1), derat_mmucr1_we_pending_q[0]))
    derat_mmucr1_we_pending_d_0_0 <= mux((_derat_mmucr1_we_pending_d_0_0_213 & (cp_mm_except_taken_t1_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _derat_mmucr1_we_pending_d_0_0_214)
    _derat_mmucr1_we_pending_d_1_1_215 = ((derat_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_mm_except_taken_t0_q[5] == lit(1, width: 1)))
    _derat_mmucr1_we_pending_d_1_1_216 = mux(((derat_mmucr1_we_pending_q[1] == lit(1, width: 1)) & (cp_flush_p1_q[1] == lit(1, width: 1))), lit(0, width: 1), mux(_derat_mmucr1_0_een_d_59, lit(1, width: 1), derat_mmucr1_we_pending_q[1]))
    derat_mmucr1_we_pending_d_1_1 <= mux((_derat_mmucr1_we_pending_d_1_1_215 & (cp_mm_except_taken_t0_q[3..0] == lit(1, width: 4))), lit(0, width: 1), _derat_mmucr1_we_pending_d_1_1_216)
    derat_mmucr1_we_pending_d <= cat(derat_mmucr1_we_pending_d_1_1, derat_mmucr1_we_pending_d_0_0)
    lper_0_alpn_d_19_0 <= mux(((spr_match_lper_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..12], mux((tlb_lper_we_upd_1_1 == lit(1, width: 1)), tlb_lper_0_lpn_upd[19..0], lper_0_alpn_q[19..0]))
    _lper_0_alpn_d_29_20_217 = mux((tlb_lper_we_upd_1_1 == lit(1, width: 1)), tlb_lper_0_lpn_upd[29..20], lper_0_alpn_q[29..20])
    _lper_0_alpn_d_29_20_218 = mux(((spr_match_lperu_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[9..0], _lper_0_alpn_d_29_20_217)
    lper_0_alpn_d_29_20 <= mux(((spr_match_lper_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[41..32], _lper_0_alpn_d_29_20_218)
    lper_0_alpn_d <= cat(lper_0_alpn_d_29_20, lper_0_alpn_d_19_0)
    lper_1_alpn_d_19_0 <= mux(((spr_match_lper_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..12], mux((tlb_lper_we_upd_0_0 == lit(1, width: 1)), tlb_lper_1_lpn_upd[19..0], lper_1_alpn_q[19..0]))
    _lper_1_alpn_d_29_20_219 = mux((tlb_lper_we_upd_0_0 == lit(1, width: 1)), tlb_lper_1_lpn_upd[29..20], lper_1_alpn_q[29..20])
    _lper_1_alpn_d_29_20_220 = mux(((spr_match_lperu_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[9..0], _lper_1_alpn_d_29_20_219)
    lper_1_alpn_d_29_20 <= mux(((spr_match_lper_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[41..32], _lper_1_alpn_d_29_20_220)
    lper_1_alpn_d <= cat(lper_1_alpn_d_29_20, lper_1_alpn_d_19_0)
    _mas2_0_epn_d_19_0_221 = mux(_mmucr3_0_d_49, tlb_mas2_epn[19..0], mux(_mmucr3_0_d_51, lrat_mas2_epn[19..0], mas2_0_epn_q[19..0]))
    mas2_0_epn_d_19_0 <= mux(((spr_match_mas2_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..12], mux(_mas1_0_tid_d_74, tlb_mas2_0_epn_error_upd[19..0], _mas2_0_epn_d_19_0_221))
    _mas2_0_epn_d_51_20_222 = mux(_mmucr3_0_d_49, tlb_mas2_epn[51..20], mux(_mmucr3_0_d_51, lrat_mas2_epn[51..20], mas2_0_epn_q[51..20]))
    _mas2_0_epn_d_51_20_223 = mux(((spr_match_mas2_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63..32], mux(_mas1_0_tid_d_74, tlb_mas2_0_epn_error_upd[51..20], _mas2_0_epn_d_51_20_222))
    mas2_0_epn_d_51_20 <= mux(((spr_match_mas2u_0_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..0], _mas2_0_epn_d_51_20_223)
    mas2_0_epn_d <= cat(mas2_0_epn_d_51_20, mas2_0_epn_d_19_0)
    _mas2_1_epn_d_19_0_224 = mux(_mmucr3_1_d_53, tlb_mas2_epn[19..0], mux(_mmucr3_1_d_54, lrat_mas2_epn[19..0], mas2_1_epn_q[19..0]))
    mas2_1_epn_d_19_0 <= mux(((spr_match_mas2_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..12], mux(_mas1_1_tid_d_99, tlb_mas2_1_epn_error_upd[19..0], _mas2_1_epn_d_19_0_224))
    _mas2_1_epn_d_51_20_225 = mux(_mmucr3_1_d_53, tlb_mas2_epn[51..20], mux(_mmucr3_1_d_54, lrat_mas2_epn[51..20], mas2_1_epn_q[51..20]))
    _mas2_1_epn_d_51_20_226 = mux(((spr_match_mas2_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[63..32], mux(_mas1_1_tid_d_99, tlb_mas2_1_epn_error_upd[51..20], _mas2_1_epn_d_51_20_225))
    mas2_1_epn_d_51_20 <= mux(((spr_match_mas2u_1_q == lit(1, width: 1)) & (spr_ctl_int_q[1] == lit(0, width: 1))), spr_data_int_q[31..0], _mas2_1_epn_d_51_20_226)
    mas2_1_epn_d <= cat(mas2_1_epn_d_51_20, mas2_1_epn_d_19_0)
    spr_ctl_out_d_0_0 <= ((spr_ctl_int_q[0] | spr_match_any_mmu_q) & (~spr_val_int_flushed))
    spr_ctl_out_d_1_1 <= spr_ctl_int_q[1]
    spr_ctl_out_d_2_2 <= (spr_ctl_int_q[2] & (~spr_val_int_flushed))
    spr_ctl_out_d <= cat(spr_ctl_out_d_2_2, spr_ctl_out_d_1_1, spr_ctl_out_d_0_0)
    _spr_data_out_d_31_0_227 = (cat(lit(0, width: 1).replicate(18), pid0_q) & (spr_match_pid0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_228 = ((cat(lit(0, width: 24), lpidr_q) & (spr_match_lpidr_q & spr_ctl_int_q[1]).replicate(32)) | _spr_data_out_d_31_0_227)
    _spr_data_out_d_31_0_229 = (cat(mmucr0_0_q[19..14], lit(0, width: 12), mmucr0_0_q[13..0]) & (spr_match_mmucr0_0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_230 = ((_spr_data_out_d_31_0_228 | _spr_data_out_d_31_0_229) | (mmucr1_q & (spr_match_mmucr1_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_231 = cat(
      lit(0, width: 1).replicate(17), mmucr3_0_q[14..5], lit(0, width: 1), mmucr3_0_q[3..2],
      lit(0, width: 1).replicate(2)
    )
    _spr_data_out_d_31_0_232 = ((_spr_data_out_d_31_0_230 | (mmucr2_q & (spr_match_mmucr2_q & spr_ctl_int_q[1]).replicate(32))) | (_spr_data_out_d_31_0_231 & (spr_match_mmucr3_0_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_233 = (cat(mesr1_q, lit(0, width: 1).replicate(8)) & (spr_match_mesr1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_234 = (cat(mesr2_q, lit(0, width: 1).replicate(8)) & (spr_match_mesr2_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_235 = (cat(lit(0, width: 29), mmucsr0_tlb0fi_q, lit(0, width: 2)) & (spr_match_mmucsr0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_236 = (((_spr_data_out_d_31_0_232 | _spr_data_out_d_31_0_233) | _spr_data_out_d_31_0_234) | _spr_data_out_d_31_0_235)
    _spr_data_out_d_31_0_237 = (cat(lit(0x42a, width: 15), mmucfg_q, lit(0x341, width: 15)) & (spr_match_mmucfg_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_238 = (cat(lit(128, width: 13), tlb0cfg_q, lit(0xa200, width: 16)) & (spr_match_tlb0cfg_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_239 = (((_spr_data_out_d_31_0_236 | _spr_data_out_d_31_0_237) | _spr_data_out_d_31_0_238) | (lit(0x104444, width: 32) & (spr_match_tlb0ps_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_240 = (_spr_data_out_d_31_0_239 | (lit(0x542008, width: 32) & (spr_match_lratcfg_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_241 = (_spr_data_out_d_31_0_240 | (lit(0x51544400, width: 32) & (spr_match_lratps_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_242 = (_spr_data_out_d_31_0_241 | (lit(0x91942, width: 32) & (spr_match_eptcfg_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_243 = (cat(lper_0_alpn_q[19..0], lit(0, width: 8), lper_0_lps_q) & (spr_match_lper_0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_244 = (cat(lit(0, width: 1).replicate(22), lper_0_alpn_q[29..20]) & (spr_match_lperu_0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_245 = (cat(lit(0, width: 1).replicate(18), pid1_q) & (spr_match_pid1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_246 = (((_spr_data_out_d_31_0_242 | _spr_data_out_d_31_0_243) | _spr_data_out_d_31_0_244) | _spr_data_out_d_31_0_245)
    _spr_data_out_d_31_0_247 = (cat(mmucr0_1_q[19..14], lit(0, width: 12), mmucr0_1_q[13..0]) & (spr_match_mmucr0_1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_248 = cat(
      lit(0, width: 1).replicate(17), mmucr3_1_q[14..5], lit(0, width: 1), mmucr3_1_q[3..2],
      lit(0, width: 1).replicate(2)
    )
    _spr_data_out_d_31_0_249 = ((_spr_data_out_d_31_0_246 | _spr_data_out_d_31_0_247) | (_spr_data_out_d_31_0_248 & (spr_match_mmucr3_1_q & spr_ctl_int_q[1]).replicate(32)))
    _spr_data_out_d_31_0_250 = (cat(lper_1_alpn_q[19..0], lit(0, width: 8), lper_1_lps_q) & (spr_match_lper_1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_251 = (cat(lit(0, width: 1).replicate(22), lper_1_alpn_q[29..20]) & (spr_match_lperu_1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_31_0_252 = (((_spr_data_out_d_31_0_249 | _spr_data_out_d_31_0_250) | _spr_data_out_d_31_0_251) | (spr_mas_data_out_q[31..0] & (spr_match_any_mas_q & spr_ctl_int_q[1]).replicate(32)))
    spr_data_out_d_31_0 <= (_spr_data_out_d_31_0_252 | (spr_data_int_q[31..0] & (~spr_match_any_mmu_q).replicate(32)))
    _spr_data_out_d_63_32_253 = (cat(lit(0, width: 22), lper_0_alpn_q[29..20]) & (spr_match_lper_0_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_63_32_254 = (cat(lit(0, width: 1).replicate(22), lper_1_alpn_q[29..20]) & (spr_match_lper_1_q & spr_ctl_int_q[1]).replicate(32))
    _spr_data_out_d_63_32_255 = ((_spr_data_out_d_63_32_253 | _spr_data_out_d_63_32_254) | (spr_mas_data_out_q[63..32] & (spr_match_any_mas_q & spr_ctl_int_q[1]).replicate(32)))
    spr_data_out_d_63_32 <= (_spr_data_out_d_63_32_255 | (spr_data_int_q[63..32] & ((~spr_match_any_mmu_q) | (~spr_ctl_int_q[1])).replicate(32)))
    spr_data_out_d <= cat(spr_data_out_d_63_32, spr_data_out_d_31_0)
    _spr_mas_data_out_31_0_256 = cat(
      mas0_0_atsel_q, lit(0, width: 12), mas0_0_esel_q, lit(0, width: 1), mas0_0_hes_q, mas0_0_wq_q,
      lit(0, width: 12)
    )
    _spr_mas_data_out_31_0_257 = cat(
      mas1_0_v_q, mas1_0_iprot_q, mas1_0_tid_q, lit(0, width: 2), mas1_0_ind_q, mas1_0_ts_q,
      mas1_0_tsize_q, lit(0, width: 8)
    )
    _spr_mas_data_out_31_0_258 = (_spr_mas_data_out_31_0_257 & ((spr_match_mas1_0 | spr_match_mas01_64b_0) | spr_match_mas81_64b_0).replicate(32))
    _spr_mas_data_out_31_0_259 = (((_spr_mas_data_out_31_0_256 & spr_match_mas0_0.replicate(32)) | _spr_mas_data_out_31_0_258) | (cat(mas2_0_epn_q[19..0], lit(0, width: 7), mas2_0_wimge_q) & spr_match_mas2_0.replicate(32)))
    _spr_mas_data_out_31_0_260 = (cat(mas3_0_rpnl_q, lit(0, width: 1), mas3_0_ubits_q, mas3_0_usxwr_q) & (spr_match_mas3_0 | spr_match_mas73_64b_0).replicate(32))
    _spr_mas_data_out_31_0_261 = ((_spr_mas_data_out_31_0_259 | (mas2_0_epn_q[51..20] & spr_match_mas2u_0.replicate(32))) | _spr_mas_data_out_31_0_260)
    _spr_mas_data_out_31_0_262 = cat(
      lit(0, width: 16), mas4_0_indd_q, lit(0, width: 3), mas4_0_tsized_q, lit(0, width: 3),
      mas4_0_wimged_q
    )
    _spr_mas_data_out_31_0_263 = ((_spr_mas_data_out_31_0_261 | (_spr_mas_data_out_31_0_262 & spr_match_mas4_0.replicate(32))) | (cat(mas5_0_sgs_q, lit(0, width: 23), mas5_0_slpid_q) & spr_match_mas5_0.replicate(32)))
    _spr_mas_data_out_31_0_264 = cat(
      lit(0, width: 2), mas6_0_spid_q, lit(0, width: 4), mas6_0_isize_q, lit(0, width: 6),
      mas6_0_sind_q, mas6_0_sas_q
    )
    _spr_mas_data_out_31_0_265 = (_spr_mas_data_out_31_0_263 | (_spr_mas_data_out_31_0_264 & (spr_match_mas6_0 | spr_match_mas56_64b_0).replicate(32)))
    _spr_mas_data_out_31_0_266 = (_spr_mas_data_out_31_0_265 | (cat(lit(0, width: 22), mas7_0_rpnu_q) & spr_match_mas7_0.replicate(32)))
    _spr_mas_data_out_31_0_267 = (cat(mas8_0_tgs_q, mas8_0_vf_q, lit(0, width: 22), mas8_0_tlpid_q) & spr_match_mas8_0.replicate(32))
    _spr_mas_data_out_31_0_268 = cat(
      mas0_1_atsel_q, lit(0, width: 12), mas0_1_esel_q, lit(0, width: 1), mas0_1_hes_q, mas0_1_wq_q,
      lit(0, width: 12)
    )
    _spr_mas_data_out_31_0_269 = ((_spr_mas_data_out_31_0_266 | _spr_mas_data_out_31_0_267) | (_spr_mas_data_out_31_0_268 & spr_match_mas0_1.replicate(32)))
    _spr_mas_data_out_31_0_270 = cat(
      mas1_1_v_q, mas1_1_iprot_q, mas1_1_tid_q, lit(0, width: 2), mas1_1_ind_q, mas1_1_ts_q,
      mas1_1_tsize_q, lit(0, width: 8)
    )
    _spr_mas_data_out_31_0_271 = (_spr_mas_data_out_31_0_270 & ((spr_match_mas1_1 | spr_match_mas01_64b_1) | spr_match_mas81_64b_1).replicate(32))
    _spr_mas_data_out_31_0_272 = ((_spr_mas_data_out_31_0_269 | _spr_mas_data_out_31_0_271) | (cat(mas2_1_epn_q[19..0], lit(0, width: 7), mas2_1_wimge_q) & spr_match_mas2_1.replicate(32)))
    _spr_mas_data_out_31_0_273 = (cat(mas3_1_rpnl_q, lit(0, width: 1), mas3_1_ubits_q, mas3_1_usxwr_q) & (spr_match_mas3_1 | spr_match_mas73_64b_1).replicate(32))
    _spr_mas_data_out_31_0_274 = ((_spr_mas_data_out_31_0_272 | (mas2_1_epn_q[51..20] & spr_match_mas2u_1.replicate(32))) | _spr_mas_data_out_31_0_273)
    _spr_mas_data_out_31_0_275 = cat(
      lit(0, width: 16), mas4_1_indd_q, lit(0, width: 3), mas4_1_tsized_q, lit(0, width: 3),
      mas4_1_wimged_q
    )
    _spr_mas_data_out_31_0_276 = ((_spr_mas_data_out_31_0_274 | (_spr_mas_data_out_31_0_275 & spr_match_mas4_1.replicate(32))) | (cat(mas5_1_sgs_q, lit(0, width: 23), mas5_1_slpid_q) & spr_match_mas5_1.replicate(32)))
    _spr_mas_data_out_31_0_277 = cat(
      lit(0, width: 2), mas6_1_spid_q, lit(0, width: 4), mas6_1_isize_q, lit(0, width: 6),
      mas6_1_sind_q, mas6_1_sas_q
    )
    _spr_mas_data_out_31_0_278 = (_spr_mas_data_out_31_0_276 | (_spr_mas_data_out_31_0_277 & (spr_match_mas6_1 | spr_match_mas56_64b_1).replicate(32)))
    _spr_mas_data_out_31_0_279 = (_spr_mas_data_out_31_0_278 | (cat(lit(0, width: 22), mas7_1_rpnu_q) & spr_match_mas7_1.replicate(32)))
    _spr_mas_data_out_31_0_280 = (cat(mas8_1_tgs_q, mas8_1_vf_q, lit(0, width: 22), mas8_1_tlpid_q) & spr_match_mas8_1.replicate(32))
    spr_mas_data_out_31_0 <= (_spr_mas_data_out_31_0_279 | _spr_mas_data_out_31_0_280)
    _spr_mas_data_out_63_32_281 = ((mas2_0_epn_q[51..20] & spr_match_mas2_0.replicate(32)) | (_spr_mas_data_out_31_0_256 & spr_match_mas01_64b_0.replicate(32)))
    _spr_mas_data_out_63_32_282 = (_spr_mas_data_out_63_32_281 | (cat(mas5_0_sgs_q, lit(0, width: 23), mas5_0_slpid_q) & spr_match_mas56_64b_0.replicate(32)))
    _spr_mas_data_out_63_32_283 = (_spr_mas_data_out_63_32_282 | (cat(lit(0, width: 22), mas7_0_rpnu_q) & spr_match_mas73_64b_0.replicate(32)))
    _spr_mas_data_out_63_32_284 = (cat(mas8_0_tgs_q, mas8_0_vf_q, lit(0, width: 22), mas8_0_tlpid_q) & spr_match_mas81_64b_0.replicate(32))
    _spr_mas_data_out_63_32_285 = ((_spr_mas_data_out_63_32_283 | _spr_mas_data_out_63_32_284) | (mas2_1_epn_q[51..20] & spr_match_mas2_1.replicate(32)))
    _spr_mas_data_out_63_32_286 = (_spr_mas_data_out_63_32_285 | (_spr_mas_data_out_31_0_268 & spr_match_mas01_64b_1.replicate(32)))
    _spr_mas_data_out_63_32_287 = (_spr_mas_data_out_63_32_286 | (cat(mas5_1_sgs_q, lit(0, width: 23), mas5_1_slpid_q) & spr_match_mas56_64b_1.replicate(32)))
    _spr_mas_data_out_63_32_288 = (_spr_mas_data_out_63_32_287 | (cat(lit(0, width: 22), mas7_1_rpnu_q) & spr_match_mas73_64b_1.replicate(32)))
    _spr_mas_data_out_63_32_289 = (cat(mas8_1_tgs_q, mas8_1_vf_q, lit(0, width: 22), mas8_1_tlpid_q) & spr_match_mas81_64b_1.replicate(32))
    spr_mas_data_out_63_32 <= (_spr_mas_data_out_63_32_288 | _spr_mas_data_out_63_32_289)
    spr_mas_data_out <= cat(spr_mas_data_out_63_32, spr_mas_data_out_31_0)
    cp_mm_perf_except_taken_q_4_0 <= (cp_mm_except_taken_t0_q[4..0] | cp_mm_except_taken_t1_q[4..0])
    cp_mm_perf_except_taken_q_5_5 <= cp_mm_except_taken_t1_q[5]
    cp_mm_perf_except_taken_q_6_6 <= cp_mm_except_taken_t0_q[5]
    cp_mm_perf_except_taken_q <= cat(
      cp_mm_perf_except_taken_q_6_6, cp_mm_perf_except_taken_q_5_5, cp_mm_perf_except_taken_q_4_0
    )
    unused_dc_1_1 <= reduce_or(bcfg_spare_q)
    unused_dc_2_2 <= reduce_or(lrat_tag4_hit_entry)
    unused_dc_12_12 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_13_13 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_13_13, unused_dc_12_12, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), unused_dc_2_2, unused_dc_1_1, pc_cfg_sl_thold_0
    )
    ac_func_scan_out_0_0 <= spr_match_mmucsr0_latch_scout
    ac_func_scan_out_1_1 <= cp_flush_latch_scout[1]
    ac_func_scan_out <= cat(ac_func_scan_out_1_1, ac_func_scan_out_0_0)
    sov_0 <= cat(
      cp_flush_latch_scout, cp_flush_p1_latch_scout, spr_ctl_in_latch_scout, spr_etid_in_latch_scout,
      spr_addr_in_latch_scout, spr_data_in_latch_scout, spr_ctl_int_latch_scout,
      spr_etid_int_latch_scout, spr_addr_int_latch_scout, spr_data_int_latch_scout,
      spr_ctl_out_latch_scout, spr_etid_out_latch_scout, spr_addr_out_latch_scout,
      spr_data_out_latch_scout, spr_match_any_mmu_latch_scout, spr_match_pid0_latch_scout,
      spr_match_pid1_latch_scout, spr_match_mmucr0_0_latch_scout, spr_match_mmucr0_1_latch_scout,
      spr_match_mmucr1_latch_scout, spr_match_mmucr2_latch_scout, spr_match_mmucr3_0_latch_scout,
      spr_match_mmucr3_1_latch_scout, spr_match_lpidr_latch_scout, spr_match_mesr1_latch_scout,
      spr_match_mesr2_latch_scout, pid0_latch_scout, pid1_latch_scout, mmucr0_0_latch_scout,
      mmucr0_1_latch_scout, lpidr_latch_scout, mesr1_latch_scout, mesr2_latch_scout,
      spare_a_latch_scout, spr_mmu_act_latch_scout, spr_val_act_latch_scout,
      cp_mm_except_taken_t0_latch_scout, tlb_mas_dtlb_error_pending_latch_scout,
      tlb_mas_itlb_error_pending_latch_scout, tlb_lper_we_pending_latch_scout,
      tlb_mmucr1_we_pending_latch_scout, ierat_mmucr1_we_pending_latch_scout,
      derat_mmucr1_we_pending_latch_scout, tlb_mas1_0_ts_error_latch_scout,
      tlb_mas1_0_tid_error_latch_scout, tlb_mas2_0_epn_error_latch_scout, tlb_lper_0_lpn_latch_scout,
      tlb_lper_0_lps_latch_scout, tlb_mmucr1_0_een_latch_scout, ierat_mmucr1_0_een_latch_scout,
      derat_mmucr1_0_een_latch_scout, cp_mm_except_taken_t1_latch_scout,
      tlb_mas1_1_ts_error_latch_scout, tlb_mas1_1_tid_error_latch_scout,
      tlb_mas2_1_epn_error_latch_scout, tlb_lper_1_lpn_latch_scout, tlb_lper_1_lps_latch_scout,
      tlb_mmucr1_1_een_latch_scout, ierat_mmucr1_1_een_latch_scout, derat_mmucr1_1_een_latch_scout,
      cswitch_latch_scout
    )
    sov_1 <= cat(
      spr_match_mmucsr0_latch_scout, spr_match_mmucfg_latch_scout, spr_match_tlb0cfg_latch_scout,
      spr_match_tlb0ps_latch_scout, spr_match_lratcfg_latch_scout, spr_match_lratps_latch_scout,
      spr_match_eptcfg_latch_scout, spr_match_lper_0_latch_scout, spr_match_lper_1_latch_scout,
      spr_match_lperu_0_latch_scout, spr_match_lperu_1_latch_scout, spr_match_mas0_0_latch_scout,
      spr_match_mas1_0_latch_scout, spr_match_mas2_0_latch_scout, spr_match_mas2u_0_latch_scout,
      spr_match_mas3_0_latch_scout, spr_match_mas4_0_latch_scout, spr_match_mas5_0_latch_scout,
      spr_match_mas6_0_latch_scout, spr_match_mas7_0_latch_scout, spr_match_mas8_0_latch_scout,
      spr_match_mas01_64b_0_latch_scout, spr_match_mas56_64b_0_latch_scout,
      spr_match_mas73_64b_0_latch_scout, spr_match_mas81_64b_0_latch_scout,
      spr_match_mas0_1_latch_scout, spr_match_mas1_1_latch_scout, spr_match_mas2_1_latch_scout,
      spr_match_mas2u_1_latch_scout, spr_match_mas3_1_latch_scout, spr_match_mas4_1_latch_scout,
      spr_match_mas5_1_latch_scout, spr_match_mas6_1_latch_scout, spr_match_mas7_1_latch_scout,
      spr_match_mas8_1_latch_scout, spr_match_mas01_64b_1_latch_scout,
      spr_match_mas56_64b_1_latch_scout, spr_match_mas73_64b_1_latch_scout,
      spr_match_mas81_64b_1_latch_scout, spr_match_64b_latch_scout, spr_addr_in_clone_latch_scout,
      spr_mas_data_out_latch_scout, spr_match_any_mas_latch_scout, mas0_0_atsel_latch_scout,
      mas0_0_esel_latch_scout, mas0_0_hes_latch_scout, mas0_0_wq_latch_scout, mas1_0_v_latch_scout,
      mas1_0_iprot_latch_scout, mas1_0_tid_latch_scout, mas1_0_ind_latch_scout, mas1_0_ts_latch_scout,
      mas1_0_tsize_latch_scout, mas2_0_epn_latch_scout, mas2_0_wimge_latch_scout,
      mas3_0_rpnl_latch_scout, mas3_0_ubits_latch_scout, mas3_0_usxwr_latch_scout,
      mas5_0_sgs_latch_scout, mas5_0_slpid_latch_scout, mas6_0_spid_latch_scout,
      mas6_0_isize_latch_scout, mas6_0_sind_latch_scout, mas6_0_sas_latch_scout,
      mas7_0_rpnu_latch_scout, mas8_0_tgs_latch_scout, mas8_0_vf_latch_scout,
      mas8_0_tlpid_latch_scout, mas0_1_atsel_latch_scout, mas0_1_esel_latch_scout,
      mas0_1_hes_latch_scout, mas0_1_wq_latch_scout, mas1_1_v_latch_scout, mas1_1_iprot_latch_scout,
      mas1_1_tid_latch_scout, mas1_1_ind_latch_scout, mas1_1_ts_latch_scout, mas1_1_tsize_latch_scout,
      mas2_1_epn_latch_scout, mas2_1_wimge_latch_scout, mas3_1_rpnl_latch_scout,
      mas3_1_ubits_latch_scout, mas3_1_usxwr_latch_scout, mas5_1_sgs_latch_scout,
      mas5_1_slpid_latch_scout, mas6_1_spid_latch_scout, mas6_1_isize_latch_scout,
      mas6_1_sind_latch_scout, mas6_1_sas_latch_scout, mas7_1_rpnu_latch_scout,
      mas8_1_tgs_latch_scout, mas8_1_vf_latch_scout, mas8_1_tlpid_latch_scout,
      mmucsr0_tlb0fi_latch_scout, lper_0_alpn_latch_scout, lper_0_lps_latch_scout,
      lper_1_alpn_latch_scout, lper_1_lps_latch_scout, spare_b_latch_scout, cat_emf_act_latch_scout
    )
    bsov <= cat(
      fpga_bcfg_gen_mmucfg_47to48_latch_scout, fpga_bcfg_gen_tlb0cfg_45to47_latch_scout,
      mmucr1_latch_scout, mmucr2_latch_scout, mmucr3_0_latch_scout, tstmode4k_0_latch_scout,
      mmucr3_1_latch_scout, tstmode4k_1_latch_scout, mas4_0_indd_latch_scout,
      mas4_0_tsized_latch_scout, mas4_0_wimged_latch_scout, mas4_1_indd_latch_scout,
      mas4_1_tsized_latch_scout, mas4_1_wimged_latch_scout, fpga_bcfg_gen_bcfg_spare_latch_scout
    )
    tri_regk_unused_scan <= cat(
      iu_mm_ierat_mmucr0_latch_scout, xu_mm_derat_mmucr0_latch_scout, iu_mm_ierat_mmucr1_latch_scout,
      xu_mm_derat_mmucr1_latch_scout, iu_mm_ierat_mmucr1_we_latch_scout,
      xu_mm_derat_mmucr1_we_latch_scout, iu_mm_ierat_mmucr0_we_latch_scout,
      xu_mm_derat_mmucr0_we_latch_scout
    )
  end
end

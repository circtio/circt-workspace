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

# dev/verilog/work/lq_spr.v:33 (fixed configuration)
class LqSpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_spr"
  end

  input :clk
  input :rst
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :ccfg_sl_force
  input :ccfg_sl_thold_0_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :func_nsl_force
  input :func_nsl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :ccfg_scan_in
  output :ccfg_scan_out
  input :flush
  input :ex1_valid
  input :ex3_data_val
  input :ex3_eff_addr, width: 64
  input :slowspr_val_in
  input :slowspr_rw_in
  input :slowspr_etid_in, width: 2
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  input :slowspr_done_in
  output :slowspr_val_out
  output :slowspr_rw_out
  output :slowspr_etid_out, width: 2
  output :slowspr_addr_out, width: 10
  output :slowspr_data_out, width: 64
  output :slowspr_done_out
  input :ex2_is_any_load_dac
  input :ex2_is_any_store_dac
  output :spr_dcc_ex4_dvc1_en
  output :spr_dcc_ex4_dvc2_en
  output :spr_dcc_ex4_dacrw1_cmpr
  output :spr_dcc_ex4_dacrw2_cmpr
  output :spr_dcc_ex4_dacrw3_cmpr
  output :spr_dcc_ex4_dacrw4_cmpr
  input :spr_msr_pr
  input :spr_msr_gs
  input :spr_msr_ds
  input :spr_dbcr0_dac1, width: 2
  input :spr_dbcr0_dac2, width: 2
  input :spr_dbcr0_dac3, width: 2
  input :spr_dbcr0_dac4, width: 2
  output :spr_xudbg0_exec
  output :spr_xudbg0_tid
  input :spr_xudbg0_done
  input :spr_xudbg1_valid
  input :spr_xudbg1_watch, width: 4
  input :spr_xudbg1_parity, width: 4
  input :spr_xudbg1_lru, width: 7
  input :spr_xudbg1_lock
  input :spr_xudbg2_tag, width: 31
  output :spr_dbcr2_dvc1be, width: 8
  output :spr_dbcr2_dvc2be, width: 8
  output :spr_dbcr2_dvc1m, width: 2
  output :spr_dbcr2_dvc2m, width: 2
  output :spr_epsc_wr
  output :spr_eplc_wr
  output :spr_pesr, width: 32
  output :spr_dvc1, width: 64
  output :spr_dvc2, width: 64
  output :spr_lesr1_muxseleb0, width: 6
  output :spr_lesr1_muxseleb1, width: 6
  output :spr_lesr1_muxseleb2, width: 6
  output :spr_lesr1_muxseleb3, width: 6
  output :spr_lesr2_muxseleb4, width: 6
  output :spr_lesr2_muxseleb5, width: 6
  output :spr_lesr2_muxseleb6, width: 6
  output :spr_lesr2_muxseleb7, width: 6
  output :spr_lsucr0_lca, width: 3
  output :spr_lsucr0_sca, width: 3
  output :spr_lsucr0_lge
  output :spr_lsucr0_b2b
  output :spr_lsucr0_dfwd
  output :spr_lsucr0_clchk
  output :spr_lsucr0_ford
  output :spr_xucr2_rmt3, width: 8
  output :spr_xucr2_rmt2, width: 8
  output :spr_xucr2_rmt1, width: 8
  output :spr_xucr2_rmt0, width: 8
  output :spr_xudbg0_way, width: 3
  output :spr_xudbg0_row, width: 6
  output :spr_acop_ct, width: 32
  output :spr_dbcr3_ivc
  output :spr_dscr_lsd
  output :spr_dscr_snse
  output :spr_dscr_sse
  output :spr_dscr_dpfd, width: 3
  output :spr_eplc_epr
  output :spr_eplc_eas
  output :spr_eplc_egs
  output :spr_eplc_elpid, width: 8
  output :spr_eplc_epid, width: 14
  output :spr_epsc_epr
  output :spr_epsc_eas
  output :spr_epsc_egs
  output :spr_epsc_elpid, width: 8
  output :spr_epsc_epid, width: 14
  output :spr_hacop_ct, width: 32
  input :vdd
  input :gnd

  wire :slowspr_val_in_q
  wire :slowspr_rw_in_q
  wire :slowspr_etid_in_q, width: 2
  wire :slowspr_addr_in_q, width: 10
  wire :slowspr_data_in_q, width: 64
  wire :slowspr_done_in_q
  wire :slowspr_val_out_q
  wire :slowspr_rw_out_q
  wire :slowspr_etid_out_q, width: 2
  wire :slowspr_addr_out_q, width: 10
  wire :slowspr_data_out_q, width: 64
  wire :slowspr_data_out_d, width: 64
  wire :slowspr_done_out_q
  wire :slowspr_done_out_d
  wire :flush_q
  wire :siv, width: 161
  wire :sov, width: 161
  wire :slowspr_act_in
  wire :slowspr_val_tid
  wire :slowspr_tid, width: 4
  wire :slowspr_tid_in, width: 4
  wire :tspr_cspr_dbcr2_dac1us, width: 2
  wire :tspr_cspr_dbcr2_dac1er, width: 2
  wire :tspr_cspr_dbcr2_dac2us, width: 2
  wire :tspr_cspr_dbcr2_dac2er, width: 2
  wire :tspr_cspr_dbcr3_dac3us, width: 2
  wire :tspr_cspr_dbcr3_dac3er, width: 2
  wire :tspr_cspr_dbcr3_dac4us, width: 2
  wire :tspr_cspr_dbcr3_dac4er, width: 2
  wire :tspr_cspr_dbcr2_dac12m
  wire :tspr_cspr_dbcr3_dac34m
  wire :tspr_cspr_dbcr2_dvc1m, width: 2
  wire :tspr_cspr_dbcr2_dvc2m, width: 2
  wire :tspr_cspr_dbcr2_dvc1be, width: 8
  wire :tspr_cspr_dbcr2_dvc2be, width: 8
  wire :tspr_done
  wire :tspr_sel
  wire :tspr_rt, width: 64
  wire :cspr_done
  wire :cspr_rt, width: 64
  wire :cspr_tspr_msr_pr
  wire :cspr_tspr_msr_gs
  wire :slowspr_val_in_gate
  wire :slowspr_val_in_stg
  wire :tspr_tid_mux, width: 64
  wire :lq_spr_cspr_scan_in
  wire :lq_spr_cspr_scan_out
  wire :thread_thread_0_lq_spr_tspr_scan_in
  wire :thread_thread_0_lq_spr_tspr_scan_out
  wire :thread_thread_0_lq_spr_tspr_tspr_done
  wire :thread_thread_0_lq_spr_tspr_tspr_rt, width: 64
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1us, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1er, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2us, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2er, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3us, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3er, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4us, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4er, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac12m
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac34m
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1m, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2m, width: 2
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1be, width: 8
  wire :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2be, width: 8
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_wr
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_wr
  wire :thread_thread_0_lq_spr_tspr_spr_acop_ct, width: 32
  wire :thread_thread_0_lq_spr_tspr_spr_dbcr3_ivc
  wire :thread_thread_0_lq_spr_tspr_spr_dscr_lsd
  wire :thread_thread_0_lq_spr_tspr_spr_dscr_snse
  wire :thread_thread_0_lq_spr_tspr_spr_dscr_sse
  wire :thread_thread_0_lq_spr_tspr_spr_dscr_dpfd, width: 3
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_epr
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_eas
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_egs
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_elpid, width: 8
  wire :thread_thread_0_lq_spr_tspr_spr_eplc_epid, width: 14
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_epr
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_eas
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_egs
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_elpid, width: 8
  wire :thread_thread_0_lq_spr_tspr_spr_epsc_epid, width: 14
  wire :thread_thread_0_lq_spr_tspr_spr_hacop_ct, width: 32
  wire :slowspr_val_in_latch_act
  wire :slowspr_val_in_latch_scin
  wire :slowspr_val_in_latch_scout
  wire :slowspr_rw_in_latch_scin
  wire :slowspr_rw_in_latch_scout
  wire :slowspr_etid_in_latch_scin, width: 2
  wire :slowspr_etid_in_latch_scout, width: 2
  wire :slowspr_addr_in_latch_scin, width: 10
  wire :slowspr_addr_in_latch_scout, width: 10
  wire :slowspr_data_in_latch_scin, width: 64
  wire :slowspr_data_in_latch_scout, width: 64
  wire :slowspr_done_in_latch_act
  wire :slowspr_done_in_latch_scin
  wire :slowspr_done_in_latch_scout
  wire :slowspr_val_out_latch_act
  wire :slowspr_val_out_latch_scin
  wire :slowspr_val_out_latch_scout
  wire :slowspr_rw_out_latch_scin
  wire :slowspr_rw_out_latch_scout
  wire :slowspr_etid_out_latch_scin, width: 2
  wire :slowspr_etid_out_latch_scout, width: 2
  wire :slowspr_addr_out_latch_scin, width: 10
  wire :slowspr_addr_out_latch_scout, width: 10
  wire :slowspr_data_out_latch_scin, width: 64
  wire :slowspr_data_out_latch_scout, width: 64
  wire :slowspr_done_out_latch_act
  wire :slowspr_done_out_latch_scin
  wire :slowspr_done_out_latch_scout
  wire :flush_latch_act
  wire :flush_latch_scin
  wire :flush_latch_scout

  instance :lq_spr_cspr, LqSprCspr
  port :clk => [:lq_spr_cspr, :clk]
  port :rst => [:lq_spr_cspr, :rst]
  port :d_mode_dc => [:lq_spr_cspr, :d_mode_dc]
  port :delay_lclkr_dc => [:lq_spr_cspr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:lq_spr_cspr, :mpw1_dc_b]
  port :mpw2_dc_b => [:lq_spr_cspr, :mpw2_dc_b]
  port :ccfg_sl_force => [:lq_spr_cspr, :ccfg_sl_force]
  port :ccfg_sl_thold_0_b => [:lq_spr_cspr, :ccfg_sl_thold_0_b]
  port :func_sl_force => [:lq_spr_cspr, :func_sl_force]
  port :func_sl_thold_0_b => [:lq_spr_cspr, :func_sl_thold_0_b]
  port :func_nsl_force => [:lq_spr_cspr, :func_nsl_force]
  port :func_nsl_thold_0_b => [:lq_spr_cspr, :func_nsl_thold_0_b]
  port :sg_0 => [:lq_spr_cspr, :sg_0]
  port :lq_spr_cspr_scan_in => [:lq_spr_cspr, :scan_in]
  port [:lq_spr_cspr, :scan_out] => :lq_spr_cspr_scan_out
  port :ccfg_scan_in => [:lq_spr_cspr, :ccfg_scan_in]
  port [:lq_spr_cspr, :ccfg_scan_out] => :ccfg_scan_out
  port :ex1_valid => [:lq_spr_cspr, :ex1_valid]
  port :flush_q => [:lq_spr_cspr, :flush]
  port :slowspr_val_in_q => [:lq_spr_cspr, :slowspr_val_in]
  port :slowspr_rw_in_q => [:lq_spr_cspr, :slowspr_rw_in]
  port :slowspr_addr_in_q => [:lq_spr_cspr, :slowspr_addr_in]
  port :slowspr_data_in_q => [:lq_spr_cspr, :slowspr_data_in]
  port [:lq_spr_cspr, :cspr_done] => :cspr_done
  port [:lq_spr_cspr, :cspr_rt] => :cspr_rt
  port :ex3_data_val => [:lq_spr_cspr, :ex3_data_val]
  port :ex3_eff_addr => [:lq_spr_cspr, :ex3_eff_addr]
  port :ex2_is_any_load_dac => [:lq_spr_cspr, :ex2_is_any_load_dac]
  port :ex2_is_any_store_dac => [:lq_spr_cspr, :ex2_is_any_store_dac]
  port [:lq_spr_cspr, :spr_dcc_ex4_dvc1_en] => :spr_dcc_ex4_dvc1_en
  port [:lq_spr_cspr, :spr_dcc_ex4_dvc2_en] => :spr_dcc_ex4_dvc2_en
  port [:lq_spr_cspr, :spr_dcc_ex4_dacrw1_cmpr] => :spr_dcc_ex4_dacrw1_cmpr
  port [:lq_spr_cspr, :spr_dcc_ex4_dacrw2_cmpr] => :spr_dcc_ex4_dacrw2_cmpr
  port [:lq_spr_cspr, :spr_dcc_ex4_dacrw3_cmpr] => :spr_dcc_ex4_dacrw3_cmpr
  port [:lq_spr_cspr, :spr_dcc_ex4_dacrw4_cmpr] => :spr_dcc_ex4_dacrw4_cmpr
  port :spr_msr_pr => [:lq_spr_cspr, :spr_msr_pr]
  port :spr_msr_gs => [:lq_spr_cspr, :spr_msr_gs]
  port :spr_msr_ds => [:lq_spr_cspr, :spr_msr_ds]
  port :spr_dbcr0_dac1 => [:lq_spr_cspr, :spr_dbcr0_dac1]
  port :spr_dbcr0_dac2 => [:lq_spr_cspr, :spr_dbcr0_dac2]
  port :spr_dbcr0_dac3 => [:lq_spr_cspr, :spr_dbcr0_dac3]
  port :spr_dbcr0_dac4 => [:lq_spr_cspr, :spr_dbcr0_dac4]
  port [:lq_spr_cspr, :cspr_tspr_msr_pr] => :cspr_tspr_msr_pr
  port [:lq_spr_cspr, :cspr_tspr_msr_gs] => :cspr_tspr_msr_gs
  port :tspr_cspr_dbcr2_dac1us => [:lq_spr_cspr, :tspr_cspr_dbcr2_dac1us]
  port :tspr_cspr_dbcr2_dac1er => [:lq_spr_cspr, :tspr_cspr_dbcr2_dac1er]
  port :tspr_cspr_dbcr2_dac2us => [:lq_spr_cspr, :tspr_cspr_dbcr2_dac2us]
  port :tspr_cspr_dbcr2_dac2er => [:lq_spr_cspr, :tspr_cspr_dbcr2_dac2er]
  port :tspr_cspr_dbcr3_dac3us => [:lq_spr_cspr, :tspr_cspr_dbcr3_dac3us]
  port :tspr_cspr_dbcr3_dac3er => [:lq_spr_cspr, :tspr_cspr_dbcr3_dac3er]
  port :tspr_cspr_dbcr3_dac4us => [:lq_spr_cspr, :tspr_cspr_dbcr3_dac4us]
  port :tspr_cspr_dbcr3_dac4er => [:lq_spr_cspr, :tspr_cspr_dbcr3_dac4er]
  port :tspr_cspr_dbcr2_dac12m => [:lq_spr_cspr, :tspr_cspr_dbcr2_dac12m]
  port :tspr_cspr_dbcr3_dac34m => [:lq_spr_cspr, :tspr_cspr_dbcr3_dac34m]
  port :tspr_cspr_dbcr2_dvc1m => [:lq_spr_cspr, :tspr_cspr_dbcr2_dvc1m]
  port :tspr_cspr_dbcr2_dvc2m => [:lq_spr_cspr, :tspr_cspr_dbcr2_dvc2m]
  port :tspr_cspr_dbcr2_dvc1be => [:lq_spr_cspr, :tspr_cspr_dbcr2_dvc1be]
  port :tspr_cspr_dbcr2_dvc2be => [:lq_spr_cspr, :tspr_cspr_dbcr2_dvc2be]
  port [:lq_spr_cspr, :spr_xudbg0_exec] => :spr_xudbg0_exec
  port :spr_xudbg0_done => [:lq_spr_cspr, :spr_xudbg0_done]
  port :spr_xudbg1_valid => [:lq_spr_cspr, :spr_xudbg1_valid]
  port :spr_xudbg1_watch => [:lq_spr_cspr, :spr_xudbg1_watch]
  port :spr_xudbg1_parity => [:lq_spr_cspr, :spr_xudbg1_parity]
  port :spr_xudbg1_lru => [:lq_spr_cspr, :spr_xudbg1_lru]
  port :spr_xudbg1_lock => [:lq_spr_cspr, :spr_xudbg1_lock]
  port :spr_xudbg2_tag => [:lq_spr_cspr, :spr_xudbg2_tag]
  port [:lq_spr_cspr, :spr_pesr] => :spr_pesr
  port [:lq_spr_cspr, :spr_dvc1] => :spr_dvc1
  port [:lq_spr_cspr, :spr_dvc2] => :spr_dvc2
  port [:lq_spr_cspr, :spr_lesr1_muxseleb0] => :spr_lesr1_muxseleb0
  port [:lq_spr_cspr, :spr_lesr1_muxseleb1] => :spr_lesr1_muxseleb1
  port [:lq_spr_cspr, :spr_lesr1_muxseleb2] => :spr_lesr1_muxseleb2
  port [:lq_spr_cspr, :spr_lesr1_muxseleb3] => :spr_lesr1_muxseleb3
  port [:lq_spr_cspr, :spr_lesr2_muxseleb4] => :spr_lesr2_muxseleb4
  port [:lq_spr_cspr, :spr_lesr2_muxseleb5] => :spr_lesr2_muxseleb5
  port [:lq_spr_cspr, :spr_lesr2_muxseleb6] => :spr_lesr2_muxseleb6
  port [:lq_spr_cspr, :spr_lesr2_muxseleb7] => :spr_lesr2_muxseleb7
  port [:lq_spr_cspr, :spr_lsucr0_lca] => :spr_lsucr0_lca
  port [:lq_spr_cspr, :spr_lsucr0_sca] => :spr_lsucr0_sca
  port [:lq_spr_cspr, :spr_lsucr0_lge] => :spr_lsucr0_lge
  port [:lq_spr_cspr, :spr_lsucr0_b2b] => :spr_lsucr0_b2b
  port [:lq_spr_cspr, :spr_lsucr0_dfwd] => :spr_lsucr0_dfwd
  port [:lq_spr_cspr, :spr_lsucr0_clchk] => :spr_lsucr0_clchk
  port [:lq_spr_cspr, :spr_lsucr0_ford] => :spr_lsucr0_ford
  port [:lq_spr_cspr, :spr_xucr2_rmt3] => :spr_xucr2_rmt3
  port [:lq_spr_cspr, :spr_xucr2_rmt2] => :spr_xucr2_rmt2
  port [:lq_spr_cspr, :spr_xucr2_rmt1] => :spr_xucr2_rmt1
  port [:lq_spr_cspr, :spr_xucr2_rmt0] => :spr_xucr2_rmt0
  port [:lq_spr_cspr, :spr_xudbg0_way] => :spr_xudbg0_way
  port [:lq_spr_cspr, :spr_xudbg0_row] => :spr_xudbg0_row
  port :vdd => [:lq_spr_cspr, :vdd]
  port :gnd => [:lq_spr_cspr, :gnd]

  instance :thread_thread_0_lq_spr_tspr, LqSprTspr
  port :clk => [:thread_thread_0_lq_spr_tspr, :clk]
  port :rst => [:thread_thread_0_lq_spr_tspr, :rst]
  port :d_mode_dc => [:thread_thread_0_lq_spr_tspr, :d_mode_dc]
  port :delay_lclkr_dc => [:thread_thread_0_lq_spr_tspr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:thread_thread_0_lq_spr_tspr, :mpw1_dc_b]
  port :mpw2_dc_b => [:thread_thread_0_lq_spr_tspr, :mpw2_dc_b]
  port :func_sl_force => [:thread_thread_0_lq_spr_tspr, :func_sl_force]
  port :func_sl_thold_0_b => [:thread_thread_0_lq_spr_tspr, :func_sl_thold_0_b]
  port :sg_0 => [:thread_thread_0_lq_spr_tspr, :sg_0]
  port :thread_thread_0_lq_spr_tspr_scan_in => [:thread_thread_0_lq_spr_tspr, :scan_in]
  port [:thread_thread_0_lq_spr_tspr, :scan_out] => :thread_thread_0_lq_spr_tspr_scan_out
  port :slowspr_val_tid => [:thread_thread_0_lq_spr_tspr, :slowspr_val_in]
  port :slowspr_rw_in_q => [:thread_thread_0_lq_spr_tspr, :slowspr_rw_in]
  port :slowspr_addr_in_q => [:thread_thread_0_lq_spr_tspr, :slowspr_addr_in]
  port :slowspr_data_in_q => [:thread_thread_0_lq_spr_tspr, :slowspr_data_in]
  port [:thread_thread_0_lq_spr_tspr, :tspr_done] => :thread_thread_0_lq_spr_tspr_tspr_done
  port [:thread_thread_0_lq_spr_tspr, :tspr_rt] => :thread_thread_0_lq_spr_tspr_tspr_rt
  port :cspr_tspr_msr_pr => [:thread_thread_0_lq_spr_tspr, :cspr_tspr_msr_pr]
  port :cspr_tspr_msr_gs => [:thread_thread_0_lq_spr_tspr, :cspr_tspr_msr_gs]
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dac1us] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1us
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dac1er] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1er
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dac2us] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2us
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dac2er] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2er
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr3_dac3us] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3us
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr3_dac3er] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3er
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr3_dac4us] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4us
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr3_dac4er] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4er
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dac12m] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac12m
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr3_dac34m] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac34m
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dvc1m] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1m
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dvc2m] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2m
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dvc1be] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1be
  port [:thread_thread_0_lq_spr_tspr, :tspr_cspr_dbcr2_dvc2be] => :thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2be
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_wr] => :thread_thread_0_lq_spr_tspr_spr_epsc_wr
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_wr] => :thread_thread_0_lq_spr_tspr_spr_eplc_wr
  port [:thread_thread_0_lq_spr_tspr, :spr_acop_ct] => :thread_thread_0_lq_spr_tspr_spr_acop_ct
  port [:thread_thread_0_lq_spr_tspr, :spr_dbcr3_ivc] => :thread_thread_0_lq_spr_tspr_spr_dbcr3_ivc
  port [:thread_thread_0_lq_spr_tspr, :spr_dscr_lsd] => :thread_thread_0_lq_spr_tspr_spr_dscr_lsd
  port [:thread_thread_0_lq_spr_tspr, :spr_dscr_snse] => :thread_thread_0_lq_spr_tspr_spr_dscr_snse
  port [:thread_thread_0_lq_spr_tspr, :spr_dscr_sse] => :thread_thread_0_lq_spr_tspr_spr_dscr_sse
  port [:thread_thread_0_lq_spr_tspr, :spr_dscr_dpfd] => :thread_thread_0_lq_spr_tspr_spr_dscr_dpfd
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_epr] => :thread_thread_0_lq_spr_tspr_spr_eplc_epr
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_eas] => :thread_thread_0_lq_spr_tspr_spr_eplc_eas
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_egs] => :thread_thread_0_lq_spr_tspr_spr_eplc_egs
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_elpid] => :thread_thread_0_lq_spr_tspr_spr_eplc_elpid
  port [:thread_thread_0_lq_spr_tspr, :spr_eplc_epid] => :thread_thread_0_lq_spr_tspr_spr_eplc_epid
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_epr] => :thread_thread_0_lq_spr_tspr_spr_epsc_epr
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_eas] => :thread_thread_0_lq_spr_tspr_spr_epsc_eas
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_egs] => :thread_thread_0_lq_spr_tspr_spr_epsc_egs
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_elpid] => :thread_thread_0_lq_spr_tspr_spr_epsc_elpid
  port [:thread_thread_0_lq_spr_tspr, :spr_epsc_epid] => :thread_thread_0_lq_spr_tspr_spr_epsc_epid
  port [:thread_thread_0_lq_spr_tspr, :spr_hacop_ct] => :thread_thread_0_lq_spr_tspr_spr_hacop_ct
  port :vdd => [:thread_thread_0_lq_spr_tspr, :vdd]
  port :gnd => [:thread_thread_0_lq_spr_tspr, :gnd]

  instance :slowspr_val_in_latch, TriRlmlatchP
  port :vdd => [:slowspr_val_in_latch, :vd]
  port :gnd => [:slowspr_val_in_latch, :gd]
  port :clk => [:slowspr_val_in_latch, :clk]
  port :rst => [:slowspr_val_in_latch, :rst]
  port :slowspr_val_in_latch_act => [:slowspr_val_in_latch, :act]
  port :func_sl_force => [:slowspr_val_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_val_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_val_in_latch, :d_mode]
  port :sg_0 => [:slowspr_val_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_val_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_val_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_val_in_latch, :mpw2_b]
  port :slowspr_val_in_latch_scin => [:slowspr_val_in_latch, :scin]
  port :slowspr_val_in_gate => [:slowspr_val_in_latch, :din]
  port [:slowspr_val_in_latch, :scout] => :slowspr_val_in_latch_scout
  port [:slowspr_val_in_latch, :dout] => :slowspr_val_in_q

  instance :slowspr_rw_in_latch, TriRlmlatchP
  port :vdd => [:slowspr_rw_in_latch, :vd]
  port :gnd => [:slowspr_rw_in_latch, :gd]
  port :clk => [:slowspr_rw_in_latch, :clk]
  port :rst => [:slowspr_rw_in_latch, :rst]
  port :slowspr_act_in => [:slowspr_rw_in_latch, :act]
  port :func_sl_force => [:slowspr_rw_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_rw_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_rw_in_latch, :d_mode]
  port :sg_0 => [:slowspr_rw_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_rw_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_rw_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_rw_in_latch, :mpw2_b]
  port :slowspr_rw_in_latch_scin => [:slowspr_rw_in_latch, :scin]
  port :slowspr_rw_in => [:slowspr_rw_in_latch, :din]
  port [:slowspr_rw_in_latch, :scout] => :slowspr_rw_in_latch_scout
  port [:slowspr_rw_in_latch, :dout] => :slowspr_rw_in_q

  instance :slowspr_etid_in_latch, TriRlmregP13
  port :vdd => [:slowspr_etid_in_latch, :vd]
  port :gnd => [:slowspr_etid_in_latch, :gd]
  port :clk => [:slowspr_etid_in_latch, :clk]
  port :rst => [:slowspr_etid_in_latch, :rst]
  port :slowspr_act_in => [:slowspr_etid_in_latch, :act]
  port :func_sl_force => [:slowspr_etid_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_etid_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_etid_in_latch, :d_mode]
  port :sg_0 => [:slowspr_etid_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_etid_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_etid_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_etid_in_latch, :mpw2_b]
  port :slowspr_etid_in_latch_scin => [:slowspr_etid_in_latch, :scin]
  port :slowspr_etid_in => [:slowspr_etid_in_latch, :din]
  port [:slowspr_etid_in_latch, :scout] => :slowspr_etid_in_latch_scout
  port [:slowspr_etid_in_latch, :dout] => :slowspr_etid_in_q

  instance :slowspr_addr_in_latch, TriRlmregP15
  port :vdd => [:slowspr_addr_in_latch, :vd]
  port :gnd => [:slowspr_addr_in_latch, :gd]
  port :clk => [:slowspr_addr_in_latch, :clk]
  port :rst => [:slowspr_addr_in_latch, :rst]
  port :slowspr_act_in => [:slowspr_addr_in_latch, :act]
  port :func_sl_force => [:slowspr_addr_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_addr_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_addr_in_latch, :d_mode]
  port :sg_0 => [:slowspr_addr_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_addr_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_addr_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_addr_in_latch, :mpw2_b]
  port :slowspr_addr_in_latch_scin => [:slowspr_addr_in_latch, :scin]
  port :slowspr_addr_in => [:slowspr_addr_in_latch, :din]
  port [:slowspr_addr_in_latch, :scout] => :slowspr_addr_in_latch_scout
  port [:slowspr_addr_in_latch, :dout] => :slowspr_addr_in_q

  instance :slowspr_data_in_latch, TriRlmregP
  port :vdd => [:slowspr_data_in_latch, :vd]
  port :gnd => [:slowspr_data_in_latch, :gd]
  port :clk => [:slowspr_data_in_latch, :clk]
  port :rst => [:slowspr_data_in_latch, :rst]
  port :slowspr_act_in => [:slowspr_data_in_latch, :act]
  port :func_sl_force => [:slowspr_data_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_data_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_data_in_latch, :d_mode]
  port :sg_0 => [:slowspr_data_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_data_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_data_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_data_in_latch, :mpw2_b]
  port :slowspr_data_in_latch_scin => [:slowspr_data_in_latch, :scin]
  port :slowspr_data_in => [:slowspr_data_in_latch, :din]
  port [:slowspr_data_in_latch, :scout] => :slowspr_data_in_latch_scout
  port [:slowspr_data_in_latch, :dout] => :slowspr_data_in_q

  instance :slowspr_done_in_latch, TriRlmlatchP
  port :vdd => [:slowspr_done_in_latch, :vd]
  port :gnd => [:slowspr_done_in_latch, :gd]
  port :clk => [:slowspr_done_in_latch, :clk]
  port :rst => [:slowspr_done_in_latch, :rst]
  port :slowspr_done_in_latch_act => [:slowspr_done_in_latch, :act]
  port :func_sl_force => [:slowspr_done_in_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_done_in_latch, :thold_b]
  port :d_mode_dc => [:slowspr_done_in_latch, :d_mode]
  port :sg_0 => [:slowspr_done_in_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_done_in_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_done_in_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_done_in_latch, :mpw2_b]
  port :slowspr_done_in_latch_scin => [:slowspr_done_in_latch, :scin]
  port :slowspr_done_in => [:slowspr_done_in_latch, :din]
  port [:slowspr_done_in_latch, :scout] => :slowspr_done_in_latch_scout
  port [:slowspr_done_in_latch, :dout] => :slowspr_done_in_q

  instance :slowspr_val_out_latch, TriRlmlatchP
  port :vdd => [:slowspr_val_out_latch, :vd]
  port :gnd => [:slowspr_val_out_latch, :gd]
  port :clk => [:slowspr_val_out_latch, :clk]
  port :rst => [:slowspr_val_out_latch, :rst]
  port :slowspr_val_out_latch_act => [:slowspr_val_out_latch, :act]
  port :func_sl_force => [:slowspr_val_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_val_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_val_out_latch, :d_mode]
  port :sg_0 => [:slowspr_val_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_val_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_val_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_val_out_latch, :mpw2_b]
  port :slowspr_val_out_latch_scin => [:slowspr_val_out_latch, :scin]
  port :slowspr_val_in_stg => [:slowspr_val_out_latch, :din]
  port [:slowspr_val_out_latch, :scout] => :slowspr_val_out_latch_scout
  port [:slowspr_val_out_latch, :dout] => :slowspr_val_out_q

  instance :slowspr_rw_out_latch, TriRlmlatchP
  port :vdd => [:slowspr_rw_out_latch, :vd]
  port :gnd => [:slowspr_rw_out_latch, :gd]
  port :clk => [:slowspr_rw_out_latch, :clk]
  port :rst => [:slowspr_rw_out_latch, :rst]
  port :slowspr_val_in_q => [:slowspr_rw_out_latch, :act]
  port :func_sl_force => [:slowspr_rw_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_rw_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_rw_out_latch, :d_mode]
  port :sg_0 => [:slowspr_rw_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_rw_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_rw_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_rw_out_latch, :mpw2_b]
  port :slowspr_rw_out_latch_scin => [:slowspr_rw_out_latch, :scin]
  port :slowspr_rw_in_q => [:slowspr_rw_out_latch, :din]
  port [:slowspr_rw_out_latch, :scout] => :slowspr_rw_out_latch_scout
  port [:slowspr_rw_out_latch, :dout] => :slowspr_rw_out_q

  instance :slowspr_etid_out_latch, TriRlmregP13
  port :vdd => [:slowspr_etid_out_latch, :vd]
  port :gnd => [:slowspr_etid_out_latch, :gd]
  port :clk => [:slowspr_etid_out_latch, :clk]
  port :rst => [:slowspr_etid_out_latch, :rst]
  port :slowspr_val_in_q => [:slowspr_etid_out_latch, :act]
  port :func_sl_force => [:slowspr_etid_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_etid_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_etid_out_latch, :d_mode]
  port :sg_0 => [:slowspr_etid_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_etid_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_etid_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_etid_out_latch, :mpw2_b]
  port :slowspr_etid_out_latch_scin => [:slowspr_etid_out_latch, :scin]
  port :slowspr_etid_in_q => [:slowspr_etid_out_latch, :din]
  port [:slowspr_etid_out_latch, :scout] => :slowspr_etid_out_latch_scout
  port [:slowspr_etid_out_latch, :dout] => :slowspr_etid_out_q

  instance :slowspr_addr_out_latch, TriRlmregP15
  port :vdd => [:slowspr_addr_out_latch, :vd]
  port :gnd => [:slowspr_addr_out_latch, :gd]
  port :clk => [:slowspr_addr_out_latch, :clk]
  port :rst => [:slowspr_addr_out_latch, :rst]
  port :slowspr_val_in_q => [:slowspr_addr_out_latch, :act]
  port :func_sl_force => [:slowspr_addr_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_addr_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_addr_out_latch, :d_mode]
  port :sg_0 => [:slowspr_addr_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_addr_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_addr_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_addr_out_latch, :mpw2_b]
  port :slowspr_addr_out_latch_scin => [:slowspr_addr_out_latch, :scin]
  port :slowspr_addr_in_q => [:slowspr_addr_out_latch, :din]
  port [:slowspr_addr_out_latch, :scout] => :slowspr_addr_out_latch_scout
  port [:slowspr_addr_out_latch, :dout] => :slowspr_addr_out_q

  instance :slowspr_data_out_latch, TriRlmregP
  port :vdd => [:slowspr_data_out_latch, :vd]
  port :gnd => [:slowspr_data_out_latch, :gd]
  port :clk => [:slowspr_data_out_latch, :clk]
  port :rst => [:slowspr_data_out_latch, :rst]
  port :slowspr_val_in_q => [:slowspr_data_out_latch, :act]
  port :func_sl_force => [:slowspr_data_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_data_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_data_out_latch, :d_mode]
  port :sg_0 => [:slowspr_data_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_data_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_data_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_data_out_latch, :mpw2_b]
  port :slowspr_data_out_latch_scin => [:slowspr_data_out_latch, :scin]
  port :slowspr_data_out_d => [:slowspr_data_out_latch, :din]
  port [:slowspr_data_out_latch, :scout] => :slowspr_data_out_latch_scout
  port [:slowspr_data_out_latch, :dout] => :slowspr_data_out_q

  instance :slowspr_done_out_latch, TriRlmlatchP
  port :vdd => [:slowspr_done_out_latch, :vd]
  port :gnd => [:slowspr_done_out_latch, :gd]
  port :clk => [:slowspr_done_out_latch, :clk]
  port :rst => [:slowspr_done_out_latch, :rst]
  port :slowspr_done_out_latch_act => [:slowspr_done_out_latch, :act]
  port :func_sl_force => [:slowspr_done_out_latch, :force_t]
  port :func_sl_thold_0_b => [:slowspr_done_out_latch, :thold_b]
  port :d_mode_dc => [:slowspr_done_out_latch, :d_mode]
  port :sg_0 => [:slowspr_done_out_latch, :sg]
  port :delay_lclkr_dc => [:slowspr_done_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:slowspr_done_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:slowspr_done_out_latch, :mpw2_b]
  port :slowspr_done_out_latch_scin => [:slowspr_done_out_latch, :scin]
  port :slowspr_done_out_d => [:slowspr_done_out_latch, :din]
  port [:slowspr_done_out_latch, :scout] => :slowspr_done_out_latch_scout
  port [:slowspr_done_out_latch, :dout] => :slowspr_done_out_q

  instance :flush_latch, TriRlmregP29
  port :vdd => [:flush_latch, :vd]
  port :gnd => [:flush_latch, :gd]
  port :clk => [:flush_latch, :clk]
  port :rst => [:flush_latch, :rst]
  port :flush_latch_act => [:flush_latch, :act]
  port :func_sl_force => [:flush_latch, :force_t]
  port :func_sl_thold_0_b => [:flush_latch, :thold_b]
  port :d_mode_dc => [:flush_latch, :d_mode]
  port :sg_0 => [:flush_latch, :sg]
  port :delay_lclkr_dc => [:flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:flush_latch, :mpw2_b]
  port :flush_latch_scin => [:flush_latch, :scin]
  port :flush => [:flush_latch, :din]
  port [:flush_latch, :scout] => :flush_latch_scout
  port [:flush_latch, :dout] => :flush_q

  behavior do
    slowspr_tid <= case_expr(slowspr_etid_in_q, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4),
      3 => lit(1, width: 4)
    }, default: lit(0, width: 4), width: 4)
    slowspr_tid_in <= case_expr(slowspr_etid_in, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4),
      3 => lit(1, width: 4)
    }, default: lit(0, width: 4), width: 4)
    slowspr_val_tid <= (slowspr_tid[3] & slowspr_val_in_q.replicate(1))
    tspr_sel <= (tspr_done & slowspr_val_tid)
    slowspr_val_in_gate <= (slowspr_val_in & (~reduce_or((slowspr_tid_in[3] & flush_q))))
    slowspr_val_in_stg <= (slowspr_val_in_q & (~reduce_or((slowspr_tid[3] & flush_q))))
    slowspr_act_in <= slowspr_val_in
    slowspr_val_out <= slowspr_val_out_q
    slowspr_rw_out <= slowspr_rw_out_q
    slowspr_etid_out <= slowspr_etid_out_q
    slowspr_addr_out <= slowspr_addr_out_q
    slowspr_data_out <= slowspr_data_out_q
    slowspr_done_out <= slowspr_done_out_q
    spr_xudbg0_tid <= slowspr_tid[3]
    tspr_tid_mux <= ((tspr_rt & tspr_sel.replicate(64)) | lit(0, width: 64))
    slowspr_done_out_d <= ((slowspr_done_in_q | reduce_or(tspr_done)) | cspr_done)
    slowspr_data_out_d <= ((slowspr_data_in_q | tspr_tid_mux) | (cspr_rt & cspr_done.replicate(64)))
    spr_dbcr2_dvc1be <= tspr_cspr_dbcr2_dvc1be
    spr_dbcr2_dvc2be <= tspr_cspr_dbcr2_dvc2be
    spr_dbcr2_dvc1m <= tspr_cspr_dbcr2_dvc1m
    spr_dbcr2_dvc2m <= tspr_cspr_dbcr2_dvc2m
    _siv_1 = cat(
      lq_spr_cspr_scan_out, slowspr_val_in_latch_scout, slowspr_rw_in_latch_scout,
      slowspr_etid_in_latch_scout, slowspr_addr_in_latch_scout, slowspr_data_in_latch_scout,
      slowspr_done_in_latch_scout, slowspr_val_out_latch_scout, slowspr_rw_out_latch_scout,
      slowspr_etid_out_latch_scout, slowspr_addr_out_latch_scout, slowspr_data_out_latch_scout,
      slowspr_done_out_latch_scout, flush_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= thread_thread_0_lq_spr_tspr_scan_out
    lq_spr_cspr_scan_in <= slowspr_val_in_latch_scout
    thread_thread_0_lq_spr_tspr_scan_in <= lq_spr_cspr_scan_out
    tspr_done <= thread_thread_0_lq_spr_tspr_tspr_done
    tspr_rt <= thread_thread_0_lq_spr_tspr_tspr_rt
    tspr_cspr_dbcr2_dac1us <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1us
    tspr_cspr_dbcr2_dac1er <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac1er
    tspr_cspr_dbcr2_dac2us <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2us
    tspr_cspr_dbcr2_dac2er <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac2er
    tspr_cspr_dbcr3_dac3us <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3us
    tspr_cspr_dbcr3_dac3er <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac3er
    tspr_cspr_dbcr3_dac4us <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4us
    tspr_cspr_dbcr3_dac4er <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac4er
    tspr_cspr_dbcr2_dac12m <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dac12m
    tspr_cspr_dbcr3_dac34m <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr3_dac34m
    tspr_cspr_dbcr2_dvc1m <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1m
    tspr_cspr_dbcr2_dvc2m <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2m
    tspr_cspr_dbcr2_dvc1be <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc1be
    tspr_cspr_dbcr2_dvc2be <= thread_thread_0_lq_spr_tspr_tspr_cspr_dbcr2_dvc2be
    spr_epsc_wr <= thread_thread_0_lq_spr_tspr_spr_epsc_wr
    spr_eplc_wr <= thread_thread_0_lq_spr_tspr_spr_eplc_wr
    spr_acop_ct <= thread_thread_0_lq_spr_tspr_spr_acop_ct
    spr_dbcr3_ivc <= thread_thread_0_lq_spr_tspr_spr_dbcr3_ivc
    spr_dscr_lsd <= thread_thread_0_lq_spr_tspr_spr_dscr_lsd
    spr_dscr_snse <= thread_thread_0_lq_spr_tspr_spr_dscr_snse
    spr_dscr_sse <= thread_thread_0_lq_spr_tspr_spr_dscr_sse
    spr_dscr_dpfd <= thread_thread_0_lq_spr_tspr_spr_dscr_dpfd
    spr_eplc_epr <= thread_thread_0_lq_spr_tspr_spr_eplc_epr
    spr_eplc_eas <= thread_thread_0_lq_spr_tspr_spr_eplc_eas
    spr_eplc_egs <= thread_thread_0_lq_spr_tspr_spr_eplc_egs
    spr_eplc_elpid <= thread_thread_0_lq_spr_tspr_spr_eplc_elpid
    spr_eplc_epid <= thread_thread_0_lq_spr_tspr_spr_eplc_epid
    spr_epsc_epr <= thread_thread_0_lq_spr_tspr_spr_epsc_epr
    spr_epsc_eas <= thread_thread_0_lq_spr_tspr_spr_epsc_eas
    spr_epsc_egs <= thread_thread_0_lq_spr_tspr_spr_epsc_egs
    spr_epsc_elpid <= thread_thread_0_lq_spr_tspr_spr_epsc_elpid
    spr_epsc_epid <= thread_thread_0_lq_spr_tspr_spr_epsc_epid
    spr_hacop_ct <= thread_thread_0_lq_spr_tspr_spr_hacop_ct
    slowspr_val_in_latch_act <= lit(1, width: 1)
    slowspr_val_in_latch_scin <= slowspr_rw_in_latch_scout
    slowspr_rw_in_latch_scin <= slowspr_etid_in_latch_scout[1]
    slowspr_etid_in_latch_scin <= cat(slowspr_etid_in_latch_scout[0], slowspr_addr_in_latch_scout[9])
    slowspr_addr_in_latch_scin <= cat(slowspr_addr_in_latch_scout[8..0], slowspr_data_in_latch_scout[63])
    slowspr_data_in_latch_scin <= cat(slowspr_data_in_latch_scout[62..0], slowspr_done_in_latch_scout)
    slowspr_done_in_latch_act <= lit(1, width: 1)
    slowspr_done_in_latch_scin <= slowspr_val_out_latch_scout
    slowspr_val_out_latch_act <= lit(1, width: 1)
    slowspr_val_out_latch_scin <= slowspr_rw_out_latch_scout
    slowspr_rw_out_latch_scin <= slowspr_etid_out_latch_scout[1]
    slowspr_etid_out_latch_scin <= cat(slowspr_etid_out_latch_scout[0], slowspr_addr_out_latch_scout[9])
    slowspr_addr_out_latch_scin <= cat(slowspr_addr_out_latch_scout[8..0], slowspr_data_out_latch_scout[63])
    slowspr_data_out_latch_scin <= cat(slowspr_data_out_latch_scout[62..0], slowspr_done_out_latch_scout)
    slowspr_done_out_latch_act <= lit(1, width: 1)
    slowspr_done_out_latch_scin <= flush_latch_scout
    flush_latch_act <= lit(1, width: 1)
    flush_latch_scin <= scan_in
    sov <= cat(
      thread_thread_0_lq_spr_tspr_scan_out, lq_spr_cspr_scan_out, slowspr_val_in_latch_scout,
      slowspr_rw_in_latch_scout, slowspr_etid_in_latch_scout, slowspr_addr_in_latch_scout,
      slowspr_data_in_latch_scout, slowspr_done_in_latch_scout, slowspr_val_out_latch_scout,
      slowspr_rw_out_latch_scout, slowspr_etid_out_latch_scout, slowspr_addr_out_latch_scout,
      slowspr_data_out_latch_scout, slowspr_done_out_latch_scout, flush_latch_scout
    )
  end
end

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

# dev/verilog/work/lq_spr_cspr.v:33 (fixed configuration)
class LqSprCspr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_spr_cspr"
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
  input :ex1_valid
  input :flush
  input :slowspr_val_in
  input :slowspr_rw_in
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  output :cspr_done
  output :cspr_rt, width: 64
  input :ex3_data_val
  input :ex3_eff_addr, width: 64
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
  output :cspr_tspr_msr_pr
  output :cspr_tspr_msr_gs
  input :tspr_cspr_dbcr2_dac1us, width: 2
  input :tspr_cspr_dbcr2_dac1er, width: 2
  input :tspr_cspr_dbcr2_dac2us, width: 2
  input :tspr_cspr_dbcr2_dac2er, width: 2
  input :tspr_cspr_dbcr3_dac3us, width: 2
  input :tspr_cspr_dbcr3_dac3er, width: 2
  input :tspr_cspr_dbcr3_dac4us, width: 2
  input :tspr_cspr_dbcr3_dac4er, width: 2
  input :tspr_cspr_dbcr2_dac12m
  input :tspr_cspr_dbcr3_dac34m
  input :tspr_cspr_dbcr2_dvc1m, width: 2
  input :tspr_cspr_dbcr2_dvc2m, width: 2
  input :tspr_cspr_dbcr2_dvc1be, width: 8
  input :tspr_cspr_dbcr2_dvc2be, width: 8
  output :spr_xudbg0_exec
  input :spr_xudbg0_done
  input :spr_xudbg1_valid
  input :spr_xudbg1_watch, width: 4
  input :spr_xudbg1_parity, width: 4
  input :spr_xudbg1_lru, width: 7
  input :spr_xudbg1_lock
  input :spr_xudbg2_tag, width: 31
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
  input :vdd
  input :gnd

  wire :dac1_d, width: 64
  wire :dac1_q, width: 64
  wire :dac2_d, width: 64
  wire :dac2_q, width: 64
  wire :dac3_d, width: 64
  wire :dac3_q, width: 64
  wire :dac4_d, width: 64
  wire :dac4_q, width: 64
  wire :dvc1_d, width: 64
  wire :dvc1_q, width: 64
  wire :dvc2_d, width: 64
  wire :dvc2_q, width: 64
  wire :lesr1_d, width: 24
  wire :lesr1_q, width: 24
  wire :lesr2_d, width: 24
  wire :lesr2_q, width: 24
  wire :lsucr0_d, width: 11
  wire :lsucr0_q, width: 11
  wire :pesr_d, width: 32
  wire :pesr_q, width: 32
  wire :xucr2_d, width: 32
  wire :xucr2_q, width: 32
  wire :xudbg0_d, width: 9
  wire :xudbg0_q, width: 9
  wire :exx_act_q, width: 2
  wire :exx_act_d, width: 2
  wire :ex3_dac12m_q, width: 8
  wire :ex3_dac12m_d, width: 8
  wire :ex3_dac34m_q, width: 8
  wire :ex3_dac34m_d, width: 8
  wire :ex3_is_any_load_dac_q
  wire :ex3_is_any_store_dac_q
  wire :ex4_dacrw_cmpr_q, width: 4
  wire :ex4_dacrw_cmpr_d, width: 4
  wire :ex2_val_q
  wire :ex1_val
  wire :ex3_val_q
  wire :ex2_val
  wire :ex4_val_q
  wire :ex3_val
  wire :dbcr0_dac1_q, width: 2
  wire :dbcr0_dac2_q, width: 2
  wire :dbcr0_dac3_q, width: 2
  wire :dbcr0_dac4_q, width: 2
  wire :dbcr2_dvc1m_on_q
  wire :dbcr2_dvc1m_on_d
  wire :dbcr2_dvc2m_on_q
  wire :dbcr2_dvc2m_on_d
  wire :msr_ds_q
  wire :msr_pr_q
  wire :msr_gs_q
  wire :ex4_data_val_q
  wire :dvc1_act_q
  wire :dvc1_act_d
  wire :dvc2_act_q
  wire :dvc2_act_d
  wire :xudbg0_inprog_q
  wire :xudbg0_inprog_d
  wire :xudbg0_done_d
  wire :xudbg0_done_q
  wire :siv, width: 550
  wire :sov, width: 550
  wire :siv_ccfg, width: 11
  wire :sov_ccfg, width: 11
  wire :tiup
  wire :tidn, width: 64
  wire :sspr_spr_we
  wire :sspr_instr, width: 10
  wire :sspr_is_mtspr
  wire :sspr_spr_wd, width: 64
  wire :ex3_dac2_mask, width: 64
  wire :ex3_dac4_mask, width: 64
  wire :ex3_dac1_cmpr
  wire :ex3_dac1_cmpr_sel
  wire :ex3_dac2_cmpr
  wire :ex3_dac2_cmpr_sel
  wire :ex3_dac3_cmpr
  wire :ex3_dac3_cmpr_sel
  wire :ex3_dac4_cmpr
  wire :ex3_dac4_cmpr_sel
  wire :ex3_dac1r_en
  wire :ex3_dac1w_en
  wire :ex3_dac2r_en
  wire :ex3_dac2w_en
  wire :ex3_dac3r_en
  wire :ex3_dac3w_en
  wire :ex3_dac4r_en
  wire :ex3_dac4w_en
  wire :ex3_dac1r_cmpr
  wire :ex3_dac1w_cmpr
  wire :ex3_dac2r_cmpr
  wire :ex3_dac2w_cmpr
  wire :ex3_dac3r_cmpr
  wire :ex3_dac3w_cmpr
  wire :ex3_dac4r_cmpr
  wire :ex3_dac4w_cmpr
  wire :exx_act, width: 3
  wire :sspr_dac1_di, width: 64
  wire :sspr_dac2_di, width: 64
  wire :sspr_dac3_di, width: 64
  wire :sspr_dac4_di, width: 64
  wire :sspr_dvc1_di, width: 64
  wire :sspr_dvc2_di, width: 64
  wire :sspr_lesr1_di, width: 24
  wire :sspr_lesr2_di, width: 24
  wire :sspr_lsucr0_di, width: 11
  wire :sspr_pesr_di, width: 32
  wire :sspr_xucr2_di, width: 32
  wire :sspr_xudbg0_di, width: 9
  wire :sspr_dac1_rdec
  wire :sspr_dac2_rdec
  wire :sspr_dac3_rdec
  wire :sspr_dac4_rdec
  wire :sspr_dvc1_rdec
  wire :sspr_dvc2_rdec
  wire :sspr_lesr1_rdec
  wire :sspr_lesr2_rdec
  wire :sspr_lsucr0_rdec
  wire :sspr_pesr_rdec
  wire :sspr_xucr2_rdec
  wire :sspr_xudbg0_rdec
  wire :sspr_xudbg1_rdec
  wire :sspr_xudbg2_rdec
  wire :sspr_dac1_re
  wire :sspr_dac2_re
  wire :sspr_dac3_re
  wire :sspr_dac4_re
  wire :sspr_dvc1_re
  wire :sspr_dvc2_re
  wire :sspr_lesr1_re
  wire :sspr_lesr2_re
  wire :sspr_lsucr0_re
  wire :sspr_pesr_re
  wire :sspr_xucr2_re
  wire :sspr_xudbg0_re
  wire :sspr_xudbg1_re
  wire :sspr_xudbg2_re
  wire :sspr_dac1_wdec
  wire :sspr_dac2_wdec
  wire :sspr_dac3_wdec
  wire :sspr_dac4_wdec
  wire :sspr_dvc1_wdec
  wire :sspr_dvc2_wdec
  wire :sspr_lesr1_wdec
  wire :sspr_lesr2_wdec
  wire :sspr_lsucr0_wdec
  wire :sspr_pesr_wdec
  wire :sspr_xucr2_wdec
  wire :sspr_xudbg0_wdec
  wire :sspr_dac1_we
  wire :sspr_dac2_we
  wire :sspr_dac3_we
  wire :sspr_dac4_we
  wire :sspr_dvc1_we
  wire :sspr_dvc2_we
  wire :sspr_lesr1_we
  wire :sspr_lesr2_we
  wire :sspr_lsucr0_we
  wire :sspr_pesr_we
  wire :sspr_xucr2_we
  wire :sspr_xudbg0_we
  wire :dac1_act
  wire :dac2_act
  wire :dac3_act
  wire :dac4_act
  wire :dvc1_act
  wire :dvc2_act
  wire :lesr1_act
  wire :lesr2_act
  wire :lsucr0_act
  wire :pesr_act
  wire :xucr2_act
  wire :xudbg0_act
  wire :xudbg1_act
  wire :xudbg2_act
  wire :dac1_do, width: 65
  wire :dac2_do, width: 65
  wire :dac3_do, width: 65
  wire :dac4_do, width: 65
  wire :dvc1_do, width: 65
  wire :dvc2_do, width: 65
  wire :lesr1_do, width: 65
  wire :lesr2_do, width: 65
  wire :lsucr0_do, width: 65
  wire :pesr_do, width: 65
  wire :xucr2_do, width: 65
  wire :xudbg0_do, width: 65
  wire :xudbg1_do, width: 65
  wire :xudbg2_do, width: 65
  wire :dbcr0_dac1_int, width: 2
  wire :dbcr0_dac2_int, width: 2
  wire :dbcr0_dac3_int, width: 2
  wire :dbcr0_dac4_int, width: 2
  wire :tspr_cspr_dbcr2_dvc1be_int, width: 8
  wire :tspr_cspr_dbcr2_dvc2be_int, width: 8
  wire :tspr_cspr_dbcr2_dvc1m_int, width: 2
  wire :tspr_cspr_dbcr2_dvc2m_int, width: 2
  wire :xudbg0_done_sel, width: 2
  wire :unused_do_bits
  wire :dac1_latch_gen_dac1_latch_scin, width: 64
  wire :dac1_latch_gen_dac1_latch_scout, width: 64
  wire :dac2_latch_gen_dac2_latch_scin, width: 64
  wire :dac2_latch_gen_dac2_latch_scout, width: 64
  wire :dac3_latch_scin, width: 64
  wire :dac3_latch_scout, width: 64
  wire :dac4_latch_scin, width: 64
  wire :dac4_latch_scout, width: 64
  wire :dvc1_latch_gen_dvc1_latch_scin, width: 64
  wire :dvc1_latch_gen_dvc1_latch_scout, width: 64
  wire :dvc2_latch_gen_dvc2_latch_scin, width: 64
  wire :dvc2_latch_gen_dvc2_latch_scout, width: 64
  wire :lesr1_latch_scin, width: 24
  wire :lesr1_latch_scout, width: 24
  wire :lesr2_latch_scin, width: 24
  wire :lesr2_latch_scout, width: 24
  wire :lsucr0_latch_scout, width: 11
  wire :pesr_latch_scin, width: 32
  wire :pesr_latch_scout, width: 32
  wire :xucr2_latch_scin, width: 32
  wire :xucr2_latch_scout, width: 32
  wire :xudbg0_latch_scin, width: 9
  wire :xudbg0_latch_scout, width: 9
  wire :xudbg0_done_reg_scin
  wire :xudbg0_done_reg_scout
  wire :exx_act_latch_scin, width: 2
  wire :exx_act_latch_scout, width: 2
  wire :ex3_dac12m_latch_act
  wire :ex3_dac12m_latch_scin, width: 8
  wire :ex3_dac12m_latch_scout, width: 8
  wire :ex3_dac34m_latch_act
  wire :ex3_dac34m_latch_scin, width: 8
  wire :ex3_dac34m_latch_scout, width: 8
  wire :ex3_is_any_load_dac_latch_act
  wire :ex3_is_any_load_dac_latch_scin
  wire :ex3_is_any_load_dac_latch_scout
  wire :ex3_is_any_store_dac_latch_act
  wire :ex3_is_any_store_dac_latch_scin
  wire :ex3_is_any_store_dac_latch_scout
  wire :ex4_dacrw_cmpr_latch_act
  wire :ex4_dacrw_cmpr_latch_scin, width: 4
  wire :ex4_dacrw_cmpr_latch_scout, width: 4
  wire :ex2_val_latch_scin
  wire :ex2_val_latch_scout
  wire :ex3_val_latch_scin
  wire :ex3_val_latch_scout
  wire :ex4_val_latch_scin
  wire :ex4_val_latch_scout
  wire :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scin, width: 2
  wire :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout, width: 2
  wire :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_dout, width: 2
  wire :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scin, width: 2
  wire :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout, width: 2
  wire :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_dout, width: 2
  wire :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scin, width: 2
  wire :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout, width: 2
  wire :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_dout, width: 2
  wire :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scin, width: 2
  wire :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout, width: 2
  wire :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_dout, width: 2
  wire :dbcr2_dvc1m_on_latch_scin
  wire :dbcr2_dvc1m_on_latch_scout
  wire :dbcr2_dvc2m_on_latch_scin
  wire :dbcr2_dvc2m_on_latch_scout
  wire :msr_ds_latch_scin
  wire :msr_ds_latch_scout
  wire :msr_pr_latch_scin
  wire :msr_pr_latch_scout
  wire :msr_gs_latch_scin
  wire :msr_gs_latch_scout
  wire :ex4_data_val_reg_scin
  wire :ex4_data_val_reg_scout
  wire :dvc1_act_reg_scin
  wire :dvc1_act_reg_scout
  wire :dvc2_act_reg_scin
  wire :dvc2_act_reg_scout
  wire :xudbg0_inprog_reg_scin
  wire :xudbg0_inprog_reg_scout
  wire :exx_act_0_0
  wire :exx_act_1_1
  wire :exx_act_2_2
  wire :ex4_dacrw_cmpr_d_0_0
  wire :ex4_dacrw_cmpr_d_1_1
  wire :ex4_dacrw_cmpr_d_2_2
  wire :ex4_dacrw_cmpr_d_3_3

  instance :lq_spr_dac1en, LqSprDacen
  port :msr_pr_q => [:lq_spr_dac1en, :spr_msr_pr]
  port :msr_ds_q => [:lq_spr_dac1en, :spr_msr_ds]
  port :dbcr0_dac1_int => [:lq_spr_dac1en, :spr_dbcr0_dac]
  port :tspr_cspr_dbcr2_dac1us => [:lq_spr_dac1en, :spr_dbcr_dac_us]
  port :tspr_cspr_dbcr2_dac1er => [:lq_spr_dac1en, :spr_dbcr_dac_er]
  port :ex3_val_q => [:lq_spr_dac1en, :val]
  port :ex3_is_any_load_dac_q => [:lq_spr_dac1en, :load]
  port :ex3_is_any_store_dac_q => [:lq_spr_dac1en, :store]
  port [:lq_spr_dac1en, :dacr_en] => :ex3_dac1r_en
  port [:lq_spr_dac1en, :dacw_en] => :ex3_dac1w_en

  instance :lq_spr_dac2en, LqSprDacen
  port :msr_pr_q => [:lq_spr_dac2en, :spr_msr_pr]
  port :msr_ds_q => [:lq_spr_dac2en, :spr_msr_ds]
  port :dbcr0_dac2_int => [:lq_spr_dac2en, :spr_dbcr0_dac]
  port :tspr_cspr_dbcr2_dac2us => [:lq_spr_dac2en, :spr_dbcr_dac_us]
  port :tspr_cspr_dbcr2_dac2er => [:lq_spr_dac2en, :spr_dbcr_dac_er]
  port :ex3_val_q => [:lq_spr_dac2en, :val]
  port :ex3_is_any_load_dac_q => [:lq_spr_dac2en, :load]
  port :ex3_is_any_store_dac_q => [:lq_spr_dac2en, :store]
  port [:lq_spr_dac2en, :dacr_en] => :ex3_dac2r_en
  port [:lq_spr_dac2en, :dacw_en] => :ex3_dac2w_en

  instance :lq_spr_dac3en, LqSprDacen
  port :msr_pr_q => [:lq_spr_dac3en, :spr_msr_pr]
  port :msr_ds_q => [:lq_spr_dac3en, :spr_msr_ds]
  port :dbcr0_dac3_int => [:lq_spr_dac3en, :spr_dbcr0_dac]
  port :tspr_cspr_dbcr3_dac3us => [:lq_spr_dac3en, :spr_dbcr_dac_us]
  port :tspr_cspr_dbcr3_dac3er => [:lq_spr_dac3en, :spr_dbcr_dac_er]
  port :ex3_val_q => [:lq_spr_dac3en, :val]
  port :ex3_is_any_load_dac_q => [:lq_spr_dac3en, :load]
  port :ex3_is_any_store_dac_q => [:lq_spr_dac3en, :store]
  port [:lq_spr_dac3en, :dacr_en] => :ex3_dac3r_en
  port [:lq_spr_dac3en, :dacw_en] => :ex3_dac3w_en

  instance :lq_spr_dac4en, LqSprDacen
  port :msr_pr_q => [:lq_spr_dac4en, :spr_msr_pr]
  port :msr_ds_q => [:lq_spr_dac4en, :spr_msr_ds]
  port :dbcr0_dac4_int => [:lq_spr_dac4en, :spr_dbcr0_dac]
  port :tspr_cspr_dbcr3_dac4us => [:lq_spr_dac4en, :spr_dbcr_dac_us]
  port :tspr_cspr_dbcr3_dac4er => [:lq_spr_dac4en, :spr_dbcr_dac_er]
  port :ex3_val_q => [:lq_spr_dac4en, :val]
  port :ex3_is_any_load_dac_q => [:lq_spr_dac4en, :load]
  port :ex3_is_any_store_dac_q => [:lq_spr_dac4en, :store]
  port [:lq_spr_dac4en, :dacr_en] => :ex3_dac4r_en
  port [:lq_spr_dac4en, :dacw_en] => :ex3_dac4w_en

  instance :dac1_latch_gen_dac1_latch, TriSerRlmregP184
  port :vdd => [:dac1_latch_gen_dac1_latch, :vd]
  port :gnd => [:dac1_latch_gen_dac1_latch, :gd]
  port :clk => [:dac1_latch_gen_dac1_latch, :clk]
  port :rst => [:dac1_latch_gen_dac1_latch, :rst]
  port :dac1_act => [:dac1_latch_gen_dac1_latch, :act]
  port :func_sl_force => [:dac1_latch_gen_dac1_latch, :force_t]
  port :func_sl_thold_0_b => [:dac1_latch_gen_dac1_latch, :thold_b]
  port :d_mode_dc => [:dac1_latch_gen_dac1_latch, :d_mode]
  port :sg_0 => [:dac1_latch_gen_dac1_latch, :sg]
  port :delay_lclkr_dc => [:dac1_latch_gen_dac1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dac1_latch_gen_dac1_latch, :mpw1_b]
  port :mpw2_dc_b => [:dac1_latch_gen_dac1_latch, :mpw2_b]
  port :dac1_latch_gen_dac1_latch_scin => [:dac1_latch_gen_dac1_latch, :scin]
  port :dac1_d => [:dac1_latch_gen_dac1_latch, :din]
  port [:dac1_latch_gen_dac1_latch, :scout] => :dac1_latch_gen_dac1_latch_scout
  port [:dac1_latch_gen_dac1_latch, :dout] => :dac1_q

  instance :dac2_latch_gen_dac2_latch, TriSerRlmregP184
  port :vdd => [:dac2_latch_gen_dac2_latch, :vd]
  port :gnd => [:dac2_latch_gen_dac2_latch, :gd]
  port :clk => [:dac2_latch_gen_dac2_latch, :clk]
  port :rst => [:dac2_latch_gen_dac2_latch, :rst]
  port :dac2_act => [:dac2_latch_gen_dac2_latch, :act]
  port :func_sl_force => [:dac2_latch_gen_dac2_latch, :force_t]
  port :func_sl_thold_0_b => [:dac2_latch_gen_dac2_latch, :thold_b]
  port :d_mode_dc => [:dac2_latch_gen_dac2_latch, :d_mode]
  port :sg_0 => [:dac2_latch_gen_dac2_latch, :sg]
  port :delay_lclkr_dc => [:dac2_latch_gen_dac2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dac2_latch_gen_dac2_latch, :mpw1_b]
  port :mpw2_dc_b => [:dac2_latch_gen_dac2_latch, :mpw2_b]
  port :dac2_latch_gen_dac2_latch_scin => [:dac2_latch_gen_dac2_latch, :scin]
  port :dac2_d => [:dac2_latch_gen_dac2_latch, :din]
  port [:dac2_latch_gen_dac2_latch, :scout] => :dac2_latch_gen_dac2_latch_scout
  port [:dac2_latch_gen_dac2_latch, :dout] => :dac2_q

  instance :dac3_latch, TriSerRlmregP184
  port :vdd => [:dac3_latch, :vd]
  port :gnd => [:dac3_latch, :gd]
  port :clk => [:dac3_latch, :clk]
  port :rst => [:dac3_latch, :rst]
  port :dac3_act => [:dac3_latch, :act]
  port :func_sl_force => [:dac3_latch, :force_t]
  port :func_sl_thold_0_b => [:dac3_latch, :thold_b]
  port :d_mode_dc => [:dac3_latch, :d_mode]
  port :sg_0 => [:dac3_latch, :sg]
  port :delay_lclkr_dc => [:dac3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dac3_latch, :mpw1_b]
  port :mpw2_dc_b => [:dac3_latch, :mpw2_b]
  port :dac3_latch_scin => [:dac3_latch, :scin]
  port :dac3_d => [:dac3_latch, :din]
  port [:dac3_latch, :scout] => :dac3_latch_scout
  port [:dac3_latch, :dout] => :dac3_q

  instance :dac4_latch, TriSerRlmregP184
  port :vdd => [:dac4_latch, :vd]
  port :gnd => [:dac4_latch, :gd]
  port :clk => [:dac4_latch, :clk]
  port :rst => [:dac4_latch, :rst]
  port :dac4_act => [:dac4_latch, :act]
  port :func_sl_force => [:dac4_latch, :force_t]
  port :func_sl_thold_0_b => [:dac4_latch, :thold_b]
  port :d_mode_dc => [:dac4_latch, :d_mode]
  port :sg_0 => [:dac4_latch, :sg]
  port :delay_lclkr_dc => [:dac4_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dac4_latch, :mpw1_b]
  port :mpw2_dc_b => [:dac4_latch, :mpw2_b]
  port :dac4_latch_scin => [:dac4_latch, :scin]
  port :dac4_d => [:dac4_latch, :din]
  port [:dac4_latch, :scout] => :dac4_latch_scout
  port [:dac4_latch, :dout] => :dac4_q

  instance :dvc1_latch_gen_dvc1_latch, TriSerRlmregP184
  port :vdd => [:dvc1_latch_gen_dvc1_latch, :vd]
  port :gnd => [:dvc1_latch_gen_dvc1_latch, :gd]
  port :clk => [:dvc1_latch_gen_dvc1_latch, :clk]
  port :rst => [:dvc1_latch_gen_dvc1_latch, :rst]
  port :dvc1_act => [:dvc1_latch_gen_dvc1_latch, :act]
  port :func_sl_force => [:dvc1_latch_gen_dvc1_latch, :force_t]
  port :func_sl_thold_0_b => [:dvc1_latch_gen_dvc1_latch, :thold_b]
  port :d_mode_dc => [:dvc1_latch_gen_dvc1_latch, :d_mode]
  port :sg_0 => [:dvc1_latch_gen_dvc1_latch, :sg]
  port :delay_lclkr_dc => [:dvc1_latch_gen_dvc1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dvc1_latch_gen_dvc1_latch, :mpw1_b]
  port :mpw2_dc_b => [:dvc1_latch_gen_dvc1_latch, :mpw2_b]
  port :dvc1_latch_gen_dvc1_latch_scin => [:dvc1_latch_gen_dvc1_latch, :scin]
  port :dvc1_d => [:dvc1_latch_gen_dvc1_latch, :din]
  port [:dvc1_latch_gen_dvc1_latch, :scout] => :dvc1_latch_gen_dvc1_latch_scout
  port [:dvc1_latch_gen_dvc1_latch, :dout] => :dvc1_q

  instance :dvc2_latch_gen_dvc2_latch, TriSerRlmregP184
  port :vdd => [:dvc2_latch_gen_dvc2_latch, :vd]
  port :gnd => [:dvc2_latch_gen_dvc2_latch, :gd]
  port :clk => [:dvc2_latch_gen_dvc2_latch, :clk]
  port :rst => [:dvc2_latch_gen_dvc2_latch, :rst]
  port :dvc2_act => [:dvc2_latch_gen_dvc2_latch, :act]
  port :func_sl_force => [:dvc2_latch_gen_dvc2_latch, :force_t]
  port :func_sl_thold_0_b => [:dvc2_latch_gen_dvc2_latch, :thold_b]
  port :d_mode_dc => [:dvc2_latch_gen_dvc2_latch, :d_mode]
  port :sg_0 => [:dvc2_latch_gen_dvc2_latch, :sg]
  port :delay_lclkr_dc => [:dvc2_latch_gen_dvc2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dvc2_latch_gen_dvc2_latch, :mpw1_b]
  port :mpw2_dc_b => [:dvc2_latch_gen_dvc2_latch, :mpw2_b]
  port :dvc2_latch_gen_dvc2_latch_scin => [:dvc2_latch_gen_dvc2_latch, :scin]
  port :dvc2_d => [:dvc2_latch_gen_dvc2_latch, :din]
  port [:dvc2_latch_gen_dvc2_latch, :scout] => :dvc2_latch_gen_dvc2_latch_scout
  port [:dvc2_latch_gen_dvc2_latch, :dout] => :dvc2_q

  instance :lesr1_latch, TriSerRlmregP116
  port :vdd => [:lesr1_latch, :vd]
  port :gnd => [:lesr1_latch, :gd]
  port :clk => [:lesr1_latch, :clk]
  port :rst => [:lesr1_latch, :rst]
  port :lesr1_act => [:lesr1_latch, :act]
  port :func_sl_force => [:lesr1_latch, :force_t]
  port :func_sl_thold_0_b => [:lesr1_latch, :thold_b]
  port :d_mode_dc => [:lesr1_latch, :d_mode]
  port :sg_0 => [:lesr1_latch, :sg]
  port :delay_lclkr_dc => [:lesr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lesr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:lesr1_latch, :mpw2_b]
  port :lesr1_latch_scin => [:lesr1_latch, :scin]
  port :lesr1_d => [:lesr1_latch, :din]
  port [:lesr1_latch, :scout] => :lesr1_latch_scout
  port [:lesr1_latch, :dout] => :lesr1_q

  instance :lesr2_latch, TriSerRlmregP116
  port :vdd => [:lesr2_latch, :vd]
  port :gnd => [:lesr2_latch, :gd]
  port :clk => [:lesr2_latch, :clk]
  port :rst => [:lesr2_latch, :rst]
  port :lesr2_act => [:lesr2_latch, :act]
  port :func_sl_force => [:lesr2_latch, :force_t]
  port :func_sl_thold_0_b => [:lesr2_latch, :thold_b]
  port :d_mode_dc => [:lesr2_latch, :d_mode]
  port :sg_0 => [:lesr2_latch, :sg]
  port :delay_lclkr_dc => [:lesr2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lesr2_latch, :mpw1_b]
  port :mpw2_dc_b => [:lesr2_latch, :mpw2_b]
  port :lesr2_latch_scin => [:lesr2_latch, :scin]
  port :lesr2_d => [:lesr2_latch, :din]
  port [:lesr2_latch, :scout] => :lesr2_latch_scout
  port [:lesr2_latch, :dout] => :lesr2_q

  instance :lsucr0_latch, TriSerRlmregP356
  port :vdd => [:lsucr0_latch, :vd]
  port :gnd => [:lsucr0_latch, :gd]
  port :clk => [:lsucr0_latch, :clk]
  port :rst => [:lsucr0_latch, :rst]
  port :lsucr0_act => [:lsucr0_latch, :act]
  port :ccfg_sl_force => [:lsucr0_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:lsucr0_latch, :thold_b]
  port :d_mode_dc => [:lsucr0_latch, :d_mode]
  port :sg_0 => [:lsucr0_latch, :sg]
  port :delay_lclkr_dc => [:lsucr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lsucr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:lsucr0_latch, :mpw2_b]
  port :siv_ccfg => [:lsucr0_latch, :scin]
  port :lsucr0_d => [:lsucr0_latch, :din]
  port [:lsucr0_latch, :scout] => :lsucr0_latch_scout
  port [:lsucr0_latch, :dout] => :lsucr0_q

  instance :pesr_latch, TriSerRlmregP115
  port :vdd => [:pesr_latch, :vd]
  port :gnd => [:pesr_latch, :gd]
  port :clk => [:pesr_latch, :clk]
  port :rst => [:pesr_latch, :rst]
  port :pesr_act => [:pesr_latch, :act]
  port :func_sl_force => [:pesr_latch, :force_t]
  port :func_sl_thold_0_b => [:pesr_latch, :thold_b]
  port :d_mode_dc => [:pesr_latch, :d_mode]
  port :sg_0 => [:pesr_latch, :sg]
  port :delay_lclkr_dc => [:pesr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pesr_latch, :mpw1_b]
  port :mpw2_dc_b => [:pesr_latch, :mpw2_b]
  port :pesr_latch_scin => [:pesr_latch, :scin]
  port :pesr_d => [:pesr_latch, :din]
  port [:pesr_latch, :scout] => :pesr_latch_scout
  port [:pesr_latch, :dout] => :pesr_q

  instance :xucr2_latch, TriSerRlmregP115
  port :vdd => [:xucr2_latch, :vd]
  port :gnd => [:xucr2_latch, :gd]
  port :clk => [:xucr2_latch, :clk]
  port :rst => [:xucr2_latch, :rst]
  port :xucr2_act => [:xucr2_latch, :act]
  port :func_sl_force => [:xucr2_latch, :force_t]
  port :func_sl_thold_0_b => [:xucr2_latch, :thold_b]
  port :d_mode_dc => [:xucr2_latch, :d_mode]
  port :sg_0 => [:xucr2_latch, :sg]
  port :delay_lclkr_dc => [:xucr2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xucr2_latch, :mpw1_b]
  port :mpw2_dc_b => [:xucr2_latch, :mpw2_b]
  port :xucr2_latch_scin => [:xucr2_latch, :scin]
  port :xucr2_d => [:xucr2_latch, :din]
  port [:xucr2_latch, :scout] => :xucr2_latch_scout
  port [:xucr2_latch, :dout] => :xucr2_q

  instance :xudbg0_latch, TriSerRlmregP109
  port :vdd => [:xudbg0_latch, :vd]
  port :gnd => [:xudbg0_latch, :gd]
  port :clk => [:xudbg0_latch, :clk]
  port :rst => [:xudbg0_latch, :rst]
  port :xudbg0_act => [:xudbg0_latch, :act]
  port :func_sl_force => [:xudbg0_latch, :force_t]
  port :func_sl_thold_0_b => [:xudbg0_latch, :thold_b]
  port :d_mode_dc => [:xudbg0_latch, :d_mode]
  port :sg_0 => [:xudbg0_latch, :sg]
  port :delay_lclkr_dc => [:xudbg0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg0_latch, :mpw1_b]
  port :mpw2_dc_b => [:xudbg0_latch, :mpw2_b]
  port :xudbg0_latch_scin => [:xudbg0_latch, :scin]
  port :xudbg0_d => [:xudbg0_latch, :din]
  port [:xudbg0_latch, :scout] => :xudbg0_latch_scout
  port [:xudbg0_latch, :dout] => :xudbg0_q

  instance :xudbg0_done_reg, TriRlmlatchP
  port :vdd => [:xudbg0_done_reg, :vd]
  port :gnd => [:xudbg0_done_reg, :gd]
  port :clk => [:xudbg0_done_reg, :clk]
  port :rst => [:xudbg0_done_reg, :rst]
  port :tiup => [:xudbg0_done_reg, :act]
  port :func_sl_force => [:xudbg0_done_reg, :force_t]
  port :func_sl_thold_0_b => [:xudbg0_done_reg, :thold_b]
  port :d_mode_dc => [:xudbg0_done_reg, :d_mode]
  port :sg_0 => [:xudbg0_done_reg, :sg]
  port :delay_lclkr_dc => [:xudbg0_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg0_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:xudbg0_done_reg, :mpw2_b]
  port :xudbg0_done_reg_scin => [:xudbg0_done_reg, :scin]
  port :xudbg0_done_d => [:xudbg0_done_reg, :din]
  port [:xudbg0_done_reg, :scout] => :xudbg0_done_reg_scout
  port [:xudbg0_done_reg, :dout] => :xudbg0_done_q

  instance :exx_act_latch, TriRlmregP13
  port :vdd => [:exx_act_latch, :vd]
  port :gnd => [:exx_act_latch, :gd]
  port :clk => [:exx_act_latch, :clk]
  port :rst => [:exx_act_latch, :rst]
  port :tiup => [:exx_act_latch, :act]
  port :func_sl_force => [:exx_act_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_act_latch, :thold_b]
  port :d_mode_dc => [:exx_act_latch, :d_mode]
  port :sg_0 => [:exx_act_latch, :sg]
  port :delay_lclkr_dc => [:exx_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_act_latch, :mpw2_b]
  port :exx_act_latch_scin => [:exx_act_latch, :scin]
  port :exx_act_d => [:exx_act_latch, :din]
  port [:exx_act_latch, :scout] => :exx_act_latch_scout
  port [:exx_act_latch, :dout] => :exx_act_q

  instance :ex3_dac12m_latch, TriRegk238
  port :vdd => [:ex3_dac12m_latch, :vd]
  port :gnd => [:ex3_dac12m_latch, :gd]
  port :clk => [:ex3_dac12m_latch, :clk]
  port :rst => [:ex3_dac12m_latch, :rst]
  port :ex3_dac12m_latch_act => [:ex3_dac12m_latch, :act]
  port :func_nsl_force => [:ex3_dac12m_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dac12m_latch, :thold_b]
  port :d_mode_dc => [:ex3_dac12m_latch, :d_mode]
  port :sg_0 => [:ex3_dac12m_latch, :sg]
  port :delay_lclkr_dc => [:ex3_dac12m_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dac12m_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dac12m_latch, :mpw2_b]
  port :ex3_dac12m_latch_scin => [:ex3_dac12m_latch, :scin]
  port :ex3_dac12m_d => [:ex3_dac12m_latch, :din]
  port [:ex3_dac12m_latch, :scout] => :ex3_dac12m_latch_scout
  port [:ex3_dac12m_latch, :dout] => :ex3_dac12m_q

  instance :ex3_dac34m_latch, TriRegk238
  port :vdd => [:ex3_dac34m_latch, :vd]
  port :gnd => [:ex3_dac34m_latch, :gd]
  port :clk => [:ex3_dac34m_latch, :clk]
  port :rst => [:ex3_dac34m_latch, :rst]
  port :ex3_dac34m_latch_act => [:ex3_dac34m_latch, :act]
  port :func_nsl_force => [:ex3_dac34m_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dac34m_latch, :thold_b]
  port :d_mode_dc => [:ex3_dac34m_latch, :d_mode]
  port :sg_0 => [:ex3_dac34m_latch, :sg]
  port :delay_lclkr_dc => [:ex3_dac34m_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dac34m_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dac34m_latch, :mpw2_b]
  port :ex3_dac34m_latch_scin => [:ex3_dac34m_latch, :scin]
  port :ex3_dac34m_d => [:ex3_dac34m_latch, :din]
  port [:ex3_dac34m_latch, :scout] => :ex3_dac34m_latch_scout
  port [:ex3_dac34m_latch, :dout] => :ex3_dac34m_q

  instance :ex3_is_any_load_dac_latch, TriRegk23
  port :vdd => [:ex3_is_any_load_dac_latch, :vd]
  port :gnd => [:ex3_is_any_load_dac_latch, :gd]
  port :clk => [:ex3_is_any_load_dac_latch, :clk]
  port :rst => [:ex3_is_any_load_dac_latch, :rst]
  port :ex3_is_any_load_dac_latch_act => [:ex3_is_any_load_dac_latch, :act]
  port :func_nsl_force => [:ex3_is_any_load_dac_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex3_is_any_load_dac_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_any_load_dac_latch, :d_mode]
  port :sg_0 => [:ex3_is_any_load_dac_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_any_load_dac_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_any_load_dac_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_any_load_dac_latch, :mpw2_b]
  port :ex3_is_any_load_dac_latch_scin => [:ex3_is_any_load_dac_latch, :scin]
  port :ex2_is_any_load_dac => [:ex3_is_any_load_dac_latch, :din]
  port [:ex3_is_any_load_dac_latch, :scout] => :ex3_is_any_load_dac_latch_scout
  port [:ex3_is_any_load_dac_latch, :dout] => :ex3_is_any_load_dac_q

  instance :ex3_is_any_store_dac_latch, TriRegk23
  port :vdd => [:ex3_is_any_store_dac_latch, :vd]
  port :gnd => [:ex3_is_any_store_dac_latch, :gd]
  port :clk => [:ex3_is_any_store_dac_latch, :clk]
  port :rst => [:ex3_is_any_store_dac_latch, :rst]
  port :ex3_is_any_store_dac_latch_act => [:ex3_is_any_store_dac_latch, :act]
  port :func_nsl_force => [:ex3_is_any_store_dac_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex3_is_any_store_dac_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_any_store_dac_latch, :d_mode]
  port :sg_0 => [:ex3_is_any_store_dac_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_any_store_dac_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_any_store_dac_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_any_store_dac_latch, :mpw2_b]
  port :ex3_is_any_store_dac_latch_scin => [:ex3_is_any_store_dac_latch, :scin]
  port :ex2_is_any_store_dac => [:ex3_is_any_store_dac_latch, :din]
  port [:ex3_is_any_store_dac_latch, :scout] => :ex3_is_any_store_dac_latch_scout
  port [:ex3_is_any_store_dac_latch, :dout] => :ex3_is_any_store_dac_q

  instance :ex4_dacrw_cmpr_latch, TriRlmregP14
  port :vdd => [:ex4_dacrw_cmpr_latch, :vd]
  port :gnd => [:ex4_dacrw_cmpr_latch, :gd]
  port :clk => [:ex4_dacrw_cmpr_latch, :clk]
  port :rst => [:ex4_dacrw_cmpr_latch, :rst]
  port :ex4_dacrw_cmpr_latch_act => [:ex4_dacrw_cmpr_latch, :act]
  port :func_sl_force => [:ex4_dacrw_cmpr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_dacrw_cmpr_latch, :thold_b]
  port :d_mode_dc => [:ex4_dacrw_cmpr_latch, :d_mode]
  port :sg_0 => [:ex4_dacrw_cmpr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_dacrw_cmpr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dacrw_cmpr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dacrw_cmpr_latch, :mpw2_b]
  port :ex4_dacrw_cmpr_latch_scin => [:ex4_dacrw_cmpr_latch, :scin]
  port :ex4_dacrw_cmpr_d => [:ex4_dacrw_cmpr_latch, :din]
  port [:ex4_dacrw_cmpr_latch, :scout] => :ex4_dacrw_cmpr_latch_scout
  port [:ex4_dacrw_cmpr_latch, :dout] => :ex4_dacrw_cmpr_q

  instance :ex2_val_latch, TriRlmregP29
  port :vdd => [:ex2_val_latch, :vd]
  port :gnd => [:ex2_val_latch, :gd]
  port :clk => [:ex2_val_latch, :clk]
  port :rst => [:ex2_val_latch, :rst]
  port :tiup => [:ex2_val_latch, :act]
  port :func_sl_force => [:ex2_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_val_latch, :d_mode]
  port :sg_0 => [:ex2_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_val_latch, :mpw2_b]
  port :ex2_val_latch_scin => [:ex2_val_latch, :scin]
  port :ex1_val => [:ex2_val_latch, :din]
  port [:ex2_val_latch, :scout] => :ex2_val_latch_scout
  port [:ex2_val_latch, :dout] => :ex2_val_q

  instance :ex3_val_latch, TriRlmregP29
  port :vdd => [:ex3_val_latch, :vd]
  port :gnd => [:ex3_val_latch, :gd]
  port :clk => [:ex3_val_latch, :clk]
  port :rst => [:ex3_val_latch, :rst]
  port :tiup => [:ex3_val_latch, :act]
  port :func_sl_force => [:ex3_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_val_latch, :d_mode]
  port :sg_0 => [:ex3_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_val_latch, :mpw2_b]
  port :ex3_val_latch_scin => [:ex3_val_latch, :scin]
  port :ex2_val => [:ex3_val_latch, :din]
  port [:ex3_val_latch, :scout] => :ex3_val_latch_scout
  port [:ex3_val_latch, :dout] => :ex3_val_q

  instance :ex4_val_latch, TriRlmregP29
  port :vdd => [:ex4_val_latch, :vd]
  port :gnd => [:ex4_val_latch, :gd]
  port :clk => [:ex4_val_latch, :clk]
  port :rst => [:ex4_val_latch, :rst]
  port :tiup => [:ex4_val_latch, :act]
  port :func_sl_force => [:ex4_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_val_latch, :d_mode]
  port :sg_0 => [:ex4_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_val_latch, :mpw2_b]
  port :ex4_val_latch_scin => [:ex4_val_latch, :scin]
  port :ex3_val => [:ex4_val_latch, :din]
  port [:ex4_val_latch, :scout] => :ex4_val_latch_scout
  port [:ex4_val_latch, :dout] => :ex4_val_q

  instance :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, TriRlmregP13
  port :vdd => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :vd]
  port :gnd => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :gd]
  port :clk => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :clk]
  port :rst => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :rst]
  port :tiup => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :act]
  port :func_sl_force => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :thold_b]
  port :d_mode_dc => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :d_mode]
  port :sg_0 => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :sg]
  port :delay_lclkr_dc => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :mpw2_b]
  port :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scin => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :scin]
  port :spr_dbcr0_dac1 => [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :din]
  port [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :scout] => :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout
  port [:dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch, :dout] => :dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_dout

  instance :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, TriRlmregP13
  port :vdd => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :vd]
  port :gnd => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :gd]
  port :clk => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :clk]
  port :rst => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :rst]
  port :tiup => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :act]
  port :func_sl_force => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :thold_b]
  port :d_mode_dc => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :d_mode]
  port :sg_0 => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :sg]
  port :delay_lclkr_dc => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :mpw2_b]
  port :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scin => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :scin]
  port :spr_dbcr0_dac2 => [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :din]
  port [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :scout] => :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout
  port [:dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch, :dout] => :dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_dout

  instance :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, TriRlmregP13
  port :vdd => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :vd]
  port :gnd => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :gd]
  port :clk => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :clk]
  port :rst => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :rst]
  port :tiup => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :act]
  port :func_sl_force => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :thold_b]
  port :d_mode_dc => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :d_mode]
  port :sg_0 => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :sg]
  port :delay_lclkr_dc => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :mpw2_b]
  port :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scin => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :scin]
  port :spr_dbcr0_dac3 => [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :din]
  port [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :scout] => :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout
  port [:dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch, :dout] => :dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_dout

  instance :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, TriRlmregP13
  port :vdd => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :vd]
  port :gnd => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :gd]
  port :clk => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :clk]
  port :rst => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :rst]
  port :tiup => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :act]
  port :func_sl_force => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :thold_b]
  port :d_mode_dc => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :d_mode]
  port :sg_0 => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :sg]
  port :delay_lclkr_dc => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :mpw2_b]
  port :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scin => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :scin]
  port :spr_dbcr0_dac4 => [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :din]
  port [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :scout] => :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout
  port [:dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch, :dout] => :dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_dout

  instance :dbcr2_dvc1m_on_latch, TriRlmregP29
  port :vdd => [:dbcr2_dvc1m_on_latch, :vd]
  port :gnd => [:dbcr2_dvc1m_on_latch, :gd]
  port :clk => [:dbcr2_dvc1m_on_latch, :clk]
  port :rst => [:dbcr2_dvc1m_on_latch, :rst]
  port :tiup => [:dbcr2_dvc1m_on_latch, :act]
  port :func_sl_force => [:dbcr2_dvc1m_on_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr2_dvc1m_on_latch, :thold_b]
  port :d_mode_dc => [:dbcr2_dvc1m_on_latch, :d_mode]
  port :sg_0 => [:dbcr2_dvc1m_on_latch, :sg]
  port :delay_lclkr_dc => [:dbcr2_dvc1m_on_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr2_dvc1m_on_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr2_dvc1m_on_latch, :mpw2_b]
  port :dbcr2_dvc1m_on_latch_scin => [:dbcr2_dvc1m_on_latch, :scin]
  port :dbcr2_dvc1m_on_d => [:dbcr2_dvc1m_on_latch, :din]
  port [:dbcr2_dvc1m_on_latch, :scout] => :dbcr2_dvc1m_on_latch_scout
  port [:dbcr2_dvc1m_on_latch, :dout] => :dbcr2_dvc1m_on_q

  instance :dbcr2_dvc2m_on_latch, TriRlmregP29
  port :vdd => [:dbcr2_dvc2m_on_latch, :vd]
  port :gnd => [:dbcr2_dvc2m_on_latch, :gd]
  port :clk => [:dbcr2_dvc2m_on_latch, :clk]
  port :rst => [:dbcr2_dvc2m_on_latch, :rst]
  port :tiup => [:dbcr2_dvc2m_on_latch, :act]
  port :func_sl_force => [:dbcr2_dvc2m_on_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr2_dvc2m_on_latch, :thold_b]
  port :d_mode_dc => [:dbcr2_dvc2m_on_latch, :d_mode]
  port :sg_0 => [:dbcr2_dvc2m_on_latch, :sg]
  port :delay_lclkr_dc => [:dbcr2_dvc2m_on_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr2_dvc2m_on_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr2_dvc2m_on_latch, :mpw2_b]
  port :dbcr2_dvc2m_on_latch_scin => [:dbcr2_dvc2m_on_latch, :scin]
  port :dbcr2_dvc2m_on_d => [:dbcr2_dvc2m_on_latch, :din]
  port [:dbcr2_dvc2m_on_latch, :scout] => :dbcr2_dvc2m_on_latch_scout
  port [:dbcr2_dvc2m_on_latch, :dout] => :dbcr2_dvc2m_on_q

  instance :msr_ds_latch, TriRlmregP29
  port :vdd => [:msr_ds_latch, :vd]
  port :gnd => [:msr_ds_latch, :gd]
  port :clk => [:msr_ds_latch, :clk]
  port :rst => [:msr_ds_latch, :rst]
  port :tiup => [:msr_ds_latch, :act]
  port :func_sl_force => [:msr_ds_latch, :force_t]
  port :func_sl_thold_0_b => [:msr_ds_latch, :thold_b]
  port :d_mode_dc => [:msr_ds_latch, :d_mode]
  port :sg_0 => [:msr_ds_latch, :sg]
  port :delay_lclkr_dc => [:msr_ds_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msr_ds_latch, :mpw1_b]
  port :mpw2_dc_b => [:msr_ds_latch, :mpw2_b]
  port :msr_ds_latch_scin => [:msr_ds_latch, :scin]
  port :spr_msr_ds => [:msr_ds_latch, :din]
  port [:msr_ds_latch, :scout] => :msr_ds_latch_scout
  port [:msr_ds_latch, :dout] => :msr_ds_q

  instance :msr_pr_latch, TriRlmregP29
  port :vdd => [:msr_pr_latch, :vd]
  port :gnd => [:msr_pr_latch, :gd]
  port :clk => [:msr_pr_latch, :clk]
  port :rst => [:msr_pr_latch, :rst]
  port :tiup => [:msr_pr_latch, :act]
  port :func_sl_force => [:msr_pr_latch, :force_t]
  port :func_sl_thold_0_b => [:msr_pr_latch, :thold_b]
  port :d_mode_dc => [:msr_pr_latch, :d_mode]
  port :sg_0 => [:msr_pr_latch, :sg]
  port :delay_lclkr_dc => [:msr_pr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msr_pr_latch, :mpw1_b]
  port :mpw2_dc_b => [:msr_pr_latch, :mpw2_b]
  port :msr_pr_latch_scin => [:msr_pr_latch, :scin]
  port :spr_msr_pr => [:msr_pr_latch, :din]
  port [:msr_pr_latch, :scout] => :msr_pr_latch_scout
  port [:msr_pr_latch, :dout] => :msr_pr_q

  instance :msr_gs_latch, TriRlmregP29
  port :vdd => [:msr_gs_latch, :vd]
  port :gnd => [:msr_gs_latch, :gd]
  port :clk => [:msr_gs_latch, :clk]
  port :rst => [:msr_gs_latch, :rst]
  port :tiup => [:msr_gs_latch, :act]
  port :func_sl_force => [:msr_gs_latch, :force_t]
  port :func_sl_thold_0_b => [:msr_gs_latch, :thold_b]
  port :d_mode_dc => [:msr_gs_latch, :d_mode]
  port :sg_0 => [:msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:msr_gs_latch, :mpw2_b]
  port :msr_gs_latch_scin => [:msr_gs_latch, :scin]
  port :spr_msr_gs => [:msr_gs_latch, :din]
  port [:msr_gs_latch, :scout] => :msr_gs_latch_scout
  port [:msr_gs_latch, :dout] => :msr_gs_q

  instance :ex4_data_val_reg, TriRlmlatchP
  port :vdd => [:ex4_data_val_reg, :vd]
  port :gnd => [:ex4_data_val_reg, :gd]
  port :clk => [:ex4_data_val_reg, :clk]
  port :rst => [:ex4_data_val_reg, :rst]
  port :tiup => [:ex4_data_val_reg, :act]
  port :func_sl_force => [:ex4_data_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_data_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_data_val_reg, :d_mode]
  port :sg_0 => [:ex4_data_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_data_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_data_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_data_val_reg, :mpw2_b]
  port :ex4_data_val_reg_scin => [:ex4_data_val_reg, :scin]
  port :ex3_data_val => [:ex4_data_val_reg, :din]
  port [:ex4_data_val_reg, :scout] => :ex4_data_val_reg_scout
  port [:ex4_data_val_reg, :dout] => :ex4_data_val_q

  instance :dvc1_act_reg, TriRlmlatchP
  port :vdd => [:dvc1_act_reg, :vd]
  port :gnd => [:dvc1_act_reg, :gd]
  port :clk => [:dvc1_act_reg, :clk]
  port :rst => [:dvc1_act_reg, :rst]
  port :tiup => [:dvc1_act_reg, :act]
  port :func_sl_force => [:dvc1_act_reg, :force_t]
  port :func_sl_thold_0_b => [:dvc1_act_reg, :thold_b]
  port :d_mode_dc => [:dvc1_act_reg, :d_mode]
  port :sg_0 => [:dvc1_act_reg, :sg]
  port :delay_lclkr_dc => [:dvc1_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dvc1_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:dvc1_act_reg, :mpw2_b]
  port :dvc1_act_reg_scin => [:dvc1_act_reg, :scin]
  port :dvc1_act_d => [:dvc1_act_reg, :din]
  port [:dvc1_act_reg, :scout] => :dvc1_act_reg_scout
  port [:dvc1_act_reg, :dout] => :dvc1_act_q

  instance :dvc2_act_reg, TriRlmlatchP
  port :vdd => [:dvc2_act_reg, :vd]
  port :gnd => [:dvc2_act_reg, :gd]
  port :clk => [:dvc2_act_reg, :clk]
  port :rst => [:dvc2_act_reg, :rst]
  port :tiup => [:dvc2_act_reg, :act]
  port :func_sl_force => [:dvc2_act_reg, :force_t]
  port :func_sl_thold_0_b => [:dvc2_act_reg, :thold_b]
  port :d_mode_dc => [:dvc2_act_reg, :d_mode]
  port :sg_0 => [:dvc2_act_reg, :sg]
  port :delay_lclkr_dc => [:dvc2_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dvc2_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:dvc2_act_reg, :mpw2_b]
  port :dvc2_act_reg_scin => [:dvc2_act_reg, :scin]
  port :dvc2_act_d => [:dvc2_act_reg, :din]
  port [:dvc2_act_reg, :scout] => :dvc2_act_reg_scout
  port [:dvc2_act_reg, :dout] => :dvc2_act_q

  instance :xudbg0_inprog_reg, TriRlmlatchP
  port :vdd => [:xudbg0_inprog_reg, :vd]
  port :gnd => [:xudbg0_inprog_reg, :gd]
  port :clk => [:xudbg0_inprog_reg, :clk]
  port :rst => [:xudbg0_inprog_reg, :rst]
  port :tiup => [:xudbg0_inprog_reg, :act]
  port :func_sl_force => [:xudbg0_inprog_reg, :force_t]
  port :func_sl_thold_0_b => [:xudbg0_inprog_reg, :thold_b]
  port :d_mode_dc => [:xudbg0_inprog_reg, :d_mode]
  port :sg_0 => [:xudbg0_inprog_reg, :sg]
  port :delay_lclkr_dc => [:xudbg0_inprog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg0_inprog_reg, :mpw1_b]
  port :mpw2_dc_b => [:xudbg0_inprog_reg, :mpw2_b]
  port :xudbg0_inprog_reg_scin => [:xudbg0_inprog_reg, :scin]
  port :xudbg0_inprog_d => [:xudbg0_inprog_reg, :din]
  port [:xudbg0_inprog_reg, :scout] => :xudbg0_inprog_reg_scout
  port [:xudbg0_inprog_reg, :dout] => :xudbg0_inprog_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 64)
    exx_act_d <= cat(exx_act_2_2, exx_act_1_1)
    ex1_val <= (ex1_valid & (~flush))
    ex2_val <= (ex2_val_q & (~flush))
    ex3_val <= (ex3_val_q & (~flush))
    sspr_is_mtspr <= (~slowspr_rw_in)
    sspr_instr <= cat(slowspr_addr_in[4..0], slowspr_addr_in[9..5])
    sspr_spr_we <= slowspr_val_in
    sspr_spr_wd <= slowspr_data_in
    dac1_act <= sspr_dac1_we
    dac1_d <= sspr_dac1_di
    dac2_act <= sspr_dac2_we
    dac2_d <= sspr_dac2_di
    dac3_act <= sspr_dac3_we
    dac3_d <= sspr_dac3_di
    dac4_act <= sspr_dac4_we
    dac4_d <= sspr_dac4_di
    dvc1_act <= sspr_dvc1_we
    dvc1_act_d <= sspr_dvc1_we
    dvc1_d <= sspr_dvc1_di
    dvc2_act <= sspr_dvc2_we
    dvc2_act_d <= sspr_dvc2_we
    dvc2_d <= sspr_dvc2_di
    lsucr0_act <= sspr_lsucr0_we
    lsucr0_d <= sspr_lsucr0_di
    pesr_act <= sspr_pesr_we
    pesr_d <= sspr_pesr_di
    xucr2_act <= sspr_xucr2_we
    xucr2_d <= sspr_xucr2_di
    xudbg0_act <= (sspr_xudbg0_we & (~xudbg0_inprog_q))
    xudbg0_d <= sspr_xudbg0_di
    xudbg0_done_sel <= cat((sspr_xudbg0_we & (~xudbg0_inprog_q)), spr_xudbg0_done)
    xudbg0_done_d <= case_expr(xudbg0_done_sel, {
      0 => xudbg0_done_q,
      2 => sspr_spr_wd[0]
    }, default: spr_xudbg0_done, width: 1)
    spr_xudbg0_exec <= ((sspr_xudbg0_we & sspr_spr_wd[1]) & (~xudbg0_inprog_q))
    xudbg0_inprog_d <= ((sspr_xudbg0_we & sspr_spr_wd[1]) | (xudbg0_inprog_q & (~spr_xudbg0_done)))
    xudbg1_act <= tiup
    xudbg2_act <= tiup
    lesr1_act <= sspr_lesr1_we
    lesr1_d <= sspr_lesr1_di
    lesr2_act <= sspr_lesr2_we
    lesr2_d <= sspr_lesr2_di
    ex3_dac12m_d <= reduce_or((tspr_cspr_dbcr2_dac12m & ex2_val_q)).replicate(8)
    ex3_dac34m_d <= reduce_or((tspr_cspr_dbcr3_dac34m & ex2_val_q)).replicate(8)
    ex3_dac2_mask <= (dac2_q | (~ex3_dac12m_q).replicate(8))
    ex3_dac4_mask <= (dac4_q | (~ex3_dac34m_q).replicate(8))
    ex3_dac1_cmpr <= reduce_and(((~(ex3_eff_addr ^ dac1_q)) | (~ex3_dac2_mask)))
    ex3_dac2_cmpr <= reduce_and((~(ex3_eff_addr ^ dac2_q)))
    ex3_dac3_cmpr <= reduce_and(((~(ex3_eff_addr ^ dac3_q)) | (~ex3_dac4_mask)))
    ex3_dac4_cmpr <= reduce_and((~(ex3_eff_addr ^ dac4_q)))
    ex3_dac1_cmpr_sel <= ex3_dac1_cmpr
    ex3_dac2_cmpr_sel <= mux((ex3_dac12m_q[7] == lit(0, width: 1)), ex3_dac2_cmpr, ex3_dac1_cmpr)
    ex3_dac3_cmpr_sel <= ex3_dac3_cmpr
    ex3_dac4_cmpr_sel <= mux((ex3_dac34m_q[7] == lit(0, width: 1)), ex3_dac4_cmpr, ex3_dac3_cmpr)
    dbcr0_dac1_int <= dbcr0_dac1_q
    dbcr0_dac2_int <= dbcr0_dac2_q
    dbcr0_dac3_int <= dbcr0_dac3_q
    dbcr0_dac4_int <= dbcr0_dac4_q
    tspr_cspr_dbcr2_dvc1be_int <= tspr_cspr_dbcr2_dvc1be
    tspr_cspr_dbcr2_dvc2be_int <= tspr_cspr_dbcr2_dvc2be
    tspr_cspr_dbcr2_dvc1m_int <= tspr_cspr_dbcr2_dvc1m
    tspr_cspr_dbcr2_dvc2m_int <= tspr_cspr_dbcr2_dvc2m
    dbcr2_dvc1m_on_d <= (reduce_or(tspr_cspr_dbcr2_dvc1m_int) & reduce_or(tspr_cspr_dbcr2_dvc1be_int))
    dbcr2_dvc2m_on_d <= (reduce_or(tspr_cspr_dbcr2_dvc2m_int) & reduce_or(tspr_cspr_dbcr2_dvc2be_int))
    ex3_dac1r_cmpr <= (ex3_dac1r_en & ex3_dac1_cmpr_sel.replicate(1))
    ex3_dac2r_cmpr <= (ex3_dac2r_en & ex3_dac2_cmpr_sel.replicate(1))
    ex3_dac3r_cmpr <= (ex3_dac3r_en & ex3_dac3_cmpr_sel.replicate(1))
    ex3_dac4r_cmpr <= (ex3_dac4r_en & ex3_dac4_cmpr_sel.replicate(1))
    ex3_dac1w_cmpr <= (ex3_dac1w_en & ex3_dac1_cmpr_sel.replicate(1))
    ex3_dac2w_cmpr <= (ex3_dac2w_en & ex3_dac2_cmpr_sel.replicate(1))
    ex3_dac3w_cmpr <= (ex3_dac3w_en & ex3_dac3_cmpr_sel.replicate(1))
    ex3_dac4w_cmpr <= (ex3_dac4w_en & ex3_dac4_cmpr_sel.replicate(1))
    spr_dcc_ex4_dvc1_en <= ((reduce_or((ex4_val_q & dbcr2_dvc1m_on_q)) & ex4_dacrw_cmpr_q[3]) & ex4_data_val_q)
    spr_dcc_ex4_dvc2_en <= ((reduce_or((ex4_val_q & dbcr2_dvc2m_on_q)) & ex4_dacrw_cmpr_q[2]) & ex4_data_val_q)
    spr_dcc_ex4_dacrw1_cmpr <= (reduce_or((ex4_val_q & (~dbcr2_dvc1m_on_q))) & ex4_dacrw_cmpr_q[3])
    spr_dcc_ex4_dacrw2_cmpr <= (reduce_or((ex4_val_q & (~dbcr2_dvc2m_on_q))) & ex4_dacrw_cmpr_q[2])
    spr_dcc_ex4_dacrw3_cmpr <= (reduce_or(ex4_val_q) & ex4_dacrw_cmpr_q[1])
    spr_dcc_ex4_dacrw4_cmpr <= (reduce_or(ex4_val_q) & ex4_dacrw_cmpr_q[0])
    spr_pesr <= pesr_q
    _cspr_rt_1 = (((dac1_do[63..0] & sspr_dac1_re.replicate(64)) | (dac2_do[63..0] & sspr_dac2_re.replicate(64))) | (dac3_do[63..0] & sspr_dac3_re.replicate(64)))
    _cspr_rt_2 = ((_cspr_rt_1 | (dac4_do[63..0] & sspr_dac4_re.replicate(64))) | (dvc1_do[63..0] & sspr_dvc1_re.replicate(64)))
    _cspr_rt_3 = ((_cspr_rt_2 | (dvc2_do[63..0] & sspr_dvc2_re.replicate(64))) | (lesr1_do[63..0] & sspr_lesr1_re.replicate(64)))
    _cspr_rt_4 = ((_cspr_rt_3 | (lesr2_do[63..0] & sspr_lesr2_re.replicate(64))) | (lsucr0_do[63..0] & sspr_lsucr0_re.replicate(64)))
    _cspr_rt_5 = ((_cspr_rt_4 | (pesr_do[63..0] & sspr_pesr_re.replicate(64))) | (xucr2_do[63..0] & sspr_xucr2_re.replicate(64)))
    _cspr_rt_6 = ((_cspr_rt_5 | (xudbg0_do[63..0] & sspr_xudbg0_re.replicate(64))) | (xudbg1_do[63..0] & sspr_xudbg1_re.replicate(64)))
    cspr_rt <= (_cspr_rt_6 | (xudbg2_do[63..0] & sspr_xudbg2_re.replicate(64)))
    sspr_dac1_rdec <= (sspr_instr == lit(0x389, width: 10))
    sspr_dac2_rdec <= (sspr_instr == lit(0x3a9, width: 10))
    sspr_dac3_rdec <= (sspr_instr == lit(0x23a, width: 10))
    sspr_dac4_rdec <= (sspr_instr == lit(0x25a, width: 10))
    sspr_dvc1_rdec <= (sspr_instr == lit(0x3c9, width: 10))
    sspr_dvc2_rdec <= (sspr_instr == lit(0x3e9, width: 10))
    sspr_lesr1_rdec <= (sspr_instr == lit(0x31c, width: 10))
    sspr_lesr2_rdec <= (sspr_instr == lit(0x33c, width: 10))
    sspr_lsucr0_rdec <= (sspr_instr == lit(0x279, width: 10))
    sspr_pesr_rdec <= (sspr_instr == lit(0x3bb, width: 10))
    sspr_xucr2_rdec <= (sspr_instr == lit(0x31f, width: 10))
    sspr_xudbg0_rdec <= (sspr_instr == lit(0x2bb, width: 10))
    sspr_xudbg1_rdec <= (sspr_instr == lit(0x2db, width: 10))
    sspr_xudbg2_rdec <= (sspr_instr == lit(0x2fb, width: 10))
    sspr_dac1_re <= sspr_dac1_rdec
    sspr_dac2_re <= sspr_dac2_rdec
    sspr_dac3_re <= sspr_dac3_rdec
    sspr_dac4_re <= sspr_dac4_rdec
    sspr_dvc1_re <= sspr_dvc1_rdec
    sspr_dvc2_re <= sspr_dvc2_rdec
    sspr_lesr1_re <= sspr_lesr1_rdec
    sspr_lesr2_re <= sspr_lesr2_rdec
    sspr_lsucr0_re <= sspr_lsucr0_rdec
    sspr_pesr_re <= sspr_pesr_rdec
    sspr_xucr2_re <= sspr_xucr2_rdec
    sspr_xudbg0_re <= sspr_xudbg0_rdec
    sspr_xudbg1_re <= sspr_xudbg1_rdec
    sspr_xudbg2_re <= sspr_xudbg2_rdec
    sspr_dac1_wdec <= sspr_dac1_rdec
    sspr_dac2_wdec <= sspr_dac2_rdec
    sspr_dac3_wdec <= sspr_dac3_rdec
    sspr_dac4_wdec <= sspr_dac4_rdec
    sspr_dvc1_wdec <= sspr_dvc1_rdec
    sspr_dvc2_wdec <= sspr_dvc2_rdec
    sspr_lesr1_wdec <= sspr_lesr1_rdec
    sspr_lesr2_wdec <= sspr_lesr2_rdec
    sspr_lsucr0_wdec <= sspr_lsucr0_rdec
    sspr_pesr_wdec <= sspr_pesr_rdec
    sspr_xucr2_wdec <= sspr_xucr2_rdec
    sspr_xudbg0_wdec <= sspr_xudbg0_rdec
    sspr_dac1_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dac1_wdec)
    sspr_dac2_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dac2_wdec)
    sspr_dac3_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dac3_wdec)
    sspr_dac4_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dac4_wdec)
    sspr_dvc1_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dvc1_wdec)
    sspr_dvc2_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dvc2_wdec)
    sspr_lesr1_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_lesr1_wdec)
    sspr_lesr2_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_lesr2_wdec)
    sspr_lsucr0_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_lsucr0_wdec)
    sspr_pesr_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_pesr_wdec)
    sspr_xucr2_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_xucr2_wdec)
    sspr_xudbg0_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_xudbg0_wdec)
    _cspr_done_7 = (((((sspr_dac1_rdec | sspr_dac2_rdec) | sspr_dac3_rdec) | sspr_dac4_rdec) | sspr_dvc1_rdec) | sspr_dvc2_rdec)
    _cspr_done_8 = (((((_cspr_done_7 | sspr_lesr1_rdec) | sspr_lesr2_rdec) | sspr_lsucr0_rdec) | sspr_pesr_rdec) | sspr_xucr2_rdec)
    cspr_done <= (slowspr_val_in & (((_cspr_done_8 | sspr_xudbg0_rdec) | sspr_xudbg1_rdec) | sspr_xudbg2_rdec))
    cspr_tspr_msr_pr <= msr_pr_q
    cspr_tspr_msr_gs <= msr_gs_q
    spr_dvc1 <= dvc1_q
    spr_dvc2 <= dvc2_q
    spr_lesr1_muxseleb0 <= lesr1_q[23..18]
    spr_lesr1_muxseleb1 <= lesr1_q[17..12]
    spr_lesr1_muxseleb2 <= lesr1_q[11..6]
    spr_lesr1_muxseleb3 <= lesr1_q[5..0]
    spr_lesr2_muxseleb4 <= lesr2_q[23..18]
    spr_lesr2_muxseleb5 <= lesr2_q[17..12]
    spr_lesr2_muxseleb6 <= lesr2_q[11..6]
    spr_lesr2_muxseleb7 <= lesr2_q[5..0]
    spr_lsucr0_lca <= lsucr0_q[10..8]
    spr_lsucr0_sca <= lsucr0_q[7..5]
    spr_lsucr0_lge <= lsucr0_q[4]
    spr_lsucr0_b2b <= lsucr0_q[3]
    spr_lsucr0_dfwd <= lsucr0_q[2]
    spr_lsucr0_clchk <= lsucr0_q[1]
    spr_lsucr0_ford <= lsucr0_q[0]
    spr_xucr2_rmt3 <= xucr2_q[31..24]
    spr_xucr2_rmt2 <= xucr2_q[23..16]
    spr_xucr2_rmt1 <= xucr2_q[15..8]
    spr_xucr2_rmt0 <= xucr2_q[7..0]
    spr_xudbg0_way <= xudbg0_q[8..6]
    spr_xudbg0_row <= xudbg0_q[5..0]
    sspr_dac1_di <= sspr_spr_wd
    dac1_do <= cat(tidn[63], dac1_q)
    sspr_dac2_di <= sspr_spr_wd
    dac2_do <= cat(tidn[63], dac2_q)
    sspr_dac3_di <= sspr_spr_wd
    dac3_do <= cat(tidn[63], dac3_q)
    sspr_dac4_di <= sspr_spr_wd
    dac4_do <= cat(tidn[63], dac4_q)
    sspr_dvc1_di <= sspr_spr_wd
    dvc1_do <= cat(tidn[63], dvc1_q)
    sspr_dvc2_di <= sspr_spr_wd
    dvc2_do <= cat(tidn[63], dvc2_q)
    sspr_lesr1_di <= cat(sspr_spr_wd[31..26], sspr_spr_wd[25..20], sspr_spr_wd[19..14], sspr_spr_wd[13..8])
    lesr1_do <= cat(
      tidn[63], tidn[63..32], lesr1_q[23..18], lesr1_q[17..12], lesr1_q[11..6], lesr1_q[5..0],
      tidn[7..0]
    )
    sspr_lesr2_di <= cat(sspr_spr_wd[31..26], sspr_spr_wd[25..20], sspr_spr_wd[19..14], sspr_spr_wd[13..8])
    lesr2_do <= cat(
      tidn[63], tidn[63..32], lesr2_q[23..18], lesr2_q[17..12], lesr2_q[11..6], lesr2_q[5..0],
      tidn[7..0]
    )
    sspr_lsucr0_di <= cat(
      sspr_spr_wd[14..12], sspr_spr_wd[10..8], sspr_spr_wd[4], sspr_spr_wd[3], sspr_spr_wd[2],
      sspr_spr_wd[1], sspr_spr_wd[0]
    )
    lsucr0_do <= cat(
      tidn[63], tidn[63..32], tidn[31..15], lsucr0_q[10..8], tidn[11], lsucr0_q[7..5], tidn[7..5],
      lsucr0_q[4], lsucr0_q[3], lsucr0_q[2], lsucr0_q[1], lsucr0_q[0]
    )
    sspr_pesr_di <= cat(
      sspr_spr_wd[31..28], sspr_spr_wd[27..24], sspr_spr_wd[23..20], sspr_spr_wd[19..16],
      sspr_spr_wd[15..12], sspr_spr_wd[11..8], sspr_spr_wd[7..4], sspr_spr_wd[3..0]
    )
    pesr_do <= cat(
      tidn[63], tidn[63..32], pesr_q[31..28], pesr_q[27..24], pesr_q[23..20], pesr_q[19..16],
      pesr_q[15..12], pesr_q[11..8], pesr_q[7..4], pesr_q[3..0]
    )
    sspr_xucr2_di <= cat(sspr_spr_wd[31..24], sspr_spr_wd[23..16], sspr_spr_wd[15..8], sspr_spr_wd[7..0])
    xucr2_do <= cat(tidn[63], tidn[63..32], xucr2_q[31..24], xucr2_q[23..16], xucr2_q[15..8], xucr2_q[7..0])
    sspr_xudbg0_di <= cat(sspr_spr_wd[14..12], sspr_spr_wd[11..6])
    xudbg0_do <= cat(
      tidn[63], tidn[63..32], tidn[31..15], xudbg0_q[8..6], xudbg0_q[5..0], tidn[5..2],
      lit(0, width: 1), xudbg0_done_q
    )
    xudbg1_do <= cat(
      tidn[63], tidn[63..32], tidn[31..19], spr_xudbg1_watch, spr_xudbg1_lru, spr_xudbg1_parity,
      tidn[3..2], spr_xudbg1_lock, spr_xudbg1_valid
    )
    xudbg2_do <= cat(tidn[63], tidn[63..32], tidn[31], spr_xudbg2_tag)
    _unused_do_bits_9 = cat(
      dac1_do[64], dac2_do[64], dac3_do[64], dac4_do[64], dvc1_do[64], dvc2_do[64], lesr1_do[64],
      lesr2_do[64], lsucr0_do[64], pesr_do[64], xucr2_do[64], xudbg0_do[64], xudbg1_do[64],
      xudbg2_do[64]
    )
    unused_do_bits <= reduce_or(_unused_do_bits_9)
    _siv_10 = cat(
      dac1_latch_gen_dac1_latch_scout[62..0], dac2_latch_gen_dac2_latch_scout, dac3_latch_scout,
      dac4_latch_scout, dvc1_latch_gen_dvc1_latch_scout, dvc2_latch_gen_dvc2_latch_scout,
      lesr1_latch_scout, lesr2_latch_scout, pesr_latch_scout, xucr2_latch_scout, xudbg0_latch_scout,
      exx_act_latch_scout, ex3_dac12m_latch_scout, ex3_dac34m_latch_scout,
      ex3_is_any_load_dac_latch_scout, ex3_is_any_store_dac_latch_scout, ex4_dacrw_cmpr_latch_scout,
      ex2_val_latch_scout, ex3_val_latch_scout, ex4_val_latch_scout,
      dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout, dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout,
      dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout, dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout,
      dbcr2_dvc1m_on_latch_scout, dbcr2_dvc2m_on_latch_scout, msr_ds_latch_scout, msr_pr_latch_scout,
      msr_gs_latch_scout, ex4_data_val_reg_scout, dvc1_act_reg_scout, dvc2_act_reg_scout,
      xudbg0_inprog_reg_scout, xudbg0_done_reg_scout
    )
    siv <= cat(_siv_10, scan_in)
    scan_out <= dac1_latch_gen_dac1_latch_scout[63]
    siv_ccfg <= cat(sov_ccfg[9..0], ccfg_scan_in)
    ccfg_scan_out <= sov_ccfg[10]
    dac1_latch_gen_dac1_latch_scin <= cat(dac1_latch_gen_dac1_latch_scout[62..0], dac2_latch_gen_dac2_latch_scout[63])
    dac2_latch_gen_dac2_latch_scin <= cat(dac2_latch_gen_dac2_latch_scout[62..0], dac3_latch_scout[63])
    dac3_latch_scin <= cat(dac3_latch_scout[62..0], dac4_latch_scout[63])
    dac4_latch_scin <= cat(dac4_latch_scout[62..0], dvc1_latch_gen_dvc1_latch_scout[63])
    dvc1_latch_gen_dvc1_latch_scin <= cat(dvc1_latch_gen_dvc1_latch_scout[62..0], dvc2_latch_gen_dvc2_latch_scout[63])
    dvc2_latch_gen_dvc2_latch_scin <= cat(dvc2_latch_gen_dvc2_latch_scout[62..0], lesr1_latch_scout[23])
    lesr1_latch_scin <= cat(lesr1_latch_scout[22..0], lesr2_latch_scout[23])
    lesr2_latch_scin <= cat(lesr2_latch_scout[22..0], pesr_latch_scout[31])
    sov_ccfg <= lsucr0_latch_scout
    pesr_latch_scin <= cat(pesr_latch_scout[30..0], xucr2_latch_scout[31])
    xucr2_latch_scin <= cat(xucr2_latch_scout[30..0], xudbg0_latch_scout[8])
    xudbg0_latch_scin <= cat(xudbg0_latch_scout[7..0], exx_act_latch_scout[1])
    xudbg0_done_reg_scin <= scan_in
    exx_act_latch_scin <= cat(exx_act_latch_scout[0], ex3_dac12m_latch_scout[7])
    ex3_dac12m_latch_act <= exx_act_1_1
    ex3_dac12m_latch_scin <= cat(ex3_dac12m_latch_scout[6..0], ex3_dac34m_latch_scout[7])
    ex3_dac34m_latch_act <= exx_act_1_1
    ex3_dac34m_latch_scin <= cat(ex3_dac34m_latch_scout[6..0], ex3_is_any_load_dac_latch_scout)
    ex3_is_any_load_dac_latch_act <= exx_act_1_1
    ex3_is_any_load_dac_latch_scin <= ex3_is_any_store_dac_latch_scout
    ex3_is_any_store_dac_latch_act <= exx_act_1_1
    ex3_is_any_store_dac_latch_scin <= ex4_dacrw_cmpr_latch_scout[3]
    ex4_dacrw_cmpr_latch_act <= exx_act_0_0
    ex4_dacrw_cmpr_latch_scin <= cat(ex4_dacrw_cmpr_latch_scout[2..0], ex2_val_latch_scout)
    ex2_val_latch_scin <= ex3_val_latch_scout
    ex3_val_latch_scin <= ex4_val_latch_scout
    ex4_val_latch_scin <= dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout[1]
    dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scin <= cat(
      dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout[0],
      dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout[1]
    )
    dbcr0_dac1_q <= dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_dout
    dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scin <= cat(
      dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout[0],
      dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout[1]
    )
    dbcr0_dac2_q <= dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_dout
    dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scin <= cat(
      dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout[0],
      dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout[1]
    )
    dbcr0_dac3_q <= dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_dout
    dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scin <= cat(dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout[0], dbcr2_dvc1m_on_latch_scout)
    dbcr0_dac4_q <= dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_dout
    dbcr2_dvc1m_on_latch_scin <= dbcr2_dvc2m_on_latch_scout
    dbcr2_dvc2m_on_latch_scin <= msr_ds_latch_scout
    msr_ds_latch_scin <= msr_pr_latch_scout
    msr_pr_latch_scin <= msr_gs_latch_scout
    msr_gs_latch_scin <= ex4_data_val_reg_scout
    ex4_data_val_reg_scin <= dvc1_act_reg_scout
    dvc1_act_reg_scin <= dvc2_act_reg_scout
    dvc2_act_reg_scin <= xudbg0_inprog_reg_scout
    xudbg0_inprog_reg_scin <= xudbg0_done_reg_scout
    exx_act_0_0 <= exx_act_q[0]
    exx_act_1_1 <= exx_act_q[1]
    exx_act_2_2 <= reduce_or(ex1_valid)
    exx_act <= cat(exx_act_2_2, exx_act_1_1, exx_act_0_0)
    ex4_dacrw_cmpr_d_0_0 <= reduce_or(cat(ex3_dac4r_cmpr, ex3_dac4w_cmpr))
    ex4_dacrw_cmpr_d_1_1 <= reduce_or(cat(ex3_dac3r_cmpr, ex3_dac3w_cmpr))
    ex4_dacrw_cmpr_d_2_2 <= reduce_or(cat(ex3_dac2r_cmpr, ex3_dac2w_cmpr))
    ex4_dacrw_cmpr_d_3_3 <= reduce_or(cat(ex3_dac1r_cmpr, ex3_dac1w_cmpr))
    ex4_dacrw_cmpr_d <= cat(ex4_dacrw_cmpr_d_3_3, ex4_dacrw_cmpr_d_2_2, ex4_dacrw_cmpr_d_1_1, ex4_dacrw_cmpr_d_0_0)
    sov <= cat(
      dac1_latch_gen_dac1_latch_scout, dac2_latch_gen_dac2_latch_scout, dac3_latch_scout,
      dac4_latch_scout, dvc1_latch_gen_dvc1_latch_scout, dvc2_latch_gen_dvc2_latch_scout,
      lesr1_latch_scout, lesr2_latch_scout, pesr_latch_scout, xucr2_latch_scout, xudbg0_latch_scout,
      exx_act_latch_scout, ex3_dac12m_latch_scout, ex3_dac34m_latch_scout,
      ex3_is_any_load_dac_latch_scout, ex3_is_any_store_dac_latch_scout, ex4_dacrw_cmpr_latch_scout,
      ex2_val_latch_scout, ex3_val_latch_scout, ex4_val_latch_scout,
      dbcr0_dac1_dbcr0_dac1_0_dbcr0_dac1_latch_scout, dbcr0_dac2_dbcr0_dac2_0_dbcr0_dac2_latch_scout,
      dbcr0_dac3_dbcr0_dac3_0_dbcr0_dac3_latch_scout, dbcr0_dac4_dbcr0_dac4_0_dbcr0_dac4_latch_scout,
      dbcr2_dvc1m_on_latch_scout, dbcr2_dvc2m_on_latch_scout, msr_ds_latch_scout, msr_pr_latch_scout,
      msr_gs_latch_scout, ex4_data_val_reg_scout, dvc1_act_reg_scout, dvc2_act_reg_scout,
      xudbg0_inprog_reg_scout, xudbg0_done_reg_scout
    )
  end
end

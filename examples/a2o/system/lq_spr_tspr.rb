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

# dev/verilog/work/lq_spr_tspr.v:33 (fixed configuration)
class LqSprTspr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_spr_tspr"
  end

  input :clk
  input :rst
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :slowspr_val_in
  input :slowspr_rw_in
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  output :tspr_done
  output :tspr_rt, width: 64
  input :cspr_tspr_msr_pr
  input :cspr_tspr_msr_gs
  output :tspr_cspr_dbcr2_dac1us, width: 2
  output :tspr_cspr_dbcr2_dac1er, width: 2
  output :tspr_cspr_dbcr2_dac2us, width: 2
  output :tspr_cspr_dbcr2_dac2er, width: 2
  output :tspr_cspr_dbcr3_dac3us, width: 2
  output :tspr_cspr_dbcr3_dac3er, width: 2
  output :tspr_cspr_dbcr3_dac4us, width: 2
  output :tspr_cspr_dbcr3_dac4er, width: 2
  output :tspr_cspr_dbcr2_dac12m
  output :tspr_cspr_dbcr3_dac34m
  output :tspr_cspr_dbcr2_dvc1m, width: 2
  output :tspr_cspr_dbcr2_dvc2m, width: 2
  output :tspr_cspr_dbcr2_dvc1be, width: 8
  output :tspr_cspr_dbcr2_dvc2be, width: 8
  output :spr_epsc_wr
  output :spr_eplc_wr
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

  wire :eplc_we_d
  wire :eplc_we_q
  wire :epsc_we_d
  wire :epsc_we_q
  wire :acop_d, width: 32
  wire :acop_q, width: 32
  wire :dbcr2_d, width: 29
  wire :dbcr2_q, width: 29
  wire :dbcr3_d, width: 10
  wire :dbcr3_q, width: 10
  wire :dscr_d, width: 6
  wire :dscr_q, width: 6
  wire :eplc_d, width: 25
  wire :eplc_q, width: 25
  wire :epsc_d, width: 25
  wire :epsc_q, width: 25
  wire :hacop_d, width: 32
  wire :hacop_q, width: 32
  wire :siv, width: 161
  wire :sov, width: 161
  wire :tiup
  wire :tidn, width: 64
  wire :sspr_spr_we
  wire :sspr_instr, width: 10
  wire :sspr_is_mtspr
  wire :sspr_spr_wd, width: 64
  wire :hyp_state
  wire :spr_dbcr2_dac1us, width: 2
  wire :spr_dbcr2_dac1er, width: 2
  wire :spr_dbcr2_dac2us, width: 2
  wire :spr_dbcr2_dac2er, width: 2
  wire :spr_dbcr2_dac12m
  wire :spr_dbcr2_dvc1m, width: 2
  wire :spr_dbcr2_dvc2m, width: 2
  wire :spr_dbcr2_dvc1be, width: 8
  wire :spr_dbcr2_dvc2be, width: 8
  wire :spr_dbcr3_dac3us, width: 2
  wire :spr_dbcr3_dac3er, width: 2
  wire :spr_dbcr3_dac4us, width: 2
  wire :spr_dbcr3_dac4er, width: 2
  wire :spr_dbcr3_dac34m
  wire :sspr_acop_di, width: 32
  wire :sspr_dbcr2_di, width: 29
  wire :sspr_dbcr3_di, width: 10
  wire :sspr_dscr_di, width: 6
  wire :sspr_eplc_di, width: 25
  wire :sspr_epsc_di, width: 25
  wire :sspr_hacop_di, width: 32
  wire :sspr_acop_rdec
  wire :sspr_dbcr2_rdec
  wire :sspr_dbcr3_rdec
  wire :sspr_dscr_rdec
  wire :sspr_eplc_rdec
  wire :sspr_epsc_rdec
  wire :sspr_hacop_rdec
  wire :sspr_acop_re
  wire :sspr_dbcr2_re
  wire :sspr_dbcr3_re
  wire :sspr_dscr_re
  wire :sspr_eplc_re
  wire :sspr_epsc_re
  wire :sspr_hacop_re
  wire :sspr_acop_wdec
  wire :sspr_dbcr2_wdec
  wire :sspr_dbcr3_wdec
  wire :sspr_dscr_wdec
  wire :sspr_eplc_wdec
  wire :sspr_epsc_wdec
  wire :sspr_hacop_wdec
  wire :sspr_acop_we
  wire :sspr_dbcr2_we
  wire :sspr_dbcr3_we
  wire :sspr_dscr_we
  wire :sspr_eplc_we
  wire :sspr_epsc_we
  wire :sspr_hacop_we
  wire :acop_act
  wire :dbcr2_act
  wire :dbcr3_act
  wire :dscr_act
  wire :eplc_act
  wire :epsc_act
  wire :hacop_act
  wire :acop_do, width: 65
  wire :dbcr2_do, width: 65
  wire :dbcr3_do, width: 65
  wire :dscr_do, width: 65
  wire :eplc_do, width: 65
  wire :epsc_do, width: 65
  wire :hacop_do, width: 65
  wire :unused_do_bits
  wire :acop_latch_gen_acop_latch_scin, width: 32
  wire :acop_latch_gen_acop_latch_scout, width: 32
  wire :dbcr2_latch_gen_dbcr2_latch_scin, width: 29
  wire :dbcr2_latch_gen_dbcr2_latch_scout, width: 29
  wire :dbcr3_latch_scin, width: 10
  wire :dbcr3_latch_scout, width: 10
  wire :dscr_latch_scin, width: 6
  wire :dscr_latch_scout, width: 6
  wire :eplc_latch_gen_eplc_latch_scin, width: 25
  wire :eplc_latch_gen_eplc_latch_scout, width: 25
  wire :epsc_latch_gen_epsc_latch_scin, width: 25
  wire :epsc_latch_gen_epsc_latch_scout, width: 25
  wire :hacop_latch_gen_hacop_latch_scin, width: 32
  wire :hacop_latch_gen_hacop_latch_scout, width: 32
  wire :eplc_we_reg_scin
  wire :eplc_we_reg_scout
  wire :epsc_we_reg_scin
  wire :epsc_we_reg_scout
  wire :eplc_d_13_0, width: 14
  wire :eplc_d_22_14, width: 9
  wire :eplc_d_24_23, width: 2
  wire :epsc_d_13_0, width: 14
  wire :epsc_d_22_14, width: 9
  wire :epsc_d_24_23, width: 2

  instance :acop_latch_gen_acop_latch, TriSerRlmregP115
  port :vdd => [:acop_latch_gen_acop_latch, :vd]
  port :gnd => [:acop_latch_gen_acop_latch, :gd]
  port :clk => [:acop_latch_gen_acop_latch, :clk]
  port :rst => [:acop_latch_gen_acop_latch, :rst]
  port :acop_act => [:acop_latch_gen_acop_latch, :act]
  port :func_sl_force => [:acop_latch_gen_acop_latch, :force_t]
  port :func_sl_thold_0_b => [:acop_latch_gen_acop_latch, :thold_b]
  port :d_mode_dc => [:acop_latch_gen_acop_latch, :d_mode]
  port :sg_0 => [:acop_latch_gen_acop_latch, :sg]
  port :delay_lclkr_dc => [:acop_latch_gen_acop_latch, :delay_lclkr]
  port :mpw1_dc_b => [:acop_latch_gen_acop_latch, :mpw1_b]
  port :mpw2_dc_b => [:acop_latch_gen_acop_latch, :mpw2_b]
  port :acop_latch_gen_acop_latch_scin => [:acop_latch_gen_acop_latch, :scin]
  port :acop_d => [:acop_latch_gen_acop_latch, :din]
  port [:acop_latch_gen_acop_latch, :scout] => :acop_latch_gen_acop_latch_scout
  port [:acop_latch_gen_acop_latch, :dout] => :acop_q

  instance :dbcr2_latch_gen_dbcr2_latch, TriSerRlmregP111
  port :vdd => [:dbcr2_latch_gen_dbcr2_latch, :vd]
  port :gnd => [:dbcr2_latch_gen_dbcr2_latch, :gd]
  port :clk => [:dbcr2_latch_gen_dbcr2_latch, :clk]
  port :rst => [:dbcr2_latch_gen_dbcr2_latch, :rst]
  port :dbcr2_act => [:dbcr2_latch_gen_dbcr2_latch, :act]
  port :func_sl_force => [:dbcr2_latch_gen_dbcr2_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr2_latch_gen_dbcr2_latch, :thold_b]
  port :d_mode_dc => [:dbcr2_latch_gen_dbcr2_latch, :d_mode]
  port :sg_0 => [:dbcr2_latch_gen_dbcr2_latch, :sg]
  port :delay_lclkr_dc => [:dbcr2_latch_gen_dbcr2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr2_latch_gen_dbcr2_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr2_latch_gen_dbcr2_latch, :mpw2_b]
  port :dbcr2_latch_gen_dbcr2_latch_scin => [:dbcr2_latch_gen_dbcr2_latch, :scin]
  port :dbcr2_d => [:dbcr2_latch_gen_dbcr2_latch, :din]
  port [:dbcr2_latch_gen_dbcr2_latch, :scout] => :dbcr2_latch_gen_dbcr2_latch_scout
  port [:dbcr2_latch_gen_dbcr2_latch, :dout] => :dbcr2_q

  instance :dbcr3_latch, TriSerRlmregP187
  port :vdd => [:dbcr3_latch, :vd]
  port :gnd => [:dbcr3_latch, :gd]
  port :clk => [:dbcr3_latch, :clk]
  port :rst => [:dbcr3_latch, :rst]
  port :dbcr3_act => [:dbcr3_latch, :act]
  port :func_sl_force => [:dbcr3_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr3_latch, :thold_b]
  port :d_mode_dc => [:dbcr3_latch, :d_mode]
  port :sg_0 => [:dbcr3_latch, :sg]
  port :delay_lclkr_dc => [:dbcr3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr3_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr3_latch, :mpw2_b]
  port :dbcr3_latch_scin => [:dbcr3_latch, :scin]
  port :dbcr3_d => [:dbcr3_latch, :din]
  port [:dbcr3_latch, :scout] => :dbcr3_latch_scout
  port [:dbcr3_latch, :dout] => :dbcr3_q

  instance :dscr_latch, TriSerRlmregP357
  port :vdd => [:dscr_latch, :vd]
  port :gnd => [:dscr_latch, :gd]
  port :clk => [:dscr_latch, :clk]
  port :rst => [:dscr_latch, :rst]
  port :dscr_act => [:dscr_latch, :act]
  port :func_sl_force => [:dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:dscr_latch, :thold_b]
  port :d_mode_dc => [:dscr_latch, :d_mode]
  port :sg_0 => [:dscr_latch, :sg]
  port :delay_lclkr_dc => [:dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:dscr_latch, :mpw2_b]
  port :dscr_latch_scin => [:dscr_latch, :scin]
  port :dscr_d => [:dscr_latch, :din]
  port [:dscr_latch, :scout] => :dscr_latch_scout
  port [:dscr_latch, :dout] => :dscr_q

  instance :eplc_latch_gen_eplc_latch, TriSerRlmregP358
  port :vdd => [:eplc_latch_gen_eplc_latch, :vd]
  port :gnd => [:eplc_latch_gen_eplc_latch, :gd]
  port :clk => [:eplc_latch_gen_eplc_latch, :clk]
  port :rst => [:eplc_latch_gen_eplc_latch, :rst]
  port :eplc_act => [:eplc_latch_gen_eplc_latch, :act]
  port :func_sl_force => [:eplc_latch_gen_eplc_latch, :force_t]
  port :func_sl_thold_0_b => [:eplc_latch_gen_eplc_latch, :thold_b]
  port :d_mode_dc => [:eplc_latch_gen_eplc_latch, :d_mode]
  port :sg_0 => [:eplc_latch_gen_eplc_latch, :sg]
  port :delay_lclkr_dc => [:eplc_latch_gen_eplc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:eplc_latch_gen_eplc_latch, :mpw1_b]
  port :mpw2_dc_b => [:eplc_latch_gen_eplc_latch, :mpw2_b]
  port :eplc_latch_gen_eplc_latch_scin => [:eplc_latch_gen_eplc_latch, :scin]
  port :eplc_d => [:eplc_latch_gen_eplc_latch, :din]
  port [:eplc_latch_gen_eplc_latch, :scout] => :eplc_latch_gen_eplc_latch_scout
  port [:eplc_latch_gen_eplc_latch, :dout] => :eplc_q

  instance :epsc_latch_gen_epsc_latch, TriSerRlmregP358
  port :vdd => [:epsc_latch_gen_epsc_latch, :vd]
  port :gnd => [:epsc_latch_gen_epsc_latch, :gd]
  port :clk => [:epsc_latch_gen_epsc_latch, :clk]
  port :rst => [:epsc_latch_gen_epsc_latch, :rst]
  port :epsc_act => [:epsc_latch_gen_epsc_latch, :act]
  port :func_sl_force => [:epsc_latch_gen_epsc_latch, :force_t]
  port :func_sl_thold_0_b => [:epsc_latch_gen_epsc_latch, :thold_b]
  port :d_mode_dc => [:epsc_latch_gen_epsc_latch, :d_mode]
  port :sg_0 => [:epsc_latch_gen_epsc_latch, :sg]
  port :delay_lclkr_dc => [:epsc_latch_gen_epsc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:epsc_latch_gen_epsc_latch, :mpw1_b]
  port :mpw2_dc_b => [:epsc_latch_gen_epsc_latch, :mpw2_b]
  port :epsc_latch_gen_epsc_latch_scin => [:epsc_latch_gen_epsc_latch, :scin]
  port :epsc_d => [:epsc_latch_gen_epsc_latch, :din]
  port [:epsc_latch_gen_epsc_latch, :scout] => :epsc_latch_gen_epsc_latch_scout
  port [:epsc_latch_gen_epsc_latch, :dout] => :epsc_q

  instance :hacop_latch_gen_hacop_latch, TriSerRlmregP115
  port :vdd => [:hacop_latch_gen_hacop_latch, :vd]
  port :gnd => [:hacop_latch_gen_hacop_latch, :gd]
  port :clk => [:hacop_latch_gen_hacop_latch, :clk]
  port :rst => [:hacop_latch_gen_hacop_latch, :rst]
  port :hacop_act => [:hacop_latch_gen_hacop_latch, :act]
  port :func_sl_force => [:hacop_latch_gen_hacop_latch, :force_t]
  port :func_sl_thold_0_b => [:hacop_latch_gen_hacop_latch, :thold_b]
  port :d_mode_dc => [:hacop_latch_gen_hacop_latch, :d_mode]
  port :sg_0 => [:hacop_latch_gen_hacop_latch, :sg]
  port :delay_lclkr_dc => [:hacop_latch_gen_hacop_latch, :delay_lclkr]
  port :mpw1_dc_b => [:hacop_latch_gen_hacop_latch, :mpw1_b]
  port :mpw2_dc_b => [:hacop_latch_gen_hacop_latch, :mpw2_b]
  port :hacop_latch_gen_hacop_latch_scin => [:hacop_latch_gen_hacop_latch, :scin]
  port :hacop_d => [:hacop_latch_gen_hacop_latch, :din]
  port [:hacop_latch_gen_hacop_latch, :scout] => :hacop_latch_gen_hacop_latch_scout
  port [:hacop_latch_gen_hacop_latch, :dout] => :hacop_q

  instance :eplc_we_reg, TriRlmlatchP
  port :vdd => [:eplc_we_reg, :vd]
  port :gnd => [:eplc_we_reg, :gd]
  port :clk => [:eplc_we_reg, :clk]
  port :rst => [:eplc_we_reg, :rst]
  port :tiup => [:eplc_we_reg, :act]
  port :func_sl_force => [:eplc_we_reg, :force_t]
  port :func_sl_thold_0_b => [:eplc_we_reg, :thold_b]
  port :d_mode_dc => [:eplc_we_reg, :d_mode]
  port :sg_0 => [:eplc_we_reg, :sg]
  port :delay_lclkr_dc => [:eplc_we_reg, :delay_lclkr]
  port :mpw1_dc_b => [:eplc_we_reg, :mpw1_b]
  port :mpw2_dc_b => [:eplc_we_reg, :mpw2_b]
  port :eplc_we_reg_scin => [:eplc_we_reg, :scin]
  port :eplc_we_d => [:eplc_we_reg, :din]
  port [:eplc_we_reg, :scout] => :eplc_we_reg_scout
  port [:eplc_we_reg, :dout] => :eplc_we_q

  instance :epsc_we_reg, TriRlmlatchP
  port :vdd => [:epsc_we_reg, :vd]
  port :gnd => [:epsc_we_reg, :gd]
  port :clk => [:epsc_we_reg, :clk]
  port :rst => [:epsc_we_reg, :rst]
  port :tiup => [:epsc_we_reg, :act]
  port :func_sl_force => [:epsc_we_reg, :force_t]
  port :func_sl_thold_0_b => [:epsc_we_reg, :thold_b]
  port :d_mode_dc => [:epsc_we_reg, :d_mode]
  port :sg_0 => [:epsc_we_reg, :sg]
  port :delay_lclkr_dc => [:epsc_we_reg, :delay_lclkr]
  port :mpw1_dc_b => [:epsc_we_reg, :mpw1_b]
  port :mpw2_dc_b => [:epsc_we_reg, :mpw2_b]
  port :epsc_we_reg_scin => [:epsc_we_reg, :scin]
  port :epsc_we_d => [:epsc_we_reg, :din]
  port [:epsc_we_reg, :scout] => :epsc_we_reg_scout
  port [:epsc_we_reg, :dout] => :epsc_we_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 64)
    sspr_is_mtspr <= (~slowspr_rw_in)
    sspr_instr <= cat(slowspr_addr_in[4..0], slowspr_addr_in[9..5])
    sspr_spr_we <= slowspr_val_in
    sspr_spr_wd <= slowspr_data_in
    hyp_state <= (~(cspr_tspr_msr_pr | cspr_tspr_msr_gs))
    acop_act <= sspr_acop_we
    acop_d <= sspr_acop_di
    hacop_act <= sspr_hacop_we
    hacop_d <= sspr_hacop_di
    dbcr2_act <= sspr_dbcr2_we
    dbcr2_d <= sspr_dbcr2_di
    dbcr3_act <= sspr_dbcr3_we
    dbcr3_d <= sspr_dbcr3_di
    dscr_act <= sspr_dscr_we
    dscr_d <= sspr_dscr_di
    eplc_act <= sspr_eplc_we
    eplc_we_d <= sspr_eplc_we
    epsc_act <= sspr_epsc_we
    epsc_we_d <= sspr_epsc_we
    _tspr_rt_1 = ((acop_do[63..0] & sspr_acop_re.replicate(64)) | (dbcr2_do[63..0] & sspr_dbcr2_re.replicate(64)))
    _tspr_rt_2 = ((_tspr_rt_1 | (dbcr3_do[63..0] & sspr_dbcr3_re.replicate(64))) | (dscr_do[63..0] & sspr_dscr_re.replicate(64)))
    _tspr_rt_3 = ((_tspr_rt_2 | (eplc_do[63..0] & sspr_eplc_re.replicate(64))) | (epsc_do[63..0] & sspr_epsc_re.replicate(64)))
    tspr_rt <= (_tspr_rt_3 | (hacop_do[63..0] & sspr_hacop_re.replicate(64)))
    sspr_acop_rdec <= (sspr_instr == lit(0x3e0, width: 10))
    sspr_dbcr2_rdec <= (sspr_instr == lit(0x2c9, width: 10))
    sspr_dbcr3_rdec <= (sspr_instr == lit(0x21a, width: 10))
    sspr_dscr_rdec <= (sspr_instr == lit(0x220, width: 10))
    sspr_eplc_rdec <= (sspr_instr == lit(0x27d, width: 10))
    sspr_epsc_rdec <= (sspr_instr == lit(0x29d, width: 10))
    sspr_hacop_rdec <= (sspr_instr == lit(0x3ea, width: 10))
    sspr_acop_re <= sspr_acop_rdec
    sspr_dbcr2_re <= sspr_dbcr2_rdec
    sspr_dbcr3_re <= sspr_dbcr3_rdec
    sspr_dscr_re <= sspr_dscr_rdec
    sspr_eplc_re <= sspr_eplc_rdec
    sspr_epsc_re <= sspr_epsc_rdec
    sspr_hacop_re <= sspr_hacop_rdec
    sspr_acop_wdec <= sspr_acop_rdec
    sspr_dbcr2_wdec <= sspr_dbcr2_rdec
    sspr_dbcr3_wdec <= sspr_dbcr3_rdec
    sspr_dscr_wdec <= sspr_dscr_rdec
    sspr_eplc_wdec <= sspr_eplc_rdec
    sspr_epsc_wdec <= sspr_epsc_rdec
    sspr_hacop_wdec <= (sspr_instr == lit(0x3ea, width: 10))
    sspr_acop_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_acop_wdec)
    sspr_dbcr2_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dbcr2_wdec)
    sspr_dbcr3_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dbcr3_wdec)
    sspr_dscr_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_dscr_wdec)
    sspr_eplc_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_eplc_wdec)
    sspr_epsc_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_epsc_wdec)
    sspr_hacop_we <= ((sspr_spr_we & sspr_is_mtspr) & sspr_hacop_wdec)
    _tspr_done_4 = (((((sspr_acop_rdec | sspr_dbcr2_rdec) | sspr_dbcr3_rdec) | sspr_dscr_rdec) | sspr_eplc_rdec) | sspr_epsc_rdec)
    tspr_done <= (slowspr_val_in & (_tspr_done_4 | sspr_hacop_rdec))
    spr_acop_ct <= acop_q
    spr_dbcr2_dac1us <= dbcr2_q[28..27]
    spr_dbcr2_dac1er <= dbcr2_q[26..25]
    spr_dbcr2_dac2us <= dbcr2_q[24..23]
    spr_dbcr2_dac2er <= dbcr2_q[22..21]
    spr_dbcr2_dac12m <= dbcr2_q[20]
    spr_dbcr2_dvc1m <= dbcr2_q[19..18]
    spr_dbcr2_dvc2m <= dbcr2_q[17..16]
    spr_dbcr2_dvc1be <= dbcr2_q[15..8]
    spr_dbcr2_dvc2be <= dbcr2_q[7..0]
    spr_dbcr3_dac3us <= dbcr3_q[9..8]
    spr_dbcr3_dac3er <= dbcr3_q[7..6]
    spr_dbcr3_dac4us <= dbcr3_q[5..4]
    spr_dbcr3_dac4er <= dbcr3_q[3..2]
    spr_dbcr3_dac34m <= dbcr3_q[1]
    spr_dbcr3_ivc <= dbcr3_q[0]
    spr_dscr_lsd <= dscr_q[5]
    spr_dscr_snse <= dscr_q[4]
    spr_dscr_sse <= dscr_q[3]
    spr_dscr_dpfd <= dscr_q[2..0]
    spr_eplc_epr <= eplc_q[24]
    spr_eplc_eas <= eplc_q[23]
    spr_eplc_egs <= eplc_q[22]
    spr_eplc_elpid <= eplc_q[21..14]
    spr_eplc_epid <= eplc_q[13..0]
    spr_epsc_epr <= epsc_q[24]
    spr_epsc_eas <= epsc_q[23]
    spr_epsc_egs <= epsc_q[22]
    spr_epsc_elpid <= epsc_q[21..14]
    spr_epsc_epid <= epsc_q[13..0]
    spr_hacop_ct <= hacop_q
    tspr_cspr_dbcr2_dac1us <= spr_dbcr2_dac1us
    tspr_cspr_dbcr2_dac1er <= spr_dbcr2_dac1er
    tspr_cspr_dbcr2_dac2us <= spr_dbcr2_dac2us
    tspr_cspr_dbcr2_dac2er <= spr_dbcr2_dac2er
    tspr_cspr_dbcr3_dac3us <= spr_dbcr3_dac3us
    tspr_cspr_dbcr3_dac3er <= spr_dbcr3_dac3er
    tspr_cspr_dbcr3_dac4us <= spr_dbcr3_dac4us
    tspr_cspr_dbcr3_dac4er <= spr_dbcr3_dac4er
    tspr_cspr_dbcr2_dac12m <= spr_dbcr2_dac12m
    tspr_cspr_dbcr3_dac34m <= spr_dbcr3_dac34m
    tspr_cspr_dbcr2_dvc1m <= spr_dbcr2_dvc1m
    tspr_cspr_dbcr2_dvc2m <= spr_dbcr2_dvc2m
    tspr_cspr_dbcr2_dvc1be <= spr_dbcr2_dvc1be
    tspr_cspr_dbcr2_dvc2be <= spr_dbcr2_dvc2be
    spr_epsc_wr <= epsc_we_q
    spr_eplc_wr <= eplc_we_q
    sspr_acop_di <= sspr_spr_wd[31..0]
    acop_do <= cat(tidn[63], tidn[63..32], acop_q)
    sspr_dbcr2_di <= cat(
      sspr_spr_wd[31..30], sspr_spr_wd[29..28], sspr_spr_wd[27..26], sspr_spr_wd[25..24],
      sspr_spr_wd[22], sspr_spr_wd[19..18], sspr_spr_wd[17..16], sspr_spr_wd[15..8],
      sspr_spr_wd[7..0]
    )
    dbcr2_do <= cat(
      tidn[63], tidn[63..32], dbcr2_q[28..27], dbcr2_q[26..25], dbcr2_q[24..23], dbcr2_q[22..21],
      tidn[23], dbcr2_q[20], tidn[21..20], dbcr2_q[19..18], dbcr2_q[17..16], dbcr2_q[15..8],
      dbcr2_q[7..0]
    )
    sspr_dbcr3_di <= cat(
      sspr_spr_wd[31..30], sspr_spr_wd[29..28], sspr_spr_wd[27..26], sspr_spr_wd[25..24],
      sspr_spr_wd[22], sspr_spr_wd[0]
    )
    dbcr3_do <= cat(
      tidn[63], tidn[63..32], dbcr3_q[9..8], dbcr3_q[7..6], dbcr3_q[5..4], dbcr3_q[3..2], tidn[23],
      dbcr3_q[1], tidn[21..1], dbcr3_q[0]
    )
    sspr_dscr_di <= cat(sspr_spr_wd[5], sspr_spr_wd[4], sspr_spr_wd[3], sspr_spr_wd[2..0])
    dscr_do <= cat(tidn[63], tidn[63..32], tidn[31..6], dscr_q[5], dscr_q[4], dscr_q[3], dscr_q[2..0])
    sspr_eplc_di <= cat(sspr_spr_wd[31], sspr_spr_wd[30], sspr_spr_wd[29], sspr_spr_wd[23..16], sspr_spr_wd[13..0])
    eplc_do <= cat(
      tidn[63], tidn[63..32], eplc_q[24], eplc_q[23], eplc_q[22], tidn[28..24], eplc_q[21..14],
      tidn[15..14], eplc_q[13..0]
    )
    sspr_epsc_di <= cat(sspr_spr_wd[31], sspr_spr_wd[30], sspr_spr_wd[29], sspr_spr_wd[23..16], sspr_spr_wd[13..0])
    epsc_do <= cat(
      tidn[63], tidn[63..32], epsc_q[24], epsc_q[23], epsc_q[22], tidn[28..24], epsc_q[21..14],
      tidn[15..14], epsc_q[13..0]
    )
    sspr_hacop_di <= sspr_spr_wd[31..0]
    hacop_do <= cat(tidn[63], tidn[63..32], hacop_q)
    _unused_do_bits_5 = cat(
      acop_do[64], dbcr2_do[64], dbcr3_do[64], dscr_do[64], eplc_do[64], epsc_do[64], hacop_do[64]
    )
    unused_do_bits <= reduce_or(_unused_do_bits_5)
    _siv_6 = cat(
      acop_latch_gen_acop_latch_scout[30..0], dbcr2_latch_gen_dbcr2_latch_scout, dbcr3_latch_scout,
      dscr_latch_scout, eplc_latch_gen_eplc_latch_scout, epsc_latch_gen_epsc_latch_scout,
      hacop_latch_gen_hacop_latch_scout, eplc_we_reg_scout, epsc_we_reg_scout
    )
    siv <= cat(_siv_6, scan_in)
    scan_out <= acop_latch_gen_acop_latch_scout[31]
    acop_latch_gen_acop_latch_scin <= cat(acop_latch_gen_acop_latch_scout[30..0], dbcr2_latch_gen_dbcr2_latch_scout[28])
    dbcr2_latch_gen_dbcr2_latch_scin <= cat(dbcr2_latch_gen_dbcr2_latch_scout[27..0], dbcr3_latch_scout[9])
    dbcr3_latch_scin <= cat(dbcr3_latch_scout[8..0], dscr_latch_scout[5])
    dscr_latch_scin <= cat(dscr_latch_scout[4..0], eplc_latch_gen_eplc_latch_scout[24])
    eplc_latch_gen_eplc_latch_scin <= cat(eplc_latch_gen_eplc_latch_scout[23..0], epsc_latch_gen_epsc_latch_scout[24])
    epsc_latch_gen_epsc_latch_scin <= cat(epsc_latch_gen_epsc_latch_scout[23..0], hacop_latch_gen_hacop_latch_scout[31])
    hacop_latch_gen_hacop_latch_scin <= cat(hacop_latch_gen_hacop_latch_scout[30..0], eplc_we_reg_scout)
    eplc_we_reg_scin <= epsc_we_reg_scout
    epsc_we_reg_scin <= scan_in
    eplc_d_13_0 <= sspr_eplc_di[13..0]
    eplc_d_22_14 <= mux((hyp_state == lit(1, width: 1)), sspr_eplc_di[22..14], eplc_q[22..14])
    eplc_d_24_23 <= sspr_eplc_di[24..23]
    eplc_d <= cat(eplc_d_24_23, eplc_d_22_14, eplc_d_13_0)
    epsc_d_13_0 <= sspr_epsc_di[13..0]
    epsc_d_22_14 <= mux((hyp_state == lit(1, width: 1)), sspr_epsc_di[22..14], epsc_q[22..14])
    epsc_d_24_23 <= sspr_epsc_di[24..23]
    epsc_d <= cat(epsc_d_24_23, epsc_d_22_14, epsc_d_13_0)
    sov <= cat(
      acop_latch_gen_acop_latch_scout, dbcr2_latch_gen_dbcr2_latch_scout, dbcr3_latch_scout,
      dscr_latch_scout, eplc_latch_gen_eplc_latch_scout, epsc_latch_gen_epsc_latch_scout,
      hacop_latch_gen_hacop_latch_scout, eplc_we_reg_scout, epsc_we_reg_scout
    )
  end
end

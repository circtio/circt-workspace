# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# // A2L2 bridge
# //  single req (shared L/S credit)
# //  interface to wb32
# //
# // could pass core reset through here to allow this to be configured first
# // could add config space, or just use csr interface
# //

# dev/verilog/a2o_litex/a2l2wb.v:44 (fixed configuration)
class A2l2wb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "a2l2wb"
  end

  input :clk
  input :rst
  input :cfg_dat, width: 32
  input :cfg_wr
  output :status, width: 32
  input :timerInterrupt
  input :externalInterrupt
  input :softwareInterrupt
  input :externalInterruptS
  input :ac_an_pm_thread_running
  output :an_ac_pm_thread_stop
  output :an_ac_pm_fetch_halt
  input :ac_an_req_pwr_token
  input :ac_an_req
  input :ac_an_req_ra, width: 42
  input :ac_an_req_ttype, width: 6
  input :ac_an_req_thread, width: 3
  input :ac_an_req_ld_core_tag, width: 5
  input :ac_an_req_ld_xfr_len, width: 3
  input :ac_an_req_wimg_w
  input :ac_an_req_wimg_i
  input :ac_an_req_wimg_m
  input :ac_an_req_wimg_g
  input :ac_an_req_endian
  input :ac_an_req_user_defined, width: 4
  input :ac_an_req_spare_ctrl_a0, width: 4
  input :ac_an_st_data_pwr_token
  input :ac_an_st_byte_enbl, width: 32
  input :ac_an_st_data, width: 256
  output :an_ac_reld_data_vld
  output :an_ac_reld_core_tag, width: 5
  output :an_ac_reld_data, width: 128
  output :an_ac_reld_qw, width: 2
  output :an_ac_reld_ecc_err
  output :an_ac_reld_ecc_err_ue
  output :an_ac_reld_data_coming
  output :an_ac_reld_ditc
  output :an_ac_reld_crit_qw
  output :an_ac_reld_l1_dump
  output :an_ac_req_spare_ctrl_a1, width: 4
  output :an_ac_req_ld_pop
  output :an_ac_req_st_pop
  output :an_ac_req_st_gather
  output :an_ac_sync_ack
  output :an_ac_stcx_complete
  output :an_ac_stcx_pass
  output :an_ac_reservation_vld
  output :an_ac_icbi_ack
  output :an_ac_icbi_ack_thread, width: 2
  output :an_ac_back_inv
  output :an_ac_back_inv_addr, width: 42
  output :an_ac_back_inv_target, width: 5
  output :an_ac_back_inv_local
  output :an_ac_back_inv_lbit
  output :an_ac_back_inv_gs
  output :an_ac_back_inv_ind
  output :an_ac_back_inv_lpar_id, width: 8
  input :ac_an_back_inv_reject
  output :an_ac_tb_update_enable
  output :an_ac_tb_update_pulse
  input :ac_an_lpar_id, width: 8
  input :ac_an_special_attn
  input :ac_an_checkstop, width: 3
  output :an_ac_checkstop
  input :ac_an_machine_check
  output :an_ac_external_mchk
  input :ac_an_debug_trigger
  output :an_ac_debug_stop
  output :an_ac_flh2l2_gate
  input :ac_an_power_managed
  input :ac_an_rvwinkle_mode
  output :an_ac_sleep_en
  output :an_ac_hang_pulse
  output :an_ac_ext_interrupt
  output :an_ac_crit_interrupt
  output :an_ac_perf_interrupt
  output :mem_adr, width: 32
  input :mem_dat, width: 128
  output :mem_wr_val
  output :mem_wr_be, width: 16
  output :mem_wr_dat, width: 128
  output :wb_stb
  output :wb_cyc
  output :wb_adr, width: 32
  output :wb_we
  output :wb_sel, width: 4
  output :wb_datw, width: 32
  input :wb_ack
  input :wb_datr, width: 32

  wire :cmdseq_d, width: 5
  wire :cmdseq_q, width: 5
  wire :req_d, width: 73
  wire :req_q, width: 73
  wire :std_d, width: 288
  wire :std_q, width: 288
  wire :req_tkn_q
  wire :std_tkn_q
  wire :rld_d, width: 256
  wire :rld_q, width: 256
  wire :qw_d, width: 2
  wire :qw_q, width: 2
  wire :mem_qw_d, width: 2
  wire :mem_qw_q, width: 2
  wire :wb_qw_d, width: 2
  wire :wb_qw_q, width: 2
  wire :intr_d, width: 8
  wire :intr_q, width: 8
  wire :tb_pulse_count_d, width: 8
  wire :tb_pulse_count_q, width: 8
  wire :tb_pulse_d
  wire :tb_pulse_q
  wire :err_d, width: 8
  wire :err_q, width: 8
  wire :cfg_d, width: 32
  wire :cfg_q, width: 32
  wire :mem_dat_int, width: 128
  wire :wbseq_q, width: 4
  wire :wbseq_d, width: 4
  wire :wb_datr_q, width: 512
  wire :wb_datr_d, width: 512
  wire :new_req
  wire :req_ld_val
  wire :req_st_val
  wire :req_ieq1
  wire :req_le
  wire :req_adr, width: 42
  wire :req_tag, width: 5
  wire :req_len, width: 3
  wire :req_st_dat, width: 256
  wire :st_dat_swizzle, width: 256
  wire :req_st_be, width: 32
  wire :req_st_we, width: 8
  wire :req_endian
  wire :req_st_4
  wire :req_st_8
  wire :req_st_16
  wire :rld_coming
  wire :rld_valid
  wire :rld_done
  wire :rld_qw, width: 2
  wire :cmdseq_idle
  wire :ld_ready
  wire :st_ready
  wire :do_store
  wire :wb_inc_qw
  wire :inc_qw
  wire :dat_sel, width: 2
  wire :qw_sel_0
  wire :qw_sel_1
  wire :qw_sel_2
  wire :qw_sel_3
  wire :tb_pulse_val, width: 8
  wire :tb_pulse_toggle
  wire :intr_enable, width: 4
  wire :req_st_we_4_4
  wire :req_st_we_5_5
  wire :req_st_we_6_6
  wire :req_st_we_7_7
  wire :wb_datr_d_31_0, width: 32
  wire :wb_datr_d_63_32, width: 32
  wire :wb_datr_d_95_64, width: 32
  wire :wb_datr_d_127_96, width: 32
  wire :wb_datr_d_159_128, width: 32
  wire :wb_datr_d_191_160, width: 32
  wire :wb_datr_d_223_192, width: 32
  wire :wb_datr_d_255_224, width: 32
  wire :wb_datr_d_287_256, width: 32
  wire :wb_datr_d_319_288, width: 32
  wire :wb_datr_d_351_320, width: 32
  wire :wb_datr_d_383_352, width: 32
  wire :wb_datr_d_415_384, width: 32
  wire :wb_datr_d_447_416, width: 32
  wire :wb_datr_d_479_448, width: 32
  wire :wb_datr_d_511_480, width: 32
  wire :wb_qw_d_0_0
  wire :wb_qw_d_1_1
  wire :cmdseq_d_0_0
  wire :cmdseq_d_1_1
  wire :cmdseq_d_2_2
  wire :cmdseq_d_3_3
  wire :cmdseq_d_4_4
  wire :wbseq_d_0_0
  wire :wbseq_d_1_1
  wire :wbseq_d_2_2
  wire :wbseq_d_3_3
  wire :dat_sel_0_0
  wire :dat_sel_1_1

  memory :mem, depth: 16384, width: 128

  sequential clock: :clk do
    cmdseq_q <= mux(rst, lit(31, width: 5), cmdseq_d)
    req_q <= mux(rst, lit(0, width: 73), req_d)
    std_q <= mux(rst, lit(0, width: 288), std_d)
    req_tkn_q <= mux(rst, lit(0, width: 1), ac_an_req_pwr_token)
    qw_q <= mux(rst, lit(0, width: 2), qw_d)
    mem_qw_q <= mux(rst, lit(0, width: 2), mem_qw_d)
    intr_q <= mux(rst, lit(0, width: 8), intr_d)
    err_q <= mux(rst, lit(0, width: 8), err_d)
    cfg_q <= mux(rst, lit(1, width: 32), cfg_d)
    tb_pulse_count_q <= mux(rst, lit(0, width: 8), tb_pulse_count_d)
    tb_pulse_q <= mux(rst, lit(0, width: 1), tb_pulse_d)
    std_tkn_q <= mux(rst, lit(0, width: 1), ac_an_st_data_pwr_token)
  end

  sequential clock: :clk do
    wbseq_q <= mux(rst, lit(15, width: 4), wbseq_d)
    wb_qw_q <= mux(rst, lit(0, width: 2), wb_qw_d)
    _wb_datr_q_1 = cat(
      cat(wb_datr_d_511_480, wb_datr_d_479_448, wb_datr_d_447_416, wb_datr_d_415_384),
      wb_datr_q[383..0]
    )
    _wb_datr_q_2 = cat(
      _wb_datr_q_1[511..384],
      cat(wb_datr_d_383_352, wb_datr_d_351_320, wb_datr_d_319_288, wb_datr_d_287_256),
      _wb_datr_q_1[255..0]
    )
    _wb_datr_q_3 = cat(
      _wb_datr_q_2[511..256],
      cat(wb_datr_d_255_224, wb_datr_d_223_192, wb_datr_d_191_160, wb_datr_d_159_128),
      _wb_datr_q_2[127..0]
    )
    _wb_datr_q_4 = cat(
      _wb_datr_q_3[511..128], cat(wb_datr_d_127_96, wb_datr_d_95_64, wb_datr_d_63_32, wb_datr_d_31_0)
    )
    wb_datr_q <= mux(rst, wb_datr_q, _wb_datr_q_4)
  end

  behavior do
    an_ac_sync_ack <= lit(0, width: 1)
    an_ac_stcx_complete <= lit(0, width: 1)
    an_ac_stcx_pass <= lit(0, width: 1)
    an_ac_reservation_vld <= lit(0, width: 1)
    an_ac_icbi_ack <= lit(0, width: 1)
    an_ac_icbi_ack_thread <= lit(0, width: 2)
    an_ac_back_inv <= lit(0, width: 1)
    an_ac_back_inv_addr <= lit(0, width: 42)
    an_ac_back_inv_target <= lit(0, width: 5)
    an_ac_back_inv_local <= lit(0, width: 1)
    an_ac_back_inv_lbit <= lit(0, width: 1)
    an_ac_back_inv_gs <= lit(0, width: 1)
    an_ac_back_inv_ind <= lit(0, width: 1)
    an_ac_back_inv_lpar_id <= lit(0, width: 8)
    an_ac_req_st_gather <= lit(0, width: 1)
    an_ac_req_spare_ctrl_a1 <= lit(0, width: 4)
    an_ac_reld_l1_dump <= lit(0, width: 1)
    mem_dat_int <= case_expr(wb_qw_q, {
      0 => wb_datr_q[511..384],
      1 => wb_datr_q[383..256],
      2 => wb_datr_q[255..128]
    }, default: wb_datr_q[127..0], width: 128)
    _mem_adr_5 = mux(req_ieq1, cat(req_adr[31..4], dat_sel, lit(0, width: 2)), cat(req_adr[31..6], qw_q, dat_sel, lit(0, width: 2)))
    mem_adr <= mux(req_st_val, cat(req_adr[31..4], dat_sel, lit(0, width: 2)), _mem_adr_5)
    new_req <= (req_tkn_q & ac_an_req)
    _req_d_6 = cat(
      lit(1, width: 1), ac_an_req_thread, ac_an_req_ttype, ac_an_req_ld_core_tag, ac_an_req_ra,
      ac_an_req_ld_xfr_len, ac_an_req_wimg_w, ac_an_req_wimg_i, ac_an_req_wimg_m, ac_an_req_wimg_g,
      ac_an_req_endian, ac_an_req_user_defined, ac_an_req_spare_ctrl_a0
    )
    req_d <= mux(new_req, _req_d_6, mux((rld_done | do_store), lit(0, width: 73), req_q))
    std_d <= mux(std_tkn_q, cat(ac_an_st_byte_enbl, ac_an_st_data), mux(do_store, lit(0, width: 288), std_q))
    _req_ld_val_7 = (((req_q[68..63] == lit(0, width: 6)) | (req_q[68..63] == lit(8, width: 6))) | (req_q[68..63] == lit(34, width: 6)))
    req_ld_val <= (req_q[72] & ((_req_ld_val_7 | (req_q[68..63] == lit(9, width: 6))) | (req_q[68..63] == lit(11, width: 6))))
    req_ieq1 <= req_q[11]
    req_le <= req_q[8]
    req_st_val <= (req_q[72] & ((req_q[68..63] == lit(32, width: 6)) | (req_q[68..63] == lit(41, width: 6))))
    req_tag <= req_q[62..58]
    req_adr <= req_q[57..16]
    req_len <= req_q[15..13]
    req_endian <= req_q[8]
    req_st_be <= std_q[287..256]
    req_st_dat <= std_q[255..0]
    wb_adr <= mem_adr
    qw_sel_0 <= (qw_q == lit(0, width: 2))
    qw_sel_1 <= (qw_q == lit(1, width: 2))
    qw_sel_2 <= (qw_q == lit(2, width: 2))
    qw_sel_3 <= (qw_q == lit(3, width: 2))
    wb_sel <= case_expr(dat_sel, {
      0 => req_st_be[31..28],
      1 => req_st_be[27..24],
      2 => req_st_be[23..20]
    }, default: req_st_be[19..16], width: 4)
    st_dat_swizzle <= req_st_dat
    wb_datw <= case_expr(dat_sel, {
      0 => st_dat_swizzle[255..224],
      1 => st_dat_swizzle[223..192],
      2 => st_dat_swizzle[191..160]
    }, default: st_dat_swizzle[159..128], width: 32)
    _qw_d_8 = mux((new_req | ld_ready), lit(0, width: 32), mux((inc_qw | wb_inc_qw), (qw_q.resize(32) + lit(1, width: 32)).resize(32), qw_q.resize(32)))
    qw_d <= _qw_d_8.resize(2)
    rld_qw <= mux(req_ieq1, lit(0, width: 2), qw_q)
    mem_qw_d <= rld_qw
    an_ac_reld_ecc_err <= lit(0, width: 1)
    an_ac_reld_ecc_err_ue <= lit(0, width: 1)
    an_ac_reld_ditc <= lit(0, width: 1)
    an_ac_reld_data_coming <= rld_coming
    an_ac_reld_data_vld <= rld_valid
    an_ac_reld_core_tag <= req_tag
    an_ac_reld_qw <= rld_qw
    an_ac_reld_crit_qw <= (req_ieq1 | (req_adr[5..4] == rld_qw))
    an_ac_reld_data <= mem_dat_int
    an_ac_req_ld_pop <= rld_done
    an_ac_req_st_pop <= do_store
    mem_wr_val <= do_store
    mem_wr_be <= std_q[287..272]
    mem_wr_dat <= std_q[255..128]
    intr_d <= cat(lit(0, width: 4), softwareInterrupt, timerInterrupt, externalInterruptS, externalInterrupt)
    an_ac_crit_interrupt <= (intr_q[3] & intr_enable[3])
    an_ac_perf_interrupt <= (intr_q[2] & intr_enable[2])
    an_ac_ext_interrupt <= ((intr_q[1] & intr_enable[1]) | (intr_q[0] & intr_enable[0]))
    err_d <= cat((new_req & (~cmdseq_idle)), lit(0, width: 7))
    an_ac_checkstop <= (err_q.resize(32) != lit(0, width: 32))
    an_ac_external_mchk <= lit(0, width: 1)
    cfg_d <= mux(cfg_wr, cfg_dat, cfg_q)
    an_ac_tb_update_enable <= cfg_q[0]
    tb_pulse_toggle <= (tb_pulse_count_q == tb_pulse_val)
    _tb_pulse_count_d_9 = mux(tb_pulse_toggle, lit(0, width: 32), (tb_pulse_count_q.resize(32) + lit(1, width: 32)).resize(32))
    tb_pulse_count_d <= _tb_pulse_count_d_9.resize(8)
    tb_pulse_d <= mux(tb_pulse_toggle, (~tb_pulse_q), tb_pulse_q)
    tb_pulse_val <= case_expr(cfg_q[2..1], {
      0 => lit(0, width: 8),
      1 => lit(1, width: 8),
      2 => lit(3, width: 8)
    }, default: lit(31, width: 8), width: 8)
    an_ac_tb_update_pulse <= tb_pulse_q
    an_ac_debug_stop <= cfg_q[3]
    an_ac_flh2l2_gate <= cfg_q[4]
    an_ac_sleep_en <= cfg_q[5]
    an_ac_hang_pulse <= cfg_q[6]
    an_ac_pm_thread_stop <= cfg_q[31]
    an_ac_pm_fetch_halt <= cfg_q[30]
    intr_enable <= cfg_q[27..24]
    _status_10 = cat(
      ac_an_pm_thread_running, ac_an_special_attn, ac_an_machine_check, ac_an_debug_trigger,
      ac_an_power_managed, ac_an_rvwinkle_mode, lit(0, width: 2), lit(0, width: 8), lit(0, width: 8),
      intr_q, ac_an_checkstop, err_q
    )
    status <= _status_10.resize(32)
    _rld_coming_11 = ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]) & ld_ready)
    _rld_coming_12 = ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]) & (~req_ieq1))
    rld_coming <= (_rld_coming_11 | _rld_coming_12)
    _rld_valid_13 = ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])) | _rld_coming_12)
    _rld_valid_14 = (_rld_valid_13 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    rld_valid <= (_rld_valid_14 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]))
    do_store <= (((((cmdseq_q[4] & (~cmdseq_q[3])) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])) & st_ready)
    rld_done <= ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])) | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    inc_qw <= (_rld_valid_14 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]))
    cmdseq_idle <= ((((cmdseq_q[4] & cmdseq_q[3]) & cmdseq_q[2]) & cmdseq_q[1]) & cmdseq_q[0])
    _wb_stb_15 = ((((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & (~wbseq_q[0])) & wb_ack))
    _wb_stb_16 = ((_wb_stb_15 | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack))) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & wb_ack))
    _wb_stb_17 = ((_wb_stb_16 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack))) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & wb_ack))
    _wb_stb_18 = (((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ieq1)) & (~qw_q[1])) & wb_ack)
    _wb_stb_19 = ((_wb_stb_17 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | _wb_stb_18)
    _wb_stb_20 = (((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ieq1)) & (~qw_q[0])) & wb_ack)
    _wb_stb_21 = ((_wb_stb_19 | _wb_stb_20) | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _wb_stb_22 = (((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ieq1)) & qw_q[1]) & qw_q[0])
    _wb_stb_23 = ((_wb_stb_21 | (_wb_stb_22 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~wb_ack)))
    _wb_stb_24 = (_wb_stb_23 | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & req_st_we_6_6) & wb_ack))
    _wb_stb_25 = (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~req_st_we_6_6)) & req_st_we_5_5)
    _wb_stb_26 = (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~req_st_we_6_6)) & (~req_st_we_5_5))
    _wb_stb_27 = (((_wb_stb_24 | (_wb_stb_25 & wb_ack)) | ((_wb_stb_26 & req_st_we_4_4) & wb_ack)) | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack))
    _wb_stb_28 = ((_wb_stb_27 | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack))) | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & req_st_we_5_5) & wb_ack))
    _wb_stb_29 = (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~req_st_we_5_5)) & req_st_we_4_4)
    _wb_stb_30 = (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~req_st_we_5_5)) & (~req_st_we_4_4))
    _wb_stb_31 = (((_wb_stb_28 | (_wb_stb_29 & wb_ack)) | (_wb_stb_30 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wb_stb_32 = (_wb_stb_31 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    _wb_stb_33 = (_wb_stb_32 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    wb_stb <= ((_wb_stb_33 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    wb_cyc <= ((_wb_stb_33 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    _wb_we_34 = (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~wb_ack)) | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & req_st_we_6_6) & wb_ack))
    _wb_we_35 = (((_wb_we_34 | (_wb_stb_25 & wb_ack)) | ((_wb_stb_26 & req_st_we_4_4) & wb_ack)) | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack))
    _wb_we_36 = ((_wb_we_35 | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack))) | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & req_st_we_5_5) & wb_ack))
    _wb_we_37 = (((_wb_we_36 | (_wb_stb_29 & wb_ack)) | (_wb_stb_30 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wb_we_38 = (_wb_we_37 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    _wb_we_39 = (_wb_we_38 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    wb_we <= ((_wb_we_39 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    ld_ready <= (((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack) | (_wb_stb_22 & wb_ack))
    _st_ready_40 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & req_st_val) & (~req_st_we_7_7))
    _st_ready_41 = ((((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & (~req_st_we_4_4)) | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack))
    _st_ready_42 = ((_st_ready_41 | (_wb_stb_30 & wb_ack)) | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    st_ready <= (_st_ready_42 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    wb_inc_qw <= (_wb_stb_18 | _wb_stb_20)
    req_st_we_4_4 <= reduce_or(std_q[275..272])
    req_st_we_5_5 <= reduce_or(std_q[279..276])
    req_st_we_6_6 <= reduce_or(std_q[283..280])
    req_st_we_7_7 <= reduce_or(std_q[287..284])
    req_st_we <= cat(req_st_we_7_7, req_st_we_6_6, req_st_we_5_5, req_st_we_4_4, lit(0, width: 4))
    wb_datr_d_31_0 <= mux((((req_ld_val & wb_ack) & qw_sel_3) & (dat_sel == lit(3, width: 2))), wb_datr, wb_datr_q[31..0])
    wb_datr_d_63_32 <= mux((((req_ld_val & wb_ack) & qw_sel_3) & (dat_sel == lit(2, width: 2))), wb_datr, wb_datr_q[63..32])
    wb_datr_d_95_64 <= mux((((req_ld_val & wb_ack) & qw_sel_3) & (dat_sel == lit(1, width: 2))), wb_datr, wb_datr_q[95..64])
    wb_datr_d_127_96 <= mux((((req_ld_val & wb_ack) & qw_sel_3) & (dat_sel == lit(0, width: 2))), wb_datr, wb_datr_q[127..96])
    wb_datr_d_159_128 <= mux((((req_ld_val & wb_ack) & qw_sel_2) & (dat_sel == lit(3, width: 2))), wb_datr, wb_datr_q[159..128])
    wb_datr_d_191_160 <= mux((((req_ld_val & wb_ack) & qw_sel_2) & (dat_sel == lit(2, width: 2))), wb_datr, wb_datr_q[191..160])
    wb_datr_d_223_192 <= mux((((req_ld_val & wb_ack) & qw_sel_2) & (dat_sel == lit(1, width: 2))), wb_datr, wb_datr_q[223..192])
    wb_datr_d_255_224 <= mux((((req_ld_val & wb_ack) & qw_sel_2) & (dat_sel == lit(0, width: 2))), wb_datr, wb_datr_q[255..224])
    wb_datr_d_287_256 <= mux((((req_ld_val & wb_ack) & qw_sel_1) & (dat_sel == lit(3, width: 2))), wb_datr, wb_datr_q[287..256])
    wb_datr_d_319_288 <= mux((((req_ld_val & wb_ack) & qw_sel_1) & (dat_sel == lit(2, width: 2))), wb_datr, wb_datr_q[319..288])
    wb_datr_d_351_320 <= mux((((req_ld_val & wb_ack) & qw_sel_1) & (dat_sel == lit(1, width: 2))), wb_datr, wb_datr_q[351..320])
    wb_datr_d_383_352 <= mux((((req_ld_val & wb_ack) & qw_sel_1) & (dat_sel == lit(0, width: 2))), wb_datr, wb_datr_q[383..352])
    wb_datr_d_415_384 <= mux((((req_ld_val & wb_ack) & qw_sel_0) & (dat_sel == lit(3, width: 2))), wb_datr, wb_datr_q[415..384])
    wb_datr_d_447_416 <= mux((((req_ld_val & wb_ack) & qw_sel_0) & (dat_sel == lit(2, width: 2))), wb_datr, wb_datr_q[447..416])
    wb_datr_d_479_448 <= mux((((req_ld_val & wb_ack) & qw_sel_0) & (dat_sel == lit(1, width: 2))), wb_datr, wb_datr_q[479..448])
    wb_datr_d_511_480 <= mux((((req_ld_val & wb_ack) & qw_sel_0) & (dat_sel == lit(0, width: 2))), wb_datr, wb_datr_q[511..480])
    wb_datr_d <= cat(
      wb_datr_d_511_480, wb_datr_d_479_448, wb_datr_d_447_416, wb_datr_d_415_384, wb_datr_d_383_352,
      wb_datr_d_351_320, wb_datr_d_319_288, wb_datr_d_287_256, wb_datr_d_255_224, wb_datr_d_223_192,
      wb_datr_d_191_160, wb_datr_d_159_128, wb_datr_d_127_96, wb_datr_d_95_64, wb_datr_d_63_32,
      wb_datr_d_31_0
    )
    wb_qw_d_0_0 <= mem_qw_q[0]
    wb_qw_d_1_1 <= mem_qw_q[1]
    wb_qw_d <= cat(wb_qw_d_1_1, wb_qw_d_0_0)
    _cmdseq_d_0_0_43 = ((((((cmdseq_q[4] & cmdseq_q[3]) & cmdseq_q[2]) & cmdseq_q[1]) & cmdseq_q[0]) & (~req_ld_val)) & (~req_st_val))
    _cmdseq_d_0_0_44 = (_cmdseq_d_0_0_43 | (((((cmdseq_q[4] & cmdseq_q[3]) & cmdseq_q[2]) & cmdseq_q[1]) & cmdseq_q[0]) & req_ld_val))
    _cmdseq_d_0_0_45 = ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]) & (~ld_ready))
    _cmdseq_d_0_0_46 = ((_cmdseq_d_0_0_44 | _cmdseq_d_0_0_45) | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])))
    _cmdseq_d_0_0_47 = (_cmdseq_d_0_0_46 | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_0_0_48 = (_cmdseq_d_0_0_47 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_0_0_49 = (_cmdseq_d_0_0_48 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])))
    _cmdseq_d_0_0_50 = (_cmdseq_d_0_0_49 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    _cmdseq_d_0_0_51 = (((((cmdseq_q[4] & (~cmdseq_q[3])) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])) & st_ready)
    cmdseq_d_0_0 <= (_cmdseq_d_0_0_50 | _cmdseq_d_0_0_51)
    _cmdseq_d_1_1_52 = ((_cmdseq_d_0_0_43 | _rld_coming_11) | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])))
    _cmdseq_d_1_1_53 = (_cmdseq_d_1_1_52 | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_1_1_54 = (_cmdseq_d_1_1_53 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]))
    _cmdseq_d_1_1_55 = (_cmdseq_d_1_1_54 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])))
    _cmdseq_d_1_1_56 = (_cmdseq_d_1_1_55 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    cmdseq_d_1_1 <= (_cmdseq_d_1_1_56 | _cmdseq_d_0_0_51)
    _cmdseq_d_2_2_57 = ((((((~cmdseq_q[4]) & (~cmdseq_q[3])) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]) & req_ieq1)
    _cmdseq_d_2_2_58 = ((_cmdseq_d_0_0_43 | _cmdseq_d_2_2_57) | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_2_2_59 = (_cmdseq_d_2_2_58 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    cmdseq_d_2_2 <= (_cmdseq_d_2_2_59 | _cmdseq_d_0_0_51)
    _cmdseq_d_3_3_60 = ((_cmdseq_d_0_0_43 | _rld_coming_12) | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_3_3_61 = (_cmdseq_d_3_3_60 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_3_3_62 = (_cmdseq_d_3_3_61 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & cmdseq_q[0]))
    _cmdseq_d_3_3_63 = (_cmdseq_d_3_3_62 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & (~cmdseq_q[0])))
    _cmdseq_d_3_3_64 = (_cmdseq_d_3_3_63 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    cmdseq_d_3_3 <= (_cmdseq_d_3_3_64 | _cmdseq_d_0_0_51)
    _cmdseq_d_4_4_65 = (_cmdseq_d_0_0_43 | (((((cmdseq_q[4] & cmdseq_q[3]) & cmdseq_q[2]) & cmdseq_q[1]) & cmdseq_q[0]) & req_st_val))
    _cmdseq_d_4_4_66 = (_cmdseq_d_4_4_65 | (((((~cmdseq_q[4]) & (~cmdseq_q[3])) & cmdseq_q[2]) & (~cmdseq_q[1])) & (~cmdseq_q[0])))
    _cmdseq_d_4_4_67 = (_cmdseq_d_4_4_66 | (((((~cmdseq_q[4]) & cmdseq_q[3]) & (~cmdseq_q[2])) & cmdseq_q[1]) & cmdseq_q[0]))
    _cmdseq_d_4_4_68 = (((((cmdseq_q[4] & (~cmdseq_q[3])) & (~cmdseq_q[2])) & (~cmdseq_q[1])) & (~cmdseq_q[0])) & (~st_ready))
    cmdseq_d_4_4 <= ((_cmdseq_d_4_4_67 | _cmdseq_d_4_4_68) | _cmdseq_d_0_0_51)
    cmdseq_d <= cat(cmdseq_d_4_4, cmdseq_d_3_3, cmdseq_d_2_2, cmdseq_d_1_1, cmdseq_d_0_0)
    _wbseq_d_0_0_69 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & (~req_st_val)) | (_st_ready_40 & req_st_we_6_6))
    _wbseq_d_0_0_70 = ((_wbseq_d_0_0_69 | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & req_st_we_4_4)) | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & (~req_st_we_4_4)))
    _wbseq_d_0_0_71 = ((_wbseq_d_0_0_70 | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & (~wbseq_q[0])) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_0_0_72 = ((_wbseq_d_0_0_71 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_0_0_73 = (_wbseq_d_0_0_72 | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & req_st_we_6_6) & wb_ack))
    _wbseq_d_0_0_74 = ((_wbseq_d_0_0_73 | ((_wb_stb_26 & req_st_we_4_4) & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_0_0_75 = ((_wbseq_d_0_0_74 | (_wb_stb_29 & wb_ack)) | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    wbseq_d_0_0 <= ((_wbseq_d_0_0_75 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & cmdseq_idle))
    _wbseq_d_1_1_76 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & (~req_st_val)) | ((_st_ready_40 & (~req_st_we_6_6)) & req_st_we_5_5))
    _wbseq_d_1_1_77 = ((_wbseq_d_1_1_76 | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & req_st_we_4_4)) | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & (~req_st_we_4_4)))
    _wbseq_d_1_1_78 = ((_wbseq_d_1_1_77 | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_1_1_79 = ((_wbseq_d_1_1_78 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_1_1_80 = (_wbseq_d_1_1_79 | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _wbseq_d_1_1_81 = (((_wbseq_d_1_1_80 | (_wb_stb_22 & wb_ack)) | (_wb_stb_25 & wb_ack)) | ((_wb_stb_26 & req_st_we_4_4) & wb_ack))
    _wbseq_d_1_1_82 = ((_wbseq_d_1_1_81 | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack)) | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & req_st_we_5_5) & wb_ack))
    _wbseq_d_1_1_83 = (((_wbseq_d_1_1_82 | (_wb_stb_29 & wb_ack)) | (_wb_stb_30 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_1_1_84 = (_wbseq_d_1_1_83 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    _wbseq_d_1_1_85 = (_wbseq_d_1_1_84 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    _wbseq_d_1_1_86 = ((_wbseq_d_1_1_85 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    _wbseq_d_1_1_87 = (_wbseq_d_1_1_86 | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~cmdseq_idle)))
    wbseq_d_1_1 <= (_wbseq_d_1_1_87 | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & cmdseq_idle))
    _wbseq_d_2_2_88 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & (~req_st_val)) | (((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ld_val) & (~req_st_val)))
    _wbseq_d_2_2_89 = ((_wbseq_d_2_2_88 | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & (~req_st_we_4_4))) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_2_2_90 = ((_wbseq_d_2_2_89 | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & (~wbseq_q[0])) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_2_2_91 = ((_wbseq_d_2_2_90 | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_2_2_92 = ((_wbseq_d_2_2_91 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_2_2_93 = (((_wbseq_d_2_2_92 | _wb_stb_18) | _wb_stb_20) | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _wbseq_d_2_2_94 = (((_wbseq_d_2_2_93 | (_wb_stb_22 & wb_ack)) | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack)) | (_wb_stb_30 & wb_ack))
    _wbseq_d_2_2_95 = (_wbseq_d_2_2_94 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    _wbseq_d_2_2_96 = ((_wbseq_d_2_2_95 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack)) | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~cmdseq_idle)))
    wbseq_d_2_2 <= (_wbseq_d_2_2_96 | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & cmdseq_idle))
    _wbseq_d_3_3_97 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & req_st_val) & req_st_we_7_7)
    _wbseq_d_3_3_98 = ((((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~req_ld_val)) & (~req_st_val)) | _wbseq_d_3_3_97)
    _wbseq_d_3_3_99 = ((_wbseq_d_3_3_98 | (_st_ready_40 & req_st_we_6_6)) | ((_st_ready_40 & (~req_st_we_6_6)) & req_st_we_5_5))
    _wbseq_d_3_3_100 = ((_wbseq_d_3_3_99 | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & req_st_we_4_4)) | (((_st_ready_40 & (~req_st_we_6_6)) & (~req_st_we_5_5)) & (~req_st_we_4_4)))
    _wbseq_d_3_3_101 = (_wbseq_d_3_3_100 | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _wbseq_d_3_3_102 = ((_wbseq_d_3_3_101 | (_wb_stb_22 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_3_3_103 = (_wbseq_d_3_3_102 | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & (~wbseq_q[0])) & req_st_we_6_6) & wb_ack))
    _wbseq_d_3_3_104 = (((_wbseq_d_3_3_103 | (_wb_stb_25 & wb_ack)) | ((_wb_stb_26 & req_st_we_4_4) & wb_ack)) | ((_wb_stb_26 & (~req_st_we_4_4)) & wb_ack))
    _wbseq_d_3_3_105 = (_wbseq_d_3_3_104 | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)))
    _wbseq_d_3_3_106 = (_wbseq_d_3_3_105 | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & req_st_we_5_5) & wb_ack))
    _wbseq_d_3_3_107 = (((_wbseq_d_3_3_106 | (_wb_stb_29 & wb_ack)) | (_wb_stb_30 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _wbseq_d_3_3_108 = (_wbseq_d_3_3_107 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    _wbseq_d_3_3_109 = (_wbseq_d_3_3_108 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    _wbseq_d_3_3_110 = ((_wbseq_d_3_3_109 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    _wbseq_d_3_3_111 = (_wbseq_d_3_3_110 | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~cmdseq_idle)))
    wbseq_d_3_3 <= (_wbseq_d_3_3_111 | ((((wbseq_q[3] & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & cmdseq_idle))
    wbseq_d <= cat(wbseq_d_3_3, wbseq_d_2_2, wbseq_d_1_1, wbseq_d_0_0)
    _dat_sel_0_0_112 = ((((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & (~wbseq_q[1])) & wbseq_q[0]) & wb_ack))
    _dat_sel_0_0_113 = ((_dat_sel_0_0_112 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | _wb_stb_18)
    _dat_sel_0_0_114 = ((_dat_sel_0_0_113 | _wb_stb_20) | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _dat_sel_0_0_115 = ((_dat_sel_0_0_114 | (_wb_stb_22 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & (~wb_ack)))
    _dat_sel_0_0_116 = (_dat_sel_0_0_115 | (((((wbseq_q[3] & (~wbseq_q[2])) & (~wbseq_q[1])) & wbseq_q[0]) & req_st_we_5_5) & wb_ack))
    _dat_sel_0_0_117 = (((_dat_sel_0_0_116 | (_wb_stb_29 & wb_ack)) | (_wb_stb_30 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack)))
    dat_sel_0_0 <= (_dat_sel_0_0_117 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    _dat_sel_1_1_118 = ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)) | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & (~wbseq_q[0])) & wb_ack))
    _dat_sel_1_1_119 = ((_dat_sel_1_1_118 | (((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | _wb_stb_18)
    _dat_sel_1_1_120 = ((_dat_sel_1_1_119 | _wb_stb_20) | ((((((~wbseq_q[3]) & wbseq_q[2]) & wbseq_q[1]) & wbseq_q[0]) & req_ieq1) & wb_ack))
    _dat_sel_1_1_121 = ((_dat_sel_1_1_120 | (_wb_stb_22 & wb_ack)) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~wb_ack)))
    _dat_sel_1_1_122 = (_dat_sel_1_1_121 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & req_st_we_4_4) & wb_ack))
    _dat_sel_1_1_123 = (_dat_sel_1_1_122 | (((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & (~wbseq_q[0])) & (~req_st_we_4_4)) & wb_ack))
    dat_sel_1_1 <= ((_dat_sel_1_1_123 | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & (~wb_ack))) | ((((wbseq_q[3] & (~wbseq_q[2])) & wbseq_q[1]) & wbseq_q[0]) & wb_ack))
    dat_sel <= cat(dat_sel_1_1, dat_sel_0_0)
  end
end

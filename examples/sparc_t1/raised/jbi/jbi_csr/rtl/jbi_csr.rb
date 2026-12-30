# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_csr.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/jbi/jbi_csr/rtl/jbi_csr.v:61 (fixed configuration)
class JbiCsr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_csr"
  end

  output :csr_csr_read_data, width: 64
  output :csr_jbi_config_port_pres, width: 7
  output :jbi_io_config_dtl, width: 2
  output :csr_jbi_config_arb_mode, width: 2
  output :csr_jbi_config2_iq_high, width: 4
  output :csr_jbi_config2_iq_low, width: 4
  output :csr_jbi_config2_max_rd, width: 2
  output :csr_jbi_config2_max_wris, width: 2
  output :csr_jbi_config2_max_wr, width: 4
  output :csr_jbi_config2_ord_wr
  output :csr_jbi_config2_ord_int
  output :csr_jbi_config2_ord_pio
  output :csr_jbi_config2_ord_rd
  output :csr_jbi_config2_max_pio, width: 4
  output :csr_16x65array_margin, width: 5
  output :csr_16x81array_margin, width: 5
  output :csr_jbi_debug_info_enb
  output :csr_jbi_debug_arb_tstamp_wrap, width: 7
  output :csr_jbi_debug_arb_alternate
  output :csr_jbi_debug_arb_hi_water, width: 5
  output :csr_jbi_debug_arb_lo_water, width: 5
  output :csr_jbi_debug_arb_data_arb
  output :csr_jbi_debug_arb_aggr_arb
  output :csr_jbi_debug_arb_max_wait, width: 10
  output :csr_jbi_debug_arb_alternate_set_l
  output :csr_jbi_err_inject_output
  output :csr_jbi_err_inject_input
  output :csr_jbi_err_inject_errtype
  output :csr_jbi_err_inject_xormask, width: 4
  output :csr_jbi_err_inject_count, width: 24
  output :csr_jbi_error_config_fe_enb
  output :csr_jbi_error_config_erren
  output :csr_jbi_error_config_sigen
  output :csr_jbi_log_enb_apar
  output :csr_jbi_log_enb_dpar_wr
  output :csr_jbi_log_enb_dpar_rd
  output :csr_jbi_log_enb_dpar_o
  output :csr_jbi_log_enb_rep_ue
  output :csr_jbi_log_enb_nonex_rd
  output :csr_jbi_log_enb_read_to
  output :csr_jbi_log_enb_err_cycle
  output :csr_jbi_log_enb_unexp_dr
  output :csr_int_req
  output :csr_dok_on
  output :csr_jbi_l2_timeout_timeval, width: 32
  output :csr_jbi_arb_timeout_timeval, width: 32
  output :csr_jbi_trans_timeout_timeval, width: 32
  output :csr_jbi_intr_timeout_timeval, width: 32
  output :csr_jbi_intr_timeout_rst_l
  output :csr_jbi_memsize_size, width: 8
  output :jbi_clk_tr
  input :ncio_csr_read_addr, width: 24
  input :ncio_csr_write
  input :ncio_csr_write_addr, width: 24
  input :ncio_csr_write_data, width: 64
  input :mout_port_4_present
  input :mout_port_5_present
  input :min_csr_inject_input_done
  input :mout_csr_inject_output_done
  input :min_csr_err_apar
  input :min_csr_err_adtype
  input :min_csr_err_dpar_wr
  input :min_csr_err_dpar_rd
  input :min_csr_err_dpar_o
  input :min_csr_err_rep_ue
  input :min_csr_err_illegal
  input :min_csr_err_unsupp
  input :min_csr_err_nonex_wr
  input :min_csr_err_nonex_rd
  input :min_csr_err_err_cycle
  input :min_csr_err_unexp_dr
  input :min_csr_err_unmap_wr
  input :ncio_csr_err_intr_to, width: 32
  input :min_csr_err_l2_to0
  input :min_csr_err_l2_to1
  input :min_csr_err_l2_to2
  input :min_csr_err_l2_to3
  input :mout_csr_err_cpar
  input :mout_csr_err_arb_to
  input :mout_csr_err_fatal, width: 2
  input :mout_csr_err_read_to
  input :min_csr_write_log_addr
  input :min_csr_log_addr_owner, width: 3
  input :min_csr_log_addr_adtype, width: 8
  input :min_csr_log_addr_ttype, width: 5
  input :min_csr_log_addr_addr, width: 43
  input :min_csr_log_ctl_owner, width: 3
  input :min_csr_log_ctl_parity, width: 4
  input :min_csr_log_ctl_adtype0, width: 8
  input :min_csr_log_ctl_adtype1, width: 8
  input :min_csr_log_ctl_adtype2, width: 8
  input :min_csr_log_ctl_adtype3, width: 8
  input :min_csr_log_ctl_adtype4, width: 8
  input :min_csr_log_ctl_adtype5, width: 8
  input :min_csr_log_ctl_adtype6, width: 8
  input :min_csr_log_data0, width: 64
  input :min_csr_log_data1, width: 64
  input :mout_csr_jbi_log_par_jpar
  input :mout_csr_jbi_log_par_jpack5, width: 3
  input :mout_csr_jbi_log_par_jpack4, width: 3
  input :mout_csr_jbi_log_par_jpack1, width: 3
  input :mout_csr_jbi_log_par_jpack0, width: 3
  input :mout_csr_jbi_log_par_jreq, width: 7
  input :jbi_log_arb_myreq, width: 3
  input :jbi_log_arb_reqtype, width: 3
  input :jbi_log_arb_aok, width: 7
  input :jbi_log_arb_dok, width: 7
  input :jbi_log_arb_jreq, width: 7
  input :min_csr_perf_dma_rd_in
  input :min_csr_perf_dma_rd_latency, width: 5
  input :min_csr_perf_dma_wr
  input :min_csr_perf_dma_wr8
  input :min_csr_perf_blk_q0, width: 4
  input :min_csr_perf_blk_q1, width: 4
  input :min_csr_perf_blk_q2, width: 4
  input :min_csr_perf_blk_q3, width: 4
  input :ncio_csr_perf_pio_rd_out
  input :ncio_csr_perf_pio_wr
  input :ncio_csr_perf_pio_rd_latency, width: 5
  input :mout_perf_aok_off
  input :mout_perf_dok_off
  input :clk
  input :rst_l
  input :ctu_jbi_fst_rst_l
  input :sehold

  wire :jbi_error_log, width: 64
  wire :jbi_log_enb, width: 64
  wire :jbi_error_log_read_data, width: 64
  wire :write_jbi_config
  wire :next_fst_rst_presync
  wire :fst_rst_presync
  wire :next_fst_rst_sync
  wire :fst_rst_sync
  wire :write_jbi_config_48_49
  wire :jbi_config_reg_din, width: 2
  wire :jbi_config, width: 64
  wire :jbi_config_read_data, width: 64
  wire :write_jbi_config2
  wire :jbi_config2, width: 64
  wire :jbi_config2_read_data, width: 64
  wire :write_jbi_int_mrgn
  wire :jbi_int_mrgn, width: 64
  wire :jbi_int_mrgn_read_data, width: 64
  wire :write_jbi_debug
  wire :jbi_debug, width: 64
  wire :jbi_debug_read_data, width: 64
  wire :write_jbi_debug_arb
  wire :jbi_debug_arb, width: 64
  wire :jbi_debug_arb_read_data, width: 64
  wire :write_jbi_err_inject
  wire :jbi_err_inject_input_rst_l
  wire :jbi_err_inject_output_rst_l
  wire :jbi_err_inject, width: 31
  wire :jbi_err_inject_read_data, width: 64
  wire :write_jbi_error_config
  wire :jbi_error_config, width: 64
  wire :jbi_error_config_read_data, width: 64
  wire :write_jbi_error_log
  wire :csr_err_l2_to
  wire :csr_err_intr_to
  wire :log_any_seen
  wire :log_fatal_seen
  wire :set_error_log28
  wire :set_error_log27
  wire :set_error_log26
  wire :set_error_log25
  wire :set_error_log24
  wire :set_error_log17
  wire :set_error_log16
  wire :set_error_log15
  wire :set_error_log14
  wire :set_error_log13
  wire :set_error_log12
  wire :set_error_log11
  wire :set_error_log10
  wire :set_error_log9
  wire :set_error_log8
  wire :set_error_log5
  wire :set_error_log4
  wire :set_error_log2
  wire :set_error_log1
  wire :set_error_log0
  wire :write_jbi_error_ovf
  wire :set_error_ovf28
  wire :set_error_ovf27
  wire :set_error_ovf26
  wire :set_error_ovf25
  wire :set_error_ovf24
  wire :set_error_ovf17
  wire :set_error_ovf16
  wire :set_error_ovf15
  wire :set_error_ovf14
  wire :set_error_ovf13
  wire :set_error_ovf12
  wire :set_error_ovf11
  wire :set_error_ovf10
  wire :set_error_ovf9
  wire :set_error_ovf8
  wire :set_error_ovf5
  wire :set_error_ovf4
  wire :set_error_ovf2
  wire :set_error_ovf1
  wire :set_error_ovf0
  wire :jbi_error_ovf, width: 64
  wire :jbi_error_ovf_read_data, width: 64
  wire :write_jbi_log_enb
  wire :jbi_log_enb_read_data, width: 64
  wire :write_jbi_sig_enb
  wire :jbi_sig_enb, width: 64
  wire :jbi_sig_enb_read_data, width: 64
  wire :next_jbi_clk_tr
  wire :next_csr_dok_on
  wire :ad_fatal_err
  wire :ad_uncorr_err
  wire :write_jbi_log_addr
  wire :jbi_log_addr, width: 64
  wire :jbi_log_addr_read_data, width: 64
  wire :write_jbi_log_ctl
  wire :jbi_log_ctrl, width: 64
  wire :jbi_log_ctrl_read_data, width: 64
  wire :write_jbi_log_data0_addr
  wire :jbi_log_data0, width: 64
  wire :jbi_log_data0_read_data, width: 64
  wire :write_jbi_log_data1_addr
  wire :jbi_log_data1, width: 64
  wire :jbi_log_data1_read_data, width: 64
  wire :jbi_log_par_reg_wr
  wire :jbi_log_par, width: 64
  wire :jbi_log_par_read_data, width: 64
  wire :write_jbi_log_nack
  wire :log_nack_enb
  wire :set_log_nack_reg31
  wire :set_log_nack_reg30
  wire :set_log_nack_reg29
  wire :set_log_nack_reg28
  wire :set_log_nack_reg27
  wire :set_log_nack_reg26
  wire :set_log_nack_reg25
  wire :set_log_nack_reg24
  wire :set_log_nack_reg23
  wire :set_log_nack_reg22
  wire :set_log_nack_reg21
  wire :set_log_nack_reg20
  wire :set_log_nack_reg19
  wire :set_log_nack_reg18
  wire :set_log_nack_reg17
  wire :set_log_nack_reg16
  wire :set_log_nack_reg15
  wire :set_log_nack_reg14
  wire :set_log_nack_reg13
  wire :set_log_nack_reg12
  wire :set_log_nack_reg11
  wire :set_log_nack_reg10
  wire :set_log_nack_reg9
  wire :set_log_nack_reg8
  wire :set_log_nack_reg7
  wire :set_log_nack_reg6
  wire :set_log_nack_reg5
  wire :set_log_nack_reg4
  wire :set_log_nack_reg3
  wire :set_log_nack_reg2
  wire :set_log_nack_reg1
  wire :set_log_nack_reg0
  wire :jbi_log_nack, width: 64
  wire :jbi_log_nack_read_data, width: 64
  wire :jbi_log_arb, width: 64
  wire :jbi_log_arb_reg_wr
  wire :jbi_log_arb_read_data, width: 64
  wire :write_jbi_l2_timeout
  wire :jbi_l2_timeout, width: 64
  wire :jbi_l2_timeout_read_data, width: 64
  wire :write_jbi_arb_timeout
  wire :jbi_arb_timeout, width: 64
  wire :jbi_arb_timeout_read_data, width: 64
  wire :write_jbi_trans_timeout
  wire :jbi_trans_timeout, width: 64
  wire :jbi_trans_timeout_read_data, width: 64
  wire :write_jbi_intr_timeout
  wire :jbi_intr_timeout, width: 64
  wire :jbi_intr_timeout_read_data, width: 64
  wire :write_jbi_memsize
  wire :jbi_memsize, width: 64
  wire :jbi_memsize_read_data, width: 64
  wire :write_jbi_perf_ctl
  wire :jbi_perf_ctl, width: 8
  wire :jbi_perf_ctl_read_data, width: 64
  wire :jbi_perf_event_sel1, width: 4
  wire :jbi_perf_event_sel0, width: 4
  wire :incr_perf_count1
  wire :incr_perf_count0
  wire :write_jbi_perf_count
  wire :write_jbi_perf_count_sticky1
  wire :write_jbi_perf_count1
  wire :write_jbi_perf_count_sticky0
  wire :write_jbi_perf_count0
  wire :jbi_perf_count_sticky1
  wire :jbi_perf_count1, width: 31
  wire :jbi_perf_count_sticky0
  wire :jbi_perf_count0, width: 31
  wire :next_jbi_perf_count_sticky1
  wire :next_jbi_perf_count1, width: 31
  wire :next_jbi_perf_count_sticky0
  wire :next_jbi_perf_count0, width: 31
  wire :jbi_perf_count_read_data, width: 64
  wire :csr_perf_blk_q_s00, width: 4
  wire :csr_perf_blk_q_s01, width: 4
  wire :csr_perf_blk_q_co00
  wire :csr_perf_blk_q_co01
  wire :csr_perf_blk_q_s1, width: 5
  wire :csr_perf_blk_q_co1
  wire :csr_perf_blk_q, width: 6
  wire :jbi_config_reg_50_din
  wire :jbi_config_reg_50_q
  wire :jbi_config_reg_49_48_q, width: 2
  wire :jbi_config_reg_47_46_din, width: 2
  wire :jbi_config_reg_47_46_q, width: 2
  wire :jbi_config_reg_45_44_q, width: 2
  wire :jbi_config_reg_45_44_din, width: 2
  wire :jbi_config_reg_39_38_din, width: 2
  wire :jbi_config_reg_39_38_q, width: 2
  wire :jbi_config_reg_31_28_din, width: 4
  wire :jbi_config_reg_31_28_q, width: 4
  wire :jbi_config_reg_27_22_din, width: 6
  wire :jbi_config_reg_27_22_q, width: 6
  wire :jbi_config_reg_1_0_din, width: 2
  wire :jbi_config_reg_1_0_q, width: 2
  wire :jbi_config2_reg_31_din
  wire :jbi_config2_reg_31_q
  wire :jbi_config2_reg_30_28_q, width: 3
  wire :jbi_config2_reg_30_28_din, width: 3
  wire :jbi_config2_reg_27_24_din, width: 4
  wire :jbi_config2_reg_27_24_q, width: 4
  wire :jbi_config2_reg_21_20_din, width: 2
  wire :jbi_config2_reg_21_20_q, width: 2
  wire :jbi_config2_reg_17_16_din, width: 2
  wire :jbi_config2_reg_17_16_q, width: 2
  wire :jbi_config2_reg_15_12_din, width: 4
  wire :jbi_config2_reg_15_12_q, width: 4
  wire :jbi_config2_reg_11_din
  wire :jbi_config2_reg_11_q
  wire :jbi_config2_reg_10_din
  wire :jbi_config2_reg_10_q
  wire :jbi_config2_reg_9_din
  wire :jbi_config2_reg_9_q
  wire :jbi_config2_reg_8_din
  wire :jbi_config2_reg_8_q
  wire :jbi_config2_reg_3_0_din, width: 4
  wire :jbi_config2_reg_3_0_q, width: 4
  wire :jbi_int_mrgn_reg_0_q
  wire :jbi_int_mrgn_reg_0_din
  wire :jbi_int_mrgn_reg_1_din
  wire :jbi_int_mrgn_reg_1_q
  wire :jbi_int_mrgn_reg_2_q
  wire :jbi_int_mrgn_reg_2_din
  wire :jbi_int_mrgn_reg_3_din
  wire :jbi_int_mrgn_reg_3_q
  wire :jbi_int_mrgn_reg_4_q
  wire :jbi_int_mrgn_reg_4_din
  wire :jbi_int_mrgn_reg_8_q
  wire :jbi_int_mrgn_reg_8_din
  wire :jbi_int_mrgn_reg_9_din
  wire :jbi_int_mrgn_reg_9_q
  wire :jbi_int_mrgn_reg_10_q
  wire :jbi_int_mrgn_reg_10_din
  wire :jbi_int_mrgn_reg_11_din
  wire :jbi_int_mrgn_reg_11_q
  wire :jbi_int_mrgn_reg_12_q
  wire :jbi_int_mrgn_reg_12_din
  wire :jbi_debug_reg_0_din
  wire :jbi_debug_reg_0_q
  wire :jbi_debug_arb_reg_31_25_q, width: 7
  wire :jbi_debug_arb_reg_31_25_din, width: 7
  wire :jbi_debug_arb_reg_24_din
  wire :jbi_debug_arb_reg_24_q
  wire :jbi_debug_arb_reg_22_21_q, width: 2
  wire :jbi_debug_arb_reg_22_21_din, width: 2
  wire :jbi_debug_arb_reg_20_18_din, width: 3
  wire :jbi_debug_arb_reg_20_18_q, width: 3
  wire :jbi_debug_arb_reg_16_q
  wire :jbi_debug_arb_reg_16_din
  wire :jbi_debug_arb_reg_15_12_din, width: 4
  wire :jbi_debug_arb_reg_15_12_q, width: 4
  wire :jbi_debug_arb_reg_11_q
  wire :jbi_debug_arb_reg_11_din
  wire :jbi_debug_arb_reg_10_din
  wire :jbi_debug_arb_reg_10_q
  wire :jbi_debug_arb_reg_9_q
  wire :jbi_debug_arb_reg_9_din
  wire :jbi_debug_arb_reg_8_0_din, width: 9
  wire :jbi_debug_arb_reg_8_0_q, width: 9
  wire :jbi_err_inject_reg_30_din
  wire :jbi_err_inject_reg_30_q
  wire :jbi_err_inject_reg_29_din
  wire :jbi_err_inject_reg_29_q
  wire :jbi_err_inject_reg_28_din
  wire :jbi_err_inject_reg_28_q
  wire :jbi_err_inject_reg_27_24_din, width: 4
  wire :jbi_err_inject_reg_27_24_q, width: 4
  wire :jbi_err_inject_reg_23_0_din, width: 24
  wire :jbi_err_inject_reg_23_0_q, width: 24
  wire :jbi_error_config_reg_4_din
  wire :jbi_error_config_reg_4_q
  wire :jbi_error_config_reg_3_din
  wire :jbi_error_config_reg_3_q
  wire :jbi_error_config_reg_2_din
  wire :jbi_error_config_reg_2_q
  wire :jbi_error_log_reg_28_din
  wire :jbi_error_log_reg_28_rst_l
  wire :jbi_error_log_reg_28_q
  wire :jbi_error_log_reg_27_din
  wire :jbi_error_log_reg_27_rst_l
  wire :jbi_error_log_reg_27_q
  wire :jbi_error_log_reg_26_din
  wire :jbi_error_log_reg_26_rst_l
  wire :jbi_error_log_reg_26_q
  wire :jbi_error_log_reg_25_din
  wire :jbi_error_log_reg_25_rst_l
  wire :jbi_error_log_reg_25_q
  wire :jbi_error_log_reg_24_din
  wire :jbi_error_log_reg_24_rst_l
  wire :jbi_error_log_reg_24_q
  wire :jbi_error_log_reg_17_din
  wire :jbi_error_log_reg_17_rst_l
  wire :jbi_error_log_reg_17_q
  wire :jbi_error_log_reg_16_din
  wire :jbi_error_log_reg_16_rst_l
  wire :jbi_error_log_reg_16_q
  wire :jbi_error_log_reg_15_din
  wire :jbi_error_log_reg_15_rst_l
  wire :jbi_error_log_reg_15_q
  wire :jbi_error_log_reg_14_din
  wire :jbi_error_log_reg_14_rst_l
  wire :jbi_error_log_reg_14_q
  wire :jbi_error_log_reg_13_din
  wire :jbi_error_log_reg_13_rst_l
  wire :jbi_error_log_reg_13_q
  wire :jbi_error_log_reg_12_din
  wire :jbi_error_log_reg_12_rst_l
  wire :jbi_error_log_reg_12_q
  wire :jbi_error_log_reg_11_din
  wire :jbi_error_log_reg_11_rst_l
  wire :jbi_error_log_reg_11_q
  wire :jbi_error_log_reg_10_din
  wire :jbi_error_log_reg_10_rst_l
  wire :jbi_error_log_reg_10_q
  wire :jbi_error_log_reg_9_din
  wire :jbi_error_log_reg_9_rst_l
  wire :jbi_error_log_reg_9_q
  wire :jbi_error_log_reg_8_din
  wire :jbi_error_log_reg_8_rst_l
  wire :jbi_error_log_reg_8_q
  wire :jbi_error_log_reg_5_din
  wire :jbi_error_log_reg_5_rst_l
  wire :jbi_error_log_reg_5_q
  wire :jbi_error_log_reg_4_din
  wire :jbi_error_log_reg_4_rst_l
  wire :jbi_error_log_reg_4_q
  wire :jbi_error_log_reg_2_din
  wire :jbi_error_log_reg_2_rst_l
  wire :jbi_error_log_reg_2_q
  wire :jbi_error_log_reg_1_din
  wire :jbi_error_log_reg_1_rst_l
  wire :jbi_error_log_reg_1_q
  wire :jbi_error_log_reg_0_din
  wire :jbi_error_log_reg_0_rst_l
  wire :jbi_error_log_reg_0_q
  wire :jbi_error_ovf_reg_28_din
  wire :jbi_error_ovf_reg_28_rst_l
  wire :jbi_error_ovf_reg_28_q
  wire :jbi_error_ovf_reg_27_din
  wire :jbi_error_ovf_reg_27_rst_l
  wire :jbi_error_ovf_reg_27_q
  wire :jbi_error_ovf_reg_26_din
  wire :jbi_error_ovf_reg_26_rst_l
  wire :jbi_error_ovf_reg_26_q
  wire :jbi_error_ovf_reg_25_din
  wire :jbi_error_ovf_reg_25_rst_l
  wire :jbi_error_ovf_reg_25_q
  wire :jbi_error_ovf_reg_24_din
  wire :jbi_error_ovf_reg_24_rst_l
  wire :jbi_error_ovf_reg_24_q
  wire :jbi_error_ovf_reg_17_din
  wire :jbi_error_ovf_reg_17_rst_l
  wire :jbi_error_ovf_reg_17_q
  wire :jbi_error_ovf_reg_16_din
  wire :jbi_error_ovf_reg_16_rst_l
  wire :jbi_error_ovf_reg_16_q
  wire :jbi_error_ovf_reg_15_din
  wire :jbi_error_ovf_reg_15_rst_l
  wire :jbi_error_ovf_reg_15_q
  wire :jbi_error_ovf_reg_14_din
  wire :jbi_error_ovf_reg_14_rst_l
  wire :jbi_error_ovf_reg_14_q
  wire :jbi_error_ovf_reg_13_din
  wire :jbi_error_ovf_reg_13_rst_l
  wire :jbi_error_ovf_reg_13_q
  wire :jbi_error_ovf_reg_12_din
  wire :jbi_error_ovf_reg_12_rst_l
  wire :jbi_error_ovf_reg_12_q
  wire :jbi_error_ovf_reg_11_din
  wire :jbi_error_ovf_reg_11_rst_l
  wire :jbi_error_ovf_reg_11_q
  wire :jbi_error_ovf_reg_10_din
  wire :jbi_error_ovf_reg_10_rst_l
  wire :jbi_error_ovf_reg_10_q
  wire :jbi_error_ovf_reg_9_din
  wire :jbi_error_ovf_reg_9_rst_l
  wire :jbi_error_ovf_reg_9_q
  wire :jbi_error_ovf_reg_8_din
  wire :jbi_error_ovf_reg_8_rst_l
  wire :jbi_error_ovf_reg_8_q
  wire :jbi_error_ovf_reg_5_din
  wire :jbi_error_ovf_reg_5_rst_l
  wire :jbi_error_ovf_reg_5_q
  wire :jbi_error_ovf_reg_4_din
  wire :jbi_error_ovf_reg_4_rst_l
  wire :jbi_error_ovf_reg_4_q
  wire :jbi_error_ovf_reg_2_din
  wire :jbi_error_ovf_reg_2_rst_l
  wire :jbi_error_ovf_reg_2_q
  wire :jbi_error_ovf_reg_1_din
  wire :jbi_error_ovf_reg_1_rst_l
  wire :jbi_error_ovf_reg_1_q
  wire :jbi_error_ovf_reg_0_din
  wire :jbi_error_ovf_reg_0_rst_l
  wire :jbi_error_ovf_reg_0_q
  wire :jbi_log_enb_reg_28_din
  wire :jbi_log_enb_reg_28_q
  wire :jbi_log_enb_reg_27_din
  wire :jbi_log_enb_reg_27_q
  wire :jbi_log_enb_reg_26_din
  wire :jbi_log_enb_reg_26_q
  wire :jbi_log_enb_reg_25_din
  wire :jbi_log_enb_reg_25_q
  wire :jbi_log_enb_reg_24_din
  wire :jbi_log_enb_reg_24_q
  wire :jbi_log_enb_reg_17_din
  wire :jbi_log_enb_reg_17_q
  wire :jbi_log_enb_reg_16_din
  wire :jbi_log_enb_reg_16_q
  wire :jbi_log_enb_reg_15_din
  wire :jbi_log_enb_reg_15_q
  wire :jbi_log_enb_reg_14_din
  wire :jbi_log_enb_reg_14_q
  wire :jbi_log_enb_reg_13_din
  wire :jbi_log_enb_reg_13_q
  wire :jbi_log_enb_reg_12_din
  wire :jbi_log_enb_reg_12_q
  wire :jbi_log_enb_reg_11_din
  wire :jbi_log_enb_reg_11_q
  wire :jbi_log_enb_reg_10_din
  wire :jbi_log_enb_reg_10_q
  wire :jbi_log_enb_reg_9_din
  wire :jbi_log_enb_reg_9_q
  wire :jbi_log_enb_reg_8_din
  wire :jbi_log_enb_reg_8_q
  wire :jbi_log_enb_reg_5_din
  wire :jbi_log_enb_reg_5_q
  wire :jbi_log_enb_reg_4_din
  wire :jbi_log_enb_reg_4_q
  wire :jbi_log_enb_reg_2_din
  wire :jbi_log_enb_reg_2_q
  wire :jbi_log_enb_reg_1_din
  wire :jbi_log_enb_reg_1_q
  wire :jbi_log_enb_reg_0_din
  wire :jbi_log_enb_reg_0_q
  wire :jbi_sig_enb_reg_28_din
  wire :jbi_sig_enb_reg_28_q
  wire :jbi_sig_enb_reg_27_din
  wire :jbi_sig_enb_reg_27_q
  wire :jbi_sig_enb_reg_26_din
  wire :jbi_sig_enb_reg_26_q
  wire :jbi_sig_enb_reg_25_din
  wire :jbi_sig_enb_reg_25_q
  wire :jbi_sig_enb_reg_24_din
  wire :jbi_sig_enb_reg_24_q
  wire :jbi_sig_enb_reg_17_din
  wire :jbi_sig_enb_reg_17_q
  wire :jbi_sig_enb_reg_16_din
  wire :jbi_sig_enb_reg_16_q
  wire :jbi_sig_enb_reg_15_din
  wire :jbi_sig_enb_reg_15_q
  wire :jbi_sig_enb_reg_14_din
  wire :jbi_sig_enb_reg_14_q
  wire :jbi_sig_enb_reg_13_din
  wire :jbi_sig_enb_reg_13_q
  wire :jbi_sig_enb_reg_12_din
  wire :jbi_sig_enb_reg_12_q
  wire :jbi_sig_enb_reg_11_din
  wire :jbi_sig_enb_reg_11_q
  wire :jbi_sig_enb_reg_10_din
  wire :jbi_sig_enb_reg_10_q
  wire :jbi_sig_enb_reg_9_din
  wire :jbi_sig_enb_reg_9_q
  wire :jbi_sig_enb_reg_8_din
  wire :jbi_sig_enb_reg_8_q
  wire :jbi_sig_enb_reg_5_din
  wire :jbi_sig_enb_reg_5_q
  wire :jbi_sig_enb_reg_4_din
  wire :jbi_sig_enb_reg_4_q
  wire :jbi_sig_enb_reg_2_din
  wire :jbi_sig_enb_reg_2_q
  wire :jbi_sig_enb_reg_1_din
  wire :jbi_sig_enb_reg_1_q
  wire :jbi_sig_enb_reg_0_din
  wire :jbi_sig_enb_reg_0_q
  wire :jbi_log_addr_reg_63_61_q, width: 3
  wire :jbi_log_addr_reg_55_48_q, width: 8
  wire :jbi_log_addr_reg_47_43_q, width: 5
  wire :jbi_log_addr_reg_42_0_q, width: 43
  wire :jbi_log_ctrl_reg_63_61_q, width: 3
  wire :jbi_log_ctrl_reg_59_56_q, width: 4
  wire :jbi_log_ctrl_reg_55_48_q, width: 8
  wire :jbi_log_ctrl_reg_47_40_q, width: 8
  wire :jbi_log_ctrl_reg_39_32_q, width: 8
  wire :jbi_log_ctrl_reg_31_24_q, width: 8
  wire :jbi_log_ctrl_reg_23_16_q, width: 8
  wire :jbi_log_ctrl_reg_15_8_q, width: 8
  wire :jbi_log_ctrl_reg_7_0_q, width: 8
  wire :jbi_log_data0_reg_63_0_q, width: 64
  wire :jbi_log_data1_reg_63_0_q, width: 64
  wire :jbi_log_par_reg_63_61_q
  wire :jbi_log_par_reg_59_56_q, width: 3
  wire :jbi_log_par_reg_55_48_q, width: 3
  wire :jbi_log_par_reg_47_40_q, width: 3
  wire :jbi_log_par_reg_39_32_q, width: 3
  wire :jbi_log_par_reg_6_0_q, width: 7
  wire :jbi_log_nack_reg_31_din
  wire :jbi_log_nack_reg_31_rst_l
  wire :jbi_log_nack_reg_31_q
  wire :jbi_log_nack_reg_30_din
  wire :jbi_log_nack_reg_30_rst_l
  wire :jbi_log_nack_reg_30_q
  wire :jbi_log_nack_reg_29_din
  wire :jbi_log_nack_reg_29_rst_l
  wire :jbi_log_nack_reg_29_q
  wire :jbi_log_nack_reg_28_din
  wire :jbi_log_nack_reg_28_rst_l
  wire :jbi_log_nack_reg_28_q
  wire :jbi_log_nack_reg_27_din
  wire :jbi_log_nack_reg_27_rst_l
  wire :jbi_log_nack_reg_27_q
  wire :jbi_log_nack_reg_26_din
  wire :jbi_log_nack_reg_26_rst_l
  wire :jbi_log_nack_reg_26_q
  wire :jbi_log_nack_reg_25_din
  wire :jbi_log_nack_reg_25_rst_l
  wire :jbi_log_nack_reg_25_q
  wire :jbi_log_nack_reg_24_din
  wire :jbi_log_nack_reg_24_rst_l
  wire :jbi_log_nack_reg_24_q
  wire :jbi_log_nack_reg_23_din
  wire :jbi_log_nack_reg_23_rst_l
  wire :jbi_log_nack_reg_23_q
  wire :jbi_log_nack_reg_22_din
  wire :jbi_log_nack_reg_22_rst_l
  wire :jbi_log_nack_reg_22_q
  wire :jbi_log_nack_reg_21_din
  wire :jbi_log_nack_reg_21_rst_l
  wire :jbi_log_nack_reg_21_q
  wire :jbi_log_nack_reg_20_din
  wire :jbi_log_nack_reg_20_rst_l
  wire :jbi_log_nack_reg_20_q
  wire :jbi_log_nack_reg_19_din
  wire :jbi_log_nack_reg_19_rst_l
  wire :jbi_log_nack_reg_19_q
  wire :jbi_log_nack_reg_18_din
  wire :jbi_log_nack_reg_18_rst_l
  wire :jbi_log_nack_reg_18_q
  wire :jbi_log_nack_reg_17_din
  wire :jbi_log_nack_reg_17_rst_l
  wire :jbi_log_nack_reg_17_q
  wire :jbi_log_nack_reg_16_din
  wire :jbi_log_nack_reg_16_rst_l
  wire :jbi_log_nack_reg_16_q
  wire :jbi_log_nack_reg_15_din
  wire :jbi_log_nack_reg_15_rst_l
  wire :jbi_log_nack_reg_15_q
  wire :jbi_log_nack_reg_14_din
  wire :jbi_log_nack_reg_14_rst_l
  wire :jbi_log_nack_reg_14_q
  wire :jbi_log_nack_reg_13_din
  wire :jbi_log_nack_reg_13_rst_l
  wire :jbi_log_nack_reg_13_q
  wire :jbi_log_nack_reg_12_din
  wire :jbi_log_nack_reg_12_rst_l
  wire :jbi_log_nack_reg_12_q
  wire :jbi_log_nack_reg_11_din
  wire :jbi_log_nack_reg_11_rst_l
  wire :jbi_log_nack_reg_11_q
  wire :jbi_log_nack_reg_10_din
  wire :jbi_log_nack_reg_10_rst_l
  wire :jbi_log_nack_reg_10_q
  wire :jbi_log_nack_reg_9_din
  wire :jbi_log_nack_reg_9_rst_l
  wire :jbi_log_nack_reg_9_q
  wire :jbi_log_nack_reg_8_din
  wire :jbi_log_nack_reg_8_rst_l
  wire :jbi_log_nack_reg_8_q
  wire :jbi_log_nack_reg_7_din
  wire :jbi_log_nack_reg_7_rst_l
  wire :jbi_log_nack_reg_7_q
  wire :jbi_log_nack_reg_6_din
  wire :jbi_log_nack_reg_6_rst_l
  wire :jbi_log_nack_reg_6_q
  wire :jbi_log_nack_reg_5_din
  wire :jbi_log_nack_reg_5_rst_l
  wire :jbi_log_nack_reg_5_q
  wire :jbi_log_nack_reg_4_din
  wire :jbi_log_nack_reg_4_rst_l
  wire :jbi_log_nack_reg_4_q
  wire :jbi_log_nack_reg_3_din
  wire :jbi_log_nack_reg_3_rst_l
  wire :jbi_log_nack_reg_3_q
  wire :jbi_log_nack_reg_2_din
  wire :jbi_log_nack_reg_2_rst_l
  wire :jbi_log_nack_reg_2_q
  wire :jbi_log_nack_reg_1_din
  wire :jbi_log_nack_reg_1_rst_l
  wire :jbi_log_nack_reg_1_q
  wire :jbi_log_nack_reg_0_din
  wire :jbi_log_nack_reg_0_rst_l
  wire :jbi_log_nack_reg_0_q
  wire :jbi_log_arb_reg_34_32_q, width: 3
  wire :jbi_log_arb_reg_26_24_q, width: 3
  wire :jbi_log_arb_reg_22_16_q, width: 7
  wire :jbi_log_arb_reg_14_8_q, width: 7
  wire :jbi_log_arb_reg_6_0_q, width: 7
  wire :jbi_l2_timeout_reg_31_0_din, width: 32
  wire :jbi_l2_timeout_reg_31_0_q, width: 32
  wire :jbi_arb_timeout_reg_31_0_din, width: 32
  wire :jbi_arb_timeout_reg_31_0_q, width: 32
  wire :jbi_trans_timeout_reg_31_0_din, width: 32
  wire :jbi_trans_timeout_reg_31_0_q, width: 32
  wire :jbi_intr_timeout_reg_31_0_din, width: 32
  wire :jbi_intr_timeout_reg_31_0_q, width: 32
  wire :jbi_memsize_reg_37_30_din, width: 8
  wire :jbi_memsize_reg_37_30_q, width: 8
  wire :jbi_perf_ctl_reg_7_4_din, width: 4
  wire :jbi_perf_ctl_reg_7_4_q, width: 4
  wire :jbi_perf_ctl_reg_3_0_din, width: 4
  wire :jbi_perf_ctl_reg_3_0_q, width: 4
  wire :u_add_csr_perf_blk_q_00_sum, width: 4
  wire :u_add_csr_perf_blk_q_00_cin
  wire :u_add_csr_perf_blk_q_01_sum, width: 4
  wire :u_add_csr_perf_blk_q_01_cin
  wire :u_add_csr_perf_blk_q_1_oper1, width: 5
  wire :u_add_csr_perf_blk_q_1_oper2, width: 5
  wire :u_add_csr_perf_blk_q_1_cin

  instance :fst_rst_presync_reg, DffNs, SIZE: 1
  port :next_fst_rst_presync => [:fst_rst_presync_reg, :din]
  port :clk => [:fst_rst_presync_reg, :clk]
  port [:fst_rst_presync_reg, :q] => :fst_rst_presync

  instance :fst_rst_sync_reg, DffNs, SIZE: 1
  port :next_fst_rst_sync => [:fst_rst_sync_reg, :din]
  port :clk => [:fst_rst_sync_reg, :clk]
  port [:fst_rst_sync_reg, :q] => :fst_rst_sync

  instance :jbi_config_reg_50, DffrleNs28, SIZE: 1
  port :jbi_config_reg_50_din => [:jbi_config_reg_50, :din]
  port :rst_l => [:jbi_config_reg_50, :rst_l]
  port :write_jbi_config => [:jbi_config_reg_50, :en]
  port :clk => [:jbi_config_reg_50, :clk]
  port [:jbi_config_reg_50, :q] => :jbi_config_reg_50_q

  instance :jbi_config_reg_49_48, DffeNs12, SIZE: 2
  port :jbi_config_reg_din => [:jbi_config_reg_49_48, :din]
  port :write_jbi_config_48_49 => [:jbi_config_reg_49_48, :en]
  port :clk => [:jbi_config_reg_49_48, :clk]
  port [:jbi_config_reg_49_48, :q] => :jbi_config_reg_49_48_q

  instance :jbi_config_reg_47_46, DffrleNs34, SIZE: 2
  port :jbi_config_reg_47_46_din => [:jbi_config_reg_47_46, :din]
  port :rst_l => [:jbi_config_reg_47_46, :rst_l]
  port :write_jbi_config => [:jbi_config_reg_47_46, :en]
  port :clk => [:jbi_config_reg_47_46, :clk]
  port [:jbi_config_reg_47_46, :q] => :jbi_config_reg_47_46_q

  instance :jbi_config_reg_45_44, DffsleNs48, SIZE: 2
  port [:jbi_config_reg_45_44, :q] => :jbi_config_reg_45_44_q
  port :jbi_config_reg_45_44_din => [:jbi_config_reg_45_44, :din]
  port :write_jbi_config => [:jbi_config_reg_45_44, :en]
  port :rst_l => [:jbi_config_reg_45_44, :set_l]
  port :clk => [:jbi_config_reg_45_44, :clk]

  instance :jbi_config_reg_39_38, DffrleNs34, SIZE: 2
  port :jbi_config_reg_39_38_din => [:jbi_config_reg_39_38, :din]
  port :rst_l => [:jbi_config_reg_39_38, :rst_l]
  port :write_jbi_config => [:jbi_config_reg_39_38, :en]
  port :clk => [:jbi_config_reg_39_38, :clk]
  port [:jbi_config_reg_39_38, :q] => :jbi_config_reg_39_38_q

  instance :jbi_config_reg_31_28, DffeNs29, SIZE: 4
  port :jbi_config_reg_31_28_din => [:jbi_config_reg_31_28, :din]
  port :write_jbi_config => [:jbi_config_reg_31_28, :en]
  port :clk => [:jbi_config_reg_31_28, :clk]
  port [:jbi_config_reg_31_28, :q] => :jbi_config_reg_31_28_q

  instance :jbi_config_reg_27_22, DffeNs31, SIZE: 6
  port :jbi_config_reg_27_22_din => [:jbi_config_reg_27_22, :din]
  port :write_jbi_config => [:jbi_config_reg_27_22, :en]
  port :clk => [:jbi_config_reg_27_22, :clk]
  port [:jbi_config_reg_27_22, :q] => :jbi_config_reg_27_22_q

  instance :jbi_config_reg_1_0, DffrleNs34, SIZE: 2
  port :jbi_config_reg_1_0_din => [:jbi_config_reg_1_0, :din]
  port :rst_l => [:jbi_config_reg_1_0, :rst_l]
  port :write_jbi_config => [:jbi_config_reg_1_0, :en]
  port :clk => [:jbi_config_reg_1_0, :clk]
  port [:jbi_config_reg_1_0, :q] => :jbi_config_reg_1_0_q

  instance :jbi_config2_reg_31, DffrleNs28, SIZE: 1
  port :jbi_config2_reg_31_din => [:jbi_config2_reg_31, :din]
  port :rst_l => [:jbi_config2_reg_31, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_31, :en]
  port :clk => [:jbi_config2_reg_31, :clk]
  port [:jbi_config2_reg_31, :q] => :jbi_config2_reg_31_q

  instance :jbi_config2_reg_30_28, DffsleNs49, SIZE: 3
  port [:jbi_config2_reg_30_28, :q] => :jbi_config2_reg_30_28_q
  port :jbi_config2_reg_30_28_din => [:jbi_config2_reg_30_28, :din]
  port :write_jbi_config2 => [:jbi_config2_reg_30_28, :en]
  port :rst_l => [:jbi_config2_reg_30_28, :set_l]
  port :clk => [:jbi_config2_reg_30_28, :clk]

  instance :jbi_config2_reg_27_24, DffrleNs50, SIZE: 4
  port :jbi_config2_reg_27_24_din => [:jbi_config2_reg_27_24, :din]
  port :rst_l => [:jbi_config2_reg_27_24, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_27_24, :en]
  port :clk => [:jbi_config2_reg_27_24, :clk]
  port [:jbi_config2_reg_27_24, :q] => :jbi_config2_reg_27_24_q

  instance :jbi_config2_reg_21_20, DffrleNs34, SIZE: 2
  port :jbi_config2_reg_21_20_din => [:jbi_config2_reg_21_20, :din]
  port :rst_l => [:jbi_config2_reg_21_20, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_21_20, :en]
  port :clk => [:jbi_config2_reg_21_20, :clk]
  port [:jbi_config2_reg_21_20, :q] => :jbi_config2_reg_21_20_q

  instance :jbi_config2_reg_17_16, DffrleNs34, SIZE: 2
  port :jbi_config2_reg_17_16_din => [:jbi_config2_reg_17_16, :din]
  port :rst_l => [:jbi_config2_reg_17_16, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_17_16, :en]
  port :clk => [:jbi_config2_reg_17_16, :clk]
  port [:jbi_config2_reg_17_16, :q] => :jbi_config2_reg_17_16_q

  instance :jbi_config2_reg_15_12, DffrleNs50, SIZE: 4
  port :jbi_config2_reg_15_12_din => [:jbi_config2_reg_15_12, :din]
  port :rst_l => [:jbi_config2_reg_15_12, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_15_12, :en]
  port :clk => [:jbi_config2_reg_15_12, :clk]
  port [:jbi_config2_reg_15_12, :q] => :jbi_config2_reg_15_12_q

  instance :jbi_config2_reg_11, DffrleNs28, SIZE: 1
  port :jbi_config2_reg_11_din => [:jbi_config2_reg_11, :din]
  port :rst_l => [:jbi_config2_reg_11, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_11, :en]
  port :clk => [:jbi_config2_reg_11, :clk]
  port [:jbi_config2_reg_11, :q] => :jbi_config2_reg_11_q

  instance :jbi_config2_reg_10, DffrleNs28, SIZE: 1
  port :jbi_config2_reg_10_din => [:jbi_config2_reg_10, :din]
  port :rst_l => [:jbi_config2_reg_10, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_10, :en]
  port :clk => [:jbi_config2_reg_10, :clk]
  port [:jbi_config2_reg_10, :q] => :jbi_config2_reg_10_q

  instance :jbi_config2_reg_9, DffrleNs28, SIZE: 1
  port :jbi_config2_reg_9_din => [:jbi_config2_reg_9, :din]
  port :rst_l => [:jbi_config2_reg_9, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_9, :en]
  port :clk => [:jbi_config2_reg_9, :clk]
  port [:jbi_config2_reg_9, :q] => :jbi_config2_reg_9_q

  instance :jbi_config2_reg_8, DffrleNs28, SIZE: 1
  port :jbi_config2_reg_8_din => [:jbi_config2_reg_8, :din]
  port :rst_l => [:jbi_config2_reg_8, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_8, :en]
  port :clk => [:jbi_config2_reg_8, :clk]
  port [:jbi_config2_reg_8, :q] => :jbi_config2_reg_8_q

  instance :jbi_config2_reg_3_0, DffrleNs50, SIZE: 4
  port :jbi_config2_reg_3_0_din => [:jbi_config2_reg_3_0, :din]
  port :rst_l => [:jbi_config2_reg_3_0, :rst_l]
  port :write_jbi_config2 => [:jbi_config2_reg_3_0, :en]
  port :clk => [:jbi_config2_reg_3_0, :clk]
  port [:jbi_config2_reg_3_0, :q] => :jbi_config2_reg_3_0_q

  instance :jbi_int_mrgn_reg_0, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_0, :q] => :jbi_int_mrgn_reg_0_q
  port :jbi_int_mrgn_reg_0_din => [:jbi_int_mrgn_reg_0, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_0, :en]
  port :rst_l => [:jbi_int_mrgn_reg_0, :set_l]
  port :clk => [:jbi_int_mrgn_reg_0, :clk]

  instance :jbi_int_mrgn_reg_1, DffrleNs28, SIZE: 1
  port :jbi_int_mrgn_reg_1_din => [:jbi_int_mrgn_reg_1, :din]
  port :rst_l => [:jbi_int_mrgn_reg_1, :rst_l]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_1, :en]
  port :clk => [:jbi_int_mrgn_reg_1, :clk]
  port [:jbi_int_mrgn_reg_1, :q] => :jbi_int_mrgn_reg_1_q

  instance :jbi_int_mrgn_reg_2, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_2, :q] => :jbi_int_mrgn_reg_2_q
  port :jbi_int_mrgn_reg_2_din => [:jbi_int_mrgn_reg_2, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_2, :en]
  port :rst_l => [:jbi_int_mrgn_reg_2, :set_l]
  port :clk => [:jbi_int_mrgn_reg_2, :clk]

  instance :jbi_int_mrgn_reg_3, DffrleNs28, SIZE: 1
  port :jbi_int_mrgn_reg_3_din => [:jbi_int_mrgn_reg_3, :din]
  port :rst_l => [:jbi_int_mrgn_reg_3, :rst_l]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_3, :en]
  port :clk => [:jbi_int_mrgn_reg_3, :clk]
  port [:jbi_int_mrgn_reg_3, :q] => :jbi_int_mrgn_reg_3_q

  instance :jbi_int_mrgn_reg_4, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_4, :q] => :jbi_int_mrgn_reg_4_q
  port :jbi_int_mrgn_reg_4_din => [:jbi_int_mrgn_reg_4, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_4, :en]
  port :rst_l => [:jbi_int_mrgn_reg_4, :set_l]
  port :clk => [:jbi_int_mrgn_reg_4, :clk]

  instance :jbi_int_mrgn_reg_8, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_8, :q] => :jbi_int_mrgn_reg_8_q
  port :jbi_int_mrgn_reg_8_din => [:jbi_int_mrgn_reg_8, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_8, :en]
  port :rst_l => [:jbi_int_mrgn_reg_8, :set_l]
  port :clk => [:jbi_int_mrgn_reg_8, :clk]

  instance :jbi_int_mrgn_reg_9, DffrleNs28, SIZE: 1
  port :jbi_int_mrgn_reg_9_din => [:jbi_int_mrgn_reg_9, :din]
  port :rst_l => [:jbi_int_mrgn_reg_9, :rst_l]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_9, :en]
  port :clk => [:jbi_int_mrgn_reg_9, :clk]
  port [:jbi_int_mrgn_reg_9, :q] => :jbi_int_mrgn_reg_9_q

  instance :jbi_int_mrgn_reg_10, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_10, :q] => :jbi_int_mrgn_reg_10_q
  port :jbi_int_mrgn_reg_10_din => [:jbi_int_mrgn_reg_10, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_10, :en]
  port :rst_l => [:jbi_int_mrgn_reg_10, :set_l]
  port :clk => [:jbi_int_mrgn_reg_10, :clk]

  instance :jbi_int_mrgn_reg_11, DffrleNs28, SIZE: 1
  port :jbi_int_mrgn_reg_11_din => [:jbi_int_mrgn_reg_11, :din]
  port :rst_l => [:jbi_int_mrgn_reg_11, :rst_l]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_11, :en]
  port :clk => [:jbi_int_mrgn_reg_11, :clk]
  port [:jbi_int_mrgn_reg_11, :q] => :jbi_int_mrgn_reg_11_q

  instance :jbi_int_mrgn_reg_12, DffsleNs, SIZE: 1
  port [:jbi_int_mrgn_reg_12, :q] => :jbi_int_mrgn_reg_12_q
  port :jbi_int_mrgn_reg_12_din => [:jbi_int_mrgn_reg_12, :din]
  port :write_jbi_int_mrgn => [:jbi_int_mrgn_reg_12, :en]
  port :rst_l => [:jbi_int_mrgn_reg_12, :set_l]
  port :clk => [:jbi_int_mrgn_reg_12, :clk]

  instance :jbi_debug_reg_0, DffrleNs28, SIZE: 1
  port :jbi_debug_reg_0_din => [:jbi_debug_reg_0, :din]
  port :rst_l => [:jbi_debug_reg_0, :rst_l]
  port :write_jbi_debug => [:jbi_debug_reg_0, :en]
  port :clk => [:jbi_debug_reg_0, :clk]
  port [:jbi_debug_reg_0, :q] => :jbi_debug_reg_0_q

  instance :jbi_debug_arb_reg_31_25, DffsleNs51, SIZE: 7
  port [:jbi_debug_arb_reg_31_25, :q] => :jbi_debug_arb_reg_31_25_q
  port :jbi_debug_arb_reg_31_25_din => [:jbi_debug_arb_reg_31_25, :din]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_31_25, :en]
  port :rst_l => [:jbi_debug_arb_reg_31_25, :set_l]
  port :clk => [:jbi_debug_arb_reg_31_25, :clk]

  instance :jbi_debug_arb_reg_24, DffrleNs28, SIZE: 1
  port :jbi_debug_arb_reg_24_din => [:jbi_debug_arb_reg_24, :din]
  port :rst_l => [:jbi_debug_arb_reg_24, :rst_l]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_24, :en]
  port :clk => [:jbi_debug_arb_reg_24, :clk]
  port [:jbi_debug_arb_reg_24, :q] => :jbi_debug_arb_reg_24_q

  instance :jbi_debug_arb_reg_22_21, DffsleNs48, SIZE: 2
  port [:jbi_debug_arb_reg_22_21, :q] => :jbi_debug_arb_reg_22_21_q
  port :jbi_debug_arb_reg_22_21_din => [:jbi_debug_arb_reg_22_21, :din]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_22_21, :en]
  port :rst_l => [:jbi_debug_arb_reg_22_21, :set_l]
  port :clk => [:jbi_debug_arb_reg_22_21, :clk]

  instance :jbi_debug_arb_reg_20_18, DffrleNs52, SIZE: 3
  port :jbi_debug_arb_reg_20_18_din => [:jbi_debug_arb_reg_20_18, :din]
  port :rst_l => [:jbi_debug_arb_reg_20_18, :rst_l]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_20_18, :en]
  port :clk => [:jbi_debug_arb_reg_20_18, :clk]
  port [:jbi_debug_arb_reg_20_18, :q] => :jbi_debug_arb_reg_20_18_q

  instance :jbi_debug_arb_reg_16, DffsleNs, SIZE: 1
  port [:jbi_debug_arb_reg_16, :q] => :jbi_debug_arb_reg_16_q
  port :jbi_debug_arb_reg_16_din => [:jbi_debug_arb_reg_16, :din]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_16, :en]
  port :rst_l => [:jbi_debug_arb_reg_16, :set_l]
  port :clk => [:jbi_debug_arb_reg_16, :clk]

  instance :jbi_debug_arb_reg_15_12, DffrleNs50, SIZE: 4
  port :jbi_debug_arb_reg_15_12_din => [:jbi_debug_arb_reg_15_12, :din]
  port :rst_l => [:jbi_debug_arb_reg_15_12, :rst_l]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_15_12, :en]
  port :clk => [:jbi_debug_arb_reg_15_12, :clk]
  port [:jbi_debug_arb_reg_15_12, :q] => :jbi_debug_arb_reg_15_12_q

  instance :jbi_debug_arb_reg_11, DffsleNs, SIZE: 1
  port [:jbi_debug_arb_reg_11, :q] => :jbi_debug_arb_reg_11_q
  port :jbi_debug_arb_reg_11_din => [:jbi_debug_arb_reg_11, :din]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_11, :en]
  port :rst_l => [:jbi_debug_arb_reg_11, :set_l]
  port :clk => [:jbi_debug_arb_reg_11, :clk]

  instance :jbi_debug_arb_reg_10, DffrleNs28, SIZE: 1
  port :jbi_debug_arb_reg_10_din => [:jbi_debug_arb_reg_10, :din]
  port :rst_l => [:jbi_debug_arb_reg_10, :rst_l]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_10, :en]
  port :clk => [:jbi_debug_arb_reg_10, :clk]
  port [:jbi_debug_arb_reg_10, :q] => :jbi_debug_arb_reg_10_q

  instance :jbi_debug_arb_reg_9, DffsleNs, SIZE: 1
  port [:jbi_debug_arb_reg_9, :q] => :jbi_debug_arb_reg_9_q
  port :jbi_debug_arb_reg_9_din => [:jbi_debug_arb_reg_9, :din]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_9, :en]
  port :rst_l => [:jbi_debug_arb_reg_9, :set_l]
  port :clk => [:jbi_debug_arb_reg_9, :clk]

  instance :jbi_debug_arb_reg_8_0, DffrleNs53, SIZE: 9
  port :jbi_debug_arb_reg_8_0_din => [:jbi_debug_arb_reg_8_0, :din]
  port :rst_l => [:jbi_debug_arb_reg_8_0, :rst_l]
  port :write_jbi_debug_arb => [:jbi_debug_arb_reg_8_0, :en]
  port :clk => [:jbi_debug_arb_reg_8_0, :clk]
  port [:jbi_debug_arb_reg_8_0, :q] => :jbi_debug_arb_reg_8_0_q

  instance :jbi_err_inject_reg_30, DffrleNs28, SIZE: 1
  port :jbi_err_inject_reg_30_din => [:jbi_err_inject_reg_30, :din]
  port :jbi_err_inject_output_rst_l => [:jbi_err_inject_reg_30, :rst_l]
  port :write_jbi_err_inject => [:jbi_err_inject_reg_30, :en]
  port :clk => [:jbi_err_inject_reg_30, :clk]
  port [:jbi_err_inject_reg_30, :q] => :jbi_err_inject_reg_30_q

  instance :jbi_err_inject_reg_29, DffrleNs28, SIZE: 1
  port :jbi_err_inject_reg_29_din => [:jbi_err_inject_reg_29, :din]
  port :jbi_err_inject_input_rst_l => [:jbi_err_inject_reg_29, :rst_l]
  port :write_jbi_err_inject => [:jbi_err_inject_reg_29, :en]
  port :clk => [:jbi_err_inject_reg_29, :clk]
  port [:jbi_err_inject_reg_29, :q] => :jbi_err_inject_reg_29_q

  instance :jbi_err_inject_reg_28, DffrleNs28, SIZE: 1
  port :jbi_err_inject_reg_28_din => [:jbi_err_inject_reg_28, :din]
  port :rst_l => [:jbi_err_inject_reg_28, :rst_l]
  port :write_jbi_err_inject => [:jbi_err_inject_reg_28, :en]
  port :clk => [:jbi_err_inject_reg_28, :clk]
  port [:jbi_err_inject_reg_28, :q] => :jbi_err_inject_reg_28_q

  instance :jbi_err_inject_reg_27_24, DffrleNs50, SIZE: 4
  port :jbi_err_inject_reg_27_24_din => [:jbi_err_inject_reg_27_24, :din]
  port :rst_l => [:jbi_err_inject_reg_27_24, :rst_l]
  port :write_jbi_err_inject => [:jbi_err_inject_reg_27_24, :en]
  port :clk => [:jbi_err_inject_reg_27_24, :clk]
  port [:jbi_err_inject_reg_27_24, :q] => :jbi_err_inject_reg_27_24_q

  instance :jbi_err_inject_reg_23_0, DffrleNs54, SIZE: 24
  port :jbi_err_inject_reg_23_0_din => [:jbi_err_inject_reg_23_0, :din]
  port :rst_l => [:jbi_err_inject_reg_23_0, :rst_l]
  port :write_jbi_err_inject => [:jbi_err_inject_reg_23_0, :en]
  port :clk => [:jbi_err_inject_reg_23_0, :clk]
  port [:jbi_err_inject_reg_23_0, :q] => :jbi_err_inject_reg_23_0_q

  instance :jbi_error_config_reg_4, DffrleNs28, SIZE: 1
  port :jbi_error_config_reg_4_din => [:jbi_error_config_reg_4, :din]
  port :rst_l => [:jbi_error_config_reg_4, :rst_l]
  port :write_jbi_error_config => [:jbi_error_config_reg_4, :en]
  port :clk => [:jbi_error_config_reg_4, :clk]
  port [:jbi_error_config_reg_4, :q] => :jbi_error_config_reg_4_q

  instance :jbi_error_config_reg_3, DffrleNs28, SIZE: 1
  port :jbi_error_config_reg_3_din => [:jbi_error_config_reg_3, :din]
  port :rst_l => [:jbi_error_config_reg_3, :rst_l]
  port :write_jbi_error_config => [:jbi_error_config_reg_3, :en]
  port :clk => [:jbi_error_config_reg_3, :clk]
  port [:jbi_error_config_reg_3, :q] => :jbi_error_config_reg_3_q

  instance :jbi_error_config_reg_2, DffrleNs28, SIZE: 1
  port :jbi_error_config_reg_2_din => [:jbi_error_config_reg_2, :din]
  port :rst_l => [:jbi_error_config_reg_2, :rst_l]
  port :write_jbi_error_config => [:jbi_error_config_reg_2, :en]
  port :clk => [:jbi_error_config_reg_2, :clk]
  port [:jbi_error_config_reg_2, :q] => :jbi_error_config_reg_2_q

  instance :jbi_error_log_reg_28, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_28_din => [:jbi_error_log_reg_28, :din]
  port :jbi_error_log_reg_28_rst_l => [:jbi_error_log_reg_28, :rst_l]
  port :set_error_log28 => [:jbi_error_log_reg_28, :en]
  port :clk => [:jbi_error_log_reg_28, :clk]
  port [:jbi_error_log_reg_28, :q] => :jbi_error_log_reg_28_q

  instance :jbi_error_log_reg_27, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_27_din => [:jbi_error_log_reg_27, :din]
  port :jbi_error_log_reg_27_rst_l => [:jbi_error_log_reg_27, :rst_l]
  port :set_error_log27 => [:jbi_error_log_reg_27, :en]
  port :clk => [:jbi_error_log_reg_27, :clk]
  port [:jbi_error_log_reg_27, :q] => :jbi_error_log_reg_27_q

  instance :jbi_error_log_reg_26, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_26_din => [:jbi_error_log_reg_26, :din]
  port :jbi_error_log_reg_26_rst_l => [:jbi_error_log_reg_26, :rst_l]
  port :set_error_log26 => [:jbi_error_log_reg_26, :en]
  port :clk => [:jbi_error_log_reg_26, :clk]
  port [:jbi_error_log_reg_26, :q] => :jbi_error_log_reg_26_q

  instance :jbi_error_log_reg_25, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_25_din => [:jbi_error_log_reg_25, :din]
  port :jbi_error_log_reg_25_rst_l => [:jbi_error_log_reg_25, :rst_l]
  port :set_error_log25 => [:jbi_error_log_reg_25, :en]
  port :clk => [:jbi_error_log_reg_25, :clk]
  port [:jbi_error_log_reg_25, :q] => :jbi_error_log_reg_25_q

  instance :jbi_error_log_reg_24, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_24_din => [:jbi_error_log_reg_24, :din]
  port :jbi_error_log_reg_24_rst_l => [:jbi_error_log_reg_24, :rst_l]
  port :set_error_log24 => [:jbi_error_log_reg_24, :en]
  port :clk => [:jbi_error_log_reg_24, :clk]
  port [:jbi_error_log_reg_24, :q] => :jbi_error_log_reg_24_q

  instance :jbi_error_log_reg_17, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_17_din => [:jbi_error_log_reg_17, :din]
  port :jbi_error_log_reg_17_rst_l => [:jbi_error_log_reg_17, :rst_l]
  port :set_error_log17 => [:jbi_error_log_reg_17, :en]
  port :clk => [:jbi_error_log_reg_17, :clk]
  port [:jbi_error_log_reg_17, :q] => :jbi_error_log_reg_17_q

  instance :jbi_error_log_reg_16, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_16_din => [:jbi_error_log_reg_16, :din]
  port :jbi_error_log_reg_16_rst_l => [:jbi_error_log_reg_16, :rst_l]
  port :set_error_log16 => [:jbi_error_log_reg_16, :en]
  port :clk => [:jbi_error_log_reg_16, :clk]
  port [:jbi_error_log_reg_16, :q] => :jbi_error_log_reg_16_q

  instance :jbi_error_log_reg_15, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_15_din => [:jbi_error_log_reg_15, :din]
  port :jbi_error_log_reg_15_rst_l => [:jbi_error_log_reg_15, :rst_l]
  port :set_error_log15 => [:jbi_error_log_reg_15, :en]
  port :clk => [:jbi_error_log_reg_15, :clk]
  port [:jbi_error_log_reg_15, :q] => :jbi_error_log_reg_15_q

  instance :jbi_error_log_reg_14, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_14_din => [:jbi_error_log_reg_14, :din]
  port :jbi_error_log_reg_14_rst_l => [:jbi_error_log_reg_14, :rst_l]
  port :set_error_log14 => [:jbi_error_log_reg_14, :en]
  port :clk => [:jbi_error_log_reg_14, :clk]
  port [:jbi_error_log_reg_14, :q] => :jbi_error_log_reg_14_q

  instance :jbi_error_log_reg_13, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_13_din => [:jbi_error_log_reg_13, :din]
  port :jbi_error_log_reg_13_rst_l => [:jbi_error_log_reg_13, :rst_l]
  port :set_error_log13 => [:jbi_error_log_reg_13, :en]
  port :clk => [:jbi_error_log_reg_13, :clk]
  port [:jbi_error_log_reg_13, :q] => :jbi_error_log_reg_13_q

  instance :jbi_error_log_reg_12, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_12_din => [:jbi_error_log_reg_12, :din]
  port :jbi_error_log_reg_12_rst_l => [:jbi_error_log_reg_12, :rst_l]
  port :set_error_log12 => [:jbi_error_log_reg_12, :en]
  port :clk => [:jbi_error_log_reg_12, :clk]
  port [:jbi_error_log_reg_12, :q] => :jbi_error_log_reg_12_q

  instance :jbi_error_log_reg_11, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_11_din => [:jbi_error_log_reg_11, :din]
  port :jbi_error_log_reg_11_rst_l => [:jbi_error_log_reg_11, :rst_l]
  port :set_error_log11 => [:jbi_error_log_reg_11, :en]
  port :clk => [:jbi_error_log_reg_11, :clk]
  port [:jbi_error_log_reg_11, :q] => :jbi_error_log_reg_11_q

  instance :jbi_error_log_reg_10, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_10_din => [:jbi_error_log_reg_10, :din]
  port :jbi_error_log_reg_10_rst_l => [:jbi_error_log_reg_10, :rst_l]
  port :set_error_log10 => [:jbi_error_log_reg_10, :en]
  port :clk => [:jbi_error_log_reg_10, :clk]
  port [:jbi_error_log_reg_10, :q] => :jbi_error_log_reg_10_q

  instance :jbi_error_log_reg_9, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_9_din => [:jbi_error_log_reg_9, :din]
  port :jbi_error_log_reg_9_rst_l => [:jbi_error_log_reg_9, :rst_l]
  port :set_error_log9 => [:jbi_error_log_reg_9, :en]
  port :clk => [:jbi_error_log_reg_9, :clk]
  port [:jbi_error_log_reg_9, :q] => :jbi_error_log_reg_9_q

  instance :jbi_error_log_reg_8, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_8_din => [:jbi_error_log_reg_8, :din]
  port :jbi_error_log_reg_8_rst_l => [:jbi_error_log_reg_8, :rst_l]
  port :set_error_log8 => [:jbi_error_log_reg_8, :en]
  port :clk => [:jbi_error_log_reg_8, :clk]
  port [:jbi_error_log_reg_8, :q] => :jbi_error_log_reg_8_q

  instance :jbi_error_log_reg_5, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_5_din => [:jbi_error_log_reg_5, :din]
  port :jbi_error_log_reg_5_rst_l => [:jbi_error_log_reg_5, :rst_l]
  port :set_error_log5 => [:jbi_error_log_reg_5, :en]
  port :clk => [:jbi_error_log_reg_5, :clk]
  port [:jbi_error_log_reg_5, :q] => :jbi_error_log_reg_5_q

  instance :jbi_error_log_reg_4, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_4_din => [:jbi_error_log_reg_4, :din]
  port :jbi_error_log_reg_4_rst_l => [:jbi_error_log_reg_4, :rst_l]
  port :set_error_log4 => [:jbi_error_log_reg_4, :en]
  port :clk => [:jbi_error_log_reg_4, :clk]
  port [:jbi_error_log_reg_4, :q] => :jbi_error_log_reg_4_q

  instance :jbi_error_log_reg_2, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_2_din => [:jbi_error_log_reg_2, :din]
  port :jbi_error_log_reg_2_rst_l => [:jbi_error_log_reg_2, :rst_l]
  port :set_error_log2 => [:jbi_error_log_reg_2, :en]
  port :clk => [:jbi_error_log_reg_2, :clk]
  port [:jbi_error_log_reg_2, :q] => :jbi_error_log_reg_2_q

  instance :jbi_error_log_reg_1, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_1_din => [:jbi_error_log_reg_1, :din]
  port :jbi_error_log_reg_1_rst_l => [:jbi_error_log_reg_1, :rst_l]
  port :set_error_log1 => [:jbi_error_log_reg_1, :en]
  port :clk => [:jbi_error_log_reg_1, :clk]
  port [:jbi_error_log_reg_1, :q] => :jbi_error_log_reg_1_q

  instance :jbi_error_log_reg_0, DffrleNs28, SIZE: 1
  port :jbi_error_log_reg_0_din => [:jbi_error_log_reg_0, :din]
  port :jbi_error_log_reg_0_rst_l => [:jbi_error_log_reg_0, :rst_l]
  port :set_error_log0 => [:jbi_error_log_reg_0, :en]
  port :clk => [:jbi_error_log_reg_0, :clk]
  port [:jbi_error_log_reg_0, :q] => :jbi_error_log_reg_0_q

  instance :jbi_error_ovf_reg_28, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_28_din => [:jbi_error_ovf_reg_28, :din]
  port :jbi_error_ovf_reg_28_rst_l => [:jbi_error_ovf_reg_28, :rst_l]
  port :set_error_ovf28 => [:jbi_error_ovf_reg_28, :en]
  port :clk => [:jbi_error_ovf_reg_28, :clk]
  port [:jbi_error_ovf_reg_28, :q] => :jbi_error_ovf_reg_28_q

  instance :jbi_error_ovf_reg_27, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_27_din => [:jbi_error_ovf_reg_27, :din]
  port :jbi_error_ovf_reg_27_rst_l => [:jbi_error_ovf_reg_27, :rst_l]
  port :set_error_ovf27 => [:jbi_error_ovf_reg_27, :en]
  port :clk => [:jbi_error_ovf_reg_27, :clk]
  port [:jbi_error_ovf_reg_27, :q] => :jbi_error_ovf_reg_27_q

  instance :jbi_error_ovf_reg_26, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_26_din => [:jbi_error_ovf_reg_26, :din]
  port :jbi_error_ovf_reg_26_rst_l => [:jbi_error_ovf_reg_26, :rst_l]
  port :set_error_ovf26 => [:jbi_error_ovf_reg_26, :en]
  port :clk => [:jbi_error_ovf_reg_26, :clk]
  port [:jbi_error_ovf_reg_26, :q] => :jbi_error_ovf_reg_26_q

  instance :jbi_error_ovf_reg_25, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_25_din => [:jbi_error_ovf_reg_25, :din]
  port :jbi_error_ovf_reg_25_rst_l => [:jbi_error_ovf_reg_25, :rst_l]
  port :set_error_ovf25 => [:jbi_error_ovf_reg_25, :en]
  port :clk => [:jbi_error_ovf_reg_25, :clk]
  port [:jbi_error_ovf_reg_25, :q] => :jbi_error_ovf_reg_25_q

  instance :jbi_error_ovf_reg_24, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_24_din => [:jbi_error_ovf_reg_24, :din]
  port :jbi_error_ovf_reg_24_rst_l => [:jbi_error_ovf_reg_24, :rst_l]
  port :set_error_ovf24 => [:jbi_error_ovf_reg_24, :en]
  port :clk => [:jbi_error_ovf_reg_24, :clk]
  port [:jbi_error_ovf_reg_24, :q] => :jbi_error_ovf_reg_24_q

  instance :jbi_error_ovf_reg_17, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_17_din => [:jbi_error_ovf_reg_17, :din]
  port :jbi_error_ovf_reg_17_rst_l => [:jbi_error_ovf_reg_17, :rst_l]
  port :set_error_ovf17 => [:jbi_error_ovf_reg_17, :en]
  port :clk => [:jbi_error_ovf_reg_17, :clk]
  port [:jbi_error_ovf_reg_17, :q] => :jbi_error_ovf_reg_17_q

  instance :jbi_error_ovf_reg_16, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_16_din => [:jbi_error_ovf_reg_16, :din]
  port :jbi_error_ovf_reg_16_rst_l => [:jbi_error_ovf_reg_16, :rst_l]
  port :set_error_ovf16 => [:jbi_error_ovf_reg_16, :en]
  port :clk => [:jbi_error_ovf_reg_16, :clk]
  port [:jbi_error_ovf_reg_16, :q] => :jbi_error_ovf_reg_16_q

  instance :jbi_error_ovf_reg_15, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_15_din => [:jbi_error_ovf_reg_15, :din]
  port :jbi_error_ovf_reg_15_rst_l => [:jbi_error_ovf_reg_15, :rst_l]
  port :set_error_ovf15 => [:jbi_error_ovf_reg_15, :en]
  port :clk => [:jbi_error_ovf_reg_15, :clk]
  port [:jbi_error_ovf_reg_15, :q] => :jbi_error_ovf_reg_15_q

  instance :jbi_error_ovf_reg_14, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_14_din => [:jbi_error_ovf_reg_14, :din]
  port :jbi_error_ovf_reg_14_rst_l => [:jbi_error_ovf_reg_14, :rst_l]
  port :set_error_ovf14 => [:jbi_error_ovf_reg_14, :en]
  port :clk => [:jbi_error_ovf_reg_14, :clk]
  port [:jbi_error_ovf_reg_14, :q] => :jbi_error_ovf_reg_14_q

  instance :jbi_error_ovf_reg_13, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_13_din => [:jbi_error_ovf_reg_13, :din]
  port :jbi_error_ovf_reg_13_rst_l => [:jbi_error_ovf_reg_13, :rst_l]
  port :set_error_ovf13 => [:jbi_error_ovf_reg_13, :en]
  port :clk => [:jbi_error_ovf_reg_13, :clk]
  port [:jbi_error_ovf_reg_13, :q] => :jbi_error_ovf_reg_13_q

  instance :jbi_error_ovf_reg_12, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_12_din => [:jbi_error_ovf_reg_12, :din]
  port :jbi_error_ovf_reg_12_rst_l => [:jbi_error_ovf_reg_12, :rst_l]
  port :set_error_ovf12 => [:jbi_error_ovf_reg_12, :en]
  port :clk => [:jbi_error_ovf_reg_12, :clk]
  port [:jbi_error_ovf_reg_12, :q] => :jbi_error_ovf_reg_12_q

  instance :jbi_error_ovf_reg_11, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_11_din => [:jbi_error_ovf_reg_11, :din]
  port :jbi_error_ovf_reg_11_rst_l => [:jbi_error_ovf_reg_11, :rst_l]
  port :set_error_ovf11 => [:jbi_error_ovf_reg_11, :en]
  port :clk => [:jbi_error_ovf_reg_11, :clk]
  port [:jbi_error_ovf_reg_11, :q] => :jbi_error_ovf_reg_11_q

  instance :jbi_error_ovf_reg_10, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_10_din => [:jbi_error_ovf_reg_10, :din]
  port :jbi_error_ovf_reg_10_rst_l => [:jbi_error_ovf_reg_10, :rst_l]
  port :set_error_ovf10 => [:jbi_error_ovf_reg_10, :en]
  port :clk => [:jbi_error_ovf_reg_10, :clk]
  port [:jbi_error_ovf_reg_10, :q] => :jbi_error_ovf_reg_10_q

  instance :jbi_error_ovf_reg_9, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_9_din => [:jbi_error_ovf_reg_9, :din]
  port :jbi_error_ovf_reg_9_rst_l => [:jbi_error_ovf_reg_9, :rst_l]
  port :set_error_ovf9 => [:jbi_error_ovf_reg_9, :en]
  port :clk => [:jbi_error_ovf_reg_9, :clk]
  port [:jbi_error_ovf_reg_9, :q] => :jbi_error_ovf_reg_9_q

  instance :jbi_error_ovf_reg_8, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_8_din => [:jbi_error_ovf_reg_8, :din]
  port :jbi_error_ovf_reg_8_rst_l => [:jbi_error_ovf_reg_8, :rst_l]
  port :set_error_ovf8 => [:jbi_error_ovf_reg_8, :en]
  port :clk => [:jbi_error_ovf_reg_8, :clk]
  port [:jbi_error_ovf_reg_8, :q] => :jbi_error_ovf_reg_8_q

  instance :jbi_error_ovf_reg_5, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_5_din => [:jbi_error_ovf_reg_5, :din]
  port :jbi_error_ovf_reg_5_rst_l => [:jbi_error_ovf_reg_5, :rst_l]
  port :set_error_ovf5 => [:jbi_error_ovf_reg_5, :en]
  port :clk => [:jbi_error_ovf_reg_5, :clk]
  port [:jbi_error_ovf_reg_5, :q] => :jbi_error_ovf_reg_5_q

  instance :jbi_error_ovf_reg_4, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_4_din => [:jbi_error_ovf_reg_4, :din]
  port :jbi_error_ovf_reg_4_rst_l => [:jbi_error_ovf_reg_4, :rst_l]
  port :set_error_ovf4 => [:jbi_error_ovf_reg_4, :en]
  port :clk => [:jbi_error_ovf_reg_4, :clk]
  port [:jbi_error_ovf_reg_4, :q] => :jbi_error_ovf_reg_4_q

  instance :jbi_error_ovf_reg_2, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_2_din => [:jbi_error_ovf_reg_2, :din]
  port :jbi_error_ovf_reg_2_rst_l => [:jbi_error_ovf_reg_2, :rst_l]
  port :set_error_ovf2 => [:jbi_error_ovf_reg_2, :en]
  port :clk => [:jbi_error_ovf_reg_2, :clk]
  port [:jbi_error_ovf_reg_2, :q] => :jbi_error_ovf_reg_2_q

  instance :jbi_error_ovf_reg_1, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_1_din => [:jbi_error_ovf_reg_1, :din]
  port :jbi_error_ovf_reg_1_rst_l => [:jbi_error_ovf_reg_1, :rst_l]
  port :set_error_ovf1 => [:jbi_error_ovf_reg_1, :en]
  port :clk => [:jbi_error_ovf_reg_1, :clk]
  port [:jbi_error_ovf_reg_1, :q] => :jbi_error_ovf_reg_1_q

  instance :jbi_error_ovf_reg_0, DffrleNs28, SIZE: 1
  port :jbi_error_ovf_reg_0_din => [:jbi_error_ovf_reg_0, :din]
  port :jbi_error_ovf_reg_0_rst_l => [:jbi_error_ovf_reg_0, :rst_l]
  port :set_error_ovf0 => [:jbi_error_ovf_reg_0, :en]
  port :clk => [:jbi_error_ovf_reg_0, :clk]
  port [:jbi_error_ovf_reg_0, :q] => :jbi_error_ovf_reg_0_q

  instance :jbi_log_enb_reg_28, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_28_din => [:jbi_log_enb_reg_28, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_28, :en]
  port :clk => [:jbi_log_enb_reg_28, :clk]
  port [:jbi_log_enb_reg_28, :q] => :jbi_log_enb_reg_28_q

  instance :jbi_log_enb_reg_27, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_27_din => [:jbi_log_enb_reg_27, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_27, :en]
  port :clk => [:jbi_log_enb_reg_27, :clk]
  port [:jbi_log_enb_reg_27, :q] => :jbi_log_enb_reg_27_q

  instance :jbi_log_enb_reg_26, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_26_din => [:jbi_log_enb_reg_26, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_26, :en]
  port :clk => [:jbi_log_enb_reg_26, :clk]
  port [:jbi_log_enb_reg_26, :q] => :jbi_log_enb_reg_26_q

  instance :jbi_log_enb_reg_25, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_25_din => [:jbi_log_enb_reg_25, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_25, :en]
  port :clk => [:jbi_log_enb_reg_25, :clk]
  port [:jbi_log_enb_reg_25, :q] => :jbi_log_enb_reg_25_q

  instance :jbi_log_enb_reg_24, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_24_din => [:jbi_log_enb_reg_24, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_24, :en]
  port :clk => [:jbi_log_enb_reg_24, :clk]
  port [:jbi_log_enb_reg_24, :q] => :jbi_log_enb_reg_24_q

  instance :jbi_log_enb_reg_17, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_17_din => [:jbi_log_enb_reg_17, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_17, :en]
  port :clk => [:jbi_log_enb_reg_17, :clk]
  port [:jbi_log_enb_reg_17, :q] => :jbi_log_enb_reg_17_q

  instance :jbi_log_enb_reg_16, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_16_din => [:jbi_log_enb_reg_16, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_16, :en]
  port :clk => [:jbi_log_enb_reg_16, :clk]
  port [:jbi_log_enb_reg_16, :q] => :jbi_log_enb_reg_16_q

  instance :jbi_log_enb_reg_15, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_15_din => [:jbi_log_enb_reg_15, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_15, :en]
  port :clk => [:jbi_log_enb_reg_15, :clk]
  port [:jbi_log_enb_reg_15, :q] => :jbi_log_enb_reg_15_q

  instance :jbi_log_enb_reg_14, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_14_din => [:jbi_log_enb_reg_14, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_14, :en]
  port :clk => [:jbi_log_enb_reg_14, :clk]
  port [:jbi_log_enb_reg_14, :q] => :jbi_log_enb_reg_14_q

  instance :jbi_log_enb_reg_13, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_13_din => [:jbi_log_enb_reg_13, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_13, :en]
  port :clk => [:jbi_log_enb_reg_13, :clk]
  port [:jbi_log_enb_reg_13, :q] => :jbi_log_enb_reg_13_q

  instance :jbi_log_enb_reg_12, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_12_din => [:jbi_log_enb_reg_12, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_12, :en]
  port :clk => [:jbi_log_enb_reg_12, :clk]
  port [:jbi_log_enb_reg_12, :q] => :jbi_log_enb_reg_12_q

  instance :jbi_log_enb_reg_11, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_11_din => [:jbi_log_enb_reg_11, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_11, :en]
  port :clk => [:jbi_log_enb_reg_11, :clk]
  port [:jbi_log_enb_reg_11, :q] => :jbi_log_enb_reg_11_q

  instance :jbi_log_enb_reg_10, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_10_din => [:jbi_log_enb_reg_10, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_10, :en]
  port :clk => [:jbi_log_enb_reg_10, :clk]
  port [:jbi_log_enb_reg_10, :q] => :jbi_log_enb_reg_10_q

  instance :jbi_log_enb_reg_9, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_9_din => [:jbi_log_enb_reg_9, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_9, :en]
  port :clk => [:jbi_log_enb_reg_9, :clk]
  port [:jbi_log_enb_reg_9, :q] => :jbi_log_enb_reg_9_q

  instance :jbi_log_enb_reg_8, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_8_din => [:jbi_log_enb_reg_8, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_8, :en]
  port :clk => [:jbi_log_enb_reg_8, :clk]
  port [:jbi_log_enb_reg_8, :q] => :jbi_log_enb_reg_8_q

  instance :jbi_log_enb_reg_5, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_5_din => [:jbi_log_enb_reg_5, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_5, :en]
  port :clk => [:jbi_log_enb_reg_5, :clk]
  port [:jbi_log_enb_reg_5, :q] => :jbi_log_enb_reg_5_q

  instance :jbi_log_enb_reg_4, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_4_din => [:jbi_log_enb_reg_4, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_4, :en]
  port :clk => [:jbi_log_enb_reg_4, :clk]
  port [:jbi_log_enb_reg_4, :q] => :jbi_log_enb_reg_4_q

  instance :jbi_log_enb_reg_2, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_2_din => [:jbi_log_enb_reg_2, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_2, :en]
  port :clk => [:jbi_log_enb_reg_2, :clk]
  port [:jbi_log_enb_reg_2, :q] => :jbi_log_enb_reg_2_q

  instance :jbi_log_enb_reg_1, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_1_din => [:jbi_log_enb_reg_1, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_1, :en]
  port :clk => [:jbi_log_enb_reg_1, :clk]
  port [:jbi_log_enb_reg_1, :q] => :jbi_log_enb_reg_1_q

  instance :jbi_log_enb_reg_0, DffeNs22, SIZE: 1
  port :jbi_log_enb_reg_0_din => [:jbi_log_enb_reg_0, :din]
  port :write_jbi_log_enb => [:jbi_log_enb_reg_0, :en]
  port :clk => [:jbi_log_enb_reg_0, :clk]
  port [:jbi_log_enb_reg_0, :q] => :jbi_log_enb_reg_0_q

  instance :jbi_sig_enb_reg_28, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_28_din => [:jbi_sig_enb_reg_28, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_28, :en]
  port :clk => [:jbi_sig_enb_reg_28, :clk]
  port [:jbi_sig_enb_reg_28, :q] => :jbi_sig_enb_reg_28_q

  instance :jbi_sig_enb_reg_27, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_27_din => [:jbi_sig_enb_reg_27, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_27, :en]
  port :clk => [:jbi_sig_enb_reg_27, :clk]
  port [:jbi_sig_enb_reg_27, :q] => :jbi_sig_enb_reg_27_q

  instance :jbi_sig_enb_reg_26, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_26_din => [:jbi_sig_enb_reg_26, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_26, :en]
  port :clk => [:jbi_sig_enb_reg_26, :clk]
  port [:jbi_sig_enb_reg_26, :q] => :jbi_sig_enb_reg_26_q

  instance :jbi_sig_enb_reg_25, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_25_din => [:jbi_sig_enb_reg_25, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_25, :en]
  port :clk => [:jbi_sig_enb_reg_25, :clk]
  port [:jbi_sig_enb_reg_25, :q] => :jbi_sig_enb_reg_25_q

  instance :jbi_sig_enb_reg_24, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_24_din => [:jbi_sig_enb_reg_24, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_24, :en]
  port :clk => [:jbi_sig_enb_reg_24, :clk]
  port [:jbi_sig_enb_reg_24, :q] => :jbi_sig_enb_reg_24_q

  instance :jbi_sig_enb_reg_17, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_17_din => [:jbi_sig_enb_reg_17, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_17, :en]
  port :clk => [:jbi_sig_enb_reg_17, :clk]
  port [:jbi_sig_enb_reg_17, :q] => :jbi_sig_enb_reg_17_q

  instance :jbi_sig_enb_reg_16, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_16_din => [:jbi_sig_enb_reg_16, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_16, :en]
  port :clk => [:jbi_sig_enb_reg_16, :clk]
  port [:jbi_sig_enb_reg_16, :q] => :jbi_sig_enb_reg_16_q

  instance :jbi_sig_enb_reg_15, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_15_din => [:jbi_sig_enb_reg_15, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_15, :en]
  port :clk => [:jbi_sig_enb_reg_15, :clk]
  port [:jbi_sig_enb_reg_15, :q] => :jbi_sig_enb_reg_15_q

  instance :jbi_sig_enb_reg_14, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_14_din => [:jbi_sig_enb_reg_14, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_14, :en]
  port :clk => [:jbi_sig_enb_reg_14, :clk]
  port [:jbi_sig_enb_reg_14, :q] => :jbi_sig_enb_reg_14_q

  instance :jbi_sig_enb_reg_13, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_13_din => [:jbi_sig_enb_reg_13, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_13, :en]
  port :clk => [:jbi_sig_enb_reg_13, :clk]
  port [:jbi_sig_enb_reg_13, :q] => :jbi_sig_enb_reg_13_q

  instance :jbi_sig_enb_reg_12, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_12_din => [:jbi_sig_enb_reg_12, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_12, :en]
  port :clk => [:jbi_sig_enb_reg_12, :clk]
  port [:jbi_sig_enb_reg_12, :q] => :jbi_sig_enb_reg_12_q

  instance :jbi_sig_enb_reg_11, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_11_din => [:jbi_sig_enb_reg_11, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_11, :en]
  port :clk => [:jbi_sig_enb_reg_11, :clk]
  port [:jbi_sig_enb_reg_11, :q] => :jbi_sig_enb_reg_11_q

  instance :jbi_sig_enb_reg_10, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_10_din => [:jbi_sig_enb_reg_10, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_10, :en]
  port :clk => [:jbi_sig_enb_reg_10, :clk]
  port [:jbi_sig_enb_reg_10, :q] => :jbi_sig_enb_reg_10_q

  instance :jbi_sig_enb_reg_9, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_9_din => [:jbi_sig_enb_reg_9, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_9, :en]
  port :clk => [:jbi_sig_enb_reg_9, :clk]
  port [:jbi_sig_enb_reg_9, :q] => :jbi_sig_enb_reg_9_q

  instance :jbi_sig_enb_reg_8, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_8_din => [:jbi_sig_enb_reg_8, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_8, :en]
  port :clk => [:jbi_sig_enb_reg_8, :clk]
  port [:jbi_sig_enb_reg_8, :q] => :jbi_sig_enb_reg_8_q

  instance :jbi_sig_enb_reg_5, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_5_din => [:jbi_sig_enb_reg_5, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_5, :en]
  port :clk => [:jbi_sig_enb_reg_5, :clk]
  port [:jbi_sig_enb_reg_5, :q] => :jbi_sig_enb_reg_5_q

  instance :jbi_sig_enb_reg_4, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_4_din => [:jbi_sig_enb_reg_4, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_4, :en]
  port :clk => [:jbi_sig_enb_reg_4, :clk]
  port [:jbi_sig_enb_reg_4, :q] => :jbi_sig_enb_reg_4_q

  instance :jbi_sig_enb_reg_2, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_2_din => [:jbi_sig_enb_reg_2, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_2, :en]
  port :clk => [:jbi_sig_enb_reg_2, :clk]
  port [:jbi_sig_enb_reg_2, :q] => :jbi_sig_enb_reg_2_q

  instance :jbi_sig_enb_reg_1, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_1_din => [:jbi_sig_enb_reg_1, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_1, :en]
  port :clk => [:jbi_sig_enb_reg_1, :clk]
  port [:jbi_sig_enb_reg_1, :q] => :jbi_sig_enb_reg_1_q

  instance :jbi_sig_enb_reg_0, DffeNs22, SIZE: 1
  port :jbi_sig_enb_reg_0_din => [:jbi_sig_enb_reg_0, :din]
  port :write_jbi_sig_enb => [:jbi_sig_enb_reg_0, :en]
  port :clk => [:jbi_sig_enb_reg_0, :clk]
  port [:jbi_sig_enb_reg_0, :q] => :jbi_sig_enb_reg_0_q

  instance :jbi_clk_tr_reg, DffNs, SIZE: 1
  port :next_jbi_clk_tr => [:jbi_clk_tr_reg, :din]
  port :clk => [:jbi_clk_tr_reg, :clk]
  port [:jbi_clk_tr_reg, :q] => :jbi_clk_tr

  instance :csr_dok_on_reg, DffNs, SIZE: 1
  port :next_csr_dok_on => [:csr_dok_on_reg, :din]
  port :clk => [:csr_dok_on_reg, :clk]
  port [:csr_dok_on_reg, :q] => :csr_dok_on

  instance :jbi_log_addr_reg_63_61, DffeNs26, SIZE: 3
  port :min_csr_log_addr_owner => [:jbi_log_addr_reg_63_61, :din]
  port :write_jbi_log_addr => [:jbi_log_addr_reg_63_61, :en]
  port :clk => [:jbi_log_addr_reg_63_61, :clk]
  port [:jbi_log_addr_reg_63_61, :q] => :jbi_log_addr_reg_63_61_q

  instance :jbi_log_addr_reg_55_48, DffeNs55, SIZE: 8
  port :min_csr_log_addr_adtype => [:jbi_log_addr_reg_55_48, :din]
  port :write_jbi_log_addr => [:jbi_log_addr_reg_55_48, :en]
  port :clk => [:jbi_log_addr_reg_55_48, :clk]
  port [:jbi_log_addr_reg_55_48, :q] => :jbi_log_addr_reg_55_48_q

  instance :jbi_log_addr_reg_47_43, DffeNs46, SIZE: 5
  port :min_csr_log_addr_ttype => [:jbi_log_addr_reg_47_43, :din]
  port :write_jbi_log_addr => [:jbi_log_addr_reg_47_43, :en]
  port :clk => [:jbi_log_addr_reg_47_43, :clk]
  port [:jbi_log_addr_reg_47_43, :q] => :jbi_log_addr_reg_47_43_q

  instance :jbi_log_addr_reg_42_0, DffeNs56, SIZE: 43
  port :min_csr_log_addr_addr => [:jbi_log_addr_reg_42_0, :din]
  port :write_jbi_log_addr => [:jbi_log_addr_reg_42_0, :en]
  port :clk => [:jbi_log_addr_reg_42_0, :clk]
  port [:jbi_log_addr_reg_42_0, :q] => :jbi_log_addr_reg_42_0_q

  instance :jbi_log_ctrl_reg_63_61, DffeNs26, SIZE: 3
  port :min_csr_log_ctl_owner => [:jbi_log_ctrl_reg_63_61, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_63_61, :en]
  port :clk => [:jbi_log_ctrl_reg_63_61, :clk]
  port [:jbi_log_ctrl_reg_63_61, :q] => :jbi_log_ctrl_reg_63_61_q

  instance :jbi_log_ctrl_reg_59_56, DffeNs29, SIZE: 4
  port :min_csr_log_ctl_parity => [:jbi_log_ctrl_reg_59_56, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_59_56, :en]
  port :clk => [:jbi_log_ctrl_reg_59_56, :clk]
  port [:jbi_log_ctrl_reg_59_56, :q] => :jbi_log_ctrl_reg_59_56_q

  instance :jbi_log_ctrl_reg_55_48, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype0 => [:jbi_log_ctrl_reg_55_48, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_55_48, :en]
  port :clk => [:jbi_log_ctrl_reg_55_48, :clk]
  port [:jbi_log_ctrl_reg_55_48, :q] => :jbi_log_ctrl_reg_55_48_q

  instance :jbi_log_ctrl_reg_47_40, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype1 => [:jbi_log_ctrl_reg_47_40, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_47_40, :en]
  port :clk => [:jbi_log_ctrl_reg_47_40, :clk]
  port [:jbi_log_ctrl_reg_47_40, :q] => :jbi_log_ctrl_reg_47_40_q

  instance :jbi_log_ctrl_reg_39_32, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype2 => [:jbi_log_ctrl_reg_39_32, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_39_32, :en]
  port :clk => [:jbi_log_ctrl_reg_39_32, :clk]
  port [:jbi_log_ctrl_reg_39_32, :q] => :jbi_log_ctrl_reg_39_32_q

  instance :jbi_log_ctrl_reg_31_24, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype3 => [:jbi_log_ctrl_reg_31_24, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_31_24, :en]
  port :clk => [:jbi_log_ctrl_reg_31_24, :clk]
  port [:jbi_log_ctrl_reg_31_24, :q] => :jbi_log_ctrl_reg_31_24_q

  instance :jbi_log_ctrl_reg_23_16, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype4 => [:jbi_log_ctrl_reg_23_16, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_23_16, :en]
  port :clk => [:jbi_log_ctrl_reg_23_16, :clk]
  port [:jbi_log_ctrl_reg_23_16, :q] => :jbi_log_ctrl_reg_23_16_q

  instance :jbi_log_ctrl_reg_15_8, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype5 => [:jbi_log_ctrl_reg_15_8, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_15_8, :en]
  port :clk => [:jbi_log_ctrl_reg_15_8, :clk]
  port [:jbi_log_ctrl_reg_15_8, :q] => :jbi_log_ctrl_reg_15_8_q

  instance :jbi_log_ctrl_reg_7_0, DffeNs55, SIZE: 8
  port :min_csr_log_ctl_adtype6 => [:jbi_log_ctrl_reg_7_0, :din]
  port :write_jbi_log_ctl => [:jbi_log_ctrl_reg_7_0, :en]
  port :clk => [:jbi_log_ctrl_reg_7_0, :clk]
  port [:jbi_log_ctrl_reg_7_0, :q] => :jbi_log_ctrl_reg_7_0_q

  instance :jbi_log_data0_reg_63_0, DffeNs57, SIZE: 64
  port :min_csr_log_data0 => [:jbi_log_data0_reg_63_0, :din]
  port :write_jbi_log_data0_addr => [:jbi_log_data0_reg_63_0, :en]
  port :clk => [:jbi_log_data0_reg_63_0, :clk]
  port [:jbi_log_data0_reg_63_0, :q] => :jbi_log_data0_reg_63_0_q

  instance :jbi_log_data1_reg_63_0, DffeNs57, SIZE: 64
  port :min_csr_log_data1 => [:jbi_log_data1_reg_63_0, :din]
  port :write_jbi_log_data1_addr => [:jbi_log_data1_reg_63_0, :en]
  port :clk => [:jbi_log_data1_reg_63_0, :clk]
  port [:jbi_log_data1_reg_63_0, :q] => :jbi_log_data1_reg_63_0_q

  instance :jbi_log_par_reg_63_61, DffeNs22, SIZE: 1
  port :mout_csr_jbi_log_par_jpar => [:jbi_log_par_reg_63_61, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_63_61, :en]
  port :clk => [:jbi_log_par_reg_63_61, :clk]
  port [:jbi_log_par_reg_63_61, :q] => :jbi_log_par_reg_63_61_q

  instance :jbi_log_par_reg_59_56, DffeNs26, SIZE: 3
  port :mout_csr_jbi_log_par_jpack5 => [:jbi_log_par_reg_59_56, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_59_56, :en]
  port :clk => [:jbi_log_par_reg_59_56, :clk]
  port [:jbi_log_par_reg_59_56, :q] => :jbi_log_par_reg_59_56_q

  instance :jbi_log_par_reg_55_48, DffeNs26, SIZE: 3
  port :mout_csr_jbi_log_par_jpack4 => [:jbi_log_par_reg_55_48, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_55_48, :en]
  port :clk => [:jbi_log_par_reg_55_48, :clk]
  port [:jbi_log_par_reg_55_48, :q] => :jbi_log_par_reg_55_48_q

  instance :jbi_log_par_reg_47_40, DffeNs26, SIZE: 3
  port :mout_csr_jbi_log_par_jpack1 => [:jbi_log_par_reg_47_40, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_47_40, :en]
  port :clk => [:jbi_log_par_reg_47_40, :clk]
  port [:jbi_log_par_reg_47_40, :q] => :jbi_log_par_reg_47_40_q

  instance :jbi_log_par_reg_39_32, DffeNs26, SIZE: 3
  port :mout_csr_jbi_log_par_jpack0 => [:jbi_log_par_reg_39_32, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_39_32, :en]
  port :clk => [:jbi_log_par_reg_39_32, :clk]
  port [:jbi_log_par_reg_39_32, :q] => :jbi_log_par_reg_39_32_q

  instance :jbi_log_par_reg_6_0, DffeNs, SIZE: 7
  port :mout_csr_jbi_log_par_jreq => [:jbi_log_par_reg_6_0, :din]
  port :jbi_log_par_reg_wr => [:jbi_log_par_reg_6_0, :en]
  port :clk => [:jbi_log_par_reg_6_0, :clk]
  port [:jbi_log_par_reg_6_0, :q] => :jbi_log_par_reg_6_0_q

  instance :jbi_log_nack_reg_31, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_31_din => [:jbi_log_nack_reg_31, :din]
  port :jbi_log_nack_reg_31_rst_l => [:jbi_log_nack_reg_31, :rst_l]
  port :set_log_nack_reg31 => [:jbi_log_nack_reg_31, :en]
  port :clk => [:jbi_log_nack_reg_31, :clk]
  port [:jbi_log_nack_reg_31, :q] => :jbi_log_nack_reg_31_q

  instance :jbi_log_nack_reg_30, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_30_din => [:jbi_log_nack_reg_30, :din]
  port :jbi_log_nack_reg_30_rst_l => [:jbi_log_nack_reg_30, :rst_l]
  port :set_log_nack_reg30 => [:jbi_log_nack_reg_30, :en]
  port :clk => [:jbi_log_nack_reg_30, :clk]
  port [:jbi_log_nack_reg_30, :q] => :jbi_log_nack_reg_30_q

  instance :jbi_log_nack_reg_29, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_29_din => [:jbi_log_nack_reg_29, :din]
  port :jbi_log_nack_reg_29_rst_l => [:jbi_log_nack_reg_29, :rst_l]
  port :set_log_nack_reg29 => [:jbi_log_nack_reg_29, :en]
  port :clk => [:jbi_log_nack_reg_29, :clk]
  port [:jbi_log_nack_reg_29, :q] => :jbi_log_nack_reg_29_q

  instance :jbi_log_nack_reg_28, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_28_din => [:jbi_log_nack_reg_28, :din]
  port :jbi_log_nack_reg_28_rst_l => [:jbi_log_nack_reg_28, :rst_l]
  port :set_log_nack_reg28 => [:jbi_log_nack_reg_28, :en]
  port :clk => [:jbi_log_nack_reg_28, :clk]
  port [:jbi_log_nack_reg_28, :q] => :jbi_log_nack_reg_28_q

  instance :jbi_log_nack_reg_27, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_27_din => [:jbi_log_nack_reg_27, :din]
  port :jbi_log_nack_reg_27_rst_l => [:jbi_log_nack_reg_27, :rst_l]
  port :set_log_nack_reg27 => [:jbi_log_nack_reg_27, :en]
  port :clk => [:jbi_log_nack_reg_27, :clk]
  port [:jbi_log_nack_reg_27, :q] => :jbi_log_nack_reg_27_q

  instance :jbi_log_nack_reg_26, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_26_din => [:jbi_log_nack_reg_26, :din]
  port :jbi_log_nack_reg_26_rst_l => [:jbi_log_nack_reg_26, :rst_l]
  port :set_log_nack_reg26 => [:jbi_log_nack_reg_26, :en]
  port :clk => [:jbi_log_nack_reg_26, :clk]
  port [:jbi_log_nack_reg_26, :q] => :jbi_log_nack_reg_26_q

  instance :jbi_log_nack_reg_25, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_25_din => [:jbi_log_nack_reg_25, :din]
  port :jbi_log_nack_reg_25_rst_l => [:jbi_log_nack_reg_25, :rst_l]
  port :set_log_nack_reg25 => [:jbi_log_nack_reg_25, :en]
  port :clk => [:jbi_log_nack_reg_25, :clk]
  port [:jbi_log_nack_reg_25, :q] => :jbi_log_nack_reg_25_q

  instance :jbi_log_nack_reg_24, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_24_din => [:jbi_log_nack_reg_24, :din]
  port :jbi_log_nack_reg_24_rst_l => [:jbi_log_nack_reg_24, :rst_l]
  port :set_log_nack_reg24 => [:jbi_log_nack_reg_24, :en]
  port :clk => [:jbi_log_nack_reg_24, :clk]
  port [:jbi_log_nack_reg_24, :q] => :jbi_log_nack_reg_24_q

  instance :jbi_log_nack_reg_23, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_23_din => [:jbi_log_nack_reg_23, :din]
  port :jbi_log_nack_reg_23_rst_l => [:jbi_log_nack_reg_23, :rst_l]
  port :set_log_nack_reg23 => [:jbi_log_nack_reg_23, :en]
  port :clk => [:jbi_log_nack_reg_23, :clk]
  port [:jbi_log_nack_reg_23, :q] => :jbi_log_nack_reg_23_q

  instance :jbi_log_nack_reg_22, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_22_din => [:jbi_log_nack_reg_22, :din]
  port :jbi_log_nack_reg_22_rst_l => [:jbi_log_nack_reg_22, :rst_l]
  port :set_log_nack_reg22 => [:jbi_log_nack_reg_22, :en]
  port :clk => [:jbi_log_nack_reg_22, :clk]
  port [:jbi_log_nack_reg_22, :q] => :jbi_log_nack_reg_22_q

  instance :jbi_log_nack_reg_21, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_21_din => [:jbi_log_nack_reg_21, :din]
  port :jbi_log_nack_reg_21_rst_l => [:jbi_log_nack_reg_21, :rst_l]
  port :set_log_nack_reg21 => [:jbi_log_nack_reg_21, :en]
  port :clk => [:jbi_log_nack_reg_21, :clk]
  port [:jbi_log_nack_reg_21, :q] => :jbi_log_nack_reg_21_q

  instance :jbi_log_nack_reg_20, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_20_din => [:jbi_log_nack_reg_20, :din]
  port :jbi_log_nack_reg_20_rst_l => [:jbi_log_nack_reg_20, :rst_l]
  port :set_log_nack_reg20 => [:jbi_log_nack_reg_20, :en]
  port :clk => [:jbi_log_nack_reg_20, :clk]
  port [:jbi_log_nack_reg_20, :q] => :jbi_log_nack_reg_20_q

  instance :jbi_log_nack_reg_19, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_19_din => [:jbi_log_nack_reg_19, :din]
  port :jbi_log_nack_reg_19_rst_l => [:jbi_log_nack_reg_19, :rst_l]
  port :set_log_nack_reg19 => [:jbi_log_nack_reg_19, :en]
  port :clk => [:jbi_log_nack_reg_19, :clk]
  port [:jbi_log_nack_reg_19, :q] => :jbi_log_nack_reg_19_q

  instance :jbi_log_nack_reg_18, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_18_din => [:jbi_log_nack_reg_18, :din]
  port :jbi_log_nack_reg_18_rst_l => [:jbi_log_nack_reg_18, :rst_l]
  port :set_log_nack_reg18 => [:jbi_log_nack_reg_18, :en]
  port :clk => [:jbi_log_nack_reg_18, :clk]
  port [:jbi_log_nack_reg_18, :q] => :jbi_log_nack_reg_18_q

  instance :jbi_log_nack_reg_17, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_17_din => [:jbi_log_nack_reg_17, :din]
  port :jbi_log_nack_reg_17_rst_l => [:jbi_log_nack_reg_17, :rst_l]
  port :set_log_nack_reg17 => [:jbi_log_nack_reg_17, :en]
  port :clk => [:jbi_log_nack_reg_17, :clk]
  port [:jbi_log_nack_reg_17, :q] => :jbi_log_nack_reg_17_q

  instance :jbi_log_nack_reg_16, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_16_din => [:jbi_log_nack_reg_16, :din]
  port :jbi_log_nack_reg_16_rst_l => [:jbi_log_nack_reg_16, :rst_l]
  port :set_log_nack_reg16 => [:jbi_log_nack_reg_16, :en]
  port :clk => [:jbi_log_nack_reg_16, :clk]
  port [:jbi_log_nack_reg_16, :q] => :jbi_log_nack_reg_16_q

  instance :jbi_log_nack_reg_15, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_15_din => [:jbi_log_nack_reg_15, :din]
  port :jbi_log_nack_reg_15_rst_l => [:jbi_log_nack_reg_15, :rst_l]
  port :set_log_nack_reg15 => [:jbi_log_nack_reg_15, :en]
  port :clk => [:jbi_log_nack_reg_15, :clk]
  port [:jbi_log_nack_reg_15, :q] => :jbi_log_nack_reg_15_q

  instance :jbi_log_nack_reg_14, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_14_din => [:jbi_log_nack_reg_14, :din]
  port :jbi_log_nack_reg_14_rst_l => [:jbi_log_nack_reg_14, :rst_l]
  port :set_log_nack_reg14 => [:jbi_log_nack_reg_14, :en]
  port :clk => [:jbi_log_nack_reg_14, :clk]
  port [:jbi_log_nack_reg_14, :q] => :jbi_log_nack_reg_14_q

  instance :jbi_log_nack_reg_13, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_13_din => [:jbi_log_nack_reg_13, :din]
  port :jbi_log_nack_reg_13_rst_l => [:jbi_log_nack_reg_13, :rst_l]
  port :set_log_nack_reg13 => [:jbi_log_nack_reg_13, :en]
  port :clk => [:jbi_log_nack_reg_13, :clk]
  port [:jbi_log_nack_reg_13, :q] => :jbi_log_nack_reg_13_q

  instance :jbi_log_nack_reg_12, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_12_din => [:jbi_log_nack_reg_12, :din]
  port :jbi_log_nack_reg_12_rst_l => [:jbi_log_nack_reg_12, :rst_l]
  port :set_log_nack_reg12 => [:jbi_log_nack_reg_12, :en]
  port :clk => [:jbi_log_nack_reg_12, :clk]
  port [:jbi_log_nack_reg_12, :q] => :jbi_log_nack_reg_12_q

  instance :jbi_log_nack_reg_11, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_11_din => [:jbi_log_nack_reg_11, :din]
  port :jbi_log_nack_reg_11_rst_l => [:jbi_log_nack_reg_11, :rst_l]
  port :set_log_nack_reg11 => [:jbi_log_nack_reg_11, :en]
  port :clk => [:jbi_log_nack_reg_11, :clk]
  port [:jbi_log_nack_reg_11, :q] => :jbi_log_nack_reg_11_q

  instance :jbi_log_nack_reg_10, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_10_din => [:jbi_log_nack_reg_10, :din]
  port :jbi_log_nack_reg_10_rst_l => [:jbi_log_nack_reg_10, :rst_l]
  port :set_log_nack_reg10 => [:jbi_log_nack_reg_10, :en]
  port :clk => [:jbi_log_nack_reg_10, :clk]
  port [:jbi_log_nack_reg_10, :q] => :jbi_log_nack_reg_10_q

  instance :jbi_log_nack_reg_9, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_9_din => [:jbi_log_nack_reg_9, :din]
  port :jbi_log_nack_reg_9_rst_l => [:jbi_log_nack_reg_9, :rst_l]
  port :set_log_nack_reg9 => [:jbi_log_nack_reg_9, :en]
  port :clk => [:jbi_log_nack_reg_9, :clk]
  port [:jbi_log_nack_reg_9, :q] => :jbi_log_nack_reg_9_q

  instance :jbi_log_nack_reg_8, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_8_din => [:jbi_log_nack_reg_8, :din]
  port :jbi_log_nack_reg_8_rst_l => [:jbi_log_nack_reg_8, :rst_l]
  port :set_log_nack_reg8 => [:jbi_log_nack_reg_8, :en]
  port :clk => [:jbi_log_nack_reg_8, :clk]
  port [:jbi_log_nack_reg_8, :q] => :jbi_log_nack_reg_8_q

  instance :jbi_log_nack_reg_7, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_7_din => [:jbi_log_nack_reg_7, :din]
  port :jbi_log_nack_reg_7_rst_l => [:jbi_log_nack_reg_7, :rst_l]
  port :set_log_nack_reg7 => [:jbi_log_nack_reg_7, :en]
  port :clk => [:jbi_log_nack_reg_7, :clk]
  port [:jbi_log_nack_reg_7, :q] => :jbi_log_nack_reg_7_q

  instance :jbi_log_nack_reg_6, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_6_din => [:jbi_log_nack_reg_6, :din]
  port :jbi_log_nack_reg_6_rst_l => [:jbi_log_nack_reg_6, :rst_l]
  port :set_log_nack_reg6 => [:jbi_log_nack_reg_6, :en]
  port :clk => [:jbi_log_nack_reg_6, :clk]
  port [:jbi_log_nack_reg_6, :q] => :jbi_log_nack_reg_6_q

  instance :jbi_log_nack_reg_5, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_5_din => [:jbi_log_nack_reg_5, :din]
  port :jbi_log_nack_reg_5_rst_l => [:jbi_log_nack_reg_5, :rst_l]
  port :set_log_nack_reg5 => [:jbi_log_nack_reg_5, :en]
  port :clk => [:jbi_log_nack_reg_5, :clk]
  port [:jbi_log_nack_reg_5, :q] => :jbi_log_nack_reg_5_q

  instance :jbi_log_nack_reg_4, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_4_din => [:jbi_log_nack_reg_4, :din]
  port :jbi_log_nack_reg_4_rst_l => [:jbi_log_nack_reg_4, :rst_l]
  port :set_log_nack_reg4 => [:jbi_log_nack_reg_4, :en]
  port :clk => [:jbi_log_nack_reg_4, :clk]
  port [:jbi_log_nack_reg_4, :q] => :jbi_log_nack_reg_4_q

  instance :jbi_log_nack_reg_3, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_3_din => [:jbi_log_nack_reg_3, :din]
  port :jbi_log_nack_reg_3_rst_l => [:jbi_log_nack_reg_3, :rst_l]
  port :set_log_nack_reg3 => [:jbi_log_nack_reg_3, :en]
  port :clk => [:jbi_log_nack_reg_3, :clk]
  port [:jbi_log_nack_reg_3, :q] => :jbi_log_nack_reg_3_q

  instance :jbi_log_nack_reg_2, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_2_din => [:jbi_log_nack_reg_2, :din]
  port :jbi_log_nack_reg_2_rst_l => [:jbi_log_nack_reg_2, :rst_l]
  port :set_log_nack_reg2 => [:jbi_log_nack_reg_2, :en]
  port :clk => [:jbi_log_nack_reg_2, :clk]
  port [:jbi_log_nack_reg_2, :q] => :jbi_log_nack_reg_2_q

  instance :jbi_log_nack_reg_1, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_1_din => [:jbi_log_nack_reg_1, :din]
  port :jbi_log_nack_reg_1_rst_l => [:jbi_log_nack_reg_1, :rst_l]
  port :set_log_nack_reg1 => [:jbi_log_nack_reg_1, :en]
  port :clk => [:jbi_log_nack_reg_1, :clk]
  port [:jbi_log_nack_reg_1, :q] => :jbi_log_nack_reg_1_q

  instance :jbi_log_nack_reg_0, DffrleNs28, SIZE: 1
  port :jbi_log_nack_reg_0_din => [:jbi_log_nack_reg_0, :din]
  port :jbi_log_nack_reg_0_rst_l => [:jbi_log_nack_reg_0, :rst_l]
  port :set_log_nack_reg0 => [:jbi_log_nack_reg_0, :en]
  port :clk => [:jbi_log_nack_reg_0, :clk]
  port [:jbi_log_nack_reg_0, :q] => :jbi_log_nack_reg_0_q

  instance :jbi_log_arb_reg_34_32, DffeNs26, SIZE: 3
  port :jbi_log_arb_myreq => [:jbi_log_arb_reg_34_32, :din]
  port :jbi_log_arb_reg_wr => [:jbi_log_arb_reg_34_32, :en]
  port :clk => [:jbi_log_arb_reg_34_32, :clk]
  port [:jbi_log_arb_reg_34_32, :q] => :jbi_log_arb_reg_34_32_q

  instance :jbi_log_arb_reg_26_24, DffeNs26, SIZE: 3
  port :jbi_log_arb_reqtype => [:jbi_log_arb_reg_26_24, :din]
  port :jbi_log_arb_reg_wr => [:jbi_log_arb_reg_26_24, :en]
  port :clk => [:jbi_log_arb_reg_26_24, :clk]
  port [:jbi_log_arb_reg_26_24, :q] => :jbi_log_arb_reg_26_24_q

  instance :jbi_log_arb_reg_22_16, DffeNs, SIZE: 7
  port :jbi_log_arb_aok => [:jbi_log_arb_reg_22_16, :din]
  port :jbi_log_arb_reg_wr => [:jbi_log_arb_reg_22_16, :en]
  port :clk => [:jbi_log_arb_reg_22_16, :clk]
  port [:jbi_log_arb_reg_22_16, :q] => :jbi_log_arb_reg_22_16_q

  instance :jbi_log_arb_reg_14_8, DffeNs, SIZE: 7
  port :jbi_log_arb_dok => [:jbi_log_arb_reg_14_8, :din]
  port :jbi_log_arb_reg_wr => [:jbi_log_arb_reg_14_8, :en]
  port :clk => [:jbi_log_arb_reg_14_8, :clk]
  port [:jbi_log_arb_reg_14_8, :q] => :jbi_log_arb_reg_14_8_q

  instance :jbi_log_arb_reg_6_0, DffeNs, SIZE: 7
  port :jbi_log_arb_jreq => [:jbi_log_arb_reg_6_0, :din]
  port :jbi_log_arb_reg_wr => [:jbi_log_arb_reg_6_0, :en]
  port :clk => [:jbi_log_arb_reg_6_0, :clk]
  port [:jbi_log_arb_reg_6_0, :q] => :jbi_log_arb_reg_6_0_q

  instance :jbi_l2_timeout_reg_31_0, DffeNs11, SIZE: 32
  port :jbi_l2_timeout_reg_31_0_din => [:jbi_l2_timeout_reg_31_0, :din]
  port :write_jbi_l2_timeout => [:jbi_l2_timeout_reg_31_0, :en]
  port :clk => [:jbi_l2_timeout_reg_31_0, :clk]
  port [:jbi_l2_timeout_reg_31_0, :q] => :jbi_l2_timeout_reg_31_0_q

  instance :jbi_arb_timeout_reg_31_0, DffeNs11, SIZE: 32
  port :jbi_arb_timeout_reg_31_0_din => [:jbi_arb_timeout_reg_31_0, :din]
  port :write_jbi_arb_timeout => [:jbi_arb_timeout_reg_31_0, :en]
  port :clk => [:jbi_arb_timeout_reg_31_0, :clk]
  port [:jbi_arb_timeout_reg_31_0, :q] => :jbi_arb_timeout_reg_31_0_q

  instance :jbi_trans_timeout_reg_31_0, DffeNs11, SIZE: 32
  port :jbi_trans_timeout_reg_31_0_din => [:jbi_trans_timeout_reg_31_0, :din]
  port :write_jbi_trans_timeout => [:jbi_trans_timeout_reg_31_0, :en]
  port :clk => [:jbi_trans_timeout_reg_31_0, :clk]
  port [:jbi_trans_timeout_reg_31_0, :q] => :jbi_trans_timeout_reg_31_0_q

  instance :jbi_intr_timeout_reg_31_0, DffeNs11, SIZE: 32
  port :jbi_intr_timeout_reg_31_0_din => [:jbi_intr_timeout_reg_31_0, :din]
  port :write_jbi_intr_timeout => [:jbi_intr_timeout_reg_31_0, :en]
  port :clk => [:jbi_intr_timeout_reg_31_0, :clk]
  port [:jbi_intr_timeout_reg_31_0, :q] => :jbi_intr_timeout_reg_31_0_q

  instance :jbi_memsize_reg_37_30, DffeNs55, SIZE: 8
  port :jbi_memsize_reg_37_30_din => [:jbi_memsize_reg_37_30, :din]
  port :write_jbi_memsize => [:jbi_memsize_reg_37_30, :en]
  port :clk => [:jbi_memsize_reg_37_30, :clk]
  port [:jbi_memsize_reg_37_30, :q] => :jbi_memsize_reg_37_30_q

  instance :jbi_perf_ctl_reg_7_4, DffeNs29, SIZE: 4
  port :jbi_perf_ctl_reg_7_4_din => [:jbi_perf_ctl_reg_7_4, :din]
  port :write_jbi_perf_ctl => [:jbi_perf_ctl_reg_7_4, :en]
  port :clk => [:jbi_perf_ctl_reg_7_4, :clk]
  port [:jbi_perf_ctl_reg_7_4, :q] => :jbi_perf_ctl_reg_7_4_q

  instance :jbi_perf_ctl_reg_3_0, DffeNs29, SIZE: 4
  port :jbi_perf_ctl_reg_3_0_din => [:jbi_perf_ctl_reg_3_0, :din]
  port :write_jbi_perf_ctl => [:jbi_perf_ctl_reg_3_0, :en]
  port :clk => [:jbi_perf_ctl_reg_3_0, :clk]
  port [:jbi_perf_ctl_reg_3_0, :q] => :jbi_perf_ctl_reg_3_0_q

  instance :jbi_perf_count_reg_63, DffeNs22, SIZE: 1
  port :next_jbi_perf_count_sticky1 => [:jbi_perf_count_reg_63, :din]
  port :write_jbi_perf_count_sticky1 => [:jbi_perf_count_reg_63, :en]
  port :clk => [:jbi_perf_count_reg_63, :clk]
  port [:jbi_perf_count_reg_63, :q] => :jbi_perf_count_sticky1

  instance :jbi_perf_count_reg_62_32, DffeNs58, SIZE: 31
  port :next_jbi_perf_count1 => [:jbi_perf_count_reg_62_32, :din]
  port :write_jbi_perf_count1 => [:jbi_perf_count_reg_62_32, :en]
  port :clk => [:jbi_perf_count_reg_62_32, :clk]
  port [:jbi_perf_count_reg_62_32, :q] => :jbi_perf_count1

  instance :jbi_perf_count_reg_31, DffeNs22, SIZE: 1
  port :next_jbi_perf_count_sticky0 => [:jbi_perf_count_reg_31, :din]
  port :write_jbi_perf_count_sticky0 => [:jbi_perf_count_reg_31, :en]
  port :clk => [:jbi_perf_count_reg_31, :clk]
  port [:jbi_perf_count_reg_31, :q] => :jbi_perf_count_sticky0

  instance :jbi_perf_count_reg_30_0, DffeNs58, SIZE: 31
  port :next_jbi_perf_count0 => [:jbi_perf_count_reg_30_0, :din]
  port :write_jbi_perf_count0 => [:jbi_perf_count_reg_30_0, :en]
  port :clk => [:jbi_perf_count_reg_30_0, :clk]
  port [:jbi_perf_count_reg_30_0, :q] => :jbi_perf_count0

  instance :u_add_csr_perf_blk_q_00, JbiAdder4b
  port [:u_add_csr_perf_blk_q_00, :sum] => :u_add_csr_perf_blk_q_00_sum
  port [:u_add_csr_perf_blk_q_00, :cout] => :csr_perf_blk_q_co00
  port :min_csr_perf_blk_q0 => [:u_add_csr_perf_blk_q_00, :oper1]
  port :min_csr_perf_blk_q1 => [:u_add_csr_perf_blk_q_00, :oper2]
  port :u_add_csr_perf_blk_q_00_cin => [:u_add_csr_perf_blk_q_00, :cin]

  instance :u_add_csr_perf_blk_q_01, JbiAdder4b
  port [:u_add_csr_perf_blk_q_01, :sum] => :u_add_csr_perf_blk_q_01_sum
  port [:u_add_csr_perf_blk_q_01, :cout] => :csr_perf_blk_q_co01
  port :min_csr_perf_blk_q2 => [:u_add_csr_perf_blk_q_01, :oper1]
  port :min_csr_perf_blk_q3 => [:u_add_csr_perf_blk_q_01, :oper2]
  port :u_add_csr_perf_blk_q_01_cin => [:u_add_csr_perf_blk_q_01, :cin]

  instance :u_add_csr_perf_blk_q_1, JbiAdder5b
  port [:u_add_csr_perf_blk_q_1, :sum] => :csr_perf_blk_q_s1
  port [:u_add_csr_perf_blk_q_1, :cout] => :csr_perf_blk_q_co1
  port :u_add_csr_perf_blk_q_1_oper1 => [:u_add_csr_perf_blk_q_1, :oper1]
  port :u_add_csr_perf_blk_q_1_oper2 => [:u_add_csr_perf_blk_q_1, :oper2]
  port :u_add_csr_perf_blk_q_1_cin => [:u_add_csr_perf_blk_q_1, :cin]

  behavior do
    write_jbi_config <= (ncio_csr_write & (ncio_csr_write_addr == lit(0, width: 24)))
    next_fst_rst_presync <= (~ctu_jbi_fst_rst_l)
    next_fst_rst_sync <= fst_rst_presync
    write_jbi_config_48_49 <= (fst_rst_sync | write_jbi_config)
    jbi_config_reg_din <= mux(fst_rst_sync, cat(mout_port_5_present, mout_port_4_present), ncio_csr_write_data[49..48])
    _jbi_config_read_data_1 = cat(
      jbi_config_reg_50_q, jbi_config_reg_49_48_q, jbi_config_reg_47_46_q, jbi_config_reg_45_44_q
    )
    jbi_config_read_data <= cat(
      lit(0, width: 4), lit(0, width: 1), lit(0, width: 1), lit(127, width: 7),
      _jbi_config_read_data_1, lit(0, width: 4), jbi_config_reg_39_38_q, lit(62, width: 6),
      cat(jbi_config_reg_31_28_q, jbi_config_reg_27_22_q), lit(0, width: 5), lit(0, width: 15),
      jbi_config_reg_1_0_q
    )
    csr_jbi_config_port_pres <= _jbi_config_read_data_1
    jbi_io_config_dtl <= jbi_config_reg_39_38_q
    csr_jbi_config_arb_mode <= jbi_config_reg_1_0_q
    write_jbi_config2 <= (ncio_csr_write & (ncio_csr_write_addr == lit(8, width: 24)))
    jbi_config2_read_data <= cat(
      lit(0, width: 32), cat(jbi_config2_reg_31_q, jbi_config2_reg_30_28_q), jbi_config2_reg_27_24_q,
      lit(0, width: 2), jbi_config2_reg_21_20_q, lit(0, width: 2), jbi_config2_reg_17_16_q,
      jbi_config2_reg_15_12_q, jbi_config2_reg_11_q, jbi_config2_reg_10_q, jbi_config2_reg_9_q,
      jbi_config2_reg_8_q, lit(0, width: 4), jbi_config2_reg_3_0_q
    )
    csr_jbi_config2_iq_high <= cat(jbi_config2_reg_31_q, jbi_config2_reg_30_28_q)
    csr_jbi_config2_iq_low <= jbi_config2_reg_27_24_q
    csr_jbi_config2_max_rd <= jbi_config2_reg_21_20_q
    csr_jbi_config2_max_wris <= jbi_config2_reg_17_16_q
    csr_jbi_config2_max_wr <= jbi_config2_reg_15_12_q
    csr_jbi_config2_ord_wr <= jbi_config2_reg_11_q
    csr_jbi_config2_ord_int <= jbi_config2_reg_10_q
    csr_jbi_config2_ord_pio <= jbi_config2_reg_9_q
    csr_jbi_config2_ord_rd <= jbi_config2_reg_8_q
    csr_jbi_config2_max_pio <= jbi_config2_reg_3_0_q
    write_jbi_int_mrgn <= ((ncio_csr_write & (ncio_csr_write_addr == lit(16, width: 24))) & (~sehold))
    _jbi_int_mrgn_read_data_2 = cat(
      jbi_int_mrgn_reg_12_q, jbi_int_mrgn_reg_11_q, jbi_int_mrgn_reg_10_q, jbi_int_mrgn_reg_9_q,
      jbi_int_mrgn_reg_8_q
    )
    _jbi_int_mrgn_read_data_3 = cat(
      jbi_int_mrgn_reg_4_q, jbi_int_mrgn_reg_3_q, jbi_int_mrgn_reg_2_q, jbi_int_mrgn_reg_1_q,
      jbi_int_mrgn_reg_0_q
    )
    jbi_int_mrgn_read_data <= cat(
      lit(0, width: 1).replicate(51), _jbi_int_mrgn_read_data_2, lit(0, width: 1).replicate(3),
      _jbi_int_mrgn_read_data_3
    )
    csr_16x65array_margin <= _jbi_int_mrgn_read_data_3
    csr_16x81array_margin <= _jbi_int_mrgn_read_data_2
    write_jbi_debug <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x4000, width: 24)))
    jbi_debug_read_data <= cat(lit(0, width: 63), jbi_debug_reg_0_q)
    csr_jbi_debug_info_enb <= jbi_debug_reg_0_q
    write_jbi_debug_arb <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x4100, width: 24)))
    jbi_debug_arb_read_data <= cat(
      lit(0, width: 32), jbi_debug_arb_reg_31_25_q, jbi_debug_arb_reg_24_q, lit(0, width: 1),
      cat(jbi_debug_arb_reg_22_21_q, jbi_debug_arb_reg_20_18_q), lit(0, width: 1),
      cat(jbi_debug_arb_reg_16_q, jbi_debug_arb_reg_15_12_q), jbi_debug_arb_reg_11_q,
      jbi_debug_arb_reg_10_q, cat(jbi_debug_arb_reg_9_q, jbi_debug_arb_reg_8_0_q)
    )
    csr_jbi_debug_arb_tstamp_wrap <= jbi_debug_arb_reg_31_25_q
    csr_jbi_debug_arb_alternate <= jbi_debug_arb_reg_24_q
    csr_jbi_debug_arb_hi_water <= cat(jbi_debug_arb_reg_22_21_q, jbi_debug_arb_reg_20_18_q)
    csr_jbi_debug_arb_lo_water <= cat(jbi_debug_arb_reg_16_q, jbi_debug_arb_reg_15_12_q)
    csr_jbi_debug_arb_data_arb <= jbi_debug_arb_reg_11_q
    csr_jbi_debug_arb_aggr_arb <= jbi_debug_arb_reg_10_q
    csr_jbi_debug_arb_max_wait <= cat(jbi_debug_arb_reg_9_q, jbi_debug_arb_reg_8_0_q)
    csr_jbi_debug_arb_alternate_set_l <= (~write_jbi_debug_arb)
    write_jbi_err_inject <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x4800, width: 24)))
    jbi_err_inject_input_rst_l <= (rst_l & (~min_csr_inject_input_done))
    jbi_err_inject_output_rst_l <= (~((~rst_l) | mout_csr_inject_output_done))
    jbi_err_inject_read_data <= cat(lit(0, width: 33), jbi_err_inject)
    csr_jbi_err_inject_output <= jbi_err_inject_reg_30_q
    csr_jbi_err_inject_input <= jbi_err_inject_reg_29_q
    csr_jbi_err_inject_errtype <= jbi_err_inject_reg_28_q
    csr_jbi_err_inject_xormask <= jbi_err_inject_reg_27_24_q
    csr_jbi_err_inject_count <= jbi_err_inject_reg_23_0_q
    write_jbi_error_config <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10000, width: 24)))
    jbi_error_config_read_data <= cat(
      lit(0, width: 59), jbi_error_config_reg_4_q, jbi_error_config_reg_3_q, jbi_error_config_reg_2_q,
      lit(0, width: 2)
    )
    csr_jbi_error_config_fe_enb <= jbi_error_config_reg_4_q
    csr_jbi_error_config_erren <= jbi_error_config_reg_3_q
    csr_jbi_error_config_sigen <= jbi_error_config_reg_2_q
    write_jbi_error_log <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10020, width: 24)))
    csr_err_l2_to <= (((min_csr_err_l2_to0 | min_csr_err_l2_to1) | min_csr_err_l2_to2) | min_csr_err_l2_to3)
    csr_err_intr_to <= reduce_or(ncio_csr_err_intr_to)
    log_any_seen <= reduce_or(jbi_error_log_read_data)
    _log_fatal_seen_4 = (((jbi_error_log_reg_28_q | jbi_error_log_reg_27_q) | jbi_error_log_reg_26_q) | jbi_error_log_reg_25_q)
    log_fatal_seen <= (_log_fatal_seen_4 | jbi_error_log_reg_24_q)
    set_error_log28 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_28_q) & (~log_fatal_seen)) & min_csr_err_apar)
    set_error_log27 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_27_q) & (~log_fatal_seen)) & mout_csr_err_cpar)
    set_error_log26 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_26_q) & (~log_fatal_seen)) & min_csr_err_adtype)
    set_error_log25 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_25_q) & (~log_fatal_seen)) & csr_err_l2_to)
    set_error_log24 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_24_q) & (~log_fatal_seen)) & mout_csr_err_arb_to)
    _set_error_log17_5 = (((csr_jbi_error_config_erren & jbi_log_enb_reg_17_q) & (~log_any_seen)) & mout_csr_err_fatal[1])
    set_error_log17 <= (_set_error_log17_5 & csr_jbi_config_port_pres[5])
    _set_error_log16_6 = (((csr_jbi_error_config_erren & jbi_log_enb_reg_16_q) & (~log_any_seen)) & mout_csr_err_fatal[0])
    set_error_log16 <= (_set_error_log16_6 & csr_jbi_config_port_pres[4])
    set_error_log15 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_15_q) & (~log_any_seen)) & min_csr_err_dpar_wr)
    set_error_log14 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_14_q) & (~log_any_seen)) & min_csr_err_dpar_rd)
    set_error_log13 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_13_q) & (~log_any_seen)) & min_csr_err_dpar_o)
    set_error_log12 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_12_q) & (~log_any_seen)) & min_csr_err_rep_ue)
    set_error_log11 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_11_q) & (~log_any_seen)) & min_csr_err_illegal)
    set_error_log10 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_10_q) & (~log_any_seen)) & min_csr_err_unsupp)
    set_error_log9 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_9_q) & (~log_any_seen)) & min_csr_err_nonex_wr)
    set_error_log8 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_8_q) & (~log_any_seen)) & min_csr_err_nonex_rd)
    set_error_log5 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_5_q) & (~log_any_seen)) & mout_csr_err_read_to)
    set_error_log4 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_4_q) & (~log_any_seen)) & min_csr_err_unmap_wr)
    set_error_log2 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_2_q) & (~log_any_seen)) & min_csr_err_err_cycle)
    set_error_log1 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_1_q) & (~log_any_seen)) & min_csr_err_unexp_dr)
    set_error_log0 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_0_q) & (~log_any_seen)) & csr_err_intr_to)
    _jbi_error_log_read_data_7 = cat(
      jbi_error_log_reg_28_q, jbi_error_log_reg_27_q, jbi_error_log_reg_26_q, jbi_error_log_reg_25_q,
      jbi_error_log_reg_24_q
    )
    _jbi_error_log_read_data_8 = cat(
      jbi_error_log_reg_17_q, jbi_error_log_reg_16_q, jbi_error_log_reg_15_q, jbi_error_log_reg_14_q,
      jbi_error_log_reg_13_q, jbi_error_log_reg_12_q, jbi_error_log_reg_11_q, jbi_error_log_reg_10_q,
      jbi_error_log_reg_9_q, jbi_error_log_reg_8_q
    )
    jbi_error_log_read_data <= cat(
      lit(0, width: 35), _jbi_error_log_read_data_7, lit(0, width: 6), _jbi_error_log_read_data_8,
      lit(0, width: 2), cat(jbi_error_log_reg_5_q, jbi_error_log_reg_4_q), lit(0, width: 1),
      cat(jbi_error_log_reg_2_q, jbi_error_log_reg_1_q, jbi_error_log_reg_0_q)
    )
    write_jbi_error_ovf <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10028, width: 24)))
    set_error_ovf28 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_28_q) & log_fatal_seen) & min_csr_err_apar)
    set_error_ovf27 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_27_q) & log_fatal_seen) & mout_csr_err_cpar)
    set_error_ovf26 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_26_q) & log_fatal_seen) & min_csr_err_adtype)
    set_error_ovf25 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_25_q) & log_fatal_seen) & csr_err_l2_to)
    set_error_ovf24 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_24_q) & log_fatal_seen) & mout_csr_err_arb_to)
    set_error_ovf17 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_17_q) & log_any_seen) & mout_csr_err_fatal[1])
    set_error_ovf16 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_16_q) & log_any_seen) & mout_csr_err_fatal[0])
    set_error_ovf15 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_15_q) & log_any_seen) & min_csr_err_dpar_wr)
    set_error_ovf14 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_14_q) & log_any_seen) & min_csr_err_dpar_rd)
    set_error_ovf13 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_13_q) & log_any_seen) & min_csr_err_dpar_o)
    set_error_ovf12 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_12_q) & log_any_seen) & min_csr_err_rep_ue)
    set_error_ovf11 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_11_q) & log_any_seen) & min_csr_err_illegal)
    set_error_ovf10 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_10_q) & log_any_seen) & min_csr_err_unsupp)
    set_error_ovf9 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_9_q) & log_any_seen) & min_csr_err_nonex_wr)
    set_error_ovf8 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_8_q) & log_any_seen) & min_csr_err_nonex_rd)
    set_error_ovf5 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_5_q) & log_any_seen) & mout_csr_err_read_to)
    set_error_ovf4 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_4_q) & log_any_seen) & min_csr_err_unmap_wr)
    set_error_ovf2 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_2_q) & log_any_seen) & min_csr_err_err_cycle)
    set_error_ovf1 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_1_q) & log_any_seen) & min_csr_err_unexp_dr)
    set_error_ovf0 <= (((csr_jbi_error_config_erren & jbi_log_enb_reg_0_q) & log_any_seen) & csr_err_intr_to)
    _jbi_error_ovf_read_data_9 = cat(
      jbi_error_ovf_reg_28_q, jbi_error_ovf_reg_27_q, jbi_error_ovf_reg_26_q, jbi_error_ovf_reg_25_q,
      jbi_error_ovf_reg_24_q
    )
    _jbi_error_ovf_read_data_10 = cat(
      jbi_error_ovf_reg_17_q, jbi_error_ovf_reg_16_q, jbi_error_ovf_reg_15_q, jbi_error_ovf_reg_14_q,
      jbi_error_ovf_reg_13_q, jbi_error_ovf_reg_12_q, jbi_error_ovf_reg_11_q, jbi_error_ovf_reg_10_q,
      jbi_error_ovf_reg_9_q, jbi_error_ovf_reg_8_q
    )
    jbi_error_ovf_read_data <= cat(
      lit(0, width: 35), _jbi_error_ovf_read_data_9, lit(0, width: 6), _jbi_error_ovf_read_data_10,
      lit(0, width: 2), cat(jbi_error_ovf_reg_5_q, jbi_error_ovf_reg_4_q), lit(0, width: 1),
      cat(jbi_error_ovf_reg_2_q, jbi_error_ovf_reg_1_q, jbi_error_ovf_reg_0_q)
    )
    write_jbi_log_enb <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10030, width: 24)))
    _jbi_log_enb_read_data_11 = cat(
      jbi_log_enb_reg_28_q, jbi_log_enb_reg_27_q, jbi_log_enb_reg_26_q, jbi_log_enb_reg_25_q,
      jbi_log_enb_reg_24_q
    )
    _jbi_log_enb_read_data_12 = cat(
      jbi_log_enb_reg_17_q, jbi_log_enb_reg_16_q, jbi_log_enb_reg_15_q, jbi_log_enb_reg_14_q,
      jbi_log_enb_reg_13_q, jbi_log_enb_reg_12_q, jbi_log_enb_reg_11_q, jbi_log_enb_reg_10_q,
      jbi_log_enb_reg_9_q, jbi_log_enb_reg_8_q
    )
    jbi_log_enb_read_data <= cat(
      lit(0, width: 35), _jbi_log_enb_read_data_11, lit(0, width: 6), _jbi_log_enb_read_data_12,
      lit(0, width: 2), cat(jbi_log_enb_reg_5_q, jbi_log_enb_reg_4_q), lit(0, width: 1),
      cat(jbi_log_enb_reg_2_q, jbi_log_enb_reg_1_q, jbi_log_enb_reg_0_q)
    )
    csr_jbi_log_enb_apar <= jbi_log_enb_reg_28_q
    csr_jbi_log_enb_dpar_wr <= jbi_log_enb_reg_15_q
    csr_jbi_log_enb_dpar_rd <= jbi_log_enb_reg_14_q
    csr_jbi_log_enb_dpar_o <= jbi_log_enb_reg_13_q
    csr_jbi_log_enb_rep_ue <= jbi_log_enb_reg_12_q
    csr_jbi_log_enb_nonex_rd <= jbi_log_enb_reg_8_q
    csr_jbi_log_enb_read_to <= jbi_log_enb_reg_5_q
    csr_jbi_log_enb_err_cycle <= jbi_log_enb_reg_2_q
    csr_jbi_log_enb_unexp_dr <= jbi_log_enb_reg_1_q
    write_jbi_sig_enb <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10038, width: 24)))
    _jbi_sig_enb_read_data_13 = cat(
      jbi_sig_enb_reg_28_q, jbi_sig_enb_reg_27_q, jbi_sig_enb_reg_26_q, jbi_sig_enb_reg_25_q,
      jbi_sig_enb_reg_24_q
    )
    _jbi_sig_enb_read_data_14 = cat(
      jbi_sig_enb_reg_17_q, jbi_sig_enb_reg_16_q, jbi_sig_enb_reg_15_q, jbi_sig_enb_reg_14_q,
      jbi_sig_enb_reg_13_q, jbi_sig_enb_reg_12_q, jbi_sig_enb_reg_11_q, jbi_sig_enb_reg_10_q,
      jbi_sig_enb_reg_9_q, jbi_sig_enb_reg_8_q
    )
    jbi_sig_enb_read_data <= cat(
      lit(0, width: 35), _jbi_sig_enb_read_data_13, lit(0, width: 6), _jbi_sig_enb_read_data_14,
      lit(0, width: 2), cat(jbi_sig_enb_reg_5_q, jbi_sig_enb_reg_4_q), lit(0, width: 1),
      cat(jbi_sig_enb_reg_2_q, jbi_sig_enb_reg_1_q, jbi_sig_enb_reg_0_q)
    )
    _next_jbi_clk_tr_15 = (((jbi_log_enb_reg_28_q & min_csr_err_apar) | (jbi_log_enb_reg_27_q & mout_csr_err_cpar)) | (jbi_log_enb_reg_26_q & min_csr_err_adtype))
    _next_jbi_clk_tr_16 = ((_next_jbi_clk_tr_15 | (jbi_log_enb_reg_25_q & csr_err_l2_to)) | (jbi_log_enb_reg_24_q & mout_csr_err_arb_to))
    _next_jbi_clk_tr_17 = ((_next_jbi_clk_tr_16 | (jbi_log_enb_reg_17_q & mout_csr_err_fatal[1])) | (jbi_log_enb_reg_16_q & mout_csr_err_fatal[0]))
    _next_jbi_clk_tr_18 = ((_next_jbi_clk_tr_17 | (jbi_log_enb_reg_15_q & min_csr_err_dpar_wr)) | (jbi_log_enb_reg_14_q & min_csr_err_dpar_rd))
    _next_jbi_clk_tr_19 = ((_next_jbi_clk_tr_18 | (jbi_log_enb_reg_13_q & min_csr_err_dpar_o)) | (jbi_log_enb_reg_12_q & min_csr_err_rep_ue))
    _next_jbi_clk_tr_20 = ((_next_jbi_clk_tr_19 | (jbi_log_enb_reg_11_q & min_csr_err_illegal)) | (jbi_log_enb_reg_10_q & min_csr_err_unsupp))
    _next_jbi_clk_tr_21 = ((_next_jbi_clk_tr_20 | (jbi_log_enb_reg_9_q & min_csr_err_nonex_wr)) | (jbi_log_enb_reg_8_q & min_csr_err_nonex_rd))
    _next_jbi_clk_tr_22 = ((_next_jbi_clk_tr_21 | (jbi_log_enb_reg_5_q & mout_csr_err_read_to)) | (jbi_log_enb_reg_4_q & min_csr_err_unmap_wr))
    _next_jbi_clk_tr_23 = ((_next_jbi_clk_tr_22 | (jbi_log_enb_reg_2_q & min_csr_err_err_cycle)) | (jbi_log_enb_reg_1_q & min_csr_err_unexp_dr))
    next_jbi_clk_tr <= (csr_jbi_error_config_sigen & (_next_jbi_clk_tr_23 | (jbi_log_enb_reg_0_q & csr_err_intr_to)))
    _csr_int_req_24 = ((_next_jbi_clk_tr_16 | (jbi_sig_enb_reg_17_q & mout_csr_err_fatal[1])) | (jbi_sig_enb_reg_16_q & mout_csr_err_fatal[0]))
    _csr_int_req_25 = ((_csr_int_req_24 | (jbi_sig_enb_reg_15_q & min_csr_err_dpar_wr)) | (jbi_sig_enb_reg_14_q & min_csr_err_dpar_rd))
    _csr_int_req_26 = ((_csr_int_req_25 | (jbi_sig_enb_reg_13_q & min_csr_err_dpar_o)) | (jbi_sig_enb_reg_12_q & min_csr_err_rep_ue))
    _csr_int_req_27 = ((_csr_int_req_26 | (jbi_sig_enb_reg_11_q & min_csr_err_illegal)) | (jbi_sig_enb_reg_10_q & min_csr_err_unsupp))
    _csr_int_req_28 = ((_csr_int_req_27 | (jbi_sig_enb_reg_9_q & min_csr_err_nonex_wr)) | (jbi_sig_enb_reg_8_q & min_csr_err_nonex_rd))
    _csr_int_req_29 = ((_csr_int_req_28 | (jbi_sig_enb_reg_5_q & mout_csr_err_read_to)) | (jbi_sig_enb_reg_4_q & min_csr_err_unmap_wr))
    _csr_int_req_30 = ((_csr_int_req_29 | (jbi_sig_enb_reg_2_q & min_csr_err_err_cycle)) | (jbi_sig_enb_reg_1_q & min_csr_err_unexp_dr))
    csr_int_req <= (csr_jbi_error_config_erren & (_csr_int_req_30 | (jbi_sig_enb_reg_0_q & csr_err_intr_to)))
    _next_csr_dok_on_31 = (((jbi_sig_enb_reg_28_q & min_csr_err_apar) | (jbi_sig_enb_reg_27_q & mout_csr_err_cpar)) | (jbi_sig_enb_reg_26_q & min_csr_err_adtype))
    _next_csr_dok_on_32 = ((_next_csr_dok_on_31 | (jbi_sig_enb_reg_25_q & csr_err_l2_to)) | (jbi_sig_enb_reg_24_q & mout_csr_err_arb_to))
    next_csr_dok_on <= (csr_jbi_error_config_erren & _next_csr_dok_on_32)
    ad_fatal_err <= ((set_error_log28 | set_error_log27) | set_error_log26)
    _ad_uncorr_err_33 = (((((set_error_log15 | set_error_log14) | set_error_log13) | set_error_log12) | set_error_log11) | set_error_log10)
    ad_uncorr_err <= (((((_ad_uncorr_err_33 | set_error_log9) | set_error_log8) | set_error_log4) | set_error_log2) | set_error_log1)
    write_jbi_log_addr <= (min_csr_write_log_addr & (~log_any_seen))
    jbi_log_addr_read_data <= cat(
      jbi_log_addr_reg_63_61_q, lit(0, width: 5),
      cat(jbi_log_addr_reg_55_48_q, jbi_log_addr_reg_47_43_q, jbi_log_addr_reg_42_0_q)
    )
    write_jbi_log_ctl <= (((ad_uncorr_err | (ad_fatal_err & (~log_any_seen))) | set_error_log28) | set_error_log26)
    _jbi_log_ctrl_read_data_34 = cat(
      jbi_log_ctrl_reg_59_56_q, jbi_log_ctrl_reg_55_48_q, jbi_log_ctrl_reg_47_40_q,
      jbi_log_ctrl_reg_39_32_q, jbi_log_ctrl_reg_31_24_q, jbi_log_ctrl_reg_23_16_q,
      jbi_log_ctrl_reg_15_8_q, jbi_log_ctrl_reg_7_0_q
    )
    jbi_log_ctrl_read_data <= cat(jbi_log_ctrl_reg_63_61_q, lit(0, width: 1), _jbi_log_ctrl_read_data_34)
    write_jbi_log_data0_addr <= ((ad_uncorr_err | (ad_fatal_err & (~log_any_seen))) | set_error_log28)
    jbi_log_data0_read_data <= jbi_log_data0
    write_jbi_log_data1_addr <= ((ad_uncorr_err | (ad_fatal_err & (~log_any_seen))) | set_error_log28)
    jbi_log_data1_read_data <= jbi_log_data1
    jbi_log_par_reg_wr <= ((ad_uncorr_err | (ad_fatal_err & (~log_any_seen))) | set_error_log27)
    jbi_log_par_read_data <= cat(
      lit(0, width: 31), jbi_log_par_reg_63_61_q, lit(0, width: 6),
      cat(jbi_log_par_reg_59_56_q, jbi_log_par_reg_55_48_q), lit(0, width: 6),
      cat(jbi_log_par_reg_47_40_q, jbi_log_par_reg_39_32_q), lit(0, width: 1), jbi_log_par_reg_6_0_q
    )
    write_jbi_log_nack <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10070, width: 24)))
    log_nack_enb <= (csr_jbi_error_config_erren & jbi_log_enb_reg_0_q)
    set_log_nack_reg31 <= (log_nack_enb & ncio_csr_err_intr_to[31])
    set_log_nack_reg30 <= (log_nack_enb & ncio_csr_err_intr_to[30])
    set_log_nack_reg29 <= (log_nack_enb & ncio_csr_err_intr_to[29])
    set_log_nack_reg28 <= (log_nack_enb & ncio_csr_err_intr_to[28])
    set_log_nack_reg27 <= (log_nack_enb & ncio_csr_err_intr_to[27])
    set_log_nack_reg26 <= (log_nack_enb & ncio_csr_err_intr_to[26])
    set_log_nack_reg25 <= (log_nack_enb & ncio_csr_err_intr_to[25])
    set_log_nack_reg24 <= (log_nack_enb & ncio_csr_err_intr_to[24])
    set_log_nack_reg23 <= (log_nack_enb & ncio_csr_err_intr_to[23])
    set_log_nack_reg22 <= (log_nack_enb & ncio_csr_err_intr_to[22])
    set_log_nack_reg21 <= (log_nack_enb & ncio_csr_err_intr_to[21])
    set_log_nack_reg20 <= (log_nack_enb & ncio_csr_err_intr_to[20])
    set_log_nack_reg19 <= (log_nack_enb & ncio_csr_err_intr_to[19])
    set_log_nack_reg18 <= (log_nack_enb & ncio_csr_err_intr_to[18])
    set_log_nack_reg17 <= (log_nack_enb & ncio_csr_err_intr_to[17])
    set_log_nack_reg16 <= (log_nack_enb & ncio_csr_err_intr_to[16])
    set_log_nack_reg15 <= (log_nack_enb & ncio_csr_err_intr_to[15])
    set_log_nack_reg14 <= (log_nack_enb & ncio_csr_err_intr_to[14])
    set_log_nack_reg13 <= (log_nack_enb & ncio_csr_err_intr_to[13])
    set_log_nack_reg12 <= (log_nack_enb & ncio_csr_err_intr_to[12])
    set_log_nack_reg11 <= (log_nack_enb & ncio_csr_err_intr_to[11])
    set_log_nack_reg10 <= (log_nack_enb & ncio_csr_err_intr_to[10])
    set_log_nack_reg9 <= (log_nack_enb & ncio_csr_err_intr_to[9])
    set_log_nack_reg8 <= (log_nack_enb & ncio_csr_err_intr_to[8])
    set_log_nack_reg7 <= (log_nack_enb & ncio_csr_err_intr_to[7])
    set_log_nack_reg6 <= (log_nack_enb & ncio_csr_err_intr_to[6])
    set_log_nack_reg5 <= (log_nack_enb & ncio_csr_err_intr_to[5])
    set_log_nack_reg4 <= (log_nack_enb & ncio_csr_err_intr_to[4])
    set_log_nack_reg3 <= (log_nack_enb & ncio_csr_err_intr_to[3])
    set_log_nack_reg2 <= (log_nack_enb & ncio_csr_err_intr_to[2])
    set_log_nack_reg1 <= (log_nack_enb & ncio_csr_err_intr_to[1])
    set_log_nack_reg0 <= (log_nack_enb & ncio_csr_err_intr_to[0])
    _jbi_log_nack_read_data_35 = cat(
      jbi_log_nack_reg_31_q, jbi_log_nack_reg_30_q, jbi_log_nack_reg_29_q, jbi_log_nack_reg_28_q,
      jbi_log_nack_reg_27_q, jbi_log_nack_reg_26_q, jbi_log_nack_reg_25_q, jbi_log_nack_reg_24_q,
      jbi_log_nack_reg_23_q, jbi_log_nack_reg_22_q, jbi_log_nack_reg_21_q, jbi_log_nack_reg_20_q,
      jbi_log_nack_reg_19_q, jbi_log_nack_reg_18_q, jbi_log_nack_reg_17_q, jbi_log_nack_reg_16_q,
      jbi_log_nack_reg_15_q, jbi_log_nack_reg_14_q, jbi_log_nack_reg_13_q, jbi_log_nack_reg_12_q,
      jbi_log_nack_reg_11_q, jbi_log_nack_reg_10_q, jbi_log_nack_reg_9_q, jbi_log_nack_reg_8_q,
      jbi_log_nack_reg_7_q, jbi_log_nack_reg_6_q, jbi_log_nack_reg_5_q, jbi_log_nack_reg_4_q,
      jbi_log_nack_reg_3_q, jbi_log_nack_reg_2_q, jbi_log_nack_reg_1_q, jbi_log_nack_reg_0_q
    )
    jbi_log_nack_read_data <= cat(lit(0, width: 32), _jbi_log_nack_read_data_35)
    _jbi_log_arb_reg_wr_36 = (((csr_jbi_error_config_erren & jbi_log_enb_reg_24_q) & (~jbi_error_log_reg_24_q)) & (~jbi_error_ovf_reg_24_q))
    jbi_log_arb_reg_wr <= (mout_csr_err_arb_to & _jbi_log_arb_reg_wr_36)
    jbi_log_arb_read_data <= cat(
      lit(0, width: 29), jbi_log_arb_reg_34_32_q, lit(0, width: 5), jbi_log_arb_reg_26_24_q,
      lit(0, width: 1), jbi_log_arb_reg_22_16_q, lit(0, width: 1), jbi_log_arb_reg_14_8_q,
      lit(0, width: 1), jbi_log_arb_reg_6_0_q
    )
    write_jbi_l2_timeout <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10080, width: 24)))
    jbi_l2_timeout_read_data <= cat(lit(0, width: 32), jbi_l2_timeout_reg_31_0_q)
    csr_jbi_l2_timeout_timeval <= jbi_l2_timeout_reg_31_0_q
    write_jbi_arb_timeout <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10088, width: 24)))
    jbi_arb_timeout_read_data <= cat(lit(0, width: 32), jbi_arb_timeout_reg_31_0_q)
    csr_jbi_arb_timeout_timeval <= jbi_arb_timeout_reg_31_0_q
    write_jbi_trans_timeout <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10090, width: 24)))
    jbi_trans_timeout_read_data <= cat(lit(0, width: 32), jbi_trans_timeout_reg_31_0_q)
    csr_jbi_trans_timeout_timeval <= jbi_trans_timeout_reg_31_0_q
    write_jbi_intr_timeout <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x10098, width: 24)))
    jbi_intr_timeout_read_data <= cat(lit(0, width: 32), jbi_intr_timeout_reg_31_0_q)
    csr_jbi_intr_timeout_timeval <= jbi_intr_timeout_reg_31_0_q
    csr_jbi_intr_timeout_rst_l <= (~write_jbi_intr_timeout)
    write_jbi_memsize <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x100a0, width: 24)))
    jbi_memsize_read_data <= cat(lit(0, width: 26), jbi_memsize_reg_37_30_q, lit(0, width: 30))
    csr_jbi_memsize_size <= jbi_memsize_reg_37_30_q
    write_jbi_perf_ctl <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x20000, width: 24)))
    jbi_perf_ctl_read_data <= cat(lit(0, width: 56), jbi_perf_ctl)
    jbi_perf_event_sel1 <= jbi_perf_ctl_reg_7_4_q
    jbi_perf_event_sel0 <= jbi_perf_ctl_reg_3_0_q
    write_jbi_perf_count <= (ncio_csr_write & (ncio_csr_write_addr == lit(0x20008, width: 24)))
    write_jbi_perf_count_sticky1 <= (write_jbi_perf_count | incr_perf_count1)
    write_jbi_perf_count1 <= (write_jbi_perf_count | incr_perf_count1)
    write_jbi_perf_count_sticky0 <= (write_jbi_perf_count | incr_perf_count0)
    write_jbi_perf_count0 <= (write_jbi_perf_count | incr_perf_count0)
    jbi_perf_count_read_data <= cat(jbi_perf_count_sticky1, jbi_perf_count1, jbi_perf_count_sticky0, jbi_perf_count0)
    incr_perf_count1 <= case_expr(jbi_perf_event_sel1, {
      1 => lit(1, width: 1),
      2 => min_csr_perf_dma_rd_in,
      3 => lit(1, width: 1),
      4 => min_csr_perf_dma_wr,
      5 => min_csr_perf_dma_wr8,
      6 => lit(1, width: 1),
      8 => ncio_csr_perf_pio_rd_out,
      9 => lit(1, width: 1),
      10 => ncio_csr_perf_pio_wr,
      12 => (mout_perf_aok_off | mout_perf_dok_off),
      13 => mout_perf_aok_off,
      14 => mout_perf_dok_off
    }, default: lit(0, width: 1), width: 1)
    incr_perf_count0 <= case_expr(jbi_perf_event_sel0, {
      1 => lit(1, width: 1),
      2 => min_csr_perf_dma_rd_in,
      3 => lit(1, width: 1),
      4 => min_csr_perf_dma_wr,
      5 => min_csr_perf_dma_wr8,
      6 => lit(1, width: 1),
      8 => ncio_csr_perf_pio_rd_out,
      9 => lit(1, width: 1),
      10 => ncio_csr_perf_pio_wr,
      12 => (mout_perf_aok_off | mout_perf_dok_off),
      13 => mout_perf_aok_off,
      14 => mout_perf_dok_off
    }, default: lit(0, width: 1), width: 1)
    csr_perf_blk_q <= cat(csr_perf_blk_q_co1, csr_perf_blk_q_s1)
    next_jbi_perf_count_sticky1 <= mux(write_jbi_perf_count, ncio_csr_write_data[63], (jbi_perf_count_sticky1 | reduce_and(jbi_perf_count1)))
    _next_jbi_perf_count1_37 = case_expr(jbi_perf_event_sel1, {
      3 => (jbi_perf_count1 + cat(lit(0, width: 26), min_csr_perf_dma_rd_latency)).resize(31),
      6 => (jbi_perf_count1 + cat(lit(0, width: 25), csr_perf_blk_q)).resize(31),
      9 => (jbi_perf_count1 + cat(lit(0, width: 26), ncio_csr_perf_pio_rd_latency)).resize(31)
    }, default: (jbi_perf_count1 + lit(1, width: 31)).resize(31), width: 31)
    next_jbi_perf_count1 <= mux(write_jbi_perf_count, ncio_csr_write_data[62..32], _next_jbi_perf_count1_37)
    next_jbi_perf_count_sticky0 <= mux(write_jbi_perf_count, ncio_csr_write_data[31], (jbi_perf_count_sticky0 | reduce_and(jbi_perf_count0)))
    _next_jbi_perf_count0_38 = case_expr(jbi_perf_event_sel0, {
      3 => (jbi_perf_count0 + cat(lit(0, width: 26), min_csr_perf_dma_rd_latency)).resize(31),
      6 => (jbi_perf_count0 + cat(lit(0, width: 25), csr_perf_blk_q)).resize(31),
      9 => (jbi_perf_count0 + cat(lit(0, width: 26), ncio_csr_perf_pio_rd_latency)).resize(31)
    }, default: (jbi_perf_count0 + lit(1, width: 31)).resize(31), width: 31)
    next_jbi_perf_count0 <= mux(write_jbi_perf_count, ncio_csr_write_data[30..0], _next_jbi_perf_count0_38)
    csr_csr_read_data <= case_expr(ncio_csr_read_addr, {
      0 => jbi_config_read_data,
      8 => jbi_config2_read_data,
      16 => jbi_int_mrgn_read_data,
      0x4000 => jbi_debug_read_data,
      0x4100 => jbi_debug_arb_read_data,
      0x4800 => jbi_err_inject_read_data,
      0x10000 => jbi_error_config_read_data,
      0x10020 => jbi_error_log_read_data,
      0x10028 => jbi_error_ovf_read_data,
      0x10030 => jbi_log_enb_read_data,
      0x10038 => jbi_sig_enb_read_data,
      0x10040 => jbi_log_addr_read_data,
      0x10048 => jbi_log_ctrl_read_data,
      0x10050 => jbi_log_data0_read_data,
      0x10058 => jbi_log_data1_read_data,
      0x10060 => jbi_log_par_read_data,
      0x10070 => jbi_log_nack_read_data,
      0x10078 => jbi_log_arb_read_data,
      0x10080 => jbi_l2_timeout_read_data,
      0x10088 => jbi_arb_timeout_read_data,
      0x10090 => jbi_trans_timeout_read_data,
      0x10098 => jbi_intr_timeout_read_data,
      0x100a0 => jbi_memsize_read_data,
      0x20000 => jbi_perf_ctl_read_data,
      0x20008 => jbi_perf_count_read_data
    }, default: lit(0, width: 64), width: 64)
    jbi_config_reg_50_din <= ncio_csr_write_data[50]
    jbi_config_reg_47_46_din <= ncio_csr_write_data[47..46]
    jbi_config_reg_45_44_din <= ncio_csr_write_data[45..44]
    jbi_config_reg_39_38_din <= ncio_csr_write_data[39..38]
    jbi_config_reg_31_28_din <= ncio_csr_write_data[31..28]
    jbi_config_reg_27_22_din <= ncio_csr_write_data[27..22]
    jbi_config_reg_1_0_din <= ncio_csr_write_data[1..0]
    jbi_config2_reg_31_din <= ncio_csr_write_data[31]
    jbi_config2_reg_30_28_din <= ncio_csr_write_data[30..28]
    jbi_config2_reg_27_24_din <= ncio_csr_write_data[27..24]
    jbi_config2_reg_21_20_din <= ncio_csr_write_data[21..20]
    jbi_config2_reg_17_16_din <= ncio_csr_write_data[17..16]
    jbi_config2_reg_15_12_din <= ncio_csr_write_data[15..12]
    jbi_config2_reg_11_din <= ncio_csr_write_data[11]
    jbi_config2_reg_10_din <= ncio_csr_write_data[10]
    jbi_config2_reg_9_din <= ncio_csr_write_data[9]
    jbi_config2_reg_8_din <= ncio_csr_write_data[8]
    jbi_config2_reg_3_0_din <= ncio_csr_write_data[3..0]
    jbi_int_mrgn_reg_0_din <= ncio_csr_write_data[0]
    jbi_int_mrgn_reg_1_din <= ncio_csr_write_data[1]
    jbi_int_mrgn_reg_2_din <= ncio_csr_write_data[2]
    jbi_int_mrgn_reg_3_din <= ncio_csr_write_data[3]
    jbi_int_mrgn_reg_4_din <= ncio_csr_write_data[4]
    jbi_int_mrgn_reg_8_din <= ncio_csr_write_data[8]
    jbi_int_mrgn_reg_9_din <= ncio_csr_write_data[9]
    jbi_int_mrgn_reg_10_din <= ncio_csr_write_data[10]
    jbi_int_mrgn_reg_11_din <= ncio_csr_write_data[11]
    jbi_int_mrgn_reg_12_din <= ncio_csr_write_data[12]
    jbi_debug_reg_0_din <= ncio_csr_write_data[0]
    jbi_debug_arb_reg_31_25_din <= ncio_csr_write_data[31..25]
    jbi_debug_arb_reg_24_din <= ncio_csr_write_data[24]
    jbi_debug_arb_reg_22_21_din <= ncio_csr_write_data[22..21]
    jbi_debug_arb_reg_20_18_din <= ncio_csr_write_data[20..18]
    jbi_debug_arb_reg_16_din <= ncio_csr_write_data[16]
    jbi_debug_arb_reg_15_12_din <= ncio_csr_write_data[15..12]
    jbi_debug_arb_reg_11_din <= ncio_csr_write_data[11]
    jbi_debug_arb_reg_10_din <= ncio_csr_write_data[10]
    jbi_debug_arb_reg_9_din <= ncio_csr_write_data[9]
    jbi_debug_arb_reg_8_0_din <= ncio_csr_write_data[8..0]
    jbi_err_inject_reg_30_din <= ncio_csr_write_data[30]
    jbi_err_inject_reg_29_din <= ncio_csr_write_data[29]
    jbi_err_inject_reg_28_din <= ncio_csr_write_data[28]
    jbi_err_inject_reg_27_24_din <= ncio_csr_write_data[27..24]
    jbi_err_inject_reg_23_0_din <= ncio_csr_write_data[23..0]
    jbi_error_config_reg_4_din <= ncio_csr_write_data[4]
    jbi_error_config_reg_3_din <= ncio_csr_write_data[3]
    jbi_error_config_reg_2_din <= ncio_csr_write_data[2]
    jbi_error_log_reg_28_din <= lit(1, width: 1)
    jbi_error_log_reg_28_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[28]))
    jbi_error_log_reg_27_din <= lit(1, width: 1)
    jbi_error_log_reg_27_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[27]))
    jbi_error_log_reg_26_din <= lit(1, width: 1)
    jbi_error_log_reg_26_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[26]))
    jbi_error_log_reg_25_din <= lit(1, width: 1)
    jbi_error_log_reg_25_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[25]))
    jbi_error_log_reg_24_din <= lit(1, width: 1)
    jbi_error_log_reg_24_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[24]))
    jbi_error_log_reg_17_din <= lit(1, width: 1)
    jbi_error_log_reg_17_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[17]))
    jbi_error_log_reg_16_din <= lit(1, width: 1)
    jbi_error_log_reg_16_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[16]))
    jbi_error_log_reg_15_din <= lit(1, width: 1)
    jbi_error_log_reg_15_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[15]))
    jbi_error_log_reg_14_din <= lit(1, width: 1)
    jbi_error_log_reg_14_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[14]))
    jbi_error_log_reg_13_din <= lit(1, width: 1)
    jbi_error_log_reg_13_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[13]))
    jbi_error_log_reg_12_din <= lit(1, width: 1)
    jbi_error_log_reg_12_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[12]))
    jbi_error_log_reg_11_din <= lit(1, width: 1)
    jbi_error_log_reg_11_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[11]))
    jbi_error_log_reg_10_din <= lit(1, width: 1)
    jbi_error_log_reg_10_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[10]))
    jbi_error_log_reg_9_din <= lit(1, width: 1)
    jbi_error_log_reg_9_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[9]))
    jbi_error_log_reg_8_din <= lit(1, width: 1)
    jbi_error_log_reg_8_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[8]))
    jbi_error_log_reg_5_din <= lit(1, width: 1)
    jbi_error_log_reg_5_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[5]))
    jbi_error_log_reg_4_din <= lit(1, width: 1)
    jbi_error_log_reg_4_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[4]))
    jbi_error_log_reg_2_din <= lit(1, width: 1)
    jbi_error_log_reg_2_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[2]))
    jbi_error_log_reg_1_din <= lit(1, width: 1)
    jbi_error_log_reg_1_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[1]))
    jbi_error_log_reg_0_din <= lit(1, width: 1)
    jbi_error_log_reg_0_rst_l <= (~(write_jbi_error_log & ncio_csr_write_data[0]))
    jbi_error_ovf_reg_28_din <= lit(1, width: 1)
    jbi_error_ovf_reg_28_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[28]))
    jbi_error_ovf_reg_27_din <= lit(1, width: 1)
    jbi_error_ovf_reg_27_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[27]))
    jbi_error_ovf_reg_26_din <= lit(1, width: 1)
    jbi_error_ovf_reg_26_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[26]))
    jbi_error_ovf_reg_25_din <= lit(1, width: 1)
    jbi_error_ovf_reg_25_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[25]))
    jbi_error_ovf_reg_24_din <= lit(1, width: 1)
    jbi_error_ovf_reg_24_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[24]))
    jbi_error_ovf_reg_17_din <= lit(1, width: 1)
    jbi_error_ovf_reg_17_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[17]))
    jbi_error_ovf_reg_16_din <= lit(1, width: 1)
    jbi_error_ovf_reg_16_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[16]))
    jbi_error_ovf_reg_15_din <= lit(1, width: 1)
    jbi_error_ovf_reg_15_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[15]))
    jbi_error_ovf_reg_14_din <= lit(1, width: 1)
    jbi_error_ovf_reg_14_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[14]))
    jbi_error_ovf_reg_13_din <= lit(1, width: 1)
    jbi_error_ovf_reg_13_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[13]))
    jbi_error_ovf_reg_12_din <= lit(1, width: 1)
    jbi_error_ovf_reg_12_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[12]))
    jbi_error_ovf_reg_11_din <= lit(1, width: 1)
    jbi_error_ovf_reg_11_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[11]))
    jbi_error_ovf_reg_10_din <= lit(1, width: 1)
    jbi_error_ovf_reg_10_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[10]))
    jbi_error_ovf_reg_9_din <= lit(1, width: 1)
    jbi_error_ovf_reg_9_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[9]))
    jbi_error_ovf_reg_8_din <= lit(1, width: 1)
    jbi_error_ovf_reg_8_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[8]))
    jbi_error_ovf_reg_5_din <= lit(1, width: 1)
    jbi_error_ovf_reg_5_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[5]))
    jbi_error_ovf_reg_4_din <= lit(1, width: 1)
    jbi_error_ovf_reg_4_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[4]))
    jbi_error_ovf_reg_2_din <= lit(1, width: 1)
    jbi_error_ovf_reg_2_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[2]))
    jbi_error_ovf_reg_1_din <= lit(1, width: 1)
    jbi_error_ovf_reg_1_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[1]))
    jbi_error_ovf_reg_0_din <= lit(1, width: 1)
    jbi_error_ovf_reg_0_rst_l <= (~(write_jbi_error_ovf & ncio_csr_write_data[0]))
    jbi_log_enb_reg_28_din <= ncio_csr_write_data[28]
    jbi_log_enb_reg_27_din <= ncio_csr_write_data[27]
    jbi_log_enb_reg_26_din <= ncio_csr_write_data[26]
    jbi_log_enb_reg_25_din <= ncio_csr_write_data[25]
    jbi_log_enb_reg_24_din <= ncio_csr_write_data[24]
    jbi_log_enb_reg_17_din <= ncio_csr_write_data[17]
    jbi_log_enb_reg_16_din <= ncio_csr_write_data[16]
    jbi_log_enb_reg_15_din <= ncio_csr_write_data[15]
    jbi_log_enb_reg_14_din <= ncio_csr_write_data[14]
    jbi_log_enb_reg_13_din <= ncio_csr_write_data[13]
    jbi_log_enb_reg_12_din <= ncio_csr_write_data[12]
    jbi_log_enb_reg_11_din <= ncio_csr_write_data[11]
    jbi_log_enb_reg_10_din <= ncio_csr_write_data[10]
    jbi_log_enb_reg_9_din <= ncio_csr_write_data[9]
    jbi_log_enb_reg_8_din <= ncio_csr_write_data[8]
    jbi_log_enb_reg_5_din <= ncio_csr_write_data[5]
    jbi_log_enb_reg_4_din <= ncio_csr_write_data[4]
    jbi_log_enb_reg_2_din <= ncio_csr_write_data[2]
    jbi_log_enb_reg_1_din <= ncio_csr_write_data[1]
    jbi_log_enb_reg_0_din <= ncio_csr_write_data[0]
    jbi_sig_enb_reg_28_din <= ncio_csr_write_data[28]
    jbi_sig_enb_reg_27_din <= ncio_csr_write_data[27]
    jbi_sig_enb_reg_26_din <= ncio_csr_write_data[26]
    jbi_sig_enb_reg_25_din <= ncio_csr_write_data[25]
    jbi_sig_enb_reg_24_din <= ncio_csr_write_data[24]
    jbi_sig_enb_reg_17_din <= ncio_csr_write_data[17]
    jbi_sig_enb_reg_16_din <= ncio_csr_write_data[16]
    jbi_sig_enb_reg_15_din <= ncio_csr_write_data[15]
    jbi_sig_enb_reg_14_din <= ncio_csr_write_data[14]
    jbi_sig_enb_reg_13_din <= ncio_csr_write_data[13]
    jbi_sig_enb_reg_12_din <= ncio_csr_write_data[12]
    jbi_sig_enb_reg_11_din <= ncio_csr_write_data[11]
    jbi_sig_enb_reg_10_din <= ncio_csr_write_data[10]
    jbi_sig_enb_reg_9_din <= ncio_csr_write_data[9]
    jbi_sig_enb_reg_8_din <= ncio_csr_write_data[8]
    jbi_sig_enb_reg_5_din <= ncio_csr_write_data[5]
    jbi_sig_enb_reg_4_din <= ncio_csr_write_data[4]
    jbi_sig_enb_reg_2_din <= ncio_csr_write_data[2]
    jbi_sig_enb_reg_1_din <= ncio_csr_write_data[1]
    jbi_sig_enb_reg_0_din <= ncio_csr_write_data[0]
    jbi_log_data0 <= jbi_log_data0_reg_63_0_q
    jbi_log_data1 <= jbi_log_data1_reg_63_0_q
    jbi_log_nack_reg_31_din <= lit(1, width: 1)
    jbi_log_nack_reg_31_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[31]))
    jbi_log_nack_reg_30_din <= lit(1, width: 1)
    jbi_log_nack_reg_30_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[30]))
    jbi_log_nack_reg_29_din <= lit(1, width: 1)
    jbi_log_nack_reg_29_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[29]))
    jbi_log_nack_reg_28_din <= lit(1, width: 1)
    jbi_log_nack_reg_28_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[28]))
    jbi_log_nack_reg_27_din <= lit(1, width: 1)
    jbi_log_nack_reg_27_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[27]))
    jbi_log_nack_reg_26_din <= lit(1, width: 1)
    jbi_log_nack_reg_26_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[26]))
    jbi_log_nack_reg_25_din <= lit(1, width: 1)
    jbi_log_nack_reg_25_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[25]))
    jbi_log_nack_reg_24_din <= lit(1, width: 1)
    jbi_log_nack_reg_24_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[24]))
    jbi_log_nack_reg_23_din <= lit(1, width: 1)
    jbi_log_nack_reg_23_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[23]))
    jbi_log_nack_reg_22_din <= lit(1, width: 1)
    jbi_log_nack_reg_22_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[22]))
    jbi_log_nack_reg_21_din <= lit(1, width: 1)
    jbi_log_nack_reg_21_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[21]))
    jbi_log_nack_reg_20_din <= lit(1, width: 1)
    jbi_log_nack_reg_20_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[20]))
    jbi_log_nack_reg_19_din <= lit(1, width: 1)
    jbi_log_nack_reg_19_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[19]))
    jbi_log_nack_reg_18_din <= lit(1, width: 1)
    jbi_log_nack_reg_18_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[18]))
    jbi_log_nack_reg_17_din <= lit(1, width: 1)
    jbi_log_nack_reg_17_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[17]))
    jbi_log_nack_reg_16_din <= lit(1, width: 1)
    jbi_log_nack_reg_16_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[16]))
    jbi_log_nack_reg_15_din <= lit(1, width: 1)
    jbi_log_nack_reg_15_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[15]))
    jbi_log_nack_reg_14_din <= lit(1, width: 1)
    jbi_log_nack_reg_14_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[14]))
    jbi_log_nack_reg_13_din <= lit(1, width: 1)
    jbi_log_nack_reg_13_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[13]))
    jbi_log_nack_reg_12_din <= lit(1, width: 1)
    jbi_log_nack_reg_12_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[12]))
    jbi_log_nack_reg_11_din <= lit(1, width: 1)
    jbi_log_nack_reg_11_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[11]))
    jbi_log_nack_reg_10_din <= lit(1, width: 1)
    jbi_log_nack_reg_10_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[10]))
    jbi_log_nack_reg_9_din <= lit(1, width: 1)
    jbi_log_nack_reg_9_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[9]))
    jbi_log_nack_reg_8_din <= lit(1, width: 1)
    jbi_log_nack_reg_8_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[8]))
    jbi_log_nack_reg_7_din <= lit(1, width: 1)
    jbi_log_nack_reg_7_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[7]))
    jbi_log_nack_reg_6_din <= lit(1, width: 1)
    jbi_log_nack_reg_6_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[6]))
    jbi_log_nack_reg_5_din <= lit(1, width: 1)
    jbi_log_nack_reg_5_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[5]))
    jbi_log_nack_reg_4_din <= lit(1, width: 1)
    jbi_log_nack_reg_4_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[4]))
    jbi_log_nack_reg_3_din <= lit(1, width: 1)
    jbi_log_nack_reg_3_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[3]))
    jbi_log_nack_reg_2_din <= lit(1, width: 1)
    jbi_log_nack_reg_2_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[2]))
    jbi_log_nack_reg_1_din <= lit(1, width: 1)
    jbi_log_nack_reg_1_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[1]))
    jbi_log_nack_reg_0_din <= lit(1, width: 1)
    jbi_log_nack_reg_0_rst_l <= (~(write_jbi_log_nack & ncio_csr_write_data[0]))
    jbi_l2_timeout_reg_31_0_din <= ncio_csr_write_data[31..0]
    jbi_arb_timeout_reg_31_0_din <= ncio_csr_write_data[31..0]
    jbi_trans_timeout_reg_31_0_din <= ncio_csr_write_data[31..0]
    jbi_intr_timeout_reg_31_0_din <= ncio_csr_write_data[31..0]
    jbi_memsize_reg_37_30_din <= ncio_csr_write_data[37..30]
    jbi_perf_ctl_reg_7_4_din <= ncio_csr_write_data[7..4]
    jbi_perf_ctl_reg_3_0_din <= ncio_csr_write_data[3..0]
    csr_perf_blk_q_s00 <= u_add_csr_perf_blk_q_00_sum
    u_add_csr_perf_blk_q_00_cin <= lit(0, width: 1)
    csr_perf_blk_q_s01 <= u_add_csr_perf_blk_q_01_sum
    u_add_csr_perf_blk_q_01_cin <= lit(0, width: 1)
    u_add_csr_perf_blk_q_1_oper1 <= cat(csr_perf_blk_q_co00, csr_perf_blk_q_s00)
    u_add_csr_perf_blk_q_1_oper2 <= cat(csr_perf_blk_q_co01, csr_perf_blk_q_s01)
    u_add_csr_perf_blk_q_1_cin <= lit(0, width: 1)
    jbi_config <= cat(
      lit(0, width: 13), jbi_config_reg_50_q, jbi_config_reg_49_48_q, jbi_config_reg_47_46_q,
      jbi_config_reg_45_44_q, lit(0, width: 4), jbi_config_reg_39_38_q, lit(0, width: 6),
      jbi_config_reg_31_28_q, jbi_config_reg_27_22_q, lit(0, width: 20), jbi_config_reg_1_0_q
    )
    jbi_config2 <= cat(
      lit(0, width: 32), jbi_config2_reg_31_q, jbi_config2_reg_30_28_q, jbi_config2_reg_27_24_q,
      lit(0, width: 2), jbi_config2_reg_21_20_q, lit(0, width: 2), jbi_config2_reg_17_16_q,
      jbi_config2_reg_15_12_q, jbi_config2_reg_11_q, jbi_config2_reg_10_q, jbi_config2_reg_9_q,
      jbi_config2_reg_8_q, lit(0, width: 4), jbi_config2_reg_3_0_q
    )
    jbi_int_mrgn <= cat(
      lit(0, width: 51), jbi_int_mrgn_reg_12_q, jbi_int_mrgn_reg_11_q, jbi_int_mrgn_reg_10_q,
      jbi_int_mrgn_reg_9_q, jbi_int_mrgn_reg_8_q, lit(0, width: 3), jbi_int_mrgn_reg_4_q,
      jbi_int_mrgn_reg_3_q, jbi_int_mrgn_reg_2_q, jbi_int_mrgn_reg_1_q, jbi_int_mrgn_reg_0_q
    )
    jbi_debug <= cat(lit(0, width: 63), jbi_debug_reg_0_q)
    jbi_debug_arb <= cat(
      lit(0, width: 32), jbi_debug_arb_reg_31_25_q, jbi_debug_arb_reg_24_q, lit(0, width: 1),
      jbi_debug_arb_reg_22_21_q, jbi_debug_arb_reg_20_18_q, lit(0, width: 1), jbi_debug_arb_reg_16_q,
      jbi_debug_arb_reg_15_12_q, jbi_debug_arb_reg_11_q, jbi_debug_arb_reg_10_q,
      jbi_debug_arb_reg_9_q, jbi_debug_arb_reg_8_0_q
    )
    jbi_err_inject <= cat(
      jbi_err_inject_reg_30_q, jbi_err_inject_reg_29_q, jbi_err_inject_reg_28_q,
      jbi_err_inject_reg_27_24_q, jbi_err_inject_reg_23_0_q
    )
    jbi_error_config <= cat(
      lit(0, width: 59), jbi_error_config_reg_4_q, jbi_error_config_reg_3_q, jbi_error_config_reg_2_q,
      lit(0, width: 2)
    )
    jbi_error_log <= cat(
      lit(0, width: 35), jbi_error_log_reg_28_q, jbi_error_log_reg_27_q, jbi_error_log_reg_26_q,
      jbi_error_log_reg_25_q, jbi_error_log_reg_24_q, lit(0, width: 6), jbi_error_log_reg_17_q,
      jbi_error_log_reg_16_q, jbi_error_log_reg_15_q, jbi_error_log_reg_14_q, jbi_error_log_reg_13_q,
      jbi_error_log_reg_12_q, jbi_error_log_reg_11_q, jbi_error_log_reg_10_q, jbi_error_log_reg_9_q,
      jbi_error_log_reg_8_q, lit(0, width: 2), jbi_error_log_reg_5_q, jbi_error_log_reg_4_q,
      lit(0, width: 1), jbi_error_log_reg_2_q, jbi_error_log_reg_1_q, jbi_error_log_reg_0_q
    )
    jbi_error_ovf <= cat(
      lit(0, width: 35), jbi_error_ovf_reg_28_q, jbi_error_ovf_reg_27_q, jbi_error_ovf_reg_26_q,
      jbi_error_ovf_reg_25_q, jbi_error_ovf_reg_24_q, lit(0, width: 6), jbi_error_ovf_reg_17_q,
      jbi_error_ovf_reg_16_q, jbi_error_ovf_reg_15_q, jbi_error_ovf_reg_14_q, jbi_error_ovf_reg_13_q,
      jbi_error_ovf_reg_12_q, jbi_error_ovf_reg_11_q, jbi_error_ovf_reg_10_q, jbi_error_ovf_reg_9_q,
      jbi_error_ovf_reg_8_q, lit(0, width: 2), jbi_error_ovf_reg_5_q, jbi_error_ovf_reg_4_q,
      lit(0, width: 1), jbi_error_ovf_reg_2_q, jbi_error_ovf_reg_1_q, jbi_error_ovf_reg_0_q
    )
    jbi_log_enb <= cat(
      lit(0, width: 35), jbi_log_enb_reg_28_q, jbi_log_enb_reg_27_q, jbi_log_enb_reg_26_q,
      jbi_log_enb_reg_25_q, jbi_log_enb_reg_24_q, lit(0, width: 6), jbi_log_enb_reg_17_q,
      jbi_log_enb_reg_16_q, jbi_log_enb_reg_15_q, jbi_log_enb_reg_14_q, jbi_log_enb_reg_13_q,
      jbi_log_enb_reg_12_q, jbi_log_enb_reg_11_q, jbi_log_enb_reg_10_q, jbi_log_enb_reg_9_q,
      jbi_log_enb_reg_8_q, lit(0, width: 2), jbi_log_enb_reg_5_q, jbi_log_enb_reg_4_q,
      lit(0, width: 1), jbi_log_enb_reg_2_q, jbi_log_enb_reg_1_q, jbi_log_enb_reg_0_q
    )
    jbi_sig_enb <= cat(
      lit(0, width: 35), jbi_sig_enb_reg_28_q, jbi_sig_enb_reg_27_q, jbi_sig_enb_reg_26_q,
      jbi_sig_enb_reg_25_q, jbi_sig_enb_reg_24_q, lit(0, width: 6), jbi_sig_enb_reg_17_q,
      jbi_sig_enb_reg_16_q, jbi_sig_enb_reg_15_q, jbi_sig_enb_reg_14_q, jbi_sig_enb_reg_13_q,
      jbi_sig_enb_reg_12_q, jbi_sig_enb_reg_11_q, jbi_sig_enb_reg_10_q, jbi_sig_enb_reg_9_q,
      jbi_sig_enb_reg_8_q, lit(0, width: 2), jbi_sig_enb_reg_5_q, jbi_sig_enb_reg_4_q,
      lit(0, width: 1), jbi_sig_enb_reg_2_q, jbi_sig_enb_reg_1_q, jbi_sig_enb_reg_0_q
    )
    jbi_log_addr <= cat(
      jbi_log_addr_reg_63_61_q, lit(0, width: 5), jbi_log_addr_reg_55_48_q, jbi_log_addr_reg_47_43_q,
      jbi_log_addr_reg_42_0_q
    )
    jbi_log_ctrl <= cat(
      jbi_log_ctrl_reg_63_61_q, lit(0, width: 1), jbi_log_ctrl_reg_59_56_q, jbi_log_ctrl_reg_55_48_q,
      jbi_log_ctrl_reg_47_40_q, jbi_log_ctrl_reg_39_32_q, jbi_log_ctrl_reg_31_24_q,
      jbi_log_ctrl_reg_23_16_q, jbi_log_ctrl_reg_15_8_q, jbi_log_ctrl_reg_7_0_q
    )
    jbi_log_par <= cat(
      lit(0, width: 31), jbi_log_par_reg_63_61_q, lit(0, width: 6), jbi_log_par_reg_59_56_q,
      jbi_log_par_reg_55_48_q, lit(0, width: 6), jbi_log_par_reg_47_40_q, jbi_log_par_reg_39_32_q,
      lit(0, width: 1), jbi_log_par_reg_6_0_q
    )
    jbi_log_nack <= cat(
      lit(0, width: 32), jbi_log_nack_reg_31_q, jbi_log_nack_reg_30_q, jbi_log_nack_reg_29_q,
      jbi_log_nack_reg_28_q, jbi_log_nack_reg_27_q, jbi_log_nack_reg_26_q, jbi_log_nack_reg_25_q,
      jbi_log_nack_reg_24_q, jbi_log_nack_reg_23_q, jbi_log_nack_reg_22_q, jbi_log_nack_reg_21_q,
      jbi_log_nack_reg_20_q, jbi_log_nack_reg_19_q, jbi_log_nack_reg_18_q, jbi_log_nack_reg_17_q,
      jbi_log_nack_reg_16_q, jbi_log_nack_reg_15_q, jbi_log_nack_reg_14_q, jbi_log_nack_reg_13_q,
      jbi_log_nack_reg_12_q, jbi_log_nack_reg_11_q, jbi_log_nack_reg_10_q, jbi_log_nack_reg_9_q,
      jbi_log_nack_reg_8_q, jbi_log_nack_reg_7_q, jbi_log_nack_reg_6_q, jbi_log_nack_reg_5_q,
      jbi_log_nack_reg_4_q, jbi_log_nack_reg_3_q, jbi_log_nack_reg_2_q, jbi_log_nack_reg_1_q,
      jbi_log_nack_reg_0_q
    )
    jbi_log_arb <= cat(
      lit(0, width: 29), jbi_log_arb_reg_34_32_q, lit(0, width: 5), jbi_log_arb_reg_26_24_q,
      lit(0, width: 1), jbi_log_arb_reg_22_16_q, lit(0, width: 1), jbi_log_arb_reg_14_8_q,
      lit(0, width: 1), jbi_log_arb_reg_6_0_q
    )
    jbi_l2_timeout <= cat(lit(0, width: 32), jbi_l2_timeout_reg_31_0_q)
    jbi_arb_timeout <= cat(lit(0, width: 32), jbi_arb_timeout_reg_31_0_q)
    jbi_trans_timeout <= cat(lit(0, width: 32), jbi_trans_timeout_reg_31_0_q)
    jbi_intr_timeout <= cat(lit(0, width: 32), jbi_intr_timeout_reg_31_0_q)
    jbi_memsize <= cat(lit(0, width: 26), jbi_memsize_reg_37_30_q, lit(0, width: 30))
    jbi_perf_ctl <= cat(jbi_perf_ctl_reg_7_4_q, jbi_perf_ctl_reg_3_0_q)
  end
end

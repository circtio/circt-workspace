# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_parse.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_parse.v:37 (fixed configuration)
class JbiMinParse < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_parse"
  end

  output :min_j_ad_ff, width: 128
  output :io_jbi_j_adtype_ff, width: 8
  output :min_trans_jid, width: 6
  output :min_snp_launch
  output :min_free
  output :min_free_jid, width: 6
  output :min_mout_inject_err
  output :min_pio_rtrn_push
  output :min_pio_data_err
  output :min_mondo_hdr_push
  output :min_mondo_data_push
  output :min_mondo_data_err
  output :parse_wdq_push
  output :parse_sctag_req, width: 3
  output :parse_hdr
  output :parse_rw
  output :parse_subline_req
  output :parse_install_mode
  output :parse_data_err
  output :parse_err_nonex_rd
  output :parse_wrm
  output :min_csr_err_apar
  output :min_csr_err_adtype
  output :min_csr_err_dpar_wr
  output :min_csr_err_dpar_rd
  output :min_csr_err_dpar_o
  output :min_csr_err_rep_ue
  output :min_csr_err_illegal
  output :min_csr_err_unsupp
  output :min_csr_err_nonex_wr
  output :min_csr_err_nonex_rd
  output :min_csr_err_unmap_wr
  output :min_csr_err_err_cycle
  output :min_csr_err_unexp_dr
  output :min_csr_write_log_addr
  output :min_csr_log_addr_owner, width: 3
  output :min_csr_log_addr_adtype, width: 8
  output :min_csr_log_addr_ttype, width: 5
  output :min_csr_log_addr_addr, width: 43
  output :min_csr_log_data0, width: 64
  output :min_csr_log_data1, width: 64
  output :min_csr_log_ctl_owner, width: 3
  output :min_csr_log_ctl_parity, width: 4
  output :min_csr_log_ctl_adtype0, width: 8
  output :min_csr_log_ctl_adtype1, width: 8
  output :min_csr_log_ctl_adtype2, width: 8
  output :min_csr_log_ctl_adtype3, width: 8
  output :min_csr_log_ctl_adtype4, width: 8
  output :min_csr_log_ctl_adtype5, width: 8
  output :min_csr_log_ctl_adtype6, width: 8
  output :min_csr_inject_input_done
  output :min_csr_perf_dma_rd_in
  output :min_csr_perf_dma_wr
  output :min_csr_perf_dma_rd_latency, width: 5
  input :clk
  input :rst_l
  input :io_jbi_j_ad, width: 128
  input :io_jbi_j_adtype, width: 8
  input :io_jbi_j_adp, width: 4
  input :mout_dsbl_sampling
  input :mout_scb0_jbus_rd_ack
  input :mout_scb1_jbus_rd_ack
  input :mout_scb2_jbus_rd_ack
  input :mout_scb3_jbus_rd_ack
  input :mout_trans_valid
  input :mout_min_inject_err_done
  input :mout_min_jbus_owner, width: 6
  input :csr_jbi_config_port_pres, width: 7
  input :csr_jbi_error_config_erren
  input :csr_jbi_log_enb_apar
  input :csr_jbi_log_enb_dpar_wr
  input :csr_jbi_log_enb_dpar_rd
  input :csr_jbi_log_enb_dpar_o
  input :csr_jbi_log_enb_rep_ue
  input :csr_jbi_log_enb_nonex_rd
  input :csr_jbi_log_enb_err_cycle
  input :csr_jbi_log_enb_unexp_dr
  input :csr_jbi_memsize_size, width: 8
  input :csr_jbi_err_inject_output
  input :csr_jbi_err_inject_input
  input :csr_jbi_err_inject_errtype
  input :csr_jbi_err_inject_xormask, width: 4
  input :csr_jbi_err_inject_count, width: 24

  wire :adtype_sm, width: 4
  wire :inject_out_counter, width: 24
  wire :inject_in_counter, width: 24
  wire :inject_in_err_done
  wire :pend_rd_count, width: 5
  wire :io_jbi_j_ad_ff, width: 128
  wire :io_jbi_j_adp_ff, width: 4
  wire :next_adtype_sm, width: 4
  wire :next_inject_in_counter, width: 24
  wire :next_inject_out_counter, width: 24
  wire :next_inject_in_err_done
  wire :next_pend_rd_count, width: 5
  wire :next_io_jbi_j_ad_ff, width: 128
  wire :next_io_jbi_j_adp_ff, width: 4
  wire :decr_inject_counter
  wire :inject_out_counter_en
  wire :inject_out_counter_rst_l
  wire :inject_in_counter_en
  wire :inject_in_counter_rst_l
  wire :inject_in_err_done_rst_l
  wire :next_min_mout_inject_err
  wire :next_min_snp_launch
  wire :next_min_free
  wire :next_min_free_jid, width: 6
  wire :next_min_csr_perf_dma_rd_in
  wire :next_min_csr_perf_dma_wr
  wire :mem_addr_match
  wire :mmio_addr_match
  wire :addr_match
  wire :jid_match
  wire :type_addr
  wire :type_rtrn16
  wire :type_rtrn64
  wire :type_err
  wire :txn_mem_rd
  wire :txn_mmio_rd
  wire :txn_mem_wr
  wire :txn_mmio_wr
  wire :txn_rd
  wire :txn_wr
  wire :txn_int
  wire :txn_illegal
  wire :txn_unsupported
  wire :txn_ignored
  wire :txn_coh
  wire :wdq_vld
  wire :parse_wdq_push_data
  wire :mondo_vld
  wire :wdq_vld_d1
  wire :wdq_vld_d2
  wire :wdq_vld_d3
  wire :wdq_vld_d4
  wire :mondo_vld_d1
  wire :par, width: 4
  wire :par_err
  wire :addr_par_err
  wire :unmapped_mem_addr
  wire :inject_in_err
  wire :next_io_jbi_j_adtype_ff, width: 8
  wire :io_jbi_j_adtype_ff_d1, width: 8
  wire :io_jbi_j_adtype_ff_d2, width: 8
  wire :io_jbi_j_adtype_ff_d3, width: 8
  wire :io_jbi_j_adtype_ff_d4, width: 8
  wire :io_jbi_j_adtype_ff_d5, width: 8
  wire :io_jbi_j_adtype_ff_d6, width: 8
  wire :j_ad_err_inj, width: 128
  wire :csr_jbi_err_inject_output_d1
  wire :csr_jbi_err_inject_input_d1
  wire :incr_pend_rd_count
  wire :decr_pend_rd_count
  wire :apar_of_dpar_err
  wire :dpar_of_dpar_err
  wire :adtype_sm_wr_d_state
  wire :mout_min_jbus_owner0_d1
  wire :mout_min_jbus_owner0_d2
  wire :mout_min_jbus_owner4_d1
  wire :mout_min_jbus_owner4_d2
  wire :mout_min_jbus_owner5_d1
  wire :mout_min_jbus_owner5_d2
  wire :mout_dsbl_sampling_ff
  wire :u_dff_mout_min_jbus_owner0_d1_din
  wire :u_dff_mout_min_jbus_owner4_d1_din
  wire :u_dff_mout_min_jbus_owner5_d1_din
  wire :par_0_0
  wire :par_1_1
  wire :par_2_2
  wire :par_3_3

  instance :u_dff_wdq_vld_d1, DffNs, SIZE: 1
  port :wdq_vld => [:u_dff_wdq_vld_d1, :din]
  port :clk => [:u_dff_wdq_vld_d1, :clk]
  port [:u_dff_wdq_vld_d1, :q] => :wdq_vld_d1

  instance :u_dff_wdq_vld_d2, DffNs, SIZE: 1
  port :wdq_vld_d1 => [:u_dff_wdq_vld_d2, :din]
  port :clk => [:u_dff_wdq_vld_d2, :clk]
  port [:u_dff_wdq_vld_d2, :q] => :wdq_vld_d2

  instance :u_dff_wdq_vld_d3, DffNs, SIZE: 1
  port :wdq_vld_d2 => [:u_dff_wdq_vld_d3, :din]
  port :clk => [:u_dff_wdq_vld_d3, :clk]
  port [:u_dff_wdq_vld_d3, :q] => :wdq_vld_d3

  instance :u_dff_wdq_vld_d4, DffNs, SIZE: 1
  port :wdq_vld_d3 => [:u_dff_wdq_vld_d4, :din]
  port :clk => [:u_dff_wdq_vld_d4, :clk]
  port [:u_dff_wdq_vld_d4, :q] => :wdq_vld_d4

  instance :u_dff_mondo_vld_d1, DffNs, SIZE: 1
  port :mondo_vld => [:u_dff_mondo_vld_d1, :din]
  port :clk => [:u_dff_mondo_vld_d1, :clk]
  port [:u_dff_mondo_vld_d1, :q] => :mondo_vld_d1

  instance :u_dff_io_jbi_j_ad_ff, DffNs64, SIZE: 128
  port :next_io_jbi_j_ad_ff => [:u_dff_io_jbi_j_ad_ff, :din]
  port :clk => [:u_dff_io_jbi_j_ad_ff, :clk]
  port [:u_dff_io_jbi_j_ad_ff, :q] => :io_jbi_j_ad_ff

  instance :u_dff_io_jbi_j_adtype_ff, DffNs220, SIZE: 8
  port :next_io_jbi_j_adtype_ff => [:u_dff_io_jbi_j_adtype_ff, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff, :clk]
  port [:u_dff_io_jbi_j_adtype_ff, :q] => :io_jbi_j_adtype_ff

  instance :u_dff_io_jbi_j_adp_ff, DffNs25, SIZE: 4
  port :next_io_jbi_j_adp_ff => [:u_dff_io_jbi_j_adp_ff, :din]
  port :clk => [:u_dff_io_jbi_j_adp_ff, :clk]
  port [:u_dff_io_jbi_j_adp_ff, :q] => :io_jbi_j_adp_ff

  instance :u_dff_min_free_jid, DffNs41, SIZE: 6
  port :next_min_free_jid => [:u_dff_min_free_jid, :din]
  port :clk => [:u_dff_min_free_jid, :clk]
  port [:u_dff_min_free_jid, :q] => :min_free_jid

  instance :u_dff_io_jbi_j_adtype_ff_d1, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff => [:u_dff_io_jbi_j_adtype_ff_d1, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d1, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d1, :q] => :io_jbi_j_adtype_ff_d1

  instance :u_dff_io_jbi_j_adtype_ff_d2, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff_d1 => [:u_dff_io_jbi_j_adtype_ff_d2, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d2, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d2, :q] => :io_jbi_j_adtype_ff_d2

  instance :u_dff_io_jbi_j_adtype_ff_d3, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff_d2 => [:u_dff_io_jbi_j_adtype_ff_d3, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d3, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d3, :q] => :io_jbi_j_adtype_ff_d3

  instance :u_dff_io_jbi_j_adtype_ff_d4, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff_d3 => [:u_dff_io_jbi_j_adtype_ff_d4, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d4, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d4, :q] => :io_jbi_j_adtype_ff_d4

  instance :u_dff_io_jbi_j_adtype_ff_d5, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff_d4 => [:u_dff_io_jbi_j_adtype_ff_d5, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d5, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d5, :q] => :io_jbi_j_adtype_ff_d5

  instance :u_dff_io_jbi_j_adtype_ff_d6, DffNs220, SIZE: 8
  port :io_jbi_j_adtype_ff_d5 => [:u_dff_io_jbi_j_adtype_ff_d6, :din]
  port :clk => [:u_dff_io_jbi_j_adtype_ff_d6, :clk]
  port [:u_dff_io_jbi_j_adtype_ff_d6, :q] => :io_jbi_j_adtype_ff_d6

  instance :u_dff_csr_jbi_err_inject_output_d1, DffNs, SIZE: 1
  port :csr_jbi_err_inject_output => [:u_dff_csr_jbi_err_inject_output_d1, :din]
  port :clk => [:u_dff_csr_jbi_err_inject_output_d1, :clk]
  port [:u_dff_csr_jbi_err_inject_output_d1, :q] => :csr_jbi_err_inject_output_d1

  instance :u_dff_csr_jbi_err_inject_input_d1, DffNs, SIZE: 1
  port :csr_jbi_err_inject_input => [:u_dff_csr_jbi_err_inject_input_d1, :din]
  port :clk => [:u_dff_csr_jbi_err_inject_input_d1, :clk]
  port [:u_dff_csr_jbi_err_inject_input_d1, :q] => :csr_jbi_err_inject_input_d1

  instance :u_dff_mout_min_jbus_owner0_d1, DffNs, SIZE: 1
  port :u_dff_mout_min_jbus_owner0_d1_din => [:u_dff_mout_min_jbus_owner0_d1, :din]
  port :clk => [:u_dff_mout_min_jbus_owner0_d1, :clk]
  port [:u_dff_mout_min_jbus_owner0_d1, :q] => :mout_min_jbus_owner0_d1

  instance :u_dff_mout_min_jbus_owner0_d2, DffNs, SIZE: 1
  port :mout_min_jbus_owner0_d1 => [:u_dff_mout_min_jbus_owner0_d2, :din]
  port :clk => [:u_dff_mout_min_jbus_owner0_d2, :clk]
  port [:u_dff_mout_min_jbus_owner0_d2, :q] => :mout_min_jbus_owner0_d2

  instance :u_dff_mout_min_jbus_owner4_d1, DffNs, SIZE: 1
  port :u_dff_mout_min_jbus_owner4_d1_din => [:u_dff_mout_min_jbus_owner4_d1, :din]
  port :clk => [:u_dff_mout_min_jbus_owner4_d1, :clk]
  port [:u_dff_mout_min_jbus_owner4_d1, :q] => :mout_min_jbus_owner4_d1

  instance :u_dff_mout_min_jbus_owner4_d2, DffNs, SIZE: 1
  port :mout_min_jbus_owner4_d1 => [:u_dff_mout_min_jbus_owner4_d2, :din]
  port :clk => [:u_dff_mout_min_jbus_owner4_d2, :clk]
  port [:u_dff_mout_min_jbus_owner4_d2, :q] => :mout_min_jbus_owner4_d2

  instance :u_dff_mout_min_jbus_owner5_d1, DffNs, SIZE: 1
  port :u_dff_mout_min_jbus_owner5_d1_din => [:u_dff_mout_min_jbus_owner5_d1, :din]
  port :clk => [:u_dff_mout_min_jbus_owner5_d1, :clk]
  port [:u_dff_mout_min_jbus_owner5_d1, :q] => :mout_min_jbus_owner5_d1

  instance :u_dff_mout_min_jbus_owner5_d2, DffNs, SIZE: 1
  port :mout_min_jbus_owner5_d1 => [:u_dff_mout_min_jbus_owner5_d2, :din]
  port :clk => [:u_dff_mout_min_jbus_owner5_d2, :clk]
  port [:u_dff_mout_min_jbus_owner5_d2, :q] => :mout_min_jbus_owner5_d2

  instance :u_dff_mout_dsbl_sampling_ff, DffNs, SIZE: 1
  port :mout_dsbl_sampling => [:u_dff_mout_dsbl_sampling_ff, :din]
  port :clk => [:u_dff_mout_dsbl_sampling_ff, :clk]
  port [:u_dff_mout_dsbl_sampling_ff, :q] => :mout_dsbl_sampling_ff

  instance :u_dffrl_adtype_sm, DffrlNs, SIZE: 4
  port :next_adtype_sm => [:u_dffrl_adtype_sm, :din]
  port :clk => [:u_dffrl_adtype_sm, :clk]
  port :rst_l => [:u_dffrl_adtype_sm, :rst_l]
  port [:u_dffrl_adtype_sm, :q] => :adtype_sm

  instance :u_dffrl_min_mout_inject_err, DffrlNs20, SIZE: 1
  port :next_min_mout_inject_err => [:u_dffrl_min_mout_inject_err, :din]
  port :clk => [:u_dffrl_min_mout_inject_err, :clk]
  port :rst_l => [:u_dffrl_min_mout_inject_err, :rst_l]
  port [:u_dffrl_min_mout_inject_err, :q] => :min_mout_inject_err

  instance :u_dffrl_min_snp_launch, DffrlNs20, SIZE: 1
  port :next_min_snp_launch => [:u_dffrl_min_snp_launch, :din]
  port :clk => [:u_dffrl_min_snp_launch, :clk]
  port :rst_l => [:u_dffrl_min_snp_launch, :rst_l]
  port [:u_dffrl_min_snp_launch, :q] => :min_snp_launch

  instance :u_dffrl_min_free, DffrlNs20, SIZE: 1
  port :next_min_free => [:u_dffrl_min_free, :din]
  port :clk => [:u_dffrl_min_free, :clk]
  port :rst_l => [:u_dffrl_min_free, :rst_l]
  port [:u_dffrl_min_free, :q] => :min_free

  instance :u_dffrl_inject_in_err_done, DffrlNs20, SIZE: 1
  port :next_inject_in_err_done => [:u_dffrl_inject_in_err_done, :din]
  port :clk => [:u_dffrl_inject_in_err_done, :clk]
  port :inject_in_err_done_rst_l => [:u_dffrl_inject_in_err_done, :rst_l]
  port [:u_dffrl_inject_in_err_done, :q] => :inject_in_err_done

  instance :u_dffrl_min_csr_perf_dma_rd_in, DffrlNs20, SIZE: 1
  port :next_min_csr_perf_dma_rd_in => [:u_dffrl_min_csr_perf_dma_rd_in, :din]
  port :clk => [:u_dffrl_min_csr_perf_dma_rd_in, :clk]
  port :rst_l => [:u_dffrl_min_csr_perf_dma_rd_in, :rst_l]
  port [:u_dffrl_min_csr_perf_dma_rd_in, :q] => :min_csr_perf_dma_rd_in

  instance :u_dffrl_min_csr_perf_dma_wr, DffrlNs20, SIZE: 1
  port :next_min_csr_perf_dma_wr => [:u_dffrl_min_csr_perf_dma_wr, :din]
  port :clk => [:u_dffrl_min_csr_perf_dma_wr, :clk]
  port :rst_l => [:u_dffrl_min_csr_perf_dma_wr, :rst_l]
  port [:u_dffrl_min_csr_perf_dma_wr, :q] => :min_csr_perf_dma_wr

  instance :u_dffrl_pend_rd_count, DffrlNs188, SIZE: 5
  port :next_pend_rd_count => [:u_dffrl_pend_rd_count, :din]
  port :clk => [:u_dffrl_pend_rd_count, :clk]
  port :rst_l => [:u_dffrl_pend_rd_count, :rst_l]
  port [:u_dffrl_pend_rd_count, :q] => :pend_rd_count

  instance :u_dffrle_inject_out_counter, DffrleNs54, SIZE: 24
  port :next_inject_out_counter => [:u_dffrle_inject_out_counter, :din]
  port :inject_out_counter_rst_l => [:u_dffrle_inject_out_counter, :rst_l]
  port :inject_out_counter_en => [:u_dffrle_inject_out_counter, :en]
  port :clk => [:u_dffrle_inject_out_counter, :clk]
  port [:u_dffrle_inject_out_counter, :q] => :inject_out_counter

  instance :u_dffrle_inject_in_counter, DffrleNs54, SIZE: 24
  port :next_inject_in_counter => [:u_dffrle_inject_in_counter, :din]
  port :inject_in_counter_rst_l => [:u_dffrle_inject_in_counter, :rst_l]
  port :inject_in_counter_en => [:u_dffrle_inject_in_counter, :en]
  port :clk => [:u_dffrle_inject_in_counter, :clk]
  port [:u_dffrle_inject_in_counter, :q] => :inject_in_counter

  behavior do
    min_trans_jid <= io_jbi_j_adtype_ff[5..0]
    next_io_jbi_j_ad_ff <= (io_jbi_j_ad | mout_dsbl_sampling_ff.replicate(128))
    next_io_jbi_j_adtype_ff <= (io_jbi_j_adtype | mout_dsbl_sampling_ff.replicate(8))
    next_io_jbi_j_adp_ff <= (io_jbi_j_adp | mout_dsbl_sampling_ff.replicate(4))
    mem_addr_match <= (io_jbi_j_ad_ff[42..38] == lit(0, width: 5))
    mmio_addr_match <= (io_jbi_j_ad_ff[42..38] == lit(24, width: 5))
    addr_match <= (mem_addr_match | mmio_addr_match)
    _jid_match_1 = ((io_jbi_j_adtype_ff[5..2] == lit(0, width: 4)) | (io_jbi_j_adtype_ff[5..2] == lit(1, width: 4)))
    jid_match <= ((_jid_match_1 | (io_jbi_j_adtype_ff[5..2] == lit(2, width: 4))) | (io_jbi_j_adtype_ff[5..2] == lit(3, width: 4)))
    type_addr <= ((io_jbi_j_adtype_ff[7..6] == lit(3, width: 2)) & (io_jbi_j_ad_ff[47..43] != lit(31, width: 5)))
    type_rtrn16 <= (io_jbi_j_adtype_ff[7..6] == lit(2, width: 2))
    type_rtrn64 <= (io_jbi_j_adtype_ff[7..6] == lit(1, width: 2))
    type_err <= (io_jbi_j_adtype_ff[7..6] == lit(0, width: 2))
    _txn_mem_rd_2 = (((io_jbi_j_ad_ff[47..43] == lit(2, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(3, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(4, width: 5)))
    txn_mem_rd <= (_txn_mem_rd_2 | (io_jbi_j_ad_ff[47..43] == lit(5, width: 5)))
    txn_mem_wr <= (((io_jbi_j_ad_ff[47..43] == lit(14, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(15, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(11, width: 5)))
    txn_mmio_rd <= ((io_jbi_j_ad_ff[47..43] == lit(16, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(17, width: 5)))
    txn_mmio_wr <= (((io_jbi_j_ad_ff[47..43] == lit(19, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(18, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(10, width: 5)))
    txn_rd <= (txn_mem_rd | txn_mmio_rd)
    txn_wr <= (txn_mem_wr | txn_mmio_wr)
    txn_int <= (io_jbi_j_ad_ff[47..43] == lit(20, width: 5))
    _txn_illegal_3 = (((io_jbi_j_ad_ff[47..44] == lit(0, width: 4)) | (io_jbi_j_ad_ff[47..43] == lit(9, width: 5))) | (io_jbi_j_ad_ff[47..44] == lit(12, width: 4)))
    txn_illegal <= ((_txn_illegal_3 | (io_jbi_j_ad_ff[47..43] == lit(27, width: 5))) | ((io_jbi_j_ad_ff[47..45] == lit(7, width: 3)) & (io_jbi_j_ad_ff[44..43] != lit(3, width: 2))))
    _txn_unsupported_4 = (((io_jbi_j_ad_ff[47..43] == lit(6, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(7, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(8, width: 5)))
    _txn_unsupported_5 = ((_txn_unsupported_4 | (io_jbi_j_ad_ff[47..43] == lit(12, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(23, width: 5)))
    txn_unsupported <= (_txn_unsupported_5 | (io_jbi_j_ad_ff[47..43] == lit(26, width: 5)))
    txn_ignored <= (((io_jbi_j_ad_ff[47..43] == lit(13, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(21, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(22, width: 5)))
    _txn_coh_6 = (((txn_mem_rd | txn_mem_wr) | (io_jbi_j_ad_ff[47..43] == lit(6, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(7, width: 5)))
    txn_coh <= (_txn_coh_6 | (io_jbi_j_ad_ff[47..43] == lit(8, width: 5)))
    next_min_snp_launch <= ((((adtype_sm == lit(0, width: 4)) & type_addr) & txn_coh) & (~addr_par_err))
    parse_hdr <= (adtype_sm == lit(0, width: 4))
    parse_rw <= txn_rd
    _parse_subline_req_7 = (((io_jbi_j_ad_ff[47..43] == lit(18, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(10, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(16, width: 5)))
    parse_subline_req <= (_parse_subline_req_7 | parse_err_nonex_rd)
    parse_wrm <= (io_jbi_j_ad_ff[47..43] == lit(11, width: 5))
    _parse_sctag_req_8 = (((io_jbi_j_ad_ff[47..43] == lit(2, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(3, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(5, width: 5)))
    _parse_sctag_req_9 = ((_parse_sctag_req_8 | (io_jbi_j_ad_ff[47..43] == lit(4, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(16, width: 5)))
    _parse_sctag_req_10 = (((io_jbi_j_ad_ff[47..43] == lit(11, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(18, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(10, width: 5)))
    _parse_sctag_req_11 = (((io_jbi_j_ad_ff[47..43] == lit(14, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(15, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(19, width: 5)))
    _parse_sctag_req_12 = mux(_parse_sctag_req_10, lit(2, width: 3), mux(_parse_sctag_req_11, lit(4, width: 3), lit(0, width: 3)))
    parse_sctag_req <= mux((_parse_sctag_req_9 | (io_jbi_j_ad_ff[47..43] == lit(17, width: 5))), lit(1, width: 3), _parse_sctag_req_12)
    parse_install_mode <= ((io_jbi_j_ad_ff[47..43] == lit(4, width: 5)) | (io_jbi_j_ad_ff[47..43] == lit(5, width: 5)))
    wdq_vld <= (((((adtype_sm == lit(0, width: 4)) & type_addr) & addr_match) & (txn_rd | txn_wr)) & (~addr_par_err))
    _parse_wdq_push_data_13 = ((wdq_vld_d1 & (adtype_sm == lit(4, width: 4))) | (wdq_vld_d2 & (adtype_sm == lit(5, width: 4))))
    _parse_wdq_push_data_14 = ((_parse_wdq_push_data_13 | (wdq_vld_d3 & (adtype_sm == lit(7, width: 4)))) | (wdq_vld_d4 & (adtype_sm == lit(6, width: 4))))
    parse_wdq_push_data <= (_parse_wdq_push_data_14 | (wdq_vld_d1 & (adtype_sm == lit(2, width: 4))))
    parse_wdq_push <= (wdq_vld | parse_wdq_push_data)
    _min_pio_rtrn_push_15 = (((adtype_sm == lit(0, width: 4)) & jid_match) & (~((min_csr_err_unexp_dr & csr_jbi_error_config_erren) & csr_jbi_log_enb_unexp_dr)))
    _min_pio_rtrn_push_16 = ((((type_err & mout_trans_valid) & (~addr_par_err)) & csr_jbi_error_config_erren) & csr_jbi_log_enb_err_cycle)
    min_pio_rtrn_push <= (_min_pio_rtrn_push_15 & (((type_rtrn16 & mout_trans_valid) & (~addr_par_err)) | _min_pio_rtrn_push_16))
    min_pio_data_err <= (csr_jbi_error_config_erren & ((type_err & csr_jbi_log_enb_err_cycle) | (par_err & csr_jbi_log_enb_dpar_rd)))
    next_min_free <= min_pio_rtrn_push
    next_min_free_jid <= io_jbi_j_adtype_ff[5..0]
    mondo_vld <= ((((adtype_sm == lit(0, width: 4)) & type_addr) & txn_int) & (~addr_par_err))
    min_mondo_hdr_push <= mondo_vld
    min_mondo_data_push <= (mondo_vld_d1 & (adtype_sm == lit(4, width: 4)))
    min_mondo_data_err <= ((par_err & csr_jbi_error_config_erren) & csr_jbi_log_enb_dpar_wr)
    _next_adtype_sm_17 = (((txn_wr | txn_int) | (io_jbi_j_ad_ff[47..43] == lit(12, width: 5))) | (io_jbi_j_ad_ff[47..43] == lit(13, width: 5)))
    _next_adtype_sm_18 = mux((txn_wr & parse_subline_req), lit(2, width: 4), mux(_next_adtype_sm_17, lit(4, width: 4), lit(0, width: 4)))
    _next_adtype_sm_19 = mux((type_addr & (~addr_par_err)), _next_adtype_sm_18, mux((type_rtrn64 & (~addr_par_err)), lit(8, width: 4), lit(0, width: 4)))
    next_adtype_sm <= case_expr(adtype_sm, {
      0 => _next_adtype_sm_19,
      4 => lit(5, width: 4),
      5 => lit(7, width: 4),
      7 => lit(6, width: 4),
      6 => lit(0, width: 4),
      2 => lit(0, width: 4),
      8 => lit(9, width: 4),
      9 => lit(10, width: 4)
    }, default: lit(0, width: 4), width: 4)
    _decr_inject_counter_20 = (((adtype_sm == lit(0, width: 4)) & ((type_rtrn16 | type_rtrn64) | type_err)) | (adtype_sm != lit(0, width: 4)))
    decr_inject_counter <= (((csr_jbi_err_inject_errtype & (adtype_sm == lit(0, width: 4))) & type_addr) | ((~csr_jbi_err_inject_errtype) & _decr_inject_counter_20))
    inject_out_counter_en <= csr_jbi_err_inject_output
    inject_out_counter_rst_l <= (rst_l & csr_jbi_err_inject_output)
    _next_inject_out_counter_21 = mux(((inject_out_counter == lit(0, width: 24)) | (~decr_inject_counter)), inject_out_counter, (inject_out_counter - lit(1, width: 24)))
    next_inject_out_counter <= mux((~csr_jbi_err_inject_output_d1), csr_jbi_err_inject_count, _next_inject_out_counter_21)
    _next_min_mout_inject_err_22 = ((csr_jbi_err_inject_output & csr_jbi_err_inject_output_d1) & (next_inject_out_counter == lit(0, width: 24)))
    next_min_mout_inject_err <= (_next_min_mout_inject_err_22 & (~mout_min_inject_err_done))
    inject_in_counter_en <= csr_jbi_err_inject_input
    inject_in_counter_rst_l <= (rst_l & csr_jbi_err_inject_input)
    _next_inject_in_counter_23 = mux(((inject_in_counter == lit(0, width: 24)) | (~decr_inject_counter)), inject_in_counter, (inject_in_counter - lit(1, width: 24)))
    next_inject_in_counter <= mux((~csr_jbi_err_inject_input_d1), csr_jbi_err_inject_count, _next_inject_in_counter_23)
    _inject_in_err_24 = ((csr_jbi_err_inject_input & csr_jbi_err_inject_input_d1) & (inject_in_counter == lit(0, width: 24)))
    _inject_in_err_25 = (((((adtype_sm == lit(0, width: 4)) & type_addr) & addr_match) & (txn_rd | txn_wr)) | (((adtype_sm == lit(0, width: 4)) & type_addr) & txn_int))
    _inject_in_err_26 = ((type_rtrn16 & mout_trans_valid) | (((type_err & mout_trans_valid) & csr_jbi_error_config_erren) & csr_jbi_log_enb_err_cycle))
    _inject_in_err_27 = ((~csr_jbi_err_inject_errtype) & ((parse_wdq_push_data | min_mondo_data_push) | (_min_pio_rtrn_push_15 & _inject_in_err_26)))
    inject_in_err <= ((_inject_in_err_24 & (~inject_in_err_done)) & ((csr_jbi_err_inject_errtype & _inject_in_err_25) | _inject_in_err_27))
    inject_in_err_done_rst_l <= (rst_l & csr_jbi_err_inject_input)
    next_inject_in_err_done <= inject_in_err
    _j_ad_err_inj_28 = cat(
      io_jbi_j_ad_ff[127..97], (io_jbi_j_ad_ff[96] ^ csr_jbi_err_inject_xormask[3]),
      io_jbi_j_ad_ff[95..65], (io_jbi_j_ad_ff[64] ^ csr_jbi_err_inject_xormask[2]),
      io_jbi_j_ad_ff[63..33], (io_jbi_j_ad_ff[32] ^ csr_jbi_err_inject_xormask[1]),
      io_jbi_j_ad_ff[31..1], (io_jbi_j_ad_ff[0] ^ csr_jbi_err_inject_xormask[0])
    )
    j_ad_err_inj <= mux(inject_in_err, _j_ad_err_inj_28, io_jbi_j_ad_ff)
    min_csr_inject_input_done <= inject_in_err_done
    par_err <= reduce_or((io_jbi_j_adp_ff ^ par))
    apar_of_dpar_err <= (io_jbi_j_adp_ff[3] ^ par_3_3)
    dpar_of_dpar_err <= reduce_or((io_jbi_j_adp_ff[2..0] ^ cat(par_2_2, par_1_1, par_0_0)))
    addr_par_err <= ((csr_jbi_error_config_erren & csr_jbi_log_enb_apar) & ((par_err & type_addr) | (apar_of_dpar_err & ((type_rtrn16 | type_rtrn64) | type_err))))
    parse_data_err <= (csr_jbi_error_config_erren & ((par_err & csr_jbi_log_enb_dpar_wr) | (min_csr_err_rep_ue & csr_jbi_log_enb_rep_ue)))
    _min_csr_err_apar_29 = ((par_err & (io_jbi_j_adtype_ff[7..6] == lit(3, width: 2))) | (apar_of_dpar_err & ((type_rtrn16 | type_rtrn64) | type_err)))
    min_csr_err_apar <= ((adtype_sm == lit(0, width: 4)) & _min_csr_err_apar_29)
    adtype_sm_wr_d_state <= (adtype_sm[2] | (adtype_sm == lit(2, width: 4)))
    _min_csr_err_adtype_30 = ((io_jbi_j_adtype_ff[7..5] != lit(0, width: 3)) | (io_jbi_j_adtype_ff[3..0] != lit(0, width: 4)))
    _min_csr_err_adtype_31 = ((adtype_sm_wr_d_state & _min_csr_err_adtype_30) | ((adtype_sm == lit(8, width: 4)) & io_jbi_j_adtype_ff[7]))
    _min_csr_err_adtype_32 = ((io_jbi_j_adtype_ff[7..5] != lit(0, width: 3)) | (io_jbi_j_adtype_ff[2..0] != lit(0, width: 3)))
    min_csr_err_adtype <= (_min_csr_err_adtype_31 | (((adtype_sm == lit(9, width: 4)) | (adtype_sm == lit(10, width: 4))) & _min_csr_err_adtype_32))
    min_csr_err_dpar_wr <= (par_err & (parse_wdq_push_data | min_mondo_data_push))
    min_csr_err_dpar_rd <= (dpar_of_dpar_err & min_pio_rtrn_push)
    _min_csr_err_dpar_o_33 = ((((par_err & (~parse_wdq_push_data)) & (~min_mondo_data_push)) & (~min_pio_rtrn_push)) & (adtype_sm != lit(0, width: 4)))
    _min_csr_err_dpar_o_34 = ((dpar_of_dpar_err & (adtype_sm == lit(0, width: 4))) & (((type_rtrn16 | type_err) & (~jid_match)) | type_rtrn64))
    min_csr_err_dpar_o <= (_min_csr_err_dpar_o_33 | _min_csr_err_dpar_o_34)
    min_csr_err_rep_ue <= (parse_wdq_push_data & io_jbi_j_adtype_ff[4])
    min_csr_err_illegal <= (((adtype_sm == lit(0, width: 4)) & type_addr) & txn_illegal)
    min_csr_err_unsupp <= ((((adtype_sm == lit(0, width: 4)) & type_addr) & addr_match) & txn_unsupported)
    _unmapped_mem_addr_35 = (((j_ad_err_inj[42..38] == lit(0, width: 5)) & j_ad_err_inj[37..30].uge(csr_jbi_memsize_size)) | ((j_ad_err_inj[42..38] == lit(24, width: 5)) & j_ad_err_inj[37..30].uge(csr_jbi_memsize_size)))
    _unmapped_mem_addr_36 = (_unmapped_mem_addr_35 | ((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[27..25] == lit(0, width: 3))))
    unmapped_mem_addr <= (_unmapped_mem_addr_36 | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[40..37] == lit(1, width: 4))))
    _min_csr_err_nonex_wr_37 = (((txn_wr & unmapped_mem_addr) | (txn_mem_wr & mmio_addr_match)) | (txn_mmio_wr & mem_addr_match))
    min_csr_err_nonex_wr <= (((adtype_sm == lit(0, width: 4)) & type_addr) & _min_csr_err_nonex_wr_37)
    _min_csr_err_nonex_rd_38 = (((txn_rd & unmapped_mem_addr) | (txn_mem_rd & mmio_addr_match)) | (txn_mmio_rd & mem_addr_match))
    min_csr_err_nonex_rd <= (((adtype_sm == lit(0, width: 4)) & type_addr) & _min_csr_err_nonex_rd_38)
    _min_csr_err_unmap_wr_39 = (((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[26..23] == lit(0, width: 4))) | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[39..36] == lit(0, width: 4))))
    _min_csr_err_unmap_wr_40 = (_min_csr_err_unmap_wr_39 | ((j_ad_err_inj[42..41] == lit(0, width: 2)) & (j_ad_err_inj[39..36] == lit(0, width: 4))))
    _min_csr_err_unmap_wr_41 = (((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[26..23] == lit(1, width: 4))) | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[39..36] == lit(1, width: 4))))
    _min_csr_err_unmap_wr_42 = (_min_csr_err_unmap_wr_41 | ((j_ad_err_inj[42..41] == lit(0, width: 2)) & (j_ad_err_inj[39..36] == lit(1, width: 4))))
    _min_csr_err_unmap_wr_43 = (((~csr_jbi_config_port_pres[0]) & _min_csr_err_unmap_wr_40) | ((~csr_jbi_config_port_pres[1]) & _min_csr_err_unmap_wr_42))
    _min_csr_err_unmap_wr_44 = (((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[26..23] == lit(2, width: 4))) | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[39..36] == lit(2, width: 4))))
    _min_csr_err_unmap_wr_45 = (_min_csr_err_unmap_wr_44 | ((j_ad_err_inj[42..41] == lit(0, width: 2)) & (j_ad_err_inj[39..36] == lit(2, width: 4))))
    _min_csr_err_unmap_wr_46 = (((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[26..23] == lit(3, width: 4))) | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[39..36] == lit(3, width: 4))))
    _min_csr_err_unmap_wr_47 = (_min_csr_err_unmap_wr_46 | ((j_ad_err_inj[42..41] == lit(0, width: 2)) & (j_ad_err_inj[39..36] == lit(3, width: 4))))
    _min_csr_err_unmap_wr_48 = ((_min_csr_err_unmap_wr_43 | ((~csr_jbi_config_port_pres[2]) & _min_csr_err_unmap_wr_45)) | ((~csr_jbi_config_port_pres[3]) & _min_csr_err_unmap_wr_47))
    _min_csr_err_unmap_wr_49 = ((j_ad_err_inj[42..41] == lit(2, width: 2)) & ((j_ad_err_inj[26..24] == lit(6, width: 3)) | (j_ad_err_inj[26..23] == lit(4, width: 4))))
    _min_csr_err_unmap_wr_50 = ((j_ad_err_inj[42..41] == lit(3, width: 2)) & ((j_ad_err_inj[39..37] == lit(6, width: 3)) | (j_ad_err_inj[39..36] == lit(4, width: 4))))
    _min_csr_err_unmap_wr_51 = ((j_ad_err_inj[42..41] == lit(0, width: 2)) & ((j_ad_err_inj[39..37] == lit(6, width: 3)) | (j_ad_err_inj[39..36] == lit(4, width: 4))))
    _min_csr_err_unmap_wr_52 = ((~csr_jbi_config_port_pres[4]) & ((_min_csr_err_unmap_wr_49 | _min_csr_err_unmap_wr_50) | _min_csr_err_unmap_wr_51))
    _min_csr_err_unmap_wr_53 = (((j_ad_err_inj[42..41] == lit(2, width: 2)) & (j_ad_err_inj[26..24] == lit(7, width: 3))) | ((j_ad_err_inj[42..41] == lit(3, width: 2)) & (j_ad_err_inj[39..37] == lit(7, width: 3))))
    _min_csr_err_unmap_wr_54 = (_min_csr_err_unmap_wr_53 | ((j_ad_err_inj[42..41] == lit(0, width: 2)) & (j_ad_err_inj[39..37] == lit(7, width: 3))))
    _min_csr_err_unmap_wr_55 = ((_min_csr_err_unmap_wr_48 | _min_csr_err_unmap_wr_52) | ((~csr_jbi_config_port_pres[5]) & _min_csr_err_unmap_wr_54))
    _min_csr_err_unmap_wr_56 = ((j_ad_err_inj[42..41] == lit(2, width: 2)) & ((j_ad_err_inj[26..25] == lit(2, width: 2)) | (j_ad_err_inj[26..23] == lit(5, width: 4))))
    _min_csr_err_unmap_wr_57 = ((j_ad_err_inj[42..41] == lit(3, width: 2)) & ((j_ad_err_inj[39..38] == lit(2, width: 2)) | (j_ad_err_inj[39..36] == lit(5, width: 4))))
    _min_csr_err_unmap_wr_58 = ((j_ad_err_inj[42..41] == lit(0, width: 2)) & ((j_ad_err_inj[39..38] == lit(2, width: 2)) | (j_ad_err_inj[39..36] == lit(5, width: 4))))
    _min_csr_err_unmap_wr_59 = ((~csr_jbi_config_port_pres[6]) & ((_min_csr_err_unmap_wr_56 | _min_csr_err_unmap_wr_57) | _min_csr_err_unmap_wr_58))
    min_csr_err_unmap_wr <= (((((adtype_sm == lit(0, width: 4)) & type_addr) & txn_wr) & jid_match) & (_min_csr_err_unmap_wr_55 | _min_csr_err_unmap_wr_59))
    min_csr_err_err_cycle <= (((adtype_sm == lit(0, width: 4)) & jid_match) & type_err)
    min_csr_err_unexp_dr <= (((adtype_sm == lit(0, width: 4)) & jid_match) & (type_rtrn64 | ((~mout_trans_valid) & (type_rtrn16 | type_err))))
    min_csr_write_log_addr <= ((adtype_sm == lit(0, width: 4)) & type_addr)
    min_csr_log_addr_owner <= cat(mout_min_jbus_owner0_d2, mout_min_jbus_owner5_d2, mout_min_jbus_owner4_d2)
    min_csr_log_addr_adtype <= io_jbi_j_adtype_ff
    min_csr_log_addr_ttype <= j_ad_err_inj[47..43]
    min_csr_log_addr_addr <= j_ad_err_inj[42..0]
    min_csr_log_data0 <= j_ad_err_inj[127..64]
    min_csr_log_data1 <= j_ad_err_inj[63..0]
    min_csr_log_ctl_owner <= min_csr_log_addr_owner
    min_csr_log_ctl_parity <= io_jbi_j_adp_ff
    min_csr_log_ctl_adtype0 <= io_jbi_j_adtype_ff
    min_csr_log_ctl_adtype1 <= io_jbi_j_adtype_ff_d1
    min_csr_log_ctl_adtype2 <= io_jbi_j_adtype_ff_d2
    min_csr_log_ctl_adtype3 <= io_jbi_j_adtype_ff_d3
    min_csr_log_ctl_adtype4 <= io_jbi_j_adtype_ff_d4
    min_csr_log_ctl_adtype5 <= io_jbi_j_adtype_ff_d5
    min_csr_log_ctl_adtype6 <= io_jbi_j_adtype_ff_d6
    parse_err_nonex_rd <= ((min_csr_err_nonex_rd & csr_jbi_error_config_erren) & csr_jbi_log_enb_nonex_rd)
    min_j_ad_ff <= mux(parse_err_nonex_rd, lit(0, width: 128), j_ad_err_inj)
    next_min_csr_perf_dma_rd_in <= (wdq_vld & txn_rd)
    next_min_csr_perf_dma_wr <= (wdq_vld & txn_wr)
    incr_pend_rd_count <= (wdq_vld & txn_rd)
    decr_pend_rd_count <= (((mout_scb0_jbus_rd_ack | mout_scb1_jbus_rd_ack) | mout_scb2_jbus_rd_ack) | mout_scb3_jbus_rd_ack)
    _next_pend_rd_count_60 = ((cat(incr_pend_rd_count, decr_pend_rd_count) == lit(0, width: 2)) | (cat(incr_pend_rd_count, decr_pend_rd_count) == lit(3, width: 2)))
    _next_pend_rd_count_61 = case_expr(cat(incr_pend_rd_count, decr_pend_rd_count), {
      1 => (pend_rd_count - lit(1, width: 5)),
      2 => (pend_rd_count + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_pend_rd_count <= mux(_next_pend_rd_count_60, pend_rd_count, _next_pend_rd_count_61)
    min_csr_perf_dma_rd_latency <= pend_rd_count
    u_dff_mout_min_jbus_owner0_d1_din <= mout_min_jbus_owner[0]
    u_dff_mout_min_jbus_owner4_d1_din <= mout_min_jbus_owner[4]
    u_dff_mout_min_jbus_owner5_d1_din <= mout_min_jbus_owner[5]
    par_0_0 <= (~reduce_xor(j_ad_err_inj[31..0]))
    par_1_1 <= (~reduce_xor(j_ad_err_inj[63..32]))
    par_2_2 <= (~reduce_xor(j_ad_err_inj[95..64]))
    par_3_3 <= (~(reduce_xor(j_ad_err_inj[127..96]) ^ reduce_xor(io_jbi_j_adtype_ff)))
    par <= cat(par_3_3, par_2_2, par_1_1, par_0_0)
  end
end

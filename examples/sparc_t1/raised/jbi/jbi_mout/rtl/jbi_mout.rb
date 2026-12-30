# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_mout.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_mout.v:31 (fixed configuration)
class JbiMout < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_mout"
  end

  output :mout_pio_req_adv
  output :mout_pio_pop
  output :mout_mondo_pop
  output :jbi_io_j_adtype, width: 8
  output :jbi_io_j_adtype_en
  output :jbi_io_j_ad, width: 128
  output :jbi_io_j_ad_en, width: 4
  output :jbi_io_j_adp, width: 4
  output :jbi_io_j_adp_en
  output :jbi_io_j_req0_out_l
  output :jbi_io_j_req0_out_en
  output :jbi_io_j_pack0, width: 3
  output :jbi_io_j_pack0_en
  output :jbi_io_j_pack1, width: 3
  output :jbi_io_j_pack1_en
  output :mout_dsbl_sampling
  output :mout_trans_yid, width: 10
  output :mout_trans_valid
  output :mout_scb0_jbus_wr_ack
  output :mout_scb1_jbus_wr_ack
  output :mout_scb2_jbus_wr_ack
  output :mout_scb3_jbus_wr_ack
  output :mout_scb0_jbus_rd_ack
  output :mout_scb1_jbus_rd_ack
  output :mout_scb2_jbus_rd_ack
  output :mout_scb3_jbus_rd_ack
  output :mout_nack
  output :mout_nack_buf_id, width: 2
  output :mout_nack_thr_id, width: 6
  output :mout_min_inject_err_done
  output :mout_csr_inject_output_done
  output :mout_min_jbus_owner, width: 6
  output :mout_port_4_present
  output :mout_port_5_present
  output :mout_csr_err_cpar
  output :mout_csr_jbi_log_par_jpar
  output :mout_csr_jbi_log_par_jpack0, width: 3
  output :mout_csr_jbi_log_par_jpack1, width: 3
  output :mout_csr_jbi_log_par_jpack4, width: 3
  output :mout_csr_jbi_log_par_jpack5, width: 3
  output :mout_csr_jbi_log_par_jreq, width: 7
  output :mout_csr_err_arb_to
  output :jbi_log_arb_myreq, width: 3
  output :jbi_log_arb_reqtype, width: 3
  output :jbi_log_arb_aok, width: 7
  output :jbi_log_arb_dok, width: 7
  output :jbi_log_arb_jreq, width: 7
  output :mout_csr_err_fatal, width: 2
  output :mout_csr_err_read_to
  output :mout_perf_aok_off
  output :mout_perf_dok_off
  output :mout_dbg_pop
  input :scbuf0_jbi_data, width: 32
  input :scbuf0_jbi_ctag_vld
  input :scbuf0_jbi_ue_err
  input :sctag0_jbi_por_req_buf
  input :scbuf1_jbi_data, width: 32
  input :scbuf1_jbi_ctag_vld
  input :scbuf1_jbi_ue_err
  input :sctag1_jbi_por_req_buf
  input :scbuf2_jbi_data, width: 32
  input :scbuf2_jbi_ctag_vld
  input :scbuf2_jbi_ue_err
  input :sctag2_jbi_por_req_buf
  input :scbuf3_jbi_data, width: 32
  input :scbuf3_jbi_ctag_vld
  input :scbuf3_jbi_ue_err
  input :sctag3_jbi_por_req_buf
  input :ncio_pio_req
  input :ncio_pio_req_rw
  input :ncio_pio_req_dest, width: 2
  input :ncio_pio_ad, width: 64
  input :ncio_pio_ue
  input :ncio_pio_be, width: 16
  input :ncio_yid, width: 10
  input :ncio_mondo_req
  input :ncio_mondo_ack
  input :ncio_mondo_agnt_id, width: 5
  input :ncio_mondo_cpu_id, width: 5
  input :ncio_prqq_level, width: 5
  input :ncio_makq_level, width: 5
  input :io_jbi_j_pack4, width: 3
  input :io_jbi_j_pack5, width: 3
  input :io_jbi_j_req4_in_l
  input :io_jbi_j_req5_in_l
  input :io_jbi_j_par
  input :min_free
  input :min_free_jid, width: 4
  input :min_trans_jid, width: 6
  input :min_aok_on
  input :min_aok_off
  input :min_snp_launch
  input :ncio_mout_nack_pop
  input :min_mout_inject_err
  input :csr_jbi_config_arb_mode, width: 2
  input :csr_jbi_arb_timeout_timeval, width: 32
  input :csr_jbi_trans_timeout_timeval, width: 32
  input :csr_jbi_err_inject_errtype
  input :csr_jbi_err_inject_xormask, width: 4
  input :csr_jbi_debug_info_enb
  input :csr_dok_on
  input :csr_jbi_debug_arb_aggr_arb
  input :csr_jbi_error_config_fe_enb
  input :csr_jbi_log_enb_read_to
  input :dbg_req_transparent
  input :dbg_req_arbitrate
  input :dbg_req_priority
  input :dbg_data, width: 128
  input :testmux_sel
  input :hold
  input :rst_tri_en
  input :cclk
  input :crst_l
  input :clk
  input :rst_l
  input :tx_en_local_m1
  input :arst_l

  wire :int_req_type, width: 4
  wire :int_requestors, width: 7
  wire :sel_j_adbus, width: 4
  wire :unused_jid, width: 4
  wire :sct0rdq_trans_count, width: 4
  wire :sct1rdq_trans_count, width: 4
  wire :sct2rdq_trans_count, width: 4
  wire :sct3rdq_trans_count, width: 4
  wire :sct0rdq_jid, width: 6
  wire :sct1rdq_jid, width: 6
  wire :sct2rdq_jid, width: 6
  wire :sct3rdq_jid, width: 6
  wire :sct0rdq_data, width: 128
  wire :sct1rdq_data, width: 128
  wire :sct2rdq_data, width: 128
  wire :sct3rdq_data, width: 128
  wire :sel_queue, width: 3
  wire :inj_err_j_ad, width: 4
  wire :nack_error_id, width: 4
  wire :ignored, width: 2
  wire :sct0rdq_data1_4
  wire :sct0rdq_install_state
  wire :sct0rdq_unmapped_error
  wire :sct0rdq_ue_err
  wire :sct0rdq_dec_count
  wire :sct0rdq_dequeue
  wire :sct1rdq_data1_4
  wire :sct1rdq_install_state
  wire :sct1rdq_unmapped_error
  wire :sct1rdq_ue_err
  wire :sct1rdq_dec_count
  wire :sct1rdq_dequeue
  wire :sct2rdq_data1_4
  wire :sct2rdq_install_state
  wire :sct2rdq_unmapped_error
  wire :sct2rdq_ue_err
  wire :sct2rdq_dec_count
  wire :sct2rdq_dequeue
  wire :sct3rdq_data1_4
  wire :sct3rdq_install_state
  wire :sct3rdq_unmapped_error
  wire :sct3rdq_ue_err
  wire :sct3rdq_dec_count
  wire :sct3rdq_dequeue
  wire :alloc
  wire :int_req
  wire :have_trans_waiting
  wire :int_granted
  wire :parked_on_us
  wire :ok_send_address_pkt
  wire :ok_send_data_pkt_to_4
  wire :ok_send_data_pkt_to_5
  wire :multiple_in_progress
  wire :multiple_ok
  wire :stream_break_point
  wire :grant
  wire :jbus_out_addr_cycle
  wire :jbus_out_data_cycle
  wire :jid_to_yid_trans_yid1, width: 10
  wire :jid_to_yid_trans_jid0, width: 4
  wire :jbus_arb_int_requestor_piorqq
  wire :pktout_asm_unused_jid, width: 6
  wire :pktout_asm_thread_id, width: 5
  wire :j_pack_out_gen_send_dok_off
  wire :j_pack_out_gen_send_dok_on
  wire :j_pack_out_gen_dok_fatal_req_sctag, width: 4

  instance :sct0_out_queues, JbiSctOutQueues
  port [:sct0_out_queues, :sctrdq_trans_count] => :sct0rdq_trans_count
  port [:sct0_out_queues, :sctrdq_data1_4] => :sct0rdq_data1_4
  port [:sct0_out_queues, :sctrdq_install_state] => :sct0rdq_install_state
  port [:sct0_out_queues, :sctrdq_unmapped_error] => :sct0rdq_unmapped_error
  port [:sct0_out_queues, :sctrdq_jid] => :sct0rdq_jid
  port [:sct0_out_queues, :sctrdq_data] => :sct0rdq_data
  port [:sct0_out_queues, :sctrdq_ue_err] => :sct0rdq_ue_err
  port [:sct0_out_queues, :mout_scb_jbus_wr_ack] => :mout_scb0_jbus_wr_ack
  port :scbuf0_jbi_data => [:sct0_out_queues, :scbuf_jbi_data]
  port :scbuf0_jbi_ctag_vld => [:sct0_out_queues, :scbuf_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err => [:sct0_out_queues, :scbuf_jbi_ue_err]
  port :sct0rdq_dec_count => [:sct0_out_queues, :sctrdq_dec_count]
  port :sct0rdq_dequeue => [:sct0_out_queues, :sctrdq_dequeue]
  port :testmux_sel => [:sct0_out_queues, :testmux_sel]
  port :hold => [:sct0_out_queues, :hold]
  port :rst_tri_en => [:sct0_out_queues, :rst_tri_en]
  port :cclk => [:sct0_out_queues, :cclk]
  port :crst_l => [:sct0_out_queues, :crst_l]
  port :clk => [:sct0_out_queues, :clk]
  port :rst_l => [:sct0_out_queues, :rst_l]
  port :tx_en_local_m1 => [:sct0_out_queues, :tx_en_local_m1]
  port :arst_l => [:sct0_out_queues, :arst_l]

  instance :sct1_out_queues, JbiSctOutQueues
  port [:sct1_out_queues, :sctrdq_trans_count] => :sct1rdq_trans_count
  port [:sct1_out_queues, :sctrdq_data1_4] => :sct1rdq_data1_4
  port [:sct1_out_queues, :sctrdq_install_state] => :sct1rdq_install_state
  port [:sct1_out_queues, :sctrdq_unmapped_error] => :sct1rdq_unmapped_error
  port [:sct1_out_queues, :sctrdq_jid] => :sct1rdq_jid
  port [:sct1_out_queues, :sctrdq_data] => :sct1rdq_data
  port [:sct1_out_queues, :sctrdq_ue_err] => :sct1rdq_ue_err
  port [:sct1_out_queues, :mout_scb_jbus_wr_ack] => :mout_scb1_jbus_wr_ack
  port :scbuf1_jbi_data => [:sct1_out_queues, :scbuf_jbi_data]
  port :scbuf1_jbi_ctag_vld => [:sct1_out_queues, :scbuf_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err => [:sct1_out_queues, :scbuf_jbi_ue_err]
  port :sct1rdq_dec_count => [:sct1_out_queues, :sctrdq_dec_count]
  port :sct1rdq_dequeue => [:sct1_out_queues, :sctrdq_dequeue]
  port :testmux_sel => [:sct1_out_queues, :testmux_sel]
  port :hold => [:sct1_out_queues, :hold]
  port :rst_tri_en => [:sct1_out_queues, :rst_tri_en]
  port :cclk => [:sct1_out_queues, :cclk]
  port :crst_l => [:sct1_out_queues, :crst_l]
  port :clk => [:sct1_out_queues, :clk]
  port :rst_l => [:sct1_out_queues, :rst_l]
  port :tx_en_local_m1 => [:sct1_out_queues, :tx_en_local_m1]
  port :arst_l => [:sct1_out_queues, :arst_l]

  instance :sct2_out_queues, JbiSctOutQueues
  port [:sct2_out_queues, :sctrdq_trans_count] => :sct2rdq_trans_count
  port [:sct2_out_queues, :sctrdq_data1_4] => :sct2rdq_data1_4
  port [:sct2_out_queues, :sctrdq_install_state] => :sct2rdq_install_state
  port [:sct2_out_queues, :sctrdq_unmapped_error] => :sct2rdq_unmapped_error
  port [:sct2_out_queues, :sctrdq_jid] => :sct2rdq_jid
  port [:sct2_out_queues, :sctrdq_data] => :sct2rdq_data
  port [:sct2_out_queues, :sctrdq_ue_err] => :sct2rdq_ue_err
  port [:sct2_out_queues, :mout_scb_jbus_wr_ack] => :mout_scb2_jbus_wr_ack
  port :scbuf2_jbi_data => [:sct2_out_queues, :scbuf_jbi_data]
  port :scbuf2_jbi_ctag_vld => [:sct2_out_queues, :scbuf_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err => [:sct2_out_queues, :scbuf_jbi_ue_err]
  port :sct2rdq_dec_count => [:sct2_out_queues, :sctrdq_dec_count]
  port :sct2rdq_dequeue => [:sct2_out_queues, :sctrdq_dequeue]
  port :testmux_sel => [:sct2_out_queues, :testmux_sel]
  port :hold => [:sct2_out_queues, :hold]
  port :rst_tri_en => [:sct2_out_queues, :rst_tri_en]
  port :cclk => [:sct2_out_queues, :cclk]
  port :crst_l => [:sct2_out_queues, :crst_l]
  port :clk => [:sct2_out_queues, :clk]
  port :rst_l => [:sct2_out_queues, :rst_l]
  port :tx_en_local_m1 => [:sct2_out_queues, :tx_en_local_m1]
  port :arst_l => [:sct2_out_queues, :arst_l]

  instance :sct3_out_queues, JbiSctOutQueues
  port [:sct3_out_queues, :sctrdq_trans_count] => :sct3rdq_trans_count
  port [:sct3_out_queues, :sctrdq_data1_4] => :sct3rdq_data1_4
  port [:sct3_out_queues, :sctrdq_install_state] => :sct3rdq_install_state
  port [:sct3_out_queues, :sctrdq_unmapped_error] => :sct3rdq_unmapped_error
  port [:sct3_out_queues, :sctrdq_jid] => :sct3rdq_jid
  port [:sct3_out_queues, :sctrdq_data] => :sct3rdq_data
  port [:sct3_out_queues, :sctrdq_ue_err] => :sct3rdq_ue_err
  port [:sct3_out_queues, :mout_scb_jbus_wr_ack] => :mout_scb3_jbus_wr_ack
  port :scbuf3_jbi_data => [:sct3_out_queues, :scbuf_jbi_data]
  port :scbuf3_jbi_ctag_vld => [:sct3_out_queues, :scbuf_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err => [:sct3_out_queues, :scbuf_jbi_ue_err]
  port :sct3rdq_dec_count => [:sct3_out_queues, :sctrdq_dec_count]
  port :sct3rdq_dequeue => [:sct3_out_queues, :sctrdq_dequeue]
  port :testmux_sel => [:sct3_out_queues, :testmux_sel]
  port :hold => [:sct3_out_queues, :hold]
  port :rst_tri_en => [:sct3_out_queues, :rst_tri_en]
  port :cclk => [:sct3_out_queues, :cclk]
  port :crst_l => [:sct3_out_queues, :crst_l]
  port :clk => [:sct3_out_queues, :clk]
  port :rst_l => [:sct3_out_queues, :rst_l]
  port :tx_en_local_m1 => [:sct3_out_queues, :tx_en_local_m1]
  port :arst_l => [:sct3_out_queues, :arst_l]

  instance :jid_to_yid, JbiJidToYid
  port [:jid_to_yid, :trans_yid0] => :mout_trans_yid
  port [:jid_to_yid, :trans_valid0] => :mout_trans_valid
  port [:jid_to_yid, :trans_yid1] => :jid_to_yid_trans_yid1
  port [:jid_to_yid, :alloc_jid] => :unused_jid
  port :jid_to_yid_trans_jid0 => [:jid_to_yid, :trans_jid0]
  port :nack_error_id => [:jid_to_yid, :trans_jid1]
  port :alloc => [:jid_to_yid, :alloc]
  port :ncio_yid => [:jid_to_yid, :alloc_yid]
  port :min_free => [:jid_to_yid, :free0]
  port :min_free_jid => [:jid_to_yid, :free_jid0]
  port :ncio_mout_nack_pop => [:jid_to_yid, :free1]
  port :nack_error_id => [:jid_to_yid, :free_jid1]
  port :clk => [:jid_to_yid, :clk]
  port :rst_l => [:jid_to_yid, :rst_l]

  instance :int_arb, JbiIntArb
  port [:int_arb, :sct0rdq_dec_count] => :sct0rdq_dec_count
  port [:int_arb, :sct1rdq_dec_count] => :sct1rdq_dec_count
  port [:int_arb, :sct2rdq_dec_count] => :sct2rdq_dec_count
  port [:int_arb, :sct3rdq_dec_count] => :sct3rdq_dec_count
  port [:int_arb, :piorqq_req_adv] => :mout_pio_req_adv
  port [:int_arb, :int_req] => :int_req
  port [:int_arb, :have_trans_waiting] => :have_trans_waiting
  port [:int_arb, :int_requestors] => :int_requestors
  port [:int_arb, :int_req_type] => :int_req_type
  port [:int_arb, :jbi_log_arb_myreq] => :jbi_log_arb_myreq
  port [:int_arb, :jbi_log_arb_reqtype] => :jbi_log_arb_reqtype
  port :sct0rdq_data1_4 => [:int_arb, :sct0rdq_data1_4]
  port :sct0rdq_trans_count => [:int_arb, :sct0rdq_trans_count]
  port :sct0rdq_ue_err => [:int_arb, :sct0rdq_ue_err]
  port :sct0rdq_unmapped_error => [:int_arb, :sct0rdq_unmapped_error]
  port :sct1rdq_data1_4 => [:int_arb, :sct1rdq_data1_4]
  port :sct1rdq_trans_count => [:int_arb, :sct1rdq_trans_count]
  port :sct1rdq_ue_err => [:int_arb, :sct1rdq_ue_err]
  port :sct1rdq_unmapped_error => [:int_arb, :sct1rdq_unmapped_error]
  port :sct2rdq_data1_4 => [:int_arb, :sct2rdq_data1_4]
  port :sct2rdq_trans_count => [:int_arb, :sct2rdq_trans_count]
  port :sct2rdq_ue_err => [:int_arb, :sct2rdq_ue_err]
  port :sct2rdq_unmapped_error => [:int_arb, :sct2rdq_unmapped_error]
  port :sct3rdq_data1_4 => [:int_arb, :sct3rdq_data1_4]
  port :sct3rdq_trans_count => [:int_arb, :sct3rdq_trans_count]
  port :sct3rdq_ue_err => [:int_arb, :sct3rdq_ue_err]
  port :sct3rdq_unmapped_error => [:int_arb, :sct3rdq_unmapped_error]
  port :ncio_pio_req => [:int_arb, :piorqq_req]
  port :ncio_pio_req_rw => [:int_arb, :piorqq_req_rw]
  port :ncio_pio_req_dest => [:int_arb, :piorqq_req_dest]
  port :ncio_mondo_req => [:int_arb, :pioackq_req]
  port :ncio_mondo_ack => [:int_arb, :pioackq_ack_nack]
  port :dbg_req_transparent => [:int_arb, :dbg_req_transparent]
  port :dbg_req_arbitrate => [:int_arb, :dbg_req_arbitrate]
  port :dbg_req_priority => [:int_arb, :dbg_req_priority]
  port :int_granted => [:int_arb, :int_granted]
  port :parked_on_us => [:int_arb, :parked_on_us]
  port :ok_send_address_pkt => [:int_arb, :ok_send_address_pkt]
  port :ok_send_data_pkt_to_4 => [:int_arb, :ok_send_data_pkt_to_4]
  port :ok_send_data_pkt_to_5 => [:int_arb, :ok_send_data_pkt_to_5]
  port :csr_jbi_debug_arb_aggr_arb => [:int_arb, :csr_jbi_debug_arb_aggr_arb]
  port :clk => [:int_arb, :clk]
  port :rst_l => [:int_arb, :rst_l]

  instance :jbus_arb, JbiJbusArb
  port [:jbus_arb, :multiple_ok] => :multiple_ok
  port [:jbus_arb, :parked_on_us] => :parked_on_us
  port [:jbus_arb, :jbi_io_j_req0_out_l] => :jbi_io_j_req0_out_l
  port [:jbus_arb, :jbi_io_j_req0_out_en] => :jbi_io_j_req0_out_en
  port [:jbus_arb, :grant] => :grant
  port [:jbus_arb, :mout_csr_err_arb_to] => :mout_csr_err_arb_to
  port [:jbus_arb, :jbi_log_arb_jreq] => :jbi_log_arb_jreq
  port [:jbus_arb, :mout_min_jbus_owner] => :mout_min_jbus_owner
  port [:jbus_arb, :jbi_io_j_adtype_en] => :jbi_io_j_adtype_en
  port [:jbus_arb, :jbi_io_j_ad_en] => :jbi_io_j_ad_en
  port [:jbus_arb, :jbi_io_j_adp_en] => :jbi_io_j_adp_en
  port [:jbus_arb, :mout_dsbl_sampling] => :mout_dsbl_sampling
  port :csr_jbi_config_arb_mode => [:jbus_arb, :csr_jbi_config_arb_mode]
  port :int_req => [:jbus_arb, :int_req]
  port :multiple_in_progress => [:jbus_arb, :multiple_in_progress]
  port :io_jbi_j_req4_in_l => [:jbus_arb, :io_jbi_j_req4_in_l]
  port :io_jbi_j_req5_in_l => [:jbus_arb, :io_jbi_j_req5_in_l]
  port :stream_break_point => [:jbus_arb, :stream_break_point]
  port :csr_jbi_arb_timeout_timeval => [:jbus_arb, :csr_jbi_arb_timeout_timeval]
  port :have_trans_waiting => [:jbus_arb, :have_trans_waiting]
  port :ncio_pio_req => [:jbus_arb, :piorqq_req]
  port :jbus_arb_int_requestor_piorqq => [:jbus_arb, :int_requestor_piorqq]
  port :clk => [:jbus_arb, :clk]
  port :rst_l => [:jbus_arb, :rst_l]

  instance :pktout_ctlr, JbiPktoutCtlr
  port [:pktout_ctlr, :multiple_in_progress] => :multiple_in_progress
  port [:pktout_ctlr, :stream_break_point] => :stream_break_point
  port [:pktout_ctlr, :int_granted] => :int_granted
  port [:pktout_ctlr, :sct0rdq_dequeue] => :sct0rdq_dequeue
  port [:pktout_ctlr, :sct1rdq_dequeue] => :sct1rdq_dequeue
  port [:pktout_ctlr, :sct2rdq_dequeue] => :sct2rdq_dequeue
  port [:pktout_ctlr, :sct3rdq_dequeue] => :sct3rdq_dequeue
  port [:pktout_ctlr, :piorqq_dequeue] => :mout_pio_pop
  port [:pktout_ctlr, :pioackq_dequeue] => :mout_mondo_pop
  port [:pktout_ctlr, :dbg_dequeue] => :mout_dbg_pop
  port [:pktout_ctlr, :mout_scb0_jbus_rd_ack] => :mout_scb0_jbus_rd_ack
  port [:pktout_ctlr, :mout_scb1_jbus_rd_ack] => :mout_scb1_jbus_rd_ack
  port [:pktout_ctlr, :mout_scb2_jbus_rd_ack] => :mout_scb2_jbus_rd_ack
  port [:pktout_ctlr, :mout_scb3_jbus_rd_ack] => :mout_scb3_jbus_rd_ack
  port [:pktout_ctlr, :jbus_out_addr_cycle] => :jbus_out_addr_cycle
  port [:pktout_ctlr, :jbus_out_data_cycle] => :jbus_out_data_cycle
  port [:pktout_ctlr, :alloc] => :alloc
  port [:pktout_ctlr, :sel_j_adbus] => :sel_j_adbus
  port [:pktout_ctlr, :sel_queue] => :sel_queue
  port :grant => [:pktout_ctlr, :grant]
  port :multiple_ok => [:pktout_ctlr, :multiple_ok]
  port :int_req_type => [:pktout_ctlr, :int_req_type]
  port :int_requestors => [:pktout_ctlr, :int_requestors]
  port :ok_send_address_pkt => [:pktout_ctlr, :ok_send_address_pkt]
  port :ok_send_data_pkt_to_4 => [:pktout_ctlr, :ok_send_data_pkt_to_4]
  port :ok_send_data_pkt_to_5 => [:pktout_ctlr, :ok_send_data_pkt_to_5]
  port :clk => [:pktout_ctlr, :clk]
  port :rst_l => [:pktout_ctlr, :rst_l]

  instance :pktout_asm, JbiPktoutAsm
  port [:pktout_asm, :jbi_io_j_adtype] => :jbi_io_j_adtype
  port [:pktout_asm, :jbi_io_j_ad] => :jbi_io_j_ad
  port [:pktout_asm, :jbi_io_j_adp] => :jbi_io_j_adp
  port :sel_j_adbus => [:pktout_asm, :sel_j_adbus]
  port :sel_queue => [:pktout_asm, :sel_queue]
  port :sct0rdq_install_state => [:pktout_asm, :sct0rdq_install_state]
  port :sct0rdq_unmapped_error => [:pktout_asm, :sct0rdq_unmapped_error]
  port :sct0rdq_jid => [:pktout_asm, :sct0rdq_jid]
  port :sct0rdq_data => [:pktout_asm, :sct0rdq_data]
  port :sct0rdq_ue_err => [:pktout_asm, :sct0rdq_ue_err]
  port :sct1rdq_install_state => [:pktout_asm, :sct1rdq_install_state]
  port :sct1rdq_unmapped_error => [:pktout_asm, :sct1rdq_unmapped_error]
  port :sct1rdq_jid => [:pktout_asm, :sct1rdq_jid]
  port :sct1rdq_data => [:pktout_asm, :sct1rdq_data]
  port :sct1rdq_ue_err => [:pktout_asm, :sct1rdq_ue_err]
  port :sct2rdq_install_state => [:pktout_asm, :sct2rdq_install_state]
  port :sct2rdq_unmapped_error => [:pktout_asm, :sct2rdq_unmapped_error]
  port :sct2rdq_jid => [:pktout_asm, :sct2rdq_jid]
  port :sct2rdq_data => [:pktout_asm, :sct2rdq_data]
  port :sct2rdq_ue_err => [:pktout_asm, :sct2rdq_ue_err]
  port :sct3rdq_install_state => [:pktout_asm, :sct3rdq_install_state]
  port :sct3rdq_unmapped_error => [:pktout_asm, :sct3rdq_unmapped_error]
  port :sct3rdq_jid => [:pktout_asm, :sct3rdq_jid]
  port :sct3rdq_data => [:pktout_asm, :sct3rdq_data]
  port :sct3rdq_ue_err => [:pktout_asm, :sct3rdq_ue_err]
  port :ncio_pio_ue => [:pktout_asm, :ncio_pio_ue]
  port :ncio_pio_be => [:pktout_asm, :ncio_pio_be]
  port :ncio_pio_ad => [:pktout_asm, :ncio_pio_ad]
  port :ncio_mondo_agnt_id => [:pktout_asm, :ncio_mondo_agnt_id]
  port :ncio_mondo_cpu_id => [:pktout_asm, :ncio_mondo_cpu_id]
  port :dbg_data => [:pktout_asm, :dbg_data]
  port :pktout_asm_unused_jid => [:pktout_asm, :unused_jid]
  port :inj_err_j_ad => [:pktout_asm, :inj_err_j_ad]
  port :csr_jbi_debug_info_enb => [:pktout_asm, :csr_jbi_debug_info_enb]
  port :pktout_asm_thread_id => [:pktout_asm, :thread_id]
  port :sct0rdq_trans_count => [:pktout_asm, :sct0rdq_trans_count]
  port :sct1rdq_trans_count => [:pktout_asm, :sct1rdq_trans_count]
  port :sct2rdq_trans_count => [:pktout_asm, :sct2rdq_trans_count]
  port :sct3rdq_trans_count => [:pktout_asm, :sct3rdq_trans_count]
  port :ncio_prqq_level => [:pktout_asm, :ncio_prqq_level]
  port :ncio_makq_level => [:pktout_asm, :ncio_makq_level]
  port :clk => [:pktout_asm, :clk]

  instance :aok_dok_tracking, JbiAokDokTracking
  port [:aok_dok_tracking, :ok_send_data_pkt_to_4] => :ok_send_data_pkt_to_4
  port [:aok_dok_tracking, :ok_send_data_pkt_to_5] => :ok_send_data_pkt_to_5
  port [:aok_dok_tracking, :ok_send_address_pkt] => :ok_send_address_pkt
  port [:aok_dok_tracking, :jbi_log_arb_aok] => :jbi_log_arb_aok
  port [:aok_dok_tracking, :jbi_log_arb_dok] => :jbi_log_arb_dok
  port [:aok_dok_tracking, :mout_csr_err_fatal] => :mout_csr_err_fatal
  port [:aok_dok_tracking, :mout_perf_aok_off] => :mout_perf_aok_off
  port [:aok_dok_tracking, :mout_perf_dok_off] => :mout_perf_dok_off
  port :jbi_io_j_pack0 => [:aok_dok_tracking, :j_pack0_m1]
  port :jbi_io_j_pack1 => [:aok_dok_tracking, :j_pack1_m1]
  port :io_jbi_j_pack4 => [:aok_dok_tracking, :j_pack4_p1]
  port :io_jbi_j_pack5 => [:aok_dok_tracking, :j_pack5_p1]
  port :clk => [:aok_dok_tracking, :clk]
  port :rst_l => [:aok_dok_tracking, :rst_l]

  instance :j_pack_out_gen, JbiJPackOutGen
  port [:j_pack_out_gen, :jbi_io_j_pack0] => :jbi_io_j_pack0
  port [:j_pack_out_gen, :jbi_io_j_pack0_en] => :jbi_io_j_pack0_en
  port [:j_pack_out_gen, :jbi_io_j_pack1] => :jbi_io_j_pack1
  port [:j_pack_out_gen, :jbi_io_j_pack1_en] => :jbi_io_j_pack1_en
  port :min_snp_launch => [:j_pack_out_gen, :min_snp_launch]
  port :min_aok_off => [:j_pack_out_gen, :send_aok_off]
  port :min_aok_on => [:j_pack_out_gen, :send_aok_on]
  port :j_pack_out_gen_send_dok_off => [:j_pack_out_gen, :send_dok_off]
  port :j_pack_out_gen_send_dok_on => [:j_pack_out_gen, :send_dok_on]
  port :csr_dok_on => [:j_pack_out_gen, :dok_fatal_req_csr]
  port :j_pack_out_gen_dok_fatal_req_sctag => [:j_pack_out_gen, :dok_fatal_req_sctag]
  port :csr_jbi_error_config_fe_enb => [:j_pack_out_gen, :csr_jbi_error_config_fe_enb]
  port :clk => [:j_pack_out_gen, :clk]
  port :rst_l => [:j_pack_out_gen, :rst_l]
  port :cclk => [:j_pack_out_gen, :cclk]
  port :crst_l => [:j_pack_out_gen, :crst_l]
  port :tx_en_local_m1 => [:j_pack_out_gen, :tx_en_local_m1]

  instance :mout_csr, JbiMoutCsr
  port [:mout_csr, :mout_port_4_present] => :mout_port_4_present
  port [:mout_csr, :mout_port_5_present] => :mout_port_5_present
  port [:mout_csr, :mout_csr_err_read_to] => :mout_csr_err_read_to
  port [:mout_csr, :mout_nack] => :mout_nack
  port [:mout_csr, :nack_error_id] => :nack_error_id
  port [:mout_csr, :mout_csr_err_cpar] => :mout_csr_err_cpar
  port [:mout_csr, :mout_csr_jbi_log_par_jpar] => :mout_csr_jbi_log_par_jpar
  port [:mout_csr, :mout_csr_jbi_log_par_jpack0] => :mout_csr_jbi_log_par_jpack0
  port [:mout_csr, :mout_csr_jbi_log_par_jpack1] => :mout_csr_jbi_log_par_jpack1
  port [:mout_csr, :mout_csr_jbi_log_par_jpack4] => :mout_csr_jbi_log_par_jpack4
  port [:mout_csr, :mout_csr_jbi_log_par_jpack5] => :mout_csr_jbi_log_par_jpack5
  port [:mout_csr, :mout_csr_jbi_log_par_jreq] => :mout_csr_jbi_log_par_jreq
  port [:mout_csr, :inj_err_j_ad] => :inj_err_j_ad
  port [:mout_csr, :mout_min_inject_err_done] => :mout_min_inject_err_done
  port [:mout_csr, :mout_csr_inject_output_done] => :mout_csr_inject_output_done
  port :alloc => [:mout_csr, :alloc]
  port :unused_jid => [:mout_csr, :unused_jid]
  port :min_free => [:mout_csr, :min_free]
  port :min_free_jid => [:mout_csr, :min_free_jid]
  port :csr_jbi_trans_timeout_timeval => [:mout_csr, :trans_timeout_timeval]
  port :ncio_mout_nack_pop => [:mout_csr, :ncio_mout_nack_pop]
  port :csr_jbi_log_enb_read_to => [:mout_csr, :csr_jbi_log_enb_read_to]
  port :io_jbi_j_par => [:mout_csr, :j_par]
  port :io_jbi_j_req4_in_l => [:mout_csr, :j_req4_in_l_p1]
  port :io_jbi_j_req5_in_l => [:mout_csr, :j_req5_in_l_p1]
  port :jbi_io_j_req0_out_l => [:mout_csr, :j_req0_out_l_m1]
  port :jbi_io_j_pack0 => [:mout_csr, :j_pack0_m1]
  port :jbi_io_j_pack1 => [:mout_csr, :j_pack1_m1]
  port :io_jbi_j_pack4 => [:mout_csr, :j_pack4_p1]
  port :io_jbi_j_pack5 => [:mout_csr, :j_pack5_p1]
  port :min_mout_inject_err => [:mout_csr, :min_mout_inject_err]
  port :csr_jbi_err_inject_xormask => [:mout_csr, :jbi_err_inject_xormask]
  port :csr_jbi_err_inject_errtype => [:mout_csr, :jbi_err_inject_errtype]
  port :jbus_out_addr_cycle => [:mout_csr, :jbus_out_addr_cycle]
  port :jbus_out_data_cycle => [:mout_csr, :jbus_out_data_cycle]
  port :clk => [:mout_csr, :clk]
  port :rst_l => [:mout_csr, :rst_l]

  behavior do
    mout_nack_buf_id <= jid_to_yid_trans_yid1[1..0]
    mout_nack_thr_id <= jid_to_yid_trans_yid1[7..2]
    ignored <= jid_to_yid_trans_yid1[9..8]
    jid_to_yid_trans_jid0 <= min_trans_jid[3..0]
    jbus_arb_int_requestor_piorqq <= int_requestors[1]
    pktout_asm_unused_jid <= cat(lit(0, width: 2), unused_jid)
    pktout_asm_thread_id <= ncio_yid[6..2]
    j_pack_out_gen_send_dok_off <= lit(0, width: 1)
    j_pack_out_gen_send_dok_on <= lit(0, width: 1)
    j_pack_out_gen_dok_fatal_req_sctag <= cat(
      sctag0_jbi_por_req_buf, sctag1_jbi_por_req_buf, sctag2_jbi_por_req_buf, sctag3_jbi_por_req_buf
    )
  end
end

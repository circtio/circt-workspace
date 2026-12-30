# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_issue.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_issue.v:38 (fixed configuration)
class JbiMinRqIssue < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_issue"
  end

  output :issue_rhq_pop
  output :issue_rdq_pop
  output :rhq_rdata_rw
  output :issue_biq_data_pop
  output :issue_biq_hdr_pop
  output :jbi_sctag_req_vld
  output :jbi_sctag_req, width: 32
  output :jbi_scbuf_ecc, width: 7
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_rx_en
  input :csr_jbi_config2_max_wris, width: 2
  input :rhq_drdy
  input :rhq_rdata, width: 64
  input :rdq_rdata, width: 156
  input :biq_drdy
  input :biq_rdata_data, width: 64
  input :biq_rdata_ecc, width: 14
  input :sctag_jbi_iq_dequeue
  input :sctag_jbi_wib_dequeue

  wire :pop_sm, width: 8
  wire :driving_bsc
  wire :priority_bsc
  wire :pop_data_cnt, width: 4
  wire :ib_cnt, width: 2
  wire :wib_cnt, width: 3
  wire :pop_ib
  wire :incr_wib_cnt
  wire :next_pop_sm, width: 8
  wire :next_driving_bsc
  wire :next_priority_bsc
  wire :next_pop_data_cnt, width: 4
  wire :next_iq_cnt, width: 2
  wire :next_wib_cnt, width: 3
  wire :next_pop_ib
  wire :next_incr_wib_cnt
  wire :pop_data_cnt_en
  wire :driving_bsc_en
  wire :sctag_jbi_iq_dequeue_ff
  wire :sctag_jbi_wib_dequeue_ff
  wire :next_jbi_sctag_req_vld
  wire :next_jbi_sctag_req, width: 32
  wire :next_jbi_scbuf_ecc, width: 7
  wire :bsc_drdy_ok
  wire :rhq_drdy_ok
  wire :driving_data
  wire :stall_ib
  wire :stall_wib
  wire :issue_txn
  wire :biq_data, width: 32
  wire :biq_ecc, width: 7
  wire :pop_data_sel, width: 4
  wire :rq_wr_data, width: 32
  wire :rq_ecc, width: 7
  wire :rq_hdr, width: 32
  wire :rq_data, width: 32
  wire :biq_rdata_rw
  wire :rhq_rdata_req, width: 3
  wire :rhq_rdata_tag, width: 12
  wire :next_jbi_sctag_req_req, width: 3
  wire :jbi_sctag_req_vld_dup
  wire :csr_jbi_config2_max_wris_ff, width: 2
  wire :c_csr_jbi_config2_max_wris, width: 2
  wire :u_mux4ds_rq_wr_data_in0, width: 32
  wire :u_mux4ds_rq_wr_data_in1, width: 32
  wire :u_mux4ds_rq_wr_data_in2, width: 32
  wire :u_mux4ds_rq_wr_data_in3, width: 32
  wire :u_mux4ds_rq_wr_data_sel0
  wire :u_mux4ds_rq_wr_data_sel1
  wire :u_mux4ds_rq_wr_data_sel2
  wire :u_mux4ds_rq_wr_data_sel3
  wire :u_mux4ds_rq_ecc_in0, width: 7
  wire :u_mux4ds_rq_ecc_in1, width: 7
  wire :u_mux4ds_rq_ecc_in2, width: 7
  wire :u_mux4ds_rq_ecc_in3, width: 7
  wire :u_mux4ds_rq_ecc_sel0
  wire :u_mux4ds_rq_ecc_sel1
  wire :u_mux4ds_rq_ecc_sel2
  wire :u_mux4ds_rq_ecc_sel3
  wire :u_dff_pop_sm_din, width: 7
  wire :u_dff_pop_sm_q, width: 7
  wire :u_dff_pop_sm0_din
  wire :u_dff_pop_sm0_q

  instance :u_mux4ds_rq_wr_data, Mux4ds340, SIZE: 32
  port [:u_mux4ds_rq_wr_data, :dout] => :rq_wr_data
  port :u_mux4ds_rq_wr_data_in0 => [:u_mux4ds_rq_wr_data, :in0]
  port :u_mux4ds_rq_wr_data_in1 => [:u_mux4ds_rq_wr_data, :in1]
  port :u_mux4ds_rq_wr_data_in2 => [:u_mux4ds_rq_wr_data, :in2]
  port :u_mux4ds_rq_wr_data_in3 => [:u_mux4ds_rq_wr_data, :in3]
  port :u_mux4ds_rq_wr_data_sel0 => [:u_mux4ds_rq_wr_data, :sel0]
  port :u_mux4ds_rq_wr_data_sel1 => [:u_mux4ds_rq_wr_data, :sel1]
  port :u_mux4ds_rq_wr_data_sel2 => [:u_mux4ds_rq_wr_data, :sel2]
  port :u_mux4ds_rq_wr_data_sel3 => [:u_mux4ds_rq_wr_data, :sel3]

  instance :u_mux4ds_rq_ecc, Mux4ds273, SIZE: 7
  port [:u_mux4ds_rq_ecc, :dout] => :rq_ecc
  port :u_mux4ds_rq_ecc_in0 => [:u_mux4ds_rq_ecc, :in0]
  port :u_mux4ds_rq_ecc_in1 => [:u_mux4ds_rq_ecc, :in1]
  port :u_mux4ds_rq_ecc_in2 => [:u_mux4ds_rq_ecc, :in2]
  port :u_mux4ds_rq_ecc_in3 => [:u_mux4ds_rq_ecc, :in3]
  port :u_mux4ds_rq_ecc_sel0 => [:u_mux4ds_rq_ecc, :sel0]
  port :u_mux4ds_rq_ecc_sel1 => [:u_mux4ds_rq_ecc, :sel1]
  port :u_mux4ds_rq_ecc_sel2 => [:u_mux4ds_rq_ecc, :sel2]
  port :u_mux4ds_rq_ecc_sel3 => [:u_mux4ds_rq_ecc, :sel3]

  instance :u_dffrl_csr_jbi_config2_max_wris_ff, DffrlNs236, SIZE: 2
  port :csr_jbi_config2_max_wris => [:u_dffrl_csr_jbi_config2_max_wris_ff, :din]
  port :clk => [:u_dffrl_csr_jbi_config2_max_wris_ff, :clk]
  port :rst_l => [:u_dffrl_csr_jbi_config2_max_wris_ff, :rst_l]
  port [:u_dffrl_csr_jbi_config2_max_wris_ff, :q] => :csr_jbi_config2_max_wris_ff

  instance :u_dffrle_c_csr_jbi_config2_max_wris, DffrleNs34, SIZE: 2
  port :csr_jbi_config2_max_wris_ff => [:u_dffrle_c_csr_jbi_config2_max_wris, :din]
  port :cpu_rst_l => [:u_dffrle_c_csr_jbi_config2_max_wris, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_csr_jbi_config2_max_wris, :en]
  port :cpu_clk => [:u_dffrle_c_csr_jbi_config2_max_wris, :clk]
  port [:u_dffrle_c_csr_jbi_config2_max_wris, :q] => :c_csr_jbi_config2_max_wris

  instance :u_dff_iq_cnt, DffNs24, SIZE: 2
  port :next_iq_cnt => [:u_dff_iq_cnt, :din]
  port :cpu_clk => [:u_dff_iq_cnt, :clk]
  port [:u_dff_iq_cnt, :q] => :ib_cnt

  instance :u_dff_sctag_jbi_iq_dequeue_ff, DffNs, SIZE: 1
  port :sctag_jbi_iq_dequeue => [:u_dff_sctag_jbi_iq_dequeue_ff, :din]
  port :cpu_clk => [:u_dff_sctag_jbi_iq_dequeue_ff, :clk]
  port [:u_dff_sctag_jbi_iq_dequeue_ff, :q] => :sctag_jbi_iq_dequeue_ff

  instance :u_dff_sctag_jbi_wib_dequeue_ff, DffNs, SIZE: 1
  port :sctag_jbi_wib_dequeue => [:u_dff_sctag_jbi_wib_dequeue_ff, :din]
  port :cpu_clk => [:u_dff_sctag_jbi_wib_dequeue_ff, :clk]
  port [:u_dff_sctag_jbi_wib_dequeue_ff, :q] => :sctag_jbi_wib_dequeue_ff

  instance :u_dff_jbi_sctag_req, DffNs47, SIZE: 32
  port :next_jbi_sctag_req => [:u_dff_jbi_sctag_req, :din]
  port :cpu_clk => [:u_dff_jbi_sctag_req, :clk]
  port [:u_dff_jbi_sctag_req, :q] => :jbi_sctag_req

  instance :u_dff_jbi_scbuf_ecc, DffNs201, SIZE: 7
  port :next_jbi_scbuf_ecc => [:u_dff_jbi_scbuf_ecc, :din]
  port :cpu_clk => [:u_dff_jbi_scbuf_ecc, :clk]
  port [:u_dff_jbi_scbuf_ecc, :q] => :jbi_scbuf_ecc

  instance :u_dff_pop_sm, DffrlNs187, SIZE: 7
  port :u_dff_pop_sm_din => [:u_dff_pop_sm, :din]
  port :cpu_clk => [:u_dff_pop_sm, :clk]
  port :cpu_rst_l => [:u_dff_pop_sm, :rst_l]
  port [:u_dff_pop_sm, :q] => :u_dff_pop_sm_q

  instance :u_dff_pop_sm0, DffslNs, SIZE: 1
  port :u_dff_pop_sm0_din => [:u_dff_pop_sm0, :din]
  port :cpu_clk => [:u_dff_pop_sm0, :clk]
  port :cpu_rst_l => [:u_dff_pop_sm0, :set_l]
  port [:u_dff_pop_sm0, :q] => :u_dff_pop_sm0_q

  instance :u_dffrl_priority_bsc, DffrlNs20, SIZE: 1
  port :next_priority_bsc => [:u_dffrl_priority_bsc, :din]
  port :cpu_clk => [:u_dffrl_priority_bsc, :clk]
  port :cpu_rst_l => [:u_dffrl_priority_bsc, :rst_l]
  port [:u_dffrl_priority_bsc, :q] => :priority_bsc

  instance :u_dffrl_pop_ib, DffrlNs20, SIZE: 1
  port :next_pop_ib => [:u_dffrl_pop_ib, :din]
  port :cpu_clk => [:u_dffrl_pop_ib, :clk]
  port :cpu_rst_l => [:u_dffrl_pop_ib, :rst_l]
  port [:u_dffrl_pop_ib, :q] => :pop_ib

  instance :u_dffrl_incr_wib_cnt, DffrlNs20, SIZE: 1
  port :next_incr_wib_cnt => [:u_dffrl_incr_wib_cnt, :din]
  port :cpu_clk => [:u_dffrl_incr_wib_cnt, :clk]
  port :cpu_rst_l => [:u_dffrl_incr_wib_cnt, :rst_l]
  port [:u_dffrl_incr_wib_cnt, :q] => :incr_wib_cnt

  instance :u_dffrl_jbi_sctag_req_vld, DffrlNs20, SIZE: 1
  port :next_jbi_sctag_req_vld => [:u_dffrl_jbi_sctag_req_vld, :din]
  port :cpu_clk => [:u_dffrl_jbi_sctag_req_vld, :clk]
  port :cpu_rst_l => [:u_dffrl_jbi_sctag_req_vld, :rst_l]
  port [:u_dffrl_jbi_sctag_req_vld, :q] => :jbi_sctag_req_vld

  instance :u_dffrl_jbi_sctag_req_vld_dup, DffrlNs20, SIZE: 1
  port :next_jbi_sctag_req_vld => [:u_dffrl_jbi_sctag_req_vld_dup, :din]
  port :cpu_clk => [:u_dffrl_jbi_sctag_req_vld_dup, :clk]
  port :cpu_rst_l => [:u_dffrl_jbi_sctag_req_vld_dup, :rst_l]
  port [:u_dffrl_jbi_sctag_req_vld_dup, :q] => :jbi_sctag_req_vld_dup

  instance :u_dffrl_wib_cnt, DffrlNs9, SIZE: 3
  port :next_wib_cnt => [:u_dffrl_wib_cnt, :din]
  port :cpu_clk => [:u_dffrl_wib_cnt, :clk]
  port :cpu_rst_l => [:u_dffrl_wib_cnt, :rst_l]
  port [:u_dffrl_wib_cnt, :q] => :wib_cnt

  instance :u_dffrle_pop_data_cnt, DffrleNs50, SIZE: 4
  port :next_pop_data_cnt => [:u_dffrle_pop_data_cnt, :din]
  port :cpu_rst_l => [:u_dffrle_pop_data_cnt, :rst_l]
  port :pop_data_cnt_en => [:u_dffrle_pop_data_cnt, :en]
  port :cpu_clk => [:u_dffrle_pop_data_cnt, :clk]
  port [:u_dffrle_pop_data_cnt, :q] => :pop_data_cnt

  instance :u_dffrle_driving_bsc, DffrleNs28, SIZE: 1
  port :next_driving_bsc => [:u_dffrle_driving_bsc, :din]
  port :cpu_rst_l => [:u_dffrle_driving_bsc, :rst_l]
  port :driving_bsc_en => [:u_dffrle_driving_bsc, :en]
  port :cpu_clk => [:u_dffrle_driving_bsc, :clk]
  port [:u_dffrle_driving_bsc, :q] => :driving_bsc

  behavior do
    _next_pop_sm_1 = mux(((driving_bsc & biq_rdata_rw) | ((~driving_bsc) & rhq_rdata_rw)), lit(64, width: 8), mux(((~driving_bsc) & rhq_rdata_req[1]), lit(16, width: 8), lit(8, width: 8)))
    next_pop_sm <= case_expr(pop_sm, {
      1 => mux(issue_txn, lit(2, width: 8), lit(1, width: 8)),
      2 => lit(4, width: 8),
      4 => _next_pop_sm_1,
      8 => mux(reduce_and(pop_data_cnt), lit(1, width: 8), lit(8, width: 8)),
      16 => lit(32, width: 8),
      32 => lit(1, width: 8),
      64 => lit(128, width: 8),
      128 => lit(1, width: 8)
    }, default: lit(0, width: 8), width: 8)
    driving_data <= ((u_dff_pop_sm_q[2] | u_dff_pop_sm_q[3]) | u_dff_pop_sm_q[4])
    pop_data_cnt_en <= (u_dff_pop_sm_q[1] | driving_data)
    next_pop_data_cnt <= mux(u_dff_pop_sm_q[1], mux(driving_bsc, lit(0, width: 4), cat(rhq_rdata[5..3], lit(0, width: 1))), (pop_data_cnt + lit(1, width: 4)).resize(4))
    issue_rhq_pop <= ((u_dff_pop_sm_q[0] & rhq_drdy_ok) & (~driving_bsc))
    issue_rdq_pop <= ((~driving_bsc) & (((pop_data_cnt[1..0] == lit(2, width: 2)) & u_dff_pop_sm_q[2]) | u_dff_pop_sm_q[3]))
    issue_biq_data_pop <= (((~pop_data_cnt[0]) & driving_data) & driving_bsc)
    issue_biq_hdr_pop <= ((u_dff_pop_sm_q[0] & bsc_drdy_ok) & driving_bsc)
    biq_rdata_rw <= biq_rdata_data[43]
    rhq_rdata_req <= rhq_rdata[58..56]
    rhq_rdata_tag <= rhq_rdata[55..44]
    rhq_rdata_rw <= rhq_rdata_tag[9]
    bsc_drdy_ok <= ((biq_drdy & (~stall_ib)) & (~(stall_wib & (~biq_rdata_rw))))
    rhq_drdy_ok <= ((rhq_drdy & (~stall_ib)) & (~(stall_wib & rhq_rdata_req[2])))
    issue_txn <= (bsc_drdy_ok | rhq_drdy_ok)
    driving_bsc_en <= next_pop_sm[1]
    next_driving_bsc <= (bsc_drdy_ok & (priority_bsc | (~rhq_drdy_ok)))
    next_priority_bsc <= mux(driving_bsc_en, (~next_driving_bsc), priority_bsc)
    next_pop_ib <= next_jbi_sctag_req_vld
    _next_iq_cnt_2 = ((cat(sctag_jbi_iq_dequeue_ff, pop_ib) == lit(0, width: 2)) | (cat(sctag_jbi_iq_dequeue_ff, pop_ib) == lit(3, width: 2)))
    _next_iq_cnt_3 = case_expr(cat(sctag_jbi_iq_dequeue_ff, pop_ib), {
      1 => (ib_cnt - lit(1, width: 2)),
      2 => (ib_cnt + lit(1, width: 2)).resize(2)
    }, default: lit(0, width: 2), width: 2)
    next_iq_cnt <= mux((~cpu_rst_l), lit(2, width: 2), mux(_next_iq_cnt_2, ib_cnt, _next_iq_cnt_3))
    stall_ib <= (ib_cnt == lit(0, width: 2))
    next_jbi_sctag_req_req <= next_jbi_sctag_req[26..24]
    next_incr_wib_cnt <= (jbi_sctag_req_vld_dup & next_jbi_sctag_req_req[2])
    _next_wib_cnt_4 = ((cat(incr_wib_cnt, sctag_jbi_wib_dequeue_ff) == lit(0, width: 2)) | (cat(incr_wib_cnt, sctag_jbi_wib_dequeue_ff) == lit(3, width: 2)))
    _next_wib_cnt_5 = case_expr(cat(incr_wib_cnt, sctag_jbi_wib_dequeue_ff), {
      1 => (wib_cnt - lit(1, width: 3)),
      2 => (wib_cnt + lit(1, width: 3)).resize(3)
    }, default: lit(0, width: 3), width: 3)
    next_wib_cnt <= mux(_next_wib_cnt_4, wib_cnt, _next_wib_cnt_5)
    stall_wib <= (wib_cnt > cat(lit(0, width: 1), c_csr_jbi_config2_max_wris))
    biq_data <= mux(((driving_data & pop_data_cnt[0]) | u_dff_pop_sm_q[1]), biq_rdata_data[31..0], biq_rdata_data[63..32])
    biq_ecc <= mux(((driving_data & pop_data_cnt[0]) | u_dff_pop_sm_q[1]), biq_rdata_ecc[6..0], biq_rdata_ecc[13..7])
    pop_data_sel <= case_expr(pop_data_cnt[1..0], {
      0 => lit(1, width: 4),
      1 => lit(2, width: 4),
      2 => lit(4, width: 4),
      3 => lit(8, width: 4)
    }, default: lit(0, width: 4), width: 4)
    rq_hdr <= mux(u_dff_pop_sm_q[1], rhq_rdata[31..0], rhq_rdata[63..32])
    rq_data <= mux(driving_data, rq_wr_data, rq_hdr)
    next_jbi_sctag_req <= mux(driving_bsc, biq_data, rq_data)
    next_jbi_scbuf_ecc <= mux(driving_bsc, biq_ecc, rq_ecc)
    next_jbi_sctag_req_vld <= next_pop_sm[1]
    u_mux4ds_rq_wr_data_in0 <= rdq_rdata[127..96]
    u_mux4ds_rq_wr_data_in1 <= rdq_rdata[95..64]
    u_mux4ds_rq_wr_data_in2 <= rdq_rdata[63..32]
    u_mux4ds_rq_wr_data_in3 <= rdq_rdata[31..0]
    u_mux4ds_rq_wr_data_sel0 <= pop_data_sel[0]
    u_mux4ds_rq_wr_data_sel1 <= pop_data_sel[1]
    u_mux4ds_rq_wr_data_sel2 <= pop_data_sel[2]
    u_mux4ds_rq_wr_data_sel3 <= pop_data_sel[3]
    u_mux4ds_rq_ecc_in0 <= rdq_rdata[155..149]
    u_mux4ds_rq_ecc_in1 <= rdq_rdata[148..142]
    u_mux4ds_rq_ecc_in2 <= rdq_rdata[141..135]
    u_mux4ds_rq_ecc_in3 <= rdq_rdata[134..128]
    u_mux4ds_rq_ecc_sel0 <= pop_data_sel[0]
    u_mux4ds_rq_ecc_sel1 <= pop_data_sel[1]
    u_mux4ds_rq_ecc_sel2 <= pop_data_sel[2]
    u_mux4ds_rq_ecc_sel3 <= pop_data_sel[3]
    u_dff_pop_sm_din <= next_pop_sm[7..1]
    u_dff_pop_sm0_din <= next_pop_sm[0]
    pop_sm <= cat(u_dff_pop_sm_q, u_dff_pop_sm0_q)
  end
end

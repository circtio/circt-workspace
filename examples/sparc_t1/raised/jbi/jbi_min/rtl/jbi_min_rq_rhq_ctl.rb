# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_rhq_ctl.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_rhq_ctl.v:36 (fixed configuration)
class JbiMinRqRhqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_rhq_ctl"
  end

  output :min_csr_err_l2_to
  output :min_csr_perf_blk_q, width: 4
  output :rhq_full
  output :rhq_drdy
  output :rhq_csn_wr
  output :rhq_csn_rd
  output :rhq_waddr, width: 4
  output :rhq_raddr, width: 4
  output :rhq_tag_raddr, width: 4
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_tx_en
  input :cpu_rx_en
  input :csr_jbi_l2_timeout_timeval, width: 32
  input :csr_jbi_config2_max_rd, width: 2
  input :csr_jbi_config2_max_wr, width: 4
  input :wdq_rhq_push
  input :issue_rhq_pop
  input :rhq_rdata_rw
  input :rhq_rdata_tag_byps
  input :mout_scb_jbus_rd_ack
  input :mout_scb_jbus_wr_ack

  wire :rhq_wptr, width: 5
  wire :rhq_rptr, width: 5
  wire :rd_pend_cnt, width: 3
  wire :wr_pend_cnt, width: 5
  wire :l2_timeout_cnt, width: 32
  wire :csr_perf_blk_q, width: 4
  wire :next_rhq_wptr, width: 5
  wire :next_rhq_rptr, width: 5
  wire :next_rd_pend_cnt, width: 3
  wire :next_wr_pend_cnt, width: 5
  wire :next_l2_timeout_cnt, width: 32
  wire :next_csr_perf_blk_q, width: 4
  wire :incr_csr_perf_blk_q
  wire :tx_csr_perf_blk_q, width: 4
  wire :c_rhq_wptr, width: 5
  wire :c_rhq_wptr_early, width: 5
  wire :tx_rhq_rptr, width: 5
  wire :j_rhq_rptr, width: 5
  wire :rhq_wptr_d1, width: 5
  wire :rhq_wptr_d2, width: 5
  wire :cpu_rx_en_d1
  wire :c_rhq_empty
  wire :j_rhq_empty
  wire :rhq_free, width: 5
  wire :c_mout_scb_jbus_rd_ack
  wire :incr_rd_pend_cnt
  wire :decr_rd_pend_cnt
  wire :rd_pend_full
  wire :incr_wr_pend_cnt
  wire :decr_wr_pend_cnt
  wire :wr_pend_full
  wire :mout_scb_jbus_rd_ack_ff
  wire :csr_jbi_config2_max_rd_ff, width: 2
  wire :c_csr_jbi_config2_max_rd, width: 2
  wire :csr_jbi_config2_max_wr_ff, width: 4
  wire :c_csr_jbi_config2_max_wr, width: 4
  wire :csr_jbi_l2_timeout_timeval_ff, width: 32
  wire :c_csr_jbi_l2_timeout_timeval, width: 32
  wire :csr_err_l2_to
  wire :tx_csr_err_l2_to
  wire :issue_rhq_pop_d1

  instance :u_dffrle_tx_rhq_rptr, DffrleNs30, SIZE: 5
  port :rhq_rptr => [:u_dffrle_tx_rhq_rptr, :din]
  port :cpu_rst_l => [:u_dffrle_tx_rhq_rptr, :rst_l]
  port :cpu_tx_en => [:u_dffrle_tx_rhq_rptr, :en]
  port :cpu_clk => [:u_dffrle_tx_rhq_rptr, :clk]
  port [:u_dffrle_tx_rhq_rptr, :q] => :tx_rhq_rptr

  instance :u_dffrl_j_rhq_rptr, DffrlNs188, SIZE: 5
  port :tx_rhq_rptr => [:u_dffrl_j_rhq_rptr, :din]
  port :clk => [:u_dffrl_j_rhq_rptr, :clk]
  port :rst_l => [:u_dffrl_j_rhq_rptr, :rst_l]
  port [:u_dffrl_j_rhq_rptr, :q] => :j_rhq_rptr

  instance :u_dffrle_tx_csr_perf_blk_q, DffrleNs50, SIZE: 4
  port :csr_perf_blk_q => [:u_dffrle_tx_csr_perf_blk_q, :din]
  port :cpu_rst_l => [:u_dffrle_tx_csr_perf_blk_q, :rst_l]
  port :cpu_tx_en => [:u_dffrle_tx_csr_perf_blk_q, :en]
  port :cpu_clk => [:u_dffrle_tx_csr_perf_blk_q, :clk]
  port [:u_dffrle_tx_csr_perf_blk_q, :q] => :tx_csr_perf_blk_q

  instance :u_dffrl_j_csr_perf_blk_q, DffrlNs, SIZE: 4
  port :tx_csr_perf_blk_q => [:u_dffrl_j_csr_perf_blk_q, :din]
  port :clk => [:u_dffrl_j_csr_perf_blk_q, :clk]
  port :rst_l => [:u_dffrl_j_csr_perf_blk_q, :rst_l]
  port [:u_dffrl_j_csr_perf_blk_q, :q] => :min_csr_perf_blk_q

  instance :u_dffrle_tx_csr_err_l2_to, DffrleNs28, SIZE: 1
  port :csr_err_l2_to => [:u_dffrle_tx_csr_err_l2_to, :din]
  port :cpu_rst_l => [:u_dffrle_tx_csr_err_l2_to, :rst_l]
  port :cpu_tx_en => [:u_dffrle_tx_csr_err_l2_to, :en]
  port :cpu_clk => [:u_dffrle_tx_csr_err_l2_to, :clk]
  port [:u_dffrle_tx_csr_err_l2_to, :q] => :tx_csr_err_l2_to

  instance :u_dffrl_min_csr_err_l2_to, DffrlNs20, SIZE: 1
  port :tx_csr_err_l2_to => [:u_dffrl_min_csr_err_l2_to, :din]
  port :clk => [:u_dffrl_min_csr_err_l2_to, :clk]
  port :rst_l => [:u_dffrl_min_csr_err_l2_to, :rst_l]
  port [:u_dffrl_min_csr_err_l2_to, :q] => :min_csr_err_l2_to

  instance :u_dffrle_c_rhq_wptr, DffrleNs30, SIZE: 5
  port :rhq_wptr_d2 => [:u_dffrle_c_rhq_wptr, :din]
  port :cpu_rst_l => [:u_dffrle_c_rhq_wptr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_rhq_wptr, :en]
  port :cpu_clk => [:u_dffrle_c_rhq_wptr, :clk]
  port [:u_dffrle_c_rhq_wptr, :q] => :c_rhq_wptr

  instance :u_dffrle_c_rhq_wptr_early, DffrleNs30, SIZE: 5
  port :rhq_wptr_d1 => [:u_dffrle_c_rhq_wptr_early, :din]
  port :cpu_rst_l => [:u_dffrle_c_rhq_wptr_early, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_rhq_wptr_early, :en]
  port :cpu_clk => [:u_dffrle_c_rhq_wptr_early, :clk]
  port [:u_dffrle_c_rhq_wptr_early, :q] => :c_rhq_wptr_early

  instance :u_dffrl_mout_scb_jbus_rd_ack_ff, DffrlNs20, SIZE: 1
  port :mout_scb_jbus_rd_ack => [:u_dffrl_mout_scb_jbus_rd_ack_ff, :din]
  port :clk => [:u_dffrl_mout_scb_jbus_rd_ack_ff, :clk]
  port :rst_l => [:u_dffrl_mout_scb_jbus_rd_ack_ff, :rst_l]
  port [:u_dffrl_mout_scb_jbus_rd_ack_ff, :q] => :mout_scb_jbus_rd_ack_ff

  instance :u_dffrle_c_mout_scb_jbus_rd_ack, DffrleNs28, SIZE: 1
  port :mout_scb_jbus_rd_ack_ff => [:u_dffrle_c_mout_scb_jbus_rd_ack, :din]
  port :cpu_rst_l => [:u_dffrle_c_mout_scb_jbus_rd_ack, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_mout_scb_jbus_rd_ack, :en]
  port :cpu_clk => [:u_dffrle_c_mout_scb_jbus_rd_ack, :clk]
  port [:u_dffrle_c_mout_scb_jbus_rd_ack, :q] => :c_mout_scb_jbus_rd_ack

  instance :u_dffrl_csr_jbi_config2_max_rd_ff, DffrlNs236, SIZE: 2
  port :csr_jbi_config2_max_rd => [:u_dffrl_csr_jbi_config2_max_rd_ff, :din]
  port :clk => [:u_dffrl_csr_jbi_config2_max_rd_ff, :clk]
  port :rst_l => [:u_dffrl_csr_jbi_config2_max_rd_ff, :rst_l]
  port [:u_dffrl_csr_jbi_config2_max_rd_ff, :q] => :csr_jbi_config2_max_rd_ff

  instance :u_dffrle_c_csr_jbi_config2_max_rd, DffrleNs34, SIZE: 2
  port :csr_jbi_config2_max_rd_ff => [:u_dffrle_c_csr_jbi_config2_max_rd, :din]
  port :cpu_rst_l => [:u_dffrle_c_csr_jbi_config2_max_rd, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_csr_jbi_config2_max_rd, :en]
  port :cpu_clk => [:u_dffrle_c_csr_jbi_config2_max_rd, :clk]
  port [:u_dffrle_c_csr_jbi_config2_max_rd, :q] => :c_csr_jbi_config2_max_rd

  instance :u_dffrl_csr_jbi_config2_max_wr_ff, DffrlNs, SIZE: 4
  port :csr_jbi_config2_max_wr => [:u_dffrl_csr_jbi_config2_max_wr_ff, :din]
  port :clk => [:u_dffrl_csr_jbi_config2_max_wr_ff, :clk]
  port :rst_l => [:u_dffrl_csr_jbi_config2_max_wr_ff, :rst_l]
  port [:u_dffrl_csr_jbi_config2_max_wr_ff, :q] => :csr_jbi_config2_max_wr_ff

  instance :u_dffrle_c_csr_jbi_config2_max_wr, DffrleNs50, SIZE: 4
  port :csr_jbi_config2_max_wr_ff => [:u_dffrle_c_csr_jbi_config2_max_wr, :din]
  port :cpu_rst_l => [:u_dffrle_c_csr_jbi_config2_max_wr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_csr_jbi_config2_max_wr, :en]
  port :cpu_clk => [:u_dffrle_c_csr_jbi_config2_max_wr, :clk]
  port [:u_dffrle_c_csr_jbi_config2_max_wr, :q] => :c_csr_jbi_config2_max_wr

  instance :u_dffrl_csr_jbi_l2_timeout_timeval_ff, DffrlNs224, SIZE: 32
  port :csr_jbi_l2_timeout_timeval => [:u_dffrl_csr_jbi_l2_timeout_timeval_ff, :din]
  port :clk => [:u_dffrl_csr_jbi_l2_timeout_timeval_ff, :clk]
  port :rst_l => [:u_dffrl_csr_jbi_l2_timeout_timeval_ff, :rst_l]
  port [:u_dffrl_csr_jbi_l2_timeout_timeval_ff, :q] => :csr_jbi_l2_timeout_timeval_ff

  instance :u_dffrle_c_csr_jbi_l2_timeout_timeval, DffrleNs, SIZE: 32
  port :csr_jbi_l2_timeout_timeval_ff => [:u_dffrle_c_csr_jbi_l2_timeout_timeval, :din]
  port :cpu_rst_l => [:u_dffrle_c_csr_jbi_l2_timeout_timeval, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_csr_jbi_l2_timeout_timeval, :en]
  port :cpu_clk => [:u_dffrle_c_csr_jbi_l2_timeout_timeval, :clk]
  port [:u_dffrle_c_csr_jbi_l2_timeout_timeval, :q] => :c_csr_jbi_l2_timeout_timeval

  instance :u_dff_cpu_rx_en_d1, DffNs, SIZE: 1
  port :cpu_rx_en => [:u_dff_cpu_rx_en_d1, :din]
  port :cpu_clk => [:u_dff_cpu_rx_en_d1, :clk]
  port [:u_dff_cpu_rx_en_d1, :q] => :cpu_rx_en_d1

  instance :u_dff_l2_timeout_cnt, DffNs47, SIZE: 32
  port :next_l2_timeout_cnt => [:u_dff_l2_timeout_cnt, :din]
  port :cpu_clk => [:u_dff_l2_timeout_cnt, :clk]
  port [:u_dff_l2_timeout_cnt, :q] => :l2_timeout_cnt

  instance :u_dffrl_rhq_wptr, DffrlNs188, SIZE: 5
  port :next_rhq_wptr => [:u_dffrl_rhq_wptr, :din]
  port :clk => [:u_dffrl_rhq_wptr, :clk]
  port :rst_l => [:u_dffrl_rhq_wptr, :rst_l]
  port [:u_dffrl_rhq_wptr, :q] => :rhq_wptr

  instance :u_dffrl_rhq_wptr_d1, DffrlNs188, SIZE: 5
  port :rhq_wptr => [:u_dffrl_rhq_wptr_d1, :din]
  port :clk => [:u_dffrl_rhq_wptr_d1, :clk]
  port :rst_l => [:u_dffrl_rhq_wptr_d1, :rst_l]
  port [:u_dffrl_rhq_wptr_d1, :q] => :rhq_wptr_d1

  instance :u_dffrl_rhq_wptr_d2, DffrlNs188, SIZE: 5
  port :rhq_wptr_d1 => [:u_dffrl_rhq_wptr_d2, :din]
  port :clk => [:u_dffrl_rhq_wptr_d2, :clk]
  port :rst_l => [:u_dffrl_rhq_wptr_d2, :rst_l]
  port [:u_dffrl_rhq_wptr_d2, :q] => :rhq_wptr_d2

  instance :u_dffrl_rhq_rptr, DffrlNs188, SIZE: 5
  port :next_rhq_rptr => [:u_dffrl_rhq_rptr, :din]
  port :cpu_clk => [:u_dffrl_rhq_rptr, :clk]
  port :cpu_rst_l => [:u_dffrl_rhq_rptr, :rst_l]
  port [:u_dffrl_rhq_rptr, :q] => :rhq_rptr

  instance :u_dffrl_rd_pend_cnt, DffrlNs9, SIZE: 3
  port :next_rd_pend_cnt => [:u_dffrl_rd_pend_cnt, :din]
  port :cpu_clk => [:u_dffrl_rd_pend_cnt, :clk]
  port :cpu_rst_l => [:u_dffrl_rd_pend_cnt, :rst_l]
  port [:u_dffrl_rd_pend_cnt, :q] => :rd_pend_cnt

  instance :u_dffrl_wr_pend_cnt, DffrlNs188, SIZE: 5
  port :next_wr_pend_cnt => [:u_dffrl_wr_pend_cnt, :din]
  port :cpu_clk => [:u_dffrl_wr_pend_cnt, :clk]
  port :cpu_rst_l => [:u_dffrl_wr_pend_cnt, :rst_l]
  port [:u_dffrl_wr_pend_cnt, :q] => :wr_pend_cnt

  instance :u_dffrl_csr_perf_blk_q, DffrlNs, SIZE: 4
  port :next_csr_perf_blk_q => [:u_dffrl_csr_perf_blk_q, :din]
  port :cpu_clk => [:u_dffrl_csr_perf_blk_q, :clk]
  port :cpu_rst_l => [:u_dffrl_csr_perf_blk_q, :rst_l]
  port [:u_dffrl_csr_perf_blk_q, :q] => :csr_perf_blk_q

  instance :u_dffrl_issue_rhq_pop_d1, DffrlNs20, SIZE: 1
  port :issue_rhq_pop => [:u_dffrl_issue_rhq_pop_d1, :din]
  port :cpu_clk => [:u_dffrl_issue_rhq_pop_d1, :clk]
  port :cpu_rst_l => [:u_dffrl_issue_rhq_pop_d1, :rst_l]
  port [:u_dffrl_issue_rhq_pop_d1, :q] => :issue_rhq_pop_d1

  behavior do
    next_rhq_wptr <= mux(wdq_rhq_push, (rhq_wptr + lit(1, width: 5)).resize(5), rhq_wptr)
    rhq_waddr <= rhq_wptr[3..0]
    rhq_csn_wr <= (~(rst_l & wdq_rhq_push))
    next_rhq_rptr <= mux(issue_rhq_pop, (rhq_rptr + lit(1, width: 5)).resize(5), rhq_rptr)
    c_rhq_empty <= (c_rhq_wptr == rhq_rptr)
    rhq_raddr <= next_rhq_rptr[3..0]
    rhq_tag_raddr <= rhq_rptr[3..0]
    rhq_csn_rd <= (c_rhq_wptr_early == next_rhq_rptr)
    rhq_drdy <= ((((~c_rhq_empty) & rhq_rdata_tag_byps) & (~(rhq_rdata_rw & rd_pend_full))) & (~((~rhq_rdata_rw) & wr_pend_full)))
    j_rhq_empty <= (j_rhq_rptr == rhq_wptr)
    rhq_free <= (j_rhq_rptr - rhq_wptr)
    rhq_full <= ((rhq_free[3..0] < lit(2, width: 4)) & (~j_rhq_empty))
    incr_rd_pend_cnt <= (issue_rhq_pop & rhq_rdata_rw)
    decr_rd_pend_cnt <= (c_mout_scb_jbus_rd_ack & cpu_rx_en_d1)
    _next_rd_pend_cnt_1 = ((cat(incr_rd_pend_cnt, decr_rd_pend_cnt) == lit(0, width: 2)) | (cat(incr_rd_pend_cnt, decr_rd_pend_cnt) == lit(3, width: 2)))
    _next_rd_pend_cnt_2 = case_expr(cat(incr_rd_pend_cnt, decr_rd_pend_cnt), {
      1 => (rd_pend_cnt - lit(1, width: 3)),
      2 => (rd_pend_cnt + lit(1, width: 3)).resize(3)
    }, default: lit(0, width: 3), width: 3)
    next_rd_pend_cnt <= mux(_next_rd_pend_cnt_1, rd_pend_cnt, _next_rd_pend_cnt_2)
    rd_pend_full <= (rd_pend_cnt > cat(lit(0, width: 1), c_csr_jbi_config2_max_rd))
    incr_wr_pend_cnt <= (issue_rhq_pop & (~rhq_rdata_rw))
    decr_wr_pend_cnt <= mout_scb_jbus_wr_ack
    _next_wr_pend_cnt_3 = ((cat(incr_wr_pend_cnt, decr_wr_pend_cnt) == lit(0, width: 2)) | (cat(incr_wr_pend_cnt, decr_wr_pend_cnt) == lit(3, width: 2)))
    _next_wr_pend_cnt_4 = case_expr(cat(incr_wr_pend_cnt, decr_wr_pend_cnt), {
      1 => (wr_pend_cnt - lit(1, width: 5)),
      2 => (wr_pend_cnt + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_wr_pend_cnt <= mux(_next_wr_pend_cnt_3, wr_pend_cnt, _next_wr_pend_cnt_4)
    wr_pend_full <= (wr_pend_cnt > cat(lit(0, width: 1), c_csr_jbi_config2_max_wr))
    next_l2_timeout_cnt <= mux(((issue_rhq_pop_d1 | c_rhq_empty) | (csr_err_l2_to & cpu_tx_en)), c_csr_jbi_l2_timeout_timeval, mux(csr_err_l2_to, l2_timeout_cnt, (l2_timeout_cnt - lit(1, width: 32))))
    csr_err_l2_to <= (l2_timeout_cnt == lit(0, width: 32))
    incr_csr_perf_blk_q <= ((((~c_rhq_empty) & (~rhq_rdata_tag_byps)) & (~(rhq_rdata_rw & rd_pend_full))) & (~((~rhq_rdata_rw) & wr_pend_full)))
    next_csr_perf_blk_q <= mux(cpu_tx_en, cat(lit(0, width: 3), incr_csr_perf_blk_q), mux(incr_csr_perf_blk_q, (csr_perf_blk_q + lit(1, width: 4)).resize(4), csr_perf_blk_q))
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_prqq_ctl.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_prqq_ctl.v:37 (fixed configuration)
class JbiNcioPrqqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_prqq_ctl"
  end

  output :ncio_csr_write
  output :ncio_csr_write_addr, width: 24
  output :ncio_csr_write_data, width: 64
  output :ncio_csr_read_addr, width: 24
  output :ncio_csr_perf_pio_rd_out
  output :ncio_csr_perf_pio_wr
  output :ncio_csr_perf_pio_rd_latency, width: 5
  output :pio_ucbp_req_acpted
  output :ncio_pio_req
  output :ncio_pio_req_rw
  output :ncio_pio_req_dest, width: 2
  output :ncio_pio_ue
  output :ncio_pio_be, width: 16
  output :ncio_pio_ad, width: 64
  output :ncio_yid, width: 10
  output :ncio_prqq_level, width: 5
  output :prqq_csn_wr
  output :prqq_csn_rd
  output :prqq_waddr, width: 4
  output :prqq_wdata, width: 77
  output :prqq_raddr, width: 4
  output :prqq_ack
  output :prqq_ack_thr_id, width: 6
  output :prqq_ack_buf_id, width: 2
  output :prqq_rd16_thr_id, width: 6
  output :prqq_rd16_buf_id, width: 2
  output :prqq_stall_rd16
  input :clk
  input :rst_l
  input :csr_jbi_config2_max_pio, width: 4
  input :ucbp_rd_req_vld
  input :ucbp_wr_req_vld
  input :ucbp_thr_id_in, width: 6
  input :ucbp_buf_id_in, width: 2
  input :ucbp_size_in, width: 3
  input :ucbp_addr_in, width: 40
  input :ucbp_data_in, width: 64
  input :ucbp_ack_busy
  input :mout_pio_pop
  input :mout_pio_req_adv
  input :prqq_rdata, width: 77
  input :prtq_decr_rd_pend_cnt
  input :prtq_rcv_rtrn16

  wire :push_sm, width: 2
  wire :wptr, width: 5
  wire :rptr, width: 5
  wire :level, width: 5
  wire :entry_wptr, width: 5
  wire :entry_rptr, width: 5
  wire :entry_rw, width: 16
  wire :entry_dest0, width: 16
  wire :entry_dest1, width: 16
  wire :rd_pend_cnt, width: 5
  wire :next_push_sm, width: 2
  wire :next_wptr, width: 5
  wire :next_rptr, width: 5
  wire :next_level, width: 5
  wire :next_entry_wptr, width: 5
  wire :next_entry_rptr, width: 5
  wire :next_entry_rw, width: 16
  wire :next_entry_dest0, width: 16
  wire :next_entry_dest1, width: 16
  wire :next_rd_pend_cnt, width: 5
  wire :next_ncio_csr_perf_pio_rd_out
  wire :next_ncio_csr_perf_pio_wr
  wire :prqq_push
  wire :addr, width: 43
  wire :data, width: 64
  wire :prqq_push_hdr
  wire :prqq_push_data
  wire :prqq_full
  wire :pio_size, width: 3
  wire :pio_dword
  wire :pio_word
  wire :pre_be, width: 8
  wire :shift_be, width: 8
  wire :incr_rd_pend_cnt
  wire :stall_rd
  wire :dest, width: 2
  wire :entry_wptr_d1, width: 5
  wire :csr_addr_match
  wire :entry_dword, width: 16
  wire :next_entry_dword, width: 16
  wire :next_prqq_stall_rd16
  wire :next_prqq_rd16_thr_id, width: 6
  wire :next_prqq_rd16_buf_id, width: 2
  wire :prqq_stall_rd16_rst_l
  wire :pio_req_dword
  wire :prqq_wdata_72_72
  wire :prqq_wdata_73_73

  instance :u_dff_entry_wptr_d1, DffNs45, SIZE: 5
  port :entry_wptr => [:u_dff_entry_wptr_d1, :din]
  port :clk => [:u_dff_entry_wptr_d1, :clk]
  port [:u_dff_entry_wptr_d1, :q] => :entry_wptr_d1

  instance :u_dffrl_push_sm, DffrlNs236, SIZE: 2
  port :next_push_sm => [:u_dffrl_push_sm, :din]
  port :clk => [:u_dffrl_push_sm, :clk]
  port :rst_l => [:u_dffrl_push_sm, :rst_l]
  port [:u_dffrl_push_sm, :q] => :push_sm

  instance :u_dffrl_wptr, DffrlNs188, SIZE: 5
  port :next_wptr => [:u_dffrl_wptr, :din]
  port :clk => [:u_dffrl_wptr, :clk]
  port :rst_l => [:u_dffrl_wptr, :rst_l]
  port [:u_dffrl_wptr, :q] => :wptr

  instance :u_dffrl_rptr, DffrlNs188, SIZE: 5
  port :next_rptr => [:u_dffrl_rptr, :din]
  port :clk => [:u_dffrl_rptr, :clk]
  port :rst_l => [:u_dffrl_rptr, :rst_l]
  port [:u_dffrl_rptr, :q] => :rptr

  instance :u_dffrl_level, DffrlNs188, SIZE: 5
  port :next_level => [:u_dffrl_level, :din]
  port :clk => [:u_dffrl_level, :clk]
  port :rst_l => [:u_dffrl_level, :rst_l]
  port [:u_dffrl_level, :q] => :level

  instance :u_dffrl_entry_wptr, DffrlNs188, SIZE: 5
  port :next_entry_wptr => [:u_dffrl_entry_wptr, :din]
  port :clk => [:u_dffrl_entry_wptr, :clk]
  port :rst_l => [:u_dffrl_entry_wptr, :rst_l]
  port [:u_dffrl_entry_wptr, :q] => :entry_wptr

  instance :u_dffrl_entry_rptr, DffrlNs188, SIZE: 5
  port :next_entry_rptr => [:u_dffrl_entry_rptr, :din]
  port :clk => [:u_dffrl_entry_rptr, :clk]
  port :rst_l => [:u_dffrl_entry_rptr, :rst_l]
  port [:u_dffrl_entry_rptr, :q] => :entry_rptr

  instance :u_dffrl_entry_rw, DffrlNs63, SIZE: 16
  port :next_entry_rw => [:u_dffrl_entry_rw, :din]
  port :clk => [:u_dffrl_entry_rw, :clk]
  port :rst_l => [:u_dffrl_entry_rw, :rst_l]
  port [:u_dffrl_entry_rw, :q] => :entry_rw

  instance :u_dffrl_entry_dest0, DffrlNs63, SIZE: 16
  port :next_entry_dest0 => [:u_dffrl_entry_dest0, :din]
  port :clk => [:u_dffrl_entry_dest0, :clk]
  port :rst_l => [:u_dffrl_entry_dest0, :rst_l]
  port [:u_dffrl_entry_dest0, :q] => :entry_dest0

  instance :u_dffrl_entry_dest1, DffrlNs63, SIZE: 16
  port :next_entry_dest1 => [:u_dffrl_entry_dest1, :din]
  port :clk => [:u_dffrl_entry_dest1, :clk]
  port :rst_l => [:u_dffrl_entry_dest1, :rst_l]
  port [:u_dffrl_entry_dest1, :q] => :entry_dest1

  instance :u_dffrl_rd_pend_cnt, DffrlNs188, SIZE: 5
  port :next_rd_pend_cnt => [:u_dffrl_rd_pend_cnt, :din]
  port :clk => [:u_dffrl_rd_pend_cnt, :clk]
  port :rst_l => [:u_dffrl_rd_pend_cnt, :rst_l]
  port [:u_dffrl_rd_pend_cnt, :q] => :rd_pend_cnt

  instance :u_dffrl_ncio_csr_perf_pio_rd_out, DffrlNs20, SIZE: 1
  port :next_ncio_csr_perf_pio_rd_out => [:u_dffrl_ncio_csr_perf_pio_rd_out, :din]
  port :clk => [:u_dffrl_ncio_csr_perf_pio_rd_out, :clk]
  port :rst_l => [:u_dffrl_ncio_csr_perf_pio_rd_out, :rst_l]
  port [:u_dffrl_ncio_csr_perf_pio_rd_out, :q] => :ncio_csr_perf_pio_rd_out

  instance :u_dffrl_ncio_csr_perf_pio_wr, DffrlNs20, SIZE: 1
  port :next_ncio_csr_perf_pio_wr => [:u_dffrl_ncio_csr_perf_pio_wr, :din]
  port :clk => [:u_dffrl_ncio_csr_perf_pio_wr, :clk]
  port :rst_l => [:u_dffrl_ncio_csr_perf_pio_wr, :rst_l]
  port [:u_dffrl_ncio_csr_perf_pio_wr, :q] => :ncio_csr_perf_pio_wr

  instance :u_dffrl_entry_dword_eco6592, DffrlNs63, SIZE: 16
  port :next_entry_dword => [:u_dffrl_entry_dword_eco6592, :din]
  port :clk => [:u_dffrl_entry_dword_eco6592, :clk]
  port :rst_l => [:u_dffrl_entry_dword_eco6592, :rst_l]
  port [:u_dffrl_entry_dword_eco6592, :q] => :entry_dword

  instance :u_dffrl_prqq_stall_rd16_eco6592, DffrlNs20, SIZE: 1
  port :next_prqq_stall_rd16 => [:u_dffrl_prqq_stall_rd16_eco6592, :din]
  port :clk => [:u_dffrl_prqq_stall_rd16_eco6592, :clk]
  port :prqq_stall_rd16_rst_l => [:u_dffrl_prqq_stall_rd16_eco6592, :rst_l]
  port [:u_dffrl_prqq_stall_rd16_eco6592, :q] => :prqq_stall_rd16

  instance :u_dffrl_prqq_rd16_thr_id_eco6592, DffrlNs234, SIZE: 6
  port :next_prqq_rd16_thr_id => [:u_dffrl_prqq_rd16_thr_id_eco6592, :din]
  port :clk => [:u_dffrl_prqq_rd16_thr_id_eco6592, :clk]
  port :rst_l => [:u_dffrl_prqq_rd16_thr_id_eco6592, :rst_l]
  port [:u_dffrl_prqq_rd16_thr_id_eco6592, :q] => :prqq_rd16_thr_id

  instance :u_dffrl_prqq_rd16_buf_id_eco6592, DffrlNs236, SIZE: 2
  port :next_prqq_rd16_buf_id => [:u_dffrl_prqq_rd16_buf_id_eco6592, :din]
  port :clk => [:u_dffrl_prqq_rd16_buf_id_eco6592, :clk]
  port :rst_l => [:u_dffrl_prqq_rd16_buf_id_eco6592, :rst_l]
  port [:u_dffrl_prqq_rd16_buf_id_eco6592, :q] => :prqq_rd16_buf_id

  behavior do
    _next_push_sm_1 = mux((((~prqq_full) & (~csr_addr_match)) & (ucbp_wr_req_vld | ucbp_rd_req_vld)), lit(1, width: 2), lit(0, width: 2))
    next_push_sm <= case_expr(push_sm, {
      0 => _next_push_sm_1,
      1 => mux(ucbp_wr_req_vld, lit(2, width: 2), lit(0, width: 2))
    }, default: lit(0, width: 2), width: 2)
    pio_ucbp_req_acpted <= ((((push_sm[0] & (~ucbp_wr_req_vld)) | push_sm[1]) | ((~ucbp_ack_busy) & prqq_ack)) | (((push_sm == lit(0, width: 2)) & ucbp_wr_req_vld) & csr_addr_match))
    prqq_push_hdr <= (push_sm[0] & (~csr_addr_match))
    prqq_push_data <= push_sm[1]
    prqq_push <= (prqq_push_hdr | prqq_push_data)
    prqq_csn_wr <= (~prqq_push)
    _addr_2 = mux((ucbp_addr_in[31..28] == lit(0, width: 4)), cat(lit(0x4000, width: 15), ucbp_addr_in[27..0]), cat(lit(0x600, width: 11), ucbp_addr_in[31..0]))
    addr <= mux((ucbp_addr_in[39..32] == lit(128, width: 8)), _addr_2, cat(lit(7, width: 3), ucbp_addr_in))
    _dest_3 = case_expr(ucbp_addr_in[27..24], {
      14 => lit(1, width: 2),
      15 => lit(2, width: 2)
    }, default: lit(3, width: 2), width: 2)
    _dest_4 = mux((ucbp_addr_in[39..38] == lit(3, width: 2)), mux(ucbp_addr_in[37], lit(2, width: 2), lit(1, width: 2)), lit(3, width: 2))
    dest <= mux((ucbp_addr_in[39..32] == lit(128, width: 8)), mux((ucbp_addr_in[31..28] == lit(0, width: 4)), _dest_3, lit(0, width: 2)), _dest_4)
    data <= mux(push_sm[1], ucbp_data_in, cat(lit(0, width: 1).replicate(21), addr))
    prqq_waddr <= wptr[3..0]
    next_wptr <= mux(prqq_push, (wptr + lit(1, width: 5)).resize(5), wptr)
    _next_level_5 = ((cat(prqq_push, mout_pio_pop) == lit(0, width: 2)) | (cat(prqq_push, mout_pio_pop) == lit(3, width: 2)))
    _next_level_6 = case_expr(cat(prqq_push, mout_pio_pop), {
      1 => (level - lit(1, width: 5)),
      2 => (level + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_level <= mux(_next_level_5, level, _next_level_6)
    prqq_full <= (level > lit(14, width: 5))
    ncio_prqq_level <= level
    csr_addr_match <= (ucbp_addr_in[39..24] == lit(0x8000, width: 16))
    ncio_csr_write <= (((push_sm == lit(0, width: 2)) & ucbp_wr_req_vld) & csr_addr_match)
    ncio_csr_write_addr <= ucbp_addr_in[23..0]
    ncio_csr_write_data <= ucbp_data_in
    ncio_csr_read_addr <= ucbp_addr_in[23..0]
    prqq_ack <= (((push_sm == lit(0, width: 2)) & ucbp_rd_req_vld) & csr_addr_match)
    prqq_ack_thr_id <= ucbp_thr_id_in
    prqq_ack_buf_id <= ucbp_buf_id_in
    _next_entry_rw_7 = ((entry_rw & (~(lit(1, width: 16) << entry_wptr[3..0]))) | (ucbp_rd_req_vld.resize(16) << entry_wptr[3..0]))
    next_entry_rw <= mux(prqq_push_hdr, _next_entry_rw_7, entry_rw)
    _next_entry_dword_8 = ((entry_dword & (~(lit(1, width: 16) << entry_wptr[3..0]))) | (prqq_wdata_72_72.resize(16) << entry_wptr[3..0]))
    next_entry_dword <= mux(prqq_push_hdr, _next_entry_dword_8, entry_dword)
    _next_entry_dest0_9 = ((entry_dest0 & (~(lit(1, width: 16) << entry_wptr[3..0]))) | (dest[0].resize(16) << entry_wptr[3..0]))
    next_entry_dest0 <= mux(prqq_push_hdr, _next_entry_dest0_9, entry_dest0)
    _next_entry_dest1_10 = ((entry_dest1 & (~(lit(1, width: 16) << entry_wptr[3..0]))) | (dest[1].resize(16) << entry_wptr[3..0]))
    next_entry_dest1 <= mux(prqq_push_hdr, _next_entry_dest1_10, entry_dest1)
    next_entry_wptr <= mux(prqq_push_hdr, (entry_wptr + lit(1, width: 5)).resize(5), entry_wptr)
    next_entry_rptr <= mux(mout_pio_req_adv, (entry_rptr + lit(1, width: 5)).resize(5), entry_rptr)
    ncio_pio_req_rw <= (entry_rw >> entry_rptr[3..0])[0]
    ncio_pio_req_dest <= cat((entry_dest1 >> entry_rptr[3..0])[0], (entry_dest0 >> entry_rptr[3..0])[0])
    pio_req_dword <= (entry_dword >> entry_rptr[3..0])[0]
    ncio_pio_req <= ((entry_rptr != entry_wptr_d1) & (~(ncio_pio_req_rw & (stall_rd | (prqq_stall_rd16 & pio_req_dword)))))
    ncio_pio_ad <= prqq_rdata[63..0]
    ncio_yid <= prqq_rdata[73..64]
    ncio_pio_ue <= lit(0, width: 1)
    pio_size <= prqq_rdata[76..74]
    pio_dword <= prqq_rdata[72]
    pio_word <= prqq_rdata[73]
    pre_be <= case_expr(pio_size, {
      0 => lit(1, width: 8),
      1 => lit(3, width: 8),
      2 => lit(15, width: 8)
    }, default: lit(255, width: 8), width: 8)
    shift_be <= (pre_be << ncio_pio_ad[2..0])
    ncio_pio_be <= mux(pio_dword, lit(0xffff, width: 16), mux(pio_word, cat(shift_be, lit(0, width: 8)), cat(lit(0, width: 8), shift_be)))
    next_rptr <= mux(mout_pio_pop, (rptr + lit(1, width: 5)).resize(5), rptr)
    prqq_raddr <= next_rptr[3..0]
    prqq_csn_rd <= (next_rptr == wptr)
    incr_rd_pend_cnt <= (mout_pio_req_adv & ncio_pio_req_rw)
    _next_rd_pend_cnt_11 = ((cat(incr_rd_pend_cnt, prtq_decr_rd_pend_cnt) == lit(0, width: 2)) | (cat(incr_rd_pend_cnt, prtq_decr_rd_pend_cnt) == lit(3, width: 2)))
    _next_rd_pend_cnt_12 = case_expr(cat(incr_rd_pend_cnt, prtq_decr_rd_pend_cnt), {
      1 => (rd_pend_cnt - lit(1, width: 5)),
      2 => (rd_pend_cnt + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_rd_pend_cnt <= mux(((rd_pend_cnt == lit(0, width: 5)) & prtq_decr_rd_pend_cnt), rd_pend_cnt, mux(_next_rd_pend_cnt_11, rd_pend_cnt, _next_rd_pend_cnt_12))
    stall_rd <= (rd_pend_cnt > cat(lit(0, width: 1), csr_jbi_config2_max_pio))
    prqq_stall_rd16_rst_l <= (rst_l & (~(prqq_stall_rd16 & prtq_rcv_rtrn16)))
    next_prqq_stall_rd16 <= (((mout_pio_req_adv & pio_req_dword) & ncio_pio_req_rw) | prqq_stall_rd16)
    next_prqq_rd16_thr_id <= mux(((mout_pio_req_adv & pio_req_dword) & ncio_pio_req_rw), prqq_rdata[71..66], prqq_rd16_thr_id)
    next_prqq_rd16_buf_id <= mux(((mout_pio_req_adv & pio_req_dword) & ncio_pio_req_rw), prqq_rdata[65..64], prqq_rd16_buf_id)
    next_ncio_csr_perf_pio_rd_out <= (mout_pio_req_adv & ncio_pio_req_rw)
    next_ncio_csr_perf_pio_wr <= (mout_pio_req_adv & (~ncio_pio_req_rw))
    ncio_csr_perf_pio_rd_latency <= rd_pend_cnt
    prqq_wdata_72_72 <= (ucbp_size_in == lit(7, width: 3))
    prqq_wdata_73_73 <= ucbp_addr_in[3]
    prqq_wdata <= cat(ucbp_size_in, prqq_wdata_73_73, prqq_wdata_72_72, ucbp_thr_id_in, ucbp_buf_id_in, data)
  end
end

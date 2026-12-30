# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wdq_ctl.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wdq_ctl.v:37 (fixed configuration)
class JbiMinWdqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_wdq_ctl"
  end

  output :min_csr_perf_dma_wr8
  output :wdq_wr_en
  output :wdq_wdata, width: 128
  output :wdq_wdata_ecc0, width: 7
  output :wdq_wdata_ecc1, width: 7
  output :wdq_wdata_ecc2, width: 7
  output :wdq_wdata_ecc3, width: 7
  output :wdq_waddr, width: 4
  output :wdq_rd_en
  output :wdq_raddr, width: 4
  output :wdq_rdq0_push
  output :wdq_rdq1_push
  output :wdq_rdq2_push
  output :wdq_rdq3_push
  output :wdq_rdq_wdata, width: 156
  output :wdq_rhq0_push
  output :wdq_rhq1_push
  output :wdq_rhq2_push
  output :wdq_rhq3_push
  output :wdq_rhq_wdata, width: 64
  output :wdq_rq_tag_byps
  output :wdq_wr_vld
  output :min_aok_on
  output :min_aok_off
  input :clk
  input :rst_l
  input :csr_jbi_config2_iq_high, width: 4
  input :csr_jbi_config2_iq_low, width: 4
  input :csr_jbi_config2_ord_wr
  input :csr_jbi_config2_ord_rd
  input :io_jbi_j_ad_ff, width: 128
  input :io_jbi_j_adtype_ff, width: 6
  input :parse_wdq_push
  input :parse_sctag_req, width: 3
  input :parse_hdr
  input :parse_rw
  input :parse_subline_req
  input :parse_install_mode
  input :parse_data_err
  input :parse_err_nonex_rd
  input :rdq0_full
  input :rdq1_full
  input :rdq2_full
  input :rdq3_full
  input :wdq_rdata, width: 156
  input :rhq0_full
  input :rhq1_full
  input :rhq2_full
  input :rhq3_full

  wire :pop_sm, width: 3
  wire :wptr, width: 5
  wire :rptr, width: 5
  wire :wdq_level, width: 5
  wire :wr_word_cnt, width: 3
  wire :wrm_addr, width: 3
  wire :wdq_data_err, width: 16
  wire :tag_byps
  wire :next_pop_sm, width: 3
  wire :next_wptr, width: 5
  wire :next_rptr, width: 5
  wire :next_wdq_level, width: 5
  wire :next_wr_word_cnt, width: 3
  wire :next_wrm_addr, width: 3
  wire :next_wdq_data_err, width: 16
  wire :next_tag_byps
  wire :pop_hdr, width: 64
  wire :wrm_be, width: 64
  wire :be, width: 8
  wire :next_pop_hdr, width: 64
  wire :next_wrm_be, width: 64
  wire :next_be, width: 8
  wire :next_min_full
  wire :next_min_csr_perf_dma_wr8
  wire :pop_hdr_en
  wire :wrm_be_en
  wire :be_en
  wire :wr_word_cnt_rst_l
  wire :push_hdr_tag, width: 12
  wire :push_hdr_addr_lo, width: 5
  wire :push_hdr, width: 64
  wire :wdq_drdy
  wire :wdq_rdata_rw
  wire :wdq_rdata_tag, width: 12
  wire :wdq_rdata_req, width: 3
  wire :be_mask, width: 8
  wire :size, width: 3
  wire :addr2
  wire :addr1
  wire :addr0
  wire :addr1_0
  wire :addr1_1
  wire :addr0_0
  wire :addr0_1
  wire :addr0_0_0
  wire :addr0_0_1
  wire :addr0_1_0
  wire :addr0_1_1
  wire :wrm_start_addr, width: 3
  wire :incr_wr_word_cnt
  wire :wrm_hdr, width: 64
  wire :wdq_rdq_push
  wire :wdq_rhq_push
  wire :pop_tag, width: 12
  wire :wdq_pop
  wire :sctag_num, width: 2
  wire :wptr_d1, width: 5
  wire :stall_sctag_num, width: 2
  wire :wdq_stall
  wire :push_wr8
  wire :min_full
  wire :min_full_d1
  wire :ecc0, width: 7
  wire :ecc1, width: 7
  wire :ecc2, width: 7
  wire :ecc3, width: 7
  wire :wdq_rhq_wdata_tag, width: 12
  wire :wdq_rhq_wdata_rw
  wire :u_wdq_ecc0_parity, width: 7
  wire :u_wdq_ecc0_din, width: 32
  wire :u_wdq_ecc1_parity, width: 7
  wire :u_wdq_ecc1_din, width: 32
  wire :u_wdq_ecc2_parity, width: 7
  wire :u_wdq_ecc2_din, width: 32
  wire :u_wdq_ecc3_parity, width: 7
  wire :u_wdq_ecc3_din, width: 32
  wire :u_dffrl_wrm_addr_q, width: 3
  wire :push_hdr_39_0, width: 40
  wire :wrm_hdr_39_0, width: 40
  wire :wrm_hdr_58_43, width: 16
  wire :wrm_hdr_59_59
  wire :wrm_hdr_63_60, width: 4

  instance :u_wdq_ecc0, ZzeccSctagPgen32b
  port [:u_wdq_ecc0, :parity] => :u_wdq_ecc0_parity
  port :u_wdq_ecc0_din => [:u_wdq_ecc0, :din]

  instance :u_wdq_ecc1, ZzeccSctagPgen32b
  port [:u_wdq_ecc1, :parity] => :u_wdq_ecc1_parity
  port :u_wdq_ecc1_din => [:u_wdq_ecc1, :din]

  instance :u_wdq_ecc2, ZzeccSctagPgen32b
  port [:u_wdq_ecc2, :parity] => :u_wdq_ecc2_parity
  port :u_wdq_ecc2_din => [:u_wdq_ecc2, :din]

  instance :u_wdq_ecc3, ZzeccSctagPgen32b
  port [:u_wdq_ecc3, :parity] => :u_wdq_ecc3_parity
  port :u_wdq_ecc3_din => [:u_wdq_ecc3, :din]

  instance :u_dff_pop_sm, DffNs200, SIZE: 3
  port :next_pop_sm => [:u_dff_pop_sm, :din]
  port :clk => [:u_dff_pop_sm, :clk]
  port [:u_dff_pop_sm, :q] => :pop_sm

  instance :u_dff_wptr_d1, DffNs45, SIZE: 5
  port :wptr => [:u_dff_wptr_d1, :din]
  port :clk => [:u_dff_wptr_d1, :clk]
  port [:u_dff_wptr_d1, :q] => :wptr_d1

  instance :u_dff_min_full_d1, DffNs, SIZE: 1
  port :min_full => [:u_dff_min_full_d1, :din]
  port :clk => [:u_dff_min_full_d1, :clk]
  port [:u_dff_min_full_d1, :q] => :min_full_d1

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

  instance :u_dffrl_wr_word_cnt, DffrlNs9, SIZE: 3
  port :next_wr_word_cnt => [:u_dffrl_wr_word_cnt, :din]
  port :clk => [:u_dffrl_wr_word_cnt, :clk]
  port :wr_word_cnt_rst_l => [:u_dffrl_wr_word_cnt, :rst_l]
  port [:u_dffrl_wr_word_cnt, :q] => :wr_word_cnt

  instance :u_dffrl_wrm_addr, DffrlNs9, SIZE: 3
  port :next_wrm_addr => [:u_dffrl_wrm_addr, :din]
  port :clk => [:u_dffrl_wrm_addr, :clk]
  port :rst_l => [:u_dffrl_wrm_addr, :rst_l]
  port [:u_dffrl_wrm_addr, :q] => :u_dffrl_wrm_addr_q

  instance :u_dffrl_wdq_level, DffrlNs188, SIZE: 5
  port :next_wdq_level => [:u_dffrl_wdq_level, :din]
  port :clk => [:u_dffrl_wdq_level, :clk]
  port :rst_l => [:u_dffrl_wdq_level, :rst_l]
  port [:u_dffrl_wdq_level, :q] => :wdq_level

  instance :u_dffrl_min_full, DffrlNs20, SIZE: 1
  port :next_min_full => [:u_dffrl_min_full, :din]
  port :clk => [:u_dffrl_min_full, :clk]
  port :rst_l => [:u_dffrl_min_full, :rst_l]
  port [:u_dffrl_min_full, :q] => :min_full

  instance :u_dffrl_tag_byps, DffrlNs20, SIZE: 1
  port :next_tag_byps => [:u_dffrl_tag_byps, :din]
  port :clk => [:u_dffrl_tag_byps, :clk]
  port :rst_l => [:u_dffrl_tag_byps, :rst_l]
  port [:u_dffrl_tag_byps, :q] => :tag_byps

  instance :u_dffrl_wdq_data_err, DffrlNs63, SIZE: 16
  port :next_wdq_data_err => [:u_dffrl_wdq_data_err, :din]
  port :clk => [:u_dffrl_wdq_data_err, :clk]
  port :rst_l => [:u_dffrl_wdq_data_err, :rst_l]
  port [:u_dffrl_wdq_data_err, :q] => :wdq_data_err

  instance :u_dffrl_min_csr_perf_dma_wr8, DffrlNs20, SIZE: 1
  port :next_min_csr_perf_dma_wr8 => [:u_dffrl_min_csr_perf_dma_wr8, :din]
  port :clk => [:u_dffrl_min_csr_perf_dma_wr8, :clk]
  port :rst_l => [:u_dffrl_min_csr_perf_dma_wr8, :rst_l]
  port [:u_dffrl_min_csr_perf_dma_wr8, :q] => :min_csr_perf_dma_wr8

  instance :u_dffrle_pop_hdr, DffrleNs194, SIZE: 64
  port :next_pop_hdr => [:u_dffrle_pop_hdr, :din]
  port :rst_l => [:u_dffrle_pop_hdr, :rst_l]
  port :pop_hdr_en => [:u_dffrle_pop_hdr, :en]
  port :clk => [:u_dffrle_pop_hdr, :clk]
  port [:u_dffrle_pop_hdr, :q] => :pop_hdr

  instance :u_dffrle_wrm_be, DffrleNs194, SIZE: 64
  port :next_wrm_be => [:u_dffrle_wrm_be, :din]
  port :rst_l => [:u_dffrle_wrm_be, :rst_l]
  port :wrm_be_en => [:u_dffrle_wrm_be, :en]
  port :clk => [:u_dffrle_wrm_be, :clk]
  port [:u_dffrle_wrm_be, :q] => :wrm_be

  instance :u_dffrle_be, DffrleNs215, SIZE: 8
  port :next_be => [:u_dffrle_be, :din]
  port :rst_l => [:u_dffrle_be, :rst_l]
  port :be_en => [:u_dffrle_be, :en]
  port :clk => [:u_dffrle_be, :clk]
  port [:u_dffrle_be, :q] => :be

  behavior do
    push_hdr_addr_lo <= mux(parse_subline_req, cat(io_jbi_j_ad_ff[4], lit(0, width: 4)), lit(0, width: 5))
    next_wptr <= mux(parse_wdq_push, (wptr + lit(1, width: 5)).resize(5), wptr)
    wdq_wdata <= mux(parse_hdr, cat(io_jbi_j_ad_ff[127..64], push_hdr), io_jbi_j_ad_ff)
    wdq_waddr <= wptr[3..0]
    wdq_wr_en <= (rst_l & parse_wdq_push)
    wdq_drdy <= (~(rptr == wptr_d1))
    wdq_wdata_ecc0 <= mux(parse_data_err, cat(ecc0[6..2], (~ecc0[1..0])), ecc0)
    wdq_wdata_ecc1 <= mux(parse_data_err, cat(ecc1[6..2], (~ecc1[1..0])), ecc1)
    wdq_wdata_ecc2 <= mux(parse_data_err, cat(ecc2[6..2], (~ecc2[1..0])), ecc2)
    wdq_wdata_ecc3 <= mux(parse_data_err, cat(ecc3[6..2], (~ecc3[1..0])), ecc3)
    _next_wdq_data_err_1 = ((wdq_data_err & (~(lit(1, width: 16) << wptr[3..0]))) | (parse_data_err.resize(16) << wptr[3..0]))
    next_wdq_data_err <= mux(parse_wdq_push, _next_wdq_data_err_1, wdq_data_err)
    wdq_rdata_tag <= wdq_rdata[55..44]
    wdq_rdata_rw <= wdq_rdata_tag[9]
    wdq_rdata_req <= wdq_rdata[58..56]
    pop_hdr_en <= ((pop_sm[0] & wdq_drdy) & (~wdq_stall))
    next_pop_hdr <= wdq_rdata[63..0]
    pop_tag <= pop_hdr[55..44]
    _next_pop_sm_2 = mux(((wdq_drdy & (~wdq_stall)) & (~wdq_rdata_rw)), mux(wdq_rdata_req[1], lit(4, width: 3), lit(2, width: 3)), lit(1, width: 3))
    _next_pop_sm_3 = (((~wdq_stall) & (~reduce_or((be & be_mask)))) & ((wr_word_cnt == lit(7, width: 3)) | (wr_word_cnt[0] & pop_tag[8])))
    _next_pop_sm_4 = case_expr(pop_sm, {
      1 => _next_pop_sm_2,
      2 => mux((wr_word_cnt == lit(3, width: 3)), lit(1, width: 3), lit(2, width: 3)),
      4 => mux(_next_pop_sm_3, lit(1, width: 3), lit(4, width: 3))
    }, default: lit(0, width: 3), width: 3)
    next_pop_sm <= mux((~rst_l), lit(1, width: 3), _next_pop_sm_4)
    incr_wr_word_cnt <= (pop_sm[1] | ((pop_sm[2] & (~reduce_or((be & be_mask)))) & (~wdq_stall)))
    wr_word_cnt_rst_l <= (rst_l & (~pop_sm[0]))
    next_wr_word_cnt <= mux(incr_wr_word_cnt, (wr_word_cnt + lit(1, width: 3)).resize(3), wr_word_cnt)
    wdq_pop <= ((((pop_sm[0] & wdq_drdy) & (~wdq_stall)) | pop_sm[1]) | (((pop_sm[2] & (~reduce_or((be & be_mask)))) & wr_word_cnt[0]) & (~wdq_stall)))
    next_rptr <= mux(wdq_pop, (rptr + lit(1, width: 5)).resize(5), rptr)
    wdq_raddr <= next_rptr[3..0]
    wdq_rd_en <= (next_rptr != wptr)
    wrm_be_en <= pop_sm[0]
    next_wrm_be <= wdq_rdata[127..64]
    be_en <= (pop_sm[0] | (pop_sm[2] & (~wdq_stall)))
    _next_be_5 = case_expr(next_wr_word_cnt, {
      0 => wrm_be[7..0],
      1 => wrm_be[15..8],
      2 => wrm_be[23..16],
      3 => wrm_be[31..24],
      4 => wrm_be[39..32],
      5 => wrm_be[47..40],
      6 => wrm_be[55..48],
      7 => wrm_be[63..56]
    }, default: lit(0, width: 8), width: 8)
    next_be <= mux(pop_sm[0], mux(wdq_rdata_tag[8], wdq_rdata[119..112], wdq_rdata[71..64]), mux((~incr_wr_word_cnt), (be & be_mask), mux(pop_tag[8], wrm_be[63..56], _next_be_5)))
    _be_mask_6 = case_expr(size, {
      1 => lit(252, width: 8),
      2 => lit(248, width: 8),
      3 => lit(240, width: 8),
      4 => lit(224, width: 8),
      5 => lit(192, width: 8),
      6 => lit(128, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _be_mask_7 = case_expr(size, {
      1 => lit(248, width: 8),
      2 => lit(240, width: 8),
      3 => lit(224, width: 8),
      4 => lit(192, width: 8),
      5 => lit(128, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _be_mask_8 = case_expr(size, {
      1 => lit(240, width: 8),
      2 => lit(224, width: 8),
      3 => lit(192, width: 8),
      4 => lit(128, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _be_mask_9 = case_expr(size, {
      1 => lit(224, width: 8),
      2 => lit(192, width: 8),
      3 => lit(128, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _be_mask_10 = case_expr(size, {
      1 => lit(192, width: 8),
      2 => lit(128, width: 8)
    }, default: lit(0, width: 8), width: 8)
    be_mask <= case_expr(cat(addr2, addr1, addr0), {
      0 => _be_mask_6,
      1 => _be_mask_7,
      2 => _be_mask_8,
      3 => _be_mask_9,
      4 => _be_mask_10,
      5 => mux((size == lit(1, width: 3)), lit(128, width: 8), lit(0, width: 8))
    }, default: lit(0, width: 8), width: 8)
    addr2 <= (~reduce_or(be[3..0]))
    addr1_0 <= (~reduce_or(be[1..0]))
    addr1_1 <= (~reduce_or(be[5..4]))
    addr0_0_0 <= (~be[0])
    addr0_0_1 <= (~be[2])
    addr0_1_0 <= (~be[4])
    addr0_1_1 <= (~be[6])
    addr1 <= mux(addr2, addr1_1, addr1_0)
    addr0_0 <= mux(addr1_0, addr0_0_1, addr0_0_0)
    addr0_1 <= mux(addr1_1, addr0_1_1, addr0_1_0)
    addr0 <= mux(addr2, addr0_1, addr0_0)
    wrm_start_addr <= cat(addr2, addr1, addr0)
    next_wrm_addr <= mux((pop_sm[0] & next_pop_sm[2]), wdq_rdata[5..3], mux(incr_wr_word_cnt, (wrm_addr + lit(1, width: 3)).resize(3), wrm_addr))
    _size_11 = mux((~be[5]), lit(5, width: 3), mux((~be[6]), lit(6, width: 3), mux((~be[7]), lit(7, width: 3), lit(0, width: 3))))
    _size_12 = mux((~be[2]), lit(2, width: 3), mux((~be[3]), lit(3, width: 3), mux((~be[4]), lit(4, width: 3), _size_11)))
    _size_13 = mux((~be[5]), lit(4, width: 3), mux((~be[6]), lit(5, width: 3), mux((~be[7]), lit(6, width: 3), lit(7, width: 3))))
    _size_14 = mux((~be[2]), lit(1, width: 3), mux((~be[3]), lit(2, width: 3), mux((~be[4]), lit(3, width: 3), _size_13)))
    _size_15 = mux((~be[5]), lit(3, width: 3), mux((~be[6]), lit(4, width: 3), mux((~be[7]), lit(5, width: 3), lit(6, width: 3))))
    _size_16 = mux((~be[5]), lit(2, width: 3), mux((~be[6]), lit(3, width: 3), mux((~be[7]), lit(4, width: 3), lit(5, width: 3))))
    _size_17 = mux((~be[5]), lit(1, width: 3), mux((~be[6]), lit(2, width: 3), mux((~be[7]), lit(3, width: 3), lit(4, width: 3))))
    size <= case_expr(cat(addr2, addr1, addr0), {
      0 => mux((~be[1]), lit(1, width: 3), _size_12),
      1 => _size_14,
      2 => mux((~be[3]), lit(1, width: 3), mux((~be[4]), lit(2, width: 3), _size_15)),
      3 => mux((~be[4]), lit(1, width: 3), _size_16),
      4 => _size_17,
      5 => mux((~be[6]), lit(1, width: 3), mux((~be[7]), lit(2, width: 3), lit(3, width: 3))),
      6 => mux((~be[7]), lit(1, width: 3), lit(2, width: 3)),
      7 => lit(1, width: 3)
    }, default: lit(0, width: 3), width: 3)
    sctag_num <= mux(pop_sm[0], wdq_rdata[7..6], pop_hdr[7..6])
    push_wr8 <= ((pop_sm[2] & reduce_or(be)) & (~wdq_stall))
    wdq_rdq_push <= (push_wr8 | pop_sm[1])
    wdq_rdq0_push <= (wdq_rdq_push & (sctag_num == lit(0, width: 2)))
    wdq_rdq1_push <= (wdq_rdq_push & (sctag_num == lit(1, width: 2)))
    wdq_rdq2_push <= (wdq_rdq_push & (sctag_num == lit(2, width: 2)))
    wdq_rdq3_push <= (wdq_rdq_push & (sctag_num == lit(3, width: 2)))
    wdq_rdq_wdata <= wdq_rdata
    _wdq_rhq_push_18 = ((((pop_sm[0] & wdq_drdy) & (~wdq_stall)) & wdq_rdata_rw) | (pop_sm[1] & (wr_word_cnt == lit(2, width: 3))))
    wdq_rhq_push <= (_wdq_rhq_push_18 | push_wr8)
    wdq_rhq0_push <= (wdq_rhq_push & (sctag_num == lit(0, width: 2)))
    wdq_rhq1_push <= (wdq_rhq_push & (sctag_num == lit(1, width: 2)))
    wdq_rhq2_push <= (wdq_rhq_push & (sctag_num == lit(2, width: 2)))
    wdq_rhq3_push <= (wdq_rhq_push & (sctag_num == lit(3, width: 2)))
    wdq_rhq_wdata <= case_expr(pop_sm, {
      1 => wdq_rdata[63..0],
      2 => pop_hdr,
      4 => wrm_hdr
    }, default: wdq_rdata[63..0], width: 64)
    next_tag_byps <= mux(next_pop_sm[0], lit(0, width: 1), mux(push_wr8, lit(1, width: 1), tag_byps))
    wdq_rhq_wdata_tag <= wdq_rhq_wdata[55..44]
    wdq_rhq_wdata_rw <= wdq_rhq_wdata_tag[9]
    wdq_rq_tag_byps <= ((tag_byps | (wdq_rhq_wdata_rw & (~csr_jbi_config2_ord_rd))) | ((~wdq_rhq_wdata_rw) & (~csr_jbi_config2_ord_wr)))
    wdq_wr_vld <= ((pop_sm[1] & (wr_word_cnt == lit(3, width: 3))) | push_wr8)
    stall_sctag_num <= mux(pop_sm[0], wdq_rdata[7..6], pop_hdr[7..6])
    _wdq_stall_19 = (((rhq0_full | rdq0_full) & (stall_sctag_num == lit(0, width: 2))) | ((rhq1_full | rdq1_full) & (stall_sctag_num == lit(1, width: 2))))
    wdq_stall <= ((_wdq_stall_19 | ((rhq2_full | rdq2_full) & (stall_sctag_num == lit(2, width: 2)))) | ((rhq3_full | rdq3_full) & (stall_sctag_num == lit(3, width: 2))))
    _next_wdq_level_20 = ((cat(parse_wdq_push, wdq_pop) == lit(0, width: 2)) | (cat(parse_wdq_push, wdq_pop) == lit(3, width: 2)))
    _next_wdq_level_21 = case_expr(cat(parse_wdq_push, wdq_pop), {
      1 => (wdq_level - lit(1, width: 5)),
      2 => (wdq_level + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_wdq_level <= mux(_next_wdq_level_20, wdq_level, _next_wdq_level_21)
    next_min_full <= (((~min_full) & next_wdq_level.uge(cat(lit(0, width: 1), csr_jbi_config2_iq_high))) | (min_full & (~next_wdq_level.ule(cat(lit(0, width: 1), csr_jbi_config2_iq_low)))))
    min_aok_off <= (min_full & (~min_full_d1))
    min_aok_on <= ((~min_full) & min_full_d1)
    next_min_csr_perf_dma_wr8 <= (wdq_rhq_push & pop_sm[2])
    ecc0 <= u_wdq_ecc0_parity
    u_wdq_ecc0_din <= io_jbi_j_ad_ff[31..0]
    ecc1 <= u_wdq_ecc1_parity
    u_wdq_ecc1_din <= io_jbi_j_ad_ff[63..32]
    ecc2 <= u_wdq_ecc2_parity
    u_wdq_ecc2_din <= io_jbi_j_ad_ff[95..64]
    ecc3 <= u_wdq_ecc3_parity
    u_wdq_ecc3_din <= io_jbi_j_ad_ff[127..96]
    wrm_addr <= u_dffrl_wrm_addr_q
    push_hdr_tag <= cat(
      lit(2, width: 2), parse_rw, parse_subline_req, parse_err_nonex_rd, parse_install_mode,
      io_jbi_j_adtype_ff
    )
    push_hdr_39_0 <= cat(io_jbi_j_ad_ff[39..5], push_hdr_addr_lo)
    push_hdr <= cat(
      lit(0, width: 4), lit(0, width: 1), parse_sctag_req, push_hdr_tag, lit(0, width: 1),
      lit(0, width: 3), push_hdr_39_0
    )
    wrm_hdr_39_0 <= cat(pop_hdr[39..6], wrm_addr, wrm_start_addr)
    wrm_hdr_58_43 <= pop_hdr[58..43]
    wrm_hdr_59_59 <= (wdq_data_err >> rptr[3..0])[0]
    wrm_hdr_63_60 <= pop_hdr[63..60]
    wrm_hdr <= cat(wrm_hdr_63_60, wrm_hdr_59_59, wrm_hdr_58_43, size, wrm_hdr_39_0)
  end
end

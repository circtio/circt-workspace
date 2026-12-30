# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_mrqq_ctl.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_mrqq_ctl.v:38 (fixed configuration)
class JbiNcioMrqqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_mrqq_ctl"
  end

  output :jbi_iob_mondo_vld
  output :jbi_iob_mondo_data, width: 8
  output :iob_jbi_mondo_ack_ff
  output :iob_jbi_mondo_nack_ff
  output :makq_push
  output :makq_wdata, width: 10
  output :makq_nack
  output :mrqq_wr_en
  output :mrqq_rd_en
  output :mrqq_waddr, width: 4
  output :mrqq_wdata, width: 139
  output :mrqq_raddr, width: 4
  output :mtag_csn_wr
  output :mtag_waddr, width: 4
  output :mtag_raddr, width: 4
  input :clk
  input :rst_l
  input :csr_jbi_config2_ord_int
  input :io_jbi_j_ad_ff, width: 128
  input :min_mondo_hdr_push
  input :min_mondo_data_push
  input :min_mondo_data_err
  input :iob_jbi_mondo_ack
  input :iob_jbi_mondo_nack
  input :mrqq_rdata, width: 139
  input :mtag_byps

  wire :agtid_ff, width: 5
  wire :cpuid_ff, width: 5
  wire :wptr, width: 5
  wire :rptr, width: 5
  wire :pop_sm, width: 6
  wire :data_cnt, width: 4
  wire :next_agtid_ff, width: 5
  wire :next_cpuid_ff, width: 5
  wire :next_wptr, width: 5
  wire :next_rptr, width: 5
  wire :next_pop_sm, width: 6
  wire :next_data_cnt, width: 4
  wire :data_cnt_rst_l
  wire :mrqq_drdy
  wire :mrqq_pop
  wire :mrqq_rdata_data, width: 128
  wire :mondo_data, width: 8
  wire :next_jbi_iob_mondo_vld
  wire :next_jbi_iob_mondo_data, width: 8
  wire :wptr_d1, width: 5
  wire :wptr_d2, width: 5
  wire :u_dffrl_pop_sm_din, width: 5
  wire :u_dffrl_pop_sm_q, width: 5
  wire :u_dffrl_pop_sm0_din
  wire :u_dffrl_pop_sm0_q
  wire :makq_wdata_4_0, width: 5
  wire :makq_wdata_9_5, width: 5

  instance :u_dff_agtid_ff, DffNs45, SIZE: 5
  port :next_agtid_ff => [:u_dff_agtid_ff, :din]
  port :clk => [:u_dff_agtid_ff, :clk]
  port [:u_dff_agtid_ff, :q] => :agtid_ff

  instance :u_dff_cpuid_ff, DffNs45, SIZE: 5
  port :next_cpuid_ff => [:u_dff_cpuid_ff, :din]
  port :clk => [:u_dff_cpuid_ff, :clk]
  port [:u_dff_cpuid_ff, :q] => :cpuid_ff

  instance :u_dff_jbi_iob_mondo_data, DffNs220, SIZE: 8
  port :next_jbi_iob_mondo_data => [:u_dff_jbi_iob_mondo_data, :din]
  port :clk => [:u_dff_jbi_iob_mondo_data, :clk]
  port [:u_dff_jbi_iob_mondo_data, :q] => :jbi_iob_mondo_data

  instance :u_dffrl_pop_sm, DffrlNs188, SIZE: 5
  port :u_dffrl_pop_sm_din => [:u_dffrl_pop_sm, :din]
  port :clk => [:u_dffrl_pop_sm, :clk]
  port :rst_l => [:u_dffrl_pop_sm, :rst_l]
  port [:u_dffrl_pop_sm, :q] => :u_dffrl_pop_sm_q

  instance :u_dffrl_pop_sm0, DffslNs, SIZE: 1
  port :u_dffrl_pop_sm0_din => [:u_dffrl_pop_sm0, :din]
  port :clk => [:u_dffrl_pop_sm0, :clk]
  port :rst_l => [:u_dffrl_pop_sm0, :set_l]
  port [:u_dffrl_pop_sm0, :q] => :u_dffrl_pop_sm0_q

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

  instance :u_dffrl_data_cnt, DffrlNs, SIZE: 4
  port :next_data_cnt => [:u_dffrl_data_cnt, :din]
  port :clk => [:u_dffrl_data_cnt, :clk]
  port :data_cnt_rst_l => [:u_dffrl_data_cnt, :rst_l]
  port [:u_dffrl_data_cnt, :q] => :data_cnt

  instance :u_dffrl_jbi_iob_mondo_vld, DffrlNs20, SIZE: 1
  port :next_jbi_iob_mondo_vld => [:u_dffrl_jbi_iob_mondo_vld, :din]
  port :clk => [:u_dffrl_jbi_iob_mondo_vld, :clk]
  port :rst_l => [:u_dffrl_jbi_iob_mondo_vld, :rst_l]
  port [:u_dffrl_jbi_iob_mondo_vld, :q] => :jbi_iob_mondo_vld

  instance :u_dffrl_wptr_d1, DffrlNs188, SIZE: 5
  port :wptr => [:u_dffrl_wptr_d1, :din]
  port :clk => [:u_dffrl_wptr_d1, :clk]
  port :rst_l => [:u_dffrl_wptr_d1, :rst_l]
  port [:u_dffrl_wptr_d1, :q] => :wptr_d1

  instance :u_dffrl_wptr_d2, DffrlNs188, SIZE: 5
  port :wptr_d1 => [:u_dffrl_wptr_d2, :din]
  port :clk => [:u_dffrl_wptr_d2, :clk]
  port :rst_l => [:u_dffrl_wptr_d2, :rst_l]
  port [:u_dffrl_wptr_d2, :q] => :wptr_d2

  instance :u_dffrl_iob_jbi_mondo_ack_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_mondo_ack => [:u_dffrl_iob_jbi_mondo_ack_ff, :din]
  port :clk => [:u_dffrl_iob_jbi_mondo_ack_ff, :clk]
  port :rst_l => [:u_dffrl_iob_jbi_mondo_ack_ff, :rst_l]
  port [:u_dffrl_iob_jbi_mondo_ack_ff, :q] => :iob_jbi_mondo_ack_ff

  instance :u_dffrl_iob_jbi_mondo_nack_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_mondo_nack => [:u_dffrl_iob_jbi_mondo_nack_ff, :din]
  port :clk => [:u_dffrl_iob_jbi_mondo_nack_ff, :clk]
  port :rst_l => [:u_dffrl_iob_jbi_mondo_nack_ff, :rst_l]
  port [:u_dffrl_iob_jbi_mondo_nack_ff, :q] => :iob_jbi_mondo_nack_ff

  behavior do
    next_agtid_ff <= io_jbi_j_ad_ff[35..31]
    next_cpuid_ff <= io_jbi_j_ad_ff[40..36]
    mrqq_wr_en <= min_mondo_data_push
    mrqq_waddr <= wptr[3..0]
    next_wptr <= mux(min_mondo_data_push, (wptr + lit(1, width: 5)).resize(5), wptr)
    mrqq_drdy <= ((~(rptr == wptr_d2)) & (mtag_byps | (~csr_jbi_config2_ord_int)))
    next_pop_sm <= case_expr(pop_sm, {
      1 => mux(mrqq_drdy, mux(mrqq_rdata[138], lit(16, width: 6), lit(2, width: 6)), lit(1, width: 6)),
      2 => lit(4, width: 6),
      4 => mux(reduce_and(data_cnt), lit(8, width: 6), lit(4, width: 6)),
      8 => mux((iob_jbi_mondo_ack_ff | iob_jbi_mondo_nack_ff), lit(1, width: 6), lit(8, width: 6)),
      16 => lit(32, width: 6),
      32 => lit(1, width: 6)
    }, default: lit(0, width: 6), width: 6)
    data_cnt_rst_l <= (rst_l & u_dffrl_pop_sm_q[1])
    next_data_cnt <= (data_cnt + lit(1, width: 4)).resize(4)
    mrqq_pop <= ((u_dffrl_pop_sm_q[1] & reduce_and(data_cnt)) | ((u_dffrl_pop_sm0_q & mrqq_drdy) & mrqq_rdata[138]))
    next_rptr <= mux(mrqq_pop, (rptr + lit(1, width: 5)).resize(5), rptr)
    mrqq_raddr <= next_rptr[3..0]
    mrqq_rd_en <= (next_rptr != wptr)
    mrqq_rdata_data <= mrqq_rdata[127..0]
    mondo_data <= case_expr(data_cnt, {
      0 => mrqq_rdata_data[127..120],
      1 => mrqq_rdata_data[119..112],
      2 => mrqq_rdata_data[111..104],
      3 => mrqq_rdata_data[103..96],
      4 => mrqq_rdata_data[95..88],
      5 => mrqq_rdata_data[87..80],
      6 => mrqq_rdata_data[79..72],
      7 => mrqq_rdata_data[71..64],
      8 => mrqq_rdata_data[63..56],
      9 => mrqq_rdata_data[55..48],
      10 => mrqq_rdata_data[47..40],
      11 => mrqq_rdata_data[39..32],
      12 => mrqq_rdata_data[31..24],
      13 => mrqq_rdata_data[23..16],
      14 => mrqq_rdata_data[15..8],
      15 => mrqq_rdata_data[7..0]
    }, default: lit(0, width: 8), width: 8)
    next_jbi_iob_mondo_vld <= ((((u_dffrl_pop_sm0_q & mrqq_drdy) & (~mrqq_rdata[138])) | u_dffrl_pop_sm_q[0]) | u_dffrl_pop_sm_q[1])
    next_jbi_iob_mondo_data <= mux(u_dffrl_pop_sm0_q, cat(lit(0, width: 1).replicate(3), mrqq_rdata[137..133]), mux(u_dffrl_pop_sm_q[0], cat(lit(0, width: 1).replicate(3), mrqq_rdata[132..128]), mondo_data))
    makq_push <= (u_dffrl_pop_sm_q[0] | ((u_dffrl_pop_sm0_q & mrqq_drdy) & mrqq_rdata[138]))
    makq_nack <= mrqq_rdata[138]
    mtag_csn_wr <= (~min_mondo_hdr_push)
    mtag_waddr <= wptr[3..0]
    mtag_raddr <= rptr[3..0]
    u_dffrl_pop_sm_din <= next_pop_sm[5..1]
    u_dffrl_pop_sm0_din <= next_pop_sm[0]
    mrqq_wdata <= cat(min_mondo_data_err, cpuid_ff, agtid_ff, io_jbi_j_ad_ff)
    makq_wdata_4_0 <= mrqq_rdata[132..128]
    makq_wdata_9_5 <= mrqq_rdata[137..133]
    makq_wdata <= cat(makq_wdata_9_5, makq_wdata_4_0)
    pop_sm <= cat(u_dffrl_pop_sm_q, u_dffrl_pop_sm0_q)
  end
end

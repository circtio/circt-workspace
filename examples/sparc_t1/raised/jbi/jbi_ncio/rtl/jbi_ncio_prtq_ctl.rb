# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_prtq_ctl.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_prtq_ctl.v:37 (fixed configuration)
class JbiNcioPrtqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_prtq_ctl"
  end

  output :prtq_rd_ack_vld
  output :prtq_rd_nack_vld
  output :prtq_thr_id_out, width: 6
  output :prtq_buf_id_out, width: 2
  output :prtq_data_out, width: 128
  output :prtq_data128
  output :prtq_int_vld
  output :prtq_int_type, width: 4
  output :prtq_dev_id, width: 9
  output :ncio_mout_nack_pop
  output :prtq_csn_wr
  output :prtq_csn_rd
  output :prtq_waddr, width: 4
  output :prtq_wdata, width: 139
  output :prtq_raddr, width: 4
  output :prtq_decr_rd_pend_cnt
  output :prtq_rcv_rtrn16
  input :clk
  input :rst_l
  input :csr_jbi_config2_ord_pio
  input :csr_csr_read_data, width: 64
  input :csr_int_req
  input :ucbp_ack_busy
  input :io_jbi_j_ad_ff, width: 128
  input :min_pio_rtrn_push
  input :min_pio_data_err
  input :mout_trans_yid, width: 10
  input :mout_nack
  input :mout_nack_thr_id, width: 6
  input :mout_nack_buf_id, width: 2
  input :prtq_rdata, width: 139
  input :prtq_tag_byps
  input :prqq_ack
  input :prqq_ack_thr_id, width: 6
  input :prqq_ack_buf_id, width: 2
  input :prqq_stall_rd16
  input :prqq_rd16_thr_id, width: 6
  input :prqq_rd16_buf_id, width: 2

  wire :pop_sm
  wire :wptr, width: 5
  wire :rptr, width: 5
  wire :next_pop_sm
  wire :next_wptr, width: 5
  wire :next_rptr, width: 5
  wire :wptr_d1, width: 5
  wire :wptr_d2, width: 5
  wire :prtq_drdy
  wire :prtq_pop
  wire :prtq_ack
  wire :prtq_nack
  wire :prtq_ack_data, width: 128

  instance :u_dffrl_pop_sm, DffrlNs20, SIZE: 1
  port :next_pop_sm => [:u_dffrl_pop_sm, :din]
  port :clk => [:u_dffrl_pop_sm, :clk]
  port :rst_l => [:u_dffrl_pop_sm, :rst_l]
  port [:u_dffrl_pop_sm, :q] => :pop_sm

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

  behavior do
    prtq_waddr <= wptr[3..0]
    prtq_csn_wr <= (~min_pio_rtrn_push)
    next_wptr <= mux(min_pio_rtrn_push, (wptr + lit(1, width: 5)).resize(5), wptr)
    _prtq_rcv_rtrn16_1 = (((ncio_mout_nack_pop & prqq_stall_rd16) & (mout_nack_thr_id == prqq_rd16_thr_id)) & (mout_nack_buf_id == prqq_rd16_buf_id))
    prtq_rcv_rtrn16 <= ((min_pio_rtrn_push & mout_trans_yid[8]) | _prtq_rcv_rtrn16_1)
    prtq_drdy <= ((~(rptr == wptr_d2)) & (prtq_tag_byps | (~csr_jbi_config2_ord_pio)))
    prtq_ack <= (((pop_sm == lit(0, width: 1)) & prtq_drdy) & (~prtq_rdata[138]))
    prtq_nack <= (((pop_sm == lit(0, width: 1)) & prtq_drdy) & prtq_rdata[138])
    prtq_ack_data <= mux(prtq_rdata[136], prtq_rdata[127..0], mux(prtq_rdata[137], prtq_rdata[63..0].replicate(2), prtq_rdata[127..64].replicate(2)))
    prtq_data128 <= lit(1, width: 1)
    prtq_rd_ack_vld <= mux(prqq_ack, (prqq_ack & (~ucbp_ack_busy)), mux((prtq_ack | prtq_nack), (prtq_ack & (~ucbp_ack_busy)), lit(0, width: 1)))
    prtq_rd_nack_vld <= mux(prqq_ack, lit(0, width: 1), mux((prtq_ack | prtq_nack), (prtq_nack & (~ucbp_ack_busy)), (mout_nack & (~ucbp_ack_busy))))
    prtq_thr_id_out <= mux(prqq_ack, prqq_ack_thr_id, mux((prtq_ack | prtq_nack), prtq_rdata[135..130], mout_nack_thr_id))
    prtq_buf_id_out <= mux(prqq_ack, prqq_ack_buf_id, mux((prtq_ack | prtq_nack), prtq_rdata[129..128], mout_nack_buf_id))
    prtq_data_out <= mux(prqq_ack, csr_csr_read_data.replicate(2), prtq_ack_data)
    ncio_mout_nack_pop <= ((((~prqq_ack) & (~(prtq_ack | prtq_nack))) & (~ucbp_ack_busy)) & mout_nack)
    prtq_pop <= (((~ucbp_ack_busy) & (~prqq_ack)) & (prtq_ack | prtq_nack))
    next_pop_sm <= mux((pop_sm == lit(0, width: 1)), prtq_pop, lit(0, width: 1))
    next_rptr <= mux(prtq_pop, (rptr + lit(1, width: 5)).resize(5), rptr)
    prtq_raddr <= next_rptr[3..0]
    prtq_csn_rd <= (next_rptr == wptr)
    prtq_int_vld <= csr_int_req
    prtq_dev_id <= lit(17, width: 9)
    prtq_int_type <= lit(8, width: 4)
    prtq_decr_rd_pend_cnt <= ((prtq_rd_ack_vld & (~prqq_ack)) | prtq_rd_nack_vld)
    prtq_wdata <= cat(min_pio_data_err, mout_trans_yid, io_jbi_j_ad_ff)
  end
end

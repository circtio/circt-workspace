# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_fctrl.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_fctrl.v:41 (fixed configuration)
class I2cFctrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_fctrl"
  end

  output :int_buf_sel_next
  output :io_buf_sel_next
  output :int_buf_rd
  output :io_buf_rd
  output :int_buf_hit_hwm
  output :io_buf_head_f, width: 5
  output :int_buf_wr
  output :int_buf_tail_ptr, width: 4
  output :int_buf_head_ptr, width: 4
  output :io_buf_head_ptr, width: 4
  input :cpu_rst_l
  input :cpu_clk
  input :tx_sync
  input :rx_sync
  input :cpx_iob_grant_cx2, width: 8
  input :int_buf_cpx_req, width: 8
  input :io_buf_cpx_req, width: 8
  input :iob_cpx_req_next, width: 8
  input :cpu_mondo_rd_d2
  input :cpu_mondo_wr_d2
  input :io_buf_tail_s, width: 5

  wire :cpx_buf_full, width: 8
  wire :cpx_iob_grant, width: 8
  wire :cpu_mondo_rdwr_d2
  wire :int_buf_tail, width: 5
  wire :int_buf_tail_plus, width: 5
  wire :int_buf_tail_plus10, width: 5
  wire :int_buf_head, width: 5
  wire :int_buf_head_prev, width: 5
  wire :int_buf_head_plus1, width: 5
  wire :int_buf_head_inc
  wire :int_buf_empty
  wire :int_buf_empty_prev
  wire :int_buf_vld
  wire :int_buf_vld_next
  wire :io_buf_head, width: 5
  wire :io_buf_head_prev, width: 5
  wire :io_buf_head_plus1, width: 5
  wire :io_buf_head_inc
  wire :io_buf_tail, width: 5
  wire :io_buf_empty
  wire :io_buf_empty_prev
  wire :io_buf_vld
  wire :io_buf_vld_next
  wire :count0_cpx_buf_full
  wire :count0_iob_cpx_req_next
  wire :count0_cpx_iob_grant
  wire :count1_cpx_buf_full
  wire :count1_iob_cpx_req_next
  wire :count1_cpx_iob_grant
  wire :count2_cpx_buf_full
  wire :count2_iob_cpx_req_next
  wire :count2_cpx_iob_grant
  wire :count3_cpx_buf_full
  wire :count3_iob_cpx_req_next
  wire :count3_cpx_iob_grant
  wire :count4_cpx_buf_full
  wire :count4_iob_cpx_req_next
  wire :count4_cpx_iob_grant
  wire :count5_cpx_buf_full
  wire :count5_iob_cpx_req_next
  wire :count5_cpx_iob_grant
  wire :count6_cpx_buf_full
  wire :count6_iob_cpx_req_next
  wire :count6_cpx_iob_grant
  wire :count7_cpx_buf_full
  wire :count7_iob_cpx_req_next
  wire :count7_cpx_iob_grant
  wire :int_buf_empty_prev_ff_din
  wire :io_buf_empty_prev_ff_din

  instance :cpx_iob_grant_ff, DffrlNs209, SIZE: 8
  port :cpx_iob_grant_cx2 => [:cpx_iob_grant_ff, :din]
  port :cpu_clk => [:cpx_iob_grant_ff, :clk]
  port :cpu_rst_l => [:cpx_iob_grant_ff, :rst_l]
  port [:cpx_iob_grant_ff, :q] => :cpx_iob_grant

  instance :count0, I2cCpxCnt
  port [:count0, :cpx_buf_full] => :count0_cpx_buf_full
  port :cpu_rst_l => [:count0, :rst_l]
  port :cpu_clk => [:count0, :clk]
  port :count0_iob_cpx_req_next => [:count0, :iob_cpx_req_next]
  port :count0_cpx_iob_grant => [:count0, :cpx_iob_grant]

  instance :count1, I2cCpxCnt
  port [:count1, :cpx_buf_full] => :count1_cpx_buf_full
  port :cpu_rst_l => [:count1, :rst_l]
  port :cpu_clk => [:count1, :clk]
  port :count1_iob_cpx_req_next => [:count1, :iob_cpx_req_next]
  port :count1_cpx_iob_grant => [:count1, :cpx_iob_grant]

  instance :count2, I2cCpxCnt
  port [:count2, :cpx_buf_full] => :count2_cpx_buf_full
  port :cpu_rst_l => [:count2, :rst_l]
  port :cpu_clk => [:count2, :clk]
  port :count2_iob_cpx_req_next => [:count2, :iob_cpx_req_next]
  port :count2_cpx_iob_grant => [:count2, :cpx_iob_grant]

  instance :count3, I2cCpxCnt
  port [:count3, :cpx_buf_full] => :count3_cpx_buf_full
  port :cpu_rst_l => [:count3, :rst_l]
  port :cpu_clk => [:count3, :clk]
  port :count3_iob_cpx_req_next => [:count3, :iob_cpx_req_next]
  port :count3_cpx_iob_grant => [:count3, :cpx_iob_grant]

  instance :count4, I2cCpxCnt
  port [:count4, :cpx_buf_full] => :count4_cpx_buf_full
  port :cpu_rst_l => [:count4, :rst_l]
  port :cpu_clk => [:count4, :clk]
  port :count4_iob_cpx_req_next => [:count4, :iob_cpx_req_next]
  port :count4_cpx_iob_grant => [:count4, :cpx_iob_grant]

  instance :count5, I2cCpxCnt
  port [:count5, :cpx_buf_full] => :count5_cpx_buf_full
  port :cpu_rst_l => [:count5, :rst_l]
  port :cpu_clk => [:count5, :clk]
  port :count5_iob_cpx_req_next => [:count5, :iob_cpx_req_next]
  port :count5_cpx_iob_grant => [:count5, :cpx_iob_grant]

  instance :count6, I2cCpxCnt
  port [:count6, :cpx_buf_full] => :count6_cpx_buf_full
  port :cpu_rst_l => [:count6, :rst_l]
  port :cpu_clk => [:count6, :clk]
  port :count6_iob_cpx_req_next => [:count6, :iob_cpx_req_next]
  port :count6_cpx_iob_grant => [:count6, :cpx_iob_grant]

  instance :count7, I2cCpxCnt
  port [:count7, :cpx_buf_full] => :count7_cpx_buf_full
  port :cpu_rst_l => [:count7, :rst_l]
  port :cpu_clk => [:count7, :clk]
  port :count7_iob_cpx_req_next => [:count7, :iob_cpx_req_next]
  port :count7_cpx_iob_grant => [:count7, :cpx_iob_grant]

  instance :int_buf_tail_ff, DffrleNs30, SIZE: 5
  port :int_buf_tail_plus => [:int_buf_tail_ff, :din]
  port :cpu_rst_l => [:int_buf_tail_ff, :rst_l]
  port :int_buf_wr => [:int_buf_tail_ff, :en]
  port :cpu_clk => [:int_buf_tail_ff, :clk]
  port [:int_buf_tail_ff, :q] => :int_buf_tail

  instance :int_buf_head_prev_ff, DffrlNs188, SIZE: 5
  port :int_buf_head => [:int_buf_head_prev_ff, :din]
  port :cpu_clk => [:int_buf_head_prev_ff, :clk]
  port :cpu_rst_l => [:int_buf_head_prev_ff, :rst_l]
  port [:int_buf_head_prev_ff, :q] => :int_buf_head_prev

  instance :int_buf_empty_prev_ff, DffNs, SIZE: 1
  port :int_buf_empty_prev_ff_din => [:int_buf_empty_prev_ff, :din]
  port :cpu_clk => [:int_buf_empty_prev_ff, :clk]
  port [:int_buf_empty_prev_ff, :q] => :int_buf_empty_prev

  instance :int_buf_vld_ff, DffrlNs20, SIZE: 1
  port :int_buf_vld_next => [:int_buf_vld_ff, :din]
  port :cpu_clk => [:int_buf_vld_ff, :clk]
  port :cpu_rst_l => [:int_buf_vld_ff, :rst_l]
  port [:int_buf_vld_ff, :q] => :int_buf_vld

  instance :io_buf_head_prev_ff, DffrlNs188, SIZE: 5
  port :io_buf_head => [:io_buf_head_prev_ff, :din]
  port :cpu_clk => [:io_buf_head_prev_ff, :clk]
  port :cpu_rst_l => [:io_buf_head_prev_ff, :rst_l]
  port [:io_buf_head_prev_ff, :q] => :io_buf_head_prev

  instance :io_buf_head_f_ff, DffrleNs30, SIZE: 5
  port :io_buf_head => [:io_buf_head_f_ff, :din]
  port :cpu_rst_l => [:io_buf_head_f_ff, :rst_l]
  port :tx_sync => [:io_buf_head_f_ff, :en]
  port :cpu_clk => [:io_buf_head_f_ff, :clk]
  port [:io_buf_head_f_ff, :q] => :io_buf_head_f

  instance :io_buf_tail_ff, DffrleNs30, SIZE: 5
  port :io_buf_tail_s => [:io_buf_tail_ff, :din]
  port :cpu_rst_l => [:io_buf_tail_ff, :rst_l]
  port :rx_sync => [:io_buf_tail_ff, :en]
  port :cpu_clk => [:io_buf_tail_ff, :clk]
  port [:io_buf_tail_ff, :q] => :io_buf_tail

  instance :io_buf_empty_prev_ff, DffNs, SIZE: 1
  port :io_buf_empty_prev_ff_din => [:io_buf_empty_prev_ff, :din]
  port :cpu_clk => [:io_buf_empty_prev_ff, :clk]
  port [:io_buf_empty_prev_ff, :q] => :io_buf_empty_prev

  instance :io_buf_vld_ff, DffrlNs20, SIZE: 1
  port :io_buf_vld_next => [:io_buf_vld_ff, :din]
  port :cpu_clk => [:io_buf_vld_ff, :clk]
  port :cpu_rst_l => [:io_buf_vld_ff, :rst_l]
  port [:io_buf_vld_ff, :q] => :io_buf_vld

  behavior do
    int_buf_sel_next <= ((~reduce_or(((cpx_buf_full & (~cpx_iob_grant)) & int_buf_cpx_req))) & int_buf_vld)
    io_buf_sel_next <= (((~reduce_or(((cpx_buf_full & (~cpx_iob_grant)) & io_buf_cpx_req))) & (~int_buf_sel_next)) & io_buf_vld)
    cpu_mondo_rdwr_d2 <= (cpu_mondo_rd_d2 | cpu_mondo_wr_d2)
    int_buf_wr <= cpu_mondo_rdwr_d2
    int_buf_tail_plus <= (int_buf_tail + lit(1, width: 5)).resize(5)
    int_buf_tail_ptr <= int_buf_tail[3..0]
    int_buf_tail_plus10 <= (int_buf_tail + lit(10, width: 5)).resize(5)
    _int_buf_hit_hwm_1 = ((int_buf_tail_plus10[4] != int_buf_head[4]) & int_buf_tail_plus10[3..0].uge(int_buf_head[3..0]))
    _int_buf_hit_hwm_2 = ((int_buf_tail_plus10[4] == int_buf_head[4]) & int_buf_tail_plus10[3..0].ule(int_buf_head[3..0]))
    int_buf_hit_hwm <= (_int_buf_hit_hwm_1 | _int_buf_hit_hwm_2)
    int_buf_head_plus1 <= (int_buf_head_prev + lit(1, width: 5)).resize(5)
    int_buf_head <= mux(int_buf_head_inc, int_buf_head_plus1, int_buf_head_prev)
    int_buf_head_ptr <= int_buf_head[3..0]
    int_buf_empty <= (int_buf_head == int_buf_tail)
    int_buf_head_inc <= ((~int_buf_empty_prev) & ((int_buf_vld & int_buf_sel_next) | (~int_buf_vld)))
    int_buf_rd <= int_buf_head_inc
    int_buf_vld_next <= (int_buf_rd | (int_buf_vld & (~int_buf_sel_next)))
    io_buf_head_plus1 <= (io_buf_head_prev + lit(1, width: 5)).resize(5)
    io_buf_head <= mux(io_buf_head_inc, io_buf_head_plus1, io_buf_head_prev)
    io_buf_head_ptr <= io_buf_head[3..0]
    io_buf_empty <= (io_buf_head == io_buf_tail)
    io_buf_head_inc <= ((~io_buf_empty_prev) & ((io_buf_vld & io_buf_sel_next) | (~io_buf_vld)))
    io_buf_rd <= io_buf_head_inc
    io_buf_vld_next <= (io_buf_rd | (io_buf_vld & (~io_buf_sel_next)))
    count0_iob_cpx_req_next <= iob_cpx_req_next[0]
    count0_cpx_iob_grant <= cpx_iob_grant[0]
    count1_iob_cpx_req_next <= iob_cpx_req_next[1]
    count1_cpx_iob_grant <= cpx_iob_grant[1]
    count2_iob_cpx_req_next <= iob_cpx_req_next[2]
    count2_cpx_iob_grant <= cpx_iob_grant[2]
    count3_iob_cpx_req_next <= iob_cpx_req_next[3]
    count3_cpx_iob_grant <= cpx_iob_grant[3]
    count4_iob_cpx_req_next <= iob_cpx_req_next[4]
    count4_cpx_iob_grant <= cpx_iob_grant[4]
    count5_iob_cpx_req_next <= iob_cpx_req_next[5]
    count5_cpx_iob_grant <= cpx_iob_grant[5]
    count6_iob_cpx_req_next <= iob_cpx_req_next[6]
    count6_cpx_iob_grant <= cpx_iob_grant[6]
    count7_iob_cpx_req_next <= iob_cpx_req_next[7]
    count7_cpx_iob_grant <= cpx_iob_grant[7]
    int_buf_empty_prev_ff_din <= (int_buf_empty | (~cpu_rst_l))
    io_buf_empty_prev_ff_din <= (io_buf_empty | (~cpu_rst_l))
    cpx_buf_full <= cat(
      count7_cpx_buf_full, count6_cpx_buf_full, count5_cpx_buf_full, count4_cpx_buf_full,
      count3_cpx_buf_full, count2_cpx_buf_full, count1_cpx_buf_full, count0_cpx_buf_full
    )
  end
end

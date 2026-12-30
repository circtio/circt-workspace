# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_ucb.v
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

# design/sys/iop/dram/rtl/dram_ucb.v:24 (fixed configuration)
class DramUcb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_ucb"
  end

  output :ucb_dram_rd_req_vld0
  output :ucb_dram_rd_req_vld1
  output :ucb_dram_wr_req_vld0
  output :ucb_dram_wr_req_vld1
  output :ucb_dram_addr, width: 32
  output :ucb_dram_data, width: 64
  output :ucb_iob_data, width: 4
  output :ucb_iob_stall
  output :ucb_iob_vld
  output :ddr_clk_tr
  output :ucb_l2if_selfrsh
  input :clk
  input :rst_l
  input :clspine_dram_selfrsh
  input :iob_ucb_data, width: 4
  input :iob_ucb_stall
  input :iob_ucb_vld
  input :dram_ucb_ack_vld0
  input :dram_ucb_ack_vld1
  input :dram_ucb_nack_vld0
  input :dram_ucb_nack_vld1
  input :dram_ucb_data0, width: 64
  input :dram_ucb_data1, width: 64
  input :l2if_err_intr0
  input :l2if_err_intr1
  input :l2if_ucb_trig0
  input :l2if_ucb_trig1

  wire :dram_ucb_data, width: 64
  wire :thr_id_in, width: 6
  wire :buf_id_in, width: 2
  wire :addr_in, width: 40
  wire :ucb_data_in, width: 64
  wire :thr_id_out, width: 6
  wire :buf_id_out, width: 2
  wire :ucb_int_typ, width: 4
  wire :ucb_dev_id, width: 9
  wire :ucb_int_stat, width: 32
  wire :ucb_req_pend
  wire :ucb_req_pend_en
  wire :ucb_req_pend_reset
  wire :ucb_wr_req_vld
  wire :ucb_wr_req_ack
  wire :ucb_data0, width: 64
  wire :ucb_data1, width: 64
  wire :dram_ucb_ack_vld
  wire :ucb_rd_req_vld0
  wire :ucb_rd_req_vld1
  wire :ucb_wr_req_vld0
  wire :ucb_wr_req_vld1
  wire :int_vec, width: 6
  wire :int_thr_id, width: 6
  wire :wr_req_vld
  wire :ucb_trig0
  wire :ucb_trig1
  wire :ucb_ack_vld0
  wire :ucb_ack_vld1
  wire :ucb_nack_vld0
  wire :ucb_nack_vld1
  wire :ucb_rd_wr_addr, width: 32
  wire :ucb_err_intr0
  wire :ucb_err_intr1
  wire :rd_req_vld
  wire :ucb_dram_ack_busy
  wire :ucb_dram_int_busy
  wire :dram_ucb_req_acpted
  wire :dram_ucb_nack_vld
  wire :ucb_int_vld
  wire :ff_test_signals_q
  wire :ff_trig_signals_din, width: 2
  wire :ff_trig_signals_q, width: 2
  wire :ff_inputs_vlds_din, width: 4
  wire :ff_inputs_vlds_q, width: 4
  wire :ff_input_data_din, width: 128
  wire :ff_input_data_q, width: 128
  wire :ff_outputs_vals_din, width: 4
  wire :ff_outputs_vals_q, width: 4
  wire :ff_outputs_data_din, width: 96
  wire :ff_outputs_data_q, width: 96
  wire :ff_err_intr_din, width: 2
  wire :ff_err_intr_q, width: 2
  wire :ucb_flow_2buf_thr_id_in, width: 6
  wire :ucb_flow_2buf_buf_id_in, width: 2
  wire :ucb_flow_2buf_addr_in, width: 40
  wire :ucb_flow_2buf_data_in, width: 64
  wire :ucb_flow_2buf_ucb_iob_data, width: 4
  wire :ucb_flow_2buf_data128
  wire :ff_req_pend_din
  wire :ff_req_pend_rst_l
  wire :ff_thr_id_din, width: 8
  wire :ff_thr_id_q, width: 8

  instance :ff_test_signals, DffNs, SIZE: 1
  port :clspine_dram_selfrsh => [:ff_test_signals, :din]
  port :clk => [:ff_test_signals, :clk]
  port [:ff_test_signals, :q] => :ff_test_signals_q

  instance :ff_trig_signals, DffNs24, SIZE: 2
  port :ff_trig_signals_din => [:ff_trig_signals, :din]
  port :clk => [:ff_trig_signals, :clk]
  port [:ff_trig_signals, :q] => :ff_trig_signals_q

  instance :ff_inputs_vlds, DffrlNs, SIZE: 4
  port :ff_inputs_vlds_din => [:ff_inputs_vlds, :din]
  port :clk => [:ff_inputs_vlds, :clk]
  port :rst_l => [:ff_inputs_vlds, :rst_l]
  port [:ff_inputs_vlds, :q] => :ff_inputs_vlds_q

  instance :ff_input_data, DffNs64, SIZE: 128
  port :ff_input_data_din => [:ff_input_data, :din]
  port :clk => [:ff_input_data, :clk]
  port [:ff_input_data, :q] => :ff_input_data_q

  instance :ff_outputs_vals, DffrlNs, SIZE: 4
  port :ff_outputs_vals_din => [:ff_outputs_vals, :din]
  port :clk => [:ff_outputs_vals, :clk]
  port :rst_l => [:ff_outputs_vals, :rst_l]
  port [:ff_outputs_vals, :q] => :ff_outputs_vals_q

  instance :ff_outputs_data, DffNs65, SIZE: 96
  port :ff_outputs_data_din => [:ff_outputs_data, :din]
  port :clk => [:ff_outputs_data, :clk]
  port [:ff_outputs_data, :q] => :ff_outputs_data_q

  instance :ff_err_intr, DffNs24, SIZE: 2
  port :ff_err_intr_din => [:ff_err_intr, :din]
  port :clk => [:ff_err_intr, :clk]
  port [:ff_err_intr, :q] => :ff_err_intr_q

  instance :ucb_flow_2buf, UcbFlow2buf
  port [:ucb_flow_2buf, :ucb_iob_stall] => :ucb_iob_stall
  port [:ucb_flow_2buf, :rd_req_vld] => :rd_req_vld
  port [:ucb_flow_2buf, :wr_req_vld] => :wr_req_vld
  port [:ucb_flow_2buf, :thr_id_in] => :ucb_flow_2buf_thr_id_in
  port [:ucb_flow_2buf, :buf_id_in] => :ucb_flow_2buf_buf_id_in
  port [:ucb_flow_2buf, :addr_in] => :ucb_flow_2buf_addr_in
  port [:ucb_flow_2buf, :data_in] => :ucb_flow_2buf_data_in
  port [:ucb_flow_2buf, :ack_busy] => :ucb_dram_ack_busy
  port [:ucb_flow_2buf, :int_busy] => :ucb_dram_int_busy
  port [:ucb_flow_2buf, :ucb_iob_vld] => :ucb_iob_vld
  port [:ucb_flow_2buf, :ucb_iob_data] => :ucb_flow_2buf_ucb_iob_data
  port :clk => [:ucb_flow_2buf, :clk]
  port :rst_l => [:ucb_flow_2buf, :rst_l]
  port :iob_ucb_vld => [:ucb_flow_2buf, :iob_ucb_vld]
  port :iob_ucb_data => [:ucb_flow_2buf, :iob_ucb_data]
  port :dram_ucb_req_acpted => [:ucb_flow_2buf, :req_acpted]
  port :dram_ucb_ack_vld => [:ucb_flow_2buf, :rd_ack_vld]
  port :dram_ucb_nack_vld => [:ucb_flow_2buf, :rd_nack_vld]
  port :thr_id_out => [:ucb_flow_2buf, :thr_id_out]
  port :buf_id_out => [:ucb_flow_2buf, :buf_id_out]
  port :ucb_flow_2buf_data128 => [:ucb_flow_2buf, :data128]
  port :dram_ucb_data => [:ucb_flow_2buf, :data_out]
  port :ucb_int_vld => [:ucb_flow_2buf, :int_vld]
  port :ucb_int_typ => [:ucb_flow_2buf, :int_typ]
  port :int_thr_id => [:ucb_flow_2buf, :int_thr_id]
  port :ucb_dev_id => [:ucb_flow_2buf, :dev_id]
  port :ucb_int_stat => [:ucb_flow_2buf, :int_stat]
  port :int_vec => [:ucb_flow_2buf, :int_vec]
  port :iob_ucb_stall => [:ucb_flow_2buf, :iob_ucb_stall]

  instance :ff_req_pend, DffrleNs28, SIZE: 1
  port :ff_req_pend_din => [:ff_req_pend, :din]
  port :ff_req_pend_rst_l => [:ff_req_pend, :rst_l]
  port :ucb_req_pend_en => [:ff_req_pend, :en]
  port :clk => [:ff_req_pend, :clk]
  port [:ff_req_pend, :q] => :ucb_req_pend

  instance :ff_wr_ack_d1, DffrlNs20, SIZE: 1
  port :ucb_wr_req_vld => [:ff_wr_ack_d1, :din]
  port :clk => [:ff_wr_ack_d1, :clk]
  port :rst_l => [:ff_wr_ack_d1, :rst_l]
  port [:ff_wr_ack_d1, :q] => :ucb_wr_req_ack

  instance :ff_thr_id, DffeNs55, SIZE: 8
  port :ff_thr_id_din => [:ff_thr_id, :din]
  port :rd_req_vld => [:ff_thr_id, :en]
  port :clk => [:ff_thr_id, :clk]
  port [:ff_thr_id, :q] => :ff_thr_id_q

  behavior do
    ucb_rd_wr_addr <= cat(addr_in[31..14], lit(0, width: 2), addr_in[11..0])
    ucb_wr_req_vld0 <= ((wr_req_vld & (addr_in[39..32] == lit(151, width: 8))) & (addr_in[13] == lit(0, width: 1)))
    ucb_wr_req_vld1 <= ((wr_req_vld & (addr_in[39..32] == lit(151, width: 8))) & (addr_in[13] == lit(1, width: 1)))
    ucb_rd_req_vld0 <= (((rd_req_vld & (addr_in[39..32] == lit(151, width: 8))) & (addr_in[13] == lit(0, width: 1))) & (~ucb_req_pend))
    ucb_rd_req_vld1 <= (((rd_req_vld & (addr_in[39..32] == lit(151, width: 8))) & (addr_in[13] == lit(1, width: 1))) & (~ucb_req_pend))
    dram_ucb_req_acpted <= ((~ucb_req_pend) & (((ucb_rd_req_vld0 | ucb_rd_req_vld1) | ucb_wr_req_vld0) | ucb_wr_req_vld1))
    dram_ucb_ack_vld <= ((ucb_ack_vld0 | ucb_ack_vld1) & (~ucb_dram_ack_busy))
    dram_ucb_nack_vld <= ((ucb_nack_vld0 | ucb_nack_vld1) & (~ucb_dram_ack_busy))
    dram_ucb_data <= mux(ucb_ack_vld0, ucb_data0, ucb_data1)
    ucb_req_pend_en <= (((ucb_wr_req_vld0 | ucb_wr_req_vld1) | ucb_rd_req_vld0) | ucb_rd_req_vld1)
    ucb_req_pend_reset <= ((((((~rst_l) | ucb_ack_vld0) | ucb_ack_vld1) | ucb_wr_req_ack) | ucb_nack_vld0) | ucb_nack_vld1)
    ucb_wr_req_vld <= (ucb_wr_req_vld0 | ucb_wr_req_vld1)
    ucb_int_vld <= ((ucb_err_intr0 | ucb_err_intr1) & (~ucb_dram_int_busy))
    ucb_dev_id <= lit(1, width: 9)
    ucb_int_typ <= lit(8, width: 4)
    ucb_int_stat <= lit(0, width: 32)
    int_thr_id <= lit(0, width: 6)
    int_vec <= lit(0, width: 6)
    ddr_clk_tr <= (ucb_trig0 | ucb_trig1)
    ucb_l2if_selfrsh <= ff_test_signals_q
    ff_trig_signals_din <= cat(l2if_ucb_trig0, l2if_ucb_trig1)
    ucb_trig1 <= ff_trig_signals_q[0]
    ucb_trig0 <= ff_trig_signals_q[1]
    ff_inputs_vlds_din <= cat(dram_ucb_ack_vld0, dram_ucb_ack_vld1, dram_ucb_nack_vld0, dram_ucb_nack_vld1)
    ucb_nack_vld1 <= ff_inputs_vlds_q[0]
    ucb_nack_vld0 <= ff_inputs_vlds_q[1]
    ucb_ack_vld1 <= ff_inputs_vlds_q[2]
    ucb_ack_vld0 <= ff_inputs_vlds_q[3]
    ff_input_data_din <= cat(dram_ucb_data0, dram_ucb_data1)
    ucb_data1 <= ff_input_data_q[63..0]
    ucb_data0 <= ff_input_data_q[127..64]
    ff_outputs_vals_din <= cat(ucb_rd_req_vld0, ucb_rd_req_vld1, ucb_wr_req_vld0, ucb_wr_req_vld1)
    ucb_dram_wr_req_vld1 <= ff_outputs_vals_q[0]
    ucb_dram_wr_req_vld0 <= ff_outputs_vals_q[1]
    ucb_dram_rd_req_vld1 <= ff_outputs_vals_q[2]
    ucb_dram_rd_req_vld0 <= ff_outputs_vals_q[3]
    ff_outputs_data_din <= cat(ucb_rd_wr_addr, ucb_data_in)
    ucb_dram_data <= ff_outputs_data_q[63..0]
    ucb_dram_addr <= ff_outputs_data_q[95..64]
    ff_err_intr_din <= cat(l2if_err_intr0, l2if_err_intr1)
    ucb_err_intr1 <= ff_err_intr_q[0]
    ucb_err_intr0 <= ff_err_intr_q[1]
    thr_id_in <= ucb_flow_2buf_thr_id_in
    buf_id_in <= ucb_flow_2buf_buf_id_in
    addr_in <= ucb_flow_2buf_addr_in
    ucb_data_in <= ucb_flow_2buf_data_in
    ucb_iob_data <= ucb_flow_2buf_ucb_iob_data
    ucb_flow_2buf_data128 <= lit(0, width: 1)
    ff_req_pend_din <= lit(1, width: 1)
    ff_req_pend_rst_l <= (~ucb_req_pend_reset)
    ff_thr_id_din <= cat(thr_id_in, buf_id_in)
    buf_id_out <= ff_thr_id_q[1..0]
    thr_id_out <= ff_thr_id_q[7..2]
  end
end

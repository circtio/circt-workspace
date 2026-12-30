# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i_fctrl.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i_fctrl.v:42 (fixed configuration)
class C2iFctrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i_fctrl"
  end

  output :iob_pcx_stall_pq
  output :io_mondo_data_wr
  output :mondo_data_bypass_d1
  output :mondo_addr_creg_mdata0_dec_d1
  output :mondo_addr_creg_mdata1_dec_d1
  output :mondo_addr_creg_mbusy_dec_d1
  output :cpu_mondo_rd_d1
  output :tap_mondo_rd_d1
  output :cpu_mondo_rd_d2
  output :cpu_mondo_addr_invld_d2
  output :mondo_data_addr_p0_d1, width: 5
  output :cpu_buf_tail_f, width: 5
  output :cpu_mondo_wr_d2
  output :tap_mondo_acc_addr_invld_d2_f
  output :tap_mondo_acc_seq_d2_f
  output :mondo_data_addr_p0, width: 5
  output :mondo_data_addr_p1, width: 5
  output :mondo_data0_wr_lo_l
  output :mondo_data0_wr_hi_l
  output :mondo_data1_wr_lo_l
  output :mondo_data1_wr_hi_l
  output :mondo_source_wr_l
  output :mondo_busy_addr_p0, width: 5
  output :mondo_busy_addr_p1, width: 5
  output :mondo_busy_addr_p2, width: 5
  output :mondo_busy_wr_p1
  output :mondo_busy_wr_p2
  output :cpu_buf_wr_l
  output :cpu_buf_tail_ptr, width: 4
  input :cpu_rst_l
  input :cpu_clk
  input :tx_sync
  input :rx_sync
  input :pcx_iob_data_rdy_px2
  input :pcx_iob_vld
  input :pcx_iob_req, width: 5
  input :pcx_iob_addr, width: 40
  input :pcx_iob_cputhr, width: 5
  input :cpu_buf_head_s, width: 5
  input :int_buf_hit_hwm
  input :io_mondo_data_wr_s
  input :io_mondo_data_wr_addr_s, width: 5
  input :tap_mondo_acc_addr_s, width: 40
  input :tap_mondo_acc_seq_s
  input :tap_mondo_wr_s

  wire :pcx_iob_data_rdy
  wire :cpu_mondo_acc
  wire :cpu_mondo_rd
  wire :cpu_mondo_wr
  wire :cpu_mondo_wr_d1
  wire :cpu_mondo_addr_creg_mdata0_dec
  wire :cpu_mondo_addr_creg_mdata1_dec
  wire :cpu_mondo_addr_creg_mbusy_dec
  wire :cpu_mondo_data_addr, width: 5
  wire :cpu_mondo_addr_invld
  wire :cpu_mondo_addr_creg_mdata0_dec_d1
  wire :cpu_mondo_addr_creg_mdata1_dec_d1
  wire :cpu_mondo_addr_creg_mbusy_dec_d1
  wire :cpu_mondo_addr_invld_d1
  wire :io_mondo_data_addr, width: 5
  wire :tap_mondo_acc_addr, width: 40
  wire :tap_mondo_addr_creg_mdata0_dec
  wire :tap_mondo_addr_creg_mdata1_dec
  wire :tap_mondo_addr_creg_mbusy_dec
  wire :tap_mondo_data_addr, width: 5
  wire :tap_mondo_addr_invld
  wire :tap_mondo_addr_creg_mdata0_dec_d1
  wire :tap_mondo_addr_creg_mdata1_dec_d1
  wire :tap_mondo_addr_creg_mbusy_dec_d1
  wire :tap_mondo_addr_invld_d1
  wire :tap_mondo_addr_invld_d2
  wire :tap_mondo_acc_seq
  wire :tap_mondo_acc_seq_d1
  wire :tap_mondo_acc_seq_d2
  wire :tap_mondo_wr
  wire :tap_mondo_acc
  wire :tap_mondo_rd
  wire :mondo_data0_wr
  wire :mondo_data0_wr_lo
  wire :mondo_data0_wr_hi
  wire :mondo_data1_wr
  wire :mondo_data1_wr_lo
  wire :mondo_data1_wr_hi
  wire :mondo_source_wr
  wire :mondo_data_wr_d1
  wire :mondo_data_addr_p1_d1, width: 5
  wire :cpu_buf_wr
  wire :cpu_buf_tail_plus, width: 5
  wire :cpu_buf_tail, width: 5
  wire :cpu_buf_head, width: 5
  wire :cpu_buf_tail_plus8, width: 5
  wire :cpu_buf_hit_hwm
  wire :tap_mondo_addr_dec_thr_id_in, width: 5
  wire :iob_pcx_stall_pq_ff_din

  instance :pcx_iob_data_rdy_ff, DffrlNs20, SIZE: 1
  port :pcx_iob_data_rdy_px2 => [:pcx_iob_data_rdy_ff, :din]
  port :cpu_clk => [:pcx_iob_data_rdy_ff, :clk]
  port :cpu_rst_l => [:pcx_iob_data_rdy_ff, :rst_l]
  port [:pcx_iob_data_rdy_ff, :q] => :pcx_iob_data_rdy

  instance :cpu_mondo_rd_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_rd => [:cpu_mondo_rd_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_rd_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_rd_d1_ff, :rst_l]
  port [:cpu_mondo_rd_d1_ff, :q] => :cpu_mondo_rd_d1

  instance :cpu_mondo_rd_d2_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_rd_d1 => [:cpu_mondo_rd_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_rd_d2_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_rd_d2_ff, :rst_l]
  port [:cpu_mondo_rd_d2_ff, :q] => :cpu_mondo_rd_d2

  instance :cpu_mondo_wr_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_wr => [:cpu_mondo_wr_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_wr_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_wr_d1_ff, :rst_l]
  port [:cpu_mondo_wr_d1_ff, :q] => :cpu_mondo_wr_d1

  instance :cpu_mondo_wr_d2_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_wr_d1 => [:cpu_mondo_wr_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_wr_d2_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_wr_d2_ff, :rst_l]
  port [:cpu_mondo_wr_d2_ff, :q] => :cpu_mondo_wr_d2

  instance :cpu_mondo_addr_dec, IobdgIntMondoAddrDec
  port [:cpu_mondo_addr_dec, :creg_mdata0_dec] => :cpu_mondo_addr_creg_mdata0_dec
  port [:cpu_mondo_addr_dec, :creg_mdata1_dec] => :cpu_mondo_addr_creg_mdata1_dec
  port [:cpu_mondo_addr_dec, :creg_mbusy_dec] => :cpu_mondo_addr_creg_mbusy_dec
  port [:cpu_mondo_addr_dec, :mondo_data_addr] => :cpu_mondo_data_addr
  port [:cpu_mondo_addr_dec, :addr_invld] => :cpu_mondo_addr_invld
  port :pcx_iob_addr => [:cpu_mondo_addr_dec, :addr_in]
  port :pcx_iob_cputhr => [:cpu_mondo_addr_dec, :thr_id_in]

  instance :cpu_mondo_addr_creg_mdata0_dec_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_addr_creg_mdata0_dec => [:cpu_mondo_addr_creg_mdata0_dec_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_addr_creg_mdata0_dec_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_addr_creg_mdata0_dec_d1_ff, :rst_l]
  port [:cpu_mondo_addr_creg_mdata0_dec_d1_ff, :q] => :cpu_mondo_addr_creg_mdata0_dec_d1

  instance :cpu_mondo_addr_creg_mdata1_dec_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_addr_creg_mdata1_dec => [:cpu_mondo_addr_creg_mdata1_dec_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_addr_creg_mdata1_dec_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_addr_creg_mdata1_dec_d1_ff, :rst_l]
  port [:cpu_mondo_addr_creg_mdata1_dec_d1_ff, :q] => :cpu_mondo_addr_creg_mdata1_dec_d1

  instance :cpu_mondo_addr_creg_mbusy_dec_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_addr_creg_mbusy_dec => [:cpu_mondo_addr_creg_mbusy_dec_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_addr_creg_mbusy_dec_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_addr_creg_mbusy_dec_d1_ff, :rst_l]
  port [:cpu_mondo_addr_creg_mbusy_dec_d1_ff, :q] => :cpu_mondo_addr_creg_mbusy_dec_d1

  instance :cpu_mondo_addr_invld_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_addr_invld => [:cpu_mondo_addr_invld_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_addr_invld_d1_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_addr_invld_d1_ff, :rst_l]
  port [:cpu_mondo_addr_invld_d1_ff, :q] => :cpu_mondo_addr_invld_d1

  instance :cpu_mondo_addr_invld_d2_ff, DffrlNs20, SIZE: 1
  port :cpu_mondo_addr_invld_d1 => [:cpu_mondo_addr_invld_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_addr_invld_d2_ff, :clk]
  port :cpu_rst_l => [:cpu_mondo_addr_invld_d2_ff, :rst_l]
  port [:cpu_mondo_addr_invld_d2_ff, :q] => :cpu_mondo_addr_invld_d2

  instance :io_mondo_data_wr_ff, DffrleNs28, SIZE: 1
  port :io_mondo_data_wr_s => [:io_mondo_data_wr_ff, :din]
  port :cpu_rst_l => [:io_mondo_data_wr_ff, :rst_l]
  port :rx_sync => [:io_mondo_data_wr_ff, :en]
  port :cpu_clk => [:io_mondo_data_wr_ff, :clk]
  port [:io_mondo_data_wr_ff, :q] => :io_mondo_data_wr

  instance :io_mondo_data_addr_ff, DffeNs46, SIZE: 5
  port :io_mondo_data_wr_addr_s => [:io_mondo_data_addr_ff, :din]
  port :rx_sync => [:io_mondo_data_addr_ff, :en]
  port :cpu_clk => [:io_mondo_data_addr_ff, :clk]
  port [:io_mondo_data_addr_ff, :q] => :io_mondo_data_addr

  instance :tap_mondo_acc_addr_ff, DffeNs35, SIZE: 40
  port :tap_mondo_acc_addr_s => [:tap_mondo_acc_addr_ff, :din]
  port :rx_sync => [:tap_mondo_acc_addr_ff, :en]
  port :cpu_clk => [:tap_mondo_acc_addr_ff, :clk]
  port [:tap_mondo_acc_addr_ff, :q] => :tap_mondo_acc_addr

  instance :tap_mondo_addr_dec, IobdgIntMondoAddrDec
  port [:tap_mondo_addr_dec, :creg_mdata0_dec] => :tap_mondo_addr_creg_mdata0_dec
  port [:tap_mondo_addr_dec, :creg_mdata1_dec] => :tap_mondo_addr_creg_mdata1_dec
  port [:tap_mondo_addr_dec, :creg_mbusy_dec] => :tap_mondo_addr_creg_mbusy_dec
  port [:tap_mondo_addr_dec, :mondo_data_addr] => :tap_mondo_data_addr
  port [:tap_mondo_addr_dec, :addr_invld] => :tap_mondo_addr_invld
  port :tap_mondo_acc_addr => [:tap_mondo_addr_dec, :addr_in]
  port :tap_mondo_addr_dec_thr_id_in => [:tap_mondo_addr_dec, :thr_id_in]

  instance :tap_mondo_addr_creg_mdata0_dec_d1_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_addr_creg_mdata0_dec => [:tap_mondo_addr_creg_mdata0_dec_d1_ff, :din]
  port :cpu_rst_l => [:tap_mondo_addr_creg_mdata0_dec_d1_ff, :rst_l]
  port :tap_mondo_acc => [:tap_mondo_addr_creg_mdata0_dec_d1_ff, :en]
  port :cpu_clk => [:tap_mondo_addr_creg_mdata0_dec_d1_ff, :clk]
  port [:tap_mondo_addr_creg_mdata0_dec_d1_ff, :q] => :tap_mondo_addr_creg_mdata0_dec_d1

  instance :tap_mondo_addr_creg_mdata1_dec_d1_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_addr_creg_mdata1_dec => [:tap_mondo_addr_creg_mdata1_dec_d1_ff, :din]
  port :cpu_rst_l => [:tap_mondo_addr_creg_mdata1_dec_d1_ff, :rst_l]
  port :tap_mondo_acc => [:tap_mondo_addr_creg_mdata1_dec_d1_ff, :en]
  port :cpu_clk => [:tap_mondo_addr_creg_mdata1_dec_d1_ff, :clk]
  port [:tap_mondo_addr_creg_mdata1_dec_d1_ff, :q] => :tap_mondo_addr_creg_mdata1_dec_d1

  instance :tap_mondo_addr_creg_mbusy_dec_d1_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_addr_creg_mbusy_dec => [:tap_mondo_addr_creg_mbusy_dec_d1_ff, :din]
  port :cpu_rst_l => [:tap_mondo_addr_creg_mbusy_dec_d1_ff, :rst_l]
  port :tap_mondo_acc => [:tap_mondo_addr_creg_mbusy_dec_d1_ff, :en]
  port :cpu_clk => [:tap_mondo_addr_creg_mbusy_dec_d1_ff, :clk]
  port [:tap_mondo_addr_creg_mbusy_dec_d1_ff, :q] => :tap_mondo_addr_creg_mbusy_dec_d1

  instance :tap_mondo_addr_invld_d1_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_addr_invld => [:tap_mondo_addr_invld_d1_ff, :din]
  port :cpu_rst_l => [:tap_mondo_addr_invld_d1_ff, :rst_l]
  port :tap_mondo_acc => [:tap_mondo_addr_invld_d1_ff, :en]
  port :cpu_clk => [:tap_mondo_addr_invld_d1_ff, :clk]
  port [:tap_mondo_addr_invld_d1_ff, :q] => :tap_mondo_addr_invld_d1

  instance :tap_mondo_addr_invld_d2_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_addr_invld_d1 => [:tap_mondo_addr_invld_d2_ff, :din]
  port :cpu_clk => [:tap_mondo_addr_invld_d2_ff, :clk]
  port :cpu_rst_l => [:tap_mondo_addr_invld_d2_ff, :rst_l]
  port [:tap_mondo_addr_invld_d2_ff, :q] => :tap_mondo_addr_invld_d2

  instance :tap_mondo_acc_addr_invld_d2_f_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_addr_invld_d2 => [:tap_mondo_acc_addr_invld_d2_f_ff, :din]
  port :cpu_rst_l => [:tap_mondo_acc_addr_invld_d2_f_ff, :rst_l]
  port :tx_sync => [:tap_mondo_acc_addr_invld_d2_f_ff, :en]
  port :cpu_clk => [:tap_mondo_acc_addr_invld_d2_f_ff, :clk]
  port [:tap_mondo_acc_addr_invld_d2_f_ff, :q] => :tap_mondo_acc_addr_invld_d2_f

  instance :tap_mondo_acc_seq_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_acc_seq_s => [:tap_mondo_acc_seq_ff, :din]
  port :cpu_rst_l => [:tap_mondo_acc_seq_ff, :rst_l]
  port :rx_sync => [:tap_mondo_acc_seq_ff, :en]
  port :cpu_clk => [:tap_mondo_acc_seq_ff, :clk]
  port [:tap_mondo_acc_seq_ff, :q] => :tap_mondo_acc_seq

  instance :tap_mondo_acc_seq_d1_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_acc_seq => [:tap_mondo_acc_seq_d1_ff, :din]
  port :cpu_rst_l => [:tap_mondo_acc_seq_d1_ff, :rst_l]
  port :tap_mondo_acc => [:tap_mondo_acc_seq_d1_ff, :en]
  port :cpu_clk => [:tap_mondo_acc_seq_d1_ff, :clk]
  port [:tap_mondo_acc_seq_d1_ff, :q] => :tap_mondo_acc_seq_d1

  instance :tap_mondo_acc_seq_d2_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_acc_seq_d1 => [:tap_mondo_acc_seq_d2_ff, :din]
  port :cpu_clk => [:tap_mondo_acc_seq_d2_ff, :clk]
  port :cpu_rst_l => [:tap_mondo_acc_seq_d2_ff, :rst_l]
  port [:tap_mondo_acc_seq_d2_ff, :q] => :tap_mondo_acc_seq_d2

  instance :tap_mondo_acc_seq_d2_f_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_acc_seq_d2 => [:tap_mondo_acc_seq_d2_f_ff, :din]
  port :cpu_rst_l => [:tap_mondo_acc_seq_d2_f_ff, :rst_l]
  port :tx_sync => [:tap_mondo_acc_seq_d2_f_ff, :en]
  port :cpu_clk => [:tap_mondo_acc_seq_d2_f_ff, :clk]
  port [:tap_mondo_acc_seq_d2_f_ff, :q] => :tap_mondo_acc_seq_d2_f

  instance :tap_mondo_wr_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_wr_s => [:tap_mondo_wr_ff, :din]
  port :cpu_rst_l => [:tap_mondo_wr_ff, :rst_l]
  port :rx_sync => [:tap_mondo_wr_ff, :en]
  port :cpu_clk => [:tap_mondo_wr_ff, :clk]
  port [:tap_mondo_wr_ff, :q] => :tap_mondo_wr

  instance :tap_mondo_rd_d1_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_rd => [:tap_mondo_rd_d1_ff, :din]
  port :cpu_clk => [:tap_mondo_rd_d1_ff, :clk]
  port :cpu_rst_l => [:tap_mondo_rd_d1_ff, :rst_l]
  port [:tap_mondo_rd_d1_ff, :q] => :tap_mondo_rd_d1

  instance :mondo_data_wr_d1_ff, DffrlNs20, SIZE: 1
  port :io_mondo_data_wr => [:mondo_data_wr_d1_ff, :din]
  port :cpu_clk => [:mondo_data_wr_d1_ff, :clk]
  port :cpu_rst_l => [:mondo_data_wr_d1_ff, :rst_l]
  port [:mondo_data_wr_d1_ff, :q] => :mondo_data_wr_d1

  instance :mondo_data_addr_p0_d1_ff, DffNs45, SIZE: 5
  port :mondo_data_addr_p0 => [:mondo_data_addr_p0_d1_ff, :din]
  port :cpu_clk => [:mondo_data_addr_p0_d1_ff, :clk]
  port [:mondo_data_addr_p0_d1_ff, :q] => :mondo_data_addr_p0_d1

  instance :mondo_data_addr_p1_d1_ff, DffNs45, SIZE: 5
  port :mondo_data_addr_p1 => [:mondo_data_addr_p1_d1_ff, :din]
  port :cpu_clk => [:mondo_data_addr_p1_d1_ff, :clk]
  port [:mondo_data_addr_p1_d1_ff, :q] => :mondo_data_addr_p1_d1

  instance :cpu_buf_tail_ff, DffrleNs30, SIZE: 5
  port :cpu_buf_tail_plus => [:cpu_buf_tail_ff, :din]
  port :cpu_rst_l => [:cpu_buf_tail_ff, :rst_l]
  port :cpu_buf_wr => [:cpu_buf_tail_ff, :en]
  port :cpu_clk => [:cpu_buf_tail_ff, :clk]
  port [:cpu_buf_tail_ff, :q] => :cpu_buf_tail

  instance :cpu_buf_tail_f_ff, DffrleNs30, SIZE: 5
  port :cpu_buf_tail => [:cpu_buf_tail_f_ff, :din]
  port :cpu_rst_l => [:cpu_buf_tail_f_ff, :rst_l]
  port :tx_sync => [:cpu_buf_tail_f_ff, :en]
  port :cpu_clk => [:cpu_buf_tail_f_ff, :clk]
  port [:cpu_buf_tail_f_ff, :q] => :cpu_buf_tail_f

  instance :cpu_buf_head_ff, DffrleNs30, SIZE: 5
  port :cpu_buf_head_s => [:cpu_buf_head_ff, :din]
  port :cpu_rst_l => [:cpu_buf_head_ff, :rst_l]
  port :rx_sync => [:cpu_buf_head_ff, :en]
  port :cpu_clk => [:cpu_buf_head_ff, :clk]
  port [:cpu_buf_head_ff, :q] => :cpu_buf_head

  instance :iob_pcx_stall_pq_ff, DffrlNs20, SIZE: 1
  port :iob_pcx_stall_pq_ff_din => [:iob_pcx_stall_pq_ff, :din]
  port :cpu_clk => [:iob_pcx_stall_pq_ff, :clk]
  port :cpu_rst_l => [:iob_pcx_stall_pq_ff, :rst_l]
  port [:iob_pcx_stall_pq_ff, :q] => :iob_pcx_stall_pq

  behavior do
    cpu_mondo_acc <= ((pcx_iob_data_rdy & pcx_iob_vld) & (pcx_iob_addr[39..32] == lit(159, width: 8)))
    cpu_mondo_rd <= (cpu_mondo_acc & (pcx_iob_req == lit(0, width: 5)))
    cpu_mondo_wr <= (cpu_mondo_acc & (pcx_iob_req == lit(1, width: 5)))
    tap_mondo_acc <= (((~cpu_mondo_acc) & (~io_mondo_data_wr)) & (tap_mondo_acc_seq != tap_mondo_acc_seq_d1))
    tap_mondo_rd <= (tap_mondo_acc & (~tap_mondo_wr))
    mondo_addr_creg_mdata0_dec_d1 <= mux(cpu_mondo_rd_d1, cpu_mondo_addr_creg_mdata0_dec_d1, tap_mondo_addr_creg_mdata0_dec_d1)
    mondo_addr_creg_mdata1_dec_d1 <= mux(cpu_mondo_rd_d1, cpu_mondo_addr_creg_mdata1_dec_d1, tap_mondo_addr_creg_mdata1_dec_d1)
    mondo_addr_creg_mbusy_dec_d1 <= mux(cpu_mondo_rd_d1, cpu_mondo_addr_creg_mbusy_dec_d1, tap_mondo_addr_creg_mbusy_dec_d1)
    mondo_data_addr_p0 <= mux(cpu_mondo_acc, cpu_mondo_data_addr, tap_mondo_data_addr)
    mondo_data_addr_p1 <= mux(io_mondo_data_wr, io_mondo_data_addr, tap_mondo_data_addr)
    mondo_data0_wr <= (io_mondo_data_wr | ((tap_mondo_acc & tap_mondo_wr) & tap_mondo_addr_creg_mdata0_dec))
    mondo_data0_wr_lo <= (mondo_data0_wr & (~mondo_data_addr_p1[4]))
    mondo_data0_wr_hi <= (mondo_data0_wr & mondo_data_addr_p1[4])
    mondo_data1_wr <= (io_mondo_data_wr | ((tap_mondo_acc & tap_mondo_wr) & tap_mondo_addr_creg_mdata1_dec))
    mondo_data1_wr_lo <= (mondo_data1_wr & (~mondo_data_addr_p1[4]))
    mondo_data1_wr_hi <= (mondo_data1_wr & mondo_data_addr_p1[4])
    mondo_source_wr <= (io_mondo_data_wr | ((tap_mondo_acc & tap_mondo_wr) & tap_mondo_addr_creg_mbusy_dec))
    mondo_data0_wr_lo_l <= (~mondo_data0_wr_lo)
    mondo_data0_wr_hi_l <= (~mondo_data0_wr_hi)
    mondo_data1_wr_lo_l <= (~mondo_data1_wr_lo)
    mondo_data1_wr_hi_l <= (~mondo_data1_wr_hi)
    mondo_source_wr_l <= (~mondo_source_wr)
    mondo_data_bypass_d1 <= (mondo_data_wr_d1 & (mondo_data_addr_p0_d1 == mondo_data_addr_p1_d1))
    mondo_busy_addr_p0 <= mondo_data_addr_p0
    mondo_busy_addr_p1 <= mondo_data_addr_p1
    mondo_busy_addr_p2 <= cpu_mondo_data_addr
    mondo_busy_wr_p1 <= (io_mondo_data_wr | ((tap_mondo_acc & tap_mondo_wr) & tap_mondo_addr_creg_mbusy_dec))
    mondo_busy_wr_p2 <= ((cpu_mondo_acc & cpu_mondo_wr) & cpu_mondo_addr_creg_mbusy_dec)
    cpu_buf_wr <= ((pcx_iob_data_rdy & pcx_iob_vld) & (~(cpu_mondo_rd | cpu_mondo_wr)))
    cpu_buf_wr_l <= (~cpu_buf_wr)
    cpu_buf_tail_plus <= (cpu_buf_tail + lit(1, width: 5)).resize(5)
    cpu_buf_tail_ptr <= cpu_buf_tail[3..0]
    cpu_buf_tail_plus8 <= (cpu_buf_tail + lit(8, width: 5)).resize(5)
    cpu_buf_hit_hwm <= (((cpu_buf_tail_plus8[4] != cpu_buf_head[4]) & cpu_buf_tail_plus8[3..0].uge(cpu_buf_head[3..0])) | ((cpu_buf_tail_plus8[4] == cpu_buf_head[4]) & cpu_buf_tail_plus8[3..0].ule(cpu_buf_head[3..0])))
    tap_mondo_addr_dec_thr_id_in <= lit(0, width: 5)
    iob_pcx_stall_pq_ff_din <= (cpu_buf_hit_hwm | int_buf_hit_hwm)
  end
end

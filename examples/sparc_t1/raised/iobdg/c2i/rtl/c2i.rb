# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i.v:42 (fixed configuration)
class C2i < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i"
  end

  output :wr_ack_io_buf_din, width: 153
  output :ucb_buf_acpt
  output :tap_mondo_dout_d2_f, width: 64
  output :tap_mondo_acc_seq_d2_f
  output :tap_mondo_acc_addr_invld_d2_f
  output :srvc_wr_ack
  output :rd_nack_ucb_sel
  output :mondo_source_wr_l
  output :mondo_source_din, width: 5
  output :mondo_data_addr_p1, width: 5
  output :mondo_data_addr_p0, width: 5
  output :mondo_data1_wr_lo_l
  output :mondo_data1_wr_hi_l
  output :mondo_data1_din_lo, width: 65
  output :mondo_data1_din_hi, width: 65
  output :mondo_data0_wr_lo_l
  output :mondo_data0_wr_hi_l
  output :mondo_data0_din_lo, width: 65
  output :mondo_data0_din_hi, width: 65
  output :mondo_busy_wr_p2
  output :mondo_busy_wr_p1
  output :mondo_busy_din_p2
  output :mondo_busy_din_p1
  output :mondo_busy_addr_p2, width: 5
  output :mondo_busy_addr_p1, width: 5
  output :mondo_busy_addr_p0, width: 5
  output :iob_tap_stall
  output :iob_pcx_stall_pq
  output :iob_man_ucb_sel
  output :iob_jbi_spi_vld
  output :iob_jbi_spi_data, width: 4
  output :iob_jbi_pio_vld
  output :iob_jbi_pio_data, width: 64
  output :iob_int_ucb_sel
  output :iob_dram13_vld
  output :iob_dram13_data, width: 4
  output :iob_dram02_vld
  output :iob_dram02_data, width: 4
  output :iob_clk_vld
  output :iob_clk_data, width: 4
  output :int_buf_din_raw, width: 160
  output :cpu_mondo_wr_d2
  output :cpu_buf_wr_l
  output :cpu_buf_tail_ptr, width: 4
  output :cpu_buf_rd_l
  output :cpu_buf_head_ptr, width: 4
  output :cpu_buf_din_lo, width: 65
  output :cpu_buf_din_hi, width: 65
  output :c2i_rd_nack_packet, width: 64
  output :c2i_packet_is_wr_req
  output :c2i_packet_is_rd_req
  output :bounce_ucb_sel
  output :cpu_mondo_rd_d2
  output :c2i_packet, width: 128
  output :c2i_packet_vld
  input :tx_sync
  input :tap_mondo_wr_s
  input :tap_mondo_din_s, width: 64
  input :tap_mondo_acc_seq_s
  input :tap_mondo_acc_addr_s, width: 40
  input :tap_iob_vld
  input :tap_iob_data, width: 8
  input :rx_sync
  input :rst_l
  input :rd_nack_ucb_buf_acpt
  input :pcx_iob_data_rdy_px2
  input :pcx_iob_data_px2, width: 124
  input :mondo_source_dout, width: 5
  input :mondo_data1_dout_lo, width: 65
  input :mondo_data1_dout_hi, width: 65
  input :mondo_data0_dout_lo, width: 65
  input :mondo_data0_dout_hi, width: 65
  input :mondo_busy_dout
  input :jbi_iob_spi_stall
  input :jbi_iob_pio_stall
  input :iob_man_ucb_buf_acpt
  input :iob_int_ucb_buf_acpt
  input :io_mondo_source_din_s, width: 5
  input :io_mondo_data_wr_s
  input :io_mondo_data_wr_addr_s, width: 5
  input :io_mondo_data1_din_s, width: 64
  input :io_mondo_data0_din_s, width: 64
  input :io_buf_avail
  input :int_buf_hit_hwm
  input :dram13_iob_stall
  input :dram02_iob_stall
  input :cpu_rst_l
  input :cpu_clk
  input :cpu_buf_dout_lo, width: 65
  input :cpu_buf_dout_hi, width: 65
  input :clk_iob_stall
  input :clk
  input :bounce_ucb_buf_acpt

  wire :c2i_packet_addr, width: 40
  wire :clk_ucb_buf_acpt
  wire :clk_ucb_sel
  wire :cpu_buf_head_s, width: 5
  wire :cpu_buf_rd
  wire :cpu_buf_tail_f, width: 5
  wire :cpu_mondo_addr_invld_d2
  wire :cpu_mondo_rd_d1
  wire :cpu_packet_is_req
  wire :cpu_packet_type, width: 4
  wire :dram0_ucb_buf_acpt
  wire :dram0_ucb_sel
  wire :dram1_ucb_buf_acpt
  wire :dram1_ucb_sel
  wire :io_mondo_data_wr
  wire :iob_tap_busy
  wire :jbi_ucb_buf_acpt
  wire :jbi_ucb_sel
  wire :mondo_addr_creg_mbusy_dec_d1
  wire :mondo_addr_creg_mdata0_dec_d1
  wire :mondo_addr_creg_mdata1_dec_d1
  wire :mondo_data_addr_p0_d1, width: 5
  wire :mondo_data_bypass_d1
  wire :pcx_iob_addr, width: 40
  wire :pcx_iob_cputhr, width: 5
  wire :pcx_iob_req, width: 5
  wire :pcx_iob_vld
  wire :pcx_packet, width: 124
  wire :spi_ucb_buf_acpt
  wire :spi_ucb_sel
  wire :tap_iob_packet, width: 128
  wire :tap_iob_packet_vld
  wire :tap_mondo_rd_d1
  wire :tap_packet, width: 128
  wire :tap_sel
  wire :c2i_fctrl_mondo_data_addr_p0_d1, width: 5
  wire :c2i_fctrl_cpu_buf_tail_f, width: 5
  wire :c2i_fctrl_mondo_data_addr_p0, width: 5
  wire :c2i_fctrl_mondo_data_addr_p1, width: 5
  wire :c2i_fctrl_mondo_busy_addr_p0, width: 5
  wire :c2i_fctrl_mondo_busy_addr_p1, width: 5
  wire :c2i_fctrl_mondo_busy_addr_p2, width: 5
  wire :c2i_fctrl_cpu_buf_tail_ptr, width: 4
  wire :c2i_fdp_pcx_iob_req, width: 5
  wire :c2i_fdp_pcx_iob_addr, width: 40
  wire :c2i_fdp_pcx_iob_cputhr, width: 5
  wire :c2i_fdp_int_buf_din_raw, width: 160
  wire :c2i_fdp_tap_mondo_dout_d2_f, width: 64
  wire :c2i_fdp_mondo_data0_din_lo, width: 65
  wire :c2i_fdp_mondo_data0_din_hi, width: 65
  wire :c2i_fdp_mondo_data1_din_lo, width: 65
  wire :c2i_fdp_mondo_data1_din_hi, width: 65
  wire :c2i_fdp_mondo_source_din, width: 5
  wire :c2i_fdp_cpu_buf_din_lo, width: 65
  wire :c2i_fdp_cpu_buf_din_hi, width: 65
  wire :c2i_sctrl_cpu_packet_type, width: 4
  wire :c2i_sctrl_cpu_buf_head_s, width: 5
  wire :c2i_sctrl_cpu_buf_head_ptr, width: 4
  wire :c2i_sdp_pcx_packet, width: 124
  wire :c2i_sdp_tap_packet, width: 128
  wire :c2i_sdp_c2i_packet_addr, width: 40
  wire :c2i_sdp_c2i_packet, width: 128
  wire :c2i_sdp_c2i_rd_nack_packet, width: 64
  wire :c2i_sdp_wr_ack_io_buf_din, width: 153
  wire :tap_ucb_buf_indata_buf, width: 128
  wire :jbi_ucb_buf_iob_ucb_data, width: 64
  wire :clk_ucb_buf_iob_ucb_data, width: 4
  wire :dram0_ucb_buf_iob_ucb_data, width: 4
  wire :dram1_ucb_buf_iob_ucb_data, width: 4
  wire :spi_ucb_buf_iob_ucb_data, width: 4

  instance :c2i_fctrl, C2iFctrl
  port [:c2i_fctrl, :iob_pcx_stall_pq] => :iob_pcx_stall_pq
  port [:c2i_fctrl, :io_mondo_data_wr] => :io_mondo_data_wr
  port [:c2i_fctrl, :mondo_data_bypass_d1] => :mondo_data_bypass_d1
  port [:c2i_fctrl, :mondo_addr_creg_mdata0_dec_d1] => :mondo_addr_creg_mdata0_dec_d1
  port [:c2i_fctrl, :mondo_addr_creg_mdata1_dec_d1] => :mondo_addr_creg_mdata1_dec_d1
  port [:c2i_fctrl, :mondo_addr_creg_mbusy_dec_d1] => :mondo_addr_creg_mbusy_dec_d1
  port [:c2i_fctrl, :cpu_mondo_rd_d1] => :cpu_mondo_rd_d1
  port [:c2i_fctrl, :tap_mondo_rd_d1] => :tap_mondo_rd_d1
  port [:c2i_fctrl, :cpu_mondo_rd_d2] => :cpu_mondo_rd_d2
  port [:c2i_fctrl, :cpu_mondo_addr_invld_d2] => :cpu_mondo_addr_invld_d2
  port [:c2i_fctrl, :mondo_data_addr_p0_d1] => :c2i_fctrl_mondo_data_addr_p0_d1
  port [:c2i_fctrl, :cpu_buf_tail_f] => :c2i_fctrl_cpu_buf_tail_f
  port [:c2i_fctrl, :cpu_mondo_wr_d2] => :cpu_mondo_wr_d2
  port [:c2i_fctrl, :tap_mondo_acc_addr_invld_d2_f] => :tap_mondo_acc_addr_invld_d2_f
  port [:c2i_fctrl, :tap_mondo_acc_seq_d2_f] => :tap_mondo_acc_seq_d2_f
  port [:c2i_fctrl, :mondo_data_addr_p0] => :c2i_fctrl_mondo_data_addr_p0
  port [:c2i_fctrl, :mondo_data_addr_p1] => :c2i_fctrl_mondo_data_addr_p1
  port [:c2i_fctrl, :mondo_data0_wr_lo_l] => :mondo_data0_wr_lo_l
  port [:c2i_fctrl, :mondo_data0_wr_hi_l] => :mondo_data0_wr_hi_l
  port [:c2i_fctrl, :mondo_data1_wr_lo_l] => :mondo_data1_wr_lo_l
  port [:c2i_fctrl, :mondo_data1_wr_hi_l] => :mondo_data1_wr_hi_l
  port [:c2i_fctrl, :mondo_source_wr_l] => :mondo_source_wr_l
  port [:c2i_fctrl, :mondo_busy_addr_p0] => :c2i_fctrl_mondo_busy_addr_p0
  port [:c2i_fctrl, :mondo_busy_addr_p1] => :c2i_fctrl_mondo_busy_addr_p1
  port [:c2i_fctrl, :mondo_busy_addr_p2] => :c2i_fctrl_mondo_busy_addr_p2
  port [:c2i_fctrl, :mondo_busy_wr_p1] => :mondo_busy_wr_p1
  port [:c2i_fctrl, :mondo_busy_wr_p2] => :mondo_busy_wr_p2
  port [:c2i_fctrl, :cpu_buf_wr_l] => :cpu_buf_wr_l
  port [:c2i_fctrl, :cpu_buf_tail_ptr] => :c2i_fctrl_cpu_buf_tail_ptr
  port :cpu_rst_l => [:c2i_fctrl, :cpu_rst_l]
  port :cpu_clk => [:c2i_fctrl, :cpu_clk]
  port :tx_sync => [:c2i_fctrl, :tx_sync]
  port :rx_sync => [:c2i_fctrl, :rx_sync]
  port :pcx_iob_data_rdy_px2 => [:c2i_fctrl, :pcx_iob_data_rdy_px2]
  port :pcx_iob_vld => [:c2i_fctrl, :pcx_iob_vld]
  port :pcx_iob_req => [:c2i_fctrl, :pcx_iob_req]
  port :pcx_iob_addr => [:c2i_fctrl, :pcx_iob_addr]
  port :pcx_iob_cputhr => [:c2i_fctrl, :pcx_iob_cputhr]
  port :cpu_buf_head_s => [:c2i_fctrl, :cpu_buf_head_s]
  port :int_buf_hit_hwm => [:c2i_fctrl, :int_buf_hit_hwm]
  port :io_mondo_data_wr_s => [:c2i_fctrl, :io_mondo_data_wr_s]
  port :io_mondo_data_wr_addr_s => [:c2i_fctrl, :io_mondo_data_wr_addr_s]
  port :tap_mondo_acc_addr_s => [:c2i_fctrl, :tap_mondo_acc_addr_s]
  port :tap_mondo_acc_seq_s => [:c2i_fctrl, :tap_mondo_acc_seq_s]
  port :tap_mondo_wr_s => [:c2i_fctrl, :tap_mondo_wr_s]

  instance :c2i_fdp, C2iFdp
  port [:c2i_fdp, :pcx_iob_vld] => :pcx_iob_vld
  port [:c2i_fdp, :pcx_iob_req] => :c2i_fdp_pcx_iob_req
  port [:c2i_fdp, :pcx_iob_addr] => :c2i_fdp_pcx_iob_addr
  port [:c2i_fdp, :pcx_iob_cputhr] => :c2i_fdp_pcx_iob_cputhr
  port [:c2i_fdp, :int_buf_din_raw] => :c2i_fdp_int_buf_din_raw
  port [:c2i_fdp, :tap_mondo_dout_d2_f] => :c2i_fdp_tap_mondo_dout_d2_f
  port [:c2i_fdp, :mondo_data0_din_lo] => :c2i_fdp_mondo_data0_din_lo
  port [:c2i_fdp, :mondo_data0_din_hi] => :c2i_fdp_mondo_data0_din_hi
  port [:c2i_fdp, :mondo_data1_din_lo] => :c2i_fdp_mondo_data1_din_lo
  port [:c2i_fdp, :mondo_data1_din_hi] => :c2i_fdp_mondo_data1_din_hi
  port [:c2i_fdp, :mondo_source_din] => :c2i_fdp_mondo_source_din
  port [:c2i_fdp, :mondo_busy_din_p1] => :mondo_busy_din_p1
  port [:c2i_fdp, :mondo_busy_din_p2] => :mondo_busy_din_p2
  port [:c2i_fdp, :cpu_buf_din_lo] => :c2i_fdp_cpu_buf_din_lo
  port [:c2i_fdp, :cpu_buf_din_hi] => :c2i_fdp_cpu_buf_din_hi
  port :cpu_clk => [:c2i_fdp, :cpu_clk]
  port :tx_sync => [:c2i_fdp, :tx_sync]
  port :rx_sync => [:c2i_fdp, :rx_sync]
  port :pcx_iob_data_px2 => [:c2i_fdp, :pcx_iob_data_px2]
  port :io_mondo_data_wr => [:c2i_fdp, :io_mondo_data_wr]
  port :mondo_data_bypass_d1 => [:c2i_fdp, :mondo_data_bypass_d1]
  port :mondo_addr_creg_mdata0_dec_d1 => [:c2i_fdp, :mondo_addr_creg_mdata0_dec_d1]
  port :mondo_addr_creg_mdata1_dec_d1 => [:c2i_fdp, :mondo_addr_creg_mdata1_dec_d1]
  port :mondo_addr_creg_mbusy_dec_d1 => [:c2i_fdp, :mondo_addr_creg_mbusy_dec_d1]
  port :cpu_mondo_rd_d1 => [:c2i_fdp, :cpu_mondo_rd_d1]
  port :tap_mondo_rd_d1 => [:c2i_fdp, :tap_mondo_rd_d1]
  port :cpu_mondo_rd_d2 => [:c2i_fdp, :cpu_mondo_rd_d2]
  port :cpu_mondo_addr_invld_d2 => [:c2i_fdp, :cpu_mondo_addr_invld_d2]
  port :mondo_data_addr_p0_d1 => [:c2i_fdp, :mondo_data_addr_p0_d1]
  port :io_mondo_data0_din_s => [:c2i_fdp, :io_mondo_data0_din_s]
  port :io_mondo_data1_din_s => [:c2i_fdp, :io_mondo_data1_din_s]
  port :io_mondo_source_din_s => [:c2i_fdp, :io_mondo_source_din_s]
  port :tap_mondo_din_s => [:c2i_fdp, :tap_mondo_din_s]
  port :mondo_data0_dout_lo => [:c2i_fdp, :mondo_data0_dout_lo]
  port :mondo_data0_dout_hi => [:c2i_fdp, :mondo_data0_dout_hi]
  port :mondo_data1_dout_lo => [:c2i_fdp, :mondo_data1_dout_lo]
  port :mondo_data1_dout_hi => [:c2i_fdp, :mondo_data1_dout_hi]
  port :mondo_source_dout => [:c2i_fdp, :mondo_source_dout]
  port :mondo_busy_dout => [:c2i_fdp, :mondo_busy_dout]

  instance :c2i_sctrl, C2iSctrl
  port [:c2i_sctrl, :iob_tap_busy] => :iob_tap_busy
  port [:c2i_sctrl, :cpu_buf_rd] => :cpu_buf_rd
  port [:c2i_sctrl, :tap_sel] => :tap_sel
  port [:c2i_sctrl, :cpu_packet_is_req] => :cpu_packet_is_req
  port [:c2i_sctrl, :cpu_packet_type] => :c2i_sctrl_cpu_packet_type
  port [:c2i_sctrl, :cpu_buf_head_s] => :c2i_sctrl_cpu_buf_head_s
  port [:c2i_sctrl, :srvc_wr_ack] => :srvc_wr_ack
  port [:c2i_sctrl, :cpu_buf_head_ptr] => :c2i_sctrl_cpu_buf_head_ptr
  port [:c2i_sctrl, :cpu_buf_rd_l] => :cpu_buf_rd_l
  port [:c2i_sctrl, :c2i_packet_vld] => :c2i_packet_vld
  port [:c2i_sctrl, :c2i_packet_is_rd_req] => :c2i_packet_is_rd_req
  port [:c2i_sctrl, :c2i_packet_is_wr_req] => :c2i_packet_is_wr_req
  port [:c2i_sctrl, :jbi_ucb_sel] => :jbi_ucb_sel
  port [:c2i_sctrl, :clk_ucb_sel] => :clk_ucb_sel
  port [:c2i_sctrl, :dram0_ucb_sel] => :dram0_ucb_sel
  port [:c2i_sctrl, :dram1_ucb_sel] => :dram1_ucb_sel
  port [:c2i_sctrl, :iob_man_ucb_sel] => :iob_man_ucb_sel
  port [:c2i_sctrl, :iob_int_ucb_sel] => :iob_int_ucb_sel
  port [:c2i_sctrl, :spi_ucb_sel] => :spi_ucb_sel
  port [:c2i_sctrl, :bounce_ucb_sel] => :bounce_ucb_sel
  port [:c2i_sctrl, :rd_nack_ucb_sel] => :rd_nack_ucb_sel
  port [:c2i_sctrl, :ucb_buf_acpt] => :ucb_buf_acpt
  port :rst_l => [:c2i_sctrl, :rst_l]
  port :clk => [:c2i_sctrl, :clk]
  port :tap_iob_packet_vld => [:c2i_sctrl, :tap_iob_packet_vld]
  port :pcx_packet => [:c2i_sctrl, :pcx_packet]
  port :tap_packet => [:c2i_sctrl, :tap_packet]
  port :c2i_packet_addr => [:c2i_sctrl, :c2i_packet_addr]
  port :cpu_buf_tail_f => [:c2i_sctrl, :cpu_buf_tail_f]
  port :io_buf_avail => [:c2i_sctrl, :io_buf_avail]
  port :jbi_ucb_buf_acpt => [:c2i_sctrl, :jbi_ucb_buf_acpt]
  port :clk_ucb_buf_acpt => [:c2i_sctrl, :clk_ucb_buf_acpt]
  port :dram0_ucb_buf_acpt => [:c2i_sctrl, :dram0_ucb_buf_acpt]
  port :dram1_ucb_buf_acpt => [:c2i_sctrl, :dram1_ucb_buf_acpt]
  port :iob_man_ucb_buf_acpt => [:c2i_sctrl, :iob_man_ucb_buf_acpt]
  port :iob_int_ucb_buf_acpt => [:c2i_sctrl, :iob_int_ucb_buf_acpt]
  port :spi_ucb_buf_acpt => [:c2i_sctrl, :spi_ucb_buf_acpt]
  port :bounce_ucb_buf_acpt => [:c2i_sctrl, :bounce_ucb_buf_acpt]
  port :rd_nack_ucb_buf_acpt => [:c2i_sctrl, :rd_nack_ucb_buf_acpt]

  instance :c2i_sdp, C2iSdp
  port [:c2i_sdp, :pcx_packet] => :c2i_sdp_pcx_packet
  port [:c2i_sdp, :tap_packet] => :c2i_sdp_tap_packet
  port [:c2i_sdp, :c2i_packet_addr] => :c2i_sdp_c2i_packet_addr
  port [:c2i_sdp, :c2i_packet] => :c2i_sdp_c2i_packet
  port [:c2i_sdp, :c2i_rd_nack_packet] => :c2i_sdp_c2i_rd_nack_packet
  port [:c2i_sdp, :wr_ack_io_buf_din] => :c2i_sdp_wr_ack_io_buf_din
  port :clk => [:c2i_sdp, :clk]
  port :tap_iob_packet => [:c2i_sdp, :tap_iob_packet]
  port :cpu_buf_dout_lo => [:c2i_sdp, :cpu_buf_dout_lo]
  port :cpu_buf_dout_hi => [:c2i_sdp, :cpu_buf_dout_hi]
  port :cpu_buf_rd => [:c2i_sdp, :cpu_buf_rd]
  port :tap_sel => [:c2i_sdp, :tap_sel]
  port :cpu_packet_is_req => [:c2i_sdp, :cpu_packet_is_req]
  port :cpu_packet_type => [:c2i_sdp, :cpu_packet_type]

  instance :tap_ucb_buf, UcbBusIn
  port [:tap_ucb_buf, :stall] => :iob_tap_stall
  port [:tap_ucb_buf, :indata_buf_vld] => :tap_iob_packet_vld
  port [:tap_ucb_buf, :indata_buf] => :tap_ucb_buf_indata_buf
  port :rst_l => [:tap_ucb_buf, :rst_l]
  port :clk => [:tap_ucb_buf, :clk]
  port :tap_iob_vld => [:tap_ucb_buf, :vld]
  port :tap_iob_data => [:tap_ucb_buf, :data]
  port :iob_tap_busy => [:tap_ucb_buf, :stall_a1]

  instance :jbi_ucb_buf, C2iBuf
  port [:jbi_ucb_buf, :ucb_buf_acpt] => :jbi_ucb_buf_acpt
  port [:jbi_ucb_buf, :iob_ucb_vld] => :iob_jbi_pio_vld
  port [:jbi_ucb_buf, :iob_ucb_data] => :jbi_ucb_buf_iob_ucb_data
  port :rst_l => [:jbi_ucb_buf, :rst_l]
  port :clk => [:jbi_ucb_buf, :clk]
  port :c2i_packet_vld => [:jbi_ucb_buf, :c2i_packet_vld]
  port :jbi_ucb_sel => [:jbi_ucb_buf, :ucb_sel]
  port :c2i_packet => [:jbi_ucb_buf, :c2i_packet]
  port :jbi_iob_pio_stall => [:jbi_ucb_buf, :ucb_iob_stall]

  instance :clk_ucb_buf, C2iBuf18
  port [:clk_ucb_buf, :ucb_buf_acpt] => :clk_ucb_buf_acpt
  port [:clk_ucb_buf, :iob_ucb_vld] => :iob_clk_vld
  port [:clk_ucb_buf, :iob_ucb_data] => :clk_ucb_buf_iob_ucb_data
  port :rst_l => [:clk_ucb_buf, :rst_l]
  port :clk => [:clk_ucb_buf, :clk]
  port :c2i_packet_vld => [:clk_ucb_buf, :c2i_packet_vld]
  port :clk_ucb_sel => [:clk_ucb_buf, :ucb_sel]
  port :c2i_packet => [:clk_ucb_buf, :c2i_packet]
  port :clk_iob_stall => [:clk_ucb_buf, :ucb_iob_stall]

  instance :dram0_ucb_buf, C2iBuf18
  port [:dram0_ucb_buf, :ucb_buf_acpt] => :dram0_ucb_buf_acpt
  port [:dram0_ucb_buf, :iob_ucb_vld] => :iob_dram02_vld
  port [:dram0_ucb_buf, :iob_ucb_data] => :dram0_ucb_buf_iob_ucb_data
  port :rst_l => [:dram0_ucb_buf, :rst_l]
  port :clk => [:dram0_ucb_buf, :clk]
  port :c2i_packet_vld => [:dram0_ucb_buf, :c2i_packet_vld]
  port :dram0_ucb_sel => [:dram0_ucb_buf, :ucb_sel]
  port :c2i_packet => [:dram0_ucb_buf, :c2i_packet]
  port :dram02_iob_stall => [:dram0_ucb_buf, :ucb_iob_stall]

  instance :dram1_ucb_buf, C2iBuf18
  port [:dram1_ucb_buf, :ucb_buf_acpt] => :dram1_ucb_buf_acpt
  port [:dram1_ucb_buf, :iob_ucb_vld] => :iob_dram13_vld
  port [:dram1_ucb_buf, :iob_ucb_data] => :dram1_ucb_buf_iob_ucb_data
  port :rst_l => [:dram1_ucb_buf, :rst_l]
  port :clk => [:dram1_ucb_buf, :clk]
  port :c2i_packet_vld => [:dram1_ucb_buf, :c2i_packet_vld]
  port :dram1_ucb_sel => [:dram1_ucb_buf, :ucb_sel]
  port :c2i_packet => [:dram1_ucb_buf, :c2i_packet]
  port :dram13_iob_stall => [:dram1_ucb_buf, :ucb_iob_stall]

  instance :spi_ucb_buf, C2iBuf18
  port [:spi_ucb_buf, :ucb_buf_acpt] => :spi_ucb_buf_acpt
  port [:spi_ucb_buf, :iob_ucb_vld] => :iob_jbi_spi_vld
  port [:spi_ucb_buf, :iob_ucb_data] => :spi_ucb_buf_iob_ucb_data
  port :rst_l => [:spi_ucb_buf, :rst_l]
  port :clk => [:spi_ucb_buf, :clk]
  port :c2i_packet_vld => [:spi_ucb_buf, :c2i_packet_vld]
  port :spi_ucb_sel => [:spi_ucb_buf, :ucb_sel]
  port :c2i_packet => [:spi_ucb_buf, :c2i_packet]
  port :jbi_iob_spi_stall => [:spi_ucb_buf, :ucb_iob_stall]

  behavior do
    mondo_data_addr_p0_d1 <= c2i_fctrl_mondo_data_addr_p0_d1
    cpu_buf_tail_f <= c2i_fctrl_cpu_buf_tail_f
    mondo_data_addr_p0 <= c2i_fctrl_mondo_data_addr_p0
    mondo_data_addr_p1 <= c2i_fctrl_mondo_data_addr_p1
    mondo_busy_addr_p0 <= c2i_fctrl_mondo_busy_addr_p0
    mondo_busy_addr_p1 <= c2i_fctrl_mondo_busy_addr_p1
    mondo_busy_addr_p2 <= c2i_fctrl_mondo_busy_addr_p2
    cpu_buf_tail_ptr <= c2i_fctrl_cpu_buf_tail_ptr
    pcx_iob_req <= c2i_fdp_pcx_iob_req
    pcx_iob_addr <= c2i_fdp_pcx_iob_addr
    pcx_iob_cputhr <= c2i_fdp_pcx_iob_cputhr
    int_buf_din_raw <= c2i_fdp_int_buf_din_raw
    tap_mondo_dout_d2_f <= c2i_fdp_tap_mondo_dout_d2_f
    mondo_data0_din_lo <= c2i_fdp_mondo_data0_din_lo
    mondo_data0_din_hi <= c2i_fdp_mondo_data0_din_hi
    mondo_data1_din_lo <= c2i_fdp_mondo_data1_din_lo
    mondo_data1_din_hi <= c2i_fdp_mondo_data1_din_hi
    mondo_source_din <= c2i_fdp_mondo_source_din
    cpu_buf_din_lo <= c2i_fdp_cpu_buf_din_lo
    cpu_buf_din_hi <= c2i_fdp_cpu_buf_din_hi
    cpu_packet_type <= c2i_sctrl_cpu_packet_type
    cpu_buf_head_s <= c2i_sctrl_cpu_buf_head_s
    cpu_buf_head_ptr <= c2i_sctrl_cpu_buf_head_ptr
    pcx_packet <= c2i_sdp_pcx_packet
    tap_packet <= c2i_sdp_tap_packet
    c2i_packet_addr <= c2i_sdp_c2i_packet_addr
    c2i_packet <= c2i_sdp_c2i_packet
    c2i_rd_nack_packet <= c2i_sdp_c2i_rd_nack_packet
    wr_ack_io_buf_din <= c2i_sdp_wr_ack_io_buf_din
    tap_iob_packet <= tap_ucb_buf_indata_buf
    iob_jbi_pio_data <= jbi_ucb_buf_iob_ucb_data
    iob_clk_data <= clk_ucb_buf_iob_ucb_data
    iob_dram02_data <= dram0_ucb_buf_iob_ucb_data
    iob_dram13_data <= dram1_ucb_buf_iob_ucb_data
    iob_jbi_spi_data <= spi_ucb_buf_iob_ucb_data
  end
end

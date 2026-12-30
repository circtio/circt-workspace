# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c.v:41 (fixed configuration)
class I2c < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c"
  end

  output :rd_nack_rd
  output :iob_tap_vld
  output :iob_tap_data, width: 8
  output :iob_man_int_rd
  output :iob_man_ack_rd
  output :iob_jbi_spi_stall
  output :iob_jbi_pio_stall
  output :iob_jbi_mondo_nack
  output :iob_jbi_mondo_ack
  output :iob_int_ack_rd
  output :iob_dram13_stall
  output :iob_dram02_stall
  output :iob_cpx_req_cq, width: 8
  output :iob_cpx_data_ca, width: 145
  output :iob_clk_stall
  output :io_mondo_source_din_s, width: 5
  output :io_mondo_data_wr_s
  output :io_mondo_data_wr_addr_s, width: 5
  output :io_mondo_data1_din_s, width: 64
  output :io_mondo_data0_din_s, width: 64
  output :io_intman_addr, width: 2
  output :io_buf_wr
  output :io_buf_tail_ptr, width: 4
  output :io_buf_head_ptr, width: 4
  output :io_buf_din_raw, width: 160
  output :io_buf_avail
  output :int_srvcd
  output :int_buf_wr
  output :int_buf_tail_ptr, width: 4
  output :int_buf_hit_hwm
  output :int_buf_head_ptr, width: 4
  output :bounce_ack_rd
  output :int_srvcd_d1
  input :wr_ack_io_buf_din, width: 153
  input :tx_sync
  input :tap_iob_stall
  input :srvc_wr_ack
  input :rx_sync
  input :rst_l
  input :rd_nack_vld
  input :rd_nack_packet, width: 64
  input :mondo_busy_vec_f, width: 32
  input :jbi_iob_spi_vld
  input :jbi_iob_spi_data, width: 4
  input :jbi_iob_pio_vld
  input :jbi_iob_pio_data, width: 16
  input :jbi_iob_mondo_vld
  input :jbi_iob_mondo_data, width: 8
  input :iob_man_int_vld
  input :iob_man_int_packet, width: 64
  input :iob_man_ack_vld
  input :iob_man_ack_packet, width: 128
  input :iob_int_ack_vld
  input :iob_int_ack_packet, width: 128
  input :io_buf_dout_raw, width: 160
  input :int_vec_dout_raw, width: 15
  input :int_cpu_dout_raw, width: 15
  input :int_buf_dout_raw, width: 160
  input :first_availcore, width: 8
  input :dram13_iob_vld
  input :dram13_iob_data, width: 4
  input :dram02_iob_vld
  input :dram02_iob_data, width: 4
  input :creg_jintv_vec, width: 6
  input :creg_intctrl_mask
  input :cpx_iob_grant_cx2, width: 8
  input :cpu_rst_l
  input :cpu_mondo_wr_d2
  input :cpu_mondo_rd_d2
  input :cpu_intman_acc
  input :cpu_intctrl_acc
  input :cpu_clk
  input :clk_iob_vld
  input :clk_iob_data, width: 4
  input :clk
  input :bounce_ack_vld
  input :bounce_ack_packet, width: 128

  wire :ack_packet_d1, width: 192
  wire :ack_sel, width: 9
  wire :ack_srvcd_d1
  wire :clk_ack_packet, width: 128
  wire :clk_ack_rd
  wire :clk_ack_vld
  wire :clk_int_packet, width: 64
  wire :clk_int_rd
  wire :clk_int_vld
  wire :dram0_ack_packet, width: 128
  wire :dram0_ack_rd
  wire :dram0_ack_vld
  wire :dram0_int_packet, width: 64
  wire :dram0_int_rd
  wire :dram0_int_vld
  wire :dram1_ack_packet, width: 128
  wire :dram1_ack_rd
  wire :dram1_ack_vld
  wire :dram1_int_packet, width: 64
  wire :dram1_int_rd
  wire :dram1_int_vld
  wire :int_buf_cpx_req, width: 8
  wire :int_buf_rd
  wire :int_buf_sel_next
  wire :int_sel, width: 9
  wire :io_buf_cpx_req, width: 8
  wire :io_buf_head_f, width: 5
  wire :io_buf_rd
  wire :io_buf_sel_next
  wire :io_buf_tail_s, width: 5
  wire :iob_cpx_req_next, width: 8
  wire :iob_tap_packet, width: 128
  wire :iob_tap_packet_vld
  wire :jbi_ack_packet, width: 192
  wire :jbi_ack_rd
  wire :jbi_ack_vld
  wire :jbi_int_packet, width: 64
  wire :jbi_int_rd
  wire :jbi_int_vld
  wire :jbi_mondo_data0, width: 64
  wire :jbi_mondo_data1, width: 64
  wire :jbi_mondo_rd
  wire :jbi_mondo_source, width: 5
  wire :jbi_mondo_target, width: 5
  wire :jbi_mondo_vld
  wire :mondo_srvcd_d1
  wire :spi_ack_packet, width: 128
  wire :spi_ack_rd
  wire :spi_ack_vld
  wire :spi_int_packet, width: 64
  wire :spi_int_rd
  wire :spi_int_vld
  wire :tap_iob_busy
  wire :i2c_fctrl_io_buf_head_f, width: 5
  wire :i2c_fctrl_int_buf_tail_ptr, width: 4
  wire :i2c_fctrl_int_buf_head_ptr, width: 4
  wire :i2c_fctrl_io_buf_head_ptr, width: 4
  wire :i2c_fdp_iob_cpx_req_cq, width: 8
  wire :i2c_fdp_iob_cpx_data_ca, width: 145
  wire :i2c_fdp_int_buf_cpx_req, width: 8
  wire :i2c_fdp_io_buf_cpx_req, width: 8
  wire :i2c_fdp_iob_cpx_req_next, width: 8
  wire :i2c_sctrl_int_sel, width: 9
  wire :i2c_sctrl_ack_sel, width: 9
  wire :i2c_sctrl_io_buf_tail_s, width: 5
  wire :i2c_sctrl_io_buf_tail_ptr, width: 4
  wire :i2c_sdp_io_mondo_data_wr_addr_s, width: 5
  wire :i2c_sdp_io_mondo_data0_din_s, width: 64
  wire :i2c_sdp_io_mondo_data1_din_s, width: 64
  wire :i2c_sdp_io_mondo_source_din_s, width: 5
  wire :i2c_sdp_io_intman_addr, width: 2
  wire :i2c_sdp_ack_packet_d1, width: 192
  wire :i2c_sdp_io_buf_din_raw, width: 160
  wire :i2c_sdp_iob_tap_packet, width: 128
  wire :tap_ucb_buf_data, width: 8
  wire :tap_ucb_buf_outdata_vec_in, width: 16
  wire :jbi_ucb_buf_req_ack_obj, width: 192
  wire :jbi_ucb_buf_int_obj, width: 64
  wire :clk_ucb_buf_req_ack_obj, width: 128
  wire :clk_ucb_buf_int_obj, width: 64
  wire :dram0_ucb_buf_req_ack_obj, width: 128
  wire :dram0_ucb_buf_int_obj, width: 64
  wire :dram1_ucb_buf_req_ack_obj, width: 128
  wire :dram1_ucb_buf_int_obj, width: 64
  wire :spi_ucb_buf_req_ack_obj, width: 128
  wire :spi_ucb_buf_int_obj, width: 64
  wire :jbus_mondo_buf_mondo_data0, width: 64
  wire :jbus_mondo_buf_mondo_data1, width: 64
  wire :jbus_mondo_buf_mondo_target, width: 5
  wire :jbus_mondo_buf_mondo_source, width: 5

  instance :i2c_fctrl, I2cFctrl
  port [:i2c_fctrl, :int_buf_sel_next] => :int_buf_sel_next
  port [:i2c_fctrl, :io_buf_sel_next] => :io_buf_sel_next
  port [:i2c_fctrl, :int_buf_rd] => :int_buf_rd
  port [:i2c_fctrl, :io_buf_rd] => :io_buf_rd
  port [:i2c_fctrl, :int_buf_hit_hwm] => :int_buf_hit_hwm
  port [:i2c_fctrl, :io_buf_head_f] => :i2c_fctrl_io_buf_head_f
  port [:i2c_fctrl, :int_buf_wr] => :int_buf_wr
  port [:i2c_fctrl, :int_buf_tail_ptr] => :i2c_fctrl_int_buf_tail_ptr
  port [:i2c_fctrl, :int_buf_head_ptr] => :i2c_fctrl_int_buf_head_ptr
  port [:i2c_fctrl, :io_buf_head_ptr] => :i2c_fctrl_io_buf_head_ptr
  port :cpu_rst_l => [:i2c_fctrl, :cpu_rst_l]
  port :cpu_clk => [:i2c_fctrl, :cpu_clk]
  port :tx_sync => [:i2c_fctrl, :tx_sync]
  port :rx_sync => [:i2c_fctrl, :rx_sync]
  port :cpx_iob_grant_cx2 => [:i2c_fctrl, :cpx_iob_grant_cx2]
  port :int_buf_cpx_req => [:i2c_fctrl, :int_buf_cpx_req]
  port :io_buf_cpx_req => [:i2c_fctrl, :io_buf_cpx_req]
  port :iob_cpx_req_next => [:i2c_fctrl, :iob_cpx_req_next]
  port :cpu_mondo_rd_d2 => [:i2c_fctrl, :cpu_mondo_rd_d2]
  port :cpu_mondo_wr_d2 => [:i2c_fctrl, :cpu_mondo_wr_d2]
  port :io_buf_tail_s => [:i2c_fctrl, :io_buf_tail_s]

  instance :i2c_fdp, I2cFdp
  port [:i2c_fdp, :iob_cpx_req_cq] => :i2c_fdp_iob_cpx_req_cq
  port [:i2c_fdp, :iob_cpx_data_ca] => :i2c_fdp_iob_cpx_data_ca
  port [:i2c_fdp, :int_buf_cpx_req] => :i2c_fdp_int_buf_cpx_req
  port [:i2c_fdp, :io_buf_cpx_req] => :i2c_fdp_io_buf_cpx_req
  port [:i2c_fdp, :iob_cpx_req_next] => :i2c_fdp_iob_cpx_req_next
  port :cpu_clk => [:i2c_fdp, :cpu_clk]
  port :rx_sync => [:i2c_fdp, :rx_sync]
  port :int_buf_sel_next => [:i2c_fdp, :int_buf_sel_next]
  port :io_buf_sel_next => [:i2c_fdp, :io_buf_sel_next]
  port :int_buf_rd => [:i2c_fdp, :int_buf_rd]
  port :io_buf_rd => [:i2c_fdp, :io_buf_rd]
  port :int_buf_dout_raw => [:i2c_fdp, :int_buf_dout_raw]
  port :io_buf_dout_raw => [:i2c_fdp, :io_buf_dout_raw]

  instance :i2c_sctrl, I2cSctrl
  port [:i2c_sctrl, :jbi_mondo_rd] => :jbi_mondo_rd
  port [:i2c_sctrl, :jbi_int_rd] => :jbi_int_rd
  port [:i2c_sctrl, :clk_int_rd] => :clk_int_rd
  port [:i2c_sctrl, :dram0_int_rd] => :dram0_int_rd
  port [:i2c_sctrl, :dram1_int_rd] => :dram1_int_rd
  port [:i2c_sctrl, :iob_man_int_rd] => :iob_man_int_rd
  port [:i2c_sctrl, :spi_int_rd] => :spi_int_rd
  port [:i2c_sctrl, :jbi_ack_rd] => :jbi_ack_rd
  port [:i2c_sctrl, :clk_ack_rd] => :clk_ack_rd
  port [:i2c_sctrl, :dram0_ack_rd] => :dram0_ack_rd
  port [:i2c_sctrl, :dram1_ack_rd] => :dram1_ack_rd
  port [:i2c_sctrl, :iob_man_ack_rd] => :iob_man_ack_rd
  port [:i2c_sctrl, :iob_int_ack_rd] => :iob_int_ack_rd
  port [:i2c_sctrl, :spi_ack_rd] => :spi_ack_rd
  port [:i2c_sctrl, :bounce_ack_rd] => :bounce_ack_rd
  port [:i2c_sctrl, :rd_nack_rd] => :rd_nack_rd
  port [:i2c_sctrl, :int_sel] => :i2c_sctrl_int_sel
  port [:i2c_sctrl, :ack_sel] => :i2c_sctrl_ack_sel
  port [:i2c_sctrl, :mondo_srvcd_d1] => :mondo_srvcd_d1
  port [:i2c_sctrl, :int_srvcd_d1] => :int_srvcd_d1
  port [:i2c_sctrl, :ack_srvcd_d1] => :ack_srvcd_d1
  port [:i2c_sctrl, :io_buf_tail_s] => :i2c_sctrl_io_buf_tail_s
  port [:i2c_sctrl, :io_mondo_data_wr_s] => :io_mondo_data_wr_s
  port [:i2c_sctrl, :io_buf_avail] => :io_buf_avail
  port [:i2c_sctrl, :int_srvcd] => :int_srvcd
  port [:i2c_sctrl, :io_buf_wr] => :io_buf_wr
  port [:i2c_sctrl, :io_buf_tail_ptr] => :i2c_sctrl_io_buf_tail_ptr
  port [:i2c_sctrl, :iob_tap_packet_vld] => :iob_tap_packet_vld
  port [:i2c_sctrl, :iob_jbi_mondo_ack] => :iob_jbi_mondo_ack
  port [:i2c_sctrl, :iob_jbi_mondo_nack] => :iob_jbi_mondo_nack
  port :rst_l => [:i2c_sctrl, :rst_l]
  port :clk => [:i2c_sctrl, :clk]
  port :jbi_mondo_vld => [:i2c_sctrl, :jbi_mondo_vld]
  port :jbi_mondo_target => [:i2c_sctrl, :jbi_mondo_target]
  port :spi_int_vld => [:i2c_sctrl, :spi_int_vld]
  port :iob_man_int_vld => [:i2c_sctrl, :iob_man_int_vld]
  port :dram1_int_vld => [:i2c_sctrl, :dram1_int_vld]
  port :dram0_int_vld => [:i2c_sctrl, :dram0_int_vld]
  port :clk_int_vld => [:i2c_sctrl, :clk_int_vld]
  port :jbi_int_vld => [:i2c_sctrl, :jbi_int_vld]
  port :rd_nack_vld => [:i2c_sctrl, :rd_nack_vld]
  port :bounce_ack_vld => [:i2c_sctrl, :bounce_ack_vld]
  port :spi_ack_vld => [:i2c_sctrl, :spi_ack_vld]
  port :iob_int_ack_vld => [:i2c_sctrl, :iob_int_ack_vld]
  port :iob_man_ack_vld => [:i2c_sctrl, :iob_man_ack_vld]
  port :dram1_ack_vld => [:i2c_sctrl, :dram1_ack_vld]
  port :dram0_ack_vld => [:i2c_sctrl, :dram0_ack_vld]
  port :clk_ack_vld => [:i2c_sctrl, :clk_ack_vld]
  port :jbi_ack_vld => [:i2c_sctrl, :jbi_ack_vld]
  port :ack_packet_d1 => [:i2c_sctrl, :ack_packet_d1]
  port :io_buf_head_f => [:i2c_sctrl, :io_buf_head_f]
  port :mondo_busy_vec_f => [:i2c_sctrl, :mondo_busy_vec_f]
  port :srvc_wr_ack => [:i2c_sctrl, :srvc_wr_ack]
  port :cpu_intman_acc => [:i2c_sctrl, :cpu_intman_acc]
  port :cpu_intctrl_acc => [:i2c_sctrl, :cpu_intctrl_acc]
  port :creg_intctrl_mask => [:i2c_sctrl, :creg_intctrl_mask]
  port :tap_iob_busy => [:i2c_sctrl, :tap_iob_busy]

  instance :i2c_sdp, I2cSdp
  port [:i2c_sdp, :io_mondo_data_wr_addr_s] => :i2c_sdp_io_mondo_data_wr_addr_s
  port [:i2c_sdp, :io_mondo_data0_din_s] => :i2c_sdp_io_mondo_data0_din_s
  port [:i2c_sdp, :io_mondo_data1_din_s] => :i2c_sdp_io_mondo_data1_din_s
  port [:i2c_sdp, :io_mondo_source_din_s] => :i2c_sdp_io_mondo_source_din_s
  port [:i2c_sdp, :io_intman_addr] => :i2c_sdp_io_intman_addr
  port [:i2c_sdp, :ack_packet_d1] => :i2c_sdp_ack_packet_d1
  port [:i2c_sdp, :io_buf_din_raw] => :i2c_sdp_io_buf_din_raw
  port [:i2c_sdp, :iob_tap_packet] => :i2c_sdp_iob_tap_packet
  port :clk => [:i2c_sdp, :clk]
  port :jbi_mondo_data0 => [:i2c_sdp, :jbi_mondo_data0]
  port :jbi_mondo_data1 => [:i2c_sdp, :jbi_mondo_data1]
  port :jbi_mondo_target => [:i2c_sdp, :jbi_mondo_target]
  port :jbi_mondo_source => [:i2c_sdp, :jbi_mondo_source]
  port :jbi_int_packet => [:i2c_sdp, :jbi_int_packet]
  port :clk_int_packet => [:i2c_sdp, :clk_int_packet]
  port :dram0_int_packet => [:i2c_sdp, :dram0_int_packet]
  port :dram1_int_packet => [:i2c_sdp, :dram1_int_packet]
  port :iob_man_int_packet => [:i2c_sdp, :iob_man_int_packet]
  port :spi_int_packet => [:i2c_sdp, :spi_int_packet]
  port :jbi_ack_packet => [:i2c_sdp, :jbi_ack_packet]
  port :clk_ack_packet => [:i2c_sdp, :clk_ack_packet]
  port :dram0_ack_packet => [:i2c_sdp, :dram0_ack_packet]
  port :dram1_ack_packet => [:i2c_sdp, :dram1_ack_packet]
  port :iob_man_ack_packet => [:i2c_sdp, :iob_man_ack_packet]
  port :iob_int_ack_packet => [:i2c_sdp, :iob_int_ack_packet]
  port :spi_ack_packet => [:i2c_sdp, :spi_ack_packet]
  port :bounce_ack_packet => [:i2c_sdp, :bounce_ack_packet]
  port :rd_nack_packet => [:i2c_sdp, :rd_nack_packet]
  port :int_vec_dout_raw => [:i2c_sdp, :int_vec_dout_raw]
  port :int_cpu_dout_raw => [:i2c_sdp, :int_cpu_dout_raw]
  port :int_sel => [:i2c_sdp, :int_sel]
  port :ack_sel => [:i2c_sdp, :ack_sel]
  port :mondo_srvcd_d1 => [:i2c_sdp, :mondo_srvcd_d1]
  port :int_srvcd_d1 => [:i2c_sdp, :int_srvcd_d1]
  port :ack_srvcd_d1 => [:i2c_sdp, :ack_srvcd_d1]
  port :wr_ack_io_buf_din => [:i2c_sdp, :wr_ack_io_buf_din]
  port :creg_jintv_vec => [:i2c_sdp, :creg_jintv_vec]
  port :first_availcore => [:i2c_sdp, :first_availcore]

  instance :tap_ucb_buf, UcbBusOut
  port [:tap_ucb_buf, :vld] => :iob_tap_vld
  port [:tap_ucb_buf, :data] => :tap_ucb_buf_data
  port [:tap_ucb_buf, :outdata_buf_busy] => :tap_iob_busy
  port :clk => [:tap_ucb_buf, :clk]
  port :rst_l => [:tap_ucb_buf, :rst_l]
  port :tap_iob_stall => [:tap_ucb_buf, :stall]
  port :iob_tap_packet => [:tap_ucb_buf, :outdata_buf_in]
  port :tap_ucb_buf_outdata_vec_in => [:tap_ucb_buf, :outdata_vec_in]
  port :iob_tap_packet_vld => [:tap_ucb_buf, :outdata_buf_wr]

  instance :jbi_ucb_buf, I2cBuf
  port [:jbi_ucb_buf, :iob_ucb_stall] => :iob_jbi_pio_stall
  port [:jbi_ucb_buf, :req_ack_obj] => :jbi_ucb_buf_req_ack_obj
  port [:jbi_ucb_buf, :req_ack_vld] => :jbi_ack_vld
  port [:jbi_ucb_buf, :int_obj] => :jbi_ucb_buf_int_obj
  port [:jbi_ucb_buf, :int_vld] => :jbi_int_vld
  port :rst_l => [:jbi_ucb_buf, :rst_l]
  port :clk => [:jbi_ucb_buf, :clk]
  port :jbi_iob_pio_vld => [:jbi_ucb_buf, :ucb_iob_vld]
  port :jbi_iob_pio_data => [:jbi_ucb_buf, :ucb_iob_data]
  port :jbi_ack_rd => [:jbi_ucb_buf, :rd_req_ack_dbl_buf]
  port :jbi_int_rd => [:jbi_ucb_buf, :rd_int_dbl_buf]

  instance :clk_ucb_buf, I2cBuf19
  port [:clk_ucb_buf, :iob_ucb_stall] => :iob_clk_stall
  port [:clk_ucb_buf, :req_ack_obj] => :clk_ucb_buf_req_ack_obj
  port [:clk_ucb_buf, :req_ack_vld] => :clk_ack_vld
  port [:clk_ucb_buf, :int_obj] => :clk_ucb_buf_int_obj
  port [:clk_ucb_buf, :int_vld] => :clk_int_vld
  port :rst_l => [:clk_ucb_buf, :rst_l]
  port :clk => [:clk_ucb_buf, :clk]
  port :clk_iob_vld => [:clk_ucb_buf, :ucb_iob_vld]
  port :clk_iob_data => [:clk_ucb_buf, :ucb_iob_data]
  port :clk_ack_rd => [:clk_ucb_buf, :rd_req_ack_dbl_buf]
  port :clk_int_rd => [:clk_ucb_buf, :rd_int_dbl_buf]

  instance :dram0_ucb_buf, I2cBuf19
  port [:dram0_ucb_buf, :iob_ucb_stall] => :iob_dram02_stall
  port [:dram0_ucb_buf, :req_ack_obj] => :dram0_ucb_buf_req_ack_obj
  port [:dram0_ucb_buf, :req_ack_vld] => :dram0_ack_vld
  port [:dram0_ucb_buf, :int_obj] => :dram0_ucb_buf_int_obj
  port [:dram0_ucb_buf, :int_vld] => :dram0_int_vld
  port :rst_l => [:dram0_ucb_buf, :rst_l]
  port :clk => [:dram0_ucb_buf, :clk]
  port :dram02_iob_vld => [:dram0_ucb_buf, :ucb_iob_vld]
  port :dram02_iob_data => [:dram0_ucb_buf, :ucb_iob_data]
  port :dram0_ack_rd => [:dram0_ucb_buf, :rd_req_ack_dbl_buf]
  port :dram0_int_rd => [:dram0_ucb_buf, :rd_int_dbl_buf]

  instance :dram1_ucb_buf, I2cBuf19
  port [:dram1_ucb_buf, :iob_ucb_stall] => :iob_dram13_stall
  port [:dram1_ucb_buf, :req_ack_obj] => :dram1_ucb_buf_req_ack_obj
  port [:dram1_ucb_buf, :req_ack_vld] => :dram1_ack_vld
  port [:dram1_ucb_buf, :int_obj] => :dram1_ucb_buf_int_obj
  port [:dram1_ucb_buf, :int_vld] => :dram1_int_vld
  port :rst_l => [:dram1_ucb_buf, :rst_l]
  port :clk => [:dram1_ucb_buf, :clk]
  port :dram13_iob_vld => [:dram1_ucb_buf, :ucb_iob_vld]
  port :dram13_iob_data => [:dram1_ucb_buf, :ucb_iob_data]
  port :dram1_ack_rd => [:dram1_ucb_buf, :rd_req_ack_dbl_buf]
  port :dram1_int_rd => [:dram1_ucb_buf, :rd_int_dbl_buf]

  instance :spi_ucb_buf, I2cBuf19
  port [:spi_ucb_buf, :iob_ucb_stall] => :iob_jbi_spi_stall
  port [:spi_ucb_buf, :req_ack_obj] => :spi_ucb_buf_req_ack_obj
  port [:spi_ucb_buf, :req_ack_vld] => :spi_ack_vld
  port [:spi_ucb_buf, :int_obj] => :spi_ucb_buf_int_obj
  port [:spi_ucb_buf, :int_vld] => :spi_int_vld
  port :rst_l => [:spi_ucb_buf, :rst_l]
  port :clk => [:spi_ucb_buf, :clk]
  port :jbi_iob_spi_vld => [:spi_ucb_buf, :ucb_iob_vld]
  port :jbi_iob_spi_data => [:spi_ucb_buf, :ucb_iob_data]
  port :spi_ack_rd => [:spi_ucb_buf, :rd_req_ack_dbl_buf]
  port :spi_int_rd => [:spi_ucb_buf, :rd_int_dbl_buf]

  instance :jbus_mondo_buf, IobdgJbusMondoBuf
  port [:jbus_mondo_buf, :mondo_vld] => :jbi_mondo_vld
  port [:jbus_mondo_buf, :mondo_data0] => :jbus_mondo_buf_mondo_data0
  port [:jbus_mondo_buf, :mondo_data1] => :jbus_mondo_buf_mondo_data1
  port [:jbus_mondo_buf, :mondo_target] => :jbus_mondo_buf_mondo_target
  port [:jbus_mondo_buf, :mondo_source] => :jbus_mondo_buf_mondo_source
  port :rst_l => [:jbus_mondo_buf, :rst_l]
  port :clk => [:jbus_mondo_buf, :clk]
  port :jbi_iob_mondo_vld => [:jbus_mondo_buf, :jbi_iob_vld]
  port :jbi_iob_mondo_data => [:jbus_mondo_buf, :jbi_iob_data]
  port :jbi_mondo_rd => [:jbus_mondo_buf, :rd_mondo_buf]

  behavior do
    io_buf_head_f <= i2c_fctrl_io_buf_head_f
    int_buf_tail_ptr <= i2c_fctrl_int_buf_tail_ptr
    int_buf_head_ptr <= i2c_fctrl_int_buf_head_ptr
    io_buf_head_ptr <= i2c_fctrl_io_buf_head_ptr
    iob_cpx_req_cq <= i2c_fdp_iob_cpx_req_cq
    iob_cpx_data_ca <= i2c_fdp_iob_cpx_data_ca
    int_buf_cpx_req <= i2c_fdp_int_buf_cpx_req
    io_buf_cpx_req <= i2c_fdp_io_buf_cpx_req
    iob_cpx_req_next <= i2c_fdp_iob_cpx_req_next
    int_sel <= i2c_sctrl_int_sel
    ack_sel <= i2c_sctrl_ack_sel
    io_buf_tail_s <= i2c_sctrl_io_buf_tail_s
    io_buf_tail_ptr <= i2c_sctrl_io_buf_tail_ptr
    io_mondo_data_wr_addr_s <= i2c_sdp_io_mondo_data_wr_addr_s
    io_mondo_data0_din_s <= i2c_sdp_io_mondo_data0_din_s
    io_mondo_data1_din_s <= i2c_sdp_io_mondo_data1_din_s
    io_mondo_source_din_s <= i2c_sdp_io_mondo_source_din_s
    io_intman_addr <= i2c_sdp_io_intman_addr
    ack_packet_d1 <= i2c_sdp_ack_packet_d1
    io_buf_din_raw <= i2c_sdp_io_buf_din_raw
    iob_tap_packet <= i2c_sdp_iob_tap_packet
    iob_tap_data <= tap_ucb_buf_data
    tap_ucb_buf_outdata_vec_in <= lit(0xffff, width: 16)
    jbi_ack_packet <= jbi_ucb_buf_req_ack_obj
    jbi_int_packet <= jbi_ucb_buf_int_obj
    clk_ack_packet <= clk_ucb_buf_req_ack_obj
    clk_int_packet <= clk_ucb_buf_int_obj
    dram0_ack_packet <= dram0_ucb_buf_req_ack_obj
    dram0_int_packet <= dram0_ucb_buf_int_obj
    dram1_ack_packet <= dram1_ucb_buf_req_ack_obj
    dram1_int_packet <= dram1_ucb_buf_int_obj
    spi_ack_packet <= spi_ucb_buf_req_ack_obj
    spi_int_packet <= spi_ucb_buf_int_obj
    jbi_mondo_data0 <= jbus_mondo_buf_mondo_data0
    jbi_mondo_data1 <= jbus_mondo_buf_mondo_data1
    jbi_mondo_target <= jbus_mondo_buf_mondo_target
    jbi_mondo_source <= jbus_mondo_buf_mondo_source
  end
end

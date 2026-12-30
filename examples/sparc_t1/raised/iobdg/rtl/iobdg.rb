# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg.v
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

# design/sys/iop/iobdg/rtl/iobdg.v:41 (fixed configuration)
class Iobdg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg"
  end

  input :phase_10ps
  output :iob_pcx_stall_pq
  output :iob_jbi_mondo_nack
  output :iob_jbi_mondo_ack
  output :iob_jbi_dbg_lo_vld
  output :iob_jbi_dbg_lo_data, width: 48
  output :iob_jbi_dbg_hi_vld
  output :iob_jbi_dbg_hi_data, width: 48
  output :iob_io_dbg_en
  output :iob_io_dbg_data, width: 40
  output :iob_io_dbg_ck_p, width: 3
  output :iob_io_dbg_ck_n, width: 3
  output :iob_ctu_coreavail, width: 8
  output :iob_cpx_req_cq, width: 8
  output :iob_cpx_data_ca, width: 145
  output :iob_clk_tr
  output :iob_clk_l2_tr
  output :iob_clk_data, width: 4
  output :iob_clk_stall
  output :iob_clk_vld
  output :iob_dram02_data, width: 4
  output :iob_dram02_stall
  output :iob_dram02_vld
  output :iob_dram13_data, width: 4
  output :iob_dram13_stall
  output :iob_dram13_vld
  output :iob_jbi_pio_data, width: 64
  output :iob_jbi_pio_stall
  output :iob_jbi_pio_vld
  output :iob_jbi_spi_data, width: 4
  output :iob_jbi_spi_stall
  output :iob_jbi_spi_vld
  output :iob_tap_data, width: 8
  output :iob_tap_stall
  output :iob_tap_vld
  output :iob_scanout
  input :tap_iob_vld
  input :tap_iob_stall
  input :tap_iob_data, width: 8
  input :pcx_iob_data_rdy_px2
  input :pcx_iob_data_px2, width: 124
  input :l2_dbgbus_23, width: 40
  input :l2_dbgbus_01, width: 40
  input :jbus_grst_l
  input :jbus_gdbginit_l
  input :jbus_gclk
  input :jbus_arst_l
  input :jbus_adbginit_l
  input :jbi_iob_spi_vld
  input :jbi_iob_spi_stall
  input :jbi_iob_spi_data, width: 4
  input :jbi_iob_pio_vld
  input :jbi_iob_pio_stall
  input :jbi_iob_pio_data, width: 16
  input :jbi_iob_mondo_vld
  input :jbi_iob_mondo_data, width: 8
  input :io_trigin
  input :io_temp_trig
  input :global_shift_enable
  input :efc_iob_sernum2_dshift
  input :efc_iob_sernum1_dshift
  input :efc_iob_sernum0_dshift
  input :efc_iob_fusestat_dshift
  input :efc_iob_fuse_data
  input :efc_iob_coreavail_dshift
  input :dram13_iob_vld
  input :dram13_iob_stall
  input :dram13_iob_data, width: 4
  input :dram02_iob_vld
  input :dram02_iob_stall
  input :dram02_iob_data, width: 4
  input :dbg_en_23
  input :dbg_en_01
  input :ctu_tst_short_chain
  input :ctu_tst_scanmode
  input :ctu_tst_scan_disable
  input :ctu_tst_pre_grst_l
  input :ctu_tst_macrotest
  input :ctu_iob_wake_thr
  input :cpx_iob_grant_cx2, width: 8
  input :cmp_grst_l
  input :cmp_gdbginit_l
  input :cmp_gclk
  input :cmp_arst_l
  input :cmp_adbginit_l
  input :clspine_jbus_tx_sync
  input :clspine_jbus_rx_sync
  input :clspine_iob_resetstat_wr
  input :clspine_iob_resetstat, width: 3
  input :clk_iob_vld
  input :clk_iob_stall
  input :clk_iob_jbus_cken
  input :clk_iob_data, width: 4
  input :clk_iob_cmp_cken
  input :efc_iob_fuse_clk1
  input :iob_scanin

  wire :bounce_ack_packet, width: 128
  wire :bounce_ack_rd
  wire :bounce_ack_vld
  wire :bounce_ucb_buf_acpt
  wire :bounce_ucb_sel
  wire :c2i_packet, width: 128
  wire :c2i_packet_is_rd_req
  wire :c2i_packet_is_wr_req
  wire :c2i_packet_vld
  wire :c2i_rd_nack_packet, width: 64
  wire :cmp_rclk
  wire :cpu_buf_din_hi, width: 65
  wire :cpu_buf_din_lo, width: 65
  wire :cpu_buf_dout_hi, width: 65
  wire :cpu_buf_dout_lo, width: 65
  wire :cpu_buf_head_ptr, width: 4
  wire :cpu_buf_rd_l
  wire :cpu_buf_tail_ptr, width: 4
  wire :cpu_buf_wr_l
  wire :cpu_intctrl_acc
  wire :cpu_intman_acc
  wire :cpu_mondo_rd_d2
  wire :cpu_mondo_wr_d2
  wire :creg_dbg_enet_ctrl, width: 64
  wire :creg_dbg_enet_idleval, width: 64
  wire :creg_dbg_iob_vis_ctrl, width: 64
  wire :creg_dbg_jbus_ctrl, width: 64
  wire :creg_dbg_jbus_hi_cmp0, width: 64
  wire :creg_dbg_jbus_hi_cmp1, width: 64
  wire :creg_dbg_jbus_hi_cnt0, width: 64
  wire :creg_dbg_jbus_hi_cnt1, width: 64
  wire :creg_dbg_jbus_hi_mask0, width: 64
  wire :creg_dbg_jbus_hi_mask1, width: 64
  wire :creg_dbg_jbus_lo_cmp0, width: 64
  wire :creg_dbg_jbus_lo_cmp1, width: 64
  wire :creg_dbg_jbus_lo_cnt0, width: 64
  wire :creg_dbg_jbus_lo_cnt1, width: 64
  wire :creg_dbg_jbus_lo_mask0, width: 64
  wire :creg_dbg_jbus_lo_mask1, width: 64
  wire :creg_dbg_l2_vis_cmpa_s, width: 64
  wire :creg_dbg_l2_vis_cmpb_s, width: 64
  wire :creg_dbg_l2_vis_ctrl, width: 64
  wire :creg_dbg_l2_vis_maska_s, width: 64
  wire :creg_dbg_l2_vis_maskb_s, width: 64
  wire :creg_dbg_l2_vis_trig_delay_s, width: 64
  wire :creg_intctrl_mask
  wire :creg_jintv_vec, width: 6
  wire :creg_margin_16x65, width: 5
  wire :first_availcore, width: 8
  wire :int_buf_din_raw, width: 160
  wire :int_buf_dout_raw, width: 160
  wire :int_buf_head_ptr, width: 4
  wire :int_buf_hit_hwm
  wire :int_buf_tail_ptr, width: 4
  wire :int_buf_wr
  wire :int_cpu_addr, width: 2
  wire :int_cpu_din_raw, width: 15
  wire :int_cpu_dout_raw, width: 15
  wire :int_cpu_wr_l
  wire :int_srvcd
  wire :int_srvcd_d1
  wire :int_vec_addr, width: 2
  wire :int_vec_din_raw, width: 15
  wire :int_vec_dout_raw, width: 15
  wire :int_vec_wr_l
  wire :io_buf_avail
  wire :io_buf_din_raw, width: 160
  wire :io_buf_dout_raw, width: 160
  wire :io_buf_head_ptr, width: 4
  wire :io_buf_tail_ptr, width: 4
  wire :io_buf_wr
  wire :io_intman_addr, width: 2
  wire :io_mondo_data0_din_s, width: 64
  wire :io_mondo_data1_din_s, width: 64
  wire :io_mondo_data_wr_addr_s, width: 5
  wire :io_mondo_data_wr_s
  wire :io_mondo_source_din_s, width: 5
  wire :iob_int_ack_packet, width: 128
  wire :iob_int_ack_rd
  wire :iob_int_ack_vld
  wire :iob_int_ucb_buf_acpt
  wire :iob_int_ucb_sel
  wire :iob_man_ack_packet, width: 128
  wire :iob_man_ack_rd
  wire :iob_man_ack_vld
  wire :iob_man_int_packet, width: 64
  wire :iob_man_int_rd
  wire :iob_man_int_vld
  wire :iob_man_ucb_buf_acpt
  wire :iob_man_ucb_sel
  wire :jbus_rclk
  wire :l2_vis_armin
  wire :l2_vis_buf_din_hi, width: 65
  wire :l2_vis_buf_din_lo, width: 65
  wire :l2_vis_buf_dout_hi, width: 65
  wire :l2_vis_buf_dout_lo, width: 65
  wire :l2_vis_buf_head_ptr, width: 5
  wire :l2_vis_buf_rd_hi_l
  wire :l2_vis_buf_rd_lo_l
  wire :l2_vis_buf_tail_ptr, width: 5
  wire :l2_vis_buf_wr_hi_l
  wire :l2_vis_buf_wr_lo_l
  wire :mem_bypass
  wire :mondo_busy_addr_p0, width: 5
  wire :mondo_busy_addr_p1, width: 5
  wire :mondo_busy_addr_p2, width: 5
  wire :mondo_busy_din_p1
  wire :mondo_busy_din_p2
  wire :mondo_busy_dout
  wire :mondo_busy_vec_f, width: 32
  wire :mondo_busy_wr_p1
  wire :mondo_busy_wr_p2
  wire :mondo_data0_din_hi, width: 65
  wire :mondo_data0_din_lo, width: 65
  wire :mondo_data0_dout_hi, width: 65
  wire :mondo_data0_dout_lo, width: 65
  wire :mondo_data0_wr_hi_l
  wire :mondo_data0_wr_lo_l
  wire :mondo_data1_din_hi, width: 65
  wire :mondo_data1_din_lo, width: 65
  wire :mondo_data1_dout_hi, width: 65
  wire :mondo_data1_dout_lo, width: 65
  wire :mondo_data1_wr_hi_l
  wire :mondo_data1_wr_lo_l
  wire :mondo_data_addr_p0, width: 5
  wire :mondo_data_addr_p1, width: 5
  wire :mondo_source_din, width: 5
  wire :mondo_source_dout, width: 5
  wire :mondo_source_wr_l
  wire :rd_nack_packet, width: 64
  wire :rd_nack_rd
  wire :rd_nack_ucb_buf_acpt
  wire :rd_nack_ucb_sel
  wire :rd_nack_vld
  wire :rst_l
  wire :rst_tri_en
  wire :sehold
  wire :srvc_wr_ack
  wire :tap_mondo_acc_addr_invld_d2_f
  wire :tap_mondo_acc_addr_s, width: 40
  wire :tap_mondo_acc_seq_d2_f
  wire :tap_mondo_acc_seq_s
  wire :tap_mondo_din_s, width: 64
  wire :tap_mondo_dout_d2_f, width: 64
  wire :tap_mondo_wr_s
  wire :ucb_buf_acpt
  wire :wr_ack_io_buf_din, width: 153
  wire :cmp_pre_rst_l
  wire :cmp_rst_l
  wire :pre_rx_sync
  wire :pre_tx_sync
  wire :rx_sync
  wire :tx_sync
  wire :efuse_rclk
  wire :se
  wire :so_0
  wire :long_chain_so_0
  wire :short_chain_so_0
  wire :testmode_l
  wire :bw_clk_cl_iobdg_cmp_si
  wire :bw_clk_cl_iobdg_jbus_si
  wire :cluster_header_sync_dram_rx_sync_global
  wire :cluster_header_sync_dram_tx_sync_global
  wire :cluster_header_sync_si
  wire :test_stub_scan_long_chain_so_1
  wire :test_stub_scan_short_chain_so_1
  wire :test_stub_scan_long_chain_so_2
  wire :test_stub_scan_short_chain_so_2
  wire :c2i_wr_ack_io_buf_din, width: 153
  wire :c2i_tap_mondo_dout_d2_f, width: 64
  wire :c2i_mondo_source_din, width: 5
  wire :c2i_mondo_data_addr_p1, width: 5
  wire :c2i_mondo_data_addr_p0, width: 5
  wire :c2i_mondo_data1_din_lo, width: 65
  wire :c2i_mondo_data1_din_hi, width: 65
  wire :c2i_mondo_data0_din_lo, width: 65
  wire :c2i_mondo_data0_din_hi, width: 65
  wire :c2i_mondo_busy_addr_p2, width: 5
  wire :c2i_mondo_busy_addr_p1, width: 5
  wire :c2i_mondo_busy_addr_p0, width: 5
  wire :c2i_iob_jbi_spi_data, width: 4
  wire :c2i_iob_jbi_pio_data, width: 64
  wire :c2i_iob_dram13_data, width: 4
  wire :c2i_iob_dram02_data, width: 4
  wire :c2i_iob_clk_data, width: 4
  wire :c2i_int_buf_din_raw, width: 160
  wire :c2i_cpu_buf_tail_ptr, width: 4
  wire :c2i_cpu_buf_head_ptr, width: 4
  wire :c2i_cpu_buf_din_lo, width: 65
  wire :c2i_cpu_buf_din_hi, width: 65
  wire :c2i_c2i_rd_nack_packet, width: 64
  wire :c2i_c2i_packet, width: 128
  wire :i2c_iob_tap_data, width: 8
  wire :i2c_iob_cpx_req_cq, width: 8
  wire :i2c_iob_cpx_data_ca, width: 145
  wire :i2c_io_mondo_source_din_s, width: 5
  wire :i2c_io_mondo_data_wr_addr_s, width: 5
  wire :i2c_io_mondo_data1_din_s, width: 64
  wire :i2c_io_mondo_data0_din_s, width: 64
  wire :i2c_io_intman_addr, width: 2
  wire :i2c_io_buf_tail_ptr, width: 4
  wire :i2c_io_buf_head_ptr, width: 4
  wire :i2c_io_buf_din_raw, width: 160
  wire :i2c_int_buf_tail_ptr, width: 4
  wire :i2c_int_buf_head_ptr, width: 4
  wire :iobdg_ctrl_tap_mondo_acc_addr_s, width: 40
  wire :iobdg_ctrl_tap_mondo_din_s, width: 64
  wire :iobdg_ctrl_iob_man_int_packet, width: 64
  wire :iobdg_ctrl_iob_man_ack_packet, width: 128
  wire :iobdg_ctrl_iob_int_ack_packet, width: 128
  wire :iobdg_ctrl_bounce_ack_packet, width: 128
  wire :iobdg_ctrl_rd_nack_packet, width: 64
  wire :iobdg_ctrl_creg_jintv_vec, width: 6
  wire :iobdg_ctrl_first_availcore, width: 8
  wire :iobdg_ctrl_iob_ctu_coreavail, width: 8
  wire :iobdg_ctrl_int_vec_addr, width: 2
  wire :iobdg_ctrl_int_vec_din_raw, width: 15
  wire :iobdg_ctrl_int_cpu_addr, width: 2
  wire :iobdg_ctrl_int_cpu_din_raw, width: 15
  wire :iobdg_ctrl_creg_dbg_l2_vis_ctrl, width: 64
  wire :iobdg_ctrl_creg_dbg_l2_vis_maska_s, width: 64
  wire :iobdg_ctrl_creg_dbg_l2_vis_maskb_s, width: 64
  wire :iobdg_ctrl_creg_dbg_l2_vis_cmpa_s, width: 64
  wire :iobdg_ctrl_creg_dbg_l2_vis_cmpb_s, width: 64
  wire :iobdg_ctrl_creg_dbg_l2_vis_trig_delay_s, width: 64
  wire :iobdg_ctrl_creg_dbg_iob_vis_ctrl, width: 64
  wire :iobdg_ctrl_creg_dbg_enet_ctrl, width: 64
  wire :iobdg_ctrl_creg_dbg_enet_idleval, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_ctrl, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_mask0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_mask1, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_cmp0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_cmp1, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_cnt0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_lo_cnt1, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_mask0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_mask1, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_cmp0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_cmp1, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_cnt0, width: 64
  wire :iobdg_ctrl_creg_dbg_jbus_hi_cnt1, width: 64
  wire :iobdg_ctrl_creg_margin_16x65, width: 5
  wire :iobdg_dbg_l2_vis_buf_tail_ptr, width: 5
  wire :iobdg_dbg_l2_vis_buf_head_ptr, width: 5
  wire :iobdg_dbg_l2_vis_buf_din_lo, width: 65
  wire :iobdg_dbg_l2_vis_buf_din_hi, width: 65
  wire :iobdg_dbg_iob_jbi_dbg_lo_data, width: 48
  wire :iobdg_dbg_iob_jbi_dbg_hi_data, width: 48
  wire :iobdg_dbg_iob_io_dbg_data, width: 40
  wire :iobdg_dbg_iob_io_dbg_ck_p, width: 3
  wire :iobdg_dbg_iob_io_dbg_ck_n, width: 3
  wire :cpu_buf_lo_si
  wire :cpu_buf_lo_sun_do, width: 65
  wire :cpu_buf_hi_si
  wire :cpu_buf_hi_sun_do, width: 65
  wire :int_buf_dout, width: 160
  wire :int_buf_word_wen, width: 4
  wire :int_buf_si_w
  wire :int_buf_si_r
  wire :int_buf_read_en
  wire :int_buf_byte_wen, width: 20
  wire :io_buf_dout, width: 160
  wire :io_buf_word_wen, width: 4
  wire :io_buf_si_w
  wire :io_buf_si_r
  wire :io_buf_read_en
  wire :io_buf_byte_wen, width: 20
  wire :int_vec_stat_dout, width: 15
  wire :int_cpu_stat_dout, width: 15
  wire :mondo_data0_lo_csn_rd
  wire :mondo_data0_lo_rd_a, width: 4
  wire :mondo_data0_lo_wr_a, width: 4
  wire :mondo_data0_lo_si
  wire :mondo_data0_lo_sun_do, width: 65
  wire :mondo_data0_hi_csn_rd
  wire :mondo_data0_hi_rd_a, width: 4
  wire :mondo_data0_hi_wr_a, width: 4
  wire :mondo_data0_hi_si
  wire :mondo_data0_hi_sun_do, width: 65
  wire :mondo_data1_lo_csn_rd
  wire :mondo_data1_lo_rd_a, width: 4
  wire :mondo_data1_lo_wr_a, width: 4
  wire :mondo_data1_lo_si
  wire :mondo_data1_lo_sun_do, width: 65
  wire :mondo_data1_hi_csn_rd
  wire :mondo_data1_hi_rd_a, width: 4
  wire :mondo_data1_hi_wr_a, width: 4
  wire :mondo_data1_hi_si
  wire :mondo_data1_hi_sun_do, width: 65
  wire :mondo_source_dout_2, width: 5
  wire :mondo_busy_dout_vec, width: 32
  wire :l2_vis_buf_lo_rd_a, width: 4
  wire :l2_vis_buf_lo_wr_a, width: 4
  wire :l2_vis_buf_lo_si
  wire :l2_vis_buf_lo_sun_do, width: 65
  wire :l2_vis_buf_hi_rd_a, width: 4
  wire :l2_vis_buf_hi_wr_a, width: 4
  wire :l2_vis_buf_hi_si
  wire :l2_vis_buf_hi_sun_do, width: 65

  instance :bw_clk_cl_iobdg_cmp, BwClkClIobdgCmp
  port :phase_10ps => [:bw_clk_cl_iobdg_cmp, :phase_10ps]
  port [:bw_clk_cl_iobdg_cmp, :rclk] => :cmp_rclk
  port [:bw_clk_cl_iobdg_cmp, :cluster_grst_l] => :cmp_pre_rst_l
  port :bw_clk_cl_iobdg_cmp_si => [:bw_clk_cl_iobdg_cmp, :si]
  port :se => [:bw_clk_cl_iobdg_cmp, :se]
  port :cmp_grst_l => [:bw_clk_cl_iobdg_cmp, :grst_l]
  port :cmp_gdbginit_l => [:bw_clk_cl_iobdg_cmp, :gdbginit_l]
  port :cmp_gclk => [:bw_clk_cl_iobdg_cmp, :gclk]
  port :clk_iob_cmp_cken => [:bw_clk_cl_iobdg_cmp, :cluster_cken]
  port :cmp_arst_l => [:bw_clk_cl_iobdg_cmp, :arst_l]
  port :cmp_adbginit_l => [:bw_clk_cl_iobdg_cmp, :adbginit_l]

  instance :cmp_rst_l_ff, DffrlAsyncNs, SIZE: 1
  port :cmp_pre_rst_l => [:cmp_rst_l_ff, :din]
  port :cmp_rclk => [:cmp_rst_l_ff, :clk]
  port :cmp_arst_l => [:cmp_rst_l_ff, :rst_l]
  port [:cmp_rst_l_ff, :q] => :cmp_rst_l

  instance :bw_clk_cl_iobdg_jbus, BwClkClIobdgJbus
  port :phase_10ps => [:bw_clk_cl_iobdg_jbus, :phase_10ps]
  port [:bw_clk_cl_iobdg_jbus, :rclk] => :jbus_rclk
  port [:bw_clk_cl_iobdg_jbus, :cluster_grst_l] => :rst_l
  port :bw_clk_cl_iobdg_jbus_si => [:bw_clk_cl_iobdg_jbus, :si]
  port :se => [:bw_clk_cl_iobdg_jbus, :se]
  port :jbus_grst_l => [:bw_clk_cl_iobdg_jbus, :grst_l]
  port :jbus_gdbginit_l => [:bw_clk_cl_iobdg_jbus, :gdbginit_l]
  port :jbus_gclk => [:bw_clk_cl_iobdg_jbus, :gclk]
  port :clk_iob_jbus_cken => [:bw_clk_cl_iobdg_jbus, :cluster_cken]
  port :jbus_arst_l => [:bw_clk_cl_iobdg_jbus, :arst_l]
  port :jbus_adbginit_l => [:bw_clk_cl_iobdg_jbus, :adbginit_l]

  instance :cluster_header_sync, ClusterHeaderSync
  port [:cluster_header_sync, :jbus_rx_sync_local] => :pre_rx_sync
  port [:cluster_header_sync, :jbus_tx_sync_local] => :pre_tx_sync
  port :cluster_header_sync_dram_rx_sync_global => [:cluster_header_sync, :dram_rx_sync_global]
  port :cluster_header_sync_dram_tx_sync_global => [:cluster_header_sync, :dram_tx_sync_global]
  port :clspine_jbus_rx_sync => [:cluster_header_sync, :jbus_rx_sync_global]
  port :clspine_jbus_tx_sync => [:cluster_header_sync, :jbus_tx_sync_global]
  port :cmp_gclk => [:cluster_header_sync, :cmp_gclk]
  port :cmp_rclk => [:cluster_header_sync, :cmp_rclk]
  port :cluster_header_sync_si => [:cluster_header_sync, :si]
  port :se => [:cluster_header_sync, :se]

  instance :rx_sync_ff, DffNs, SIZE: 1
  port :pre_rx_sync => [:rx_sync_ff, :din]
  port :cmp_rclk => [:rx_sync_ff, :clk]
  port [:rx_sync_ff, :q] => :rx_sync

  instance :tx_sync_ff, DffNs, SIZE: 1
  port :pre_tx_sync => [:tx_sync_ff, :din]
  port :cmp_rclk => [:tx_sync_ff, :clk]
  port [:tx_sync_ff, :q] => :tx_sync

  instance :test_stub_scan, TestStubScan
  port [:test_stub_scan, :mem_write_disable] => :rst_tri_en
  port [:test_stub_scan, :sehold] => :sehold
  port [:test_stub_scan, :se] => :se
  port [:test_stub_scan, :testmode_l] => :testmode_l
  port [:test_stub_scan, :mem_bypass] => :mem_bypass
  port [:test_stub_scan, :so_0] => :so_0
  port :ctu_tst_pre_grst_l => [:test_stub_scan, :ctu_tst_pre_grst_l]
  port :jbus_arst_l => [:test_stub_scan, :arst_l]
  port :global_shift_enable => [:test_stub_scan, :global_shift_enable]
  port :ctu_tst_scan_disable => [:test_stub_scan, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:test_stub_scan, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:test_stub_scan, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:test_stub_scan, :ctu_tst_short_chain]
  port :long_chain_so_0 => [:test_stub_scan, :long_chain_so_0]
  port :short_chain_so_0 => [:test_stub_scan, :short_chain_so_0]
  port :test_stub_scan_long_chain_so_1 => [:test_stub_scan, :long_chain_so_1]
  port :test_stub_scan_short_chain_so_1 => [:test_stub_scan, :short_chain_so_1]
  port :test_stub_scan_long_chain_so_2 => [:test_stub_scan, :long_chain_so_2]
  port :test_stub_scan_short_chain_so_2 => [:test_stub_scan, :short_chain_so_2]

  instance :c2i, C2i
  port [:c2i, :wr_ack_io_buf_din] => :c2i_wr_ack_io_buf_din
  port [:c2i, :ucb_buf_acpt] => :ucb_buf_acpt
  port [:c2i, :tap_mondo_dout_d2_f] => :c2i_tap_mondo_dout_d2_f
  port [:c2i, :tap_mondo_acc_seq_d2_f] => :tap_mondo_acc_seq_d2_f
  port [:c2i, :tap_mondo_acc_addr_invld_d2_f] => :tap_mondo_acc_addr_invld_d2_f
  port [:c2i, :srvc_wr_ack] => :srvc_wr_ack
  port [:c2i, :rd_nack_ucb_sel] => :rd_nack_ucb_sel
  port [:c2i, :mondo_source_wr_l] => :mondo_source_wr_l
  port [:c2i, :mondo_source_din] => :c2i_mondo_source_din
  port [:c2i, :mondo_data_addr_p1] => :c2i_mondo_data_addr_p1
  port [:c2i, :mondo_data_addr_p0] => :c2i_mondo_data_addr_p0
  port [:c2i, :mondo_data1_wr_lo_l] => :mondo_data1_wr_lo_l
  port [:c2i, :mondo_data1_wr_hi_l] => :mondo_data1_wr_hi_l
  port [:c2i, :mondo_data1_din_lo] => :c2i_mondo_data1_din_lo
  port [:c2i, :mondo_data1_din_hi] => :c2i_mondo_data1_din_hi
  port [:c2i, :mondo_data0_wr_lo_l] => :mondo_data0_wr_lo_l
  port [:c2i, :mondo_data0_wr_hi_l] => :mondo_data0_wr_hi_l
  port [:c2i, :mondo_data0_din_lo] => :c2i_mondo_data0_din_lo
  port [:c2i, :mondo_data0_din_hi] => :c2i_mondo_data0_din_hi
  port [:c2i, :mondo_busy_wr_p2] => :mondo_busy_wr_p2
  port [:c2i, :mondo_busy_wr_p1] => :mondo_busy_wr_p1
  port [:c2i, :mondo_busy_din_p2] => :mondo_busy_din_p2
  port [:c2i, :mondo_busy_din_p1] => :mondo_busy_din_p1
  port [:c2i, :mondo_busy_addr_p2] => :c2i_mondo_busy_addr_p2
  port [:c2i, :mondo_busy_addr_p1] => :c2i_mondo_busy_addr_p1
  port [:c2i, :mondo_busy_addr_p0] => :c2i_mondo_busy_addr_p0
  port [:c2i, :iob_tap_stall] => :iob_tap_stall
  port [:c2i, :iob_pcx_stall_pq] => :iob_pcx_stall_pq
  port [:c2i, :iob_man_ucb_sel] => :iob_man_ucb_sel
  port [:c2i, :iob_jbi_spi_vld] => :iob_jbi_spi_vld
  port [:c2i, :iob_jbi_spi_data] => :c2i_iob_jbi_spi_data
  port [:c2i, :iob_jbi_pio_vld] => :iob_jbi_pio_vld
  port [:c2i, :iob_jbi_pio_data] => :c2i_iob_jbi_pio_data
  port [:c2i, :iob_int_ucb_sel] => :iob_int_ucb_sel
  port [:c2i, :iob_dram13_vld] => :iob_dram13_vld
  port [:c2i, :iob_dram13_data] => :c2i_iob_dram13_data
  port [:c2i, :iob_dram02_vld] => :iob_dram02_vld
  port [:c2i, :iob_dram02_data] => :c2i_iob_dram02_data
  port [:c2i, :iob_clk_vld] => :iob_clk_vld
  port [:c2i, :iob_clk_data] => :c2i_iob_clk_data
  port [:c2i, :int_buf_din_raw] => :c2i_int_buf_din_raw
  port [:c2i, :cpu_mondo_wr_d2] => :cpu_mondo_wr_d2
  port [:c2i, :cpu_buf_wr_l] => :cpu_buf_wr_l
  port [:c2i, :cpu_buf_tail_ptr] => :c2i_cpu_buf_tail_ptr
  port [:c2i, :cpu_buf_rd_l] => :cpu_buf_rd_l
  port [:c2i, :cpu_buf_head_ptr] => :c2i_cpu_buf_head_ptr
  port [:c2i, :cpu_buf_din_lo] => :c2i_cpu_buf_din_lo
  port [:c2i, :cpu_buf_din_hi] => :c2i_cpu_buf_din_hi
  port [:c2i, :c2i_rd_nack_packet] => :c2i_c2i_rd_nack_packet
  port [:c2i, :c2i_packet_is_wr_req] => :c2i_packet_is_wr_req
  port [:c2i, :c2i_packet_is_rd_req] => :c2i_packet_is_rd_req
  port [:c2i, :bounce_ucb_sel] => :bounce_ucb_sel
  port [:c2i, :cpu_mondo_rd_d2] => :cpu_mondo_rd_d2
  port [:c2i, :c2i_packet] => :c2i_c2i_packet
  port [:c2i, :c2i_packet_vld] => :c2i_packet_vld
  port :tx_sync => [:c2i, :tx_sync]
  port :tap_mondo_wr_s => [:c2i, :tap_mondo_wr_s]
  port :tap_mondo_din_s => [:c2i, :tap_mondo_din_s]
  port :tap_mondo_acc_seq_s => [:c2i, :tap_mondo_acc_seq_s]
  port :tap_mondo_acc_addr_s => [:c2i, :tap_mondo_acc_addr_s]
  port :tap_iob_vld => [:c2i, :tap_iob_vld]
  port :tap_iob_data => [:c2i, :tap_iob_data]
  port :rx_sync => [:c2i, :rx_sync]
  port :rst_l => [:c2i, :rst_l]
  port :rd_nack_ucb_buf_acpt => [:c2i, :rd_nack_ucb_buf_acpt]
  port :pcx_iob_data_rdy_px2 => [:c2i, :pcx_iob_data_rdy_px2]
  port :pcx_iob_data_px2 => [:c2i, :pcx_iob_data_px2]
  port :mondo_source_dout => [:c2i, :mondo_source_dout]
  port :mondo_data1_dout_lo => [:c2i, :mondo_data1_dout_lo]
  port :mondo_data1_dout_hi => [:c2i, :mondo_data1_dout_hi]
  port :mondo_data0_dout_lo => [:c2i, :mondo_data0_dout_lo]
  port :mondo_data0_dout_hi => [:c2i, :mondo_data0_dout_hi]
  port :mondo_busy_dout => [:c2i, :mondo_busy_dout]
  port :jbi_iob_spi_stall => [:c2i, :jbi_iob_spi_stall]
  port :jbi_iob_pio_stall => [:c2i, :jbi_iob_pio_stall]
  port :iob_man_ucb_buf_acpt => [:c2i, :iob_man_ucb_buf_acpt]
  port :iob_int_ucb_buf_acpt => [:c2i, :iob_int_ucb_buf_acpt]
  port :io_mondo_source_din_s => [:c2i, :io_mondo_source_din_s]
  port :io_mondo_data_wr_s => [:c2i, :io_mondo_data_wr_s]
  port :io_mondo_data_wr_addr_s => [:c2i, :io_mondo_data_wr_addr_s]
  port :io_mondo_data1_din_s => [:c2i, :io_mondo_data1_din_s]
  port :io_mondo_data0_din_s => [:c2i, :io_mondo_data0_din_s]
  port :io_buf_avail => [:c2i, :io_buf_avail]
  port :int_buf_hit_hwm => [:c2i, :int_buf_hit_hwm]
  port :dram13_iob_stall => [:c2i, :dram13_iob_stall]
  port :dram02_iob_stall => [:c2i, :dram02_iob_stall]
  port :cmp_rst_l => [:c2i, :cpu_rst_l]
  port :cmp_rclk => [:c2i, :cpu_clk]
  port :cpu_buf_dout_lo => [:c2i, :cpu_buf_dout_lo]
  port :cpu_buf_dout_hi => [:c2i, :cpu_buf_dout_hi]
  port :clk_iob_stall => [:c2i, :clk_iob_stall]
  port :jbus_rclk => [:c2i, :clk]
  port :bounce_ucb_buf_acpt => [:c2i, :bounce_ucb_buf_acpt]

  instance :i2c, I2c
  port [:i2c, :rd_nack_rd] => :rd_nack_rd
  port [:i2c, :iob_tap_vld] => :iob_tap_vld
  port [:i2c, :iob_tap_data] => :i2c_iob_tap_data
  port [:i2c, :iob_man_int_rd] => :iob_man_int_rd
  port [:i2c, :iob_man_ack_rd] => :iob_man_ack_rd
  port [:i2c, :iob_jbi_spi_stall] => :iob_jbi_spi_stall
  port [:i2c, :iob_jbi_pio_stall] => :iob_jbi_pio_stall
  port [:i2c, :iob_jbi_mondo_nack] => :iob_jbi_mondo_nack
  port [:i2c, :iob_jbi_mondo_ack] => :iob_jbi_mondo_ack
  port [:i2c, :iob_int_ack_rd] => :iob_int_ack_rd
  port [:i2c, :iob_dram13_stall] => :iob_dram13_stall
  port [:i2c, :iob_dram02_stall] => :iob_dram02_stall
  port [:i2c, :iob_cpx_req_cq] => :i2c_iob_cpx_req_cq
  port [:i2c, :iob_cpx_data_ca] => :i2c_iob_cpx_data_ca
  port [:i2c, :iob_clk_stall] => :iob_clk_stall
  port [:i2c, :io_mondo_source_din_s] => :i2c_io_mondo_source_din_s
  port [:i2c, :io_mondo_data_wr_s] => :io_mondo_data_wr_s
  port [:i2c, :io_mondo_data_wr_addr_s] => :i2c_io_mondo_data_wr_addr_s
  port [:i2c, :io_mondo_data1_din_s] => :i2c_io_mondo_data1_din_s
  port [:i2c, :io_mondo_data0_din_s] => :i2c_io_mondo_data0_din_s
  port [:i2c, :io_intman_addr] => :i2c_io_intman_addr
  port [:i2c, :io_buf_wr] => :io_buf_wr
  port [:i2c, :io_buf_tail_ptr] => :i2c_io_buf_tail_ptr
  port [:i2c, :io_buf_head_ptr] => :i2c_io_buf_head_ptr
  port [:i2c, :io_buf_din_raw] => :i2c_io_buf_din_raw
  port [:i2c, :io_buf_avail] => :io_buf_avail
  port [:i2c, :int_srvcd] => :int_srvcd
  port [:i2c, :int_buf_wr] => :int_buf_wr
  port [:i2c, :int_buf_tail_ptr] => :i2c_int_buf_tail_ptr
  port [:i2c, :int_buf_hit_hwm] => :int_buf_hit_hwm
  port [:i2c, :int_buf_head_ptr] => :i2c_int_buf_head_ptr
  port [:i2c, :bounce_ack_rd] => :bounce_ack_rd
  port [:i2c, :int_srvcd_d1] => :int_srvcd_d1
  port :wr_ack_io_buf_din => [:i2c, :wr_ack_io_buf_din]
  port :tx_sync => [:i2c, :tx_sync]
  port :tap_iob_stall => [:i2c, :tap_iob_stall]
  port :srvc_wr_ack => [:i2c, :srvc_wr_ack]
  port :rx_sync => [:i2c, :rx_sync]
  port :rst_l => [:i2c, :rst_l]
  port :rd_nack_vld => [:i2c, :rd_nack_vld]
  port :rd_nack_packet => [:i2c, :rd_nack_packet]
  port :mondo_busy_vec_f => [:i2c, :mondo_busy_vec_f]
  port :jbi_iob_spi_vld => [:i2c, :jbi_iob_spi_vld]
  port :jbi_iob_spi_data => [:i2c, :jbi_iob_spi_data]
  port :jbi_iob_pio_vld => [:i2c, :jbi_iob_pio_vld]
  port :jbi_iob_pio_data => [:i2c, :jbi_iob_pio_data]
  port :jbi_iob_mondo_vld => [:i2c, :jbi_iob_mondo_vld]
  port :jbi_iob_mondo_data => [:i2c, :jbi_iob_mondo_data]
  port :iob_man_int_vld => [:i2c, :iob_man_int_vld]
  port :iob_man_int_packet => [:i2c, :iob_man_int_packet]
  port :iob_man_ack_vld => [:i2c, :iob_man_ack_vld]
  port :iob_man_ack_packet => [:i2c, :iob_man_ack_packet]
  port :iob_int_ack_vld => [:i2c, :iob_int_ack_vld]
  port :iob_int_ack_packet => [:i2c, :iob_int_ack_packet]
  port :io_buf_dout_raw => [:i2c, :io_buf_dout_raw]
  port :int_vec_dout_raw => [:i2c, :int_vec_dout_raw]
  port :int_cpu_dout_raw => [:i2c, :int_cpu_dout_raw]
  port :int_buf_dout_raw => [:i2c, :int_buf_dout_raw]
  port :first_availcore => [:i2c, :first_availcore]
  port :dram13_iob_vld => [:i2c, :dram13_iob_vld]
  port :dram13_iob_data => [:i2c, :dram13_iob_data]
  port :dram02_iob_vld => [:i2c, :dram02_iob_vld]
  port :dram02_iob_data => [:i2c, :dram02_iob_data]
  port :creg_jintv_vec => [:i2c, :creg_jintv_vec]
  port :creg_intctrl_mask => [:i2c, :creg_intctrl_mask]
  port :cpx_iob_grant_cx2 => [:i2c, :cpx_iob_grant_cx2]
  port :cmp_rst_l => [:i2c, :cpu_rst_l]
  port :cpu_mondo_wr_d2 => [:i2c, :cpu_mondo_wr_d2]
  port :cpu_mondo_rd_d2 => [:i2c, :cpu_mondo_rd_d2]
  port :cpu_intman_acc => [:i2c, :cpu_intman_acc]
  port :cpu_intctrl_acc => [:i2c, :cpu_intctrl_acc]
  port :cmp_rclk => [:i2c, :cpu_clk]
  port :clk_iob_vld => [:i2c, :clk_iob_vld]
  port :clk_iob_data => [:i2c, :clk_iob_data]
  port :jbus_rclk => [:i2c, :clk]
  port :bounce_ack_vld => [:i2c, :bounce_ack_vld]
  port :bounce_ack_packet => [:i2c, :bounce_ack_packet]

  instance :iobdg_ctrl, IobdgCtrl
  port [:iobdg_ctrl, :tap_mondo_acc_addr_s] => :iobdg_ctrl_tap_mondo_acc_addr_s
  port [:iobdg_ctrl, :tap_mondo_acc_seq_s] => :tap_mondo_acc_seq_s
  port [:iobdg_ctrl, :tap_mondo_wr_s] => :tap_mondo_wr_s
  port [:iobdg_ctrl, :tap_mondo_din_s] => :iobdg_ctrl_tap_mondo_din_s
  port [:iobdg_ctrl, :iob_man_ucb_buf_acpt] => :iob_man_ucb_buf_acpt
  port [:iobdg_ctrl, :iob_int_ucb_buf_acpt] => :iob_int_ucb_buf_acpt
  port [:iobdg_ctrl, :bounce_ucb_buf_acpt] => :bounce_ucb_buf_acpt
  port [:iobdg_ctrl, :rd_nack_ucb_buf_acpt] => :rd_nack_ucb_buf_acpt
  port [:iobdg_ctrl, :iob_man_int_vld] => :iob_man_int_vld
  port [:iobdg_ctrl, :iob_man_int_packet] => :iobdg_ctrl_iob_man_int_packet
  port [:iobdg_ctrl, :iob_man_ack_vld] => :iob_man_ack_vld
  port [:iobdg_ctrl, :iob_man_ack_packet] => :iobdg_ctrl_iob_man_ack_packet
  port [:iobdg_ctrl, :iob_int_ack_vld] => :iob_int_ack_vld
  port [:iobdg_ctrl, :iob_int_ack_packet] => :iobdg_ctrl_iob_int_ack_packet
  port [:iobdg_ctrl, :bounce_ack_vld] => :bounce_ack_vld
  port [:iobdg_ctrl, :bounce_ack_packet] => :iobdg_ctrl_bounce_ack_packet
  port [:iobdg_ctrl, :rd_nack_vld] => :rd_nack_vld
  port [:iobdg_ctrl, :rd_nack_packet] => :iobdg_ctrl_rd_nack_packet
  port [:iobdg_ctrl, :cpu_intman_acc] => :cpu_intman_acc
  port [:iobdg_ctrl, :cpu_intctrl_acc] => :cpu_intctrl_acc
  port [:iobdg_ctrl, :creg_intctrl_mask] => :creg_intctrl_mask
  port [:iobdg_ctrl, :creg_jintv_vec] => :iobdg_ctrl_creg_jintv_vec
  port [:iobdg_ctrl, :first_availcore] => :iobdg_ctrl_first_availcore
  port [:iobdg_ctrl, :iob_ctu_coreavail] => :iobdg_ctrl_iob_ctu_coreavail
  port [:iobdg_ctrl, :int_vec_addr] => :iobdg_ctrl_int_vec_addr
  port [:iobdg_ctrl, :int_vec_din_raw] => :iobdg_ctrl_int_vec_din_raw
  port [:iobdg_ctrl, :int_vec_wr_l] => :int_vec_wr_l
  port [:iobdg_ctrl, :int_cpu_addr] => :iobdg_ctrl_int_cpu_addr
  port [:iobdg_ctrl, :int_cpu_din_raw] => :iobdg_ctrl_int_cpu_din_raw
  port [:iobdg_ctrl, :int_cpu_wr_l] => :int_cpu_wr_l
  port [:iobdg_ctrl, :creg_dbg_l2_vis_ctrl] => :iobdg_ctrl_creg_dbg_l2_vis_ctrl
  port [:iobdg_ctrl, :creg_dbg_l2_vis_maska_s] => :iobdg_ctrl_creg_dbg_l2_vis_maska_s
  port [:iobdg_ctrl, :creg_dbg_l2_vis_maskb_s] => :iobdg_ctrl_creg_dbg_l2_vis_maskb_s
  port [:iobdg_ctrl, :creg_dbg_l2_vis_cmpa_s] => :iobdg_ctrl_creg_dbg_l2_vis_cmpa_s
  port [:iobdg_ctrl, :creg_dbg_l2_vis_cmpb_s] => :iobdg_ctrl_creg_dbg_l2_vis_cmpb_s
  port [:iobdg_ctrl, :creg_dbg_l2_vis_trig_delay_s] => :iobdg_ctrl_creg_dbg_l2_vis_trig_delay_s
  port [:iobdg_ctrl, :creg_dbg_iob_vis_ctrl] => :iobdg_ctrl_creg_dbg_iob_vis_ctrl
  port [:iobdg_ctrl, :creg_dbg_enet_ctrl] => :iobdg_ctrl_creg_dbg_enet_ctrl
  port [:iobdg_ctrl, :creg_dbg_enet_idleval] => :iobdg_ctrl_creg_dbg_enet_idleval
  port [:iobdg_ctrl, :creg_dbg_jbus_ctrl] => :iobdg_ctrl_creg_dbg_jbus_ctrl
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_mask0] => :iobdg_ctrl_creg_dbg_jbus_lo_mask0
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_mask1] => :iobdg_ctrl_creg_dbg_jbus_lo_mask1
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_cmp0] => :iobdg_ctrl_creg_dbg_jbus_lo_cmp0
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_cmp1] => :iobdg_ctrl_creg_dbg_jbus_lo_cmp1
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_cnt0] => :iobdg_ctrl_creg_dbg_jbus_lo_cnt0
  port [:iobdg_ctrl, :creg_dbg_jbus_lo_cnt1] => :iobdg_ctrl_creg_dbg_jbus_lo_cnt1
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_mask0] => :iobdg_ctrl_creg_dbg_jbus_hi_mask0
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_mask1] => :iobdg_ctrl_creg_dbg_jbus_hi_mask1
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_cmp0] => :iobdg_ctrl_creg_dbg_jbus_hi_cmp0
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_cmp1] => :iobdg_ctrl_creg_dbg_jbus_hi_cmp1
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_cnt0] => :iobdg_ctrl_creg_dbg_jbus_hi_cnt0
  port [:iobdg_ctrl, :creg_dbg_jbus_hi_cnt1] => :iobdg_ctrl_creg_dbg_jbus_hi_cnt1
  port [:iobdg_ctrl, :creg_margin_16x65] => :iobdg_ctrl_creg_margin_16x65
  port :rst_l => [:iobdg_ctrl, :rst_l]
  port :jbus_arst_l => [:iobdg_ctrl, :arst_l]
  port :jbus_rclk => [:iobdg_ctrl, :clk]
  port :sehold => [:iobdg_ctrl, :sehold]
  port :tap_mondo_acc_addr_invld_d2_f => [:iobdg_ctrl, :tap_mondo_acc_addr_invld_d2_f]
  port :tap_mondo_acc_seq_d2_f => [:iobdg_ctrl, :tap_mondo_acc_seq_d2_f]
  port :tap_mondo_dout_d2_f => [:iobdg_ctrl, :tap_mondo_dout_d2_f]
  port :iob_man_ucb_sel => [:iobdg_ctrl, :iob_man_ucb_sel]
  port :iob_int_ucb_sel => [:iobdg_ctrl, :iob_int_ucb_sel]
  port :bounce_ucb_sel => [:iobdg_ctrl, :bounce_ucb_sel]
  port :c2i_packet_vld => [:iobdg_ctrl, :c2i_packet_vld]
  port :c2i_packet_is_rd_req => [:iobdg_ctrl, :c2i_packet_is_rd_req]
  port :c2i_packet_is_wr_req => [:iobdg_ctrl, :c2i_packet_is_wr_req]
  port :c2i_packet => [:iobdg_ctrl, :c2i_packet]
  port :rd_nack_ucb_sel => [:iobdg_ctrl, :rd_nack_ucb_sel]
  port :c2i_rd_nack_packet => [:iobdg_ctrl, :c2i_rd_nack_packet]
  port :iob_man_int_rd => [:iobdg_ctrl, :iob_man_int_rd]
  port :iob_man_ack_rd => [:iobdg_ctrl, :iob_man_ack_rd]
  port :iob_int_ack_rd => [:iobdg_ctrl, :iob_int_ack_rd]
  port :bounce_ack_rd => [:iobdg_ctrl, :bounce_ack_rd]
  port :rd_nack_rd => [:iobdg_ctrl, :rd_nack_rd]
  port :io_intman_addr => [:iobdg_ctrl, :io_intman_addr]
  port :int_srvcd => [:iobdg_ctrl, :int_srvcd]
  port :int_srvcd_d1 => [:iobdg_ctrl, :int_srvcd_d1]
  port :clspine_iob_resetstat_wr => [:iobdg_ctrl, :clspine_iob_resetstat_wr]
  port :clspine_iob_resetstat => [:iobdg_ctrl, :clspine_iob_resetstat]
  port :ctu_iob_wake_thr => [:iobdg_ctrl, :ctu_iob_wake_thr]
  port :efuse_rclk => [:iobdg_ctrl, :fuse_clk]
  port :efc_iob_fuse_data => [:iobdg_ctrl, :efc_iob_fuse_data]
  port :efc_iob_coreavail_dshift => [:iobdg_ctrl, :efc_iob_coreavail_dshift]
  port :efc_iob_sernum0_dshift => [:iobdg_ctrl, :efc_iob_sernum0_dshift]
  port :efc_iob_sernum1_dshift => [:iobdg_ctrl, :efc_iob_sernum1_dshift]
  port :efc_iob_sernum2_dshift => [:iobdg_ctrl, :efc_iob_sernum2_dshift]
  port :efc_iob_fusestat_dshift => [:iobdg_ctrl, :efc_iob_fusestat_dshift]
  port :io_temp_trig => [:iobdg_ctrl, :io_temp_trig]
  port :int_vec_dout_raw => [:iobdg_ctrl, :int_vec_dout_raw]
  port :int_cpu_dout_raw => [:iobdg_ctrl, :int_cpu_dout_raw]
  port :l2_vis_armin => [:iobdg_ctrl, :l2_vis_armin]

  instance :iobdg_dbg, IobdgDbg
  port [:iobdg_dbg, :l2_vis_buf_wr_lo_l] => :l2_vis_buf_wr_lo_l
  port [:iobdg_dbg, :l2_vis_buf_wr_hi_l] => :l2_vis_buf_wr_hi_l
  port [:iobdg_dbg, :l2_vis_buf_tail_ptr] => :iobdg_dbg_l2_vis_buf_tail_ptr
  port [:iobdg_dbg, :l2_vis_buf_rd_lo_l] => :l2_vis_buf_rd_lo_l
  port [:iobdg_dbg, :l2_vis_buf_rd_hi_l] => :l2_vis_buf_rd_hi_l
  port [:iobdg_dbg, :l2_vis_buf_head_ptr] => :iobdg_dbg_l2_vis_buf_head_ptr
  port [:iobdg_dbg, :l2_vis_buf_din_lo] => :iobdg_dbg_l2_vis_buf_din_lo
  port [:iobdg_dbg, :l2_vis_buf_din_hi] => :iobdg_dbg_l2_vis_buf_din_hi
  port [:iobdg_dbg, :l2_vis_armin] => :l2_vis_armin
  port [:iobdg_dbg, :iob_jbi_dbg_lo_vld] => :iob_jbi_dbg_lo_vld
  port [:iobdg_dbg, :iob_jbi_dbg_lo_data] => :iobdg_dbg_iob_jbi_dbg_lo_data
  port [:iobdg_dbg, :iob_jbi_dbg_hi_vld] => :iob_jbi_dbg_hi_vld
  port [:iobdg_dbg, :iob_jbi_dbg_hi_data] => :iobdg_dbg_iob_jbi_dbg_hi_data
  port [:iobdg_dbg, :iob_io_dbg_en] => :iob_io_dbg_en
  port [:iobdg_dbg, :iob_io_dbg_data] => :iobdg_dbg_iob_io_dbg_data
  port [:iobdg_dbg, :iob_io_dbg_ck_p] => :iobdg_dbg_iob_io_dbg_ck_p
  port [:iobdg_dbg, :iob_io_dbg_ck_n] => :iobdg_dbg_iob_io_dbg_ck_n
  port [:iobdg_dbg, :iob_clk_tr] => :iob_clk_tr
  port [:iobdg_dbg, :iob_clk_l2_tr] => :iob_clk_l2_tr
  port :ucb_buf_acpt => [:iobdg_dbg, :ucb_buf_acpt]
  port :tx_sync => [:iobdg_dbg, :tx_sync]
  port :tap_iob_vld => [:iobdg_dbg, :tap_iob_vld]
  port :tap_iob_stall => [:iobdg_dbg, :tap_iob_stall]
  port :tap_iob_data => [:iobdg_dbg, :tap_iob_data]
  port :rx_sync => [:iobdg_dbg, :rx_sync]
  port :rst_l => [:iobdg_dbg, :rst_l]
  port :l2_vis_buf_dout_lo => [:iobdg_dbg, :l2_vis_buf_dout_lo]
  port :l2_vis_buf_dout_hi => [:iobdg_dbg, :l2_vis_buf_dout_hi]
  port :l2_dbgbus_23 => [:iobdg_dbg, :l2_dbgbus_23]
  port :l2_dbgbus_01 => [:iobdg_dbg, :l2_dbgbus_01]
  port :jbi_iob_spi_vld => [:iobdg_dbg, :jbi_iob_spi_vld]
  port :jbi_iob_spi_stall => [:iobdg_dbg, :jbi_iob_spi_stall]
  port :jbi_iob_spi_data => [:iobdg_dbg, :jbi_iob_spi_data]
  port :jbi_iob_pio_vld => [:iobdg_dbg, :jbi_iob_pio_vld]
  port :jbi_iob_pio_stall => [:iobdg_dbg, :jbi_iob_pio_stall]
  port :jbi_iob_pio_data => [:iobdg_dbg, :jbi_iob_pio_data]
  port :iob_tap_vld => [:iobdg_dbg, :iob_tap_vld]
  port :iob_tap_stall => [:iobdg_dbg, :iob_tap_stall]
  port :iob_tap_data => [:iobdg_dbg, :iob_tap_data]
  port :iob_jbi_spi_vld => [:iobdg_dbg, :iob_jbi_spi_vld]
  port :iob_jbi_spi_stall => [:iobdg_dbg, :iob_jbi_spi_stall]
  port :iob_jbi_spi_data => [:iobdg_dbg, :iob_jbi_spi_data]
  port :iob_jbi_pio_vld => [:iobdg_dbg, :iob_jbi_pio_vld]
  port :iob_jbi_pio_stall => [:iobdg_dbg, :iob_jbi_pio_stall]
  port :iob_jbi_pio_data => [:iobdg_dbg, :iob_jbi_pio_data]
  port :iob_dram13_vld => [:iobdg_dbg, :iob_dram13_vld]
  port :iob_dram13_stall => [:iobdg_dbg, :iob_dram13_stall]
  port :iob_dram13_data => [:iobdg_dbg, :iob_dram13_data]
  port :iob_dram02_vld => [:iobdg_dbg, :iob_dram02_vld]
  port :iob_dram02_stall => [:iobdg_dbg, :iob_dram02_stall]
  port :iob_dram02_data => [:iobdg_dbg, :iob_dram02_data]
  port :iob_clk_vld => [:iobdg_dbg, :iob_clk_vld]
  port :iob_clk_stall => [:iobdg_dbg, :iob_clk_stall]
  port :iob_clk_data => [:iobdg_dbg, :iob_clk_data]
  port :io_trigin => [:iobdg_dbg, :io_trigin]
  port :dram13_iob_vld => [:iobdg_dbg, :dram13_iob_vld]
  port :dram13_iob_stall => [:iobdg_dbg, :dram13_iob_stall]
  port :dram13_iob_data => [:iobdg_dbg, :dram13_iob_data]
  port :dram02_iob_vld => [:iobdg_dbg, :dram02_iob_vld]
  port :dram02_iob_stall => [:iobdg_dbg, :dram02_iob_stall]
  port :dram02_iob_data => [:iobdg_dbg, :dram02_iob_data]
  port :dbg_en_23 => [:iobdg_dbg, :dbg_en_23]
  port :dbg_en_01 => [:iobdg_dbg, :dbg_en_01]
  port :creg_dbg_l2_vis_trig_delay_s => [:iobdg_dbg, :creg_dbg_l2_vis_trig_delay_s]
  port :creg_dbg_l2_vis_maskb_s => [:iobdg_dbg, :creg_dbg_l2_vis_maskb_s]
  port :creg_dbg_l2_vis_maska_s => [:iobdg_dbg, :creg_dbg_l2_vis_maska_s]
  port :creg_dbg_l2_vis_ctrl => [:iobdg_dbg, :creg_dbg_l2_vis_ctrl]
  port :creg_dbg_l2_vis_cmpb_s => [:iobdg_dbg, :creg_dbg_l2_vis_cmpb_s]
  port :creg_dbg_l2_vis_cmpa_s => [:iobdg_dbg, :creg_dbg_l2_vis_cmpa_s]
  port :creg_dbg_jbus_lo_mask1 => [:iobdg_dbg, :creg_dbg_jbus_lo_mask1]
  port :creg_dbg_jbus_lo_mask0 => [:iobdg_dbg, :creg_dbg_jbus_lo_mask0]
  port :creg_dbg_jbus_lo_cnt1 => [:iobdg_dbg, :creg_dbg_jbus_lo_cnt1]
  port :creg_dbg_jbus_lo_cnt0 => [:iobdg_dbg, :creg_dbg_jbus_lo_cnt0]
  port :creg_dbg_jbus_lo_cmp1 => [:iobdg_dbg, :creg_dbg_jbus_lo_cmp1]
  port :creg_dbg_jbus_lo_cmp0 => [:iobdg_dbg, :creg_dbg_jbus_lo_cmp0]
  port :creg_dbg_jbus_hi_mask1 => [:iobdg_dbg, :creg_dbg_jbus_hi_mask1]
  port :creg_dbg_jbus_hi_mask0 => [:iobdg_dbg, :creg_dbg_jbus_hi_mask0]
  port :creg_dbg_jbus_hi_cnt1 => [:iobdg_dbg, :creg_dbg_jbus_hi_cnt1]
  port :creg_dbg_jbus_hi_cnt0 => [:iobdg_dbg, :creg_dbg_jbus_hi_cnt0]
  port :creg_dbg_jbus_hi_cmp1 => [:iobdg_dbg, :creg_dbg_jbus_hi_cmp1]
  port :creg_dbg_jbus_hi_cmp0 => [:iobdg_dbg, :creg_dbg_jbus_hi_cmp0]
  port :creg_dbg_jbus_ctrl => [:iobdg_dbg, :creg_dbg_jbus_ctrl]
  port :creg_dbg_iob_vis_ctrl => [:iobdg_dbg, :creg_dbg_iob_vis_ctrl]
  port :creg_dbg_enet_idleval => [:iobdg_dbg, :creg_dbg_enet_idleval]
  port :creg_dbg_enet_ctrl => [:iobdg_dbg, :creg_dbg_enet_ctrl]
  port :cmp_rst_l => [:iobdg_dbg, :cpu_rst_l]
  port :cmp_rclk => [:iobdg_dbg, :cpu_clk]
  port :clk_iob_vld => [:iobdg_dbg, :clk_iob_vld]
  port :clk_iob_stall => [:iobdg_dbg, :clk_iob_stall]
  port :clk_iob_data => [:iobdg_dbg, :clk_iob_data]
  port :jbus_rclk => [:iobdg_dbg, :clk]
  port :c2i_packet => [:iobdg_dbg, :c2i_packet]

  instance :cpu_buf_lo, BwRf16x65
  port :jbus_rclk => [:cpu_buf_lo, :rd_clk]
  port :cmp_rclk => [:cpu_buf_lo, :wr_clk]
  port :cpu_buf_rd_l => [:cpu_buf_lo, :csn_rd]
  port :cpu_buf_wr_l => [:cpu_buf_lo, :csn_wr]
  port :sehold => [:cpu_buf_lo, :hold]
  port :mem_bypass => [:cpu_buf_lo, :testmux_sel]
  port :se => [:cpu_buf_lo, :scan_en]
  port :creg_margin_16x65 => [:cpu_buf_lo, :margin]
  port :cpu_buf_head_ptr => [:cpu_buf_lo, :rd_a]
  port :cpu_buf_tail_ptr => [:cpu_buf_lo, :wr_a]
  port :cpu_buf_din_lo => [:cpu_buf_lo, :di]
  port :cpu_buf_lo_si => [:cpu_buf_lo, :si]
  port [:cpu_buf_lo, :sun_do] => :cpu_buf_lo_sun_do

  instance :cpu_buf_hi, BwRf16x65
  port :jbus_rclk => [:cpu_buf_hi, :rd_clk]
  port :cmp_rclk => [:cpu_buf_hi, :wr_clk]
  port :cpu_buf_rd_l => [:cpu_buf_hi, :csn_rd]
  port :cpu_buf_wr_l => [:cpu_buf_hi, :csn_wr]
  port :sehold => [:cpu_buf_hi, :hold]
  port :mem_bypass => [:cpu_buf_hi, :testmux_sel]
  port :se => [:cpu_buf_hi, :scan_en]
  port :creg_margin_16x65 => [:cpu_buf_hi, :margin]
  port :cpu_buf_head_ptr => [:cpu_buf_hi, :rd_a]
  port :cpu_buf_tail_ptr => [:cpu_buf_hi, :wr_a]
  port :cpu_buf_din_hi => [:cpu_buf_hi, :di]
  port :cpu_buf_hi_si => [:cpu_buf_hi, :si]
  port [:cpu_buf_hi, :sun_do] => :cpu_buf_hi_sun_do

  instance :int_buf, Iobdg1r1wRf16x160
  port [:int_buf, :dout] => :int_buf_dout
  port :int_buf_wr => [:int_buf, :wr_en]
  port :cmp_rclk => [:int_buf, :wr_clk]
  port :int_buf_tail_ptr => [:int_buf, :wr_adr]
  port :int_buf_word_wen => [:int_buf, :word_wen]
  port :int_buf_si_w => [:int_buf, :si_w]
  port :int_buf_si_r => [:int_buf, :si_r]
  port :sehold => [:int_buf, :sehold]
  port :se => [:int_buf, :se]
  port :rst_tri_en => [:int_buf, :rst_tri_en]
  port :cmp_arst_l => [:int_buf, :reset_l]
  port :int_buf_read_en => [:int_buf, :read_en]
  port :cmp_rclk => [:int_buf, :rd_clk]
  port :int_buf_head_ptr => [:int_buf, :rd_adr]
  port :int_buf_din_raw => [:int_buf, :din]
  port :int_buf_byte_wen => [:int_buf, :byte_wen]
  port :mem_bypass => [:int_buf, :testmux_sel]

  instance :io_buf, Iobdg1r1wRf16x160
  port [:io_buf, :dout] => :io_buf_dout
  port :io_buf_wr => [:io_buf, :wr_en]
  port :jbus_rclk => [:io_buf, :wr_clk]
  port :io_buf_tail_ptr => [:io_buf, :wr_adr]
  port :io_buf_word_wen => [:io_buf, :word_wen]
  port :io_buf_si_w => [:io_buf, :si_w]
  port :io_buf_si_r => [:io_buf, :si_r]
  port :sehold => [:io_buf, :sehold]
  port :se => [:io_buf, :se]
  port :rst_tri_en => [:io_buf, :rst_tri_en]
  port :cmp_arst_l => [:io_buf, :reset_l]
  port :io_buf_read_en => [:io_buf, :read_en]
  port :cmp_rclk => [:io_buf, :rd_clk]
  port :io_buf_head_ptr => [:io_buf, :rd_adr]
  port :io_buf_din_raw => [:io_buf, :din]
  port :io_buf_byte_wen => [:io_buf, :byte_wen]
  port :mem_bypass => [:io_buf, :testmux_sel]

  instance :int_vec_stat, Iobdg1r1wRf4
  port [:int_vec_stat, :dout] => :int_vec_stat_dout
  port :jbus_rclk => [:int_vec_stat, :rd_clk]
  port :jbus_rclk => [:int_vec_stat, :wr_clk]
  port :int_vec_addr => [:int_vec_stat, :rd_a]
  port :int_vec_addr => [:int_vec_stat, :wr_a]
  port :int_vec_din_raw => [:int_vec_stat, :din]
  port :int_vec_wr_l => [:int_vec_stat, :wen_l]

  instance :int_cpu_stat, Iobdg1r1wRf4
  port [:int_cpu_stat, :dout] => :int_cpu_stat_dout
  port :jbus_rclk => [:int_cpu_stat, :rd_clk]
  port :jbus_rclk => [:int_cpu_stat, :wr_clk]
  port :int_cpu_addr => [:int_cpu_stat, :rd_a]
  port :int_cpu_addr => [:int_cpu_stat, :wr_a]
  port :int_cpu_din_raw => [:int_cpu_stat, :din]
  port :int_cpu_wr_l => [:int_cpu_stat, :wen_l]

  instance :mondo_data0_lo, BwRf16x651
  port :cmp_rclk => [:mondo_data0_lo, :rd_clk]
  port :cmp_rclk => [:mondo_data0_lo, :wr_clk]
  port :mondo_data0_lo_csn_rd => [:mondo_data0_lo, :csn_rd]
  port :mondo_data0_wr_lo_l => [:mondo_data0_lo, :csn_wr]
  port :sehold => [:mondo_data0_lo, :hold]
  port :mem_bypass => [:mondo_data0_lo, :testmux_sel]
  port :se => [:mondo_data0_lo, :scan_en]
  port :creg_margin_16x65 => [:mondo_data0_lo, :margin]
  port :mondo_data0_lo_rd_a => [:mondo_data0_lo, :rd_a]
  port :mondo_data0_lo_wr_a => [:mondo_data0_lo, :wr_a]
  port :mondo_data0_din_lo => [:mondo_data0_lo, :di]
  port :mondo_data0_lo_si => [:mondo_data0_lo, :si]
  port [:mondo_data0_lo, :sun_do] => :mondo_data0_lo_sun_do

  instance :mondo_data0_hi, BwRf16x651
  port :cmp_rclk => [:mondo_data0_hi, :rd_clk]
  port :cmp_rclk => [:mondo_data0_hi, :wr_clk]
  port :mondo_data0_hi_csn_rd => [:mondo_data0_hi, :csn_rd]
  port :mondo_data0_wr_hi_l => [:mondo_data0_hi, :csn_wr]
  port :sehold => [:mondo_data0_hi, :hold]
  port :mem_bypass => [:mondo_data0_hi, :testmux_sel]
  port :se => [:mondo_data0_hi, :scan_en]
  port :creg_margin_16x65 => [:mondo_data0_hi, :margin]
  port :mondo_data0_hi_rd_a => [:mondo_data0_hi, :rd_a]
  port :mondo_data0_hi_wr_a => [:mondo_data0_hi, :wr_a]
  port :mondo_data0_din_hi => [:mondo_data0_hi, :di]
  port :mondo_data0_hi_si => [:mondo_data0_hi, :si]
  port [:mondo_data0_hi, :sun_do] => :mondo_data0_hi_sun_do

  instance :mondo_data1_lo, BwRf16x651
  port :cmp_rclk => [:mondo_data1_lo, :rd_clk]
  port :cmp_rclk => [:mondo_data1_lo, :wr_clk]
  port :mondo_data1_lo_csn_rd => [:mondo_data1_lo, :csn_rd]
  port :mondo_data1_wr_lo_l => [:mondo_data1_lo, :csn_wr]
  port :sehold => [:mondo_data1_lo, :hold]
  port :mem_bypass => [:mondo_data1_lo, :testmux_sel]
  port :se => [:mondo_data1_lo, :scan_en]
  port :creg_margin_16x65 => [:mondo_data1_lo, :margin]
  port :mondo_data1_lo_rd_a => [:mondo_data1_lo, :rd_a]
  port :mondo_data1_lo_wr_a => [:mondo_data1_lo, :wr_a]
  port :mondo_data1_din_lo => [:mondo_data1_lo, :di]
  port :mondo_data1_lo_si => [:mondo_data1_lo, :si]
  port [:mondo_data1_lo, :sun_do] => :mondo_data1_lo_sun_do

  instance :mondo_data1_hi, BwRf16x651
  port :cmp_rclk => [:mondo_data1_hi, :rd_clk]
  port :cmp_rclk => [:mondo_data1_hi, :wr_clk]
  port :mondo_data1_hi_csn_rd => [:mondo_data1_hi, :csn_rd]
  port :mondo_data1_wr_hi_l => [:mondo_data1_hi, :csn_wr]
  port :sehold => [:mondo_data1_hi, :hold]
  port :mem_bypass => [:mondo_data1_hi, :testmux_sel]
  port :se => [:mondo_data1_hi, :scan_en]
  port :creg_margin_16x65 => [:mondo_data1_hi, :margin]
  port :mondo_data1_hi_rd_a => [:mondo_data1_hi, :rd_a]
  port :mondo_data1_hi_wr_a => [:mondo_data1_hi, :wr_a]
  port :mondo_data1_din_hi => [:mondo_data1_hi, :di]
  port :mondo_data1_hi_si => [:mondo_data1_hi, :si]
  port [:mondo_data1_hi, :sun_do] => :mondo_data1_hi_sun_do

  instance :mondo_source, Iobdg1r1wRf32
  port [:mondo_source, :dout] => :mondo_source_dout_2
  port :cmp_rclk => [:mondo_source, :rd_clk]
  port :cmp_rclk => [:mondo_source, :wr_clk]
  port :mondo_data_addr_p0 => [:mondo_source, :rd_a]
  port :mondo_data_addr_p1 => [:mondo_source, :wr_a]
  port :mondo_source_din => [:mondo_source, :din]
  port :mondo_source_wr_l => [:mondo_source, :wen_l]

  instance :mondo_busy, Iobdg1r2wVec
  port [:mondo_busy, :dout] => :mondo_busy_dout
  port [:mondo_busy, :dout_vec] => :mondo_busy_dout_vec
  port :cmp_rclk => [:mondo_busy, :clk]
  port :cmp_rst_l => [:mondo_busy, :rst_l]
  port :tx_sync => [:mondo_busy, :tx_en]
  port :mondo_busy_addr_p0 => [:mondo_busy, :rd_a]
  port :mondo_busy_addr_p1 => [:mondo_busy, :wr1_a]
  port :mondo_busy_addr_p2 => [:mondo_busy, :wr2_a]
  port :mondo_busy_din_p1 => [:mondo_busy, :din1]
  port :mondo_busy_din_p2 => [:mondo_busy, :din2]
  port :mondo_busy_wr_p1 => [:mondo_busy, :wen1]
  port :mondo_busy_wr_p2 => [:mondo_busy, :wen2]

  instance :l2_vis_buf_lo, BwRf16x65
  port :jbus_rclk => [:l2_vis_buf_lo, :rd_clk]
  port :cmp_rclk => [:l2_vis_buf_lo, :wr_clk]
  port :l2_vis_buf_rd_lo_l => [:l2_vis_buf_lo, :csn_rd]
  port :l2_vis_buf_wr_lo_l => [:l2_vis_buf_lo, :csn_wr]
  port :sehold => [:l2_vis_buf_lo, :hold]
  port :mem_bypass => [:l2_vis_buf_lo, :testmux_sel]
  port :se => [:l2_vis_buf_lo, :scan_en]
  port :creg_margin_16x65 => [:l2_vis_buf_lo, :margin]
  port :l2_vis_buf_lo_rd_a => [:l2_vis_buf_lo, :rd_a]
  port :l2_vis_buf_lo_wr_a => [:l2_vis_buf_lo, :wr_a]
  port :l2_vis_buf_din_lo => [:l2_vis_buf_lo, :di]
  port :l2_vis_buf_lo_si => [:l2_vis_buf_lo, :si]
  port [:l2_vis_buf_lo, :sun_do] => :l2_vis_buf_lo_sun_do

  instance :l2_vis_buf_hi, BwRf16x65
  port :jbus_rclk => [:l2_vis_buf_hi, :rd_clk]
  port :cmp_rclk => [:l2_vis_buf_hi, :wr_clk]
  port :l2_vis_buf_rd_hi_l => [:l2_vis_buf_hi, :csn_rd]
  port :l2_vis_buf_wr_hi_l => [:l2_vis_buf_hi, :csn_wr]
  port :sehold => [:l2_vis_buf_hi, :hold]
  port :mem_bypass => [:l2_vis_buf_hi, :testmux_sel]
  port :se => [:l2_vis_buf_hi, :scan_en]
  port :creg_margin_16x65 => [:l2_vis_buf_hi, :margin]
  port :l2_vis_buf_hi_rd_a => [:l2_vis_buf_hi, :rd_a]
  port :l2_vis_buf_hi_wr_a => [:l2_vis_buf_hi, :wr_a]
  port :l2_vis_buf_din_hi => [:l2_vis_buf_hi, :di]
  port :l2_vis_buf_hi_si => [:l2_vis_buf_hi, :si]
  port [:l2_vis_buf_hi, :sun_do] => :l2_vis_buf_hi_sun_do

  behavior do
    efuse_rclk <= mux(testmode_l, efc_iob_fuse_clk1, jbus_rclk)
    bw_clk_cl_iobdg_cmp_si <= lit(0, width: 1)
    bw_clk_cl_iobdg_jbus_si <= lit(0, width: 1)
    cluster_header_sync_dram_rx_sync_global <= lit(0, width: 1)
    cluster_header_sync_dram_tx_sync_global <= lit(0, width: 1)
    cluster_header_sync_si <= lit(0, width: 1)
    test_stub_scan_long_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_long_chain_so_2 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_2 <= lit(0, width: 1)
    wr_ack_io_buf_din <= c2i_wr_ack_io_buf_din
    tap_mondo_dout_d2_f <= c2i_tap_mondo_dout_d2_f
    mondo_source_din <= c2i_mondo_source_din
    mondo_data_addr_p1 <= c2i_mondo_data_addr_p1
    mondo_data_addr_p0 <= c2i_mondo_data_addr_p0
    mondo_data1_din_lo <= c2i_mondo_data1_din_lo
    mondo_data1_din_hi <= c2i_mondo_data1_din_hi
    mondo_data0_din_lo <= c2i_mondo_data0_din_lo
    mondo_data0_din_hi <= c2i_mondo_data0_din_hi
    mondo_busy_addr_p2 <= c2i_mondo_busy_addr_p2
    mondo_busy_addr_p1 <= c2i_mondo_busy_addr_p1
    mondo_busy_addr_p0 <= c2i_mondo_busy_addr_p0
    iob_jbi_spi_data <= c2i_iob_jbi_spi_data
    iob_jbi_pio_data <= c2i_iob_jbi_pio_data
    iob_dram13_data <= c2i_iob_dram13_data
    iob_dram02_data <= c2i_iob_dram02_data
    iob_clk_data <= c2i_iob_clk_data
    int_buf_din_raw <= c2i_int_buf_din_raw
    cpu_buf_tail_ptr <= c2i_cpu_buf_tail_ptr
    cpu_buf_head_ptr <= c2i_cpu_buf_head_ptr
    cpu_buf_din_lo <= c2i_cpu_buf_din_lo
    cpu_buf_din_hi <= c2i_cpu_buf_din_hi
    c2i_rd_nack_packet <= c2i_c2i_rd_nack_packet
    c2i_packet <= c2i_c2i_packet
    iob_tap_data <= i2c_iob_tap_data
    iob_cpx_req_cq <= i2c_iob_cpx_req_cq
    iob_cpx_data_ca <= i2c_iob_cpx_data_ca
    io_mondo_source_din_s <= i2c_io_mondo_source_din_s
    io_mondo_data_wr_addr_s <= i2c_io_mondo_data_wr_addr_s
    io_mondo_data1_din_s <= i2c_io_mondo_data1_din_s
    io_mondo_data0_din_s <= i2c_io_mondo_data0_din_s
    io_intman_addr <= i2c_io_intman_addr
    io_buf_tail_ptr <= i2c_io_buf_tail_ptr
    io_buf_head_ptr <= i2c_io_buf_head_ptr
    io_buf_din_raw <= i2c_io_buf_din_raw
    int_buf_tail_ptr <= i2c_int_buf_tail_ptr
    int_buf_head_ptr <= i2c_int_buf_head_ptr
    tap_mondo_acc_addr_s <= iobdg_ctrl_tap_mondo_acc_addr_s
    tap_mondo_din_s <= iobdg_ctrl_tap_mondo_din_s
    iob_man_int_packet <= iobdg_ctrl_iob_man_int_packet
    iob_man_ack_packet <= iobdg_ctrl_iob_man_ack_packet
    iob_int_ack_packet <= iobdg_ctrl_iob_int_ack_packet
    bounce_ack_packet <= iobdg_ctrl_bounce_ack_packet
    rd_nack_packet <= iobdg_ctrl_rd_nack_packet
    creg_jintv_vec <= iobdg_ctrl_creg_jintv_vec
    first_availcore <= iobdg_ctrl_first_availcore
    iob_ctu_coreavail <= iobdg_ctrl_iob_ctu_coreavail
    int_vec_addr <= iobdg_ctrl_int_vec_addr
    int_vec_din_raw <= iobdg_ctrl_int_vec_din_raw
    int_cpu_addr <= iobdg_ctrl_int_cpu_addr
    int_cpu_din_raw <= iobdg_ctrl_int_cpu_din_raw
    creg_dbg_l2_vis_ctrl <= iobdg_ctrl_creg_dbg_l2_vis_ctrl
    creg_dbg_l2_vis_maska_s <= iobdg_ctrl_creg_dbg_l2_vis_maska_s
    creg_dbg_l2_vis_maskb_s <= iobdg_ctrl_creg_dbg_l2_vis_maskb_s
    creg_dbg_l2_vis_cmpa_s <= iobdg_ctrl_creg_dbg_l2_vis_cmpa_s
    creg_dbg_l2_vis_cmpb_s <= iobdg_ctrl_creg_dbg_l2_vis_cmpb_s
    creg_dbg_l2_vis_trig_delay_s <= iobdg_ctrl_creg_dbg_l2_vis_trig_delay_s
    creg_dbg_iob_vis_ctrl <= iobdg_ctrl_creg_dbg_iob_vis_ctrl
    creg_dbg_enet_ctrl <= iobdg_ctrl_creg_dbg_enet_ctrl
    creg_dbg_enet_idleval <= iobdg_ctrl_creg_dbg_enet_idleval
    creg_dbg_jbus_ctrl <= iobdg_ctrl_creg_dbg_jbus_ctrl
    creg_dbg_jbus_lo_mask0 <= iobdg_ctrl_creg_dbg_jbus_lo_mask0
    creg_dbg_jbus_lo_mask1 <= iobdg_ctrl_creg_dbg_jbus_lo_mask1
    creg_dbg_jbus_lo_cmp0 <= iobdg_ctrl_creg_dbg_jbus_lo_cmp0
    creg_dbg_jbus_lo_cmp1 <= iobdg_ctrl_creg_dbg_jbus_lo_cmp1
    creg_dbg_jbus_lo_cnt0 <= iobdg_ctrl_creg_dbg_jbus_lo_cnt0
    creg_dbg_jbus_lo_cnt1 <= iobdg_ctrl_creg_dbg_jbus_lo_cnt1
    creg_dbg_jbus_hi_mask0 <= iobdg_ctrl_creg_dbg_jbus_hi_mask0
    creg_dbg_jbus_hi_mask1 <= iobdg_ctrl_creg_dbg_jbus_hi_mask1
    creg_dbg_jbus_hi_cmp0 <= iobdg_ctrl_creg_dbg_jbus_hi_cmp0
    creg_dbg_jbus_hi_cmp1 <= iobdg_ctrl_creg_dbg_jbus_hi_cmp1
    creg_dbg_jbus_hi_cnt0 <= iobdg_ctrl_creg_dbg_jbus_hi_cnt0
    creg_dbg_jbus_hi_cnt1 <= iobdg_ctrl_creg_dbg_jbus_hi_cnt1
    creg_margin_16x65 <= iobdg_ctrl_creg_margin_16x65
    l2_vis_buf_tail_ptr <= iobdg_dbg_l2_vis_buf_tail_ptr
    l2_vis_buf_head_ptr <= iobdg_dbg_l2_vis_buf_head_ptr
    l2_vis_buf_din_lo <= iobdg_dbg_l2_vis_buf_din_lo
    l2_vis_buf_din_hi <= iobdg_dbg_l2_vis_buf_din_hi
    iob_jbi_dbg_lo_data <= iobdg_dbg_iob_jbi_dbg_lo_data
    iob_jbi_dbg_hi_data <= iobdg_dbg_iob_jbi_dbg_hi_data
    iob_io_dbg_data <= iobdg_dbg_iob_io_dbg_data
    iob_io_dbg_ck_p <= iobdg_dbg_iob_io_dbg_ck_p
    iob_io_dbg_ck_n <= iobdg_dbg_iob_io_dbg_ck_n
    cpu_buf_lo_si <= lit(0, width: 1)
    cpu_buf_dout_lo <= cpu_buf_lo_sun_do
    cpu_buf_hi_si <= lit(0, width: 1)
    cpu_buf_dout_hi <= cpu_buf_hi_sun_do
    int_buf_dout_raw <= int_buf_dout
    int_buf_word_wen <= lit(15, width: 4)
    int_buf_si_w <= lit(0, width: 1)
    int_buf_si_r <= lit(0, width: 1)
    int_buf_read_en <= lit(1, width: 1)
    int_buf_byte_wen <= lit(0xfffff, width: 20)
    io_buf_dout_raw <= io_buf_dout
    io_buf_word_wen <= lit(15, width: 4)
    io_buf_si_w <= lit(0, width: 1)
    io_buf_si_r <= lit(0, width: 1)
    io_buf_read_en <= lit(1, width: 1)
    io_buf_byte_wen <= lit(0xfffff, width: 20)
    int_vec_dout_raw <= int_vec_stat_dout
    int_cpu_dout_raw <= int_cpu_stat_dout
    mondo_data0_lo_csn_rd <= lit(0, width: 1)
    mondo_data0_lo_rd_a <= mondo_data_addr_p0[3..0]
    mondo_data0_lo_wr_a <= mondo_data_addr_p1[3..0]
    mondo_data0_lo_si <= lit(0, width: 1)
    mondo_data0_dout_lo <= mondo_data0_lo_sun_do
    mondo_data0_hi_csn_rd <= lit(0, width: 1)
    mondo_data0_hi_rd_a <= mondo_data_addr_p0[3..0]
    mondo_data0_hi_wr_a <= mondo_data_addr_p1[3..0]
    mondo_data0_hi_si <= lit(0, width: 1)
    mondo_data0_dout_hi <= mondo_data0_hi_sun_do
    mondo_data1_lo_csn_rd <= lit(0, width: 1)
    mondo_data1_lo_rd_a <= mondo_data_addr_p0[3..0]
    mondo_data1_lo_wr_a <= mondo_data_addr_p1[3..0]
    mondo_data1_lo_si <= lit(0, width: 1)
    mondo_data1_dout_lo <= mondo_data1_lo_sun_do
    mondo_data1_hi_csn_rd <= lit(0, width: 1)
    mondo_data1_hi_rd_a <= mondo_data_addr_p0[3..0]
    mondo_data1_hi_wr_a <= mondo_data_addr_p1[3..0]
    mondo_data1_hi_si <= lit(0, width: 1)
    mondo_data1_dout_hi <= mondo_data1_hi_sun_do
    mondo_source_dout <= mondo_source_dout_2
    mondo_busy_vec_f <= mondo_busy_dout_vec
    l2_vis_buf_lo_rd_a <= l2_vis_buf_head_ptr[3..0]
    l2_vis_buf_lo_wr_a <= l2_vis_buf_tail_ptr[3..0]
    l2_vis_buf_lo_si <= lit(0, width: 1)
    l2_vis_buf_dout_lo <= l2_vis_buf_lo_sun_do
    l2_vis_buf_hi_rd_a <= l2_vis_buf_head_ptr[3..0]
    l2_vis_buf_hi_wr_a <= l2_vis_buf_tail_ptr[3..0]
    l2_vis_buf_hi_si <= lit(0, width: 1)
    l2_vis_buf_dout_hi <= l2_vis_buf_hi_sun_do
    iob_scanout <= lit(0, width: 1)
    long_chain_so_0 <= lit(0, width: 1)
    short_chain_so_0 <= lit(0, width: 1)
  end
end

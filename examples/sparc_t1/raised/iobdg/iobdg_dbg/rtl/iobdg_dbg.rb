# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_dbg.v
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

# design/sys/iop/iobdg/iobdg_dbg/rtl/iobdg_dbg.v:41 (fixed configuration)
class IobdgDbg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_dbg"
  end

  output :l2_vis_buf_wr_lo_l
  output :l2_vis_buf_wr_hi_l
  output :l2_vis_buf_tail_ptr, width: 5
  output :l2_vis_buf_rd_lo_l
  output :l2_vis_buf_rd_hi_l
  output :l2_vis_buf_head_ptr, width: 5
  output :l2_vis_buf_din_lo, width: 65
  output :l2_vis_buf_din_hi, width: 65
  output :l2_vis_armin
  output :iob_jbi_dbg_lo_vld
  output :iob_jbi_dbg_lo_data, width: 48
  output :iob_jbi_dbg_hi_vld
  output :iob_jbi_dbg_hi_data, width: 48
  output :iob_io_dbg_en
  output :iob_io_dbg_data, width: 40
  output :iob_io_dbg_ck_p, width: 3
  output :iob_io_dbg_ck_n, width: 3
  output :iob_clk_tr
  output :iob_clk_l2_tr
  input :ucb_buf_acpt
  input :tx_sync
  input :tap_iob_vld
  input :tap_iob_stall
  input :tap_iob_data, width: 8
  input :rx_sync
  input :rst_l
  input :l2_vis_buf_dout_lo, width: 65
  input :l2_vis_buf_dout_hi, width: 65
  input :l2_dbgbus_23, width: 40
  input :l2_dbgbus_01, width: 40
  input :jbi_iob_spi_vld
  input :jbi_iob_spi_stall
  input :jbi_iob_spi_data, width: 4
  input :jbi_iob_pio_vld
  input :jbi_iob_pio_stall
  input :jbi_iob_pio_data, width: 16
  input :iob_tap_vld
  input :iob_tap_stall
  input :iob_tap_data, width: 8
  input :iob_jbi_spi_vld
  input :iob_jbi_spi_stall
  input :iob_jbi_spi_data, width: 4
  input :iob_jbi_pio_vld
  input :iob_jbi_pio_stall
  input :iob_jbi_pio_data, width: 64
  input :iob_dram13_vld
  input :iob_dram13_stall
  input :iob_dram13_data, width: 4
  input :iob_dram02_vld
  input :iob_dram02_stall
  input :iob_dram02_data, width: 4
  input :iob_clk_vld
  input :iob_clk_stall
  input :iob_clk_data, width: 4
  input :io_trigin
  input :dram13_iob_vld
  input :dram13_iob_stall
  input :dram13_iob_data, width: 4
  input :dram02_iob_vld
  input :dram02_iob_stall
  input :dram02_iob_data, width: 4
  input :dbg_en_23
  input :dbg_en_01
  input :creg_dbg_l2_vis_trig_delay_s, width: 64
  input :creg_dbg_l2_vis_maskb_s, width: 64
  input :creg_dbg_l2_vis_maska_s, width: 64
  input :creg_dbg_l2_vis_ctrl, width: 64
  input :creg_dbg_l2_vis_cmpb_s, width: 64
  input :creg_dbg_l2_vis_cmpa_s, width: 64
  input :creg_dbg_jbus_lo_mask1, width: 64
  input :creg_dbg_jbus_lo_mask0, width: 64
  input :creg_dbg_jbus_lo_cnt1, width: 64
  input :creg_dbg_jbus_lo_cnt0, width: 64
  input :creg_dbg_jbus_lo_cmp1, width: 64
  input :creg_dbg_jbus_lo_cmp0, width: 64
  input :creg_dbg_jbus_hi_mask1, width: 64
  input :creg_dbg_jbus_hi_mask0, width: 64
  input :creg_dbg_jbus_hi_cnt1, width: 64
  input :creg_dbg_jbus_hi_cnt0, width: 64
  input :creg_dbg_jbus_hi_cmp1, width: 64
  input :creg_dbg_jbus_hi_cmp0, width: 64
  input :creg_dbg_jbus_ctrl, width: 64
  input :creg_dbg_iob_vis_ctrl, width: 64
  input :creg_dbg_enet_idleval, width: 64
  input :creg_dbg_enet_ctrl, width: 64
  input :cpu_rst_l
  input :cpu_clk
  input :clk_iob_vld
  input :clk_iob_stall
  input :clk_iob_data, width: 4
  input :clk
  input :c2i_packet, width: 128

  wire :iob_dbg_bus, width: 44
  wire :l2_dbg_data, width: 40
  wire :l2_dbg_vld
  wire :iob_jbi_pio_data_d1, width: 64
  wire :jbi_iob_pio_data_d1, width: 16
  wire :iob_vld_bus, width: 6
  wire :iob_stall_bus, width: 6
  wire :iob_vld_bus_d1, width: 6
  wire :iob_stall_bus_d1, width: 6
  wire :iob_vld_qual_bus, width: 6
  wire :iob_soh_bus, width: 6
  wire :l2_dbg_tstamp, width: 8
  wire :iobdg_dbg_iob_iob_dbg_bus, width: 44
  wire :iobdg_dbg_iob_iob_jbi_pio_data_d1, width: 64
  wire :iobdg_dbg_iob_jbi_iob_pio_data_d1, width: 16
  wire :iobdg_dbg_l2_l2_dbg_tstamp, width: 8
  wire :iobdg_dbg_l2_l2_dbg_data, width: 40
  wire :iobdg_dbg_l2_l2_vis_buf_tail_ptr, width: 5
  wire :iobdg_dbg_l2_l2_vis_buf_head_ptr, width: 5
  wire :iobdg_dbg_l2_l2_vis_buf_din_lo, width: 65
  wire :iobdg_dbg_l2_l2_vis_buf_din_hi, width: 65
  wire :iobdg_dbg_porta_iob_io_dbg_data, width: 40
  wire :iobdg_dbg_porta_iob_io_dbg_ck_p, width: 3
  wire :iobdg_dbg_porta_iob_io_dbg_ck_n, width: 3
  wire :iobdg_dbg_porta_src1_data, width: 40
  wire :iobdg_dbg_porta_src2_data, width: 40
  wire :iobdg_dbg_porta_src3_data, width: 40
  wire :iobdg_dbg_porta_src4_data, width: 40
  wire :iobdg_dbg_porta_src2_vld
  wire :iobdg_dbg_porta_src3_vld
  wire :iobdg_dbg_porta_src4_vld
  wire :iobdg_dbg_portb_hi_dbg_data, width: 48
  wire :iobdg_dbg_portb_hi_src0_data, width: 49
  wire :iobdg_dbg_portb_hi_src2_data, width: 49
  wire :iobdg_dbg_portb_hi_src3_data, width: 49
  wire :iobdg_dbg_portb_hi_src4_data, width: 49
  wire :iobdg_dbg_portb_hi_src2_vld
  wire :iobdg_dbg_portb_hi_src3_vld
  wire :iobdg_dbg_portb_hi_src4_vld
  wire :iobdg_dbg_portb_hi_i_am_hi
  wire :iobdg_dbg_portb_lo_dbg_data, width: 48
  wire :iobdg_dbg_portb_lo_src0_data, width: 49
  wire :iobdg_dbg_portb_lo_src2_data, width: 49
  wire :iobdg_dbg_portb_lo_src3_data, width: 49
  wire :iobdg_dbg_portb_lo_src4_data, width: 49
  wire :iobdg_dbg_portb_lo_src2_vld
  wire :iobdg_dbg_portb_lo_src3_vld
  wire :iobdg_dbg_portb_lo_src4_vld
  wire :iobdg_dbg_portb_lo_i_am_hi

  instance :iobdg_dbg_iob, IobdgDbgIob
  port [:iobdg_dbg_iob, :iob_dbg_bus] => :iobdg_dbg_iob_iob_dbg_bus
  port [:iobdg_dbg_iob, :iob_jbi_pio_data_d1] => :iobdg_dbg_iob_iob_jbi_pio_data_d1
  port [:iobdg_dbg_iob, :jbi_iob_pio_data_d1] => :iobdg_dbg_iob_jbi_iob_pio_data_d1
  port :rst_l => [:iobdg_dbg_iob, :rst_l]
  port :clk => [:iobdg_dbg_iob, :clk]
  port :c2i_packet => [:iobdg_dbg_iob, :c2i_packet]
  port :ucb_buf_acpt => [:iobdg_dbg_iob, :ucb_buf_acpt]
  port :creg_dbg_iob_vis_ctrl => [:iobdg_dbg_iob, :creg_dbg_iob_vis_ctrl]
  port :iob_clk_vld => [:iobdg_dbg_iob, :iob_clk_vld]
  port :iob_clk_data => [:iobdg_dbg_iob, :iob_clk_data]
  port :clk_iob_stall => [:iobdg_dbg_iob, :clk_iob_stall]
  port :iob_dram02_vld => [:iobdg_dbg_iob, :iob_dram02_vld]
  port :iob_dram02_data => [:iobdg_dbg_iob, :iob_dram02_data]
  port :dram02_iob_stall => [:iobdg_dbg_iob, :dram02_iob_stall]
  port :iob_dram13_vld => [:iobdg_dbg_iob, :iob_dram13_vld]
  port :iob_dram13_data => [:iobdg_dbg_iob, :iob_dram13_data]
  port :dram13_iob_stall => [:iobdg_dbg_iob, :dram13_iob_stall]
  port :iob_jbi_pio_vld => [:iobdg_dbg_iob, :iob_jbi_pio_vld]
  port :iob_jbi_pio_data => [:iobdg_dbg_iob, :iob_jbi_pio_data]
  port :jbi_iob_pio_stall => [:iobdg_dbg_iob, :jbi_iob_pio_stall]
  port :iob_jbi_spi_vld => [:iobdg_dbg_iob, :iob_jbi_spi_vld]
  port :iob_jbi_spi_data => [:iobdg_dbg_iob, :iob_jbi_spi_data]
  port :jbi_iob_spi_stall => [:iobdg_dbg_iob, :jbi_iob_spi_stall]
  port :iob_tap_vld => [:iobdg_dbg_iob, :iob_tap_vld]
  port :iob_tap_data => [:iobdg_dbg_iob, :iob_tap_data]
  port :tap_iob_stall => [:iobdg_dbg_iob, :tap_iob_stall]
  port :clk_iob_vld => [:iobdg_dbg_iob, :clk_iob_vld]
  port :clk_iob_data => [:iobdg_dbg_iob, :clk_iob_data]
  port :iob_clk_stall => [:iobdg_dbg_iob, :iob_clk_stall]
  port :dram02_iob_vld => [:iobdg_dbg_iob, :dram02_iob_vld]
  port :dram02_iob_data => [:iobdg_dbg_iob, :dram02_iob_data]
  port :iob_dram02_stall => [:iobdg_dbg_iob, :iob_dram02_stall]
  port :dram13_iob_vld => [:iobdg_dbg_iob, :dram13_iob_vld]
  port :dram13_iob_data => [:iobdg_dbg_iob, :dram13_iob_data]
  port :iob_dram13_stall => [:iobdg_dbg_iob, :iob_dram13_stall]
  port :jbi_iob_pio_vld => [:iobdg_dbg_iob, :jbi_iob_pio_vld]
  port :jbi_iob_pio_data => [:iobdg_dbg_iob, :jbi_iob_pio_data]
  port :iob_jbi_pio_stall => [:iobdg_dbg_iob, :iob_jbi_pio_stall]
  port :jbi_iob_spi_vld => [:iobdg_dbg_iob, :jbi_iob_spi_vld]
  port :jbi_iob_spi_data => [:iobdg_dbg_iob, :jbi_iob_spi_data]
  port :iob_jbi_spi_stall => [:iobdg_dbg_iob, :iob_jbi_spi_stall]
  port :tap_iob_vld => [:iobdg_dbg_iob, :tap_iob_vld]
  port :tap_iob_data => [:iobdg_dbg_iob, :tap_iob_data]
  port :iob_tap_stall => [:iobdg_dbg_iob, :iob_tap_stall]

  instance :iob_vld_bus_d1_ff, DffNs41, SIZE: 6
  port :iob_vld_bus => [:iob_vld_bus_d1_ff, :din]
  port :clk => [:iob_vld_bus_d1_ff, :clk]
  port [:iob_vld_bus_d1_ff, :q] => :iob_vld_bus_d1

  instance :iob_stall_bus_d1_ff, DffNs41, SIZE: 6
  port :iob_stall_bus => [:iob_stall_bus_d1_ff, :din]
  port :clk => [:iob_stall_bus_d1_ff, :clk]
  port [:iob_stall_bus_d1_ff, :q] => :iob_stall_bus_d1

  instance :iobdg_dbg_l2, IobdgDbgL2
  port [:iobdg_dbg_l2, :l2_dbg_vld] => :l2_dbg_vld
  port [:iobdg_dbg_l2, :l2_dbg_tstamp] => :iobdg_dbg_l2_l2_dbg_tstamp
  port [:iobdg_dbg_l2, :l2_dbg_data] => :iobdg_dbg_l2_l2_dbg_data
  port [:iobdg_dbg_l2, :iob_clk_l2_tr] => :iob_clk_l2_tr
  port [:iobdg_dbg_l2, :l2_vis_buf_wr_lo_l] => :l2_vis_buf_wr_lo_l
  port [:iobdg_dbg_l2, :l2_vis_buf_wr_hi_l] => :l2_vis_buf_wr_hi_l
  port [:iobdg_dbg_l2, :l2_vis_buf_rd_lo_l] => :l2_vis_buf_rd_lo_l
  port [:iobdg_dbg_l2, :l2_vis_buf_rd_hi_l] => :l2_vis_buf_rd_hi_l
  port [:iobdg_dbg_l2, :l2_vis_buf_tail_ptr] => :iobdg_dbg_l2_l2_vis_buf_tail_ptr
  port [:iobdg_dbg_l2, :l2_vis_buf_head_ptr] => :iobdg_dbg_l2_l2_vis_buf_head_ptr
  port [:iobdg_dbg_l2, :l2_vis_buf_din_lo] => :iobdg_dbg_l2_l2_vis_buf_din_lo
  port [:iobdg_dbg_l2, :l2_vis_buf_din_hi] => :iobdg_dbg_l2_l2_vis_buf_din_hi
  port :cpu_rst_l => [:iobdg_dbg_l2, :cpu_rst_l]
  port :rst_l => [:iobdg_dbg_l2, :rst_l]
  port :cpu_clk => [:iobdg_dbg_l2, :cpu_clk]
  port :clk => [:iobdg_dbg_l2, :clk]
  port :tx_sync => [:iobdg_dbg_l2, :tx_sync]
  port :rx_sync => [:iobdg_dbg_l2, :rx_sync]
  port :l2_dbgbus_01 => [:iobdg_dbg_l2, :l2_dbgbus_01]
  port :l2_dbgbus_23 => [:iobdg_dbg_l2, :l2_dbgbus_23]
  port :dbg_en_01 => [:iobdg_dbg_l2, :dbg_en_01]
  port :dbg_en_23 => [:iobdg_dbg_l2, :dbg_en_23]
  port :creg_dbg_l2_vis_ctrl => [:iobdg_dbg_l2, :creg_dbg_l2_vis_ctrl]
  port :creg_dbg_l2_vis_maska_s => [:iobdg_dbg_l2, :creg_dbg_l2_vis_maska_s]
  port :creg_dbg_l2_vis_cmpa_s => [:iobdg_dbg_l2, :creg_dbg_l2_vis_cmpa_s]
  port :creg_dbg_l2_vis_maskb_s => [:iobdg_dbg_l2, :creg_dbg_l2_vis_maskb_s]
  port :creg_dbg_l2_vis_cmpb_s => [:iobdg_dbg_l2, :creg_dbg_l2_vis_cmpb_s]
  port :creg_dbg_l2_vis_trig_delay_s => [:iobdg_dbg_l2, :creg_dbg_l2_vis_trig_delay_s]
  port :l2_vis_buf_dout_lo => [:iobdg_dbg_l2, :l2_vis_buf_dout_lo]
  port :l2_vis_buf_dout_hi => [:iobdg_dbg_l2, :l2_vis_buf_dout_hi]

  instance :iobdg_dbg_porta, IobdgDbgPorta
  port [:iobdg_dbg_porta, :iob_io_dbg_data] => :iobdg_dbg_porta_iob_io_dbg_data
  port [:iobdg_dbg_porta, :iob_io_dbg_en] => :iob_io_dbg_en
  port [:iobdg_dbg_porta, :iob_io_dbg_ck_p] => :iobdg_dbg_porta_iob_io_dbg_ck_p
  port [:iobdg_dbg_porta, :iob_io_dbg_ck_n] => :iobdg_dbg_porta_iob_io_dbg_ck_n
  port [:iobdg_dbg_porta, :l2_vis_armin] => :l2_vis_armin
  port [:iobdg_dbg_porta, :iob_clk_tr] => :iob_clk_tr
  port :rst_l => [:iobdg_dbg_porta, :rst_l]
  port :clk => [:iobdg_dbg_porta, :clk]
  port :l2_dbg_data => [:iobdg_dbg_porta, :src0_data]
  port :iobdg_dbg_porta_src1_data => [:iobdg_dbg_porta, :src1_data]
  port :iobdg_dbg_porta_src2_data => [:iobdg_dbg_porta, :src2_data]
  port :iobdg_dbg_porta_src3_data => [:iobdg_dbg_porta, :src3_data]
  port :iobdg_dbg_porta_src4_data => [:iobdg_dbg_porta, :src4_data]
  port :l2_dbg_vld => [:iobdg_dbg_porta, :src0_vld]
  port :l2_dbg_vld => [:iobdg_dbg_porta, :src1_vld]
  port :iobdg_dbg_porta_src2_vld => [:iobdg_dbg_porta, :src2_vld]
  port :iobdg_dbg_porta_src3_vld => [:iobdg_dbg_porta, :src3_vld]
  port :iobdg_dbg_porta_src4_vld => [:iobdg_dbg_porta, :src4_vld]
  port :creg_dbg_enet_ctrl => [:iobdg_dbg_porta, :creg_dbg_enet_ctrl]
  port :creg_dbg_enet_idleval => [:iobdg_dbg_porta, :creg_dbg_enet_idleval]
  port :io_trigin => [:iobdg_dbg_porta, :io_trigin]

  instance :iobdg_dbg_portb_hi, IobdgDbgPortb
  port [:iobdg_dbg_portb_hi, :dbg_data] => :iobdg_dbg_portb_hi_dbg_data
  port [:iobdg_dbg_portb_hi, :dbg_vld] => :iob_jbi_dbg_hi_vld
  port :rst_l => [:iobdg_dbg_portb_hi, :rst_l]
  port :clk => [:iobdg_dbg_portb_hi, :clk]
  port :iobdg_dbg_portb_hi_src0_data => [:iobdg_dbg_portb_hi, :src0_data]
  port :iobdg_dbg_portb_hi_src2_data => [:iobdg_dbg_portb_hi, :src2_data]
  port :iobdg_dbg_portb_hi_src3_data => [:iobdg_dbg_portb_hi, :src3_data]
  port :iobdg_dbg_portb_hi_src4_data => [:iobdg_dbg_portb_hi, :src4_data]
  port :l2_dbg_vld => [:iobdg_dbg_portb_hi, :src0_vld]
  port :iobdg_dbg_portb_hi_src2_vld => [:iobdg_dbg_portb_hi, :src2_vld]
  port :iobdg_dbg_portb_hi_src3_vld => [:iobdg_dbg_portb_hi, :src3_vld]
  port :iobdg_dbg_portb_hi_src4_vld => [:iobdg_dbg_portb_hi, :src4_vld]
  port :iobdg_dbg_portb_hi_i_am_hi => [:iobdg_dbg_portb_hi, :i_am_hi]
  port :creg_dbg_jbus_ctrl => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_ctrl]
  port :creg_dbg_jbus_hi_mask0 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_mask0]
  port :creg_dbg_jbus_hi_cmp0 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_cmp0]
  port :creg_dbg_jbus_hi_cnt0 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_cnt0]
  port :creg_dbg_jbus_hi_mask1 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_mask1]
  port :creg_dbg_jbus_hi_cmp1 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_cmp1]
  port :creg_dbg_jbus_hi_cnt1 => [:iobdg_dbg_portb_hi, :creg_dbg_jbus_cnt1]

  instance :iobdg_dbg_portb_lo, IobdgDbgPortb
  port [:iobdg_dbg_portb_lo, :dbg_data] => :iobdg_dbg_portb_lo_dbg_data
  port [:iobdg_dbg_portb_lo, :dbg_vld] => :iob_jbi_dbg_lo_vld
  port :rst_l => [:iobdg_dbg_portb_lo, :rst_l]
  port :clk => [:iobdg_dbg_portb_lo, :clk]
  port :iobdg_dbg_portb_lo_src0_data => [:iobdg_dbg_portb_lo, :src0_data]
  port :iobdg_dbg_portb_lo_src2_data => [:iobdg_dbg_portb_lo, :src2_data]
  port :iobdg_dbg_portb_lo_src3_data => [:iobdg_dbg_portb_lo, :src3_data]
  port :iobdg_dbg_portb_lo_src4_data => [:iobdg_dbg_portb_lo, :src4_data]
  port :l2_dbg_vld => [:iobdg_dbg_portb_lo, :src0_vld]
  port :iobdg_dbg_portb_lo_src2_vld => [:iobdg_dbg_portb_lo, :src2_vld]
  port :iobdg_dbg_portb_lo_src3_vld => [:iobdg_dbg_portb_lo, :src3_vld]
  port :iobdg_dbg_portb_lo_src4_vld => [:iobdg_dbg_portb_lo, :src4_vld]
  port :iobdg_dbg_portb_lo_i_am_hi => [:iobdg_dbg_portb_lo, :i_am_hi]
  port :creg_dbg_jbus_ctrl => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_ctrl]
  port :creg_dbg_jbus_lo_mask0 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_mask0]
  port :creg_dbg_jbus_lo_cmp0 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_cmp0]
  port :creg_dbg_jbus_lo_cnt0 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_cnt0]
  port :creg_dbg_jbus_lo_mask1 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_mask1]
  port :creg_dbg_jbus_lo_cmp1 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_cmp1]
  port :creg_dbg_jbus_lo_cnt1 => [:iobdg_dbg_portb_lo, :creg_dbg_jbus_cnt1]

  behavior do
    iob_vld_bus <= cat(
      iob_dbg_bus[43], iob_dbg_bus[41], iob_dbg_bus[39], iob_dbg_bus[37], iob_dbg_bus[35],
      iob_dbg_bus[33]
    )
    iob_stall_bus <= cat(
      iob_dbg_bus[42], iob_dbg_bus[40], iob_dbg_bus[38], iob_dbg_bus[36], iob_dbg_bus[34],
      iob_dbg_bus[32]
    )
    iob_vld_qual_bus <= (iob_vld_bus & (~iob_stall_bus_d1))
    iob_soh_bus <= ((~iob_vld_bus_d1) & iob_vld_bus)
    iob_dbg_bus <= iobdg_dbg_iob_iob_dbg_bus
    iob_jbi_pio_data_d1 <= iobdg_dbg_iob_iob_jbi_pio_data_d1
    jbi_iob_pio_data_d1 <= iobdg_dbg_iob_jbi_iob_pio_data_d1
    l2_dbg_tstamp <= iobdg_dbg_l2_l2_dbg_tstamp
    l2_dbg_data <= iobdg_dbg_l2_l2_dbg_data
    l2_vis_buf_tail_ptr <= iobdg_dbg_l2_l2_vis_buf_tail_ptr
    l2_vis_buf_head_ptr <= iobdg_dbg_l2_l2_vis_buf_head_ptr
    l2_vis_buf_din_lo <= iobdg_dbg_l2_l2_vis_buf_din_lo
    l2_vis_buf_din_hi <= iobdg_dbg_l2_l2_vis_buf_din_hi
    iob_io_dbg_data <= iobdg_dbg_porta_iob_io_dbg_data
    iob_io_dbg_ck_p <= iobdg_dbg_porta_iob_io_dbg_ck_p
    iob_io_dbg_ck_n <= iobdg_dbg_porta_iob_io_dbg_ck_n
    iobdg_dbg_porta_src1_data <= cat(l2_dbg_data[39..30], l2_dbg_tstamp, l2_dbg_data[21..0])
    iobdg_dbg_porta_src2_data <= iob_dbg_bus[39..0]
    iobdg_dbg_porta_src3_data <= cat(lit(0, width: 1), reduce_or(iob_soh_bus), iob_vld_qual_bus, iob_dbg_bus[31..0])
    iobdg_dbg_porta_src4_data <= cat(iob_dbg_bus[39..35], iob_dbg_bus[41], iob_dbg_bus[33..0])
    iobdg_dbg_porta_src2_vld <= lit(1, width: 1)
    iobdg_dbg_porta_src3_vld <= reduce_or(iob_vld_qual_bus)
    iobdg_dbg_porta_src4_vld <= iob_dbg_bus[43]
    iob_jbi_dbg_hi_data <= iobdg_dbg_portb_hi_dbg_data
    iobdg_dbg_portb_hi_src0_data <= cat(l2_dbg_vld, l2_dbg_tstamp, l2_dbg_data)
    iobdg_dbg_portb_hi_src2_data <= cat(
      iob_vld_qual_bus[4], lit(0, width: 4), iob_soh_bus[5..4], iob_vld_qual_bus[5..4],
      iob_dbg_bus[39..0]
    )
    iobdg_dbg_portb_hi_src3_data <= cat(
      iob_vld_qual_bus[4], lit(0, width: 4), iob_soh_bus[5..4], iob_vld_qual_bus[5..4],
      iob_soh_bus[3..0], iob_vld_qual_bus[3..0], iob_dbg_bus[31..0]
    )
    iobdg_dbg_portb_hi_src4_data <= cat(iob_dbg_bus[40], lit(0, width: 4), iob_dbg_bus)
    iobdg_dbg_portb_hi_src2_vld <= reduce_or(iob_vld_qual_bus[5..4])
    iobdg_dbg_portb_hi_src3_vld <= reduce_or(iob_vld_qual_bus)
    iobdg_dbg_portb_hi_src4_vld <= lit(1, width: 1)
    iobdg_dbg_portb_hi_i_am_hi <= lit(1, width: 1)
    iob_jbi_dbg_lo_data <= iobdg_dbg_portb_lo_dbg_data
    iobdg_dbg_portb_lo_src0_data <= cat(l2_dbg_vld, l2_dbg_tstamp, l2_dbg_data)
    iobdg_dbg_portb_lo_src2_data <= cat(
      iob_vld_qual_bus[4], lit(0, width: 4), iob_soh_bus[5..4], iob_vld_qual_bus[5..4],
      jbi_iob_pio_data_d1[7..0], iob_jbi_pio_data_d1[31..0]
    )
    iobdg_dbg_portb_lo_src3_data <= cat(
      iob_vld_qual_bus[4], lit(0, width: 4), iob_soh_bus[5..4], iob_vld_qual_bus[5..4],
      iob_soh_bus[3..0], iob_vld_qual_bus[3..0], iob_dbg_bus[31..0]
    )
    iobdg_dbg_portb_lo_src4_data <= cat(iob_dbg_bus[40], lit(0, width: 4), iob_dbg_bus)
    iobdg_dbg_portb_lo_src2_vld <= reduce_or(iob_vld_qual_bus[5..4])
    iobdg_dbg_portb_lo_src3_vld <= reduce_or(iob_vld_qual_bus)
    iobdg_dbg_portb_lo_src4_vld <= lit(1, width: 1)
    iobdg_dbg_portb_lo_i_am_hi <= lit(0, width: 1)
  end
end

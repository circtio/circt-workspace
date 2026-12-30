# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: efc.v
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

# design/sys/iop/efc/rtl/efc.v:36 (fixed configuration)
class Efc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "efc"
  end

  input :phase_10ps
  input :physical_efa_word0, width: 32
  input :physical_efa_ack
  output :physical_efa_request
  output :physical_efa_valid
  output :efc_ctu_scanout
  output :efc_ctu_data_out
  output :efc_spc1357_fuse_clk1
  output :efc_spc1357_fuse_clk2
  output :efc_spc0246_fuse_clk1
  output :efc_spc0246_fuse_clk2
  output :efc_spc1357_fuse_data
  output :efc_spc0246_fuse_data
  output :efc_spc7_ifuse_ashift
  output :efc_spc7_ifuse_dshift
  output :efc_spc7_dfuse_ashift
  output :efc_spc7_dfuse_dshift
  output :efc_spc6_ifuse_ashift
  output :efc_spc6_ifuse_dshift
  output :efc_spc6_dfuse_ashift
  output :efc_spc6_dfuse_dshift
  output :efc_spc5_ifuse_ashift
  output :efc_spc5_ifuse_dshift
  output :efc_spc5_dfuse_ashift
  output :efc_spc5_dfuse_dshift
  output :efc_spc4_ifuse_ashift
  output :efc_spc4_ifuse_dshift
  output :efc_spc4_dfuse_ashift
  output :efc_spc4_dfuse_dshift
  output :efc_spc3_ifuse_ashift
  output :efc_spc3_ifuse_dshift
  output :efc_spc3_dfuse_ashift
  output :efc_spc3_dfuse_dshift
  output :efc_spc2_ifuse_ashift
  output :efc_spc2_ifuse_dshift
  output :efc_spc2_dfuse_ashift
  output :efc_spc2_dfuse_dshift
  output :efc_spc1_ifuse_ashift
  output :efc_spc1_ifuse_dshift
  output :efc_spc1_dfuse_ashift
  output :efc_spc1_dfuse_dshift
  output :efc_spc0_ifuse_ashift
  output :efc_spc0_ifuse_dshift
  output :efc_spc0_dfuse_ashift
  output :efc_spc0_dfuse_dshift
  output :efc_sctag02_fuse_clk1
  output :efc_sctag02_fuse_clk2
  output :efc_sctag02_fuse_data
  output :efc_sctag13_fuse_clk1
  output :efc_sctag13_fuse_clk2
  output :efc_sctag13_fuse_data
  output :efc_sctag3_fuse_ashift
  output :efc_sctag3_fuse_dshift
  output :efc_sctag2_fuse_ashift
  output :efc_sctag2_fuse_dshift
  output :efc_sctag1_fuse_ashift
  output :efc_sctag1_fuse_dshift
  output :efc_sctag0_fuse_ashift
  output :efc_sctag0_fuse_dshift
  output :efc_scdata02_fuse_clk1
  output :efc_scdata02_fuse_clk2
  output :efc_scdata02_fuse_data
  output :efc_scdata13_fuse_clk1
  output :efc_scdata13_fuse_clk2
  output :efc_scdata13_fuse_data
  output :efc_scdata3_fuse_ashift
  output :efc_scdata3_fuse_dshift
  output :efc_scdata2_fuse_ashift
  output :efc_scdata2_fuse_dshift
  output :efc_scdata1_fuse_ashift
  output :efc_scdata1_fuse_dshift
  output :efc_scdata0_fuse_ashift
  output :efc_scdata0_fuse_dshift
  output :efc_iob_fuse_clk1
  output :efc_iob_fuse_data
  output :efc_iob_sernum0_dshift
  output :efc_iob_sernum1_dshift
  output :efc_iob_sernum2_dshift
  output :efc_iob_fusestat_dshift
  output :efc_iob_coreavail_dshift
  input :io_vpp
  input :vddo
  input :jbus_gclk
  input :jbus_arst_l
  input :jbus_grst_l
  input :ctu_tst_scanmode
  input :clk_efc_cken
  input :global_shift_enable
  input :ctu_efc_scanin
  input :jbus_adbginit_l
  input :jbus_gdbginit_l
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scan_disable
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain
  input :ctu_efc_rowaddr, width: 7
  input :ctu_efc_coladdr, width: 5
  input :io_pgrm_en
  input :ctu_efc_read_en
  input :ctu_efc_read_mode, width: 3
  input :ctu_efc_read_start
  input :ctu_efc_fuse_bypass
  input :ctu_efc_dest_sample
  input :ctu_efc_data_in
  input :ctu_efc_updatedr
  input :ctu_efc_shiftdr
  input :ctu_efc_capturedr
  input :tck
  input :spc7_efc_ifuse_data
  input :spc7_efc_dfuse_data
  input :spc6_efc_ifuse_data
  input :spc6_efc_dfuse_data
  input :spc5_efc_ifuse_data
  input :spc5_efc_dfuse_data
  input :spc4_efc_ifuse_data
  input :spc4_efc_dfuse_data
  input :spc3_efc_ifuse_data
  input :spc3_efc_dfuse_data
  input :spc2_efc_ifuse_data
  input :spc2_efc_dfuse_data
  input :spc1_efc_ifuse_data
  input :spc1_efc_dfuse_data
  input :spc0_efc_ifuse_data
  input :spc0_efc_dfuse_data
  input :sctag3_efc_fuse_data
  input :sctag2_efc_fuse_data
  input :sctag1_efc_fuse_data
  input :sctag0_efc_fuse_data
  input :scdata3_efc_fuse_data
  input :scdata2_efc_fuse_data
  input :scdata1_efc_fuse_data
  input :scdata0_efc_fuse_data

  wire :efa_sbc_data, width: 32
  wire :por_n
  wire :pwr_ok
  wire :sbc_efa_bit_addr, width: 5
  wire :sbc_efa_margin0_rd
  wire :sbc_efa_margin1_rd
  wire :sbc_efa_power_down
  wire :sbc_efa_read_en
  wire :sbc_efa_sup_det_rd
  wire :sbc_efa_word_addr, width: 6
  wire :se
  wire :testmode_l
  wire :efc_rst_l
  wire :jbus_rclk
  wire :MT_long_chain_so_0
  wire :short_chain_so_0
  wire :so_0
  wire :u_jbus_header_si
  wire :u_jbus_header_se
  wire :test_stub_scan_long_chain_so_1
  wire :test_stub_scan_short_chain_so_1
  wire :test_stub_scan_long_chain_so_2
  wire :test_stub_scan_short_chain_so_2
  wire :u_efa_efa_sbc_data, width: 32
  wire :u_efa_si
  wire :u_efa_se
  wire :u_efa_stdc_sbc_efa_word_addr, width: 6
  wire :u_efa_stdc_sbc_efa_bit_addr, width: 5

  instance :u_jbus_header, BwClkClEfcJbus
  port :phase_10ps => [:u_jbus_header, :phase_10ps]
  port [:u_jbus_header, :cluster_grst_l] => :efc_rst_l
  port [:u_jbus_header, :rclk] => :jbus_rclk
  port :jbus_gclk => [:u_jbus_header, :gclk]
  port :clk_efc_cken => [:u_jbus_header, :cluster_cken]
  port :jbus_arst_l => [:u_jbus_header, :arst_l]
  port :jbus_grst_l => [:u_jbus_header, :grst_l]
  port :jbus_adbginit_l => [:u_jbus_header, :adbginit_l]
  port :jbus_gdbginit_l => [:u_jbus_header, :gdbginit_l]
  port :u_jbus_header_si => [:u_jbus_header, :si]
  port :u_jbus_header_se => [:u_jbus_header, :se]

  instance :test_stub_scan, TestStubScan
  port [:test_stub_scan, :se] => :se
  port [:test_stub_scan, :testmode_l] => :testmode_l
  port [:test_stub_scan, :so_0] => :so_0
  port :ctu_tst_pre_grst_l => [:test_stub_scan, :ctu_tst_pre_grst_l]
  port :jbus_arst_l => [:test_stub_scan, :arst_l]
  port :global_shift_enable => [:test_stub_scan, :global_shift_enable]
  port :ctu_tst_scan_disable => [:test_stub_scan, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:test_stub_scan, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:test_stub_scan, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:test_stub_scan, :ctu_tst_short_chain]
  port :MT_long_chain_so_0 => [:test_stub_scan, :long_chain_so_0]
  port :short_chain_so_0 => [:test_stub_scan, :short_chain_so_0]
  port :test_stub_scan_long_chain_so_1 => [:test_stub_scan, :long_chain_so_1]
  port :test_stub_scan_short_chain_so_1 => [:test_stub_scan, :short_chain_so_1]
  port :test_stub_scan_long_chain_so_2 => [:test_stub_scan, :long_chain_so_2]
  port :test_stub_scan_short_chain_so_2 => [:test_stub_scan, :short_chain_so_2]

  instance :u_efa, BwREfa
  port :physical_efa_word0 => [:u_efa, :physical_efa_word0]
  port :physical_efa_ack => [:u_efa, :physical_efa_ack]
  port [:u_efa, :physical_efa_request] => :physical_efa_request
  port [:u_efa, :physical_efa_valid] => :physical_efa_valid
  port :io_vpp => [:u_efa, :vpp]
  port :io_pgrm_en => [:u_efa, :pi_efa_prog_en]
  port :sbc_efa_read_en => [:u_efa, :sbc_efa_read_en]
  port :sbc_efa_word_addr => [:u_efa, :sbc_efa_word_addr]
  port :sbc_efa_bit_addr => [:u_efa, :sbc_efa_bit_addr]
  port :sbc_efa_margin0_rd => [:u_efa, :sbc_efa_margin0_rd]
  port :sbc_efa_margin1_rd => [:u_efa, :sbc_efa_margin1_rd]
  port [:u_efa, :efa_sbc_data] => :u_efa_efa_sbc_data
  port :pwr_ok => [:u_efa, :pwr_ok]
  port :por_n => [:u_efa, :por_n]
  port :sbc_efa_sup_det_rd => [:u_efa, :sbc_efa_sup_det_rd]
  port :sbc_efa_power_down => [:u_efa, :sbc_efa_power_down]
  port :u_efa_si => [:u_efa, :si]
  port :u_efa_se => [:u_efa, :se]
  port :vddo => [:u_efa, :vddo]
  port :jbus_rclk => [:u_efa, :clk]

  instance :u_efa_stdc, EfcStdc
  port [:u_efa_stdc, :efc_ctu_data_out] => :efc_ctu_data_out
  port [:u_efa_stdc, :efc_spc1357_fuse_clk1] => :efc_spc1357_fuse_clk1
  port [:u_efa_stdc, :efc_spc1357_fuse_clk2] => :efc_spc1357_fuse_clk2
  port [:u_efa_stdc, :efc_spc0246_fuse_clk1] => :efc_spc0246_fuse_clk1
  port [:u_efa_stdc, :efc_spc0246_fuse_clk2] => :efc_spc0246_fuse_clk2
  port [:u_efa_stdc, :efc_spc1357_fuse_data] => :efc_spc1357_fuse_data
  port [:u_efa_stdc, :efc_spc0246_fuse_data] => :efc_spc0246_fuse_data
  port [:u_efa_stdc, :efc_spc7_ifuse_ashift] => :efc_spc7_ifuse_ashift
  port [:u_efa_stdc, :efc_spc7_ifuse_dshift] => :efc_spc7_ifuse_dshift
  port [:u_efa_stdc, :efc_spc7_dfuse_ashift] => :efc_spc7_dfuse_ashift
  port [:u_efa_stdc, :efc_spc7_dfuse_dshift] => :efc_spc7_dfuse_dshift
  port [:u_efa_stdc, :efc_spc6_ifuse_ashift] => :efc_spc6_ifuse_ashift
  port [:u_efa_stdc, :efc_spc6_ifuse_dshift] => :efc_spc6_ifuse_dshift
  port [:u_efa_stdc, :efc_spc6_dfuse_ashift] => :efc_spc6_dfuse_ashift
  port [:u_efa_stdc, :efc_spc6_dfuse_dshift] => :efc_spc6_dfuse_dshift
  port [:u_efa_stdc, :efc_spc5_ifuse_ashift] => :efc_spc5_ifuse_ashift
  port [:u_efa_stdc, :efc_spc5_ifuse_dshift] => :efc_spc5_ifuse_dshift
  port [:u_efa_stdc, :efc_spc5_dfuse_ashift] => :efc_spc5_dfuse_ashift
  port [:u_efa_stdc, :efc_spc5_dfuse_dshift] => :efc_spc5_dfuse_dshift
  port [:u_efa_stdc, :efc_spc4_ifuse_ashift] => :efc_spc4_ifuse_ashift
  port [:u_efa_stdc, :efc_spc4_ifuse_dshift] => :efc_spc4_ifuse_dshift
  port [:u_efa_stdc, :efc_spc4_dfuse_ashift] => :efc_spc4_dfuse_ashift
  port [:u_efa_stdc, :efc_spc4_dfuse_dshift] => :efc_spc4_dfuse_dshift
  port [:u_efa_stdc, :efc_spc3_ifuse_ashift] => :efc_spc3_ifuse_ashift
  port [:u_efa_stdc, :efc_spc3_ifuse_dshift] => :efc_spc3_ifuse_dshift
  port [:u_efa_stdc, :efc_spc3_dfuse_ashift] => :efc_spc3_dfuse_ashift
  port [:u_efa_stdc, :efc_spc3_dfuse_dshift] => :efc_spc3_dfuse_dshift
  port [:u_efa_stdc, :efc_spc2_ifuse_ashift] => :efc_spc2_ifuse_ashift
  port [:u_efa_stdc, :efc_spc2_ifuse_dshift] => :efc_spc2_ifuse_dshift
  port [:u_efa_stdc, :efc_spc2_dfuse_ashift] => :efc_spc2_dfuse_ashift
  port [:u_efa_stdc, :efc_spc2_dfuse_dshift] => :efc_spc2_dfuse_dshift
  port [:u_efa_stdc, :efc_spc1_ifuse_ashift] => :efc_spc1_ifuse_ashift
  port [:u_efa_stdc, :efc_spc1_ifuse_dshift] => :efc_spc1_ifuse_dshift
  port [:u_efa_stdc, :efc_spc1_dfuse_ashift] => :efc_spc1_dfuse_ashift
  port [:u_efa_stdc, :efc_spc1_dfuse_dshift] => :efc_spc1_dfuse_dshift
  port [:u_efa_stdc, :efc_spc0_ifuse_ashift] => :efc_spc0_ifuse_ashift
  port [:u_efa_stdc, :efc_spc0_ifuse_dshift] => :efc_spc0_ifuse_dshift
  port [:u_efa_stdc, :efc_spc0_dfuse_ashift] => :efc_spc0_dfuse_ashift
  port [:u_efa_stdc, :efc_spc0_dfuse_dshift] => :efc_spc0_dfuse_dshift
  port [:u_efa_stdc, :efc_sctag02_fuse_clk1] => :efc_sctag02_fuse_clk1
  port [:u_efa_stdc, :efc_sctag02_fuse_clk2] => :efc_sctag02_fuse_clk2
  port [:u_efa_stdc, :efc_sctag02_fuse_data] => :efc_sctag02_fuse_data
  port [:u_efa_stdc, :efc_sctag13_fuse_clk1] => :efc_sctag13_fuse_clk1
  port [:u_efa_stdc, :efc_sctag13_fuse_clk2] => :efc_sctag13_fuse_clk2
  port [:u_efa_stdc, :efc_sctag13_fuse_data] => :efc_sctag13_fuse_data
  port [:u_efa_stdc, :efc_sctag3_fuse_ashift] => :efc_sctag3_fuse_ashift
  port [:u_efa_stdc, :efc_sctag3_fuse_dshift] => :efc_sctag3_fuse_dshift
  port [:u_efa_stdc, :efc_sctag2_fuse_ashift] => :efc_sctag2_fuse_ashift
  port [:u_efa_stdc, :efc_sctag2_fuse_dshift] => :efc_sctag2_fuse_dshift
  port [:u_efa_stdc, :efc_sctag1_fuse_ashift] => :efc_sctag1_fuse_ashift
  port [:u_efa_stdc, :efc_sctag1_fuse_dshift] => :efc_sctag1_fuse_dshift
  port [:u_efa_stdc, :efc_sctag0_fuse_ashift] => :efc_sctag0_fuse_ashift
  port [:u_efa_stdc, :efc_sctag0_fuse_dshift] => :efc_sctag0_fuse_dshift
  port [:u_efa_stdc, :efc_scdata02_fuse_clk1] => :efc_scdata02_fuse_clk1
  port [:u_efa_stdc, :efc_scdata02_fuse_clk2] => :efc_scdata02_fuse_clk2
  port [:u_efa_stdc, :efc_scdata02_fuse_data] => :efc_scdata02_fuse_data
  port [:u_efa_stdc, :efc_scdata13_fuse_clk1] => :efc_scdata13_fuse_clk1
  port [:u_efa_stdc, :efc_scdata13_fuse_clk2] => :efc_scdata13_fuse_clk2
  port [:u_efa_stdc, :efc_scdata13_fuse_data] => :efc_scdata13_fuse_data
  port [:u_efa_stdc, :efc_scdata3_fuse_ashift] => :efc_scdata3_fuse_ashift
  port [:u_efa_stdc, :efc_scdata3_fuse_dshift] => :efc_scdata3_fuse_dshift
  port [:u_efa_stdc, :efc_scdata2_fuse_ashift] => :efc_scdata2_fuse_ashift
  port [:u_efa_stdc, :efc_scdata2_fuse_dshift] => :efc_scdata2_fuse_dshift
  port [:u_efa_stdc, :efc_scdata1_fuse_ashift] => :efc_scdata1_fuse_ashift
  port [:u_efa_stdc, :efc_scdata1_fuse_dshift] => :efc_scdata1_fuse_dshift
  port [:u_efa_stdc, :efc_scdata0_fuse_ashift] => :efc_scdata0_fuse_ashift
  port [:u_efa_stdc, :efc_scdata0_fuse_dshift] => :efc_scdata0_fuse_dshift
  port [:u_efa_stdc, :efc_iob_fuse_clk1] => :efc_iob_fuse_clk1
  port [:u_efa_stdc, :efc_iob_fuse_data] => :efc_iob_fuse_data
  port [:u_efa_stdc, :efc_iob_sernum0_dshift] => :efc_iob_sernum0_dshift
  port [:u_efa_stdc, :efc_iob_sernum1_dshift] => :efc_iob_sernum1_dshift
  port [:u_efa_stdc, :efc_iob_sernum2_dshift] => :efc_iob_sernum2_dshift
  port [:u_efa_stdc, :efc_iob_fusestat_dshift] => :efc_iob_fusestat_dshift
  port [:u_efa_stdc, :efc_iob_coreavail_dshift] => :efc_iob_coreavail_dshift
  port [:u_efa_stdc, :sbc_efa_read_en] => :sbc_efa_read_en
  port [:u_efa_stdc, :sbc_efa_word_addr] => :u_efa_stdc_sbc_efa_word_addr
  port [:u_efa_stdc, :sbc_efa_bit_addr] => :u_efa_stdc_sbc_efa_bit_addr
  port [:u_efa_stdc, :sbc_efa_margin0_rd] => :sbc_efa_margin0_rd
  port [:u_efa_stdc, :sbc_efa_margin1_rd] => :sbc_efa_margin1_rd
  port [:u_efa_stdc, :pwr_ok] => :pwr_ok
  port [:u_efa_stdc, :por_n] => :por_n
  port [:u_efa_stdc, :sbc_efa_sup_det_rd] => :sbc_efa_sup_det_rd
  port [:u_efa_stdc, :sbc_efa_power_down] => :sbc_efa_power_down
  port :jbus_rclk => [:u_efa_stdc, :clk]
  port :efc_rst_l => [:u_efa_stdc, :efc_rst_l]
  port :jbus_arst_l => [:u_efa_stdc, :jbus_arst_l]
  port :testmode_l => [:u_efa_stdc, :testmode_l]
  port :ctu_efc_rowaddr => [:u_efa_stdc, :ctu_efc_rowaddr]
  port :ctu_efc_coladdr => [:u_efa_stdc, :ctu_efc_coladdr]
  port :ctu_efc_read_en => [:u_efa_stdc, :ctu_efc_read_en]
  port :ctu_efc_read_mode => [:u_efa_stdc, :ctu_efc_read_mode]
  port :ctu_efc_read_start => [:u_efa_stdc, :ctu_efc_read_start]
  port :ctu_efc_fuse_bypass => [:u_efa_stdc, :ctu_efc_fuse_bypass]
  port :ctu_efc_dest_sample => [:u_efa_stdc, :ctu_efc_dest_sample]
  port :ctu_efc_data_in => [:u_efa_stdc, :ctu_efc_data_in]
  port :ctu_efc_updatedr => [:u_efa_stdc, :ctu_efc_updatedr]
  port :ctu_efc_shiftdr => [:u_efa_stdc, :ctu_efc_shiftdr]
  port :ctu_efc_capturedr => [:u_efa_stdc, :ctu_efc_capturedr]
  port :tck => [:u_efa_stdc, :tck]
  port :spc7_efc_ifuse_data => [:u_efa_stdc, :spc7_efc_ifuse_data]
  port :spc7_efc_dfuse_data => [:u_efa_stdc, :spc7_efc_dfuse_data]
  port :spc6_efc_ifuse_data => [:u_efa_stdc, :spc6_efc_ifuse_data]
  port :spc6_efc_dfuse_data => [:u_efa_stdc, :spc6_efc_dfuse_data]
  port :spc5_efc_ifuse_data => [:u_efa_stdc, :spc5_efc_ifuse_data]
  port :spc5_efc_dfuse_data => [:u_efa_stdc, :spc5_efc_dfuse_data]
  port :spc4_efc_ifuse_data => [:u_efa_stdc, :spc4_efc_ifuse_data]
  port :spc4_efc_dfuse_data => [:u_efa_stdc, :spc4_efc_dfuse_data]
  port :spc3_efc_ifuse_data => [:u_efa_stdc, :spc3_efc_ifuse_data]
  port :spc3_efc_dfuse_data => [:u_efa_stdc, :spc3_efc_dfuse_data]
  port :spc2_efc_ifuse_data => [:u_efa_stdc, :spc2_efc_ifuse_data]
  port :spc2_efc_dfuse_data => [:u_efa_stdc, :spc2_efc_dfuse_data]
  port :spc1_efc_ifuse_data => [:u_efa_stdc, :spc1_efc_ifuse_data]
  port :spc1_efc_dfuse_data => [:u_efa_stdc, :spc1_efc_dfuse_data]
  port :spc0_efc_ifuse_data => [:u_efa_stdc, :spc0_efc_ifuse_data]
  port :spc0_efc_dfuse_data => [:u_efa_stdc, :spc0_efc_dfuse_data]
  port :sctag3_efc_fuse_data => [:u_efa_stdc, :sctag3_efc_fuse_data]
  port :sctag2_efc_fuse_data => [:u_efa_stdc, :sctag2_efc_fuse_data]
  port :sctag1_efc_fuse_data => [:u_efa_stdc, :sctag1_efc_fuse_data]
  port :sctag0_efc_fuse_data => [:u_efa_stdc, :sctag0_efc_fuse_data]
  port :scdata3_efc_fuse_data => [:u_efa_stdc, :scdata3_efc_fuse_data]
  port :scdata2_efc_fuse_data => [:u_efa_stdc, :scdata2_efc_fuse_data]
  port :scdata1_efc_fuse_data => [:u_efa_stdc, :scdata1_efc_fuse_data]
  port :scdata0_efc_fuse_data => [:u_efa_stdc, :scdata0_efc_fuse_data]
  port :efa_sbc_data => [:u_efa_stdc, :efa_sbc_data]

  behavior do
    u_jbus_header_si <= lit(0, width: 1)
    u_jbus_header_se <= lit(0, width: 1)
    test_stub_scan_long_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_long_chain_so_2 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_2 <= lit(0, width: 1)
    efa_sbc_data <= u_efa_efa_sbc_data
    u_efa_si <= lit(0, width: 1)
    u_efa_se <= lit(0, width: 1)
    sbc_efa_word_addr <= u_efa_stdc_sbc_efa_word_addr
    sbc_efa_bit_addr <= u_efa_stdc_sbc_efa_bit_addr
    self.MT_long_chain_so_0 <= lit(0, width: 1)
    efc_ctu_scanout <= lit(0, width: 1)
    short_chain_so_0 <= lit(0, width: 1)
  end
end

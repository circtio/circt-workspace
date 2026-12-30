# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_dft_bist.v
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

# design/sys/iop/ctu/rtl/ctu_dft_bist.v:28 (fixed configuration)
class CtuDftBist < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_dft_bist"
  end

  output :dft_wake_thr
  output :bist_jtag_result, width: 24
  output :bist_jtag_abort_done
  output :ctu_sctag0_mbisten
  output :ctu_sctag1_mbisten
  output :ctu_sctag2_mbisten
  output :ctu_sctag3_mbisten
  output :ctu_spc7_mbisten
  output :ctu_spc6_mbisten
  output :ctu_spc5_mbisten
  output :ctu_spc4_mbisten
  output :ctu_spc3_mbisten
  output :ctu_spc2_mbisten
  output :ctu_spc1_mbisten
  output :ctu_spc0_mbisten
  input :cmp_clk
  input :cmp_rst_l
  input :cmp_tx_en
  input :cmp_rx_en
  input :jbus_clk
  input :jbus_rst_l
  input :io_tck
  input :iob_ctu_coreavail, width: 8
  input :clsp_bist_dobist
  input :clsp_bist_type
  input :clsp_bist_ctrl, width: 6
  input :jtag_bist_serial
  input :jtag_bist_parallel
  input :jtag_bist_active, width: 12
  input :jtag_bist_abort
  input :sctag0_ctu_mbistdone
  input :sctag1_ctu_mbistdone
  input :sctag2_ctu_mbistdone
  input :sctag3_ctu_mbistdone
  input :spc7_ctu_mbistdone
  input :spc6_ctu_mbistdone
  input :spc5_ctu_mbistdone
  input :spc4_ctu_mbistdone
  input :spc3_ctu_mbistdone
  input :spc2_ctu_mbistdone
  input :spc1_ctu_mbistdone
  input :spc0_ctu_mbistdone
  input :sctag0_ctu_mbisterr
  input :sctag1_ctu_mbisterr
  input :sctag2_ctu_mbisterr
  input :sctag3_ctu_mbisterr
  input :spc7_ctu_mbisterr
  input :spc6_ctu_mbisterr
  input :spc5_ctu_mbisterr
  input :spc4_ctu_mbisterr
  input :spc3_ctu_mbisterr
  input :spc2_ctu_mbisterr
  input :spc1_ctu_mbisterr
  input :spc0_ctu_mbisterr

  wire :bist_sm, width: 4
  wire :bist_cnt, width: 3
  wire :bist_ctrl_cnt, width: 3
  wire :bist_spc_done, width: 8
  wire :bist_sctag_done, width: 4
  wire :doing_rst_bist
  wire :wake_thr
  wire :bist_ctrl, width: 7
  wire :abort_done
  wire :abort_done_jreg
  wire :next_bist_sm, width: 4
  wire :next_bist_cnt, width: 3
  wire :next_bist_ctrl_cnt, width: 3
  wire :next_bist_spc_done, width: 8
  wire :next_bist_sctag_done, width: 4
  wire :next_doing_rst_bist
  wire :next_wake_thr
  wire :next_bist_ctrl, width: 7
  wire :next_abort_done
  wire :next_abort_done_jreg
  wire :next_ctu_spc0_mbisten
  wire :next_ctu_spc1_mbisten
  wire :next_ctu_spc2_mbisten
  wire :next_ctu_spc3_mbisten
  wire :next_ctu_spc4_mbisten
  wire :next_ctu_spc5_mbisten
  wire :next_ctu_spc6_mbisten
  wire :next_ctu_spc7_mbisten
  wire :next_ctu_sctag0_mbisten
  wire :next_ctu_sctag1_mbisten
  wire :next_ctu_sctag2_mbisten
  wire :next_ctu_sctag3_mbisten
  wire :abort_done_complete
  wire :bist_done_rst_l
  wire :bist_cnt_rst_l
  wire :bist_ctrl_load
  wire :bist_ctrl_shift
  wire :bist_ctrl_en
  wire :bist_active_spc, width: 8
  wire :bist_active_sctag, width: 4
  wire :spc0_ctu_mbistdone_ff
  wire :spc1_ctu_mbistdone_ff
  wire :spc2_ctu_mbistdone_ff
  wire :spc3_ctu_mbistdone_ff
  wire :spc4_ctu_mbistdone_ff
  wire :spc5_ctu_mbistdone_ff
  wire :spc6_ctu_mbistdone_ff
  wire :spc7_ctu_mbistdone_ff
  wire :sctag0_ctu_mbistdone_ff
  wire :sctag1_ctu_mbistdone_ff
  wire :sctag2_ctu_mbistdone_ff
  wire :sctag3_ctu_mbistdone_ff
  wire :spc0_ctu_mbistdone_d1
  wire :spc1_ctu_mbistdone_d1
  wire :spc2_ctu_mbistdone_d1
  wire :spc3_ctu_mbistdone_d1
  wire :spc4_ctu_mbistdone_d1
  wire :spc5_ctu_mbistdone_d1
  wire :spc6_ctu_mbistdone_d1
  wire :spc7_ctu_mbistdone_d1
  wire :sctag0_ctu_mbistdone_d1
  wire :sctag1_ctu_mbistdone_d1
  wire :sctag2_ctu_mbistdone_d1
  wire :sctag3_ctu_mbistdone_d1
  wire :spc0_ctu_mbistdone_posedge
  wire :spc1_ctu_mbistdone_posedge
  wire :spc2_ctu_mbistdone_posedge
  wire :spc3_ctu_mbistdone_posedge
  wire :spc4_ctu_mbistdone_posedge
  wire :spc5_ctu_mbistdone_posedge
  wire :spc6_ctu_mbistdone_posedge
  wire :spc7_ctu_mbistdone_posedge
  wire :sctag0_ctu_mbistdone_posedge
  wire :sctag1_ctu_mbistdone_posedge
  wire :sctag2_ctu_mbistdone_posedge
  wire :sctag3_ctu_mbistdone_posedge
  wire :bist_done, width: 12
  wire :bist_parallel_done
  wire :spc0_ctu_mbisterr_ff
  wire :spc1_ctu_mbisterr_ff
  wire :spc2_ctu_mbisterr_ff
  wire :spc3_ctu_mbisterr_ff
  wire :spc4_ctu_mbisterr_ff
  wire :spc5_ctu_mbisterr_ff
  wire :spc6_ctu_mbisterr_ff
  wire :spc7_ctu_mbisterr_ff
  wire :sctag0_ctu_mbisterr_ff
  wire :sctag1_ctu_mbisterr_ff
  wire :sctag2_ctu_mbisterr_ff
  wire :sctag3_ctu_mbisterr_ff
  wire :bist_cnt_incr
  wire :bist_ctrl_cnt_rst_l
  wire :bist_sm_spc_start_state
  wire :bist_sm_sctag_start_state
  wire :drive_spc_bist_ctrl_value
  wire :drive_sctag_bist_ctrl_value
  wire :clsp_bist_dobist_d1
  wire :clsp_bist_dobist_posedge
  wire :jtag_bist_serial_c_d1
  wire :jtag_bist_serial_posedge
  wire :jtag_bist_parallel_c_d1
  wire :jtag_bist_parallel_posedge
  wire :clsp_bist_dobist_ff
  wire :clsp_bist_dobist_c
  wire :clsp_bist_type_ff
  wire :clsp_bist_type_c
  wire :clsp_bist_ctrl_ff, width: 6
  wire :clsp_bist_ctrl_c, width: 6
  wire :wake_thr_tx
  wire :wake_thr_j
  wire :abort_done_tx
  wire :abort_done_j
  wire :spc0_ctu_mbistdone_tx
  wire :spc1_ctu_mbistdone_tx
  wire :spc2_ctu_mbistdone_tx
  wire :spc3_ctu_mbistdone_tx
  wire :spc4_ctu_mbistdone_tx
  wire :spc5_ctu_mbistdone_tx
  wire :spc6_ctu_mbistdone_tx
  wire :spc7_ctu_mbistdone_tx
  wire :sctag0_ctu_mbistdone_tx
  wire :sctag1_ctu_mbistdone_tx
  wire :sctag2_ctu_mbistdone_tx
  wire :sctag3_ctu_mbistdone_tx
  wire :spc0_ctu_mbistdone_j
  wire :spc1_ctu_mbistdone_j
  wire :spc2_ctu_mbistdone_j
  wire :spc3_ctu_mbistdone_j
  wire :spc4_ctu_mbistdone_j
  wire :spc5_ctu_mbistdone_j
  wire :spc6_ctu_mbistdone_j
  wire :spc7_ctu_mbistdone_j
  wire :sctag0_ctu_mbistdone_j
  wire :sctag1_ctu_mbistdone_j
  wire :sctag2_ctu_mbistdone_j
  wire :sctag3_ctu_mbistdone_j
  wire :spc0_ctu_mbistdone_t
  wire :spc1_ctu_mbistdone_t
  wire :spc2_ctu_mbistdone_t
  wire :spc3_ctu_mbistdone_t
  wire :spc4_ctu_mbistdone_t
  wire :spc5_ctu_mbistdone_t
  wire :spc6_ctu_mbistdone_t
  wire :spc7_ctu_mbistdone_t
  wire :sctag0_ctu_mbistdone_t
  wire :sctag1_ctu_mbistdone_t
  wire :sctag2_ctu_mbistdone_t
  wire :sctag3_ctu_mbistdone_t
  wire :spc0_ctu_mbisterr_tx
  wire :spc1_ctu_mbisterr_tx
  wire :spc2_ctu_mbisterr_tx
  wire :spc3_ctu_mbisterr_tx
  wire :spc4_ctu_mbisterr_tx
  wire :spc5_ctu_mbisterr_tx
  wire :spc6_ctu_mbisterr_tx
  wire :spc7_ctu_mbisterr_tx
  wire :sctag0_ctu_mbisterr_tx
  wire :sctag1_ctu_mbisterr_tx
  wire :sctag2_ctu_mbisterr_tx
  wire :sctag3_ctu_mbisterr_tx
  wire :spc0_ctu_mbisterr_j
  wire :spc1_ctu_mbisterr_j
  wire :spc2_ctu_mbisterr_j
  wire :spc3_ctu_mbisterr_j
  wire :spc4_ctu_mbisterr_j
  wire :spc5_ctu_mbisterr_j
  wire :spc6_ctu_mbisterr_j
  wire :spc7_ctu_mbisterr_j
  wire :sctag0_ctu_mbisterr_j
  wire :sctag1_ctu_mbisterr_j
  wire :sctag2_ctu_mbisterr_j
  wire :sctag3_ctu_mbisterr_j
  wire :spc0_ctu_mbisterr_t
  wire :spc1_ctu_mbisterr_t
  wire :spc2_ctu_mbisterr_t
  wire :spc3_ctu_mbisterr_t
  wire :spc4_ctu_mbisterr_t
  wire :spc5_ctu_mbisterr_t
  wire :spc6_ctu_mbisterr_t
  wire :spc7_ctu_mbisterr_t
  wire :sctag0_ctu_mbisterr_t
  wire :sctag1_ctu_mbisterr_t
  wire :sctag2_ctu_mbisterr_t
  wire :sctag3_ctu_mbisterr_t
  wire :abort_done_jreg_t
  wire :jtag_bist_serial_j
  wire :jtag_bist_serial_c
  wire :jtag_bist_parallel_j
  wire :jtag_bist_parallel_c
  wire :jtag_bist_active_j, width: 12
  wire :jtag_bist_active_c, width: 12
  wire :jtag_bist_abort_j
  wire :jtag_bist_abort_c
  wire :abort_done_complete_j
  wire :u_dffrle_mbistdone_tx_din, width: 12
  wire :u_dffrle_mbistdone_tx_q, width: 12
  wire :u_dffrl_mbist_done_j_din, width: 12
  wire :u_dffrl_mbist_done_j_q, width: 12
  wire :u_sync_mbistdone_t_syncdata, width: 12
  wire :u_sync_mbistdone_t_presyncdata, width: 12
  wire :u_dffrle_mbisterr_tx_din, width: 12
  wire :u_dffrle_mbisterr_tx_q, width: 12
  wire :u_dffrl_mbist_err_j_din, width: 12
  wire :u_dffrl_mbist_err_j_q, width: 12
  wire :u_sync_mbisterr_t_syncdata, width: 12
  wire :u_sync_mbisterr_t_presyncdata, width: 12
  wire :u_dff_mbistdone_ff_din, width: 12
  wire :u_dff_mbistdone_ff_q, width: 12
  wire :u_dff_mbistdone_d1_din, width: 12
  wire :u_dff_mbistdone_d1_q, width: 12
  wire :u_dff_mbisterr_ff_din, width: 12
  wire :u_dff_mbisterr_ff_q, width: 12
  wire :u_dffrl_ctu_mbisten_din, width: 12
  wire :u_dffrl_ctu_mbisten_q, width: 12
  wire :next_bist_spc_done_0_0
  wire :next_bist_spc_done_1_1
  wire :next_bist_spc_done_2_2
  wire :next_bist_spc_done_3_3
  wire :next_bist_spc_done_4_4
  wire :next_bist_spc_done_5_5
  wire :next_bist_spc_done_6_6
  wire :next_bist_spc_done_7_7
  wire :next_bist_sctag_done_0_0
  wire :next_bist_sctag_done_1_1
  wire :next_bist_sctag_done_2_2
  wire :next_bist_sctag_done_3_3

  instance :u_dff_clsp_bist_dobist_ff, DffNs, SIZE: 1
  port :clsp_bist_dobist => [:u_dff_clsp_bist_dobist_ff, :din]
  port :jbus_clk => [:u_dff_clsp_bist_dobist_ff, :clk]
  port [:u_dff_clsp_bist_dobist_ff, :q] => :clsp_bist_dobist_ff

  instance :u_dffrle_clsp_bist_dobist_c, DffrleNs28, SIZE: 1
  port :clsp_bist_dobist_ff => [:u_dffrle_clsp_bist_dobist_c, :din]
  port :cmp_rst_l => [:u_dffrle_clsp_bist_dobist_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_clsp_bist_dobist_c, :en]
  port :cmp_clk => [:u_dffrle_clsp_bist_dobist_c, :clk]
  port [:u_dffrle_clsp_bist_dobist_c, :q] => :clsp_bist_dobist_c

  instance :u_dff_clsp_bist_type_ff, DffNs, SIZE: 1
  port :clsp_bist_type => [:u_dff_clsp_bist_type_ff, :din]
  port :jbus_clk => [:u_dff_clsp_bist_type_ff, :clk]
  port [:u_dff_clsp_bist_type_ff, :q] => :clsp_bist_type_ff

  instance :u_dffrle_clsp_bist_type_c, DffrleNs28, SIZE: 1
  port :clsp_bist_type_ff => [:u_dffrle_clsp_bist_type_c, :din]
  port :cmp_rst_l => [:u_dffrle_clsp_bist_type_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_clsp_bist_type_c, :en]
  port :cmp_clk => [:u_dffrle_clsp_bist_type_c, :clk]
  port [:u_dffrle_clsp_bist_type_c, :q] => :clsp_bist_type_c

  instance :u_dff_clsp_bist_ctrl_ff, DffNs41, SIZE: 6
  port :clsp_bist_ctrl => [:u_dff_clsp_bist_ctrl_ff, :din]
  port :jbus_clk => [:u_dff_clsp_bist_ctrl_ff, :clk]
  port [:u_dff_clsp_bist_ctrl_ff, :q] => :clsp_bist_ctrl_ff

  instance :u_dffrle_clsp_bist_ctrl_c, DffrleNs205, SIZE: 6
  port :clsp_bist_ctrl_ff => [:u_dffrle_clsp_bist_ctrl_c, :din]
  port :cmp_rst_l => [:u_dffrle_clsp_bist_ctrl_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_clsp_bist_ctrl_c, :en]
  port :cmp_clk => [:u_dffrle_clsp_bist_ctrl_c, :clk]
  port [:u_dffrle_clsp_bist_ctrl_c, :q] => :clsp_bist_ctrl_c

  instance :u_dffrle_wake_thr_tx, DffrleNs28, SIZE: 1
  port :wake_thr => [:u_dffrle_wake_thr_tx, :din]
  port :cmp_rst_l => [:u_dffrle_wake_thr_tx, :rst_l]
  port :cmp_tx_en => [:u_dffrle_wake_thr_tx, :en]
  port :cmp_clk => [:u_dffrle_wake_thr_tx, :clk]
  port [:u_dffrle_wake_thr_tx, :q] => :wake_thr_tx

  instance :u_dffrl_wake_thr_j, DffrlNs20, SIZE: 1
  port :wake_thr_tx => [:u_dffrl_wake_thr_j, :din]
  port :jbus_clk => [:u_dffrl_wake_thr_j, :clk]
  port :jbus_rst_l => [:u_dffrl_wake_thr_j, :rst_l]
  port [:u_dffrl_wake_thr_j, :q] => :wake_thr_j

  instance :u_dffrle_abort_done_tx, DffrleNs28, SIZE: 1
  port :abort_done => [:u_dffrle_abort_done_tx, :din]
  port :cmp_rst_l => [:u_dffrle_abort_done_tx, :rst_l]
  port :cmp_tx_en => [:u_dffrle_abort_done_tx, :en]
  port :cmp_clk => [:u_dffrle_abort_done_tx, :clk]
  port [:u_dffrle_abort_done_tx, :q] => :abort_done_tx

  instance :u_dffrl_abort_done_j, DffrlNs20, SIZE: 1
  port :abort_done_tx => [:u_dffrl_abort_done_j, :din]
  port :jbus_clk => [:u_dffrl_abort_done_j, :clk]
  port :jbus_rst_l => [:u_dffrl_abort_done_j, :rst_l]
  port [:u_dffrl_abort_done_j, :q] => :abort_done_j

  instance :u_dffrle_mbistdone_tx, DffrleNs206, SIZE: 12
  port :u_dffrle_mbistdone_tx_din => [:u_dffrle_mbistdone_tx, :din]
  port :cmp_rst_l => [:u_dffrle_mbistdone_tx, :rst_l]
  port :cmp_tx_en => [:u_dffrle_mbistdone_tx, :en]
  port :cmp_clk => [:u_dffrle_mbistdone_tx, :clk]
  port [:u_dffrle_mbistdone_tx, :q] => :u_dffrle_mbistdone_tx_q

  instance :u_dffrl_mbist_done_j, DffrlNs195, SIZE: 12
  port :u_dffrl_mbist_done_j_din => [:u_dffrl_mbist_done_j, :din]
  port :jbus_clk => [:u_dffrl_mbist_done_j, :clk]
  port :jbus_rst_l => [:u_dffrl_mbist_done_j, :rst_l]
  port [:u_dffrl_mbist_done_j, :q] => :u_dffrl_mbist_done_j_q

  instance :u_sync_mbistdone_t, CtuSynchronizer207
  port [:u_sync_mbistdone_t, :syncdata] => :u_sync_mbistdone_t_syncdata
  port :io_tck => [:u_sync_mbistdone_t, :clk]
  port :u_sync_mbistdone_t_presyncdata => [:u_sync_mbistdone_t, :presyncdata]

  instance :u_dffrle_mbisterr_tx, DffrleNs206, SIZE: 12
  port :u_dffrle_mbisterr_tx_din => [:u_dffrle_mbisterr_tx, :din]
  port :cmp_rst_l => [:u_dffrle_mbisterr_tx, :rst_l]
  port :cmp_tx_en => [:u_dffrle_mbisterr_tx, :en]
  port :cmp_clk => [:u_dffrle_mbisterr_tx, :clk]
  port [:u_dffrle_mbisterr_tx, :q] => :u_dffrle_mbisterr_tx_q

  instance :u_dffrl_mbist_err_j, DffrlNs195, SIZE: 12
  port :u_dffrl_mbist_err_j_din => [:u_dffrl_mbist_err_j, :din]
  port :jbus_clk => [:u_dffrl_mbist_err_j, :clk]
  port :jbus_rst_l => [:u_dffrl_mbist_err_j, :rst_l]
  port [:u_dffrl_mbist_err_j, :q] => :u_dffrl_mbist_err_j_q

  instance :u_sync_mbisterr_t, CtuSynchronizer207
  port [:u_sync_mbisterr_t, :syncdata] => :u_sync_mbisterr_t_syncdata
  port :io_tck => [:u_sync_mbisterr_t, :clk]
  port :u_sync_mbisterr_t_presyncdata => [:u_sync_mbisterr_t, :presyncdata]

  instance :u_sync_abort_done_jreg_t, CtuSynchronizer177
  port [:u_sync_abort_done_jreg_t, :syncdata] => :abort_done_jreg_t
  port :io_tck => [:u_sync_abort_done_jreg_t, :clk]
  port :abort_done_jreg => [:u_sync_abort_done_jreg_t, :presyncdata]

  instance :u_sync_jtag_bist_serial_j, CtuSynchronizer177
  port [:u_sync_jtag_bist_serial_j, :syncdata] => :jtag_bist_serial_j
  port :jbus_clk => [:u_sync_jtag_bist_serial_j, :clk]
  port :jtag_bist_serial => [:u_sync_jtag_bist_serial_j, :presyncdata]

  instance :u_dffrle_jtag_bist_serial_c, DffrleNs28, SIZE: 1
  port :jtag_bist_serial_j => [:u_dffrle_jtag_bist_serial_c, :din]
  port :cmp_rst_l => [:u_dffrle_jtag_bist_serial_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_jtag_bist_serial_c, :en]
  port :cmp_clk => [:u_dffrle_jtag_bist_serial_c, :clk]
  port [:u_dffrle_jtag_bist_serial_c, :q] => :jtag_bist_serial_c

  instance :u_sync_jtag_bist_parallel_j, CtuSynchronizer177
  port [:u_sync_jtag_bist_parallel_j, :syncdata] => :jtag_bist_parallel_j
  port :jbus_clk => [:u_sync_jtag_bist_parallel_j, :clk]
  port :jtag_bist_parallel => [:u_sync_jtag_bist_parallel_j, :presyncdata]

  instance :u_dffrle_jtag_bist_parallel_c, DffrleNs28, SIZE: 1
  port :jtag_bist_parallel_j => [:u_dffrle_jtag_bist_parallel_c, :din]
  port :cmp_rst_l => [:u_dffrle_jtag_bist_parallel_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_jtag_bist_parallel_c, :en]
  port :cmp_clk => [:u_dffrle_jtag_bist_parallel_c, :clk]
  port [:u_dffrle_jtag_bist_parallel_c, :q] => :jtag_bist_parallel_c

  instance :u_sync_jtag_bist_active_j, CtuSynchronizer207
  port [:u_sync_jtag_bist_active_j, :syncdata] => :jtag_bist_active_j
  port :jbus_clk => [:u_sync_jtag_bist_active_j, :clk]
  port :jtag_bist_active => [:u_sync_jtag_bist_active_j, :presyncdata]

  instance :u_dffrle_jtag_bist_active_c, DffrleNs206, SIZE: 12
  port :jtag_bist_active_j => [:u_dffrle_jtag_bist_active_c, :din]
  port :cmp_rst_l => [:u_dffrle_jtag_bist_active_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_jtag_bist_active_c, :en]
  port :cmp_clk => [:u_dffrle_jtag_bist_active_c, :clk]
  port [:u_dffrle_jtag_bist_active_c, :q] => :jtag_bist_active_c

  instance :u_sync_jtag_bist_abort_j, CtuSynchronizer177
  port [:u_sync_jtag_bist_abort_j, :syncdata] => :jtag_bist_abort_j
  port :jbus_clk => [:u_sync_jtag_bist_abort_j, :clk]
  port :jtag_bist_abort => [:u_sync_jtag_bist_abort_j, :presyncdata]

  instance :u_dffrle_jtag_bist_abort_c, DffrleNs28, SIZE: 1
  port :jtag_bist_abort_j => [:u_dffrle_jtag_bist_abort_c, :din]
  port :cmp_rst_l => [:u_dffrle_jtag_bist_abort_c, :rst_l]
  port :cmp_rx_en => [:u_dffrle_jtag_bist_abort_c, :en]
  port :cmp_clk => [:u_dffrle_jtag_bist_abort_c, :clk]
  port [:u_dffrle_jtag_bist_abort_c, :q] => :jtag_bist_abort_c

  instance :u_sync_abort_done_complete_j, CtuSynchronizer177
  port [:u_sync_abort_done_complete_j, :syncdata] => :abort_done_complete_j
  port :jbus_clk => [:u_sync_abort_done_complete_j, :clk]
  port :abort_done_complete => [:u_sync_abort_done_complete_j, :presyncdata]

  instance :u_dffrl_clsp_bist_dobist_d1, DffNs, SIZE: 1
  port :clsp_bist_dobist_c => [:u_dffrl_clsp_bist_dobist_d1, :din]
  port :cmp_clk => [:u_dffrl_clsp_bist_dobist_d1, :clk]
  port [:u_dffrl_clsp_bist_dobist_d1, :q] => :clsp_bist_dobist_d1

  instance :u_dffrl_jtag_bist_serial_c_d1, DffNs, SIZE: 1
  port :jtag_bist_serial_c => [:u_dffrl_jtag_bist_serial_c_d1, :din]
  port :cmp_clk => [:u_dffrl_jtag_bist_serial_c_d1, :clk]
  port [:u_dffrl_jtag_bist_serial_c_d1, :q] => :jtag_bist_serial_c_d1

  instance :u_dffrl_jtag_bist_parallel_c_d1, DffNs, SIZE: 1
  port :jtag_bist_parallel_c => [:u_dffrl_jtag_bist_parallel_c_d1, :din]
  port :cmp_clk => [:u_dffrl_jtag_bist_parallel_c_d1, :clk]
  port [:u_dffrl_jtag_bist_parallel_c_d1, :q] => :jtag_bist_parallel_c_d1

  instance :u_dff_mbistdone_ff, DffNs208, SIZE: 12
  port :u_dff_mbistdone_ff_din => [:u_dff_mbistdone_ff, :din]
  port :cmp_clk => [:u_dff_mbistdone_ff, :clk]
  port [:u_dff_mbistdone_ff, :q] => :u_dff_mbistdone_ff_q

  instance :u_dff_mbistdone_d1, DffNs208, SIZE: 12
  port :u_dff_mbistdone_d1_din => [:u_dff_mbistdone_d1, :din]
  port :cmp_clk => [:u_dff_mbistdone_d1, :clk]
  port [:u_dff_mbistdone_d1, :q] => :u_dff_mbistdone_d1_q

  instance :u_dff_mbisterr_ff, DffNs208, SIZE: 12
  port :u_dff_mbisterr_ff_din => [:u_dff_mbisterr_ff, :din]
  port :cmp_clk => [:u_dff_mbisterr_ff, :clk]
  port [:u_dff_mbisterr_ff, :q] => :u_dff_mbisterr_ff_q

  instance :u_dffrl_bist_sm, DffrlNs, SIZE: 4
  port :next_bist_sm => [:u_dffrl_bist_sm, :din]
  port :cmp_clk => [:u_dffrl_bist_sm, :clk]
  port :cmp_rst_l => [:u_dffrl_bist_sm, :rst_l]
  port [:u_dffrl_bist_sm, :q] => :bist_sm

  instance :u_dffrl_bist_spc_done, DffrlNs209, SIZE: 8
  port :next_bist_spc_done => [:u_dffrl_bist_spc_done, :din]
  port :cmp_clk => [:u_dffrl_bist_spc_done, :clk]
  port :bist_done_rst_l => [:u_dffrl_bist_spc_done, :rst_l]
  port [:u_dffrl_bist_spc_done, :q] => :bist_spc_done

  instance :u_dffrl_bist_sctag_done, DffrlNs, SIZE: 4
  port :next_bist_sctag_done => [:u_dffrl_bist_sctag_done, :din]
  port :cmp_clk => [:u_dffrl_bist_sctag_done, :clk]
  port :bist_done_rst_l => [:u_dffrl_bist_sctag_done, :rst_l]
  port [:u_dffrl_bist_sctag_done, :q] => :bist_sctag_done

  instance :u_dffrl_bist_cnt, DffrlNs9, SIZE: 3
  port :next_bist_cnt => [:u_dffrl_bist_cnt, :din]
  port :cmp_clk => [:u_dffrl_bist_cnt, :clk]
  port :bist_cnt_rst_l => [:u_dffrl_bist_cnt, :rst_l]
  port [:u_dffrl_bist_cnt, :q] => :bist_cnt

  instance :u_dffrl_bist_ctrl_cnt, DffrlNs9, SIZE: 3
  port :next_bist_ctrl_cnt => [:u_dffrl_bist_ctrl_cnt, :din]
  port :cmp_clk => [:u_dffrl_bist_ctrl_cnt, :clk]
  port :bist_ctrl_cnt_rst_l => [:u_dffrl_bist_ctrl_cnt, :rst_l]
  port [:u_dffrl_bist_ctrl_cnt, :q] => :bist_ctrl_cnt

  instance :u_dffrl_doing_rst_bist, DffrlNs20, SIZE: 1
  port :next_doing_rst_bist => [:u_dffrl_doing_rst_bist, :din]
  port :cmp_clk => [:u_dffrl_doing_rst_bist, :clk]
  port :cmp_rst_l => [:u_dffrl_doing_rst_bist, :rst_l]
  port [:u_dffrl_doing_rst_bist, :q] => :doing_rst_bist

  instance :u_dffrl_wake_thr, DffrlNs20, SIZE: 1
  port :next_wake_thr => [:u_dffrl_wake_thr, :din]
  port :cmp_clk => [:u_dffrl_wake_thr, :clk]
  port :cmp_rst_l => [:u_dffrl_wake_thr, :rst_l]
  port [:u_dffrl_wake_thr, :q] => :wake_thr

  instance :u_dffrl_abort_done, DffrlNs20, SIZE: 1
  port :next_abort_done => [:u_dffrl_abort_done, :din]
  port :cmp_clk => [:u_dffrl_abort_done, :clk]
  port :cmp_rst_l => [:u_dffrl_abort_done, :rst_l]
  port [:u_dffrl_abort_done, :q] => :abort_done

  instance :u_dffrl_ctu_mbisten, DffrlNs195, SIZE: 12
  port :u_dffrl_ctu_mbisten_din => [:u_dffrl_ctu_mbisten, :din]
  port :cmp_clk => [:u_dffrl_ctu_mbisten, :clk]
  port :cmp_rst_l => [:u_dffrl_ctu_mbisten, :rst_l]
  port [:u_dffrl_ctu_mbisten, :q] => :u_dffrl_ctu_mbisten_q

  instance :u_dffrl_abort_done_jreg, DffrlNs20, SIZE: 1
  port :next_abort_done_jreg => [:u_dffrl_abort_done_jreg, :din]
  port :jbus_clk => [:u_dffrl_abort_done_jreg, :clk]
  port :jbus_rst_l => [:u_dffrl_abort_done_jreg, :rst_l]
  port [:u_dffrl_abort_done_jreg, :q] => :abort_done_jreg

  instance :u_dffrle_bist_ctrl, DffrleNs210, SIZE: 7
  port :next_bist_ctrl => [:u_dffrle_bist_ctrl, :din]
  port :cmp_rst_l => [:u_dffrle_bist_ctrl, :rst_l]
  port :bist_ctrl_en => [:u_dffrle_bist_ctrl, :en]
  port :cmp_clk => [:u_dffrle_bist_ctrl, :clk]
  port [:u_dffrle_bist_ctrl, :q] => :bist_ctrl

  behavior do
    clsp_bist_dobist_posedge <= (clsp_bist_dobist_c & (~clsp_bist_dobist_d1))
    jtag_bist_serial_posedge <= (jtag_bist_serial_c & (~jtag_bist_serial_c_d1))
    jtag_bist_parallel_posedge <= (jtag_bist_parallel_c & (~jtag_bist_parallel_c_d1))
    _next_bist_sm_1 = mux((jtag_bist_parallel_posedge | (clsp_bist_dobist_posedge & clsp_bist_ctrl_c[0])), lit(1, width: 4), lit(0, width: 4))
    _next_bist_sm_2 = mux((jtag_bist_serial_posedge | (clsp_bist_dobist_posedge & (~clsp_bist_ctrl_c[0]))), lit(4, width: 4), _next_bist_sm_1)
    _next_bist_sm_3 = mux(jtag_bist_abort_c, lit(14, width: 4), mux(bist_parallel_done, lit(0, width: 4), lit(2, width: 4)))
    _next_bist_sm_4 = mux((bist_active_spc >> bist_cnt)[0], lit(5, width: 4), mux((bist_cnt == lit(7, width: 3)), lit(11, width: 4), lit(4, width: 4)))
    _next_bist_sm_5 = mux((bist_spc_done >> bist_cnt)[0], mux((bist_cnt == lit(7, width: 3)), lit(11, width: 4), lit(4, width: 4)), lit(7, width: 4))
    _next_bist_sm_6 = mux((bist_active_sctag >> bist_cnt[1..0])[0], lit(10, width: 4), mux((bist_cnt[1..0] == lit(3, width: 2)), lit(0, width: 4), lit(11, width: 4)))
    _next_bist_sm_7 = mux((bist_sctag_done >> bist_cnt[1..0])[0], mux((bist_cnt[1..0] == lit(3, width: 2)), lit(0, width: 4), lit(11, width: 4)), lit(8, width: 4))
    next_bist_sm <= case_expr(bist_sm, {
      0 => _next_bist_sm_2,
      1 => lit(3, width: 4),
      3 => mux((bist_ctrl_cnt == lit(6, width: 3)), lit(2, width: 4), lit(3, width: 4)),
      2 => _next_bist_sm_3,
      14 => lit(0, width: 4),
      4 => _next_bist_sm_4,
      5 => mux((bist_ctrl_cnt == lit(6, width: 3)), lit(7, width: 4), lit(5, width: 4)),
      7 => mux(jtag_bist_abort_c, lit(15, width: 4), _next_bist_sm_5),
      15 => lit(0, width: 4),
      11 => _next_bist_sm_6,
      10 => mux((bist_ctrl_cnt == lit(6, width: 3)), lit(8, width: 4), lit(10, width: 4)),
      8 => mux(jtag_bist_abort_c, lit(12, width: 4), _next_bist_sm_7)
    }, default: lit(0, width: 4), width: 4)
    _next_abort_done_8 = ((((bist_sm == lit(0, width: 4)) & jtag_bist_abort_c) | (bist_sm == lit(14, width: 4))) | (bist_sm == lit(15, width: 4)))
    next_abort_done <= ((_next_abort_done_8 | (bist_sm == lit(12, width: 4))) | (abort_done & (~cmp_tx_en)))
    next_abort_done_jreg <= (abort_done_j | (abort_done_jreg & (~abort_done_complete_j)))
    bist_jtag_abort_done <= abort_done_jreg_t
    abort_done_complete <= abort_done_jreg_t
    bist_active_spc <= ((jtag_bist_active_c[7..0] | doing_rst_bist.replicate(8)) & iob_ctu_coreavail)
    bist_active_sctag <= (jtag_bist_active_c[11..8] | doing_rst_bist.replicate(4))
    spc0_ctu_mbistdone_posedge <= (spc0_ctu_mbistdone_ff & (~spc0_ctu_mbistdone_d1))
    spc1_ctu_mbistdone_posedge <= (spc1_ctu_mbistdone_ff & (~spc1_ctu_mbistdone_d1))
    spc2_ctu_mbistdone_posedge <= (spc2_ctu_mbistdone_ff & (~spc2_ctu_mbistdone_d1))
    spc3_ctu_mbistdone_posedge <= (spc3_ctu_mbistdone_ff & (~spc3_ctu_mbistdone_d1))
    spc4_ctu_mbistdone_posedge <= (spc4_ctu_mbistdone_ff & (~spc4_ctu_mbistdone_d1))
    spc5_ctu_mbistdone_posedge <= (spc5_ctu_mbistdone_ff & (~spc5_ctu_mbistdone_d1))
    spc6_ctu_mbistdone_posedge <= (spc6_ctu_mbistdone_ff & (~spc6_ctu_mbistdone_d1))
    spc7_ctu_mbistdone_posedge <= (spc7_ctu_mbistdone_ff & (~spc7_ctu_mbistdone_d1))
    sctag0_ctu_mbistdone_posedge <= (sctag0_ctu_mbistdone_ff & (~sctag0_ctu_mbistdone_d1))
    sctag1_ctu_mbistdone_posedge <= (sctag1_ctu_mbistdone_ff & (~sctag1_ctu_mbistdone_d1))
    sctag2_ctu_mbistdone_posedge <= (sctag2_ctu_mbistdone_ff & (~sctag2_ctu_mbistdone_d1))
    sctag3_ctu_mbistdone_posedge <= (sctag3_ctu_mbistdone_ff & (~sctag3_ctu_mbistdone_d1))
    bist_done_rst_l <= (cmp_rst_l & (~(bist_sm == lit(0, width: 4))))
    bist_done <= cat(bist_sctag_done, bist_spc_done)
    _bist_parallel_done_9 = (((bist_done | cat(lit(0, width: 4), (~iob_ctu_coreavail))) & jtag_bist_active_c) ^ jtag_bist_active_c)
    bist_parallel_done <= mux(doing_rst_bist, reduce_and((bist_done | cat(lit(0, width: 4), (~iob_ctu_coreavail)))), (~reduce_or(_bist_parallel_done_9)))
    bist_cnt_rst_l <= (cmp_rst_l & (~(bist_sm == lit(0, width: 4))))
    _bist_cnt_incr_10 = (((bist_sm == lit(7, width: 4)) & (next_bist_sm != lit(7, width: 4))) & (next_bist_sm != lit(15, width: 4)))
    _bist_cnt_incr_11 = ((((bist_sm == lit(4, width: 4)) & (next_bist_sm != lit(5, width: 4))) | _bist_cnt_incr_10) | ((bist_sm == lit(11, width: 4)) & (next_bist_sm != lit(10, width: 4))))
    _bist_cnt_incr_12 = (((bist_sm == lit(8, width: 4)) & (next_bist_sm != lit(8, width: 4))) & (next_bist_sm != lit(12, width: 4)))
    bist_cnt_incr <= (_bist_cnt_incr_11 | _bist_cnt_incr_12)
    next_bist_cnt <= mux(bist_cnt_incr, (bist_cnt + lit(1, width: 3)).resize(3), bist_cnt)
    bist_ctrl_cnt_rst_l <= (((bist_sm == lit(3, width: 4)) | (bist_sm == lit(5, width: 4))) | (bist_sm == lit(10, width: 4)))
    next_bist_ctrl_cnt <= (bist_ctrl_cnt + lit(1, width: 3)).resize(3)
    next_doing_rst_bist <= ((clsp_bist_dobist_posedge & (bist_sm == lit(0, width: 4))) | (doing_rst_bist & (next_bist_sm != lit(0, width: 4))))
    bist_ctrl_load <= ((bist_sm == lit(0, width: 4)) & ((jtag_bist_serial_posedge | jtag_bist_parallel_posedge) | clsp_bist_dobist_posedge))
    bist_ctrl_shift <= (((bist_sm == lit(3, width: 4)) | (bist_sm == lit(5, width: 4))) | (bist_sm == lit(10, width: 4)))
    bist_ctrl_en <= (bist_ctrl_load | bist_ctrl_shift)
    _next_bist_ctrl_13 = mux(clsp_bist_dobist_posedge, cat(lit(1, width: 1), clsp_bist_type_c, clsp_bist_ctrl_c[5..1]), lit(64, width: 7))
    next_bist_ctrl <= mux(bist_ctrl_load, _next_bist_ctrl_13, cat(bist_ctrl[5..0], bist_ctrl[6]))
    next_wake_thr <= ((doing_rst_bist & (next_bist_sm == lit(0, width: 4))) | (wake_thr & (~cmp_tx_en)))
    dft_wake_thr <= wake_thr_j
    bist_sm_spc_start_state <= ((bist_sm == lit(1, width: 4)) | (bist_sm == lit(4, width: 4)))
    bist_sm_sctag_start_state <= ((bist_sm == lit(1, width: 4)) | (bist_sm == lit(11, width: 4)))
    drive_spc_bist_ctrl_value <= (bist_ctrl[6] & ((bist_sm == lit(3, width: 4)) | (bist_sm == lit(5, width: 4))))
    drive_sctag_bist_ctrl_value <= (bist_ctrl[6] & ((bist_sm == lit(3, width: 4)) | (bist_sm == lit(10, width: 4))))
    _next_ctu_spc0_mbisten_14 = (((bist_active_spc[0] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc0_mbisten_15 = (((bist_cnt == lit(0, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc0_mbisten_14)
    next_ctu_spc0_mbisten <= (iob_ctu_coreavail[0] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc0_mbisten_15))
    _next_ctu_spc1_mbisten_16 = (((bist_active_spc[1] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc1_mbisten_17 = (((bist_cnt == lit(1, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc1_mbisten_16)
    next_ctu_spc1_mbisten <= (iob_ctu_coreavail[1] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc1_mbisten_17))
    _next_ctu_spc2_mbisten_18 = (((bist_active_spc[2] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc2_mbisten_19 = (((bist_cnt == lit(2, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc2_mbisten_18)
    next_ctu_spc2_mbisten <= (iob_ctu_coreavail[2] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc2_mbisten_19))
    _next_ctu_spc3_mbisten_20 = (((bist_active_spc[3] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc3_mbisten_21 = (((bist_cnt == lit(3, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc3_mbisten_20)
    next_ctu_spc3_mbisten <= (iob_ctu_coreavail[3] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc3_mbisten_21))
    _next_ctu_spc4_mbisten_22 = (((bist_active_spc[4] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc4_mbisten_23 = (((bist_cnt == lit(4, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc4_mbisten_22)
    next_ctu_spc4_mbisten <= (iob_ctu_coreavail[4] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc4_mbisten_23))
    _next_ctu_spc5_mbisten_24 = (((bist_active_spc[5] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc5_mbisten_25 = (((bist_cnt == lit(5, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc5_mbisten_24)
    next_ctu_spc5_mbisten <= (iob_ctu_coreavail[5] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc5_mbisten_25))
    _next_ctu_spc6_mbisten_26 = (((bist_active_spc[6] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc6_mbisten_27 = (((bist_cnt == lit(6, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc6_mbisten_26)
    next_ctu_spc6_mbisten <= (iob_ctu_coreavail[6] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc6_mbisten_27))
    _next_ctu_spc7_mbisten_28 = (((bist_active_spc[7] & bist_sm_spc_start_state) | (bist_sm == lit(15, width: 4))) | drive_spc_bist_ctrl_value)
    _next_ctu_spc7_mbisten_29 = (((bist_cnt == lit(7, width: 3)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_spc7_mbisten_28)
    next_ctu_spc7_mbisten <= (iob_ctu_coreavail[7] & ((bist_sm == lit(14, width: 4)) | _next_ctu_spc7_mbisten_29))
    _next_ctu_sctag0_mbisten_30 = (((bist_active_sctag[0] & bist_sm_sctag_start_state) | (bist_sm == lit(12, width: 4))) | drive_sctag_bist_ctrl_value)
    _next_ctu_sctag0_mbisten_31 = (((bist_cnt[1..0] == lit(0, width: 2)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_sctag0_mbisten_30)
    next_ctu_sctag0_mbisten <= ((bist_sm == lit(14, width: 4)) | _next_ctu_sctag0_mbisten_31)
    _next_ctu_sctag1_mbisten_32 = (((bist_active_sctag[1] & bist_sm_sctag_start_state) | (bist_sm == lit(12, width: 4))) | drive_sctag_bist_ctrl_value)
    _next_ctu_sctag1_mbisten_33 = (((bist_cnt[1..0] == lit(1, width: 2)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_sctag1_mbisten_32)
    next_ctu_sctag1_mbisten <= ((bist_sm == lit(14, width: 4)) | _next_ctu_sctag1_mbisten_33)
    _next_ctu_sctag2_mbisten_34 = (((bist_active_sctag[2] & bist_sm_sctag_start_state) | (bist_sm == lit(12, width: 4))) | drive_sctag_bist_ctrl_value)
    _next_ctu_sctag2_mbisten_35 = (((bist_cnt[1..0] == lit(2, width: 2)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_sctag2_mbisten_34)
    next_ctu_sctag2_mbisten <= ((bist_sm == lit(14, width: 4)) | _next_ctu_sctag2_mbisten_35)
    _next_ctu_sctag3_mbisten_36 = (((bist_active_sctag[3] & bist_sm_sctag_start_state) | (bist_sm == lit(12, width: 4))) | drive_sctag_bist_ctrl_value)
    _next_ctu_sctag3_mbisten_37 = (((bist_cnt[1..0] == lit(3, width: 2)) | (bist_sm[3..2] == lit(0, width: 2))) & _next_ctu_sctag3_mbisten_36)
    next_ctu_sctag3_mbisten <= ((bist_sm == lit(14, width: 4)) | _next_ctu_sctag3_mbisten_37)
    bist_jtag_result <= cat(
      sctag3_ctu_mbisterr_t, sctag3_ctu_mbistdone_t, sctag2_ctu_mbisterr_t, sctag2_ctu_mbistdone_t,
      sctag1_ctu_mbisterr_t, sctag1_ctu_mbistdone_t, sctag0_ctu_mbisterr_t, sctag0_ctu_mbistdone_t,
      spc7_ctu_mbisterr_t, spc7_ctu_mbistdone_t, spc6_ctu_mbisterr_t, spc6_ctu_mbistdone_t,
      spc5_ctu_mbisterr_t, spc5_ctu_mbistdone_t, spc4_ctu_mbisterr_t, spc4_ctu_mbistdone_t,
      spc3_ctu_mbisterr_t, spc3_ctu_mbistdone_t, spc2_ctu_mbisterr_t, spc2_ctu_mbistdone_t,
      spc1_ctu_mbisterr_t, spc1_ctu_mbistdone_t, spc0_ctu_mbisterr_t, spc0_ctu_mbistdone_t
    )
    u_dffrle_mbistdone_tx_din <= cat(
      spc0_ctu_mbistdone_ff, spc1_ctu_mbistdone_ff, spc2_ctu_mbistdone_ff, spc3_ctu_mbistdone_ff,
      spc4_ctu_mbistdone_ff, spc5_ctu_mbistdone_ff, spc6_ctu_mbistdone_ff, spc7_ctu_mbistdone_ff,
      sctag0_ctu_mbistdone_ff, sctag1_ctu_mbistdone_ff, sctag2_ctu_mbistdone_ff,
      sctag3_ctu_mbistdone_ff
    )
    sctag3_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[0]
    sctag2_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[1]
    sctag1_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[2]
    sctag0_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[3]
    spc7_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[4]
    spc6_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[5]
    spc5_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[6]
    spc4_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[7]
    spc3_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[8]
    spc2_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[9]
    spc1_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[10]
    spc0_ctu_mbistdone_tx <= u_dffrle_mbistdone_tx_q[11]
    u_dffrl_mbist_done_j_din <= cat(
      spc0_ctu_mbistdone_tx, spc1_ctu_mbistdone_tx, spc2_ctu_mbistdone_tx, spc3_ctu_mbistdone_tx,
      spc4_ctu_mbistdone_tx, spc5_ctu_mbistdone_tx, spc6_ctu_mbistdone_tx, spc7_ctu_mbistdone_tx,
      sctag0_ctu_mbistdone_tx, sctag1_ctu_mbistdone_tx, sctag2_ctu_mbistdone_tx,
      sctag3_ctu_mbistdone_tx
    )
    sctag3_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[0]
    sctag2_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[1]
    sctag1_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[2]
    sctag0_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[3]
    spc7_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[4]
    spc6_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[5]
    spc5_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[6]
    spc4_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[7]
    spc3_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[8]
    spc2_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[9]
    spc1_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[10]
    spc0_ctu_mbistdone_j <= u_dffrl_mbist_done_j_q[11]
    sctag3_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[0]
    sctag2_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[1]
    sctag1_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[2]
    sctag0_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[3]
    spc7_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[4]
    spc6_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[5]
    spc5_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[6]
    spc4_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[7]
    spc3_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[8]
    spc2_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[9]
    spc1_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[10]
    spc0_ctu_mbistdone_t <= u_sync_mbistdone_t_syncdata[11]
    u_sync_mbistdone_t_presyncdata <= cat(
      spc0_ctu_mbistdone_j, spc1_ctu_mbistdone_j, spc2_ctu_mbistdone_j, spc3_ctu_mbistdone_j,
      spc4_ctu_mbistdone_j, spc5_ctu_mbistdone_j, spc6_ctu_mbistdone_j, spc7_ctu_mbistdone_j,
      sctag0_ctu_mbistdone_j, sctag1_ctu_mbistdone_j, sctag2_ctu_mbistdone_j, sctag3_ctu_mbistdone_j
    )
    u_dffrle_mbisterr_tx_din <= cat(
      spc0_ctu_mbisterr_ff, spc1_ctu_mbisterr_ff, spc2_ctu_mbisterr_ff, spc3_ctu_mbisterr_ff,
      spc4_ctu_mbisterr_ff, spc5_ctu_mbisterr_ff, spc6_ctu_mbisterr_ff, spc7_ctu_mbisterr_ff,
      sctag0_ctu_mbisterr_ff, sctag1_ctu_mbisterr_ff, sctag2_ctu_mbisterr_ff, sctag3_ctu_mbisterr_ff
    )
    sctag3_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[0]
    sctag2_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[1]
    sctag1_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[2]
    sctag0_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[3]
    spc7_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[4]
    spc6_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[5]
    spc5_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[6]
    spc4_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[7]
    spc3_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[8]
    spc2_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[9]
    spc1_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[10]
    spc0_ctu_mbisterr_tx <= u_dffrle_mbisterr_tx_q[11]
    u_dffrl_mbist_err_j_din <= cat(
      spc0_ctu_mbisterr_tx, spc1_ctu_mbisterr_tx, spc2_ctu_mbisterr_tx, spc3_ctu_mbisterr_tx,
      spc4_ctu_mbisterr_tx, spc5_ctu_mbisterr_tx, spc6_ctu_mbisterr_tx, spc7_ctu_mbisterr_tx,
      sctag0_ctu_mbisterr_tx, sctag1_ctu_mbisterr_tx, sctag2_ctu_mbisterr_tx, sctag3_ctu_mbisterr_tx
    )
    sctag3_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[0]
    sctag2_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[1]
    sctag1_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[2]
    sctag0_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[3]
    spc7_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[4]
    spc6_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[5]
    spc5_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[6]
    spc4_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[7]
    spc3_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[8]
    spc2_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[9]
    spc1_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[10]
    spc0_ctu_mbisterr_j <= u_dffrl_mbist_err_j_q[11]
    sctag3_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[0]
    sctag2_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[1]
    sctag1_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[2]
    sctag0_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[3]
    spc7_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[4]
    spc6_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[5]
    spc5_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[6]
    spc4_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[7]
    spc3_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[8]
    spc2_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[9]
    spc1_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[10]
    spc0_ctu_mbisterr_t <= u_sync_mbisterr_t_syncdata[11]
    u_sync_mbisterr_t_presyncdata <= cat(
      spc0_ctu_mbisterr_j, spc1_ctu_mbisterr_j, spc2_ctu_mbisterr_j, spc3_ctu_mbisterr_j,
      spc4_ctu_mbisterr_j, spc5_ctu_mbisterr_j, spc6_ctu_mbisterr_j, spc7_ctu_mbisterr_j,
      sctag0_ctu_mbisterr_j, sctag1_ctu_mbisterr_j, sctag2_ctu_mbisterr_j, sctag3_ctu_mbisterr_j
    )
    u_dff_mbistdone_ff_din <= cat(
      spc0_ctu_mbistdone, spc1_ctu_mbistdone, spc2_ctu_mbistdone, spc3_ctu_mbistdone,
      spc4_ctu_mbistdone, spc5_ctu_mbistdone, spc6_ctu_mbistdone, spc7_ctu_mbistdone,
      sctag0_ctu_mbistdone, sctag1_ctu_mbistdone, sctag2_ctu_mbistdone, sctag3_ctu_mbistdone
    )
    sctag3_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[0]
    sctag2_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[1]
    sctag1_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[2]
    sctag0_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[3]
    spc7_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[4]
    spc6_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[5]
    spc5_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[6]
    spc4_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[7]
    spc3_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[8]
    spc2_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[9]
    spc1_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[10]
    spc0_ctu_mbistdone_ff <= u_dff_mbistdone_ff_q[11]
    u_dff_mbistdone_d1_din <= cat(
      spc0_ctu_mbistdone_ff, spc1_ctu_mbistdone_ff, spc2_ctu_mbistdone_ff, spc3_ctu_mbistdone_ff,
      spc4_ctu_mbistdone_ff, spc5_ctu_mbistdone_ff, spc6_ctu_mbistdone_ff, spc7_ctu_mbistdone_ff,
      sctag0_ctu_mbistdone_ff, sctag1_ctu_mbistdone_ff, sctag2_ctu_mbistdone_ff,
      sctag3_ctu_mbistdone_ff
    )
    sctag3_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[0]
    sctag2_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[1]
    sctag1_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[2]
    sctag0_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[3]
    spc7_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[4]
    spc6_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[5]
    spc5_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[6]
    spc4_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[7]
    spc3_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[8]
    spc2_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[9]
    spc1_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[10]
    spc0_ctu_mbistdone_d1 <= u_dff_mbistdone_d1_q[11]
    u_dff_mbisterr_ff_din <= cat(
      spc0_ctu_mbisterr, spc1_ctu_mbisterr, spc2_ctu_mbisterr, spc3_ctu_mbisterr, spc4_ctu_mbisterr,
      spc5_ctu_mbisterr, spc6_ctu_mbisterr, spc7_ctu_mbisterr, sctag0_ctu_mbisterr,
      sctag1_ctu_mbisterr, sctag2_ctu_mbisterr, sctag3_ctu_mbisterr
    )
    sctag3_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[0]
    sctag2_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[1]
    sctag1_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[2]
    sctag0_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[3]
    spc7_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[4]
    spc6_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[5]
    spc5_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[6]
    spc4_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[7]
    spc3_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[8]
    spc2_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[9]
    spc1_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[10]
    spc0_ctu_mbisterr_ff <= u_dff_mbisterr_ff_q[11]
    u_dffrl_ctu_mbisten_din <= cat(
      next_ctu_spc0_mbisten, next_ctu_spc1_mbisten, next_ctu_spc2_mbisten, next_ctu_spc3_mbisten,
      next_ctu_spc4_mbisten, next_ctu_spc5_mbisten, next_ctu_spc6_mbisten, next_ctu_spc7_mbisten,
      next_ctu_sctag0_mbisten, next_ctu_sctag1_mbisten, next_ctu_sctag2_mbisten,
      next_ctu_sctag3_mbisten
    )
    ctu_sctag3_mbisten <= u_dffrl_ctu_mbisten_q[0]
    ctu_sctag2_mbisten <= u_dffrl_ctu_mbisten_q[1]
    ctu_sctag1_mbisten <= u_dffrl_ctu_mbisten_q[2]
    ctu_sctag0_mbisten <= u_dffrl_ctu_mbisten_q[3]
    ctu_spc7_mbisten <= u_dffrl_ctu_mbisten_q[4]
    ctu_spc6_mbisten <= u_dffrl_ctu_mbisten_q[5]
    ctu_spc5_mbisten <= u_dffrl_ctu_mbisten_q[6]
    ctu_spc4_mbisten <= u_dffrl_ctu_mbisten_q[7]
    ctu_spc3_mbisten <= u_dffrl_ctu_mbisten_q[8]
    ctu_spc2_mbisten <= u_dffrl_ctu_mbisten_q[9]
    ctu_spc1_mbisten <= u_dffrl_ctu_mbisten_q[10]
    ctu_spc0_mbisten <= u_dffrl_ctu_mbisten_q[11]
    next_bist_spc_done_0_0 <= (((~bist_spc_done[0]) & spc0_ctu_mbistdone_posedge) | bist_spc_done[0])
    next_bist_spc_done_1_1 <= (((~bist_spc_done[1]) & spc1_ctu_mbistdone_posedge) | bist_spc_done[1])
    next_bist_spc_done_2_2 <= (((~bist_spc_done[2]) & spc2_ctu_mbistdone_posedge) | bist_spc_done[2])
    next_bist_spc_done_3_3 <= (((~bist_spc_done[3]) & spc3_ctu_mbistdone_posedge) | bist_spc_done[3])
    next_bist_spc_done_4_4 <= (((~bist_spc_done[4]) & spc4_ctu_mbistdone_posedge) | bist_spc_done[4])
    next_bist_spc_done_5_5 <= (((~bist_spc_done[5]) & spc5_ctu_mbistdone_posedge) | bist_spc_done[5])
    next_bist_spc_done_6_6 <= (((~bist_spc_done[6]) & spc6_ctu_mbistdone_posedge) | bist_spc_done[6])
    next_bist_spc_done_7_7 <= (((~bist_spc_done[7]) & spc7_ctu_mbistdone_posedge) | bist_spc_done[7])
    next_bist_spc_done <= cat(
      next_bist_spc_done_7_7, next_bist_spc_done_6_6, next_bist_spc_done_5_5, next_bist_spc_done_4_4,
      next_bist_spc_done_3_3, next_bist_spc_done_2_2, next_bist_spc_done_1_1, next_bist_spc_done_0_0
    )
    next_bist_sctag_done_0_0 <= (((~bist_sctag_done[0]) & sctag0_ctu_mbistdone_posedge) | bist_sctag_done[0])
    next_bist_sctag_done_1_1 <= (((~bist_sctag_done[1]) & sctag1_ctu_mbistdone_posedge) | bist_sctag_done[1])
    next_bist_sctag_done_2_2 <= (((~bist_sctag_done[2]) & sctag2_ctu_mbistdone_posedge) | bist_sctag_done[2])
    next_bist_sctag_done_3_3 <= (((~bist_sctag_done[3]) & sctag3_ctu_mbistdone_posedge) | bist_sctag_done[3])
    next_bist_sctag_done <= cat(
      next_bist_sctag_done_3_3, next_bist_sctag_done_2_2, next_bist_sctag_done_1_1,
      next_bist_sctag_done_0_0
    )
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_scm.v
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

# design/sys/iop/srams/rtl/bw_r_scm.v:54 (fixed configuration)
class BwRScm < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_scm"
  end

  output :stb_rdata_ramc, width: 45
  output :stb_ld_full_raw, width: 8
  output :stb_ld_partial_raw, width: 8
  output :stb_cam_hit_ptr, width: 3
  output :stb_cam_hit
  output :stb_cam_mhit
  input :stb_cam_data, width: 30
  input :stb_alt_wr_data, width: 30
  input :stb_camwr_data, width: 15
  input :stb_alt_wsel
  input :stb_cam_vld
  input :stb_cam_cm_tid, width: 2
  input :stb_cam_sqsh_msk, width: 8
  input :stb_cam_rw_ptr, width: 3
  input :stb_cam_wptr_vld
  input :stb_cam_rptr_vld
  input :stb_cam_rw_tid, width: 2
  input :stb_quad_ld_cam
  input :rclk
  input :rst_tri_en

  wire :rw_wdline, width: 32
  wire :ramc_entry, width: 45
  wire :cam_tag, width: 37
  wire :ptag_hit, width: 32
  wire :cam_bmask, width: 8
  wire :byte_match, width: 32
  wire :byte_overlap, width: 32
  wire :ld_full_raw, width: 32
  wire :ld_partial_raw, width: 32
  wire :alt_wr_data, width: 30
  wire :pipe_wr_data, width: 30
  wire :camwr_data, width: 15
  wire :wptr_vld
  wire :rptr_vld_tmp
  wire :cam_tid, width: 2
  wire :cam_vld, width: 2
  wire :alt_wsel
  wire :rptr_vld
  wire :ldq
  wire :sqsh_msk, width: 8
  wire :ld_full_raw_mx, width: 8
  wire :ld_partial_raw_mx, width: 8
  wire :ptag_hit_mx, width: 8
  wire :byte_overlap_mx, width: 8
  wire :byte_match_mx, width: 8
  wire :cam_hit, width: 8
  wire :wdata_ramc, width: 45
  wire :cam_data, width: 45
  wire :wr_data, width: 30
  wire :i, width: 32
  wire :j, width: 32
  wire :k, width: 32
  wire :l, width: 32
  wire :scan_ena
  wire :rclk_n
  wire :stb_ramc_write_en
  wire :stb_ramc_write_addr, width: 32
  wire :stb_ramc_write_en_2
  wire :stb_ramc_write_addr_2, width: 32
  wire :stb_ramc_write_en_3
  wire :stb_ramc_write_addr_3, width: 32
  wire :stb_ramc_write_en_4
  wire :stb_ramc_write_addr_4, width: 32
  wire :stb_ramc_write_en_5
  wire :stb_ramc_write_addr_5, width: 32
  wire :stb_ramc_write_en_6
  wire :stb_ramc_write_addr_6, width: 32
  wire :stb_ramc_write_en_7
  wire :stb_ramc_write_addr_7, width: 32
  wire :stb_ramc_write_en_8
  wire :stb_ramc_write_addr_8, width: 32
  wire :stb_ramc_write_en_9
  wire :stb_ramc_write_addr_9, width: 32
  wire :stb_ramc_write_en_10
  wire :stb_ramc_write_addr_10, width: 32
  wire :stb_ramc_write_en_11
  wire :stb_ramc_write_addr_11, width: 32
  wire :stb_ramc_write_en_12
  wire :stb_ramc_write_addr_12, width: 32
  wire :stb_ramc_write_en_13
  wire :stb_ramc_write_addr_13, width: 32
  wire :stb_ramc_write_en_14
  wire :stb_ramc_write_addr_14, width: 32
  wire :stb_ramc_write_en_15
  wire :stb_ramc_write_addr_15, width: 32
  wire :stb_ramc_write_en_16
  wire :stb_ramc_write_addr_16, width: 32
  wire :stb_ramc_write_en_17
  wire :stb_ramc_write_addr_17, width: 32
  wire :stb_ramc_write_en_18
  wire :stb_ramc_write_addr_18, width: 32
  wire :stb_ramc_write_en_19
  wire :stb_ramc_write_addr_19, width: 32
  wire :stb_ramc_write_en_20
  wire :stb_ramc_write_addr_20, width: 32
  wire :stb_ramc_write_en_21
  wire :stb_ramc_write_addr_21, width: 32
  wire :stb_ramc_write_en_22
  wire :stb_ramc_write_addr_22, width: 32
  wire :stb_ramc_write_en_23
  wire :stb_ramc_write_addr_23, width: 32
  wire :stb_ramc_write_en_24
  wire :stb_ramc_write_addr_24, width: 32
  wire :stb_ramc_write_en_25
  wire :stb_ramc_write_addr_25, width: 32
  wire :stb_ramc_write_en_26
  wire :stb_ramc_write_addr_26, width: 32
  wire :stb_ramc_write_en_27
  wire :stb_ramc_write_addr_27, width: 32
  wire :stb_ramc_write_en_28
  wire :stb_ramc_write_addr_28, width: 32
  wire :stb_ramc_write_en_29
  wire :stb_ramc_write_addr_29, width: 32
  wire :stb_ramc_write_en_30
  wire :stb_ramc_write_addr_30, width: 32
  wire :stb_ramc_write_en_31
  wire :stb_ramc_write_addr_31, width: 32
  wire :stb_ramc_write_en_32
  wire :stb_ramc_write_addr_32, width: 32
  wire :stb_cam_hit_ptr_0_0
  wire :stb_cam_hit_ptr_1_1
  wire :stb_cam_hit_ptr_2_2

  memory :stb_ramc, depth: 32, width: 45
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en,
             addr: :stb_ramc_write_addr, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_2,
             addr: :stb_ramc_write_addr_2, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_3,
             addr: :stb_ramc_write_addr_3, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_4,
             addr: :stb_ramc_write_addr_4, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_5,
             addr: :stb_ramc_write_addr_5, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_6,
             addr: :stb_ramc_write_addr_6, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_7,
             addr: :stb_ramc_write_addr_7, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_8,
             addr: :stb_ramc_write_addr_8, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_9,
             addr: :stb_ramc_write_addr_9, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_10,
             addr: :stb_ramc_write_addr_10, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_11,
             addr: :stb_ramc_write_addr_11, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_12,
             addr: :stb_ramc_write_addr_12, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_13,
             addr: :stb_ramc_write_addr_13, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_14,
             addr: :stb_ramc_write_addr_14, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_15,
             addr: :stb_ramc_write_addr_15, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_16,
             addr: :stb_ramc_write_addr_16, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_17,
             addr: :stb_ramc_write_addr_17, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_18,
             addr: :stb_ramc_write_addr_18, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_19,
             addr: :stb_ramc_write_addr_19, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_20,
             addr: :stb_ramc_write_addr_20, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_21,
             addr: :stb_ramc_write_addr_21, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_22,
             addr: :stb_ramc_write_addr_22, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_23,
             addr: :stb_ramc_write_addr_23, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_24,
             addr: :stb_ramc_write_addr_24, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_25,
             addr: :stb_ramc_write_addr_25, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_26,
             addr: :stb_ramc_write_addr_26, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_27,
             addr: :stb_ramc_write_addr_27, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_28,
             addr: :stb_ramc_write_addr_28, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_29,
             addr: :stb_ramc_write_addr_29, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_30,
             addr: :stb_ramc_write_addr_30, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_31,
             addr: :stb_ramc_write_addr_31, data: :wdata_ramc
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en_32,
             addr: :stb_ramc_write_addr_32, data: :wdata_ramc

  sequential clock: :rclk do
    _rw_wdline_1 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(0, width: 32)), cat(rw_wdline[31..1], lit(1, width: 1)), cat(rw_wdline[31..1], lit(0, width: 1)))
    _rw_wdline_2 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(1, width: 32)), cat(_rw_wdline_1[31..2], lit(1, width: 1), _rw_wdline_1[0]), cat(_rw_wdline_1[31..2], lit(0, width: 1), _rw_wdline_1[0]))
    _rw_wdline_3 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(2, width: 32)), cat(_rw_wdline_2[31..3], lit(1, width: 1), _rw_wdline_2[1..0]), cat(_rw_wdline_2[31..3], lit(0, width: 1), _rw_wdline_2[1..0]))
    _rw_wdline_4 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(3, width: 32)), cat(_rw_wdline_3[31..4], lit(1, width: 1), _rw_wdline_3[2..0]), cat(_rw_wdline_3[31..4], lit(0, width: 1), _rw_wdline_3[2..0]))
    _rw_wdline_5 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(4, width: 32)), cat(_rw_wdline_4[31..5], lit(1, width: 1), _rw_wdline_4[3..0]), cat(_rw_wdline_4[31..5], lit(0, width: 1), _rw_wdline_4[3..0]))
    _rw_wdline_6 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(5, width: 32)), cat(_rw_wdline_5[31..6], lit(1, width: 1), _rw_wdline_5[4..0]), cat(_rw_wdline_5[31..6], lit(0, width: 1), _rw_wdline_5[4..0]))
    _rw_wdline_7 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(6, width: 32)), cat(_rw_wdline_6[31..7], lit(1, width: 1), _rw_wdline_6[5..0]), cat(_rw_wdline_6[31..7], lit(0, width: 1), _rw_wdline_6[5..0]))
    _rw_wdline_8 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(7, width: 32)), cat(_rw_wdline_7[31..8], lit(1, width: 1), _rw_wdline_7[6..0]), cat(_rw_wdline_7[31..8], lit(0, width: 1), _rw_wdline_7[6..0]))
    _rw_wdline_9 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(8, width: 32)), cat(_rw_wdline_8[31..9], lit(1, width: 1), _rw_wdline_8[7..0]), cat(_rw_wdline_8[31..9], lit(0, width: 1), _rw_wdline_8[7..0]))
    _rw_wdline_10 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(9, width: 32)), cat(_rw_wdline_9[31..10], lit(1, width: 1), _rw_wdline_9[8..0]), cat(_rw_wdline_9[31..10], lit(0, width: 1), _rw_wdline_9[8..0]))
    _rw_wdline_11 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(10, width: 32)), cat(_rw_wdline_10[31..11], lit(1, width: 1), _rw_wdline_10[9..0]), cat(_rw_wdline_10[31..11], lit(0, width: 1), _rw_wdline_10[9..0]))
    _rw_wdline_12 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(11, width: 32)), cat(_rw_wdline_11[31..12], lit(1, width: 1), _rw_wdline_11[10..0]), cat(_rw_wdline_11[31..12], lit(0, width: 1), _rw_wdline_11[10..0]))
    _rw_wdline_13 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(12, width: 32)), cat(_rw_wdline_12[31..13], lit(1, width: 1), _rw_wdline_12[11..0]), cat(_rw_wdline_12[31..13], lit(0, width: 1), _rw_wdline_12[11..0]))
    _rw_wdline_14 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(13, width: 32)), cat(_rw_wdline_13[31..14], lit(1, width: 1), _rw_wdline_13[12..0]), cat(_rw_wdline_13[31..14], lit(0, width: 1), _rw_wdline_13[12..0]))
    _rw_wdline_15 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(14, width: 32)), cat(_rw_wdline_14[31..15], lit(1, width: 1), _rw_wdline_14[13..0]), cat(_rw_wdline_14[31..15], lit(0, width: 1), _rw_wdline_14[13..0]))
    _rw_wdline_16 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(15, width: 32)), cat(_rw_wdline_15[31..16], lit(1, width: 1), _rw_wdline_15[14..0]), cat(_rw_wdline_15[31..16], lit(0, width: 1), _rw_wdline_15[14..0]))
    _rw_wdline_17 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(16, width: 32)), cat(_rw_wdline_16[31..17], lit(1, width: 1), _rw_wdline_16[15..0]), cat(_rw_wdline_16[31..17], lit(0, width: 1), _rw_wdline_16[15..0]))
    _rw_wdline_18 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(17, width: 32)), cat(_rw_wdline_17[31..18], lit(1, width: 1), _rw_wdline_17[16..0]), cat(_rw_wdline_17[31..18], lit(0, width: 1), _rw_wdline_17[16..0]))
    _rw_wdline_19 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(18, width: 32)), cat(_rw_wdline_18[31..19], lit(1, width: 1), _rw_wdline_18[17..0]), cat(_rw_wdline_18[31..19], lit(0, width: 1), _rw_wdline_18[17..0]))
    _rw_wdline_20 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(19, width: 32)), cat(_rw_wdline_19[31..20], lit(1, width: 1), _rw_wdline_19[18..0]), cat(_rw_wdline_19[31..20], lit(0, width: 1), _rw_wdline_19[18..0]))
    _rw_wdline_21 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(20, width: 32)), cat(_rw_wdline_20[31..21], lit(1, width: 1), _rw_wdline_20[19..0]), cat(_rw_wdline_20[31..21], lit(0, width: 1), _rw_wdline_20[19..0]))
    _rw_wdline_22 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(21, width: 32)), cat(_rw_wdline_21[31..22], lit(1, width: 1), _rw_wdline_21[20..0]), cat(_rw_wdline_21[31..22], lit(0, width: 1), _rw_wdline_21[20..0]))
    _rw_wdline_23 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(22, width: 32)), cat(_rw_wdline_22[31..23], lit(1, width: 1), _rw_wdline_22[21..0]), cat(_rw_wdline_22[31..23], lit(0, width: 1), _rw_wdline_22[21..0]))
    _rw_wdline_24 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(23, width: 32)), cat(_rw_wdline_23[31..24], lit(1, width: 1), _rw_wdline_23[22..0]), cat(_rw_wdline_23[31..24], lit(0, width: 1), _rw_wdline_23[22..0]))
    _rw_wdline_25 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(24, width: 32)), cat(_rw_wdline_24[31..25], lit(1, width: 1), _rw_wdline_24[23..0]), cat(_rw_wdline_24[31..25], lit(0, width: 1), _rw_wdline_24[23..0]))
    _rw_wdline_26 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(25, width: 32)), cat(_rw_wdline_25[31..26], lit(1, width: 1), _rw_wdline_25[24..0]), cat(_rw_wdline_25[31..26], lit(0, width: 1), _rw_wdline_25[24..0]))
    _rw_wdline_27 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(26, width: 32)), cat(_rw_wdline_26[31..27], lit(1, width: 1), _rw_wdline_26[25..0]), cat(_rw_wdline_26[31..27], lit(0, width: 1), _rw_wdline_26[25..0]))
    _rw_wdline_28 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(27, width: 32)), cat(_rw_wdline_27[31..28], lit(1, width: 1), _rw_wdline_27[26..0]), cat(_rw_wdline_27[31..28], lit(0, width: 1), _rw_wdline_27[26..0]))
    _rw_wdline_29 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(28, width: 32)), cat(_rw_wdline_28[31..29], lit(1, width: 1), _rw_wdline_28[27..0]), cat(_rw_wdline_28[31..29], lit(0, width: 1), _rw_wdline_28[27..0]))
    _rw_wdline_30 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(29, width: 32)), cat(_rw_wdline_29[31..30], lit(1, width: 1), _rw_wdline_29[28..0]), cat(_rw_wdline_29[31..30], lit(0, width: 1), _rw_wdline_29[28..0]))
    _rw_wdline_31 = mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(30, width: 32)), cat(_rw_wdline_30[31], lit(1, width: 1), _rw_wdline_30[29..0]), cat(_rw_wdline_30[31], lit(0, width: 1), _rw_wdline_30[29..0]))
    rw_wdline <= mux((cat(stb_cam_rw_tid, stb_cam_rw_ptr).resize(32) == lit(31, width: 32)), cat(lit(1, width: 1), _rw_wdline_31[30..0]), cat(lit(0, width: 1), _rw_wdline_31[30..0]))
  end

  sequential clock: :rclk do
    pipe_wr_data <= stb_cam_data
    alt_wr_data <= stb_alt_wr_data
    camwr_data <= stb_camwr_data
    wptr_vld <= stb_cam_wptr_vld
    rptr_vld_tmp <= stb_cam_rptr_vld
    cam_tid <= stb_cam_cm_tid
    alt_wsel <= stb_alt_wsel
  end

  sequential clock: :rclk_n do
    _stb_rdata_ramc_32 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45))
    _stb_rdata_ramc_33 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45))
    _stb_rdata_ramc_34 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45))
    _stb_rdata_ramc_35 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45))
    _stb_rdata_ramc_36 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45))
    _stb_rdata_ramc_37 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45))
    _stb_rdata_ramc_38 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45))
    _stb_rdata_ramc_39 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45))
    _stb_rdata_ramc_40 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45))
    _stb_rdata_ramc_41 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45))
    _stb_rdata_ramc_42 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45))
    _stb_rdata_ramc_43 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45))
    _stb_rdata_ramc_44 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45))
    _stb_rdata_ramc_45 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45))
    _stb_rdata_ramc_46 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45))
    _stb_rdata_ramc_47 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45))
    _stb_rdata_ramc_48 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45))
    _stb_rdata_ramc_49 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45))
    _stb_rdata_ramc_50 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45))
    _stb_rdata_ramc_51 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45))
    _stb_rdata_ramc_52 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45))
    _stb_rdata_ramc_53 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45))
    _stb_rdata_ramc_54 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45))
    _stb_rdata_ramc_55 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45))
    _stb_rdata_ramc_56 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45))
    _stb_rdata_ramc_57 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45))
    _stb_rdata_ramc_58 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45))
    _stb_rdata_ramc_59 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45))
    _stb_rdata_ramc_60 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45))
    _stb_rdata_ramc_61 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45))
    _stb_rdata_ramc_62 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45))
    _stb_rdata_ramc_63 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45))
    _stb_rdata_ramc_64 = mux((rw_wdline[0] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)), stb_rdata_ramc)
    _stb_rdata_ramc_65 = mux((rw_wdline[1] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)), _stb_rdata_ramc_64)
    _stb_rdata_ramc_66 = mux((rw_wdline[2] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)), _stb_rdata_ramc_65)
    _stb_rdata_ramc_67 = mux((rw_wdline[3] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)), _stb_rdata_ramc_66)
    _stb_rdata_ramc_68 = mux((rw_wdline[4] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)), _stb_rdata_ramc_67)
    _stb_rdata_ramc_69 = mux((rw_wdline[5] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)), _stb_rdata_ramc_68)
    _stb_rdata_ramc_70 = mux((rw_wdline[6] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)), _stb_rdata_ramc_69)
    _stb_rdata_ramc_71 = mux((rw_wdline[7] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)), _stb_rdata_ramc_70)
    _stb_rdata_ramc_72 = mux((rw_wdline[8] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)), _stb_rdata_ramc_71)
    _stb_rdata_ramc_73 = mux((rw_wdline[9] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)), _stb_rdata_ramc_72)
    _stb_rdata_ramc_74 = mux((rw_wdline[10] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)), _stb_rdata_ramc_73)
    _stb_rdata_ramc_75 = mux((rw_wdline[11] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)), _stb_rdata_ramc_74)
    _stb_rdata_ramc_76 = mux((rw_wdline[12] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)), _stb_rdata_ramc_75)
    _stb_rdata_ramc_77 = mux((rw_wdline[13] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)), _stb_rdata_ramc_76)
    _stb_rdata_ramc_78 = mux((rw_wdline[14] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)), _stb_rdata_ramc_77)
    _stb_rdata_ramc_79 = mux((rw_wdline[15] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)), _stb_rdata_ramc_78)
    _stb_rdata_ramc_80 = mux((rw_wdline[16] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)), _stb_rdata_ramc_79)
    _stb_rdata_ramc_81 = mux((rw_wdline[17] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)), _stb_rdata_ramc_80)
    _stb_rdata_ramc_82 = mux((rw_wdline[18] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)), _stb_rdata_ramc_81)
    _stb_rdata_ramc_83 = mux((rw_wdline[19] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)), _stb_rdata_ramc_82)
    _stb_rdata_ramc_84 = mux((rw_wdline[20] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)), _stb_rdata_ramc_83)
    _stb_rdata_ramc_85 = mux((rw_wdline[21] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)), _stb_rdata_ramc_84)
    _stb_rdata_ramc_86 = mux((rw_wdline[22] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)), _stb_rdata_ramc_85)
    _stb_rdata_ramc_87 = mux((rw_wdline[23] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)), _stb_rdata_ramc_86)
    _stb_rdata_ramc_88 = mux((rw_wdline[24] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)), _stb_rdata_ramc_87)
    _stb_rdata_ramc_89 = mux((rw_wdline[25] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)), _stb_rdata_ramc_88)
    _stb_rdata_ramc_90 = mux((rw_wdline[26] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)), _stb_rdata_ramc_89)
    _stb_rdata_ramc_91 = mux((rw_wdline[27] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)), _stb_rdata_ramc_90)
    _stb_rdata_ramc_92 = mux((rw_wdline[28] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)), _stb_rdata_ramc_91)
    _stb_rdata_ramc_93 = mux((rw_wdline[29] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)), _stb_rdata_ramc_92)
    _stb_rdata_ramc_94 = mux((rw_wdline[30] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)), _stb_rdata_ramc_93)
    _stb_rdata_ramc_95 = mux((rw_wdline[31] & wptr_vld), mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)), _stb_rdata_ramc_94)
    _stb_rdata_ramc_96 = mux(((rw_wdline[1] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_62, mux(((rw_wdline[0] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_63, _stb_rdata_ramc_95))
    _stb_rdata_ramc_97 = mux(((rw_wdline[3] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_60, mux(((rw_wdline[2] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_61, _stb_rdata_ramc_96))
    _stb_rdata_ramc_98 = mux(((rw_wdline[5] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_58, mux(((rw_wdline[4] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_59, _stb_rdata_ramc_97))
    _stb_rdata_ramc_99 = mux(((rw_wdline[7] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_56, mux(((rw_wdline[6] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_57, _stb_rdata_ramc_98))
    _stb_rdata_ramc_100 = mux(((rw_wdline[9] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_54, mux(((rw_wdline[8] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_55, _stb_rdata_ramc_99))
    _stb_rdata_ramc_101 = mux(((rw_wdline[11] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_52, mux(((rw_wdline[10] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_53, _stb_rdata_ramc_100))
    _stb_rdata_ramc_102 = mux(((rw_wdline[13] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_50, mux(((rw_wdline[12] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_51, _stb_rdata_ramc_101))
    _stb_rdata_ramc_103 = mux(((rw_wdline[15] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_48, mux(((rw_wdline[14] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_49, _stb_rdata_ramc_102))
    _stb_rdata_ramc_104 = mux(((rw_wdline[17] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_46, mux(((rw_wdline[16] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_47, _stb_rdata_ramc_103))
    _stb_rdata_ramc_105 = mux(((rw_wdline[19] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_44, mux(((rw_wdline[18] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_45, _stb_rdata_ramc_104))
    _stb_rdata_ramc_106 = mux(((rw_wdline[21] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_42, mux(((rw_wdline[20] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_43, _stb_rdata_ramc_105))
    _stb_rdata_ramc_107 = mux(((rw_wdline[23] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_40, mux(((rw_wdline[22] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_41, _stb_rdata_ramc_106))
    _stb_rdata_ramc_108 = mux(((rw_wdline[25] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_38, mux(((rw_wdline[24] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_39, _stb_rdata_ramc_107))
    _stb_rdata_ramc_109 = mux(((rw_wdline[27] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_36, mux(((rw_wdline[26] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_37, _stb_rdata_ramc_108))
    _stb_rdata_ramc_110 = mux(((rw_wdline[29] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_34, mux(((rw_wdline[28] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_35, _stb_rdata_ramc_109))
    stb_rdata_ramc <= mux(((rw_wdline[31] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_32, mux(((rw_wdline[30] & rptr_vld) & (~scan_ena)), _stb_rdata_ramc_33, _stb_rdata_ramc_110))
  end

  sequential clock: :rclk do
    ramc_entry <= mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)
    cam_tag <= mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[44..8]
    cam_bmask <= mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[7..0]
    _ptag_hit_111 = ((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_112 = ((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_113 = ((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_114 = cat(
      cat(ptag_hit[31..1], ((_ptag_hit_112 & stb_cam_vld) & (~scan_ena)))[31..2],
      ((_ptag_hit_113 & stb_cam_vld) & (~scan_ena)),
      cat(ptag_hit[31..1], ((_ptag_hit_112 & stb_cam_vld) & (~scan_ena)))[0]
    )
    _ptag_hit_115 = ((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_116 = cat(_ptag_hit_114[31..3], ((_ptag_hit_115 & stb_cam_vld) & (~scan_ena)), _ptag_hit_114[1..0])[31..4]
    _ptag_hit_117 = ((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_118 = cat(_ptag_hit_114[31..3], ((_ptag_hit_115 & stb_cam_vld) & (~scan_ena)), _ptag_hit_114[1..0])[2..0]
    _ptag_hit_119 = ((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_120 = cat(
      cat(_ptag_hit_116, ((_ptag_hit_117 & stb_cam_vld) & (~scan_ena)), _ptag_hit_118)[31..5],
      ((_ptag_hit_119 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_116, ((_ptag_hit_117 & stb_cam_vld) & (~scan_ena)), _ptag_hit_118)[3..0]
    )
    _ptag_hit_121 = ((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_122 = cat(_ptag_hit_120[31..6], ((_ptag_hit_121 & stb_cam_vld) & (~scan_ena)), _ptag_hit_120[4..0])[31..7]
    _ptag_hit_123 = ((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_124 = cat(_ptag_hit_120[31..6], ((_ptag_hit_121 & stb_cam_vld) & (~scan_ena)), _ptag_hit_120[4..0])[5..0]
    _ptag_hit_125 = ((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_126 = cat(
      cat(_ptag_hit_122, ((_ptag_hit_123 & stb_cam_vld) & (~scan_ena)), _ptag_hit_124)[31..8],
      ((_ptag_hit_125 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_122, ((_ptag_hit_123 & stb_cam_vld) & (~scan_ena)), _ptag_hit_124)[6..0]
    )
    _ptag_hit_127 = ((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_128 = cat(_ptag_hit_126[31..9], ((_ptag_hit_127 & stb_cam_vld) & (~scan_ena)), _ptag_hit_126[7..0])[31..10]
    _ptag_hit_129 = ((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_130 = cat(_ptag_hit_126[31..9], ((_ptag_hit_127 & stb_cam_vld) & (~scan_ena)), _ptag_hit_126[7..0])[8..0]
    _ptag_hit_131 = ((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_132 = cat(
      cat(_ptag_hit_128, ((_ptag_hit_129 & stb_cam_vld) & (~scan_ena)), _ptag_hit_130)[31..11],
      ((_ptag_hit_131 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_128, ((_ptag_hit_129 & stb_cam_vld) & (~scan_ena)), _ptag_hit_130)[9..0]
    )
    _ptag_hit_133 = ((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_134 = cat(_ptag_hit_132[31..12], ((_ptag_hit_133 & stb_cam_vld) & (~scan_ena)), _ptag_hit_132[10..0])[31..13]
    _ptag_hit_135 = ((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_136 = cat(_ptag_hit_132[31..12], ((_ptag_hit_133 & stb_cam_vld) & (~scan_ena)), _ptag_hit_132[10..0])[11..0]
    _ptag_hit_137 = ((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_138 = cat(
      cat(_ptag_hit_134, ((_ptag_hit_135 & stb_cam_vld) & (~scan_ena)), _ptag_hit_136)[31..14],
      ((_ptag_hit_137 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_134, ((_ptag_hit_135 & stb_cam_vld) & (~scan_ena)), _ptag_hit_136)[12..0]
    )
    _ptag_hit_139 = ((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_140 = cat(_ptag_hit_138[31..15], ((_ptag_hit_139 & stb_cam_vld) & (~scan_ena)), _ptag_hit_138[13..0])[31..16]
    _ptag_hit_141 = ((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_142 = cat(_ptag_hit_138[31..15], ((_ptag_hit_139 & stb_cam_vld) & (~scan_ena)), _ptag_hit_138[13..0])[14..0]
    _ptag_hit_143 = ((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_144 = cat(
      cat(_ptag_hit_140, ((_ptag_hit_141 & stb_cam_vld) & (~scan_ena)), _ptag_hit_142)[31..17],
      ((_ptag_hit_143 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_140, ((_ptag_hit_141 & stb_cam_vld) & (~scan_ena)), _ptag_hit_142)[15..0]
    )
    _ptag_hit_145 = ((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_146 = cat(_ptag_hit_144[31..18], ((_ptag_hit_145 & stb_cam_vld) & (~scan_ena)), _ptag_hit_144[16..0])[31..19]
    _ptag_hit_147 = ((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_148 = cat(_ptag_hit_144[31..18], ((_ptag_hit_145 & stb_cam_vld) & (~scan_ena)), _ptag_hit_144[16..0])[17..0]
    _ptag_hit_149 = ((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_150 = cat(
      cat(_ptag_hit_146, ((_ptag_hit_147 & stb_cam_vld) & (~scan_ena)), _ptag_hit_148)[31..20],
      ((_ptag_hit_149 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_146, ((_ptag_hit_147 & stb_cam_vld) & (~scan_ena)), _ptag_hit_148)[18..0]
    )
    _ptag_hit_151 = ((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_152 = cat(_ptag_hit_150[31..21], ((_ptag_hit_151 & stb_cam_vld) & (~scan_ena)), _ptag_hit_150[19..0])[31..22]
    _ptag_hit_153 = ((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_154 = cat(_ptag_hit_150[31..21], ((_ptag_hit_151 & stb_cam_vld) & (~scan_ena)), _ptag_hit_150[19..0])[20..0]
    _ptag_hit_155 = ((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_156 = cat(
      cat(_ptag_hit_152, ((_ptag_hit_153 & stb_cam_vld) & (~scan_ena)), _ptag_hit_154)[31..23],
      ((_ptag_hit_155 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_152, ((_ptag_hit_153 & stb_cam_vld) & (~scan_ena)), _ptag_hit_154)[21..0]
    )
    _ptag_hit_157 = ((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_158 = cat(_ptag_hit_156[31..24], ((_ptag_hit_157 & stb_cam_vld) & (~scan_ena)), _ptag_hit_156[22..0])[31..25]
    _ptag_hit_159 = ((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_160 = cat(_ptag_hit_156[31..24], ((_ptag_hit_157 & stb_cam_vld) & (~scan_ena)), _ptag_hit_156[22..0])[23..0]
    _ptag_hit_161 = ((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_162 = cat(
      cat(_ptag_hit_158, ((_ptag_hit_159 & stb_cam_vld) & (~scan_ena)), _ptag_hit_160)[31..26],
      ((_ptag_hit_161 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_158, ((_ptag_hit_159 & stb_cam_vld) & (~scan_ena)), _ptag_hit_160)[24..0]
    )
    _ptag_hit_163 = ((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_164 = cat(_ptag_hit_162[31..27], ((_ptag_hit_163 & stb_cam_vld) & (~scan_ena)), _ptag_hit_162[25..0])[31..28]
    _ptag_hit_165 = ((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_166 = cat(_ptag_hit_162[31..27], ((_ptag_hit_163 & stb_cam_vld) & (~scan_ena)), _ptag_hit_162[25..0])[26..0]
    _ptag_hit_167 = ((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_168 = cat(
      cat(_ptag_hit_164, ((_ptag_hit_165 & stb_cam_vld) & (~scan_ena)), _ptag_hit_166)[31..29],
      ((_ptag_hit_167 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_164, ((_ptag_hit_165 & stb_cam_vld) & (~scan_ena)), _ptag_hit_166)[27..0]
    )
    _ptag_hit_169 = ((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_170 = cat(_ptag_hit_168[31..30], ((_ptag_hit_169 & stb_cam_vld) & (~scan_ena)), _ptag_hit_168[28..0])[31]
    _ptag_hit_171 = ((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[44..9] == cam_data[44..9]) & (((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[8] == cam_data[8]) & (~ldq)) | ldq))
    _ptag_hit_172 = cat(_ptag_hit_168[31..30], ((_ptag_hit_169 & stb_cam_vld) & (~scan_ena)), _ptag_hit_168[28..0])[29..0]
    ptag_hit <= cat(
      ((_ptag_hit_111 & stb_cam_vld) & (~scan_ena)),
      cat(_ptag_hit_170, ((_ptag_hit_171 & stb_cam_vld) & (~scan_ena)), _ptag_hit_172)[30..0]
    )
    _byte_match_173 = (reduce_or((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_174 = (reduce_or((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_175 = (reduce_or((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_176 = cat(
      cat(byte_match[31..1], (_byte_match_174 & (~scan_ena)))[31..2], (_byte_match_175 & (~scan_ena)),
      cat(byte_match[31..1], (_byte_match_174 & (~scan_ena)))[0]
    )
    _byte_match_177 = (reduce_or((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_178 = (reduce_or((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_179 = cat(
      cat(_byte_match_176[31..3], (_byte_match_177 & (~scan_ena)), _byte_match_176[1..0])[31..4],
      (_byte_match_178 & (~scan_ena)),
      cat(_byte_match_176[31..3], (_byte_match_177 & (~scan_ena)), _byte_match_176[1..0])[2..0]
    )
    _byte_match_180 = (reduce_or((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_181 = (reduce_or((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_182 = cat(
      cat(_byte_match_179[31..5], (_byte_match_180 & (~scan_ena)), _byte_match_179[3..0])[31..6],
      (_byte_match_181 & (~scan_ena)),
      cat(_byte_match_179[31..5], (_byte_match_180 & (~scan_ena)), _byte_match_179[3..0])[4..0]
    )
    _byte_match_183 = (reduce_or((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_184 = (reduce_or((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_185 = cat(
      cat(_byte_match_182[31..7], (_byte_match_183 & (~scan_ena)), _byte_match_182[5..0])[31..8],
      (_byte_match_184 & (~scan_ena)),
      cat(_byte_match_182[31..7], (_byte_match_183 & (~scan_ena)), _byte_match_182[5..0])[6..0]
    )
    _byte_match_186 = (reduce_or((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_187 = (reduce_or((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_188 = cat(
      cat(_byte_match_185[31..9], (_byte_match_186 & (~scan_ena)), _byte_match_185[7..0])[31..10],
      (_byte_match_187 & (~scan_ena)),
      cat(_byte_match_185[31..9], (_byte_match_186 & (~scan_ena)), _byte_match_185[7..0])[8..0]
    )
    _byte_match_189 = (reduce_or((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_190 = (reduce_or((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_191 = cat(
      cat(_byte_match_188[31..11], (_byte_match_189 & (~scan_ena)), _byte_match_188[9..0])[31..12],
      (_byte_match_190 & (~scan_ena)),
      cat(_byte_match_188[31..11], (_byte_match_189 & (~scan_ena)), _byte_match_188[9..0])[10..0]
    )
    _byte_match_192 = (reduce_or((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_193 = (reduce_or((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_194 = cat(
      cat(_byte_match_191[31..13], (_byte_match_192 & (~scan_ena)), _byte_match_191[11..0])[31..14],
      (_byte_match_193 & (~scan_ena)),
      cat(_byte_match_191[31..13], (_byte_match_192 & (~scan_ena)), _byte_match_191[11..0])[12..0]
    )
    _byte_match_195 = (reduce_or((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_196 = (reduce_or((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_197 = cat(
      cat(_byte_match_194[31..15], (_byte_match_195 & (~scan_ena)), _byte_match_194[13..0])[31..16],
      (_byte_match_196 & (~scan_ena)),
      cat(_byte_match_194[31..15], (_byte_match_195 & (~scan_ena)), _byte_match_194[13..0])[14..0]
    )
    _byte_match_198 = (reduce_or((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_199 = (reduce_or((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_200 = cat(
      cat(_byte_match_197[31..17], (_byte_match_198 & (~scan_ena)), _byte_match_197[15..0])[31..18],
      (_byte_match_199 & (~scan_ena)),
      cat(_byte_match_197[31..17], (_byte_match_198 & (~scan_ena)), _byte_match_197[15..0])[16..0]
    )
    _byte_match_201 = (reduce_or((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_202 = (reduce_or((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_203 = cat(
      cat(_byte_match_200[31..19], (_byte_match_201 & (~scan_ena)), _byte_match_200[17..0])[31..20],
      (_byte_match_202 & (~scan_ena)),
      cat(_byte_match_200[31..19], (_byte_match_201 & (~scan_ena)), _byte_match_200[17..0])[18..0]
    )
    _byte_match_204 = (reduce_or((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_205 = (reduce_or((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_206 = cat(
      cat(_byte_match_203[31..21], (_byte_match_204 & (~scan_ena)), _byte_match_203[19..0])[31..22],
      (_byte_match_205 & (~scan_ena)),
      cat(_byte_match_203[31..21], (_byte_match_204 & (~scan_ena)), _byte_match_203[19..0])[20..0]
    )
    _byte_match_207 = (reduce_or((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_208 = (reduce_or((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_209 = cat(
      cat(_byte_match_206[31..23], (_byte_match_207 & (~scan_ena)), _byte_match_206[21..0])[31..24],
      (_byte_match_208 & (~scan_ena)),
      cat(_byte_match_206[31..23], (_byte_match_207 & (~scan_ena)), _byte_match_206[21..0])[22..0]
    )
    _byte_match_210 = (reduce_or((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_211 = (reduce_or((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_212 = cat(
      cat(_byte_match_209[31..25], (_byte_match_210 & (~scan_ena)), _byte_match_209[23..0])[31..26],
      (_byte_match_211 & (~scan_ena)),
      cat(_byte_match_209[31..25], (_byte_match_210 & (~scan_ena)), _byte_match_209[23..0])[24..0]
    )
    _byte_match_213 = (reduce_or((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_214 = (reduce_or((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_215 = cat(
      cat(_byte_match_212[31..27], (_byte_match_213 & (~scan_ena)), _byte_match_212[25..0])[31..28],
      (_byte_match_214 & (~scan_ena)),
      cat(_byte_match_212[31..27], (_byte_match_213 & (~scan_ena)), _byte_match_212[25..0])[26..0]
    )
    _byte_match_216 = (reduce_or((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_217 = (reduce_or((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    _byte_match_218 = cat(
      cat(_byte_match_215[31..29], (_byte_match_216 & (~scan_ena)), _byte_match_215[27..0])[31..30],
      (_byte_match_217 & (~scan_ena)),
      cat(_byte_match_215[31..29], (_byte_match_216 & (~scan_ena)), _byte_match_215[27..0])[28..0]
    )
    _byte_match_219 = (reduce_or((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld)
    byte_match <= cat(
      (_byte_match_173 & (~scan_ena)),
      cat(_byte_match_218[31], (_byte_match_219 & (~scan_ena)), _byte_match_218[29..0])[30..0]
    )
    _byte_overlap_220 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_221 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_222 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_223 = cat(
      cat(byte_overlap[31..1], (_byte_overlap_221 & (~scan_ena)))[31..2],
      (_byte_overlap_222 & (~scan_ena)),
      cat(byte_overlap[31..1], (_byte_overlap_221 & (~scan_ena)))[0]
    )
    _byte_overlap_224 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_225 = cat(_byte_overlap_223[31..3], (_byte_overlap_224 & (~scan_ena)), _byte_overlap_223[1..0])[31..4]
    _byte_overlap_226 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_227 = cat(
      _byte_overlap_225, (_byte_overlap_226 & (~scan_ena)),
      cat(_byte_overlap_223[31..3], (_byte_overlap_224 & (~scan_ena)), _byte_overlap_223[1..0])[2..0]
    )
    _byte_overlap_228 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_229 = cat(_byte_overlap_227[31..5], (_byte_overlap_228 & (~scan_ena)), _byte_overlap_227[3..0])[31..6]
    _byte_overlap_230 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_231 = cat(
      _byte_overlap_229, (_byte_overlap_230 & (~scan_ena)),
      cat(_byte_overlap_227[31..5], (_byte_overlap_228 & (~scan_ena)), _byte_overlap_227[3..0])[4..0]
    )
    _byte_overlap_232 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_233 = cat(_byte_overlap_231[31..7], (_byte_overlap_232 & (~scan_ena)), _byte_overlap_231[5..0])[31..8]
    _byte_overlap_234 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_235 = cat(
      _byte_overlap_233, (_byte_overlap_234 & (~scan_ena)),
      cat(_byte_overlap_231[31..7], (_byte_overlap_232 & (~scan_ena)), _byte_overlap_231[5..0])[6..0]
    )
    _byte_overlap_236 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_237 = cat(_byte_overlap_235[31..9], (_byte_overlap_236 & (~scan_ena)), _byte_overlap_235[7..0])[31..10]
    _byte_overlap_238 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_239 = cat(
      _byte_overlap_237, (_byte_overlap_238 & (~scan_ena)),
      cat(_byte_overlap_235[31..9], (_byte_overlap_236 & (~scan_ena)), _byte_overlap_235[7..0])[8..0]
    )
    _byte_overlap_240 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_241 = cat(_byte_overlap_239[31..11], (_byte_overlap_240 & (~scan_ena)), _byte_overlap_239[9..0])[31..12]
    _byte_overlap_242 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_243 = cat(_byte_overlap_239[31..11], (_byte_overlap_240 & (~scan_ena)), _byte_overlap_239[9..0])[10..0]
    _byte_overlap_244 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_245 = cat(
      cat(_byte_overlap_241, (_byte_overlap_242 & (~scan_ena)), _byte_overlap_243)[31..13],
      (_byte_overlap_244 & (~scan_ena)),
      cat(_byte_overlap_241, (_byte_overlap_242 & (~scan_ena)), _byte_overlap_243)[11..0]
    )
    _byte_overlap_246 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_247 = cat(_byte_overlap_245[31..14], (_byte_overlap_246 & (~scan_ena)), _byte_overlap_245[12..0])[31..15]
    _byte_overlap_248 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_249 = cat(_byte_overlap_245[31..14], (_byte_overlap_246 & (~scan_ena)), _byte_overlap_245[12..0])[13..0]
    _byte_overlap_250 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_251 = cat(
      cat(_byte_overlap_247, (_byte_overlap_248 & (~scan_ena)), _byte_overlap_249)[31..16],
      (_byte_overlap_250 & (~scan_ena)),
      cat(_byte_overlap_247, (_byte_overlap_248 & (~scan_ena)), _byte_overlap_249)[14..0]
    )
    _byte_overlap_252 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_253 = cat(_byte_overlap_251[31..17], (_byte_overlap_252 & (~scan_ena)), _byte_overlap_251[15..0])[31..18]
    _byte_overlap_254 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_255 = cat(_byte_overlap_251[31..17], (_byte_overlap_252 & (~scan_ena)), _byte_overlap_251[15..0])[16..0]
    _byte_overlap_256 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_257 = cat(
      cat(_byte_overlap_253, (_byte_overlap_254 & (~scan_ena)), _byte_overlap_255)[31..19],
      (_byte_overlap_256 & (~scan_ena)),
      cat(_byte_overlap_253, (_byte_overlap_254 & (~scan_ena)), _byte_overlap_255)[17..0]
    )
    _byte_overlap_258 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_259 = cat(_byte_overlap_257[31..20], (_byte_overlap_258 & (~scan_ena)), _byte_overlap_257[18..0])[31..21]
    _byte_overlap_260 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_261 = cat(_byte_overlap_257[31..20], (_byte_overlap_258 & (~scan_ena)), _byte_overlap_257[18..0])[19..0]
    _byte_overlap_262 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_263 = cat(
      cat(_byte_overlap_259, (_byte_overlap_260 & (~scan_ena)), _byte_overlap_261)[31..22],
      (_byte_overlap_262 & (~scan_ena)),
      cat(_byte_overlap_259, (_byte_overlap_260 & (~scan_ena)), _byte_overlap_261)[20..0]
    )
    _byte_overlap_264 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_265 = cat(_byte_overlap_263[31..23], (_byte_overlap_264 & (~scan_ena)), _byte_overlap_263[21..0])[31..24]
    _byte_overlap_266 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_267 = cat(_byte_overlap_263[31..23], (_byte_overlap_264 & (~scan_ena)), _byte_overlap_263[21..0])[22..0]
    _byte_overlap_268 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_269 = cat(
      cat(_byte_overlap_265, (_byte_overlap_266 & (~scan_ena)), _byte_overlap_267)[31..25],
      (_byte_overlap_268 & (~scan_ena)),
      cat(_byte_overlap_265, (_byte_overlap_266 & (~scan_ena)), _byte_overlap_267)[23..0]
    )
    _byte_overlap_270 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_271 = cat(_byte_overlap_269[31..26], (_byte_overlap_270 & (~scan_ena)), _byte_overlap_269[24..0])[31..27]
    _byte_overlap_272 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_273 = cat(_byte_overlap_269[31..26], (_byte_overlap_270 & (~scan_ena)), _byte_overlap_269[24..0])[25..0]
    _byte_overlap_274 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_275 = cat(
      cat(_byte_overlap_271, (_byte_overlap_272 & (~scan_ena)), _byte_overlap_273)[31..28],
      (_byte_overlap_274 & (~scan_ena)),
      cat(_byte_overlap_271, (_byte_overlap_272 & (~scan_ena)), _byte_overlap_273)[26..0]
    )
    _byte_overlap_276 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_277 = cat(_byte_overlap_275[31..29], (_byte_overlap_276 & (~scan_ena)), _byte_overlap_275[27..0])[31..30]
    _byte_overlap_278 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_279 = cat(_byte_overlap_275[31..29], (_byte_overlap_276 & (~scan_ena)), _byte_overlap_275[27..0])[28..0]
    _byte_overlap_280 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld)
    _byte_overlap_281 = cat(
      cat(_byte_overlap_277, (_byte_overlap_278 & (~scan_ena)), _byte_overlap_279)[31],
      (_byte_overlap_280 & (~scan_ena)),
      cat(_byte_overlap_277, (_byte_overlap_278 & (~scan_ena)), _byte_overlap_279)[29..0]
    )
    byte_overlap <= cat((_byte_overlap_220 & (~scan_ena)), _byte_overlap_281[30..0])
  end

  behavior do
    scan_ena <= lit(0, width: 1)
    sqsh_msk <= stb_cam_sqsh_msk
    ldq <= stb_quad_ld_cam
    rptr_vld <= (rptr_vld_tmp | rst_tri_en)
    wr_data <= mux(alt_wsel, alt_wr_data, pipe_wr_data)
    wdata_ramc <= cat(wr_data, camwr_data)
    rclk_n <= (~rclk)
    stb_ramc_write_en <= ((rw_wdline[0] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr <= lit(0, width: 32)
    stb_ramc_write_en_2 <= ((rw_wdline[1] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_2 <= lit(1, width: 32)
    stb_ramc_write_en_3 <= ((rw_wdline[2] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_3 <= lit(2, width: 32)
    stb_ramc_write_en_4 <= ((rw_wdline[3] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_4 <= lit(3, width: 32)
    stb_ramc_write_en_5 <= ((rw_wdline[4] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_5 <= lit(4, width: 32)
    stb_ramc_write_en_6 <= ((rw_wdline[5] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_6 <= lit(5, width: 32)
    stb_ramc_write_en_7 <= ((rw_wdline[6] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_7 <= lit(6, width: 32)
    stb_ramc_write_en_8 <= ((rw_wdline[7] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_8 <= lit(7, width: 32)
    stb_ramc_write_en_9 <= ((rw_wdline[8] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_9 <= lit(8, width: 32)
    stb_ramc_write_en_10 <= ((rw_wdline[9] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_10 <= lit(9, width: 32)
    stb_ramc_write_en_11 <= ((rw_wdline[10] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_11 <= lit(10, width: 32)
    stb_ramc_write_en_12 <= ((rw_wdline[11] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_12 <= lit(11, width: 32)
    stb_ramc_write_en_13 <= ((rw_wdline[12] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_13 <= lit(12, width: 32)
    stb_ramc_write_en_14 <= ((rw_wdline[13] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_14 <= lit(13, width: 32)
    stb_ramc_write_en_15 <= ((rw_wdline[14] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_15 <= lit(14, width: 32)
    stb_ramc_write_en_16 <= ((rw_wdline[15] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_16 <= lit(15, width: 32)
    stb_ramc_write_en_17 <= ((rw_wdline[16] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_17 <= lit(16, width: 32)
    stb_ramc_write_en_18 <= ((rw_wdline[17] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_18 <= lit(17, width: 32)
    stb_ramc_write_en_19 <= ((rw_wdline[18] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_19 <= lit(18, width: 32)
    stb_ramc_write_en_20 <= ((rw_wdline[19] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_20 <= lit(19, width: 32)
    stb_ramc_write_en_21 <= ((rw_wdline[20] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_21 <= lit(20, width: 32)
    stb_ramc_write_en_22 <= ((rw_wdline[21] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_22 <= lit(21, width: 32)
    stb_ramc_write_en_23 <= ((rw_wdline[22] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_23 <= lit(22, width: 32)
    stb_ramc_write_en_24 <= ((rw_wdline[23] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_24 <= lit(23, width: 32)
    stb_ramc_write_en_25 <= ((rw_wdline[24] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_25 <= lit(24, width: 32)
    stb_ramc_write_en_26 <= ((rw_wdline[25] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_26 <= lit(25, width: 32)
    stb_ramc_write_en_27 <= ((rw_wdline[26] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_27 <= lit(26, width: 32)
    stb_ramc_write_en_28 <= ((rw_wdline[27] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_28 <= lit(27, width: 32)
    stb_ramc_write_en_29 <= ((rw_wdline[28] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_29 <= lit(28, width: 32)
    stb_ramc_write_en_30 <= ((rw_wdline[29] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_30 <= lit(29, width: 32)
    stb_ramc_write_en_31 <= ((rw_wdline[30] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_31 <= lit(30, width: 32)
    stb_ramc_write_en_32 <= ((rw_wdline[31] & wptr_vld) & (~rst_tri_en))
    stb_ramc_write_addr_32 <= lit(31, width: 32)
    cam_data <= cat(stb_cam_data, stb_camwr_data)
    byte_overlap_mx <= case_expr(cam_tid, {
      0 => byte_overlap[7..0],
      1 => byte_overlap[15..8],
      2 => byte_overlap[23..16],
      3 => byte_overlap[31..24]
    }, default: lit(0, width: 8), width: 8)
    byte_match_mx <= case_expr(cam_tid, {
      0 => byte_match[7..0],
      1 => byte_match[15..8],
      2 => byte_match[23..16],
      3 => byte_match[31..24]
    }, default: lit(0, width: 8), width: 8)
    ptag_hit_mx <= case_expr(cam_tid, {
      0 => ptag_hit[7..0],
      1 => ptag_hit[15..8],
      2 => ptag_hit[23..16],
      3 => ptag_hit[31..24]
    }, default: lit(0, width: 8), width: 8)
    stb_ld_full_raw <= (((ptag_hit_mx & byte_match_mx) & (~byte_overlap_mx)) & (~sqsh_msk))
    stb_ld_partial_raw <= (((ptag_hit_mx & byte_match_mx) & byte_overlap_mx) & (~sqsh_msk))
    cam_hit <= ((ptag_hit_mx & byte_match_mx) & (~sqsh_msk))
    stb_cam_hit <= reduce_or(cam_hit)
    _stb_cam_mhit_282 = ((((cam_hit[0] & cam_hit[1]) | (cam_hit[2] & cam_hit[3])) | (cam_hit[4] & cam_hit[5])) | (cam_hit[6] & cam_hit[7]))
    _stb_cam_mhit_283 = ((_stb_cam_mhit_282 | ((cam_hit[0] | cam_hit[1]) & (cam_hit[2] | cam_hit[3]))) | ((cam_hit[4] | cam_hit[5]) & (cam_hit[6] | cam_hit[7])))
    stb_cam_mhit <= (_stb_cam_mhit_283 | (reduce_or(cam_hit[3..0]) & reduce_or(cam_hit[7..4])))
    stb_cam_hit_ptr_0_0 <= (((cam_hit[1] | cam_hit[3]) | cam_hit[5]) | cam_hit[7])
    stb_cam_hit_ptr_1_1 <= (((cam_hit[2] | cam_hit[3]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr_2_2 <= (((cam_hit[4] | cam_hit[5]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr <= cat(stb_cam_hit_ptr_2_2, stb_cam_hit_ptr_1_1, stb_cam_hit_ptr_0_0)
  end
end

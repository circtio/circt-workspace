# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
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

# T1-common/srams/bw_r_scm.v:53 (fixed configuration)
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
  wire :stb_addr, width: 5
  wire :i, width: 32
  wire :j, width: 32
  wire :k, width: 32
  wire :l, width: 32
  wire :scan_ena
  wire :stb_camwr_data_d, width: 15
  wire :ldq_d
  wire :stb_cam_vld_d
  wire :scan_ena_d
  wire :rclk_n
  wire :stb_ramc_write_en
  wire :stb_ramc_d_write_en
  wire :stb_ramc_d_write_addr, width: 32
  wire :stb_ramc_d_write_data, width: 45
  wire :stb_ramc_d_write_en_2
  wire :stb_ramc_d_write_addr_2, width: 32
  wire :stb_ramc_d_write_data_2, width: 45
  wire :stb_ramc_d_write_en_3
  wire :stb_ramc_d_write_addr_3, width: 32
  wire :stb_ramc_d_write_data_3, width: 45
  wire :stb_ramc_d_write_en_4
  wire :stb_ramc_d_write_addr_4, width: 32
  wire :stb_ramc_d_write_data_4, width: 45
  wire :stb_ramc_d_write_en_5
  wire :stb_ramc_d_write_addr_5, width: 32
  wire :stb_ramc_d_write_data_5, width: 45
  wire :stb_ramc_d_write_en_6
  wire :stb_ramc_d_write_addr_6, width: 32
  wire :stb_ramc_d_write_data_6, width: 45
  wire :stb_ramc_d_write_en_7
  wire :stb_ramc_d_write_addr_7, width: 32
  wire :stb_ramc_d_write_data_7, width: 45
  wire :stb_ramc_d_write_en_8
  wire :stb_ramc_d_write_addr_8, width: 32
  wire :stb_ramc_d_write_data_8, width: 45
  wire :stb_ramc_d_write_en_9
  wire :stb_ramc_d_write_addr_9, width: 32
  wire :stb_ramc_d_write_data_9, width: 45
  wire :stb_ramc_d_write_en_10
  wire :stb_ramc_d_write_addr_10, width: 32
  wire :stb_ramc_d_write_data_10, width: 45
  wire :stb_ramc_d_write_en_11
  wire :stb_ramc_d_write_addr_11, width: 32
  wire :stb_ramc_d_write_data_11, width: 45
  wire :stb_ramc_d_write_en_12
  wire :stb_ramc_d_write_addr_12, width: 32
  wire :stb_ramc_d_write_data_12, width: 45
  wire :stb_ramc_d_write_en_13
  wire :stb_ramc_d_write_addr_13, width: 32
  wire :stb_ramc_d_write_data_13, width: 45
  wire :stb_ramc_d_write_en_14
  wire :stb_ramc_d_write_addr_14, width: 32
  wire :stb_ramc_d_write_data_14, width: 45
  wire :stb_ramc_d_write_en_15
  wire :stb_ramc_d_write_addr_15, width: 32
  wire :stb_ramc_d_write_data_15, width: 45
  wire :stb_ramc_d_write_en_16
  wire :stb_ramc_d_write_addr_16, width: 32
  wire :stb_ramc_d_write_data_16, width: 45
  wire :stb_ramc_d_write_en_17
  wire :stb_ramc_d_write_addr_17, width: 32
  wire :stb_ramc_d_write_data_17, width: 45
  wire :stb_ramc_d_write_en_18
  wire :stb_ramc_d_write_addr_18, width: 32
  wire :stb_ramc_d_write_data_18, width: 45
  wire :stb_ramc_d_write_en_19
  wire :stb_ramc_d_write_addr_19, width: 32
  wire :stb_ramc_d_write_data_19, width: 45
  wire :stb_ramc_d_write_en_20
  wire :stb_ramc_d_write_addr_20, width: 32
  wire :stb_ramc_d_write_data_20, width: 45
  wire :stb_ramc_d_write_en_21
  wire :stb_ramc_d_write_addr_21, width: 32
  wire :stb_ramc_d_write_data_21, width: 45
  wire :stb_ramc_d_write_en_22
  wire :stb_ramc_d_write_addr_22, width: 32
  wire :stb_ramc_d_write_data_22, width: 45
  wire :stb_ramc_d_write_en_23
  wire :stb_ramc_d_write_addr_23, width: 32
  wire :stb_ramc_d_write_data_23, width: 45
  wire :stb_ramc_d_write_en_24
  wire :stb_ramc_d_write_addr_24, width: 32
  wire :stb_ramc_d_write_data_24, width: 45
  wire :stb_ramc_d_write_en_25
  wire :stb_ramc_d_write_addr_25, width: 32
  wire :stb_ramc_d_write_data_25, width: 45
  wire :stb_ramc_d_write_en_26
  wire :stb_ramc_d_write_addr_26, width: 32
  wire :stb_ramc_d_write_data_26, width: 45
  wire :stb_ramc_d_write_en_27
  wire :stb_ramc_d_write_addr_27, width: 32
  wire :stb_ramc_d_write_data_27, width: 45
  wire :stb_ramc_d_write_en_28
  wire :stb_ramc_d_write_addr_28, width: 32
  wire :stb_ramc_d_write_data_28, width: 45
  wire :stb_ramc_d_write_en_29
  wire :stb_ramc_d_write_addr_29, width: 32
  wire :stb_ramc_d_write_data_29, width: 45
  wire :stb_ramc_d_write_en_30
  wire :stb_ramc_d_write_addr_30, width: 32
  wire :stb_ramc_d_write_data_30, width: 45
  wire :stb_ramc_d_write_en_31
  wire :stb_ramc_d_write_addr_31, width: 32
  wire :stb_ramc_d_write_data_31, width: 45
  wire :stb_ramc_d_write_en_32
  wire :stb_ramc_d_write_addr_32, width: 32
  wire :stb_ramc_d_write_data_32, width: 45
  wire :stb_cam_hit_ptr_0_0
  wire :stb_cam_hit_ptr_1_1
  wire :stb_cam_hit_ptr_2_2

  memory :stb_ramc, depth: 32, width: 45
  memory :stb_ramc_d, depth: 32, width: 45
  sync_write :stb_ramc, clock: :rclk_n, enable: :stb_ramc_write_en,
             addr: :stb_addr, data: :wdata_ramc
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en,
             addr: :stb_ramc_d_write_addr, data: :stb_ramc_d_write_data
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_2,
             addr: :stb_ramc_d_write_addr_2, data: :stb_ramc_d_write_data_2
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_3,
             addr: :stb_ramc_d_write_addr_3, data: :stb_ramc_d_write_data_3
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_4,
             addr: :stb_ramc_d_write_addr_4, data: :stb_ramc_d_write_data_4
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_5,
             addr: :stb_ramc_d_write_addr_5, data: :stb_ramc_d_write_data_5
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_6,
             addr: :stb_ramc_d_write_addr_6, data: :stb_ramc_d_write_data_6
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_7,
             addr: :stb_ramc_d_write_addr_7, data: :stb_ramc_d_write_data_7
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_8,
             addr: :stb_ramc_d_write_addr_8, data: :stb_ramc_d_write_data_8
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_9,
             addr: :stb_ramc_d_write_addr_9, data: :stb_ramc_d_write_data_9
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_10,
             addr: :stb_ramc_d_write_addr_10, data: :stb_ramc_d_write_data_10
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_11,
             addr: :stb_ramc_d_write_addr_11, data: :stb_ramc_d_write_data_11
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_12,
             addr: :stb_ramc_d_write_addr_12, data: :stb_ramc_d_write_data_12
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_13,
             addr: :stb_ramc_d_write_addr_13, data: :stb_ramc_d_write_data_13
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_14,
             addr: :stb_ramc_d_write_addr_14, data: :stb_ramc_d_write_data_14
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_15,
             addr: :stb_ramc_d_write_addr_15, data: :stb_ramc_d_write_data_15
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_16,
             addr: :stb_ramc_d_write_addr_16, data: :stb_ramc_d_write_data_16
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_17,
             addr: :stb_ramc_d_write_addr_17, data: :stb_ramc_d_write_data_17
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_18,
             addr: :stb_ramc_d_write_addr_18, data: :stb_ramc_d_write_data_18
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_19,
             addr: :stb_ramc_d_write_addr_19, data: :stb_ramc_d_write_data_19
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_20,
             addr: :stb_ramc_d_write_addr_20, data: :stb_ramc_d_write_data_20
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_21,
             addr: :stb_ramc_d_write_addr_21, data: :stb_ramc_d_write_data_21
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_22,
             addr: :stb_ramc_d_write_addr_22, data: :stb_ramc_d_write_data_22
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_23,
             addr: :stb_ramc_d_write_addr_23, data: :stb_ramc_d_write_data_23
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_24,
             addr: :stb_ramc_d_write_addr_24, data: :stb_ramc_d_write_data_24
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_25,
             addr: :stb_ramc_d_write_addr_25, data: :stb_ramc_d_write_data_25
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_26,
             addr: :stb_ramc_d_write_addr_26, data: :stb_ramc_d_write_data_26
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_27,
             addr: :stb_ramc_d_write_addr_27, data: :stb_ramc_d_write_data_27
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_28,
             addr: :stb_ramc_d_write_addr_28, data: :stb_ramc_d_write_data_28
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_29,
             addr: :stb_ramc_d_write_addr_29, data: :stb_ramc_d_write_data_29
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_30,
             addr: :stb_ramc_d_write_addr_30, data: :stb_ramc_d_write_data_30
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_31,
             addr: :stb_ramc_d_write_addr_31, data: :stb_ramc_d_write_data_31
  sync_write :stb_ramc_d, clock: :rclk, enable: :stb_ramc_d_write_en_32,
             addr: :stb_ramc_d_write_addr_32, data: :stb_ramc_d_write_data_32

  sequential clock: :rclk do
    alt_wr_data <= stb_alt_wr_data
    camwr_data <= stb_camwr_data
    wptr_vld <= stb_cam_wptr_vld
    rptr_vld_tmp <= stb_cam_rptr_vld
    cam_tid <= stb_cam_cm_tid
    alt_wsel <= stb_alt_wsel
    stb_addr <= cat(stb_cam_rw_tid, stb_cam_rw_ptr)
  end

  sequential clock: :rclk_n do
    _stb_rdata_ramc_1 = mux(((rptr_vld & wptr_vld) & (~rst_tri_en)), wdata_ramc, mem_read_expr(:stb_ramc, stb_addr, width: 45))
    _stb_rdata_ramc_2 = mux(wptr_vld, mux((~rst_tri_en), wdata_ramc, mem_read_expr(:stb_ramc, stb_addr, width: 45)), stb_rdata_ramc)
    stb_rdata_ramc <= mux((rptr_vld & (~scan_ena)), _stb_rdata_ramc_1, _stb_rdata_ramc_2)
  end

  sequential clock: :rclk do
    stb_camwr_data_d <= stb_camwr_data
    ldq_d <= ldq
    stb_cam_vld_d <= stb_cam_vld
    scan_ena_d <= scan_ena
  end

  behavior do
    scan_ena <= lit(0, width: 1)
    sqsh_msk <= stb_cam_sqsh_msk
    pipe_wr_data <= stb_cam_data
    ldq <= stb_quad_ld_cam
    rptr_vld <= (rptr_vld_tmp | rst_tri_en)
    wr_data <= mux(alt_wsel, alt_wr_data, pipe_wr_data)
    wdata_ramc <= cat(wr_data, camwr_data)
    rclk_n <= (~rclk)
    stb_ramc_write_en <= (wptr_vld & (~rst_tri_en))
    stb_ramc_d_write_en <= lit(1, width: 1)
    stb_ramc_d_write_addr <= lit(0, width: 32)
    stb_ramc_d_write_data <= mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)
    stb_ramc_d_write_en_2 <= lit(1, width: 1)
    stb_ramc_d_write_addr_2 <= lit(1, width: 32)
    stb_ramc_d_write_data_2 <= mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)
    stb_ramc_d_write_en_3 <= lit(1, width: 1)
    stb_ramc_d_write_addr_3 <= lit(2, width: 32)
    stb_ramc_d_write_data_3 <= mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)
    stb_ramc_d_write_en_4 <= lit(1, width: 1)
    stb_ramc_d_write_addr_4 <= lit(3, width: 32)
    stb_ramc_d_write_data_4 <= mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)
    stb_ramc_d_write_en_5 <= lit(1, width: 1)
    stb_ramc_d_write_addr_5 <= lit(4, width: 32)
    stb_ramc_d_write_data_5 <= mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)
    stb_ramc_d_write_en_6 <= lit(1, width: 1)
    stb_ramc_d_write_addr_6 <= lit(5, width: 32)
    stb_ramc_d_write_data_6 <= mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)
    stb_ramc_d_write_en_7 <= lit(1, width: 1)
    stb_ramc_d_write_addr_7 <= lit(6, width: 32)
    stb_ramc_d_write_data_7 <= mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)
    stb_ramc_d_write_en_8 <= lit(1, width: 1)
    stb_ramc_d_write_addr_8 <= lit(7, width: 32)
    stb_ramc_d_write_data_8 <= mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)
    stb_ramc_d_write_en_9 <= lit(1, width: 1)
    stb_ramc_d_write_addr_9 <= lit(8, width: 32)
    stb_ramc_d_write_data_9 <= mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)
    stb_ramc_d_write_en_10 <= lit(1, width: 1)
    stb_ramc_d_write_addr_10 <= lit(9, width: 32)
    stb_ramc_d_write_data_10 <= mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)
    stb_ramc_d_write_en_11 <= lit(1, width: 1)
    stb_ramc_d_write_addr_11 <= lit(10, width: 32)
    stb_ramc_d_write_data_11 <= mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)
    stb_ramc_d_write_en_12 <= lit(1, width: 1)
    stb_ramc_d_write_addr_12 <= lit(11, width: 32)
    stb_ramc_d_write_data_12 <= mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)
    stb_ramc_d_write_en_13 <= lit(1, width: 1)
    stb_ramc_d_write_addr_13 <= lit(12, width: 32)
    stb_ramc_d_write_data_13 <= mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)
    stb_ramc_d_write_en_14 <= lit(1, width: 1)
    stb_ramc_d_write_addr_14 <= lit(13, width: 32)
    stb_ramc_d_write_data_14 <= mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)
    stb_ramc_d_write_en_15 <= lit(1, width: 1)
    stb_ramc_d_write_addr_15 <= lit(14, width: 32)
    stb_ramc_d_write_data_15 <= mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)
    stb_ramc_d_write_en_16 <= lit(1, width: 1)
    stb_ramc_d_write_addr_16 <= lit(15, width: 32)
    stb_ramc_d_write_data_16 <= mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)
    stb_ramc_d_write_en_17 <= lit(1, width: 1)
    stb_ramc_d_write_addr_17 <= lit(16, width: 32)
    stb_ramc_d_write_data_17 <= mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)
    stb_ramc_d_write_en_18 <= lit(1, width: 1)
    stb_ramc_d_write_addr_18 <= lit(17, width: 32)
    stb_ramc_d_write_data_18 <= mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)
    stb_ramc_d_write_en_19 <= lit(1, width: 1)
    stb_ramc_d_write_addr_19 <= lit(18, width: 32)
    stb_ramc_d_write_data_19 <= mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)
    stb_ramc_d_write_en_20 <= lit(1, width: 1)
    stb_ramc_d_write_addr_20 <= lit(19, width: 32)
    stb_ramc_d_write_data_20 <= mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)
    stb_ramc_d_write_en_21 <= lit(1, width: 1)
    stb_ramc_d_write_addr_21 <= lit(20, width: 32)
    stb_ramc_d_write_data_21 <= mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)
    stb_ramc_d_write_en_22 <= lit(1, width: 1)
    stb_ramc_d_write_addr_22 <= lit(21, width: 32)
    stb_ramc_d_write_data_22 <= mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)
    stb_ramc_d_write_en_23 <= lit(1, width: 1)
    stb_ramc_d_write_addr_23 <= lit(22, width: 32)
    stb_ramc_d_write_data_23 <= mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)
    stb_ramc_d_write_en_24 <= lit(1, width: 1)
    stb_ramc_d_write_addr_24 <= lit(23, width: 32)
    stb_ramc_d_write_data_24 <= mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)
    stb_ramc_d_write_en_25 <= lit(1, width: 1)
    stb_ramc_d_write_addr_25 <= lit(24, width: 32)
    stb_ramc_d_write_data_25 <= mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)
    stb_ramc_d_write_en_26 <= lit(1, width: 1)
    stb_ramc_d_write_addr_26 <= lit(25, width: 32)
    stb_ramc_d_write_data_26 <= mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)
    stb_ramc_d_write_en_27 <= lit(1, width: 1)
    stb_ramc_d_write_addr_27 <= lit(26, width: 32)
    stb_ramc_d_write_data_27 <= mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)
    stb_ramc_d_write_en_28 <= lit(1, width: 1)
    stb_ramc_d_write_addr_28 <= lit(27, width: 32)
    stb_ramc_d_write_data_28 <= mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)
    stb_ramc_d_write_en_29 <= lit(1, width: 1)
    stb_ramc_d_write_addr_29 <= lit(28, width: 32)
    stb_ramc_d_write_data_29 <= mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)
    stb_ramc_d_write_en_30 <= lit(1, width: 1)
    stb_ramc_d_write_addr_30 <= lit(29, width: 32)
    stb_ramc_d_write_data_30 <= mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)
    stb_ramc_d_write_en_31 <= lit(1, width: 1)
    stb_ramc_d_write_addr_31 <= lit(30, width: 32)
    stb_ramc_d_write_data_31 <= mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)
    stb_ramc_d_write_en_32 <= lit(1, width: 1)
    stb_ramc_d_write_addr_32 <= lit(31, width: 32)
    stb_ramc_d_write_data_32 <= mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)
    cam_data <= cat(stb_cam_data, stb_camwr_data_d)
    ramc_entry <= mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)
    cam_tag <= mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[44..8]
    cam_bmask <= mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[7..0]
    _ptag_hit_3 = (((mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_4 = ((mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_3)
    _ptag_hit_5 = (((mem_read_expr(:stb_ramc_d, lit(0, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_6 = ((mem_read_expr(:stb_ramc_d, lit(0, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_5)
    _ptag_hit_7 = (((mem_read_expr(:stb_ramc_d, lit(1, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_8 = ((mem_read_expr(:stb_ramc_d, lit(1, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_7)
    _ptag_hit_9 = cat(
      cat(lit(0, width: 31), ((_ptag_hit_6 & stb_cam_vld_d) & (~scan_ena_d)))[31..2],
      ((_ptag_hit_8 & stb_cam_vld_d) & (~scan_ena_d)),
      cat(lit(0, width: 31), ((_ptag_hit_6 & stb_cam_vld_d) & (~scan_ena_d)))[0]
    )
    _ptag_hit_10 = (((mem_read_expr(:stb_ramc_d, lit(2, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_11 = ((mem_read_expr(:stb_ramc_d, lit(2, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_10)
    _ptag_hit_12 = cat(_ptag_hit_9[31..3], ((_ptag_hit_11 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_9[1..0])[31..4]
    _ptag_hit_13 = (((mem_read_expr(:stb_ramc_d, lit(3, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_14 = ((mem_read_expr(:stb_ramc_d, lit(3, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_13)
    _ptag_hit_15 = cat(_ptag_hit_9[31..3], ((_ptag_hit_11 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_9[1..0])[2..0]
    _ptag_hit_16 = (((mem_read_expr(:stb_ramc_d, lit(4, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_17 = ((mem_read_expr(:stb_ramc_d, lit(4, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_16)
    _ptag_hit_18 = cat(
      cat(_ptag_hit_12, ((_ptag_hit_14 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_15)[31..5],
      ((_ptag_hit_17 & stb_cam_vld_d) & (~scan_ena_d)),
      cat(_ptag_hit_12, ((_ptag_hit_14 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_15)[3..0]
    )
    _ptag_hit_19 = (((mem_read_expr(:stb_ramc_d, lit(5, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_20 = ((mem_read_expr(:stb_ramc_d, lit(5, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_19)
    _ptag_hit_21 = cat(_ptag_hit_18[31..6], ((_ptag_hit_20 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_18[4..0])[31..7]
    _ptag_hit_22 = (((mem_read_expr(:stb_ramc_d, lit(6, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_23 = ((mem_read_expr(:stb_ramc_d, lit(6, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_22)
    _ptag_hit_24 = cat(_ptag_hit_18[31..6], ((_ptag_hit_20 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_18[4..0])[5..0]
    _ptag_hit_25 = (((mem_read_expr(:stb_ramc_d, lit(7, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_26 = ((mem_read_expr(:stb_ramc_d, lit(7, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_25)
    _ptag_hit_27 = cat(
      cat(_ptag_hit_21, ((_ptag_hit_23 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_24)[31..8],
      ((_ptag_hit_26 & stb_cam_vld_d) & (~scan_ena_d)),
      cat(_ptag_hit_21, ((_ptag_hit_23 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_24)[6..0]
    )
    _ptag_hit_28 = (((mem_read_expr(:stb_ramc_d, lit(8, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_29 = ((mem_read_expr(:stb_ramc_d, lit(8, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_28)
    _ptag_hit_30 = cat(_ptag_hit_27[31..9], ((_ptag_hit_29 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_27[7..0])[31..10]
    _ptag_hit_31 = (((mem_read_expr(:stb_ramc_d, lit(9, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_32 = ((mem_read_expr(:stb_ramc_d, lit(9, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_31)
    _ptag_hit_33 = cat(_ptag_hit_27[31..9], ((_ptag_hit_29 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_27[7..0])[8..0]
    _ptag_hit_34 = (((mem_read_expr(:stb_ramc_d, lit(10, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_35 = ((mem_read_expr(:stb_ramc_d, lit(10, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_34)
    _ptag_hit_36 = cat(
      cat(_ptag_hit_30, ((_ptag_hit_32 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_33)[31..11],
      ((_ptag_hit_35 & stb_cam_vld_d) & (~scan_ena_d)),
      cat(_ptag_hit_30, ((_ptag_hit_32 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_33)[9..0]
    )
    _ptag_hit_37 = (((mem_read_expr(:stb_ramc_d, lit(11, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_38 = ((mem_read_expr(:stb_ramc_d, lit(11, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_37)
    _ptag_hit_39 = cat(
      _ptag_hit_36[31..12], ((_ptag_hit_38 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_36[10..0]
    )
    _ptag_hit_40 = (((mem_read_expr(:stb_ramc_d, lit(12, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_41 = ((mem_read_expr(:stb_ramc_d, lit(12, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_40)
    _ptag_hit_42 = cat(
      _ptag_hit_39[31..13], ((_ptag_hit_41 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_39[11..0]
    )
    _ptag_hit_43 = (((mem_read_expr(:stb_ramc_d, lit(13, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_44 = ((mem_read_expr(:stb_ramc_d, lit(13, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_43)
    _ptag_hit_45 = cat(
      _ptag_hit_42[31..14], ((_ptag_hit_44 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_42[12..0]
    )
    _ptag_hit_46 = (((mem_read_expr(:stb_ramc_d, lit(14, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_47 = ((mem_read_expr(:stb_ramc_d, lit(14, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_46)
    _ptag_hit_48 = cat(
      _ptag_hit_45[31..15], ((_ptag_hit_47 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_45[13..0]
    )
    _ptag_hit_49 = (((mem_read_expr(:stb_ramc_d, lit(15, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_50 = ((mem_read_expr(:stb_ramc_d, lit(15, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_49)
    _ptag_hit_51 = cat(
      _ptag_hit_48[31..16], ((_ptag_hit_50 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_48[14..0]
    )
    _ptag_hit_52 = (((mem_read_expr(:stb_ramc_d, lit(16, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_53 = ((mem_read_expr(:stb_ramc_d, lit(16, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_52)
    _ptag_hit_54 = cat(
      _ptag_hit_51[31..17], ((_ptag_hit_53 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_51[15..0]
    )
    _ptag_hit_55 = (((mem_read_expr(:stb_ramc_d, lit(17, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_56 = ((mem_read_expr(:stb_ramc_d, lit(17, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_55)
    _ptag_hit_57 = cat(
      _ptag_hit_54[31..18], ((_ptag_hit_56 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_54[16..0]
    )
    _ptag_hit_58 = (((mem_read_expr(:stb_ramc_d, lit(18, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_59 = ((mem_read_expr(:stb_ramc_d, lit(18, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_58)
    _ptag_hit_60 = cat(
      _ptag_hit_57[31..19], ((_ptag_hit_59 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_57[17..0]
    )
    _ptag_hit_61 = (((mem_read_expr(:stb_ramc_d, lit(19, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_62 = ((mem_read_expr(:stb_ramc_d, lit(19, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_61)
    _ptag_hit_63 = cat(
      _ptag_hit_60[31..20], ((_ptag_hit_62 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_60[18..0]
    )
    _ptag_hit_64 = (((mem_read_expr(:stb_ramc_d, lit(20, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_65 = ((mem_read_expr(:stb_ramc_d, lit(20, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_64)
    _ptag_hit_66 = cat(
      _ptag_hit_63[31..21], ((_ptag_hit_65 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_63[19..0]
    )
    _ptag_hit_67 = (((mem_read_expr(:stb_ramc_d, lit(21, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_68 = ((mem_read_expr(:stb_ramc_d, lit(21, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_67)
    _ptag_hit_69 = cat(
      _ptag_hit_66[31..22], ((_ptag_hit_68 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_66[20..0]
    )
    _ptag_hit_70 = (((mem_read_expr(:stb_ramc_d, lit(22, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_71 = ((mem_read_expr(:stb_ramc_d, lit(22, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_70)
    _ptag_hit_72 = cat(
      _ptag_hit_69[31..23], ((_ptag_hit_71 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_69[21..0]
    )
    _ptag_hit_73 = (((mem_read_expr(:stb_ramc_d, lit(23, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_74 = ((mem_read_expr(:stb_ramc_d, lit(23, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_73)
    _ptag_hit_75 = cat(
      _ptag_hit_72[31..24], ((_ptag_hit_74 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_72[22..0]
    )
    _ptag_hit_76 = (((mem_read_expr(:stb_ramc_d, lit(24, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_77 = ((mem_read_expr(:stb_ramc_d, lit(24, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_76)
    _ptag_hit_78 = cat(
      _ptag_hit_75[31..25], ((_ptag_hit_77 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_75[23..0]
    )
    _ptag_hit_79 = (((mem_read_expr(:stb_ramc_d, lit(25, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_80 = ((mem_read_expr(:stb_ramc_d, lit(25, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_79)
    _ptag_hit_81 = cat(
      _ptag_hit_78[31..26], ((_ptag_hit_80 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_78[24..0]
    )
    _ptag_hit_82 = (((mem_read_expr(:stb_ramc_d, lit(26, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_83 = ((mem_read_expr(:stb_ramc_d, lit(26, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_82)
    _ptag_hit_84 = cat(
      _ptag_hit_81[31..27], ((_ptag_hit_83 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_81[25..0]
    )
    _ptag_hit_85 = (((mem_read_expr(:stb_ramc_d, lit(27, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_86 = ((mem_read_expr(:stb_ramc_d, lit(27, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_85)
    _ptag_hit_87 = cat(
      _ptag_hit_84[31..28], ((_ptag_hit_86 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_84[26..0]
    )
    _ptag_hit_88 = (((mem_read_expr(:stb_ramc_d, lit(28, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_89 = ((mem_read_expr(:stb_ramc_d, lit(28, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_88)
    _ptag_hit_90 = cat(
      _ptag_hit_87[31..29], ((_ptag_hit_89 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_87[27..0]
    )
    _ptag_hit_91 = (((mem_read_expr(:stb_ramc_d, lit(29, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_92 = ((mem_read_expr(:stb_ramc_d, lit(29, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_91)
    _ptag_hit_93 = cat(
      _ptag_hit_90[31..30], ((_ptag_hit_92 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_90[28..0]
    )
    _ptag_hit_94 = (((mem_read_expr(:stb_ramc_d, lit(30, width: 32), width: 45)[8] == cam_data[8]) & (~ldq_d)) | ldq_d)
    _ptag_hit_95 = ((mem_read_expr(:stb_ramc_d, lit(30, width: 32), width: 45)[44..9] == cam_data[44..9]) & _ptag_hit_94)
    _ptag_hit_96 = cat(_ptag_hit_93[31], ((_ptag_hit_95 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_93[29..0])[30..0]
    ptag_hit <= cat(((_ptag_hit_4 & stb_cam_vld_d) & (~scan_ena_d)), _ptag_hit_96)
    _byte_match_97 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_98 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(0, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_99 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(1, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_100 = cat(
      cat(lit(0, width: 31), (_byte_match_98 & (~scan_ena_d)))[31..2],
      (_byte_match_99 & (~scan_ena_d)), cat(lit(0, width: 31), (_byte_match_98 & (~scan_ena_d)))[0]
    )
    _byte_match_101 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(2, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_102 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(3, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_103 = cat(
      cat(_byte_match_100[31..3], (_byte_match_101 & (~scan_ena_d)), _byte_match_100[1..0])[31..4],
      (_byte_match_102 & (~scan_ena_d)),
      cat(_byte_match_100[31..3], (_byte_match_101 & (~scan_ena_d)), _byte_match_100[1..0])[2..0]
    )
    _byte_match_104 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(4, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_105 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(5, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_106 = cat(
      cat(_byte_match_103[31..5], (_byte_match_104 & (~scan_ena_d)), _byte_match_103[3..0])[31..6],
      (_byte_match_105 & (~scan_ena_d)),
      cat(_byte_match_103[31..5], (_byte_match_104 & (~scan_ena_d)), _byte_match_103[3..0])[4..0]
    )
    _byte_match_107 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(6, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_108 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(7, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_109 = cat(
      cat(_byte_match_106[31..7], (_byte_match_107 & (~scan_ena_d)), _byte_match_106[5..0])[31..8],
      (_byte_match_108 & (~scan_ena_d)),
      cat(_byte_match_106[31..7], (_byte_match_107 & (~scan_ena_d)), _byte_match_106[5..0])[6..0]
    )
    _byte_match_110 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(8, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_111 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(9, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_112 = cat(
      cat(_byte_match_109[31..9], (_byte_match_110 & (~scan_ena_d)), _byte_match_109[7..0])[31..10],
      (_byte_match_111 & (~scan_ena_d)),
      cat(_byte_match_109[31..9], (_byte_match_110 & (~scan_ena_d)), _byte_match_109[7..0])[8..0]
    )
    _byte_match_113 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(10, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_114 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(11, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_115 = cat(
      cat(_byte_match_112[31..11], (_byte_match_113 & (~scan_ena_d)), _byte_match_112[9..0])[31..12],
      (_byte_match_114 & (~scan_ena_d)),
      cat(_byte_match_112[31..11], (_byte_match_113 & (~scan_ena_d)), _byte_match_112[9..0])[10..0]
    )
    _byte_match_116 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(12, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_117 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(13, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_118 = cat(
      cat(_byte_match_115[31..13], (_byte_match_116 & (~scan_ena_d)), _byte_match_115[11..0])[31..14],
      (_byte_match_117 & (~scan_ena_d)),
      cat(_byte_match_115[31..13], (_byte_match_116 & (~scan_ena_d)), _byte_match_115[11..0])[12..0]
    )
    _byte_match_119 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(14, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_120 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(15, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_121 = cat(
      cat(_byte_match_118[31..15], (_byte_match_119 & (~scan_ena_d)), _byte_match_118[13..0])[31..16],
      (_byte_match_120 & (~scan_ena_d)),
      cat(_byte_match_118[31..15], (_byte_match_119 & (~scan_ena_d)), _byte_match_118[13..0])[14..0]
    )
    _byte_match_122 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(16, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_123 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(17, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_124 = cat(
      cat(_byte_match_121[31..17], (_byte_match_122 & (~scan_ena_d)), _byte_match_121[15..0])[31..18],
      (_byte_match_123 & (~scan_ena_d)),
      cat(_byte_match_121[31..17], (_byte_match_122 & (~scan_ena_d)), _byte_match_121[15..0])[16..0]
    )
    _byte_match_125 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(18, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_126 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(19, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_127 = cat(
      cat(_byte_match_124[31..19], (_byte_match_125 & (~scan_ena_d)), _byte_match_124[17..0])[31..20],
      (_byte_match_126 & (~scan_ena_d)),
      cat(_byte_match_124[31..19], (_byte_match_125 & (~scan_ena_d)), _byte_match_124[17..0])[18..0]
    )
    _byte_match_128 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(20, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_129 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(21, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_130 = cat(
      cat(_byte_match_127[31..21], (_byte_match_128 & (~scan_ena_d)), _byte_match_127[19..0])[31..22],
      (_byte_match_129 & (~scan_ena_d)),
      cat(_byte_match_127[31..21], (_byte_match_128 & (~scan_ena_d)), _byte_match_127[19..0])[20..0]
    )
    _byte_match_131 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(22, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_132 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(23, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_133 = cat(
      cat(_byte_match_130[31..23], (_byte_match_131 & (~scan_ena_d)), _byte_match_130[21..0])[31..24],
      (_byte_match_132 & (~scan_ena_d)),
      cat(_byte_match_130[31..23], (_byte_match_131 & (~scan_ena_d)), _byte_match_130[21..0])[22..0]
    )
    _byte_match_134 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(24, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_135 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(25, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_136 = cat(
      cat(_byte_match_133[31..25], (_byte_match_134 & (~scan_ena_d)), _byte_match_133[23..0])[31..26],
      (_byte_match_135 & (~scan_ena_d)),
      cat(_byte_match_133[31..25], (_byte_match_134 & (~scan_ena_d)), _byte_match_133[23..0])[24..0]
    )
    _byte_match_137 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(26, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_138 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(27, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_139 = cat(
      cat(_byte_match_136[31..27], (_byte_match_137 & (~scan_ena_d)), _byte_match_136[25..0])[31..28],
      (_byte_match_138 & (~scan_ena_d)),
      cat(_byte_match_136[31..27], (_byte_match_137 & (~scan_ena_d)), _byte_match_136[25..0])[26..0]
    )
    _byte_match_140 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(28, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_141 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(29, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    _byte_match_142 = cat(
      cat(_byte_match_139[31..29], (_byte_match_140 & (~scan_ena_d)), _byte_match_139[27..0])[31..30],
      (_byte_match_141 & (~scan_ena_d)),
      cat(_byte_match_139[31..29], (_byte_match_140 & (~scan_ena_d)), _byte_match_139[27..0])[28..0]
    )
    _byte_match_143 = (reduce_or((mem_read_expr(:stb_ramc_d, lit(30, width: 32), width: 45)[7..0] & cam_data[7..0])) & stb_cam_vld_d)
    byte_match <= cat(
      (_byte_match_97 & (~scan_ena_d)),
      cat(_byte_match_142[31], (_byte_match_143 & (~scan_ena_d)), _byte_match_142[29..0])[30..0]
    )
    _byte_overlap_144 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(31, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_145 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(0, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_146 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(1, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_147 = cat(
      cat(lit(0, width: 31), (_byte_overlap_145 & (~scan_ena_d)))[31..2],
      (_byte_overlap_146 & (~scan_ena_d)),
      cat(lit(0, width: 31), (_byte_overlap_145 & (~scan_ena_d)))[0]
    )
    _byte_overlap_148 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(2, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_149 = cat(_byte_overlap_147[31..3], (_byte_overlap_148 & (~scan_ena_d)), _byte_overlap_147[1..0])[31..4]
    _byte_overlap_150 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(3, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_151 = cat(_byte_overlap_147[31..3], (_byte_overlap_148 & (~scan_ena_d)), _byte_overlap_147[1..0])[2..0]
    _byte_overlap_152 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(4, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_153 = cat(
      cat(_byte_overlap_149, (_byte_overlap_150 & (~scan_ena_d)), _byte_overlap_151)[31..5],
      (_byte_overlap_152 & (~scan_ena_d)),
      cat(_byte_overlap_149, (_byte_overlap_150 & (~scan_ena_d)), _byte_overlap_151)[3..0]
    )
    _byte_overlap_154 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(5, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_155 = cat(_byte_overlap_153[31..6], (_byte_overlap_154 & (~scan_ena_d)), _byte_overlap_153[4..0])[31..7]
    _byte_overlap_156 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(6, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_157 = cat(_byte_overlap_153[31..6], (_byte_overlap_154 & (~scan_ena_d)), _byte_overlap_153[4..0])[5..0]
    _byte_overlap_158 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(7, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_159 = cat(
      cat(_byte_overlap_155, (_byte_overlap_156 & (~scan_ena_d)), _byte_overlap_157)[31..8],
      (_byte_overlap_158 & (~scan_ena_d)),
      cat(_byte_overlap_155, (_byte_overlap_156 & (~scan_ena_d)), _byte_overlap_157)[6..0]
    )
    _byte_overlap_160 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(8, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_161 = cat(_byte_overlap_159[31..9], (_byte_overlap_160 & (~scan_ena_d)), _byte_overlap_159[7..0])[31..10]
    _byte_overlap_162 = (reduce_or(((~mem_read_expr(:stb_ramc_d, lit(9, width: 32), width: 45)[7..0]) & cam_data[7..0])) & stb_cam_vld_d)
    _byte_overlap_163 = cat(_byte_overlap_159[31..9], (_byte_overlap_160 & (~scan_ena_d)), _byte_overlap_159[7..0])[8..0]
    _byte_overlap_164 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(10, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_165 = cat(
      cat(_byte_overlap_161, (_byte_overlap_162 & (~scan_ena_d)), _byte_overlap_163)[31..11],
      ((_byte_overlap_164 & stb_cam_vld_d) & (~scan_ena_d)),
      cat(_byte_overlap_161, (_byte_overlap_162 & (~scan_ena_d)), _byte_overlap_163)[9..0]
    )
    _byte_overlap_166 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(11, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_167 = cat(
      _byte_overlap_165[31..12], ((_byte_overlap_166 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_165[10..0]
    )
    _byte_overlap_168 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(12, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_169 = cat(
      _byte_overlap_167[31..13], ((_byte_overlap_168 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_167[11..0]
    )
    _byte_overlap_170 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(13, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_171 = cat(
      _byte_overlap_169[31..14], ((_byte_overlap_170 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_169[12..0]
    )
    _byte_overlap_172 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(14, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_173 = cat(
      _byte_overlap_171[31..15], ((_byte_overlap_172 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_171[13..0]
    )
    _byte_overlap_174 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(15, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_175 = cat(
      _byte_overlap_173[31..16], ((_byte_overlap_174 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_173[14..0]
    )
    _byte_overlap_176 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(16, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_177 = cat(
      _byte_overlap_175[31..17], ((_byte_overlap_176 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_175[15..0]
    )
    _byte_overlap_178 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(17, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_179 = cat(
      _byte_overlap_177[31..18], ((_byte_overlap_178 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_177[16..0]
    )
    _byte_overlap_180 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(18, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_181 = cat(
      _byte_overlap_179[31..19], ((_byte_overlap_180 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_179[17..0]
    )
    _byte_overlap_182 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(19, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_183 = cat(
      _byte_overlap_181[31..20], ((_byte_overlap_182 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_181[18..0]
    )
    _byte_overlap_184 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(20, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_185 = cat(
      _byte_overlap_183[31..21], ((_byte_overlap_184 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_183[19..0]
    )
    _byte_overlap_186 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(21, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_187 = cat(
      _byte_overlap_185[31..22], ((_byte_overlap_186 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_185[20..0]
    )
    _byte_overlap_188 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(22, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_189 = cat(
      _byte_overlap_187[31..23], ((_byte_overlap_188 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_187[21..0]
    )
    _byte_overlap_190 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(23, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_191 = cat(
      _byte_overlap_189[31..24], ((_byte_overlap_190 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_189[22..0]
    )
    _byte_overlap_192 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(24, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_193 = cat(
      _byte_overlap_191[31..25], ((_byte_overlap_192 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_191[23..0]
    )
    _byte_overlap_194 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(25, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_195 = cat(
      _byte_overlap_193[31..26], ((_byte_overlap_194 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_193[24..0]
    )
    _byte_overlap_196 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(26, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_197 = cat(
      _byte_overlap_195[31..27], ((_byte_overlap_196 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_195[25..0]
    )
    _byte_overlap_198 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(27, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_199 = cat(
      _byte_overlap_197[31..28], ((_byte_overlap_198 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_197[26..0]
    )
    _byte_overlap_200 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(28, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_201 = cat(
      _byte_overlap_199[31..29], ((_byte_overlap_200 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_199[27..0]
    )
    _byte_overlap_202 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(29, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_203 = cat(
      _byte_overlap_201[31..30], ((_byte_overlap_202 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_201[28..0]
    )
    _byte_overlap_204 = reduce_or(((~mem_read_expr(:stb_ramc_d, lit(30, width: 32), width: 45)[7..0]) & cam_data[7..0]))
    _byte_overlap_205 = cat(
      _byte_overlap_203[31], ((_byte_overlap_204 & stb_cam_vld_d) & (~scan_ena_d)),
      _byte_overlap_203[29..0]
    )
    byte_overlap <= cat(((_byte_overlap_144 & stb_cam_vld_d) & (~scan_ena_d)), _byte_overlap_205[30..0])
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
    _stb_cam_mhit_206 = ((((cam_hit[0] & cam_hit[1]) | (cam_hit[2] & cam_hit[3])) | (cam_hit[4] & cam_hit[5])) | (cam_hit[6] & cam_hit[7]))
    _stb_cam_mhit_207 = ((_stb_cam_mhit_206 | ((cam_hit[0] | cam_hit[1]) & (cam_hit[2] | cam_hit[3]))) | ((cam_hit[4] | cam_hit[5]) & (cam_hit[6] | cam_hit[7])))
    stb_cam_mhit <= (_stb_cam_mhit_207 | (reduce_or(cam_hit[3..0]) & reduce_or(cam_hit[7..4])))
    stb_cam_hit_ptr_0_0 <= (((cam_hit[1] | cam_hit[3]) | cam_hit[5]) | cam_hit[7])
    stb_cam_hit_ptr_1_1 <= (((cam_hit[2] | cam_hit[3]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr_2_2 <= (((cam_hit[4] | cam_hit[5]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr <= cat(stb_cam_hit_ptr_2_2, stb_cam_hit_ptr_1_1, stb_cam_hit_ptr_0_0)
  end
end

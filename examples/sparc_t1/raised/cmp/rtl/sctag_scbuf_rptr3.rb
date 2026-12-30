# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_scbuf_rptr3.v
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

# design/sys/iop/cmp/rtl/sctag_scbuf_rptr3.v:21 (fixed configuration)
class SctagScbufRptr3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_scbuf_rptr3"
  end

  output :sctag_scbuf_fbrd_en_c3_buf
  output :sctag_scbuf_fbrd_wl_c3_buf, width: 3
  output :sctag_scbuf_fbwr_wen_r2_buf, width: 16
  output :sctag_scbuf_fbwr_wl_r2_buf, width: 3
  output :sctag_scbuf_fbd_stdatasel_c3_buf
  output :sctag_scbuf_stdecc_c3_buf, width: 78
  output :sctag_scbuf_ev_dword_r0_buf, width: 3
  output :sctag_scbuf_evict_en_r0_buf
  output :sctag_scbuf_wbwr_wen_c6_buf, width: 4
  output :sctag_scbuf_wbwr_wl_c6_buf, width: 3
  output :sctag_scbuf_wbrd_en_r0_buf
  output :sctag_scbuf_wbrd_wl_r0_buf, width: 3
  output :sctag_scbuf_rdma_wren_s2_buf, width: 16
  output :sctag_scbuf_rdma_wrwl_s2_buf, width: 2
  output :sctag_scbuf_rdma_rden_r0_buf
  output :sctag_scbuf_rdma_rdwl_r0_buf, width: 2
  output :sctag_scbuf_ctag_en_c7_buf
  output :sctag_scbuf_ctag_c7_buf, width: 15
  output :sctag_scbuf_req_en_c7_buf
  output :sctag_scbuf_word_c7_buf, width: 4
  output :sctag_scbuf_word_vld_c7_buf
  output :scbuf_sctag_ev_uerr_r5_buf
  output :scbuf_sctag_ev_cerr_r5_buf
  output :scbuf_sctag_rdma_uerr_c10_buf
  output :scbuf_sctag_rdma_cerr_c10_buf
  input :sctag_scbuf_fbrd_en_c3
  input :sctag_scbuf_fbrd_wl_c3, width: 3
  input :sctag_scbuf_fbwr_wen_r2, width: 16
  input :sctag_scbuf_fbwr_wl_r2, width: 3
  input :sctag_scbuf_fbd_stdatasel_c3
  input :sctag_scbuf_stdecc_c3, width: 78
  input :sctag_scbuf_ev_dword_r0, width: 3
  input :sctag_scbuf_evict_en_r0
  input :sctag_scbuf_wbwr_wen_c6, width: 4
  input :sctag_scbuf_wbwr_wl_c6, width: 3
  input :sctag_scbuf_wbrd_en_r0
  input :sctag_scbuf_wbrd_wl_r0, width: 3
  input :sctag_scbuf_rdma_wren_s2, width: 16
  input :sctag_scbuf_rdma_wrwl_s2, width: 2
  input :sctag_scbuf_rdma_rden_r0
  input :sctag_scbuf_rdma_rdwl_r0, width: 2
  input :sctag_scbuf_ctag_en_c7
  input :sctag_scbuf_ctag_c7, width: 15
  input :sctag_scbuf_req_en_c7
  input :sctag_scbuf_word_c7, width: 4
  input :sctag_scbuf_word_vld_c7
  input :scbuf_sctag_ev_uerr_r5
  input :scbuf_sctag_ev_cerr_r5
  input :scbuf_sctag_rdma_uerr_c10
  input :scbuf_sctag_rdma_cerr_c10

  behavior do
    sctag_scbuf_fbrd_en_c3_buf <= sctag_scbuf_fbrd_en_c3
    sctag_scbuf_fbrd_wl_c3_buf <= sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_fbwr_wen_r2_buf <= sctag_scbuf_fbwr_wen_r2
    sctag_scbuf_fbwr_wl_r2_buf <= sctag_scbuf_fbwr_wl_r2
    sctag_scbuf_fbd_stdatasel_c3_buf <= sctag_scbuf_fbd_stdatasel_c3
    sctag_scbuf_stdecc_c3_buf <= sctag_scbuf_stdecc_c3
    sctag_scbuf_ev_dword_r0_buf <= sctag_scbuf_ev_dword_r0
    sctag_scbuf_evict_en_r0_buf <= sctag_scbuf_evict_en_r0
    sctag_scbuf_wbwr_wen_c6_buf <= sctag_scbuf_wbwr_wen_c6
    sctag_scbuf_wbwr_wl_c6_buf <= sctag_scbuf_wbwr_wl_c6
    sctag_scbuf_wbrd_en_r0_buf <= sctag_scbuf_wbrd_en_r0
    sctag_scbuf_wbrd_wl_r0_buf <= sctag_scbuf_wbrd_wl_r0
    sctag_scbuf_rdma_wren_s2_buf <= sctag_scbuf_rdma_wren_s2
    sctag_scbuf_rdma_wrwl_s2_buf <= sctag_scbuf_rdma_wrwl_s2
    sctag_scbuf_rdma_rden_r0_buf <= sctag_scbuf_rdma_rden_r0
    sctag_scbuf_rdma_rdwl_r0_buf <= sctag_scbuf_rdma_rdwl_r0
    sctag_scbuf_ctag_en_c7_buf <= sctag_scbuf_ctag_en_c7
    sctag_scbuf_ctag_c7_buf <= sctag_scbuf_ctag_c7
    sctag_scbuf_req_en_c7_buf <= sctag_scbuf_req_en_c7
    sctag_scbuf_word_c7_buf <= sctag_scbuf_word_c7
    sctag_scbuf_word_vld_c7_buf <= sctag_scbuf_word_vld_c7
    scbuf_sctag_ev_uerr_r5_buf <= scbuf_sctag_ev_uerr_r5
    scbuf_sctag_ev_cerr_r5_buf <= scbuf_sctag_ev_cerr_r5
    scbuf_sctag_rdma_uerr_c10_buf <= scbuf_sctag_rdma_uerr_c10
    scbuf_sctag_rdma_cerr_c10_buf <= scbuf_sctag_rdma_cerr_c10
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_sc_1_rep2.v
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

# design/sys/iop/cmp/rtl/dram_sc_1_rep2.v:21 (fixed configuration)
class DramSc1Rep2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_sc_1_rep2"
  end

  output :dram_scbuf_data_r2_buf, width: 128
  output :dram_scbuf_ecc_r2_buf, width: 28
  output :scbuf_dram_wr_data_r5_buf, width: 64
  output :scbuf_dram_data_vld_r5_buf
  output :scbuf_dram_data_mecc_r5_buf
  output :sctag_dram_rd_req_buf
  output :sctag_dram_rd_dummy_req_buf
  output :sctag_dram_rd_req_id_buf, width: 3
  output :sctag_dram_addr_buf, width: 35
  output :sctag_dram_wr_req_buf
  output :dram_sctag_rd_ack_buf
  output :dram_sctag_wr_ack_buf
  output :dram_sctag_chunk_id_r0_buf, width: 2
  output :dram_sctag_data_vld_r0_buf
  output :dram_sctag_rd_req_id_r0_buf, width: 3
  output :dram_sctag_secc_err_r2_buf
  output :dram_sctag_mecc_err_r2_buf
  output :dram_sctag_scb_mecc_err_buf
  output :dram_sctag_scb_secc_err_buf
  input :dram_scbuf_data_r2, width: 128
  input :dram_scbuf_ecc_r2, width: 28
  input :scbuf_dram_wr_data_r5, width: 64
  input :scbuf_dram_data_vld_r5
  input :scbuf_dram_data_mecc_r5
  input :sctag_dram_rd_req
  input :sctag_dram_rd_dummy_req
  input :sctag_dram_rd_req_id, width: 3
  input :sctag_dram_addr, width: 35
  input :sctag_dram_wr_req
  input :dram_sctag_rd_ack
  input :dram_sctag_wr_ack
  input :dram_sctag_chunk_id_r0, width: 2
  input :dram_sctag_data_vld_r0
  input :dram_sctag_rd_req_id_r0, width: 3
  input :dram_sctag_secc_err_r2
  input :dram_sctag_mecc_err_r2
  input :dram_sctag_scb_mecc_err
  input :dram_sctag_scb_secc_err

  behavior do
    dram_scbuf_data_r2_buf <= dram_scbuf_data_r2
    dram_scbuf_ecc_r2_buf <= dram_scbuf_ecc_r2
    scbuf_dram_wr_data_r5_buf <= scbuf_dram_wr_data_r5
    scbuf_dram_data_vld_r5_buf <= scbuf_dram_data_vld_r5
    scbuf_dram_data_mecc_r5_buf <= scbuf_dram_data_mecc_r5
    dram_sctag_rd_ack_buf <= dram_sctag_rd_ack
    dram_sctag_wr_ack_buf <= dram_sctag_wr_ack
    dram_sctag_chunk_id_r0_buf <= dram_sctag_chunk_id_r0
    dram_sctag_data_vld_r0_buf <= dram_sctag_data_vld_r0
    dram_sctag_rd_req_id_r0_buf <= dram_sctag_rd_req_id_r0
    dram_sctag_secc_err_r2_buf <= dram_sctag_secc_err_r2
    dram_sctag_mecc_err_r2_buf <= dram_sctag_mecc_err_r2
    dram_sctag_scb_mecc_err_buf <= dram_sctag_scb_mecc_err
    dram_sctag_scb_secc_err_buf <= dram_sctag_scb_secc_err
    sctag_dram_rd_req_buf <= sctag_dram_rd_req
    sctag_dram_rd_dummy_req_buf <= sctag_dram_rd_dummy_req
    sctag_dram_rd_req_id_buf <= sctag_dram_rd_req_id
    sctag_dram_addr_buf <= sctag_dram_addr
    sctag_dram_wr_req_buf <= sctag_dram_wr_req
  end
end

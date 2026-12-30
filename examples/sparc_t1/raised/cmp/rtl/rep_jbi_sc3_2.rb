# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: rep_jbi_sc3_2.v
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

# design/sys/iop/cmp/rtl/rep_jbi_sc3_2.v:21 (fixed configuration)
class RepJbiSc32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rep_jbi_sc3_2"
  end

  output :jbi_sctag_req_buf, width: 32
  output :scbuf_jbi_data_buf, width: 32
  output :jbi_scbuf_ecc_buf, width: 7
  output :jbi_sctag_req_vld_buf
  output :scbuf_jbi_ctag_vld_buf
  output :scbuf_jbi_ue_err_buf
  output :sctag_jbi_iq_dequeue_buf
  output :sctag_jbi_wib_dequeue_buf
  output :sctag_jbi_por_req_buf
  input :jbi_sctag_req, width: 32
  input :scbuf_jbi_data, width: 32
  input :jbi_scbuf_ecc, width: 7
  input :jbi_sctag_req_vld
  input :scbuf_jbi_ctag_vld
  input :scbuf_jbi_ue_err
  input :sctag_jbi_iq_dequeue
  input :sctag_jbi_wib_dequeue
  input :sctag_jbi_por_req

  behavior do
    jbi_sctag_req_buf <= jbi_sctag_req
    scbuf_jbi_data_buf <= scbuf_jbi_data
    jbi_scbuf_ecc_buf <= jbi_scbuf_ecc
    jbi_sctag_req_vld_buf <= jbi_sctag_req_vld
    scbuf_jbi_ctag_vld_buf <= scbuf_jbi_ctag_vld
    scbuf_jbi_ue_err_buf <= scbuf_jbi_ue_err
    sctag_jbi_iq_dequeue_buf <= sctag_jbi_iq_dequeue
    sctag_jbi_wib_dequeue_buf <= sctag_jbi_wib_dequeue
    sctag_jbi_por_req_buf <= sctag_jbi_por_req
  end
end

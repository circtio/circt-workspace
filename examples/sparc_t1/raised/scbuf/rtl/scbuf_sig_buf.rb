# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scbuf_sig_buf.v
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

# design/sys/iop/scbuf/rtl/scbuf_sig_buf.v:21 (fixed configuration)
class ScbufSigBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scbuf_sig_buf"
  end

  output :scbuf_scdata_fbdecc_c4, width: 624
  output :scbuf_dram_wr_data_r5, width: 64
  output :scbuf_dram_data_vld_r5
  output :scbuf_dram_data_mecc_r5
  output :scbuf_sctag_ev_uerr_r5
  output :scbuf_sctag_ev_cerr_r5
  input :scbuf_scdata_fbdecc_c4_pb, width: 624
  input :scbuf_dram_wr_data_r5_pb, width: 64
  input :scbuf_dram_data_vld_r5_pb
  input :scbuf_dram_data_mecc_r5_pb
  input :scbuf_sctag_ev_uerr_r5_pb
  input :scbuf_sctag_ev_cerr_r5_pb

  behavior do
    scbuf_scdata_fbdecc_c4 <= scbuf_scdata_fbdecc_c4_pb
    scbuf_dram_wr_data_r5 <= scbuf_dram_wr_data_r5_pb
    scbuf_dram_data_vld_r5 <= scbuf_dram_data_vld_r5_pb
    scbuf_dram_data_mecc_r5 <= scbuf_dram_data_mecc_r5_pb
    scbuf_sctag_ev_uerr_r5 <= scbuf_sctag_ev_uerr_r5_pb
    scbuf_sctag_ev_cerr_r5 <= scbuf_sctag_ev_cerr_r5_pb
  end
end

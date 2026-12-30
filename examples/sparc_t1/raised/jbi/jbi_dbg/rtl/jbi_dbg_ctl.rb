# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_dbg_ctl.v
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

# design/sys/iop/jbi/jbi_dbg/rtl/jbi_dbg_ctl.v:37 (fixed configuration)
class JbiDbgCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_dbg_ctl"
  end

  output :dbg_req_transparent
  output :dbg_req_arbitrate
  output :dbg_req_priority
  output :dbg_data, width: 128
  output :dbgq_hi_raddr, width: 5
  output :dbgq_hi_waddr, width: 5
  output :dbgq_hi_csn_wr
  output :dbgq_hi_csn_rd
  output :dbgq_hi_wdata, width: 59
  output :dbgq_lo_raddr, width: 5
  output :dbgq_lo_waddr, width: 5
  output :dbgq_lo_csn_wr
  output :dbgq_lo_csn_rd
  output :dbgq_lo_wdata, width: 59
  input :clk
  input :rst_l
  input :dbg_rst_l
  input :iob_jbi_dbg_hi_vld
  input :iob_jbi_dbg_hi_data, width: 48
  input :iob_jbi_dbg_lo_vld
  input :iob_jbi_dbg_lo_data, width: 48
  input :csr_jbi_debug_arb_max_wait, width: 10
  input :csr_jbi_debug_arb_hi_water, width: 5
  input :csr_jbi_debug_arb_lo_water, width: 5
  input :csr_jbi_debug_arb_data_arb
  input :csr_jbi_debug_arb_tstamp_wrap, width: 7
  input :csr_jbi_debug_arb_alternate
  input :csr_jbi_debug_arb_alternate_set_l
  input :mout_dbg_pop
  input :dbgq_hi_rdata, width: 59
  input :dbgq_lo_rdata, width: 59

  wire :tstamp_lo, width: 7
  wire :tstamp_hi, width: 3
  wire :alternate_hi
  wire :dbgq_drain
  wire :max_wait_cnt, width: 10
  wire :next_tstamp_lo, width: 7
  wire :next_tstamp_hi, width: 3
  wire :next_alternate_hi
  wire :next_dbgq_drain
  wire :next_max_wait_cnt, width: 10
  wire :max_wait_cnt_rst_l
  wire :max_wait_cnt_en
  wire :dbgq_drain_rst_l
  wire :alternate_hi_set_l
  wire :exceed_max_wait
  wire :dbgq_hi_empty
  wire :dbgq_lo_empty
  wire :dbgq_hi_full
  wire :dbgq_lo_full
  wire :dbg_hi_data, width: 64
  wire :dbg_lo_data, width: 64
  wire :dbgq_hi_push
  wire :dbgq_lo_push
  wire :dbgq_hi_overflow
  wire :dbgq_lo_overflow
  wire :dbgq_hi_prev_overflow
  wire :dbgq_lo_prev_overflow
  wire :dbgq_hi_level, width: 6
  wire :dbgq_lo_level, width: 6
  wire :dbgq_empty
  wire :dbgq_exceed_lo_water
  wire :dbgq_exceed_hi_water
  wire :iob_jbi_dbg_hi_vld_ff
  wire :iob_jbi_dbg_hi_data_ff, width: 48
  wire :iob_jbi_dbg_lo_vld_ff
  wire :iob_jbi_dbg_lo_data_ff, width: 48
  wire :tstamp, width: 10

  instance :u_hi_qctl, JbiDbgCtlQctl
  port [:u_hi_qctl, :prev_overflow] => :dbgq_hi_prev_overflow
  port [:u_hi_qctl, :empty] => :dbgq_hi_empty
  port [:u_hi_qctl, :full] => :dbgq_hi_full
  port [:u_hi_qctl, :level] => :dbgq_hi_level
  port [:u_hi_qctl, :waddr] => :dbgq_hi_waddr
  port [:u_hi_qctl, :raddr] => :dbgq_hi_raddr
  port :clk => [:u_hi_qctl, :clk]
  port :rst_l => [:u_hi_qctl, :rst_l]
  port :mout_dbg_pop => [:u_hi_qctl, :pop]
  port :dbgq_hi_push => [:u_hi_qctl, :push]
  port :dbgq_hi_overflow => [:u_hi_qctl, :overflow]

  instance :u_lo_qctl, JbiDbgCtlQctl
  port [:u_lo_qctl, :prev_overflow] => :dbgq_lo_prev_overflow
  port [:u_lo_qctl, :empty] => :dbgq_lo_empty
  port [:u_lo_qctl, :full] => :dbgq_lo_full
  port [:u_lo_qctl, :level] => :dbgq_lo_level
  port [:u_lo_qctl, :waddr] => :dbgq_lo_waddr
  port [:u_lo_qctl, :raddr] => :dbgq_lo_raddr
  port :clk => [:u_lo_qctl, :clk]
  port :rst_l => [:u_lo_qctl, :rst_l]
  port :mout_dbg_pop => [:u_lo_qctl, :pop]
  port :dbgq_lo_push => [:u_lo_qctl, :push]
  port :dbgq_lo_overflow => [:u_lo_qctl, :overflow]

  instance :u_dff_iob_jbi_dbg_hi_data_ff, DffNs235, SIZE: 48
  port :iob_jbi_dbg_hi_data => [:u_dff_iob_jbi_dbg_hi_data_ff, :din]
  port :clk => [:u_dff_iob_jbi_dbg_hi_data_ff, :clk]
  port [:u_dff_iob_jbi_dbg_hi_data_ff, :q] => :iob_jbi_dbg_hi_data_ff

  instance :u_dff_iob_jbi_dbg_lo_data_ff, DffNs235, SIZE: 48
  port :iob_jbi_dbg_lo_data => [:u_dff_iob_jbi_dbg_lo_data_ff, :din]
  port :clk => [:u_dff_iob_jbi_dbg_lo_data_ff, :clk]
  port [:u_dff_iob_jbi_dbg_lo_data_ff, :q] => :iob_jbi_dbg_lo_data_ff

  instance :u_dffrl_dbgq_drain, DffrlNs20, SIZE: 1
  port :next_dbgq_drain => [:u_dffrl_dbgq_drain, :din]
  port :clk => [:u_dffrl_dbgq_drain, :clk]
  port :dbgq_drain_rst_l => [:u_dffrl_dbgq_drain, :rst_l]
  port [:u_dffrl_dbgq_drain, :q] => :dbgq_drain

  instance :u_dffrl_iob_jbi_dbg_hi_vld_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_dbg_hi_vld => [:u_dffrl_iob_jbi_dbg_hi_vld_ff, :din]
  port :clk => [:u_dffrl_iob_jbi_dbg_hi_vld_ff, :clk]
  port :rst_l => [:u_dffrl_iob_jbi_dbg_hi_vld_ff, :rst_l]
  port [:u_dffrl_iob_jbi_dbg_hi_vld_ff, :q] => :iob_jbi_dbg_hi_vld_ff

  instance :u_dffrl_iob_jbi_dbg_lo_vld_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_dbg_lo_vld => [:u_dffrl_iob_jbi_dbg_lo_vld_ff, :din]
  port :clk => [:u_dffrl_iob_jbi_dbg_lo_vld_ff, :clk]
  port :rst_l => [:u_dffrl_iob_jbi_dbg_lo_vld_ff, :rst_l]
  port [:u_dffrl_iob_jbi_dbg_lo_vld_ff, :q] => :iob_jbi_dbg_lo_vld_ff

  instance :u_dffrl_tstamp_lo, DffrlNs187, SIZE: 7
  port :next_tstamp_lo => [:u_dffrl_tstamp_lo, :din]
  port :clk => [:u_dffrl_tstamp_lo, :clk]
  port :dbg_rst_l => [:u_dffrl_tstamp_lo, :rst_l]
  port [:u_dffrl_tstamp_lo, :q] => :tstamp_lo

  instance :u_dffrl_tstamp_hi, DffrlNs9, SIZE: 3
  port :next_tstamp_hi => [:u_dffrl_tstamp_hi, :din]
  port :clk => [:u_dffrl_tstamp_hi, :clk]
  port :dbg_rst_l => [:u_dffrl_tstamp_hi, :rst_l]
  port [:u_dffrl_tstamp_hi, :q] => :tstamp_hi

  instance :u_dffrl_alternate_hi, DffslNs, SIZE: 1
  port :next_alternate_hi => [:u_dffrl_alternate_hi, :din]
  port :clk => [:u_dffrl_alternate_hi, :clk]
  port :alternate_hi_set_l => [:u_dffrl_alternate_hi, :set_l]
  port [:u_dffrl_alternate_hi, :q] => :alternate_hi

  instance :u_dffrle_max_wait_cnt, DffrleNs244, SIZE: 10
  port :next_max_wait_cnt => [:u_dffrle_max_wait_cnt, :din]
  port :max_wait_cnt_rst_l => [:u_dffrle_max_wait_cnt, :rst_l]
  port :max_wait_cnt_en => [:u_dffrle_max_wait_cnt, :en]
  port :clk => [:u_dffrle_max_wait_cnt, :clk]
  port [:u_dffrle_max_wait_cnt, :q] => :max_wait_cnt

  behavior do
    next_tstamp_lo <= mux((tstamp_lo == csr_jbi_debug_arb_tstamp_wrap), lit(0, width: 7), (tstamp_lo + lit(1, width: 7)).resize(7))
    next_tstamp_hi <= mux((tstamp_lo == csr_jbi_debug_arb_tstamp_wrap), (tstamp_hi + lit(1, width: 3)).resize(3), tstamp_hi)
    tstamp <= cat(tstamp_hi, tstamp_lo)
    alternate_hi_set_l <= (rst_l & csr_jbi_debug_arb_alternate_set_l)
    next_alternate_hi <= mux((csr_jbi_debug_arb_alternate & iob_jbi_dbg_hi_vld_ff), (~alternate_hi), alternate_hi)
    dbgq_hi_push <= ((iob_jbi_dbg_hi_vld_ff & ((~csr_jbi_debug_arb_alternate) | alternate_hi)) & (~dbgq_hi_full))
    dbgq_hi_csn_wr <= (~dbgq_hi_push)
    dbgq_hi_csn_rd <= ((dbgq_hi_waddr == dbgq_hi_raddr) & (~dbgq_hi_full))
    dbgq_hi_overflow <= ((iob_jbi_dbg_hi_vld_ff & ((~csr_jbi_debug_arb_alternate) | alternate_hi)) & dbgq_hi_full)
    dbgq_lo_push <= ((iob_jbi_dbg_lo_vld_ff & ((~csr_jbi_debug_arb_alternate) | (~alternate_hi))) & (~dbgq_lo_full))
    dbgq_lo_csn_wr <= (~dbgq_lo_push)
    dbgq_lo_csn_rd <= ((dbgq_lo_waddr == dbgq_lo_raddr) & (~dbgq_lo_full))
    dbgq_lo_overflow <= ((iob_jbi_dbg_lo_vld_ff & ((~csr_jbi_debug_arb_alternate) | (~alternate_hi))) & dbgq_lo_full)
    dbgq_empty <= (dbgq_hi_empty & dbgq_lo_empty)
    dbgq_exceed_lo_water <= ((dbgq_hi_level > cat(lit(0, width: 1), csr_jbi_debug_arb_lo_water)) | (dbgq_lo_level > cat(lit(0, width: 1), csr_jbi_debug_arb_lo_water)))
    dbgq_exceed_hi_water <= ((dbgq_hi_level > cat(lit(0, width: 1), csr_jbi_debug_arb_hi_water)) | (dbgq_lo_level > cat(lit(0, width: 1), csr_jbi_debug_arb_hi_water)))
    max_wait_cnt_rst_l <= (rst_l & (~dbgq_drain))
    max_wait_cnt_en <= ((~dbgq_drain) & (~dbgq_empty))
    next_max_wait_cnt <= (max_wait_cnt + lit(1, width: 10)).resize(10)
    exceed_max_wait <= (max_wait_cnt == csr_jbi_debug_arb_max_wait)
    dbgq_drain_rst_l <= (rst_l & (~(dbgq_drain & dbgq_empty)))
    next_dbgq_drain <= (dbgq_drain | exceed_max_wait)
    dbg_req_transparent <= (((~dbgq_empty) & (~dbgq_drain)) & ((~csr_jbi_debug_arb_data_arb) | (~dbgq_exceed_lo_water)))
    _dbg_req_arbitrate_1 = ((((~dbgq_empty) & csr_jbi_debug_arb_data_arb) & dbgq_exceed_lo_water) & (~dbgq_exceed_hi_water))
    dbg_req_arbitrate <= (_dbg_req_arbitrate_1 & (~dbgq_drain))
    dbg_req_priority <= ((~dbgq_empty) & ((csr_jbi_debug_arb_data_arb & dbgq_exceed_hi_water) | dbgq_drain))
    dbg_hi_data <= cat(
      lit(0, width: 1).replicate(4), dbgq_hi_rdata[58], (~dbgq_hi_empty), dbgq_hi_rdata[57..48],
      dbgq_hi_rdata[47..0]
    )
    dbg_lo_data <= cat(
      lit(0, width: 1).replicate(4), dbgq_lo_rdata[58], (~dbgq_lo_empty), dbgq_lo_rdata[57..48],
      dbgq_lo_rdata[47..0]
    )
    dbg_data <= cat(
      (dbg_hi_data & (~dbgq_hi_empty).replicate(64)), (dbg_lo_data & (~dbgq_lo_empty).replicate(64))
    )
    dbgq_hi_wdata <= cat(dbgq_hi_prev_overflow, tstamp, iob_jbi_dbg_hi_data_ff)
    dbgq_lo_wdata <= cat(dbgq_lo_prev_overflow, tstamp, iob_jbi_dbg_lo_data_ff)
  end
end

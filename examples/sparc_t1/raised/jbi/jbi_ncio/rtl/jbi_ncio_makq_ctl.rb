# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_makq_ctl.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_makq_ctl.v:31 (fixed configuration)
class JbiNcioMakqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_makq_ctl"
  end

  output :makq_csn_wr
  output :makq_waddr, width: 4
  output :makq_raddr, width: 4
  output :ncio_mondo_req
  output :ncio_mondo_ack
  output :ncio_mondo_agnt_id, width: 5
  output :ncio_mondo_cpu_id, width: 5
  output :ncio_makq_level, width: 5
  input :clk
  input :rst_l
  input :makq_push
  input :makq_nack
  input :iob_jbi_mondo_ack_ff
  input :iob_jbi_mondo_nack_ff
  input :makq_rdata, width: 10
  input :mout_mondo_pop

  wire :id_wptr, width: 5
  wire :ack_wptr, width: 5
  wire :ack, width: 16
  wire :rptr, width: 5
  wire :next_id_wptr, width: 5
  wire :next_ack_wptr, width: 5
  wire :next_ack, width: 16
  wire :next_rptr, width: 5
  wire :next_ncio_makq_level, width: 5
  wire :ack_push
  wire :makq_empty

  instance :u_dffrl_id_wptr, DffrlNs188, SIZE: 5
  port :next_id_wptr => [:u_dffrl_id_wptr, :din]
  port :clk => [:u_dffrl_id_wptr, :clk]
  port :rst_l => [:u_dffrl_id_wptr, :rst_l]
  port [:u_dffrl_id_wptr, :q] => :id_wptr

  instance :u_dffrl_ack_wptr, DffrlNs188, SIZE: 5
  port :next_ack_wptr => [:u_dffrl_ack_wptr, :din]
  port :clk => [:u_dffrl_ack_wptr, :clk]
  port :rst_l => [:u_dffrl_ack_wptr, :rst_l]
  port [:u_dffrl_ack_wptr, :q] => :ack_wptr

  instance :u_dffrl_rptr, DffrlNs188, SIZE: 5
  port :next_rptr => [:u_dffrl_rptr, :din]
  port :clk => [:u_dffrl_rptr, :clk]
  port :rst_l => [:u_dffrl_rptr, :rst_l]
  port [:u_dffrl_rptr, :q] => :rptr

  instance :u_dffrl_ack, DffrlNs63, SIZE: 16
  port :next_ack => [:u_dffrl_ack, :din]
  port :clk => [:u_dffrl_ack, :clk]
  port :rst_l => [:u_dffrl_ack, :rst_l]
  port [:u_dffrl_ack, :q] => :ack

  instance :u_dffrl_ncio_makq_level, DffrlNs188, SIZE: 5
  port :next_ncio_makq_level => [:u_dffrl_ncio_makq_level, :din]
  port :clk => [:u_dffrl_ncio_makq_level, :clk]
  port :rst_l => [:u_dffrl_ncio_makq_level, :rst_l]
  port [:u_dffrl_ncio_makq_level, :q] => :ncio_makq_level

  behavior do
    next_id_wptr <= mux(makq_push, (id_wptr + lit(1, width: 5)).resize(5), id_wptr)
    makq_csn_wr <= (~makq_push)
    makq_waddr <= id_wptr[3..0]
    ack_push <= ((iob_jbi_mondo_ack_ff | iob_jbi_mondo_nack_ff) | (makq_push & makq_nack))
    _next_ack_1 = ((ack & (~(lit(1, width: 16) << ack_wptr[3..0]))) | ((iob_jbi_mondo_ack_ff & (~(makq_push & makq_nack))).resize(16) << ack_wptr[3..0]))
    next_ack <= mux(ack_push, _next_ack_1, ack)
    next_ack_wptr <= mux(ack_push, (ack_wptr + lit(1, width: 5)).resize(5), ack_wptr)
    next_rptr <= mux(mout_mondo_pop, (rptr + lit(1, width: 5)).resize(5), rptr)
    makq_empty <= (rptr == ack_wptr)
    makq_raddr <= rptr[3..0]
    ncio_mondo_req <= (~makq_empty)
    ncio_mondo_ack <= (ack >> rptr[3..0])[0]
    ncio_mondo_agnt_id <= makq_rdata[4..0]
    ncio_mondo_cpu_id <= makq_rdata[9..5]
    _next_ncio_makq_level_2 = ((cat(ack_push, mout_mondo_pop) == lit(0, width: 2)) | (cat(ack_push, mout_mondo_pop) == lit(3, width: 2)))
    _next_ncio_makq_level_3 = case_expr(cat(ack_push, mout_mondo_pop), {
      1 => (ncio_makq_level - lit(1, width: 5)),
      2 => (ncio_makq_level + lit(1, width: 5)).resize(5)
    }, default: lit(0, width: 5), width: 5)
    next_ncio_makq_level <= mux(_next_ncio_makq_level_2, ncio_makq_level, _next_ncio_makq_level_3)
  end
end

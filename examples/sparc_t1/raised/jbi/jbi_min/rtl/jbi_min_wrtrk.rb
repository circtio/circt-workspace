# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wrtrk.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wrtrk.v:53 (fixed configuration)
class JbiMinWrtrk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_wrtrk"
  end

  output :min_oldest_wri_tag, width: 8
  output :min_pre_wri_tag, width: 8
  output :wrtrk_new_wri_tag, width: 8
  output :wrtrk_rq0_oldest_wri_tag, width: 8
  output :wrtrk_rq1_oldest_wri_tag, width: 8
  output :wrtrk_rq2_oldest_wri_tag, width: 8
  output :wrtrk_rq3_oldest_wri_tag, width: 8
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :io_jbi_j_ad_ff, width: 64
  input :parse_wdq_push
  input :parse_hdr
  input :parse_rw
  input :parse_wrm
  input :parse_subline_req
  input :wdq_wr_vld
  input :mout_scb0_jbus_wr_ack
  input :mout_scb1_jbus_wr_ack
  input :mout_scb2_jbus_wr_ack
  input :mout_scb3_jbus_wr_ack

  wire :wrtrk_oldest_wri_tag, width: 8
  wire :next_wrtrk_new_wri_tag, width: 8
  wire :next_wrtrk_oldest_wri_tag, width: 8
  wire :next_min_pre_wri_tag, width: 8
  wire :incr_wrtrk_new_wri_tag
  wire :incr_wrtrk_oldest_wri_tag
  wire :pre_tag_incr, width: 6
  wire :be, width: 64
  wire :u_wrtrk_ptag_sum_pre_tag_incr, width: 6

  instance :u_wrtrk_ptag_sum, JbiMinWrtrkPtagSum
  port [:u_wrtrk_ptag_sum, :pre_tag_incr] => :u_wrtrk_ptag_sum_pre_tag_incr
  port :be => [:u_wrtrk_ptag_sum, :io_jbi_j_ad_ff]

  instance :u_dffrl_wrtrk_new_wri_tag, DffrlNs209, SIZE: 8
  port :next_wrtrk_new_wri_tag => [:u_dffrl_wrtrk_new_wri_tag, :din]
  port :clk => [:u_dffrl_wrtrk_new_wri_tag, :clk]
  port :rst_l => [:u_dffrl_wrtrk_new_wri_tag, :rst_l]
  port [:u_dffrl_wrtrk_new_wri_tag, :q] => :wrtrk_new_wri_tag

  instance :u_dffrl_min_pre_wri_tag, DffrlNs209, SIZE: 8
  port :next_min_pre_wri_tag => [:u_dffrl_min_pre_wri_tag, :din]
  port :clk => [:u_dffrl_min_pre_wri_tag, :clk]
  port :rst_l => [:u_dffrl_min_pre_wri_tag, :rst_l]
  port [:u_dffrl_min_pre_wri_tag, :q] => :min_pre_wri_tag

  instance :u_dffrl_wrtrk_oldest_wri_tag, DffrlNs209, SIZE: 8
  port :next_wrtrk_oldest_wri_tag => [:u_dffrl_wrtrk_oldest_wri_tag, :din]
  port :cpu_clk => [:u_dffrl_wrtrk_oldest_wri_tag, :clk]
  port :cpu_rst_l => [:u_dffrl_wrtrk_oldest_wri_tag, :rst_l]
  port [:u_dffrl_wrtrk_oldest_wri_tag, :q] => :wrtrk_oldest_wri_tag

  behavior do
    incr_wrtrk_new_wri_tag <= wdq_wr_vld
    next_wrtrk_new_wri_tag <= mux(incr_wrtrk_new_wri_tag, (wrtrk_new_wri_tag + lit(1, width: 8)).resize(8), wrtrk_new_wri_tag)
    be <= mux(parse_wrm, io_jbi_j_ad_ff, cat(io_jbi_j_ad_ff[63..48], lit(0, width: 1).replicate(48)))
    _next_min_pre_wri_tag_1 = mux((parse_wrm | parse_subline_req), (min_pre_wri_tag + cat(lit(0, width: 1).replicate(2), pre_tag_incr)).resize(8), (min_pre_wri_tag + lit(1, width: 8)).resize(8))
    next_min_pre_wri_tag <= mux(((parse_wdq_push & parse_hdr) & (~parse_rw)), _next_min_pre_wri_tag_1, min_pre_wri_tag)
    incr_wrtrk_oldest_wri_tag <= (((mout_scb0_jbus_wr_ack | mout_scb1_jbus_wr_ack) | mout_scb2_jbus_wr_ack) | mout_scb3_jbus_wr_ack)
    next_wrtrk_oldest_wri_tag <= mux(incr_wrtrk_oldest_wri_tag, (wrtrk_oldest_wri_tag + lit(1, width: 8)).resize(8), wrtrk_oldest_wri_tag)
    min_oldest_wri_tag <= wrtrk_oldest_wri_tag
    wrtrk_rq0_oldest_wri_tag <= wrtrk_oldest_wri_tag
    wrtrk_rq1_oldest_wri_tag <= wrtrk_oldest_wri_tag
    wrtrk_rq2_oldest_wri_tag <= wrtrk_oldest_wri_tag
    wrtrk_rq3_oldest_wri_tag <= wrtrk_oldest_wri_tag
    pre_tag_incr <= u_wrtrk_ptag_sum_pre_tag_incr
  end
end

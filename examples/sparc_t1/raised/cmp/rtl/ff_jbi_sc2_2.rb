# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ff_jbi_sc2_2.v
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

# design/sys/iop/cmp/rtl/ff_jbi_sc2_2.v:21 (fixed configuration)
class FfJbiSc22 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ff_jbi_sc2_2"
  end

  output :jbi_sctag_req_d1, width: 32
  output :scbuf_jbi_data_d1, width: 32
  output :jbi_scbuf_ecc_d1, width: 7
  output :jbi_sctag_req_vld_d1
  output :scbuf_jbi_ctag_vld_d1
  output :scbuf_jbi_ue_err_d1
  output :sctag_jbi_iq_dequeue_d1
  output :sctag_jbi_wib_dequeue_d1
  output :sctag_jbi_por_req_d1
  output :so
  input :jbi_sctag_req, width: 32
  input :scbuf_jbi_data, width: 32
  input :jbi_scbuf_ecc, width: 7
  input :jbi_sctag_req_vld
  input :scbuf_jbi_ctag_vld
  input :scbuf_jbi_ue_err
  input :sctag_jbi_iq_dequeue
  input :sctag_jbi_wib_dequeue
  input :sctag_jbi_por_req
  input :rclk
  input :si
  input :se

  wire :int_scanout
  wire :ff_flop_row0_q, width: 32
  wire :ff_flop_row0_se
  wire :ff_flop_row0_si, width: 32
  wire :ff_flop_row1_q, width: 32
  wire :ff_flop_row1_se
  wire :ff_flop_row1_si, width: 32
  wire :ff_flop_row2_din, width: 13
  wire :ff_flop_row2_q, width: 13
  wire :ff_flop_row2_se
  wire :ff_flop_row2_si, width: 13

  instance :so_lockup, BwU1Scanlg2x
  port [:so_lockup, :so] => :so
  port :int_scanout => [:so_lockup, :sd]
  port :rclk => [:so_lockup, :ck]
  port :se => [:so_lockup, :se]

  instance :ff_flop_row0, DffS3, SIZE: 32
  port :jbi_sctag_req => [:ff_flop_row0, :din]
  port :rclk => [:ff_flop_row0, :clk]
  port [:ff_flop_row0, :q] => :ff_flop_row0_q
  port :ff_flop_row0_se => [:ff_flop_row0, :se]
  port :ff_flop_row0_si => [:ff_flop_row0, :si]

  instance :ff_flop_row1, DffS3, SIZE: 32
  port :scbuf_jbi_data => [:ff_flop_row1, :din]
  port :rclk => [:ff_flop_row1, :clk]
  port [:ff_flop_row1, :q] => :ff_flop_row1_q
  port :ff_flop_row1_se => [:ff_flop_row1, :se]
  port :ff_flop_row1_si => [:ff_flop_row1, :si]

  instance :ff_flop_row2, DffS7, SIZE: 13
  port :ff_flop_row2_din => [:ff_flop_row2, :din]
  port :rclk => [:ff_flop_row2, :clk]
  port [:ff_flop_row2, :q] => :ff_flop_row2_q
  port :ff_flop_row2_se => [:ff_flop_row2, :se]
  port :ff_flop_row2_si => [:ff_flop_row2, :si]

  behavior do
    jbi_sctag_req_d1 <= ff_flop_row0_q
    ff_flop_row0_se <= lit(0, width: 1)
    ff_flop_row0_si <= lit(0, width: 32)
    scbuf_jbi_data_d1 <= ff_flop_row1_q
    ff_flop_row1_se <= lit(0, width: 1)
    ff_flop_row1_si <= lit(0, width: 32)
    ff_flop_row2_din <= cat(
      jbi_scbuf_ecc, jbi_sctag_req_vld, scbuf_jbi_ctag_vld, scbuf_jbi_ue_err, sctag_jbi_iq_dequeue,
      sctag_jbi_wib_dequeue, sctag_jbi_por_req
    )
    sctag_jbi_por_req_d1 <= ff_flop_row2_q[0]
    sctag_jbi_wib_dequeue_d1 <= ff_flop_row2_q[1]
    sctag_jbi_iq_dequeue_d1 <= ff_flop_row2_q[2]
    scbuf_jbi_ue_err_d1 <= ff_flop_row2_q[3]
    scbuf_jbi_ctag_vld_d1 <= ff_flop_row2_q[4]
    jbi_sctag_req_vld_d1 <= ff_flop_row2_q[5]
    jbi_scbuf_ecc_d1 <= ff_flop_row2_q[12..6]
    ff_flop_row2_se <= lit(0, width: 1)
    ff_flop_row2_si <= lit(0, width: 13)
    int_scanout <= lit(0, width: 1)
  end
end

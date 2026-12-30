# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_arbdecdp.v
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

# design/sys/iop/sctag/rtl/sctag_arbdecdp.v:43 (fixed configuration)
class SctagArbdecdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_arbdecdp"
  end

  output :so
  output :arbdp_inst_c8, width: 23
  output :arbdp_inst_way_c1, width: 4
  output :arbdp_tecc_c1
  output :arbdp_poison_c1
  output :arbdp_inst_mb_entry_c1, width: 4
  output :arbdp_inst_fb_c1
  output :arbdp_inst_mb_c1
  output :arbdp_evict_c1
  output :arbdp_inst_rqtyp_c1, width: 5
  output :arbdp_inst_rsvd_c1
  output :arbdp_inst_nc_c1
  output :arbdp_inst_size_c1, width: 3
  output :arbdp_inst_bufidhi_c1
  output :arbdp_inst_bufid1_c1
  output :arbdp_inst_ctrue_c1
  output :arbdp_inst_fb_c2
  output :arbdp_inst_mb_c2
  output :arbdp_rdma_entry_c3, width: 2
  output :arbdp_rdma_inst_c1
  output :arbdp_rdma_inst_c2
  output :arbdp_inst_dep_c2
  output :arbdp_inst_way_c2, width: 4
  output :arbdp_inst_rqtyp_c2, width: 5
  output :arbdp_inst_bufidlo_c2
  output :arbdp_inst_rqtyp_c6, width: 5
  output :arbdp_inst_way_c3, width: 4
  output :arbdp_inst_fb_c3
  output :arbdp_inst_mb_c3
  output :arbdp_inst_tecc_c3
  output :arbdp_inst_nc_c3
  output :arbdp_l1way_c3, width: 2
  output :arbdec_dbgdp_inst_c3, width: 9
  output :arbdp_cpuid_c3, width: 3
  output :arbdp_cpuid_c4, width: 3
  output :arbdp_cpuid_c5, width: 3
  output :arbdp_cpuid_c6, width: 3
  output :arbdp_int_bcast_c5
  output :arbdp_inst_l1way_c7, width: 2
  output :arbdp_inst_size_c7, width: 3
  output :arbdp_inst_tid_c7, width: 2
  output :arbdp_inst_cpuid_c7, width: 3
  output :arbdp_inst_nc_c7
  output :arbdec_ctag_c6, width: 15
  output :arbdp_async_bit_c8
  output :size_field_c8, width: 2
  input :snpq_arbdp_inst_px2, width: 22
  input :iq_arbdp_inst_px2, width: 19
  input :mb_data_read_data, width: 30
  input :mbctl_arbdp_ctrue_px2
  input :mbctl_arb_l2rd_en
  input :fbctl_arbdp_entry_px2, width: 3
  input :fbctl_arbdp_tecc_px2
  input :l2_steering_tid, width: 5
  input :fbctl_arbdp_way_px2, width: 4
  input :mux1_mbsel_px2
  input :mux2_snpsel_px2
  input :mux3_bufsel_px2
  input :mux4_c1sel_px2
  input :prim_req_c3
  input :write_req_c3
  input :atomic_req_c3
  input :si
  input :se
  input :rclk
  input :arbdp_byte_addr_c6, width: 2

  wire :snpq_inst_px2, width: 34
  wire :iq_inst_px2, width: 34
  wire :fbf_inst_px2, width: 34
  wire :mbf_inst_px2, width: 34
  wire :mux1_inst_px2, width: 34
  wire :mux2_inst_px2, width: 34
  wire :mux3_inst_px2, width: 34
  wire :mux4_inst_px2, width: 34
  wire :arbdp_inst_c1, width: 34
  wire :arbdp_inst_c2, width: 34
  wire :arbdp_inst_c3, width: 34
  wire :arbdp_inst_c4, width: 23
  wire :arbdp_inst_c5, width: 23
  wire :arbdp_inst_c6, width: 23
  wire :arbdp_inst_c7, width: 23
  wire :clk_0
  wire :ckbuf_0_enb_l
  wire :ckbuf_0_tmb_l
  wire :ff_read_mbdata_reg_inst1_din, width: 7
  wire :ff_read_mbdata_reg_inst1_q, width: 7
  wire :ff_read_mbdata_reg_inst1_si, width: 7
  wire :ff_read_mbdata_reg_inst2_din, width: 23
  wire :ff_read_mbdata_reg_inst2_q, width: 23
  wire :ff_read_mbdata_reg_inst2_si, width: 23
  wire :mux_mux1_inst1_px2_dout, width: 11
  wire :mux_mux1_inst1_px2_in0, width: 11
  wire :mux_mux1_inst1_px2_in1, width: 11
  wire :mux_mux1_inst1_px2_sel1
  wire :mux_mux1_inst2_px2_dout, width: 23
  wire :mux_mux1_inst2_px2_in0, width: 23
  wire :mux_mux1_inst2_px2_in1, width: 23
  wire :mux_mux1_inst2_px2_sel1
  wire :mux_mux2_inst1_px2_dout, width: 11
  wire :mux_mux2_inst1_px2_in0, width: 11
  wire :mux_mux2_inst1_px2_in1, width: 11
  wire :mux_mux2_inst1_px2_sel1
  wire :mux_mux2_inst2_px2_dout, width: 23
  wire :mux_mux2_inst2_px2_in0, width: 23
  wire :mux_mux2_inst2_px2_in1, width: 23
  wire :mux_mux2_inst2_px2_sel1
  wire :mux_mux3_inst1_px2_dout, width: 11
  wire :mux_mux3_inst1_px2_in0, width: 11
  wire :mux_mux3_inst1_px2_in1, width: 11
  wire :mux_mux3_inst1_px2_sel1
  wire :mux_mux3_inst2_px2_dout, width: 23
  wire :mux_mux3_inst2_px2_in0, width: 23
  wire :mux_mux3_inst2_px2_in1, width: 23
  wire :mux_mux3_inst2_px2_sel1
  wire :mux_mux4_inst1_px2_dout, width: 11
  wire :mux_mux4_inst1_px2_in0, width: 11
  wire :mux_mux4_inst1_px2_in1, width: 11
  wire :mux_mux4_inst1_px2_sel0
  wire :mux_mux4_inst2_px2_dout, width: 23
  wire :mux_mux4_inst2_px2_in0, width: 23
  wire :mux_mux4_inst2_px2_in1, width: 23
  wire :mux_mux4_inst2_px2_sel0
  wire :ff_inst1_c1_din, width: 11
  wire :ff_inst1_c1_q, width: 11
  wire :ff_inst1_c1_si, width: 11
  wire :ff_inst1_c2_din, width: 11
  wire :ff_inst1_c2_q, width: 11
  wire :ff_inst1_c2_si, width: 11
  wire :ff_inst1_c3_din, width: 11
  wire :ff_inst1_c3_q, width: 11
  wire :ff_inst1_c3_si, width: 11
  wire :ff_inst2_c1_din, width: 23
  wire :ff_inst2_c1_q, width: 23
  wire :ff_inst2_c1_si, width: 23
  wire :ff_inst2_c2_din, width: 23
  wire :ff_inst2_c2_q, width: 23
  wire :ff_inst2_c2_si, width: 23
  wire :ff_inst2_c3_din, width: 23
  wire :ff_inst2_c3_q, width: 23
  wire :ff_inst2_c3_si, width: 23
  wire :ff_inst2_c4_din, width: 23
  wire :ff_inst2_c4_q, width: 23
  wire :ff_inst2_c4_si, width: 23
  wire :ff_inst2_c5_q, width: 23
  wire :ff_inst2_c5_si, width: 23
  wire :ff_inst2_c6_q, width: 23
  wire :ff_inst2_c6_si, width: 23
  wire :ff_inst2_c7_q, width: 23
  wire :ff_inst2_c7_si, width: 23
  wire :ff_inst2_c8_q, width: 23
  wire :ff_inst2_c8_si, width: 23
  wire :snpq_inst_px2_2_0, width: 3
  wire :snpq_inst_px2_4_3, width: 2
  wire :snpq_inst_px2_7_5, width: 3
  wire :snpq_inst_px2_9_8, width: 2
  wire :snpq_inst_px2_12_10, width: 3
  wire :snpq_inst_px2_13_13
  wire :snpq_inst_px2_19_15, width: 5
  wire :snpq_inst_px2_21_20, width: 2
  wire :snpq_inst_px2_22_22
  wire :iq_inst_px2_19_0, width: 20
  wire :fbf_inst_px2_9_8, width: 2
  wire :fbf_inst_px2_12_10, width: 3
  wire :fbf_inst_px2_26_23, width: 4

  instance :ckbuf_0, ClkenBuf
  port [:ckbuf_0, :clk] => :clk_0
  port :rclk => [:ckbuf_0, :rclk]
  port :ckbuf_0_enb_l => [:ckbuf_0, :enb_l]
  port :ckbuf_0_tmb_l => [:ckbuf_0, :tmb_l]

  instance :ff_read_mbdata_reg_inst1, DffS120, SIZE: 7
  port :ff_read_mbdata_reg_inst1_din => [:ff_read_mbdata_reg_inst1, :din]
  port :clk_0 => [:ff_read_mbdata_reg_inst1, :clk]
  port [:ff_read_mbdata_reg_inst1, :q] => :ff_read_mbdata_reg_inst1_q
  port :se => [:ff_read_mbdata_reg_inst1, :se]
  port :ff_read_mbdata_reg_inst1_si => [:ff_read_mbdata_reg_inst1, :si]

  instance :ff_read_mbdata_reg_inst2, DffS130, SIZE: 23
  port :ff_read_mbdata_reg_inst2_din => [:ff_read_mbdata_reg_inst2, :din]
  port :clk_0 => [:ff_read_mbdata_reg_inst2, :clk]
  port [:ff_read_mbdata_reg_inst2, :q] => :ff_read_mbdata_reg_inst2_q
  port :se => [:ff_read_mbdata_reg_inst2, :se]
  port :ff_read_mbdata_reg_inst2_si => [:ff_read_mbdata_reg_inst2, :si]

  instance :mux_mux1_inst1_px2, Mux2ds131, SIZE: 11
  port [:mux_mux1_inst1_px2, :dout] => :mux_mux1_inst1_px2_dout
  port :mux_mux1_inst1_px2_in0 => [:mux_mux1_inst1_px2, :in0]
  port :mux_mux1_inst1_px2_in1 => [:mux_mux1_inst1_px2, :in1]
  port :mux1_mbsel_px2 => [:mux_mux1_inst1_px2, :sel0]
  port :mux_mux1_inst1_px2_sel1 => [:mux_mux1_inst1_px2, :sel1]

  instance :mux_mux1_inst2_px2, Mux2ds132, SIZE: 23
  port [:mux_mux1_inst2_px2, :dout] => :mux_mux1_inst2_px2_dout
  port :mux_mux1_inst2_px2_in0 => [:mux_mux1_inst2_px2, :in0]
  port :mux_mux1_inst2_px2_in1 => [:mux_mux1_inst2_px2, :in1]
  port :mux1_mbsel_px2 => [:mux_mux1_inst2_px2, :sel0]
  port :mux_mux1_inst2_px2_sel1 => [:mux_mux1_inst2_px2, :sel1]

  instance :mux_mux2_inst1_px2, Mux2ds131, SIZE: 11
  port [:mux_mux2_inst1_px2, :dout] => :mux_mux2_inst1_px2_dout
  port :mux_mux2_inst1_px2_in0 => [:mux_mux2_inst1_px2, :in0]
  port :mux_mux2_inst1_px2_in1 => [:mux_mux2_inst1_px2, :in1]
  port :mux2_snpsel_px2 => [:mux_mux2_inst1_px2, :sel0]
  port :mux_mux2_inst1_px2_sel1 => [:mux_mux2_inst1_px2, :sel1]

  instance :mux_mux2_inst2_px2, Mux2ds132, SIZE: 23
  port [:mux_mux2_inst2_px2, :dout] => :mux_mux2_inst2_px2_dout
  port :mux_mux2_inst2_px2_in0 => [:mux_mux2_inst2_px2, :in0]
  port :mux_mux2_inst2_px2_in1 => [:mux_mux2_inst2_px2, :in1]
  port :mux2_snpsel_px2 => [:mux_mux2_inst2_px2, :sel0]
  port :mux_mux2_inst2_px2_sel1 => [:mux_mux2_inst2_px2, :sel1]

  instance :mux_mux3_inst1_px2, Mux2ds131, SIZE: 11
  port [:mux_mux3_inst1_px2, :dout] => :mux_mux3_inst1_px2_dout
  port :mux_mux3_inst1_px2_in0 => [:mux_mux3_inst1_px2, :in0]
  port :mux_mux3_inst1_px2_in1 => [:mux_mux3_inst1_px2, :in1]
  port :mux3_bufsel_px2 => [:mux_mux3_inst1_px2, :sel0]
  port :mux_mux3_inst1_px2_sel1 => [:mux_mux3_inst1_px2, :sel1]

  instance :mux_mux3_inst2_px2, Mux2ds132, SIZE: 23
  port [:mux_mux3_inst2_px2, :dout] => :mux_mux3_inst2_px2_dout
  port :mux_mux3_inst2_px2_in0 => [:mux_mux3_inst2_px2, :in0]
  port :mux_mux3_inst2_px2_in1 => [:mux_mux3_inst2_px2, :in1]
  port :mux3_bufsel_px2 => [:mux_mux3_inst2_px2, :sel0]
  port :mux_mux3_inst2_px2_sel1 => [:mux_mux3_inst2_px2, :sel1]

  instance :mux_mux4_inst1_px2, Mux2ds131, SIZE: 11
  port [:mux_mux4_inst1_px2, :dout] => :mux_mux4_inst1_px2_dout
  port :mux_mux4_inst1_px2_in0 => [:mux_mux4_inst1_px2, :in0]
  port :mux_mux4_inst1_px2_in1 => [:mux_mux4_inst1_px2, :in1]
  port :mux_mux4_inst1_px2_sel0 => [:mux_mux4_inst1_px2, :sel0]
  port :mux4_c1sel_px2 => [:mux_mux4_inst1_px2, :sel1]

  instance :mux_mux4_inst2_px2, Mux2ds132, SIZE: 23
  port [:mux_mux4_inst2_px2, :dout] => :mux_mux4_inst2_px2_dout
  port :mux_mux4_inst2_px2_in0 => [:mux_mux4_inst2_px2, :in0]
  port :mux_mux4_inst2_px2_in1 => [:mux_mux4_inst2_px2, :in1]
  port :mux_mux4_inst2_px2_sel0 => [:mux_mux4_inst2_px2, :sel0]
  port :mux4_c1sel_px2 => [:mux_mux4_inst2_px2, :sel1]

  instance :ff_inst1_c1, DffS103, SIZE: 11
  port :ff_inst1_c1_din => [:ff_inst1_c1, :din]
  port :rclk => [:ff_inst1_c1, :clk]
  port [:ff_inst1_c1, :q] => :ff_inst1_c1_q
  port :se => [:ff_inst1_c1, :se]
  port :ff_inst1_c1_si => [:ff_inst1_c1, :si]

  instance :ff_inst1_c2, DffS103, SIZE: 11
  port :ff_inst1_c2_din => [:ff_inst1_c2, :din]
  port :rclk => [:ff_inst1_c2, :clk]
  port [:ff_inst1_c2, :q] => :ff_inst1_c2_q
  port :se => [:ff_inst1_c2, :se]
  port :ff_inst1_c2_si => [:ff_inst1_c2, :si]

  instance :ff_inst1_c3, DffS103, SIZE: 11
  port :ff_inst1_c3_din => [:ff_inst1_c3, :din]
  port :rclk => [:ff_inst1_c3, :clk]
  port [:ff_inst1_c3, :q] => :ff_inst1_c3_q
  port :se => [:ff_inst1_c3, :se]
  port :ff_inst1_c3_si => [:ff_inst1_c3, :si]

  instance :ff_inst2_c1, DffS130, SIZE: 23
  port :ff_inst2_c1_din => [:ff_inst2_c1, :din]
  port :rclk => [:ff_inst2_c1, :clk]
  port [:ff_inst2_c1, :q] => :ff_inst2_c1_q
  port :se => [:ff_inst2_c1, :se]
  port :ff_inst2_c1_si => [:ff_inst2_c1, :si]

  instance :ff_inst2_c2, DffS130, SIZE: 23
  port :ff_inst2_c2_din => [:ff_inst2_c2, :din]
  port :rclk => [:ff_inst2_c2, :clk]
  port [:ff_inst2_c2, :q] => :ff_inst2_c2_q
  port :se => [:ff_inst2_c2, :se]
  port :ff_inst2_c2_si => [:ff_inst2_c2, :si]

  instance :ff_inst2_c3, DffS130, SIZE: 23
  port :ff_inst2_c3_din => [:ff_inst2_c3, :din]
  port :rclk => [:ff_inst2_c3, :clk]
  port [:ff_inst2_c3, :q] => :ff_inst2_c3_q
  port :se => [:ff_inst2_c3, :se]
  port :ff_inst2_c3_si => [:ff_inst2_c3, :si]

  instance :ff_inst2_c4, DffS130, SIZE: 23
  port :ff_inst2_c4_din => [:ff_inst2_c4, :din]
  port :rclk => [:ff_inst2_c4, :clk]
  port [:ff_inst2_c4, :q] => :ff_inst2_c4_q
  port :se => [:ff_inst2_c4, :se]
  port :ff_inst2_c4_si => [:ff_inst2_c4, :si]

  instance :ff_inst2_c5, DffS130, SIZE: 23
  port :arbdp_inst_c4 => [:ff_inst2_c5, :din]
  port :rclk => [:ff_inst2_c5, :clk]
  port [:ff_inst2_c5, :q] => :ff_inst2_c5_q
  port :se => [:ff_inst2_c5, :se]
  port :ff_inst2_c5_si => [:ff_inst2_c5, :si]

  instance :ff_inst2_c6, DffS130, SIZE: 23
  port :arbdp_inst_c5 => [:ff_inst2_c6, :din]
  port :rclk => [:ff_inst2_c6, :clk]
  port [:ff_inst2_c6, :q] => :ff_inst2_c6_q
  port :se => [:ff_inst2_c6, :se]
  port :ff_inst2_c6_si => [:ff_inst2_c6, :si]

  instance :ff_inst2_c7, DffS130, SIZE: 23
  port :arbdp_inst_c6 => [:ff_inst2_c7, :din]
  port :rclk => [:ff_inst2_c7, :clk]
  port [:ff_inst2_c7, :q] => :ff_inst2_c7_q
  port :se => [:ff_inst2_c7, :se]
  port :ff_inst2_c7_si => [:ff_inst2_c7, :si]

  instance :ff_inst2_c8, DffS130, SIZE: 23
  port :arbdp_inst_c7 => [:ff_inst2_c8, :din]
  port :rclk => [:ff_inst2_c8, :clk]
  port [:ff_inst2_c8, :q] => :ff_inst2_c8_q
  port :se => [:ff_inst2_c8, :se]
  port :ff_inst2_c8_si => [:ff_inst2_c8, :si]

  behavior do
    arbdp_poison_c1 <= ff_inst2_c1_q[22]
    arbdp_inst_way_c1 <= ff_inst2_c1_q[7..4]
    arbdp_inst_fb_c1 <= ff_inst1_c1_q[10]
    arbdp_evict_c1 <= ff_inst1_c1_q[6]
    arbdp_tecc_c1 <= ff_inst1_c1_q[4]
    arbdp_inst_mb_c1 <= ff_inst1_c1_q[9]
    arbdp_inst_rsvd_c1 <= ff_inst2_c1_q[13]
    arbdp_inst_nc_c1 <= ff_inst2_c1_q[14]
    arbdp_inst_ctrue_c1 <= ff_inst1_c1_q[7]
    arbdp_inst_size_c1 <= ff_inst2_c1_q[2..0]
    arbdp_inst_bufidhi_c1 <= ff_inst2_c1_q[7]
    arbdp_inst_bufid1_c1 <= ff_inst2_c1_q[6]
    arbdp_inst_rqtyp_c1 <= ff_inst2_c1_q[19..15]
    arbdp_inst_mb_entry_c1 <= ff_inst1_c1_q[3..0]
    arbdp_rdma_inst_c1 <= ff_inst2_c1_q[13]
    arbdp_inst_bufidlo_c2 <= ff_inst2_c2_q[5]
    arbdp_inst_mb_c2 <= ff_inst1_c2_q[9]
    arbdp_inst_fb_c2 <= ff_inst1_c2_q[10]
    arbdp_inst_dep_c2 <= ff_inst1_c2_q[5]
    arbdp_rdma_inst_c2 <= ff_inst2_c2_q[13]
    arbdp_inst_rqtyp_c2 <= ff_inst2_c2_q[19..15]
    arbdp_inst_way_c2 <= ff_inst2_c2_q[7..4]
    arbdp_inst_mb_c3 <= ff_inst1_c3_q[9]
    arbdp_inst_fb_c3 <= ff_inst1_c3_q[10]
    arbdp_inst_tecc_c3 <= ff_inst1_c3_q[4]
    arbdp_inst_way_c3 <= ff_inst2_c3_q[7..4]
    arbdp_rdma_entry_c3 <= ff_inst2_c3_q[21..20]
    arbdp_inst_nc_c3 <= ff_inst2_c3_q[14]
    arbdp_l1way_c3 <= ff_inst2_c3_q[4..3]
    arbdp_int_bcast_c5 <= arbdp_inst_c5[14]
    arbdp_inst_rqtyp_c6 <= arbdp_inst_c6[19..15]
    arbdec_ctag_c6 <= cat(arbdp_byte_addr_c6, arbdp_inst_c6[15], arbdp_inst_c6[19..18], arbdp_inst_c6[12..3])
    arbdp_inst_l1way_c7 <= arbdp_inst_c7[4..3]
    arbdp_inst_size_c7 <= arbdp_inst_c7[2..0]
    arbdp_inst_tid_c7 <= arbdp_inst_c7[9..8]
    arbdp_inst_cpuid_c7 <= arbdp_inst_c7[12..10]
    arbdp_inst_nc_c7 <= arbdp_inst_c7[14]
    size_field_c8 <= arbdp_inst_c8[1..0]
    arbdp_async_bit_c8 <= arbdp_inst_c8[2]
    arbdp_cpuid_c3 <= ff_inst2_c3_q[12..10]
    arbdp_cpuid_c4 <= arbdp_inst_c4[12..10]
    arbdp_cpuid_c5 <= arbdp_inst_c5[12..10]
    arbdp_cpuid_c6 <= arbdp_inst_c6[12..10]
    arbdec_dbgdp_inst_c3 <= cat(
      ff_inst2_c3_q[13], prim_req_c3, write_req_c3, atomic_req_c3, ff_inst2_c3_q[12..10],
      ff_inst2_c3_q[9..8]
    )
    ckbuf_0_enb_l <= (~mbctl_arb_l2rd_en)
    ckbuf_0_tmb_l <= (~se)
    ff_read_mbdata_reg_inst1_din <= mb_data_read_data[29..23]
    ff_read_mbdata_reg_inst1_si <= lit(0, width: 7)
    ff_read_mbdata_reg_inst2_din <= mb_data_read_data[22..0]
    ff_read_mbdata_reg_inst2_si <= lit(0, width: 23)
    mux_mux1_inst1_px2_in0 <= cat(
      lit(0, width: 1), lit(1, width: 1), lit(0, width: 1), mbctl_arbdp_ctrue_px2,
      ff_read_mbdata_reg_inst1_q
    )
    mux_mux1_inst1_px2_in1 <= cat(
      lit(1, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), fbctl_arbdp_tecc_px2, fbf_inst_px2_26_23
    )
    mux_mux1_inst1_px2_sel1 <= (~mux1_mbsel_px2)
    mux_mux1_inst2_px2_in0 <= ff_read_mbdata_reg_inst2_q
    mux_mux1_inst2_px2_in1 <= cat(
      lit(0, width: 1), lit(0, width: 2), lit(31, width: 5), lit(0, width: 1), lit(0, width: 1),
      fbf_inst_px2_12_10, fbf_inst_px2_9_8, fbctl_arbdp_way_px2, lit(0, width: 4)
    )
    mux_mux1_inst2_px2_sel1 <= (~mux1_mbsel_px2)
    mux_mux2_inst1_px2_in0 <= lit(0x100, width: 11)
    mux_mux2_inst1_px2_in1 <= mux_mux1_inst1_px2_dout
    mux_mux2_inst1_px2_sel1 <= (~mux2_snpsel_px2)
    mux_mux2_inst2_px2_in0 <= cat(
      snpq_inst_px2_22_22, snpq_inst_px2_21_20, snpq_inst_px2_19_15, lit(0, width: 1),
      snpq_inst_px2_13_13, snpq_inst_px2_12_10, snpq_inst_px2_9_8, snpq_inst_px2_7_5,
      snpq_inst_px2_4_3, snpq_inst_px2_2_0
    )
    mux_mux2_inst2_px2_in1 <= mux_mux1_inst2_px2_dout
    mux_mux2_inst2_px2_sel1 <= (~mux2_snpsel_px2)
    mux_mux3_inst1_px2_in0 <= mux_mux2_inst1_px2_dout
    mux_mux3_inst1_px2_in1 <= lit(0, width: 11)
    mux_mux3_inst1_px2_sel1 <= (~mux3_bufsel_px2)
    mux_mux3_inst2_px2_in0 <= mux_mux2_inst2_px2_dout
    mux_mux3_inst2_px2_in1 <= cat(lit(0, width: 1), lit(0, width: 2), iq_inst_px2_19_0)
    mux_mux3_inst2_px2_sel1 <= (~mux3_bufsel_px2)
    mux_mux4_inst1_px2_in0 <= mux_mux3_inst1_px2_dout
    mux_mux4_inst1_px2_in1 <= ff_inst1_c1_q
    mux_mux4_inst1_px2_sel0 <= (~mux4_c1sel_px2)
    mux_mux4_inst2_px2_in0 <= mux_mux3_inst2_px2_dout
    mux_mux4_inst2_px2_in1 <= ff_inst2_c1_q
    mux_mux4_inst2_px2_sel0 <= (~mux4_c1sel_px2)
    ff_inst1_c1_din <= mux_mux4_inst1_px2_dout
    ff_inst1_c1_si <= lit(0, width: 11)
    ff_inst1_c2_din <= ff_inst1_c1_q
    ff_inst1_c2_si <= lit(0, width: 11)
    ff_inst1_c3_din <= ff_inst1_c2_q
    ff_inst1_c3_si <= lit(0, width: 11)
    ff_inst2_c1_din <= mux_mux4_inst2_px2_dout
    ff_inst2_c1_si <= lit(0, width: 23)
    ff_inst2_c2_din <= ff_inst2_c1_q
    ff_inst2_c2_si <= lit(0, width: 23)
    ff_inst2_c3_din <= ff_inst2_c2_q
    ff_inst2_c3_si <= lit(0, width: 23)
    ff_inst2_c4_din <= ff_inst2_c3_q
    arbdp_inst_c4 <= ff_inst2_c4_q
    ff_inst2_c4_si <= lit(0, width: 23)
    arbdp_inst_c5 <= ff_inst2_c5_q
    ff_inst2_c5_si <= lit(0, width: 23)
    arbdp_inst_c6 <= ff_inst2_c6_q
    ff_inst2_c6_si <= lit(0, width: 23)
    arbdp_inst_c7 <= ff_inst2_c7_q
    ff_inst2_c7_si <= lit(0, width: 23)
    arbdp_inst_c8 <= ff_inst2_c8_q
    ff_inst2_c8_si <= lit(0, width: 23)
    snpq_inst_px2_2_0 <= snpq_arbdp_inst_px2[2..0]
    snpq_inst_px2_4_3 <= snpq_arbdp_inst_px2[5..4]
    snpq_inst_px2_7_5 <= snpq_arbdp_inst_px2[8..6]
    snpq_inst_px2_9_8 <= snpq_arbdp_inst_px2[10..9]
    snpq_inst_px2_12_10 <= snpq_arbdp_inst_px2[13..11]
    snpq_inst_px2_13_13 <= snpq_arbdp_inst_px2[3]
    snpq_inst_px2_19_15 <= cat(snpq_arbdp_inst_px2[15..14], snpq_arbdp_inst_px2[18..16])
    snpq_inst_px2_21_20 <= snpq_arbdp_inst_px2[20..19]
    snpq_inst_px2_22_22 <= snpq_arbdp_inst_px2[21]
    snpq_inst_px2 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(1, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 4), snpq_inst_px2_22_22, snpq_inst_px2_21_20,
      snpq_inst_px2_19_15, lit(0, width: 1), snpq_inst_px2_13_13, snpq_inst_px2_12_10,
      snpq_inst_px2_9_8, snpq_inst_px2_7_5, snpq_inst_px2_4_3, snpq_inst_px2_2_0
    )
    iq_inst_px2_19_0 <= cat(iq_arbdp_inst_px2[18..13], lit(0, width: 1), iq_arbdp_inst_px2[12..0])
    iq_inst_px2 <= cat(lit(0, width: 11), lit(0, width: 1), lit(0, width: 2), iq_inst_px2_19_0)
    fbf_inst_px2_9_8 <= l2_steering_tid[1..0]
    fbf_inst_px2_12_10 <= l2_steering_tid[4..2]
    fbf_inst_px2_26_23 <= cat(lit(0, width: 1), fbctl_arbdp_entry_px2)
    fbf_inst_px2 <= cat(
      lit(1, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), fbctl_arbdp_tecc_px2, fbf_inst_px2_26_23, lit(0, width: 1), lit(0, width: 2),
      lit(31, width: 5), lit(0, width: 1), lit(0, width: 1), fbf_inst_px2_12_10, fbf_inst_px2_9_8,
      fbctl_arbdp_way_px2, lit(0, width: 4)
    )
    mbf_inst_px2 <= cat(
      lit(0, width: 1), lit(1, width: 1), lit(0, width: 1), mbctl_arbdp_ctrue_px2,
      ff_read_mbdata_reg_inst1_q, ff_read_mbdata_reg_inst2_q
    )
    mux1_inst_px2 <= cat(mux_mux1_inst1_px2_dout, mux_mux1_inst2_px2_dout)
    mux2_inst_px2 <= cat(mux_mux2_inst1_px2_dout, mux_mux2_inst2_px2_dout)
    mux3_inst_px2 <= cat(mux_mux3_inst1_px2_dout, mux_mux3_inst2_px2_dout)
    mux4_inst_px2 <= cat(mux_mux4_inst1_px2_dout, mux_mux4_inst2_px2_dout)
    arbdp_inst_c1 <= cat(ff_inst1_c1_q, ff_inst2_c1_q)
    arbdp_inst_c2 <= cat(ff_inst1_c2_q, ff_inst2_c2_q)
    arbdp_inst_c3 <= cat(ff_inst1_c3_q, ff_inst2_c3_q)
    so <= lit(0, width: 1)
  end
end

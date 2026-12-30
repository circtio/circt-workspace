# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_iqctl.v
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

# design/sys/iop/sctag/rtl/sctag_iqctl.v:23 (fixed configuration)
class SctagIqctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_iqctl"
  end

  output :so
  output :iq_array_wr_en
  output :iq_array_wr_wl, width: 4
  output :iq_array_rd_en
  output :iq_array_rd_wl, width: 4
  output :sctag_pcx_stall_pq
  output :iq_arbctl_vld_px2
  output :pcx_sctag_atm_px2_p
  output :iqctl_sel_pcx
  output :iqctl_sel_c1
  output :iqctl_hold_rd
  output :sel_c1reg_over_iqarray
  input :rclk
  input :arst_l
  input :grst_l
  input :se
  input :si
  input :pcx_sctag_data_rdy_px1
  input :pcx_sctag_atm_px1
  input :sehold
  input :arbctl_iqsel_px2

  wire :pcx_sctag_data_rdy_px2
  wire :pcx_sctag_data_rdy_px2_d1
  wire :arbctl_iqsel_px2_d1
  wire :set_c1_reg_inst_vld
  wire :c1_reg_inst_vld
  wire :inc_wr_ptr_px2
  wire :inc_wr_ptr_c1
  wire :sel_wrptr_same
  wire :sel_wrptr_plus1
  wire :wrptr, width: 4
  wire :wrptr_plus1, width: 4
  wire :wrptr_d1, width: 4
  wire :wrptr_plus1_d1, width: 4
  wire :inc_rd_ptr_px2
  wire :rdptr, width: 4
  wire :rdptr_plus1, width: 4
  wire :rdptr_d1, width: 4
  wire :sel_qcount_plus1
  wire :sel_qcount_minus1
  wire :sel_qcount_same
  wire :que_cnt, width: 5
  wire :que_cnt_plus1, width: 5
  wire :que_cnt_minus1, width: 5
  wire :next_que_cnt, width: 5
  wire :que_cnt_0
  wire :que_cnt_0_p
  wire :que_cnt_0_n
  wire :que_cnt_1
  wire :que_cnt_1_p
  wire :que_cnt_1_n
  wire :que_cnt_1_plus
  wire :que_cnt_1_plus_p
  wire :que_cnt_1_plus_n
  wire :que_cnt_2
  wire :que_cnt_2_p
  wire :que_cnt_2_n
  wire :que_cnt_2_plus_p
  wire :que_cnt_3_p
  wire :que_cnt_11_p
  wire :que_cnt_12
  wire :que_cnt_12_p
  wire :que_cnt_12_n
  wire :que_cnt_12_plus
  wire :que_cnt_12_plus_p
  wire :que_cnt_12_plus_n
  wire :que_cnt_13_p
  wire :que_cnt_13_plus_p
  wire :set_iqctl_sel_iq
  wire :set_iqctl_sel_pcx
  wire :iqctl_sel_iq
  wire :iqctl_sel_iq_d1
  wire :iqctl_sel_iq_fe
  wire :dbb_rst_l
  wire :reset_flop_si
  wire :ff_pcx_sctag_data_rdy_px2_si
  wire :ff_pcx_sctag_data_rdy_px2_d1_si
  wire :ff_pcx_sctag_atm_px2_p_si
  wire :ff_arbctl_iqsel_px2_d1_si
  wire :ff_pcx_inst_vld_c1_si
  wire :ff_inc_wr_ptr_c1_si
  wire :mux_wrptr_dout, width: 4
  wire :mux_wrptr_in0, width: 4
  wire :mux_wrptr_sel0
  wire :ff_array_wr_ptr_plus1_q, width: 4
  wire :ff_array_wr_ptr_plus1_si, width: 4
  wire :ff_array_wr_ptr_q, width: 4
  wire :ff_array_wr_ptr_si, width: 4
  wire :mux_rdptr_dout, width: 4
  wire :mux_rdptr_sel0
  wire :ff_array_rd_ptr_q, width: 4
  wire :ff_array_rd_ptr_si, width: 4
  wire :mux_que_cnt_dout, width: 5
  wire :ff_que_cnt_q, width: 5
  wire :ff_que_cnt_si, width: 5
  wire :ff_que_cnt_0_si
  wire :ff_que_cnt_1_si
  wire :ff_que_cnt_1_plus_si
  wire :ff_que_cnt_2_si
  wire :ff_que_cnt_12_si
  wire :ff_que_cnt_12_plus_si
  wire :ff_iqctl_sel_iq_si
  wire :ff_iqctl_sel_c1_si
  wire :ff_iqctl_sel_pcx_si
  wire :ff_iqctl_sel_iq_d1_si

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_pcx_sctag_data_rdy_px2, DffS0, SIZE: 1
  port :pcx_sctag_data_rdy_px1 => [:ff_pcx_sctag_data_rdy_px2, :din]
  port :rclk => [:ff_pcx_sctag_data_rdy_px2, :clk]
  port [:ff_pcx_sctag_data_rdy_px2, :q] => :pcx_sctag_data_rdy_px2
  port :se => [:ff_pcx_sctag_data_rdy_px2, :se]
  port :ff_pcx_sctag_data_rdy_px2_si => [:ff_pcx_sctag_data_rdy_px2, :si]

  instance :ff_pcx_sctag_data_rdy_px2_d1, DffS0, SIZE: 1
  port :pcx_sctag_data_rdy_px2 => [:ff_pcx_sctag_data_rdy_px2_d1, :din]
  port :rclk => [:ff_pcx_sctag_data_rdy_px2_d1, :clk]
  port [:ff_pcx_sctag_data_rdy_px2_d1, :q] => :pcx_sctag_data_rdy_px2_d1
  port :se => [:ff_pcx_sctag_data_rdy_px2_d1, :se]
  port :ff_pcx_sctag_data_rdy_px2_d1_si => [:ff_pcx_sctag_data_rdy_px2_d1, :si]

  instance :ff_pcx_sctag_atm_px2_p, DffS0, SIZE: 1
  port :pcx_sctag_atm_px1 => [:ff_pcx_sctag_atm_px2_p, :din]
  port :rclk => [:ff_pcx_sctag_atm_px2_p, :clk]
  port [:ff_pcx_sctag_atm_px2_p, :q] => :pcx_sctag_atm_px2_p
  port :se => [:ff_pcx_sctag_atm_px2_p, :se]
  port :ff_pcx_sctag_atm_px2_p_si => [:ff_pcx_sctag_atm_px2_p, :si]

  instance :ff_arbctl_iqsel_px2_d1, DffS0, SIZE: 1
  port :arbctl_iqsel_px2 => [:ff_arbctl_iqsel_px2_d1, :din]
  port :rclk => [:ff_arbctl_iqsel_px2_d1, :clk]
  port [:ff_arbctl_iqsel_px2_d1, :q] => :arbctl_iqsel_px2_d1
  port :se => [:ff_arbctl_iqsel_px2_d1, :se]
  port :ff_arbctl_iqsel_px2_d1_si => [:ff_arbctl_iqsel_px2_d1, :si]

  instance :ff_pcx_inst_vld_c1, DffS0, SIZE: 1
  port :set_c1_reg_inst_vld => [:ff_pcx_inst_vld_c1, :din]
  port :rclk => [:ff_pcx_inst_vld_c1, :clk]
  port [:ff_pcx_inst_vld_c1, :q] => :c1_reg_inst_vld
  port :se => [:ff_pcx_inst_vld_c1, :se]
  port :ff_pcx_inst_vld_c1_si => [:ff_pcx_inst_vld_c1, :si]

  instance :ff_inc_wr_ptr_c1, DffS0, SIZE: 1
  port :inc_wr_ptr_px2 => [:ff_inc_wr_ptr_c1, :din]
  port :rclk => [:ff_inc_wr_ptr_c1, :clk]
  port [:ff_inc_wr_ptr_c1, :q] => :inc_wr_ptr_c1
  port :se => [:ff_inc_wr_ptr_c1, :se]
  port :ff_inc_wr_ptr_c1_si => [:ff_inc_wr_ptr_c1, :si]

  instance :mux_wrptr, Mux3ds92, SIZE: 4
  port [:mux_wrptr, :dout] => :mux_wrptr_dout
  port :mux_wrptr_in0 => [:mux_wrptr, :in0]
  port :wrptr_plus1_d1 => [:mux_wrptr, :in1]
  port :wrptr_d1 => [:mux_wrptr, :in2]
  port :mux_wrptr_sel0 => [:mux_wrptr, :sel0]
  port :sel_wrptr_plus1 => [:mux_wrptr, :sel1]
  port :sel_wrptr_same => [:mux_wrptr, :sel2]

  instance :ff_array_wr_ptr_plus1, DffS73, SIZE: 4
  port :wrptr_plus1 => [:ff_array_wr_ptr_plus1, :din]
  port :rclk => [:ff_array_wr_ptr_plus1, :clk]
  port [:ff_array_wr_ptr_plus1, :q] => :ff_array_wr_ptr_plus1_q
  port :se => [:ff_array_wr_ptr_plus1, :se]
  port :ff_array_wr_ptr_plus1_si => [:ff_array_wr_ptr_plus1, :si]

  instance :ff_array_wr_ptr, DffS73, SIZE: 4
  port :wrptr => [:ff_array_wr_ptr, :din]
  port :rclk => [:ff_array_wr_ptr, :clk]
  port [:ff_array_wr_ptr, :q] => :ff_array_wr_ptr_q
  port :se => [:ff_array_wr_ptr, :se]
  port :ff_array_wr_ptr_si => [:ff_array_wr_ptr, :si]

  instance :mux_rdptr, Mux2ds94, SIZE: 4
  port [:mux_rdptr, :dout] => :mux_rdptr_dout
  port :rdptr_d1 => [:mux_rdptr, :in0]
  port :rdptr_plus1 => [:mux_rdptr, :in1]
  port :mux_rdptr_sel0 => [:mux_rdptr, :sel0]
  port :inc_rd_ptr_px2 => [:mux_rdptr, :sel1]

  instance :ff_array_rd_ptr, DffrlS133, SIZE: 4
  port :rdptr => [:ff_array_rd_ptr, :din]
  port :rclk => [:ff_array_rd_ptr, :clk]
  port :dbb_rst_l => [:ff_array_rd_ptr, :rst_l]
  port [:ff_array_rd_ptr, :q] => :ff_array_rd_ptr_q
  port :se => [:ff_array_rd_ptr, :se]
  port :ff_array_rd_ptr_si => [:ff_array_rd_ptr, :si]

  instance :mux_que_cnt, Mux3ds137, SIZE: 5
  port [:mux_que_cnt, :dout] => :mux_que_cnt_dout
  port :que_cnt_plus1 => [:mux_que_cnt, :in0]
  port :que_cnt_minus1 => [:mux_que_cnt, :in1]
  port :que_cnt => [:mux_que_cnt, :in2]
  port :sel_qcount_plus1 => [:mux_que_cnt, :sel0]
  port :sel_qcount_minus1 => [:mux_que_cnt, :sel1]
  port :sel_qcount_same => [:mux_que_cnt, :sel2]

  instance :ff_que_cnt, DffrlS138, SIZE: 5
  port :next_que_cnt => [:ff_que_cnt, :din]
  port :rclk => [:ff_que_cnt, :clk]
  port :dbb_rst_l => [:ff_que_cnt, :rst_l]
  port [:ff_que_cnt, :q] => :ff_que_cnt_q
  port :se => [:ff_que_cnt, :se]
  port :ff_que_cnt_si => [:ff_que_cnt, :si]

  instance :ff_que_cnt_0, DffS0, SIZE: 1
  port :que_cnt_0_n => [:ff_que_cnt_0, :din]
  port :rclk => [:ff_que_cnt_0, :clk]
  port [:ff_que_cnt_0, :q] => :que_cnt_0
  port :se => [:ff_que_cnt_0, :se]
  port :ff_que_cnt_0_si => [:ff_que_cnt_0, :si]

  instance :ff_que_cnt_1, DffS0, SIZE: 1
  port :que_cnt_1_n => [:ff_que_cnt_1, :din]
  port :rclk => [:ff_que_cnt_1, :clk]
  port [:ff_que_cnt_1, :q] => :que_cnt_1
  port :se => [:ff_que_cnt_1, :se]
  port :ff_que_cnt_1_si => [:ff_que_cnt_1, :si]

  instance :ff_que_cnt_1_plus, DffS0, SIZE: 1
  port :que_cnt_1_plus_n => [:ff_que_cnt_1_plus, :din]
  port :rclk => [:ff_que_cnt_1_plus, :clk]
  port [:ff_que_cnt_1_plus, :q] => :que_cnt_1_plus
  port :se => [:ff_que_cnt_1_plus, :se]
  port :ff_que_cnt_1_plus_si => [:ff_que_cnt_1_plus, :si]

  instance :ff_que_cnt_2, DffS0, SIZE: 1
  port :que_cnt_2_n => [:ff_que_cnt_2, :din]
  port :rclk => [:ff_que_cnt_2, :clk]
  port [:ff_que_cnt_2, :q] => :que_cnt_2
  port :se => [:ff_que_cnt_2, :se]
  port :ff_que_cnt_2_si => [:ff_que_cnt_2, :si]

  instance :ff_que_cnt_12, DffS0, SIZE: 1
  port :que_cnt_12_n => [:ff_que_cnt_12, :din]
  port :rclk => [:ff_que_cnt_12, :clk]
  port [:ff_que_cnt_12, :q] => :que_cnt_12
  port :se => [:ff_que_cnt_12, :se]
  port :ff_que_cnt_12_si => [:ff_que_cnt_12, :si]

  instance :ff_que_cnt_12_plus, DffS0, SIZE: 1
  port :que_cnt_12_plus_n => [:ff_que_cnt_12_plus, :din]
  port :rclk => [:ff_que_cnt_12_plus, :clk]
  port [:ff_que_cnt_12_plus, :q] => :que_cnt_12_plus
  port :se => [:ff_que_cnt_12_plus, :se]
  port :ff_que_cnt_12_plus_si => [:ff_que_cnt_12_plus, :si]

  instance :ff_iqctl_sel_iq, DffS0, SIZE: 1
  port :set_iqctl_sel_iq => [:ff_iqctl_sel_iq, :din]
  port :rclk => [:ff_iqctl_sel_iq, :clk]
  port [:ff_iqctl_sel_iq, :q] => :iqctl_sel_iq
  port :se => [:ff_iqctl_sel_iq, :se]
  port :ff_iqctl_sel_iq_si => [:ff_iqctl_sel_iq, :si]

  instance :ff_iqctl_sel_c1, DffS0, SIZE: 1
  port :set_c1_reg_inst_vld => [:ff_iqctl_sel_c1, :din]
  port :rclk => [:ff_iqctl_sel_c1, :clk]
  port [:ff_iqctl_sel_c1, :q] => :iqctl_sel_c1
  port :se => [:ff_iqctl_sel_c1, :se]
  port :ff_iqctl_sel_c1_si => [:ff_iqctl_sel_c1, :si]

  instance :ff_iqctl_sel_pcx, DffS0, SIZE: 1
  port :set_iqctl_sel_pcx => [:ff_iqctl_sel_pcx, :din]
  port :rclk => [:ff_iqctl_sel_pcx, :clk]
  port [:ff_iqctl_sel_pcx, :q] => :iqctl_sel_pcx
  port :se => [:ff_iqctl_sel_pcx, :se]
  port :ff_iqctl_sel_pcx_si => [:ff_iqctl_sel_pcx, :si]

  instance :ff_iqctl_sel_iq_d1, DffS0, SIZE: 1
  port :iqctl_sel_iq => [:ff_iqctl_sel_iq_d1, :din]
  port :rclk => [:ff_iqctl_sel_iq_d1, :clk]
  port [:ff_iqctl_sel_iq_d1, :q] => :iqctl_sel_iq_d1
  port :se => [:ff_iqctl_sel_iq_d1, :se]
  port :ff_iqctl_sel_iq_d1_si => [:ff_iqctl_sel_iq_d1, :si]

  behavior do
    _set_c1_reg_inst_vld_1 = ((((que_cnt_0 | (que_cnt_1 & sel_qcount_minus1)) & (~c1_reg_inst_vld)) & pcx_sctag_data_rdy_px2) & (~arbctl_iqsel_px2))
    _set_c1_reg_inst_vld_2 = ((c1_reg_inst_vld | ((que_cnt_1 & (~sel_qcount_minus1)) & (~sel_qcount_plus1))) | (que_cnt_2 & sel_qcount_minus1))
    set_c1_reg_inst_vld <= (_set_c1_reg_inst_vld_1 | ((_set_c1_reg_inst_vld_2 & pcx_sctag_data_rdy_px2) & arbctl_iqsel_px2))
    inc_wr_ptr_px2 <= (pcx_sctag_data_rdy_px2 & ((~arbctl_iqsel_px2) | (((~que_cnt_0) & (~(que_cnt_1 & sel_qcount_minus1))) | c1_reg_inst_vld)))
    sel_wrptr_plus1 <= (dbb_rst_l & inc_wr_ptr_c1)
    sel_wrptr_same <= (dbb_rst_l & (~inc_wr_ptr_c1))
    wrptr_plus1 <= (wrptr + lit(1, width: 4)).resize(4)
    iq_array_wr_en <= pcx_sctag_data_rdy_px2
    iq_array_wr_wl <= wrptr
    iq_array_rd_en <= iq_arbctl_vld_px2
    iq_array_rd_wl <= rdptr
    inc_rd_ptr_px2 <= ((c1_reg_inst_vld | ((que_cnt_1 & sel_qcount_plus1) & arbctl_iqsel_px2)) | ((que_cnt_1_plus & (~(que_cnt_2 & sel_qcount_minus1))) & arbctl_iqsel_px2))
    rdptr_plus1 <= (rdptr_d1 + lit(1, width: 4)).resize(4)
    sel_qcount_plus1 <= (pcx_sctag_data_rdy_px2_d1 & (~arbctl_iqsel_px2_d1))
    sel_qcount_minus1 <= ((~pcx_sctag_data_rdy_px2_d1) & arbctl_iqsel_px2_d1)
    sel_qcount_same <= (~(sel_qcount_plus1 | sel_qcount_minus1))
    que_cnt_plus1 <= (que_cnt + lit(1, width: 5)).resize(5)
    que_cnt_minus1 <= (que_cnt - lit(1, width: 5))
    que_cnt_0_p <= (~reduce_or(que_cnt))
    que_cnt_1_p <= ((~que_cnt_1_plus) & que_cnt[0])
    que_cnt_1_plus_p <= reduce_or(que_cnt[4..1])
    que_cnt_2_p <= ((~(reduce_or(que_cnt[4..2]) | que_cnt[0])) & que_cnt[1])
    que_cnt_2_plus_p <= (reduce_or(que_cnt[4..2]) | reduce_and(que_cnt[1..0]))
    que_cnt_3_p <= ((~reduce_or(que_cnt[4..2])) & reduce_and(que_cnt[1..0]))
    que_cnt_11_p <= (que_cnt == lit(11, width: 5))
    que_cnt_12_p <= (que_cnt == lit(12, width: 5))
    que_cnt_12_plus_p <= (que_cnt > lit(12, width: 5))
    que_cnt_13_p <= (que_cnt == lit(13, width: 5))
    que_cnt_13_plus_p <= (que_cnt > lit(13, width: 5))
    que_cnt_0_n <= ((que_cnt_0_p & sel_qcount_same) | (que_cnt_1_p & sel_qcount_minus1))
    que_cnt_1_n <= (((que_cnt_1_p & sel_qcount_same) | (que_cnt_0_p & sel_qcount_plus1)) | (que_cnt_2_p & sel_qcount_minus1))
    que_cnt_1_plus_n <= (((que_cnt_1_plus_p & (sel_qcount_same | sel_qcount_plus1)) | (que_cnt_1_p & sel_qcount_plus1)) | (que_cnt_2_plus_p & sel_qcount_minus1))
    que_cnt_2_n <= (((que_cnt_2_p & sel_qcount_same) | (que_cnt_1_p & sel_qcount_plus1)) | (que_cnt_3_p & sel_qcount_minus1))
    que_cnt_12_n <= (((que_cnt_12_p & sel_qcount_same) | (que_cnt_11_p & sel_qcount_plus1)) | (que_cnt_13_p & sel_qcount_minus1))
    _que_cnt_12_plus_n_3 = ((que_cnt_12_plus_p & (sel_qcount_same | sel_qcount_plus1)) | (que_cnt_12_p & sel_qcount_plus1))
    que_cnt_12_plus_n <= (_que_cnt_12_plus_n_3 | (que_cnt_13_plus_p & sel_qcount_minus1))
    sel_c1reg_over_iqarray <= ((wrptr_d1 == rdptr_d1) & (~sehold))
    set_iqctl_sel_iq <= ((~set_c1_reg_inst_vld) & (que_cnt_1_plus_n | (que_cnt_1_n & (~arbctl_iqsel_px2))))
    set_iqctl_sel_pcx <= ((~set_iqctl_sel_iq) & (~set_c1_reg_inst_vld))
    iqctl_sel_iq_fe <= (iqctl_sel_iq_d1 & (~iqctl_sel_iq))
    iqctl_hold_rd <= ((iqctl_sel_iq & (~arbctl_iqsel_px2)) & (~iqctl_sel_iq_fe))
    sctag_pcx_stall_pq <= (que_cnt_12_plus | (que_cnt_12 & (pcx_sctag_data_rdy_px2_d1 & (~arbctl_iqsel_px2_d1))))
    iq_arbctl_vld_px2 <= ((pcx_sctag_data_rdy_px2 | c1_reg_inst_vld) | (que_cnt_1_plus | (que_cnt_1 & (~sel_qcount_minus1))))
    reset_flop_si <= lit(0, width: 1)
    ff_pcx_sctag_data_rdy_px2_si <= lit(0, width: 1)
    ff_pcx_sctag_data_rdy_px2_d1_si <= lit(0, width: 1)
    ff_pcx_sctag_atm_px2_p_si <= lit(0, width: 1)
    ff_arbctl_iqsel_px2_d1_si <= lit(0, width: 1)
    ff_pcx_inst_vld_c1_si <= lit(0, width: 1)
    ff_inc_wr_ptr_c1_si <= lit(0, width: 1)
    wrptr <= mux_wrptr_dout
    mux_wrptr_in0 <= lit(0, width: 4)
    mux_wrptr_sel0 <= (~dbb_rst_l)
    wrptr_plus1_d1 <= ff_array_wr_ptr_plus1_q
    ff_array_wr_ptr_plus1_si <= lit(0, width: 4)
    wrptr_d1 <= ff_array_wr_ptr_q
    ff_array_wr_ptr_si <= lit(0, width: 4)
    rdptr <= mux_rdptr_dout
    mux_rdptr_sel0 <= (~inc_rd_ptr_px2)
    rdptr_d1 <= ff_array_rd_ptr_q
    ff_array_rd_ptr_si <= lit(0, width: 4)
    next_que_cnt <= mux_que_cnt_dout
    que_cnt <= ff_que_cnt_q
    ff_que_cnt_si <= lit(0, width: 5)
    ff_que_cnt_0_si <= lit(0, width: 1)
    ff_que_cnt_1_si <= lit(0, width: 1)
    ff_que_cnt_1_plus_si <= lit(0, width: 1)
    ff_que_cnt_2_si <= lit(0, width: 1)
    ff_que_cnt_12_si <= lit(0, width: 1)
    ff_que_cnt_12_plus_si <= lit(0, width: 1)
    ff_iqctl_sel_iq_si <= lit(0, width: 1)
    ff_iqctl_sel_c1_si <= lit(0, width: 1)
    ff_iqctl_sel_pcx_si <= lit(0, width: 1)
    ff_iqctl_sel_iq_d1_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end

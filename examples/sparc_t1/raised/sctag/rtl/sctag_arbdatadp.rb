# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_arbdatadp.v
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

# design/sys/iop/sctag/rtl/sctag_arbdatadp.v:45 (fixed configuration)
class SctagArbdatadp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_arbdatadp"
  end

  output :so
  output :arbdp_oqdp_int_ret_c7, width: 18
  output :arbdp_store_data_c2, width: 78
  output :arbdata_wr_data_c2, width: 34
  output :mbdata_inst_data_c8, width: 64
  output :csr_inst_wr_data_c8, width: 64
  output :csr_bist_wr_data_c8, width: 7
  output :word_lower_cmp_c8
  output :word_upper_cmp_c8
  input :iq_arbdp_data_px2, width: 64
  input :snpq_arbdp_data_px2, width: 64
  input :mb_data_read_data, width: 64
  input :mbctl_arb_l2rd_en
  input :mux2_snpsel_px2
  input :mux3_bufsel_px2
  input :mux4_c1sel_px2
  input :arbctl_decc_data_sel_c9
  input :bist_or_diag_acc_c1
  input :arbdp_poison_c1
  input :bist_data_data_c1, width: 8
  input :bist_data_enable_c1
  input :deccdp_arbdp_data_c8, width: 64
  input :dword_mask_c8, width: 8
  input :rclk
  input :si
  input :se

  wire :arbdp_mux0_data_px2, width: 64
  wire :arbdp_mux1_data_px2, width: 64
  wire :arbdp_mux2_data_px2, width: 64
  wire :arbdp_inst_data_c1, width: 64
  wire :arbdp_inst_data_c2, width: 64
  wire :arbdp_inst_ecc_c1, width: 14
  wire :arbdp_inst_ecc_c2, width: 14
  wire :arbdp_inst_data_c3, width: 64
  wire :arbdp_inst_data_c4, width: 64
  wire :arbdp_inst_data_c5, width: 64
  wire :arbdp_inst_data_c6, width: 64
  wire :arbdp_inst_data_c7, width: 64
  wire :arbdp_inst_data_c8, width: 64
  wire :arbdp_bist_data_c1, width: 78
  wire :bist_or_diag_data_c1, width: 64
  wire :store_data_c1, width: 64
  wire :bist_or_diag_ecc_c1, width: 14
  wire :postecc_data_c1, width: 64
  wire :poison_data_c1, width: 64
  wire :arbdp_wr_data_c1, width: 64
  wire :arbdp_wr_data_c2, width: 64
  wire :arbdp_wr_ecc_c1, width: 14
  wire :deccdp_data_c9, width: 64
  wire :mbf_data_px2, width: 64
  wire :en_clk_mbdata
  wire :poison_qual_c1
  wire :clk_buf_mbdata_enb_l
  wire :clk_buf_mbdata_tmb_l
  wire :ff_read_mbdata_reg_q, width: 64
  wire :ff_read_mbdata_reg_si, width: 64
  wire :mux0_data_px_dout, width: 64
  wire :mux0_data_px_sel0
  wire :mux1_data_px_dout, width: 64
  wire :mux1_data_px_sel1
  wire :mux2_instr_px_dout, width: 64
  wire :mux2_instr_px_sel0
  wire :ff_data_c1_q, width: 64
  wire :ff_data_c1_si, width: 64
  wire :ff_deccdp_data_c9_q, width: 64
  wire :ff_deccdp_data_c9_si, width: 64
  wire :mux_store_data_c1_dout, width: 64
  wire :mux_store_data_c1_sel1
  wire :ecc_bit31to0_dout, width: 32
  wire :ecc_bit31to0_parity, width: 7
  wire :ecc_bit31to0_din, width: 32
  wire :ecc_bit63to32_dout, width: 32
  wire :ecc_bit63to32_parity, width: 7
  wire :ecc_bit63to32_din, width: 32
  wire :mux1_bist_diag_data_c1_dout, width: 32
  wire :mux1_bist_diag_data_c1_in0, width: 32
  wire :mux1_bist_diag_data_c1_in1, width: 32
  wire :mux1_bist_diag_data_c1_sel1
  wire :mux_wr_data_c1_63to32_dout, width: 32
  wire :mux_wr_data_c1_63to32_in0, width: 32
  wire :mux_wr_data_c1_63to32_in1, width: 32
  wire :mux_wr_data_c1_63to32_sel0
  wire :ff_data31to0_c2_din, width: 32
  wire :ff_data31to0_c2_q, width: 32
  wire :ff_data31to0_c2_si, width: 32
  wire :mux2_bist_diag_data_c1_dout, width: 32
  wire :mux2_bist_diag_data_c1_in0, width: 32
  wire :mux2_bist_diag_data_c1_in1, width: 32
  wire :mux2_bist_diag_data_c1_sel1
  wire :mux_wr_data_c1_dout, width: 32
  wire :mux_wr_data_c1_in0, width: 32
  wire :mux_wr_data_c1_in1, width: 32
  wire :mux_wr_data_c1_sel0
  wire :ff_data63to32_c2_din, width: 32
  wire :ff_data63to32_c2_q, width: 32
  wire :ff_data63to32_c2_si, width: 32
  wire :mux1_bist_diag_ecc_c1_dout, width: 7
  wire :mux1_bist_diag_ecc_c1_in0, width: 7
  wire :mux1_bist_diag_ecc_c1_in1, width: 7
  wire :mux1_bist_diag_ecc_c1_sel1
  wire :mux_wr_ecc0to6_c1_dout, width: 7
  wire :mux_wr_ecc0to6_c1_in0, width: 7
  wire :mux_wr_ecc0to6_c1_in1, width: 7
  wire :mux_wr_ecc0to6_c1_sel0
  wire :ff_ecc0to6_c2_din, width: 7
  wire :ff_ecc0to6_c2_q, width: 7
  wire :ff_ecc0to6_c2_si, width: 7
  wire :mux2_bist_diag_ecc_c1_dout, width: 7
  wire :mux2_bist_diag_ecc_c1_in0, width: 7
  wire :mux2_bist_diag_ecc_c1_in1, width: 7
  wire :mux2_bist_diag_ecc_c1_sel1
  wire :mux_wr_ecc7to13_c2_dout, width: 7
  wire :mux_wr_ecc7to13_c2_in0, width: 7
  wire :mux_wr_ecc7to13_c2_in1, width: 7
  wire :mux_wr_ecc7to13_c2_sel0
  wire :ff_ecc7to13_c2_din, width: 7
  wire :ff_ecc7to13_c2_q, width: 7
  wire :ff_ecc7to13_c2_si, width: 7
  wire :ff_data_c2_q, width: 64
  wire :ff_data_c2_si, width: 64
  wire :ff_data_c3_q, width: 64
  wire :ff_data_c3_si, width: 64
  wire :ff_data_c4_q, width: 64
  wire :ff_data_c4_si, width: 64
  wire :ff_data_c5_q, width: 64
  wire :ff_data_c5_si, width: 64
  wire :ff_data_c6_q, width: 64
  wire :ff_data_c6_si, width: 64
  wire :ff_data_c7_q, width: 64
  wire :ff_data_c7_si, width: 64
  wire :ff_data_c8_q, width: 64
  wire :ff_data_c8_si, width: 64
  wire :mux0_data_c6_dout, width: 8
  wire :mux0_data_c6_in0, width: 8
  wire :mux0_data_c6_in1, width: 8
  wire :mux0_data_c6_sel0
  wire :mux0_data_c6_sel1
  wire :mux1_data_c6_dout, width: 8
  wire :mux1_data_c6_in0, width: 8
  wire :mux1_data_c6_in1, width: 8
  wire :mux1_data_c6_sel0
  wire :mux1_data_c6_sel1
  wire :mux2_data_c6_dout, width: 8
  wire :mux2_data_c6_in0, width: 8
  wire :mux2_data_c6_in1, width: 8
  wire :mux2_data_c6_sel0
  wire :mux2_data_c6_sel1
  wire :mux3_data_c6_dout, width: 8
  wire :mux3_data_c6_in0, width: 8
  wire :mux3_data_c6_in1, width: 8
  wire :mux3_data_c6_sel0
  wire :mux3_data_c6_sel1
  wire :mux4_data_c6_dout, width: 8
  wire :mux4_data_c6_in0, width: 8
  wire :mux4_data_c6_in1, width: 8
  wire :mux4_data_c6_sel0
  wire :mux4_data_c6_sel1
  wire :mux5_data_c6_dout, width: 8
  wire :mux5_data_c6_in0, width: 8
  wire :mux5_data_c6_in1, width: 8
  wire :mux5_data_c6_sel0
  wire :mux5_data_c6_sel1
  wire :mux6_data_c6_dout, width: 8
  wire :mux6_data_c6_in0, width: 8
  wire :mux6_data_c6_in1, width: 8
  wire :mux6_data_c6_sel0
  wire :mux6_data_c6_sel1
  wire :mux7_data_c6_dout, width: 8
  wire :mux7_data_c6_in0, width: 8
  wire :mux7_data_c6_in1, width: 8
  wire :mux7_data_c6_sel0
  wire :mux7_data_c6_sel1
  wire :arbdp_bist_data_c1_38_0, width: 39
  wire :arbdp_bist_data_c1_77_39, width: 39
  wire :poison_data_c1_31_0, width: 32
  wire :poison_data_c1_63_32, width: 32

  instance :clk_buf_mbdata, ClkenBuf
  port [:clk_buf_mbdata, :clk] => :en_clk_mbdata
  port :rclk => [:clk_buf_mbdata, :rclk]
  port :clk_buf_mbdata_enb_l => [:clk_buf_mbdata, :enb_l]
  port :clk_buf_mbdata_tmb_l => [:clk_buf_mbdata, :tmb_l]

  instance :ff_read_mbdata_reg, DffS79, SIZE: 64
  port :mb_data_read_data => [:ff_read_mbdata_reg, :din]
  port :en_clk_mbdata => [:ff_read_mbdata_reg, :clk]
  port [:ff_read_mbdata_reg, :q] => :ff_read_mbdata_reg_q
  port :se => [:ff_read_mbdata_reg, :se]
  port :ff_read_mbdata_reg_si => [:ff_read_mbdata_reg, :si]

  instance :mux0_data_px, Mux2ds118, SIZE: 64
  port [:mux0_data_px, :dout] => :mux0_data_px_dout
  port :mbf_data_px2 => [:mux0_data_px, :in0]
  port :snpq_arbdp_data_px2 => [:mux0_data_px, :in1]
  port :mux0_data_px_sel0 => [:mux0_data_px, :sel0]
  port :mux2_snpsel_px2 => [:mux0_data_px, :sel1]

  instance :mux1_data_px, Mux2ds118, SIZE: 64
  port [:mux1_data_px, :dout] => :mux1_data_px_dout
  port :arbdp_mux0_data_px2 => [:mux1_data_px, :in0]
  port :iq_arbdp_data_px2 => [:mux1_data_px, :in1]
  port :mux3_bufsel_px2 => [:mux1_data_px, :sel0]
  port :mux1_data_px_sel1 => [:mux1_data_px, :sel1]

  instance :mux2_instr_px, Mux2ds118, SIZE: 64
  port [:mux2_instr_px, :dout] => :mux2_instr_px_dout
  port :arbdp_mux1_data_px2 => [:mux2_instr_px, :in0]
  port :arbdp_inst_data_c1 => [:mux2_instr_px, :in1]
  port :mux2_instr_px_sel0 => [:mux2_instr_px, :sel0]
  port :mux4_c1sel_px2 => [:mux2_instr_px, :sel1]

  instance :ff_data_c1, DffS79, SIZE: 64
  port :arbdp_mux2_data_px2 => [:ff_data_c1, :din]
  port :rclk => [:ff_data_c1, :clk]
  port [:ff_data_c1, :q] => :ff_data_c1_q
  port :se => [:ff_data_c1, :se]
  port :ff_data_c1_si => [:ff_data_c1, :si]

  instance :ff_deccdp_data_c9, DffS79, SIZE: 64
  port :deccdp_arbdp_data_c8 => [:ff_deccdp_data_c9, :din]
  port :rclk => [:ff_deccdp_data_c9, :clk]
  port [:ff_deccdp_data_c9, :q] => :ff_deccdp_data_c9_q
  port :se => [:ff_deccdp_data_c9, :se]
  port :ff_deccdp_data_c9_si => [:ff_deccdp_data_c9, :si]

  instance :mux_store_data_c1, Mux2ds118, SIZE: 64
  port [:mux_store_data_c1, :dout] => :mux_store_data_c1_dout
  port :deccdp_data_c9 => [:mux_store_data_c1, :in0]
  port :arbdp_inst_data_c1 => [:mux_store_data_c1, :in1]
  port :arbctl_decc_data_sel_c9 => [:mux_store_data_c1, :sel0]
  port :mux_store_data_c1_sel1 => [:mux_store_data_c1, :sel1]

  instance :ecc_bit31to0, ZzeccSctagPgen32b
  port [:ecc_bit31to0, :dout] => :ecc_bit31to0_dout
  port [:ecc_bit31to0, :parity] => :ecc_bit31to0_parity
  port :ecc_bit31to0_din => [:ecc_bit31to0, :din]

  instance :ecc_bit63to32, ZzeccSctagPgen32b
  port [:ecc_bit63to32, :dout] => :ecc_bit63to32_dout
  port [:ecc_bit63to32, :parity] => :ecc_bit63to32_parity
  port :ecc_bit63to32_din => [:ecc_bit63to32, :din]

  instance :mux1_bist_diag_data_c1, Mux2ds75, SIZE: 32
  port [:mux1_bist_diag_data_c1, :dout] => :mux1_bist_diag_data_c1_dout
  port :mux1_bist_diag_data_c1_in0 => [:mux1_bist_diag_data_c1, :in0]
  port :mux1_bist_diag_data_c1_in1 => [:mux1_bist_diag_data_c1, :in1]
  port :bist_data_enable_c1 => [:mux1_bist_diag_data_c1, :sel0]
  port :mux1_bist_diag_data_c1_sel1 => [:mux1_bist_diag_data_c1, :sel1]

  instance :mux_wr_data_c1_63to32, Mux2ds75, SIZE: 32
  port [:mux_wr_data_c1_63to32, :dout] => :mux_wr_data_c1_63to32_dout
  port :mux_wr_data_c1_63to32_in0 => [:mux_wr_data_c1_63to32, :in0]
  port :mux_wr_data_c1_63to32_in1 => [:mux_wr_data_c1_63to32, :in1]
  port :mux_wr_data_c1_63to32_sel0 => [:mux_wr_data_c1_63to32, :sel0]
  port :bist_or_diag_acc_c1 => [:mux_wr_data_c1_63to32, :sel1]

  instance :ff_data31to0_c2, DffS3, SIZE: 32
  port :ff_data31to0_c2_din => [:ff_data31to0_c2, :din]
  port :rclk => [:ff_data31to0_c2, :clk]
  port [:ff_data31to0_c2, :q] => :ff_data31to0_c2_q
  port :se => [:ff_data31to0_c2, :se]
  port :ff_data31to0_c2_si => [:ff_data31to0_c2, :si]

  instance :mux2_bist_diag_data_c1, Mux2ds75, SIZE: 32
  port [:mux2_bist_diag_data_c1, :dout] => :mux2_bist_diag_data_c1_dout
  port :mux2_bist_diag_data_c1_in0 => [:mux2_bist_diag_data_c1, :in0]
  port :mux2_bist_diag_data_c1_in1 => [:mux2_bist_diag_data_c1, :in1]
  port :bist_data_enable_c1 => [:mux2_bist_diag_data_c1, :sel0]
  port :mux2_bist_diag_data_c1_sel1 => [:mux2_bist_diag_data_c1, :sel1]

  instance :mux_wr_data_c1, Mux2ds75, SIZE: 32
  port [:mux_wr_data_c1, :dout] => :mux_wr_data_c1_dout
  port :mux_wr_data_c1_in0 => [:mux_wr_data_c1, :in0]
  port :mux_wr_data_c1_in1 => [:mux_wr_data_c1, :in1]
  port :mux_wr_data_c1_sel0 => [:mux_wr_data_c1, :sel0]
  port :bist_or_diag_acc_c1 => [:mux_wr_data_c1, :sel1]

  instance :ff_data63to32_c2, DffS3, SIZE: 32
  port :ff_data63to32_c2_din => [:ff_data63to32_c2, :din]
  port :rclk => [:ff_data63to32_c2, :clk]
  port [:ff_data63to32_c2, :q] => :ff_data63to32_c2_q
  port :se => [:ff_data63to32_c2, :se]
  port :ff_data63to32_c2_si => [:ff_data63to32_c2, :si]

  instance :mux1_bist_diag_ecc_c1, Mux2ds119, SIZE: 7
  port [:mux1_bist_diag_ecc_c1, :dout] => :mux1_bist_diag_ecc_c1_dout
  port :mux1_bist_diag_ecc_c1_in0 => [:mux1_bist_diag_ecc_c1, :in0]
  port :mux1_bist_diag_ecc_c1_in1 => [:mux1_bist_diag_ecc_c1, :in1]
  port :bist_data_enable_c1 => [:mux1_bist_diag_ecc_c1, :sel0]
  port :mux1_bist_diag_ecc_c1_sel1 => [:mux1_bist_diag_ecc_c1, :sel1]

  instance :mux_wr_ecc0to6_c1, Mux2ds119, SIZE: 7
  port [:mux_wr_ecc0to6_c1, :dout] => :mux_wr_ecc0to6_c1_dout
  port :mux_wr_ecc0to6_c1_in0 => [:mux_wr_ecc0to6_c1, :in0]
  port :mux_wr_ecc0to6_c1_in1 => [:mux_wr_ecc0to6_c1, :in1]
  port :mux_wr_ecc0to6_c1_sel0 => [:mux_wr_ecc0to6_c1, :sel0]
  port :bist_or_diag_acc_c1 => [:mux_wr_ecc0to6_c1, :sel1]

  instance :ff_ecc0to6_c2, DffS120, SIZE: 7
  port :ff_ecc0to6_c2_din => [:ff_ecc0to6_c2, :din]
  port :rclk => [:ff_ecc0to6_c2, :clk]
  port [:ff_ecc0to6_c2, :q] => :ff_ecc0to6_c2_q
  port :se => [:ff_ecc0to6_c2, :se]
  port :ff_ecc0to6_c2_si => [:ff_ecc0to6_c2, :si]

  instance :mux2_bist_diag_ecc_c1, Mux2ds119, SIZE: 7
  port [:mux2_bist_diag_ecc_c1, :dout] => :mux2_bist_diag_ecc_c1_dout
  port :mux2_bist_diag_ecc_c1_in0 => [:mux2_bist_diag_ecc_c1, :in0]
  port :mux2_bist_diag_ecc_c1_in1 => [:mux2_bist_diag_ecc_c1, :in1]
  port :bist_data_enable_c1 => [:mux2_bist_diag_ecc_c1, :sel0]
  port :mux2_bist_diag_ecc_c1_sel1 => [:mux2_bist_diag_ecc_c1, :sel1]

  instance :mux_wr_ecc7to13_c2, Mux2ds119, SIZE: 7
  port [:mux_wr_ecc7to13_c2, :dout] => :mux_wr_ecc7to13_c2_dout
  port :mux_wr_ecc7to13_c2_in0 => [:mux_wr_ecc7to13_c2, :in0]
  port :mux_wr_ecc7to13_c2_in1 => [:mux_wr_ecc7to13_c2, :in1]
  port :mux_wr_ecc7to13_c2_sel0 => [:mux_wr_ecc7to13_c2, :sel0]
  port :bist_or_diag_acc_c1 => [:mux_wr_ecc7to13_c2, :sel1]

  instance :ff_ecc7to13_c2, DffS120, SIZE: 7
  port :ff_ecc7to13_c2_din => [:ff_ecc7to13_c2, :din]
  port :rclk => [:ff_ecc7to13_c2, :clk]
  port [:ff_ecc7to13_c2, :q] => :ff_ecc7to13_c2_q
  port :se => [:ff_ecc7to13_c2, :se]
  port :ff_ecc7to13_c2_si => [:ff_ecc7to13_c2, :si]

  instance :ff_data_c2, DffS79, SIZE: 64
  port :arbdp_inst_data_c1 => [:ff_data_c2, :din]
  port :rclk => [:ff_data_c2, :clk]
  port [:ff_data_c2, :q] => :ff_data_c2_q
  port :se => [:ff_data_c2, :se]
  port :ff_data_c2_si => [:ff_data_c2, :si]

  instance :ff_data_c3, DffS79, SIZE: 64
  port :arbdp_inst_data_c2 => [:ff_data_c3, :din]
  port :rclk => [:ff_data_c3, :clk]
  port [:ff_data_c3, :q] => :ff_data_c3_q
  port :se => [:ff_data_c3, :se]
  port :ff_data_c3_si => [:ff_data_c3, :si]

  instance :ff_data_c4, DffS79, SIZE: 64
  port :arbdp_inst_data_c3 => [:ff_data_c4, :din]
  port :rclk => [:ff_data_c4, :clk]
  port [:ff_data_c4, :q] => :ff_data_c4_q
  port :se => [:ff_data_c4, :se]
  port :ff_data_c4_si => [:ff_data_c4, :si]

  instance :ff_data_c5, DffS79, SIZE: 64
  port :arbdp_inst_data_c4 => [:ff_data_c5, :din]
  port :rclk => [:ff_data_c5, :clk]
  port [:ff_data_c5, :q] => :ff_data_c5_q
  port :se => [:ff_data_c5, :se]
  port :ff_data_c5_si => [:ff_data_c5, :si]

  instance :ff_data_c6, DffS79, SIZE: 64
  port :arbdp_inst_data_c5 => [:ff_data_c6, :din]
  port :rclk => [:ff_data_c6, :clk]
  port [:ff_data_c6, :q] => :ff_data_c6_q
  port :se => [:ff_data_c6, :se]
  port :ff_data_c6_si => [:ff_data_c6, :si]

  instance :ff_data_c7, DffS79, SIZE: 64
  port :arbdp_inst_data_c6 => [:ff_data_c7, :din]
  port :rclk => [:ff_data_c7, :clk]
  port [:ff_data_c7, :q] => :ff_data_c7_q
  port :se => [:ff_data_c7, :se]
  port :ff_data_c7_si => [:ff_data_c7, :si]

  instance :ff_data_c8, DffS79, SIZE: 64
  port :arbdp_inst_data_c7 => [:ff_data_c8, :din]
  port :rclk => [:ff_data_c8, :clk]
  port [:ff_data_c8, :q] => :ff_data_c8_q
  port :se => [:ff_data_c8, :se]
  port :ff_data_c8_si => [:ff_data_c8, :si]

  instance :mux0_data_c6, Mux2ds121, SIZE: 8
  port [:mux0_data_c6, :dout] => :mux0_data_c6_dout
  port :mux0_data_c6_in0 => [:mux0_data_c6, :in0]
  port :mux0_data_c6_in1 => [:mux0_data_c6, :in1]
  port :mux0_data_c6_sel0 => [:mux0_data_c6, :sel0]
  port :mux0_data_c6_sel1 => [:mux0_data_c6, :sel1]

  instance :mux1_data_c6, Mux2ds121, SIZE: 8
  port [:mux1_data_c6, :dout] => :mux1_data_c6_dout
  port :mux1_data_c6_in0 => [:mux1_data_c6, :in0]
  port :mux1_data_c6_in1 => [:mux1_data_c6, :in1]
  port :mux1_data_c6_sel0 => [:mux1_data_c6, :sel0]
  port :mux1_data_c6_sel1 => [:mux1_data_c6, :sel1]

  instance :mux2_data_c6, Mux2ds121, SIZE: 8
  port [:mux2_data_c6, :dout] => :mux2_data_c6_dout
  port :mux2_data_c6_in0 => [:mux2_data_c6, :in0]
  port :mux2_data_c6_in1 => [:mux2_data_c6, :in1]
  port :mux2_data_c6_sel0 => [:mux2_data_c6, :sel0]
  port :mux2_data_c6_sel1 => [:mux2_data_c6, :sel1]

  instance :mux3_data_c6, Mux2ds121, SIZE: 8
  port [:mux3_data_c6, :dout] => :mux3_data_c6_dout
  port :mux3_data_c6_in0 => [:mux3_data_c6, :in0]
  port :mux3_data_c6_in1 => [:mux3_data_c6, :in1]
  port :mux3_data_c6_sel0 => [:mux3_data_c6, :sel0]
  port :mux3_data_c6_sel1 => [:mux3_data_c6, :sel1]

  instance :mux4_data_c6, Mux2ds121, SIZE: 8
  port [:mux4_data_c6, :dout] => :mux4_data_c6_dout
  port :mux4_data_c6_in0 => [:mux4_data_c6, :in0]
  port :mux4_data_c6_in1 => [:mux4_data_c6, :in1]
  port :mux4_data_c6_sel0 => [:mux4_data_c6, :sel0]
  port :mux4_data_c6_sel1 => [:mux4_data_c6, :sel1]

  instance :mux5_data_c6, Mux2ds121, SIZE: 8
  port [:mux5_data_c6, :dout] => :mux5_data_c6_dout
  port :mux5_data_c6_in0 => [:mux5_data_c6, :in0]
  port :mux5_data_c6_in1 => [:mux5_data_c6, :in1]
  port :mux5_data_c6_sel0 => [:mux5_data_c6, :sel0]
  port :mux5_data_c6_sel1 => [:mux5_data_c6, :sel1]

  instance :mux6_data_c6, Mux2ds121, SIZE: 8
  port [:mux6_data_c6, :dout] => :mux6_data_c6_dout
  port :mux6_data_c6_in0 => [:mux6_data_c6, :in0]
  port :mux6_data_c6_in1 => [:mux6_data_c6, :in1]
  port :mux6_data_c6_sel0 => [:mux6_data_c6, :sel0]
  port :mux6_data_c6_sel1 => [:mux6_data_c6, :sel1]

  instance :mux7_data_c6, Mux2ds121, SIZE: 8
  port [:mux7_data_c6, :dout] => :mux7_data_c6_dout
  port :mux7_data_c6_in0 => [:mux7_data_c6, :in0]
  port :mux7_data_c6_in1 => [:mux7_data_c6, :in1]
  port :mux7_data_c6_sel0 => [:mux7_data_c6, :sel0]
  port :mux7_data_c6_sel1 => [:mux7_data_c6, :sel1]

  behavior do
    poison_qual_c1 <= (arbdp_poison_c1 & (~arbctl_decc_data_sel_c9))
    arbdp_store_data_c2 <= cat(ff_data63to32_c2_q, ff_ecc7to13_c2_q, ff_data31to0_c2_q, ff_ecc0to6_c2_q)
    arbdata_wr_data_c2 <= arbdp_inst_data_c2[33..0]
    arbdp_oqdp_int_ret_c7 <= arbdp_inst_data_c7[17..0]
    word_lower_cmp_c8 <= (arbdp_inst_data_c8[31..0] == deccdp_arbdp_data_c8[31..0])
    word_upper_cmp_c8 <= (arbdp_inst_data_c8[63..32] == deccdp_arbdp_data_c8[63..32])
    csr_inst_wr_data_c8 <= arbdp_inst_data_c8
    csr_bist_wr_data_c8 <= arbdp_inst_data_c8[6..0]
    clk_buf_mbdata_enb_l <= (~mbctl_arb_l2rd_en)
    clk_buf_mbdata_tmb_l <= (~se)
    mbf_data_px2 <= ff_read_mbdata_reg_q
    ff_read_mbdata_reg_si <= lit(0, width: 64)
    arbdp_mux0_data_px2 <= mux0_data_px_dout
    mux0_data_px_sel0 <= (~mux2_snpsel_px2)
    arbdp_mux1_data_px2 <= mux1_data_px_dout
    mux1_data_px_sel1 <= (~mux3_bufsel_px2)
    arbdp_mux2_data_px2 <= mux2_instr_px_dout
    mux2_instr_px_sel0 <= (~mux4_c1sel_px2)
    arbdp_inst_data_c1 <= ff_data_c1_q
    ff_data_c1_si <= lit(0, width: 64)
    deccdp_data_c9 <= ff_deccdp_data_c9_q
    ff_deccdp_data_c9_si <= lit(0, width: 64)
    store_data_c1 <= mux_store_data_c1_dout
    mux_store_data_c1_sel1 <= (~arbctl_decc_data_sel_c9)
    ecc_bit31to0_din <= store_data_c1[31..0]
    ecc_bit63to32_din <= store_data_c1[63..32]
    mux1_bist_diag_data_c1_in0 <= cat(
      bist_data_data_c1[6..0], bist_data_data_c1, bist_data_data_c1, bist_data_data_c1,
      bist_data_data_c1[7]
    )
    mux1_bist_diag_data_c1_in1 <= cat(ff_data63to32_c2_q[6..0], ff_data31to0_c2_q[31..7])
    mux1_bist_diag_data_c1_sel1 <= (~bist_data_enable_c1)
    mux_wr_data_c1_63to32_in0 <= poison_data_c1_31_0
    mux_wr_data_c1_63to32_in1 <= mux1_bist_diag_data_c1_dout
    mux_wr_data_c1_63to32_sel0 <= (~bist_or_diag_acc_c1)
    ff_data31to0_c2_din <= mux_wr_data_c1_63to32_dout
    ff_data31to0_c2_si <= lit(0, width: 32)
    mux2_bist_diag_data_c1_in0 <= cat(
      bist_data_data_c1[6..0], bist_data_data_c1, bist_data_data_c1, bist_data_data_c1,
      bist_data_data_c1[7]
    )
    mux2_bist_diag_data_c1_in1 <= cat(ff_data63to32_c2_q[6..0], ff_data31to0_c2_q[31..7])
    mux2_bist_diag_data_c1_sel1 <= (~bist_data_enable_c1)
    mux_wr_data_c1_in0 <= poison_data_c1_63_32
    mux_wr_data_c1_in1 <= mux2_bist_diag_data_c1_dout
    mux_wr_data_c1_sel0 <= (~bist_or_diag_acc_c1)
    ff_data63to32_c2_din <= mux_wr_data_c1_dout
    ff_data63to32_c2_si <= lit(0, width: 32)
    mux1_bist_diag_ecc_c1_in0 <= bist_data_data_c1[6..0]
    mux1_bist_diag_ecc_c1_in1 <= ff_data31to0_c2_q[6..0]
    mux1_bist_diag_ecc_c1_sel1 <= (~bist_data_enable_c1)
    mux_wr_ecc0to6_c1_in0 <= ecc_bit31to0_parity
    mux_wr_ecc0to6_c1_in1 <= mux1_bist_diag_ecc_c1_dout
    mux_wr_ecc0to6_c1_sel0 <= (~bist_or_diag_acc_c1)
    ff_ecc0to6_c2_din <= mux_wr_ecc0to6_c1_dout
    ff_ecc0to6_c2_si <= lit(0, width: 7)
    mux2_bist_diag_ecc_c1_in0 <= bist_data_data_c1[6..0]
    mux2_bist_diag_ecc_c1_in1 <= ff_data31to0_c2_q[6..0]
    mux2_bist_diag_ecc_c1_sel1 <= (~bist_data_enable_c1)
    mux_wr_ecc7to13_c2_in0 <= ecc_bit63to32_parity
    mux_wr_ecc7to13_c2_in1 <= mux2_bist_diag_ecc_c1_dout
    mux_wr_ecc7to13_c2_sel0 <= (~bist_or_diag_acc_c1)
    ff_ecc7to13_c2_din <= mux_wr_ecc7to13_c2_dout
    ff_ecc7to13_c2_si <= lit(0, width: 7)
    arbdp_inst_data_c2 <= ff_data_c2_q
    ff_data_c2_si <= lit(0, width: 64)
    arbdp_inst_data_c3 <= ff_data_c3_q
    ff_data_c3_si <= lit(0, width: 64)
    arbdp_inst_data_c4 <= ff_data_c4_q
    ff_data_c4_si <= lit(0, width: 64)
    arbdp_inst_data_c5 <= ff_data_c5_q
    ff_data_c5_si <= lit(0, width: 64)
    arbdp_inst_data_c6 <= ff_data_c6_q
    ff_data_c6_si <= lit(0, width: 64)
    arbdp_inst_data_c7 <= ff_data_c7_q
    ff_data_c7_si <= lit(0, width: 64)
    arbdp_inst_data_c8 <= ff_data_c8_q
    ff_data_c8_si <= lit(0, width: 64)
    mux0_data_c6_in0 <= arbdp_inst_data_c8[63..56]
    mux0_data_c6_in1 <= deccdp_arbdp_data_c8[63..56]
    mux0_data_c6_sel0 <= dword_mask_c8[0]
    mux0_data_c6_sel1 <= (~dword_mask_c8[0])
    mux1_data_c6_in0 <= arbdp_inst_data_c8[55..48]
    mux1_data_c6_in1 <= deccdp_arbdp_data_c8[55..48]
    mux1_data_c6_sel0 <= dword_mask_c8[1]
    mux1_data_c6_sel1 <= (~dword_mask_c8[1])
    mux2_data_c6_in0 <= arbdp_inst_data_c8[47..40]
    mux2_data_c6_in1 <= deccdp_arbdp_data_c8[47..40]
    mux2_data_c6_sel0 <= dword_mask_c8[2]
    mux2_data_c6_sel1 <= (~dword_mask_c8[2])
    mux3_data_c6_in0 <= arbdp_inst_data_c8[39..32]
    mux3_data_c6_in1 <= deccdp_arbdp_data_c8[39..32]
    mux3_data_c6_sel0 <= dword_mask_c8[3]
    mux3_data_c6_sel1 <= (~dword_mask_c8[3])
    mux4_data_c6_in0 <= arbdp_inst_data_c8[31..24]
    mux4_data_c6_in1 <= deccdp_arbdp_data_c8[31..24]
    mux4_data_c6_sel0 <= dword_mask_c8[4]
    mux4_data_c6_sel1 <= (~dword_mask_c8[4])
    mux5_data_c6_in0 <= arbdp_inst_data_c8[23..16]
    mux5_data_c6_in1 <= deccdp_arbdp_data_c8[23..16]
    mux5_data_c6_sel0 <= dword_mask_c8[5]
    mux5_data_c6_sel1 <= (~dword_mask_c8[5])
    mux6_data_c6_in0 <= arbdp_inst_data_c8[15..8]
    mux6_data_c6_in1 <= deccdp_arbdp_data_c8[15..8]
    mux6_data_c6_sel0 <= dword_mask_c8[6]
    mux6_data_c6_sel1 <= (~dword_mask_c8[6])
    mux7_data_c6_in0 <= arbdp_inst_data_c8[7..0]
    mux7_data_c6_in1 <= deccdp_arbdp_data_c8[7..0]
    mux7_data_c6_sel0 <= dword_mask_c8[7]
    mux7_data_c6_sel1 <= (~dword_mask_c8[7])
    arbdp_bist_data_c1_38_0 <= cat(
      bist_data_data_c1[6..0], bist_data_data_c1, bist_data_data_c1, bist_data_data_c1,
      bist_data_data_c1
    )
    arbdp_bist_data_c1_77_39 <= cat(
      bist_data_data_c1[6..0], bist_data_data_c1, bist_data_data_c1, bist_data_data_c1,
      bist_data_data_c1
    )
    arbdp_bist_data_c1 <= cat(arbdp_bist_data_c1_77_39, arbdp_bist_data_c1_38_0)
    poison_data_c1_31_0 <= cat(
      ecc_bit31to0_dout[31..2], (ecc_bit31to0_dout[1] ^ poison_qual_c1),
      (ecc_bit31to0_dout[0] ^ poison_qual_c1)
    )
    poison_data_c1_63_32 <= cat(
      ecc_bit63to32_dout[31..2], (ecc_bit63to32_dout[1] ^ poison_qual_c1),
      (ecc_bit63to32_dout[0] ^ poison_qual_c1)
    )
    poison_data_c1 <= cat(poison_data_c1_63_32, poison_data_c1_31_0)
    postecc_data_c1 <= cat(ecc_bit63to32_dout, ecc_bit31to0_dout)
    arbdp_inst_ecc_c1 <= cat(ecc_bit63to32_parity, ecc_bit31to0_parity)
    bist_or_diag_data_c1 <= cat(mux2_bist_diag_data_c1_dout, mux1_bist_diag_data_c1_dout)
    arbdp_wr_data_c1 <= cat(mux_wr_data_c1_dout, mux_wr_data_c1_63to32_dout)
    arbdp_wr_data_c2 <= cat(ff_data63to32_c2_q, ff_data31to0_c2_q)
    bist_or_diag_ecc_c1 <= cat(mux2_bist_diag_ecc_c1_dout, mux1_bist_diag_ecc_c1_dout)
    arbdp_wr_ecc_c1 <= cat(mux_wr_ecc7to13_c2_dout, mux_wr_ecc0to6_c1_dout)
    arbdp_inst_ecc_c2 <= cat(ff_ecc7to13_c2_q, ff_ecc0to6_c2_q)
    mbdata_inst_data_c8 <= cat(
      mux0_data_c6_dout, mux1_data_c6_dout, mux2_data_c6_dout, mux3_data_c6_dout, mux4_data_c6_dout,
      mux5_data_c6_dout, mux6_data_c6_dout, mux7_data_c6_dout
    )
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arbdp.v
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

# design/sys/iop/ccx/rtl/ccx_arbdp.v:45 (fixed configuration)
class CcxArbdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arbdp"
  end

  output :arb_dp_grant_a, width: 8
  output :arb_src7_grant_a
  output :arb_src6_grant_a
  output :arb_src5_grant_a
  output :arb_src4_grant_a
  output :arb_src3_grant_a
  output :arb_src2_grant_a
  output :arb_src1_grant_a
  output :arb_src0_grant_a
  output :ccx_dest_data_rdy_a
  output :ccx_dest_atom_a
  output :req_pkt_empty
  output :grant_a, width: 8
  output :inreg_req_vld_d1
  input :src7_arb_atom_q
  input :src6_arb_atom_q
  input :src5_arb_atom_q
  input :src4_arb_atom_q
  input :src3_arb_atom_q
  input :src2_arb_atom_q
  input :src1_arb_atom_q
  input :src0_arb_atom_q
  input :src7_arb_req_q
  input :src6_arb_req_q
  input :src5_arb_req_q
  input :src4_arb_req_q
  input :src3_arb_req_q
  input :src2_arb_req_q
  input :src1_arb_req_q
  input :src0_arb_req_q
  input :reset_d1
  input :qfull, width: 8
  input :direction
  input :stall_a
  input :fifo_req_sel
  input :current_req_sel
  input :input_req_sel
  input :input_req_sel_d1
  input :fifo_bypass
  input :fifo_bypass_l
  input :wrptr_l, width: 16
  input :rdptr, width: 16
  input :fifo_sel15_12
  input :fifo_sel11_8
  input :fifo_sel7_4
  input :fifo_sel3_0
  input :fifo_valid
  input :arbctl_atom, width: 8
  input :rclk
  input :se

  wire :req_q, width: 8
  wire :atom_q, width: 8
  wire :fq_req, width: 8
  wire :fq_atomic, width: 8
  wire :fq_dir
  wire :qual_req, width: 8
  wire :qual_atomic, width: 8
  wire :qual_atomic_d1, width: 8
  wire :qual_dir
  wire :fifo_req, width: 8
  wire :fifo_atomic, width: 8
  wire :fifo_dir
  wire :req_fifo_a, width: 8
  wire :atom_fifo_a, width: 8
  wire :fq_atomic_a, width: 8
  wire :fq_req_a, width: 8
  wire :grant_asc, width: 8
  wire :grant_des, width: 8
  wire :qfull_a, width: 8
  wire :req_a, width: 8
  wire :atom_a, width: 8
  wire :req, width: 8
  wire :atom, width: 8
  wire :dir_a
  wire :dira
  wire :dird
  wire :fifo_wdata, width: 9
  wire :fifo_rdata15, width: 9
  wire :fifo_rdata14, width: 9
  wire :fifo_rdata13, width: 9
  wire :fifo_rdata12, width: 9
  wire :fifo_rdata11, width: 9
  wire :fifo_rdata10, width: 9
  wire :fifo_rdata9, width: 9
  wire :fifo_rdata8, width: 9
  wire :fifo_rdata7, width: 9
  wire :fifo_rdata6, width: 9
  wire :fifo_rdata5, width: 9
  wire :fifo_rdata4, width: 9
  wire :fifo_rdata3, width: 9
  wire :fifo_rdata2, width: 9
  wire :fifo_rdata1, width: 9
  wire :fifo_rdata0, width: 9
  wire :fifo_rdata15_12, width: 9
  wire :fifo_rdata11_8, width: 9
  wire :fifo_rdata7_4, width: 9
  wire :fifo_rdata3_0, width: 9
  wire :fifo_rdata15_0, width: 9
  wire :fifo_rdata, width: 9
  wire :clk_fifo_write, width: 16
  wire :se_l
  wire :fq_dir_a
  wire :ck0_clk
  wire :ck0_enb_l
  wire :ck1_clk
  wire :ck1_enb_l
  wire :ck2_clk
  wire :ck2_enb_l
  wire :ck3_clk
  wire :ck3_enb_l
  wire :ck4_clk
  wire :ck4_enb_l
  wire :ck5_clk
  wire :ck5_enb_l
  wire :ck6_clk
  wire :ck6_enb_l
  wire :ck7_clk
  wire :ck7_enb_l
  wire :ck8_clk
  wire :ck8_enb_l
  wire :ck9_clk
  wire :ck9_enb_l
  wire :ck10_clk
  wire :ck10_enb_l
  wire :ck11_clk
  wire :ck11_enb_l
  wire :ck12_clk
  wire :ck12_enb_l
  wire :ck13_clk
  wire :ck13_enb_l
  wire :ck14_clk
  wire :ck14_enb_l
  wire :ck15_clk
  wire :ck15_enb_l
  wire :dff_ccx_arb_fmem15_clk
  wire :dff_ccx_arb_fmem15_q, width: 9
  wire :dff_ccx_arb_fmem15_se
  wire :dff_ccx_arb_fmem15_si, width: 9
  wire :dff_ccx_arb_fmem14_clk
  wire :dff_ccx_arb_fmem14_q, width: 9
  wire :dff_ccx_arb_fmem14_se
  wire :dff_ccx_arb_fmem14_si, width: 9
  wire :dff_ccx_arb_fmem13_clk
  wire :dff_ccx_arb_fmem13_q, width: 9
  wire :dff_ccx_arb_fmem13_se
  wire :dff_ccx_arb_fmem13_si, width: 9
  wire :dff_ccx_arb_fmem12_clk
  wire :dff_ccx_arb_fmem12_q, width: 9
  wire :dff_ccx_arb_fmem12_se
  wire :dff_ccx_arb_fmem12_si, width: 9
  wire :mux4ds_ccx_arb_fmem15_12_dout, width: 9
  wire :mux4ds_ccx_arb_fmem15_12_sel0
  wire :mux4ds_ccx_arb_fmem15_12_sel1
  wire :mux4ds_ccx_arb_fmem15_12_sel2
  wire :mux4ds_ccx_arb_fmem15_12_sel3
  wire :dff_ccx_arb_fmem11_clk
  wire :dff_ccx_arb_fmem11_q, width: 9
  wire :dff_ccx_arb_fmem11_se
  wire :dff_ccx_arb_fmem11_si, width: 9
  wire :dff_ccx_arb_fmem10_clk
  wire :dff_ccx_arb_fmem10_q, width: 9
  wire :dff_ccx_arb_fmem10_se
  wire :dff_ccx_arb_fmem10_si, width: 9
  wire :dff_ccx_arb_fmem9_clk
  wire :dff_ccx_arb_fmem9_q, width: 9
  wire :dff_ccx_arb_fmem9_se
  wire :dff_ccx_arb_fmem9_si, width: 9
  wire :dff_ccx_arb_fmem8_clk
  wire :dff_ccx_arb_fmem8_q, width: 9
  wire :dff_ccx_arb_fmem8_se
  wire :dff_ccx_arb_fmem8_si, width: 9
  wire :mux4ds_ccx_arb_fmem11_8_dout, width: 9
  wire :mux4ds_ccx_arb_fmem11_8_sel0
  wire :mux4ds_ccx_arb_fmem11_8_sel1
  wire :mux4ds_ccx_arb_fmem11_8_sel2
  wire :mux4ds_ccx_arb_fmem11_8_sel3
  wire :dff_ccx_arb_fmem7_clk
  wire :dff_ccx_arb_fmem7_q, width: 9
  wire :dff_ccx_arb_fmem7_se
  wire :dff_ccx_arb_fmem7_si, width: 9
  wire :dff_ccx_arb_fmem6_clk
  wire :dff_ccx_arb_fmem6_q, width: 9
  wire :dff_ccx_arb_fmem6_se
  wire :dff_ccx_arb_fmem6_si, width: 9
  wire :dff_ccx_arb_fmem5_clk
  wire :dff_ccx_arb_fmem5_q, width: 9
  wire :dff_ccx_arb_fmem5_se
  wire :dff_ccx_arb_fmem5_si, width: 9
  wire :dff_ccx_arb_fmem4_clk
  wire :dff_ccx_arb_fmem4_q, width: 9
  wire :dff_ccx_arb_fmem4_se
  wire :dff_ccx_arb_fmem4_si, width: 9
  wire :mux4ds_ccx_arb_fmem7_4_dout, width: 9
  wire :mux4ds_ccx_arb_fmem7_4_sel0
  wire :mux4ds_ccx_arb_fmem7_4_sel1
  wire :mux4ds_ccx_arb_fmem7_4_sel2
  wire :mux4ds_ccx_arb_fmem7_4_sel3
  wire :dff_ccx_arb_fmem3_clk
  wire :dff_ccx_arb_fmem3_q, width: 9
  wire :dff_ccx_arb_fmem3_se
  wire :dff_ccx_arb_fmem3_si, width: 9
  wire :dff_ccx_arb_fmem2_clk
  wire :dff_ccx_arb_fmem2_q, width: 9
  wire :dff_ccx_arb_fmem2_se
  wire :dff_ccx_arb_fmem2_si, width: 9
  wire :dff_ccx_arb_fmem1_clk
  wire :dff_ccx_arb_fmem1_q, width: 9
  wire :dff_ccx_arb_fmem1_se
  wire :dff_ccx_arb_fmem1_si, width: 9
  wire :dff_ccx_arb_fmem0_clk
  wire :dff_ccx_arb_fmem0_q, width: 9
  wire :dff_ccx_arb_fmem0_se
  wire :dff_ccx_arb_fmem0_si, width: 9
  wire :mux4ds_ccx_arb_fmem3_0_dout, width: 9
  wire :mux4ds_ccx_arb_fmem3_0_sel0
  wire :mux4ds_ccx_arb_fmem3_0_sel1
  wire :mux4ds_ccx_arb_fmem3_0_sel2
  wire :mux4ds_ccx_arb_fmem3_0_sel3
  wire :mux4ds_ccx_arb_fmem15_0_dout, width: 9
  wire :mx2ds_ccx_arb_bypmx_dout, width: 9
  wire :dff_ccx_arb_newreq_q, width: 8
  wire :dff_ccx_arb_newreq_se
  wire :dff_ccx_arb_newreq_si, width: 8
  wire :dff_ccx_arb_newatom_q, width: 8
  wire :dff_ccx_arb_newatom_se
  wire :dff_ccx_arb_newatom_si, width: 8
  wire :dff_ccx_arb_newdir_se
  wire :dff_ccx_arb_newdir_si
  wire :dff_ccx_arb_qfull_l_q, width: 8
  wire :dff_ccx_arb_qfull_l_se
  wire :dff_ccx_arb_qfull_l_si, width: 8
  wire :mx3ds_ccx_arb_l_dout, width: 9
  wire :mx3ds_ccx_arb_l_in0, width: 9
  wire :mx3ds_ccx_arb_l_in1, width: 9
  wire :mx3ds_ccx_arb_l_in2, width: 9
  wire :dff_ccx_arb_fqreg_din, width: 9
  wire :dff_ccx_arb_fqreg_q, width: 9
  wire :dff_ccx_arb_fqreg_se
  wire :dff_ccx_arb_fqreg_si, width: 9
  wire :dff_qual_atomic_d1_q, width: 8
  wire :dff_qual_atomic_d1_se
  wire :dff_qual_atomic_d1_si, width: 8
  wire :grant_asc_0_0
  wire :grant_asc_1_1
  wire :grant_asc_2_2
  wire :grant_asc_3_3
  wire :grant_asc_4_4
  wire :grant_asc_5_5
  wire :grant_asc_6_6
  wire :grant_asc_7_7
  wire :grant_des_0_0
  wire :grant_des_1_1
  wire :grant_des_2_2
  wire :grant_des_3_3
  wire :grant_des_4_4
  wire :grant_des_5_5
  wire :grant_des_6_6
  wire :grant_des_7_7

  instance :ck0, ClkenBuf
  port [:ck0, :clk] => :ck0_clk
  port :rclk => [:ck0, :rclk]
  port :ck0_enb_l => [:ck0, :enb_l]
  port :se_l => [:ck0, :tmb_l]

  instance :ck1, ClkenBuf
  port [:ck1, :clk] => :ck1_clk
  port :rclk => [:ck1, :rclk]
  port :ck1_enb_l => [:ck1, :enb_l]
  port :se_l => [:ck1, :tmb_l]

  instance :ck2, ClkenBuf
  port [:ck2, :clk] => :ck2_clk
  port :rclk => [:ck2, :rclk]
  port :ck2_enb_l => [:ck2, :enb_l]
  port :se_l => [:ck2, :tmb_l]

  instance :ck3, ClkenBuf
  port [:ck3, :clk] => :ck3_clk
  port :rclk => [:ck3, :rclk]
  port :ck3_enb_l => [:ck3, :enb_l]
  port :se_l => [:ck3, :tmb_l]

  instance :ck4, ClkenBuf
  port [:ck4, :clk] => :ck4_clk
  port :rclk => [:ck4, :rclk]
  port :ck4_enb_l => [:ck4, :enb_l]
  port :se_l => [:ck4, :tmb_l]

  instance :ck5, ClkenBuf
  port [:ck5, :clk] => :ck5_clk
  port :rclk => [:ck5, :rclk]
  port :ck5_enb_l => [:ck5, :enb_l]
  port :se_l => [:ck5, :tmb_l]

  instance :ck6, ClkenBuf
  port [:ck6, :clk] => :ck6_clk
  port :rclk => [:ck6, :rclk]
  port :ck6_enb_l => [:ck6, :enb_l]
  port :se_l => [:ck6, :tmb_l]

  instance :ck7, ClkenBuf
  port [:ck7, :clk] => :ck7_clk
  port :rclk => [:ck7, :rclk]
  port :ck7_enb_l => [:ck7, :enb_l]
  port :se_l => [:ck7, :tmb_l]

  instance :ck8, ClkenBuf
  port [:ck8, :clk] => :ck8_clk
  port :rclk => [:ck8, :rclk]
  port :ck8_enb_l => [:ck8, :enb_l]
  port :se_l => [:ck8, :tmb_l]

  instance :ck9, ClkenBuf
  port [:ck9, :clk] => :ck9_clk
  port :rclk => [:ck9, :rclk]
  port :ck9_enb_l => [:ck9, :enb_l]
  port :se_l => [:ck9, :tmb_l]

  instance :ck10, ClkenBuf
  port [:ck10, :clk] => :ck10_clk
  port :rclk => [:ck10, :rclk]
  port :ck10_enb_l => [:ck10, :enb_l]
  port :se_l => [:ck10, :tmb_l]

  instance :ck11, ClkenBuf
  port [:ck11, :clk] => :ck11_clk
  port :rclk => [:ck11, :rclk]
  port :ck11_enb_l => [:ck11, :enb_l]
  port :se_l => [:ck11, :tmb_l]

  instance :ck12, ClkenBuf
  port [:ck12, :clk] => :ck12_clk
  port :rclk => [:ck12, :rclk]
  port :ck12_enb_l => [:ck12, :enb_l]
  port :se_l => [:ck12, :tmb_l]

  instance :ck13, ClkenBuf
  port [:ck13, :clk] => :ck13_clk
  port :rclk => [:ck13, :rclk]
  port :ck13_enb_l => [:ck13, :enb_l]
  port :se_l => [:ck13, :tmb_l]

  instance :ck14, ClkenBuf
  port [:ck14, :clk] => :ck14_clk
  port :rclk => [:ck14, :rclk]
  port :ck14_enb_l => [:ck14, :enb_l]
  port :se_l => [:ck14, :tmb_l]

  instance :ck15, ClkenBuf
  port [:ck15, :clk] => :ck15_clk
  port :rclk => [:ck15, :rclk]
  port :ck15_enb_l => [:ck15, :enb_l]
  port :se_l => [:ck15, :tmb_l]

  instance :dff_ccx_arb_fmem15, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem15, :din]
  port :dff_ccx_arb_fmem15_clk => [:dff_ccx_arb_fmem15, :clk]
  port [:dff_ccx_arb_fmem15, :q] => :dff_ccx_arb_fmem15_q
  port :dff_ccx_arb_fmem15_se => [:dff_ccx_arb_fmem15, :se]
  port :dff_ccx_arb_fmem15_si => [:dff_ccx_arb_fmem15, :si]

  instance :dff_ccx_arb_fmem14, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem14, :din]
  port :dff_ccx_arb_fmem14_clk => [:dff_ccx_arb_fmem14, :clk]
  port [:dff_ccx_arb_fmem14, :q] => :dff_ccx_arb_fmem14_q
  port :dff_ccx_arb_fmem14_se => [:dff_ccx_arb_fmem14, :se]
  port :dff_ccx_arb_fmem14_si => [:dff_ccx_arb_fmem14, :si]

  instance :dff_ccx_arb_fmem13, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem13, :din]
  port :dff_ccx_arb_fmem13_clk => [:dff_ccx_arb_fmem13, :clk]
  port [:dff_ccx_arb_fmem13, :q] => :dff_ccx_arb_fmem13_q
  port :dff_ccx_arb_fmem13_se => [:dff_ccx_arb_fmem13, :se]
  port :dff_ccx_arb_fmem13_si => [:dff_ccx_arb_fmem13, :si]

  instance :dff_ccx_arb_fmem12, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem12, :din]
  port :dff_ccx_arb_fmem12_clk => [:dff_ccx_arb_fmem12, :clk]
  port [:dff_ccx_arb_fmem12, :q] => :dff_ccx_arb_fmem12_q
  port :dff_ccx_arb_fmem12_se => [:dff_ccx_arb_fmem12, :se]
  port :dff_ccx_arb_fmem12_si => [:dff_ccx_arb_fmem12, :si]

  instance :mux4ds_ccx_arb_fmem15_12, Mux4ds349, SIZE: 9
  port [:mux4ds_ccx_arb_fmem15_12, :dout] => :mux4ds_ccx_arb_fmem15_12_dout
  port :fifo_rdata15 => [:mux4ds_ccx_arb_fmem15_12, :in0]
  port :fifo_rdata14 => [:mux4ds_ccx_arb_fmem15_12, :in1]
  port :fifo_rdata13 => [:mux4ds_ccx_arb_fmem15_12, :in2]
  port :fifo_rdata12 => [:mux4ds_ccx_arb_fmem15_12, :in3]
  port :mux4ds_ccx_arb_fmem15_12_sel0 => [:mux4ds_ccx_arb_fmem15_12, :sel0]
  port :mux4ds_ccx_arb_fmem15_12_sel1 => [:mux4ds_ccx_arb_fmem15_12, :sel1]
  port :mux4ds_ccx_arb_fmem15_12_sel2 => [:mux4ds_ccx_arb_fmem15_12, :sel2]
  port :mux4ds_ccx_arb_fmem15_12_sel3 => [:mux4ds_ccx_arb_fmem15_12, :sel3]

  instance :dff_ccx_arb_fmem11, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem11, :din]
  port :dff_ccx_arb_fmem11_clk => [:dff_ccx_arb_fmem11, :clk]
  port [:dff_ccx_arb_fmem11, :q] => :dff_ccx_arb_fmem11_q
  port :dff_ccx_arb_fmem11_se => [:dff_ccx_arb_fmem11, :se]
  port :dff_ccx_arb_fmem11_si => [:dff_ccx_arb_fmem11, :si]

  instance :dff_ccx_arb_fmem10, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem10, :din]
  port :dff_ccx_arb_fmem10_clk => [:dff_ccx_arb_fmem10, :clk]
  port [:dff_ccx_arb_fmem10, :q] => :dff_ccx_arb_fmem10_q
  port :dff_ccx_arb_fmem10_se => [:dff_ccx_arb_fmem10, :se]
  port :dff_ccx_arb_fmem10_si => [:dff_ccx_arb_fmem10, :si]

  instance :dff_ccx_arb_fmem9, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem9, :din]
  port :dff_ccx_arb_fmem9_clk => [:dff_ccx_arb_fmem9, :clk]
  port [:dff_ccx_arb_fmem9, :q] => :dff_ccx_arb_fmem9_q
  port :dff_ccx_arb_fmem9_se => [:dff_ccx_arb_fmem9, :se]
  port :dff_ccx_arb_fmem9_si => [:dff_ccx_arb_fmem9, :si]

  instance :dff_ccx_arb_fmem8, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem8, :din]
  port :dff_ccx_arb_fmem8_clk => [:dff_ccx_arb_fmem8, :clk]
  port [:dff_ccx_arb_fmem8, :q] => :dff_ccx_arb_fmem8_q
  port :dff_ccx_arb_fmem8_se => [:dff_ccx_arb_fmem8, :se]
  port :dff_ccx_arb_fmem8_si => [:dff_ccx_arb_fmem8, :si]

  instance :mux4ds_ccx_arb_fmem11_8, Mux4ds349, SIZE: 9
  port [:mux4ds_ccx_arb_fmem11_8, :dout] => :mux4ds_ccx_arb_fmem11_8_dout
  port :fifo_rdata11 => [:mux4ds_ccx_arb_fmem11_8, :in0]
  port :fifo_rdata10 => [:mux4ds_ccx_arb_fmem11_8, :in1]
  port :fifo_rdata9 => [:mux4ds_ccx_arb_fmem11_8, :in2]
  port :fifo_rdata8 => [:mux4ds_ccx_arb_fmem11_8, :in3]
  port :mux4ds_ccx_arb_fmem11_8_sel0 => [:mux4ds_ccx_arb_fmem11_8, :sel0]
  port :mux4ds_ccx_arb_fmem11_8_sel1 => [:mux4ds_ccx_arb_fmem11_8, :sel1]
  port :mux4ds_ccx_arb_fmem11_8_sel2 => [:mux4ds_ccx_arb_fmem11_8, :sel2]
  port :mux4ds_ccx_arb_fmem11_8_sel3 => [:mux4ds_ccx_arb_fmem11_8, :sel3]

  instance :dff_ccx_arb_fmem7, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem7, :din]
  port :dff_ccx_arb_fmem7_clk => [:dff_ccx_arb_fmem7, :clk]
  port [:dff_ccx_arb_fmem7, :q] => :dff_ccx_arb_fmem7_q
  port :dff_ccx_arb_fmem7_se => [:dff_ccx_arb_fmem7, :se]
  port :dff_ccx_arb_fmem7_si => [:dff_ccx_arb_fmem7, :si]

  instance :dff_ccx_arb_fmem6, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem6, :din]
  port :dff_ccx_arb_fmem6_clk => [:dff_ccx_arb_fmem6, :clk]
  port [:dff_ccx_arb_fmem6, :q] => :dff_ccx_arb_fmem6_q
  port :dff_ccx_arb_fmem6_se => [:dff_ccx_arb_fmem6, :se]
  port :dff_ccx_arb_fmem6_si => [:dff_ccx_arb_fmem6, :si]

  instance :dff_ccx_arb_fmem5, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem5, :din]
  port :dff_ccx_arb_fmem5_clk => [:dff_ccx_arb_fmem5, :clk]
  port [:dff_ccx_arb_fmem5, :q] => :dff_ccx_arb_fmem5_q
  port :dff_ccx_arb_fmem5_se => [:dff_ccx_arb_fmem5, :se]
  port :dff_ccx_arb_fmem5_si => [:dff_ccx_arb_fmem5, :si]

  instance :dff_ccx_arb_fmem4, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem4, :din]
  port :dff_ccx_arb_fmem4_clk => [:dff_ccx_arb_fmem4, :clk]
  port [:dff_ccx_arb_fmem4, :q] => :dff_ccx_arb_fmem4_q
  port :dff_ccx_arb_fmem4_se => [:dff_ccx_arb_fmem4, :se]
  port :dff_ccx_arb_fmem4_si => [:dff_ccx_arb_fmem4, :si]

  instance :mux4ds_ccx_arb_fmem7_4, Mux4ds349, SIZE: 9
  port [:mux4ds_ccx_arb_fmem7_4, :dout] => :mux4ds_ccx_arb_fmem7_4_dout
  port :fifo_rdata7 => [:mux4ds_ccx_arb_fmem7_4, :in0]
  port :fifo_rdata6 => [:mux4ds_ccx_arb_fmem7_4, :in1]
  port :fifo_rdata5 => [:mux4ds_ccx_arb_fmem7_4, :in2]
  port :fifo_rdata4 => [:mux4ds_ccx_arb_fmem7_4, :in3]
  port :mux4ds_ccx_arb_fmem7_4_sel0 => [:mux4ds_ccx_arb_fmem7_4, :sel0]
  port :mux4ds_ccx_arb_fmem7_4_sel1 => [:mux4ds_ccx_arb_fmem7_4, :sel1]
  port :mux4ds_ccx_arb_fmem7_4_sel2 => [:mux4ds_ccx_arb_fmem7_4, :sel2]
  port :mux4ds_ccx_arb_fmem7_4_sel3 => [:mux4ds_ccx_arb_fmem7_4, :sel3]

  instance :dff_ccx_arb_fmem3, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem3, :din]
  port :dff_ccx_arb_fmem3_clk => [:dff_ccx_arb_fmem3, :clk]
  port [:dff_ccx_arb_fmem3, :q] => :dff_ccx_arb_fmem3_q
  port :dff_ccx_arb_fmem3_se => [:dff_ccx_arb_fmem3, :se]
  port :dff_ccx_arb_fmem3_si => [:dff_ccx_arb_fmem3, :si]

  instance :dff_ccx_arb_fmem2, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem2, :din]
  port :dff_ccx_arb_fmem2_clk => [:dff_ccx_arb_fmem2, :clk]
  port [:dff_ccx_arb_fmem2, :q] => :dff_ccx_arb_fmem2_q
  port :dff_ccx_arb_fmem2_se => [:dff_ccx_arb_fmem2, :se]
  port :dff_ccx_arb_fmem2_si => [:dff_ccx_arb_fmem2, :si]

  instance :dff_ccx_arb_fmem1, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem1, :din]
  port :dff_ccx_arb_fmem1_clk => [:dff_ccx_arb_fmem1, :clk]
  port [:dff_ccx_arb_fmem1, :q] => :dff_ccx_arb_fmem1_q
  port :dff_ccx_arb_fmem1_se => [:dff_ccx_arb_fmem1, :se]
  port :dff_ccx_arb_fmem1_si => [:dff_ccx_arb_fmem1, :si]

  instance :dff_ccx_arb_fmem0, DffS82, SIZE: 9
  port :fifo_wdata => [:dff_ccx_arb_fmem0, :din]
  port :dff_ccx_arb_fmem0_clk => [:dff_ccx_arb_fmem0, :clk]
  port [:dff_ccx_arb_fmem0, :q] => :dff_ccx_arb_fmem0_q
  port :dff_ccx_arb_fmem0_se => [:dff_ccx_arb_fmem0, :se]
  port :dff_ccx_arb_fmem0_si => [:dff_ccx_arb_fmem0, :si]

  instance :mux4ds_ccx_arb_fmem3_0, Mux4ds349, SIZE: 9
  port [:mux4ds_ccx_arb_fmem3_0, :dout] => :mux4ds_ccx_arb_fmem3_0_dout
  port :fifo_rdata3 => [:mux4ds_ccx_arb_fmem3_0, :in0]
  port :fifo_rdata2 => [:mux4ds_ccx_arb_fmem3_0, :in1]
  port :fifo_rdata1 => [:mux4ds_ccx_arb_fmem3_0, :in2]
  port :fifo_rdata0 => [:mux4ds_ccx_arb_fmem3_0, :in3]
  port :mux4ds_ccx_arb_fmem3_0_sel0 => [:mux4ds_ccx_arb_fmem3_0, :sel0]
  port :mux4ds_ccx_arb_fmem3_0_sel1 => [:mux4ds_ccx_arb_fmem3_0, :sel1]
  port :mux4ds_ccx_arb_fmem3_0_sel2 => [:mux4ds_ccx_arb_fmem3_0, :sel2]
  port :mux4ds_ccx_arb_fmem3_0_sel3 => [:mux4ds_ccx_arb_fmem3_0, :sel3]

  instance :mux4ds_ccx_arb_fmem15_0, Mux4ds349, SIZE: 9
  port [:mux4ds_ccx_arb_fmem15_0, :dout] => :mux4ds_ccx_arb_fmem15_0_dout
  port :fifo_rdata15_12 => [:mux4ds_ccx_arb_fmem15_0, :in0]
  port :fifo_rdata11_8 => [:mux4ds_ccx_arb_fmem15_0, :in1]
  port :fifo_rdata7_4 => [:mux4ds_ccx_arb_fmem15_0, :in2]
  port :fifo_rdata3_0 => [:mux4ds_ccx_arb_fmem15_0, :in3]
  port :fifo_sel15_12 => [:mux4ds_ccx_arb_fmem15_0, :sel0]
  port :fifo_sel11_8 => [:mux4ds_ccx_arb_fmem15_0, :sel1]
  port :fifo_sel7_4 => [:mux4ds_ccx_arb_fmem15_0, :sel2]
  port :fifo_sel3_0 => [:mux4ds_ccx_arb_fmem15_0, :sel3]

  instance :mx2ds_ccx_arb_bypmx, Mux2ds352, SIZE: 9
  port [:mx2ds_ccx_arb_bypmx, :dout] => :mx2ds_ccx_arb_bypmx_dout
  port :fifo_rdata => [:mx2ds_ccx_arb_bypmx, :in0]
  port :fifo_wdata => [:mx2ds_ccx_arb_bypmx, :in1]
  port :fifo_bypass_l => [:mx2ds_ccx_arb_bypmx, :sel0]
  port :fifo_bypass => [:mx2ds_ccx_arb_bypmx, :sel1]

  instance :dff_ccx_arb_newreq, DffS99, SIZE: 8
  port :req_q => [:dff_ccx_arb_newreq, :din]
  port :rclk => [:dff_ccx_arb_newreq, :clk]
  port [:dff_ccx_arb_newreq, :q] => :dff_ccx_arb_newreq_q
  port :dff_ccx_arb_newreq_se => [:dff_ccx_arb_newreq, :se]
  port :dff_ccx_arb_newreq_si => [:dff_ccx_arb_newreq, :si]

  instance :dff_ccx_arb_newatom, DffS99, SIZE: 8
  port :atom_q => [:dff_ccx_arb_newatom, :din]
  port :rclk => [:dff_ccx_arb_newatom, :clk]
  port [:dff_ccx_arb_newatom, :q] => :dff_ccx_arb_newatom_q
  port :dff_ccx_arb_newatom_se => [:dff_ccx_arb_newatom, :se]
  port :dff_ccx_arb_newatom_si => [:dff_ccx_arb_newatom, :si]

  instance :dff_ccx_arb_newdir, DffS0, SIZE: 1
  port :direction => [:dff_ccx_arb_newdir, :din]
  port :rclk => [:dff_ccx_arb_newdir, :clk]
  port [:dff_ccx_arb_newdir, :q] => :dir_a
  port :dff_ccx_arb_newdir_se => [:dff_ccx_arb_newdir, :se]
  port :dff_ccx_arb_newdir_si => [:dff_ccx_arb_newdir, :si]

  instance :dff_ccx_arb_qfull_l, DffS99, SIZE: 8
  port :qfull => [:dff_ccx_arb_qfull_l, :din]
  port :rclk => [:dff_ccx_arb_qfull_l, :clk]
  port [:dff_ccx_arb_qfull_l, :q] => :dff_ccx_arb_qfull_l_q
  port :dff_ccx_arb_qfull_l_se => [:dff_ccx_arb_qfull_l, :se]
  port :dff_ccx_arb_qfull_l_si => [:dff_ccx_arb_qfull_l, :si]

  instance :mx3ds_ccx_arb_l, Mux3ds341, SIZE: 9
  port [:mx3ds_ccx_arb_l, :dout] => :mx3ds_ccx_arb_l_dout
  port :mx3ds_ccx_arb_l_in0 => [:mx3ds_ccx_arb_l, :in0]
  port :mx3ds_ccx_arb_l_in1 => [:mx3ds_ccx_arb_l, :in1]
  port :mx3ds_ccx_arb_l_in2 => [:mx3ds_ccx_arb_l, :in2]
  port :current_req_sel => [:mx3ds_ccx_arb_l, :sel0]
  port :fifo_req_sel => [:mx3ds_ccx_arb_l, :sel1]
  port :input_req_sel => [:mx3ds_ccx_arb_l, :sel2]

  instance :dff_ccx_arb_fqreg, DffS82, SIZE: 9
  port :dff_ccx_arb_fqreg_din => [:dff_ccx_arb_fqreg, :din]
  port :rclk => [:dff_ccx_arb_fqreg, :clk]
  port [:dff_ccx_arb_fqreg, :q] => :dff_ccx_arb_fqreg_q
  port :dff_ccx_arb_fqreg_se => [:dff_ccx_arb_fqreg, :se]
  port :dff_ccx_arb_fqreg_si => [:dff_ccx_arb_fqreg, :si]

  instance :dff_qual_atomic_d1, DffS99, SIZE: 8
  port :qual_atomic => [:dff_qual_atomic_d1, :din]
  port :rclk => [:dff_qual_atomic_d1, :clk]
  port [:dff_qual_atomic_d1, :q] => :dff_qual_atomic_d1_q
  port :dff_qual_atomic_d1_se => [:dff_qual_atomic_d1, :se]
  port :dff_qual_atomic_d1_si => [:dff_qual_atomic_d1, :si]

  behavior do
    atom_q <= cat(
      src7_arb_atom_q, src6_arb_atom_q, src5_arb_atom_q, src4_arb_atom_q, src3_arb_atom_q,
      src2_arb_atom_q, src1_arb_atom_q, src0_arb_atom_q
    )
    req_q <= cat(
      src7_arb_req_q, src6_arb_req_q, src5_arb_req_q, src4_arb_req_q, src3_arb_req_q, src2_arb_req_q,
      src1_arb_req_q, src0_arb_req_q
    )
    req_fifo_a <= ((~qfull_a) & req_a)
    atom_fifo_a <= (((~qfull_a) & req_a) & atom_a)
    fifo_wdata <= cat(dir_a, req_fifo_a)
    se_l <= (~se)
    fifo_rdata <= mux((((fifo_sel15_12 | fifo_sel11_8) | fifo_sel7_4) | fifo_sel3_0), fifo_rdata15_0, lit(0, width: 9))
    inreg_req_vld_d1 <= reduce_or((req_a & (~qfull_a)))
    req <= (mux(input_req_sel_d1, ((~qfull_a) & req_a), lit(0, width: 8)) | fq_req_a)
    atom <= mux(input_req_sel_d1, (((~qfull_a) & req_a) & atom_a), arbctl_atom)
    dira <= ((((input_req_sel_d1 & dir_a) | fq_dir_a) & (~stall_a)) & (~reset_d1))
    dird <= (((~((input_req_sel_d1 & dir_a) | fq_dir_a)) & (~stall_a)) & (~reset_d1))
    grant_a <= (grant_asc | grant_des)
    ccx_dest_data_rdy_a <= reduce_or(grant_a)
    ccx_dest_atom_a <= reduce_or(((grant_a & atom) & (~qual_atomic_d1)))
    arb_src7_grant_a <= grant_a[7]
    arb_src6_grant_a <= grant_a[6]
    arb_src5_grant_a <= grant_a[5]
    arb_src4_grant_a <= grant_a[4]
    arb_src3_grant_a <= grant_a[3]
    arb_src2_grant_a <= grant_a[2]
    arb_src1_grant_a <= grant_a[1]
    arb_src0_grant_a <= grant_a[0]
    arb_dp_grant_a <= grant_a
    qual_req <= ((req & (~grant_a)) | ((atom & grant_a) & (~qual_atomic_d1)))
    req_pkt_empty <= (~reduce_or(qual_req))
    qual_atomic <= (((atom & grant_a) & (~qual_atomic_d1)) | (((~reset_d1.replicate(8)) & (~grant_a)) & qual_atomic_d1))
    qual_dir <= (((input_req_sel_d1 & dir_a) | fq_dir_a) & (~reset_d1))
    ck0_enb_l <= wrptr_l[0]
    ck1_enb_l <= wrptr_l[1]
    ck2_enb_l <= wrptr_l[2]
    ck3_enb_l <= wrptr_l[3]
    ck4_enb_l <= wrptr_l[4]
    ck5_enb_l <= wrptr_l[5]
    ck6_enb_l <= wrptr_l[6]
    ck7_enb_l <= wrptr_l[7]
    ck8_enb_l <= wrptr_l[8]
    ck9_enb_l <= wrptr_l[9]
    ck10_enb_l <= wrptr_l[10]
    ck11_enb_l <= wrptr_l[11]
    ck12_enb_l <= wrptr_l[12]
    ck13_enb_l <= wrptr_l[13]
    ck14_enb_l <= wrptr_l[14]
    ck15_enb_l <= wrptr_l[15]
    dff_ccx_arb_fmem15_clk <= ck15_clk
    fifo_rdata15 <= dff_ccx_arb_fmem15_q
    dff_ccx_arb_fmem15_se <= lit(0, width: 1)
    dff_ccx_arb_fmem15_si <= lit(0, width: 9)
    dff_ccx_arb_fmem14_clk <= ck14_clk
    fifo_rdata14 <= dff_ccx_arb_fmem14_q
    dff_ccx_arb_fmem14_se <= lit(0, width: 1)
    dff_ccx_arb_fmem14_si <= lit(0, width: 9)
    dff_ccx_arb_fmem13_clk <= ck13_clk
    fifo_rdata13 <= dff_ccx_arb_fmem13_q
    dff_ccx_arb_fmem13_se <= lit(0, width: 1)
    dff_ccx_arb_fmem13_si <= lit(0, width: 9)
    dff_ccx_arb_fmem12_clk <= ck12_clk
    fifo_rdata12 <= dff_ccx_arb_fmem12_q
    dff_ccx_arb_fmem12_se <= lit(0, width: 1)
    dff_ccx_arb_fmem12_si <= lit(0, width: 9)
    fifo_rdata15_12 <= mux4ds_ccx_arb_fmem15_12_dout
    mux4ds_ccx_arb_fmem15_12_sel0 <= rdptr[15]
    mux4ds_ccx_arb_fmem15_12_sel1 <= rdptr[14]
    mux4ds_ccx_arb_fmem15_12_sel2 <= rdptr[13]
    mux4ds_ccx_arb_fmem15_12_sel3 <= rdptr[12]
    dff_ccx_arb_fmem11_clk <= ck11_clk
    fifo_rdata11 <= dff_ccx_arb_fmem11_q
    dff_ccx_arb_fmem11_se <= lit(0, width: 1)
    dff_ccx_arb_fmem11_si <= lit(0, width: 9)
    dff_ccx_arb_fmem10_clk <= ck10_clk
    fifo_rdata10 <= dff_ccx_arb_fmem10_q
    dff_ccx_arb_fmem10_se <= lit(0, width: 1)
    dff_ccx_arb_fmem10_si <= lit(0, width: 9)
    dff_ccx_arb_fmem9_clk <= ck9_clk
    fifo_rdata9 <= dff_ccx_arb_fmem9_q
    dff_ccx_arb_fmem9_se <= lit(0, width: 1)
    dff_ccx_arb_fmem9_si <= lit(0, width: 9)
    dff_ccx_arb_fmem8_clk <= ck8_clk
    fifo_rdata8 <= dff_ccx_arb_fmem8_q
    dff_ccx_arb_fmem8_se <= lit(0, width: 1)
    dff_ccx_arb_fmem8_si <= lit(0, width: 9)
    fifo_rdata11_8 <= mux4ds_ccx_arb_fmem11_8_dout
    mux4ds_ccx_arb_fmem11_8_sel0 <= rdptr[11]
    mux4ds_ccx_arb_fmem11_8_sel1 <= rdptr[10]
    mux4ds_ccx_arb_fmem11_8_sel2 <= rdptr[9]
    mux4ds_ccx_arb_fmem11_8_sel3 <= rdptr[8]
    dff_ccx_arb_fmem7_clk <= ck7_clk
    fifo_rdata7 <= dff_ccx_arb_fmem7_q
    dff_ccx_arb_fmem7_se <= lit(0, width: 1)
    dff_ccx_arb_fmem7_si <= lit(0, width: 9)
    dff_ccx_arb_fmem6_clk <= ck6_clk
    fifo_rdata6 <= dff_ccx_arb_fmem6_q
    dff_ccx_arb_fmem6_se <= lit(0, width: 1)
    dff_ccx_arb_fmem6_si <= lit(0, width: 9)
    dff_ccx_arb_fmem5_clk <= ck5_clk
    fifo_rdata5 <= dff_ccx_arb_fmem5_q
    dff_ccx_arb_fmem5_se <= lit(0, width: 1)
    dff_ccx_arb_fmem5_si <= lit(0, width: 9)
    dff_ccx_arb_fmem4_clk <= ck4_clk
    fifo_rdata4 <= dff_ccx_arb_fmem4_q
    dff_ccx_arb_fmem4_se <= lit(0, width: 1)
    dff_ccx_arb_fmem4_si <= lit(0, width: 9)
    fifo_rdata7_4 <= mux4ds_ccx_arb_fmem7_4_dout
    mux4ds_ccx_arb_fmem7_4_sel0 <= rdptr[7]
    mux4ds_ccx_arb_fmem7_4_sel1 <= rdptr[6]
    mux4ds_ccx_arb_fmem7_4_sel2 <= rdptr[5]
    mux4ds_ccx_arb_fmem7_4_sel3 <= rdptr[4]
    dff_ccx_arb_fmem3_clk <= ck3_clk
    fifo_rdata3 <= dff_ccx_arb_fmem3_q
    dff_ccx_arb_fmem3_se <= lit(0, width: 1)
    dff_ccx_arb_fmem3_si <= lit(0, width: 9)
    dff_ccx_arb_fmem2_clk <= ck2_clk
    fifo_rdata2 <= dff_ccx_arb_fmem2_q
    dff_ccx_arb_fmem2_se <= lit(0, width: 1)
    dff_ccx_arb_fmem2_si <= lit(0, width: 9)
    dff_ccx_arb_fmem1_clk <= ck1_clk
    fifo_rdata1 <= dff_ccx_arb_fmem1_q
    dff_ccx_arb_fmem1_se <= lit(0, width: 1)
    dff_ccx_arb_fmem1_si <= lit(0, width: 9)
    dff_ccx_arb_fmem0_clk <= ck0_clk
    fifo_rdata0 <= dff_ccx_arb_fmem0_q
    dff_ccx_arb_fmem0_se <= lit(0, width: 1)
    dff_ccx_arb_fmem0_si <= lit(0, width: 9)
    fifo_rdata3_0 <= mux4ds_ccx_arb_fmem3_0_dout
    mux4ds_ccx_arb_fmem3_0_sel0 <= rdptr[3]
    mux4ds_ccx_arb_fmem3_0_sel1 <= rdptr[2]
    mux4ds_ccx_arb_fmem3_0_sel2 <= rdptr[1]
    mux4ds_ccx_arb_fmem3_0_sel3 <= rdptr[0]
    fifo_rdata15_0 <= mux4ds_ccx_arb_fmem15_0_dout
    fifo_req <= mx2ds_ccx_arb_bypmx_dout[7..0]
    fifo_dir <= mx2ds_ccx_arb_bypmx_dout[8]
    req_a <= dff_ccx_arb_newreq_q
    dff_ccx_arb_newreq_se <= lit(0, width: 1)
    dff_ccx_arb_newreq_si <= lit(0, width: 8)
    atom_a <= dff_ccx_arb_newatom_q
    dff_ccx_arb_newatom_se <= lit(0, width: 1)
    dff_ccx_arb_newatom_si <= lit(0, width: 8)
    dff_ccx_arb_newdir_se <= lit(0, width: 1)
    dff_ccx_arb_newdir_si <= lit(0, width: 1)
    qfull_a <= dff_ccx_arb_qfull_l_q
    dff_ccx_arb_qfull_l_se <= lit(0, width: 1)
    dff_ccx_arb_qfull_l_si <= lit(0, width: 8)
    fq_req <= mx3ds_ccx_arb_l_dout[7..0]
    fq_dir <= mx3ds_ccx_arb_l_dout[8]
    mx3ds_ccx_arb_l_in0 <= cat(qual_dir, qual_req)
    mx3ds_ccx_arb_l_in1 <= cat(fifo_dir, fifo_req)
    mx3ds_ccx_arb_l_in2 <= lit(0, width: 9)
    dff_ccx_arb_fqreg_din <= cat(fq_dir, fq_req)
    fq_req_a <= dff_ccx_arb_fqreg_q[7..0]
    fq_dir_a <= dff_ccx_arb_fqreg_q[8]
    dff_ccx_arb_fqreg_se <= lit(0, width: 1)
    dff_ccx_arb_fqreg_si <= lit(0, width: 9)
    qual_atomic_d1 <= dff_qual_atomic_d1_q
    dff_qual_atomic_d1_se <= lit(0, width: 1)
    dff_qual_atomic_d1_si <= lit(0, width: 8)
    grant_asc_0_0 <= (req[0] & dira)
    grant_asc_1_1 <= (((~req[0]) & req[1]) & dira)
    grant_asc_2_2 <= ((((~req[0]) & (~req[1])) & req[2]) & dira)
    grant_asc_3_3 <= (((((~req[0]) & (~req[1])) & (~req[2])) & req[3]) & dira)
    grant_asc_4_4 <= ((((((~req[0]) & (~req[1])) & (~req[2])) & (~req[3])) & req[4]) & dira)
    grant_asc_5_5 <= (((((((~req[0]) & (~req[1])) & (~req[2])) & (~req[3])) & (~req[4])) & req[5]) & dira)
    grant_asc_6_6 <= ((((((((~req[0]) & (~req[1])) & (~req[2])) & (~req[3])) & (~req[4])) & (~req[5])) & req[6]) & dira)
    _grant_asc_7_7_1 = ((((((((~req[0]) & (~req[1])) & (~req[2])) & (~req[3])) & (~req[4])) & (~req[5])) & (~req[6])) & req[7])
    grant_asc_7_7 <= (_grant_asc_7_7_1 & dira)
    grant_asc <= cat(
      grant_asc_7_7, grant_asc_6_6, grant_asc_5_5, grant_asc_4_4, grant_asc_3_3, grant_asc_2_2,
      grant_asc_1_1, grant_asc_0_0
    )
    _grant_des_0_0_2 = ((((((((~req[7]) & (~req[6])) & (~req[5])) & (~req[4])) & (~req[3])) & (~req[2])) & (~req[1])) & req[0])
    grant_des_0_0 <= (_grant_des_0_0_2 & dird)
    grant_des_1_1 <= ((((((((~req[7]) & (~req[6])) & (~req[5])) & (~req[4])) & (~req[3])) & (~req[2])) & req[1]) & dird)
    grant_des_2_2 <= (((((((~req[7]) & (~req[6])) & (~req[5])) & (~req[4])) & (~req[3])) & req[2]) & dird)
    grant_des_3_3 <= ((((((~req[7]) & (~req[6])) & (~req[5])) & (~req[4])) & req[3]) & dird)
    grant_des_4_4 <= (((((~req[7]) & (~req[6])) & (~req[5])) & req[4]) & dird)
    grant_des_5_5 <= ((((~req[7]) & (~req[6])) & req[5]) & dird)
    grant_des_6_6 <= (((~req[7]) & req[6]) & dird)
    grant_des_7_7 <= (req[7] & dird)
    grant_des <= cat(
      grant_des_7_7, grant_des_6_6, grant_des_5_5, grant_des_4_4, grant_des_3_3, grant_des_2_2,
      grant_des_1_1, grant_des_0_0
    )
    clk_fifo_write <= cat(
      ck15_clk, ck14_clk, ck13_clk, ck12_clk, ck11_clk, ck10_clk, ck9_clk, ck8_clk, ck7_clk, ck6_clk,
      ck5_clk, ck4_clk, ck3_clk, ck2_clk, ck1_clk, ck0_clk
    )
  end
end

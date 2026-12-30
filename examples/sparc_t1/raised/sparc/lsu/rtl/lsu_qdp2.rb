# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_qdp2.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_qdp2.v:45 (fixed configuration)
class LsuQdp2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_qdp2"
  end

  output :so
  output :lsu_l2fill_data, width: 64
  output :dfq_wdata, width: 152
  output :dfq_tid, width: 2
  output :lsu_dcache_fill_data_e, width: 144
  output :lsu_ifill_pkt, width: 144
  output :lsu_pcx_fwd_pkt, width: 108
  output :lsu_cpx_pkt_strm_ack
  output :lsu_cpx_pkt_vld
  output :lsu_cpx_pkt_atm_st_cmplt
  output :lsu_cpx_pkt_tid, width: 2
  output :lsu_cpx_pkt_invwy, width: 2
  output :lsu_cpx_pkt_inv_pa, width: 5
  output :lsu_cpx_pkt_l2miss
  output :lsu_dfq_byp_invwy_vld
  output :lsu_dfq_byp_type, width: 6
  output :lsu_dfq_byp_flush
  output :lsu_dfq_byp_tid, width: 2
  output :lsu_cpu_inv_data_b13to9, width: 5
  output :lsu_cpu_inv_data_b7to2, width: 6
  output :lsu_cpu_inv_data_b0
  output :lsu_iobrdge_wr_data, width: 44
  output :lsu_iobrdge_tap_rq_type, width: 9
  output :lsu_cpx_pkt_perror_dinv
  output :lsu_cpx_pkt_perror_iinv
  output :lsu_cpx_pkt_perror_set, width: 2
  output :lsu_cpx_pkt_ld_err, width: 2
  output :lsu_dfq_byp_binit_st
  output :lsu_cpx_pkt_binit_st
  output :lsu_cpx_pkt_prefetch
  output :lsu_cpx_pkt_prefetch2
  output :lsu_dfq_byp_cpx_inv
  output :lsu_dfq_byp_stack_adr_b54, width: 2
  output :lsu_dfq_byp_stack_wrway, width: 2
  output :lsu_dfq_byp_atm
  output :dcache_iob_addr_e, width: 8
  output :st_dcfill_addr, width: 11
  output :lsu_st_way_e, width: 2
  output :lsu_dcache_iob_way_e, width: 2
  output :lsu_st_dcfill_size_e, width: 2
  output :lsu_cpx_pkt_ifill_type
  output :lsu_cpx_pkt_atomic
  input :rst_tri_en
  input :rclk
  input :si
  input :se
  input :lsu_dfill_data_sel_hi
  input :dfq_byp_ff_en
  input :dfq_rd_vld_d1
  input :dfq_rdata, width: 152
  input :cpx_spc_data_cx, width: 145
  input :stb_rdata_ramd_buf, width: 70
  input :stb_rdata_ramd_b74_buf
  input :stb_rdata_ramc_buf, width: 6
  input :lsu_stb_pcx_rvld_d1
  input :lsu_diagnstc_wr_data_e, width: 64
  input :lsu_diagnstc_dc_prty_invrt_e, width: 8
  input :mbist_write_data, width: 8
  input :cpx_fwd_pkt_en_cx
  input :lsu_cpu_dcd_sel, width: 8
  input :lsu_cpu_uhlf_sel
  input :lsu_cpxpkt_type_dcd_cx, width: 6
  input :lsu_dc_iob_access_e
  input :lsu_dcfill_data_mx_sel_e
  input :lsu_cpx_spc_inv_vld
  input :lsu_cpx_thrdid, width: 4
  input :lsu_cpx_stack_dcfill_vld
  input :pcx_rq_for_stb_d1, width: 4
  input :lsu_dfq_ld_vld
  input :lsu_dfq_st_vld
  input :lsu_dfq_ldst_vld

  wire :cpx_cpulo_inv_data, width: 14
  wire :cpx_cpuhi_inv_data, width: 14
  wire :stb_dfq_data_in, width: 83
  wire :dfq_byp_mx_data, width: 152
  wire :dfq_byp_ff_data, width: 151
  wire :st_dcfill_data, width: 128
  wire :dcache_wr_data, width: 64
  wire :ldinv_dcfill_data, width: 128
  wire :lsu_dcfill_data, width: 128
  wire :dcache_wr_parity_mod, width: 16
  wire :cpx_fwd_pkt_din, width: 108
  wire :cpx_st_dcfill_wrway, width: 2
  wire :stb_dcfill_data_mx, width: 83
  wire :clk
  wire :lsu_cpu_inv_data, width: 14
  wire :clk_stb_data, width: 4
  wire :stb_dfq_pkt_data0, width: 83
  wire :stb_dfq_pkt_data1, width: 83
  wire :stb_dfq_pkt_data2, width: 83
  wire :stb_dfq_pkt_data3, width: 83
  wire :clk_cpx_fwd_pkt_en_cx
  wire :dcache_iob_data_e, width: 64
  wire :dfq_st_data, width: 152
  wire :dfq_cpx_raw_wdata, width: 152
  wire :cpx_st_ack_addr_b54, width: 2
  wire :clk_dfq_byp_ff_en
  wire :cpx_cpulo_dcfill_wrway, width: 14
  wire :cpx_cpuhi_dcfill_wrway, width: 14
  wire :cpx_st_dcfill_wrway_sel, width: 14
  wire :st_dcfill_wrway_mxsel, width: 4
  wire :diagnstc_wr_data, width: 64
  wire :dcache_wr_parity, width: 16
  wire :ld_unc_error
  wire :parity_byte_flip, width: 16
  wire :diagnstc_wr_parity, width: 16
  wire :misc_fill_data_e, width: 64
  wire :mbist_write_data_d1, width: 8
  wire :misc_fill_parity_e, width: 4
  wire :l2fill_data_e, width: 64
  wire :stb_dfq_byp0_clken_clk
  wire :stb_dfq_byp0_clken_enb_l
  wire :stb_dfq_byp0_clken_tmb_l
  wire :stb_dfq_byp0_ff_clk
  wire :stb_dfq_byp0_ff_q, width: 83
  wire :stb_dfq_byp0_ff_se
  wire :stb_dfq_byp0_ff_si, width: 83
  wire :stb_dfq_byp1_clken_clk
  wire :stb_dfq_byp1_clken_enb_l
  wire :stb_dfq_byp1_clken_tmb_l
  wire :stb_dfq_byp1_ff_clk
  wire :stb_dfq_byp1_ff_q, width: 83
  wire :stb_dfq_byp1_ff_se
  wire :stb_dfq_byp1_ff_si, width: 83
  wire :stb_dfq_byp2_clken_clk
  wire :stb_dfq_byp2_clken_enb_l
  wire :stb_dfq_byp2_clken_tmb_l
  wire :stb_dfq_byp2_ff_clk
  wire :stb_dfq_byp2_ff_q, width: 83
  wire :stb_dfq_byp2_ff_se
  wire :stb_dfq_byp2_ff_si, width: 83
  wire :stb_dfq_byp3_clken_clk
  wire :stb_dfq_byp3_clken_enb_l
  wire :stb_dfq_byp3_clken_tmb_l
  wire :stb_dfq_byp3_ff_clk
  wire :stb_dfq_byp3_ff_q, width: 83
  wire :stb_dfq_byp3_ff_se
  wire :stb_dfq_byp3_ff_si, width: 83
  wire :stb_data_mx_dout, width: 83
  wire :stb_data_mx_sel0
  wire :stb_data_mx_sel1
  wire :stb_data_mx_sel2
  wire :stb_data_mx_sel3
  wire :fwdpkt_clken_enb_l
  wire :fwdpkt_clken_tmb_l
  wire :fwdpkt_ff_q, width: 108
  wire :fwdpkt_ff_se
  wire :fwdpkt_ff_si, width: 108
  wire :dfq_st_data_mx_dout, width: 152
  wire :dfq_st_data_mx_sel1
  wire :dfq_byp_mx_dout, width: 152
  wire :dfq_byp_mx_sel1
  wire :dfq_byp_ff_en_clken_enb_l
  wire :dfq_byp_ff_en_clken_tmb_l
  wire :dfq_data_stg_din, width: 151
  wire :dfq_data_stg_q, width: 151
  wire :dfq_data_stg_se
  wire :dfq_data_stg_si, width: 151
  wire :invfld_lo_sel_dout, width: 14
  wire :invfld_lo_sel_in0, width: 14
  wire :invfld_lo_sel_in1, width: 14
  wire :invfld_lo_sel_in2, width: 14
  wire :invfld_lo_sel_in3, width: 14
  wire :invfld_lo_sel_sel0
  wire :invfld_lo_sel_sel1
  wire :invfld_lo_sel_sel2
  wire :invfld_lo_sel_sel3
  wire :invfld_hi_sel_dout, width: 14
  wire :invfld_hi_sel_in0, width: 14
  wire :invfld_hi_sel_in1, width: 14
  wire :invfld_hi_sel_in2, width: 14
  wire :invfld_hi_sel_in3, width: 14
  wire :invfld_hi_sel_sel0
  wire :invfld_hi_sel_sel1
  wire :invfld_hi_sel_sel2
  wire :invfld_hi_sel_sel3
  wire :invfld_sel_dout, width: 14
  wire :invfld_sel_sel0
  wire :st_dcfill_wrway_lo_dout, width: 14
  wire :st_dcfill_wrway_lo_in0, width: 14
  wire :st_dcfill_wrway_lo_in1, width: 14
  wire :st_dcfill_wrway_lo_in2, width: 14
  wire :st_dcfill_wrway_lo_in3, width: 14
  wire :st_dcfill_wrway_lo_sel0
  wire :st_dcfill_wrway_lo_sel1
  wire :st_dcfill_wrway_lo_sel2
  wire :st_dcfill_wrway_lo_sel3
  wire :st_dcfill_wrway_hi_dout, width: 14
  wire :st_dcfill_wrway_hi_in0, width: 14
  wire :st_dcfill_wrway_hi_in1, width: 14
  wire :st_dcfill_wrway_hi_in2, width: 14
  wire :st_dcfill_wrway_hi_in3, width: 14
  wire :st_dcfill_wrway_hi_sel0
  wire :st_dcfill_wrway_hi_sel1
  wire :st_dcfill_wrway_hi_sel2
  wire :st_dcfill_wrway_hi_sel3
  wire :st_dcfill_wrway_sel_dout, width: 14
  wire :st_dcfill_wrway_sel_sel0
  wire :st_dcfill_wrway_sel_b54_dout, width: 2
  wire :st_dcfill_wrway_sel_b54_in0, width: 2
  wire :st_dcfill_wrway_sel_b54_in1, width: 2
  wire :st_dcfill_wrway_sel_b54_in2, width: 2
  wire :st_dcfill_wrway_sel_b54_in3, width: 2
  wire :st_dcfill_wrway_sel_b54_sel0
  wire :st_dcfill_wrway_sel_b54_sel1
  wire :st_dcfill_wrway_sel_b54_sel2
  wire :st_dcfill_wrway_sel_b54_sel3
  wire :diagnstc_wr_data_ff_q, width: 64
  wire :diagnstc_wr_data_ff_se
  wire :diagnstc_wr_data_ff_si, width: 64
  wire :dcwr_sel_dout, width: 64
  wire :dcwr_sel_in0, width: 64
  wire :dcwr_sel_sel1
  wire :dfq_pkt_src_dout, width: 128
  wire :dfq_pkt_src_sel0
  wire :parity_gen_parity_out, width: 16
  wire :dcache_wr_parity_mod_mux_dout, width: 16
  wire :dcache_wr_parity_mod_mux_sel0
  wire :mbist_write_data_ff_q, width: 8
  wire :mbist_write_data_ff_se
  wire :mbist_write_data_ff_si, width: 8
  wire :misc_fill_data_e_mux_dout, width: 64
  wire :misc_fill_data_e_mux_in1, width: 64
  wire :misc_fill_data_e_mux_sel1
  wire :lsu_dcache_fill_data_e_mux_dout, width: 144
  wire :lsu_dcache_fill_data_e_mux_in0, width: 144
  wire :lsu_dcache_fill_data_e_mux_in1, width: 144
  wire :lsu_dcache_fill_data_e_mux_sel1
  wire :half_sel_dout, width: 64
  wire :half_sel_in0, width: 64
  wire :half_sel_in1, width: 64
  wire :half_sel_sel1
  wire :stgm_l2fd_q, width: 64
  wire :stgm_l2fd_si, width: 64
  wire :lsu_dfq_byp_type_1_0, width: 2
  wire :lsu_dfq_byp_type_2_2
  wire :lsu_dfq_byp_type_5_3, width: 3
  wire :st_dcfill_wrway_mxsel_0_0
  wire :st_dcfill_wrway_mxsel_1_1
  wire :st_dcfill_wrway_mxsel_2_2
  wire :st_dcfill_wrway_mxsel_3_3
  wire :cpx_st_ack_addr_b54_0_0
  wire :cpx_st_ack_addr_b54_1_1

  instance :stb_dfq_byp0_clken, ClkenBuf
  port [:stb_dfq_byp0_clken, :clk] => :stb_dfq_byp0_clken_clk
  port :clk => [:stb_dfq_byp0_clken, :rclk]
  port :stb_dfq_byp0_clken_enb_l => [:stb_dfq_byp0_clken, :enb_l]
  port :stb_dfq_byp0_clken_tmb_l => [:stb_dfq_byp0_clken, :tmb_l]

  instance :stb_dfq_byp0_ff, DffS327, SIZE: 83
  port :stb_dfq_data_in => [:stb_dfq_byp0_ff, :din]
  port :stb_dfq_byp0_ff_clk => [:stb_dfq_byp0_ff, :clk]
  port [:stb_dfq_byp0_ff, :q] => :stb_dfq_byp0_ff_q
  port :stb_dfq_byp0_ff_se => [:stb_dfq_byp0_ff, :se]
  port :stb_dfq_byp0_ff_si => [:stb_dfq_byp0_ff, :si]

  instance :stb_dfq_byp1_clken, ClkenBuf
  port [:stb_dfq_byp1_clken, :clk] => :stb_dfq_byp1_clken_clk
  port :clk => [:stb_dfq_byp1_clken, :rclk]
  port :stb_dfq_byp1_clken_enb_l => [:stb_dfq_byp1_clken, :enb_l]
  port :stb_dfq_byp1_clken_tmb_l => [:stb_dfq_byp1_clken, :tmb_l]

  instance :stb_dfq_byp1_ff, DffS327, SIZE: 83
  port :stb_dfq_data_in => [:stb_dfq_byp1_ff, :din]
  port :stb_dfq_byp1_ff_clk => [:stb_dfq_byp1_ff, :clk]
  port [:stb_dfq_byp1_ff, :q] => :stb_dfq_byp1_ff_q
  port :stb_dfq_byp1_ff_se => [:stb_dfq_byp1_ff, :se]
  port :stb_dfq_byp1_ff_si => [:stb_dfq_byp1_ff, :si]

  instance :stb_dfq_byp2_clken, ClkenBuf
  port [:stb_dfq_byp2_clken, :clk] => :stb_dfq_byp2_clken_clk
  port :clk => [:stb_dfq_byp2_clken, :rclk]
  port :stb_dfq_byp2_clken_enb_l => [:stb_dfq_byp2_clken, :enb_l]
  port :stb_dfq_byp2_clken_tmb_l => [:stb_dfq_byp2_clken, :tmb_l]

  instance :stb_dfq_byp2_ff, DffS327, SIZE: 83
  port :stb_dfq_data_in => [:stb_dfq_byp2_ff, :din]
  port :stb_dfq_byp2_ff_clk => [:stb_dfq_byp2_ff, :clk]
  port [:stb_dfq_byp2_ff, :q] => :stb_dfq_byp2_ff_q
  port :stb_dfq_byp2_ff_se => [:stb_dfq_byp2_ff, :se]
  port :stb_dfq_byp2_ff_si => [:stb_dfq_byp2_ff, :si]

  instance :stb_dfq_byp3_clken, ClkenBuf
  port [:stb_dfq_byp3_clken, :clk] => :stb_dfq_byp3_clken_clk
  port :clk => [:stb_dfq_byp3_clken, :rclk]
  port :stb_dfq_byp3_clken_enb_l => [:stb_dfq_byp3_clken, :enb_l]
  port :stb_dfq_byp3_clken_tmb_l => [:stb_dfq_byp3_clken, :tmb_l]

  instance :stb_dfq_byp3_ff, DffS327, SIZE: 83
  port :stb_dfq_data_in => [:stb_dfq_byp3_ff, :din]
  port :stb_dfq_byp3_ff_clk => [:stb_dfq_byp3_ff, :clk]
  port [:stb_dfq_byp3_ff, :q] => :stb_dfq_byp3_ff_q
  port :stb_dfq_byp3_ff_se => [:stb_dfq_byp3_ff, :se]
  port :stb_dfq_byp3_ff_si => [:stb_dfq_byp3_ff, :si]

  instance :stb_data_mx, Mux4ds328, SIZE: 83
  port [:stb_data_mx, :dout] => :stb_data_mx_dout
  port :stb_dfq_pkt_data0 => [:stb_data_mx, :in0]
  port :stb_dfq_pkt_data1 => [:stb_data_mx, :in1]
  port :stb_dfq_pkt_data2 => [:stb_data_mx, :in2]
  port :stb_dfq_pkt_data3 => [:stb_data_mx, :in3]
  port :stb_data_mx_sel0 => [:stb_data_mx, :sel0]
  port :stb_data_mx_sel1 => [:stb_data_mx, :sel1]
  port :stb_data_mx_sel2 => [:stb_data_mx, :sel2]
  port :stb_data_mx_sel3 => [:stb_data_mx, :sel3]

  instance :fwdpkt_clken, ClkenBuf
  port [:fwdpkt_clken, :clk] => :clk_cpx_fwd_pkt_en_cx
  port :clk => [:fwdpkt_clken, :rclk]
  port :fwdpkt_clken_enb_l => [:fwdpkt_clken, :enb_l]
  port :fwdpkt_clken_tmb_l => [:fwdpkt_clken, :tmb_l]

  instance :fwdpkt_ff, DffS329, SIZE: 108
  port :cpx_fwd_pkt_din => [:fwdpkt_ff, :din]
  port :clk_cpx_fwd_pkt_en_cx => [:fwdpkt_ff, :clk]
  port [:fwdpkt_ff, :q] => :fwdpkt_ff_q
  port :fwdpkt_ff_se => [:fwdpkt_ff, :se]
  port :fwdpkt_ff_si => [:fwdpkt_ff, :si]

  instance :dfq_st_data_mx, Mux2ds330, SIZE: 152
  port [:dfq_st_data_mx, :dout] => :dfq_st_data_mx_dout
  port :dfq_st_data => [:dfq_st_data_mx, :in0]
  port :dfq_cpx_raw_wdata => [:dfq_st_data_mx, :in1]
  port :lsu_cpx_stack_dcfill_vld => [:dfq_st_data_mx, :sel0]
  port :dfq_st_data_mx_sel1 => [:dfq_st_data_mx, :sel1]

  instance :dfq_byp_mx, Mux2ds330, SIZE: 152
  port [:dfq_byp_mx, :dout] => :dfq_byp_mx_dout
  port :dfq_rdata => [:dfq_byp_mx, :in0]
  port :dfq_cpx_raw_wdata => [:dfq_byp_mx, :in1]
  port :dfq_rd_vld_d1 => [:dfq_byp_mx, :sel0]
  port :dfq_byp_mx_sel1 => [:dfq_byp_mx, :sel1]

  instance :dfq_byp_ff_en_clken, ClkenBuf
  port [:dfq_byp_ff_en_clken, :clk] => :clk_dfq_byp_ff_en
  port :clk => [:dfq_byp_ff_en_clken, :rclk]
  port :dfq_byp_ff_en_clken_enb_l => [:dfq_byp_ff_en_clken, :enb_l]
  port :dfq_byp_ff_en_clken_tmb_l => [:dfq_byp_ff_en_clken, :tmb_l]

  instance :dfq_data_stg, DffS331, SIZE: 151
  port :dfq_data_stg_din => [:dfq_data_stg, :din]
  port :clk_dfq_byp_ff_en => [:dfq_data_stg, :clk]
  port [:dfq_data_stg, :q] => :dfq_data_stg_q
  port :dfq_data_stg_se => [:dfq_data_stg, :se]
  port :dfq_data_stg_si => [:dfq_data_stg, :si]

  instance :invfld_lo_sel, Mux4ds300, SIZE: 14
  port [:invfld_lo_sel, :dout] => :invfld_lo_sel_dout
  port :invfld_lo_sel_in0 => [:invfld_lo_sel, :in0]
  port :invfld_lo_sel_in1 => [:invfld_lo_sel, :in1]
  port :invfld_lo_sel_in2 => [:invfld_lo_sel, :in2]
  port :invfld_lo_sel_in3 => [:invfld_lo_sel, :in3]
  port :invfld_lo_sel_sel0 => [:invfld_lo_sel, :sel0]
  port :invfld_lo_sel_sel1 => [:invfld_lo_sel, :sel1]
  port :invfld_lo_sel_sel2 => [:invfld_lo_sel, :sel2]
  port :invfld_lo_sel_sel3 => [:invfld_lo_sel, :sel3]

  instance :invfld_hi_sel, Mux4ds300, SIZE: 14
  port [:invfld_hi_sel, :dout] => :invfld_hi_sel_dout
  port :invfld_hi_sel_in0 => [:invfld_hi_sel, :in0]
  port :invfld_hi_sel_in1 => [:invfld_hi_sel, :in1]
  port :invfld_hi_sel_in2 => [:invfld_hi_sel, :in2]
  port :invfld_hi_sel_in3 => [:invfld_hi_sel, :in3]
  port :invfld_hi_sel_sel0 => [:invfld_hi_sel, :sel0]
  port :invfld_hi_sel_sel1 => [:invfld_hi_sel, :sel1]
  port :invfld_hi_sel_sel2 => [:invfld_hi_sel, :sel2]
  port :invfld_hi_sel_sel3 => [:invfld_hi_sel, :sel3]

  instance :invfld_sel, Mux2ds332, SIZE: 14
  port [:invfld_sel, :dout] => :invfld_sel_dout
  port :cpx_cpulo_inv_data => [:invfld_sel, :in0]
  port :cpx_cpuhi_inv_data => [:invfld_sel, :in1]
  port :invfld_sel_sel0 => [:invfld_sel, :sel0]
  port :lsu_cpu_uhlf_sel => [:invfld_sel, :sel1]

  instance :st_dcfill_wrway_lo, Mux4ds300, SIZE: 14
  port [:st_dcfill_wrway_lo, :dout] => :st_dcfill_wrway_lo_dout
  port :st_dcfill_wrway_lo_in0 => [:st_dcfill_wrway_lo, :in0]
  port :st_dcfill_wrway_lo_in1 => [:st_dcfill_wrway_lo, :in1]
  port :st_dcfill_wrway_lo_in2 => [:st_dcfill_wrway_lo, :in2]
  port :st_dcfill_wrway_lo_in3 => [:st_dcfill_wrway_lo, :in3]
  port :st_dcfill_wrway_lo_sel0 => [:st_dcfill_wrway_lo, :sel0]
  port :st_dcfill_wrway_lo_sel1 => [:st_dcfill_wrway_lo, :sel1]
  port :st_dcfill_wrway_lo_sel2 => [:st_dcfill_wrway_lo, :sel2]
  port :st_dcfill_wrway_lo_sel3 => [:st_dcfill_wrway_lo, :sel3]

  instance :st_dcfill_wrway_hi, Mux4ds300, SIZE: 14
  port [:st_dcfill_wrway_hi, :dout] => :st_dcfill_wrway_hi_dout
  port :st_dcfill_wrway_hi_in0 => [:st_dcfill_wrway_hi, :in0]
  port :st_dcfill_wrway_hi_in1 => [:st_dcfill_wrway_hi, :in1]
  port :st_dcfill_wrway_hi_in2 => [:st_dcfill_wrway_hi, :in2]
  port :st_dcfill_wrway_hi_in3 => [:st_dcfill_wrway_hi, :in3]
  port :st_dcfill_wrway_hi_sel0 => [:st_dcfill_wrway_hi, :sel0]
  port :st_dcfill_wrway_hi_sel1 => [:st_dcfill_wrway_hi, :sel1]
  port :st_dcfill_wrway_hi_sel2 => [:st_dcfill_wrway_hi, :sel2]
  port :st_dcfill_wrway_hi_sel3 => [:st_dcfill_wrway_hi, :sel3]

  instance :st_dcfill_wrway_sel, Mux2ds332, SIZE: 14
  port [:st_dcfill_wrway_sel, :dout] => :st_dcfill_wrway_sel_dout
  port :cpx_cpulo_dcfill_wrway => [:st_dcfill_wrway_sel, :in0]
  port :cpx_cpuhi_dcfill_wrway => [:st_dcfill_wrway_sel, :in1]
  port :st_dcfill_wrway_sel_sel0 => [:st_dcfill_wrway_sel, :sel0]
  port :lsu_cpu_uhlf_sel => [:st_dcfill_wrway_sel, :sel1]

  instance :st_dcfill_wrway_sel_b54, Mux4ds90, SIZE: 2
  port [:st_dcfill_wrway_sel_b54, :dout] => :st_dcfill_wrway_sel_b54_dout
  port :st_dcfill_wrway_sel_b54_in0 => [:st_dcfill_wrway_sel_b54, :in0]
  port :st_dcfill_wrway_sel_b54_in1 => [:st_dcfill_wrway_sel_b54, :in1]
  port :st_dcfill_wrway_sel_b54_in2 => [:st_dcfill_wrway_sel_b54, :in2]
  port :st_dcfill_wrway_sel_b54_in3 => [:st_dcfill_wrway_sel_b54, :in3]
  port :st_dcfill_wrway_sel_b54_sel0 => [:st_dcfill_wrway_sel_b54, :sel0]
  port :st_dcfill_wrway_sel_b54_sel1 => [:st_dcfill_wrway_sel_b54, :sel1]
  port :st_dcfill_wrway_sel_b54_sel2 => [:st_dcfill_wrway_sel_b54, :sel2]
  port :st_dcfill_wrway_sel_b54_sel3 => [:st_dcfill_wrway_sel_b54, :sel3]

  instance :diagnstc_wr_data_ff, DffS79, SIZE: 64
  port :lsu_diagnstc_wr_data_e => [:diagnstc_wr_data_ff, :din]
  port :clk => [:diagnstc_wr_data_ff, :clk]
  port [:diagnstc_wr_data_ff, :q] => :diagnstc_wr_data_ff_q
  port :diagnstc_wr_data_ff_se => [:diagnstc_wr_data_ff, :se]
  port :diagnstc_wr_data_ff_si => [:diagnstc_wr_data_ff, :si]

  instance :dcwr_sel, Mux2ds118, SIZE: 64
  port [:dcwr_sel, :dout] => :dcwr_sel_dout
  port :dcwr_sel_in0 => [:dcwr_sel, :in0]
  port :diagnstc_wr_data => [:dcwr_sel, :in1]
  port :lsu_dfq_st_vld => [:dcwr_sel, :sel0]
  port :dcwr_sel_sel1 => [:dcwr_sel, :sel1]

  instance :dfq_pkt_src, Mux2ds333, SIZE: 128
  port [:dfq_pkt_src, :dout] => :dfq_pkt_src_dout
  port :st_dcfill_data => [:dfq_pkt_src, :in0]
  port :ldinv_dcfill_data => [:dfq_pkt_src, :in1]
  port :dfq_pkt_src_sel0 => [:dfq_pkt_src, :sel0]
  port :lsu_dfq_ld_vld => [:dfq_pkt_src, :sel1]

  instance :parity_gen, LsuDcParityGen334
  port [:parity_gen, :parity_out] => :parity_gen_parity_out
  port :lsu_dcfill_data => [:parity_gen, :data_in]

  instance :dcache_wr_parity_mod_mux, Mux2ds105, SIZE: 16
  port [:dcache_wr_parity_mod_mux, :dout] => :dcache_wr_parity_mod_mux_dout
  port :diagnstc_wr_parity => [:dcache_wr_parity_mod_mux, :in0]
  port :parity_byte_flip => [:dcache_wr_parity_mod_mux, :in1]
  port :dcache_wr_parity_mod_mux_sel0 => [:dcache_wr_parity_mod_mux, :sel0]
  port :lsu_dfq_ldst_vld => [:dcache_wr_parity_mod_mux, :sel1]

  instance :mbist_write_data_ff, DffS99, SIZE: 8
  port :mbist_write_data => [:mbist_write_data_ff, :din]
  port :clk => [:mbist_write_data_ff, :clk]
  port [:mbist_write_data_ff, :q] => :mbist_write_data_ff_q
  port :mbist_write_data_ff_se => [:mbist_write_data_ff, :se]
  port :mbist_write_data_ff_si => [:mbist_write_data_ff, :si]

  instance :misc_fill_data_e_mux, Mux2ds118, SIZE: 64
  port [:misc_fill_data_e_mux, :dout] => :misc_fill_data_e_mux_dout
  port :dcache_iob_data_e => [:misc_fill_data_e_mux, :in0]
  port :misc_fill_data_e_mux_in1 => [:misc_fill_data_e_mux, :in1]
  port :lsu_dc_iob_access_e => [:misc_fill_data_e_mux, :sel0]
  port :misc_fill_data_e_mux_sel1 => [:misc_fill_data_e_mux, :sel1]

  instance :lsu_dcache_fill_data_e_mux, Mux2ds335, SIZE: 144
  port [:lsu_dcache_fill_data_e_mux, :dout] => :lsu_dcache_fill_data_e_mux_dout
  port :lsu_dcache_fill_data_e_mux_in0 => [:lsu_dcache_fill_data_e_mux, :in0]
  port :lsu_dcache_fill_data_e_mux_in1 => [:lsu_dcache_fill_data_e_mux, :in1]
  port :lsu_dcfill_data_mx_sel_e => [:lsu_dcache_fill_data_e_mux, :sel0]
  port :lsu_dcache_fill_data_e_mux_sel1 => [:lsu_dcache_fill_data_e_mux, :sel1]

  instance :half_sel, Mux2ds118, SIZE: 64
  port [:half_sel, :dout] => :half_sel_dout
  port :half_sel_in0 => [:half_sel, :in0]
  port :half_sel_in1 => [:half_sel, :in1]
  port :lsu_dfill_data_sel_hi => [:half_sel, :sel0]
  port :half_sel_sel1 => [:half_sel, :sel1]

  instance :stgm_l2fd, DffS79, SIZE: 64
  port :l2fill_data_e => [:stgm_l2fd, :din]
  port :clk => [:stgm_l2fd, :clk]
  port [:stgm_l2fd, :q] => :stgm_l2fd_q
  port :se => [:stgm_l2fd, :se]
  port :stgm_l2fd_si => [:stgm_l2fd, :si]

  behavior do
    clk <= rclk
    stb_dfq_data_in <= cat(
      lsu_stb_pcx_rvld_d1, stb_rdata_ramd_b74_buf, lit(0, width: 2), lit(0, width: 3),
      stb_rdata_ramd_buf[69..68], cat(stb_rdata_ramc_buf, stb_rdata_ramd_buf[67..64]),
      stb_rdata_ramd_buf[63..0]
    )
    cpx_fwd_pkt_din <= cat(cpx_spc_data_cx[136], cpx_spc_data_cx[133..131], cpx_spc_data_cx[103..0])
    dcache_iob_addr_e <= lsu_pcx_fwd_pkt[74..67]
    lsu_dcache_iob_way_e <= cat(lsu_pcx_fwd_pkt[76], lsu_pcx_fwd_pkt[75])
    dcache_iob_data_e <= lsu_pcx_fwd_pkt[63..0]
    lsu_iobrdge_wr_data <= lsu_pcx_fwd_pkt[43..0]
    lsu_iobrdge_tap_rq_type <= cat(lsu_pcx_fwd_pkt[107], lsu_pcx_fwd_pkt[103..96])
    dfq_cpx_raw_wdata <= cat(lsu_cpx_spc_inv_vld, lsu_cpxpkt_type_dcd_cx, cpx_spc_data_cx)
    dfq_st_data <= cat(
      lsu_cpx_spc_inv_vld, lsu_cpxpkt_type_dcd_cx, cpx_spc_data_cx[144..87], cpx_st_ack_addr_b54,
      cpx_st_dcfill_wrway, stb_dcfill_data_mx
    )
    lsu_dfq_byp_cpx_inv <= dfq_byp_mx_data[151]
    lsu_dfq_byp_tid <= dfq_byp_mx_data[135..134]
    lsu_dfq_byp_flush <= dfq_byp_mx_data[136]
    lsu_dfq_byp_invwy_vld <= dfq_byp_mx_data[133]
    lsu_dfq_byp_binit_st <= dfq_byp_mx_data[125]
    lsu_dfq_byp_stack_adr_b54 <= dfq_byp_mx_data[86..85]
    lsu_dfq_byp_stack_wrway <= dfq_byp_mx_data[84..83]
    lsu_ifill_pkt <= dfq_byp_mx_data[143..0]
    lsu_dfq_byp_atm <= dfq_byp_mx_data[129]
    dfq_tid <= dfq_byp_ff_data[135..134]
    lsu_cpx_pkt_ifill_type <= dfq_byp_ff_data[149]
    lsu_cpx_pkt_tid <= dfq_byp_ff_data[135..134]
    lsu_cpx_pkt_vld <= dfq_byp_ff_data[144]
    lsu_cpx_pkt_atm_st_cmplt <= dfq_byp_ff_data[129]
    lsu_cpx_pkt_invwy <= dfq_byp_ff_data[132..131]
    lsu_cpx_pkt_strm_ack <= dfq_byp_ff_data[146]
    lsu_cpx_pkt_inv_pa <= dfq_byp_ff_data[116..112]
    lsu_cpx_pkt_atomic <= (dfq_byp_ff_data[129] | dfq_byp_ff_data[131])
    lsu_cpx_pkt_binit_st <= dfq_byp_ff_data[125]
    lsu_cpx_pkt_prefetch <= dfq_byp_ff_data[128]
    lsu_cpx_pkt_prefetch2 <= dfq_byp_ff_data[128]
    lsu_cpx_pkt_perror_iinv <= dfq_byp_ff_data[124]
    lsu_cpx_pkt_perror_dinv <= dfq_byp_ff_data[123]
    lsu_cpx_pkt_perror_set <= dfq_byp_ff_data[122..121]
    lsu_cpx_pkt_ld_err <= dfq_byp_ff_data[138..137]
    lsu_cpx_pkt_l2miss <= dfq_byp_ff_data[139]
    lsu_cpu_inv_data_b13to9 <= lsu_cpu_inv_data[13..9]
    lsu_cpu_inv_data_b7to2 <= lsu_cpu_inv_data[7..2]
    lsu_cpu_inv_data_b0 <= lsu_cpu_inv_data[0]
    st_dcfill_data <= cat(dcache_wr_data, dcache_wr_data)
    st_dcfill_addr <= cat(dfq_byp_ff_data[116..112], dfq_byp_ff_data[86..85], dfq_byp_ff_data[67..64])
    lsu_st_way_e <= dfq_byp_ff_data[84..83]
    lsu_st_dcfill_size_e <= dfq_byp_ff_data[75..74]
    ldinv_dcfill_data <= dfq_byp_ff_data[127..0]
    ld_unc_error <= (dfq_byp_ff_data[138] & dfq_byp_ff_data[150])
    parity_byte_flip <= (dcache_wr_parity ^ ld_unc_error.replicate(16))
    diagnstc_wr_parity <= (cat(lsu_diagnstc_dc_prty_invrt_e, lsu_diagnstc_dc_prty_invrt_e) ^ dcache_wr_parity)
    misc_fill_parity_e <= ((~lsu_dc_iob_access_e).replicate(4) & mbist_write_data_d1[3..0])
    stb_dfq_byp0_clken_enb_l <= (~pcx_rq_for_stb_d1[0])
    stb_dfq_byp0_clken_tmb_l <= (~se)
    stb_dfq_byp0_ff_clk <= stb_dfq_byp0_clken_clk
    stb_dfq_pkt_data0 <= stb_dfq_byp0_ff_q
    stb_dfq_byp0_ff_se <= lit(0, width: 1)
    stb_dfq_byp0_ff_si <= lit(0, width: 83)
    stb_dfq_byp1_clken_enb_l <= (~pcx_rq_for_stb_d1[1])
    stb_dfq_byp1_clken_tmb_l <= (~se)
    stb_dfq_byp1_ff_clk <= stb_dfq_byp1_clken_clk
    stb_dfq_pkt_data1 <= stb_dfq_byp1_ff_q
    stb_dfq_byp1_ff_se <= lit(0, width: 1)
    stb_dfq_byp1_ff_si <= lit(0, width: 83)
    stb_dfq_byp2_clken_enb_l <= (~pcx_rq_for_stb_d1[2])
    stb_dfq_byp2_clken_tmb_l <= (~se)
    stb_dfq_byp2_ff_clk <= stb_dfq_byp2_clken_clk
    stb_dfq_pkt_data2 <= stb_dfq_byp2_ff_q
    stb_dfq_byp2_ff_se <= lit(0, width: 1)
    stb_dfq_byp2_ff_si <= lit(0, width: 83)
    stb_dfq_byp3_clken_enb_l <= (~pcx_rq_for_stb_d1[3])
    stb_dfq_byp3_clken_tmb_l <= (~se)
    stb_dfq_byp3_ff_clk <= stb_dfq_byp3_clken_clk
    stb_dfq_pkt_data3 <= stb_dfq_byp3_ff_q
    stb_dfq_byp3_ff_se <= lit(0, width: 1)
    stb_dfq_byp3_ff_si <= lit(0, width: 83)
    stb_dcfill_data_mx <= stb_data_mx_dout
    stb_data_mx_sel0 <= lsu_cpx_thrdid[0]
    stb_data_mx_sel1 <= lsu_cpx_thrdid[1]
    stb_data_mx_sel2 <= lsu_cpx_thrdid[2]
    stb_data_mx_sel3 <= lsu_cpx_thrdid[3]
    fwdpkt_clken_enb_l <= (~cpx_fwd_pkt_en_cx)
    fwdpkt_clken_tmb_l <= (~se)
    lsu_pcx_fwd_pkt <= fwdpkt_ff_q
    fwdpkt_ff_se <= lit(0, width: 1)
    fwdpkt_ff_si <= lit(0, width: 108)
    dfq_wdata <= dfq_st_data_mx_dout
    dfq_st_data_mx_sel1 <= (~lsu_cpx_stack_dcfill_vld)
    dfq_byp_mx_data <= dfq_byp_mx_dout
    dfq_byp_mx_sel1 <= (~dfq_rd_vld_d1)
    dfq_byp_ff_en_clken_enb_l <= (~dfq_byp_ff_en)
    dfq_byp_ff_en_clken_tmb_l <= (~se)
    dfq_data_stg_din <= dfq_byp_mx_data[150..0]
    dfq_byp_ff_data <= dfq_data_stg_q
    dfq_data_stg_se <= lit(0, width: 1)
    dfq_data_stg_si <= lit(0, width: 151)
    cpx_cpulo_inv_data <= invfld_lo_sel_dout
    invfld_lo_sel_in0 <= cat(
      dfq_byp_mx_data[90..88], dfq_byp_mx_data[59..56], dfq_byp_mx_data[34..32],
      dfq_byp_mx_data[3..0]
    )
    invfld_lo_sel_in1 <= cat(
      dfq_byp_mx_data[93..91], dfq_byp_mx_data[63..60], dfq_byp_mx_data[37..35],
      dfq_byp_mx_data[7..4]
    )
    invfld_lo_sel_in2 <= cat(
      dfq_byp_mx_data[96..94], dfq_byp_mx_data[67..64], dfq_byp_mx_data[40..38],
      dfq_byp_mx_data[11..8]
    )
    invfld_lo_sel_in3 <= cat(
      dfq_byp_mx_data[99..97], dfq_byp_mx_data[71..68], dfq_byp_mx_data[43..41],
      dfq_byp_mx_data[15..12]
    )
    invfld_lo_sel_sel0 <= lsu_cpu_dcd_sel[0]
    invfld_lo_sel_sel1 <= lsu_cpu_dcd_sel[1]
    invfld_lo_sel_sel2 <= lsu_cpu_dcd_sel[2]
    invfld_lo_sel_sel3 <= lsu_cpu_dcd_sel[3]
    cpx_cpuhi_inv_data <= invfld_hi_sel_dout
    invfld_hi_sel_in0 <= cat(
      dfq_byp_mx_data[102..100], dfq_byp_mx_data[75..72], dfq_byp_mx_data[46..44],
      dfq_byp_mx_data[19..16]
    )
    invfld_hi_sel_in1 <= cat(
      dfq_byp_mx_data[105..103], dfq_byp_mx_data[79..76], dfq_byp_mx_data[49..47],
      dfq_byp_mx_data[23..20]
    )
    invfld_hi_sel_in2 <= cat(
      dfq_byp_mx_data[108..106], dfq_byp_mx_data[83..80], dfq_byp_mx_data[52..50],
      dfq_byp_mx_data[27..24]
    )
    invfld_hi_sel_in3 <= cat(
      dfq_byp_mx_data[111..109], dfq_byp_mx_data[87..84], dfq_byp_mx_data[55..53],
      dfq_byp_mx_data[31..28]
    )
    invfld_hi_sel_sel0 <= lsu_cpu_dcd_sel[4]
    invfld_hi_sel_sel1 <= lsu_cpu_dcd_sel[5]
    invfld_hi_sel_sel2 <= lsu_cpu_dcd_sel[6]
    invfld_hi_sel_sel3 <= lsu_cpu_dcd_sel[7]
    lsu_cpu_inv_data <= invfld_sel_dout
    invfld_sel_sel0 <= (~lsu_cpu_uhlf_sel)
    cpx_cpulo_dcfill_wrway <= st_dcfill_wrway_lo_dout
    st_dcfill_wrway_lo_in0 <= cat(
      cpx_spc_data_cx[90..88], cpx_spc_data_cx[59..56], cpx_spc_data_cx[34..32],
      cpx_spc_data_cx[3..0]
    )
    st_dcfill_wrway_lo_in1 <= cat(
      cpx_spc_data_cx[93..91], cpx_spc_data_cx[63..60], cpx_spc_data_cx[37..35],
      cpx_spc_data_cx[7..4]
    )
    st_dcfill_wrway_lo_in2 <= cat(
      cpx_spc_data_cx[96..94], cpx_spc_data_cx[67..64], cpx_spc_data_cx[40..38],
      cpx_spc_data_cx[11..8]
    )
    st_dcfill_wrway_lo_in3 <= cat(
      cpx_spc_data_cx[99..97], cpx_spc_data_cx[71..68], cpx_spc_data_cx[43..41],
      cpx_spc_data_cx[15..12]
    )
    st_dcfill_wrway_lo_sel0 <= lsu_cpu_dcd_sel[0]
    st_dcfill_wrway_lo_sel1 <= lsu_cpu_dcd_sel[1]
    st_dcfill_wrway_lo_sel2 <= lsu_cpu_dcd_sel[2]
    st_dcfill_wrway_lo_sel3 <= lsu_cpu_dcd_sel[3]
    cpx_cpuhi_dcfill_wrway <= st_dcfill_wrway_hi_dout
    st_dcfill_wrway_hi_in0 <= cat(
      cpx_spc_data_cx[102..100], cpx_spc_data_cx[75..72], cpx_spc_data_cx[46..44],
      cpx_spc_data_cx[19..16]
    )
    st_dcfill_wrway_hi_in1 <= cat(
      cpx_spc_data_cx[105..103], cpx_spc_data_cx[79..76], cpx_spc_data_cx[49..47],
      cpx_spc_data_cx[23..20]
    )
    st_dcfill_wrway_hi_in2 <= cat(
      cpx_spc_data_cx[108..106], cpx_spc_data_cx[83..80], cpx_spc_data_cx[52..50],
      cpx_spc_data_cx[27..24]
    )
    st_dcfill_wrway_hi_in3 <= cat(
      cpx_spc_data_cx[111..109], cpx_spc_data_cx[87..84], cpx_spc_data_cx[55..53],
      cpx_spc_data_cx[31..28]
    )
    st_dcfill_wrway_hi_sel0 <= lsu_cpu_dcd_sel[4]
    st_dcfill_wrway_hi_sel1 <= lsu_cpu_dcd_sel[5]
    st_dcfill_wrway_hi_sel2 <= lsu_cpu_dcd_sel[6]
    st_dcfill_wrway_hi_sel3 <= lsu_cpu_dcd_sel[7]
    cpx_st_dcfill_wrway_sel <= st_dcfill_wrway_sel_dout
    st_dcfill_wrway_sel_sel0 <= (~lsu_cpu_uhlf_sel)
    cpx_st_dcfill_wrway <= st_dcfill_wrway_sel_b54_dout
    st_dcfill_wrway_sel_b54_in0 <= cpx_st_dcfill_wrway_sel[3..2]
    st_dcfill_wrway_sel_b54_in1 <= cpx_st_dcfill_wrway_sel[6..5]
    st_dcfill_wrway_sel_b54_in2 <= cpx_st_dcfill_wrway_sel[10..9]
    st_dcfill_wrway_sel_b54_in3 <= cpx_st_dcfill_wrway_sel[13..12]
    st_dcfill_wrway_sel_b54_sel0 <= st_dcfill_wrway_mxsel_0_0
    st_dcfill_wrway_sel_b54_sel1 <= st_dcfill_wrway_mxsel_1_1
    st_dcfill_wrway_sel_b54_sel2 <= st_dcfill_wrway_mxsel_2_2
    st_dcfill_wrway_sel_b54_sel3 <= st_dcfill_wrway_mxsel_3_3
    diagnstc_wr_data <= diagnstc_wr_data_ff_q
    diagnstc_wr_data_ff_se <= lit(0, width: 1)
    diagnstc_wr_data_ff_si <= lit(0, width: 64)
    dcache_wr_data <= dcwr_sel_dout
    dcwr_sel_in0 <= dfq_byp_ff_data[63..0]
    dcwr_sel_sel1 <= (~lsu_dfq_st_vld)
    lsu_dcfill_data <= dfq_pkt_src_dout
    dfq_pkt_src_sel0 <= (~lsu_dfq_ld_vld)
    dcache_wr_parity <= parity_gen_parity_out
    dcache_wr_parity_mod <= dcache_wr_parity_mod_mux_dout
    dcache_wr_parity_mod_mux_sel0 <= (~lsu_dfq_ldst_vld)
    mbist_write_data_d1 <= mbist_write_data_ff_q
    mbist_write_data_ff_se <= lit(0, width: 1)
    mbist_write_data_ff_si <= lit(0, width: 8)
    misc_fill_data_e <= misc_fill_data_e_mux_dout
    misc_fill_data_e_mux_in1 <= mbist_write_data_d1.replicate(8)
    misc_fill_data_e_mux_sel1 <= (~lsu_dc_iob_access_e)
    lsu_dcache_fill_data_e <= lsu_dcache_fill_data_e_mux_dout
    lsu_dcache_fill_data_e_mux_in0 <= cat(misc_fill_data_e, misc_fill_data_e, misc_fill_parity_e.replicate(4))
    lsu_dcache_fill_data_e_mux_in1 <= cat(lsu_dcfill_data, dcache_wr_parity_mod)
    lsu_dcache_fill_data_e_mux_sel1 <= (~lsu_dcfill_data_mx_sel_e)
    l2fill_data_e <= half_sel_dout
    half_sel_in0 <= lsu_dcfill_data[127..64]
    half_sel_in1 <= lsu_dcfill_data[63..0]
    half_sel_sel1 <= (~lsu_dfill_data_sel_hi)
    lsu_l2fill_data <= stgm_l2fd_q
    stgm_l2fd_si <= lit(0, width: 64)
    lsu_dfq_byp_type_1_0 <= dfq_byp_mx_data[146..145]
    lsu_dfq_byp_type_2_2 <= (dfq_byp_mx_data[147] & dfq_rd_vld_d1)
    lsu_dfq_byp_type_5_3 <= dfq_byp_mx_data[150..148]
    lsu_dfq_byp_type <= cat(lsu_dfq_byp_type_5_3, lsu_dfq_byp_type_2_2, lsu_dfq_byp_type_1_0)
    st_dcfill_wrway_mxsel_0_0 <= ((lsu_cpxpkt_type_dcd_cx[2] & cpx_st_dcfill_wrway_sel[0]) & (~rst_tri_en))
    st_dcfill_wrway_mxsel_1_1 <= ((lsu_cpxpkt_type_dcd_cx[2] & cpx_st_dcfill_wrway_sel[4]) & (~rst_tri_en))
    st_dcfill_wrway_mxsel_2_2 <= ((lsu_cpxpkt_type_dcd_cx[2] & cpx_st_dcfill_wrway_sel[7]) & (~rst_tri_en))
    _st_dcfill_wrway_mxsel_3_3_1 = (~reduce_or(cat(st_dcfill_wrway_mxsel_2_2, st_dcfill_wrway_mxsel_1_1, st_dcfill_wrway_mxsel_0_0)))
    st_dcfill_wrway_mxsel_3_3 <= (_st_dcfill_wrway_mxsel_3_3_1 | rst_tri_en)
    st_dcfill_wrway_mxsel <= cat(
      st_dcfill_wrway_mxsel_3_3, st_dcfill_wrway_mxsel_2_2, st_dcfill_wrway_mxsel_1_1,
      st_dcfill_wrway_mxsel_0_0
    )
    cpx_st_ack_addr_b54_0_0 <= (cpx_st_dcfill_wrway_sel[4] | cpx_st_dcfill_wrway_sel[11])
    cpx_st_ack_addr_b54_1_1 <= (cpx_st_dcfill_wrway_sel[7] | cpx_st_dcfill_wrway_sel[11])
    cpx_st_ack_addr_b54 <= cat(cpx_st_ack_addr_b54_1_1, cpx_st_ack_addr_b54_0_0)
    clk_stb_data <= cat(
      stb_dfq_byp3_clken_clk, stb_dfq_byp2_clken_clk, stb_dfq_byp1_clken_clk, stb_dfq_byp0_clken_clk
    )
    so <= lit(0, width: 1)
  end
end

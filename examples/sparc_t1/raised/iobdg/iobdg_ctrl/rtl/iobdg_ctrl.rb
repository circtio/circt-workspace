# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_ctrl.v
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

# design/sys/iop/iobdg/iobdg_ctrl/rtl/iobdg_ctrl.v:41 (fixed configuration)
class IobdgCtrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_ctrl"
  end

  output :tap_mondo_acc_addr_s, width: 40
  output :tap_mondo_acc_seq_s
  output :tap_mondo_wr_s
  output :tap_mondo_din_s, width: 64
  output :iob_man_ucb_buf_acpt
  output :iob_int_ucb_buf_acpt
  output :bounce_ucb_buf_acpt
  output :rd_nack_ucb_buf_acpt
  output :iob_man_int_vld
  output :iob_man_int_packet, width: 64
  output :iob_man_ack_vld
  output :iob_man_ack_packet, width: 128
  output :iob_int_ack_vld
  output :iob_int_ack_packet, width: 128
  output :bounce_ack_vld
  output :bounce_ack_packet, width: 128
  output :rd_nack_vld
  output :rd_nack_packet, width: 64
  output :cpu_intman_acc
  output :cpu_intctrl_acc
  output :creg_intctrl_mask
  output :creg_jintv_vec, width: 6
  output :first_availcore, width: 8
  output :iob_ctu_coreavail, width: 8
  output :int_vec_addr, width: 2
  output :int_vec_din_raw, width: 15
  output :int_vec_wr_l
  output :int_cpu_addr, width: 2
  output :int_cpu_din_raw, width: 15
  output :int_cpu_wr_l
  output :creg_dbg_l2_vis_ctrl, width: 64
  output :creg_dbg_l2_vis_maska_s, width: 64
  output :creg_dbg_l2_vis_maskb_s, width: 64
  output :creg_dbg_l2_vis_cmpa_s, width: 64
  output :creg_dbg_l2_vis_cmpb_s, width: 64
  output :creg_dbg_l2_vis_trig_delay_s, width: 64
  output :creg_dbg_iob_vis_ctrl, width: 64
  output :creg_dbg_enet_ctrl, width: 64
  output :creg_dbg_enet_idleval, width: 64
  output :creg_dbg_jbus_ctrl, width: 64
  output :creg_dbg_jbus_lo_mask0, width: 64
  output :creg_dbg_jbus_lo_mask1, width: 64
  output :creg_dbg_jbus_lo_cmp0, width: 64
  output :creg_dbg_jbus_lo_cmp1, width: 64
  output :creg_dbg_jbus_lo_cnt0, width: 64
  output :creg_dbg_jbus_lo_cnt1, width: 64
  output :creg_dbg_jbus_hi_mask0, width: 64
  output :creg_dbg_jbus_hi_mask1, width: 64
  output :creg_dbg_jbus_hi_cmp0, width: 64
  output :creg_dbg_jbus_hi_cmp1, width: 64
  output :creg_dbg_jbus_hi_cnt0, width: 64
  output :creg_dbg_jbus_hi_cnt1, width: 64
  output :creg_margin_16x65, width: 5
  input :rst_l
  input :arst_l
  input :clk
  input :sehold
  input :tap_mondo_acc_addr_invld_d2_f
  input :tap_mondo_acc_seq_d2_f
  input :tap_mondo_dout_d2_f, width: 64
  input :iob_man_ucb_sel
  input :iob_int_ucb_sel
  input :bounce_ucb_sel
  input :c2i_packet_vld
  input :c2i_packet_is_rd_req
  input :c2i_packet_is_wr_req
  input :c2i_packet, width: 128
  input :rd_nack_ucb_sel
  input :c2i_rd_nack_packet, width: 64
  input :iob_man_int_rd
  input :iob_man_ack_rd
  input :iob_int_ack_rd
  input :bounce_ack_rd
  input :rd_nack_rd
  input :io_intman_addr, width: 2
  input :int_srvcd
  input :int_srvcd_d1
  input :clspine_iob_resetstat_wr
  input :clspine_iob_resetstat, width: 3
  input :ctu_iob_wake_thr
  input :fuse_clk
  input :efc_iob_fuse_data
  input :efc_iob_coreavail_dshift
  input :efc_iob_sernum0_dshift
  input :efc_iob_sernum1_dshift
  input :efc_iob_sernum2_dshift
  input :efc_iob_fusestat_dshift
  input :io_temp_trig
  input :int_vec_dout_raw, width: 15
  input :int_cpu_dout_raw, width: 15
  input :l2_vis_armin

  wire :int_vec_din, width: 6
  wire :int_vec_dout, width: 6
  wire :int_cpu_din, width: 5
  wire :int_cpu_dout, width: 5
  wire :iob_man_ucb_buf_acpt_d1
  wire :iob_man_ucb_buf_acpt_d2
  wire :iob_man_ucb_c2i_packet, width: 128
  wire :iob_man_ucb_c2i_packet_is_rd_req
  wire :iob_man_ucb_c2i_packet_is_wr_req
  wire :iob_man_ucb_c2i_packet_addr, width: 40
  wire :iob_man_ucb_c2i_packet_data, width: 64
  wire :creg_intman_dec
  wire :creg_intctrl_dec
  wire :creg_intvecdisp_dec
  wire :creg_resetstat_dec
  wire :creg_sernum_dec
  wire :creg_tmstatctrl_dec
  wire :creg_coreavail_dec
  wire :creg_fusestat_dec
  wire :creg_jintv_dec
  wire :creg_dbg_l2_vis_ctrl_dec
  wire :creg_dbg_l2_vis_maska_dec
  wire :creg_dbg_l2_vis_maskb_dec
  wire :creg_dbg_l2_vis_cmpa_dec
  wire :creg_dbg_l2_vis_cmpb_dec
  wire :creg_dbg_l2_vis_trig_delay_dec
  wire :creg_dbg_iob_vis_ctrl_dec
  wire :creg_dbg_enet_ctrl_dec
  wire :creg_dbg_enet_idleval_dec
  wire :creg_dbg_jbus_ctrl_dec
  wire :creg_dbg_jbus_lo_mask0_dec
  wire :creg_dbg_jbus_lo_mask1_dec
  wire :creg_dbg_jbus_lo_cmp0_dec
  wire :creg_dbg_jbus_lo_cmp1_dec
  wire :creg_dbg_jbus_lo_cnt0_dec
  wire :creg_dbg_jbus_lo_cnt1_dec
  wire :creg_dbg_jbus_hi_mask0_dec
  wire :creg_dbg_jbus_hi_mask1_dec
  wire :creg_dbg_jbus_hi_cmp0_dec
  wire :creg_dbg_jbus_hi_cmp1_dec
  wire :creg_dbg_jbus_hi_cnt0_dec
  wire :creg_dbg_jbus_hi_cnt1_dec
  wire :creg_margin_dec
  wire :creg_nomatch
  wire :iob_man_int_buf_wr
  wire :iob_man_int_buf_din, width: 64
  wire :iob_man_int_buf_vld
  wire :iob_man_int_buf_dout, width: 64
  wire :iob_man_int_buf_rd
  wire :iob_man_int_buf_full
  wire :iob_man_ack_buf_wr
  wire :iob_man_ack_i2c_packet_data, width: 64
  wire :iob_man_ack_i2c_packet_type, width: 4
  wire :iob_man_ack_i2c_packet, width: 128
  wire :iob_man_ack_buf_din, width: 128
  wire :iob_man_ack_buf_vld
  wire :iob_man_ack_buf_dout, width: 128
  wire :iob_man_ack_buf_rd
  wire :iob_man_ack_buf_full
  wire :cpu_intman_addr, width: 2
  wire :int_vec_wr
  wire :creg_intman, width: 64
  wire :cpu_intctrl_acc_d1
  wire :creg_intctrl_wr
  wire :io_intman_addr_d1, width: 2
  wire :intctrl_addr_dec, width: 4
  wire :creg_intctrl_pend
  wire :creg_intctrl_mask_next
  wire :creg_intctrl_mask_en, width: 4
  wire :creg_intctrl_mask_vec_next, width: 4
  wire :creg_intctrl_mask_vec, width: 4
  wire :creg_intctrl_clear_next
  wire :creg_intctrl_pend_next
  wire :creg_intctrl_pend_en, width: 4
  wire :creg_intctrl_pend_vec_next, width: 4
  wire :creg_intctrl_pend_vec, width: 4
  wire :intctrl_int_vld
  wire :intctrl_int, width: 64
  wire :creg_intctrl, width: 64
  wire :creg_intvecdisp_wr
  wire :intvecdisp_int_vld
  wire :intvecdisp_int_vec, width: 6
  wire :intvecdisp_int_thr, width: 5
  wire :intvecdisp_int_type, width: 4
  wire :intvecdisp_int, width: 64
  wire :creg_intvecdisp, width: 64
  wire :creg_resetstat_hi_wr
  wire :creg_resetstat_hi, width: 3
  wire :creg_resetstat_wr
  wire :creg_resetstat_lo_wr
  wire :creg_resetstat_lo_next, width: 3
  wire :creg_resetstat_lo, width: 3
  wire :creg_resetstat, width: 64
  wire :sernum0, width: 22
  wire :sernum1, width: 22
  wire :sernum2, width: 22
  wire :creg_sernum, width: 64
  wire :fusestat, width: 64
  wire :creg_fusestat, width: 64
  wire :creg_tmstatctrl_wr
  wire :creg_tmstatctrl_mask, width: 32
  wire :io_temp_trig_d1
  wire :io_temp_trig_d2
  wire :temp_trig_asserted
  wire :temp_trig_assert
  wire :temp_trig_deassert
  wire :creg_tmstatctrl_therm_next
  wire :creg_tmstatctrl_therm
  wire :creg_tmstatctrl, width: 64
  wire :therm_cycle_next
  wire :therm_cycle
  wire :therm_type_next, width: 4
  wire :therm_type, width: 4
  wire :therm_counter_inc
  wire :therm_counter_plus1, width: 5
  wire :therm_counter, width: 5
  wire :therm_mask
  wire :tmstatctrl_int_vld
  wire :tmstatctrl_int, width: 64
  wire :coreavail, width: 22
  wire :i, width: 32
  wire :j, width: 32
  wire :creg_coreavail, width: 64
  wire :wake_thr
  wire :firstthr_int_vld
  wire :firstthr_int_thr, width: 5
  wire :firstthr_int, width: 64
  wire :creg_jintv_wr
  wire :creg_jintv, width: 64
  wire :creg_dbg_l2_vis_ctrl_wr
  wire :creg_dbg_l2_vis_ctrl_en_next
  wire :creg_dbg_l2_vis_ctrl_en
  wire :creg_dbg_l2_vis_ctrl_trigen
  wire :creg_dbg_l2_vis_maska_wr
  wire :creg_dbg_l2_vis_maska_bits, width: 39
  wire :creg_dbg_l2_vis_maska, width: 64
  wire :creg_dbg_l2_vis_maskb_wr
  wire :creg_dbg_l2_vis_maskb_bits, width: 39
  wire :creg_dbg_l2_vis_maskb, width: 64
  wire :creg_dbg_l2_vis_cmpa_wr
  wire :creg_dbg_l2_vis_cmpa_bits, width: 39
  wire :creg_dbg_l2_vis_cmpa, width: 64
  wire :creg_dbg_l2_vis_cmpb_wr
  wire :creg_dbg_l2_vis_cmpb_bits, width: 39
  wire :creg_dbg_l2_vis_cmpb, width: 64
  wire :creg_dbg_l2_vis_trig_delay_wr
  wire :creg_dbg_l2_vis_trig_delay_bits, width: 32
  wire :creg_dbg_l2_vis_trig_delay, width: 64
  wire :creg_dbg_iob_vis_ctrl_wr
  wire :creg_dbg_iob_vis_ctrl_bits, width: 4
  wire :creg_dbg_enet_ctrl_wr
  wire :creg_dbg_enet_ctrl_bits_next, width: 5
  wire :creg_dbg_enet_ctrl_bits, width: 5
  wire :creg_dbg_enet_ctrl_rbits, width: 2
  wire :creg_dbg_enet_idleval_wr
  wire :creg_dbg_enet_idleval_bits, width: 40
  wire :creg_dbg_jbus_ctrl_wr
  wire :creg_dbg_jbus_ctrl_bits_next, width: 7
  wire :creg_dbg_jbus_ctrl_bits, width: 7
  wire :creg_dbg_jbus_lo_mask0_wr
  wire :creg_dbg_jbus_lo_mask0_bits, width: 46
  wire :creg_dbg_jbus_lo_mask1_wr
  wire :creg_dbg_jbus_lo_mask1_bits, width: 46
  wire :creg_dbg_jbus_lo_cmp0_wr
  wire :creg_dbg_jbus_lo_cmp0_bits, width: 44
  wire :creg_dbg_jbus_lo_cmp1_wr
  wire :creg_dbg_jbus_lo_cmp1_bits, width: 44
  wire :creg_dbg_jbus_lo_cnt0_wr
  wire :creg_dbg_jbus_lo_cnt0_bits, width: 9
  wire :creg_dbg_jbus_lo_cnt1_wr
  wire :creg_dbg_jbus_lo_cnt1_bits, width: 9
  wire :creg_dbg_jbus_hi_mask0_wr
  wire :creg_dbg_jbus_hi_mask0_bits, width: 46
  wire :creg_dbg_jbus_hi_mask1_wr
  wire :creg_dbg_jbus_hi_mask1_bits, width: 46
  wire :creg_dbg_jbus_hi_cmp0_wr
  wire :creg_dbg_jbus_hi_cmp0_bits, width: 44
  wire :creg_dbg_jbus_hi_cmp1_wr
  wire :creg_dbg_jbus_hi_cmp1_bits, width: 44
  wire :creg_dbg_jbus_hi_cnt0_wr
  wire :creg_dbg_jbus_hi_cnt0_bits, width: 9
  wire :creg_dbg_jbus_hi_cnt1_wr
  wire :creg_dbg_jbus_hi_cnt1_bits, width: 9
  wire :creg_margin_wr
  wire :creg_margin_16x65_next, width: 5
  wire :creg_margin, width: 64
  wire :iob_int_ucb_c2i_packet, width: 128
  wire :iob_int_ucb_c2i_packet_is_rd_req
  wire :iob_int_ucb_c2i_packet_is_wr_req
  wire :iob_int_ucb_c2i_packet_data, width: 64
  wire :tap_mondo_acc_seq_next
  wire :tap_mondo_acc_seq
  wire :tap_mondo_acc_addr_invld_d2
  wire :tap_mondo_acc_seq_d2
  wire :tap_mondo_dout_d2, width: 64
  wire :tap_mondo_acc_outstanding
  wire :tap_mondo_acc_outstanding_d1
  wire :tap_mondo_rd_done
  wire :iob_int_ucb_i2c_packet_type, width: 4
  wire :iob_int_ucb_i2c_packet, width: 128
  wire :iob_int_ack_vld_next
  wire :bounce_ack_buf_wr
  wire :bounce_ack_buf_din, width: 128
  wire :bounce_ack_buf_vld
  wire :bounce_ack_buf_dout, width: 128
  wire :bounce_ack_buf_rd
  wire :bounce_ack_buf_full
  wire :rd_nack_buf_wr
  wire :rd_nack_buf_din, width: 64
  wire :rd_nack_buf_vld
  wire :rd_nack_buf_dout, width: 64
  wire :rd_nack_buf_rd
  wire :rd_nack_buf_full
  wire :creg_tmstatctrl_mask_ff_din, width: 32
  wire :temp_trig_asserted_ff_en
  wire :creg_tmstatctrl_therm_ff_en
  wire :therm_type_ff_en
  wire :findfirst_availcore_vec_in, width: 8
  wire :creg_jintv_vec_ff_din, width: 6
  wire :creg_dbg_l2_vis_ctrl_trigen_ff_din
  wire :creg_dbg_l2_vis_ctrl_trigen_ff_en
  wire :creg_dbg_l2_vis_maska_bits_ff_din, width: 39
  wire :creg_dbg_l2_vis_maskb_bits_ff_din, width: 39
  wire :creg_dbg_l2_vis_cmpa_bits_ff_din, width: 39
  wire :creg_dbg_l2_vis_cmpb_bits_ff_din, width: 39
  wire :creg_dbg_l2_vis_trig_delay_bits_ff_din, width: 32
  wire :creg_dbg_iob_vis_ctrl_bits_ff_din, width: 4
  wire :creg_dbg_enet_ctrl_rbits_ff_din, width: 2
  wire :creg_dbg_enet_idleval_bits_ff_din, width: 40
  wire :creg_dbg_jbus_lo_mask0_bits_ff_din, width: 46
  wire :creg_dbg_jbus_lo_mask1_bits_ff_din, width: 46
  wire :creg_dbg_jbus_lo_cmp0_bits_ff_din, width: 44
  wire :creg_dbg_jbus_lo_cmp1_bits_ff_din, width: 44
  wire :creg_dbg_jbus_lo_cnt0_bits_ff_din, width: 9
  wire :creg_dbg_jbus_lo_cnt1_bits_ff_din, width: 9
  wire :creg_dbg_jbus_hi_mask0_bits_ff_din, width: 46
  wire :creg_dbg_jbus_hi_mask1_bits_ff_din, width: 46
  wire :creg_dbg_jbus_hi_cmp0_bits_ff_din, width: 44
  wire :creg_dbg_jbus_hi_cmp1_bits_ff_din, width: 44
  wire :creg_dbg_jbus_hi_cnt0_bits_ff_din, width: 9
  wire :creg_dbg_jbus_hi_cnt1_bits_ff_din, width: 9
  wire :creg_margin_16x65_one_ff_din, width: 3
  wire :creg_margin_16x65_one_ff_q, width: 3
  wire :creg_margin_16x65_zero_ff_din, width: 2
  wire :creg_margin_16x65_zero_ff_q, width: 2
  wire :creg_margin_16x65_0_0
  wire :creg_margin_16x65_1_1
  wire :creg_margin_16x65_2_2
  wire :creg_margin_16x65_3_3
  wire :creg_margin_16x65_4_4

  instance :iob_man_ucb_buf_acpt_d1_ff, DffrlNs20, SIZE: 1
  port :iob_man_ucb_buf_acpt => [:iob_man_ucb_buf_acpt_d1_ff, :din]
  port :clk => [:iob_man_ucb_buf_acpt_d1_ff, :clk]
  port :rst_l => [:iob_man_ucb_buf_acpt_d1_ff, :rst_l]
  port [:iob_man_ucb_buf_acpt_d1_ff, :q] => :iob_man_ucb_buf_acpt_d1

  instance :iob_man_ucb_buf_acpt_d2_ff, DffrlNs20, SIZE: 1
  port :iob_man_ucb_buf_acpt_d1 => [:iob_man_ucb_buf_acpt_d2_ff, :din]
  port :clk => [:iob_man_ucb_buf_acpt_d2_ff, :clk]
  port :rst_l => [:iob_man_ucb_buf_acpt_d2_ff, :rst_l]
  port [:iob_man_ucb_buf_acpt_d2_ff, :q] => :iob_man_ucb_buf_acpt_d2

  instance :iob_man_ucb_c2i_packet_ff, DffeNs21, SIZE: 128
  port :c2i_packet => [:iob_man_ucb_c2i_packet_ff, :din]
  port :iob_man_ucb_buf_acpt => [:iob_man_ucb_c2i_packet_ff, :en]
  port :clk => [:iob_man_ucb_c2i_packet_ff, :clk]
  port [:iob_man_ucb_c2i_packet_ff, :q] => :iob_man_ucb_c2i_packet

  instance :iob_man_ucb_c2i_packet_is_rd_req_ff, DffeNs22, SIZE: 1
  port :c2i_packet_is_rd_req => [:iob_man_ucb_c2i_packet_is_rd_req_ff, :din]
  port :iob_man_ucb_buf_acpt => [:iob_man_ucb_c2i_packet_is_rd_req_ff, :en]
  port :clk => [:iob_man_ucb_c2i_packet_is_rd_req_ff, :clk]
  port [:iob_man_ucb_c2i_packet_is_rd_req_ff, :q] => :iob_man_ucb_c2i_packet_is_rd_req

  instance :iob_man_ucb_c2i_packet_is_wr_req_ff, DffeNs22, SIZE: 1
  port :c2i_packet_is_wr_req => [:iob_man_ucb_c2i_packet_is_wr_req_ff, :din]
  port :iob_man_ucb_buf_acpt => [:iob_man_ucb_c2i_packet_is_wr_req_ff, :en]
  port :clk => [:iob_man_ucb_c2i_packet_is_wr_req_ff, :clk]
  port [:iob_man_ucb_c2i_packet_is_wr_req_ff, :q] => :iob_man_ucb_c2i_packet_is_wr_req

  instance :iob_man_int_buf, DblBuf
  port [:iob_man_int_buf, :dout] => :iob_man_int_buf_dout
  port [:iob_man_int_buf, :vld] => :iob_man_int_buf_vld
  port [:iob_man_int_buf, :full] => :iob_man_int_buf_full
  port :clk => [:iob_man_int_buf, :clk]
  port :rst_l => [:iob_man_int_buf, :rst_l]
  port :iob_man_int_buf_wr => [:iob_man_int_buf, :wr]
  port :iob_man_int_buf_rd => [:iob_man_int_buf, :rd]
  port :iob_man_int_buf_din => [:iob_man_int_buf, :din]

  instance :iob_man_ack_buf, DblBuf23
  port [:iob_man_ack_buf, :dout] => :iob_man_ack_buf_dout
  port [:iob_man_ack_buf, :vld] => :iob_man_ack_buf_vld
  port [:iob_man_ack_buf, :full] => :iob_man_ack_buf_full
  port :clk => [:iob_man_ack_buf, :clk]
  port :rst_l => [:iob_man_ack_buf, :rst_l]
  port :iob_man_ack_buf_wr => [:iob_man_ack_buf, :wr]
  port :iob_man_ack_buf_rd => [:iob_man_ack_buf, :rd]
  port :iob_man_ack_buf_din => [:iob_man_ack_buf, :din]

  instance :cpu_intctrl_acc_d1_ff, DffrlNs20, SIZE: 1
  port :cpu_intctrl_acc => [:cpu_intctrl_acc_d1_ff, :din]
  port :clk => [:cpu_intctrl_acc_d1_ff, :clk]
  port :rst_l => [:cpu_intctrl_acc_d1_ff, :rst_l]
  port [:cpu_intctrl_acc_d1_ff, :q] => :cpu_intctrl_acc_d1

  instance :io_intman_addr_d1_ff, DffNs24, SIZE: 2
  port :io_intman_addr => [:io_intman_addr_d1_ff, :din]
  port :clk => [:io_intman_addr_d1_ff, :clk]
  port [:io_intman_addr_d1_ff, :q] => :io_intman_addr_d1

  instance :creg_intctrl_mask_vec_ff, DffNs25, SIZE: 4
  port :creg_intctrl_mask_vec_next => [:creg_intctrl_mask_vec_ff, :din]
  port :clk => [:creg_intctrl_mask_vec_ff, :clk]
  port [:creg_intctrl_mask_vec_ff, :q] => :creg_intctrl_mask_vec

  instance :creg_intctrl_pend_vec_ff, DffrlNs, SIZE: 4
  port :creg_intctrl_pend_vec_next => [:creg_intctrl_pend_vec_ff, :din]
  port :clk => [:creg_intctrl_pend_vec_ff, :clk]
  port :rst_l => [:creg_intctrl_pend_vec_ff, :rst_l]
  port [:creg_intctrl_pend_vec_ff, :q] => :creg_intctrl_pend_vec

  instance :creg_resetstat_hi_ff, DffeNs26, SIZE: 3
  port :creg_resetstat_lo => [:creg_resetstat_hi_ff, :din]
  port :creg_resetstat_hi_wr => [:creg_resetstat_hi_ff, :en]
  port :clk => [:creg_resetstat_hi_ff, :clk]
  port [:creg_resetstat_hi_ff, :q] => :creg_resetstat_hi

  instance :creg_resetstat_lo_ff, DffeNs26, SIZE: 3
  port :creg_resetstat_lo_next => [:creg_resetstat_lo_ff, :din]
  port :creg_resetstat_lo_wr => [:creg_resetstat_lo_ff, :en]
  port :clk => [:creg_resetstat_lo_ff, :clk]
  port [:creg_resetstat_lo_ff, :q] => :creg_resetstat_lo

  instance :sernum0_reg, IobdgEfuseReg
  port [:sernum0_reg, :fuse_reg] => :sernum0
  port :arst_l => [:sernum0_reg, :arst_l]
  port :fuse_clk => [:sernum0_reg, :fuse_clk]
  port :efc_iob_fuse_data => [:sernum0_reg, :data_in]
  port :efc_iob_sernum0_dshift => [:sernum0_reg, :shift_en]

  instance :sernum1_reg, IobdgEfuseReg
  port [:sernum1_reg, :fuse_reg] => :sernum1
  port :arst_l => [:sernum1_reg, :arst_l]
  port :fuse_clk => [:sernum1_reg, :fuse_clk]
  port :efc_iob_fuse_data => [:sernum1_reg, :data_in]
  port :efc_iob_sernum1_dshift => [:sernum1_reg, :shift_en]

  instance :sernum2_reg, IobdgEfuseReg
  port [:sernum2_reg, :fuse_reg] => :sernum2
  port :arst_l => [:sernum2_reg, :arst_l]
  port :fuse_clk => [:sernum2_reg, :fuse_clk]
  port :efc_iob_fuse_data => [:sernum2_reg, :data_in]
  port :efc_iob_sernum2_dshift => [:sernum2_reg, :shift_en]

  instance :fusestat_reg, IobdgEfuseReg27
  port [:fusestat_reg, :fuse_reg] => :fusestat
  port :arst_l => [:fusestat_reg, :arst_l]
  port :fuse_clk => [:fusestat_reg, :fuse_clk]
  port :efc_iob_fuse_data => [:fusestat_reg, :data_in]
  port :efc_iob_fusestat_dshift => [:fusestat_reg, :shift_en]

  instance :creg_tmstatctrl_mask_ff, DffrleNs, SIZE: 32
  port :creg_tmstatctrl_mask_ff_din => [:creg_tmstatctrl_mask_ff, :din]
  port :rst_l => [:creg_tmstatctrl_mask_ff, :rst_l]
  port :creg_tmstatctrl_wr => [:creg_tmstatctrl_mask_ff, :en]
  port :clk => [:creg_tmstatctrl_mask_ff, :clk]
  port [:creg_tmstatctrl_mask_ff, :q] => :creg_tmstatctrl_mask

  instance :io_temp_trig_d1_ff, DffrlNs20, SIZE: 1
  port :io_temp_trig => [:io_temp_trig_d1_ff, :din]
  port :clk => [:io_temp_trig_d1_ff, :clk]
  port :rst_l => [:io_temp_trig_d1_ff, :rst_l]
  port [:io_temp_trig_d1_ff, :q] => :io_temp_trig_d1

  instance :io_temp_trig_d2_ff, DffrlNs20, SIZE: 1
  port :io_temp_trig_d1 => [:io_temp_trig_d2_ff, :din]
  port :clk => [:io_temp_trig_d2_ff, :clk]
  port :rst_l => [:io_temp_trig_d2_ff, :rst_l]
  port [:io_temp_trig_d2_ff, :q] => :io_temp_trig_d2

  instance :temp_trig_asserted_ff, DffrleNs28, SIZE: 1
  port :temp_trig_assert => [:temp_trig_asserted_ff, :din]
  port :rst_l => [:temp_trig_asserted_ff, :rst_l]
  port :temp_trig_asserted_ff_en => [:temp_trig_asserted_ff, :en]
  port :clk => [:temp_trig_asserted_ff, :clk]
  port [:temp_trig_asserted_ff, :q] => :temp_trig_asserted

  instance :creg_tmstatctrl_therm_ff, DffrleNs28, SIZE: 1
  port :creg_tmstatctrl_therm_next => [:creg_tmstatctrl_therm_ff, :din]
  port :rst_l => [:creg_tmstatctrl_therm_ff, :rst_l]
  port :creg_tmstatctrl_therm_ff_en => [:creg_tmstatctrl_therm_ff, :en]
  port :clk => [:creg_tmstatctrl_therm_ff, :clk]
  port [:creg_tmstatctrl_therm_ff, :q] => :creg_tmstatctrl_therm

  instance :therm_cycle_ff, DffrlNs20, SIZE: 1
  port :therm_cycle_next => [:therm_cycle_ff, :din]
  port :clk => [:therm_cycle_ff, :clk]
  port :rst_l => [:therm_cycle_ff, :rst_l]
  port [:therm_cycle_ff, :q] => :therm_cycle

  instance :therm_type_ff, DffeNs29, SIZE: 4
  port :therm_type_next => [:therm_type_ff, :din]
  port :therm_type_ff_en => [:therm_type_ff, :en]
  port :clk => [:therm_type_ff, :clk]
  port [:therm_type_ff, :q] => :therm_type

  instance :therm_counter_ff, DffrleNs30, SIZE: 5
  port :therm_counter_plus1 => [:therm_counter_ff, :din]
  port :rst_l => [:therm_counter_ff, :rst_l]
  port :therm_counter_inc => [:therm_counter_ff, :en]
  port :clk => [:therm_counter_ff, :clk]
  port [:therm_counter_ff, :q] => :therm_counter

  instance :coreavail_reg, IobdgEfuseReg
  port [:coreavail_reg, :fuse_reg] => :coreavail
  port :arst_l => [:coreavail_reg, :arst_l]
  port :fuse_clk => [:coreavail_reg, :fuse_clk]
  port :efc_iob_fuse_data => [:coreavail_reg, :data_in]
  port :efc_iob_coreavail_dshift => [:coreavail_reg, :shift_en]

  instance :wake_thr_ff, DffrlNs20, SIZE: 1
  port :ctu_iob_wake_thr => [:wake_thr_ff, :din]
  port :clk => [:wake_thr_ff, :clk]
  port :rst_l => [:wake_thr_ff, :rst_l]
  port [:wake_thr_ff, :q] => :wake_thr

  instance :findfirst_availcore, IobdgFindfirst
  port [:findfirst_availcore, :vec_out] => :first_availcore
  port :findfirst_availcore_vec_in => [:findfirst_availcore, :vec_in]

  instance :creg_jintv_vec_ff, DffeNs31, SIZE: 6
  port :creg_jintv_vec_ff_din => [:creg_jintv_vec_ff, :din]
  port :creg_jintv_wr => [:creg_jintv_vec_ff, :en]
  port :clk => [:creg_jintv_vec_ff, :clk]
  port [:creg_jintv_vec_ff, :q] => :creg_jintv_vec

  instance :creg_dbg_l2_vis_ctrl_en_ff, DffrlAsyncNs, SIZE: 1
  port :creg_dbg_l2_vis_ctrl_en_next => [:creg_dbg_l2_vis_ctrl_en_ff, :din]
  port :clk => [:creg_dbg_l2_vis_ctrl_en_ff, :clk]
  port :arst_l => [:creg_dbg_l2_vis_ctrl_en_ff, :rst_l]
  port [:creg_dbg_l2_vis_ctrl_en_ff, :q] => :creg_dbg_l2_vis_ctrl_en

  instance :creg_dbg_l2_vis_ctrl_trigen_ff, DffrleNs28, SIZE: 1
  port :creg_dbg_l2_vis_ctrl_trigen_ff_din => [:creg_dbg_l2_vis_ctrl_trigen_ff, :din]
  port :rst_l => [:creg_dbg_l2_vis_ctrl_trigen_ff, :rst_l]
  port :creg_dbg_l2_vis_ctrl_trigen_ff_en => [:creg_dbg_l2_vis_ctrl_trigen_ff, :en]
  port :clk => [:creg_dbg_l2_vis_ctrl_trigen_ff, :clk]
  port [:creg_dbg_l2_vis_ctrl_trigen_ff, :q] => :creg_dbg_l2_vis_ctrl_trigen

  instance :creg_dbg_l2_vis_maska_bits_ff, DffeNs32, SIZE: 39
  port :creg_dbg_l2_vis_maska_bits_ff_din => [:creg_dbg_l2_vis_maska_bits_ff, :din]
  port :creg_dbg_l2_vis_maska_wr => [:creg_dbg_l2_vis_maska_bits_ff, :en]
  port :clk => [:creg_dbg_l2_vis_maska_bits_ff, :clk]
  port [:creg_dbg_l2_vis_maska_bits_ff, :q] => :creg_dbg_l2_vis_maska_bits

  instance :creg_dbg_l2_vis_maskb_bits_ff, DffeNs32, SIZE: 39
  port :creg_dbg_l2_vis_maskb_bits_ff_din => [:creg_dbg_l2_vis_maskb_bits_ff, :din]
  port :creg_dbg_l2_vis_maskb_wr => [:creg_dbg_l2_vis_maskb_bits_ff, :en]
  port :clk => [:creg_dbg_l2_vis_maskb_bits_ff, :clk]
  port [:creg_dbg_l2_vis_maskb_bits_ff, :q] => :creg_dbg_l2_vis_maskb_bits

  instance :creg_dbg_l2_vis_cmpa_bits_ff, DffeNs32, SIZE: 39
  port :creg_dbg_l2_vis_cmpa_bits_ff_din => [:creg_dbg_l2_vis_cmpa_bits_ff, :din]
  port :creg_dbg_l2_vis_cmpa_wr => [:creg_dbg_l2_vis_cmpa_bits_ff, :en]
  port :clk => [:creg_dbg_l2_vis_cmpa_bits_ff, :clk]
  port [:creg_dbg_l2_vis_cmpa_bits_ff, :q] => :creg_dbg_l2_vis_cmpa_bits

  instance :creg_dbg_l2_vis_cmpb_bits_ff, DffeNs32, SIZE: 39
  port :creg_dbg_l2_vis_cmpb_bits_ff_din => [:creg_dbg_l2_vis_cmpb_bits_ff, :din]
  port :creg_dbg_l2_vis_cmpb_wr => [:creg_dbg_l2_vis_cmpb_bits_ff, :en]
  port :clk => [:creg_dbg_l2_vis_cmpb_bits_ff, :clk]
  port [:creg_dbg_l2_vis_cmpb_bits_ff, :q] => :creg_dbg_l2_vis_cmpb_bits

  instance :creg_dbg_l2_vis_trig_delay_bits_ff, DffeNs11, SIZE: 32
  port :creg_dbg_l2_vis_trig_delay_bits_ff_din => [:creg_dbg_l2_vis_trig_delay_bits_ff, :din]
  port :creg_dbg_l2_vis_trig_delay_wr => [:creg_dbg_l2_vis_trig_delay_bits_ff, :en]
  port :clk => [:creg_dbg_l2_vis_trig_delay_bits_ff, :clk]
  port [:creg_dbg_l2_vis_trig_delay_bits_ff, :q] => :creg_dbg_l2_vis_trig_delay_bits

  instance :creg_dbg_iob_vis_ctrl_bits_ff, DffeNs29, SIZE: 4
  port :creg_dbg_iob_vis_ctrl_bits_ff_din => [:creg_dbg_iob_vis_ctrl_bits_ff, :din]
  port :creg_dbg_iob_vis_ctrl_wr => [:creg_dbg_iob_vis_ctrl_bits_ff, :en]
  port :clk => [:creg_dbg_iob_vis_ctrl_bits_ff, :clk]
  port [:creg_dbg_iob_vis_ctrl_bits_ff, :q] => :creg_dbg_iob_vis_ctrl_bits

  instance :creg_dbg_enet_ctrl_bits_ff, DffrlAsyncNs33, SIZE: 5
  port :creg_dbg_enet_ctrl_bits_next => [:creg_dbg_enet_ctrl_bits_ff, :din]
  port :clk => [:creg_dbg_enet_ctrl_bits_ff, :clk]
  port :arst_l => [:creg_dbg_enet_ctrl_bits_ff, :rst_l]
  port [:creg_dbg_enet_ctrl_bits_ff, :q] => :creg_dbg_enet_ctrl_bits

  instance :creg_dbg_enet_ctrl_rbits_ff, DffrleNs34, SIZE: 2
  port :creg_dbg_enet_ctrl_rbits_ff_din => [:creg_dbg_enet_ctrl_rbits_ff, :din]
  port :rst_l => [:creg_dbg_enet_ctrl_rbits_ff, :rst_l]
  port :creg_dbg_enet_ctrl_wr => [:creg_dbg_enet_ctrl_rbits_ff, :en]
  port :clk => [:creg_dbg_enet_ctrl_rbits_ff, :clk]
  port [:creg_dbg_enet_ctrl_rbits_ff, :q] => :creg_dbg_enet_ctrl_rbits

  instance :creg_dbg_enet_idleval_bits_ff, DffeNs35, SIZE: 40
  port :creg_dbg_enet_idleval_bits_ff_din => [:creg_dbg_enet_idleval_bits_ff, :din]
  port :creg_dbg_enet_idleval_wr => [:creg_dbg_enet_idleval_bits_ff, :en]
  port :clk => [:creg_dbg_enet_idleval_bits_ff, :clk]
  port [:creg_dbg_enet_idleval_bits_ff, :q] => :creg_dbg_enet_idleval_bits

  instance :creg_dbg_jbus_ctrl_bits_ff, DffrlAsyncNs36, SIZE: 7
  port :creg_dbg_jbus_ctrl_bits_next => [:creg_dbg_jbus_ctrl_bits_ff, :din]
  port :clk => [:creg_dbg_jbus_ctrl_bits_ff, :clk]
  port :arst_l => [:creg_dbg_jbus_ctrl_bits_ff, :rst_l]
  port [:creg_dbg_jbus_ctrl_bits_ff, :q] => :creg_dbg_jbus_ctrl_bits

  instance :creg_dbg_jbus_lo_mask0_bits_ff, DffeNs37, SIZE: 46
  port :creg_dbg_jbus_lo_mask0_bits_ff_din => [:creg_dbg_jbus_lo_mask0_bits_ff, :din]
  port :creg_dbg_jbus_lo_mask0_wr => [:creg_dbg_jbus_lo_mask0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_mask0_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_mask0_bits_ff, :q] => :creg_dbg_jbus_lo_mask0_bits

  instance :creg_dbg_jbus_lo_mask1_bits_ff, DffeNs37, SIZE: 46
  port :creg_dbg_jbus_lo_mask1_bits_ff_din => [:creg_dbg_jbus_lo_mask1_bits_ff, :din]
  port :creg_dbg_jbus_lo_mask1_wr => [:creg_dbg_jbus_lo_mask1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_mask1_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_mask1_bits_ff, :q] => :creg_dbg_jbus_lo_mask1_bits

  instance :creg_dbg_jbus_lo_cmp0_bits_ff, DffeNs38, SIZE: 44
  port :creg_dbg_jbus_lo_cmp0_bits_ff_din => [:creg_dbg_jbus_lo_cmp0_bits_ff, :din]
  port :creg_dbg_jbus_lo_cmp0_wr => [:creg_dbg_jbus_lo_cmp0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_cmp0_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_cmp0_bits_ff, :q] => :creg_dbg_jbus_lo_cmp0_bits

  instance :creg_dbg_jbus_lo_cmp1_bits_ff, DffeNs38, SIZE: 44
  port :creg_dbg_jbus_lo_cmp1_bits_ff_din => [:creg_dbg_jbus_lo_cmp1_bits_ff, :din]
  port :creg_dbg_jbus_lo_cmp1_wr => [:creg_dbg_jbus_lo_cmp1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_cmp1_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_cmp1_bits_ff, :q] => :creg_dbg_jbus_lo_cmp1_bits

  instance :creg_dbg_jbus_lo_cnt0_bits_ff, DffeNs39, SIZE: 9
  port :creg_dbg_jbus_lo_cnt0_bits_ff_din => [:creg_dbg_jbus_lo_cnt0_bits_ff, :din]
  port :creg_dbg_jbus_lo_cnt0_wr => [:creg_dbg_jbus_lo_cnt0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_cnt0_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_cnt0_bits_ff, :q] => :creg_dbg_jbus_lo_cnt0_bits

  instance :creg_dbg_jbus_lo_cnt1_bits_ff, DffeNs39, SIZE: 9
  port :creg_dbg_jbus_lo_cnt1_bits_ff_din => [:creg_dbg_jbus_lo_cnt1_bits_ff, :din]
  port :creg_dbg_jbus_lo_cnt1_wr => [:creg_dbg_jbus_lo_cnt1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_lo_cnt1_bits_ff, :clk]
  port [:creg_dbg_jbus_lo_cnt1_bits_ff, :q] => :creg_dbg_jbus_lo_cnt1_bits

  instance :creg_dbg_jbus_hi_mask0_bits_ff, DffeNs37, SIZE: 46
  port :creg_dbg_jbus_hi_mask0_bits_ff_din => [:creg_dbg_jbus_hi_mask0_bits_ff, :din]
  port :creg_dbg_jbus_hi_mask0_wr => [:creg_dbg_jbus_hi_mask0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_mask0_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_mask0_bits_ff, :q] => :creg_dbg_jbus_hi_mask0_bits

  instance :creg_dbg_jbus_hi_mask1_bits_ff, DffeNs37, SIZE: 46
  port :creg_dbg_jbus_hi_mask1_bits_ff_din => [:creg_dbg_jbus_hi_mask1_bits_ff, :din]
  port :creg_dbg_jbus_hi_mask1_wr => [:creg_dbg_jbus_hi_mask1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_mask1_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_mask1_bits_ff, :q] => :creg_dbg_jbus_hi_mask1_bits

  instance :creg_dbg_jbus_hi_cmp0_bits_ff, DffeNs38, SIZE: 44
  port :creg_dbg_jbus_hi_cmp0_bits_ff_din => [:creg_dbg_jbus_hi_cmp0_bits_ff, :din]
  port :creg_dbg_jbus_hi_cmp0_wr => [:creg_dbg_jbus_hi_cmp0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_cmp0_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_cmp0_bits_ff, :q] => :creg_dbg_jbus_hi_cmp0_bits

  instance :creg_dbg_jbus_hi_cmp1_bits_ff, DffeNs38, SIZE: 44
  port :creg_dbg_jbus_hi_cmp1_bits_ff_din => [:creg_dbg_jbus_hi_cmp1_bits_ff, :din]
  port :creg_dbg_jbus_hi_cmp1_wr => [:creg_dbg_jbus_hi_cmp1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_cmp1_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_cmp1_bits_ff, :q] => :creg_dbg_jbus_hi_cmp1_bits

  instance :creg_dbg_jbus_hi_cnt0_bits_ff, DffeNs39, SIZE: 9
  port :creg_dbg_jbus_hi_cnt0_bits_ff_din => [:creg_dbg_jbus_hi_cnt0_bits_ff, :din]
  port :creg_dbg_jbus_hi_cnt0_wr => [:creg_dbg_jbus_hi_cnt0_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_cnt0_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_cnt0_bits_ff, :q] => :creg_dbg_jbus_hi_cnt0_bits

  instance :creg_dbg_jbus_hi_cnt1_bits_ff, DffeNs39, SIZE: 9
  port :creg_dbg_jbus_hi_cnt1_bits_ff_din => [:creg_dbg_jbus_hi_cnt1_bits_ff, :din]
  port :creg_dbg_jbus_hi_cnt1_wr => [:creg_dbg_jbus_hi_cnt1_bits_ff, :en]
  port :clk => [:creg_dbg_jbus_hi_cnt1_bits_ff, :clk]
  port [:creg_dbg_jbus_hi_cnt1_bits_ff, :q] => :creg_dbg_jbus_hi_cnt1_bits

  instance :creg_margin_16x65_one_ff, DffslAsyncNs, SIZE: 3
  port :creg_margin_16x65_one_ff_din => [:creg_margin_16x65_one_ff, :din]
  port :clk => [:creg_margin_16x65_one_ff, :clk]
  port :arst_l => [:creg_margin_16x65_one_ff, :set_l]
  port [:creg_margin_16x65_one_ff, :q] => :creg_margin_16x65_one_ff_q

  instance :creg_margin_16x65_zero_ff, DffrlAsyncNs40, SIZE: 2
  port :creg_margin_16x65_zero_ff_din => [:creg_margin_16x65_zero_ff, :din]
  port :clk => [:creg_margin_16x65_zero_ff, :clk]
  port :arst_l => [:creg_margin_16x65_zero_ff, :rst_l]
  port [:creg_margin_16x65_zero_ff, :q] => :creg_margin_16x65_zero_ff_q

  instance :iob_int_ucb_c2i_packet_ff, DffeNs21, SIZE: 128
  port :c2i_packet => [:iob_int_ucb_c2i_packet_ff, :din]
  port :iob_int_ucb_buf_acpt => [:iob_int_ucb_c2i_packet_ff, :en]
  port :clk => [:iob_int_ucb_c2i_packet_ff, :clk]
  port [:iob_int_ucb_c2i_packet_ff, :q] => :iob_int_ucb_c2i_packet

  instance :iob_int_ucb_c2i_packet_is_rd_req_ff, DffeNs22, SIZE: 1
  port :c2i_packet_is_rd_req => [:iob_int_ucb_c2i_packet_is_rd_req_ff, :din]
  port :iob_int_ucb_buf_acpt => [:iob_int_ucb_c2i_packet_is_rd_req_ff, :en]
  port :clk => [:iob_int_ucb_c2i_packet_is_rd_req_ff, :clk]
  port [:iob_int_ucb_c2i_packet_is_rd_req_ff, :q] => :iob_int_ucb_c2i_packet_is_rd_req

  instance :iob_int_ucb_c2i_packet_is_wr_req_ff, DffeNs22, SIZE: 1
  port :c2i_packet_is_wr_req => [:iob_int_ucb_c2i_packet_is_wr_req_ff, :din]
  port :iob_int_ucb_buf_acpt => [:iob_int_ucb_c2i_packet_is_wr_req_ff, :en]
  port :clk => [:iob_int_ucb_c2i_packet_is_wr_req_ff, :clk]
  port [:iob_int_ucb_c2i_packet_is_wr_req_ff, :q] => :iob_int_ucb_c2i_packet_is_wr_req

  instance :tap_mondo_acc_seq_ff, DffrleNs28, SIZE: 1
  port :tap_mondo_acc_seq_next => [:tap_mondo_acc_seq_ff, :din]
  port :rst_l => [:tap_mondo_acc_seq_ff, :rst_l]
  port :iob_int_ucb_buf_acpt => [:tap_mondo_acc_seq_ff, :en]
  port :clk => [:tap_mondo_acc_seq_ff, :clk]
  port [:tap_mondo_acc_seq_ff, :q] => :tap_mondo_acc_seq

  instance :tap_mondo_acc_addr_invld_d2_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_acc_addr_invld_d2_f => [:tap_mondo_acc_addr_invld_d2_ff, :din]
  port :clk => [:tap_mondo_acc_addr_invld_d2_ff, :clk]
  port :rst_l => [:tap_mondo_acc_addr_invld_d2_ff, :rst_l]
  port [:tap_mondo_acc_addr_invld_d2_ff, :q] => :tap_mondo_acc_addr_invld_d2

  instance :tap_mondo_acc_seq_d2_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_acc_seq_d2_f => [:tap_mondo_acc_seq_d2_ff, :din]
  port :clk => [:tap_mondo_acc_seq_d2_ff, :clk]
  port :rst_l => [:tap_mondo_acc_seq_d2_ff, :rst_l]
  port [:tap_mondo_acc_seq_d2_ff, :q] => :tap_mondo_acc_seq_d2

  instance :tap_mondo_dout_d2_ff, DffNs13, SIZE: 64
  port :tap_mondo_dout_d2_f => [:tap_mondo_dout_d2_ff, :din]
  port :clk => [:tap_mondo_dout_d2_ff, :clk]
  port [:tap_mondo_dout_d2_ff, :q] => :tap_mondo_dout_d2

  instance :tap_mondo_acc_outstanding_d1_ff, DffrlNs20, SIZE: 1
  port :tap_mondo_acc_outstanding => [:tap_mondo_acc_outstanding_d1_ff, :din]
  port :clk => [:tap_mondo_acc_outstanding_d1_ff, :clk]
  port :rst_l => [:tap_mondo_acc_outstanding_d1_ff, :rst_l]
  port [:tap_mondo_acc_outstanding_d1_ff, :q] => :tap_mondo_acc_outstanding_d1

  instance :iob_int_ack_packet_ff, DffeNs21, SIZE: 128
  port :iob_int_ucb_i2c_packet => [:iob_int_ack_packet_ff, :din]
  port :tap_mondo_rd_done => [:iob_int_ack_packet_ff, :en]
  port :clk => [:iob_int_ack_packet_ff, :clk]
  port [:iob_int_ack_packet_ff, :q] => :iob_int_ack_packet

  instance :iob_int_ack_vld_ff, DffrlNs20, SIZE: 1
  port :iob_int_ack_vld_next => [:iob_int_ack_vld_ff, :din]
  port :clk => [:iob_int_ack_vld_ff, :clk]
  port :rst_l => [:iob_int_ack_vld_ff, :rst_l]
  port [:iob_int_ack_vld_ff, :q] => :iob_int_ack_vld

  instance :bounce_ack_buf, DblBuf23
  port [:bounce_ack_buf, :dout] => :bounce_ack_buf_dout
  port [:bounce_ack_buf, :vld] => :bounce_ack_buf_vld
  port [:bounce_ack_buf, :full] => :bounce_ack_buf_full
  port :clk => [:bounce_ack_buf, :clk]
  port :rst_l => [:bounce_ack_buf, :rst_l]
  port :bounce_ack_buf_wr => [:bounce_ack_buf, :wr]
  port :bounce_ack_buf_rd => [:bounce_ack_buf, :rd]
  port :bounce_ack_buf_din => [:bounce_ack_buf, :din]

  instance :rd_nack__buf, DblBuf
  port [:rd_nack__buf, :dout] => :rd_nack_buf_dout
  port [:rd_nack__buf, :vld] => :rd_nack_buf_vld
  port [:rd_nack__buf, :full] => :rd_nack_buf_full
  port :clk => [:rd_nack__buf, :clk]
  port :rst_l => [:rd_nack__buf, :rst_l]
  port :rd_nack_buf_wr => [:rd_nack__buf, :wr]
  port :rd_nack_buf_rd => [:rd_nack__buf, :rd]
  port :rd_nack_buf_din => [:rd_nack__buf, :din]

  behavior do
    int_vec_din_raw <= cat(lit(0, width: 1).replicate(9), int_vec_din)
    int_vec_dout <= int_vec_dout_raw[5..0]
    int_cpu_din_raw <= cat(lit(0, width: 1).replicate(10), int_cpu_din)
    int_cpu_dout <= int_cpu_dout_raw[4..0]
    _iob_man_ucb_buf_acpt_1 = (((c2i_packet_vld & iob_man_ucb_sel) & (~iob_man_ucb_buf_acpt_d1)) & (~iob_man_ucb_buf_acpt_d2))
    iob_man_ucb_buf_acpt <= ((_iob_man_ucb_buf_acpt_1 & (~iob_man_int_buf_full)) & (~iob_man_ack_buf_full))
    iob_man_ucb_c2i_packet_addr <= iob_man_ucb_c2i_packet[54..15]
    iob_man_ucb_c2i_packet_data <= iob_man_ucb_c2i_packet[127..64]
    creg_intman_dec <= ((iob_man_ucb_c2i_packet_addr[31..0] & lit(0xffffffe7, width: 32)) == lit(0, width: 32))
    creg_intctrl_dec <= ((iob_man_ucb_c2i_packet_addr[31..0] & lit(0xffffffe7, width: 32)) == lit(0x400, width: 32))
    creg_intvecdisp_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x800, width: 32))
    creg_resetstat_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x810, width: 32))
    creg_sernum_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x820, width: 32))
    creg_tmstatctrl_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x828, width: 32))
    creg_coreavail_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x830, width: 32))
    creg_fusestat_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x840, width: 32))
    creg_jintv_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0xa00, width: 32))
    creg_dbg_l2_vis_ctrl_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1800, width: 32))
    creg_dbg_l2_vis_maska_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1820, width: 32))
    creg_dbg_l2_vis_maskb_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1828, width: 32))
    creg_dbg_l2_vis_cmpa_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1830, width: 32))
    creg_dbg_l2_vis_cmpb_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1838, width: 32))
    creg_dbg_l2_vis_trig_delay_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1840, width: 32))
    creg_dbg_iob_vis_ctrl_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x1000, width: 32))
    creg_dbg_enet_ctrl_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2000, width: 32))
    creg_dbg_enet_idleval_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2008, width: 32))
    creg_dbg_jbus_ctrl_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2100, width: 32))
    creg_dbg_jbus_lo_mask0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2140, width: 32))
    creg_dbg_jbus_lo_mask1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2160, width: 32))
    creg_dbg_jbus_lo_cmp0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2148, width: 32))
    creg_dbg_jbus_lo_cmp1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2168, width: 32))
    creg_dbg_jbus_lo_cnt0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2150, width: 32))
    creg_dbg_jbus_lo_cnt1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2170, width: 32))
    creg_dbg_jbus_hi_mask0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2180, width: 32))
    creg_dbg_jbus_hi_mask1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x21a0, width: 32))
    creg_dbg_jbus_hi_cmp0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2188, width: 32))
    creg_dbg_jbus_hi_cmp1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x21a8, width: 32))
    creg_dbg_jbus_hi_cnt0_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x2190, width: 32))
    creg_dbg_jbus_hi_cnt1_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x21b0, width: 32))
    creg_margin_dec <= (iob_man_ucb_c2i_packet_addr[31..0] == lit(0x850, width: 32))
    _creg_nomatch_2 = ((((creg_intman_dec | creg_intctrl_dec) | creg_intvecdisp_dec) | creg_resetstat_dec) | creg_sernum_dec)
    _creg_nomatch_3 = ((((_creg_nomatch_2 | creg_tmstatctrl_dec) | creg_coreavail_dec) | creg_fusestat_dec) | creg_jintv_dec)
    _creg_nomatch_4 = (((_creg_nomatch_3 | creg_dbg_l2_vis_ctrl_dec) | creg_dbg_l2_vis_maska_dec) | creg_dbg_l2_vis_maskb_dec)
    _creg_nomatch_5 = (((_creg_nomatch_4 | creg_dbg_l2_vis_cmpa_dec) | creg_dbg_l2_vis_cmpb_dec) | creg_dbg_l2_vis_trig_delay_dec)
    _creg_nomatch_6 = (((_creg_nomatch_5 | creg_dbg_iob_vis_ctrl_dec) | creg_dbg_enet_ctrl_dec) | creg_dbg_enet_idleval_dec)
    _creg_nomatch_7 = (((_creg_nomatch_6 | creg_dbg_jbus_ctrl_dec) | creg_dbg_jbus_lo_mask0_dec) | creg_dbg_jbus_lo_mask1_dec)
    _creg_nomatch_8 = (((_creg_nomatch_7 | creg_dbg_jbus_lo_cmp0_dec) | creg_dbg_jbus_lo_cmp1_dec) | creg_dbg_jbus_lo_cnt0_dec)
    _creg_nomatch_9 = (((_creg_nomatch_8 | creg_dbg_jbus_lo_cnt1_dec) | creg_dbg_jbus_hi_mask0_dec) | creg_dbg_jbus_hi_mask1_dec)
    _creg_nomatch_10 = (((_creg_nomatch_9 | creg_dbg_jbus_hi_cmp0_dec) | creg_dbg_jbus_hi_cmp1_dec) | creg_dbg_jbus_hi_cnt0_dec)
    creg_nomatch <= (~((_creg_nomatch_10 | creg_dbg_jbus_hi_cnt1_dec) | creg_margin_dec))
    iob_man_int_buf_wr <= (((firstthr_int_vld | intctrl_int_vld) | intvecdisp_int_vld) | tmstatctrl_int_vld)
    _iob_man_int_buf_din_11 = mux(intvecdisp_int_vld, intvecdisp_int, mux(tmstatctrl_int_vld, tmstatctrl_int, lit(0, width: 64)))
    iob_man_int_buf_din <= mux(firstthr_int_vld, firstthr_int, mux(intctrl_int_vld, intctrl_int, _iob_man_int_buf_din_11))
    iob_man_int_vld <= iob_man_int_buf_vld
    iob_man_int_packet <= iob_man_int_buf_dout
    iob_man_int_buf_rd <= iob_man_int_rd
    iob_man_ack_buf_wr <= (iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_rd_req)
    _iob_man_ack_i2c_packet_data_12 = ((creg_intman_dec.replicate(64) & creg_intman) | (creg_intctrl_dec.replicate(64) & creg_intctrl))
    _iob_man_ack_i2c_packet_data_13 = ((_iob_man_ack_i2c_packet_data_12 | (creg_intvecdisp_dec.replicate(64) & creg_intvecdisp)) | (creg_resetstat_dec.replicate(64) & creg_resetstat))
    _iob_man_ack_i2c_packet_data_14 = ((_iob_man_ack_i2c_packet_data_13 | (creg_sernum_dec.replicate(64) & creg_sernum)) | (creg_tmstatctrl_dec.replicate(64) & creg_tmstatctrl))
    _iob_man_ack_i2c_packet_data_15 = ((_iob_man_ack_i2c_packet_data_14 | (creg_coreavail_dec.replicate(64) & creg_coreavail)) | (creg_fusestat_dec.replicate(64) & creg_fusestat))
    _iob_man_ack_i2c_packet_data_16 = ((_iob_man_ack_i2c_packet_data_15 | (creg_jintv_dec.replicate(64) & creg_jintv)) | (creg_dbg_l2_vis_ctrl_dec.replicate(64) & creg_dbg_l2_vis_ctrl))
    _iob_man_ack_i2c_packet_data_17 = (_iob_man_ack_i2c_packet_data_16 | (creg_dbg_l2_vis_maska_dec.replicate(64) & creg_dbg_l2_vis_maska))
    _iob_man_ack_i2c_packet_data_18 = (_iob_man_ack_i2c_packet_data_17 | (creg_dbg_l2_vis_maskb_dec.replicate(64) & creg_dbg_l2_vis_maskb))
    _iob_man_ack_i2c_packet_data_19 = (_iob_man_ack_i2c_packet_data_18 | (creg_dbg_l2_vis_cmpa_dec.replicate(64) & creg_dbg_l2_vis_cmpa))
    _iob_man_ack_i2c_packet_data_20 = (_iob_man_ack_i2c_packet_data_19 | (creg_dbg_l2_vis_cmpb_dec.replicate(64) & creg_dbg_l2_vis_cmpb))
    _iob_man_ack_i2c_packet_data_21 = (_iob_man_ack_i2c_packet_data_20 | (creg_dbg_l2_vis_trig_delay_dec.replicate(64) & creg_dbg_l2_vis_trig_delay))
    _iob_man_ack_i2c_packet_data_22 = (_iob_man_ack_i2c_packet_data_21 | (creg_dbg_iob_vis_ctrl_dec.replicate(64) & creg_dbg_iob_vis_ctrl))
    _iob_man_ack_i2c_packet_data_23 = ((_iob_man_ack_i2c_packet_data_22 | (creg_dbg_enet_ctrl_dec.replicate(64) & creg_dbg_enet_ctrl)) | (creg_dbg_enet_idleval_dec.replicate(64) & creg_dbg_enet_idleval))
    _iob_man_ack_i2c_packet_data_24 = ((_iob_man_ack_i2c_packet_data_23 | (creg_dbg_jbus_ctrl_dec.replicate(64) & creg_dbg_jbus_ctrl)) | (creg_dbg_jbus_lo_mask0_dec.replicate(64) & creg_dbg_jbus_lo_mask0))
    _iob_man_ack_i2c_packet_data_25 = (_iob_man_ack_i2c_packet_data_24 | (creg_dbg_jbus_lo_mask1_dec.replicate(64) & creg_dbg_jbus_lo_mask1))
    _iob_man_ack_i2c_packet_data_26 = (_iob_man_ack_i2c_packet_data_25 | (creg_dbg_jbus_lo_cmp0_dec.replicate(64) & creg_dbg_jbus_lo_cmp0))
    _iob_man_ack_i2c_packet_data_27 = (_iob_man_ack_i2c_packet_data_26 | (creg_dbg_jbus_lo_cmp1_dec.replicate(64) & creg_dbg_jbus_lo_cmp1))
    _iob_man_ack_i2c_packet_data_28 = (_iob_man_ack_i2c_packet_data_27 | (creg_dbg_jbus_lo_cnt0_dec.replicate(64) & creg_dbg_jbus_lo_cnt0))
    _iob_man_ack_i2c_packet_data_29 = (_iob_man_ack_i2c_packet_data_28 | (creg_dbg_jbus_lo_cnt1_dec.replicate(64) & creg_dbg_jbus_lo_cnt1))
    _iob_man_ack_i2c_packet_data_30 = (_iob_man_ack_i2c_packet_data_29 | (creg_dbg_jbus_hi_mask0_dec.replicate(64) & creg_dbg_jbus_hi_mask0))
    _iob_man_ack_i2c_packet_data_31 = (_iob_man_ack_i2c_packet_data_30 | (creg_dbg_jbus_hi_mask1_dec.replicate(64) & creg_dbg_jbus_hi_mask1))
    _iob_man_ack_i2c_packet_data_32 = (_iob_man_ack_i2c_packet_data_31 | (creg_dbg_jbus_hi_cmp0_dec.replicate(64) & creg_dbg_jbus_hi_cmp0))
    _iob_man_ack_i2c_packet_data_33 = (_iob_man_ack_i2c_packet_data_32 | (creg_dbg_jbus_hi_cmp1_dec.replicate(64) & creg_dbg_jbus_hi_cmp1))
    _iob_man_ack_i2c_packet_data_34 = (_iob_man_ack_i2c_packet_data_33 | (creg_dbg_jbus_hi_cnt0_dec.replicate(64) & creg_dbg_jbus_hi_cnt0))
    _iob_man_ack_i2c_packet_data_35 = (_iob_man_ack_i2c_packet_data_34 | (creg_dbg_jbus_hi_cnt1_dec.replicate(64) & creg_dbg_jbus_hi_cnt1))
    iob_man_ack_i2c_packet_data <= (_iob_man_ack_i2c_packet_data_35 | (creg_margin_dec.replicate(64) & creg_margin))
    iob_man_ack_i2c_packet_type <= mux(creg_nomatch, lit(0, width: 4), lit(1, width: 4))
    iob_man_ack_i2c_packet <= cat(
      iob_man_ack_i2c_packet_data, lit(0, width: 9), lit(0, width: 40), lit(0, width: 3),
      iob_man_ucb_c2i_packet[11..10], iob_man_ucb_c2i_packet[9..4], iob_man_ack_i2c_packet_type
    )
    iob_man_ack_buf_din <= iob_man_ack_i2c_packet
    iob_man_ack_vld <= iob_man_ack_buf_vld
    iob_man_ack_packet <= iob_man_ack_buf_dout
    iob_man_ack_buf_rd <= iob_man_ack_rd
    cpu_intman_addr <= iob_man_ucb_c2i_packet_addr[4..3]
    cpu_intman_acc <= (iob_man_ucb_buf_acpt_d1 & creg_intman_dec)
    cpu_intctrl_acc <= (iob_man_ucb_buf_acpt_d1 & creg_intctrl_dec)
    int_vec_addr <= mux((cpu_intman_acc | cpu_intctrl_acc), cpu_intman_addr, io_intman_addr)
    int_vec_din <= iob_man_ucb_c2i_packet_data[5..0]
    int_vec_wr <= (cpu_intman_acc & iob_man_ucb_c2i_packet_is_wr_req)
    int_vec_wr_l <= (~int_vec_wr)
    int_cpu_addr <= int_vec_addr
    int_cpu_din <= iob_man_ucb_c2i_packet_data[12..8]
    int_cpu_wr_l <= int_vec_wr_l
    creg_intman <= cat(lit(0, width: 51), int_cpu_dout, lit(0, width: 2), int_vec_dout)
    creg_intctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & creg_intctrl_dec) & iob_man_ucb_c2i_packet_is_wr_req)
    intctrl_addr_dec <= (lit(1, width: 4) << mux(cpu_intctrl_acc_d1, cpu_intman_addr, io_intman_addr_d1))
    creg_intctrl_mask <= reduce_or(((creg_intctrl_mask_vec & lit(14, width: 4)) & intctrl_addr_dec))
    creg_intctrl_pend <= reduce_or(((creg_intctrl_pend_vec & lit(14, width: 4)) & intctrl_addr_dec))
    creg_intctrl_mask_next <= mux(int_srvcd_d1, lit(1, width: 1), (iob_man_ucb_c2i_packet_data[2] | creg_intctrl_pend))
    creg_intctrl_mask_en <= (intctrl_addr_dec & (creg_intctrl_wr | int_srvcd_d1).replicate(4))
    creg_intctrl_mask_vec_next <= (((~rst_l).replicate(4) | (creg_intctrl_mask_en & creg_intctrl_mask_next.replicate(4))) | ((~creg_intctrl_mask_en) & creg_intctrl_mask_vec))
    creg_intctrl_clear_next <= iob_man_ucb_c2i_packet_data[1]
    creg_intctrl_pend_next <= mux(int_srvcd_d1, creg_intctrl_mask, (((~creg_intctrl_clear_next) & iob_man_ucb_c2i_packet_data[2]) & creg_intctrl_pend))
    creg_intctrl_pend_en <= (intctrl_addr_dec & (creg_intctrl_wr | int_srvcd_d1).replicate(4))
    creg_intctrl_pend_vec_next <= ((creg_intctrl_pend_en & creg_intctrl_pend_next.replicate(4)) | ((~creg_intctrl_pend_en) & creg_intctrl_pend_vec))
    intctrl_int_vld <= (((creg_intctrl_wr & (~iob_man_ucb_c2i_packet_data[2])) & creg_intctrl_pend) & (~creg_intctrl_clear_next))
    intctrl_int <= cat(
      lit(0, width: 7), int_vec_dout, lit(0, width: 32), lit(0, width: 9), lit(0, width: 1),
      int_cpu_dout, lit(12, width: 4)
    )
    creg_intctrl <= cat(lit(0, width: 61), creg_intctrl_mask, lit(0, width: 1), creg_intctrl_pend)
    creg_intvecdisp_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_intvecdisp_dec)
    intvecdisp_int_vld <= creg_intvecdisp_wr
    intvecdisp_int_vec <= iob_man_ucb_c2i_packet_data[5..0]
    intvecdisp_int_thr <= iob_man_ucb_c2i_packet_data[12..8]
    intvecdisp_int_type <= case_expr(iob_man_ucb_c2i_packet_data[17..16], {
      0 => lit(12, width: 4),
      1 => lit(13, width: 4),
      2 => lit(14, width: 4)
    }, default: lit(15, width: 4), width: 4)
    intvecdisp_int <= cat(
      lit(0, width: 7), intvecdisp_int_vec, lit(0, width: 32), lit(0, width: 9), lit(0, width: 1),
      intvecdisp_int_thr, intvecdisp_int_type
    )
    creg_intvecdisp <= lit(0, width: 64)
    creg_resetstat_hi_wr <= clspine_iob_resetstat_wr
    creg_resetstat_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_resetstat_dec)
    creg_resetstat_lo_wr <= (clspine_iob_resetstat_wr | creg_resetstat_wr)
    creg_resetstat_lo_next <= mux(clspine_iob_resetstat_wr, clspine_iob_resetstat, iob_man_ucb_c2i_packet_data[3..1])
    creg_resetstat <= cat(
      lit(0, width: 52), creg_resetstat_hi, lit(0, width: 5), creg_resetstat_lo, lit(0, width: 1)
    )
    creg_sernum <= cat(sernum2, sernum1, sernum0).resize(64)
    creg_fusestat <= fusestat
    creg_tmstatctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_tmstatctrl_dec)
    temp_trig_assert <= ((io_temp_trig_d2 & (~temp_trig_asserted)) & (~therm_cycle))
    temp_trig_deassert <= (((~io_temp_trig_d2) & temp_trig_asserted) & (~therm_cycle))
    creg_tmstatctrl_therm_next <= (iob_man_ucb_c2i_packet_data[63] | temp_trig_assert)
    creg_tmstatctrl <= cat(creg_tmstatctrl_therm, lit(0, width: 31), creg_tmstatctrl_mask)
    therm_cycle_next <= (((temp_trig_assert | temp_trig_deassert) | therm_cycle) & (~(therm_counter_inc & reduce_and(therm_counter))))
    therm_type_next <= mux(temp_trig_assert, lit(14, width: 4), lit(15, width: 4))
    _therm_counter_inc_36 = ((~therm_mask) | ((((~firstthr_int_vld) & (~intctrl_int_vld)) & (~intvecdisp_int_vld)) & (~iob_man_int_buf_vld)))
    therm_counter_inc <= (therm_cycle & _therm_counter_inc_36)
    therm_counter_plus1 <= (therm_counter + lit(1, width: 5)).resize(5)
    therm_mask <= reduce_or((creg_tmstatctrl_mask & (lit(1, width: 32) << therm_counter)))
    _tmstatctrl_int_vld_37 = ((((therm_cycle & therm_mask) & (~firstthr_int_vld)) & (~intctrl_int_vld)) & (~intvecdisp_int_vld))
    tmstatctrl_int_vld <= (_tmstatctrl_int_vld_37 & (~iob_man_int_buf_vld))
    tmstatctrl_int <= cat(
      lit(0, width: 7), lit(0, width: 6), lit(0, width: 32), lit(0, width: 9), lit(0, width: 1),
      therm_counter, therm_type
    )
    iob_ctu_coreavail <= coreavail[7..0]
    _creg_coreavail_38 = cat(
      cat(lit(0, width: 63), coreavail[0])[63..2], coreavail[0],
      cat(lit(0, width: 63), coreavail[0])[0]
    )
    _creg_coreavail_39 = cat(
      cat(_creg_coreavail_38[63..3], coreavail[0], _creg_coreavail_38[1..0])[63..4], coreavail[0],
      cat(_creg_coreavail_38[63..3], coreavail[0], _creg_coreavail_38[1..0])[2..0]
    )
    _creg_coreavail_40 = cat(
      cat(_creg_coreavail_39[63..5], coreavail[1], _creg_coreavail_39[3..0])[63..6], coreavail[1],
      cat(_creg_coreavail_39[63..5], coreavail[1], _creg_coreavail_39[3..0])[4..0]
    )
    _creg_coreavail_41 = cat(
      cat(_creg_coreavail_40[63..7], coreavail[1], _creg_coreavail_40[5..0])[63..8], coreavail[1],
      cat(_creg_coreavail_40[63..7], coreavail[1], _creg_coreavail_40[5..0])[6..0]
    )
    _creg_coreavail_42 = cat(
      cat(_creg_coreavail_41[63..9], coreavail[2], _creg_coreavail_41[7..0])[63..10], coreavail[2],
      cat(_creg_coreavail_41[63..9], coreavail[2], _creg_coreavail_41[7..0])[8..0]
    )
    _creg_coreavail_43 = cat(
      cat(_creg_coreavail_42[63..11], coreavail[2], _creg_coreavail_42[9..0])[63..12], coreavail[2],
      cat(_creg_coreavail_42[63..11], coreavail[2], _creg_coreavail_42[9..0])[10..0]
    )
    _creg_coreavail_44 = cat(
      cat(_creg_coreavail_43[63..13], coreavail[3], _creg_coreavail_43[11..0])[63..14], coreavail[3],
      cat(_creg_coreavail_43[63..13], coreavail[3], _creg_coreavail_43[11..0])[12..0]
    )
    _creg_coreavail_45 = cat(
      cat(_creg_coreavail_44[63..15], coreavail[3], _creg_coreavail_44[13..0])[63..16], coreavail[3],
      cat(_creg_coreavail_44[63..15], coreavail[3], _creg_coreavail_44[13..0])[14..0]
    )
    _creg_coreavail_46 = cat(
      cat(_creg_coreavail_45[63..17], coreavail[4], _creg_coreavail_45[15..0])[63..18], coreavail[4],
      cat(_creg_coreavail_45[63..17], coreavail[4], _creg_coreavail_45[15..0])[16..0]
    )
    _creg_coreavail_47 = cat(
      cat(_creg_coreavail_46[63..19], coreavail[4], _creg_coreavail_46[17..0])[63..20], coreavail[4],
      cat(_creg_coreavail_46[63..19], coreavail[4], _creg_coreavail_46[17..0])[18..0]
    )
    _creg_coreavail_48 = cat(
      cat(_creg_coreavail_47[63..21], coreavail[5], _creg_coreavail_47[19..0])[63..22], coreavail[5],
      cat(_creg_coreavail_47[63..21], coreavail[5], _creg_coreavail_47[19..0])[20..0]
    )
    _creg_coreavail_49 = cat(
      cat(_creg_coreavail_48[63..23], coreavail[5], _creg_coreavail_48[21..0])[63..24], coreavail[5],
      cat(_creg_coreavail_48[63..23], coreavail[5], _creg_coreavail_48[21..0])[22..0]
    )
    _creg_coreavail_50 = cat(
      cat(_creg_coreavail_49[63..25], coreavail[6], _creg_coreavail_49[23..0])[63..26], coreavail[6],
      cat(_creg_coreavail_49[63..25], coreavail[6], _creg_coreavail_49[23..0])[24..0]
    )
    _creg_coreavail_51 = cat(
      cat(_creg_coreavail_50[63..27], coreavail[6], _creg_coreavail_50[25..0])[63..28], coreavail[6],
      cat(_creg_coreavail_50[63..27], coreavail[6], _creg_coreavail_50[25..0])[26..0]
    )
    _creg_coreavail_52 = cat(
      cat(_creg_coreavail_51[63..29], coreavail[7], _creg_coreavail_51[27..0])[63..30], coreavail[7],
      cat(_creg_coreavail_51[63..29], coreavail[7], _creg_coreavail_51[27..0])[28..0]
    )
    creg_coreavail <= cat(
      cat(_creg_coreavail_52[63..31], coreavail[7], _creg_coreavail_52[29..0])[63..32], coreavail[7],
      cat(_creg_coreavail_52[63..31], coreavail[7], _creg_coreavail_52[29..0])[30..0]
    )
    firstthr_int_vld <= wake_thr
    firstthr_int_thr <= cat(
      (((first_availcore[7] | first_availcore[6]) | first_availcore[5]) | first_availcore[4]),
      (((first_availcore[7] | first_availcore[6]) | first_availcore[3]) | first_availcore[2]),
      (((first_availcore[7] | first_availcore[5]) | first_availcore[3]) | first_availcore[1]),
      lit(0, width: 2)
    )
    firstthr_int <= cat(
      lit(0, width: 7), lit(1, width: 6), lit(0, width: 32), lit(0, width: 9), lit(0, width: 1),
      firstthr_int_thr, lit(13, width: 4)
    )
    creg_jintv_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_jintv_dec)
    creg_jintv <= cat(lit(0, width: 1).replicate(58), creg_jintv_vec)
    creg_dbg_l2_vis_ctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_ctrl_dec)
    creg_dbg_l2_vis_ctrl_en_next <= mux((~rst_l), creg_dbg_l2_vis_ctrl_en, mux(creg_dbg_l2_vis_ctrl_wr, iob_man_ucb_c2i_packet_data[3], creg_dbg_l2_vis_ctrl_en))
    creg_dbg_l2_vis_ctrl <= cat(lit(0, width: 60), creg_dbg_l2_vis_ctrl_en, creg_dbg_l2_vis_ctrl_trigen, lit(0, width: 2))
    creg_dbg_l2_vis_maska_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_maska_dec)
    creg_dbg_l2_vis_maska <= cat(
      lit(0, width: 12), creg_dbg_l2_vis_maska_bits[38..35], lit(0, width: 3),
      creg_dbg_l2_vis_maska_bits[34..30], lit(0, width: 6), creg_dbg_l2_vis_maska_bits[29..4],
      lit(0, width: 2), creg_dbg_l2_vis_maska_bits[3..0], lit(0, width: 2)
    )
    creg_dbg_l2_vis_maska_s <= creg_dbg_l2_vis_maska
    creg_dbg_l2_vis_maskb_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_maskb_dec)
    creg_dbg_l2_vis_maskb <= cat(
      lit(0, width: 12), creg_dbg_l2_vis_maskb_bits[38..35], lit(0, width: 3),
      creg_dbg_l2_vis_maskb_bits[34..30], lit(0, width: 6), creg_dbg_l2_vis_maskb_bits[29..4],
      lit(0, width: 2), creg_dbg_l2_vis_maskb_bits[3..0], lit(0, width: 2)
    )
    creg_dbg_l2_vis_maskb_s <= creg_dbg_l2_vis_maskb
    creg_dbg_l2_vis_cmpa_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_cmpa_dec)
    creg_dbg_l2_vis_cmpa <= cat(
      lit(0, width: 12), creg_dbg_l2_vis_cmpa_bits[38..35], lit(0, width: 3),
      creg_dbg_l2_vis_cmpa_bits[34..30], lit(0, width: 6), creg_dbg_l2_vis_cmpa_bits[29..4],
      lit(0, width: 2), creg_dbg_l2_vis_cmpa_bits[3..0], lit(0, width: 2)
    )
    creg_dbg_l2_vis_cmpa_s <= creg_dbg_l2_vis_cmpa
    creg_dbg_l2_vis_cmpb_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_cmpb_dec)
    creg_dbg_l2_vis_cmpb <= cat(
      lit(0, width: 12), creg_dbg_l2_vis_cmpb_bits[38..35], lit(0, width: 3),
      creg_dbg_l2_vis_cmpb_bits[34..30], lit(0, width: 6), creg_dbg_l2_vis_cmpb_bits[29..4],
      lit(0, width: 2), creg_dbg_l2_vis_cmpb_bits[3..0], lit(0, width: 2)
    )
    creg_dbg_l2_vis_cmpb_s <= creg_dbg_l2_vis_cmpb
    creg_dbg_l2_vis_trig_delay_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_l2_vis_trig_delay_dec)
    creg_dbg_l2_vis_trig_delay <= cat(lit(0, width: 32), creg_dbg_l2_vis_trig_delay_bits)
    creg_dbg_l2_vis_trig_delay_s <= creg_dbg_l2_vis_trig_delay
    creg_dbg_iob_vis_ctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_iob_vis_ctrl_dec)
    creg_dbg_iob_vis_ctrl <= cat(lit(0, width: 60), creg_dbg_iob_vis_ctrl_bits)
    creg_dbg_enet_ctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_enet_ctrl_dec)
    _creg_dbg_enet_ctrl_bits_next_53 = mux(creg_dbg_enet_ctrl_wr, cat(iob_man_ucb_c2i_packet_data[8], iob_man_ucb_c2i_packet_data[3..0]), creg_dbg_enet_ctrl_bits)
    creg_dbg_enet_ctrl_bits_next <= mux((~rst_l), creg_dbg_enet_ctrl_bits, _creg_dbg_enet_ctrl_bits_next_53)
    creg_dbg_enet_ctrl <= cat(
      lit(0, width: 55), creg_dbg_enet_ctrl_bits[4], lit(0, width: 1), creg_dbg_enet_ctrl_rbits,
      lit(0, width: 1), creg_dbg_enet_ctrl_bits[3..0]
    )
    creg_dbg_enet_idleval_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_enet_idleval_dec)
    creg_dbg_enet_idleval <= cat(lit(0, width: 24), creg_dbg_enet_idleval_bits)
    creg_dbg_jbus_ctrl_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_ctrl_dec)
    _creg_dbg_jbus_ctrl_bits_next_54 = cat(
      iob_man_ucb_c2i_packet_data[16], iob_man_ucb_c2i_packet_data[6..4],
      iob_man_ucb_c2i_packet_data[2..0]
    )
    creg_dbg_jbus_ctrl_bits_next <= mux((~rst_l), creg_dbg_jbus_ctrl_bits, mux(creg_dbg_jbus_ctrl_wr, _creg_dbg_jbus_ctrl_bits_next_54, creg_dbg_jbus_ctrl_bits))
    creg_dbg_jbus_ctrl <= cat(
      lit(0, width: 47), creg_dbg_jbus_ctrl_bits[6], lit(0, width: 9), creg_dbg_jbus_ctrl_bits[5..3],
      lit(0, width: 1), creg_dbg_jbus_ctrl_bits[2..0]
    )
    creg_dbg_jbus_lo_mask0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_mask0_dec)
    creg_dbg_jbus_lo_mask0 <= cat(lit(0, width: 18), creg_dbg_jbus_lo_mask0_bits)
    creg_dbg_jbus_lo_mask1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_mask1_dec)
    creg_dbg_jbus_lo_mask1 <= cat(lit(0, width: 18), creg_dbg_jbus_lo_mask1_bits)
    creg_dbg_jbus_lo_cmp0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_cmp0_dec)
    creg_dbg_jbus_lo_cmp0 <= cat(lit(0, width: 20), creg_dbg_jbus_lo_cmp0_bits)
    creg_dbg_jbus_lo_cmp1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_cmp1_dec)
    creg_dbg_jbus_lo_cmp1 <= cat(lit(0, width: 20), creg_dbg_jbus_lo_cmp1_bits)
    creg_dbg_jbus_lo_cnt0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_cnt0_dec)
    creg_dbg_jbus_lo_cnt0 <= cat(lit(0, width: 55), creg_dbg_jbus_lo_cnt0_bits)
    creg_dbg_jbus_lo_cnt1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_lo_cnt1_dec)
    creg_dbg_jbus_lo_cnt1 <= cat(lit(0, width: 55), creg_dbg_jbus_lo_cnt1_bits)
    creg_dbg_jbus_hi_mask0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_mask0_dec)
    creg_dbg_jbus_hi_mask0 <= cat(lit(0, width: 18), creg_dbg_jbus_hi_mask0_bits)
    creg_dbg_jbus_hi_mask1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_mask1_dec)
    creg_dbg_jbus_hi_mask1 <= cat(lit(0, width: 18), creg_dbg_jbus_hi_mask1_bits)
    creg_dbg_jbus_hi_cmp0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_cmp0_dec)
    creg_dbg_jbus_hi_cmp0 <= cat(lit(0, width: 20), creg_dbg_jbus_hi_cmp0_bits)
    creg_dbg_jbus_hi_cmp1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_cmp1_dec)
    creg_dbg_jbus_hi_cmp1 <= cat(lit(0, width: 20), creg_dbg_jbus_hi_cmp1_bits)
    creg_dbg_jbus_hi_cnt0_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_cnt0_dec)
    creg_dbg_jbus_hi_cnt0 <= cat(lit(0, width: 55), creg_dbg_jbus_hi_cnt0_bits)
    creg_dbg_jbus_hi_cnt1_wr <= ((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_dbg_jbus_hi_cnt1_dec)
    creg_dbg_jbus_hi_cnt1 <= cat(lit(0, width: 55), creg_dbg_jbus_hi_cnt1_bits)
    creg_margin_wr <= (((iob_man_ucb_buf_acpt_d2 & iob_man_ucb_c2i_packet_is_wr_req) & creg_margin_dec) & (~sehold))
    creg_margin_16x65_next <= mux((~rst_l), creg_margin_16x65, mux(creg_margin_wr, iob_man_ucb_c2i_packet_data[4..0], creg_margin_16x65))
    creg_margin <= cat(lit(0, width: 59), creg_margin_16x65)
    _iob_int_ucb_buf_acpt_55 = (((c2i_packet_vld & iob_int_ucb_sel) & (~tap_mondo_acc_outstanding)) & (~tap_mondo_acc_outstanding_d1))
    iob_int_ucb_buf_acpt <= (_iob_int_ucb_buf_acpt_55 & (~iob_int_ack_vld))
    iob_int_ucb_c2i_packet_data <= iob_int_ucb_c2i_packet[127..64]
    tap_mondo_acc_addr_s <= iob_int_ucb_c2i_packet[54..15]
    tap_mondo_acc_seq_next <= (~tap_mondo_acc_seq)
    tap_mondo_acc_seq_s <= tap_mondo_acc_seq
    tap_mondo_wr_s <= iob_int_ucb_c2i_packet_is_wr_req
    tap_mondo_din_s <= iob_int_ucb_c2i_packet_data
    tap_mondo_acc_outstanding <= (tap_mondo_acc_seq != tap_mondo_acc_seq_d2)
    tap_mondo_rd_done <= (((~tap_mondo_acc_outstanding) & tap_mondo_acc_outstanding_d1) & iob_int_ucb_c2i_packet_is_rd_req)
    iob_int_ucb_i2c_packet_type <= mux(tap_mondo_acc_addr_invld_d2, lit(0, width: 4), lit(1, width: 4))
    iob_int_ucb_i2c_packet <= cat(
      tap_mondo_dout_d2, lit(0, width: 9), lit(0, width: 40), lit(0, width: 3), lit(1, width: 2),
      lit(0, width: 6), iob_int_ucb_i2c_packet_type
    )
    iob_int_ack_vld_next <= (tap_mondo_rd_done | (iob_int_ack_vld & (~iob_int_ack_rd)))
    bounce_ack_buf_wr <= ((c2i_packet_vld & bounce_ucb_sel) & (~bounce_ack_buf_full))
    bounce_ucb_buf_acpt <= bounce_ack_buf_wr
    bounce_ack_buf_din <= c2i_packet
    bounce_ack_vld <= bounce_ack_buf_vld
    bounce_ack_packet <= bounce_ack_buf_dout
    bounce_ack_buf_rd <= bounce_ack_rd
    rd_nack_buf_wr <= ((c2i_packet_vld & rd_nack_ucb_sel) & (~rd_nack_buf_full))
    rd_nack_ucb_buf_acpt <= rd_nack_buf_wr
    rd_nack_buf_din <= c2i_rd_nack_packet
    rd_nack_vld <= rd_nack_buf_vld
    rd_nack_packet <= rd_nack_buf_dout
    rd_nack_buf_rd <= rd_nack_rd
    creg_tmstatctrl_mask_ff_din <= iob_man_ucb_c2i_packet_data[31..0]
    temp_trig_asserted_ff_en <= (temp_trig_assert | temp_trig_deassert)
    creg_tmstatctrl_therm_ff_en <= (creg_tmstatctrl_wr | temp_trig_assert)
    therm_type_ff_en <= (temp_trig_assert | temp_trig_deassert)
    findfirst_availcore_vec_in <= coreavail[7..0]
    creg_jintv_vec_ff_din <= iob_man_ucb_c2i_packet_data[5..0]
    creg_dbg_l2_vis_ctrl_trigen_ff_din <= (iob_man_ucb_c2i_packet_data[2] | l2_vis_armin)
    creg_dbg_l2_vis_ctrl_trigen_ff_en <= (creg_dbg_l2_vis_ctrl_wr | l2_vis_armin)
    creg_dbg_l2_vis_maska_bits_ff_din <= cat(
      iob_man_ucb_c2i_packet_data[51..48], iob_man_ucb_c2i_packet_data[44..40],
      iob_man_ucb_c2i_packet_data[33..8], iob_man_ucb_c2i_packet_data[5..2]
    )
    creg_dbg_l2_vis_maskb_bits_ff_din <= cat(
      iob_man_ucb_c2i_packet_data[51..48], iob_man_ucb_c2i_packet_data[44..40],
      iob_man_ucb_c2i_packet_data[33..8], iob_man_ucb_c2i_packet_data[5..2]
    )
    creg_dbg_l2_vis_cmpa_bits_ff_din <= cat(
      iob_man_ucb_c2i_packet_data[51..48], iob_man_ucb_c2i_packet_data[44..40],
      iob_man_ucb_c2i_packet_data[33..8], iob_man_ucb_c2i_packet_data[5..2]
    )
    creg_dbg_l2_vis_cmpb_bits_ff_din <= cat(
      iob_man_ucb_c2i_packet_data[51..48], iob_man_ucb_c2i_packet_data[44..40],
      iob_man_ucb_c2i_packet_data[33..8], iob_man_ucb_c2i_packet_data[5..2]
    )
    creg_dbg_l2_vis_trig_delay_bits_ff_din <= iob_man_ucb_c2i_packet_data[31..0]
    creg_dbg_iob_vis_ctrl_bits_ff_din <= iob_man_ucb_c2i_packet_data[3..0]
    creg_dbg_enet_ctrl_rbits_ff_din <= iob_man_ucb_c2i_packet_data[6..5]
    creg_dbg_enet_idleval_bits_ff_din <= iob_man_ucb_c2i_packet_data[39..0]
    creg_dbg_jbus_lo_mask0_bits_ff_din <= iob_man_ucb_c2i_packet_data[45..0]
    creg_dbg_jbus_lo_mask1_bits_ff_din <= iob_man_ucb_c2i_packet_data[45..0]
    creg_dbg_jbus_lo_cmp0_bits_ff_din <= iob_man_ucb_c2i_packet_data[43..0]
    creg_dbg_jbus_lo_cmp1_bits_ff_din <= iob_man_ucb_c2i_packet_data[43..0]
    creg_dbg_jbus_lo_cnt0_bits_ff_din <= iob_man_ucb_c2i_packet_data[8..0]
    creg_dbg_jbus_lo_cnt1_bits_ff_din <= iob_man_ucb_c2i_packet_data[8..0]
    creg_dbg_jbus_hi_mask0_bits_ff_din <= iob_man_ucb_c2i_packet_data[45..0]
    creg_dbg_jbus_hi_mask1_bits_ff_din <= iob_man_ucb_c2i_packet_data[45..0]
    creg_dbg_jbus_hi_cmp0_bits_ff_din <= iob_man_ucb_c2i_packet_data[43..0]
    creg_dbg_jbus_hi_cmp1_bits_ff_din <= iob_man_ucb_c2i_packet_data[43..0]
    creg_dbg_jbus_hi_cnt0_bits_ff_din <= iob_man_ucb_c2i_packet_data[8..0]
    creg_dbg_jbus_hi_cnt1_bits_ff_din <= iob_man_ucb_c2i_packet_data[8..0]
    creg_margin_16x65_one_ff_din <= cat(creg_margin_16x65_next[4], creg_margin_16x65_next[2], creg_margin_16x65_next[0])
    creg_margin_16x65_zero_ff_din <= cat(creg_margin_16x65_next[3], creg_margin_16x65_next[1])
    creg_margin_16x65_0_0 <= creg_margin_16x65_one_ff_q[0]
    creg_margin_16x65_1_1 <= creg_margin_16x65_zero_ff_q[0]
    creg_margin_16x65_2_2 <= creg_margin_16x65_one_ff_q[1]
    creg_margin_16x65_3_3 <= creg_margin_16x65_zero_ff_q[1]
    creg_margin_16x65_4_4 <= creg_margin_16x65_one_ff_q[2]
    creg_margin_16x65 <= cat(
      creg_margin_16x65_4_4, creg_margin_16x65_3_3, creg_margin_16x65_2_2, creg_margin_16x65_1_1,
      creg_margin_16x65_0_0
    )
  end
end

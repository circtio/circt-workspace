# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_dbg_l2.v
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

# design/sys/iop/iobdg/iobdg_dbg/rtl/iobdg_dbg_l2.v:41 (fixed configuration)
class IobdgDbgL2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_dbg_l2"
  end

  output :l2_dbg_vld
  output :l2_dbg_tstamp, width: 8
  output :l2_dbg_data, width: 40
  output :iob_clk_l2_tr
  output :l2_vis_buf_wr_lo_l
  output :l2_vis_buf_wr_hi_l
  output :l2_vis_buf_rd_lo_l
  output :l2_vis_buf_rd_hi_l
  output :l2_vis_buf_tail_ptr, width: 5
  output :l2_vis_buf_head_ptr, width: 5
  output :l2_vis_buf_din_lo, width: 65
  output :l2_vis_buf_din_hi, width: 65
  input :cpu_rst_l
  input :rst_l
  input :cpu_clk
  input :clk
  input :tx_sync
  input :rx_sync
  input :l2_dbgbus_01, width: 40
  input :l2_dbgbus_23, width: 40
  input :dbg_en_01
  input :dbg_en_23
  input :creg_dbg_l2_vis_ctrl, width: 64
  input :creg_dbg_l2_vis_maska_s, width: 64
  input :creg_dbg_l2_vis_cmpa_s, width: 64
  input :creg_dbg_l2_vis_maskb_s, width: 64
  input :creg_dbg_l2_vis_cmpb_s, width: 64
  input :creg_dbg_l2_vis_trig_delay_s, width: 64
  input :l2_vis_buf_dout_lo, width: 65
  input :l2_vis_buf_dout_hi, width: 65

  wire :l2_vis_buf_din, width: 48
  wire :l2_vis_buf_dout, width: 48
  wire :l2_vis_buf_head_d1, width: 6
  wire :creg_dbg_l2_vis_ctrl_en
  wire :creg_dbg_l2_vis_maska, width: 64
  wire :creg_dbg_l2_vis_cmpa, width: 64
  wire :creg_dbg_l2_vis_maskb, width: 64
  wire :creg_dbg_l2_vis_cmpb, width: 64
  wire :creg_dbg_l2_vis_trig_delay, width: 64
  wire :l2_timestamp, width: 8
  wire :l2_timestamp_plus1, width: 8
  wire :l2_dbgbus_01_d1, width: 40
  wire :l2_dbgbus_23_d1, width: 40
  wire :dbg_en_01_d1
  wire :dbg_en_23_d1
  wire :l2_dbgbus, width: 40
  wire :l2_dbgbus_d1, width: 39
  wire :l2_dbgbus_vld
  wire :l2_dbgbus_vld_d1
  wire :l2_vis_maska, width: 39
  wire :l2_vis_cmpa, width: 39
  wire :l2_trig_a
  wire :l2_vis_maskb, width: 39
  wire :l2_vis_cmpb, width: 39
  wire :l2_trig_b
  wire :l2_vis_buf_wr
  wire :l2_vis_buf_wr_lo
  wire :l2_vis_buf_wr_hi
  wire :l2_vis_buf_tail_inc
  wire :l2_vis_buf_tail, width: 6
  wire :l2_vis_buf_tail_plus1, width: 6
  wire :l2_vis_buf_tail_f, width: 6
  wire :l2_vis_buf_head_cpu, width: 6
  wire :l2_vis_buf_hwm
  wire :l2_vis_buf_drop
  wire :l2_vis_buf_head, width: 6
  wire :l2_vis_buf_head_plus1, width: 6
  wire :l2_vis_buf_head_s, width: 6
  wire :l2_vis_buf_tail_jbus, width: 6
  wire :l2_vis_buf_empty
  wire :l2_vis_buf_rd
  wire :l2_vis_buf_rd_lo
  wire :l2_vis_buf_rd_hi
  wire :l2_vis_buf_empty_d1
  wire :l2_vis_buf_head_inc
  wire :l2_dbg_vld_a1
  wire :l2_vis_buf_dout_d1, width: 48
  wire :l2_trig_pulse
  wire :l2_trig_counter_next, width: 32
  wire :l2_trig_counter, width: 32
  wire :l2_trig_counter_on
  wire :l2_trig_step_next
  wire :l2_trig_step
  wire :l2_trig
  wire :l2_trig_f
  wire :l2_trig_s
  wire :iob_clk_l2_tr_a1
  wire :creg_dbg_l2_vis_ctrl_en_ff_din
  wire :l2_dbgbus_d1_ff_din, width: 39
  wire :l2_vis_buf_empty_d1_ff_din

  instance :creg_dbg_l2_vis_ctrl_en_ff, DffeNs22, SIZE: 1
  port :creg_dbg_l2_vis_ctrl_en_ff_din => [:creg_dbg_l2_vis_ctrl_en_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_ctrl_en_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_ctrl_en_ff, :clk]
  port [:creg_dbg_l2_vis_ctrl_en_ff, :q] => :creg_dbg_l2_vis_ctrl_en

  instance :creg_dbg_l2_vis_maska_ff, DffeNs57, SIZE: 64
  port :creg_dbg_l2_vis_maska_s => [:creg_dbg_l2_vis_maska_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_maska_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_maska_ff, :clk]
  port [:creg_dbg_l2_vis_maska_ff, :q] => :creg_dbg_l2_vis_maska

  instance :creg_dbg_l2_vis_maskb_ff, DffeNs57, SIZE: 64
  port :creg_dbg_l2_vis_maskb_s => [:creg_dbg_l2_vis_maskb_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_maskb_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_maskb_ff, :clk]
  port [:creg_dbg_l2_vis_maskb_ff, :q] => :creg_dbg_l2_vis_maskb

  instance :creg_dbg_l2_vis_cmpa_ff, DffeNs57, SIZE: 64
  port :creg_dbg_l2_vis_cmpa_s => [:creg_dbg_l2_vis_cmpa_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_cmpa_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_cmpa_ff, :clk]
  port [:creg_dbg_l2_vis_cmpa_ff, :q] => :creg_dbg_l2_vis_cmpa

  instance :creg_dbg_l2_vis_cmpb_ff, DffeNs57, SIZE: 64
  port :creg_dbg_l2_vis_cmpb_s => [:creg_dbg_l2_vis_cmpb_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_cmpb_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_cmpb_ff, :clk]
  port [:creg_dbg_l2_vis_cmpb_ff, :q] => :creg_dbg_l2_vis_cmpb

  instance :creg_dbg_l2_vis_trig_delay_ff, DffeNs57, SIZE: 64
  port :creg_dbg_l2_vis_trig_delay_s => [:creg_dbg_l2_vis_trig_delay_ff, :din]
  port :rx_sync => [:creg_dbg_l2_vis_trig_delay_ff, :en]
  port :cpu_clk => [:creg_dbg_l2_vis_trig_delay_ff, :clk]
  port [:creg_dbg_l2_vis_trig_delay_ff, :q] => :creg_dbg_l2_vis_trig_delay

  instance :l2_timestamp_ff, DffrlNs209, SIZE: 8
  port :l2_timestamp_plus1 => [:l2_timestamp_ff, :din]
  port :cpu_clk => [:l2_timestamp_ff, :clk]
  port :cpu_rst_l => [:l2_timestamp_ff, :rst_l]
  port [:l2_timestamp_ff, :q] => :l2_timestamp

  instance :l2_dbgbus_01_d1_ff, DffNs204, SIZE: 40
  port :l2_dbgbus_01 => [:l2_dbgbus_01_d1_ff, :din]
  port :cpu_clk => [:l2_dbgbus_01_d1_ff, :clk]
  port [:l2_dbgbus_01_d1_ff, :q] => :l2_dbgbus_01_d1

  instance :l2_dbgbus_23_d1_ff, DffNs204, SIZE: 40
  port :l2_dbgbus_23 => [:l2_dbgbus_23_d1_ff, :din]
  port :cpu_clk => [:l2_dbgbus_23_d1_ff, :clk]
  port [:l2_dbgbus_23_d1_ff, :q] => :l2_dbgbus_23_d1

  instance :dbg_en_01_d1_ff, DffrlNs20, SIZE: 1
  port :dbg_en_01 => [:dbg_en_01_d1_ff, :din]
  port :cpu_clk => [:dbg_en_01_d1_ff, :clk]
  port :cpu_rst_l => [:dbg_en_01_d1_ff, :rst_l]
  port [:dbg_en_01_d1_ff, :q] => :dbg_en_01_d1

  instance :dbg_en_23_d1_ff, DffrlNs20, SIZE: 1
  port :dbg_en_23 => [:dbg_en_23_d1_ff, :din]
  port :cpu_clk => [:dbg_en_23_d1_ff, :clk]
  port :cpu_rst_l => [:dbg_en_23_d1_ff, :rst_l]
  port [:dbg_en_23_d1_ff, :q] => :dbg_en_23_d1

  instance :l2_dbgbus_d1_ff, DffNs233, SIZE: 39
  port :l2_dbgbus_d1_ff_din => [:l2_dbgbus_d1_ff, :din]
  port :cpu_clk => [:l2_dbgbus_d1_ff, :clk]
  port [:l2_dbgbus_d1_ff, :q] => :l2_dbgbus_d1

  instance :l2_dbgbus_vld_d1_ff, DffrlNs20, SIZE: 1
  port :l2_dbgbus_vld => [:l2_dbgbus_vld_d1_ff, :din]
  port :cpu_clk => [:l2_dbgbus_vld_d1_ff, :clk]
  port :cpu_rst_l => [:l2_dbgbus_vld_d1_ff, :rst_l]
  port [:l2_dbgbus_vld_d1_ff, :q] => :l2_dbgbus_vld_d1

  instance :l2_vis_buf_tail_ff, DffrleNs205, SIZE: 6
  port :l2_vis_buf_tail_plus1 => [:l2_vis_buf_tail_ff, :din]
  port :cpu_rst_l => [:l2_vis_buf_tail_ff, :rst_l]
  port :l2_vis_buf_tail_inc => [:l2_vis_buf_tail_ff, :en]
  port :cpu_clk => [:l2_vis_buf_tail_ff, :clk]
  port [:l2_vis_buf_tail_ff, :q] => :l2_vis_buf_tail

  instance :l2_vis_buf_tail_f_ff, DffrleNs205, SIZE: 6
  port :l2_vis_buf_tail => [:l2_vis_buf_tail_f_ff, :din]
  port :cpu_rst_l => [:l2_vis_buf_tail_f_ff, :rst_l]
  port :tx_sync => [:l2_vis_buf_tail_f_ff, :en]
  port :cpu_clk => [:l2_vis_buf_tail_f_ff, :clk]
  port [:l2_vis_buf_tail_f_ff, :q] => :l2_vis_buf_tail_f

  instance :l2_vis_buf_head_cpu_ff, DffrleNs205, SIZE: 6
  port :l2_vis_buf_head_s => [:l2_vis_buf_head_cpu_ff, :din]
  port :cpu_rst_l => [:l2_vis_buf_head_cpu_ff, :rst_l]
  port :rx_sync => [:l2_vis_buf_head_cpu_ff, :en]
  port :cpu_clk => [:l2_vis_buf_head_cpu_ff, :clk]
  port [:l2_vis_buf_head_cpu_ff, :q] => :l2_vis_buf_head_cpu

  instance :l2_vis_buf_drop_ff, DffrleNs28, SIZE: 1
  port :l2_vis_buf_hwm => [:l2_vis_buf_drop_ff, :din]
  port :cpu_rst_l => [:l2_vis_buf_drop_ff, :rst_l]
  port :l2_vis_buf_wr => [:l2_vis_buf_drop_ff, :en]
  port :cpu_clk => [:l2_vis_buf_drop_ff, :clk]
  port [:l2_vis_buf_drop_ff, :q] => :l2_vis_buf_drop

  instance :l2_vis_buf_head_d1_ff, DffrlNs234, SIZE: 6
  port :l2_vis_buf_head => [:l2_vis_buf_head_d1_ff, :din]
  port :clk => [:l2_vis_buf_head_d1_ff, :clk]
  port :rst_l => [:l2_vis_buf_head_d1_ff, :rst_l]
  port [:l2_vis_buf_head_d1_ff, :q] => :l2_vis_buf_head_d1

  instance :l2_vis_buf_tail_jbus_ff, DffrlNs234, SIZE: 6
  port :l2_vis_buf_tail_f => [:l2_vis_buf_tail_jbus_ff, :din]
  port :clk => [:l2_vis_buf_tail_jbus_ff, :clk]
  port :rst_l => [:l2_vis_buf_tail_jbus_ff, :rst_l]
  port [:l2_vis_buf_tail_jbus_ff, :q] => :l2_vis_buf_tail_jbus

  instance :l2_vis_buf_empty_d1_ff, DffNs, SIZE: 1
  port :l2_vis_buf_empty_d1_ff_din => [:l2_vis_buf_empty_d1_ff, :din]
  port :clk => [:l2_vis_buf_empty_d1_ff, :clk]
  port [:l2_vis_buf_empty_d1_ff, :q] => :l2_vis_buf_empty_d1

  instance :l2_dbg_vld_ff, DffrlNs20, SIZE: 1
  port :l2_dbg_vld_a1 => [:l2_dbg_vld_ff, :din]
  port :clk => [:l2_dbg_vld_ff, :clk]
  port :rst_l => [:l2_dbg_vld_ff, :rst_l]
  port [:l2_dbg_vld_ff, :q] => :l2_dbg_vld

  instance :l2_vis_buf_dout_d1_ff, DffNs235, SIZE: 48
  port :l2_vis_buf_dout => [:l2_vis_buf_dout_d1_ff, :din]
  port :clk => [:l2_vis_buf_dout_d1_ff, :clk]
  port [:l2_vis_buf_dout_d1_ff, :q] => :l2_vis_buf_dout_d1

  instance :l2_trig_counter_ff, DffrlNs224, SIZE: 32
  port :l2_trig_counter_next => [:l2_trig_counter_ff, :din]
  port :cpu_clk => [:l2_trig_counter_ff, :clk]
  port :cpu_rst_l => [:l2_trig_counter_ff, :rst_l]
  port [:l2_trig_counter_ff, :q] => :l2_trig_counter

  instance :l2_trig_step_ff, DffrlNs20, SIZE: 1
  port :l2_trig_step_next => [:l2_trig_step_ff, :din]
  port :cpu_clk => [:l2_trig_step_ff, :clk]
  port :cpu_rst_l => [:l2_trig_step_ff, :rst_l]
  port [:l2_trig_step_ff, :q] => :l2_trig_step

  instance :l2_trig_f_ff, DffrleNs28, SIZE: 1
  port :l2_trig => [:l2_trig_f_ff, :din]
  port :cpu_rst_l => [:l2_trig_f_ff, :rst_l]
  port :tx_sync => [:l2_trig_f_ff, :en]
  port :cpu_clk => [:l2_trig_f_ff, :clk]
  port [:l2_trig_f_ff, :q] => :l2_trig_f

  instance :l2_trig_s_ff, DffrlNs20, SIZE: 1
  port :l2_trig_f => [:l2_trig_s_ff, :din]
  port :clk => [:l2_trig_s_ff, :clk]
  port :rst_l => [:l2_trig_s_ff, :rst_l]
  port [:l2_trig_s_ff, :q] => :l2_trig_s

  instance :iob_clk_l2_tr_ff, DffrlNs20, SIZE: 1
  port :iob_clk_l2_tr_a1 => [:iob_clk_l2_tr_ff, :din]
  port :clk => [:iob_clk_l2_tr_ff, :clk]
  port :rst_l => [:iob_clk_l2_tr_ff, :rst_l]
  port [:iob_clk_l2_tr_ff, :q] => :iob_clk_l2_tr

  behavior do
    l2_vis_buf_din_lo <= cat(lit(0, width: 1).replicate(17), l2_vis_buf_din)
    l2_vis_buf_din_hi <= cat(lit(0, width: 1).replicate(17), l2_vis_buf_din)
    l2_vis_buf_dout <= mux(l2_vis_buf_head_d1[4], l2_vis_buf_dout_hi[47..0], l2_vis_buf_dout_lo[47..0])
    l2_timestamp_plus1 <= (l2_timestamp + lit(1, width: 8)).resize(8)
    l2_dbgbus <= mux(dbg_en_01_d1, l2_dbgbus_01_d1, l2_dbgbus_23_d1)
    l2_dbgbus_vld <= (((dbg_en_01_d1 | dbg_en_23_d1) & l2_dbgbus[39]) & creg_dbg_l2_vis_ctrl_en)
    l2_vis_maska <= cat(
      creg_dbg_l2_vis_maska[51..48], creg_dbg_l2_vis_maska[44..40], creg_dbg_l2_vis_maska[33..8],
      creg_dbg_l2_vis_maska[5..2]
    )
    l2_vis_cmpa <= cat(
      creg_dbg_l2_vis_cmpa[51..48], creg_dbg_l2_vis_cmpa[44..40], creg_dbg_l2_vis_cmpa[33..8],
      creg_dbg_l2_vis_cmpa[5..2]
    )
    l2_trig_a <= (l2_dbgbus_vld_d1 & ((l2_dbgbus_d1 & l2_vis_maska) == l2_vis_cmpa))
    l2_vis_maskb <= cat(
      creg_dbg_l2_vis_maskb[51..48], creg_dbg_l2_vis_maskb[44..40], creg_dbg_l2_vis_maskb[33..8],
      creg_dbg_l2_vis_maskb[5..2]
    )
    l2_vis_cmpb <= cat(
      creg_dbg_l2_vis_cmpb[51..48], creg_dbg_l2_vis_cmpb[44..40], creg_dbg_l2_vis_cmpb[33..8],
      creg_dbg_l2_vis_cmpb[5..2]
    )
    l2_trig_b <= (l2_dbgbus_vld_d1 & ((l2_dbgbus_d1 & l2_vis_maskb) == l2_vis_cmpb))
    l2_vis_buf_wr <= (l2_trig_a | l2_trig_b)
    l2_vis_buf_wr_lo <= (l2_vis_buf_wr & (~l2_vis_buf_tail_ptr[4]))
    l2_vis_buf_wr_hi <= (l2_vis_buf_wr & l2_vis_buf_tail_ptr[4])
    l2_vis_buf_wr_lo_l <= (~l2_vis_buf_wr_lo)
    l2_vis_buf_wr_hi_l <= (~l2_vis_buf_wr_hi)
    l2_vis_buf_tail_inc <= (l2_vis_buf_wr & (~l2_vis_buf_hwm))
    l2_vis_buf_tail_plus1 <= (l2_vis_buf_tail + lit(1, width: 6)).resize(6)
    l2_vis_buf_tail_ptr <= l2_vis_buf_tail[4..0]
    l2_vis_buf_hwm <= ((l2_vis_buf_tail_plus1[5] != l2_vis_buf_head_cpu[5]) & (l2_vis_buf_tail_plus1[4..0] == l2_vis_buf_head_cpu[4..0]))
    l2_vis_buf_din <= cat(l2_timestamp, l2_dbgbus_d1[38..35], l2_vis_buf_drop, l2_dbgbus_d1[34..0])
    l2_vis_buf_head_plus1 <= (l2_vis_buf_head_d1 + lit(1, width: 6)).resize(6)
    l2_vis_buf_head <= mux(l2_vis_buf_head_inc, l2_vis_buf_head_plus1, l2_vis_buf_head_d1)
    l2_vis_buf_head_ptr <= l2_vis_buf_head[4..0]
    l2_vis_buf_head_s <= l2_vis_buf_head_d1
    l2_vis_buf_empty <= (l2_vis_buf_head == l2_vis_buf_tail_jbus)
    l2_vis_buf_rd <= (~l2_vis_buf_empty)
    l2_vis_buf_rd_lo <= (l2_vis_buf_rd & (~l2_vis_buf_head_ptr[4]))
    l2_vis_buf_rd_hi <= (l2_vis_buf_rd & l2_vis_buf_head_ptr[4])
    l2_vis_buf_rd_lo_l <= (~l2_vis_buf_rd_lo)
    l2_vis_buf_rd_hi_l <= (~l2_vis_buf_rd_hi)
    l2_vis_buf_head_inc <= (~l2_vis_buf_empty_d1)
    l2_dbg_vld_a1 <= (~l2_vis_buf_empty_d1)
    l2_dbg_data <= l2_vis_buf_dout_d1[39..0]
    l2_dbg_tstamp <= l2_vis_buf_dout_d1[47..40]
    l2_trig_pulse <= l2_trig_b
    l2_trig_counter_next <= mux(l2_trig_counter_on, (l2_trig_counter - lit(1, width: 32)), mux((l2_trig_pulse & (~l2_trig_step)), creg_dbg_l2_vis_trig_delay[31..0], l2_trig_counter))
    l2_trig_counter_on <= reduce_or(l2_trig_counter)
    l2_trig_step_next <= ((l2_trig_step | l2_trig_pulse) & (~(tx_sync & l2_trig)))
    l2_trig <= (l2_trig_step & (~l2_trig_counter_on))
    iob_clk_l2_tr_a1 <= (l2_trig_s & creg_dbg_l2_vis_ctrl[2])
    creg_dbg_l2_vis_ctrl_en_ff_din <= creg_dbg_l2_vis_ctrl[3]
    l2_dbgbus_d1_ff_din <= l2_dbgbus[38..0]
    l2_vis_buf_empty_d1_ff_din <= (l2_vis_buf_empty | (~rst_l))
  end
end

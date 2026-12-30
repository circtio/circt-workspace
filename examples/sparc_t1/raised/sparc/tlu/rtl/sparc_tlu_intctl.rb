# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_tlu_intctl.v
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

# design/sys/iop/sparc/tlu/rtl/sparc_tlu_intctl.v:46 (fixed configuration)
class SparcTluIntctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_tlu_intctl"
  end

  output :so
  output :int_rst_l
  output :tlu_ifu_hwint_i3, width: 4
  output :tlu_ifu_rstthr_i2, width: 4
  output :tlu_ifu_rstint_i2
  output :tlu_ifu_nukeint_i2
  output :tlu_ifu_resumint_i2
  output :tlu_ifu_pstate_ie, width: 4
  output :int_tlu_longop_done, width: 4
  output :inc_ind_ld_int_i1, width: 4
  output :inc_indr_req_valid
  output :inc_ind_rstthr_i1, width: 4
  output :inc_ind_indr_grant, width: 4
  output :inc_ind_thr_m, width: 4
  output :tlu_lsu_int_ld_ill_va_w2
  output :inc_indr_req_thrid, width: 2
  output :tlu_asi_data_nf_vld_w2
  output :tlu_asi_rdata_mxsel_g, width: 4
  input :rclk
  input :se
  input :sehold
  input :si
  input :rst_tri_en
  input :arst_l
  input :grst_l
  input :const_cpuid, width: 4
  input :lsu_tlu_cpx_vld
  input :lsu_tlu_cpx_req, width: 4
  input :lsu_tlu_pcxpkt_ack
  input :tlu_ld_data_vld_g
  input :ind_inc_thrid_i1, width: 5
  input :ind_inc_type_i1, width: 2
  input :tlu_int_asi_vld
  input :tlu_int_asi_load
  input :tlu_int_asi_store
  input :tlu_int_asi_thrid, width: 2
  input :tlu_int_asi_state, width: 8
  input :tlu_int_tid_m, width: 2
  input :tlu_int_pstate_ie, width: 4
  input :int_pending_i2_l, width: 4
  input :tlu_asi_queue_rd_vld_g
  input :tlu_va_ill_g

  wire :inc_ind_asi_inrr
  wire :int_tlu_asi_data_vld_g
  wire :int_tlu_asi_data_vld_w2
  wire :int_ld_ill_va_g
  wire :int_ld_ill_va_w2
  wire :hw_int_i1
  wire :rst_int_i1
  wire :nuke_int_i1
  wire :resum_int_i1
  wire :int_thr_i1, width: 4
  wire :rstthr_i1, width: 4
  wire :asi_thr, width: 4
  wire :int_pending_i2, width: 4
  wire :asi_write
  wire :asi_read
  wire :asi_invr
  wire :asi_indr
  wire :indr_vld, width: 4
  wire :indr_rst, width: 4
  wire :indr_vld_next, width: 4
  wire :indr_grant, width: 4
  wire :indr_req_vec, width: 4
  wire :indr_req_valid_disable
  wire :intd_done, width: 4
  wire :local_rst
  wire :local_rst_l
  wire :clk
  wire :dffrl_local_rst_l_si
  wire :s1_in
  wire :rstint_ff_si
  wire :nukint_ff_si
  wire :resint_ff_si
  wire :int_signal_reg_q, width: 4
  wire :int_signal_reg_si, width: 4
  wire :rst_signal_reg_q, width: 4
  wire :rst_signal_reg_si, width: 4
  wire :dffr_int_tlu_asi_data_vld_w2_se
  wire :dffr_int_tlu_asi_data_vld_w2_si
  wire :dffr_tlu_lsu_int_ld_ill_va_w2_se
  wire :dffr_tlu_lsu_int_ld_ill_va_w2_si
  wire :indr_vld_reg_q, width: 4
  wire :indr_vld_reg_si, width: 4
  wire :dffr_indr_req_valid_disable_din
  wire :dffr_indr_req_valid_disable_rst
  wire :dffr_indr_req_valid_disable_si
  wire :dffe_indr_req_vec_en
  wire :dffe_indr_req_vec_q, width: 4
  wire :dffe_indr_req_vec_si, width: 4
  wire :indr_sched_grant_vec, width: 4
  wire :intd_reg_q, width: 4
  wire :intd_reg_si, width: 4
  wire :int_thr_i1_0_0
  wire :int_thr_i1_1_1
  wire :int_thr_i1_2_2
  wire :int_thr_i1_3_3
  wire :inc_ind_thr_m_0_0
  wire :inc_ind_thr_m_1_1
  wire :inc_ind_thr_m_2_2
  wire :inc_ind_thr_m_3_3
  wire :asi_thr_0_0
  wire :asi_thr_1_1
  wire :asi_thr_2_2
  wire :asi_thr_3_3
  wire :tlu_asi_rdata_mxsel_g_0_0
  wire :tlu_asi_rdata_mxsel_g_1_1
  wire :tlu_asi_rdata_mxsel_g_2_2
  wire :tlu_asi_rdata_mxsel_g_3_3
  wire :indr_vld_next_0_0
  wire :indr_vld_next_1_1
  wire :indr_vld_next_2_2
  wire :indr_vld_next_3_3
  wire :inc_ind_indr_grant_0_0
  wire :inc_ind_indr_grant_1_1
  wire :inc_ind_indr_grant_2_2
  wire :inc_ind_indr_grant_3_3
  wire :inc_indr_req_thrid_0_0
  wire :inc_indr_req_thrid_1_1

  instance :dffrl_local_rst_l, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_local_rst_l, :din]
  port :clk => [:dffrl_local_rst_l, :clk]
  port :arst_l => [:dffrl_local_rst_l, :rst_l]
  port [:dffrl_local_rst_l, :q] => :local_rst_l
  port :se => [:dffrl_local_rst_l, :se]
  port :dffrl_local_rst_l_si => [:dffrl_local_rst_l, :si]

  instance :s1, Sink267, SIZE: 1
  port :s1_in => [:s1, :_in]

  instance :rstint_ff, DffrS246, SIZE: 1
  port :rst_int_i1 => [:rstint_ff, :din]
  port :clk => [:rstint_ff, :clk]
  port :local_rst => [:rstint_ff, :rst]
  port [:rstint_ff, :q] => :tlu_ifu_rstint_i2
  port :se => [:rstint_ff, :se]
  port :rstint_ff_si => [:rstint_ff, :si]

  instance :nukint_ff, DffrS246, SIZE: 1
  port :nuke_int_i1 => [:nukint_ff, :din]
  port :clk => [:nukint_ff, :clk]
  port :local_rst => [:nukint_ff, :rst]
  port [:nukint_ff, :q] => :tlu_ifu_nukeint_i2
  port :se => [:nukint_ff, :se]
  port :nukint_ff_si => [:nukint_ff, :si]

  instance :resint_ff, DffrS246, SIZE: 1
  port :resum_int_i1 => [:resint_ff, :din]
  port :clk => [:resint_ff, :clk]
  port :local_rst => [:resint_ff, :rst]
  port [:resint_ff, :q] => :tlu_ifu_resumint_i2
  port :se => [:resint_ff, :se]
  port :resint_ff_si => [:resint_ff, :si]

  instance :int_signal_reg, DffS73, SIZE: 4
  port :int_pending_i2 => [:int_signal_reg, :din]
  port :clk => [:int_signal_reg, :clk]
  port [:int_signal_reg, :q] => :int_signal_reg_q
  port :se => [:int_signal_reg, :se]
  port :int_signal_reg_si => [:int_signal_reg, :si]

  instance :rst_signal_reg, DffS73, SIZE: 4
  port :rstthr_i1 => [:rst_signal_reg, :din]
  port :clk => [:rst_signal_reg, :clk]
  port [:rst_signal_reg, :q] => :rst_signal_reg_q
  port :se => [:rst_signal_reg, :se]
  port :rst_signal_reg_si => [:rst_signal_reg, :si]

  instance :dffr_int_tlu_asi_data_vld_w2, DffrS246, SIZE: 1
  port :int_tlu_asi_data_vld_g => [:dffr_int_tlu_asi_data_vld_w2, :din]
  port :clk => [:dffr_int_tlu_asi_data_vld_w2, :clk]
  port :local_rst => [:dffr_int_tlu_asi_data_vld_w2, :rst]
  port [:dffr_int_tlu_asi_data_vld_w2, :q] => :int_tlu_asi_data_vld_w2
  port :dffr_int_tlu_asi_data_vld_w2_se => [:dffr_int_tlu_asi_data_vld_w2, :se]
  port :dffr_int_tlu_asi_data_vld_w2_si => [:dffr_int_tlu_asi_data_vld_w2, :si]

  instance :dffr_tlu_lsu_int_ld_ill_va_w2, DffrS246, SIZE: 1
  port :int_ld_ill_va_g => [:dffr_tlu_lsu_int_ld_ill_va_w2, :din]
  port :clk => [:dffr_tlu_lsu_int_ld_ill_va_w2, :clk]
  port :local_rst => [:dffr_tlu_lsu_int_ld_ill_va_w2, :rst]
  port [:dffr_tlu_lsu_int_ld_ill_va_w2, :q] => :int_ld_ill_va_w2
  port :dffr_tlu_lsu_int_ld_ill_va_w2_se => [:dffr_tlu_lsu_int_ld_ill_va_w2, :se]
  port :dffr_tlu_lsu_int_ld_ill_va_w2_si => [:dffr_tlu_lsu_int_ld_ill_va_w2, :si]

  instance :indr_vld_reg, DffS73, SIZE: 4
  port :indr_vld_next => [:indr_vld_reg, :din]
  port :clk => [:indr_vld_reg, :clk]
  port [:indr_vld_reg, :q] => :indr_vld_reg_q
  port :se => [:indr_vld_reg, :se]
  port :indr_vld_reg_si => [:indr_vld_reg, :si]

  instance :dffr_indr_req_valid_disable, DffrS246, SIZE: 1
  port :dffr_indr_req_valid_disable_din => [:dffr_indr_req_valid_disable, :din]
  port :clk => [:dffr_indr_req_valid_disable, :clk]
  port :dffr_indr_req_valid_disable_rst => [:dffr_indr_req_valid_disable, :rst]
  port [:dffr_indr_req_valid_disable, :q] => :indr_req_valid_disable
  port :se => [:dffr_indr_req_valid_disable, :se]
  port :dffr_indr_req_valid_disable_si => [:dffr_indr_req_valid_disable, :si]

  instance :dffe_indr_req_vec, DffeS, SIZE: 4
  port :indr_vld_next => [:dffe_indr_req_vec, :din]
  port :dffe_indr_req_vec_en => [:dffe_indr_req_vec, :en]
  port :clk => [:dffe_indr_req_vec, :clk]
  port [:dffe_indr_req_vec, :q] => :dffe_indr_req_vec_q
  port :se => [:dffe_indr_req_vec, :se]
  port :dffe_indr_req_vec_si => [:dffe_indr_req_vec, :si]

  instance :indr_sched, SparcIfuRndrob
  port [:indr_sched, :grant_vec] => :indr_sched_grant_vec
  port :clk => [:indr_sched, :clk]
  port :local_rst => [:indr_sched, :reset]
  port :se => [:indr_sched, :se]
  port :si => [:indr_sched, :si]
  port :indr_req_vec => [:indr_sched, :req_vec]
  port :lsu_tlu_pcxpkt_ack => [:indr_sched, :advance]
  port :rst_tri_en => [:indr_sched, :rst_tri_enable]

  instance :intd_reg, DffrS247, SIZE: 4
  port :intd_done => [:intd_reg, :din]
  port :clk => [:intd_reg, :clk]
  port :local_rst => [:intd_reg, :rst]
  port [:intd_reg, :q] => :intd_reg_q
  port :se => [:intd_reg, :se]
  port :intd_reg_si => [:intd_reg, :si]

  behavior do
    local_rst <= (~local_rst_l)
    int_rst_l <= local_rst_l
    clk <= rclk
    tlu_ifu_pstate_ie <= tlu_int_pstate_ie
    _hw_int_i1_1 = ((lsu_tlu_cpx_vld & (lsu_tlu_cpx_req == lit(7, width: 4))) & (ind_inc_thrid_i1[4..2] == const_cpuid[2..0]))
    hw_int_i1 <= mux(_hw_int_i1_1, ((~ind_inc_type_i1[1]) & (~ind_inc_type_i1[0])), lit(0, width: 1))
    rst_int_i1 <= mux(_hw_int_i1_1, ((~ind_inc_type_i1[1]) & ind_inc_type_i1[0]), lit(0, width: 1))
    nuke_int_i1 <= mux(_hw_int_i1_1, (ind_inc_type_i1[1] & (~ind_inc_type_i1[0])), lit(0, width: 1))
    resum_int_i1 <= mux(_hw_int_i1_1, (ind_inc_type_i1[1] & ind_inc_type_i1[0]), lit(0, width: 1))
    inc_ind_ld_int_i1 <= (hw_int_i1.replicate(4) & int_thr_i1)
    inc_ind_rstthr_i1 <= (rst_int_i1.replicate(4) & int_thr_i1)
    rstthr_i1 <= (((rst_int_i1 | nuke_int_i1) | resum_int_i1).replicate(4) & int_thr_i1)
    int_pending_i2 <= (~int_pending_i2_l)
    asi_write <= (tlu_int_asi_vld & tlu_int_asi_store)
    asi_read <= (tlu_int_asi_vld & tlu_int_asi_load)
    _inc_ind_asi_inrr_2 = ((((~tlu_int_asi_state[7]) & tlu_int_asi_state[6]) & tlu_int_asi_state[5]) & tlu_int_asi_state[4])
    _inc_ind_asi_inrr_3 = (((_inc_ind_asi_inrr_2 & (~tlu_int_asi_state[3])) & (~tlu_int_asi_state[2])) & tlu_int_asi_state[1])
    inc_ind_asi_inrr <= (_inc_ind_asi_inrr_3 & (~tlu_int_asi_state[0]))
    _asi_invr_4 = (((_inc_ind_asi_inrr_2 & (~tlu_int_asi_state[3])) & tlu_int_asi_state[2]) & (~tlu_int_asi_state[1]))
    asi_invr <= (_asi_invr_4 & (~tlu_int_asi_state[0]))
    asi_indr <= (_inc_ind_asi_inrr_3 & tlu_int_asi_state[0])
    int_tlu_asi_data_vld_g <= (((asi_invr | inc_ind_asi_inrr) & asi_read) | tlu_ld_data_vld_g)
    tlu_asi_data_nf_vld_w2 <= int_tlu_asi_data_vld_w2
    int_ld_ill_va_g <= tlu_va_ill_g
    tlu_lsu_int_ld_ill_va_w2 <= int_ld_ill_va_w2
    indr_rst <= (local_rst.replicate(4) | (indr_grant & lsu_tlu_pcxpkt_ack.replicate(4)))
    intd_done <= ((indr_grant & indr_vld) & lsu_tlu_pcxpkt_ack.replicate(4))
    inc_indr_req_valid <= indr_req_valid_disable
    dffrl_local_rst_l_si <= lit(0, width: 1)
    s1_in <= const_cpuid[3]
    rstint_ff_si <= lit(0, width: 1)
    nukint_ff_si <= lit(0, width: 1)
    resint_ff_si <= lit(0, width: 1)
    tlu_ifu_hwint_i3 <= int_signal_reg_q
    int_signal_reg_si <= lit(0, width: 4)
    tlu_ifu_rstthr_i2 <= rst_signal_reg_q
    rst_signal_reg_si <= lit(0, width: 4)
    dffr_int_tlu_asi_data_vld_w2_se <= lit(0, width: 1)
    dffr_int_tlu_asi_data_vld_w2_si <= lit(0, width: 1)
    dffr_tlu_lsu_int_ld_ill_va_w2_se <= lit(0, width: 1)
    dffr_tlu_lsu_int_ld_ill_va_w2_si <= lit(0, width: 1)
    indr_vld <= indr_vld_reg_q
    indr_vld_reg_si <= lit(0, width: 4)
    dffr_indr_req_valid_disable_din <= reduce_or(indr_vld)
    dffr_indr_req_valid_disable_rst <= (local_rst | lsu_tlu_pcxpkt_ack)
    dffr_indr_req_valid_disable_si <= lit(0, width: 1)
    dffe_indr_req_vec_en <= (~indr_req_valid_disable)
    indr_req_vec <= dffe_indr_req_vec_q
    dffe_indr_req_vec_si <= lit(0, width: 4)
    indr_grant <= indr_sched_grant_vec
    int_tlu_longop_done <= intd_reg_q
    intd_reg_si <= lit(0, width: 4)
    int_thr_i1_0_0 <= ((~ind_inc_thrid_i1[1]) & (~ind_inc_thrid_i1[0]))
    int_thr_i1_1_1 <= ((~ind_inc_thrid_i1[1]) & ind_inc_thrid_i1[0])
    int_thr_i1_2_2 <= (ind_inc_thrid_i1[1] & (~ind_inc_thrid_i1[0]))
    int_thr_i1_3_3 <= (ind_inc_thrid_i1[1] & ind_inc_thrid_i1[0])
    int_thr_i1 <= cat(int_thr_i1_3_3, int_thr_i1_2_2, int_thr_i1_1_1, int_thr_i1_0_0)
    inc_ind_thr_m_0_0 <= ((~tlu_int_tid_m[1]) & (~tlu_int_tid_m[0]))
    inc_ind_thr_m_1_1 <= ((~tlu_int_tid_m[1]) & tlu_int_tid_m[0])
    inc_ind_thr_m_2_2 <= (tlu_int_tid_m[1] & (~tlu_int_tid_m[0]))
    inc_ind_thr_m_3_3 <= (tlu_int_tid_m[1] & tlu_int_tid_m[0])
    inc_ind_thr_m <= cat(inc_ind_thr_m_3_3, inc_ind_thr_m_2_2, inc_ind_thr_m_1_1, inc_ind_thr_m_0_0)
    asi_thr_0_0 <= ((~tlu_int_asi_thrid[1]) & (~tlu_int_asi_thrid[0]))
    asi_thr_1_1 <= ((~tlu_int_asi_thrid[1]) & tlu_int_asi_thrid[0])
    asi_thr_2_2 <= (tlu_int_asi_thrid[1] & (~tlu_int_asi_thrid[0]))
    asi_thr_3_3 <= (tlu_int_asi_thrid[1] & tlu_int_asi_thrid[0])
    asi_thr <= cat(asi_thr_3_3, asi_thr_2_2, asi_thr_1_1, asi_thr_0_0)
    tlu_asi_rdata_mxsel_g_0_0 <= (asi_invr & (~(rst_tri_en | sehold)))
    tlu_asi_rdata_mxsel_g_1_1 <= (inc_ind_asi_inrr & (~((rst_tri_en | asi_invr) | sehold)))
    _tlu_asi_rdata_mxsel_g_2_2_5 = (reduce_or(cat(tlu_asi_rdata_mxsel_g_1_1, tlu_asi_rdata_mxsel_g_0_0)) | tlu_asi_rdata_mxsel_g_3_3)
    tlu_asi_rdata_mxsel_g_2_2 <= (~_tlu_asi_rdata_mxsel_g_2_2_5)
    tlu_asi_rdata_mxsel_g_3_3 <= (tlu_asi_queue_rd_vld_g & (~(((rst_tri_en | asi_invr) | sehold) | inc_ind_asi_inrr)))
    tlu_asi_rdata_mxsel_g <= cat(
      tlu_asi_rdata_mxsel_g_3_3, tlu_asi_rdata_mxsel_g_2_2, tlu_asi_rdata_mxsel_g_1_1,
      tlu_asi_rdata_mxsel_g_0_0
    )
    indr_vld_next_0_0 <= (((asi_indr & asi_write) & asi_thr_0_0) | (indr_vld[0] & (~indr_rst[0])))
    indr_vld_next_1_1 <= (((asi_indr & asi_write) & asi_thr_1_1) | (indr_vld[1] & (~indr_rst[1])))
    indr_vld_next_2_2 <= (((asi_indr & asi_write) & asi_thr_2_2) | (indr_vld[2] & (~indr_rst[2])))
    indr_vld_next_3_3 <= (((asi_indr & asi_write) & asi_thr_3_3) | (indr_vld[3] & (~indr_rst[3])))
    indr_vld_next <= cat(indr_vld_next_3_3, indr_vld_next_2_2, indr_vld_next_1_1, indr_vld_next_0_0)
    inc_ind_indr_grant_0_0 <= (~reduce_or(cat(inc_ind_indr_grant_3_3, inc_ind_indr_grant_2_2, inc_ind_indr_grant_1_1)))
    inc_ind_indr_grant_1_1 <= indr_grant[1]
    inc_ind_indr_grant_2_2 <= (indr_grant[2] & (~indr_grant[1]))
    inc_ind_indr_grant_3_3 <= (indr_grant[3] & (~reduce_or(cat(inc_ind_indr_grant_2_2, inc_ind_indr_grant_1_1))))
    inc_ind_indr_grant <= cat(
      inc_ind_indr_grant_3_3, inc_ind_indr_grant_2_2, inc_ind_indr_grant_1_1, inc_ind_indr_grant_0_0
    )
    inc_indr_req_thrid_0_0 <= (indr_grant[3] | indr_grant[1])
    inc_indr_req_thrid_1_1 <= (indr_grant[3] | indr_grant[2])
    inc_indr_req_thrid <= cat(inc_indr_req_thrid_1_1, inc_indr_req_thrid_0_0)
    so <= lit(0, width: 1)
  end
end

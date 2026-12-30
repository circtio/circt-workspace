# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_pib.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_pib.v:39 (fixed configuration)
class TluPib < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_pib"
  end

  input :ifu_tlu_imiss_e
  input :ifu_tlu_immu_miss_m
  input :ifu_tlu_thrid_d, width: 2
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_rsr_inst_d
  input :ifu_tlu_l2imiss, width: 4
  input :tlu_tcc_inst_w
  input :lsu_tlu_wsr_inst_e
  input :ffu_tlu_fpu_tid, width: 2
  input :ffu_tlu_fpu_cmplt
  input :lsu_tlu_dmmu_miss_g
  input :lsu_tlu_dcache_miss_w2, width: 4
  input :lsu_tlu_l2_dmiss, width: 4
  input :lsu_tlu_stb_full_w2, width: 4
  input :exu_tlu_wsr_data_m, width: 64
  input :tlu_hpstate_priv, width: 4
  input :tlu_thread_inst_vld_g, width: 4
  input :tlu_wsr_inst_nq_g
  input :tlu_full_flush_pipe_w2
  input :tlu_pstate_priv, width: 4
  input :tlu_thread_wsel_g, width: 4
  output :tlu_pib_rsr_data_e, width: 64
  input :tlu_hpstate_enb, width: 4
  input :ifu_tlu_flush_fd_w
  input :rclk
  input :arst_l
  input :grst_l
  input :si
  input :se
  output :pib_picl_wrap, width: 4
  output :pich_wrap_flg, width: 4
  output :pich_onebelow_flg, width: 4
  output :pich_twobelow_flg, width: 4
  output :tlu_pic_onebelow_e
  output :tlu_pic_twobelow_e
  output :pib_priv_act_trap_m, width: 4
  output :tlu_wsr_data_w, width: 64
  output :tlu_pcr_ut, width: 4
  output :tlu_pcr_st, width: 4
  output :tlu_pic_wrap_e
  output :so

  wire :tlu_pcr_ut_e
  wire :tlu_pcr_st_e
  wire :pcr_rw_e
  wire :pcr_rw_m
  wire :pcr_rw_g
  wire :pic_priv_rw_e
  wire :pic_priv_rw_m
  wire :pic_priv_rw_g
  wire :pic_npriv_rw_e
  wire :pic_npriv_rw_m
  wire :pic_npriv_rw_g
  wire :wsr_thread_inst_g, width: 4
  wire :update_picl_sel, width: 4
  wire :update_picl_wrap_en, width: 4
  wire :picl_cnt_wrap_datain, width: 4
  wire :update_pich_sel, width: 4
  wire :update_pich_wrap_en, width: 4
  wire :pich_cnt_wrap_datain, width: 4
  wire :update_evq_sel, width: 4
  wire :wsr_pcr_sel, width: 4
  wire :wsr_pic_sel, width: 4
  wire :update_pich_ovf, width: 4
  wire :update_picl_ovf, width: 4
  wire :inst_vld_w2, width: 4
  wire :tcc_inst_w2
  wire :pic_update_ctl, width: 4
  wire :pic_update_sel_ctr, width: 2
  wire :pic_update_sel_incr, width: 2
  wire :pib_sraddr_e, width: 7
  wire :tlu_rsr_inst_e
  wire :tlu_wsr_inst_e
  wire :picl_mask0, width: 8
  wire :picl_mask1, width: 8
  wire :picl_mask2, width: 8
  wire :picl_mask3, width: 8
  wire :picl_event0, width: 8
  wire :picl_event1, width: 8
  wire :picl_event2, width: 8
  wire :picl_event3, width: 8
  wire :incr_pich, width: 4
  wire :pich_mux_sel, width: 4
  wire :pich_cnt_wrap, width: 4
  wire :picl_cnt_wrap, width: 4
  wire :thread_rsel_d, width: 3
  wire :thread_rsel_e, width: 3
  wire :pic_onebelow_e, width: 4
  wire :pic_twobelow_e, width: 4
  wire :pic_wrap_e, width: 4
  wire :picl_cnt0, width: 33
  wire :picl_cnt1, width: 33
  wire :picl_cnt2, width: 33
  wire :picl_cnt3, width: 33
  wire :picl_cnt_din, width: 33
  wire :picl_cnt_sum, width: 33
  wire :picl_wsr_data, width: 33
  wire :update_picl0_data, width: 33
  wire :update_picl1_data, width: 33
  wire :update_picl2_data, width: 33
  wire :update_picl3_data, width: 33
  wire :pich_cnt0, width: 33
  wire :pich_cnt1, width: 33
  wire :pich_cnt2, width: 33
  wire :pich_cnt3, width: 33
  wire :pich_cnt_din, width: 33
  wire :pich_cnt_sum, width: 33
  wire :pich_wsr_data, width: 33
  wire :update_pich0_data, width: 33
  wire :update_pich1_data, width: 33
  wire :update_pich2_data, width: 33
  wire :update_pich3_data, width: 33
  wire :pic_rdata_e, width: 64
  wire :pcr_rdata_e, width: 64
  wire :pcr_reg_rdata_e, width: 8
  wire :pcr_wdata_in, width: 8
  wire :picl_ovf_wdata_in, width: 4
  wire :pich_ovf_wdata_in, width: 4
  wire :pich_fourbelow_din, width: 4
  wire :pich_fourbelow_flg, width: 4
  wire :rsr_data_sel_e, width: 2
  wire :picl_evq0, width: 3
  wire :picl_evq1, width: 3
  wire :picl_evq2, width: 3
  wire :picl_evq3, width: 3
  wire :picl_evq0_sum, width: 3
  wire :picl_evq1_sum, width: 3
  wire :picl_evq2_sum, width: 3
  wire :picl_evq3_sum, width: 3
  wire :update_evq0_data, width: 3
  wire :update_evq1_data, width: 3
  wire :update_evq2_data, width: 3
  wire :update_evq3_data, width: 3
  wire :picl_evq_din, width: 3
  wire :picl_evq0_din, width: 3
  wire :picl_evq1_din, width: 3
  wire :picl_evq2_din, width: 3
  wire :picl_evq3_din, width: 3
  wire :incr_evq_din, width: 4
  wire :incr_evq, width: 4
  wire :pcr0, width: 8
  wire :pcr1, width: 8
  wire :pcr2, width: 8
  wire :pcr3, width: 8
  wire :local_rst
  wire :local_rst_l
  wire :pic_cnt_en, width: 4
  wire :pic_cnt_en_w2, width: 4
  wire :imiss_m
  wire :imiss_g
  wire :immu_miss_g
  wire :imiss_thread_g, width: 4
  wire :immu_miss_thread_g, width: 4
  wire :dmmu_miss_thread_g, width: 4
  wire :fpu_cmplt_thread, width: 4
  wire :clk
  wire :dffrl_local_rst_l_si
  wire :dff_tlu_wsr_data_w_q, width: 64
  wire :dff_tlu_wsr_data_w_si, width: 64
  wire :dff_pib_sraddr_e_q, width: 7
  wire :dff_pib_sraddr_e_si, width: 7
  wire :dffr_tlu_rsr_inst_e_si
  wire :dff_pcr_rw_e_m_si
  wire :dff_pic_priv_rw_e_m_si
  wire :dff_pic_npriv_rw_e_m_si
  wire :dff_imiss_e_m_si
  wire :dff_pcr_rw_m_g_si
  wire :dff_pic_priv_rw_m_g_si
  wire :dff_pic_npriv_rw_m_g_si
  wire :dff_imiss_m_g_si
  wire :dff_immu_miss_m_g_si
  wire :dffre_pcr0_din, width: 6
  wire :dffre_pcr0_en
  wire :dffre_pcr0_q, width: 6
  wire :dffre_pcr0_si, width: 6
  wire :mux_pcr0_picl_ovf_dout
  wire :mux_pcr0_picl_ovf_in0
  wire :mux_pcr0_picl_ovf_in1
  wire :mux_pcr0_picl_ovf_sel0
  wire :mux_pcr0_picl_ovf_sel1
  wire :dffre_pcr0_picl_ovf_din
  wire :dffre_pcr0_picl_ovf_en
  wire :dffre_pcr0_picl_ovf_q
  wire :dffre_pcr0_picl_ovf_si
  wire :mux_pcr0_pich_ovf_dout
  wire :mux_pcr0_pich_ovf_in0
  wire :mux_pcr0_pich_ovf_in1
  wire :mux_pcr0_pich_ovf_sel0
  wire :mux_pcr0_pich_ovf_sel1
  wire :dffre_pcr0_pich_ovf_din
  wire :dffre_pcr0_pich_ovf_en
  wire :dffre_pcr0_pich_ovf_q
  wire :dffre_pcr0_pich_ovf_si
  wire :dffre_pcr1_din, width: 6
  wire :dffre_pcr1_en
  wire :dffre_pcr1_q, width: 6
  wire :dffre_pcr1_si, width: 6
  wire :mux_pcr1_picl_ovf_dout
  wire :mux_pcr1_picl_ovf_in0
  wire :mux_pcr1_picl_ovf_in1
  wire :mux_pcr1_picl_ovf_sel0
  wire :mux_pcr1_picl_ovf_sel1
  wire :dffre_pcr1_picl_ovf_din
  wire :dffre_pcr1_picl_ovf_en
  wire :dffre_pcr1_picl_ovf_q
  wire :dffre_pcr1_picl_ovf_si
  wire :mux_pcr1_pich_ovf_dout
  wire :mux_pcr1_pich_ovf_in0
  wire :mux_pcr1_pich_ovf_in1
  wire :mux_pcr1_pich_ovf_sel0
  wire :mux_pcr1_pich_ovf_sel1
  wire :dffre_pcr1_pich_ovf_din
  wire :dffre_pcr1_pich_ovf_en
  wire :dffre_pcr1_pich_ovf_q
  wire :dffre_pcr1_pich_ovf_si
  wire :dffre_pcr2_din, width: 6
  wire :dffre_pcr2_en
  wire :dffre_pcr2_q, width: 6
  wire :dffre_pcr2_si, width: 6
  wire :mux_pcr2_picl_ovf_dout
  wire :mux_pcr2_picl_ovf_in0
  wire :mux_pcr2_picl_ovf_in1
  wire :mux_pcr2_picl_ovf_sel0
  wire :mux_pcr2_picl_ovf_sel1
  wire :dffre_pcr2_picl_ovf_din
  wire :dffre_pcr2_picl_ovf_en
  wire :dffre_pcr2_picl_ovf_q
  wire :dffre_pcr2_picl_ovf_si
  wire :mux_pcr2_pich_ovf_dout
  wire :mux_pcr2_pich_ovf_in0
  wire :mux_pcr2_pich_ovf_in1
  wire :mux_pcr2_pich_ovf_sel0
  wire :mux_pcr2_pich_ovf_sel1
  wire :dffre_pcr2_pich_ovf_din
  wire :dffre_pcr2_pich_ovf_en
  wire :dffre_pcr2_pich_ovf_q
  wire :dffre_pcr2_pich_ovf_si
  wire :dffre_pcr3_din, width: 6
  wire :dffre_pcr3_en
  wire :dffre_pcr3_q, width: 6
  wire :dffre_pcr3_si, width: 6
  wire :mux_pcr3_picl_ovf_dout
  wire :mux_pcr3_picl_ovf_in0
  wire :mux_pcr3_picl_ovf_in1
  wire :mux_pcr3_picl_ovf_sel0
  wire :mux_pcr3_picl_ovf_sel1
  wire :dffre_pcr3_picl_ovf_din
  wire :dffre_pcr3_picl_ovf_en
  wire :dffre_pcr3_picl_ovf_q
  wire :dffre_pcr3_picl_ovf_si
  wire :mux_pcr3_pich_ovf_dout
  wire :mux_pcr3_pich_ovf_in0
  wire :mux_pcr3_pich_ovf_in1
  wire :mux_pcr3_pich_ovf_sel0
  wire :mux_pcr3_pich_ovf_sel1
  wire :dffre_pcr3_pich_ovf_din
  wire :dffre_pcr3_pich_ovf_en
  wire :dffre_pcr3_pich_ovf_q
  wire :dffre_pcr3_pich_ovf_si
  wire :dff_pic_cnt_en_w2_q, width: 4
  wire :dff_pic_cnt_en_w2_si, width: 4
  wire :dffr_pic_update_sel_ctr_q, width: 2
  wire :dffr_pic_update_sel_ctr_si, width: 2
  wire :dff_incr_evq_q, width: 4
  wire :dff_incr_evq_si, width: 4
  wire :picl_evq0_adder_incr
  wire :picl_evq0_adder_sum, width: 3
  wire :mux_update_evq0_data_dout, width: 3
  wire :mux_update_evq0_data_in0, width: 3
  wire :mux_update_evq0_data_sel0
  wire :mux_update_evq0_data_sel1
  wire :dff_picl_evq0_en
  wire :dff_picl_evq0_q, width: 3
  wire :dff_picl_evq0_si, width: 3
  wire :picl_evq1_adder_incr
  wire :picl_evq1_adder_sum, width: 3
  wire :mux_update_evq1_data_dout, width: 3
  wire :mux_update_evq1_data_in0, width: 3
  wire :mux_update_evq1_data_sel0
  wire :mux_update_evq1_data_sel1
  wire :dff_picl_evq1_en
  wire :dff_picl_evq1_q, width: 3
  wire :dff_picl_evq1_si, width: 3
  wire :picl_evq2_adder_incr
  wire :picl_evq2_adder_sum, width: 3
  wire :mux_update_evq2_data_dout, width: 3
  wire :mux_update_evq2_data_in0, width: 3
  wire :mux_update_evq2_data_sel0
  wire :mux_update_evq2_data_sel1
  wire :dff_picl_evq2_en
  wire :dff_picl_evq2_q, width: 3
  wire :dff_picl_evq2_si, width: 3
  wire :picl_evq3_adder_incr
  wire :picl_evq3_adder_sum, width: 3
  wire :mux_update_evq3_data_dout, width: 3
  wire :mux_update_evq3_data_in0, width: 3
  wire :mux_update_evq3_data_sel0
  wire :mux_update_evq3_data_sel1
  wire :dff_picl_evq3_en
  wire :dff_picl_evq3_q, width: 3
  wire :dff_picl_evq3_si, width: 3
  wire :mux_picl_cnt_din_dout, width: 33
  wire :mux_picl_cnt_din_sel0
  wire :mux_picl_cnt_din_sel1
  wire :mux_picl_cnt_din_sel2
  wire :mux_picl_cnt_din_sel3
  wire :mux_picl_evq0_din_dout, width: 3
  wire :mux_picl_evq0_din_sel0
  wire :mux_picl_evq0_din_sel1
  wire :mux_picl_evq1_din_dout, width: 3
  wire :mux_picl_evq1_din_sel0
  wire :mux_picl_evq1_din_sel1
  wire :mux_picl_evq2_din_dout, width: 3
  wire :mux_picl_evq2_din_sel0
  wire :mux_picl_evq2_din_sel1
  wire :mux_picl_evq3_din_dout, width: 3
  wire :mux_picl_evq3_din_sel0
  wire :mux_picl_evq3_din_sel1
  wire :mux_picl_evq_din_dout, width: 3
  wire :mux_picl_evq_din_sel0
  wire :mux_picl_evq_din_sel1
  wire :mux_picl_evq_din_sel2
  wire :mux_picl_evq_din_sel3
  wire :picl_adder_sum, width: 33
  wire :mux_update_picl0_data_dout, width: 33
  wire :mux_update_picl0_data_in0, width: 33
  wire :mux_update_picl0_data_sel1
  wire :mux_update_picl0_data_sel2
  wire :dff_picl_cnt0_en
  wire :dff_picl_cnt0_q, width: 33
  wire :dff_picl_cnt0_si, width: 33
  wire :mux_update_picl1_data_dout, width: 33
  wire :mux_update_picl1_data_in0, width: 33
  wire :mux_update_picl1_data_sel1
  wire :mux_update_picl1_data_sel2
  wire :dff_picl_cnt1_en
  wire :dff_picl_cnt1_q, width: 33
  wire :dff_picl_cnt1_si, width: 33
  wire :mux_update_picl2_data_dout, width: 33
  wire :mux_update_picl2_data_in0, width: 33
  wire :mux_update_picl2_data_sel1
  wire :mux_update_picl2_data_sel2
  wire :dff_picl_cnt2_en
  wire :dff_picl_cnt2_q, width: 33
  wire :dff_picl_cnt2_si, width: 33
  wire :mux_update_picl3_data_dout, width: 33
  wire :mux_update_picl3_data_in0, width: 33
  wire :mux_update_picl3_data_sel1
  wire :mux_update_picl3_data_sel2
  wire :dff_picl_cnt3_en
  wire :dff_picl_cnt3_q, width: 33
  wire :dff_picl_cnt3_si, width: 33
  wire :dffr_inst_vld_w2_q, width: 4
  wire :dffr_inst_vld_w2_si, width: 4
  wire :dffr_tcc_inst_w2_si
  wire :dff_pich_fourbelow_flg_q, width: 4
  wire :dff_pich_fourbelow_flg_si, width: 4
  wire :pich_adder_incr
  wire :pich_adder_sum, width: 33
  wire :mux_update_pich0_data_dout, width: 33
  wire :mux_update_pich0_data_in0, width: 33
  wire :mux_update_pich0_data_sel1
  wire :mux_update_pich0_data_sel2
  wire :dff_pich_cnt0_en
  wire :dff_pich_cnt0_q, width: 33
  wire :dff_pich_cnt0_si, width: 33
  wire :mux_update_pich1_data_dout, width: 33
  wire :mux_update_pich1_data_in0, width: 33
  wire :mux_update_pich1_data_sel1
  wire :mux_update_pich1_data_sel2
  wire :dff_pich_cnt1_en
  wire :dff_pich_cnt1_q, width: 33
  wire :dff_pich_cnt1_si, width: 33
  wire :mux_update_pich2_data_dout, width: 33
  wire :mux_update_pich2_data_in0, width: 33
  wire :mux_update_pich2_data_sel1
  wire :mux_update_pich2_data_sel2
  wire :dff_pich_cnt2_en
  wire :dff_pich_cnt2_q, width: 33
  wire :dff_pich_cnt2_si, width: 33
  wire :mux_update_pich3_data_dout, width: 33
  wire :mux_update_pich3_data_in0, width: 33
  wire :mux_update_pich3_data_sel1
  wire :mux_update_pich3_data_sel2
  wire :dff_pich_cnt3_en
  wire :dff_pich_cnt3_q, width: 33
  wire :dff_pich_cnt3_si, width: 33
  wire :dff_thread_rsel_e_q, width: 3
  wire :dff_thread_rsel_e_si, width: 3
  wire :mux_tlu_pib_rsr_data_e_dout, width: 64
  wire :mux_tlu_pib_rsr_data_e_sel0
  wire :mux_tlu_pib_rsr_data_e_sel1
  wire :mux_picl_cnt_wrap_datain_0_dout
  wire :mux_picl_cnt_wrap_datain_0_in0
  wire :mux_picl_cnt_wrap_datain_0_in1
  wire :mux_picl_cnt_wrap_datain_0_sel0
  wire :mux_picl_cnt_wrap_datain_0_sel1
  wire :mux_pich_cnt_wrap_datain_0_dout
  wire :mux_pich_cnt_wrap_datain_0_in0
  wire :mux_pich_cnt_wrap_datain_0_in1
  wire :mux_pich_cnt_wrap_datain_0_sel0
  wire :mux_pich_cnt_wrap_datain_0_sel1
  wire :dffre_picl0_wrap_din
  wire :dffre_picl0_wrap_rst
  wire :dffre_picl0_wrap_en
  wire :dffre_picl0_wrap_q
  wire :dffre_picl0_wrap_si
  wire :dffre_pich0_wrap_din
  wire :dffre_pich0_wrap_rst
  wire :dffre_pich0_wrap_en
  wire :dffre_pich0_wrap_q
  wire :dffre_pich0_wrap_si
  wire :mux_picl_cnt_wrap_datain_1_dout
  wire :mux_picl_cnt_wrap_datain_1_in0
  wire :mux_picl_cnt_wrap_datain_1_in1
  wire :mux_picl_cnt_wrap_datain_1_sel0
  wire :mux_picl_cnt_wrap_datain_1_sel1
  wire :mux_pich_cnt_wrap_datain_1_dout
  wire :mux_pich_cnt_wrap_datain_1_in0
  wire :mux_pich_cnt_wrap_datain_1_in1
  wire :mux_pich_cnt_wrap_datain_1_sel0
  wire :mux_pich_cnt_wrap_datain_1_sel1
  wire :dffre_picl1_wrap_din
  wire :dffre_picl1_wrap_rst
  wire :dffre_picl1_wrap_en
  wire :dffre_picl1_wrap_q
  wire :dffre_picl1_wrap_si
  wire :dffre_pich1_wrap_din
  wire :dffre_pich1_wrap_rst
  wire :dffre_pich1_wrap_en
  wire :dffre_pich1_wrap_q
  wire :dffre_pich1_wrap_si
  wire :mux_picl_cnt_wrap_datain_2_dout
  wire :mux_picl_cnt_wrap_datain_2_in0
  wire :mux_picl_cnt_wrap_datain_2_in1
  wire :mux_picl_cnt_wrap_datain_2_sel0
  wire :mux_picl_cnt_wrap_datain_2_sel1
  wire :mux_pich_cnt_wrap_datain_2_dout
  wire :mux_pich_cnt_wrap_datain_2_in0
  wire :mux_pich_cnt_wrap_datain_2_in1
  wire :mux_pich_cnt_wrap_datain_2_sel0
  wire :mux_pich_cnt_wrap_datain_2_sel1
  wire :dffre_picl2_wrap_din
  wire :dffre_picl2_wrap_rst
  wire :dffre_picl2_wrap_en
  wire :dffre_picl2_wrap_q
  wire :dffre_picl2_wrap_si
  wire :dffre_pich2_wrap_din
  wire :dffre_pich2_wrap_rst
  wire :dffre_pich2_wrap_en
  wire :dffre_pich2_wrap_q
  wire :dffre_pich2_wrap_si
  wire :mux_picl_cnt_wrap_datain_3_dout
  wire :mux_picl_cnt_wrap_datain_3_in0
  wire :mux_picl_cnt_wrap_datain_3_in1
  wire :mux_picl_cnt_wrap_datain_3_sel0
  wire :mux_picl_cnt_wrap_datain_3_sel1
  wire :mux_pich_cnt_wrap_datain_3_dout
  wire :mux_pich_cnt_wrap_datain_3_in0
  wire :mux_pich_cnt_wrap_datain_3_in1
  wire :mux_pich_cnt_wrap_datain_3_sel0
  wire :mux_pich_cnt_wrap_datain_3_sel1
  wire :dffre_picl3_wrap_din
  wire :dffre_picl3_wrap_rst
  wire :dffre_picl3_wrap_en
  wire :dffre_picl3_wrap_q
  wire :dffre_picl3_wrap_si
  wire :dffre_pich3_wrap_din
  wire :dffre_pich3_wrap_rst
  wire :dffre_pich3_wrap_en
  wire :dffre_pich3_wrap_q
  wire :dffre_pich3_wrap_si
  wire :pib_priv_act_trap_m_0_0
  wire :pib_priv_act_trap_m_1_1
  wire :pib_priv_act_trap_m_2_2
  wire :pib_priv_act_trap_m_3_3
  wire :wsr_thread_inst_g_0_0
  wire :wsr_thread_inst_g_1_1
  wire :wsr_thread_inst_g_2_2
  wire :wsr_thread_inst_g_3_3
  wire :wsr_pcr_sel_0_0
  wire :wsr_pcr_sel_1_1
  wire :wsr_pcr_sel_2_2
  wire :wsr_pcr_sel_3_3
  wire :update_picl_ovf_0_0
  wire :update_picl_ovf_1_1
  wire :update_picl_ovf_2_2
  wire :update_picl_ovf_3_3
  wire :update_pich_ovf_0_0
  wire :update_pich_ovf_1_1
  wire :update_pich_ovf_2_2
  wire :update_pich_ovf_3_3
  wire :imiss_thread_g_0_0
  wire :imiss_thread_g_1_1
  wire :imiss_thread_g_2_2
  wire :imiss_thread_g_3_3
  wire :immu_miss_thread_g_0_0
  wire :immu_miss_thread_g_1_1
  wire :immu_miss_thread_g_2_2
  wire :immu_miss_thread_g_3_3
  wire :dmmu_miss_thread_g_0_0
  wire :dmmu_miss_thread_g_1_1
  wire :dmmu_miss_thread_g_2_2
  wire :dmmu_miss_thread_g_3_3
  wire :fpu_cmplt_thread_0_0
  wire :fpu_cmplt_thread_1_1
  wire :fpu_cmplt_thread_2_2
  wire :fpu_cmplt_thread_3_3
  wire :picl_event0_0_0
  wire :picl_event0_1_1
  wire :picl_event0_2_2
  wire :picl_event0_3_3
  wire :picl_event0_4_4
  wire :picl_event0_5_5
  wire :picl_event0_6_6
  wire :picl_event0_7_7
  wire :picl_event1_0_0
  wire :picl_event1_1_1
  wire :picl_event1_2_2
  wire :picl_event1_3_3
  wire :picl_event1_4_4
  wire :picl_event1_5_5
  wire :picl_event1_6_6
  wire :picl_event1_7_7
  wire :picl_event2_0_0
  wire :picl_event2_1_1
  wire :picl_event2_2_2
  wire :picl_event2_3_3
  wire :picl_event2_4_4
  wire :picl_event2_5_5
  wire :picl_event2_6_6
  wire :picl_event2_7_7
  wire :picl_event3_0_0
  wire :picl_event3_1_1
  wire :picl_event3_2_2
  wire :picl_event3_3_3
  wire :picl_event3_4_4
  wire :picl_event3_5_5
  wire :picl_event3_6_6
  wire :picl_event3_7_7
  wire :pic_cnt_en_0_0
  wire :pic_cnt_en_1_1
  wire :pic_cnt_en_2_2
  wire :pic_cnt_en_3_3
  wire :picl_mask0_0_0
  wire :picl_mask0_1_1
  wire :picl_mask0_2_2
  wire :picl_mask0_3_3
  wire :picl_mask0_4_4
  wire :picl_mask0_5_5
  wire :picl_mask0_6_6
  wire :picl_mask0_7_7
  wire :picl_mask1_0_0
  wire :picl_mask1_1_1
  wire :picl_mask1_2_2
  wire :picl_mask1_3_3
  wire :picl_mask1_4_4
  wire :picl_mask1_5_5
  wire :picl_mask1_6_6
  wire :picl_mask1_7_7
  wire :picl_mask2_0_0
  wire :picl_mask2_1_1
  wire :picl_mask2_2_2
  wire :picl_mask2_3_3
  wire :picl_mask2_4_4
  wire :picl_mask2_5_5
  wire :picl_mask2_6_6
  wire :picl_mask2_7_7
  wire :picl_mask3_0_0
  wire :picl_mask3_1_1
  wire :picl_mask3_2_2
  wire :picl_mask3_3_3
  wire :picl_mask3_4_4
  wire :picl_mask3_5_5
  wire :picl_mask3_6_6
  wire :picl_mask3_7_7
  wire :pic_update_ctl_0_0
  wire :pic_update_ctl_1_1
  wire :pic_update_ctl_2_2
  wire :pic_update_ctl_3_3
  wire :incr_evq_din_0_0
  wire :incr_evq_din_1_1
  wire :incr_evq_din_2_2
  wire :incr_evq_din_3_3
  wire :update_evq_sel_0_0
  wire :update_evq_sel_1_1
  wire :update_evq_sel_2_2
  wire :update_evq_sel_3_3
  wire :wsr_pic_sel_0_0
  wire :wsr_pic_sel_1_1
  wire :wsr_pic_sel_2_2
  wire :wsr_pic_sel_3_3
  wire :update_picl_sel_0_0
  wire :update_picl_sel_1_1
  wire :update_picl_sel_2_2
  wire :update_picl_sel_3_3
  wire :update_picl_wrap_en_0_0
  wire :update_picl_wrap_en_1_1
  wire :update_picl_wrap_en_2_2
  wire :update_picl_wrap_en_3_3
  wire :incr_pich_0_0
  wire :incr_pich_1_1
  wire :incr_pich_2_2
  wire :incr_pich_3_3
  wire :pich_mux_sel_0_0
  wire :pich_mux_sel_1_1
  wire :pich_mux_sel_2_2
  wire :pich_mux_sel_3_3
  wire :pich_wrap_flg_0_0
  wire :pich_wrap_flg_1_1
  wire :pich_wrap_flg_2_2
  wire :pich_wrap_flg_3_3
  wire :pich_fourbelow_din_0_0
  wire :pich_fourbelow_din_1_1
  wire :pich_fourbelow_din_2_2
  wire :pich_fourbelow_din_3_3
  wire :pich_onebelow_flg_0_0
  wire :pich_onebelow_flg_1_1
  wire :pich_onebelow_flg_2_2
  wire :pich_onebelow_flg_3_3
  wire :pich_twobelow_flg_0_0
  wire :pich_twobelow_flg_1_1
  wire :pich_twobelow_flg_2_2
  wire :pich_twobelow_flg_3_3
  wire :pic_twobelow_e_0_0
  wire :pic_twobelow_e_1_1
  wire :pic_twobelow_e_2_2
  wire :pic_twobelow_e_3_3
  wire :pic_onebelow_e_0_0
  wire :pic_onebelow_e_1_1
  wire :pic_onebelow_e_2_2
  wire :pic_onebelow_e_3_3
  wire :pic_wrap_e_0_0
  wire :pic_wrap_e_1_1
  wire :pic_wrap_e_2_2
  wire :pic_wrap_e_3_3
  wire :tlu_pcr_ut_0_0
  wire :tlu_pcr_ut_1_1
  wire :tlu_pcr_ut_2_2
  wire :tlu_pcr_ut_3_3
  wire :tlu_pcr_st_0_0
  wire :tlu_pcr_st_1_1
  wire :tlu_pcr_st_2_2
  wire :tlu_pcr_st_3_3
  wire :update_pich_sel_0_0
  wire :update_pich_sel_1_1
  wire :update_pich_sel_2_2
  wire :update_pich_sel_3_3
  wire :update_pich_wrap_en_0_0
  wire :update_pich_wrap_en_1_1
  wire :update_pich_wrap_en_2_2
  wire :update_pich_wrap_en_3_3
  wire :thread_rsel_d_0_0
  wire :thread_rsel_d_1_1
  wire :thread_rsel_d_2_2
  wire :rsr_data_sel_e_1_1
  wire :pib_picl_wrap_0_0
  wire :pib_picl_wrap_1_1
  wire :pib_picl_wrap_2_2
  wire :pib_picl_wrap_3_3

  instance :dffrl_local_rst_l, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_local_rst_l, :din]
  port :clk => [:dffrl_local_rst_l, :clk]
  port :arst_l => [:dffrl_local_rst_l, :rst_l]
  port [:dffrl_local_rst_l, :q] => :local_rst_l
  port :se => [:dffrl_local_rst_l, :se]
  port :dffrl_local_rst_l_si => [:dffrl_local_rst_l, :si]

  instance :dff_tlu_wsr_data_w, DffS79, SIZE: 64
  port :exu_tlu_wsr_data_m => [:dff_tlu_wsr_data_w, :din]
  port :clk => [:dff_tlu_wsr_data_w, :clk]
  port [:dff_tlu_wsr_data_w, :q] => :dff_tlu_wsr_data_w_q
  port :se => [:dff_tlu_wsr_data_w, :se]
  port :dff_tlu_wsr_data_w_si => [:dff_tlu_wsr_data_w, :si]

  instance :dff_pib_sraddr_e, DffS120, SIZE: 7
  port :ifu_tlu_sraddr_d => [:dff_pib_sraddr_e, :din]
  port :clk => [:dff_pib_sraddr_e, :clk]
  port [:dff_pib_sraddr_e, :q] => :dff_pib_sraddr_e_q
  port :se => [:dff_pib_sraddr_e, :se]
  port :dff_pib_sraddr_e_si => [:dff_pib_sraddr_e, :si]

  instance :dffr_tlu_rsr_inst_e, DffrS246, SIZE: 1
  port :ifu_tlu_rsr_inst_d => [:dffr_tlu_rsr_inst_e, :din]
  port :clk => [:dffr_tlu_rsr_inst_e, :clk]
  port :local_rst => [:dffr_tlu_rsr_inst_e, :rst]
  port [:dffr_tlu_rsr_inst_e, :q] => :tlu_rsr_inst_e
  port :se => [:dffr_tlu_rsr_inst_e, :se]
  port :dffr_tlu_rsr_inst_e_si => [:dffr_tlu_rsr_inst_e, :si]

  instance :dff_pcr_rw_e_m, DffS0, SIZE: 1
  port :pcr_rw_e => [:dff_pcr_rw_e_m, :din]
  port :clk => [:dff_pcr_rw_e_m, :clk]
  port [:dff_pcr_rw_e_m, :q] => :pcr_rw_m
  port :se => [:dff_pcr_rw_e_m, :se]
  port :dff_pcr_rw_e_m_si => [:dff_pcr_rw_e_m, :si]

  instance :dff_pic_priv_rw_e_m, DffS0, SIZE: 1
  port :pic_priv_rw_e => [:dff_pic_priv_rw_e_m, :din]
  port :clk => [:dff_pic_priv_rw_e_m, :clk]
  port [:dff_pic_priv_rw_e_m, :q] => :pic_priv_rw_m
  port :se => [:dff_pic_priv_rw_e_m, :se]
  port :dff_pic_priv_rw_e_m_si => [:dff_pic_priv_rw_e_m, :si]

  instance :dff_pic_npriv_rw_e_m, DffS0, SIZE: 1
  port :pic_npriv_rw_e => [:dff_pic_npriv_rw_e_m, :din]
  port :clk => [:dff_pic_npriv_rw_e_m, :clk]
  port [:dff_pic_npriv_rw_e_m, :q] => :pic_npriv_rw_m
  port :se => [:dff_pic_npriv_rw_e_m, :se]
  port :dff_pic_npriv_rw_e_m_si => [:dff_pic_npriv_rw_e_m, :si]

  instance :dff_imiss_e_m, DffS0, SIZE: 1
  port :ifu_tlu_imiss_e => [:dff_imiss_e_m, :din]
  port :clk => [:dff_imiss_e_m, :clk]
  port [:dff_imiss_e_m, :q] => :imiss_m
  port :se => [:dff_imiss_e_m, :se]
  port :dff_imiss_e_m_si => [:dff_imiss_e_m, :si]

  instance :dff_pcr_rw_m_g, DffS0, SIZE: 1
  port :pcr_rw_m => [:dff_pcr_rw_m_g, :din]
  port :clk => [:dff_pcr_rw_m_g, :clk]
  port [:dff_pcr_rw_m_g, :q] => :pcr_rw_g
  port :se => [:dff_pcr_rw_m_g, :se]
  port :dff_pcr_rw_m_g_si => [:dff_pcr_rw_m_g, :si]

  instance :dff_pic_priv_rw_m_g, DffS0, SIZE: 1
  port :pic_priv_rw_m => [:dff_pic_priv_rw_m_g, :din]
  port :clk => [:dff_pic_priv_rw_m_g, :clk]
  port [:dff_pic_priv_rw_m_g, :q] => :pic_priv_rw_g
  port :se => [:dff_pic_priv_rw_m_g, :se]
  port :dff_pic_priv_rw_m_g_si => [:dff_pic_priv_rw_m_g, :si]

  instance :dff_pic_npriv_rw_m_g, DffS0, SIZE: 1
  port :pic_npriv_rw_m => [:dff_pic_npriv_rw_m_g, :din]
  port :clk => [:dff_pic_npriv_rw_m_g, :clk]
  port [:dff_pic_npriv_rw_m_g, :q] => :pic_npriv_rw_g
  port :se => [:dff_pic_npriv_rw_m_g, :se]
  port :dff_pic_npriv_rw_m_g_si => [:dff_pic_npriv_rw_m_g, :si]

  instance :dff_imiss_m_g, DffS0, SIZE: 1
  port :imiss_m => [:dff_imiss_m_g, :din]
  port :clk => [:dff_imiss_m_g, :clk]
  port [:dff_imiss_m_g, :q] => :imiss_g
  port :se => [:dff_imiss_m_g, :se]
  port :dff_imiss_m_g_si => [:dff_imiss_m_g, :si]

  instance :dff_immu_miss_m_g, DffS0, SIZE: 1
  port :ifu_tlu_immu_miss_m => [:dff_immu_miss_m_g, :din]
  port :clk => [:dff_immu_miss_m_g, :clk]
  port [:dff_immu_miss_m_g, :q] => :immu_miss_g
  port :se => [:dff_immu_miss_m_g, :se]
  port :dff_immu_miss_m_g_si => [:dff_immu_miss_m_g, :si]

  instance :dffre_pcr0, DffreS295, SIZE: 6
  port :dffre_pcr0_din => [:dffre_pcr0, :din]
  port :local_rst => [:dffre_pcr0, :rst]
  port :dffre_pcr0_en => [:dffre_pcr0, :en]
  port :clk => [:dffre_pcr0, :clk]
  port [:dffre_pcr0, :q] => :dffre_pcr0_q
  port :se => [:dffre_pcr0, :se]
  port :dffre_pcr0_si => [:dffre_pcr0, :si]

  instance :mux_pcr0_picl_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr0_picl_ovf, :dout] => :mux_pcr0_picl_ovf_dout
  port :mux_pcr0_picl_ovf_in0 => [:mux_pcr0_picl_ovf, :in0]
  port :mux_pcr0_picl_ovf_in1 => [:mux_pcr0_picl_ovf, :in1]
  port :mux_pcr0_picl_ovf_sel0 => [:mux_pcr0_picl_ovf, :sel0]
  port :mux_pcr0_picl_ovf_sel1 => [:mux_pcr0_picl_ovf, :sel1]

  instance :dffre_pcr0_picl_ovf, DffreS107, SIZE: 1
  port :dffre_pcr0_picl_ovf_din => [:dffre_pcr0_picl_ovf, :din]
  port :local_rst => [:dffre_pcr0_picl_ovf, :rst]
  port :dffre_pcr0_picl_ovf_en => [:dffre_pcr0_picl_ovf, :en]
  port :clk => [:dffre_pcr0_picl_ovf, :clk]
  port [:dffre_pcr0_picl_ovf, :q] => :dffre_pcr0_picl_ovf_q
  port :se => [:dffre_pcr0_picl_ovf, :se]
  port :dffre_pcr0_picl_ovf_si => [:dffre_pcr0_picl_ovf, :si]

  instance :mux_pcr0_pich_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr0_pich_ovf, :dout] => :mux_pcr0_pich_ovf_dout
  port :mux_pcr0_pich_ovf_in0 => [:mux_pcr0_pich_ovf, :in0]
  port :mux_pcr0_pich_ovf_in1 => [:mux_pcr0_pich_ovf, :in1]
  port :mux_pcr0_pich_ovf_sel0 => [:mux_pcr0_pich_ovf, :sel0]
  port :mux_pcr0_pich_ovf_sel1 => [:mux_pcr0_pich_ovf, :sel1]

  instance :dffre_pcr0_pich_ovf, DffreS107, SIZE: 1
  port :dffre_pcr0_pich_ovf_din => [:dffre_pcr0_pich_ovf, :din]
  port :local_rst => [:dffre_pcr0_pich_ovf, :rst]
  port :dffre_pcr0_pich_ovf_en => [:dffre_pcr0_pich_ovf, :en]
  port :clk => [:dffre_pcr0_pich_ovf, :clk]
  port [:dffre_pcr0_pich_ovf, :q] => :dffre_pcr0_pich_ovf_q
  port :se => [:dffre_pcr0_pich_ovf, :se]
  port :dffre_pcr0_pich_ovf_si => [:dffre_pcr0_pich_ovf, :si]

  instance :dffre_pcr1, DffreS295, SIZE: 6
  port :dffre_pcr1_din => [:dffre_pcr1, :din]
  port :local_rst => [:dffre_pcr1, :rst]
  port :dffre_pcr1_en => [:dffre_pcr1, :en]
  port :clk => [:dffre_pcr1, :clk]
  port [:dffre_pcr1, :q] => :dffre_pcr1_q
  port :se => [:dffre_pcr1, :se]
  port :dffre_pcr1_si => [:dffre_pcr1, :si]

  instance :mux_pcr1_picl_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr1_picl_ovf, :dout] => :mux_pcr1_picl_ovf_dout
  port :mux_pcr1_picl_ovf_in0 => [:mux_pcr1_picl_ovf, :in0]
  port :mux_pcr1_picl_ovf_in1 => [:mux_pcr1_picl_ovf, :in1]
  port :mux_pcr1_picl_ovf_sel0 => [:mux_pcr1_picl_ovf, :sel0]
  port :mux_pcr1_picl_ovf_sel1 => [:mux_pcr1_picl_ovf, :sel1]

  instance :dffre_pcr1_picl_ovf, DffreS107, SIZE: 1
  port :dffre_pcr1_picl_ovf_din => [:dffre_pcr1_picl_ovf, :din]
  port :local_rst => [:dffre_pcr1_picl_ovf, :rst]
  port :dffre_pcr1_picl_ovf_en => [:dffre_pcr1_picl_ovf, :en]
  port :clk => [:dffre_pcr1_picl_ovf, :clk]
  port [:dffre_pcr1_picl_ovf, :q] => :dffre_pcr1_picl_ovf_q
  port :se => [:dffre_pcr1_picl_ovf, :se]
  port :dffre_pcr1_picl_ovf_si => [:dffre_pcr1_picl_ovf, :si]

  instance :mux_pcr1_pich_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr1_pich_ovf, :dout] => :mux_pcr1_pich_ovf_dout
  port :mux_pcr1_pich_ovf_in0 => [:mux_pcr1_pich_ovf, :in0]
  port :mux_pcr1_pich_ovf_in1 => [:mux_pcr1_pich_ovf, :in1]
  port :mux_pcr1_pich_ovf_sel0 => [:mux_pcr1_pich_ovf, :sel0]
  port :mux_pcr1_pich_ovf_sel1 => [:mux_pcr1_pich_ovf, :sel1]

  instance :dffre_pcr1_pich_ovf, DffreS107, SIZE: 1
  port :dffre_pcr1_pich_ovf_din => [:dffre_pcr1_pich_ovf, :din]
  port :local_rst => [:dffre_pcr1_pich_ovf, :rst]
  port :dffre_pcr1_pich_ovf_en => [:dffre_pcr1_pich_ovf, :en]
  port :clk => [:dffre_pcr1_pich_ovf, :clk]
  port [:dffre_pcr1_pich_ovf, :q] => :dffre_pcr1_pich_ovf_q
  port :se => [:dffre_pcr1_pich_ovf, :se]
  port :dffre_pcr1_pich_ovf_si => [:dffre_pcr1_pich_ovf, :si]

  instance :dffre_pcr2, DffreS295, SIZE: 6
  port :dffre_pcr2_din => [:dffre_pcr2, :din]
  port :local_rst => [:dffre_pcr2, :rst]
  port :dffre_pcr2_en => [:dffre_pcr2, :en]
  port :clk => [:dffre_pcr2, :clk]
  port [:dffre_pcr2, :q] => :dffre_pcr2_q
  port :se => [:dffre_pcr2, :se]
  port :dffre_pcr2_si => [:dffre_pcr2, :si]

  instance :mux_pcr2_picl_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr2_picl_ovf, :dout] => :mux_pcr2_picl_ovf_dout
  port :mux_pcr2_picl_ovf_in0 => [:mux_pcr2_picl_ovf, :in0]
  port :mux_pcr2_picl_ovf_in1 => [:mux_pcr2_picl_ovf, :in1]
  port :mux_pcr2_picl_ovf_sel0 => [:mux_pcr2_picl_ovf, :sel0]
  port :mux_pcr2_picl_ovf_sel1 => [:mux_pcr2_picl_ovf, :sel1]

  instance :dffre_pcr2_picl_ovf, DffreS107, SIZE: 1
  port :dffre_pcr2_picl_ovf_din => [:dffre_pcr2_picl_ovf, :din]
  port :local_rst => [:dffre_pcr2_picl_ovf, :rst]
  port :dffre_pcr2_picl_ovf_en => [:dffre_pcr2_picl_ovf, :en]
  port :clk => [:dffre_pcr2_picl_ovf, :clk]
  port [:dffre_pcr2_picl_ovf, :q] => :dffre_pcr2_picl_ovf_q
  port :se => [:dffre_pcr2_picl_ovf, :se]
  port :dffre_pcr2_picl_ovf_si => [:dffre_pcr2_picl_ovf, :si]

  instance :mux_pcr2_pich_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr2_pich_ovf, :dout] => :mux_pcr2_pich_ovf_dout
  port :mux_pcr2_pich_ovf_in0 => [:mux_pcr2_pich_ovf, :in0]
  port :mux_pcr2_pich_ovf_in1 => [:mux_pcr2_pich_ovf, :in1]
  port :mux_pcr2_pich_ovf_sel0 => [:mux_pcr2_pich_ovf, :sel0]
  port :mux_pcr2_pich_ovf_sel1 => [:mux_pcr2_pich_ovf, :sel1]

  instance :dffre_pcr2_pich_ovf, DffreS107, SIZE: 1
  port :dffre_pcr2_pich_ovf_din => [:dffre_pcr2_pich_ovf, :din]
  port :local_rst => [:dffre_pcr2_pich_ovf, :rst]
  port :dffre_pcr2_pich_ovf_en => [:dffre_pcr2_pich_ovf, :en]
  port :clk => [:dffre_pcr2_pich_ovf, :clk]
  port [:dffre_pcr2_pich_ovf, :q] => :dffre_pcr2_pich_ovf_q
  port :se => [:dffre_pcr2_pich_ovf, :se]
  port :dffre_pcr2_pich_ovf_si => [:dffre_pcr2_pich_ovf, :si]

  instance :dffre_pcr3, DffreS295, SIZE: 6
  port :dffre_pcr3_din => [:dffre_pcr3, :din]
  port :local_rst => [:dffre_pcr3, :rst]
  port :dffre_pcr3_en => [:dffre_pcr3, :en]
  port :clk => [:dffre_pcr3, :clk]
  port [:dffre_pcr3, :q] => :dffre_pcr3_q
  port :se => [:dffre_pcr3, :se]
  port :dffre_pcr3_si => [:dffre_pcr3, :si]

  instance :mux_pcr3_picl_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr3_picl_ovf, :dout] => :mux_pcr3_picl_ovf_dout
  port :mux_pcr3_picl_ovf_in0 => [:mux_pcr3_picl_ovf, :in0]
  port :mux_pcr3_picl_ovf_in1 => [:mux_pcr3_picl_ovf, :in1]
  port :mux_pcr3_picl_ovf_sel0 => [:mux_pcr3_picl_ovf, :sel0]
  port :mux_pcr3_picl_ovf_sel1 => [:mux_pcr3_picl_ovf, :sel1]

  instance :dffre_pcr3_picl_ovf, DffreS107, SIZE: 1
  port :dffre_pcr3_picl_ovf_din => [:dffre_pcr3_picl_ovf, :din]
  port :local_rst => [:dffre_pcr3_picl_ovf, :rst]
  port :dffre_pcr3_picl_ovf_en => [:dffre_pcr3_picl_ovf, :en]
  port :clk => [:dffre_pcr3_picl_ovf, :clk]
  port [:dffre_pcr3_picl_ovf, :q] => :dffre_pcr3_picl_ovf_q
  port :se => [:dffre_pcr3_picl_ovf, :se]
  port :dffre_pcr3_picl_ovf_si => [:dffre_pcr3_picl_ovf, :si]

  instance :mux_pcr3_pich_ovf, Mux2ds77, SIZE: 1
  port [:mux_pcr3_pich_ovf, :dout] => :mux_pcr3_pich_ovf_dout
  port :mux_pcr3_pich_ovf_in0 => [:mux_pcr3_pich_ovf, :in0]
  port :mux_pcr3_pich_ovf_in1 => [:mux_pcr3_pich_ovf, :in1]
  port :mux_pcr3_pich_ovf_sel0 => [:mux_pcr3_pich_ovf, :sel0]
  port :mux_pcr3_pich_ovf_sel1 => [:mux_pcr3_pich_ovf, :sel1]

  instance :dffre_pcr3_pich_ovf, DffreS107, SIZE: 1
  port :dffre_pcr3_pich_ovf_din => [:dffre_pcr3_pich_ovf, :din]
  port :local_rst => [:dffre_pcr3_pich_ovf, :rst]
  port :dffre_pcr3_pich_ovf_en => [:dffre_pcr3_pich_ovf, :en]
  port :clk => [:dffre_pcr3_pich_ovf, :clk]
  port [:dffre_pcr3_pich_ovf, :q] => :dffre_pcr3_pich_ovf_q
  port :se => [:dffre_pcr3_pich_ovf, :se]
  port :dffre_pcr3_pich_ovf_si => [:dffre_pcr3_pich_ovf, :si]

  instance :dff_pic_cnt_en_w2, DffS73, SIZE: 4
  port :pic_cnt_en => [:dff_pic_cnt_en_w2, :din]
  port :clk => [:dff_pic_cnt_en_w2, :clk]
  port [:dff_pic_cnt_en_w2, :q] => :dff_pic_cnt_en_w2_q
  port :se => [:dff_pic_cnt_en_w2, :se]
  port :dff_pic_cnt_en_w2_si => [:dff_pic_cnt_en_w2, :si]

  instance :dffr_pic_update_sel_ctr, DffrS353, SIZE: 2
  port :pic_update_sel_incr => [:dffr_pic_update_sel_ctr, :din]
  port :clk => [:dffr_pic_update_sel_ctr, :clk]
  port :local_rst => [:dffr_pic_update_sel_ctr, :rst]
  port [:dffr_pic_update_sel_ctr, :q] => :dffr_pic_update_sel_ctr_q
  port :se => [:dffr_pic_update_sel_ctr, :se]
  port :dffr_pic_update_sel_ctr_si => [:dffr_pic_update_sel_ctr, :si]

  instance :dff_incr_evq, DffS73, SIZE: 4
  port :incr_evq_din => [:dff_incr_evq, :din]
  port :clk => [:dff_incr_evq, :clk]
  port [:dff_incr_evq, :q] => :dff_incr_evq_q
  port :se => [:dff_incr_evq, :se]
  port :dff_incr_evq_si => [:dff_incr_evq, :si]

  instance :picl_evq0_adder, TluAddern32
  port :picl_evq0 => [:picl_evq0_adder, :din]
  port :picl_evq0_adder_incr => [:picl_evq0_adder, :incr]
  port [:picl_evq0_adder, :sum] => :picl_evq0_adder_sum

  instance :mux_update_evq0_data, Mux2ds91, SIZE: 3
  port [:mux_update_evq0_data, :dout] => :mux_update_evq0_data_dout
  port :mux_update_evq0_data_in0 => [:mux_update_evq0_data, :in0]
  port :picl_evq0_sum => [:mux_update_evq0_data, :in1]
  port :mux_update_evq0_data_sel0 => [:mux_update_evq0_data, :sel0]
  port :mux_update_evq0_data_sel1 => [:mux_update_evq0_data, :sel1]

  instance :dff_picl_evq0, DffeS114, SIZE: 3
  port :update_evq0_data => [:dff_picl_evq0, :din]
  port :dff_picl_evq0_en => [:dff_picl_evq0, :en]
  port :clk => [:dff_picl_evq0, :clk]
  port [:dff_picl_evq0, :q] => :dff_picl_evq0_q
  port :se => [:dff_picl_evq0, :se]
  port :dff_picl_evq0_si => [:dff_picl_evq0, :si]

  instance :picl_evq1_adder, TluAddern32
  port :picl_evq1 => [:picl_evq1_adder, :din]
  port :picl_evq1_adder_incr => [:picl_evq1_adder, :incr]
  port [:picl_evq1_adder, :sum] => :picl_evq1_adder_sum

  instance :mux_update_evq1_data, Mux2ds91, SIZE: 3
  port [:mux_update_evq1_data, :dout] => :mux_update_evq1_data_dout
  port :mux_update_evq1_data_in0 => [:mux_update_evq1_data, :in0]
  port :picl_evq1_sum => [:mux_update_evq1_data, :in1]
  port :mux_update_evq1_data_sel0 => [:mux_update_evq1_data, :sel0]
  port :mux_update_evq1_data_sel1 => [:mux_update_evq1_data, :sel1]

  instance :dff_picl_evq1, DffeS114, SIZE: 3
  port :update_evq1_data => [:dff_picl_evq1, :din]
  port :dff_picl_evq1_en => [:dff_picl_evq1, :en]
  port :clk => [:dff_picl_evq1, :clk]
  port [:dff_picl_evq1, :q] => :dff_picl_evq1_q
  port :se => [:dff_picl_evq1, :se]
  port :dff_picl_evq1_si => [:dff_picl_evq1, :si]

  instance :picl_evq2_adder, TluAddern32
  port :picl_evq2 => [:picl_evq2_adder, :din]
  port :picl_evq2_adder_incr => [:picl_evq2_adder, :incr]
  port [:picl_evq2_adder, :sum] => :picl_evq2_adder_sum

  instance :mux_update_evq2_data, Mux2ds91, SIZE: 3
  port [:mux_update_evq2_data, :dout] => :mux_update_evq2_data_dout
  port :mux_update_evq2_data_in0 => [:mux_update_evq2_data, :in0]
  port :picl_evq2_sum => [:mux_update_evq2_data, :in1]
  port :mux_update_evq2_data_sel0 => [:mux_update_evq2_data, :sel0]
  port :mux_update_evq2_data_sel1 => [:mux_update_evq2_data, :sel1]

  instance :dff_picl_evq2, DffeS114, SIZE: 3
  port :update_evq2_data => [:dff_picl_evq2, :din]
  port :dff_picl_evq2_en => [:dff_picl_evq2, :en]
  port :clk => [:dff_picl_evq2, :clk]
  port [:dff_picl_evq2, :q] => :dff_picl_evq2_q
  port :se => [:dff_picl_evq2, :se]
  port :dff_picl_evq2_si => [:dff_picl_evq2, :si]

  instance :picl_evq3_adder, TluAddern32
  port :picl_evq3 => [:picl_evq3_adder, :din]
  port :picl_evq3_adder_incr => [:picl_evq3_adder, :incr]
  port [:picl_evq3_adder, :sum] => :picl_evq3_adder_sum

  instance :mux_update_evq3_data, Mux2ds91, SIZE: 3
  port [:mux_update_evq3_data, :dout] => :mux_update_evq3_data_dout
  port :mux_update_evq3_data_in0 => [:mux_update_evq3_data, :in0]
  port :picl_evq3_sum => [:mux_update_evq3_data, :in1]
  port :mux_update_evq3_data_sel0 => [:mux_update_evq3_data, :sel0]
  port :mux_update_evq3_data_sel1 => [:mux_update_evq3_data, :sel1]

  instance :dff_picl_evq3, DffeS114, SIZE: 3
  port :update_evq3_data => [:dff_picl_evq3, :din]
  port :dff_picl_evq3_en => [:dff_picl_evq3, :en]
  port :clk => [:dff_picl_evq3, :clk]
  port [:dff_picl_evq3, :q] => :dff_picl_evq3_q
  port :se => [:dff_picl_evq3, :se]
  port :dff_picl_evq3_si => [:dff_picl_evq3, :si]

  instance :mux_picl_cnt_din, Mux4ds359, SIZE: 33
  port [:mux_picl_cnt_din, :dout] => :mux_picl_cnt_din_dout
  port :picl_cnt0 => [:mux_picl_cnt_din, :in0]
  port :picl_cnt1 => [:mux_picl_cnt_din, :in1]
  port :picl_cnt2 => [:mux_picl_cnt_din, :in2]
  port :picl_cnt3 => [:mux_picl_cnt_din, :in3]
  port :mux_picl_cnt_din_sel0 => [:mux_picl_cnt_din, :sel0]
  port :mux_picl_cnt_din_sel1 => [:mux_picl_cnt_din, :sel1]
  port :mux_picl_cnt_din_sel2 => [:mux_picl_cnt_din, :sel2]
  port :mux_picl_cnt_din_sel3 => [:mux_picl_cnt_din, :sel3]

  instance :mux_picl_evq0_din, Mux2ds91, SIZE: 3
  port [:mux_picl_evq0_din, :dout] => :mux_picl_evq0_din_dout
  port :picl_evq0_sum => [:mux_picl_evq0_din, :in0]
  port :picl_evq0 => [:mux_picl_evq0_din, :in1]
  port :mux_picl_evq0_din_sel0 => [:mux_picl_evq0_din, :sel0]
  port :mux_picl_evq0_din_sel1 => [:mux_picl_evq0_din, :sel1]

  instance :mux_picl_evq1_din, Mux2ds91, SIZE: 3
  port [:mux_picl_evq1_din, :dout] => :mux_picl_evq1_din_dout
  port :picl_evq1_sum => [:mux_picl_evq1_din, :in0]
  port :picl_evq1 => [:mux_picl_evq1_din, :in1]
  port :mux_picl_evq1_din_sel0 => [:mux_picl_evq1_din, :sel0]
  port :mux_picl_evq1_din_sel1 => [:mux_picl_evq1_din, :sel1]

  instance :mux_picl_evq2_din, Mux2ds91, SIZE: 3
  port [:mux_picl_evq2_din, :dout] => :mux_picl_evq2_din_dout
  port :picl_evq2_sum => [:mux_picl_evq2_din, :in0]
  port :picl_evq2 => [:mux_picl_evq2_din, :in1]
  port :mux_picl_evq2_din_sel0 => [:mux_picl_evq2_din, :sel0]
  port :mux_picl_evq2_din_sel1 => [:mux_picl_evq2_din, :sel1]

  instance :mux_picl_evq3_din, Mux2ds91, SIZE: 3
  port [:mux_picl_evq3_din, :dout] => :mux_picl_evq3_din_dout
  port :picl_evq3_sum => [:mux_picl_evq3_din, :in0]
  port :picl_evq3 => [:mux_picl_evq3_din, :in1]
  port :mux_picl_evq3_din_sel0 => [:mux_picl_evq3_din, :sel0]
  port :mux_picl_evq3_din_sel1 => [:mux_picl_evq3_din, :sel1]

  instance :mux_picl_evq_din, Mux4ds115, SIZE: 3
  port [:mux_picl_evq_din, :dout] => :mux_picl_evq_din_dout
  port :picl_evq0_din => [:mux_picl_evq_din, :in0]
  port :picl_evq1_din => [:mux_picl_evq_din, :in1]
  port :picl_evq2_din => [:mux_picl_evq_din, :in2]
  port :picl_evq3_din => [:mux_picl_evq_din, :in3]
  port :mux_picl_evq_din_sel0 => [:mux_picl_evq_din, :sel0]
  port :mux_picl_evq_din_sel1 => [:mux_picl_evq_din, :sel1]
  port :mux_picl_evq_din_sel2 => [:mux_picl_evq_din, :sel2]
  port :mux_picl_evq_din_sel3 => [:mux_picl_evq_din, :sel3]

  instance :picl_adder, TluAddern32383
  port :picl_cnt_din => [:picl_adder, :din]
  port :picl_evq_din => [:picl_adder, :incr]
  port [:picl_adder, :sum] => :picl_adder_sum

  instance :mux_update_picl0_data, Mux3ds384, SIZE: 33
  port [:mux_update_picl0_data, :dout] => :mux_update_picl0_data_dout
  port :mux_update_picl0_data_in0 => [:mux_update_picl0_data, :in0]
  port :picl_wsr_data => [:mux_update_picl0_data, :in1]
  port :picl_cnt_sum => [:mux_update_picl0_data, :in2]
  port :local_rst => [:mux_update_picl0_data, :sel0]
  port :mux_update_picl0_data_sel1 => [:mux_update_picl0_data, :sel1]
  port :mux_update_picl0_data_sel2 => [:mux_update_picl0_data, :sel2]

  instance :dff_picl_cnt0, DffeS385, SIZE: 33
  port :update_picl0_data => [:dff_picl_cnt0, :din]
  port :dff_picl_cnt0_en => [:dff_picl_cnt0, :en]
  port :clk => [:dff_picl_cnt0, :clk]
  port [:dff_picl_cnt0, :q] => :dff_picl_cnt0_q
  port :se => [:dff_picl_cnt0, :se]
  port :dff_picl_cnt0_si => [:dff_picl_cnt0, :si]

  instance :mux_update_picl1_data, Mux3ds384, SIZE: 33
  port [:mux_update_picl1_data, :dout] => :mux_update_picl1_data_dout
  port :mux_update_picl1_data_in0 => [:mux_update_picl1_data, :in0]
  port :picl_wsr_data => [:mux_update_picl1_data, :in1]
  port :picl_cnt_sum => [:mux_update_picl1_data, :in2]
  port :local_rst => [:mux_update_picl1_data, :sel0]
  port :mux_update_picl1_data_sel1 => [:mux_update_picl1_data, :sel1]
  port :mux_update_picl1_data_sel2 => [:mux_update_picl1_data, :sel2]

  instance :dff_picl_cnt1, DffeS385, SIZE: 33
  port :update_picl1_data => [:dff_picl_cnt1, :din]
  port :dff_picl_cnt1_en => [:dff_picl_cnt1, :en]
  port :clk => [:dff_picl_cnt1, :clk]
  port [:dff_picl_cnt1, :q] => :dff_picl_cnt1_q
  port :se => [:dff_picl_cnt1, :se]
  port :dff_picl_cnt1_si => [:dff_picl_cnt1, :si]

  instance :mux_update_picl2_data, Mux3ds384, SIZE: 33
  port [:mux_update_picl2_data, :dout] => :mux_update_picl2_data_dout
  port :mux_update_picl2_data_in0 => [:mux_update_picl2_data, :in0]
  port :picl_wsr_data => [:mux_update_picl2_data, :in1]
  port :picl_cnt_sum => [:mux_update_picl2_data, :in2]
  port :local_rst => [:mux_update_picl2_data, :sel0]
  port :mux_update_picl2_data_sel1 => [:mux_update_picl2_data, :sel1]
  port :mux_update_picl2_data_sel2 => [:mux_update_picl2_data, :sel2]

  instance :dff_picl_cnt2, DffeS385, SIZE: 33
  port :update_picl2_data => [:dff_picl_cnt2, :din]
  port :dff_picl_cnt2_en => [:dff_picl_cnt2, :en]
  port :clk => [:dff_picl_cnt2, :clk]
  port [:dff_picl_cnt2, :q] => :dff_picl_cnt2_q
  port :se => [:dff_picl_cnt2, :se]
  port :dff_picl_cnt2_si => [:dff_picl_cnt2, :si]

  instance :mux_update_picl3_data, Mux3ds384, SIZE: 33
  port [:mux_update_picl3_data, :dout] => :mux_update_picl3_data_dout
  port :mux_update_picl3_data_in0 => [:mux_update_picl3_data, :in0]
  port :picl_wsr_data => [:mux_update_picl3_data, :in1]
  port :picl_cnt_sum => [:mux_update_picl3_data, :in2]
  port :local_rst => [:mux_update_picl3_data, :sel0]
  port :mux_update_picl3_data_sel1 => [:mux_update_picl3_data, :sel1]
  port :mux_update_picl3_data_sel2 => [:mux_update_picl3_data, :sel2]

  instance :dff_picl_cnt3, DffeS385, SIZE: 33
  port :update_picl3_data => [:dff_picl_cnt3, :din]
  port :dff_picl_cnt3_en => [:dff_picl_cnt3, :en]
  port :clk => [:dff_picl_cnt3, :clk]
  port [:dff_picl_cnt3, :q] => :dff_picl_cnt3_q
  port :se => [:dff_picl_cnt3, :se]
  port :dff_picl_cnt3_si => [:dff_picl_cnt3, :si]

  instance :dffr_inst_vld_w2, DffrS247, SIZE: 4
  port :tlu_thread_inst_vld_g => [:dffr_inst_vld_w2, :din]
  port :clk => [:dffr_inst_vld_w2, :clk]
  port :local_rst => [:dffr_inst_vld_w2, :rst]
  port [:dffr_inst_vld_w2, :q] => :dffr_inst_vld_w2_q
  port :se => [:dffr_inst_vld_w2, :se]
  port :dffr_inst_vld_w2_si => [:dffr_inst_vld_w2, :si]

  instance :dffr_tcc_inst_w2, DffrS246, SIZE: 1
  port :tlu_tcc_inst_w => [:dffr_tcc_inst_w2, :din]
  port :clk => [:dffr_tcc_inst_w2, :clk]
  port :local_rst => [:dffr_tcc_inst_w2, :rst]
  port [:dffr_tcc_inst_w2, :q] => :tcc_inst_w2
  port :se => [:dffr_tcc_inst_w2, :se]
  port :dffr_tcc_inst_w2_si => [:dffr_tcc_inst_w2, :si]

  instance :dff_pich_fourbelow_flg, DffS73, SIZE: 4
  port :pich_fourbelow_din => [:dff_pich_fourbelow_flg, :din]
  port :clk => [:dff_pich_fourbelow_flg, :clk]
  port [:dff_pich_fourbelow_flg, :q] => :dff_pich_fourbelow_flg_q
  port :se => [:dff_pich_fourbelow_flg, :se]
  port :dff_pich_fourbelow_flg_si => [:dff_pich_fourbelow_flg, :si]

  instance :pich_adder, TluAddern32386
  port :pich_cnt_din => [:pich_adder, :din]
  port :pich_adder_incr => [:pich_adder, :incr]
  port [:pich_adder, :sum] => :pich_adder_sum

  instance :mux_update_pich0_data, Mux3ds384, SIZE: 33
  port [:mux_update_pich0_data, :dout] => :mux_update_pich0_data_dout
  port :mux_update_pich0_data_in0 => [:mux_update_pich0_data, :in0]
  port :pich_wsr_data => [:mux_update_pich0_data, :in1]
  port :pich_cnt_sum => [:mux_update_pich0_data, :in2]
  port :local_rst => [:mux_update_pich0_data, :sel0]
  port :mux_update_pich0_data_sel1 => [:mux_update_pich0_data, :sel1]
  port :mux_update_pich0_data_sel2 => [:mux_update_pich0_data, :sel2]

  instance :dff_pich_cnt0, DffeS385, SIZE: 33
  port :update_pich0_data => [:dff_pich_cnt0, :din]
  port :dff_pich_cnt0_en => [:dff_pich_cnt0, :en]
  port :clk => [:dff_pich_cnt0, :clk]
  port [:dff_pich_cnt0, :q] => :dff_pich_cnt0_q
  port :se => [:dff_pich_cnt0, :se]
  port :dff_pich_cnt0_si => [:dff_pich_cnt0, :si]

  instance :mux_update_pich1_data, Mux3ds384, SIZE: 33
  port [:mux_update_pich1_data, :dout] => :mux_update_pich1_data_dout
  port :mux_update_pich1_data_in0 => [:mux_update_pich1_data, :in0]
  port :pich_wsr_data => [:mux_update_pich1_data, :in1]
  port :pich_cnt_sum => [:mux_update_pich1_data, :in2]
  port :local_rst => [:mux_update_pich1_data, :sel0]
  port :mux_update_pich1_data_sel1 => [:mux_update_pich1_data, :sel1]
  port :mux_update_pich1_data_sel2 => [:mux_update_pich1_data, :sel2]

  instance :dff_pich_cnt1, DffeS385, SIZE: 33
  port :update_pich1_data => [:dff_pich_cnt1, :din]
  port :dff_pich_cnt1_en => [:dff_pich_cnt1, :en]
  port :clk => [:dff_pich_cnt1, :clk]
  port [:dff_pich_cnt1, :q] => :dff_pich_cnt1_q
  port :se => [:dff_pich_cnt1, :se]
  port :dff_pich_cnt1_si => [:dff_pich_cnt1, :si]

  instance :mux_update_pich2_data, Mux3ds384, SIZE: 33
  port [:mux_update_pich2_data, :dout] => :mux_update_pich2_data_dout
  port :mux_update_pich2_data_in0 => [:mux_update_pich2_data, :in0]
  port :pich_wsr_data => [:mux_update_pich2_data, :in1]
  port :pich_cnt_sum => [:mux_update_pich2_data, :in2]
  port :local_rst => [:mux_update_pich2_data, :sel0]
  port :mux_update_pich2_data_sel1 => [:mux_update_pich2_data, :sel1]
  port :mux_update_pich2_data_sel2 => [:mux_update_pich2_data, :sel2]

  instance :dff_pich_cnt2, DffeS385, SIZE: 33
  port :update_pich2_data => [:dff_pich_cnt2, :din]
  port :dff_pich_cnt2_en => [:dff_pich_cnt2, :en]
  port :clk => [:dff_pich_cnt2, :clk]
  port [:dff_pich_cnt2, :q] => :dff_pich_cnt2_q
  port :se => [:dff_pich_cnt2, :se]
  port :dff_pich_cnt2_si => [:dff_pich_cnt2, :si]

  instance :mux_update_pich3_data, Mux3ds384, SIZE: 33
  port [:mux_update_pich3_data, :dout] => :mux_update_pich3_data_dout
  port :mux_update_pich3_data_in0 => [:mux_update_pich3_data, :in0]
  port :pich_wsr_data => [:mux_update_pich3_data, :in1]
  port :pich_cnt_sum => [:mux_update_pich3_data, :in2]
  port :local_rst => [:mux_update_pich3_data, :sel0]
  port :mux_update_pich3_data_sel1 => [:mux_update_pich3_data, :sel1]
  port :mux_update_pich3_data_sel2 => [:mux_update_pich3_data, :sel2]

  instance :dff_pich_cnt3, DffeS385, SIZE: 33
  port :update_pich3_data => [:dff_pich_cnt3, :din]
  port :dff_pich_cnt3_en => [:dff_pich_cnt3, :en]
  port :clk => [:dff_pich_cnt3, :clk]
  port [:dff_pich_cnt3, :q] => :dff_pich_cnt3_q
  port :se => [:dff_pich_cnt3, :se]
  port :dff_pich_cnt3_si => [:dff_pich_cnt3, :si]

  instance :dff_thread_rsel_e, DffS67, SIZE: 3
  port :thread_rsel_d => [:dff_thread_rsel_e, :din]
  port :clk => [:dff_thread_rsel_e, :clk]
  port [:dff_thread_rsel_e, :q] => :dff_thread_rsel_e_q
  port :se => [:dff_thread_rsel_e, :se]
  port :dff_thread_rsel_e_si => [:dff_thread_rsel_e, :si]

  instance :mux_tlu_pib_rsr_data_e, Mux2ds118, SIZE: 64
  port [:mux_tlu_pib_rsr_data_e, :dout] => :mux_tlu_pib_rsr_data_e_dout
  port :pcr_rdata_e => [:mux_tlu_pib_rsr_data_e, :in0]
  port :pic_rdata_e => [:mux_tlu_pib_rsr_data_e, :in1]
  port :mux_tlu_pib_rsr_data_e_sel0 => [:mux_tlu_pib_rsr_data_e, :sel0]
  port :mux_tlu_pib_rsr_data_e_sel1 => [:mux_tlu_pib_rsr_data_e, :sel1]

  instance :mux_picl_cnt_wrap_datain_0, Mux2ds77, SIZE: 1
  port [:mux_picl_cnt_wrap_datain_0, :dout] => :mux_picl_cnt_wrap_datain_0_dout
  port :mux_picl_cnt_wrap_datain_0_in0 => [:mux_picl_cnt_wrap_datain_0, :in0]
  port :mux_picl_cnt_wrap_datain_0_in1 => [:mux_picl_cnt_wrap_datain_0, :in1]
  port :mux_picl_cnt_wrap_datain_0_sel0 => [:mux_picl_cnt_wrap_datain_0, :sel0]
  port :mux_picl_cnt_wrap_datain_0_sel1 => [:mux_picl_cnt_wrap_datain_0, :sel1]

  instance :mux_pich_cnt_wrap_datain_0, Mux2ds77, SIZE: 1
  port [:mux_pich_cnt_wrap_datain_0, :dout] => :mux_pich_cnt_wrap_datain_0_dout
  port :mux_pich_cnt_wrap_datain_0_in0 => [:mux_pich_cnt_wrap_datain_0, :in0]
  port :mux_pich_cnt_wrap_datain_0_in1 => [:mux_pich_cnt_wrap_datain_0, :in1]
  port :mux_pich_cnt_wrap_datain_0_sel0 => [:mux_pich_cnt_wrap_datain_0, :sel0]
  port :mux_pich_cnt_wrap_datain_0_sel1 => [:mux_pich_cnt_wrap_datain_0, :sel1]

  instance :dffre_picl0_wrap, DffreS107, SIZE: 1
  port :dffre_picl0_wrap_din => [:dffre_picl0_wrap, :din]
  port :dffre_picl0_wrap_rst => [:dffre_picl0_wrap, :rst]
  port :dffre_picl0_wrap_en => [:dffre_picl0_wrap, :en]
  port :clk => [:dffre_picl0_wrap, :clk]
  port [:dffre_picl0_wrap, :q] => :dffre_picl0_wrap_q
  port :se => [:dffre_picl0_wrap, :se]
  port :dffre_picl0_wrap_si => [:dffre_picl0_wrap, :si]

  instance :dffre_pich0_wrap, DffreS107, SIZE: 1
  port :dffre_pich0_wrap_din => [:dffre_pich0_wrap, :din]
  port :dffre_pich0_wrap_rst => [:dffre_pich0_wrap, :rst]
  port :dffre_pich0_wrap_en => [:dffre_pich0_wrap, :en]
  port :clk => [:dffre_pich0_wrap, :clk]
  port [:dffre_pich0_wrap, :q] => :dffre_pich0_wrap_q
  port :se => [:dffre_pich0_wrap, :se]
  port :dffre_pich0_wrap_si => [:dffre_pich0_wrap, :si]

  instance :mux_picl_cnt_wrap_datain_1, Mux2ds77, SIZE: 1
  port [:mux_picl_cnt_wrap_datain_1, :dout] => :mux_picl_cnt_wrap_datain_1_dout
  port :mux_picl_cnt_wrap_datain_1_in0 => [:mux_picl_cnt_wrap_datain_1, :in0]
  port :mux_picl_cnt_wrap_datain_1_in1 => [:mux_picl_cnt_wrap_datain_1, :in1]
  port :mux_picl_cnt_wrap_datain_1_sel0 => [:mux_picl_cnt_wrap_datain_1, :sel0]
  port :mux_picl_cnt_wrap_datain_1_sel1 => [:mux_picl_cnt_wrap_datain_1, :sel1]

  instance :mux_pich_cnt_wrap_datain_1, Mux2ds77, SIZE: 1
  port [:mux_pich_cnt_wrap_datain_1, :dout] => :mux_pich_cnt_wrap_datain_1_dout
  port :mux_pich_cnt_wrap_datain_1_in0 => [:mux_pich_cnt_wrap_datain_1, :in0]
  port :mux_pich_cnt_wrap_datain_1_in1 => [:mux_pich_cnt_wrap_datain_1, :in1]
  port :mux_pich_cnt_wrap_datain_1_sel0 => [:mux_pich_cnt_wrap_datain_1, :sel0]
  port :mux_pich_cnt_wrap_datain_1_sel1 => [:mux_pich_cnt_wrap_datain_1, :sel1]

  instance :dffre_picl1_wrap, DffreS107, SIZE: 1
  port :dffre_picl1_wrap_din => [:dffre_picl1_wrap, :din]
  port :dffre_picl1_wrap_rst => [:dffre_picl1_wrap, :rst]
  port :dffre_picl1_wrap_en => [:dffre_picl1_wrap, :en]
  port :clk => [:dffre_picl1_wrap, :clk]
  port [:dffre_picl1_wrap, :q] => :dffre_picl1_wrap_q
  port :se => [:dffre_picl1_wrap, :se]
  port :dffre_picl1_wrap_si => [:dffre_picl1_wrap, :si]

  instance :dffre_pich1_wrap, DffreS107, SIZE: 1
  port :dffre_pich1_wrap_din => [:dffre_pich1_wrap, :din]
  port :dffre_pich1_wrap_rst => [:dffre_pich1_wrap, :rst]
  port :dffre_pich1_wrap_en => [:dffre_pich1_wrap, :en]
  port :clk => [:dffre_pich1_wrap, :clk]
  port [:dffre_pich1_wrap, :q] => :dffre_pich1_wrap_q
  port :se => [:dffre_pich1_wrap, :se]
  port :dffre_pich1_wrap_si => [:dffre_pich1_wrap, :si]

  instance :mux_picl_cnt_wrap_datain_2, Mux2ds77, SIZE: 1
  port [:mux_picl_cnt_wrap_datain_2, :dout] => :mux_picl_cnt_wrap_datain_2_dout
  port :mux_picl_cnt_wrap_datain_2_in0 => [:mux_picl_cnt_wrap_datain_2, :in0]
  port :mux_picl_cnt_wrap_datain_2_in1 => [:mux_picl_cnt_wrap_datain_2, :in1]
  port :mux_picl_cnt_wrap_datain_2_sel0 => [:mux_picl_cnt_wrap_datain_2, :sel0]
  port :mux_picl_cnt_wrap_datain_2_sel1 => [:mux_picl_cnt_wrap_datain_2, :sel1]

  instance :mux_pich_cnt_wrap_datain_2, Mux2ds77, SIZE: 1
  port [:mux_pich_cnt_wrap_datain_2, :dout] => :mux_pich_cnt_wrap_datain_2_dout
  port :mux_pich_cnt_wrap_datain_2_in0 => [:mux_pich_cnt_wrap_datain_2, :in0]
  port :mux_pich_cnt_wrap_datain_2_in1 => [:mux_pich_cnt_wrap_datain_2, :in1]
  port :mux_pich_cnt_wrap_datain_2_sel0 => [:mux_pich_cnt_wrap_datain_2, :sel0]
  port :mux_pich_cnt_wrap_datain_2_sel1 => [:mux_pich_cnt_wrap_datain_2, :sel1]

  instance :dffre_picl2_wrap, DffreS107, SIZE: 1
  port :dffre_picl2_wrap_din => [:dffre_picl2_wrap, :din]
  port :dffre_picl2_wrap_rst => [:dffre_picl2_wrap, :rst]
  port :dffre_picl2_wrap_en => [:dffre_picl2_wrap, :en]
  port :clk => [:dffre_picl2_wrap, :clk]
  port [:dffre_picl2_wrap, :q] => :dffre_picl2_wrap_q
  port :se => [:dffre_picl2_wrap, :se]
  port :dffre_picl2_wrap_si => [:dffre_picl2_wrap, :si]

  instance :dffre_pich2_wrap, DffreS107, SIZE: 1
  port :dffre_pich2_wrap_din => [:dffre_pich2_wrap, :din]
  port :dffre_pich2_wrap_rst => [:dffre_pich2_wrap, :rst]
  port :dffre_pich2_wrap_en => [:dffre_pich2_wrap, :en]
  port :clk => [:dffre_pich2_wrap, :clk]
  port [:dffre_pich2_wrap, :q] => :dffre_pich2_wrap_q
  port :se => [:dffre_pich2_wrap, :se]
  port :dffre_pich2_wrap_si => [:dffre_pich2_wrap, :si]

  instance :mux_picl_cnt_wrap_datain_3, Mux2ds77, SIZE: 1
  port [:mux_picl_cnt_wrap_datain_3, :dout] => :mux_picl_cnt_wrap_datain_3_dout
  port :mux_picl_cnt_wrap_datain_3_in0 => [:mux_picl_cnt_wrap_datain_3, :in0]
  port :mux_picl_cnt_wrap_datain_3_in1 => [:mux_picl_cnt_wrap_datain_3, :in1]
  port :mux_picl_cnt_wrap_datain_3_sel0 => [:mux_picl_cnt_wrap_datain_3, :sel0]
  port :mux_picl_cnt_wrap_datain_3_sel1 => [:mux_picl_cnt_wrap_datain_3, :sel1]

  instance :mux_pich_cnt_wrap_datain_3, Mux2ds77, SIZE: 1
  port [:mux_pich_cnt_wrap_datain_3, :dout] => :mux_pich_cnt_wrap_datain_3_dout
  port :mux_pich_cnt_wrap_datain_3_in0 => [:mux_pich_cnt_wrap_datain_3, :in0]
  port :mux_pich_cnt_wrap_datain_3_in1 => [:mux_pich_cnt_wrap_datain_3, :in1]
  port :mux_pich_cnt_wrap_datain_3_sel0 => [:mux_pich_cnt_wrap_datain_3, :sel0]
  port :mux_pich_cnt_wrap_datain_3_sel1 => [:mux_pich_cnt_wrap_datain_3, :sel1]

  instance :dffre_picl3_wrap, DffreS107, SIZE: 1
  port :dffre_picl3_wrap_din => [:dffre_picl3_wrap, :din]
  port :dffre_picl3_wrap_rst => [:dffre_picl3_wrap, :rst]
  port :dffre_picl3_wrap_en => [:dffre_picl3_wrap, :en]
  port :clk => [:dffre_picl3_wrap, :clk]
  port [:dffre_picl3_wrap, :q] => :dffre_picl3_wrap_q
  port :se => [:dffre_picl3_wrap, :se]
  port :dffre_picl3_wrap_si => [:dffre_picl3_wrap, :si]

  instance :dffre_pich3_wrap, DffreS107, SIZE: 1
  port :dffre_pich3_wrap_din => [:dffre_pich3_wrap, :din]
  port :dffre_pich3_wrap_rst => [:dffre_pich3_wrap, :rst]
  port :dffre_pich3_wrap_en => [:dffre_pich3_wrap, :en]
  port :clk => [:dffre_pich3_wrap, :clk]
  port [:dffre_pich3_wrap, :q] => :dffre_pich3_wrap_q
  port :se => [:dffre_pich3_wrap, :se]
  port :dffre_pich3_wrap_si => [:dffre_pich3_wrap, :si]

  behavior do
    local_rst <= (~local_rst_l)
    clk <= rclk
    tlu_wsr_inst_e <= lsu_tlu_wsr_inst_e
    pcr_rw_e <= (pib_sraddr_e == lit(16, width: 7))
    pic_priv_rw_e <= (pib_sraddr_e == lit(49, width: 7))
    pic_npriv_rw_e <= ((pib_sraddr_e == lit(17, width: 7)) & (tlu_rsr_inst_e | tlu_wsr_inst_e))
    pcr_wdata_in <= cat(tlu_wsr_data_w[9..8], tlu_wsr_data_w[6..4], tlu_wsr_data_w[2..0])
    pic_update_sel_incr <= (pic_update_sel_ctr + lit(1, width: 2)).resize(2)
    picl_wsr_data <= cat(lit(0, width: 1), tlu_wsr_data_w[31..0])
    _tlu_pic_twobelow_e_1 = mux(thread_rsel_e[1], pic_twobelow_e_1_1, mux(thread_rsel_e[2], pic_twobelow_e_2_2, pic_twobelow_e_3_3))
    tlu_pic_twobelow_e <= mux(thread_rsel_e[0], pic_twobelow_e_0_0, _tlu_pic_twobelow_e_1)
    _tlu_pic_onebelow_e_2 = mux(thread_rsel_e[1], pic_onebelow_e_1_1, mux(thread_rsel_e[2], pic_onebelow_e_2_2, pic_onebelow_e_3_3))
    tlu_pic_onebelow_e <= mux(thread_rsel_e[0], pic_onebelow_e_0_0, _tlu_pic_onebelow_e_2)
    tlu_pic_wrap_e <= mux(thread_rsel_e[0], pic_wrap_e_0_0, mux(thread_rsel_e[1], pic_wrap_e_1_1, mux(thread_rsel_e[2], pic_wrap_e_2_2, pic_wrap_e_3_3)))
    tlu_pcr_ut_e <= mux(thread_rsel_e[0], dffre_pcr0_q[2], mux(thread_rsel_e[1], dffre_pcr1_q[2], mux(thread_rsel_e[2], dffre_pcr2_q[2], dffre_pcr3_q[2])))
    tlu_pcr_st_e <= mux(thread_rsel_e[0], dffre_pcr0_q[1], mux(thread_rsel_e[1], dffre_pcr1_q[1], mux(thread_rsel_e[2], dffre_pcr2_q[1], dffre_pcr3_q[1])))
    pich_cnt_din <= mux(pich_mux_sel_1_1, pich_cnt1, mux(pich_mux_sel_2_2, pich_cnt2, mux(pich_mux_sel_3_3, pich_cnt3, pich_cnt0)))
    pich_wsr_data <= cat(lit(0, width: 1), tlu_wsr_data_w[63..32])
    _pic_rdata_e_3 = mux(thread_rsel_e[2], cat(pich_cnt2[31..0], picl_cnt2[31..0]), cat(pich_cnt3[31..0], picl_cnt3[31..0]))
    pic_rdata_e <= mux(thread_rsel_e[0], cat(pich_cnt0[31..0], picl_cnt0[31..0]), mux(thread_rsel_e[1], cat(pich_cnt1[31..0], picl_cnt1[31..0]), _pic_rdata_e_3))
    pcr_reg_rdata_e <= mux(thread_rsel_e[0], pcr0, mux(thread_rsel_e[1], pcr1, mux(thread_rsel_e[2], pcr2, pcr3)))
    pcr_rdata_e <= cat(
      lit(0, width: 54), pcr_reg_rdata_e[7..6], lit(0, width: 1), pcr_reg_rdata_e[5..3],
      lit(0, width: 1), pcr_reg_rdata_e[2..0]
    )
    dffrl_local_rst_l_si <= lit(0, width: 1)
    tlu_wsr_data_w <= dff_tlu_wsr_data_w_q
    dff_tlu_wsr_data_w_si <= lit(0, width: 64)
    pib_sraddr_e <= dff_pib_sraddr_e_q
    dff_pib_sraddr_e_si <= lit(0, width: 7)
    dffr_tlu_rsr_inst_e_si <= lit(0, width: 1)
    dff_pcr_rw_e_m_si <= lit(0, width: 1)
    dff_pic_priv_rw_e_m_si <= lit(0, width: 1)
    dff_pic_npriv_rw_e_m_si <= lit(0, width: 1)
    dff_imiss_e_m_si <= lit(0, width: 1)
    dff_pcr_rw_m_g_si <= lit(0, width: 1)
    dff_pic_priv_rw_m_g_si <= lit(0, width: 1)
    dff_pic_npriv_rw_m_g_si <= lit(0, width: 1)
    dff_imiss_m_g_si <= lit(0, width: 1)
    dff_immu_miss_m_g_si <= lit(0, width: 1)
    dffre_pcr0_din <= pcr_wdata_in[5..0]
    dffre_pcr0_en <= wsr_pcr_sel_0_0
    dffre_pcr0_si <= lit(0, width: 6)
    mux_pcr0_picl_ovf_in0 <= pcr_wdata_in[6]
    mux_pcr0_picl_ovf_in1 <= (dffre_picl0_wrap_q ^ picl_cnt0[32])
    mux_pcr0_picl_ovf_sel0 <= wsr_pcr_sel_0_0
    mux_pcr0_picl_ovf_sel1 <= (~wsr_pcr_sel_0_0)
    dffre_pcr0_picl_ovf_din <= mux_pcr0_picl_ovf_dout
    dffre_pcr0_picl_ovf_en <= update_picl_ovf_0_0
    dffre_pcr0_picl_ovf_si <= lit(0, width: 1)
    mux_pcr0_pich_ovf_in0 <= pcr_wdata_in[7]
    mux_pcr0_pich_ovf_in1 <= (dffre_pich0_wrap_q ^ pich_cnt0[32])
    mux_pcr0_pich_ovf_sel0 <= wsr_pcr_sel_0_0
    mux_pcr0_pich_ovf_sel1 <= (~wsr_pcr_sel_0_0)
    dffre_pcr0_pich_ovf_din <= mux_pcr0_pich_ovf_dout
    dffre_pcr0_pich_ovf_en <= update_pich_ovf_0_0
    dffre_pcr0_pich_ovf_si <= lit(0, width: 1)
    dffre_pcr1_din <= pcr_wdata_in[5..0]
    dffre_pcr1_en <= wsr_pcr_sel_1_1
    dffre_pcr1_si <= lit(0, width: 6)
    mux_pcr1_picl_ovf_in0 <= pcr_wdata_in[6]
    mux_pcr1_picl_ovf_in1 <= (dffre_picl1_wrap_q ^ picl_cnt1[32])
    mux_pcr1_picl_ovf_sel0 <= wsr_pcr_sel_1_1
    mux_pcr1_picl_ovf_sel1 <= (~wsr_pcr_sel_1_1)
    dffre_pcr1_picl_ovf_din <= mux_pcr1_picl_ovf_dout
    dffre_pcr1_picl_ovf_en <= update_picl_ovf_1_1
    dffre_pcr1_picl_ovf_si <= lit(0, width: 1)
    mux_pcr1_pich_ovf_in0 <= pcr_wdata_in[7]
    mux_pcr1_pich_ovf_in1 <= (dffre_pich1_wrap_q ^ pich_cnt1[32])
    mux_pcr1_pich_ovf_sel0 <= wsr_pcr_sel_1_1
    mux_pcr1_pich_ovf_sel1 <= (~wsr_pcr_sel_1_1)
    dffre_pcr1_pich_ovf_din <= mux_pcr1_pich_ovf_dout
    dffre_pcr1_pich_ovf_en <= update_pich_ovf_1_1
    dffre_pcr1_pich_ovf_si <= lit(0, width: 1)
    dffre_pcr2_din <= pcr_wdata_in[5..0]
    dffre_pcr2_en <= wsr_pcr_sel_2_2
    dffre_pcr2_si <= lit(0, width: 6)
    mux_pcr2_picl_ovf_in0 <= pcr_wdata_in[6]
    mux_pcr2_picl_ovf_in1 <= (dffre_picl2_wrap_q ^ picl_cnt2[32])
    mux_pcr2_picl_ovf_sel0 <= wsr_pcr_sel_2_2
    mux_pcr2_picl_ovf_sel1 <= (~wsr_pcr_sel_2_2)
    dffre_pcr2_picl_ovf_din <= mux_pcr2_picl_ovf_dout
    dffre_pcr2_picl_ovf_en <= update_picl_ovf_2_2
    dffre_pcr2_picl_ovf_si <= lit(0, width: 1)
    mux_pcr2_pich_ovf_in0 <= pcr_wdata_in[7]
    mux_pcr2_pich_ovf_in1 <= (dffre_pich2_wrap_q ^ pich_cnt2[32])
    mux_pcr2_pich_ovf_sel0 <= wsr_pcr_sel_2_2
    mux_pcr2_pich_ovf_sel1 <= (~wsr_pcr_sel_2_2)
    dffre_pcr2_pich_ovf_din <= mux_pcr2_pich_ovf_dout
    dffre_pcr2_pich_ovf_en <= update_pich_ovf_2_2
    dffre_pcr2_pich_ovf_si <= lit(0, width: 1)
    dffre_pcr3_din <= pcr_wdata_in[5..0]
    dffre_pcr3_en <= wsr_pcr_sel_3_3
    dffre_pcr3_si <= lit(0, width: 6)
    mux_pcr3_picl_ovf_in0 <= pcr_wdata_in[6]
    mux_pcr3_picl_ovf_in1 <= (dffre_picl3_wrap_q ^ picl_cnt3[32])
    mux_pcr3_picl_ovf_sel0 <= wsr_pcr_sel_3_3
    mux_pcr3_picl_ovf_sel1 <= (~wsr_pcr_sel_3_3)
    dffre_pcr3_picl_ovf_din <= mux_pcr3_picl_ovf_dout
    dffre_pcr3_picl_ovf_en <= update_picl_ovf_3_3
    dffre_pcr3_picl_ovf_si <= lit(0, width: 1)
    mux_pcr3_pich_ovf_in0 <= pcr_wdata_in[7]
    mux_pcr3_pich_ovf_in1 <= (dffre_pich3_wrap_q ^ pich_cnt3[32])
    mux_pcr3_pich_ovf_sel0 <= wsr_pcr_sel_3_3
    mux_pcr3_pich_ovf_sel1 <= (~wsr_pcr_sel_3_3)
    dffre_pcr3_pich_ovf_din <= mux_pcr3_pich_ovf_dout
    dffre_pcr3_pich_ovf_en <= update_pich_ovf_3_3
    dffre_pcr3_pich_ovf_si <= lit(0, width: 1)
    pic_cnt_en_w2 <= dff_pic_cnt_en_w2_q
    dff_pic_cnt_en_w2_si <= lit(0, width: 4)
    pic_update_sel_ctr <= dffr_pic_update_sel_ctr_q
    dffr_pic_update_sel_ctr_si <= lit(0, width: 2)
    incr_evq <= dff_incr_evq_q
    dff_incr_evq_si <= lit(0, width: 4)
    picl_evq0_adder_incr <= lit(1, width: 1)
    picl_evq0_sum <= picl_evq0_adder_sum
    update_evq0_data <= mux_update_evq0_data_dout
    mux_update_evq0_data_in0 <= lit(0, width: 3)
    mux_update_evq0_data_sel0 <= (local_rst | pic_update_ctl_0_0)
    mux_update_evq0_data_sel1 <= (~(local_rst | pic_update_ctl_0_0))
    dff_picl_evq0_en <= update_evq_sel_0_0
    picl_evq0 <= dff_picl_evq0_q
    dff_picl_evq0_si <= lit(0, width: 3)
    picl_evq1_adder_incr <= lit(1, width: 1)
    picl_evq1_sum <= picl_evq1_adder_sum
    update_evq1_data <= mux_update_evq1_data_dout
    mux_update_evq1_data_in0 <= lit(0, width: 3)
    mux_update_evq1_data_sel0 <= (local_rst | pic_update_ctl_1_1)
    mux_update_evq1_data_sel1 <= (~(local_rst | pic_update_ctl_1_1))
    dff_picl_evq1_en <= update_evq_sel_1_1
    picl_evq1 <= dff_picl_evq1_q
    dff_picl_evq1_si <= lit(0, width: 3)
    picl_evq2_adder_incr <= lit(1, width: 1)
    picl_evq2_sum <= picl_evq2_adder_sum
    update_evq2_data <= mux_update_evq2_data_dout
    mux_update_evq2_data_in0 <= lit(0, width: 3)
    mux_update_evq2_data_sel0 <= (local_rst | pic_update_ctl_2_2)
    mux_update_evq2_data_sel1 <= (~(local_rst | pic_update_ctl_2_2))
    dff_picl_evq2_en <= update_evq_sel_2_2
    picl_evq2 <= dff_picl_evq2_q
    dff_picl_evq2_si <= lit(0, width: 3)
    picl_evq3_adder_incr <= lit(1, width: 1)
    picl_evq3_sum <= picl_evq3_adder_sum
    update_evq3_data <= mux_update_evq3_data_dout
    mux_update_evq3_data_in0 <= lit(0, width: 3)
    mux_update_evq3_data_sel0 <= (local_rst | pic_update_ctl_3_3)
    mux_update_evq3_data_sel1 <= (~(local_rst | pic_update_ctl_3_3))
    dff_picl_evq3_en <= update_evq_sel_3_3
    picl_evq3 <= dff_picl_evq3_q
    dff_picl_evq3_si <= lit(0, width: 3)
    picl_cnt_din <= mux_picl_cnt_din_dout
    mux_picl_cnt_din_sel0 <= pic_update_ctl_0_0
    mux_picl_cnt_din_sel1 <= pic_update_ctl_1_1
    mux_picl_cnt_din_sel2 <= pic_update_ctl_2_2
    mux_picl_cnt_din_sel3 <= pic_update_ctl_3_3
    picl_evq0_din <= mux_picl_evq0_din_dout
    mux_picl_evq0_din_sel0 <= incr_evq[0]
    mux_picl_evq0_din_sel1 <= (~incr_evq[0])
    picl_evq1_din <= mux_picl_evq1_din_dout
    mux_picl_evq1_din_sel0 <= incr_evq[1]
    mux_picl_evq1_din_sel1 <= (~incr_evq[1])
    picl_evq2_din <= mux_picl_evq2_din_dout
    mux_picl_evq2_din_sel0 <= incr_evq[2]
    mux_picl_evq2_din_sel1 <= (~incr_evq[2])
    picl_evq3_din <= mux_picl_evq3_din_dout
    mux_picl_evq3_din_sel0 <= incr_evq[3]
    mux_picl_evq3_din_sel1 <= (~incr_evq[3])
    picl_evq_din <= mux_picl_evq_din_dout
    mux_picl_evq_din_sel0 <= pic_update_ctl_0_0
    mux_picl_evq_din_sel1 <= pic_update_ctl_1_1
    mux_picl_evq_din_sel2 <= pic_update_ctl_2_2
    mux_picl_evq_din_sel3 <= pic_update_ctl_3_3
    picl_cnt_sum <= picl_adder_sum
    update_picl0_data <= mux_update_picl0_data_dout
    mux_update_picl0_data_in0 <= lit(0, width: 33)
    mux_update_picl0_data_sel1 <= (wsr_pic_sel_0_0 & (~local_rst))
    mux_update_picl0_data_sel2 <= (~(wsr_pic_sel_0_0 | local_rst))
    dff_picl_cnt0_en <= update_picl_sel_0_0
    picl_cnt0 <= dff_picl_cnt0_q
    dff_picl_cnt0_si <= lit(0, width: 33)
    update_picl1_data <= mux_update_picl1_data_dout
    mux_update_picl1_data_in0 <= lit(0, width: 33)
    mux_update_picl1_data_sel1 <= (wsr_pic_sel_1_1 & (~local_rst))
    mux_update_picl1_data_sel2 <= (~(wsr_pic_sel_1_1 | local_rst))
    dff_picl_cnt1_en <= update_picl_sel_1_1
    picl_cnt1 <= dff_picl_cnt1_q
    dff_picl_cnt1_si <= lit(0, width: 33)
    update_picl2_data <= mux_update_picl2_data_dout
    mux_update_picl2_data_in0 <= lit(0, width: 33)
    mux_update_picl2_data_sel1 <= (wsr_pic_sel_2_2 & (~local_rst))
    mux_update_picl2_data_sel2 <= (~(wsr_pic_sel_2_2 | local_rst))
    dff_picl_cnt2_en <= update_picl_sel_2_2
    picl_cnt2 <= dff_picl_cnt2_q
    dff_picl_cnt2_si <= lit(0, width: 33)
    update_picl3_data <= mux_update_picl3_data_dout
    mux_update_picl3_data_in0 <= lit(0, width: 33)
    mux_update_picl3_data_sel1 <= (wsr_pic_sel_3_3 & (~local_rst))
    mux_update_picl3_data_sel2 <= (~(wsr_pic_sel_3_3 | local_rst))
    dff_picl_cnt3_en <= update_picl_sel_3_3
    picl_cnt3 <= dff_picl_cnt3_q
    dff_picl_cnt3_si <= lit(0, width: 33)
    inst_vld_w2 <= dffr_inst_vld_w2_q
    dffr_inst_vld_w2_si <= lit(0, width: 4)
    dffr_tcc_inst_w2_si <= lit(0, width: 1)
    pich_fourbelow_flg <= dff_pich_fourbelow_flg_q
    dff_pich_fourbelow_flg_si <= lit(0, width: 4)
    pich_adder_incr <= lit(1, width: 1)
    pich_cnt_sum <= pich_adder_sum
    update_pich0_data <= mux_update_pich0_data_dout
    mux_update_pich0_data_in0 <= lit(0, width: 33)
    mux_update_pich0_data_sel1 <= (wsr_pic_sel_0_0 & (~local_rst))
    mux_update_pich0_data_sel2 <= (~(wsr_pic_sel_0_0 | local_rst))
    dff_pich_cnt0_en <= update_pich_sel_0_0
    pich_cnt0 <= dff_pich_cnt0_q
    dff_pich_cnt0_si <= lit(0, width: 33)
    update_pich1_data <= mux_update_pich1_data_dout
    mux_update_pich1_data_in0 <= lit(0, width: 33)
    mux_update_pich1_data_sel1 <= (wsr_pic_sel_1_1 & (~local_rst))
    mux_update_pich1_data_sel2 <= (~(wsr_pic_sel_1_1 | local_rst))
    dff_pich_cnt1_en <= update_pich_sel_1_1
    pich_cnt1 <= dff_pich_cnt1_q
    dff_pich_cnt1_si <= lit(0, width: 33)
    update_pich2_data <= mux_update_pich2_data_dout
    mux_update_pich2_data_in0 <= lit(0, width: 33)
    mux_update_pich2_data_sel1 <= (wsr_pic_sel_2_2 & (~local_rst))
    mux_update_pich2_data_sel2 <= (~(wsr_pic_sel_2_2 | local_rst))
    dff_pich_cnt2_en <= update_pich_sel_2_2
    pich_cnt2 <= dff_pich_cnt2_q
    dff_pich_cnt2_si <= lit(0, width: 33)
    update_pich3_data <= mux_update_pich3_data_dout
    mux_update_pich3_data_in0 <= lit(0, width: 33)
    mux_update_pich3_data_sel1 <= (wsr_pic_sel_3_3 & (~local_rst))
    mux_update_pich3_data_sel2 <= (~(wsr_pic_sel_3_3 | local_rst))
    dff_pich_cnt3_en <= update_pich_sel_3_3
    pich_cnt3 <= dff_pich_cnt3_q
    dff_pich_cnt3_si <= lit(0, width: 33)
    thread_rsel_e <= dff_thread_rsel_e_q
    dff_thread_rsel_e_si <= lit(0, width: 3)
    tlu_pib_rsr_data_e <= mux_tlu_pib_rsr_data_e_dout
    mux_tlu_pib_rsr_data_e_sel0 <= pcr_rw_e
    mux_tlu_pib_rsr_data_e_sel1 <= rsr_data_sel_e_1_1
    mux_picl_cnt_wrap_datain_0_in0 <= (picl_cnt0[32] ^ pcr_wdata_in[6])
    mux_picl_cnt_wrap_datain_0_in1 <= picl_cnt0[32]
    mux_picl_cnt_wrap_datain_0_sel0 <= wsr_pcr_sel_0_0
    mux_picl_cnt_wrap_datain_0_sel1 <= (~wsr_pcr_sel_0_0)
    mux_pich_cnt_wrap_datain_0_in0 <= (pich_cnt0[32] ^ pcr_wdata_in[7])
    mux_pich_cnt_wrap_datain_0_in1 <= pich_cnt0[32]
    mux_pich_cnt_wrap_datain_0_sel0 <= wsr_pcr_sel_0_0
    mux_pich_cnt_wrap_datain_0_sel1 <= (~wsr_pcr_sel_0_0)
    dffre_picl0_wrap_din <= mux_picl_cnt_wrap_datain_0_dout
    dffre_picl0_wrap_rst <= (local_rst | wsr_pic_sel_0_0)
    dffre_picl0_wrap_en <= update_picl_wrap_en_0_0
    dffre_picl0_wrap_si <= lit(0, width: 1)
    dffre_pich0_wrap_din <= mux_pich_cnt_wrap_datain_0_dout
    dffre_pich0_wrap_rst <= (local_rst | wsr_pic_sel_0_0)
    dffre_pich0_wrap_en <= update_pich_wrap_en_0_0
    dffre_pich0_wrap_si <= lit(0, width: 1)
    mux_picl_cnt_wrap_datain_1_in0 <= (picl_cnt1[32] ^ pcr_wdata_in[6])
    mux_picl_cnt_wrap_datain_1_in1 <= picl_cnt1[32]
    mux_picl_cnt_wrap_datain_1_sel0 <= wsr_pcr_sel_1_1
    mux_picl_cnt_wrap_datain_1_sel1 <= (~wsr_pcr_sel_1_1)
    mux_pich_cnt_wrap_datain_1_in0 <= (pich_cnt1[32] ^ pcr_wdata_in[7])
    mux_pich_cnt_wrap_datain_1_in1 <= pich_cnt1[32]
    mux_pich_cnt_wrap_datain_1_sel0 <= wsr_pcr_sel_1_1
    mux_pich_cnt_wrap_datain_1_sel1 <= (~wsr_pcr_sel_1_1)
    dffre_picl1_wrap_din <= mux_picl_cnt_wrap_datain_1_dout
    dffre_picl1_wrap_rst <= (local_rst | wsr_pic_sel_1_1)
    dffre_picl1_wrap_en <= update_picl_wrap_en_1_1
    dffre_picl1_wrap_si <= lit(0, width: 1)
    dffre_pich1_wrap_din <= mux_pich_cnt_wrap_datain_1_dout
    dffre_pich1_wrap_rst <= (local_rst | wsr_pic_sel_1_1)
    dffre_pich1_wrap_en <= update_pich_wrap_en_1_1
    dffre_pich1_wrap_si <= lit(0, width: 1)
    mux_picl_cnt_wrap_datain_2_in0 <= (picl_cnt2[32] ^ pcr_wdata_in[6])
    mux_picl_cnt_wrap_datain_2_in1 <= picl_cnt2[32]
    mux_picl_cnt_wrap_datain_2_sel0 <= wsr_pcr_sel_2_2
    mux_picl_cnt_wrap_datain_2_sel1 <= (~wsr_pcr_sel_2_2)
    mux_pich_cnt_wrap_datain_2_in0 <= (pich_cnt2[32] ^ pcr_wdata_in[7])
    mux_pich_cnt_wrap_datain_2_in1 <= pich_cnt2[32]
    mux_pich_cnt_wrap_datain_2_sel0 <= wsr_pcr_sel_2_2
    mux_pich_cnt_wrap_datain_2_sel1 <= (~wsr_pcr_sel_2_2)
    dffre_picl2_wrap_din <= mux_picl_cnt_wrap_datain_2_dout
    dffre_picl2_wrap_rst <= (local_rst | wsr_pic_sel_2_2)
    dffre_picl2_wrap_en <= update_picl_wrap_en_2_2
    dffre_picl2_wrap_si <= lit(0, width: 1)
    dffre_pich2_wrap_din <= mux_pich_cnt_wrap_datain_2_dout
    dffre_pich2_wrap_rst <= (local_rst | wsr_pic_sel_2_2)
    dffre_pich2_wrap_en <= update_pich_wrap_en_2_2
    dffre_pich2_wrap_si <= lit(0, width: 1)
    mux_picl_cnt_wrap_datain_3_in0 <= (picl_cnt3[32] ^ pcr_wdata_in[6])
    mux_picl_cnt_wrap_datain_3_in1 <= picl_cnt3[32]
    mux_picl_cnt_wrap_datain_3_sel0 <= wsr_pcr_sel_3_3
    mux_picl_cnt_wrap_datain_3_sel1 <= (~wsr_pcr_sel_3_3)
    mux_pich_cnt_wrap_datain_3_in0 <= (pich_cnt3[32] ^ pcr_wdata_in[7])
    mux_pich_cnt_wrap_datain_3_in1 <= pich_cnt3[32]
    mux_pich_cnt_wrap_datain_3_sel0 <= wsr_pcr_sel_3_3
    mux_pich_cnt_wrap_datain_3_sel1 <= (~wsr_pcr_sel_3_3)
    dffre_picl3_wrap_din <= mux_picl_cnt_wrap_datain_3_dout
    dffre_picl3_wrap_rst <= (local_rst | wsr_pic_sel_3_3)
    dffre_picl3_wrap_en <= update_picl_wrap_en_3_3
    dffre_picl3_wrap_si <= lit(0, width: 1)
    dffre_pich3_wrap_din <= mux_pich_cnt_wrap_datain_3_dout
    dffre_pich3_wrap_rst <= (local_rst | wsr_pic_sel_3_3)
    dffre_pich3_wrap_en <= update_pich_wrap_en_3_3
    dffre_pich3_wrap_si <= lit(0, width: 1)
    pib_priv_act_trap_m_0_0 <= (pic_npriv_rw_m & dffre_pcr0_q[0])
    pib_priv_act_trap_m_1_1 <= (pic_npriv_rw_m & dffre_pcr1_q[0])
    pib_priv_act_trap_m_2_2 <= (pic_npriv_rw_m & dffre_pcr2_q[0])
    pib_priv_act_trap_m_3_3 <= (pic_npriv_rw_m & dffre_pcr3_q[0])
    pib_priv_act_trap_m <= cat(
      pib_priv_act_trap_m_3_3, pib_priv_act_trap_m_2_2, pib_priv_act_trap_m_1_1,
      pib_priv_act_trap_m_0_0
    )
    wsr_thread_inst_g_0_0 <= ((tlu_wsr_inst_nq_g & (~ifu_tlu_flush_fd_w)) & tlu_thread_wsel_g[0])
    wsr_thread_inst_g_1_1 <= ((tlu_wsr_inst_nq_g & (~ifu_tlu_flush_fd_w)) & tlu_thread_wsel_g[1])
    wsr_thread_inst_g_2_2 <= ((tlu_wsr_inst_nq_g & (~ifu_tlu_flush_fd_w)) & tlu_thread_wsel_g[2])
    wsr_thread_inst_g_3_3 <= ((tlu_wsr_inst_nq_g & (~ifu_tlu_flush_fd_w)) & tlu_thread_wsel_g[3])
    wsr_thread_inst_g <= cat(wsr_thread_inst_g_3_3, wsr_thread_inst_g_2_2, wsr_thread_inst_g_1_1, wsr_thread_inst_g_0_0)
    wsr_pcr_sel_0_0 <= (wsr_thread_inst_g_0_0 & pcr_rw_g)
    wsr_pcr_sel_1_1 <= (wsr_thread_inst_g_1_1 & pcr_rw_g)
    wsr_pcr_sel_2_2 <= (wsr_thread_inst_g_2_2 & pcr_rw_g)
    wsr_pcr_sel_3_3 <= (wsr_thread_inst_g_3_3 & pcr_rw_g)
    wsr_pcr_sel <= cat(wsr_pcr_sel_3_3, wsr_pcr_sel_2_2, wsr_pcr_sel_1_1, wsr_pcr_sel_0_0)
    update_picl_ovf_0_0 <= ((wsr_thread_inst_g_0_0 & pcr_rw_g) | (dffre_picl0_wrap_q ^ picl_cnt0[32]))
    update_picl_ovf_1_1 <= ((wsr_thread_inst_g_1_1 & pcr_rw_g) | (dffre_picl1_wrap_q ^ picl_cnt1[32]))
    update_picl_ovf_2_2 <= ((wsr_thread_inst_g_2_2 & pcr_rw_g) | (dffre_picl2_wrap_q ^ picl_cnt2[32]))
    update_picl_ovf_3_3 <= ((wsr_thread_inst_g_3_3 & pcr_rw_g) | (dffre_picl3_wrap_q ^ picl_cnt3[32]))
    update_picl_ovf <= cat(update_picl_ovf_3_3, update_picl_ovf_2_2, update_picl_ovf_1_1, update_picl_ovf_0_0)
    update_pich_ovf_0_0 <= ((wsr_thread_inst_g_0_0 & pcr_rw_g) | (dffre_pich0_wrap_q ^ pich_cnt0[32]))
    update_pich_ovf_1_1 <= ((wsr_thread_inst_g_1_1 & pcr_rw_g) | (dffre_pich1_wrap_q ^ pich_cnt1[32]))
    update_pich_ovf_2_2 <= ((wsr_thread_inst_g_2_2 & pcr_rw_g) | (dffre_pich2_wrap_q ^ pich_cnt2[32]))
    update_pich_ovf_3_3 <= ((wsr_thread_inst_g_3_3 & pcr_rw_g) | (dffre_pich3_wrap_q ^ pich_cnt3[32]))
    update_pich_ovf <= cat(update_pich_ovf_3_3, update_pich_ovf_2_2, update_pich_ovf_1_1, update_pich_ovf_0_0)
    imiss_thread_g_0_0 <= (imiss_g & tlu_thread_wsel_g[0])
    imiss_thread_g_1_1 <= (imiss_g & tlu_thread_wsel_g[1])
    imiss_thread_g_2_2 <= (imiss_g & tlu_thread_wsel_g[2])
    imiss_thread_g_3_3 <= (imiss_g & tlu_thread_wsel_g[3])
    imiss_thread_g <= cat(imiss_thread_g_3_3, imiss_thread_g_2_2, imiss_thread_g_1_1, imiss_thread_g_0_0)
    immu_miss_thread_g_0_0 <= (immu_miss_g & tlu_thread_wsel_g[0])
    immu_miss_thread_g_1_1 <= (immu_miss_g & tlu_thread_wsel_g[1])
    immu_miss_thread_g_2_2 <= (immu_miss_g & tlu_thread_wsel_g[2])
    immu_miss_thread_g_3_3 <= (immu_miss_g & tlu_thread_wsel_g[3])
    immu_miss_thread_g <= cat(
      immu_miss_thread_g_3_3, immu_miss_thread_g_2_2, immu_miss_thread_g_1_1, immu_miss_thread_g_0_0
    )
    dmmu_miss_thread_g_0_0 <= (lsu_tlu_dmmu_miss_g & tlu_thread_wsel_g[0])
    dmmu_miss_thread_g_1_1 <= (lsu_tlu_dmmu_miss_g & tlu_thread_wsel_g[1])
    dmmu_miss_thread_g_2_2 <= (lsu_tlu_dmmu_miss_g & tlu_thread_wsel_g[2])
    dmmu_miss_thread_g_3_3 <= (lsu_tlu_dmmu_miss_g & tlu_thread_wsel_g[3])
    dmmu_miss_thread_g <= cat(
      dmmu_miss_thread_g_3_3, dmmu_miss_thread_g_2_2, dmmu_miss_thread_g_1_1, dmmu_miss_thread_g_0_0
    )
    fpu_cmplt_thread_0_0 <= (ffu_tlu_fpu_cmplt & ((~ffu_tlu_fpu_tid[0]) & (~ffu_tlu_fpu_tid[1])))
    fpu_cmplt_thread_1_1 <= (ffu_tlu_fpu_cmplt & (ffu_tlu_fpu_tid[0] & (~ffu_tlu_fpu_tid[1])))
    fpu_cmplt_thread_2_2 <= (ffu_tlu_fpu_cmplt & ((~ffu_tlu_fpu_tid[0]) & ffu_tlu_fpu_tid[1]))
    fpu_cmplt_thread_3_3 <= (ffu_tlu_fpu_cmplt & (ffu_tlu_fpu_tid[0] & ffu_tlu_fpu_tid[1]))
    fpu_cmplt_thread <= cat(fpu_cmplt_thread_3_3, fpu_cmplt_thread_2_2, fpu_cmplt_thread_1_1, fpu_cmplt_thread_0_0)
    picl_event0_0_0 <= lsu_tlu_stb_full_w2[0]
    picl_event0_1_1 <= fpu_cmplt_thread_0_0
    picl_event0_2_2 <= imiss_thread_g_0_0
    picl_event0_3_3 <= lsu_tlu_dcache_miss_w2[0]
    picl_event0_4_4 <= immu_miss_thread_g_0_0
    picl_event0_5_5 <= dmmu_miss_thread_g_0_0
    picl_event0_6_6 <= ifu_tlu_l2imiss[0]
    picl_event0_7_7 <= lsu_tlu_l2_dmiss[0]
    picl_event0 <= cat(
      picl_event0_7_7, picl_event0_6_6, picl_event0_5_5, picl_event0_4_4, picl_event0_3_3,
      picl_event0_2_2, picl_event0_1_1, picl_event0_0_0
    )
    picl_event1_0_0 <= lsu_tlu_stb_full_w2[1]
    picl_event1_1_1 <= fpu_cmplt_thread_1_1
    picl_event1_2_2 <= imiss_thread_g_1_1
    picl_event1_3_3 <= lsu_tlu_dcache_miss_w2[1]
    picl_event1_4_4 <= immu_miss_thread_g_1_1
    picl_event1_5_5 <= dmmu_miss_thread_g_1_1
    picl_event1_6_6 <= ifu_tlu_l2imiss[1]
    picl_event1_7_7 <= lsu_tlu_l2_dmiss[1]
    picl_event1 <= cat(
      picl_event1_7_7, picl_event1_6_6, picl_event1_5_5, picl_event1_4_4, picl_event1_3_3,
      picl_event1_2_2, picl_event1_1_1, picl_event1_0_0
    )
    picl_event2_0_0 <= lsu_tlu_stb_full_w2[2]
    picl_event2_1_1 <= fpu_cmplt_thread_2_2
    picl_event2_2_2 <= imiss_thread_g_2_2
    picl_event2_3_3 <= lsu_tlu_dcache_miss_w2[2]
    picl_event2_4_4 <= immu_miss_thread_g_2_2
    picl_event2_5_5 <= dmmu_miss_thread_g_2_2
    picl_event2_6_6 <= ifu_tlu_l2imiss[2]
    picl_event2_7_7 <= lsu_tlu_l2_dmiss[2]
    picl_event2 <= cat(
      picl_event2_7_7, picl_event2_6_6, picl_event2_5_5, picl_event2_4_4, picl_event2_3_3,
      picl_event2_2_2, picl_event2_1_1, picl_event2_0_0
    )
    picl_event3_0_0 <= lsu_tlu_stb_full_w2[3]
    picl_event3_1_1 <= fpu_cmplt_thread_3_3
    picl_event3_2_2 <= imiss_thread_g_3_3
    picl_event3_3_3 <= lsu_tlu_dcache_miss_w2[3]
    picl_event3_4_4 <= immu_miss_thread_g_3_3
    picl_event3_5_5 <= dmmu_miss_thread_g_3_3
    picl_event3_6_6 <= ifu_tlu_l2imiss[3]
    picl_event3_7_7 <= lsu_tlu_l2_dmiss[3]
    picl_event3 <= cat(
      picl_event3_7_7, picl_event3_6_6, picl_event3_5_5, picl_event3_4_4, picl_event3_3_3,
      picl_event3_2_2, picl_event3_1_1, picl_event3_0_0
    )
    _pic_cnt_en_0_0_4 = ((((~tlu_hpstate_priv[0]) & (~tlu_pstate_priv[0])) & dffre_pcr0_q[2]) | (((~tlu_hpstate_enb[0]) & tlu_hpstate_priv[0]) & dffre_pcr0_q[1]))
    pic_cnt_en_0_0 <= (_pic_cnt_en_0_0_4 | (((tlu_hpstate_enb[0] & tlu_pstate_priv[0]) & (~tlu_hpstate_priv[0])) & dffre_pcr0_q[1]))
    _pic_cnt_en_1_1_5 = ((((~tlu_hpstate_priv[1]) & (~tlu_pstate_priv[1])) & dffre_pcr1_q[2]) | (((~tlu_hpstate_enb[1]) & tlu_hpstate_priv[1]) & dffre_pcr1_q[1]))
    pic_cnt_en_1_1 <= (_pic_cnt_en_1_1_5 | (((tlu_hpstate_enb[1] & tlu_pstate_priv[1]) & (~tlu_hpstate_priv[1])) & dffre_pcr1_q[1]))
    _pic_cnt_en_2_2_6 = ((((~tlu_hpstate_priv[2]) & (~tlu_pstate_priv[2])) & dffre_pcr2_q[2]) | (((~tlu_hpstate_enb[2]) & tlu_hpstate_priv[2]) & dffre_pcr2_q[1]))
    pic_cnt_en_2_2 <= (_pic_cnt_en_2_2_6 | (((tlu_hpstate_enb[2] & tlu_pstate_priv[2]) & (~tlu_hpstate_priv[2])) & dffre_pcr2_q[1]))
    _pic_cnt_en_3_3_7 = ((((~tlu_hpstate_priv[3]) & (~tlu_pstate_priv[3])) & dffre_pcr3_q[2]) | (((~tlu_hpstate_enb[3]) & tlu_hpstate_priv[3]) & dffre_pcr3_q[1]))
    pic_cnt_en_3_3 <= (_pic_cnt_en_3_3_7 | (((tlu_hpstate_enb[3] & tlu_pstate_priv[3]) & (~tlu_hpstate_priv[3])) & dffre_pcr3_q[1]))
    pic_cnt_en <= cat(pic_cnt_en_3_3, pic_cnt_en_2_2, pic_cnt_en_1_1, pic_cnt_en_0_0)
    picl_mask0_0_0 <= ((dffre_pcr0_q[5..3] == lit(0, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_1_1 <= ((dffre_pcr0_q[5..3] == lit(1, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_2_2 <= ((dffre_pcr0_q[5..3] == lit(2, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_3_3 <= ((dffre_pcr0_q[5..3] == lit(3, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_4_4 <= ((dffre_pcr0_q[5..3] == lit(4, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_5_5 <= ((dffre_pcr0_q[5..3] == lit(5, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_6_6 <= ((dffre_pcr0_q[5..3] == lit(6, width: 3)) & pic_cnt_en_0_0)
    picl_mask0_7_7 <= ((dffre_pcr0_q[5..3] == lit(7, width: 3)) & pic_cnt_en_0_0)
    picl_mask0 <= cat(
      picl_mask0_7_7, picl_mask0_6_6, picl_mask0_5_5, picl_mask0_4_4, picl_mask0_3_3, picl_mask0_2_2,
      picl_mask0_1_1, picl_mask0_0_0
    )
    picl_mask1_0_0 <= ((dffre_pcr1_q[5..3] == lit(0, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_1_1 <= ((dffre_pcr1_q[5..3] == lit(1, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_2_2 <= ((dffre_pcr1_q[5..3] == lit(2, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_3_3 <= ((dffre_pcr1_q[5..3] == lit(3, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_4_4 <= ((dffre_pcr1_q[5..3] == lit(4, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_5_5 <= ((dffre_pcr1_q[5..3] == lit(5, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_6_6 <= ((dffre_pcr1_q[5..3] == lit(6, width: 3)) & pic_cnt_en_1_1)
    picl_mask1_7_7 <= ((dffre_pcr1_q[5..3] == lit(7, width: 3)) & pic_cnt_en_1_1)
    picl_mask1 <= cat(
      picl_mask1_7_7, picl_mask1_6_6, picl_mask1_5_5, picl_mask1_4_4, picl_mask1_3_3, picl_mask1_2_2,
      picl_mask1_1_1, picl_mask1_0_0
    )
    picl_mask2_0_0 <= ((dffre_pcr2_q[5..3] == lit(0, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_1_1 <= ((dffre_pcr2_q[5..3] == lit(1, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_2_2 <= ((dffre_pcr2_q[5..3] == lit(2, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_3_3 <= ((dffre_pcr2_q[5..3] == lit(3, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_4_4 <= ((dffre_pcr2_q[5..3] == lit(4, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_5_5 <= ((dffre_pcr2_q[5..3] == lit(5, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_6_6 <= ((dffre_pcr2_q[5..3] == lit(6, width: 3)) & pic_cnt_en_2_2)
    picl_mask2_7_7 <= ((dffre_pcr2_q[5..3] == lit(7, width: 3)) & pic_cnt_en_2_2)
    picl_mask2 <= cat(
      picl_mask2_7_7, picl_mask2_6_6, picl_mask2_5_5, picl_mask2_4_4, picl_mask2_3_3, picl_mask2_2_2,
      picl_mask2_1_1, picl_mask2_0_0
    )
    picl_mask3_0_0 <= ((dffre_pcr3_q[5..3] == lit(0, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_1_1 <= ((dffre_pcr3_q[5..3] == lit(1, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_2_2 <= ((dffre_pcr3_q[5..3] == lit(2, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_3_3 <= ((dffre_pcr3_q[5..3] == lit(3, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_4_4 <= ((dffre_pcr3_q[5..3] == lit(4, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_5_5 <= ((dffre_pcr3_q[5..3] == lit(5, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_6_6 <= ((dffre_pcr3_q[5..3] == lit(6, width: 3)) & pic_cnt_en_3_3)
    picl_mask3_7_7 <= ((dffre_pcr3_q[5..3] == lit(7, width: 3)) & pic_cnt_en_3_3)
    picl_mask3 <= cat(
      picl_mask3_7_7, picl_mask3_6_6, picl_mask3_5_5, picl_mask3_4_4, picl_mask3_3_3, picl_mask3_2_2,
      picl_mask3_1_1, picl_mask3_0_0
    )
    pic_update_ctl_0_0 <= (~reduce_or(pic_update_sel_incr))
    pic_update_ctl_1_1 <= ((~pic_update_sel_incr[1]) & pic_update_sel_incr[0])
    pic_update_ctl_2_2 <= (pic_update_sel_incr[1] & (~pic_update_sel_incr[0]))
    pic_update_ctl_3_3 <= reduce_and(pic_update_sel_incr)
    pic_update_ctl <= cat(pic_update_ctl_3_3, pic_update_ctl_2_2, pic_update_ctl_1_1, pic_update_ctl_0_0)
    incr_evq_din_0_0 <= reduce_or((picl_mask0 & picl_event0))
    incr_evq_din_1_1 <= reduce_or((picl_mask1 & picl_event1))
    incr_evq_din_2_2 <= reduce_or((picl_mask2 & picl_event2))
    incr_evq_din_3_3 <= reduce_or((picl_mask3 & picl_event3))
    incr_evq_din <= cat(incr_evq_din_3_3, incr_evq_din_2_2, incr_evq_din_1_1, incr_evq_din_0_0)
    update_evq_sel_0_0 <= ((local_rst | pic_update_ctl_0_0) | incr_evq[0])
    update_evq_sel_1_1 <= ((local_rst | pic_update_ctl_1_1) | incr_evq[1])
    update_evq_sel_2_2 <= ((local_rst | pic_update_ctl_2_2) | incr_evq[2])
    update_evq_sel_3_3 <= ((local_rst | pic_update_ctl_3_3) | incr_evq[3])
    update_evq_sel <= cat(update_evq_sel_3_3, update_evq_sel_2_2, update_evq_sel_1_1, update_evq_sel_0_0)
    wsr_pic_sel_0_0 <= (wsr_thread_inst_g_0_0 & (pic_npriv_rw_g | pic_priv_rw_g))
    wsr_pic_sel_1_1 <= (wsr_thread_inst_g_1_1 & (pic_npriv_rw_g | pic_priv_rw_g))
    wsr_pic_sel_2_2 <= (wsr_thread_inst_g_2_2 & (pic_npriv_rw_g | pic_priv_rw_g))
    wsr_pic_sel_3_3 <= (wsr_thread_inst_g_3_3 & (pic_npriv_rw_g | pic_priv_rw_g))
    wsr_pic_sel <= cat(wsr_pic_sel_3_3, wsr_pic_sel_2_2, wsr_pic_sel_1_1, wsr_pic_sel_0_0)
    update_picl_sel_0_0 <= ((local_rst | pic_update_ctl_0_0) | wsr_pic_sel_0_0)
    update_picl_sel_1_1 <= ((local_rst | pic_update_ctl_1_1) | wsr_pic_sel_1_1)
    update_picl_sel_2_2 <= ((local_rst | pic_update_ctl_2_2) | wsr_pic_sel_2_2)
    update_picl_sel_3_3 <= ((local_rst | pic_update_ctl_3_3) | wsr_pic_sel_3_3)
    update_picl_sel <= cat(update_picl_sel_3_3, update_picl_sel_2_2, update_picl_sel_1_1, update_picl_sel_0_0)
    update_picl_wrap_en_0_0 <= (update_picl_sel_0_0 | wsr_pcr_sel_0_0)
    update_picl_wrap_en_1_1 <= (update_picl_sel_1_1 | wsr_pcr_sel_1_1)
    update_picl_wrap_en_2_2 <= (update_picl_sel_2_2 | wsr_pcr_sel_2_2)
    update_picl_wrap_en_3_3 <= (update_picl_sel_3_3 | wsr_pcr_sel_3_3)
    update_picl_wrap_en <= cat(
      update_picl_wrap_en_3_3, update_picl_wrap_en_2_2, update_picl_wrap_en_1_1,
      update_picl_wrap_en_0_0
    )
    incr_pich_0_0 <= ((pic_cnt_en_w2[0] & inst_vld_w2[0]) & ((~tlu_full_flush_pipe_w2) | tcc_inst_w2))
    incr_pich_1_1 <= ((pic_cnt_en_w2[1] & inst_vld_w2[1]) & ((~tlu_full_flush_pipe_w2) | tcc_inst_w2))
    incr_pich_2_2 <= ((pic_cnt_en_w2[2] & inst_vld_w2[2]) & ((~tlu_full_flush_pipe_w2) | tcc_inst_w2))
    incr_pich_3_3 <= ((pic_cnt_en_w2[3] & inst_vld_w2[3]) & ((~tlu_full_flush_pipe_w2) | tcc_inst_w2))
    incr_pich <= cat(incr_pich_3_3, incr_pich_2_2, incr_pich_1_1, incr_pich_0_0)
    pich_mux_sel_0_0 <= (pic_cnt_en_w2[0] & inst_vld_w2[0])
    pich_mux_sel_1_1 <= (pic_cnt_en_w2[1] & inst_vld_w2[1])
    pich_mux_sel_2_2 <= (pic_cnt_en_w2[2] & inst_vld_w2[2])
    pich_mux_sel_3_3 <= (pic_cnt_en_w2[3] & inst_vld_w2[3])
    pich_mux_sel <= cat(pich_mux_sel_3_3, pich_mux_sel_2_2, pich_mux_sel_1_1, pich_mux_sel_0_0)
    pich_wrap_flg_0_0 <= ((dffre_pich0_wrap_q ^ pich_cnt0[32]) & pic_cnt_en_w2[0])
    pich_wrap_flg_1_1 <= ((dffre_pich1_wrap_q ^ pich_cnt1[32]) & pic_cnt_en_w2[1])
    pich_wrap_flg_2_2 <= ((dffre_pich2_wrap_q ^ pich_cnt2[32]) & pic_cnt_en_w2[2])
    pich_wrap_flg_3_3 <= ((dffre_pich3_wrap_q ^ pich_cnt3[32]) & pic_cnt_en_w2[3])
    pich_wrap_flg <= cat(pich_wrap_flg_3_3, pich_wrap_flg_2_2, pich_wrap_flg_1_1, pich_wrap_flg_0_0)
    pich_fourbelow_din_0_0 <= (reduce_and(pich_cnt0[31..2]) & pic_cnt_en_w2[0])
    pich_fourbelow_din_1_1 <= (reduce_and(pich_cnt1[31..2]) & pic_cnt_en_w2[1])
    pich_fourbelow_din_2_2 <= (reduce_and(pich_cnt2[31..2]) & pic_cnt_en_w2[2])
    pich_fourbelow_din_3_3 <= (reduce_and(pich_cnt3[31..2]) & pic_cnt_en_w2[3])
    pich_fourbelow_din <= cat(
      pich_fourbelow_din_3_3, pich_fourbelow_din_2_2, pich_fourbelow_din_1_1, pich_fourbelow_din_0_0
    )
    pich_onebelow_flg_0_0 <= (((pich_fourbelow_flg[0] & pich_cnt0[1]) & pich_cnt0[0]) & pic_cnt_en_w2[0])
    pich_onebelow_flg_1_1 <= (((pich_fourbelow_flg[1] & pich_cnt1[1]) & pich_cnt1[0]) & pic_cnt_en_w2[1])
    pich_onebelow_flg_2_2 <= (((pich_fourbelow_flg[2] & pich_cnt2[1]) & pich_cnt2[0]) & pic_cnt_en_w2[2])
    pich_onebelow_flg_3_3 <= (((pich_fourbelow_flg[3] & pich_cnt3[1]) & pich_cnt3[0]) & pic_cnt_en_w2[3])
    pich_onebelow_flg <= cat(pich_onebelow_flg_3_3, pich_onebelow_flg_2_2, pich_onebelow_flg_1_1, pich_onebelow_flg_0_0)
    pich_twobelow_flg_0_0 <= (((pich_fourbelow_flg[0] & pich_cnt0[1]) & (~pich_cnt0[0])) & pic_cnt_en_w2[0])
    pich_twobelow_flg_1_1 <= (((pich_fourbelow_flg[1] & pich_cnt1[1]) & (~pich_cnt1[0])) & pic_cnt_en_w2[1])
    pich_twobelow_flg_2_2 <= (((pich_fourbelow_flg[2] & pich_cnt2[1]) & (~pich_cnt2[0])) & pic_cnt_en_w2[2])
    pich_twobelow_flg_3_3 <= (((pich_fourbelow_flg[3] & pich_cnt3[1]) & (~pich_cnt3[0])) & pic_cnt_en_w2[3])
    pich_twobelow_flg <= cat(pich_twobelow_flg_3_3, pich_twobelow_flg_2_2, pich_twobelow_flg_1_1, pich_twobelow_flg_0_0)
    pic_twobelow_e_0_0 <= mux(pich_mux_sel_0_0, ((pich_fourbelow_flg[0] & (~pich_cnt0[1])) & pich_cnt0[0]), ((pich_fourbelow_flg[0] & pich_cnt0[1]) & (~pich_cnt0[0])))
    pic_twobelow_e_1_1 <= mux(pich_mux_sel_1_1, ((pich_fourbelow_flg[1] & (~pich_cnt1[1])) & pich_cnt1[0]), ((pich_fourbelow_flg[1] & pich_cnt1[1]) & (~pich_cnt1[0])))
    pic_twobelow_e_2_2 <= mux(pich_mux_sel_2_2, ((pich_fourbelow_flg[2] & (~pich_cnt2[1])) & pich_cnt2[0]), ((pich_fourbelow_flg[2] & pich_cnt2[1]) & (~pich_cnt2[0])))
    pic_twobelow_e_3_3 <= mux(pich_mux_sel_3_3, ((pich_fourbelow_flg[3] & (~pich_cnt3[1])) & pich_cnt3[0]), ((pich_fourbelow_flg[3] & pich_cnt3[1]) & (~pich_cnt3[0])))
    pic_twobelow_e <= cat(pic_twobelow_e_3_3, pic_twobelow_e_2_2, pic_twobelow_e_1_1, pic_twobelow_e_0_0)
    pic_onebelow_e_0_0 <= mux(pich_mux_sel_0_0, ((pich_fourbelow_flg[0] & pich_cnt0[1]) & (~pich_cnt0[0])), ((pich_fourbelow_flg[0] & pich_cnt0[1]) & pich_cnt0[0]))
    pic_onebelow_e_1_1 <= mux(pich_mux_sel_1_1, ((pich_fourbelow_flg[1] & pich_cnt1[1]) & (~pich_cnt1[0])), ((pich_fourbelow_flg[1] & pich_cnt1[1]) & pich_cnt1[0]))
    pic_onebelow_e_2_2 <= mux(pich_mux_sel_2_2, ((pich_fourbelow_flg[2] & pich_cnt2[1]) & (~pich_cnt2[0])), ((pich_fourbelow_flg[2] & pich_cnt2[1]) & pich_cnt2[0]))
    pic_onebelow_e_3_3 <= mux(pich_mux_sel_3_3, ((pich_fourbelow_flg[3] & pich_cnt3[1]) & (~pich_cnt3[0])), ((pich_fourbelow_flg[3] & pich_cnt3[1]) & pich_cnt3[0]))
    pic_onebelow_e <= cat(pic_onebelow_e_3_3, pic_onebelow_e_2_2, pic_onebelow_e_1_1, pic_onebelow_e_0_0)
    pic_wrap_e_0_0 <= mux(pich_mux_sel_0_0, ((pich_fourbelow_flg[0] & pich_cnt0[1]) & pich_cnt0[0]), (dffre_pich0_wrap_q ^ pich_cnt0[32]))
    pic_wrap_e_1_1 <= mux(pich_mux_sel_1_1, ((pich_fourbelow_flg[1] & pich_cnt1[1]) & pich_cnt1[0]), (dffre_pich1_wrap_q ^ pich_cnt1[32]))
    pic_wrap_e_2_2 <= mux(pich_mux_sel_2_2, ((pich_fourbelow_flg[2] & pich_cnt2[1]) & pich_cnt2[0]), (dffre_pich2_wrap_q ^ pich_cnt2[32]))
    pic_wrap_e_3_3 <= mux(pich_mux_sel_3_3, ((pich_fourbelow_flg[3] & pich_cnt3[1]) & pich_cnt3[0]), (dffre_pich3_wrap_q ^ pich_cnt3[32]))
    pic_wrap_e <= cat(pic_wrap_e_3_3, pic_wrap_e_2_2, pic_wrap_e_1_1, pic_wrap_e_0_0)
    tlu_pcr_ut_0_0 <= dffre_pcr0_q[2]
    tlu_pcr_ut_1_1 <= dffre_pcr1_q[2]
    tlu_pcr_ut_2_2 <= dffre_pcr2_q[2]
    tlu_pcr_ut_3_3 <= dffre_pcr3_q[2]
    tlu_pcr_ut <= cat(tlu_pcr_ut_3_3, tlu_pcr_ut_2_2, tlu_pcr_ut_1_1, tlu_pcr_ut_0_0)
    tlu_pcr_st_0_0 <= dffre_pcr0_q[1]
    tlu_pcr_st_1_1 <= dffre_pcr1_q[1]
    tlu_pcr_st_2_2 <= dffre_pcr2_q[1]
    tlu_pcr_st_3_3 <= dffre_pcr3_q[1]
    tlu_pcr_st <= cat(tlu_pcr_st_3_3, tlu_pcr_st_2_2, tlu_pcr_st_1_1, tlu_pcr_st_0_0)
    update_pich_sel_0_0 <= ((local_rst | incr_pich_0_0) | wsr_pic_sel_0_0)
    update_pich_sel_1_1 <= ((local_rst | incr_pich_1_1) | wsr_pic_sel_1_1)
    update_pich_sel_2_2 <= ((local_rst | incr_pich_2_2) | wsr_pic_sel_2_2)
    update_pich_sel_3_3 <= ((local_rst | incr_pich_3_3) | wsr_pic_sel_3_3)
    update_pich_sel <= cat(update_pich_sel_3_3, update_pich_sel_2_2, update_pich_sel_1_1, update_pich_sel_0_0)
    update_pich_wrap_en_0_0 <= (update_pich_sel_0_0 | wsr_pcr_sel_0_0)
    update_pich_wrap_en_1_1 <= (update_pich_sel_1_1 | wsr_pcr_sel_1_1)
    update_pich_wrap_en_2_2 <= (update_pich_sel_2_2 | wsr_pcr_sel_2_2)
    update_pich_wrap_en_3_3 <= (update_pich_sel_3_3 | wsr_pcr_sel_3_3)
    update_pich_wrap_en <= cat(
      update_pich_wrap_en_3_3, update_pich_wrap_en_2_2, update_pich_wrap_en_1_1,
      update_pich_wrap_en_0_0
    )
    thread_rsel_d_0_0 <= (~reduce_or(ifu_tlu_thrid_d))
    thread_rsel_d_1_1 <= ((~ifu_tlu_thrid_d[1]) & ifu_tlu_thrid_d[0])
    thread_rsel_d_2_2 <= (ifu_tlu_thrid_d[1] & (~ifu_tlu_thrid_d[0]))
    thread_rsel_d <= cat(thread_rsel_d_2_2, thread_rsel_d_1_1, thread_rsel_d_0_0)
    rsr_data_sel_e_1_1 <= (~pcr_rw_e)
    rsr_data_sel_e <= cat(rsr_data_sel_e_1_1, pcr_rw_e)
    pib_picl_wrap_0_0 <= ((dffre_picl0_wrap_q ^ picl_cnt0[32]) & incr_evq[0])
    pib_picl_wrap_1_1 <= ((dffre_picl1_wrap_q ^ picl_cnt1[32]) & incr_evq[1])
    pib_picl_wrap_2_2 <= ((dffre_picl2_wrap_q ^ picl_cnt2[32]) & incr_evq[2])
    pib_picl_wrap_3_3 <= ((dffre_picl3_wrap_q ^ picl_cnt3[32]) & incr_evq[3])
    pib_picl_wrap <= cat(pib_picl_wrap_3_3, pib_picl_wrap_2_2, pib_picl_wrap_1_1, pib_picl_wrap_0_0)
    pcr0 <= cat(dffre_pcr0_pich_ovf_q, dffre_pcr0_picl_ovf_q, dffre_pcr0_q)
    picl_ovf_wdata_in <= cat(
      mux_pcr3_picl_ovf_dout, mux_pcr2_picl_ovf_dout, mux_pcr1_picl_ovf_dout, mux_pcr0_picl_ovf_dout
    )
    pich_ovf_wdata_in <= cat(
      mux_pcr3_pich_ovf_dout, mux_pcr2_pich_ovf_dout, mux_pcr1_pich_ovf_dout, mux_pcr0_pich_ovf_dout
    )
    pcr1 <= cat(dffre_pcr1_pich_ovf_q, dffre_pcr1_picl_ovf_q, dffre_pcr1_q)
    pcr2 <= cat(dffre_pcr2_pich_ovf_q, dffre_pcr2_picl_ovf_q, dffre_pcr2_q)
    pcr3 <= cat(dffre_pcr3_pich_ovf_q, dffre_pcr3_picl_ovf_q, dffre_pcr3_q)
    picl_cnt_wrap_datain <= cat(
      mux_picl_cnt_wrap_datain_3_dout, mux_picl_cnt_wrap_datain_2_dout,
      mux_picl_cnt_wrap_datain_1_dout, mux_picl_cnt_wrap_datain_0_dout
    )
    pich_cnt_wrap_datain <= cat(
      mux_pich_cnt_wrap_datain_3_dout, mux_pich_cnt_wrap_datain_2_dout,
      mux_pich_cnt_wrap_datain_1_dout, mux_pich_cnt_wrap_datain_0_dout
    )
    picl_cnt_wrap <= cat(dffre_picl3_wrap_q, dffre_picl2_wrap_q, dffre_picl1_wrap_q, dffre_picl0_wrap_q)
    pich_cnt_wrap <= cat(dffre_pich3_wrap_q, dffre_pich2_wrap_q, dffre_pich1_wrap_q, dffre_pich0_wrap_q)
    so <= lit(0, width: 1)
  end
end

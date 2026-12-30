# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_dcl.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_dcl.v:55 (fixed configuration)
class SparcIfuDcl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_dcl"
  end

  output :ifu_exu_kill_e
  output :ifu_exu_dontmv_regz0_e
  output :ifu_exu_dontmv_regz1_e
  output :ifu_exu_tcc_e
  output :ifu_exu_dbrinst_d
  output :ifu_ffu_mvcnd_m
  output :dcl_fcl_bcregz0_e
  output :dcl_fcl_bcregz1_e
  output :dtu_inst_anull_e
  output :dcl_swl_tcc_done_m
  output :dcl_imd_immdata_sel_simm13_d_l
  output :dcl_imd_immdata_sel_movcc_d_l
  output :dcl_imd_immdata_sel_sethi_d_l
  output :dcl_imd_immdata_sel_movr_d_l
  output :dcl_imd_broff_sel_call_d_l
  output :dcl_imd_broff_sel_br_d_l
  output :dcl_imd_broff_sel_bcc_d_l
  output :dcl_imd_broff_sel_bpcc_d_l
  output :dcl_imd_immbr_sel_br_d
  output :so
  input :rclk
  input :se
  input :si
  input :dtu_reset
  input :exu_ifu_cc_d, width: 8
  input :fcl_dcl_regz_e
  input :exu_ifu_regn_e
  input :ffu_ifu_cc_w2, width: 8
  input :ffu_ifu_cc_vld_w2, width: 4
  input :tlu_ifu_flush_pipe_w
  input :swl_dcl_thr_d, width: 4
  input :swl_dcl_thr_w2, width: 4
  input :imd_dcl_brcond_d, width: 4
  input :imd_dcl_mvcond_d, width: 8
  input :fdp_dcl_op_s, width: 2
  input :fdp_dcl_op3_s, width: 6
  input :imd_dcl_abit_d
  input :dec_dcl_cctype_d, width: 3
  input :dtu_dcl_opf2_d
  input :fcl_dtu_inst_vld_e
  input :fcl_dtu_intr_vld_e
  input :ifu_tlu_flush_w

  wire :cc_breval_e, width: 8
  wire :fp_breval_d, width: 8
  wire :abit_e
  wire :cond_brtaken_e
  wire :anull_all
  wire :anull_ubr
  wire :anull_cbr
  wire :anull_next_e, width: 4
  wire :anull_e, width: 4
  wire :thr_anull_d, width: 4
  wire :inst_anull_d
  wire :inst_anull_e
  wire :flush_abit, width: 4
  wire :all_flush_w
  wire :all_flush_w2
  wire :br_always_e
  wire :sel_movcc
  wire :sel_movr
  wire :br_cond_e, width: 4
  wire :br_cond_d, width: 4
  wire :thr_vld_e, width: 4
  wire :ls_brcond_d, width: 4
  wire :ls_brcond_e, width: 4
  wire :ccfp_sel, width: 2
  wire :cc_e, width: 4
  wire :curr_fcc_d, width: 2
  wire :fcc_d, width: 8
  wire :t0_fcc_d, width: 8
  wire :t1_fcc_d, width: 8
  wire :t2_fcc_d, width: 8
  wire :t3_fcc_d, width: 8
  wire :t0_fcc_nxt, width: 8
  wire :t1_fcc_nxt, width: 8
  wire :t2_fcc_nxt, width: 8
  wire :t3_fcc_nxt, width: 8
  wire :use_fcc0_d
  wire :use_fcc1_d
  wire :use_fcc2_d
  wire :use_fcc3_d
  wire :thr_e, width: 4
  wire :thr_dec_d, width: 4
  wire :op_d, width: 2
  wire :op3_d, width: 6
  wire :use_xcc_d
  wire :ltz_e
  wire :cc_eval0
  wire :cc_eval1
  wire :fp_eval0_d
  wire :fp_eval1_d
  wire :fp_eval_d
  wire :fp_eval_e
  wire :r_eval1
  wire :r_eval0
  wire :ccfp_eval
  wire :ccbr_taken_e
  wire :mvbr_sel_br_d
  wire :cc_mvbr_d
  wire :cc_mvbr_e
  wire :fpcond_mvbr_d
  wire :fpcond_mvbr_e
  wire :call_inst_e
  wire :call_inst_d
  wire :dbr_inst_d
  wire :dbr_inst_e
  wire :ibr_inst_d
  wire :ibr_inst_e
  wire :mov_inst_d
  wire :mov_inst_e
  wire :tcc_done_e
  wire :tcc_inst_d
  wire :tcc_inst_e
  wire :clk
  wire :temp0
  wire :temp1
  wire :cond_brtaken_e_l
  wire :opreg_si, width: 2
  wire :op3_reg_si, width: 6
  wire :abite_reg_si
  wire :thre_reg_si, width: 4
  wire :call_inste_reg_si
  wire :dbr_inste_reg_si
  wire :ibr_inste_reg_si
  wire :mov_inste_reg_si
  wire :tcc_inste_reg_si
  wire :fcc_mux_dout, width: 2
  wire :fcc_mux_in0, width: 2
  wire :fcc_mux_in1, width: 2
  wire :fcc_mux_in2, width: 2
  wire :fcc_mux_in3, width: 2
  wire :fpbr_reg_si
  wire :UZsize_ccreg0_e_q
  wire :UZsize_ccreg0_e_d0
  wire :UZsize_ccreg0_e_d1
  wire :UZsize_ccreg0_e_sd
  wire :UZsize_ccreg1_e_q
  wire :UZsize_ccreg1_e_d0
  wire :UZsize_ccreg1_e_d1
  wire :UZsize_ccreg1_e_sd
  wire :UZsize_ccreg2_e_q
  wire :UZsize_ccreg2_e_d0
  wire :UZsize_ccreg2_e_d1
  wire :UZsize_ccreg2_e_sd
  wire :UZsize_ccreg3_e_q
  wire :UZsize_ccreg3_e_d0
  wire :UZsize_ccreg3_e_d1
  wire :UZsize_ccreg3_e_sd
  wire :brcond_mux_in1, width: 4
  wire :brcond_mux_in2, width: 4
  wire :brcond_e_reg_si, width: 4
  wire :lsbrc_e_reg_si, width: 4
  wire :fpev_ff_si
  wire :regcc_ff_si
  wire :fpcond_ff_si
  wire :tccm_ff_si
  wire :flshw2_ff_si
  wire :anull_ff_si, width: 4
  wire :ina_ff_si
  wire :t0_fcc_mux_dout, width: 8
  wire :t0_fcc_mux_sel0
  wire :t0_fcc_mux_sel1
  wire :t0_fcc_reg_q, width: 8
  wire :t0_fcc_reg_si, width: 8
  wire :t1_fcc_mux_dout, width: 8
  wire :t1_fcc_mux_sel0
  wire :t1_fcc_mux_sel1
  wire :t2_fcc_mux_dout, width: 8
  wire :t2_fcc_mux_sel0
  wire :t2_fcc_mux_sel1
  wire :t3_fcc_mux_dout, width: 8
  wire :t3_fcc_mux_sel0
  wire :t3_fcc_mux_sel1
  wire :t1_fcc_reg_q, width: 8
  wire :t1_fcc_reg_si, width: 8
  wire :t2_fcc_reg_q, width: 8
  wire :t2_fcc_reg_si, width: 8
  wire :t3_fcc_reg_q, width: 8
  wire :t3_fcc_reg_si, width: 8
  wire :fcc0d_mx_dout, width: 8
  wire :fcc0d_mx_sel0
  wire :fcc0d_mx_sel1
  wire :fcc0d_mx_sel2
  wire :fcc0d_mx_sel3
  wire :ls_brcond_d_0_0
  wire :ls_brcond_d_1_1
  wire :ls_brcond_d_2_2
  wire :ls_brcond_d_3_3
  wire :cc_breval_e_1_1
  wire :cc_breval_e_2_2
  wire :cc_breval_e_4_4
  wire :cc_breval_e_5_5
  wire :cc_breval_e_6_6
  wire :cc_breval_e_7_7
  wire :fp_breval_d_1_1
  wire :fp_breval_d_2_2
  wire :fp_breval_d_3_3
  wire :fp_breval_d_4_4
  wire :fp_breval_d_5_5
  wire :fp_breval_d_6_6
  wire :fp_breval_d_7_7
  wire :ccfp_sel_0_0
  wire :ccfp_sel_1_1
  wire :thr_dec_d_0_0
  wire :thr_dec_d_3_1, width: 3

  instance :opreg, DffS76, SIZE: 2
  port :fdp_dcl_op_s => [:opreg, :din]
  port :clk => [:opreg, :clk]
  port [:opreg, :q] => :op_d
  port :se => [:opreg, :se]
  port :opreg_si => [:opreg, :si]

  instance :op3_reg, DffS98, SIZE: 6
  port :fdp_dcl_op3_s => [:op3_reg, :din]
  port :clk => [:op3_reg, :clk]
  port [:op3_reg, :q] => :op3_d
  port :se => [:op3_reg, :se]
  port :op3_reg_si => [:op3_reg, :si]

  instance :abite_reg, DffS0, SIZE: 1
  port :imd_dcl_abit_d => [:abite_reg, :din]
  port :clk => [:abite_reg, :clk]
  port [:abite_reg, :q] => :abit_e
  port :se => [:abite_reg, :se]
  port :abite_reg_si => [:abite_reg, :si]

  instance :thre_reg, DffS73, SIZE: 4
  port :swl_dcl_thr_d => [:thre_reg, :din]
  port :clk => [:thre_reg, :clk]
  port [:thre_reg, :q] => :thr_e
  port :se => [:thre_reg, :se]
  port :thre_reg_si => [:thre_reg, :si]

  instance :call_inste_reg, DffS0, SIZE: 1
  port :call_inst_d => [:call_inste_reg, :din]
  port :clk => [:call_inste_reg, :clk]
  port [:call_inste_reg, :q] => :call_inst_e
  port :se => [:call_inste_reg, :se]
  port :call_inste_reg_si => [:call_inste_reg, :si]

  instance :dbr_inste_reg, DffS0, SIZE: 1
  port :dbr_inst_d => [:dbr_inste_reg, :din]
  port :clk => [:dbr_inste_reg, :clk]
  port [:dbr_inste_reg, :q] => :dbr_inst_e
  port :se => [:dbr_inste_reg, :se]
  port :dbr_inste_reg_si => [:dbr_inste_reg, :si]

  instance :ibr_inste_reg, DffS0, SIZE: 1
  port :ibr_inst_d => [:ibr_inste_reg, :din]
  port :clk => [:ibr_inste_reg, :clk]
  port [:ibr_inste_reg, :q] => :ibr_inst_e
  port :se => [:ibr_inste_reg, :se]
  port :ibr_inste_reg_si => [:ibr_inste_reg, :si]

  instance :mov_inste_reg, DffS0, SIZE: 1
  port :mov_inst_d => [:mov_inste_reg, :din]
  port :clk => [:mov_inste_reg, :clk]
  port [:mov_inste_reg, :q] => :mov_inst_e
  port :se => [:mov_inste_reg, :se]
  port :mov_inste_reg_si => [:mov_inste_reg, :si]

  instance :tcc_inste_reg, DffS0, SIZE: 1
  port :tcc_inst_d => [:tcc_inste_reg, :din]
  port :clk => [:tcc_inste_reg, :clk]
  port [:tcc_inste_reg, :q] => :tcc_inst_e
  port :se => [:tcc_inste_reg, :se]
  port :tcc_inste_reg_si => [:tcc_inste_reg, :si]

  instance :fcc_mux, Mux4ds90, SIZE: 2
  port [:fcc_mux, :dout] => :fcc_mux_dout
  port :fcc_mux_in0 => [:fcc_mux, :in0]
  port :fcc_mux_in1 => [:fcc_mux, :in1]
  port :fcc_mux_in2 => [:fcc_mux, :in2]
  port :fcc_mux_in3 => [:fcc_mux, :in3]
  port :use_fcc0_d => [:fcc_mux, :sel0]
  port :use_fcc1_d => [:fcc_mux, :sel1]
  port :use_fcc2_d => [:fcc_mux, :sel2]
  port :use_fcc3_d => [:fcc_mux, :sel3]

  instance :fpbr_reg, DffS0, SIZE: 1
  port :fpcond_mvbr_d => [:fpbr_reg, :din]
  port :clk => [:fpbr_reg, :clk]
  port [:fpbr_reg, :q] => :fpcond_mvbr_e
  port :se => [:fpbr_reg, :se]
  port :fpbr_reg_si => [:fpbr_reg, :si]

  instance :UZsize_ccreg0_e, BwU1Soffm24x
  port [:UZsize_ccreg0_e, :q] => :UZsize_ccreg0_e_q
  port :clk => [:UZsize_ccreg0_e, :ck]
  port :UZsize_ccreg0_e_d0 => [:UZsize_ccreg0_e, :d0]
  port :UZsize_ccreg0_e_d1 => [:UZsize_ccreg0_e, :d1]
  port :use_xcc_d => [:UZsize_ccreg0_e, :s]
  port :se => [:UZsize_ccreg0_e, :se]
  port :UZsize_ccreg0_e_sd => [:UZsize_ccreg0_e, :sd]

  instance :UZsize_ccreg1_e, BwU1Soffm24x
  port [:UZsize_ccreg1_e, :q] => :UZsize_ccreg1_e_q
  port :clk => [:UZsize_ccreg1_e, :ck]
  port :UZsize_ccreg1_e_d0 => [:UZsize_ccreg1_e, :d0]
  port :UZsize_ccreg1_e_d1 => [:UZsize_ccreg1_e, :d1]
  port :use_xcc_d => [:UZsize_ccreg1_e, :s]
  port :se => [:UZsize_ccreg1_e, :se]
  port :UZsize_ccreg1_e_sd => [:UZsize_ccreg1_e, :sd]

  instance :UZsize_ccreg2_e, BwU1Soffm24x
  port [:UZsize_ccreg2_e, :q] => :UZsize_ccreg2_e_q
  port :clk => [:UZsize_ccreg2_e, :ck]
  port :UZsize_ccreg2_e_d0 => [:UZsize_ccreg2_e, :d0]
  port :UZsize_ccreg2_e_d1 => [:UZsize_ccreg2_e, :d1]
  port :use_xcc_d => [:UZsize_ccreg2_e, :s]
  port :se => [:UZsize_ccreg2_e, :se]
  port :UZsize_ccreg2_e_sd => [:UZsize_ccreg2_e, :sd]

  instance :UZsize_ccreg3_e, BwU1Soffm24x
  port [:UZsize_ccreg3_e, :q] => :UZsize_ccreg3_e_q
  port :clk => [:UZsize_ccreg3_e, :ck]
  port :UZsize_ccreg3_e_d0 => [:UZsize_ccreg3_e, :d0]
  port :UZsize_ccreg3_e_d1 => [:UZsize_ccreg3_e, :d1]
  port :use_xcc_d => [:UZsize_ccreg3_e, :s]
  port :se => [:UZsize_ccreg3_e, :se]
  port :UZsize_ccreg3_e_sd => [:UZsize_ccreg3_e, :sd]

  instance :brcond_mux, Mux3ds92, SIZE: 4
  port [:brcond_mux, :dout] => :br_cond_d
  port :imd_dcl_brcond_d => [:brcond_mux, :in0]
  port :brcond_mux_in1 => [:brcond_mux, :in1]
  port :brcond_mux_in2 => [:brcond_mux, :in2]
  port :mvbr_sel_br_d => [:brcond_mux, :sel0]
  port :sel_movcc => [:brcond_mux, :sel1]
  port :sel_movr => [:brcond_mux, :sel2]

  instance :brcond_e_reg, DffS73, SIZE: 4
  port :br_cond_d => [:brcond_e_reg, :din]
  port :clk => [:brcond_e_reg, :clk]
  port [:brcond_e_reg, :q] => :br_cond_e
  port :se => [:brcond_e_reg, :se]
  port :brcond_e_reg_si => [:brcond_e_reg, :si]

  instance :lsbrc_e_reg, DffS73, SIZE: 4
  port :ls_brcond_d => [:lsbrc_e_reg, :din]
  port :clk => [:lsbrc_e_reg, :clk]
  port [:lsbrc_e_reg, :q] => :ls_brcond_e
  port :se => [:lsbrc_e_reg, :se]
  port :lsbrc_e_reg_si => [:lsbrc_e_reg, :si]

  instance :fpev_ff, DffS0, SIZE: 1
  port :fp_eval_d => [:fpev_ff, :din]
  port :clk => [:fpev_ff, :clk]
  port [:fpev_ff, :q] => :fp_eval_e
  port :se => [:fpev_ff, :se]
  port :fpev_ff_si => [:fpev_ff, :si]

  instance :regcc_ff, DffS0, SIZE: 1
  port :cc_mvbr_d => [:regcc_ff, :din]
  port :clk => [:regcc_ff, :clk]
  port [:regcc_ff, :q] => :cc_mvbr_e
  port :se => [:regcc_ff, :se]
  port :regcc_ff_si => [:regcc_ff, :si]

  instance :UZsize_cbtmux, BwU1Muxi216x
  port [:UZsize_cbtmux, :z] => :cond_brtaken_e_l
  port :temp0 => [:UZsize_cbtmux, :d0]
  port :temp1 => [:UZsize_cbtmux, :d1]
  port :fcl_dcl_regz_e => [:UZsize_cbtmux, :s]

  instance :UZsize_cbtinv, BwU1Inv20x
  port [:UZsize_cbtinv, :z] => :cond_brtaken_e
  port :cond_brtaken_e_l => [:UZsize_cbtinv, :a]

  instance :fpcond_ff, DffS0, SIZE: 1
  port :cond_brtaken_e => [:fpcond_ff, :din]
  port :clk => [:fpcond_ff, :clk]
  port [:fpcond_ff, :q] => :ifu_ffu_mvcnd_m
  port :se => [:fpcond_ff, :se]
  port :fpcond_ff_si => [:fpcond_ff, :si]

  instance :tccm_ff, DffS0, SIZE: 1
  port :tcc_done_e => [:tccm_ff, :din]
  port :clk => [:tccm_ff, :clk]
  port [:tccm_ff, :q] => :dcl_swl_tcc_done_m
  port :se => [:tccm_ff, :se]
  port :tccm_ff_si => [:tccm_ff, :si]

  instance :flshw2_ff, DffS0, SIZE: 1
  port :all_flush_w => [:flshw2_ff, :din]
  port :clk => [:flshw2_ff, :clk]
  port [:flshw2_ff, :q] => :all_flush_w2
  port :se => [:flshw2_ff, :se]
  port :flshw2_ff_si => [:flshw2_ff, :si]

  instance :anull_ff, DffrS247, SIZE: 4
  port :anull_next_e => [:anull_ff, :din]
  port :clk => [:anull_ff, :clk]
  port :dtu_reset => [:anull_ff, :rst]
  port [:anull_ff, :q] => :anull_e
  port :se => [:anull_ff, :se]
  port :anull_ff_si => [:anull_ff, :si]

  instance :ina_ff, DffS0, SIZE: 1
  port :inst_anull_d => [:ina_ff, :din]
  port :clk => [:ina_ff, :clk]
  port [:ina_ff, :q] => :inst_anull_e
  port :se => [:ina_ff, :se]
  port :ina_ff_si => [:ina_ff, :si]

  instance :t0_fcc_mux, Mux2ds121, SIZE: 8
  port [:t0_fcc_mux, :dout] => :t0_fcc_mux_dout
  port :t0_fcc_d => [:t0_fcc_mux, :in0]
  port :ffu_ifu_cc_w2 => [:t0_fcc_mux, :in1]
  port :t0_fcc_mux_sel0 => [:t0_fcc_mux, :sel0]
  port :t0_fcc_mux_sel1 => [:t0_fcc_mux, :sel1]

  instance :t0_fcc_reg, DffrS249, SIZE: 8
  port :t0_fcc_nxt => [:t0_fcc_reg, :din]
  port :clk => [:t0_fcc_reg, :clk]
  port :dtu_reset => [:t0_fcc_reg, :rst]
  port [:t0_fcc_reg, :q] => :t0_fcc_reg_q
  port :se => [:t0_fcc_reg, :se]
  port :t0_fcc_reg_si => [:t0_fcc_reg, :si]

  instance :t1_fcc_mux, Mux2ds121, SIZE: 8
  port [:t1_fcc_mux, :dout] => :t1_fcc_mux_dout
  port :t1_fcc_d => [:t1_fcc_mux, :in0]
  port :ffu_ifu_cc_w2 => [:t1_fcc_mux, :in1]
  port :t1_fcc_mux_sel0 => [:t1_fcc_mux, :sel0]
  port :t1_fcc_mux_sel1 => [:t1_fcc_mux, :sel1]

  instance :t2_fcc_mux, Mux2ds121, SIZE: 8
  port [:t2_fcc_mux, :dout] => :t2_fcc_mux_dout
  port :t2_fcc_d => [:t2_fcc_mux, :in0]
  port :ffu_ifu_cc_w2 => [:t2_fcc_mux, :in1]
  port :t2_fcc_mux_sel0 => [:t2_fcc_mux, :sel0]
  port :t2_fcc_mux_sel1 => [:t2_fcc_mux, :sel1]

  instance :t3_fcc_mux, Mux2ds121, SIZE: 8
  port [:t3_fcc_mux, :dout] => :t3_fcc_mux_dout
  port :t3_fcc_d => [:t3_fcc_mux, :in0]
  port :ffu_ifu_cc_w2 => [:t3_fcc_mux, :in1]
  port :t3_fcc_mux_sel0 => [:t3_fcc_mux, :sel0]
  port :t3_fcc_mux_sel1 => [:t3_fcc_mux, :sel1]

  instance :t1_fcc_reg, DffrS249, SIZE: 8
  port :t1_fcc_nxt => [:t1_fcc_reg, :din]
  port :clk => [:t1_fcc_reg, :clk]
  port :dtu_reset => [:t1_fcc_reg, :rst]
  port [:t1_fcc_reg, :q] => :t1_fcc_reg_q
  port :se => [:t1_fcc_reg, :se]
  port :t1_fcc_reg_si => [:t1_fcc_reg, :si]

  instance :t2_fcc_reg, DffrS249, SIZE: 8
  port :t2_fcc_nxt => [:t2_fcc_reg, :din]
  port :clk => [:t2_fcc_reg, :clk]
  port :dtu_reset => [:t2_fcc_reg, :rst]
  port [:t2_fcc_reg, :q] => :t2_fcc_reg_q
  port :se => [:t2_fcc_reg, :se]
  port :t2_fcc_reg_si => [:t2_fcc_reg, :si]

  instance :t3_fcc_reg, DffrS249, SIZE: 8
  port :t3_fcc_nxt => [:t3_fcc_reg, :din]
  port :clk => [:t3_fcc_reg, :clk]
  port :dtu_reset => [:t3_fcc_reg, :rst]
  port [:t3_fcc_reg, :q] => :t3_fcc_reg_q
  port :se => [:t3_fcc_reg, :se]
  port :t3_fcc_reg_si => [:t3_fcc_reg, :si]

  instance :fcc0d_mx, Mux4ds139, SIZE: 8
  port [:fcc0d_mx, :dout] => :fcc0d_mx_dout
  port :t0_fcc_d => [:fcc0d_mx, :in0]
  port :t1_fcc_d => [:fcc0d_mx, :in1]
  port :t2_fcc_d => [:fcc0d_mx, :in2]
  port :t3_fcc_d => [:fcc0d_mx, :in3]
  port :fcc0d_mx_sel0 => [:fcc0d_mx, :sel0]
  port :fcc0d_mx_sel1 => [:fcc0d_mx, :sel1]
  port :fcc0d_mx_sel2 => [:fcc0d_mx, :sel2]
  port :fcc0d_mx_sel3 => [:fcc0d_mx, :sel3]

  behavior do
    clk <= rclk
    dcl_imd_immdata_sel_movcc_d_l <= (~((((op_d[1] & op3_d[5]) & (~op3_d[4])) & op3_d[3]) & (~op3_d[0])))
    dcl_imd_immdata_sel_movr_d_l <= (~((((op_d[1] & op3_d[5]) & op3_d[3]) & op3_d[1]) & op3_d[0]))
    dcl_imd_immdata_sel_sethi_d_l <= op_d[1]
    _dcl_imd_immdata_sel_simm13_d_l_1 = ((dcl_imd_immdata_sel_movcc_d_l & dcl_imd_immdata_sel_movr_d_l) & dcl_imd_immdata_sel_sethi_d_l)
    dcl_imd_immdata_sel_simm13_d_l <= (~_dcl_imd_immdata_sel_simm13_d_l_1)
    dcl_imd_broff_sel_call_d_l <= (~op_d[0])
    dcl_imd_broff_sel_br_d_l <= (~(((~op_d[0]) & op3_d[4]) & op3_d[3]))
    dcl_imd_broff_sel_bcc_d_l <= (~(((~op_d[0]) & op3_d[4]) & (~op3_d[3])))
    dcl_imd_broff_sel_bpcc_d_l <= (~((~op_d[0]) & (~op3_d[4])))
    call_inst_d <= ((~op_d[1]) & op_d[0])
    dbr_inst_d <= ((~op_d[1]) & ((op_d[0] | op3_d[4]) | op3_d[3]))
    dcl_imd_immbr_sel_br_d <= dbr_inst_d
    ifu_exu_dbrinst_d <= (~op_d[1])
    ibr_inst_d <= ((((((op_d[1] & (~op_d[0])) & op3_d[5]) & op3_d[4]) & op3_d[3]) & (~op3_d[2])) & (~op3_d[1]))
    mov_inst_d <= ((((((op_d[1] & (~op_d[0])) & op3_d[5]) & (~op3_d[4])) & op3_d[3]) & op3_d[2]) & (((~op3_d[1]) & (~op3_d[0])) | (op3_d[1] & op3_d[0])))
    tcc_inst_d <= (((((((op_d[1] & (~op_d[0])) & op3_d[5]) & op3_d[4]) & op3_d[3]) & (~op3_d[2])) & op3_d[1]) & (~op3_d[0]))
    mvbr_sel_br_d <= (((~op_d[1]) & (~op_d[0])) | (((op3_d[3] & (~op3_d[2])) & op3_d[1]) & (~op3_d[0])))
    _cc_mvbr_d_2 = (((((((op_d[1] & (~op_d[0])) & op3_d[5]) & (~op3_d[4])) & op3_d[3]) & op3_d[2]) & op3_d[1]) & op3_d[0])
    _cc_mvbr_d_3 = (((((((op_d[1] & (~op_d[0])) & op3_d[5]) & op3_d[4]) & (~op3_d[3])) & op3_d[2]) & (~op3_d[1])) & op3_d[0])
    _cc_mvbr_d_4 = ((((((~op_d[1]) & (~op_d[0])) & op3_d[4]) & op3_d[3]) | _cc_mvbr_d_2) | (_cc_mvbr_d_3 & dtu_dcl_opf2_d))
    cc_mvbr_d <= (~_cc_mvbr_d_4)
    use_fcc0_d <= ((~dec_dcl_cctype_d[1]) & (~dec_dcl_cctype_d[0]))
    use_fcc1_d <= ((~dec_dcl_cctype_d[1]) & dec_dcl_cctype_d[0])
    use_fcc2_d <= (dec_dcl_cctype_d[1] & (~dec_dcl_cctype_d[0]))
    use_fcc3_d <= (dec_dcl_cctype_d[1] & dec_dcl_cctype_d[0])
    use_xcc_d <= dec_dcl_cctype_d[1]
    fpcond_mvbr_d <= ((~dec_dcl_cctype_d[2]) & (~tcc_inst_d))
    sel_movcc <= ((~mvbr_sel_br_d) & cc_mvbr_d)
    sel_movr <= ((~mvbr_sel_br_d) & (~cc_mvbr_d))
    ltz_e <= (self.UZsize_ccreg3_e_q ^ self.UZsize_ccreg1_e_q)
    _cc_eval0_5 = (((lit(0, width: 1) & ls_brcond_e[0]) | (cc_breval_e_1_1 & ls_brcond_e[1])) | (cc_breval_e_2_2 & ls_brcond_e[2]))
    cc_eval0 <= (_cc_eval0_5 | (ltz_e & ls_brcond_e[3]))
    _cc_eval1_6 = (((cc_breval_e_4_4 & ls_brcond_e[0]) | (cc_breval_e_5_5 & ls_brcond_e[1])) | (cc_breval_e_6_6 & ls_brcond_e[2]))
    cc_eval1 <= (_cc_eval1_6 | (cc_breval_e_7_7 & ls_brcond_e[3]))
    _fp_eval0_d_7 = (((lit(0, width: 1) & ls_brcond_d_0_0) | (fp_breval_d_1_1 & ls_brcond_d_1_1)) | (fp_breval_d_2_2 & ls_brcond_d_2_2))
    fp_eval0_d <= (_fp_eval0_d_7 | (fp_breval_d_3_3 & ls_brcond_d_3_3))
    _fp_eval1_d_8 = (((fp_breval_d_4_4 & ls_brcond_d_0_0) | (fp_breval_d_5_5 & ls_brcond_d_1_1)) | (fp_breval_d_6_6 & ls_brcond_d_2_2))
    fp_eval1_d <= (_fp_eval1_d_8 | (fp_breval_d_7_7 & ls_brcond_d_3_3))
    fp_eval_d <= mux(br_cond_d[2], fp_eval1_d, fp_eval0_d)
    ccfp_eval <= (((ccfp_sel_0_0 & cc_eval0) | (ccfp_sel_1_1 & cc_eval1)) | (fpcond_mvbr_e & fp_eval_e))
    ccbr_taken_e <= mux(ccfp_eval, (cc_mvbr_e & (~br_cond_e[3])), (cc_mvbr_e & br_cond_e[3]))
    br_always_e <= (((((~br_cond_e[0]) & (~br_cond_e[1])) & (~br_cond_e[2])) & br_cond_e[3]) & cc_mvbr_e)
    r_eval1 <= mux(exu_ifu_regn_e, ((~br_cond_e[2]) & (~cc_mvbr_e)), (((br_cond_e[1] & br_cond_e[0]) ^ (~br_cond_e[2])) & (~cc_mvbr_e)))
    r_eval0 <= mux(exu_ifu_regn_e, ((br_cond_e[1] ^ br_cond_e[2]) & (~cc_mvbr_e)), (br_cond_e[2] & (~cc_mvbr_e)))
    temp0 <= (r_eval0 | ccbr_taken_e)
    temp1 <= (r_eval1 | ccbr_taken_e)
    dcl_fcl_bcregz0_e <= ((((temp0 & dbr_inst_e) | ibr_inst_e) | call_inst_e) & (~dtu_inst_anull_e))
    dcl_fcl_bcregz1_e <= ((((temp1 & dbr_inst_e) | ibr_inst_e) | call_inst_e) & (~dtu_inst_anull_e))
    ifu_exu_dontmv_regz0_e <= ((~temp0) & mov_inst_e)
    ifu_exu_dontmv_regz1_e <= ((~temp1) & mov_inst_e)
    ifu_exu_kill_e <= dtu_inst_anull_e
    ifu_exu_tcc_e <= ((((~dtu_inst_anull_e) & tcc_inst_e) & ccbr_taken_e) & fcl_dtu_inst_vld_e)
    tcc_done_e <= ((((~dtu_inst_anull_e) & tcc_inst_e) & (~ccbr_taken_e)) & fcl_dtu_inst_vld_e)
    anull_cbr <= (((abit_e & dbr_inst_e) & (~br_always_e)) & (~call_inst_e))
    anull_ubr <= (((abit_e & dbr_inst_e) & br_always_e) & (~call_inst_e))
    anull_all <= (anull_ubr | (anull_cbr & (~cond_brtaken_e)))
    thr_vld_e <= (thr_e & fcl_dtu_inst_vld_e.replicate(4))
    all_flush_w <= (tlu_ifu_flush_pipe_w | ifu_tlu_flush_w)
    flush_abit <= (swl_dcl_thr_w2 & all_flush_w2.replicate(4))
    _anull_next_e_9 = ((((~anull_e) & anull_all.replicate(4)) & thr_vld_e) | (anull_e & (~(thr_e & (fcl_dtu_inst_vld_e | fcl_dtu_intr_vld_e).replicate(4)))))
    anull_next_e <= (_anull_next_e_9 & (~flush_abit))
    thr_anull_d <= (swl_dcl_thr_d & anull_next_e)
    inst_anull_d <= reduce_or(thr_anull_d)
    dtu_inst_anull_e <= inst_anull_e
    opreg_si <= lit(0, width: 2)
    op3_reg_si <= lit(0, width: 6)
    abite_reg_si <= lit(0, width: 1)
    thre_reg_si <= lit(0, width: 4)
    call_inste_reg_si <= lit(0, width: 1)
    dbr_inste_reg_si <= lit(0, width: 1)
    ibr_inste_reg_si <= lit(0, width: 1)
    mov_inste_reg_si <= lit(0, width: 1)
    tcc_inste_reg_si <= lit(0, width: 1)
    curr_fcc_d <= fcc_mux_dout
    fcc_mux_in0 <= fcc_d[1..0]
    fcc_mux_in1 <= fcc_d[3..2]
    fcc_mux_in2 <= fcc_d[5..4]
    fcc_mux_in3 <= fcc_d[7..6]
    fpbr_reg_si <= lit(0, width: 1)
    self.UZsize_ccreg0_e_d0 <= exu_ifu_cc_d[0]
    self.UZsize_ccreg0_e_d1 <= exu_ifu_cc_d[4]
    self.UZsize_ccreg0_e_sd <= lit(0, width: 1)
    self.UZsize_ccreg1_e_d0 <= exu_ifu_cc_d[1]
    self.UZsize_ccreg1_e_d1 <= exu_ifu_cc_d[5]
    self.UZsize_ccreg1_e_sd <= lit(0, width: 1)
    self.UZsize_ccreg2_e_d0 <= exu_ifu_cc_d[2]
    self.UZsize_ccreg2_e_d1 <= exu_ifu_cc_d[6]
    self.UZsize_ccreg2_e_sd <= lit(0, width: 1)
    self.UZsize_ccreg3_e_d0 <= exu_ifu_cc_d[3]
    self.UZsize_ccreg3_e_d1 <= exu_ifu_cc_d[7]
    self.UZsize_ccreg3_e_sd <= lit(0, width: 1)
    brcond_mux_in1 <= imd_dcl_mvcond_d[7..4]
    brcond_mux_in2 <= imd_dcl_mvcond_d[3..0]
    brcond_e_reg_si <= lit(0, width: 4)
    lsbrc_e_reg_si <= lit(0, width: 4)
    fpev_ff_si <= lit(0, width: 1)
    regcc_ff_si <= lit(0, width: 1)
    fpcond_ff_si <= lit(0, width: 1)
    tccm_ff_si <= lit(0, width: 1)
    flshw2_ff_si <= lit(0, width: 1)
    anull_ff_si <= lit(0, width: 4)
    ina_ff_si <= lit(0, width: 1)
    t0_fcc_nxt <= t0_fcc_mux_dout
    t0_fcc_mux_sel0 <= (~ffu_ifu_cc_vld_w2[0])
    t0_fcc_mux_sel1 <= ffu_ifu_cc_vld_w2[0]
    t0_fcc_d <= t0_fcc_reg_q
    t0_fcc_reg_si <= lit(0, width: 8)
    t1_fcc_nxt <= t1_fcc_mux_dout
    t1_fcc_mux_sel0 <= (~ffu_ifu_cc_vld_w2[1])
    t1_fcc_mux_sel1 <= ffu_ifu_cc_vld_w2[1]
    t2_fcc_nxt <= t2_fcc_mux_dout
    t2_fcc_mux_sel0 <= (~ffu_ifu_cc_vld_w2[2])
    t2_fcc_mux_sel1 <= ffu_ifu_cc_vld_w2[2]
    t3_fcc_nxt <= t3_fcc_mux_dout
    t3_fcc_mux_sel0 <= (~ffu_ifu_cc_vld_w2[3])
    t3_fcc_mux_sel1 <= ffu_ifu_cc_vld_w2[3]
    t1_fcc_d <= t1_fcc_reg_q
    t1_fcc_reg_si <= lit(0, width: 8)
    t2_fcc_d <= t2_fcc_reg_q
    t2_fcc_reg_si <= lit(0, width: 8)
    t3_fcc_d <= t3_fcc_reg_q
    t3_fcc_reg_si <= lit(0, width: 8)
    fcc_d <= fcc0d_mx_dout
    fcc0d_mx_sel0 <= thr_dec_d_0_0
    fcc0d_mx_sel1 <= swl_dcl_thr_d[1]
    fcc0d_mx_sel2 <= swl_dcl_thr_d[2]
    fcc0d_mx_sel3 <= swl_dcl_thr_d[3]
    ls_brcond_d_0_0 <= ((~br_cond_d[1]) & (~br_cond_d[0]))
    ls_brcond_d_1_1 <= ((~br_cond_d[1]) & br_cond_d[0])
    ls_brcond_d_2_2 <= (br_cond_d[1] & (~br_cond_d[0]))
    ls_brcond_d_3_3 <= (br_cond_d[1] & br_cond_d[0])
    ls_brcond_d <= cat(ls_brcond_d_3_3, ls_brcond_d_2_2, ls_brcond_d_1_1, ls_brcond_d_0_0)
    cc_breval_e_1_1 <= self.UZsize_ccreg2_e_q
    cc_breval_e_2_2 <= (self.UZsize_ccreg2_e_q | ltz_e)
    cc_breval_e_4_4 <= (self.UZsize_ccreg2_e_q | self.UZsize_ccreg0_e_q)
    cc_breval_e_5_5 <= self.UZsize_ccreg0_e_q
    cc_breval_e_6_6 <= self.UZsize_ccreg3_e_q
    cc_breval_e_7_7 <= self.UZsize_ccreg1_e_q
    cc_breval_e <= cat(
      cc_breval_e_7_7, cc_breval_e_6_6, cc_breval_e_5_5, cc_breval_e_4_4, ltz_e, cc_breval_e_2_2,
      cc_breval_e_1_1, lit(0, width: 1)
    )
    fp_breval_d_1_1 <= (curr_fcc_d[1] | curr_fcc_d[0])
    fp_breval_d_2_2 <= (curr_fcc_d[1] ^ curr_fcc_d[0])
    fp_breval_d_3_3 <= curr_fcc_d[0]
    fp_breval_d_4_4 <= ((~curr_fcc_d[1]) & curr_fcc_d[0])
    fp_breval_d_5_5 <= curr_fcc_d[1]
    fp_breval_d_6_6 <= (curr_fcc_d[1] & (~curr_fcc_d[0]))
    fp_breval_d_7_7 <= (curr_fcc_d[1] & curr_fcc_d[0])
    fp_breval_d <= cat(
      fp_breval_d_7_7, fp_breval_d_6_6, fp_breval_d_5_5, fp_breval_d_4_4, fp_breval_d_3_3,
      fp_breval_d_2_2, fp_breval_d_1_1, lit(0, width: 1)
    )
    ccfp_sel_0_0 <= ((~fpcond_mvbr_e) & (~br_cond_e[2]))
    ccfp_sel_1_1 <= ((~fpcond_mvbr_e) & br_cond_e[2])
    ccfp_sel <= cat(ccfp_sel_1_1, ccfp_sel_0_0)
    thr_dec_d_0_0 <= swl_dcl_thr_d[0]
    thr_dec_d_3_1 <= swl_dcl_thr_d[3..1]
    thr_dec_d <= cat(thr_dec_d_3_1, thr_dec_d_0_0)
    cc_e <= cat(
      self.UZsize_ccreg3_e_q, self.UZsize_ccreg2_e_q, self.UZsize_ccreg1_e_q, self.UZsize_ccreg0_e_q
    )
    so <= lit(0, width: 1)
  end
end

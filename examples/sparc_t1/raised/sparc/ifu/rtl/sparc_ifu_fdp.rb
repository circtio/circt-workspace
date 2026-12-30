# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_fdp.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_fdp.v:59 (fixed configuration)
class SparcIfuFdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_fdp"
  end

  output :retire_pc, width: 48
  output :so
  output :fdp_itlb_ctxt_bf, width: 13
  output :fdp_icd_vaddr_bf, width: 46
  output :fdp_icv_index_bf, width: 7
  output :fdp_erb_pc_f, width: 48
  output :fdp_dtu_inst_s, width: 32
  output :ifu_exu_pc_d, width: 48
  output :ifu_exu_rs1_s, width: 5
  output :ifu_exu_rs2_s, width: 5
  output :ifu_exu_rs3_s, width: 5
  output :ifu_tlu_pc_m, width: 49
  output :ifu_tlu_npc_m, width: 49
  output :ifu_tlu_pc_oor_e
  output :ifu_exu_pcver_e, width: 64
  output :fdp_fcl_swc_s2
  output :fdp_fcl_pc_oor_vec_f, width: 4
  output :fdp_fcl_pc_oor_e
  output :fdp_fcl_op_s, width: 2
  output :fdp_fcl_op3_s, width: 4
  output :fdp_fcl_ibit_s
  input :rclk
  input :se
  input :si
  input :const_maskid, width: 8
  input :lsu_t0_pctxt_state, width: 13
  input :lsu_t1_pctxt_state, width: 13
  input :lsu_t2_pctxt_state, width: 13
  input :lsu_t3_pctxt_state, width: 13
  input :exu_ifu_brpc_e, width: 48
  input :tlu_ifu_trappc_w2, width: 49
  input :tlu_ifu_trapnpc_w2, width: 49
  input :tlu_itlb_dmp_nctxt_g
  input :tlu_itlb_dmp_actxt_g
  input :tlu_itlb_tte_tag_w2, width: 13
  input :dtu_fdp_thrconf_e, width: 41
  input :icd_fdp_fetdata_s1, width: 33
  input :icd_fdp_topdata_s1, width: 33
  input :ifq_fdp_fill_inst, width: 33
  input :fcl_fdp_oddwin_s
  input :fcl_fdp_pcoor_vec_f, width: 4
  input :fcl_fdp_pcoor_f
  input :fcl_fdp_mask32b_f
  input :fcl_fdp_addr_mask_d
  input :fcl_fdp_tctxt_sel_prim, width: 4
  input :fcl_fdp_usenir_sel_nir_s1
  input :fcl_fdp_rbinst_sel_inste_s, width: 4
  input :fcl_fdp_thrtnpc_sel_tnpc_l, width: 4
  input :fcl_fdp_thrtnpc_sel_npcw_l, width: 4
  input :fcl_fdp_thrtnpc_sel_pcf_l, width: 4
  input :fcl_fdp_thrtnpc_sel_old_l, width: 4
  input :fcl_fdp_thr_s1_l, width: 4
  input :fcl_fdp_next_thr_bf_l, width: 4
  input :fcl_fdp_next_ctxt_bf_l, width: 4
  input :fcl_fdp_thr_s2_l, width: 4
  input :fcl_fdp_nirthr_s1_l, width: 4
  input :fcl_fdp_tpcbf_sel_pcp4_bf_l, width: 4
  input :fcl_fdp_tpcbf_sel_brpc_bf_l, width: 4
  input :fcl_fdp_tpcbf_sel_trap_bf_l, width: 4
  input :fcl_fdp_tpcbf_sel_old_bf_l, width: 4
  input :fcl_fdp_pcbf_sel_swpc_bf_l
  input :fcl_fdp_pcbf_sel_nosw_bf_l
  input :fcl_fdp_pcbf_sel_br_bf_l
  input :fcl_fdp_trrbpc_sel_trap_bf_l, width: 4
  input :fcl_fdp_trrbpc_sel_rb_bf_l, width: 4
  input :fcl_fdp_trrbpc_sel_err_bf_l, width: 4
  input :fcl_fdp_trrbpc_sel_pcs_bf_l, width: 4
  input :fcl_fdp_noswpc_sel_tnpc_l_bf
  input :fcl_fdp_noswpc_sel_old_l_bf
  input :fcl_fdp_noswpc_sel_inc_l_bf
  input :fcl_fdp_nextpcs_sel_pce_f_l, width: 4
  input :fcl_fdp_nextpcs_sel_pcd_f_l, width: 4
  input :fcl_fdp_nextpcs_sel_pcs_f_l, width: 4
  input :fcl_fdp_nextpcs_sel_pcf_f_l, width: 4
  input :fcl_fdp_rdsr_sel_pc_e_l
  input :fcl_fdp_rdsr_sel_ver_e_l
  input :fcl_fdp_rdsr_sel_thr_e_l
  input :fcl_fdp_inst_sel_curr_s_l
  input :fcl_fdp_inst_sel_switch_s_l
  input :fcl_fdp_inst_sel_nir_s_l
  input :fcl_fdp_inst_sel_nop_s_l
  input :fcl_fdp_tinst_sel_curr_s_l, width: 4
  input :fcl_fdp_tinst_sel_rb_s_l, width: 4
  input :fcl_fdp_tinst_sel_old_s_l, width: 4
  input :fcl_fdp_tinst_sel_ifq_s_l, width: 4
  input :fcl_fdp_dmpthr_l, width: 4
  input :fcl_fdp_ctxt_sel_dmp_bf_l
  input :fcl_fdp_ctxt_sel_sw_bf_l
  input :fcl_fdp_ctxt_sel_curr_bf_l

  wire :curr_ctxt, width: 13
  wire :sw_ctxt, width: 13
  wire :dmp_ctxt, width: 13
  wire :dmp_ctxt_unq, width: 13
  wire :dmp_ctxt1, width: 13
  wire :dmp_ctxt2, width: 13
  wire :t0_ctxt_bf, width: 13
  wire :t1_ctxt_bf, width: 13
  wire :t2_ctxt_bf, width: 13
  wire :t3_ctxt_bf, width: 13
  wire :t0pc_f, width: 49
  wire :t1pc_f, width: 49
  wire :t2pc_f, width: 49
  wire :t3pc_f, width: 49
  wire :t0pc_s, width: 49
  wire :t1pc_s, width: 49
  wire :t2pc_s, width: 49
  wire :t3pc_s, width: 49
  wire :t0_next_pcs_f, width: 49
  wire :t1_next_pcs_f, width: 49
  wire :t2_next_pcs_f, width: 49
  wire :t3_next_pcs_f, width: 49
  wire :t0npc_bf, width: 49
  wire :t1npc_bf, width: 49
  wire :t2npc_bf, width: 49
  wire :t3npc_bf, width: 49
  wire :pc_s, width: 49
  wire :pc_d, width: 49
  wire :pc_e, width: 49
  wire :pc_m, width: 49
  wire :pc_w, width: 49
  wire :npc_s, width: 49
  wire :npc_d, width: 49
  wire :npc_e, width: 49
  wire :npc_m, width: 49
  wire :npc_w, width: 49
  wire :pc_d_adj, width: 49
  wire :npc_d_adj, width: 49
  wire :pc_bf, width: 48
  wire :swpc_bf, width: 48
  wire :pc_f, width: 48
  wire :nextpc_nosw_bf, width: 49
  wire :am_mask, width: 49
  wire :t0_trap_rb_pc_bf, width: 49
  wire :t1_trap_rb_pc_bf, width: 49
  wire :t2_trap_rb_pc_bf, width: 49
  wire :t3_trap_rb_pc_bf, width: 49
  wire :thr_trappc_bf, width: 49
  wire :t0_trapnpc_f, width: 49
  wire :t1_trapnpc_f, width: 49
  wire :t2_trapnpc_f, width: 49
  wire :t3_trapnpc_f, width: 49
  wire :trapnpc0_bf, width: 49
  wire :trapnpc1_bf, width: 49
  wire :trapnpc2_bf, width: 49
  wire :trapnpc3_bf, width: 49
  wire :pcinc_f, width: 49
  wire :inst_s2, width: 33
  wire :fdp_inst_s, width: 33
  wire :t0inst_s1, width: 33
  wire :t1inst_s1, width: 33
  wire :t2inst_s1, width: 33
  wire :t3inst_s1, width: 33
  wire :t0inst_s2, width: 33
  wire :t1inst_s2, width: 33
  wire :t2inst_s2, width: 33
  wire :t3inst_s2, width: 33
  wire :inst_s1, width: 33
  wire :inst_s1_bf1, width: 33
  wire :rb_inst0_s, width: 33
  wire :rb_inst1_s, width: 33
  wire :rb_inst2_s, width: 33
  wire :rb_inst3_s, width: 33
  wire :inst_d, width: 33
  wire :inst_e, width: 33
  wire :nirdata_s1, width: 33
  wire :t0nir, width: 33
  wire :t1nir, width: 33
  wire :t2nir, width: 33
  wire :t3nir, width: 33
  wire :clk
  wire :clk_nir0
  wire :clk_nir1
  wire :clk_nir2
  wire :clk_nir3
  wire :sw_ctxt_mux_sel0_l
  wire :sw_ctxt_mux_sel1_l
  wire :sw_ctxt_mux_sel2_l
  wire :sw_ctxt_mux_sel3_l
  wire :curr_ctxt_mux_sel0_l
  wire :curr_ctxt_mux_sel1_l
  wire :curr_ctxt_mux_sel2_l
  wire :curr_ctxt_mux_sel3_l
  wire :dmp_ctxt_mux_sel0_l
  wire :dmp_ctxt_mux_sel1_l
  wire :dmp_ctxt_mux_sel2_l
  wire :dmp_ctxt_mux_sel3_l
  wire :ver_mux_dout, width: 64
  wire :ver_mux_in0, width: 64
  wire :ver_mux_in1, width: 64
  wire :ver_mux_in2, width: 64
  wire :t0_pcbf_mux_in0, width: 49
  wire :t0_pcbf_mux_in3, width: 49
  wire :t0_pcbf_mux_sel0_l
  wire :t0_pcbf_mux_sel1_l
  wire :t0_pcbf_mux_sel2_l
  wire :t0_pcbf_mux_sel3_l
  wire :t1_pcbf_mux_in0, width: 49
  wire :t1_pcbf_mux_in3, width: 49
  wire :t1_pcbf_mux_sel0_l
  wire :t1_pcbf_mux_sel1_l
  wire :t1_pcbf_mux_sel2_l
  wire :t1_pcbf_mux_sel3_l
  wire :t2_pcbf_mux_in0, width: 49
  wire :t2_pcbf_mux_in3, width: 49
  wire :t2_pcbf_mux_sel0_l
  wire :t2_pcbf_mux_sel1_l
  wire :t2_pcbf_mux_sel2_l
  wire :t2_pcbf_mux_sel3_l
  wire :t3_pcbf_mux_in0, width: 49
  wire :t3_pcbf_mux_in3, width: 49
  wire :t3_pcbf_mux_sel0_l
  wire :t3_pcbf_mux_sel1_l
  wire :t3_pcbf_mux_sel2_l
  wire :t3_pcbf_mux_sel3_l
  wire :t0_pcf_reg_si, width: 49
  wire :t1_pcf_reg_si, width: 49
  wire :t2_pcf_reg_si, width: 49
  wire :t3_pcf_reg_si, width: 49
  wire :swpc_mux_in0, width: 48
  wire :swpc_mux_in1, width: 48
  wire :swpc_mux_in2, width: 48
  wire :swpc_mux_in3, width: 48
  wire :swpc_mux_sel0_l
  wire :swpc_mux_sel1_l
  wire :swpc_mux_sel2_l
  wire :swpc_mux_sel3_l
  wire :pcbf_mux_dout, width: 48
  wire :pcbf_mux_in1, width: 48
  wire :pcf_reg_si, width: 48
  wire :trap_pc0_mux_sel0_l
  wire :trap_pc0_mux_sel1_l
  wire :trap_pc0_mux_sel2_l
  wire :trap_pc0_mux_sel3_l
  wire :trap_pc1_mux_sel0_l
  wire :trap_pc1_mux_sel1_l
  wire :trap_pc1_mux_sel2_l
  wire :trap_pc1_mux_sel3_l
  wire :trap_pc2_mux_sel0_l
  wire :trap_pc2_mux_sel1_l
  wire :trap_pc2_mux_sel2_l
  wire :trap_pc2_mux_sel3_l
  wire :trap_pc3_mux_sel0_l
  wire :trap_pc3_mux_sel1_l
  wire :trap_pc3_mux_sel2_l
  wire :trap_pc3_mux_sel3_l
  wire :pcp4_mux_in2, width: 49
  wire :t0pcf_mux_in1, width: 49
  wire :t0pcf_mux_sel0_l
  wire :t0pcf_mux_sel1_l
  wire :t0pcf_mux_sel2_l
  wire :t0pcf_mux_sel3_l
  wire :t1pcf_mux_in1, width: 49
  wire :t1pcf_mux_sel0_l
  wire :t1pcf_mux_sel1_l
  wire :t1pcf_mux_sel2_l
  wire :t1pcf_mux_sel3_l
  wire :t2pcf_mux_in1, width: 49
  wire :t2pcf_mux_sel0_l
  wire :t2pcf_mux_sel1_l
  wire :t2pcf_mux_sel2_l
  wire :t2pcf_mux_sel3_l
  wire :t3pcf_mux_in1, width: 49
  wire :t3pcf_mux_sel0_l
  wire :t3pcf_mux_sel1_l
  wire :t3pcf_mux_sel2_l
  wire :t3pcf_mux_sel3_l
  wire :t0pcs_reg_si, width: 49
  wire :t1pcs_reg_si, width: 49
  wire :t2pcs_reg_si, width: 49
  wire :t3pcs_reg_si, width: 49
  wire :pcs_mux_sel0_l
  wire :pcs_mux_sel1_l
  wire :pcs_mux_sel2_l
  wire :pcs_mux_sel3_l
  wire :npcs_mux_sel0_l
  wire :npcs_mux_sel1_l
  wire :npcs_mux_sel2_l
  wire :npcs_mux_sel3_l
  wire :pcd_reg_si, width: 49
  wire :npcd_reg_si, width: 49
  wire :pce_reg_si, width: 49
  wire :npce_reg_si, width: 49
  wire :pcm_reg_si, width: 49
  wire :npcm_reg_si, width: 49
  wire :pcw_reg_si, width: 49
  wire :npcw_reg_si, width: 49
  wire :pc_inc_a, width: 46
  wire :pc_inc_a_inc, width: 46
  wire :t0tnpc_mux_sel0_l
  wire :t0tnpc_mux_sel1_l
  wire :t0tnpc_mux_sel2_l
  wire :t0tnpc_mux_sel3_l
  wire :t1tnpc_mux_sel0_l
  wire :t1tnpc_mux_sel1_l
  wire :t1tnpc_mux_sel2_l
  wire :t1tnpc_mux_sel3_l
  wire :t2tnpc_mux_sel0_l
  wire :t2tnpc_mux_sel1_l
  wire :t2tnpc_mux_sel2_l
  wire :t2tnpc_mux_sel3_l
  wire :t3tnpc_mux_sel0_l
  wire :t3tnpc_mux_sel1_l
  wire :t3tnpc_mux_sel2_l
  wire :t3tnpc_mux_sel3_l
  wire :t0tnpcf_reg_si, width: 49
  wire :t1tnpcf_reg_si, width: 49
  wire :t2tnpcf_reg_si, width: 49
  wire :t3tnpcf_reg_si, width: 49
  wire :nxttpc_mux_sel0_l
  wire :nxttpc_mux_sel1_l
  wire :nxttpc_mux_sel2_l
  wire :nxttpc_mux_sel3_l
  wire :instout_mux_in2, width: 33
  wire :t0inst_mux_sel0_l
  wire :t0inst_mux_sel1_l
  wire :t0inst_mux_sel2_l
  wire :t0inst_mux_sel3_l
  wire :t1inst_mux_sel0_l
  wire :t1inst_mux_sel1_l
  wire :t1inst_mux_sel2_l
  wire :t1inst_mux_sel3_l
  wire :t2inst_mux_sel0_l
  wire :t2inst_mux_sel1_l
  wire :t2inst_mux_sel2_l
  wire :t2inst_mux_sel3_l
  wire :t3inst_mux_sel0_l
  wire :t3inst_mux_sel1_l
  wire :t3inst_mux_sel2_l
  wire :t3inst_mux_sel3_l
  wire :t0_inst_reg_si, width: 33
  wire :t1_inst_reg_si, width: 33
  wire :t2_inst_reg_si, width: 33
  wire :t3_inst_reg_si, width: 33
  wire :swinst_mux_sel0_l
  wire :swinst_mux_sel1_l
  wire :swinst_mux_sel2_l
  wire :swinst_mux_sel3_l
  wire :rbinst_d_reg_si, width: 33
  wire :rbinst_e_reg_si, width: 33
  wire :rbinst0_mux_sel
  wire :rbinst1_mux_sel
  wire :rbinst2_mux_sel
  wire :rbinst3_mux_sel
  wire :ckennir0_en_l
  wire :ckennir0_tm_l
  wire :t0nir_reg_si, width: 33
  wire :ckennir1_en_l
  wire :ckennir1_tm_l
  wire :t1nir_reg_si, width: 33
  wire :ckennir2_en_l
  wire :ckennir2_tm_l
  wire :t2nir_reg_si, width: 33
  wire :ckennir3_en_l
  wire :ckennir3_tm_l
  wire :t3nir_reg_si, width: 33
  wire :nextnir_mux_sel0_l
  wire :nextnir_mux_sel1_l
  wire :nextnir_mux_sel2_l
  wire :nextnir_mux_sel3_l
  wire :pcinc_f_1_0, width: 2
  wire :pcinc_f_48_48
  wire :ifu_exu_rs1_s_3_0, width: 4
  wire :ifu_exu_rs1_s_4_4
  wire :ifu_exu_rs2_s_3_0, width: 4
  wire :ifu_exu_rs2_s_4_4
  wire :ifu_exu_rs3_s_3_0, width: 4
  wire :ifu_exu_rs3_s_4_4

  instance :sw_ctxt_mux, DpMux4ds251, SIZE: 13
  port [:sw_ctxt_mux, :dout] => :sw_ctxt
  port :t0_ctxt_bf => [:sw_ctxt_mux, :in0]
  port :t1_ctxt_bf => [:sw_ctxt_mux, :in1]
  port :t2_ctxt_bf => [:sw_ctxt_mux, :in2]
  port :t3_ctxt_bf => [:sw_ctxt_mux, :in3]
  port :sw_ctxt_mux_sel0_l => [:sw_ctxt_mux, :sel0_l]
  port :sw_ctxt_mux_sel1_l => [:sw_ctxt_mux, :sel1_l]
  port :sw_ctxt_mux_sel2_l => [:sw_ctxt_mux, :sel2_l]
  port :sw_ctxt_mux_sel3_l => [:sw_ctxt_mux, :sel3_l]

  instance :curr_ctxt_mux, DpMux4ds251, SIZE: 13
  port [:curr_ctxt_mux, :dout] => :curr_ctxt
  port :t0_ctxt_bf => [:curr_ctxt_mux, :in0]
  port :t1_ctxt_bf => [:curr_ctxt_mux, :in1]
  port :t2_ctxt_bf => [:curr_ctxt_mux, :in2]
  port :t3_ctxt_bf => [:curr_ctxt_mux, :in3]
  port :curr_ctxt_mux_sel0_l => [:curr_ctxt_mux, :sel0_l]
  port :curr_ctxt_mux_sel1_l => [:curr_ctxt_mux, :sel1_l]
  port :curr_ctxt_mux_sel2_l => [:curr_ctxt_mux, :sel2_l]
  port :curr_ctxt_mux_sel3_l => [:curr_ctxt_mux, :sel3_l]

  instance :dmp_ctxt_mux, DpMux4ds251, SIZE: 13
  port [:dmp_ctxt_mux, :dout] => :dmp_ctxt_unq
  port :lsu_t0_pctxt_state => [:dmp_ctxt_mux, :in0]
  port :lsu_t1_pctxt_state => [:dmp_ctxt_mux, :in1]
  port :lsu_t2_pctxt_state => [:dmp_ctxt_mux, :in2]
  port :lsu_t3_pctxt_state => [:dmp_ctxt_mux, :in3]
  port :dmp_ctxt_mux_sel0_l => [:dmp_ctxt_mux, :sel0_l]
  port :dmp_ctxt_mux_sel1_l => [:dmp_ctxt_mux, :sel1_l]
  port :dmp_ctxt_mux_sel2_l => [:dmp_ctxt_mux, :sel2_l]
  port :dmp_ctxt_mux_sel3_l => [:dmp_ctxt_mux, :sel3_l]

  instance :ctxt_mux, DpMux3ds, SIZE: 13
  port [:ctxt_mux, :dout] => :fdp_itlb_ctxt_bf
  port :curr_ctxt => [:ctxt_mux, :in0]
  port :sw_ctxt => [:ctxt_mux, :in1]
  port :dmp_ctxt => [:ctxt_mux, :in2]
  port :fcl_fdp_ctxt_sel_curr_bf_l => [:ctxt_mux, :sel0_l]
  port :fcl_fdp_ctxt_sel_sw_bf_l => [:ctxt_mux, :sel1_l]
  port :fcl_fdp_ctxt_sel_dmp_bf_l => [:ctxt_mux, :sel2_l]

  instance :ver_mux, DpMux3ds252, SIZE: 64
  port [:ver_mux, :dout] => :ver_mux_dout
  port :ver_mux_in0 => [:ver_mux, :in0]
  port :ver_mux_in1 => [:ver_mux, :in1]
  port :ver_mux_in2 => [:ver_mux, :in2]
  port :fcl_fdp_rdsr_sel_pc_e_l => [:ver_mux, :sel0_l]
  port :fcl_fdp_rdsr_sel_ver_e_l => [:ver_mux, :sel1_l]
  port :fcl_fdp_rdsr_sel_thr_e_l => [:ver_mux, :sel2_l]

  instance :t0_pcbf_mux, DpMux4ds253, SIZE: 49
  port [:t0_pcbf_mux, :dout] => :t0npc_bf
  port :t0_pcbf_mux_in0 => [:t0_pcbf_mux, :in0]
  port :nextpc_nosw_bf => [:t0_pcbf_mux, :in1]
  port :t0_trap_rb_pc_bf => [:t0_pcbf_mux, :in2]
  port :t0_pcbf_mux_in3 => [:t0_pcbf_mux, :in3]
  port :t0_pcbf_mux_sel0_l => [:t0_pcbf_mux, :sel0_l]
  port :t0_pcbf_mux_sel1_l => [:t0_pcbf_mux, :sel1_l]
  port :t0_pcbf_mux_sel2_l => [:t0_pcbf_mux, :sel2_l]
  port :t0_pcbf_mux_sel3_l => [:t0_pcbf_mux, :sel3_l]

  instance :t1_pcbf_mux, DpMux4ds253, SIZE: 49
  port [:t1_pcbf_mux, :dout] => :t1npc_bf
  port :t1_pcbf_mux_in0 => [:t1_pcbf_mux, :in0]
  port :nextpc_nosw_bf => [:t1_pcbf_mux, :in1]
  port :t1_trap_rb_pc_bf => [:t1_pcbf_mux, :in2]
  port :t1_pcbf_mux_in3 => [:t1_pcbf_mux, :in3]
  port :t1_pcbf_mux_sel0_l => [:t1_pcbf_mux, :sel0_l]
  port :t1_pcbf_mux_sel1_l => [:t1_pcbf_mux, :sel1_l]
  port :t1_pcbf_mux_sel2_l => [:t1_pcbf_mux, :sel2_l]
  port :t1_pcbf_mux_sel3_l => [:t1_pcbf_mux, :sel3_l]

  instance :t2_pcbf_mux, DpMux4ds253, SIZE: 49
  port [:t2_pcbf_mux, :dout] => :t2npc_bf
  port :t2_pcbf_mux_in0 => [:t2_pcbf_mux, :in0]
  port :nextpc_nosw_bf => [:t2_pcbf_mux, :in1]
  port :t2_trap_rb_pc_bf => [:t2_pcbf_mux, :in2]
  port :t2_pcbf_mux_in3 => [:t2_pcbf_mux, :in3]
  port :t2_pcbf_mux_sel0_l => [:t2_pcbf_mux, :sel0_l]
  port :t2_pcbf_mux_sel1_l => [:t2_pcbf_mux, :sel1_l]
  port :t2_pcbf_mux_sel2_l => [:t2_pcbf_mux, :sel2_l]
  port :t2_pcbf_mux_sel3_l => [:t2_pcbf_mux, :sel3_l]

  instance :t3_pcbf_mux, DpMux4ds253, SIZE: 49
  port [:t3_pcbf_mux, :dout] => :t3npc_bf
  port :t3_pcbf_mux_in0 => [:t3_pcbf_mux, :in0]
  port :nextpc_nosw_bf => [:t3_pcbf_mux, :in1]
  port :t3_trap_rb_pc_bf => [:t3_pcbf_mux, :in2]
  port :t3_pcbf_mux_in3 => [:t3_pcbf_mux, :in3]
  port :t3_pcbf_mux_sel0_l => [:t3_pcbf_mux, :sel0_l]
  port :t3_pcbf_mux_sel1_l => [:t3_pcbf_mux, :sel1_l]
  port :t3_pcbf_mux_sel2_l => [:t3_pcbf_mux, :sel2_l]
  port :t3_pcbf_mux_sel3_l => [:t3_pcbf_mux, :sel3_l]

  instance :t0_pcf_reg, DffS254, SIZE: 49
  port :t0npc_bf => [:t0_pcf_reg, :din]
  port :clk => [:t0_pcf_reg, :clk]
  port [:t0_pcf_reg, :q] => :t0pc_f
  port :se => [:t0_pcf_reg, :se]
  port :t0_pcf_reg_si => [:t0_pcf_reg, :si]

  instance :t1_pcf_reg, DffS254, SIZE: 49
  port :t1npc_bf => [:t1_pcf_reg, :din]
  port :clk => [:t1_pcf_reg, :clk]
  port [:t1_pcf_reg, :q] => :t1pc_f
  port :se => [:t1_pcf_reg, :se]
  port :t1_pcf_reg_si => [:t1_pcf_reg, :si]

  instance :t2_pcf_reg, DffS254, SIZE: 49
  port :t2npc_bf => [:t2_pcf_reg, :din]
  port :clk => [:t2_pcf_reg, :clk]
  port [:t2_pcf_reg, :q] => :t2pc_f
  port :se => [:t2_pcf_reg, :se]
  port :t2_pcf_reg_si => [:t2_pcf_reg, :si]

  instance :t3_pcf_reg, DffS254, SIZE: 49
  port :t3npc_bf => [:t3_pcf_reg, :din]
  port :clk => [:t3_pcf_reg, :clk]
  port [:t3_pcf_reg, :q] => :t3pc_f
  port :se => [:t3_pcf_reg, :se]
  port :t3_pcf_reg_si => [:t3_pcf_reg, :si]

  instance :swpc_mux, DpMux4ds255, SIZE: 48
  port [:swpc_mux, :dout] => :swpc_bf
  port :swpc_mux_in0 => [:swpc_mux, :in0]
  port :swpc_mux_in1 => [:swpc_mux, :in1]
  port :swpc_mux_in2 => [:swpc_mux, :in2]
  port :swpc_mux_in3 => [:swpc_mux, :in3]
  port :swpc_mux_sel0_l => [:swpc_mux, :sel0_l]
  port :swpc_mux_sel1_l => [:swpc_mux, :sel1_l]
  port :swpc_mux_sel2_l => [:swpc_mux, :sel2_l]
  port :swpc_mux_sel3_l => [:swpc_mux, :sel3_l]

  instance :pcbf_mux, DpMux3ds256, SIZE: 48
  port [:pcbf_mux, :dout] => :pcbf_mux_dout
  port :swpc_bf => [:pcbf_mux, :in0]
  port :pcbf_mux_in1 => [:pcbf_mux, :in1]
  port :exu_ifu_brpc_e => [:pcbf_mux, :in2]
  port :fcl_fdp_pcbf_sel_swpc_bf_l => [:pcbf_mux, :sel0_l]
  port :fcl_fdp_pcbf_sel_nosw_bf_l => [:pcbf_mux, :sel1_l]
  port :fcl_fdp_pcbf_sel_br_bf_l => [:pcbf_mux, :sel2_l]

  instance :pcf_reg, DffS144, SIZE: 48
  port :pc_bf => [:pcf_reg, :din]
  port :clk => [:pcf_reg, :clk]
  port [:pcf_reg, :q] => :pc_f
  port :se => [:pcf_reg, :se]
  port :pcf_reg_si => [:pcf_reg, :si]

  instance :trap_pc0_mux, DpMux4ds253, SIZE: 49
  port [:trap_pc0_mux, :dout] => :t0_trap_rb_pc_bf
  port :tlu_ifu_trappc_w2 => [:trap_pc0_mux, :in0]
  port :pc_d_adj => [:trap_pc0_mux, :in1]
  port :t0pc_s => [:trap_pc0_mux, :in2]
  port :pc_w => [:trap_pc0_mux, :in3]
  port :trap_pc0_mux_sel0_l => [:trap_pc0_mux, :sel0_l]
  port :trap_pc0_mux_sel1_l => [:trap_pc0_mux, :sel1_l]
  port :trap_pc0_mux_sel2_l => [:trap_pc0_mux, :sel2_l]
  port :trap_pc0_mux_sel3_l => [:trap_pc0_mux, :sel3_l]

  instance :trap_pc1_mux, DpMux4ds253, SIZE: 49
  port [:trap_pc1_mux, :dout] => :t1_trap_rb_pc_bf
  port :tlu_ifu_trappc_w2 => [:trap_pc1_mux, :in0]
  port :pc_d_adj => [:trap_pc1_mux, :in1]
  port :t1pc_s => [:trap_pc1_mux, :in2]
  port :pc_w => [:trap_pc1_mux, :in3]
  port :trap_pc1_mux_sel0_l => [:trap_pc1_mux, :sel0_l]
  port :trap_pc1_mux_sel1_l => [:trap_pc1_mux, :sel1_l]
  port :trap_pc1_mux_sel2_l => [:trap_pc1_mux, :sel2_l]
  port :trap_pc1_mux_sel3_l => [:trap_pc1_mux, :sel3_l]

  instance :trap_pc2_mux, DpMux4ds253, SIZE: 49
  port [:trap_pc2_mux, :dout] => :t2_trap_rb_pc_bf
  port :tlu_ifu_trappc_w2 => [:trap_pc2_mux, :in0]
  port :pc_d_adj => [:trap_pc2_mux, :in1]
  port :t2pc_s => [:trap_pc2_mux, :in2]
  port :pc_w => [:trap_pc2_mux, :in3]
  port :trap_pc2_mux_sel0_l => [:trap_pc2_mux, :sel0_l]
  port :trap_pc2_mux_sel1_l => [:trap_pc2_mux, :sel1_l]
  port :trap_pc2_mux_sel2_l => [:trap_pc2_mux, :sel2_l]
  port :trap_pc2_mux_sel3_l => [:trap_pc2_mux, :sel3_l]

  instance :trap_pc3_mux, DpMux4ds253, SIZE: 49
  port [:trap_pc3_mux, :dout] => :t3_trap_rb_pc_bf
  port :tlu_ifu_trappc_w2 => [:trap_pc3_mux, :in0]
  port :pc_d_adj => [:trap_pc3_mux, :in1]
  port :t3pc_s => [:trap_pc3_mux, :in2]
  port :pc_w => [:trap_pc3_mux, :in3]
  port :trap_pc3_mux_sel0_l => [:trap_pc3_mux, :sel0_l]
  port :trap_pc3_mux_sel1_l => [:trap_pc3_mux, :sel1_l]
  port :trap_pc3_mux_sel2_l => [:trap_pc3_mux, :sel2_l]
  port :trap_pc3_mux_sel3_l => [:trap_pc3_mux, :sel3_l]

  instance :pcp4_mux, DpMux3ds257, SIZE: 49
  port [:pcp4_mux, :dout] => :nextpc_nosw_bf
  port :pcinc_f => [:pcp4_mux, :in0]
  port :thr_trappc_bf => [:pcp4_mux, :in1]
  port :pcp4_mux_in2 => [:pcp4_mux, :in2]
  port :fcl_fdp_noswpc_sel_inc_l_bf => [:pcp4_mux, :sel0_l]
  port :fcl_fdp_noswpc_sel_tnpc_l_bf => [:pcp4_mux, :sel1_l]
  port :fcl_fdp_noswpc_sel_old_l_bf => [:pcp4_mux, :sel2_l]

  instance :t0pcf_mux, DpMux4ds253, SIZE: 49
  port [:t0pcf_mux, :dout] => :t0_next_pcs_f
  port :t0pc_s => [:t0pcf_mux, :in0]
  port :t0pcf_mux_in1 => [:t0pcf_mux, :in1]
  port :pc_d_adj => [:t0pcf_mux, :in2]
  port :pc_e => [:t0pcf_mux, :in3]
  port :t0pcf_mux_sel0_l => [:t0pcf_mux, :sel0_l]
  port :t0pcf_mux_sel1_l => [:t0pcf_mux, :sel1_l]
  port :t0pcf_mux_sel2_l => [:t0pcf_mux, :sel2_l]
  port :t0pcf_mux_sel3_l => [:t0pcf_mux, :sel3_l]

  instance :t1pcf_mux, DpMux4ds253, SIZE: 49
  port [:t1pcf_mux, :dout] => :t1_next_pcs_f
  port :t1pc_s => [:t1pcf_mux, :in0]
  port :t1pcf_mux_in1 => [:t1pcf_mux, :in1]
  port :pc_d_adj => [:t1pcf_mux, :in2]
  port :pc_e => [:t1pcf_mux, :in3]
  port :t1pcf_mux_sel0_l => [:t1pcf_mux, :sel0_l]
  port :t1pcf_mux_sel1_l => [:t1pcf_mux, :sel1_l]
  port :t1pcf_mux_sel2_l => [:t1pcf_mux, :sel2_l]
  port :t1pcf_mux_sel3_l => [:t1pcf_mux, :sel3_l]

  instance :t2pcf_mux, DpMux4ds253, SIZE: 49
  port [:t2pcf_mux, :dout] => :t2_next_pcs_f
  port :t2pc_s => [:t2pcf_mux, :in0]
  port :t2pcf_mux_in1 => [:t2pcf_mux, :in1]
  port :pc_d_adj => [:t2pcf_mux, :in2]
  port :pc_e => [:t2pcf_mux, :in3]
  port :t2pcf_mux_sel0_l => [:t2pcf_mux, :sel0_l]
  port :t2pcf_mux_sel1_l => [:t2pcf_mux, :sel1_l]
  port :t2pcf_mux_sel2_l => [:t2pcf_mux, :sel2_l]
  port :t2pcf_mux_sel3_l => [:t2pcf_mux, :sel3_l]

  instance :t3pcf_mux, DpMux4ds253, SIZE: 49
  port [:t3pcf_mux, :dout] => :t3_next_pcs_f
  port :t3pc_s => [:t3pcf_mux, :in0]
  port :t3pcf_mux_in1 => [:t3pcf_mux, :in1]
  port :pc_d_adj => [:t3pcf_mux, :in2]
  port :pc_e => [:t3pcf_mux, :in3]
  port :t3pcf_mux_sel0_l => [:t3pcf_mux, :sel0_l]
  port :t3pcf_mux_sel1_l => [:t3pcf_mux, :sel1_l]
  port :t3pcf_mux_sel2_l => [:t3pcf_mux, :sel2_l]
  port :t3pcf_mux_sel3_l => [:t3pcf_mux, :sel3_l]

  instance :t0pcs_reg, DffS254, SIZE: 49
  port :t0_next_pcs_f => [:t0pcs_reg, :din]
  port :clk => [:t0pcs_reg, :clk]
  port [:t0pcs_reg, :q] => :t0pc_s
  port :se => [:t0pcs_reg, :se]
  port :t0pcs_reg_si => [:t0pcs_reg, :si]

  instance :t1pcs_reg, DffS254, SIZE: 49
  port :t1_next_pcs_f => [:t1pcs_reg, :din]
  port :clk => [:t1pcs_reg, :clk]
  port [:t1pcs_reg, :q] => :t1pc_s
  port :se => [:t1pcs_reg, :se]
  port :t1pcs_reg_si => [:t1pcs_reg, :si]

  instance :t2pcs_reg, DffS254, SIZE: 49
  port :t2_next_pcs_f => [:t2pcs_reg, :din]
  port :clk => [:t2pcs_reg, :clk]
  port [:t2pcs_reg, :q] => :t2pc_s
  port :se => [:t2pcs_reg, :se]
  port :t2pcs_reg_si => [:t2pcs_reg, :si]

  instance :t3pcs_reg, DffS254, SIZE: 49
  port :t3_next_pcs_f => [:t3pcs_reg, :din]
  port :clk => [:t3pcs_reg, :clk]
  port [:t3pcs_reg, :q] => :t3pc_s
  port :se => [:t3pcs_reg, :se]
  port :t3pcs_reg_si => [:t3pcs_reg, :si]

  instance :pcs_mux, DpMux4ds253, SIZE: 49
  port [:pcs_mux, :dout] => :pc_s
  port :t0pc_s => [:pcs_mux, :in0]
  port :t1pc_s => [:pcs_mux, :in1]
  port :t2pc_s => [:pcs_mux, :in2]
  port :t3pc_s => [:pcs_mux, :in3]
  port :pcs_mux_sel0_l => [:pcs_mux, :sel0_l]
  port :pcs_mux_sel1_l => [:pcs_mux, :sel1_l]
  port :pcs_mux_sel2_l => [:pcs_mux, :sel2_l]
  port :pcs_mux_sel3_l => [:pcs_mux, :sel3_l]

  instance :npcs_mux, DpMux4ds253, SIZE: 49
  port [:npcs_mux, :dout] => :npc_s
  port :t0_next_pcs_f => [:npcs_mux, :in0]
  port :t1_next_pcs_f => [:npcs_mux, :in1]
  port :t2_next_pcs_f => [:npcs_mux, :in2]
  port :t3_next_pcs_f => [:npcs_mux, :in3]
  port :npcs_mux_sel0_l => [:npcs_mux, :sel0_l]
  port :npcs_mux_sel1_l => [:npcs_mux, :sel1_l]
  port :npcs_mux_sel2_l => [:npcs_mux, :sel2_l]
  port :npcs_mux_sel3_l => [:npcs_mux, :sel3_l]

  instance :pcd_reg, DffS254, SIZE: 49
  port :pc_s => [:pcd_reg, :din]
  port :clk => [:pcd_reg, :clk]
  port [:pcd_reg, :q] => :pc_d
  port :se => [:pcd_reg, :se]
  port :pcd_reg_si => [:pcd_reg, :si]

  instance :npcd_reg, DffS254, SIZE: 49
  port :npc_s => [:npcd_reg, :din]
  port :clk => [:npcd_reg, :clk]
  port [:npcd_reg, :q] => :npc_d
  port :se => [:npcd_reg, :se]
  port :npcd_reg_si => [:npcd_reg, :si]

  instance :pce_reg, DffS254, SIZE: 49
  port :pc_d_adj => [:pce_reg, :din]
  port :clk => [:pce_reg, :clk]
  port [:pce_reg, :q] => :pc_e
  port :se => [:pce_reg, :se]
  port :pce_reg_si => [:pce_reg, :si]

  instance :npce_reg, DffS254, SIZE: 49
  port :npc_d_adj => [:npce_reg, :din]
  port :clk => [:npce_reg, :clk]
  port [:npce_reg, :q] => :npc_e
  port :se => [:npce_reg, :se]
  port :npce_reg_si => [:npce_reg, :si]

  instance :pcm_reg, DffS254, SIZE: 49
  port :pc_e => [:pcm_reg, :din]
  port :clk => [:pcm_reg, :clk]
  port [:pcm_reg, :q] => :pc_m
  port :se => [:pcm_reg, :se]
  port :pcm_reg_si => [:pcm_reg, :si]

  instance :npcm_reg, DffS254, SIZE: 49
  port :npc_e => [:npcm_reg, :din]
  port :clk => [:npcm_reg, :clk]
  port [:npcm_reg, :q] => :npc_m
  port :se => [:npcm_reg, :se]
  port :npcm_reg_si => [:npcm_reg, :si]

  instance :pcw_reg, DffS254, SIZE: 49
  port :pc_m => [:pcw_reg, :din]
  port :clk => [:pcw_reg, :clk]
  port [:pcw_reg, :q] => :pc_w
  port :se => [:pcw_reg, :se]
  port :pcw_reg_si => [:pcw_reg, :si]

  instance :npcw_reg, DffS254, SIZE: 49
  port :npc_m => [:npcw_reg, :din]
  port :clk => [:npcw_reg, :clk]
  port [:npcw_reg, :q] => :npc_w
  port :se => [:npcw_reg, :se]
  port :npcw_reg_si => [:npcw_reg, :si]

  instance :pc_inc, SparcIfuIncr46
  port :pc_inc_a => [:pc_inc, :a]
  port [:pc_inc, :a_inc] => :pc_inc_a_inc

  instance :t0tnpc_mux, DpMux4ds253, SIZE: 49
  port [:t0tnpc_mux, :dout] => :trapnpc0_bf
  port :tlu_ifu_trapnpc_w2 => [:t0tnpc_mux, :in0]
  port :npc_w => [:t0tnpc_mux, :in1]
  port :t0pc_f => [:t0tnpc_mux, :in2]
  port :t0_trapnpc_f => [:t0tnpc_mux, :in3]
  port :t0tnpc_mux_sel0_l => [:t0tnpc_mux, :sel0_l]
  port :t0tnpc_mux_sel1_l => [:t0tnpc_mux, :sel1_l]
  port :t0tnpc_mux_sel2_l => [:t0tnpc_mux, :sel2_l]
  port :t0tnpc_mux_sel3_l => [:t0tnpc_mux, :sel3_l]

  instance :t1tnpc_mux, DpMux4ds253, SIZE: 49
  port [:t1tnpc_mux, :dout] => :trapnpc1_bf
  port :tlu_ifu_trapnpc_w2 => [:t1tnpc_mux, :in0]
  port :npc_w => [:t1tnpc_mux, :in1]
  port :t1pc_f => [:t1tnpc_mux, :in2]
  port :t1_trapnpc_f => [:t1tnpc_mux, :in3]
  port :t1tnpc_mux_sel0_l => [:t1tnpc_mux, :sel0_l]
  port :t1tnpc_mux_sel1_l => [:t1tnpc_mux, :sel1_l]
  port :t1tnpc_mux_sel2_l => [:t1tnpc_mux, :sel2_l]
  port :t1tnpc_mux_sel3_l => [:t1tnpc_mux, :sel3_l]

  instance :t2tnpc_mux, DpMux4ds253, SIZE: 49
  port [:t2tnpc_mux, :dout] => :trapnpc2_bf
  port :tlu_ifu_trapnpc_w2 => [:t2tnpc_mux, :in0]
  port :npc_w => [:t2tnpc_mux, :in1]
  port :t2pc_f => [:t2tnpc_mux, :in2]
  port :t2_trapnpc_f => [:t2tnpc_mux, :in3]
  port :t2tnpc_mux_sel0_l => [:t2tnpc_mux, :sel0_l]
  port :t2tnpc_mux_sel1_l => [:t2tnpc_mux, :sel1_l]
  port :t2tnpc_mux_sel2_l => [:t2tnpc_mux, :sel2_l]
  port :t2tnpc_mux_sel3_l => [:t2tnpc_mux, :sel3_l]

  instance :t3tnpc_mux, DpMux4ds253, SIZE: 49
  port [:t3tnpc_mux, :dout] => :trapnpc3_bf
  port :tlu_ifu_trapnpc_w2 => [:t3tnpc_mux, :in0]
  port :npc_w => [:t3tnpc_mux, :in1]
  port :t3pc_f => [:t3tnpc_mux, :in2]
  port :t3_trapnpc_f => [:t3tnpc_mux, :in3]
  port :t3tnpc_mux_sel0_l => [:t3tnpc_mux, :sel0_l]
  port :t3tnpc_mux_sel1_l => [:t3tnpc_mux, :sel1_l]
  port :t3tnpc_mux_sel2_l => [:t3tnpc_mux, :sel2_l]
  port :t3tnpc_mux_sel3_l => [:t3tnpc_mux, :sel3_l]

  instance :t0tnpcf_reg, DffS254, SIZE: 49
  port :trapnpc0_bf => [:t0tnpcf_reg, :din]
  port :clk => [:t0tnpcf_reg, :clk]
  port [:t0tnpcf_reg, :q] => :t0_trapnpc_f
  port :se => [:t0tnpcf_reg, :se]
  port :t0tnpcf_reg_si => [:t0tnpcf_reg, :si]

  instance :t1tnpcf_reg, DffS254, SIZE: 49
  port :trapnpc1_bf => [:t1tnpcf_reg, :din]
  port :clk => [:t1tnpcf_reg, :clk]
  port [:t1tnpcf_reg, :q] => :t1_trapnpc_f
  port :se => [:t1tnpcf_reg, :se]
  port :t1tnpcf_reg_si => [:t1tnpcf_reg, :si]

  instance :t2tnpcf_reg, DffS254, SIZE: 49
  port :trapnpc2_bf => [:t2tnpcf_reg, :din]
  port :clk => [:t2tnpcf_reg, :clk]
  port [:t2tnpcf_reg, :q] => :t2_trapnpc_f
  port :se => [:t2tnpcf_reg, :se]
  port :t2tnpcf_reg_si => [:t2tnpcf_reg, :si]

  instance :t3tnpcf_reg, DffS254, SIZE: 49
  port :trapnpc3_bf => [:t3tnpcf_reg, :din]
  port :clk => [:t3tnpcf_reg, :clk]
  port [:t3tnpcf_reg, :q] => :t3_trapnpc_f
  port :se => [:t3tnpcf_reg, :se]
  port :t3tnpcf_reg_si => [:t3tnpcf_reg, :si]

  instance :nxttpc_mux, DpMux4ds253, SIZE: 49
  port [:nxttpc_mux, :dout] => :thr_trappc_bf
  port :t0_trapnpc_f => [:nxttpc_mux, :in0]
  port :t1_trapnpc_f => [:nxttpc_mux, :in1]
  port :t2_trapnpc_f => [:nxttpc_mux, :in2]
  port :t3_trapnpc_f => [:nxttpc_mux, :in3]
  port :nxttpc_mux_sel0_l => [:nxttpc_mux, :sel0_l]
  port :nxttpc_mux_sel1_l => [:nxttpc_mux, :sel1_l]
  port :nxttpc_mux_sel2_l => [:nxttpc_mux, :sel2_l]
  port :nxttpc_mux_sel3_l => [:nxttpc_mux, :sel3_l]

  instance :usenir_mux, DpMux2es258, SIZE: 33
  port [:usenir_mux, :dout] => :inst_s1
  port :icd_fdp_fetdata_s1 => [:usenir_mux, :in0]
  port :nirdata_s1 => [:usenir_mux, :in1]
  port :fcl_fdp_usenir_sel_nir_s1 => [:usenir_mux, :sel]

  instance :instout_mux, DpMux4ds259, SIZE: 33
  port [:instout_mux, :dout] => :fdp_inst_s
  port :icd_fdp_fetdata_s1 => [:instout_mux, :in0]
  port :inst_s2 => [:instout_mux, :in1]
  port :instout_mux_in2 => [:instout_mux, :in2]
  port :nirdata_s1 => [:instout_mux, :in3]
  port :fcl_fdp_inst_sel_curr_s_l => [:instout_mux, :sel0_l]
  port :fcl_fdp_inst_sel_switch_s_l => [:instout_mux, :sel1_l]
  port :fcl_fdp_inst_sel_nop_s_l => [:instout_mux, :sel2_l]
  port :fcl_fdp_inst_sel_nir_s_l => [:instout_mux, :sel3_l]

  instance :insts1_buf, DpBuffer, SIZE: 33
  port [:insts1_buf, :dout] => :inst_s1_bf1
  port :inst_s1 => [:insts1_buf, :_in]

  instance :t0inst_mux, DpMux4ds259, SIZE: 33
  port [:t0inst_mux, :dout] => :t0inst_s1
  port :ifq_fdp_fill_inst => [:t0inst_mux, :in0]
  port :inst_s1_bf1 => [:t0inst_mux, :in1]
  port :t0inst_s2 => [:t0inst_mux, :in2]
  port :rb_inst0_s => [:t0inst_mux, :in3]
  port :t0inst_mux_sel0_l => [:t0inst_mux, :sel0_l]
  port :t0inst_mux_sel1_l => [:t0inst_mux, :sel1_l]
  port :t0inst_mux_sel2_l => [:t0inst_mux, :sel2_l]
  port :t0inst_mux_sel3_l => [:t0inst_mux, :sel3_l]

  instance :t1inst_mux, DpMux4ds259, SIZE: 33
  port [:t1inst_mux, :dout] => :t1inst_s1
  port :ifq_fdp_fill_inst => [:t1inst_mux, :in0]
  port :inst_s1_bf1 => [:t1inst_mux, :in1]
  port :t1inst_s2 => [:t1inst_mux, :in2]
  port :rb_inst1_s => [:t1inst_mux, :in3]
  port :t1inst_mux_sel0_l => [:t1inst_mux, :sel0_l]
  port :t1inst_mux_sel1_l => [:t1inst_mux, :sel1_l]
  port :t1inst_mux_sel2_l => [:t1inst_mux, :sel2_l]
  port :t1inst_mux_sel3_l => [:t1inst_mux, :sel3_l]

  instance :t2inst_mux, DpMux4ds259, SIZE: 33
  port [:t2inst_mux, :dout] => :t2inst_s1
  port :ifq_fdp_fill_inst => [:t2inst_mux, :in0]
  port :inst_s1_bf1 => [:t2inst_mux, :in1]
  port :t2inst_s2 => [:t2inst_mux, :in2]
  port :rb_inst2_s => [:t2inst_mux, :in3]
  port :t2inst_mux_sel0_l => [:t2inst_mux, :sel0_l]
  port :t2inst_mux_sel1_l => [:t2inst_mux, :sel1_l]
  port :t2inst_mux_sel2_l => [:t2inst_mux, :sel2_l]
  port :t2inst_mux_sel3_l => [:t2inst_mux, :sel3_l]

  instance :t3inst_mux, DpMux4ds259, SIZE: 33
  port [:t3inst_mux, :dout] => :t3inst_s1
  port :ifq_fdp_fill_inst => [:t3inst_mux, :in0]
  port :inst_s1_bf1 => [:t3inst_mux, :in1]
  port :t3inst_s2 => [:t3inst_mux, :in2]
  port :rb_inst3_s => [:t3inst_mux, :in3]
  port :t3inst_mux_sel0_l => [:t3inst_mux, :sel0_l]
  port :t3inst_mux_sel1_l => [:t3inst_mux, :sel1_l]
  port :t3inst_mux_sel2_l => [:t3inst_mux, :sel2_l]
  port :t3inst_mux_sel3_l => [:t3inst_mux, :sel3_l]

  instance :t0_inst_reg, DffS167, SIZE: 33
  port :t0inst_s1 => [:t0_inst_reg, :din]
  port :clk => [:t0_inst_reg, :clk]
  port [:t0_inst_reg, :q] => :t0inst_s2
  port :se => [:t0_inst_reg, :se]
  port :t0_inst_reg_si => [:t0_inst_reg, :si]

  instance :t1_inst_reg, DffS167, SIZE: 33
  port :t1inst_s1 => [:t1_inst_reg, :din]
  port :clk => [:t1_inst_reg, :clk]
  port [:t1_inst_reg, :q] => :t1inst_s2
  port :se => [:t1_inst_reg, :se]
  port :t1_inst_reg_si => [:t1_inst_reg, :si]

  instance :t2_inst_reg, DffS167, SIZE: 33
  port :t2inst_s1 => [:t2_inst_reg, :din]
  port :clk => [:t2_inst_reg, :clk]
  port [:t2_inst_reg, :q] => :t2inst_s2
  port :se => [:t2_inst_reg, :se]
  port :t2_inst_reg_si => [:t2_inst_reg, :si]

  instance :t3_inst_reg, DffS167, SIZE: 33
  port :t3inst_s1 => [:t3_inst_reg, :din]
  port :clk => [:t3_inst_reg, :clk]
  port [:t3_inst_reg, :q] => :t3inst_s2
  port :se => [:t3_inst_reg, :se]
  port :t3_inst_reg_si => [:t3_inst_reg, :si]

  instance :swinst_mux, DpMux4ds259, SIZE: 33
  port [:swinst_mux, :dout] => :inst_s2
  port :t0inst_s2 => [:swinst_mux, :in0]
  port :t1inst_s2 => [:swinst_mux, :in1]
  port :t2inst_s2 => [:swinst_mux, :in2]
  port :t3inst_s2 => [:swinst_mux, :in3]
  port :swinst_mux_sel0_l => [:swinst_mux, :sel0_l]
  port :swinst_mux_sel1_l => [:swinst_mux, :sel1_l]
  port :swinst_mux_sel2_l => [:swinst_mux, :sel2_l]
  port :swinst_mux_sel3_l => [:swinst_mux, :sel3_l]

  instance :rbinst_d_reg, DffS167, SIZE: 33
  port :fdp_inst_s => [:rbinst_d_reg, :din]
  port :clk => [:rbinst_d_reg, :clk]
  port [:rbinst_d_reg, :q] => :inst_d
  port :se => [:rbinst_d_reg, :se]
  port :rbinst_d_reg_si => [:rbinst_d_reg, :si]

  instance :rbinst_e_reg, DffS167, SIZE: 33
  port :inst_d => [:rbinst_e_reg, :din]
  port :clk => [:rbinst_e_reg, :clk]
  port [:rbinst_e_reg, :q] => :inst_e
  port :se => [:rbinst_e_reg, :se]
  port :rbinst_e_reg_si => [:rbinst_e_reg, :si]

  instance :rbinst0_mux, DpMux2es258, SIZE: 33
  port [:rbinst0_mux, :dout] => :rb_inst0_s
  port :inst_d => [:rbinst0_mux, :in0]
  port :inst_e => [:rbinst0_mux, :in1]
  port :rbinst0_mux_sel => [:rbinst0_mux, :sel]

  instance :rbinst1_mux, DpMux2es258, SIZE: 33
  port [:rbinst1_mux, :dout] => :rb_inst1_s
  port :inst_d => [:rbinst1_mux, :in0]
  port :inst_e => [:rbinst1_mux, :in1]
  port :rbinst1_mux_sel => [:rbinst1_mux, :sel]

  instance :rbinst2_mux, DpMux2es258, SIZE: 33
  port [:rbinst2_mux, :dout] => :rb_inst2_s
  port :inst_d => [:rbinst2_mux, :in0]
  port :inst_e => [:rbinst2_mux, :in1]
  port :rbinst2_mux_sel => [:rbinst2_mux, :sel]

  instance :rbinst3_mux, DpMux2es258, SIZE: 33
  port [:rbinst3_mux, :dout] => :rb_inst3_s
  port :inst_d => [:rbinst3_mux, :in0]
  port :inst_e => [:rbinst3_mux, :in1]
  port :rbinst3_mux_sel => [:rbinst3_mux, :sel]

  instance :ckennir0, BwU1Ckenbuf6x
  port [:ckennir0, :clk] => :clk_nir0
  port :rclk => [:ckennir0, :rclk]
  port :ckennir0_en_l => [:ckennir0, :en_l]
  port :ckennir0_tm_l => [:ckennir0, :tm_l]

  instance :t0nir_reg, DffS167, SIZE: 33
  port :icd_fdp_topdata_s1 => [:t0nir_reg, :din]
  port :clk_nir0 => [:t0nir_reg, :clk]
  port [:t0nir_reg, :q] => :t0nir
  port :se => [:t0nir_reg, :se]
  port :t0nir_reg_si => [:t0nir_reg, :si]

  instance :ckennir1, BwU1Ckenbuf6x
  port [:ckennir1, :clk] => :clk_nir1
  port :rclk => [:ckennir1, :rclk]
  port :ckennir1_en_l => [:ckennir1, :en_l]
  port :ckennir1_tm_l => [:ckennir1, :tm_l]

  instance :t1nir_reg, DffS167, SIZE: 33
  port :icd_fdp_topdata_s1 => [:t1nir_reg, :din]
  port :clk_nir1 => [:t1nir_reg, :clk]
  port [:t1nir_reg, :q] => :t1nir
  port :se => [:t1nir_reg, :se]
  port :t1nir_reg_si => [:t1nir_reg, :si]

  instance :ckennir2, BwU1Ckenbuf6x
  port [:ckennir2, :clk] => :clk_nir2
  port :rclk => [:ckennir2, :rclk]
  port :ckennir2_en_l => [:ckennir2, :en_l]
  port :ckennir2_tm_l => [:ckennir2, :tm_l]

  instance :t2nir_reg, DffS167, SIZE: 33
  port :icd_fdp_topdata_s1 => [:t2nir_reg, :din]
  port :clk_nir2 => [:t2nir_reg, :clk]
  port [:t2nir_reg, :q] => :t2nir
  port :se => [:t2nir_reg, :se]
  port :t2nir_reg_si => [:t2nir_reg, :si]

  instance :ckennir3, BwU1Ckenbuf6x
  port [:ckennir3, :clk] => :clk_nir3
  port :rclk => [:ckennir3, :rclk]
  port :ckennir3_en_l => [:ckennir3, :en_l]
  port :ckennir3_tm_l => [:ckennir3, :tm_l]

  instance :t3nir_reg, DffS167, SIZE: 33
  port :icd_fdp_topdata_s1 => [:t3nir_reg, :din]
  port :clk_nir3 => [:t3nir_reg, :clk]
  port [:t3nir_reg, :q] => :t3nir
  port :se => [:t3nir_reg, :se]
  port :t3nir_reg_si => [:t3nir_reg, :si]

  instance :nextnir_mux, DpMux4ds259, SIZE: 33
  port [:nextnir_mux, :dout] => :nirdata_s1
  port :t0nir => [:nextnir_mux, :in0]
  port :t1nir => [:nextnir_mux, :in1]
  port :t2nir => [:nextnir_mux, :in2]
  port :t3nir => [:nextnir_mux, :in3]
  port :nextnir_mux_sel0_l => [:nextnir_mux, :sel0_l]
  port :nextnir_mux_sel1_l => [:nextnir_mux, :sel1_l]
  port :nextnir_mux_sel2_l => [:nextnir_mux, :sel2_l]
  port :nextnir_mux_sel3_l => [:nextnir_mux, :sel3_l]

  behavior do
    clk <= rclk
    t0_ctxt_bf <= (lsu_t0_pctxt_state & fcl_fdp_tctxt_sel_prim[0].replicate(13))
    t1_ctxt_bf <= (lsu_t1_pctxt_state & fcl_fdp_tctxt_sel_prim[1].replicate(13))
    t2_ctxt_bf <= (lsu_t2_pctxt_state & fcl_fdp_tctxt_sel_prim[2].replicate(13))
    t3_ctxt_bf <= (lsu_t3_pctxt_state & fcl_fdp_tctxt_sel_prim[3].replicate(13))
    dmp_ctxt1 <= (dmp_ctxt_unq & (~(tlu_itlb_dmp_nctxt_g | tlu_itlb_dmp_actxt_g)).replicate(13))
    dmp_ctxt2 <= (cat(tlu_itlb_tte_tag_w2[12..7], tlu_itlb_tte_tag_w2[6..0]) & tlu_itlb_dmp_actxt_g.replicate(13))
    dmp_ctxt <= (dmp_ctxt1 | dmp_ctxt2)
    fdp_fcl_pc_oor_vec_f <= cat(t3pc_f[48], t2pc_f[48], t1pc_f[48], t0pc_f[48])
    fdp_icd_vaddr_bf <= pc_bf[47..2]
    fdp_icv_index_bf <= pc_bf[11..5]
    fdp_erb_pc_f <= pc_f
    am_mask <= cat((~fcl_fdp_addr_mask_d).replicate(17), lit(0xffffffff, width: 32))
    pc_d_adj <= (pc_d & am_mask)
    npc_d_adj <= (npc_d & am_mask)
    ifu_exu_pc_d <= pc_d_adj[47..0]
    fdp_fcl_pc_oor_e <= pc_e[48]
    ifu_tlu_pc_oor_e <= pc_e[48]
    ifu_tlu_pc_m <= pc_m
    ifu_tlu_npc_m <= npc_m
    fdp_fcl_swc_s2 <= fdp_inst_s[0]
    fdp_fcl_op_s <= fdp_inst_s[32..31]
    fdp_fcl_op3_s <= fdp_inst_s[25..22]
    fdp_fcl_ibit_s <= fdp_inst_s[14]
    fdp_dtu_inst_s <= fdp_inst_s[32..1]
    retire_pc <= pc_w[47..0]
    sw_ctxt_mux_sel0_l <= fcl_fdp_next_ctxt_bf_l[0]
    sw_ctxt_mux_sel1_l <= fcl_fdp_next_ctxt_bf_l[1]
    sw_ctxt_mux_sel2_l <= fcl_fdp_next_ctxt_bf_l[2]
    sw_ctxt_mux_sel3_l <= fcl_fdp_next_ctxt_bf_l[3]
    curr_ctxt_mux_sel0_l <= fcl_fdp_thr_s2_l[0]
    curr_ctxt_mux_sel1_l <= fcl_fdp_thr_s2_l[1]
    curr_ctxt_mux_sel2_l <= fcl_fdp_thr_s2_l[2]
    curr_ctxt_mux_sel3_l <= fcl_fdp_thr_s2_l[3]
    dmp_ctxt_mux_sel0_l <= fcl_fdp_dmpthr_l[0]
    dmp_ctxt_mux_sel1_l <= fcl_fdp_dmpthr_l[1]
    dmp_ctxt_mux_sel2_l <= fcl_fdp_dmpthr_l[2]
    dmp_ctxt_mux_sel3_l <= fcl_fdp_dmpthr_l[3]
    ifu_exu_pcver_e <= ver_mux_dout
    ver_mux_in0 <= cat(pc_e[47].replicate(16), pc_e[47..0])
    ver_mux_in1 <= cat(
      lit(62, width: 16), lit(35, width: 16), const_maskid, lit(3, width: 8), lit(6, width: 8),
      lit(7, width: 8)
    )
    ver_mux_in2 <= cat(
      lit(0, width: 12), dtu_fdp_thrconf_e[40..29], lit(0, width: 4), dtu_fdp_thrconf_e[28..9],
      lit(0, width: 2), dtu_fdp_thrconf_e[8..3], lit(0, width: 5), dtu_fdp_thrconf_e[2..0]
    )
    t0_pcbf_mux_in0 <= cat(fcl_fdp_pcoor_vec_f[0], t0pc_f[47..0])
    t0_pcbf_mux_in3 <= cat(lit(0, width: 1), exu_ifu_brpc_e)
    t0_pcbf_mux_sel0_l <= fcl_fdp_tpcbf_sel_old_bf_l[0]
    t0_pcbf_mux_sel1_l <= fcl_fdp_tpcbf_sel_pcp4_bf_l[0]
    t0_pcbf_mux_sel2_l <= fcl_fdp_tpcbf_sel_trap_bf_l[0]
    t0_pcbf_mux_sel3_l <= fcl_fdp_tpcbf_sel_brpc_bf_l[0]
    t1_pcbf_mux_in0 <= cat(fcl_fdp_pcoor_vec_f[1], t1pc_f[47..0])
    t1_pcbf_mux_in3 <= cat(lit(0, width: 1), exu_ifu_brpc_e)
    t1_pcbf_mux_sel0_l <= fcl_fdp_tpcbf_sel_old_bf_l[1]
    t1_pcbf_mux_sel1_l <= fcl_fdp_tpcbf_sel_pcp4_bf_l[1]
    t1_pcbf_mux_sel2_l <= fcl_fdp_tpcbf_sel_trap_bf_l[1]
    t1_pcbf_mux_sel3_l <= fcl_fdp_tpcbf_sel_brpc_bf_l[1]
    t2_pcbf_mux_in0 <= cat(fcl_fdp_pcoor_vec_f[2], t2pc_f[47..0])
    t2_pcbf_mux_in3 <= cat(lit(0, width: 1), exu_ifu_brpc_e)
    t2_pcbf_mux_sel0_l <= fcl_fdp_tpcbf_sel_old_bf_l[2]
    t2_pcbf_mux_sel1_l <= fcl_fdp_tpcbf_sel_pcp4_bf_l[2]
    t2_pcbf_mux_sel2_l <= fcl_fdp_tpcbf_sel_trap_bf_l[2]
    t2_pcbf_mux_sel3_l <= fcl_fdp_tpcbf_sel_brpc_bf_l[2]
    t3_pcbf_mux_in0 <= cat(fcl_fdp_pcoor_vec_f[3], t3pc_f[47..0])
    t3_pcbf_mux_in3 <= cat(lit(0, width: 1), exu_ifu_brpc_e)
    t3_pcbf_mux_sel0_l <= fcl_fdp_tpcbf_sel_old_bf_l[3]
    t3_pcbf_mux_sel1_l <= fcl_fdp_tpcbf_sel_pcp4_bf_l[3]
    t3_pcbf_mux_sel2_l <= fcl_fdp_tpcbf_sel_trap_bf_l[3]
    t3_pcbf_mux_sel3_l <= fcl_fdp_tpcbf_sel_brpc_bf_l[3]
    t0_pcf_reg_si <= lit(0, width: 49)
    t1_pcf_reg_si <= lit(0, width: 49)
    t2_pcf_reg_si <= lit(0, width: 49)
    t3_pcf_reg_si <= lit(0, width: 49)
    swpc_mux_in0 <= t0pc_f[47..0]
    swpc_mux_in1 <= t1pc_f[47..0]
    swpc_mux_in2 <= t2pc_f[47..0]
    swpc_mux_in3 <= t3pc_f[47..0]
    swpc_mux_sel0_l <= fcl_fdp_next_thr_bf_l[0]
    swpc_mux_sel1_l <= fcl_fdp_next_thr_bf_l[1]
    swpc_mux_sel2_l <= fcl_fdp_next_thr_bf_l[2]
    swpc_mux_sel3_l <= fcl_fdp_next_thr_bf_l[3]
    pc_bf <= pcbf_mux_dout
    pcbf_mux_in1 <= nextpc_nosw_bf[47..0]
    pcf_reg_si <= lit(0, width: 48)
    trap_pc0_mux_sel0_l <= fcl_fdp_trrbpc_sel_trap_bf_l[0]
    trap_pc0_mux_sel1_l <= fcl_fdp_trrbpc_sel_rb_bf_l[0]
    trap_pc0_mux_sel2_l <= fcl_fdp_trrbpc_sel_pcs_bf_l[0]
    trap_pc0_mux_sel3_l <= fcl_fdp_trrbpc_sel_err_bf_l[0]
    trap_pc1_mux_sel0_l <= fcl_fdp_trrbpc_sel_trap_bf_l[1]
    trap_pc1_mux_sel1_l <= fcl_fdp_trrbpc_sel_rb_bf_l[1]
    trap_pc1_mux_sel2_l <= fcl_fdp_trrbpc_sel_pcs_bf_l[1]
    trap_pc1_mux_sel3_l <= fcl_fdp_trrbpc_sel_err_bf_l[1]
    trap_pc2_mux_sel0_l <= fcl_fdp_trrbpc_sel_trap_bf_l[2]
    trap_pc2_mux_sel1_l <= fcl_fdp_trrbpc_sel_rb_bf_l[2]
    trap_pc2_mux_sel2_l <= fcl_fdp_trrbpc_sel_pcs_bf_l[2]
    trap_pc2_mux_sel3_l <= fcl_fdp_trrbpc_sel_err_bf_l[2]
    trap_pc3_mux_sel0_l <= fcl_fdp_trrbpc_sel_trap_bf_l[3]
    trap_pc3_mux_sel1_l <= fcl_fdp_trrbpc_sel_rb_bf_l[3]
    trap_pc3_mux_sel2_l <= fcl_fdp_trrbpc_sel_pcs_bf_l[3]
    trap_pc3_mux_sel3_l <= fcl_fdp_trrbpc_sel_err_bf_l[3]
    pcp4_mux_in2 <= cat(fcl_fdp_pcoor_f, pc_f)
    t0pcf_mux_in1 <= cat(fcl_fdp_pcoor_vec_f[0], t0pc_f[47..0])
    t0pcf_mux_sel0_l <= fcl_fdp_nextpcs_sel_pcs_f_l[0]
    t0pcf_mux_sel1_l <= fcl_fdp_nextpcs_sel_pcf_f_l[0]
    t0pcf_mux_sel2_l <= fcl_fdp_nextpcs_sel_pcd_f_l[0]
    t0pcf_mux_sel3_l <= fcl_fdp_nextpcs_sel_pce_f_l[0]
    t1pcf_mux_in1 <= cat(fcl_fdp_pcoor_vec_f[1], t1pc_f[47..0])
    t1pcf_mux_sel0_l <= fcl_fdp_nextpcs_sel_pcs_f_l[1]
    t1pcf_mux_sel1_l <= fcl_fdp_nextpcs_sel_pcf_f_l[1]
    t1pcf_mux_sel2_l <= fcl_fdp_nextpcs_sel_pcd_f_l[1]
    t1pcf_mux_sel3_l <= fcl_fdp_nextpcs_sel_pce_f_l[1]
    t2pcf_mux_in1 <= cat(fcl_fdp_pcoor_vec_f[2], t2pc_f[47..0])
    t2pcf_mux_sel0_l <= fcl_fdp_nextpcs_sel_pcs_f_l[2]
    t2pcf_mux_sel1_l <= fcl_fdp_nextpcs_sel_pcf_f_l[2]
    t2pcf_mux_sel2_l <= fcl_fdp_nextpcs_sel_pcd_f_l[2]
    t2pcf_mux_sel3_l <= fcl_fdp_nextpcs_sel_pce_f_l[2]
    t3pcf_mux_in1 <= cat(fcl_fdp_pcoor_vec_f[3], t3pc_f[47..0])
    t3pcf_mux_sel0_l <= fcl_fdp_nextpcs_sel_pcs_f_l[3]
    t3pcf_mux_sel1_l <= fcl_fdp_nextpcs_sel_pcf_f_l[3]
    t3pcf_mux_sel2_l <= fcl_fdp_nextpcs_sel_pcd_f_l[3]
    t3pcf_mux_sel3_l <= fcl_fdp_nextpcs_sel_pce_f_l[3]
    t0pcs_reg_si <= lit(0, width: 49)
    t1pcs_reg_si <= lit(0, width: 49)
    t2pcs_reg_si <= lit(0, width: 49)
    t3pcs_reg_si <= lit(0, width: 49)
    pcs_mux_sel0_l <= fcl_fdp_thr_s2_l[0]
    pcs_mux_sel1_l <= fcl_fdp_thr_s2_l[1]
    pcs_mux_sel2_l <= fcl_fdp_thr_s2_l[2]
    pcs_mux_sel3_l <= fcl_fdp_thr_s2_l[3]
    npcs_mux_sel0_l <= fcl_fdp_thr_s2_l[0]
    npcs_mux_sel1_l <= fcl_fdp_thr_s2_l[1]
    npcs_mux_sel2_l <= fcl_fdp_thr_s2_l[2]
    npcs_mux_sel3_l <= fcl_fdp_thr_s2_l[3]
    pcd_reg_si <= lit(0, width: 49)
    npcd_reg_si <= lit(0, width: 49)
    pce_reg_si <= lit(0, width: 49)
    npce_reg_si <= lit(0, width: 49)
    pcm_reg_si <= lit(0, width: 49)
    npcm_reg_si <= lit(0, width: 49)
    pcw_reg_si <= lit(0, width: 49)
    npcw_reg_si <= lit(0, width: 49)
    pc_inc_a <= pc_f[47..2]
    t0tnpc_mux_sel0_l <= fcl_fdp_thrtnpc_sel_tnpc_l[0]
    t0tnpc_mux_sel1_l <= fcl_fdp_thrtnpc_sel_npcw_l[0]
    t0tnpc_mux_sel2_l <= fcl_fdp_thrtnpc_sel_pcf_l[0]
    t0tnpc_mux_sel3_l <= fcl_fdp_thrtnpc_sel_old_l[0]
    t1tnpc_mux_sel0_l <= fcl_fdp_thrtnpc_sel_tnpc_l[1]
    t1tnpc_mux_sel1_l <= fcl_fdp_thrtnpc_sel_npcw_l[1]
    t1tnpc_mux_sel2_l <= fcl_fdp_thrtnpc_sel_pcf_l[1]
    t1tnpc_mux_sel3_l <= fcl_fdp_thrtnpc_sel_old_l[1]
    t2tnpc_mux_sel0_l <= fcl_fdp_thrtnpc_sel_tnpc_l[2]
    t2tnpc_mux_sel1_l <= fcl_fdp_thrtnpc_sel_npcw_l[2]
    t2tnpc_mux_sel2_l <= fcl_fdp_thrtnpc_sel_pcf_l[2]
    t2tnpc_mux_sel3_l <= fcl_fdp_thrtnpc_sel_old_l[2]
    t3tnpc_mux_sel0_l <= fcl_fdp_thrtnpc_sel_tnpc_l[3]
    t3tnpc_mux_sel1_l <= fcl_fdp_thrtnpc_sel_npcw_l[3]
    t3tnpc_mux_sel2_l <= fcl_fdp_thrtnpc_sel_pcf_l[3]
    t3tnpc_mux_sel3_l <= fcl_fdp_thrtnpc_sel_old_l[3]
    t0tnpcf_reg_si <= lit(0, width: 49)
    t1tnpcf_reg_si <= lit(0, width: 49)
    t2tnpcf_reg_si <= lit(0, width: 49)
    t3tnpcf_reg_si <= lit(0, width: 49)
    nxttpc_mux_sel0_l <= fcl_fdp_thr_s2_l[0]
    nxttpc_mux_sel1_l <= fcl_fdp_thr_s2_l[1]
    nxttpc_mux_sel2_l <= fcl_fdp_thr_s2_l[2]
    nxttpc_mux_sel3_l <= fcl_fdp_thr_s2_l[3]
    instout_mux_in2 <= lit(0x2000000, width: 33)
    t0inst_mux_sel0_l <= fcl_fdp_tinst_sel_ifq_s_l[0]
    t0inst_mux_sel1_l <= fcl_fdp_tinst_sel_curr_s_l[0]
    t0inst_mux_sel2_l <= fcl_fdp_tinst_sel_old_s_l[0]
    t0inst_mux_sel3_l <= fcl_fdp_tinst_sel_rb_s_l[0]
    t1inst_mux_sel0_l <= fcl_fdp_tinst_sel_ifq_s_l[1]
    t1inst_mux_sel1_l <= fcl_fdp_tinst_sel_curr_s_l[1]
    t1inst_mux_sel2_l <= fcl_fdp_tinst_sel_old_s_l[1]
    t1inst_mux_sel3_l <= fcl_fdp_tinst_sel_rb_s_l[1]
    t2inst_mux_sel0_l <= fcl_fdp_tinst_sel_ifq_s_l[2]
    t2inst_mux_sel1_l <= fcl_fdp_tinst_sel_curr_s_l[2]
    t2inst_mux_sel2_l <= fcl_fdp_tinst_sel_old_s_l[2]
    t2inst_mux_sel3_l <= fcl_fdp_tinst_sel_rb_s_l[2]
    t3inst_mux_sel0_l <= fcl_fdp_tinst_sel_ifq_s_l[3]
    t3inst_mux_sel1_l <= fcl_fdp_tinst_sel_curr_s_l[3]
    t3inst_mux_sel2_l <= fcl_fdp_tinst_sel_old_s_l[3]
    t3inst_mux_sel3_l <= fcl_fdp_tinst_sel_rb_s_l[3]
    t0_inst_reg_si <= lit(0, width: 33)
    t1_inst_reg_si <= lit(0, width: 33)
    t2_inst_reg_si <= lit(0, width: 33)
    t3_inst_reg_si <= lit(0, width: 33)
    swinst_mux_sel0_l <= fcl_fdp_thr_s2_l[0]
    swinst_mux_sel1_l <= fcl_fdp_thr_s2_l[1]
    swinst_mux_sel2_l <= fcl_fdp_thr_s2_l[2]
    swinst_mux_sel3_l <= fcl_fdp_thr_s2_l[3]
    rbinst_d_reg_si <= lit(0, width: 33)
    rbinst_e_reg_si <= lit(0, width: 33)
    rbinst0_mux_sel <= fcl_fdp_rbinst_sel_inste_s[0]
    rbinst1_mux_sel <= fcl_fdp_rbinst_sel_inste_s[1]
    rbinst2_mux_sel <= fcl_fdp_rbinst_sel_inste_s[2]
    rbinst3_mux_sel <= fcl_fdp_rbinst_sel_inste_s[3]
    ckennir0_en_l <= fcl_fdp_thr_s1_l[0]
    ckennir0_tm_l <= (~se)
    t0nir_reg_si <= lit(0, width: 33)
    ckennir1_en_l <= fcl_fdp_thr_s1_l[1]
    ckennir1_tm_l <= (~se)
    t1nir_reg_si <= lit(0, width: 33)
    ckennir2_en_l <= fcl_fdp_thr_s1_l[2]
    ckennir2_tm_l <= (~se)
    t2nir_reg_si <= lit(0, width: 33)
    ckennir3_en_l <= fcl_fdp_thr_s1_l[3]
    ckennir3_tm_l <= (~se)
    t3nir_reg_si <= lit(0, width: 33)
    nextnir_mux_sel0_l <= fcl_fdp_nirthr_s1_l[0]
    nextnir_mux_sel1_l <= fcl_fdp_nirthr_s1_l[1]
    nextnir_mux_sel2_l <= fcl_fdp_nirthr_s1_l[2]
    nextnir_mux_sel3_l <= fcl_fdp_nirthr_s1_l[3]
    pcinc_f_1_0 <= pc_f[1..0]
    pcinc_f_48_48 <= ((((~pc_f[47]) & pc_inc_a_inc[45]) & (~fcl_fdp_mask32b_f)) | fcl_fdp_pcoor_f)
    pcinc_f <= cat(pcinc_f_48_48, pc_inc_a_inc, pcinc_f_1_0)
    ifu_exu_rs1_s_3_0 <= fdp_inst_s[18..15]
    ifu_exu_rs1_s_4_4 <= (fdp_inst_s[19] ^ (fdp_inst_s[18] & fcl_fdp_oddwin_s))
    ifu_exu_rs1_s <= cat(ifu_exu_rs1_s_4_4, ifu_exu_rs1_s_3_0)
    ifu_exu_rs2_s_3_0 <= fdp_inst_s[4..1]
    ifu_exu_rs2_s_4_4 <= (fdp_inst_s[5] ^ (fdp_inst_s[4] & fcl_fdp_oddwin_s))
    ifu_exu_rs2_s <= cat(ifu_exu_rs2_s_4_4, ifu_exu_rs2_s_3_0)
    ifu_exu_rs3_s_3_0 <= fdp_inst_s[29..26]
    ifu_exu_rs3_s_4_4 <= (fdp_inst_s[30] ^ (fdp_inst_s[29] & fcl_fdp_oddwin_s))
    ifu_exu_rs3_s <= cat(ifu_exu_rs3_s_4_4, ifu_exu_rs3_s_3_0)
    so <= lit(0, width: 1)
  end
end

# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_byp_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/ifu/rtl/ifu_ftu_byp_dp.v:35 (fixed configuration)
class IfuFtuBypDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_byp_dp"
  end

  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_muxtest
  input :tcu_dectest
  input :mbi_cambist_run
  input :mbi_addr, width: 6
  input :agd_mbist_wdata_bf, width: 8
  input :ftp_mbi_icd_read_en_bf
  input :ftp_mbi_ict_read_en_bf
  input :itc_mbi_itb_read_en
  input :cmu_fill_inst0, width: 33
  input :cmu_fill_inst1, width: 33
  input :cmu_fill_inst2, width: 33
  input :cmu_fill_inst3, width: 33
  input :icd_bus_0_instr_c, width: 33
  input :icd_bus_1_instr_c, width: 33
  input :icd_bus_2_instr_c, width: 33
  input :icd_bus_3_instr_c, width: 33
  input :agc_instr_bp_sel_c, width: 3
  input :agc_asi_sel_word_c, width: 4
  input :agc_sel_tg_data_f, width: 8
  input :ict_itlb_way_0_tag_f, width: 30
  input :ict_itlb_way_1_tag_f, width: 30
  input :ict_itlb_way_2_tag_f, width: 30
  input :ict_itlb_way_3_tag_f, width: 30
  input :ict_itlb_way_4_tag_f, width: 30
  input :ict_itlb_way_5_tag_f, width: 30
  input :ict_itlb_way_6_tag_f, width: 30
  input :ict_itlb_way_7_tag_f, width: 30
  input :itb_tte_data, width: 38
  input :itb_tte_tag, width: 66
  input :itb_tte_u_bit
  input :ftu_paddr, width: 27
  input :itb_cam_hit_c
  input :itb_itb_mhit_c
  input :itb_tte_data_parity
  input :agc_itb_tag_perr_c
  input :itc_itb_data_sz_1
  input :ftp_sel_mbist_itb_cycle0
  input :ftp_sel_mbist_itb_cycle1
  input :ftp_sel_mbist_itb_cycle2
  input :ftp_sel_mbist_itb_cycle3
  input :ftp_sel_itlb_tag_cntx0_c
  input :ftp_sel_itlb_tag_cntx1_c
  input :ftp_sel_itlb_data_c
  input :ftp_sel_itlb_pa_c
  output :ftu_instr_0_c, width: 33
  output :ftu_instr_1_c, width: 33
  output :ftu_instr_2_c, width: 33
  output :ftu_instr_3_c, width: 33
  output :ic_rd_data, width: 33
  output :ic_dmo_rd_data, width: 33
  output :tg_rd_data, width: 30
  output :it_rd_data, width: 64
  output :ftu_mbi_ict_fail
  output :ftu_mbi_icd_fail
  output :ftu_mbi_itb_fail
  output :ftu_mbi_tlb_data_cmp
  output :ftu_mbi_tlb_used
  output :ftu_mbi_tlb_valid
  output :ict_itlb_way_0_tag_f_rep0, width: 29
  output :ict_itlb_way_1_tag_f_rep0, width: 29
  output :ict_itlb_way_2_tag_f_rep0, width: 29
  output :ict_itlb_way_3_tag_f_rep0, width: 29
  output :ict_itlb_way_4_tag_f_rep0, width: 29
  output :ict_itlb_way_5_tag_f_rep0, width: 29
  output :ict_itlb_way_6_tag_f_rep0, width: 29
  output :ict_itlb_way_7_tag_f_rep0, width: 29
  output :scan_out

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :by_pass_i0i1_f_reg_scanin
  wire :by_pass_i0i1_f_reg_scanout
  wire :by_pass_instr_1_f, width: 33
  wire :by_pass_instr_0_f, width: 33
  wire :by_pass_i2i3_f_reg_scanin
  wire :by_pass_i2i3_f_reg_scanout
  wire :by_pass_instr_3_f, width: 33
  wire :by_pass_instr_2_f, width: 33
  wire :by_pass_i0i1_c_reg_scanin
  wire :by_pass_i0i1_c_reg_scanout
  wire :by_pass_instr_1_c, width: 33
  wire :by_pass_instr_0_c, width: 33
  wire :by_pass_i2i3_c_reg_scanin
  wire :by_pass_i2i3_c_reg_scanout
  wire :by_pass_instr_3_c, width: 33
  wire :by_pass_instr_2_c, width: 33
  wire :tcu_muxtest_rep0
  wire :tcu_muxtest_rep1
  wire :icd_bus_2_instr_reordered_c, width: 33
  wire :icd_bus_3_instr_reordered_c, width: 33
  wire :asi_word_muxx_scanin
  wire :asi_word_muxx_scanout
  wire :asi_tag_mux_scanin
  wire :asi_tag_mux_scanout
  wire :asi_itlb_mux_scanin
  wire :asi_itlb_mux_scanout
  wire :itlb_bist_mux_scanin
  wire :itlb_bist_mux_scanout
  wire :mbist_wdata_3_ff, width: 8
  wire :itt_itd_cmp_data, width: 32
  wire :tag_mbist_wdata, width: 66
  wire :data_mbist_wdata, width: 38
  wire :itlb_w_bist_data_mux_scanin
  wire :itlb_w_bist_data_mux_scanout
  wire :mbist_cmp_data_4_ff, width: 32
  wire :bist_data_stage_a_scanin
  wire :bist_data_stage_a_scanout
  wire :mbist_wdata_2_ff, width: 8
  wire :cambist_run_ff
  wire :mbist_addr_1, width: 6
  wire :bist_data_stage_b_scanin
  wire :bist_data_stage_b_scanout
  wire :mbist_wdata_4_ff, width: 8
  wire :bist_data_stage_dup_b_scanin
  wire :bist_data_stage_dup_b_scanout
  wire :mbist_wdata_4_dup_ff, width: 8
  wire :mbist_addr_2, width: 6
  wire :bist_data_stage_c_scanin
  wire :bist_data_stage_c_scanout
  wire :mbist_itb_read_en_2_ff
  wire :mbist_itb_read_en_3_ff
  wire :it_mbist_fail_q
  wire :mbist_icd_read_en_2_ff
  wire :mbist_icd_read_en_3_ff
  wire :ict_mbist_fail_q
  wire :icd_mbist_fail_q
  wire :mbist_ict_read_en_2_ff
  wire :mbist_addr_3, width: 6
  wire :mbist_itb_read_en_4_ff
  wire :mbist_icd_read_en_4_ff
  wire :mbist_ict_read_en_3_ff
  wire :mbist_addr_4, width: 6
  wire :ict_mbist_fail_unq_l
  wire :icd_mbist_fail_31_0_l
  wire :icd_mbist_fail_32
  wire :mbist_it_fail_unq_l
  wire :ict_mbist_fail_unq
  wire :icd_mbist_fail_31_0
  wire :mbist_it_fail_unq
  wire :cambist_run_ff_l
  wire :sel_mbist_itb_cycle1_l
  wire :icd_mbist_fail_unq
  wire :mbist_it_read_en
  wire :rbit_modify_unused
  wire :sel_mbist_itb_cycle1_l_ff
  wire :itb_data_for_cam_scanin
  wire :itb_data_for_cam_scanout
  wire :itb_tte_data_1, width: 6
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :by_pass_i0i1_f_reg_din, width: 66
  wire :by_pass_i0i1_f_reg_en
  wire :by_pass_i0i1_f_reg_dout, width: 66
  wire :by_pass_i2i3_f_reg_din, width: 66
  wire :by_pass_i2i3_f_reg_en
  wire :by_pass_i2i3_f_reg_dout, width: 66
  wire :by_pass_i0i1_c_reg_din, width: 66
  wire :by_pass_i0i1_c_reg_en
  wire :by_pass_i0i1_c_reg_dout, width: 66
  wire :by_pass_i2i3_c_reg_din, width: 66
  wire :by_pass_i2i3_c_reg_en
  wire :by_pass_i2i3_c_reg_dout, width: 66
  wire :inst_01_bp_mux_din0, width: 66
  wire :inst_01_bp_mux_din1, width: 66
  wire :inst_01_bp_mux_din2, width: 66
  wire :inst_01_bp_mux_din3, width: 66
  wire :inst_01_bp_mux_sel0
  wire :inst_01_bp_mux_sel1
  wire :inst_01_bp_mux_sel2
  wire :inst_01_bp_mux_dout, width: 66
  wire :inst_23_bp_mux_din0, width: 66
  wire :inst_23_bp_mux_din1, width: 66
  wire :inst_23_bp_mux_din2, width: 66
  wire :inst_23_bp_mux_din3, width: 66
  wire :inst_23_bp_mux_sel0
  wire :inst_23_bp_mux_sel1
  wire :inst_23_bp_mux_sel2
  wire :inst_23_bp_mux_dout, width: 66
  wire :asi_word_muxx_sel0
  wire :asi_word_muxx_sel1
  wire :asi_word_muxx_sel2
  wire :asi_word_muxx_sel3
  wire :asi_word_muxx_en
  wire :asi_word_muxx_dout, width: 33
  wire :ic_dmo_rd_data_buf_dout, width: 33
  wire :way_0_tag_buff_rep0_din, width: 29
  wire :way_0_tag_buff_rep0_dout, width: 29
  wire :way_1_tag_buff_rep0_din, width: 29
  wire :way_1_tag_buff_rep0_dout, width: 29
  wire :way_2_tag_buff_rep0_din, width: 29
  wire :way_2_tag_buff_rep0_dout, width: 29
  wire :way_3_tag_buff_rep0_din, width: 29
  wire :way_3_tag_buff_rep0_dout, width: 29
  wire :way_4_tag_buff_rep0_din, width: 29
  wire :way_4_tag_buff_rep0_dout, width: 29
  wire :way_5_tag_buff_rep0_din, width: 29
  wire :way_5_tag_buff_rep0_dout, width: 29
  wire :way_6_tag_buff_rep0_din, width: 29
  wire :way_6_tag_buff_rep0_dout, width: 29
  wire :way_7_tag_buff_rep0_din, width: 29
  wire :way_7_tag_buff_rep0_dout, width: 29
  wire :asi_tag_mux_sel0
  wire :asi_tag_mux_sel1
  wire :asi_tag_mux_sel2
  wire :asi_tag_mux_sel3
  wire :asi_tag_mux_sel4
  wire :asi_tag_mux_sel5
  wire :asi_tag_mux_sel6
  wire :asi_tag_mux_sel7
  wire :asi_tag_mux_en
  wire :asi_tag_mux_dout, width: 30
  wire :asi_itlb_mux_din0, width: 64
  wire :asi_itlb_mux_din1, width: 64
  wire :asi_itlb_mux_din2, width: 64
  wire :asi_itlb_mux_din3, width: 64
  wire :asi_itlb_mux_en
  wire :asi_itlb_mux_dout, width: 64
  wire :itlb_bist_mux_din0, width: 32
  wire :itlb_bist_mux_din1, width: 32
  wire :itlb_bist_mux_din2, width: 32
  wire :itlb_bist_mux_din3, width: 32
  wire :itlb_bist_mux_en
  wire :itlb_bist_mux_dout, width: 32
  wire :itlb_w_bist_data_mux_din0, width: 32
  wire :itlb_w_bist_data_mux_din1, width: 32
  wire :itlb_w_bist_data_mux_din2, width: 32
  wire :itlb_w_bist_data_mux_din3, width: 32
  wire :itlb_w_bist_data_mux_en
  wire :itlb_w_bist_data_mux_dout, width: 32
  wire :bist_data_stage_a_din, width: 16
  wire :bist_data_stage_a_en
  wire :bist_data_stage_a_dout, width: 16
  wire :bist_data_stage_b_din, width: 15
  wire :bist_data_stage_b_en
  wire :bist_data_stage_b_dout, width: 15
  wire :bist_data_stage_dup_b_din, width: 14
  wire :bist_data_stage_dup_b_en
  wire :bist_data_stage_dup_b_dout, width: 14
  wire :bist_data_stage_c_din, width: 16
  wire :bist_data_stage_c_en
  wire :bist_data_stage_c_dout, width: 16
  wire :ict_fail_detect_din0, width: 32
  wire :ict_fail_detect_din1, width: 32
  wire :icd_fail_detect_din0, width: 32
  wire :icd_fail_detect_din1, width: 32
  wire :icd_fail_detect_xnor_din0
  wire :icd_fail_detect_xnor_din1
  wire :ict_fail_macro_din, width: 5
  wire :ict_fail_macro_dout, width: 5
  wire :fail_qual_din0, width: 5
  wire :fail_qual_din1, width: 5
  wire :fail_qual_dout, width: 5
  wire :itb_data_for_cam_din, width: 16
  wire :itb_data_for_cam_en
  wire :itb_data_for_cam_dout, width: 16
  wire :cambist_cmp_din0, width: 8
  wire :cambist_cmp_din1, width: 8
  wire :mbist_addr_1_3_0, width: 4
  wire :mbist_addr_1_5_4, width: 2
  wire :mbist_wdata_3_ff_2_0, width: 3
  wire :mbist_wdata_3_ff_7_3, width: 5
  wire :mbist_addr_4_4_0, width: 5
  wire :mbist_addr_4_5_5

  instance :test_rep0, IfuFtuBypDpBuffMacroDbuff32xStackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :by_pass_i0i1_f_reg, IfuFtuBypDpMsffMacroStack66cWidth66
  port :by_pass_i0i1_f_reg_din => [:by_pass_i0i1_f_reg, :din]
  port :l2clk => [:by_pass_i0i1_f_reg, :clk]
  port :by_pass_i0i1_f_reg_en => [:by_pass_i0i1_f_reg, :en]
  port :se => [:by_pass_i0i1_f_reg, :se]
  port :by_pass_i0i1_f_reg_scanin => [:by_pass_i0i1_f_reg, :scan_in]
  port :siclk => [:by_pass_i0i1_f_reg, :siclk]
  port :soclk => [:by_pass_i0i1_f_reg, :soclk]
  port :pce_ov => [:by_pass_i0i1_f_reg, :pce_ov]
  port :stop => [:by_pass_i0i1_f_reg, :stop]
  port [:by_pass_i0i1_f_reg, :dout] => :by_pass_i0i1_f_reg_dout
  port [:by_pass_i0i1_f_reg, :scan_out] => :by_pass_i0i1_f_reg_scanout

  instance :by_pass_i2i3_f_reg, IfuFtuBypDpMsffMacroStack66cWidth66
  port :by_pass_i2i3_f_reg_din => [:by_pass_i2i3_f_reg, :din]
  port :l2clk => [:by_pass_i2i3_f_reg, :clk]
  port :by_pass_i2i3_f_reg_en => [:by_pass_i2i3_f_reg, :en]
  port :se => [:by_pass_i2i3_f_reg, :se]
  port :by_pass_i2i3_f_reg_scanin => [:by_pass_i2i3_f_reg, :scan_in]
  port :siclk => [:by_pass_i2i3_f_reg, :siclk]
  port :soclk => [:by_pass_i2i3_f_reg, :soclk]
  port :pce_ov => [:by_pass_i2i3_f_reg, :pce_ov]
  port :stop => [:by_pass_i2i3_f_reg, :stop]
  port [:by_pass_i2i3_f_reg, :dout] => :by_pass_i2i3_f_reg_dout
  port [:by_pass_i2i3_f_reg, :scan_out] => :by_pass_i2i3_f_reg_scanout

  instance :by_pass_i0i1_c_reg, IfuFtuBypDpMsffMacroStack66cWidth66
  port :by_pass_i0i1_c_reg_din => [:by_pass_i0i1_c_reg, :din]
  port :l2clk => [:by_pass_i0i1_c_reg, :clk]
  port :by_pass_i0i1_c_reg_en => [:by_pass_i0i1_c_reg, :en]
  port :se => [:by_pass_i0i1_c_reg, :se]
  port :by_pass_i0i1_c_reg_scanin => [:by_pass_i0i1_c_reg, :scan_in]
  port :siclk => [:by_pass_i0i1_c_reg, :siclk]
  port :soclk => [:by_pass_i0i1_c_reg, :soclk]
  port :pce_ov => [:by_pass_i0i1_c_reg, :pce_ov]
  port :stop => [:by_pass_i0i1_c_reg, :stop]
  port [:by_pass_i0i1_c_reg, :dout] => :by_pass_i0i1_c_reg_dout
  port [:by_pass_i0i1_c_reg, :scan_out] => :by_pass_i0i1_c_reg_scanout

  instance :by_pass_i2i3_c_reg, IfuFtuBypDpMsffMacroStack66cWidth66
  port :by_pass_i2i3_c_reg_din => [:by_pass_i2i3_c_reg, :din]
  port :l2clk => [:by_pass_i2i3_c_reg, :clk]
  port :by_pass_i2i3_c_reg_en => [:by_pass_i2i3_c_reg, :en]
  port :se => [:by_pass_i2i3_c_reg, :se]
  port :by_pass_i2i3_c_reg_scanin => [:by_pass_i2i3_c_reg, :scan_in]
  port :siclk => [:by_pass_i2i3_c_reg, :siclk]
  port :soclk => [:by_pass_i2i3_c_reg, :soclk]
  port :pce_ov => [:by_pass_i2i3_c_reg, :pce_ov]
  port :stop => [:by_pass_i2i3_c_reg, :stop]
  port [:by_pass_i2i3_c_reg, :dout] => :by_pass_i2i3_c_reg_dout
  port [:by_pass_i2i3_c_reg, :scan_out] => :by_pass_i2i3_c_reg_scanout

  instance :tst_mux_rep0, IfuFtuBypDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :inst_01_bp_mux, IfuFtuBypDpMuxMacroMuxPgpePorts4Stack66cWidth66
  port :inst_01_bp_mux_din0 => [:inst_01_bp_mux, :din0]
  port :inst_01_bp_mux_din1 => [:inst_01_bp_mux, :din1]
  port :inst_01_bp_mux_din2 => [:inst_01_bp_mux, :din2]
  port :inst_01_bp_mux_din3 => [:inst_01_bp_mux, :din3]
  port :inst_01_bp_mux_sel0 => [:inst_01_bp_mux, :sel0]
  port :inst_01_bp_mux_sel1 => [:inst_01_bp_mux, :sel1]
  port :inst_01_bp_mux_sel2 => [:inst_01_bp_mux, :sel2]
  port :tcu_muxtest_rep0 => [:inst_01_bp_mux, :muxtst]
  port :test => [:inst_01_bp_mux, :test]
  port [:inst_01_bp_mux, :dout] => :inst_01_bp_mux_dout

  instance :tst_mux_rep1, IfuFtuBypDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep1, :din]
  port [:tst_mux_rep1, :dout] => :tcu_muxtest_rep1

  instance :inst_23_bp_mux, IfuFtuBypDpMuxMacroDmux8xMuxPgpePorts4Stack66cWidth66
  port :inst_23_bp_mux_din0 => [:inst_23_bp_mux, :din0]
  port :inst_23_bp_mux_din1 => [:inst_23_bp_mux, :din1]
  port :inst_23_bp_mux_din2 => [:inst_23_bp_mux, :din2]
  port :inst_23_bp_mux_din3 => [:inst_23_bp_mux, :din3]
  port :inst_23_bp_mux_sel0 => [:inst_23_bp_mux, :sel0]
  port :inst_23_bp_mux_sel1 => [:inst_23_bp_mux, :sel1]
  port :inst_23_bp_mux_sel2 => [:inst_23_bp_mux, :sel2]
  port :tcu_muxtest_rep1 => [:inst_23_bp_mux, :muxtst]
  port :test => [:inst_23_bp_mux, :test]
  port [:inst_23_bp_mux, :dout] => :inst_23_bp_mux_dout

  instance :asi_word_muxx, IfuFtuBypDpMsffMacroMuxAonpePorts4Stack34cWidth33
  port :icd_bus_0_instr_c => [:asi_word_muxx, :din0]
  port :asi_word_muxx_sel0 => [:asi_word_muxx, :sel0]
  port :icd_bus_1_instr_c => [:asi_word_muxx, :din1]
  port :asi_word_muxx_sel1 => [:asi_word_muxx, :sel1]
  port :icd_bus_2_instr_reordered_c => [:asi_word_muxx, :din2]
  port :asi_word_muxx_sel2 => [:asi_word_muxx, :sel2]
  port :icd_bus_3_instr_reordered_c => [:asi_word_muxx, :din3]
  port :asi_word_muxx_sel3 => [:asi_word_muxx, :sel3]
  port :l2clk => [:asi_word_muxx, :clk]
  port :asi_word_muxx_en => [:asi_word_muxx, :en]
  port :tcu_se_scancollar_out => [:asi_word_muxx, :se]
  port :asi_word_muxx_scanin => [:asi_word_muxx, :scan_in]
  port :siclk => [:asi_word_muxx, :siclk]
  port :soclk => [:asi_word_muxx, :soclk]
  port :pce_ov => [:asi_word_muxx, :pce_ov]
  port :stop => [:asi_word_muxx, :stop]
  port [:asi_word_muxx, :dout] => :asi_word_muxx_dout
  port [:asi_word_muxx, :scan_out] => :asi_word_muxx_scanout

  instance :ic_dmo_rd_data_buf, IfuFtuBypDpBuffMacroDbuff16xRep1Stack34cWidth33
  port :ic_rd_data => [:ic_dmo_rd_data_buf, :din]
  port [:ic_dmo_rd_data_buf, :dout] => :ic_dmo_rd_data_buf_dout

  instance :way_0_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_0_tag_buff_rep0_din => [:way_0_tag_buff_rep0, :din]
  port [:way_0_tag_buff_rep0, :dout] => :way_0_tag_buff_rep0_dout

  instance :way_1_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_1_tag_buff_rep0_din => [:way_1_tag_buff_rep0, :din]
  port [:way_1_tag_buff_rep0, :dout] => :way_1_tag_buff_rep0_dout

  instance :way_2_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_2_tag_buff_rep0_din => [:way_2_tag_buff_rep0, :din]
  port [:way_2_tag_buff_rep0, :dout] => :way_2_tag_buff_rep0_dout

  instance :way_3_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_3_tag_buff_rep0_din => [:way_3_tag_buff_rep0, :din]
  port [:way_3_tag_buff_rep0, :dout] => :way_3_tag_buff_rep0_dout

  instance :way_4_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_4_tag_buff_rep0_din => [:way_4_tag_buff_rep0, :din]
  port [:way_4_tag_buff_rep0, :dout] => :way_4_tag_buff_rep0_dout

  instance :way_5_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_5_tag_buff_rep0_din => [:way_5_tag_buff_rep0, :din]
  port [:way_5_tag_buff_rep0, :dout] => :way_5_tag_buff_rep0_dout

  instance :way_6_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_6_tag_buff_rep0_din => [:way_6_tag_buff_rep0, :din]
  port [:way_6_tag_buff_rep0, :dout] => :way_6_tag_buff_rep0_dout

  instance :way_7_tag_buff_rep0, IfuFtuBypDpBuffMacroDbuff48xRep1Stack30cWidth29
  port :way_7_tag_buff_rep0_din => [:way_7_tag_buff_rep0, :din]
  port [:way_7_tag_buff_rep0, :dout] => :way_7_tag_buff_rep0_dout

  instance :asi_tag_mux, IfuFtuBypDpMsffMacroMuxAonpePorts8Stack32cWidth30
  port :ict_itlb_way_0_tag_f => [:asi_tag_mux, :din0]
  port :asi_tag_mux_sel0 => [:asi_tag_mux, :sel0]
  port :ict_itlb_way_1_tag_f => [:asi_tag_mux, :din1]
  port :asi_tag_mux_sel1 => [:asi_tag_mux, :sel1]
  port :ict_itlb_way_2_tag_f => [:asi_tag_mux, :din2]
  port :asi_tag_mux_sel2 => [:asi_tag_mux, :sel2]
  port :ict_itlb_way_3_tag_f => [:asi_tag_mux, :din3]
  port :asi_tag_mux_sel3 => [:asi_tag_mux, :sel3]
  port :ict_itlb_way_4_tag_f => [:asi_tag_mux, :din4]
  port :asi_tag_mux_sel4 => [:asi_tag_mux, :sel4]
  port :ict_itlb_way_5_tag_f => [:asi_tag_mux, :din5]
  port :asi_tag_mux_sel5 => [:asi_tag_mux, :sel5]
  port :ict_itlb_way_6_tag_f => [:asi_tag_mux, :din6]
  port :asi_tag_mux_sel6 => [:asi_tag_mux, :sel6]
  port :ict_itlb_way_7_tag_f => [:asi_tag_mux, :din7]
  port :asi_tag_mux_sel7 => [:asi_tag_mux, :sel7]
  port :l2clk => [:asi_tag_mux, :clk]
  port :asi_tag_mux_en => [:asi_tag_mux, :en]
  port :tcu_se_scancollar_out => [:asi_tag_mux, :se]
  port :asi_tag_mux_scanin => [:asi_tag_mux, :scan_in]
  port :siclk => [:asi_tag_mux, :siclk]
  port :soclk => [:asi_tag_mux, :soclk]
  port :pce_ov => [:asi_tag_mux, :pce_ov]
  port :stop => [:asi_tag_mux, :stop]
  port [:asi_tag_mux, :dout] => :asi_tag_mux_dout
  port [:asi_tag_mux, :scan_out] => :asi_tag_mux_scanout

  instance :asi_itlb_mux, IfuFtuBypDpMsffMacroMinbuff1MuxAonpePorts4Stack64cWidth64
  port :asi_itlb_mux_din0 => [:asi_itlb_mux, :din0]
  port :ftp_sel_itlb_tag_cntx0_c => [:asi_itlb_mux, :sel0]
  port :asi_itlb_mux_din1 => [:asi_itlb_mux, :din1]
  port :ftp_sel_itlb_tag_cntx1_c => [:asi_itlb_mux, :sel1]
  port :asi_itlb_mux_din2 => [:asi_itlb_mux, :din2]
  port :ftp_sel_itlb_data_c => [:asi_itlb_mux, :sel2]
  port :asi_itlb_mux_din3 => [:asi_itlb_mux, :din3]
  port :ftp_sel_itlb_pa_c => [:asi_itlb_mux, :sel3]
  port :l2clk => [:asi_itlb_mux, :clk]
  port :asi_itlb_mux_en => [:asi_itlb_mux, :en]
  port :tcu_se_scancollar_out => [:asi_itlb_mux, :se]
  port :asi_itlb_mux_scanin => [:asi_itlb_mux, :scan_in]
  port :siclk => [:asi_itlb_mux, :siclk]
  port :soclk => [:asi_itlb_mux, :soclk]
  port :pce_ov => [:asi_itlb_mux, :pce_ov]
  port :stop => [:asi_itlb_mux, :stop]
  port [:asi_itlb_mux, :dout] => :asi_itlb_mux_dout
  port [:asi_itlb_mux, :scan_out] => :asi_itlb_mux_scanout

  instance :itlb_bist_mux, IfuFtuBypDpMsffMacroMinbuff1MuxAonpePorts4Stack32cWidth32
  port :itlb_bist_mux_din0 => [:itlb_bist_mux, :din0]
  port :ftp_sel_mbist_itb_cycle0 => [:itlb_bist_mux, :sel0]
  port :itlb_bist_mux_din1 => [:itlb_bist_mux, :din1]
  port :ftp_sel_mbist_itb_cycle1 => [:itlb_bist_mux, :sel1]
  port :itlb_bist_mux_din2 => [:itlb_bist_mux, :din2]
  port :ftp_sel_mbist_itb_cycle2 => [:itlb_bist_mux, :sel2]
  port :itlb_bist_mux_din3 => [:itlb_bist_mux, :din3]
  port :ftp_sel_mbist_itb_cycle3 => [:itlb_bist_mux, :sel3]
  port :l2clk => [:itlb_bist_mux, :clk]
  port :itlb_bist_mux_en => [:itlb_bist_mux, :en]
  port :tcu_se_scancollar_out => [:itlb_bist_mux, :se]
  port :itlb_bist_mux_scanin => [:itlb_bist_mux, :scan_in]
  port :siclk => [:itlb_bist_mux, :siclk]
  port :soclk => [:itlb_bist_mux, :soclk]
  port :pce_ov => [:itlb_bist_mux, :pce_ov]
  port :stop => [:itlb_bist_mux, :stop]
  port [:itlb_bist_mux, :dout] => :itlb_bist_mux_dout
  port [:itlb_bist_mux, :scan_out] => :itlb_bist_mux_scanout

  instance :itlb_w_bist_data_mux, IfuFtuBypDpMsffMacroMuxAonpePorts4Stack32cWidth32
  port :itlb_w_bist_data_mux_din0 => [:itlb_w_bist_data_mux, :din0]
  port :ftp_sel_mbist_itb_cycle0 => [:itlb_w_bist_data_mux, :sel0]
  port :itlb_w_bist_data_mux_din1 => [:itlb_w_bist_data_mux, :din1]
  port :ftp_sel_mbist_itb_cycle1 => [:itlb_w_bist_data_mux, :sel1]
  port :itlb_w_bist_data_mux_din2 => [:itlb_w_bist_data_mux, :din2]
  port :ftp_sel_mbist_itb_cycle2 => [:itlb_w_bist_data_mux, :sel2]
  port :itlb_w_bist_data_mux_din3 => [:itlb_w_bist_data_mux, :din3]
  port :ftp_sel_mbist_itb_cycle3 => [:itlb_w_bist_data_mux, :sel3]
  port :l2clk => [:itlb_w_bist_data_mux, :clk]
  port :itlb_w_bist_data_mux_en => [:itlb_w_bist_data_mux, :en]
  port :tcu_se_scancollar_out => [:itlb_w_bist_data_mux, :se]
  port :itlb_w_bist_data_mux_scanin => [:itlb_w_bist_data_mux, :scan_in]
  port :siclk => [:itlb_w_bist_data_mux, :siclk]
  port :soclk => [:itlb_w_bist_data_mux, :soclk]
  port :pce_ov => [:itlb_w_bist_data_mux, :pce_ov]
  port :stop => [:itlb_w_bist_data_mux, :stop]
  port [:itlb_w_bist_data_mux, :dout] => :itlb_w_bist_data_mux_dout
  port [:itlb_w_bist_data_mux, :scan_out] => :itlb_w_bist_data_mux_scanout

  instance :bist_data_stage_a, IfuFtuBypDpMsffMacroStack16cWidth16
  port :bist_data_stage_a_din => [:bist_data_stage_a, :din]
  port :l2clk => [:bist_data_stage_a, :clk]
  port :bist_data_stage_a_en => [:bist_data_stage_a, :en]
  port :se => [:bist_data_stage_a, :se]
  port :bist_data_stage_a_scanin => [:bist_data_stage_a, :scan_in]
  port :siclk => [:bist_data_stage_a, :siclk]
  port :soclk => [:bist_data_stage_a, :soclk]
  port :pce_ov => [:bist_data_stage_a, :pce_ov]
  port :stop => [:bist_data_stage_a, :stop]
  port [:bist_data_stage_a, :dout] => :bist_data_stage_a_dout
  port [:bist_data_stage_a, :scan_out] => :bist_data_stage_a_scanout

  instance :bist_data_stage_b, IfuFtuBypDpMsffMacroStack16cWidth15
  port :bist_data_stage_b_din => [:bist_data_stage_b, :din]
  port :l2clk => [:bist_data_stage_b, :clk]
  port :bist_data_stage_b_en => [:bist_data_stage_b, :en]
  port :se => [:bist_data_stage_b, :se]
  port :bist_data_stage_b_scanin => [:bist_data_stage_b, :scan_in]
  port :siclk => [:bist_data_stage_b, :siclk]
  port :soclk => [:bist_data_stage_b, :soclk]
  port :pce_ov => [:bist_data_stage_b, :pce_ov]
  port :stop => [:bist_data_stage_b, :stop]
  port [:bist_data_stage_b, :dout] => :bist_data_stage_b_dout
  port [:bist_data_stage_b, :scan_out] => :bist_data_stage_b_scanout

  instance :bist_data_stage_dup_b, IfuFtuBypDpMsffMacroStack16cWidth14
  port :bist_data_stage_dup_b_din => [:bist_data_stage_dup_b, :din]
  port :l2clk => [:bist_data_stage_dup_b, :clk]
  port :bist_data_stage_dup_b_en => [:bist_data_stage_dup_b, :en]
  port :se => [:bist_data_stage_dup_b, :se]
  port :bist_data_stage_dup_b_scanin => [:bist_data_stage_dup_b, :scan_in]
  port :siclk => [:bist_data_stage_dup_b, :siclk]
  port :soclk => [:bist_data_stage_dup_b, :soclk]
  port :pce_ov => [:bist_data_stage_dup_b, :pce_ov]
  port :stop => [:bist_data_stage_dup_b, :stop]
  port [:bist_data_stage_dup_b, :dout] => :bist_data_stage_dup_b_dout
  port [:bist_data_stage_dup_b, :scan_out] => :bist_data_stage_dup_b_scanout

  instance :bist_data_stage_c, IfuFtuBypDpMsffMacroStack16cWidth16
  port :bist_data_stage_c_din => [:bist_data_stage_c, :din]
  port :l2clk => [:bist_data_stage_c, :clk]
  port :bist_data_stage_c_en => [:bist_data_stage_c, :en]
  port :se => [:bist_data_stage_c, :se]
  port :bist_data_stage_c_scanin => [:bist_data_stage_c, :scan_in]
  port :siclk => [:bist_data_stage_c, :siclk]
  port :soclk => [:bist_data_stage_c, :soclk]
  port :pce_ov => [:bist_data_stage_c, :pce_ov]
  port :stop => [:bist_data_stage_c, :stop]
  port [:bist_data_stage_c, :dout] => :bist_data_stage_c_dout
  port [:bist_data_stage_c, :scan_out] => :bist_data_stage_c_scanout

  instance :ict_fail_detect, IfuFtuBypDpCmpMacroDcmp8xWidth32
  port :ict_fail_detect_din0 => [:ict_fail_detect, :din0]
  port :ict_fail_detect_din1 => [:ict_fail_detect, :din1]
  port [:ict_fail_detect, :dout] => :ict_mbist_fail_unq_l

  instance :icd_fail_detect, IfuFtuBypDpCmpMacroDcmp8xWidth32
  port :icd_fail_detect_din0 => [:icd_fail_detect, :din0]
  port :icd_fail_detect_din1 => [:icd_fail_detect, :din1]
  port [:icd_fail_detect, :dout] => :icd_mbist_fail_31_0_l

  instance :icd_fail_detect_xnor, IfuFtuBypDpXorMacroPorts2Width1
  port :icd_fail_detect_xnor_din0 => [:icd_fail_detect_xnor, :din0]
  port :icd_fail_detect_xnor_din1 => [:icd_fail_detect_xnor, :din1]
  port [:icd_fail_detect_xnor, :dout] => :icd_mbist_fail_32

  instance :it_fail_detect, IfuFtuBypDpCmpMacroDcmp8xWidth32
  port :mbist_cmp_data_4_ff => [:it_fail_detect, :din0]
  port :itt_itd_cmp_data => [:it_fail_detect, :din1]
  port [:it_fail_detect, :dout] => :mbist_it_fail_unq_l

  instance :ict_fail_macro, IfuFtuBypDpInvMacroWidth5
  port :ict_fail_macro_din => [:ict_fail_macro, :din]
  port [:ict_fail_macro, :dout] => :ict_fail_macro_dout

  instance :icd_final_fail, IfuFtuBypDpOrMacroPorts2Width1
  port :icd_mbist_fail_32 => [:icd_final_fail, :din0]
  port :icd_mbist_fail_31_0 => [:icd_final_fail, :din1]
  port [:icd_final_fail, :dout] => :icd_mbist_fail_unq

  instance :fail_qual, IfuFtuBypDpAndMacroWidth5
  port :fail_qual_din0 => [:fail_qual, :din0]
  port :fail_qual_din1 => [:fail_qual, :din1]
  port [:fail_qual, :dout] => :fail_qual_dout

  instance :itb_data_for_cam, IfuFtuBypDpMsffMacroMinbuff1Stack16cWidth16
  port :itb_data_for_cam_din => [:itb_data_for_cam, :din]
  port :l2clk => [:itb_data_for_cam, :clk]
  port :itb_data_for_cam_en => [:itb_data_for_cam, :en]
  port :se => [:itb_data_for_cam, :se]
  port :itb_data_for_cam_scanin => [:itb_data_for_cam, :scan_in]
  port :siclk => [:itb_data_for_cam, :siclk]
  port :soclk => [:itb_data_for_cam, :soclk]
  port :pce_ov => [:itb_data_for_cam, :pce_ov]
  port :stop => [:itb_data_for_cam, :stop]
  port [:itb_data_for_cam, :dout] => :itb_data_for_cam_dout
  port [:itb_data_for_cam, :scan_out] => :itb_data_for_cam_scanout

  instance :cambist_cmp, IfuFtuBypDpCmpMacroWidth8
  port :cambist_cmp_din0 => [:cambist_cmp, :din0]
  port :cambist_cmp_din1 => [:cambist_cmp, :din1]
  port [:cambist_cmp, :dout] => :ftu_mbi_tlb_data_cmp

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    icd_bus_2_instr_reordered_c <= cat(
      icd_bus_2_instr_c[0], icd_bus_2_instr_c[1], icd_bus_2_instr_c[2], icd_bus_2_instr_c[3],
      icd_bus_2_instr_c[4], icd_bus_2_instr_c[5], icd_bus_2_instr_c[6], icd_bus_2_instr_c[7],
      icd_bus_2_instr_c[8], icd_bus_2_instr_c[9], icd_bus_2_instr_c[10], icd_bus_2_instr_c[11],
      icd_bus_2_instr_c[12], icd_bus_2_instr_c[13], icd_bus_2_instr_c[14], icd_bus_2_instr_c[15],
      icd_bus_2_instr_c[16], icd_bus_2_instr_c[17], icd_bus_2_instr_c[18], icd_bus_2_instr_c[19],
      icd_bus_2_instr_c[20], icd_bus_2_instr_c[21], icd_bus_2_instr_c[22], icd_bus_2_instr_c[23],
      icd_bus_2_instr_c[24], icd_bus_2_instr_c[25], icd_bus_2_instr_c[26], icd_bus_2_instr_c[27],
      icd_bus_2_instr_c[28], icd_bus_2_instr_c[29], icd_bus_2_instr_c[30], icd_bus_2_instr_c[31],
      icd_bus_2_instr_c[32]
    )
    icd_bus_3_instr_reordered_c <= cat(
      icd_bus_3_instr_c[0], icd_bus_3_instr_c[1], icd_bus_3_instr_c[2], icd_bus_3_instr_c[3],
      icd_bus_3_instr_c[4], icd_bus_3_instr_c[5], icd_bus_3_instr_c[6], icd_bus_3_instr_c[7],
      icd_bus_3_instr_c[8], icd_bus_3_instr_c[9], icd_bus_3_instr_c[10], icd_bus_3_instr_c[11],
      icd_bus_3_instr_c[12], icd_bus_3_instr_c[13], icd_bus_3_instr_c[14], icd_bus_3_instr_c[15],
      icd_bus_3_instr_c[16], icd_bus_3_instr_c[17], icd_bus_3_instr_c[18], icd_bus_3_instr_c[19],
      icd_bus_3_instr_c[20], icd_bus_3_instr_c[21], icd_bus_3_instr_c[22], icd_bus_3_instr_c[23],
      icd_bus_3_instr_c[24], icd_bus_3_instr_c[25], icd_bus_3_instr_c[26], icd_bus_3_instr_c[27],
      icd_bus_3_instr_c[28], icd_bus_3_instr_c[29], icd_bus_3_instr_c[30], icd_bus_3_instr_c[31],
      icd_bus_3_instr_c[32]
    )
    tag_mbist_wdata <= cat(
      bist_data_stage_b_dout[13..12], mbist_wdata_3_ff, bist_data_stage_a_dout[7..5],
      cat(bist_data_stage_a_dout[4..3], bist_data_stage_b_dout[14]), lit(0, width: 1),
      bist_data_stage_b_dout[12], mbist_wdata_3_ff.replicate(3), bist_data_stage_a_dout[7],
      bist_data_stage_a_dout[6], cat(bist_data_stage_a_dout[5..3], mbist_wdata_3_ff_2_0),
      bist_data_stage_a_dout[7..5], cat(bist_data_stage_a_dout[4..3], mbist_wdata_3_ff_2_0),
      mbist_wdata_3_ff
    )
    data_mbist_wdata <= cat(
      cat(bist_data_stage_a_dout[5..3], mbist_wdata_3_ff_2_0),
      cat(mbist_wdata_3_ff_7_3, bist_data_stage_b_dout[14]), bist_data_stage_b_dout[13],
      bist_data_stage_b_dout[12], cat(mbist_wdata_3_ff_7_3, bist_data_stage_b_dout[14]),
      bist_data_stage_b_dout[13], bist_data_stage_b_dout[12], bist_data_stage_a_dout[7..6],
      bist_data_stage_a_dout[5], cat(bist_data_stage_a_dout[4..3], mbist_wdata_3_ff_2_0),
      mbist_wdata_3_ff
    )
    by_pass_i0i1_f_reg_scanin <= scan_in
    by_pass_i2i3_f_reg_scanin <= by_pass_i0i1_f_reg_scanout
    by_pass_i0i1_c_reg_scanin <= by_pass_i2i3_f_reg_scanout
    by_pass_i2i3_c_reg_scanin <= by_pass_i0i1_c_reg_scanout
    asi_word_muxx_scanin <= by_pass_i2i3_c_reg_scanout
    asi_tag_mux_scanin <= asi_word_muxx_scanout
    asi_itlb_mux_scanin <= asi_tag_mux_scanout
    itlb_bist_mux_scanin <= asi_itlb_mux_scanout
    itlb_w_bist_data_mux_scanin <= itlb_bist_mux_scanout
    bist_data_stage_a_scanin <= itlb_w_bist_data_mux_scanout
    bist_data_stage_b_scanin <= bist_data_stage_a_scanout
    bist_data_stage_dup_b_scanin <= bist_data_stage_b_scanout
    bist_data_stage_c_scanin <= bist_data_stage_dup_b_scanout
    itb_data_for_cam_scanin <= bist_data_stage_c_scanout
    scan_out <= itb_data_for_cam_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    by_pass_i0i1_f_reg_din <= cat(cmu_fill_inst1, cmu_fill_inst0)
    by_pass_i0i1_f_reg_en <= lit(1, width: 1)
    by_pass_instr_0_f <= by_pass_i0i1_f_reg_dout[32..0]
    by_pass_instr_1_f <= by_pass_i0i1_f_reg_dout[65..33]
    by_pass_i2i3_f_reg_din <= cat(cmu_fill_inst3, cmu_fill_inst2)
    by_pass_i2i3_f_reg_en <= lit(1, width: 1)
    by_pass_instr_2_f <= by_pass_i2i3_f_reg_dout[32..0]
    by_pass_instr_3_f <= by_pass_i2i3_f_reg_dout[65..33]
    by_pass_i0i1_c_reg_din <= cat(by_pass_instr_1_f, by_pass_instr_0_f)
    by_pass_i0i1_c_reg_en <= lit(1, width: 1)
    by_pass_instr_0_c <= by_pass_i0i1_c_reg_dout[32..0]
    by_pass_instr_1_c <= by_pass_i0i1_c_reg_dout[65..33]
    by_pass_i2i3_c_reg_din <= cat(by_pass_instr_3_f, by_pass_instr_2_f)
    by_pass_i2i3_c_reg_en <= lit(1, width: 1)
    by_pass_instr_2_c <= by_pass_i2i3_c_reg_dout[32..0]
    by_pass_instr_3_c <= by_pass_i2i3_c_reg_dout[65..33]
    inst_01_bp_mux_din0 <= cat(icd_bus_1_instr_c, icd_bus_0_instr_c)
    inst_01_bp_mux_din1 <= cat(by_pass_instr_1_f, by_pass_instr_0_f)
    inst_01_bp_mux_din2 <= cat(by_pass_instr_1_c, by_pass_instr_0_c)
    inst_01_bp_mux_din3 <= cat(cmu_fill_inst1, cmu_fill_inst0)
    inst_01_bp_mux_sel0 <= agc_instr_bp_sel_c[0]
    inst_01_bp_mux_sel1 <= agc_instr_bp_sel_c[1]
    inst_01_bp_mux_sel2 <= agc_instr_bp_sel_c[2]
    ftu_instr_0_c <= inst_01_bp_mux_dout[32..0]
    ftu_instr_1_c <= inst_01_bp_mux_dout[65..33]
    inst_23_bp_mux_din0 <= cat(icd_bus_3_instr_c, icd_bus_2_instr_c)
    inst_23_bp_mux_din1 <= cat(by_pass_instr_3_f, by_pass_instr_2_f)
    inst_23_bp_mux_din2 <= cat(by_pass_instr_3_c, by_pass_instr_2_c)
    inst_23_bp_mux_din3 <= cat(cmu_fill_inst3, cmu_fill_inst2)
    inst_23_bp_mux_sel0 <= agc_instr_bp_sel_c[0]
    inst_23_bp_mux_sel1 <= agc_instr_bp_sel_c[1]
    inst_23_bp_mux_sel2 <= agc_instr_bp_sel_c[2]
    ftu_instr_2_c <= inst_23_bp_mux_dout[32..0]
    ftu_instr_3_c <= inst_23_bp_mux_dout[65..33]
    asi_word_muxx_sel0 <= agc_asi_sel_word_c[0]
    asi_word_muxx_sel1 <= agc_asi_sel_word_c[1]
    asi_word_muxx_sel2 <= agc_asi_sel_word_c[2]
    asi_word_muxx_sel3 <= agc_asi_sel_word_c[3]
    asi_word_muxx_en <= lit(1, width: 1)
    ic_rd_data <= asi_word_muxx_dout
    ic_dmo_rd_data <= ic_dmo_rd_data_buf_dout
    way_0_tag_buff_rep0_din <= ict_itlb_way_0_tag_f[28..0]
    ict_itlb_way_0_tag_f_rep0 <= way_0_tag_buff_rep0_dout
    way_1_tag_buff_rep0_din <= ict_itlb_way_1_tag_f[28..0]
    ict_itlb_way_1_tag_f_rep0 <= way_1_tag_buff_rep0_dout
    way_2_tag_buff_rep0_din <= ict_itlb_way_2_tag_f[28..0]
    ict_itlb_way_2_tag_f_rep0 <= way_2_tag_buff_rep0_dout
    way_3_tag_buff_rep0_din <= ict_itlb_way_3_tag_f[28..0]
    ict_itlb_way_3_tag_f_rep0 <= way_3_tag_buff_rep0_dout
    way_4_tag_buff_rep0_din <= ict_itlb_way_4_tag_f[28..0]
    ict_itlb_way_4_tag_f_rep0 <= way_4_tag_buff_rep0_dout
    way_5_tag_buff_rep0_din <= ict_itlb_way_5_tag_f[28..0]
    ict_itlb_way_5_tag_f_rep0 <= way_5_tag_buff_rep0_dout
    way_6_tag_buff_rep0_din <= ict_itlb_way_6_tag_f[28..0]
    ict_itlb_way_6_tag_f_rep0 <= way_6_tag_buff_rep0_dout
    way_7_tag_buff_rep0_din <= ict_itlb_way_7_tag_f[28..0]
    ict_itlb_way_7_tag_f_rep0 <= way_7_tag_buff_rep0_dout
    asi_tag_mux_sel0 <= agc_sel_tg_data_f[0]
    asi_tag_mux_sel1 <= agc_sel_tg_data_f[1]
    asi_tag_mux_sel2 <= agc_sel_tg_data_f[2]
    asi_tag_mux_sel3 <= agc_sel_tg_data_f[3]
    asi_tag_mux_sel4 <= agc_sel_tg_data_f[4]
    asi_tag_mux_sel5 <= agc_sel_tg_data_f[5]
    asi_tag_mux_sel6 <= agc_sel_tg_data_f[6]
    asi_tag_mux_sel7 <= agc_sel_tg_data_f[7]
    asi_tag_mux_en <= lit(1, width: 1)
    tg_rd_data <= asi_tag_mux_dout
    asi_itlb_mux_din0 <= cat(
      itb_tte_tag[52..50], itb_tte_tag[49], itb_tte_data[37], itb_tte_u_bit, lit(0, width: 10),
      itb_tte_tag[48..23], itb_tte_tag[21..16], itb_tte_tag[15..13], itb_tte_tag[12..0]
    )
    asi_itlb_mux_din1 <= cat(
      itb_tte_tag[52..50], itb_tte_tag[49], itb_tte_data[37], itb_tte_u_bit, lit(0, width: 10),
      itb_tte_tag[48..23], itb_tte_tag[21..16], itb_tte_tag[15..13], itb_tte_tag[65..53]
    )
    asi_itlb_mux_din2 <= cat(
      itb_tte_tag[22], itb_tte_data[5], itb_tte_data[36], lit(0, width: 5), lit(0, width: 16),
      itb_tte_data[35..24], itb_tte_data[23..18], itb_tte_data[16..11], itb_tte_data[9..7],
      itb_tte_data[4], itb_tte_data[2], itb_tte_data[3], lit(0, width: 1), itb_tte_data[1],
      lit(0, width: 1), itb_tte_data[0], lit(0, width: 3), itb_tte_data[17], itc_itb_data_sz_1,
      itb_tte_data[6]
    )
    asi_itlb_mux_din3 <= cat(
      itb_cam_hit_c, itb_itb_mhit_c, agc_itb_tag_perr_c, itb_tte_data_parity, lit(0, width: 20),
      ftu_paddr, lit(0, width: 13)
    )
    asi_itlb_mux_en <= lit(1, width: 1)
    it_rd_data <= asi_itlb_mux_dout
    itlb_bist_mux_din0 <= itb_tte_tag[31..0]
    itlb_bist_mux_din1 <= itb_tte_tag[63..32]
    itlb_bist_mux_din2 <= itb_tte_data[31..0]
    itlb_bist_mux_din3 <= cat(
      mbist_wdata_3_ff, mbist_wdata_3_ff, cat(mbist_wdata_3_ff_7_3, bist_data_stage_b_dout[14..13]),
      itb_tte_u_bit, itb_tte_tag[65..64], itb_tte_data[37..32]
    )
    itlb_bist_mux_en <= lit(1, width: 1)
    itt_itd_cmp_data <= itlb_bist_mux_dout
    itlb_w_bist_data_mux_din0 <= cat(
      mbist_wdata_3_ff.replicate(3)[7..0], bist_data_stage_a_dout[7], bist_data_stage_a_dout[6],
      cat(bist_data_stage_a_dout[5..3], mbist_wdata_3_ff_2_0), bist_data_stage_a_dout[7..5],
      cat(bist_data_stage_a_dout[4..3], mbist_wdata_3_ff_2_0), mbist_wdata_3_ff
    )
    itlb_w_bist_data_mux_din1 <= cat(
      mbist_wdata_3_ff, bist_data_stage_a_dout[7..5],
      cat(bist_data_stage_a_dout[4..3], bist_data_stage_b_dout[14]), lit(0, width: 1),
      bist_data_stage_b_dout[12], mbist_wdata_3_ff.replicate(3)[23..8]
    )
    itlb_w_bist_data_mux_din2 <= cat(
      cat(mbist_wdata_3_ff_7_3, bist_data_stage_b_dout[14]), bist_data_stage_b_dout[13],
      bist_data_stage_b_dout[12], cat(mbist_wdata_3_ff_7_3, bist_data_stage_b_dout[14]),
      bist_data_stage_b_dout[13], bist_data_stage_b_dout[12], bist_data_stage_a_dout[7..6],
      bist_data_stage_a_dout[5], cat(bist_data_stage_a_dout[4..3], mbist_wdata_3_ff_2_0),
      mbist_wdata_3_ff
    )
    itlb_w_bist_data_mux_din3 <= cat(
      mbist_wdata_3_ff, mbist_wdata_3_ff, mbist_wdata_3_ff, bist_data_stage_b_dout[13..12],
      cat(bist_data_stage_a_dout[5..3], mbist_wdata_3_ff_2_0)
    )
    itlb_w_bist_data_mux_en <= lit(1, width: 1)
    mbist_cmp_data_4_ff <= itlb_w_bist_data_mux_dout
    bist_data_stage_a_din <= cat(agd_mbist_wdata_bf, mbist_wdata_2_ff[7..3], mbi_cambist_run, mbi_addr[5..4])
    bist_data_stage_a_en <= lit(1, width: 1)
    cambist_run_ff <= bist_data_stage_a_dout[2]
    mbist_wdata_2_ff <= bist_data_stage_a_dout[15..8]
    bist_data_stage_b_din <= cat(mbist_wdata_2_ff[2..0], mbist_wdata_3_ff, mbi_addr[3..0])
    bist_data_stage_b_en <= lit(1, width: 1)
    mbist_wdata_4_ff <= bist_data_stage_b_dout[11..4]
    bist_data_stage_dup_b_din <= cat(mbist_wdata_3_ff, mbist_addr_1)
    bist_data_stage_dup_b_en <= lit(1, width: 1)
    mbist_addr_2 <= bist_data_stage_dup_b_dout[5..0]
    mbist_wdata_4_dup_ff <= bist_data_stage_dup_b_dout[13..6]
    bist_data_stage_c_din <= cat(
      mbist_itb_read_en_2_ff, mbist_itb_read_en_3_ff, it_mbist_fail_q, ftp_mbi_icd_read_en_bf,
      mbist_icd_read_en_2_ff, mbist_icd_read_en_3_ff, ict_mbist_fail_q, icd_mbist_fail_q,
      itc_mbi_itb_read_en, ftp_mbi_ict_read_en_bf, mbist_ict_read_en_2_ff, mbist_addr_3[4..0]
    )
    bist_data_stage_c_en <= lit(1, width: 1)
    mbist_ict_read_en_3_ff <= bist_data_stage_c_dout[5]
    mbist_ict_read_en_2_ff <= bist_data_stage_c_dout[6]
    mbist_itb_read_en_2_ff <= bist_data_stage_c_dout[7]
    ftu_mbi_icd_fail <= bist_data_stage_c_dout[8]
    ftu_mbi_ict_fail <= bist_data_stage_c_dout[9]
    mbist_icd_read_en_4_ff <= bist_data_stage_c_dout[10]
    mbist_icd_read_en_3_ff <= bist_data_stage_c_dout[11]
    mbist_icd_read_en_2_ff <= bist_data_stage_c_dout[12]
    ftu_mbi_itb_fail <= bist_data_stage_c_dout[13]
    mbist_itb_read_en_4_ff <= bist_data_stage_c_dout[14]
    mbist_itb_read_en_3_ff <= bist_data_stage_c_dout[15]
    ict_fail_detect_din0 <= cat(mbist_wdata_3_ff, mbist_wdata_3_ff, mbist_wdata_3_ff, mbist_wdata_3_ff)
    ict_fail_detect_din1 <= cat(bist_data_stage_a_dout[7..6], tg_rd_data)
    icd_fail_detect_din0 <= cat(mbist_wdata_4_dup_ff, mbist_wdata_4_dup_ff, mbist_wdata_4_dup_ff, mbist_wdata_4_dup_ff)
    icd_fail_detect_din1 <= ic_rd_data[31..0]
    icd_fail_detect_xnor_din0 <= mbist_wdata_4_ff[0]
    icd_fail_detect_xnor_din1 <= ic_rd_data[32]
    ict_fail_macro_din <= cat(
      ict_mbist_fail_unq_l, icd_mbist_fail_31_0_l, mbist_it_fail_unq_l, cambist_run_ff,
      ftp_sel_mbist_itb_cycle1
    )
    sel_mbist_itb_cycle1_l <= ict_fail_macro_dout[0]
    cambist_run_ff_l <= ict_fail_macro_dout[1]
    mbist_it_fail_unq <= ict_fail_macro_dout[2]
    icd_mbist_fail_31_0 <= ict_fail_macro_dout[3]
    ict_mbist_fail_unq <= ict_fail_macro_dout[4]
    fail_qual_din0 <= cat(
      ict_mbist_fail_unq, icd_mbist_fail_unq, mbist_it_fail_unq, cambist_run_ff_l,
      sel_mbist_itb_cycle1_l_ff
    )
    fail_qual_din1 <= cat(
      mbist_ict_read_en_3_ff, mbist_icd_read_en_4_ff, mbist_it_read_en, mbist_itb_read_en_4_ff,
      mbist_wdata_4_ff[1]
    )
    rbit_modify_unused <= fail_qual_dout[0]
    mbist_it_read_en <= fail_qual_dout[1]
    it_mbist_fail_q <= fail_qual_dout[2]
    icd_mbist_fail_q <= fail_qual_dout[3]
    ict_mbist_fail_q <= fail_qual_dout[4]
    itb_data_for_cam_din <= cat(
      itb_tte_data[5..0], itb_tte_u_bit, itb_tte_tag[22], mbist_addr_2, sel_mbist_itb_cycle1_l,
      mbist_addr_3[5]
    )
    itb_data_for_cam_en <= lit(1, width: 1)
    sel_mbist_itb_cycle1_l_ff <= itb_data_for_cam_dout[1]
    mbist_addr_3 <= itb_data_for_cam_dout[7..2]
    ftu_mbi_tlb_valid <= itb_data_for_cam_dout[8]
    ftu_mbi_tlb_used <= itb_data_for_cam_dout[9]
    itb_tte_data_1 <= itb_data_for_cam_dout[15..10]
    cambist_cmp_din0 <= cat(lit(0, width: 2), mbist_addr_4)
    cambist_cmp_din1 <= cat(lit(0, width: 2), itb_tte_data_1)
    mbist_addr_1_3_0 <= bist_data_stage_b_dout[3..0]
    mbist_addr_1_5_4 <= bist_data_stage_a_dout[1..0]
    mbist_addr_1 <= cat(mbist_addr_1_5_4, mbist_addr_1_3_0)
    mbist_wdata_3_ff_2_0 <= bist_data_stage_b_dout[14..12]
    mbist_wdata_3_ff_7_3 <= bist_data_stage_a_dout[7..3]
    mbist_wdata_3_ff <= cat(mbist_wdata_3_ff_7_3, mbist_wdata_3_ff_2_0)
    mbist_addr_4_4_0 <= bist_data_stage_c_dout[4..0]
    mbist_addr_4_5_5 <= itb_data_for_cam_dout[0]
    mbist_addr_4 <= cat(mbist_addr_4_5_5, mbist_addr_4_4_0)
  end
end

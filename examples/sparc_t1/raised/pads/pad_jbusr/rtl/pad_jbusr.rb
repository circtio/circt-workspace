# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_jbusr.v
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

# design/sys/iop/pads/pad_jbusr/rtl/pad_jbusr.v:22 (fixed configuration)
class PadJbusr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_jbusr"
  end

  input :phase_10ps
  output :physical_clock_disagree
  output :bscan_hiz_l_out
  output :bscan_update_dr_out
  output :bscan_clock_dr_out
  output :bscan_shift_dr_out
  input :bscan_clock_dr_in
  input :jbus_n_ref_res
  output :jbus_n_ref_res_out
  output :jbus_n_ref_res_oe
  output :jbus_n_ref_res_invalid
  input :jbi_io_j_ad, width: 57
  input :j_adp_in, width: 4
  output :j_adp_out, width: 4
  output :j_adp_oe, width: 4
  output :j_adp_invalid, width: 4
  output :bscan_mode_ctl_out
  input :j_req1_out_l_in
  output :j_req1_out_l_out
  output :j_req1_out_l_oe
  output :j_req1_out_l_invalid
  input :j_pack5, width: 3
  output :j_pack5_out, width: 3
  output :j_pack5_oe, width: 3
  output :j_pack5_invalid, width: 3
  input :j_pack4, width: 3
  output :j_pack4_out, width: 3
  output :j_pack4_oe, width: 3
  output :j_pack4_invalid, width: 3
  input :j_pack1_in, width: 3
  output :j_pack1_out, width: 3
  output :j_pack1_oe, width: 3
  output :j_pack1_invalid, width: 3
  input :j_pack0_in, width: 3
  output :j_pack0_out, width: 3
  output :j_pack0_oe, width: 3
  output :j_pack0_invalid, width: 3
  input :j_req4_in_l
  output :j_req4_in_l_out
  output :j_req4_in_l_oe
  output :j_req4_in_l_invalid
  input :dtl_r_vref_in
  output :dtl_r_vref_out
  output :dtl_r_vref_oe
  output :dtl_r_vref_invalid
  input :jbus_p_ref_res
  output :jbus_p_ref_res_out
  output :jbus_p_ref_res_oe
  output :jbus_p_ref_res_invalid
  input :jbi_io_j_req1_out_en
  input :j_adtype_in, width: 8
  output :j_adtype_out, width: 8
  output :j_adtype_oe, width: 8
  output :j_adtype_invalid, width: 8
  input :jbi_io_j_req1_out_l
  input :serial_in, width: 57
  input :j_ad_in, width: 57
  output :j_ad_out, width: 57
  output :j_ad_oe, width: 57
  output :j_ad_invalid, width: 57
  input :spare_jbusr_pin_in
  output :spare_jbusr_pin_out
  output :spare_jbusr_pin_oe
  output :spare_jbusr_pin_invalid
  input :jbi_io_config_dtl, width: 2
  output :io_jbi_j_ad, width: 57
  input :ps_select
  input :bypass_enable
  output :ps_select_out
  output :bypass_enable_out
  input :clk_jbusr_cken
  input :jbus_gclk
  input :jbus_grst_l
  input :jbus_arst_l
  input :jbus_gdbginit_l
  input :jbus_adbginit_l
  input :pad_jbusr_se
  input :j_req0_out_l_in
  output :j_req0_out_l_out
  output :j_req0_out_l_oe
  output :j_req0_out_l_invalid
  input :bscan_shift_dr_in
  input :j_par_in
  output :j_par_out
  output :j_par_oe
  output :j_par_invalid
  output :pad_jbusr_sscan_out
  input :jbi_io_j_err
  input :tclk
  output :serial_out, width: 57
  output :pad_jbusr_so
  input :pad_jbusr_si
  input :pad_jbusr_bsi
  input :vddo
  input :jbi_io_j_adtype, width: 8
  input :rst_val_up
  input :bscan_hiz_l_in
  input :jbi_io_j_ad_en, width: 2
  input :sel_bypass
  input :bscan_mode_ctl_in
  input :bscan_update_dr_in
  input :rst_val_dn
  input :rst_io_l
  input :por_l
  input :jbi_io_j_adp_en
  input :jbi_io_j_pack0, width: 3
  input :jbi_io_j_pack1, width: 3
  input :jbi_io_j_pack0_en
  input :jbi_io_j_pack1_en
  input :spare_jbusr_data
  input :jbi_io_j_adtype_en
  input :hard_rst_l
  input :jbi_io_j_par_en
  input :jbi_io_j_adp, width: 4
  input :jbi_io_j_req0_out_en
  input :ctu_io_sscan_update
  input :jbi_io_j_req0_out_l
  input :jbi_io_j_par
  input :pad_jbusr_sscan_in
  input :ctu_io_sscan_se
  input :j_req5_in_l
  output :j_req5_in_l_out
  output :j_req5_in_l_oe
  output :j_req5_in_l_invalid
  input :spare_jbusr_oe
  output :spare_jbusr_to_core
  input :j_rst_l
  output :j_rst_l_out
  output :j_rst_l_oe
  output :j_rst_l_invalid
  output :pad_jbusr_bso
  input :j_err_in
  output :j_err_out
  output :j_err_oe
  output :j_err_invalid
  output :io_jbi_j_adtype, width: 8
  output :io_jbi_j_pack4, width: 3
  output :io_jbi_j_adp, width: 4
  output :io_jbi_j_pack5, width: 3
  output :io_jbi_j_req5_in_l
  output :io_jbi_j_req4_in_l
  output :io_jbi_j_par
  output :io_jbi_j_rst_l
  output :jbusr_jbusl_cbu, width: 8
  output :jbusr_jbusl_cbd, width: 8
  input :ctu_global_snap

  wire :j_pack1, width: 3
  wire :j_pack0, width: 3
  wire :j_adp, width: 4
  wire :j_adtype, width: 8
  wire :j_ad, width: 57
  wire :spare_jbusr_pin
  wire :j_req1_out_l
  wire :j_req0_out_l
  wire :j_err
  wire :dtl_r_vref
  wire :j_par
  wire :vdd
  wire :vss
  wire :_spare_jbusr_to_core, width: 2
  wire :config_dtl, width: 2
  wire :scan_mode0, width: 2
  wire :net743, width: 2
  wire :net710, width: 8
  wire :net697, width: 2
  wire :hiz_l3, width: 2
  wire :net657, width: 2
  wire :net593, width: 8
  wire :net595, width: 8
  wire :net596, width: 8
  wire :clock_dr3, width: 2
  wire :net693, width: 2
  wire :net594, width: 8
  wire :scan_mode4, width: 2
  wire :clock_dr_end, width: 2
  wire :bscan, width: 7
  wire :net669, width: 8
  wire :net0478, width: 8
  wire :cbd0, width: 8
  wire :cbd1, width: 8
  wire :upd_dr3, width: 2
  wire :net667, width: 2
  wire :shift_dr_end, width: 2
  wire :net672, width: 8
  wire :net670, width: 8
  wire :net671, width: 8
  wire :net0480, width: 8
  wire :net663, width: 2
  wire :net867, width: 2
  wire :mid2, width: 8
  wire :cbu0, width: 8
  wire :net872, width: 8
  wire :hiz_l_end, width: 2
  wire :mid0, width: 8
  wire :bypass_en_mid, width: 2
  wire :net863, width: 2
  wire :mid5, width: 2
  wire :mid1, width: 8
  wire :cbu1, width: 8
  wire :cbd, width: 8
  wire :scan, width: 7
  wire :mid9, width: 2
  wire :net579, width: 2
  wire :mid3, width: 8
  wire :shift_dr4, width: 2
  wire :net874, width: 8
  wire :net738, width: 2
  wire :l1, width: 8
  wire :l0, width: 8
  wire :net581, width: 2
  wire :mid15, width: 2
  wire :shift_dr0, width: 2
  wire :net734, width: 2
  wire :ps_select_end, width: 2
  wire :l5, width: 2
  wire :l3, width: 8
  wire :l2, width: 8
  wire :l9, width: 2
  wire :dnr, width: 8
  wire :net740, width: 2
  wire :net709, width: 8
  wire :cbu, width: 8
  wire :l13, width: 2
  wire :net700, width: 2
  wire :net707, width: 8
  wire :mode_ctl_end, width: 2
  wire :net585, width: 2
  wire :upr, width: 8
  wire :mid11, width: 2
  wire :l17, width: 2
  wire :net748, width: 8
  wire :hiz_l1, width: 2
  wire :net746, width: 8
  wire :net591, width: 2
  wire :net708, width: 8
  wire :net747, width: 8
  wire :net745, width: 8
  wire :clock_dr1, width: 2
  wire :scan_mode2, width: 2
  wire :net658, width: 2
  wire :hiz_l5, width: 2
  wire :net858, width: 2
  wire :clock_dr5, width: 2
  wire :net660, width: 2
  wire :net860, width: 2
  wire :upd_dr5, width: 2
  wire :net470, width: 2
  wire :upd_dr1, width: 2
  wire :net664, width: 2
  wire :net864, width: 2
  wire :net870, width: 2
  wire :bypass_en_end, width: 2
  wire :shift_dr2, width: 2
  wire :mid16, width: 2
  wire :net582, width: 2
  wire :l10, width: 2
  wire :l6, width: 2
  wire :net701, width: 2
  wire :net488, width: 2
  wire :net484, width: 2
  wire :l18, width: 2
  wire :net586, width: 2
  wire :mid12, width: 2
  wire :net705, width: 2
  wire :net490, width: 2
  wire :hiz_l2, width: 2
  wire :scan_mode1, width: 2
  wire :clock_dr2, width: 2
  wire :net498, width: 2
  wire :net698, width: 2
  wire :scan_mode5, width: 2
  wire :update_dr_end, width: 2
  wire :upd_dr4, width: 2
  wire :upd_dr0, width: 2
  wire :net731, width: 2
  wire :net739, width: 2
  wire :shift_dr3, width: 2
  wire :net735, width: 2
  wire :hiz_l0, width: 2
  wire :clock_dr0, width: 2
  wire :net659, width: 2
  wire :hiz_l4, width: 2
  wire :clock_dr4, width: 2
  wire :net655, width: 2
  wire :scan_mode3, width: 2
  wire :net661, width: 2
  wire :net861, width: 2
  wire :upd_dr2, width: 2
  wire :net865, width: 2
  wire :shift_dr5, width: 2
  wire :bypass_en_m, width: 2
  wire :mid13, width: 2
  wire :shift_dr1, width: 2
  wire :net502, width: 2
  wire :l7, width: 2
  wire :net702, width: 2
  wire :l11, width: 2
  wire :net587, width: 2
  wire :l15, width: 2
  wire :l19, width: 2
  wire :net583, width: 2
  wire :net699, width: 2
  wire :net695, width: 2
  wire :tout, width: 2
  wire :ps_select_m, width: 2
  wire :net736, width: 2
  wire :net662, width: 2
  wire :net862, width: 2
  wire :net472, width: 2
  wire :net866, width: 2
  wire :net482, width: 2
  wire :l4, width: 2
  wire :mid18, width: 2
  wire :l12, width: 2
  wire :l8, width: 2
  wire :mid10, width: 2
  wire :l16, width: 2
  wire :net486, width: 2
  wire :net588, width: 2
  wire :net492, width: 2
  wire :net584, width: 2
  wire :net696, width: 2
  wire :net737, width: 2
  wire :ps_select_mid, width: 2
  wire :net733, width: 2
  wire :clk
  wire :net402
  wire :net0384
  wire :deltabitd
  wire :net396
  wire :net0387
  wire :net398
  wire :sscan
  wire :deltabitu
  wire :jbusrsebuf
  wire :rstiolbuf
  wire :dbginit_l
  wire :reset_l
  wire :pad_jbusr_header_si
  wire :pad_jbusr_header_so
  wire :net439
  wire :por_l_buf
  wire :rstvaldnbuf
  wire :rstvalupbuf
  wire :net0433
  wire :net01028
  wire :net01029
  wire :se_buf_imp
  wire :net0390
  wire :scan_imp
  wire :sscan_updatebuf
  wire :selbypassbuf
  wire :I225_1__z
  wire :I228_a
  wire :I165_6__z
  wire :I165_6__a
  wire :I229_a
  wire :I166_8__z
  wire :I166_8__a
  wire :I201_0__z
  wire :I201_0__a
  wire :I2_serial_out, width: 12
  wire :I2_serial_in, width: 12
  wire :I2_bso
  wire :I2_to_core, width: 12
  wire :I2_so
  wire :I2_pad_in, width: 12
  wire :I2_pad_out, width: 12
  wire :I2_pad_oe, width: 12
  wire :I2_pad_invalid, width: 12
  wire :I2_por_l_buf, width: 2
  wire :I2_oe_buf, width: 2
  wire :I2_reset_l_buf, width: 2
  wire :I2_cbu1, width: 8
  wire :I2_cbd1, width: 8
  wire :I2_up_open_buf, width: 2
  wire :I2_se_buf, width: 2
  wire :I2_rst_val_dn_buf, width: 2
  wire :I2_down_25_buf, width: 2
  wire :I2_data, width: 12
  wire :I2_rst_val_up_buf, width: 2
  wire :I2_sel_bypass_buf, width: 2
  wire :I2_cbu0, width: 8
  wire :I2_cbd0, width: 8
  wire :I2_rst_io_l_buf, width: 2
  wire :I61_ps_select_buf, width: 2
  wire :I61_bypass_en_buf, width: 2
  wire :I61_serial_out, width: 12
  wire :I61_serial_in, width: 12
  wire :I61_bso
  wire :I61_to_core, width: 12
  wire :I61_so
  wire :I61_pad_in, width: 12
  wire :I61_pad_out, width: 12
  wire :I61_pad_oe, width: 12
  wire :I61_pad_invalid, width: 12
  wire :I61_por_l_buf, width: 2
  wire :I61_oe_buf, width: 2
  wire :I61_reset_l_buf, width: 2
  wire :I61_cbu1, width: 8
  wire :I61_cbd1, width: 8
  wire :I61_up_open_buf, width: 2
  wire :I61_bsr_si
  wire :I61_se_buf, width: 2
  wire :I61_si
  wire :I61_rst_val_dn_buf, width: 2
  wire :I61_down_25_buf, width: 2
  wire :I61_data, width: 12
  wire :I61_rst_val_up_buf, width: 2
  wire :I61_sel_bypass_buf, width: 2
  wire :I61_cbu0, width: 8
  wire :I61_cbd0, width: 8
  wire :I61_rst_io_l_buf, width: 2
  wire :I205_0__z
  wire :I205_0__a
  wire :I230_a
  wire :I3_out18, width: 2
  wire :I3_out16, width: 2
  wire :I3_out19, width: 2
  wire :I3_out15, width: 2
  wire :I3_out17, width: 2
  wire :I3_out13, width: 2
  wire :I3_out6, width: 2
  wire :I3_out7, width: 2
  wire :I3_out8, width: 2
  wire :I3_out9, width: 2
  wire :I3_out10, width: 2
  wire :I3_out11, width: 2
  wire :I3_out12, width: 2
  wire :I3_out0, width: 8
  wire :I3_out1, width: 8
  wire :I3_out2, width: 8
  wire :I3_out3, width: 8
  wire :I3_out4, width: 2
  wire :I3_out5, width: 2
  wire :I209_0__z
  wire :I209_0__a
  wire :I231_a
  wire :I149_5__z
  wire :I149_5__a
  wire :I148_3__z
  wire :I148_3__a
  wire :I63_out18, width: 2
  wire :I63_in0, width: 8
  wire :I63_out16, width: 2
  wire :I63_in3, width: 8
  wire :I63_in2, width: 8
  wire :I63_out19, width: 2
  wire :I63_in8, width: 2
  wire :I63_in9, width: 2
  wire :I63_out15, width: 2
  wire :I63_out17, width: 2
  wire :I63_in1, width: 8
  wire :I63_in5, width: 2
  wire :I63_out13, width: 2
  wire :I63_in10, width: 2
  wire :I63_in11, width: 2
  wire :I63_in12, width: 2
  wire :I63_in13, width: 2
  wire :I63_in18, width: 2
  wire :I63_in16, width: 2
  wire :I63_in15, width: 2
  wire :I63_out6, width: 2
  wire :I63_out7, width: 2
  wire :I63_out8, width: 2
  wire :I63_out9, width: 2
  wire :I63_out10, width: 2
  wire :I63_out11, width: 2
  wire :I63_out12, width: 2
  wire :I63_out0, width: 8
  wire :I63_out1, width: 8
  wire :I63_out2, width: 8
  wire :I63_out3, width: 8
  wire :I63_out4, width: 2
  wire :I63_out5, width: 2
  wire :I4_out18, width: 2
  wire :I4_out16, width: 2
  wire :I4_out19, width: 2
  wire :I4_in8, width: 2
  wire :I4_in9, width: 2
  wire :I4_out15, width: 2
  wire :I4_out17, width: 2
  wire :I4_in5, width: 2
  wire :I4_out13, width: 2
  wire :I4_in10, width: 2
  wire :I4_in11, width: 2
  wire :I4_in12, width: 2
  wire :I4_in13, width: 2
  wire :I4_in18, width: 2
  wire :I4_in16, width: 2
  wire :I4_in15, width: 2
  wire :I4_out6, width: 2
  wire :I4_out7, width: 2
  wire :I4_out8, width: 2
  wire :I4_out9, width: 2
  wire :I4_out10, width: 2
  wire :I4_out11, width: 2
  wire :I4_out12, width: 2
  wire :I4_out0, width: 8
  wire :I4_out1, width: 8
  wire :I4_out2, width: 8
  wire :I4_out3, width: 8
  wire :I4_out4, width: 2
  wire :I4_out5, width: 2
  wire :I5_ps_select_buf, width: 2
  wire :I5_bypass_en_buf, width: 2
  wire :I5_serial_out, width: 12
  wire :I5_serial_in, width: 12
  wire :I5_bso
  wire :I5_to_core, width: 12
  wire :I5_so
  wire :I5_pad_in, width: 12
  wire :I5_pad_out, width: 12
  wire :I5_pad_oe, width: 12
  wire :I5_pad_invalid, width: 12
  wire :I5_bsr_si
  wire :I5_si
  wire :I5_data, width: 12
  wire :I64_out18, width: 2
  wire :I64_in0, width: 8
  wire :I64_out16, width: 2
  wire :I64_in3, width: 8
  wire :I64_in2, width: 8
  wire :I64_out19, width: 2
  wire :I64_in8, width: 2
  wire :I64_in9, width: 2
  wire :I64_out15, width: 2
  wire :I64_out17, width: 2
  wire :I64_in1, width: 8
  wire :I64_in5, width: 2
  wire :I64_out13, width: 2
  wire :I64_in10, width: 2
  wire :I64_in11, width: 2
  wire :I64_in12, width: 2
  wire :I64_in13, width: 2
  wire :I64_in18, width: 2
  wire :I64_in16, width: 2
  wire :I64_in15, width: 2
  wire :I64_out6, width: 2
  wire :I64_out7, width: 2
  wire :I64_out8, width: 2
  wire :I64_out9, width: 2
  wire :I64_out10, width: 2
  wire :I64_out11, width: 2
  wire :I64_out12, width: 2
  wire :I64_out0, width: 8
  wire :I64_out1, width: 8
  wire :I64_out2, width: 8
  wire :I64_out3, width: 8
  wire :I64_out4, width: 2
  wire :I64_out5, width: 2
  wire :I211_0__z
  wire :I211_0__a
  wire :I251_1__z
  wire :I251_1__a
  wire :I250_7__z
  wire :I250_7__a
  wire :I225_0__z
  wire :I165_5__z
  wire :I165_5__a
  wire :I166_7__z
  wire :I166_7__a
  wire :I202_1__z
  wire :I202_1__a
  wire :I148_2__z
  wire :I148_2__a
  wire :I149_4__z
  wire :I149_4__a
  wire :I212_1__z
  wire :I212_1__a
  wire :I250_6__z
  wire :I250_6__a
  wire :I145_from_csr, width: 8
  wire :I145_si
  wire :I145_z, width: 8
  wire :I145_to_csr, width: 8
  wire :I197_1__z
  wire :I197_1__a
  wire :I216_1__z
  wire :I251_8__z
  wire :I251_8__a
  wire :I226_1__z
  wire :I166_6__z
  wire :I166_6__a
  wire :I165_4__z
  wire :I165_4__a
  wire :I202_0__z
  wire :I202_0__a
  wire :I148_1__z
  wire :I148_1__a
  wire :I149_3__z
  wire :I149_3__a
  wire :I212_0__z
  wire :I212_0__a
  wire :I252_1__z
  wire :I252_1__a
  wire :I250_5__z
  wire :I250_5__a
  wire :I197_0__z
  wire :I197_0__a
  wire :I216_0__z
  wire :I251_7__z
  wire :I251_7__a
  wire :I88_a
  wire :I226_0__z
  wire :I166_5__z
  wire :I166_5__a
  wire :I165_3__z
  wire :I165_3__a
  wire :I203_1__z
  wire :I203_1__a
  wire :I149_2__z
  wire :I149_2__a
  wire :I162_from_csr, width: 8
  wire :I162_z, width: 8
  wire :I162_to_csr, width: 8
  wire :I148_8__z
  wire :I148_8__a
  wire :I213_1__z
  wire :I213_1__a
  wire :I252_0__z
  wire :I252_0__a
  wire :I251_6__z
  wire :I251_6__a
  wire :I250_4__z
  wire :I250_4__a
  wire :I198_1__z
  wire :I198_1__a
  wire :I217_1__z
  wire :I17_out18, width: 2
  wire :I17_out16, width: 2
  wire :I17_out19, width: 2
  wire :I17_in8, width: 2
  wire :I17_in9, width: 2
  wire :I17_out15, width: 2
  wire :I17_out17, width: 2
  wire :I17_in5, width: 2
  wire :I17_out13, width: 2
  wire :I17_in10, width: 2
  wire :I17_in11, width: 2
  wire :I17_in12, width: 2
  wire :I17_in13, width: 2
  wire :I17_in18, width: 2
  wire :I17_in16, width: 2
  wire :I17_in15, width: 2
  wire :I17_out6, width: 2
  wire :I17_out7, width: 2
  wire :I17_out8, width: 2
  wire :I17_out9, width: 2
  wire :I17_out10, width: 2
  wire :I17_out11, width: 2
  wire :I17_out12, width: 2
  wire :I17_out0, width: 8
  wire :I17_out1, width: 8
  wire :I17_out2, width: 8
  wire :I17_out3, width: 8
  wire :I17_out4, width: 2
  wire :I17_out5, width: 2
  wire :I223_1__z
  wire :I165_2__z
  wire :I165_2__a
  wire :I227_1__z
  wire :I166_4__z
  wire :I166_4__a
  wire :I203_0__z
  wire :I203_0__a
  wire :I20_out18, width: 2
  wire :I20_out16, width: 2
  wire :I20_out19, width: 2
  wire :I20_in8, width: 2
  wire :I20_out15, width: 2
  wire :I20_out17, width: 2
  wire :I20_out13, width: 2
  wire :I20_out6, width: 2
  wire :I20_out7, width: 2
  wire :I20_out8, width: 2
  wire :I20_out9, width: 2
  wire :I20_out10, width: 2
  wire :I20_out11, width: 2
  wire :I20_out12, width: 2
  wire :I20_out0, width: 8
  wire :I20_out1, width: 8
  wire :I20_out2, width: 8
  wire :I20_out3, width: 8
  wire :I20_out4, width: 2
  wire :I20_out5, width: 2
  wire :I149_1__z
  wire :I149_1__a
  wire :I148_7__z
  wire :I148_7__a
  wire :I213_0__z
  wire :I213_0__a
  wire :I251_5__z
  wire :I251_5__a
  wire :I250_3__z
  wire :I250_3__a
  wire :I198_0__z
  wire :I198_0__a
  wire :I217_0__z
  wire :I223_0__z
  wire :I165_1__z
  wire :I165_1__a
  wire :I227_0__z
  wire :I166_3__z
  wire :I166_3__a
  wire :I200_1__z
  wire :I200_1__a
  wire :I204_1__z
  wire :I204_1__a
  wire :I208_1__z
  wire :I208_1__a
  wire :I148_6__z
  wire :I148_6__a
  wire :I149_8__z
  wire :I149_8__a
  wire :I210_1__z
  wire :I210_1__a
  wire :I250_2__z
  wire :I250_2__a
  wire :I251_4__z
  wire :I251_4__a
  wire :I206_a
  wire :I37_ps_select_buf, width: 2
  wire :I37_bypass_en_buf, width: 2
  wire :I37_serial_out, width: 12
  wire :I37_serial_in, width: 12
  wire :I37_bso
  wire :I37_to_core, width: 12
  wire :I37_so
  wire :I37_pad_in, width: 12
  wire :I37_pad_out, width: 12
  wire :I37_pad_oe, width: 12
  wire :I37_pad_invalid, width: 12
  wire :I37_por_l_buf, width: 2
  wire :I37_oe_buf, width: 2
  wire :I37_reset_l_buf, width: 2
  wire :I37_cbu1, width: 8
  wire :I37_cbd1, width: 8
  wire :I37_up_open_buf, width: 2
  wire :I37_bsr_si
  wire :I37_se_buf, width: 2
  wire :I37_si
  wire :I37_rst_val_dn_buf, width: 2
  wire :I37_down_25_buf, width: 2
  wire :I37_data, width: 12
  wire :I37_rst_val_up_buf, width: 2
  wire :I37_sel_bypass_buf, width: 2
  wire :I37_cbu0, width: 8
  wire :I37_cbd0, width: 8
  wire :I37_rst_io_l_buf, width: 2
  wire :I224_1__z
  wire :I166_2__z
  wire :I166_2__a
  wire :I38_j_ad_in
  wire :I38_j_ad_out
  wire :I38_j_ad_oe
  wire :I38_j_ad_invalid
  wire :I38_serial_in
  wire :I38_spare_core_out, width: 2
  wire :I38_serial_out
  wire :I38_ps_select
  wire :I38_bypass_enable
  wire :I38_bso
  wire :I38_down_25_buf, width: 2
  wire :I38_jad32
  wire :I38_so
  wire :I38_por_l_buf, width: 2
  wire :I38_rst_io_l_buf, width: 2
  wire :I38_bsr_si
  wire :I38_rst_val_dn_buf, width: 2
  wire :I38_jad32_en
  wire :I38_jad32_data
  wire :I38_se_buf, width: 2
  wire :I38_up_open_buf, width: 2
  wire :I38_rst_val_up_buf, width: 2
  wire :I38_reset_l_buf, width: 2
  wire :I38_spare_in, width: 2
  wire :I38_spare_out, width: 2
  wire :I38_spare_oe, width: 2
  wire :I38_spare_invalid, width: 2
  wire :I38_sel_bypass_buf, width: 2
  wire :I165_8__z
  wire :I165_8__a
  wire :I39_si
  wire :I39_bsr_si
  wire :I39_jpack5_out, width: 3
  wire :I39_jpack5_oe, width: 3
  wire :I39_jpack5_invalid, width: 3
  wire :I39_pack5, width: 3
  wire :I39_so
  wire :I39_bso
  wire :I39_pack4, width: 3
  wire :I39_jpack4_out, width: 3
  wire :I39_jpack4_oe, width: 3
  wire :I39_jpack4_invalid, width: 3
  wire :I39_jpack1_out, width: 3
  wire :I39_jpack1_oe, width: 3
  wire :I39_jpack1_invalid, width: 3
  wire :I39_jpack0_out, width: 3
  wire :I39_jpack0_oe, width: 3
  wire :I39_jpack0_invalid, width: 3
  wire :I200_0__z
  wire :I200_0__a
  wire :I204_0__z
  wire :I204_0__a
  wire :I40_por_l_buf, width: 2
  wire :I40_rst_io_l_buf, width: 2
  wire :I40_reset_l_buf, width: 2
  wire :I40_sel_bypass_buf, width: 2
  wire :I40_rst_val_up_buf, width: 2
  wire :I40_se_buf, width: 2
  wire :I40_oe_buf, width: 2
  wire :I40_up_open_buf, width: 2
  wire :I40_down_25_buf, width: 2
  wire :I40_cbu0, width: 8
  wire :I40_cbd0, width: 8
  wire :I40_si
  wire :I40_bsr_si
  wire :I40_cbd1, width: 8
  wire :I40_cbu1, width: 8
  wire :I40_rst_val_dn_buf, width: 2
  wire :I40_pad_out, width: 8
  wire :I40_pad_oe, width: 8
  wire :I40_pad_invalid, width: 8
  wire :I40_to_core, width: 8
  wire :I208_0__z
  wire :I208_0__a
  wire :I148_5__z
  wire :I148_5__a
  wire :I41_serial_in, width: 8
  wire :I41_serial_out, width: 8
  wire :I41_ps_select_buf, width: 2
  wire :I41_bypass_en_buf, width: 2
  wire :I41_cbd0, width: 8
  wire :I41_cbu0, width: 8
  wire :I41_cbd1, width: 8
  wire :I41_cbu1, width: 8
  wire :I41_por_l_buf, width: 2
  wire :I41_rst_io_l_buf, width: 2
  wire :I41_rst_val_dn_buf, width: 2
  wire :I41_reset_l_buf, width: 2
  wire :I41_sel_bypass_buf, width: 2
  wire :I41_rst_val_up_buf, width: 2
  wire :I41_se_buf, width: 2
  wire :I41_up_open_buf, width: 2
  wire :I41_down_25_buf, width: 2
  wire :I41_data, width: 8
  wire :I41_oe_buf, width: 2
  wire :I41_si
  wire :I41_bsr_si
  wire :I41_to_core, width: 8
  wire :I41_jadpout, width: 4
  wire :I41_bso
  wire :I41_so
  wire :I41_pad_in, width: 8
  wire :I41_pad_out, width: 8
  wire :I41_pad_oe, width: 8
  wire :I41_pad_invalid, width: 8
  wire :I41_jadp_out, width: 4
  wire :I41_jadp_oe, width: 4
  wire :I41_jadp_invalid, width: 4
  wire :I149_7__z
  wire :I149_7__a
  wire :I210_0__z
  wire :I210_0__a
  wire :I115_a
  wire :I250_1__z
  wire :I250_1__a
  wire :I251_3__z
  wire :I251_3__a
  wire :I224_0__z
  wire :I166_1__z
  wire :I166_1__a
  wire :I165_7__z
  wire :I165_7__a
  wire :I201_1__z
  wire :I201_1__a
  wire :I205_1__z
  wire :I205_1__a
  wire :I209_1__z
  wire :I209_1__a
  wire :I149_6__z
  wire :I149_6__a
  wire :I148_4__z
  wire :I148_4__a
  wire :I211_1__z
  wire :I211_1__a
  wire :I251_2__z
  wire :I251_2__a
  wire :I250_8__z
  wire :I250_8__a
  wire :I56_out18, width: 2
  wire :I56_in0, width: 8
  wire :I56_out16, width: 2
  wire :I56_in3, width: 8
  wire :I56_in2, width: 8
  wire :I56_out19, width: 2
  wire :I56_in8, width: 2
  wire :I56_in9, width: 2
  wire :I56_out15, width: 2
  wire :I56_out17, width: 2
  wire :I56_in1, width: 8
  wire :I56_in5, width: 2
  wire :I56_out13, width: 2
  wire :I56_in10, width: 2
  wire :I56_in11, width: 2
  wire :I56_in12, width: 2
  wire :I56_in13, width: 2
  wire :I56_in18, width: 2
  wire :I56_in16, width: 2
  wire :I56_in15, width: 2
  wire :I56_out6, width: 2
  wire :I56_out7, width: 2
  wire :I56_out8, width: 2
  wire :I56_out9, width: 2
  wire :I56_out10, width: 2
  wire :I56_out11, width: 2
  wire :I56_out12, width: 2
  wire :I56_out0, width: 8
  wire :I56_out1, width: 8
  wire :I56_out2, width: 8
  wire :I56_out3, width: 8
  wire :I56_out4, width: 2
  wire :I56_out5, width: 2
  wire :net858_0_0
  wire :net858_1_1
  wire :net860_0_0
  wire :net860_1_1
  wire :net861_0_0
  wire :net861_1_1
  wire :net862_0_0
  wire :net862_1_1
  wire :net867_0_0
  wire :net867_1_1
  wire :net866_0_0
  wire :net866_1_1
  wire :net865_0_0
  wire :net865_1_1
  wire :net864_0_0
  wire :net864_1_1
  wire :net863_0_0
  wire :net863_1_1
  wire :net0478_0_0
  wire :net0478_1_1
  wire :net0478_2_2
  wire :net0478_3_3
  wire :net0478_4_4
  wire :net0478_5_5
  wire :net0478_6_6
  wire :net0478_7_7
  wire :net874_0_0
  wire :net874_1_1
  wire :net874_2_2
  wire :net874_3_3
  wire :net874_4_4
  wire :net874_5_5
  wire :net874_6_6
  wire :net874_7_7
  wire :net0480_0_0
  wire :net0480_1_1
  wire :net0480_2_2
  wire :net0480_3_3
  wire :net0480_4_4
  wire :net0480_5_5
  wire :net0480_6_6
  wire :net0480_7_7
  wire :net872_0_0
  wire :net872_1_1
  wire :net872_2_2
  wire :net872_3_3
  wire :net872_4_4
  wire :net872_5_5
  wire :net872_6_6
  wire :net872_7_7
  wire :net870_0_0
  wire :net870_1_1
  wire :net655_0_0
  wire :net655_1_1
  wire :net657_0_0
  wire :net657_1_1
  wire :net658_0_0
  wire :net658_1_1
  wire :net659_0_0
  wire :net659_1_1
  wire :net664_0_0
  wire :net664_1_1
  wire :net663_0_0
  wire :net663_1_1
  wire :net662_0_0
  wire :net662_1_1
  wire :net661_0_0
  wire :net661_1_1
  wire :net660_0_0
  wire :net660_1_1
  wire :net672_0_0
  wire :net672_1_1
  wire :net672_2_2
  wire :net672_3_3
  wire :net672_4_4
  wire :net672_5_5
  wire :net672_6_6
  wire :net672_7_7
  wire :net671_0_0
  wire :net671_1_1
  wire :net671_2_2
  wire :net671_3_3
  wire :net671_4_4
  wire :net671_5_5
  wire :net671_6_6
  wire :net671_7_7
  wire :net670_0_0
  wire :net670_1_1
  wire :net670_2_2
  wire :net670_3_3
  wire :net670_4_4
  wire :net670_5_5
  wire :net670_6_6
  wire :net670_7_7
  wire :net669_0_0
  wire :net669_1_1
  wire :net669_2_2
  wire :net669_3_3
  wire :net669_4_4
  wire :net669_5_5
  wire :net669_6_6
  wire :net669_7_7
  wire :net667_0_0
  wire :net667_1_1
  wire :net693_0_0
  wire :net693_1_1
  wire :net695_0_0
  wire :net695_1_1
  wire :net696_0_0
  wire :net696_1_1
  wire :net697_0_0
  wire :net697_1_1
  wire :net702_0_0
  wire :net702_1_1
  wire :net701_0_0
  wire :net701_1_1
  wire :net700_0_0
  wire :net700_1_1
  wire :net699_0_0
  wire :net699_1_1
  wire :net698_0_0
  wire :net698_1_1
  wire :net710_0_0
  wire :net710_1_1
  wire :net710_2_2
  wire :net710_3_3
  wire :net710_4_4
  wire :net710_5_5
  wire :net710_6_6
  wire :net710_7_7
  wire :net709_0_0
  wire :net709_1_1
  wire :net709_2_2
  wire :net709_3_3
  wire :net709_4_4
  wire :net709_5_5
  wire :net709_6_6
  wire :net709_7_7
  wire :net708_0_0
  wire :net708_1_1
  wire :net708_2_2
  wire :net708_3_3
  wire :net708_4_4
  wire :net708_5_5
  wire :net708_6_6
  wire :net708_7_7
  wire :net707_0_0
  wire :net707_1_1
  wire :net707_2_2
  wire :net707_3_3
  wire :net707_4_4
  wire :net707_5_5
  wire :net707_6_6
  wire :net707_7_7
  wire :net705_0_0
  wire :net705_1_1
  wire :net731_0_0
  wire :net731_1_1
  wire :net733_0_0
  wire :net733_1_1
  wire :net734_0_0
  wire :net734_1_1
  wire :net735_0_0
  wire :net735_1_1
  wire :net740_0_0
  wire :net740_1_1
  wire :net739_0_0
  wire :net739_1_1
  wire :net738_0_0
  wire :net738_1_1
  wire :net737_0_0
  wire :net737_1_1
  wire :net736_0_0
  wire :net736_1_1
  wire :net748_0_0
  wire :net748_1_1
  wire :net748_2_2
  wire :net748_3_3
  wire :net748_4_4
  wire :net748_5_5
  wire :net748_6_6
  wire :net748_7_7
  wire :net747_0_0
  wire :net747_1_1
  wire :net747_2_2
  wire :net747_3_3
  wire :net747_4_4
  wire :net747_5_5
  wire :net747_6_6
  wire :net747_7_7
  wire :net746_0_0
  wire :net746_1_1
  wire :net746_2_2
  wire :net746_3_3
  wire :net746_4_4
  wire :net746_5_5
  wire :net746_6_6
  wire :net746_7_7
  wire :net745_0_0
  wire :net745_1_1
  wire :net745_2_2
  wire :net745_3_3
  wire :net745_4_4
  wire :net745_5_5
  wire :net745_6_6
  wire :net745_7_7
  wire :net743_0_0
  wire :net743_1_1
  wire :net579_0_0
  wire :net579_1_1
  wire :net581_0_0
  wire :net581_1_1
  wire :net582_0_0
  wire :net582_1_1
  wire :net583_0_0
  wire :net583_1_1
  wire :net588_0_0
  wire :net588_1_1
  wire :net587_0_0
  wire :net587_1_1
  wire :net586_0_0
  wire :net586_1_1
  wire :net585_0_0
  wire :net585_1_1
  wire :net584_0_0
  wire :net584_1_1
  wire :net596_0_0
  wire :net596_1_1
  wire :net596_2_2
  wire :net596_3_3
  wire :net596_4_4
  wire :net596_5_5
  wire :net596_6_6
  wire :net596_7_7
  wire :net595_0_0
  wire :net595_1_1
  wire :net595_2_2
  wire :net595_3_3
  wire :net595_4_4
  wire :net595_5_5
  wire :net595_6_6
  wire :net595_7_7
  wire :net594_0_0
  wire :net594_1_1
  wire :net594_2_2
  wire :net594_3_3
  wire :net594_4_4
  wire :net594_5_5
  wire :net594_6_6
  wire :net594_7_7
  wire :net593_0_0
  wire :net593_1_1
  wire :net593_2_2
  wire :net593_3_3
  wire :net593_4_4
  wire :net593_5_5
  wire :net593_6_6
  wire :net593_7_7
  wire :net591_0_0
  wire :net591_1_1

  instance :I225_1_, BwU1Buf15x
  port [:I225_1_, :z] => :I225_1__z
  port :bscan_shift_dr_in => [:I225_1_, :a]

  instance :I228, BwU1Buf15x
  port [:I228, :z] => :bscan_mode_ctl_out
  port :I228_a => [:I228, :a]

  instance :I165_6_, BwU1Buf40x
  port [:I165_6_, :z] => :I165_6__z
  port :I165_6__a => [:I165_6_, :a]

  instance :I229, BwU1Buf15x
  port [:I229, :z] => :bscan_update_dr_out
  port :I229_a => [:I229, :a]

  instance :I166_8_, BwU1Buf40x
  port [:I166_8_, :z] => :I166_8__z
  port :I166_8__a => [:I166_8_, :a]

  instance :I201_0_, BwU1Buf15x
  port [:I201_0_, :z] => :I201_0__z
  port :I201_0__a => [:I201_0_, :a]

  instance :I2, BwIoDtlPadx12
  port :ps_select_end => [:I2, :ps_select_buf]
  port :bypass_en_end => [:I2, :bypass_en_buf]
  port [:I2, :serial_out] => :I2_serial_out
  port :I2_serial_in => [:I2, :serial_in]
  port [:I2, :bso] => :I2_bso
  port [:I2, :to_core] => :I2_to_core
  port [:I2, :so] => :I2_so
  port :I2_pad_in => [:I2, :pad_in]
  port [:I2, :pad_out] => :I2_pad_out
  port [:I2, :pad_oe] => :I2_pad_oe
  port [:I2, :pad_invalid] => :I2_pad_invalid
  port :I2_por_l_buf => [:I2, :por_l_buf]
  port :I2_oe_buf => [:I2, :oe_buf]
  port :I2_reset_l_buf => [:I2, :reset_l_buf]
  port :update_dr_end => [:I2, :update_dr_buf]
  port :I2_cbu1 => [:I2, :cbu1]
  port :I2_cbd1 => [:I2, :cbd1]
  port :I2_up_open_buf => [:I2, :up_open_buf]
  port :pad_jbusr_bsi => [:I2, :bsr_si]
  port :mode_ctl_end => [:I2, :mode_ctl_buf]
  port :I2_se_buf => [:I2, :se_buf]
  port :shift_dr_end => [:I2, :shift_dr_buf]
  port :hiz_l_end => [:I2, :hiz_l_buf]
  port :pad_jbusr_header_so => [:I2, :si]
  port :I2_rst_val_dn_buf => [:I2, :rst_val_dn_buf]
  port :I2_down_25_buf => [:I2, :down_25_buf]
  port :clk => [:I2, :clk]
  port :I2_data => [:I2, :data]
  port :clock_dr_end => [:I2, :clock_dr_buf]
  port :I2_rst_val_up_buf => [:I2, :rst_val_up_buf]
  port :I2_sel_bypass_buf => [:I2, :sel_bypass_buf]
  port :vddo => [:I2, :vddo]
  port :I2_cbu0 => [:I2, :cbu0]
  port :I2_cbd0 => [:I2, :cbd0]
  port :dtl_r_vref => [:I2, :sun_ref]
  port :I2_rst_io_l_buf => [:I2, :rst_io_l_buf]

  instance :I61, BwIoDtlPadx12
  port :I61_ps_select_buf => [:I61, :ps_select_buf]
  port :I61_bypass_en_buf => [:I61, :bypass_en_buf]
  port [:I61, :serial_out] => :I61_serial_out
  port :I61_serial_in => [:I61, :serial_in]
  port [:I61, :bso] => :I61_bso
  port [:I61, :to_core] => :I61_to_core
  port [:I61, :so] => :I61_so
  port :I61_pad_in => [:I61, :pad_in]
  port [:I61, :pad_out] => :I61_pad_out
  port [:I61, :pad_oe] => :I61_pad_oe
  port [:I61, :pad_invalid] => :I61_pad_invalid
  port :I61_por_l_buf => [:I61, :por_l_buf]
  port :I61_oe_buf => [:I61, :oe_buf]
  port :I61_reset_l_buf => [:I61, :reset_l_buf]
  port :upd_dr2 => [:I61, :update_dr_buf]
  port :I61_cbu1 => [:I61, :cbu1]
  port :I61_cbd1 => [:I61, :cbd1]
  port :I61_up_open_buf => [:I61, :up_open_buf]
  port :I61_bsr_si => [:I61, :bsr_si]
  port :scan_mode2 => [:I61, :mode_ctl_buf]
  port :I61_se_buf => [:I61, :se_buf]
  port :shift_dr2 => [:I61, :shift_dr_buf]
  port :hiz_l2 => [:I61, :hiz_l_buf]
  port :I61_si => [:I61, :si]
  port :I61_rst_val_dn_buf => [:I61, :rst_val_dn_buf]
  port :I61_down_25_buf => [:I61, :down_25_buf]
  port :clk => [:I61, :clk]
  port :I61_data => [:I61, :data]
  port :clock_dr2 => [:I61, :clock_dr_buf]
  port :I61_rst_val_up_buf => [:I61, :rst_val_up_buf]
  port :I61_sel_bypass_buf => [:I61, :sel_bypass_buf]
  port :vddo => [:I61, :vddo]
  port :I61_cbu0 => [:I61, :cbu0]
  port :I61_cbd0 => [:I61, :cbd0]
  port :dtl_r_vref => [:I61, :sun_ref]
  port :I61_rst_io_l_buf => [:I61, :rst_io_l_buf]

  instance :I205_0_, BwU1Buf15x
  port [:I205_0_, :z] => :I205_0__z
  port :I205_0__a => [:I205_0_, :a]

  instance :I230, BwU1Buf15x
  port [:I230, :z] => :bscan_clock_dr_out
  port :I230_a => [:I230, :a]

  instance :I3, BwIoDtlRpt
  port [:I3, :out18] => :I3_out18
  port :l7 => [:I3, :in7]
  port :l0 => [:I3, :in0]
  port [:I3, :out16] => :I3_out16
  port :l3 => [:I3, :in3]
  port :l2 => [:I3, :in2]
  port :l6 => [:I3, :in6]
  port [:I3, :out19] => :I3_out19
  port :l8 => [:I3, :in8]
  port :l9 => [:I3, :in9]
  port [:I3, :out15] => :I3_out15
  port [:I3, :out17] => :I3_out17
  port :l1 => [:I3, :in1]
  port :l4 => [:I3, :in4]
  port :l5 => [:I3, :in5]
  port [:I3, :out13] => :I3_out13
  port :l10 => [:I3, :in10]
  port :l11 => [:I3, :in11]
  port :l12 => [:I3, :in12]
  port :l13 => [:I3, :in13]
  port :l19 => [:I3, :in19]
  port :l18 => [:I3, :in18]
  port :l17 => [:I3, :in17]
  port :l16 => [:I3, :in16]
  port :l15 => [:I3, :in15]
  port [:I3, :out6] => :I3_out6
  port [:I3, :out7] => :I3_out7
  port [:I3, :out8] => :I3_out8
  port [:I3, :out9] => :I3_out9
  port [:I3, :out10] => :I3_out10
  port [:I3, :out11] => :I3_out11
  port [:I3, :out12] => :I3_out12
  port [:I3, :out0] => :I3_out0
  port [:I3, :out1] => :I3_out1
  port [:I3, :out2] => :I3_out2
  port [:I3, :out3] => :I3_out3
  port [:I3, :out4] => :I3_out4
  port [:I3, :out5] => :I3_out5

  instance :I209_0_, BwU1Buf15x
  port [:I209_0_, :z] => :I209_0__z
  port :I209_0__a => [:I209_0_, :a]

  instance :I231, BwU1Buf15x
  port [:I231, :z] => :bscan_shift_dr_out
  port :I231_a => [:I231, :a]

  instance :I149_5_, BwU1Buf30x
  port [:I149_5_, :z] => :I149_5__z
  port :I149_5__a => [:I149_5_, :a]

  instance :I148_3_, BwU1Buf30x
  port [:I148_3_, :z] => :I148_3__z
  port :I148_3__a => [:I148_3_, :a]

  instance :I63, BwIoDtlRpt
  port [:I63, :out18] => :I63_out18
  port :scan_mode1 => [:I63, :in7]
  port :I63_in0 => [:I63, :in0]
  port [:I63, :out16] => :I63_out16
  port :I63_in3 => [:I63, :in3]
  port :I63_in2 => [:I63, :in2]
  port :hiz_l1 => [:I63, :in6]
  port [:I63, :out19] => :I63_out19
  port :I63_in8 => [:I63, :in8]
  port :I63_in9 => [:I63, :in9]
  port [:I63, :out15] => :I63_out15
  port [:I63, :out17] => :I63_out17
  port :I63_in1 => [:I63, :in1]
  port :clock_dr1 => [:I63, :in4]
  port :I63_in5 => [:I63, :in5]
  port [:I63, :out13] => :I63_out13
  port :I63_in10 => [:I63, :in10]
  port :I63_in11 => [:I63, :in11]
  port :I63_in12 => [:I63, :in12]
  port :I63_in13 => [:I63, :in13]
  port :upd_dr1 => [:I63, :in19]
  port :I63_in18 => [:I63, :in18]
  port :shift_dr1 => [:I63, :in17]
  port :I63_in16 => [:I63, :in16]
  port :I63_in15 => [:I63, :in15]
  port [:I63, :out6] => :I63_out6
  port [:I63, :out7] => :I63_out7
  port [:I63, :out8] => :I63_out8
  port [:I63, :out9] => :I63_out9
  port [:I63, :out10] => :I63_out10
  port [:I63, :out11] => :I63_out11
  port [:I63, :out12] => :I63_out12
  port [:I63, :out0] => :I63_out0
  port [:I63, :out1] => :I63_out1
  port [:I63, :out2] => :I63_out2
  port [:I63, :out3] => :I63_out3
  port [:I63, :out4] => :I63_out4
  port [:I63, :out5] => :I63_out5

  instance :I4, BwIoDtlRpt
  port [:I4, :out18] => :I4_out18
  port :scan_mode5 => [:I4, :in7]
  port :cbd0 => [:I4, :in0]
  port [:I4, :out16] => :I4_out16
  port :cbu1 => [:I4, :in3]
  port :cbu0 => [:I4, :in2]
  port :hiz_l5 => [:I4, :in6]
  port [:I4, :out19] => :I4_out19
  port :I4_in8 => [:I4, :in8]
  port :I4_in9 => [:I4, :in9]
  port [:I4, :out15] => :I4_out15
  port [:I4, :out17] => :I4_out17
  port :cbd1 => [:I4, :in1]
  port :clock_dr5 => [:I4, :in4]
  port :I4_in5 => [:I4, :in5]
  port [:I4, :out13] => :I4_out13
  port :I4_in10 => [:I4, :in10]
  port :I4_in11 => [:I4, :in11]
  port :I4_in12 => [:I4, :in12]
  port :I4_in13 => [:I4, :in13]
  port :upd_dr5 => [:I4, :in19]
  port :I4_in18 => [:I4, :in18]
  port :shift_dr5 => [:I4, :in17]
  port :I4_in16 => [:I4, :in16]
  port :I4_in15 => [:I4, :in15]
  port [:I4, :out6] => :I4_out6
  port [:I4, :out7] => :I4_out7
  port [:I4, :out8] => :I4_out8
  port [:I4, :out9] => :I4_out9
  port [:I4, :out10] => :I4_out10
  port [:I4, :out11] => :I4_out11
  port [:I4, :out12] => :I4_out12
  port [:I4, :out0] => :I4_out0
  port [:I4, :out1] => :I4_out1
  port [:I4, :out2] => :I4_out2
  port [:I4, :out3] => :I4_out3
  port [:I4, :out4] => :I4_out4
  port [:I4, :out5] => :I4_out5

  instance :I5, BwIoDtlPadx12
  port :I5_ps_select_buf => [:I5, :ps_select_buf]
  port :I5_bypass_en_buf => [:I5, :bypass_en_buf]
  port [:I5, :serial_out] => :I5_serial_out
  port :I5_serial_in => [:I5, :serial_in]
  port [:I5, :bso] => :I5_bso
  port [:I5, :to_core] => :I5_to_core
  port [:I5, :so] => :I5_so
  port :I5_pad_in => [:I5, :pad_in]
  port [:I5, :pad_out] => :I5_pad_out
  port [:I5, :pad_oe] => :I5_pad_oe
  port [:I5, :pad_invalid] => :I5_pad_invalid
  port :l9 => [:I5, :por_l_buf]
  port :l8 => [:I5, :oe_buf]
  port :l10 => [:I5, :reset_l_buf]
  port :l19 => [:I5, :update_dr_buf]
  port :l3 => [:I5, :cbu1]
  port :l1 => [:I5, :cbd1]
  port :l18 => [:I5, :up_open_buf]
  port :I5_bsr_si => [:I5, :bsr_si]
  port :l7 => [:I5, :mode_ctl_buf]
  port :l15 => [:I5, :se_buf]
  port :l17 => [:I5, :shift_dr_buf]
  port :l6 => [:I5, :hiz_l_buf]
  port :I5_si => [:I5, :si]
  port :l12 => [:I5, :rst_val_dn_buf]
  port :l5 => [:I5, :down_25_buf]
  port :clk => [:I5, :clk]
  port :I5_data => [:I5, :data]
  port :l4 => [:I5, :clock_dr_buf]
  port :l13 => [:I5, :rst_val_up_buf]
  port :l16 => [:I5, :sel_bypass_buf]
  port :vddo => [:I5, :vddo]
  port :l2 => [:I5, :cbu0]
  port :l0 => [:I5, :cbd0]
  port :dtl_r_vref => [:I5, :sun_ref]
  port :l11 => [:I5, :rst_io_l_buf]

  instance :I64, BwIoDtlRpt
  port [:I64, :out18] => :I64_out18
  port :scan_mode0 => [:I64, :in7]
  port :I64_in0 => [:I64, :in0]
  port [:I64, :out16] => :I64_out16
  port :I64_in3 => [:I64, :in3]
  port :I64_in2 => [:I64, :in2]
  port :hiz_l0 => [:I64, :in6]
  port [:I64, :out19] => :I64_out19
  port :I64_in8 => [:I64, :in8]
  port :I64_in9 => [:I64, :in9]
  port [:I64, :out15] => :I64_out15
  port [:I64, :out17] => :I64_out17
  port :I64_in1 => [:I64, :in1]
  port :clock_dr0 => [:I64, :in4]
  port :I64_in5 => [:I64, :in5]
  port [:I64, :out13] => :I64_out13
  port :I64_in10 => [:I64, :in10]
  port :I64_in11 => [:I64, :in11]
  port :I64_in12 => [:I64, :in12]
  port :I64_in13 => [:I64, :in13]
  port :upd_dr0 => [:I64, :in19]
  port :I64_in18 => [:I64, :in18]
  port :shift_dr0 => [:I64, :in17]
  port :I64_in16 => [:I64, :in16]
  port :I64_in15 => [:I64, :in15]
  port [:I64, :out6] => :I64_out6
  port [:I64, :out7] => :I64_out7
  port [:I64, :out8] => :I64_out8
  port [:I64, :out9] => :I64_out9
  port [:I64, :out10] => :I64_out10
  port [:I64, :out11] => :I64_out11
  port [:I64, :out12] => :I64_out12
  port [:I64, :out0] => :I64_out0
  port [:I64, :out1] => :I64_out1
  port [:I64, :out2] => :I64_out2
  port [:I64, :out3] => :I64_out3
  port [:I64, :out4] => :I64_out4
  port [:I64, :out5] => :I64_out5

  instance :I211_0_, BwU1Buf15x
  port [:I211_0_, :z] => :I211_0__z
  port :I211_0__a => [:I211_0_, :a]

  instance :I251_1_, BwU1Buf15x
  port [:I251_1_, :z] => :I251_1__z
  port :I251_1__a => [:I251_1_, :a]

  instance :I250_7_, BwU1Buf15x
  port [:I250_7_, :z] => :I250_7__z
  port :I250_7__a => [:I250_7_, :a]

  instance :I225_0_, BwU1Buf15x
  port [:I225_0_, :z] => :I225_0__z
  port :bscan_shift_dr_in => [:I225_0_, :a]

  instance :I165_5_, BwU1Buf40x
  port [:I165_5_, :z] => :I165_5__z
  port :I165_5__a => [:I165_5_, :a]

  instance :I69, BwClkClJbusrJbus
  port :phase_10ps => [:I69, :phase_10ps]
  port [:I69, :physical_clock_disagree] => :physical_clock_disagree
  port [:I69, :cluster_grst_l] => :reset_l
  port [:I69, :so] => :net0433
  port [:I69, :dbginit_l] => :dbginit_l
  port [:I69, :rclk] => :clk
  port :pad_jbusr_header_si => [:I69, :si]
  port :jbusrsebuf => [:I69, :se]
  port :jbus_adbginit_l => [:I69, :adbginit_l]
  port :jbus_gdbginit_l => [:I69, :gdbginit_l]
  port :jbus_arst_l => [:I69, :arst_l]
  port :jbus_grst_l => [:I69, :grst_l]
  port :clk_jbusr_cken => [:I69, :cluster_cken]
  port :jbus_gclk => [:I69, :gclk]

  instance :I166_7_, BwU1Buf40x
  port [:I166_7_, :z] => :I166_7__z
  port :I166_7__a => [:I166_7_, :a]

  instance :I140, BwIoDtlDrv
  port [:I140, :pad_out] => :dtl_r_vref_out
  port [:I140, :pad_oe] => :dtl_r_vref_oe
  port [:I140, :pad_invalid] => :dtl_r_vref_invalid
  port :vddo => [:I140, :vddo]
  port :cbu0 => [:I140, :cbu]
  port :cbd0 => [:I140, :cbd]
  port :vss => [:I140, :sel_data_n]
  port :vss => [:I140, :pad_up]
  port :vdd => [:I140, :pad_dn_l]
  port :vdd => [:I140, :pad_dn25_l]
  port :vss => [:I140, :por]
  port :vss => [:I140, :bsr_up]
  port :vdd => [:I140, :bsr_dn_l]
  port :vdd => [:I140, :bsr_dn25_l]

  instance :I202_1_, BwU1Buf15x
  port [:I202_1_, :z] => :I202_1__z
  port :I202_1__a => [:I202_1_, :a]

  instance :I148_2_, BwU1Buf30x
  port [:I148_2_, :z] => :I148_2__z
  port :I148_2__a => [:I148_2_, :a]

  instance :I149_4_, BwU1Buf30x
  port [:I149_4_, :z] => :I149_4__z
  port :I149_4__a => [:I149_4_, :a]

  instance :I144, BwU1Buf30x
  port [:I144, :z] => :pad_jbusr_bso
  port :net0390 => [:I144, :a]

  instance :I212_1_, BwU1Buf15x
  port [:I212_1_, :z] => :I212_1__z
  port :I212_1__a => [:I212_1_, :a]

  instance :I250_6_, BwU1Buf15x
  port [:I250_6_, :z] => :I250_6__z
  port :I250_6__a => [:I250_6_, :a]

  instance :I243, BwU1Buf30x
  port [:I243, :z] => :pad_jbusr_sscan_out
  port :net398 => [:I243, :a]

  instance :I145, BwDtlImpctlPulldown
  port :clk => [:I145, :rclk]
  port :se_buf_imp => [:I145, :se]
  port :hard_rst_l => [:I145, :hard_reset_n]
  port :vss => [:I145, :we_csr]
  port :ctu_io_sscan_se => [:I145, :ctu_io_sscan_se]
  port :pad_jbusr_sscan_in => [:I145, :ctu_io_sscan_in]
  port :tclk => [:I145, :tclk]
  port :ctu_global_snap => [:I145, :ctu_global_snap]
  port :I145_from_csr => [:I145, :from_csr]
  port [:I145, :so] => :net402
  port :I145_si => [:I145, :si]
  port [:I145, :io_ctu_sscan_out] => :sscan
  port [:I145, :z] => :I145_z
  port :sscan_updatebuf => [:I145, :ctu_io_sscan_update]
  port [:I145, :deltabit] => :deltabitd
  port [:I145, :to_csr] => :I145_to_csr
  port :vdd => [:I145, :clk_dis_l]
  port :vddo => [:I145, :vddo]
  port :jbus_n_ref_res => [:I145, :pad_in]
  port [:I145, :pad_out] => :jbus_n_ref_res_out
  port [:I145, :pad_oe] => :jbus_n_ref_res_oe
  port [:I145, :pad_invalid] => :jbus_n_ref_res_invalid

  instance :I197_1_, BwU1Buf15x
  port [:I197_1_, :z] => :I197_1__z
  port :I197_1__a => [:I197_1_, :a]

  instance :I216_1_, BwU1Buf15x
  port [:I216_1_, :z] => :I216_1__z
  port :ps_select => [:I216_1_, :a]

  instance :I251_8_, BwU1Buf15x
  port [:I251_8_, :z] => :I251_8__z
  port :I251_8__a => [:I251_8_, :a]

  instance :I147, BwU1Buf15x
  port [:I147, :z] => :pad_jbusr_header_si
  port :pad_jbusr_si => [:I147, :a]

  instance :I226_1_, BwU1Buf15x
  port [:I226_1_, :z] => :I226_1__z
  port :bscan_update_dr_in => [:I226_1_, :a]

  instance :I166_6_, BwU1Buf40x
  port [:I166_6_, :z] => :I166_6__z
  port :I166_6__a => [:I166_6_, :a]

  instance :I165_4_, BwU1Buf40x
  port [:I165_4_, :z] => :I165_4__z
  port :I165_4__a => [:I165_4_, :a]

  instance :I249, BwU1Buf20x
  port [:I249, :z] => :pad_jbusr_header_so
  port :net0433 => [:I249, :a]

  instance :I202_0_, BwU1Buf15x
  port [:I202_0_, :z] => :I202_0__z
  port :I202_0__a => [:I202_0_, :a]

  instance :I148_1_, BwU1Buf30x
  port [:I148_1_, :z] => :I148_1__z
  port :I148_1__a => [:I148_1_, :a]

  instance :I152, BwU1Scanl2x
  port [:I152, :so] => :net0387
  port :net01028 => [:I152, :sd]
  port :net0384 => [:I152, :ck]

  instance :I149_3_, BwU1Buf30x
  port [:I149_3_, :z] => :I149_3__z
  port :I149_3__a => [:I149_3_, :a]

  instance :I153, BwU1Scanl2x
  port [:I153, :so] => :net0390
  port :net01029 => [:I153, :sd]
  port :bscan_clock_dr_in => [:I153, :ck]

  instance :I212_0_, BwU1Buf15x
  port [:I212_0_, :z] => :I212_0__z
  port :I212_0__a => [:I212_0_, :a]

  instance :I253, BwU1Buf15x
  port [:I253, :z] => :por_l_buf
  port :por_l => [:I253, :a]

  instance :I252_1_, BwU1Buf15x
  port [:I252_1_, :z] => :I252_1__z
  port :I252_1__a => [:I252_1_, :a]

  instance :I250_5_, BwU1Buf15x
  port [:I250_5_, :z] => :I250_5__z
  port :I250_5__a => [:I250_5_, :a]

  instance :I155, BwU1Buf30x
  port [:I155, :z] => :pad_jbusr_so
  port :net0387 => [:I155, :a]

  instance :I197_0_, BwU1Buf15x
  port [:I197_0_, :z] => :I197_0__z
  port :I197_0__a => [:I197_0_, :a]

  instance :I216_0_, BwU1Buf15x
  port [:I216_0_, :z] => :I216_0__z
  port :ps_select => [:I216_0_, :a]

  instance :I254, BwU1Buf15x
  port [:I254, :z] => :selbypassbuf
  port :sel_bypass => [:I254, :a]

  instance :I251_7_, BwU1Buf15x
  port [:I251_7_, :z] => :I251_7__z
  port :I251_7__a => [:I251_7_, :a]

  instance :I255, BwU1Buf15x
  port [:I255, :z] => :rstvalupbuf
  port :rst_val_up => [:I255, :a]

  instance :I256, BwU1Buf15x
  port [:I256, :z] => :rstvaldnbuf
  port :rst_val_dn => [:I256, :a]

  instance :I88, BwU1Buf15x
  port [:I88, :z] => :bscan_hiz_l_out
  port :I88_a => [:I88, :a]

  instance :I257, BwU1Buf15x
  port [:I257, :z] => :rstiolbuf
  port :rst_io_l => [:I257, :a]

  instance :I226_0_, BwU1Buf15x
  port [:I226_0_, :z] => :I226_0__z
  port :bscan_update_dr_in => [:I226_0_, :a]

  instance :I258, BwU1Buf15x
  port [:I258, :z] => :sscan_updatebuf
  port :ctu_io_sscan_update => [:I258, :a]

  instance :I166_5_, BwU1Buf40x
  port [:I166_5_, :z] => :I166_5__z
  port :I166_5__a => [:I166_5_, :a]

  instance :I165_3_, BwU1Buf40x
  port [:I165_3_, :z] => :I165_3__z
  port :I165_3__a => [:I165_3_, :a]

  instance :I259, BwU1Buf15x
  port [:I259, :z] => :jbusrsebuf
  port :pad_jbusr_se => [:I259, :a]

  instance :I203_1_, BwU1Buf15x
  port [:I203_1_, :z] => :I203_1__z
  port :I203_1__a => [:I203_1_, :a]

  instance :I149_2_, BwU1Buf30x
  port [:I149_2_, :z] => :I149_2__z
  port :I149_2__a => [:I149_2_, :a]

  instance :I162, BwDtlImpctlPullup
  port :clk => [:I162, :rclk]
  port :sscan_updatebuf => [:I162, :ctu_io_sscan_update]
  port :ctu_global_snap => [:I162, :ctu_global_snap]
  port :tclk => [:I162, :tclk]
  port :ctu_io_sscan_se => [:I162, :ctu_io_sscan_se]
  port :net439 => [:I162, :si]
  port :vss => [:I162, :we_csr]
  port :I162_from_csr => [:I162, :from_csr]
  port :se_buf_imp => [:I162, :se]
  port :sscan => [:I162, :ctu_io_sscan_in]
  port :hard_rst_l => [:I162, :hard_reset_n]
  port :vdd => [:I162, :clk_dis_l]
  port :vddo => [:I162, :vddo]
  port [:I162, :z] => :I162_z
  port [:I162, :to_csr] => :I162_to_csr
  port [:I162, :so_l] => :net396
  port [:I162, :imped_shadow_so] => :net398
  port [:I162, :deltabit] => :deltabitu
  port :jbus_p_ref_res => [:I162, :pad_in]
  port [:I162, :pad_out] => :jbus_p_ref_res_out
  port [:I162, :pad_oe] => :jbus_p_ref_res_oe
  port [:I162, :pad_invalid] => :jbus_p_ref_res_invalid

  instance :I260, BwU1Ckbuf1p5x
  port [:I260, :clk] => :net0384
  port :clk => [:I260, :rclk]

  instance :I148_8_, BwU1Buf30x
  port [:I148_8_, :z] => :I148_8__z
  port :I148_8__a => [:I148_8_, :a]

  instance :I213_1_, BwU1Buf15x
  port [:I213_1_, :z] => :I213_1__z
  port :I213_1__a => [:I213_1_, :a]

  instance :I252_0_, BwU1Buf15x
  port [:I252_0_, :z] => :I252_0__z
  port :I252_0__a => [:I252_0_, :a]

  instance :I251_6_, BwU1Buf15x
  port [:I251_6_, :z] => :I251_6__z
  port :I251_6__a => [:I251_6_, :a]

  instance :I250_4_, BwU1Buf15x
  port [:I250_4_, :z] => :I250_4__z
  port :I250_4__a => [:I250_4_, :a]

  instance :I198_1_, BwU1Buf15x
  port [:I198_1_, :z] => :I198_1__z
  port :I198_1__a => [:I198_1_, :a]

  instance :I217_1_, BwU1Buf15x
  port [:I217_1_, :z] => :I217_1__z
  port :bypass_enable => [:I217_1_, :a]

  instance :I17, BwIoDtlRpt
  port [:I17, :out18] => :I17_out18
  port :scan_mode4 => [:I17, :in7]
  port :cbd0 => [:I17, :in0]
  port [:I17, :out16] => :I17_out16
  port :cbu1 => [:I17, :in3]
  port :cbu0 => [:I17, :in2]
  port :hiz_l4 => [:I17, :in6]
  port [:I17, :out19] => :I17_out19
  port :I17_in8 => [:I17, :in8]
  port :I17_in9 => [:I17, :in9]
  port [:I17, :out15] => :I17_out15
  port [:I17, :out17] => :I17_out17
  port :cbd1 => [:I17, :in1]
  port :clock_dr4 => [:I17, :in4]
  port :I17_in5 => [:I17, :in5]
  port [:I17, :out13] => :I17_out13
  port :I17_in10 => [:I17, :in10]
  port :I17_in11 => [:I17, :in11]
  port :I17_in12 => [:I17, :in12]
  port :I17_in13 => [:I17, :in13]
  port :upd_dr4 => [:I17, :in19]
  port :I17_in18 => [:I17, :in18]
  port :shift_dr4 => [:I17, :in17]
  port :I17_in16 => [:I17, :in16]
  port :I17_in15 => [:I17, :in15]
  port [:I17, :out6] => :I17_out6
  port [:I17, :out7] => :I17_out7
  port [:I17, :out8] => :I17_out8
  port [:I17, :out9] => :I17_out9
  port [:I17, :out10] => :I17_out10
  port [:I17, :out11] => :I17_out11
  port [:I17, :out12] => :I17_out12
  port [:I17, :out0] => :I17_out0
  port [:I17, :out1] => :I17_out1
  port [:I17, :out2] => :I17_out2
  port [:I17, :out3] => :I17_out3
  port [:I17, :out4] => :I17_out4
  port [:I17, :out5] => :I17_out5

  instance :I223_1_, BwU1Buf15x
  port [:I223_1_, :z] => :I223_1__z
  port :bscan_clock_dr_in => [:I223_1_, :a]

  instance :I165_2_, BwU1Buf40x
  port [:I165_2_, :z] => :I165_2__z
  port :I165_2__a => [:I165_2_, :a]

  instance :I227_1_, BwU1Buf15x
  port [:I227_1_, :z] => :I227_1__z
  port :bscan_mode_ctl_in => [:I227_1_, :a]

  instance :I166_4_, BwU1Buf40x
  port [:I166_4_, :z] => :I166_4__z
  port :I166_4__a => [:I166_4_, :a]

  instance :I203_0_, BwU1Buf15x
  port [:I203_0_, :z] => :I203_0__z
  port :I203_0__a => [:I203_0_, :a]

  instance :I171, BwU1Buf30x
  port [:I171, :z] => :se_buf_imp
  port :jbusrsebuf => [:I171, :a]

  instance :I20, BwIoDtlRpt
  port [:I20, :out18] => :I20_out18
  port :scan_mode3 => [:I20, :in7]
  port :mid0 => [:I20, :in0]
  port [:I20, :out16] => :I20_out16
  port :mid3 => [:I20, :in3]
  port :mid2 => [:I20, :in2]
  port :hiz_l3 => [:I20, :in6]
  port [:I20, :out19] => :I20_out19
  port :I20_in8 => [:I20, :in8]
  port :mid9 => [:I20, :in9]
  port [:I20, :out15] => :I20_out15
  port [:I20, :out17] => :I20_out17
  port :mid1 => [:I20, :in1]
  port :clock_dr3 => [:I20, :in4]
  port :mid5 => [:I20, :in5]
  port [:I20, :out13] => :I20_out13
  port :mid10 => [:I20, :in10]
  port :mid11 => [:I20, :in11]
  port :mid12 => [:I20, :in12]
  port :mid13 => [:I20, :in13]
  port :upd_dr3 => [:I20, :in19]
  port :mid18 => [:I20, :in18]
  port :shift_dr3 => [:I20, :in17]
  port :mid16 => [:I20, :in16]
  port :mid15 => [:I20, :in15]
  port [:I20, :out6] => :I20_out6
  port [:I20, :out7] => :I20_out7
  port [:I20, :out8] => :I20_out8
  port [:I20, :out9] => :I20_out9
  port [:I20, :out10] => :I20_out10
  port [:I20, :out11] => :I20_out11
  port [:I20, :out12] => :I20_out12
  port [:I20, :out0] => :I20_out0
  port [:I20, :out1] => :I20_out1
  port [:I20, :out2] => :I20_out2
  port [:I20, :out3] => :I20_out3
  port [:I20, :out4] => :I20_out4
  port [:I20, :out5] => :I20_out5

  instance :I149_1_, BwU1Buf30x
  port [:I149_1_, :z] => :I149_1__z
  port :I149_1__a => [:I149_1_, :a]

  instance :I148_7_, BwU1Buf30x
  port [:I148_7_, :z] => :I148_7__z
  port :I148_7__a => [:I148_7_, :a]

  instance :I173, BwU1Buf10x
  port [:I173, :z] => :net439
  port :net402 => [:I173, :a]

  instance :I174, BwU1Inv8x
  port [:I174, :z] => :scan_imp
  port :net396 => [:I174, :a]

  instance :I213_0_, BwU1Buf15x
  port [:I213_0_, :z] => :I213_0__z
  port :I213_0__a => [:I213_0_, :a]

  instance :I251_5_, BwU1Buf15x
  port [:I251_5_, :z] => :I251_5__z
  port :I251_5__a => [:I251_5_, :a]

  instance :I250_3_, BwU1Buf15x
  port [:I250_3_, :z] => :I250_3__z
  port :I250_3__a => [:I250_3_, :a]

  instance :I198_0_, BwU1Buf15x
  port [:I198_0_, :z] => :I198_0__z
  port :I198_0__a => [:I198_0_, :a]

  instance :I217_0_, BwU1Buf15x
  port [:I217_0_, :z] => :I217_0__z
  port :bypass_enable => [:I217_0_, :a]

  instance :I223_0_, BwU1Buf15x
  port [:I223_0_, :z] => :I223_0__z
  port :bscan_clock_dr_in => [:I223_0_, :a]

  instance :I165_1_, BwU1Buf40x
  port [:I165_1_, :z] => :I165_1__z
  port :I165_1__a => [:I165_1_, :a]

  instance :I227_0_, BwU1Buf15x
  port [:I227_0_, :z] => :I227_0__z
  port :bscan_mode_ctl_in => [:I227_0_, :a]

  instance :I166_3_, BwU1Buf40x
  port [:I166_3_, :z] => :I166_3__z
  port :I166_3__a => [:I166_3_, :a]

  instance :I200_1_, BwU1Buf15x
  port [:I200_1_, :z] => :I200_1__z
  port :I200_1__a => [:I200_1_, :a]

  instance :I204_1_, BwU1Buf15x
  port [:I204_1_, :z] => :I204_1__z
  port :I204_1__a => [:I204_1_, :a]

  instance :I208_1_, BwU1Buf15x
  port [:I208_1_, :z] => :I208_1__z
  port :I208_1__a => [:I208_1_, :a]

  instance :I148_6_, BwU1Buf30x
  port [:I148_6_, :z] => :I148_6__z
  port :I148_6__a => [:I148_6_, :a]

  instance :I149_8_, BwU1Buf30x
  port [:I149_8_, :z] => :I149_8__z
  port :I149_8__a => [:I149_8_, :a]

  instance :I210_1_, BwU1Buf15x
  port [:I210_1_, :z] => :I210_1__z
  port :I210_1__a => [:I210_1_, :a]

  instance :I250_2_, BwU1Buf15x
  port [:I250_2_, :z] => :I250_2__z
  port :I250_2__a => [:I250_2_, :a]

  instance :I251_4_, BwU1Buf15x
  port [:I251_4_, :z] => :I251_4__z
  port :I251_4__a => [:I251_4_, :a]

  instance :I156_2_, BwZckgatedcapH
  port :net0384 => [:I156_2_, :ld]

  instance :I206, BwU1Buf15x
  port [:I206, :z] => :ps_select_out
  port :I206_a => [:I206, :a]

  instance :I37, BwIoDtlPadx12
  port :I37_ps_select_buf => [:I37, :ps_select_buf]
  port :I37_bypass_en_buf => [:I37, :bypass_en_buf]
  port [:I37, :serial_out] => :I37_serial_out
  port :I37_serial_in => [:I37, :serial_in]
  port [:I37, :bso] => :I37_bso
  port [:I37, :to_core] => :I37_to_core
  port [:I37, :so] => :I37_so
  port :I37_pad_in => [:I37, :pad_in]
  port [:I37, :pad_out] => :I37_pad_out
  port [:I37, :pad_oe] => :I37_pad_oe
  port [:I37, :pad_invalid] => :I37_pad_invalid
  port :I37_por_l_buf => [:I37, :por_l_buf]
  port :I37_oe_buf => [:I37, :oe_buf]
  port :I37_reset_l_buf => [:I37, :reset_l_buf]
  port :upd_dr3 => [:I37, :update_dr_buf]
  port :I37_cbu1 => [:I37, :cbu1]
  port :I37_cbd1 => [:I37, :cbd1]
  port :I37_up_open_buf => [:I37, :up_open_buf]
  port :I37_bsr_si => [:I37, :bsr_si]
  port :scan_mode3 => [:I37, :mode_ctl_buf]
  port :I37_se_buf => [:I37, :se_buf]
  port :shift_dr3 => [:I37, :shift_dr_buf]
  port :hiz_l3 => [:I37, :hiz_l_buf]
  port :I37_si => [:I37, :si]
  port :I37_rst_val_dn_buf => [:I37, :rst_val_dn_buf]
  port :I37_down_25_buf => [:I37, :down_25_buf]
  port :clk => [:I37, :clk]
  port :I37_data => [:I37, :data]
  port :clock_dr3 => [:I37, :clock_dr_buf]
  port :I37_rst_val_up_buf => [:I37, :rst_val_up_buf]
  port :I37_sel_bypass_buf => [:I37, :sel_bypass_buf]
  port :vddo => [:I37, :vddo]
  port :I37_cbu0 => [:I37, :cbu0]
  port :I37_cbd0 => [:I37, :cbd0]
  port :dtl_r_vref => [:I37, :sun_ref]
  port :I37_rst_io_l_buf => [:I37, :rst_io_l_buf]

  instance :I224_1_, BwU1Buf15x
  port [:I224_1_, :z] => :I224_1__z
  port :bscan_hiz_l_in => [:I224_1_, :a]

  instance :I166_2_, BwU1Buf40x
  port [:I166_2_, :z] => :I166_2__z
  port :I166_2__a => [:I166_2_, :a]

  instance :I38, BwIoDtlPadR3
  port :I38_j_ad_in => [:I38, :j_ad_in]
  port [:I38, :j_ad_out] => :I38_j_ad_out
  port [:I38, :j_ad_oe] => :I38_j_ad_oe
  port [:I38, :j_ad_invalid] => :I38_j_ad_invalid
  port :jbi_io_j_req1_out_en => [:I38, :req1_oe]
  port :cbu0 => [:I38, :cbu0]
  port :j_rst_l => [:I38, :j_rst_l_in]
  port [:I38, :j_rst_l_out] => :j_rst_l_out
  port [:I38, :j_rst_l_oe] => :j_rst_l_oe
  port [:I38, :j_rst_l_invalid] => :j_rst_l_invalid
  port :cbu1 => [:I38, :cbu1]
  port :jbi_io_j_req1_out_l => [:I38, :j_req1_i]
  port :jbi_io_j_par => [:I38, :j_par_data]
  port :I38_serial_in => [:I38, :serial_in]
  port [:I38, :spare_core_out] => :I38_spare_core_out
  port :jbi_io_j_par_en => [:I38, :j_par_en]
  port [:I38, :serial_out] => :I38_serial_out
  port :I38_ps_select => [:I38, :ps_select]
  port :I38_bypass_enable => [:I38, :bypass_enable]
  port [:I38, :bso] => :I38_bso
  port :I38_down_25_buf => [:I38, :down_25_buf]
  port :cbd0 => [:I38, :cbd0]
  port :jbi_io_j_err => [:I38, :j_err_i]
  port [:I38, :jad32] => :I38_jad32
  port [:I38, :jpar_o] => :io_jbi_j_par
  port [:I38, :j_rst_l_o] => :io_jbi_j_rst_l
  port [:I38, :so] => :I38_so
  port :j_req5_in_l => [:I38, :j_req5_in]
  port [:I38, :j_req5_out] => :j_req5_in_l_out
  port [:I38, :j_req5_oe] => :j_req5_in_l_oe
  port [:I38, :j_req5_invalid] => :j_req5_in_l_invalid
  port :cbd1 => [:I38, :cbd1]
  port [:I38, :req5_l] => :io_jbi_j_req5_in_l
  port :j_req0_out_l => [:I38, :j_req0_in]
  port [:I38, :j_req0_out] => :j_req0_out_l_out
  port [:I38, :j_req0_oe] => :j_req0_out_l_oe
  port [:I38, :j_req0_invalid] => :j_req0_out_l_invalid
  port :j_err => [:I38, :j_err_in]
  port [:I38, :j_err_out] => :j_err_out
  port [:I38, :j_err_oe] => :j_err_oe
  port [:I38, :j_err_invalid] => :j_err_invalid
  port :j_req4_in_l => [:I38, :j_req4_in]
  port [:I38, :j_req4_out] => :j_req4_in_l_out
  port [:I38, :j_req4_oe] => :j_req4_in_l_oe
  port [:I38, :j_req4_invalid] => :j_req4_in_l_invalid
  port :j_par => [:I38, :jpar_in]
  port [:I38, :jpar_out] => :j_par_out
  port [:I38, :jpar_oe] => :j_par_oe
  port [:I38, :jpar_invalid] => :j_par_invalid
  port :spare_jbusr_data => [:I38, :spare_core_in]
  port :I38_por_l_buf => [:I38, :por_l_buf]
  port :jbi_io_j_req0_out_l => [:I38, :j_req0_i]
  port :jbi_io_j_req0_out_en => [:I38, :j_req0_en]
  port :vddo => [:I38, :vddo]
  port :I38_rst_io_l_buf => [:I38, :rst_io_l_buf]
  port :I38_bsr_si => [:I38, :bsr_si]
  port :dtl_r_vref => [:I38, :sun_ref]
  port :shift_dr5 => [:I38, :shift_dr_buf]
  port :hiz_l5 => [:I38, :hiz_l_buf]
  port :I38_rst_val_dn_buf => [:I38, :rst_val_dn_buf]
  port :upd_dr5 => [:I38, :update_dr_buf]
  port [:I38, :req4_l] => :io_jbi_j_req4_in_l
  port :I38_jad32_en => [:I38, :jad32_en]
  port :I38_jad32_data => [:I38, :jad32_data]
  port :spare_jbusr_oe => [:I38, :spare_en]
  port :I38_se_buf => [:I38, :se_buf]
  port :I38_up_open_buf => [:I38, :up_open_buf]
  port :scan_imp => [:I38, :si]
  port :clk => [:I38, :clk]
  port :scan_mode5 => [:I38, :mode_ctl_buf]
  port :I38_rst_val_up_buf => [:I38, :rst_val_up_buf]
  port :I38_reset_l_buf => [:I38, :reset_l_buf]
  port :clock_dr5 => [:I38, :clock_dr_buf]
  port :I38_spare_in => [:I38, :spare_in]
  port [:I38, :spare_out] => :I38_spare_out
  port [:I38, :spare_oe] => :I38_spare_oe
  port [:I38, :spare_invalid] => :I38_spare_invalid
  port :I38_sel_bypass_buf => [:I38, :sel_bypass_buf]

  instance :I165_8_, BwU1Buf40x
  port [:I165_8_, :z] => :I165_8__z
  port :I165_8__a => [:I165_8_, :a]

  instance :I39, BwIoDtlPadPack12
  port :mid15 => [:I39, :se_buf]
  port :mid18 => [:I39, :up_open_buf]
  port :mid5 => [:I39, :down_25_buf]
  port :mid3 => [:I39, :cbu1]
  port :dtl_r_vref => [:I39, :sun_ref]
  port :I39_si => [:I39, :si]
  port :clk => [:I39, :clk]
  port :vddo => [:I39, :vddo]
  port :mid2 => [:I39, :cbu0]
  port :mid0 => [:I39, :cbd0]
  port :jbi_io_j_pack1 => [:I39, :j_pack1]
  port :jbi_io_j_pack0_en => [:I39, :pack0_en]
  port :mid13 => [:I39, :rst_val_up_buf]
  port :jbi_io_j_pack1_en => [:I39, :pack1_en]
  port :I39_bsr_si => [:I39, :bsr_si]
  port :jbi_io_j_pack0 => [:I39, :j_pack0]
  port :j_pack5 => [:I39, :jpack5_in]
  port [:I39, :jpack5_out] => :I39_jpack5_out
  port [:I39, :jpack5_oe] => :I39_jpack5_oe
  port [:I39, :jpack5_invalid] => :I39_jpack5_invalid
  port :mid12 => [:I39, :rst_val_dn_buf]
  port [:I39, :pack5] => :I39_pack5
  port [:I39, :so] => :I39_so
  port [:I39, :bso] => :I39_bso
  port [:I39, :pack4] => :I39_pack4
  port :upd_dr4 => [:I39, :update_dr_buf]
  port :mid9 => [:I39, :por_l_buf]
  port :mid11 => [:I39, :rst_io_l_buf]
  port :hiz_l4 => [:I39, :hiz_l_buf]
  port :mid10 => [:I39, :reset_l_buf]
  port :mid16 => [:I39, :sel_bypass_buf]
  port :clock_dr4 => [:I39, :clock_dr_buf]
  port :mid1 => [:I39, :cbd1]
  port :scan_mode4 => [:I39, :mode_ctl_buf]
  port :j_pack4 => [:I39, :jpack4_in]
  port [:I39, :jpack4_out] => :I39_jpack4_out
  port [:I39, :jpack4_oe] => :I39_jpack4_oe
  port [:I39, :jpack4_invalid] => :I39_jpack4_invalid
  port :j_pack1 => [:I39, :jpack1_in]
  port [:I39, :jpack1_out] => :I39_jpack1_out
  port [:I39, :jpack1_oe] => :I39_jpack1_oe
  port [:I39, :jpack1_invalid] => :I39_jpack1_invalid
  port :j_pack0 => [:I39, :jpack0_in]
  port [:I39, :jpack0_out] => :I39_jpack0_out
  port [:I39, :jpack0_oe] => :I39_jpack0_oe
  port [:I39, :jpack0_invalid] => :I39_jpack0_invalid
  port :shift_dr4 => [:I39, :shift_dr_buf]

  instance :I200_0_, BwU1Buf15x
  port [:I200_0_, :z] => :I200_0__z
  port :I200_0__a => [:I200_0_, :a]

  instance :I204_0_, BwU1Buf15x
  port [:I204_0_, :z] => :I204_0__z
  port :I204_0__a => [:I204_0_, :a]

  instance :I40, BwIoDtlPadx8
  port :upd_dr0 => [:I40, :update_dr_buf]
  port :I40_por_l_buf => [:I40, :por_l_buf]
  port :shift_dr0 => [:I40, :shift_dr_buf]
  port :I40_rst_io_l_buf => [:I40, :rst_io_l_buf]
  port :I40_reset_l_buf => [:I40, :reset_l_buf]
  port :scan_mode0 => [:I40, :mode_ctl_buf]
  port :I40_sel_bypass_buf => [:I40, :sel_bypass_buf]
  port :clock_dr0 => [:I40, :clock_dr_buf]
  port :I40_rst_val_up_buf => [:I40, :rst_val_up_buf]
  port :I40_se_buf => [:I40, :se_buf]
  port :I40_oe_buf => [:I40, :oe_buf]
  port :I40_up_open_buf => [:I40, :up_open_buf]
  port :I40_down_25_buf => [:I40, :down_25_buf]
  port :clk => [:I40, :clk]
  port :I40_cbu0 => [:I40, :cbu0]
  port :I40_cbd0 => [:I40, :cbd0]
  port :vddo => [:I40, :vddo]
  port :I40_si => [:I40, :si]
  port :I40_bsr_si => [:I40, :bsr_si]
  port :jbi_io_j_adtype => [:I40, :data]
  port :dtl_r_vref => [:I40, :sun_ref]
  port :I40_cbd1 => [:I40, :cbd1]
  port :I40_cbu1 => [:I40, :cbu1]
  port :hiz_l0 => [:I40, :hiz_l_buf]
  port :I40_rst_val_dn_buf => [:I40, :rst_val_dn_buf]
  port :j_adtype => [:I40, :pad_in]
  port [:I40, :pad_out] => :I40_pad_out
  port [:I40, :pad_oe] => :I40_pad_oe
  port [:I40, :pad_invalid] => :I40_pad_invalid
  port [:I40, :to_core] => :I40_to_core
  port [:I40, :bso] => :net01029
  port [:I40, :so] => :net01028

  instance :I208_0_, BwU1Buf15x
  port [:I208_0_, :z] => :I208_0__z
  port :I208_0__a => [:I208_0_, :a]

  instance :I148_5_, BwU1Buf30x
  port [:I148_5_, :z] => :I148_5__z
  port :I148_5__a => [:I148_5_, :a]

  instance :I41, BwIoDtlPadAdp
  port :I41_serial_in => [:I41, :serial_in]
  port [:I41, :serial_out] => :I41_serial_out
  port :I41_ps_select_buf => [:I41, :ps_select_buf]
  port :I41_bypass_en_buf => [:I41, :bypass_en_buf]
  port :I41_cbd0 => [:I41, :cbd0]
  port :I41_cbu0 => [:I41, :cbu0]
  port :I41_cbd1 => [:I41, :cbd1]
  port :I41_cbu1 => [:I41, :cbu1]
  port :vddo => [:I41, :vddo]
  port :clk => [:I41, :clk]
  port :I41_por_l_buf => [:I41, :por_l_buf]
  port :I41_rst_io_l_buf => [:I41, :rst_io_l_buf]
  port :shift_dr1 => [:I41, :shift_dr_buf]
  port :hiz_l1 => [:I41, :hiz_l_buf]
  port :I41_rst_val_dn_buf => [:I41, :rst_val_dn_buf]
  port :upd_dr1 => [:I41, :update_dr_buf]
  port :I41_reset_l_buf => [:I41, :reset_l_buf]
  port :scan_mode1 => [:I41, :mode_ctl_buf]
  port :I41_sel_bypass_buf => [:I41, :sel_bypass_buf]
  port :clock_dr1 => [:I41, :clock_dr_buf]
  port :I41_rst_val_up_buf => [:I41, :rst_val_up_buf]
  port :I41_se_buf => [:I41, :se_buf]
  port :I41_up_open_buf => [:I41, :up_open_buf]
  port :I41_down_25_buf => [:I41, :down_25_buf]
  port :I41_data => [:I41, :data]
  port :dtl_r_vref => [:I41, :sun_ref]
  port :jbi_io_j_adp_en => [:I41, :j_adp_en]
  port :I41_oe_buf => [:I41, :oe_buf]
  port :I41_si => [:I41, :si]
  port :I41_bsr_si => [:I41, :bsr_si]
  port :jbi_io_j_adp => [:I41, :j_adp]
  port [:I41, :to_core] => :I41_to_core
  port [:I41, :jadpout] => :I41_jadpout
  port [:I41, :bso] => :I41_bso
  port [:I41, :so] => :I41_so
  port :I41_pad_in => [:I41, :pad_in]
  port [:I41, :pad_out] => :I41_pad_out
  port [:I41, :pad_oe] => :I41_pad_oe
  port [:I41, :pad_invalid] => :I41_pad_invalid
  port :j_adp => [:I41, :jadp_in]
  port [:I41, :jadp_out] => :I41_jadp_out
  port [:I41, :jadp_oe] => :I41_jadp_oe
  port [:I41, :jadp_invalid] => :I41_jadp_invalid

  instance :I149_7_, BwU1Buf30x
  port [:I149_7_, :z] => :I149_7__z
  port :I149_7__a => [:I149_7_, :a]

  instance :I210_0_, BwU1Buf15x
  port [:I210_0_, :z] => :I210_0__z
  port :I210_0__a => [:I210_0_, :a]

  instance :I115, BwU1Buf15x
  port [:I115, :z] => :bypass_enable_out
  port :I115_a => [:I115, :a]

  instance :I250_1_, BwU1Buf15x
  port [:I250_1_, :z] => :I250_1__z
  port :I250_1__a => [:I250_1_, :a]

  instance :I251_3_, BwU1Buf15x
  port [:I251_3_, :z] => :I251_3__z
  port :I251_3__a => [:I251_3_, :a]

  instance :I156_1_, BwZckgatedcapH
  port :net0384 => [:I156_1_, :ld]

  instance :I224_0_, BwU1Buf15x
  port [:I224_0_, :z] => :I224_0__z
  port :bscan_hiz_l_in => [:I224_0_, :a]

  instance :I166_1_, BwU1Buf40x
  port [:I166_1_, :z] => :I166_1__z
  port :I166_1__a => [:I166_1_, :a]

  instance :I165_7_, BwU1Buf40x
  port [:I165_7_, :z] => :I165_7__z
  port :I165_7__a => [:I165_7_, :a]

  instance :I201_1_, BwU1Buf15x
  port [:I201_1_, :z] => :I201_1__z
  port :I201_1__a => [:I201_1_, :a]

  instance :I205_1_, BwU1Buf15x
  port [:I205_1_, :z] => :I205_1__z
  port :I205_1__a => [:I205_1_, :a]

  instance :I209_1_, BwU1Buf15x
  port [:I209_1_, :z] => :I209_1__z
  port :I209_1__a => [:I209_1_, :a]

  instance :I149_6_, BwU1Buf30x
  port [:I149_6_, :z] => :I149_6__z
  port :I149_6__a => [:I149_6_, :a]

  instance :I148_4_, BwU1Buf30x
  port [:I148_4_, :z] => :I148_4__z
  port :I148_4__a => [:I148_4_, :a]

  instance :I211_1_, BwU1Buf15x
  port [:I211_1_, :z] => :I211_1__z
  port :I211_1__a => [:I211_1_, :a]

  instance :I251_2_, BwU1Buf15x
  port [:I251_2_, :z] => :I251_2__z
  port :I251_2__a => [:I251_2_, :a]

  instance :I250_8_, BwU1Buf15x
  port [:I250_8_, :z] => :I250_8__z
  port :I250_8__a => [:I250_8_, :a]

  instance :I156_0_, BwZckgatedcapH
  port :net0384 => [:I156_0_, :ld]

  instance :I56, BwIoDtlRpt
  port [:I56, :out18] => :I56_out18
  port :scan_mode2 => [:I56, :in7]
  port :I56_in0 => [:I56, :in0]
  port [:I56, :out16] => :I56_out16
  port :I56_in3 => [:I56, :in3]
  port :I56_in2 => [:I56, :in2]
  port :hiz_l2 => [:I56, :in6]
  port [:I56, :out19] => :I56_out19
  port :I56_in8 => [:I56, :in8]
  port :I56_in9 => [:I56, :in9]
  port [:I56, :out15] => :I56_out15
  port [:I56, :out17] => :I56_out17
  port :I56_in1 => [:I56, :in1]
  port :clock_dr2 => [:I56, :in4]
  port :I56_in5 => [:I56, :in5]
  port [:I56, :out13] => :I56_out13
  port :I56_in10 => [:I56, :in10]
  port :I56_in11 => [:I56, :in11]
  port :I56_in12 => [:I56, :in12]
  port :I56_in13 => [:I56, :in13]
  port :upd_dr2 => [:I56, :in19]
  port :I56_in18 => [:I56, :in18]
  port :shift_dr2 => [:I56, :in17]
  port :I56_in16 => [:I56, :in16]
  port :I56_in15 => [:I56, :in15]
  port [:I56, :out6] => :I56_out6
  port [:I56, :out7] => :I56_out7
  port [:I56, :out8] => :I56_out8
  port [:I56, :out9] => :I56_out9
  port [:I56, :out10] => :I56_out10
  port [:I56, :out11] => :I56_out11
  port [:I56, :out12] => :I56_out12
  port [:I56, :out0] => :I56_out0
  port [:I56, :out1] => :I56_out1
  port [:I56, :out2] => :I56_out2
  port [:I56, :out3] => :I56_out3
  port [:I56, :out4] => :I56_out4
  port [:I56, :out5] => :I56_out5

  behavior do
    j_pack1 <= j_pack1_in
    j_pack0 <= j_pack0_in
    j_adp <= j_adp_in
    j_adtype <= j_adtype_in
    j_ad <= j_ad_in
    spare_jbusr_pin <= spare_jbusr_pin_in
    j_req1_out_l <= j_req1_out_l_in
    j_req0_out_l <= j_req0_out_l_in
    j_err <= j_err_in
    dtl_r_vref <= dtl_r_vref_in
    j_par <= j_par_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    spare_jbusr_to_core <= _spare_jbusr_to_core[0]
    self.I228_a <= mode_ctl_end[0]
    self.I165_6__a <= cbu[5]
    self.I229_a <= update_dr_end[0]
    self.I166_8__a <= cbu[7]
    self.I201_0__a <= self.I198_0__z
    self.I2_serial_in <= serial_in[56..45]
    self.I2_pad_in <= j_ad[56..45]
    self.I2_por_l_buf <= cat(net866_0_0, net866_1_1)
    self.I2_oe_buf <= cat(net867_0_0, net867_1_1)
    self.I2_reset_l_buf <= cat(net865_0_0, net865_1_1)
    self.I2_cbu1 <= cat(
      net872_0_0, net872_1_1, net872_2_2, net872_3_3, net872_4_4, net872_5_5, net872_6_6, net872_7_7
    )
    self.I2_cbd1 <= cat(
      net874_0_0, net874_1_1, net874_2_2, net874_3_3, net874_4_4, net874_5_5, net874_6_6, net874_7_7
    )
    self.I2_up_open_buf <= cat(net858_0_0, net858_1_1)
    self.I2_se_buf <= cat(net861_0_0, net861_1_1)
    self.I2_rst_val_dn_buf <= cat(net863_0_0, net863_1_1)
    self.I2_down_25_buf <= cat(net870_0_0, net870_1_1)
    self.I2_data <= jbi_io_j_ad[56..45]
    self.I2_rst_val_up_buf <= cat(net862_0_0, net862_1_1)
    self.I2_sel_bypass_buf <= cat(net860_0_0, net860_1_1)
    self.I2_cbu0 <= cat(
      net0480_0_0, net0480_1_1, net0480_2_2, net0480_3_3, net0480_4_4, net0480_5_5, net0480_6_6,
      net0480_7_7
    )
    self.I2_cbd0 <= cat(
      net0478_0_0, net0478_1_1, net0478_2_2, net0478_3_3, net0478_4_4, net0478_5_5, net0478_6_6,
      net0478_7_7
    )
    self.I2_rst_io_l_buf <= cat(net864_0_0, net864_1_1)
    self.I61_ps_select_buf <= cat(self.I197_1__z, self.I197_0__z)
    self.I61_bypass_en_buf <= cat(self.I198_1__z, self.I198_0__z)
    self.I61_serial_in <= serial_in[19..8]
    self.I61_pad_in <= j_ad[19..8]
    self.I61_por_l_buf <= cat(net587_0_0, net587_1_1)
    self.I61_oe_buf <= cat(net588_0_0, net588_1_1)
    self.I61_reset_l_buf <= cat(net586_0_0, net586_1_1)
    self.I61_cbu1 <= cat(
      net593_0_0, net593_1_1, net593_2_2, net593_3_3, net593_4_4, net593_5_5, net593_6_6, net593_7_7
    )
    self.I61_cbd1 <= cat(
      net595_0_0, net595_1_1, net595_2_2, net595_3_3, net595_4_4, net595_5_5, net595_6_6, net595_7_7
    )
    self.I61_up_open_buf <= cat(net579_0_0, net579_1_1)
    self.I61_bsr_si <= self.I37_bso
    self.I61_se_buf <= cat(net582_0_0, net582_1_1)
    self.I61_si <= self.I37_so
    self.I61_rst_val_dn_buf <= cat(net584_0_0, net584_1_1)
    self.I61_down_25_buf <= cat(net591_0_0, net591_1_1)
    self.I61_data <= jbi_io_j_ad[19..8]
    self.I61_rst_val_up_buf <= cat(net583_0_0, net583_1_1)
    self.I61_sel_bypass_buf <= cat(net581_0_0, net581_1_1)
    self.I61_cbu0 <= cat(
      net594_0_0, net594_1_1, net594_2_2, net594_3_3, net594_4_4, net594_5_5, net594_6_6, net594_7_7
    )
    self.I61_cbd0 <= cat(
      net596_0_0, net596_1_1, net596_2_2, net596_3_3, net596_4_4, net596_5_5, net596_6_6, net596_7_7
    )
    self.I61_rst_io_l_buf <= cat(net585_0_0, net585_1_1)
    self.I205_0__a <= self.I208_0__z
    self.I230_a <= clock_dr_end[0]
    update_dr_end <= self.I3_out19
    shift_dr_end <= self.I3_out17
    hiz_l_end <= self.I3_out6
    mode_ctl_end <= self.I3_out7
    clock_dr_end <= self.I3_out4
    self.I209_0__a <= self.I211_0__z
    self.I231_a <= shift_dr_end[0]
    self.I149_5__a <= cbd[4]
    self.I148_3__a <= cbd[2]
    self.I63_in0 <= cat(
      net596_0_0, net596_1_1, net596_2_2, net596_3_3, net596_4_4, net596_5_5, net596_6_6, net596_7_7
    )
    self.I63_in3 <= cat(
      net593_0_0, net593_1_1, net593_2_2, net593_3_3, net593_4_4, net593_5_5, net593_6_6, net593_7_7
    )
    self.I63_in2 <= cat(
      net594_0_0, net594_1_1, net594_2_2, net594_3_3, net594_4_4, net594_5_5, net594_6_6, net594_7_7
    )
    upd_dr2 <= self.I63_out19
    self.I63_in8 <= cat(net588_0_0, net588_1_1)
    self.I63_in9 <= cat(net587_0_0, net587_1_1)
    shift_dr2 <= self.I63_out17
    self.I63_in1 <= cat(
      net595_0_0, net595_1_1, net595_2_2, net595_3_3, net595_4_4, net595_5_5, net595_6_6, net595_7_7
    )
    self.I63_in5 <= cat(net591_0_0, net591_1_1)
    self.I63_in10 <= cat(net586_0_0, net586_1_1)
    self.I63_in11 <= cat(net585_0_0, net585_1_1)
    self.I63_in12 <= cat(net584_0_0, net584_1_1)
    self.I63_in13 <= cat(net583_0_0, net583_1_1)
    self.I63_in18 <= cat(net579_0_0, net579_1_1)
    self.I63_in16 <= cat(net581_0_0, net581_1_1)
    self.I63_in15 <= cat(net582_0_0, net582_1_1)
    hiz_l2 <= self.I63_out6
    scan_mode2 <= self.I63_out7
    clock_dr2 <= self.I63_out4
    l18 <= self.I4_out18
    l16 <= self.I4_out16
    l19 <= self.I4_out19
    self.I4_in8 <= cat(jbi_io_j_ad_en[1], jbi_io_j_ad_en[1])
    self.I4_in9 <= por_l_buf.replicate(2)
    l15 <= self.I4_out15
    l17 <= self.I4_out17
    self.I4_in5 <= cat(self.I252_1__z, self.I252_1__z)
    l13 <= self.I4_out13
    self.I4_in10 <= reset_l.replicate(2)
    self.I4_in11 <= rstiolbuf.replicate(2)
    self.I4_in12 <= rstvaldnbuf.replicate(2)
    self.I4_in13 <= rstvalupbuf.replicate(2)
    self.I4_in18 <= cat(self.I252_0__z, self.I252_0__z)
    self.I4_in16 <= selbypassbuf.replicate(2)
    self.I4_in15 <= jbusrsebuf.replicate(2)
    l6 <= self.I4_out6
    l7 <= self.I4_out7
    l8 <= self.I4_out8
    l9 <= self.I4_out9
    l10 <= self.I4_out10
    l11 <= self.I4_out11
    l12 <= self.I4_out12
    l0 <= self.I4_out0
    l1 <= self.I4_out1
    l2 <= self.I4_out2
    l3 <= self.I4_out3
    l4 <= self.I4_out4
    l5 <= self.I4_out5
    self.I5_ps_select_buf <= cat(self.I209_1__z, self.I209_0__z)
    self.I5_bypass_en_buf <= cat(self.I208_1__z, self.I208_0__z)
    self.I5_serial_in <= serial_in[44..33]
    self.I5_pad_in <= j_ad[44..33]
    self.I5_bsr_si <= self.I2_bso
    self.I5_si <= self.I2_so
    self.I5_data <= jbi_io_j_ad[44..33]
    self.I64_in0 <= cat(
      net672_0_0, net672_1_1, net672_2_2, net672_3_3, net672_4_4, net672_5_5, net672_6_6, net672_7_7
    )
    self.I64_in3 <= cat(
      net669_0_0, net669_1_1, net669_2_2, net669_3_3, net669_4_4, net669_5_5, net669_6_6, net669_7_7
    )
    self.I64_in2 <= cat(
      net670_0_0, net670_1_1, net670_2_2, net670_3_3, net670_4_4, net670_5_5, net670_6_6, net670_7_7
    )
    upd_dr1 <= self.I64_out19
    self.I64_in8 <= jbi_io_j_adtype_en.replicate(2)
    self.I64_in9 <= cat(net663_0_0, net663_1_1)
    shift_dr1 <= self.I64_out17
    self.I64_in1 <= cat(
      net671_0_0, net671_1_1, net671_2_2, net671_3_3, net671_4_4, net671_5_5, net671_6_6, net671_7_7
    )
    self.I64_in5 <= cat(net667_0_0, net667_1_1)
    self.I64_in10 <= cat(net662_0_0, net662_1_1)
    self.I64_in11 <= cat(net661_0_0, net661_1_1)
    self.I64_in12 <= cat(net660_0_0, net660_1_1)
    self.I64_in13 <= cat(net659_0_0, net659_1_1)
    self.I64_in18 <= cat(net655_0_0, net655_1_1)
    self.I64_in16 <= cat(net657_0_0, net657_1_1)
    self.I64_in15 <= cat(net658_0_0, net658_1_1)
    hiz_l1 <= self.I64_out6
    scan_mode1 <= self.I64_out7
    clock_dr1 <= self.I64_out4
    self.I211_0__a <= self.I203_0__z
    self.I251_1__a <= net0480_7_7
    self.I250_7__a <= net0478_1_1
    self.I165_5__a <= cbu[4]
    self.I166_7__a <= cbu[6]
    self.I202_1__a <= self.I201_1__z
    self.I148_2__a <= cbd[1]
    self.I149_4__a <= cbd[3]
    self.I212_1__a <= self.I217_1__z
    self.I250_6__a <= net0478_2_2
    self.I145_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    self.I145_si <= self.I5_so
    cbd <= self.I145_z
    dnr <= self.I145_to_csr
    self.I197_1__a <= self.I213_1__z
    self.I251_8__a <= net0480_0_0
    self.I166_6__a <= cbu[5]
    self.I165_4__a <= cbu[3]
    self.I202_0__a <= self.I201_0__z
    self.I148_1__a <= cbd[0]
    self.I149_3__a <= cbd[2]
    self.I212_0__a <= self.I217_0__z
    self.I252_1__a <= jbi_io_config_dtl[1]
    self.I250_5__a <= net0478_3_3
    self.I197_0__a <= self.I213_0__z
    self.I251_7__a <= net0480_1_1
    self.I88_a <= hiz_l_end[0]
    self.I166_5__a <= cbu[4]
    self.I165_3__a <= cbu[2]
    self.I203_1__a <= self.I200_1__z
    self.I149_2__a <= cbd[1]
    self.I162_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    cbu <= self.I162_z
    upr <= self.I162_to_csr
    self.I148_8__a <= cbd[7]
    self.I213_1__a <= self.I216_1__z
    self.I252_0__a <= jbi_io_config_dtl[0]
    self.I251_6__a <= net0480_2_2
    self.I250_4__a <= net0478_4_4
    self.I198_1__a <= self.I212_1__z
    mid18 <= self.I17_out18
    mid16 <= self.I17_out16
    upd_dr5 <= self.I17_out19
    self.I17_in8 <= cat(vss, vss)
    self.I17_in9 <= por_l_buf.replicate(2)
    mid15 <= self.I17_out15
    shift_dr5 <= self.I17_out17
    self.I17_in5 <= cat(self.I252_1__z, self.I252_1__z)
    mid13 <= self.I17_out13
    self.I17_in10 <= reset_l.replicate(2)
    self.I17_in11 <= rstiolbuf.replicate(2)
    self.I17_in12 <= rstvaldnbuf.replicate(2)
    self.I17_in13 <= rstvalupbuf.replicate(2)
    self.I17_in18 <= cat(self.I252_0__z, self.I252_0__z)
    self.I17_in16 <= selbypassbuf.replicate(2)
    self.I17_in15 <= jbusrsebuf.replicate(2)
    hiz_l5 <= self.I17_out6
    scan_mode5 <= self.I17_out7
    tout <= self.I17_out8
    mid9 <= self.I17_out9
    mid10 <= self.I17_out10
    mid11 <= self.I17_out11
    mid12 <= self.I17_out12
    mid0 <= self.I17_out0
    mid1 <= self.I17_out1
    mid2 <= self.I17_out2
    mid3 <= self.I17_out3
    clock_dr5 <= self.I17_out4
    mid5 <= self.I17_out5
    self.I165_2__a <= cbu[1]
    self.I166_4__a <= cbu[3]
    self.I203_0__a <= self.I200_0__z
    upd_dr4 <= self.I20_out19
    self.I20_in8 <= cat(jbi_io_j_ad_en[0], jbi_io_j_ad_en[0])
    shift_dr4 <= self.I20_out17
    hiz_l4 <= self.I20_out6
    scan_mode4 <= self.I20_out7
    clock_dr4 <= self.I20_out4
    self.I149_1__a <= cbd[0]
    self.I148_7__a <= cbd[6]
    self.I213_0__a <= self.I216_0__z
    self.I251_5__a <= net0480_3_3
    self.I250_3__a <= net0478_5_5
    self.I198_0__a <= self.I212_0__z
    self.I165_1__a <= cbu[0]
    self.I166_3__a <= cbu[2]
    self.I200_1__a <= self.I197_1__z
    self.I204_1__a <= self.I209_1__z
    self.I208_1__a <= self.I210_1__z
    self.I148_6__a <= cbd[5]
    self.I149_8__a <= cbd[7]
    self.I210_1__a <= self.I202_1__z
    self.I250_2__a <= net0478_6_6
    self.I251_4__a <= net0480_4_4
    self.I206_a <= self.I204_0__z
    self.I37_ps_select_buf <= cat(self.I200_1__z, self.I200_0__z)
    self.I37_bypass_en_buf <= cat(self.I201_1__z, self.I201_0__z)
    self.I37_serial_in <= serial_in[31..20]
    self.I37_pad_in <= j_ad[31..20]
    self.I37_por_l_buf <= cat(net739_0_0, net739_1_1)
    self.I37_oe_buf <= cat(net740_0_0, net740_1_1)
    self.I37_reset_l_buf <= cat(net738_0_0, net738_1_1)
    self.I37_cbu1 <= cat(
      net745_0_0, net745_1_1, net745_2_2, net745_3_3, net745_4_4, net745_5_5, net745_6_6, net745_7_7
    )
    self.I37_cbd1 <= cat(
      net747_0_0, net747_1_1, net747_2_2, net747_3_3, net747_4_4, net747_5_5, net747_6_6, net747_7_7
    )
    self.I37_up_open_buf <= cat(net731_0_0, net731_1_1)
    self.I37_bsr_si <= self.I39_bso
    self.I37_se_buf <= cat(net734_0_0, net734_1_1)
    self.I37_si <= self.I39_so
    self.I37_rst_val_dn_buf <= cat(net736_0_0, net736_1_1)
    self.I37_down_25_buf <= cat(net743_0_0, net743_1_1)
    self.I37_data <= jbi_io_j_ad[31..20]
    self.I37_rst_val_up_buf <= cat(net735_0_0, net735_1_1)
    self.I37_sel_bypass_buf <= cat(net733_0_0, net733_1_1)
    self.I37_cbu0 <= cat(
      net746_0_0, net746_1_1, net746_2_2, net746_3_3, net746_4_4, net746_5_5, net746_6_6, net746_7_7
    )
    self.I37_cbd0 <= cat(
      net748_0_0, net748_1_1, net748_2_2, net748_3_3, net748_4_4, net748_5_5, net748_6_6, net748_7_7
    )
    self.I37_rst_io_l_buf <= cat(net737_0_0, net737_1_1)
    self.I166_2__a <= cbu[1]
    self.I38_j_ad_in <= j_ad[32]
    self.I38_serial_in <= serial_in[32]
    _spare_jbusr_to_core <= self.I38_spare_core_out
    self.I38_ps_select <= self.I211_0__z
    self.I38_bypass_enable <= self.I210_0__z
    self.I38_down_25_buf <= cat(self.I252_1__z, self.I252_1__z)
    self.I38_por_l_buf <= por_l_buf.replicate(2)
    self.I38_rst_io_l_buf <= rstiolbuf.replicate(2)
    self.I38_bsr_si <= self.I5_bso
    self.I38_rst_val_dn_buf <= rstvaldnbuf.replicate(2)
    self.I38_jad32_en <= jbi_io_j_ad_en[1]
    self.I38_jad32_data <= jbi_io_j_ad[32]
    self.I38_se_buf <= jbusrsebuf.replicate(2)
    self.I38_up_open_buf <= cat(self.I252_0__z, self.I252_0__z)
    self.I38_rst_val_up_buf <= rstvalupbuf.replicate(2)
    self.I38_reset_l_buf <= reset_l.replicate(2)
    self.I38_spare_in <= cat(j_req1_out_l, spare_jbusr_pin)
    spare_jbusr_pin_out <= self.I38_spare_out[0]
    j_req1_out_l_out <= self.I38_spare_out[1]
    spare_jbusr_pin_oe <= self.I38_spare_oe[0]
    j_req1_out_l_oe <= self.I38_spare_oe[1]
    spare_jbusr_pin_invalid <= self.I38_spare_invalid[0]
    j_req1_out_l_invalid <= self.I38_spare_invalid[1]
    self.I38_sel_bypass_buf <= selbypassbuf.replicate(2)
    self.I165_8__a <= cbu[7]
    self.I39_si <= self.I38_so
    self.I39_bsr_si <= self.I38_bso
    j_pack5_out <= self.I39_jpack5_out
    j_pack5_oe <= self.I39_jpack5_oe
    j_pack5_invalid <= self.I39_jpack5_invalid
    io_jbi_j_pack5 <= self.I39_pack5
    io_jbi_j_pack4 <= self.I39_pack4
    j_pack4_out <= self.I39_jpack4_out
    j_pack4_oe <= self.I39_jpack4_oe
    j_pack4_invalid <= self.I39_jpack4_invalid
    j_pack1_out <= self.I39_jpack1_out
    j_pack1_oe <= self.I39_jpack1_oe
    j_pack1_invalid <= self.I39_jpack1_invalid
    j_pack0_out <= self.I39_jpack0_out
    j_pack0_oe <= self.I39_jpack0_oe
    j_pack0_invalid <= self.I39_jpack0_invalid
    self.I200_0__a <= self.I197_0__z
    self.I204_0__a <= self.I209_0__z
    self.I40_por_l_buf <= cat(net701_0_0, net701_1_1)
    self.I40_rst_io_l_buf <= cat(net699_0_0, net699_1_1)
    self.I40_reset_l_buf <= cat(net700_0_0, net700_1_1)
    self.I40_sel_bypass_buf <= cat(net695_0_0, net695_1_1)
    self.I40_rst_val_up_buf <= cat(net697_0_0, net697_1_1)
    self.I40_se_buf <= cat(net696_0_0, net696_1_1)
    self.I40_oe_buf <= cat(net702_0_0, net702_1_1)
    self.I40_up_open_buf <= cat(net693_0_0, net693_1_1)
    self.I40_down_25_buf <= cat(net705_0_0, net705_1_1)
    self.I40_cbu0 <= cat(
      net708_0_0, net708_1_1, net708_2_2, net708_3_3, net708_4_4, net708_5_5, net708_6_6, net708_7_7
    )
    self.I40_cbd0 <= cat(
      net710_0_0, net710_1_1, net710_2_2, net710_3_3, net710_4_4, net710_5_5, net710_6_6, net710_7_7
    )
    self.I40_si <= self.I41_so
    self.I40_bsr_si <= self.I41_bso
    self.I40_cbd1 <= cat(
      net709_0_0, net709_1_1, net709_2_2, net709_3_3, net709_4_4, net709_5_5, net709_6_6, net709_7_7
    )
    self.I40_cbu1 <= cat(
      net707_0_0, net707_1_1, net707_2_2, net707_3_3, net707_4_4, net707_5_5, net707_6_6, net707_7_7
    )
    self.I40_rst_val_dn_buf <= cat(net698_0_0, net698_1_1)
    j_adtype_out <= self.I40_pad_out
    j_adtype_oe <= self.I40_pad_oe
    j_adtype_invalid <= self.I40_pad_invalid
    io_jbi_j_adtype <= self.I40_to_core
    self.I208_0__a <= self.I210_0__z
    self.I148_5__a <= cbd[4]
    self.I41_serial_in <= serial_in[7..0]
    self.I41_ps_select_buf <= cat(self.I213_1__z, self.I213_0__z)
    self.I41_bypass_en_buf <= cat(self.I212_1__z, self.I212_0__z)
    self.I41_cbd0 <= cat(
      net672_0_0, net672_1_1, net672_2_2, net672_3_3, net672_4_4, net672_5_5, net672_6_6, net672_7_7
    )
    self.I41_cbu0 <= cat(
      net670_0_0, net670_1_1, net670_2_2, net670_3_3, net670_4_4, net670_5_5, net670_6_6, net670_7_7
    )
    self.I41_cbd1 <= cat(
      net671_0_0, net671_1_1, net671_2_2, net671_3_3, net671_4_4, net671_5_5, net671_6_6, net671_7_7
    )
    self.I41_cbu1 <= cat(
      net669_0_0, net669_1_1, net669_2_2, net669_3_3, net669_4_4, net669_5_5, net669_6_6, net669_7_7
    )
    self.I41_por_l_buf <= cat(net663_0_0, net663_1_1)
    self.I41_rst_io_l_buf <= cat(net661_0_0, net661_1_1)
    self.I41_rst_val_dn_buf <= cat(net660_0_0, net660_1_1)
    self.I41_reset_l_buf <= cat(net662_0_0, net662_1_1)
    self.I41_sel_bypass_buf <= cat(net657_0_0, net657_1_1)
    self.I41_rst_val_up_buf <= cat(net659_0_0, net659_1_1)
    self.I41_se_buf <= cat(net658_0_0, net658_1_1)
    self.I41_up_open_buf <= cat(net655_0_0, net655_1_1)
    self.I41_down_25_buf <= cat(net667_0_0, net667_1_1)
    self.I41_data <= jbi_io_j_ad[7..0]
    self.I41_oe_buf <= cat(net664_0_0, net664_1_1)
    self.I41_si <= self.I61_so
    self.I41_bsr_si <= self.I61_bso
    io_jbi_j_adp <= self.I41_jadpout
    self.I41_pad_in <= j_ad[7..0]
    j_adp_out <= self.I41_jadp_out
    j_adp_oe <= self.I41_jadp_oe
    j_adp_invalid <= self.I41_jadp_invalid
    self.I149_7__a <= cbd[6]
    self.I210_0__a <= self.I202_0__z
    self.I115_a <= self.I205_0__z
    self.I250_1__a <= net0478_7_7
    self.I251_3__a <= net0480_5_5
    self.I166_1__a <= cbu[0]
    self.I165_7__a <= cbu[6]
    self.I201_1__a <= self.I198_1__z
    self.I205_1__a <= self.I208_1__z
    self.I209_1__a <= self.I211_1__z
    self.I149_6__a <= cbd[5]
    self.I148_4__a <= cbd[3]
    self.I211_1__a <= self.I203_1__z
    self.I251_2__a <= net0480_6_6
    self.I250_8__a <= net0478_0_0
    self.I56_in0 <= cat(
      net748_0_0, net748_1_1, net748_2_2, net748_3_3, net748_4_4, net748_5_5, net748_6_6, net748_7_7
    )
    self.I56_in3 <= cat(
      net745_0_0, net745_1_1, net745_2_2, net745_3_3, net745_4_4, net745_5_5, net745_6_6, net745_7_7
    )
    self.I56_in2 <= cat(
      net746_0_0, net746_1_1, net746_2_2, net746_3_3, net746_4_4, net746_5_5, net746_6_6, net746_7_7
    )
    upd_dr3 <= self.I56_out19
    self.I56_in8 <= cat(net740_0_0, net740_1_1)
    self.I56_in9 <= cat(net739_0_0, net739_1_1)
    shift_dr3 <= self.I56_out17
    self.I56_in1 <= cat(
      net747_0_0, net747_1_1, net747_2_2, net747_3_3, net747_4_4, net747_5_5, net747_6_6, net747_7_7
    )
    self.I56_in5 <= cat(net743_0_0, net743_1_1)
    self.I56_in10 <= cat(net738_0_0, net738_1_1)
    self.I56_in11 <= cat(net737_0_0, net737_1_1)
    self.I56_in12 <= cat(net736_0_0, net736_1_1)
    self.I56_in13 <= cat(net735_0_0, net735_1_1)
    self.I56_in18 <= cat(net731_0_0, net731_1_1)
    self.I56_in16 <= cat(net733_0_0, net733_1_1)
    self.I56_in15 <= cat(net734_0_0, net734_1_1)
    hiz_l3 <= self.I56_out6
    scan_mode3 <= self.I56_out7
    clock_dr3 <= self.I56_out4
    shift_dr0 <= cat(self.I225_1__z, self.I225_0__z)
    cbu1 <= cat(
      self.I165_8__z, self.I165_7__z, self.I165_6__z, self.I165_5__z, self.I165_4__z, self.I165_3__z,
      self.I165_2__z, self.I165_1__z
    )
    cbu0 <= cat(
      self.I166_8__z, self.I166_7__z, self.I166_6__z, self.I166_5__z, self.I166_4__z, self.I166_3__z,
      self.I166_2__z, self.I166_1__z
    )
    net486 <= cat(self.I201_0__z, self.I201_1__z)
    serial_out <= cat(
      self.I2_serial_out, self.I5_serial_out, self.I38_serial_out, self.I37_serial_out,
      self.I61_serial_out, self.I41_serial_out
    )
    bscan <= cat(
      self.I2_bso, self.I5_bso, self.I38_bso, self.I39_bso, self.I37_bso, self.I61_bso, self.I41_bso
    )
    io_jbi_j_ad <= cat(
      self.I2_to_core, self.I5_to_core, self.I38_jad32, self.I37_to_core, self.I61_to_core,
      self.I41_to_core
    )
    scan <= cat(self.I2_so, self.I5_so, self.I38_so, self.I39_so, self.I37_so, self.I61_so, self.I41_so)
    j_ad_out <= cat(
      self.I2_pad_out, self.I5_pad_out, self.I38_j_ad_out, self.I37_pad_out, self.I61_pad_out,
      self.I41_pad_out
    )
    j_ad_oe <= cat(
      self.I2_pad_oe, self.I5_pad_oe, self.I38_j_ad_oe, self.I37_pad_oe, self.I61_pad_oe,
      self.I41_pad_oe
    )
    j_ad_invalid <= cat(
      self.I2_pad_invalid, self.I5_pad_invalid, self.I38_j_ad_invalid, self.I37_pad_invalid,
      self.I61_pad_invalid, self.I41_pad_invalid
    )
    bypass_en_end <= cat(self.I205_1__z, self.I205_0__z)
    net858_0_0 <= self.I3_out18[1]
    net858_1_1 <= self.I3_out18[0]
    net858 <= cat(net858_1_1, net858_0_0)
    net860_0_0 <= self.I3_out16[1]
    net860_1_1 <= self.I3_out16[0]
    net860 <= cat(net860_1_1, net860_0_0)
    net861_0_0 <= self.I3_out15[1]
    net861_1_1 <= self.I3_out15[0]
    net861 <= cat(net861_1_1, net861_0_0)
    net862_0_0 <= self.I3_out13[1]
    net862_1_1 <= self.I3_out13[0]
    net862 <= cat(net862_1_1, net862_0_0)
    net867_0_0 <= self.I3_out8[1]
    net867_1_1 <= self.I3_out8[0]
    net867 <= cat(net867_1_1, net867_0_0)
    net866_0_0 <= self.I3_out9[1]
    net866_1_1 <= self.I3_out9[0]
    net866 <= cat(net866_1_1, net866_0_0)
    net865_0_0 <= self.I3_out10[1]
    net865_1_1 <= self.I3_out10[0]
    net865 <= cat(net865_1_1, net865_0_0)
    net864_0_0 <= self.I3_out11[1]
    net864_1_1 <= self.I3_out11[0]
    net864 <= cat(net864_1_1, net864_0_0)
    net863_0_0 <= self.I3_out12[1]
    net863_1_1 <= self.I3_out12[0]
    net863 <= cat(net863_1_1, net863_0_0)
    net0478_0_0 <= self.I3_out0[7]
    net0478_1_1 <= self.I3_out0[6]
    net0478_2_2 <= self.I3_out0[5]
    net0478_3_3 <= self.I3_out0[4]
    net0478_4_4 <= self.I3_out0[3]
    net0478_5_5 <= self.I3_out0[2]
    net0478_6_6 <= self.I3_out0[1]
    net0478_7_7 <= self.I3_out0[0]
    net0478 <= cat(
      net0478_7_7, net0478_6_6, net0478_5_5, net0478_4_4, net0478_3_3, net0478_2_2, net0478_1_1,
      net0478_0_0
    )
    net874_0_0 <= self.I3_out1[7]
    net874_1_1 <= self.I3_out1[6]
    net874_2_2 <= self.I3_out1[5]
    net874_3_3 <= self.I3_out1[4]
    net874_4_4 <= self.I3_out1[3]
    net874_5_5 <= self.I3_out1[2]
    net874_6_6 <= self.I3_out1[1]
    net874_7_7 <= self.I3_out1[0]
    net874 <= cat(
      net874_7_7, net874_6_6, net874_5_5, net874_4_4, net874_3_3, net874_2_2, net874_1_1, net874_0_0
    )
    net0480_0_0 <= self.I3_out2[7]
    net0480_1_1 <= self.I3_out2[6]
    net0480_2_2 <= self.I3_out2[5]
    net0480_3_3 <= self.I3_out2[4]
    net0480_4_4 <= self.I3_out2[3]
    net0480_5_5 <= self.I3_out2[2]
    net0480_6_6 <= self.I3_out2[1]
    net0480_7_7 <= self.I3_out2[0]
    net0480 <= cat(
      net0480_7_7, net0480_6_6, net0480_5_5, net0480_4_4, net0480_3_3, net0480_2_2, net0480_1_1,
      net0480_0_0
    )
    net872_0_0 <= self.I3_out3[7]
    net872_1_1 <= self.I3_out3[6]
    net872_2_2 <= self.I3_out3[5]
    net872_3_3 <= self.I3_out3[4]
    net872_4_4 <= self.I3_out3[3]
    net872_5_5 <= self.I3_out3[2]
    net872_6_6 <= self.I3_out3[1]
    net872_7_7 <= self.I3_out3[0]
    net872 <= cat(
      net872_7_7, net872_6_6, net872_5_5, net872_4_4, net872_3_3, net872_2_2, net872_1_1, net872_0_0
    )
    net870_0_0 <= self.I3_out5[1]
    net870_1_1 <= self.I3_out5[0]
    net870 <= cat(net870_1_1, net870_0_0)
    net490 <= cat(self.I209_0__z, self.I209_1__z)
    cbd1 <= cat(
      self.I149_8__z, self.I149_7__z, self.I149_6__z, self.I149_5__z, self.I149_4__z, self.I149_3__z,
      self.I149_2__z, self.I149_1__z
    )
    cbd0 <= cat(
      self.I148_8__z, self.I148_7__z, self.I148_6__z, self.I148_5__z, self.I148_4__z, self.I148_3__z,
      self.I148_2__z, self.I148_1__z
    )
    net655_0_0 <= self.I63_out18[1]
    net655_1_1 <= self.I63_out18[0]
    net655 <= cat(net655_1_1, net655_0_0)
    net657_0_0 <= self.I63_out16[1]
    net657_1_1 <= self.I63_out16[0]
    net657 <= cat(net657_1_1, net657_0_0)
    net658_0_0 <= self.I63_out15[1]
    net658_1_1 <= self.I63_out15[0]
    net658 <= cat(net658_1_1, net658_0_0)
    net659_0_0 <= self.I63_out13[1]
    net659_1_1 <= self.I63_out13[0]
    net659 <= cat(net659_1_1, net659_0_0)
    net664_0_0 <= self.I63_out8[1]
    net664_1_1 <= self.I63_out8[0]
    net664 <= cat(net664_1_1, net664_0_0)
    net663_0_0 <= self.I63_out9[1]
    net663_1_1 <= self.I63_out9[0]
    net663 <= cat(net663_1_1, net663_0_0)
    net662_0_0 <= self.I63_out10[1]
    net662_1_1 <= self.I63_out10[0]
    net662 <= cat(net662_1_1, net662_0_0)
    net661_0_0 <= self.I63_out11[1]
    net661_1_1 <= self.I63_out11[0]
    net661 <= cat(net661_1_1, net661_0_0)
    net660_0_0 <= self.I63_out12[1]
    net660_1_1 <= self.I63_out12[0]
    net660 <= cat(net660_1_1, net660_0_0)
    net672_0_0 <= self.I63_out0[7]
    net672_1_1 <= self.I63_out0[6]
    net672_2_2 <= self.I63_out0[5]
    net672_3_3 <= self.I63_out0[4]
    net672_4_4 <= self.I63_out0[3]
    net672_5_5 <= self.I63_out0[2]
    net672_6_6 <= self.I63_out0[1]
    net672_7_7 <= self.I63_out0[0]
    net672 <= cat(
      net672_7_7, net672_6_6, net672_5_5, net672_4_4, net672_3_3, net672_2_2, net672_1_1, net672_0_0
    )
    net671_0_0 <= self.I63_out1[7]
    net671_1_1 <= self.I63_out1[6]
    net671_2_2 <= self.I63_out1[5]
    net671_3_3 <= self.I63_out1[4]
    net671_4_4 <= self.I63_out1[3]
    net671_5_5 <= self.I63_out1[2]
    net671_6_6 <= self.I63_out1[1]
    net671_7_7 <= self.I63_out1[0]
    net671 <= cat(
      net671_7_7, net671_6_6, net671_5_5, net671_4_4, net671_3_3, net671_2_2, net671_1_1, net671_0_0
    )
    net670_0_0 <= self.I63_out2[7]
    net670_1_1 <= self.I63_out2[6]
    net670_2_2 <= self.I63_out2[5]
    net670_3_3 <= self.I63_out2[4]
    net670_4_4 <= self.I63_out2[3]
    net670_5_5 <= self.I63_out2[2]
    net670_6_6 <= self.I63_out2[1]
    net670_7_7 <= self.I63_out2[0]
    net670 <= cat(
      net670_7_7, net670_6_6, net670_5_5, net670_4_4, net670_3_3, net670_2_2, net670_1_1, net670_0_0
    )
    net669_0_0 <= self.I63_out3[7]
    net669_1_1 <= self.I63_out3[6]
    net669_2_2 <= self.I63_out3[5]
    net669_3_3 <= self.I63_out3[4]
    net669_4_4 <= self.I63_out3[3]
    net669_5_5 <= self.I63_out3[2]
    net669_6_6 <= self.I63_out3[1]
    net669_7_7 <= self.I63_out3[0]
    net669 <= cat(
      net669_7_7, net669_6_6, net669_5_5, net669_4_4, net669_3_3, net669_2_2, net669_1_1, net669_0_0
    )
    net667_0_0 <= self.I63_out5[1]
    net667_1_1 <= self.I63_out5[0]
    net667 <= cat(net667_1_1, net667_0_0)
    net693_0_0 <= self.I64_out18[1]
    net693_1_1 <= self.I64_out18[0]
    net693 <= cat(net693_1_1, net693_0_0)
    net695_0_0 <= self.I64_out16[1]
    net695_1_1 <= self.I64_out16[0]
    net695 <= cat(net695_1_1, net695_0_0)
    net696_0_0 <= self.I64_out15[1]
    net696_1_1 <= self.I64_out15[0]
    net696 <= cat(net696_1_1, net696_0_0)
    net697_0_0 <= self.I64_out13[1]
    net697_1_1 <= self.I64_out13[0]
    net697 <= cat(net697_1_1, net697_0_0)
    net702_0_0 <= self.I64_out8[1]
    net702_1_1 <= self.I64_out8[0]
    net702 <= cat(net702_1_1, net702_0_0)
    net701_0_0 <= self.I64_out9[1]
    net701_1_1 <= self.I64_out9[0]
    net701 <= cat(net701_1_1, net701_0_0)
    net700_0_0 <= self.I64_out10[1]
    net700_1_1 <= self.I64_out10[0]
    net700 <= cat(net700_1_1, net700_0_0)
    net699_0_0 <= self.I64_out11[1]
    net699_1_1 <= self.I64_out11[0]
    net699 <= cat(net699_1_1, net699_0_0)
    net698_0_0 <= self.I64_out12[1]
    net698_1_1 <= self.I64_out12[0]
    net698 <= cat(net698_1_1, net698_0_0)
    net710_0_0 <= self.I64_out0[7]
    net710_1_1 <= self.I64_out0[6]
    net710_2_2 <= self.I64_out0[5]
    net710_3_3 <= self.I64_out0[4]
    net710_4_4 <= self.I64_out0[3]
    net710_5_5 <= self.I64_out0[2]
    net710_6_6 <= self.I64_out0[1]
    net710_7_7 <= self.I64_out0[0]
    net710 <= cat(
      net710_7_7, net710_6_6, net710_5_5, net710_4_4, net710_3_3, net710_2_2, net710_1_1, net710_0_0
    )
    net709_0_0 <= self.I64_out1[7]
    net709_1_1 <= self.I64_out1[6]
    net709_2_2 <= self.I64_out1[5]
    net709_3_3 <= self.I64_out1[4]
    net709_4_4 <= self.I64_out1[3]
    net709_5_5 <= self.I64_out1[2]
    net709_6_6 <= self.I64_out1[1]
    net709_7_7 <= self.I64_out1[0]
    net709 <= cat(
      net709_7_7, net709_6_6, net709_5_5, net709_4_4, net709_3_3, net709_2_2, net709_1_1, net709_0_0
    )
    net708_0_0 <= self.I64_out2[7]
    net708_1_1 <= self.I64_out2[6]
    net708_2_2 <= self.I64_out2[5]
    net708_3_3 <= self.I64_out2[4]
    net708_4_4 <= self.I64_out2[3]
    net708_5_5 <= self.I64_out2[2]
    net708_6_6 <= self.I64_out2[1]
    net708_7_7 <= self.I64_out2[0]
    net708 <= cat(
      net708_7_7, net708_6_6, net708_5_5, net708_4_4, net708_3_3, net708_2_2, net708_1_1, net708_0_0
    )
    net707_0_0 <= self.I64_out3[7]
    net707_1_1 <= self.I64_out3[6]
    net707_2_2 <= self.I64_out3[5]
    net707_3_3 <= self.I64_out3[4]
    net707_4_4 <= self.I64_out3[3]
    net707_5_5 <= self.I64_out3[2]
    net707_6_6 <= self.I64_out3[1]
    net707_7_7 <= self.I64_out3[0]
    net707 <= cat(
      net707_7_7, net707_6_6, net707_5_5, net707_4_4, net707_3_3, net707_2_2, net707_1_1, net707_0_0
    )
    net705_0_0 <= self.I64_out5[1]
    net705_1_1 <= self.I64_out5[0]
    net705 <= cat(net705_1_1, net705_0_0)
    ps_select_m <= cat(self.I211_1__z, self.I211_0__z)
    jbusr_jbusl_cbu <= cat(
      self.I251_8__z, self.I251_7__z, self.I251_6__z, self.I251_5__z, self.I251_4__z, self.I251_3__z,
      self.I251_2__z, self.I251_1__z
    )
    jbusr_jbusl_cbd <= cat(
      self.I250_8__z, self.I250_7__z, self.I250_6__z, self.I250_5__z, self.I250_4__z, self.I250_3__z,
      self.I250_2__z, self.I250_1__z
    )
    bypass_en_mid <= cat(self.I202_1__z, self.I202_0__z)
    net498 <= cat(self.I212_0__z, self.I212_1__z)
    net482 <= cat(self.I197_0__z, self.I197_1__z)
    net472 <= cat(self.I216_0__z, self.I216_1__z)
    upd_dr0 <= cat(self.I226_1__z, self.I226_0__z)
    config_dtl <= cat(self.I252_1__z, self.I252_0__z)
    ps_select_mid <= cat(self.I203_1__z, self.I203_0__z)
    net502 <= cat(self.I213_0__z, self.I213_1__z)
    net484 <= cat(self.I198_0__z, self.I198_1__z)
    net470 <= cat(self.I217_0__z, self.I217_1__z)
    clock_dr0 <= cat(self.I223_1__z, self.I223_0__z)
    scan_mode0 <= cat(self.I227_1__z, self.I227_0__z)
    net731_0_0 <= self.I20_out18[1]
    net731_1_1 <= self.I20_out18[0]
    net731 <= cat(net731_1_1, net731_0_0)
    net733_0_0 <= self.I20_out16[1]
    net733_1_1 <= self.I20_out16[0]
    net733 <= cat(net733_1_1, net733_0_0)
    net734_0_0 <= self.I20_out15[1]
    net734_1_1 <= self.I20_out15[0]
    net734 <= cat(net734_1_1, net734_0_0)
    net735_0_0 <= self.I20_out13[1]
    net735_1_1 <= self.I20_out13[0]
    net735 <= cat(net735_1_1, net735_0_0)
    net740_0_0 <= self.I20_out8[1]
    net740_1_1 <= self.I20_out8[0]
    net740 <= cat(net740_1_1, net740_0_0)
    net739_0_0 <= self.I20_out9[1]
    net739_1_1 <= self.I20_out9[0]
    net739 <= cat(net739_1_1, net739_0_0)
    net738_0_0 <= self.I20_out10[1]
    net738_1_1 <= self.I20_out10[0]
    net738 <= cat(net738_1_1, net738_0_0)
    net737_0_0 <= self.I20_out11[1]
    net737_1_1 <= self.I20_out11[0]
    net737 <= cat(net737_1_1, net737_0_0)
    net736_0_0 <= self.I20_out12[1]
    net736_1_1 <= self.I20_out12[0]
    net736 <= cat(net736_1_1, net736_0_0)
    net748_0_0 <= self.I20_out0[7]
    net748_1_1 <= self.I20_out0[6]
    net748_2_2 <= self.I20_out0[5]
    net748_3_3 <= self.I20_out0[4]
    net748_4_4 <= self.I20_out0[3]
    net748_5_5 <= self.I20_out0[2]
    net748_6_6 <= self.I20_out0[1]
    net748_7_7 <= self.I20_out0[0]
    net748 <= cat(
      net748_7_7, net748_6_6, net748_5_5, net748_4_4, net748_3_3, net748_2_2, net748_1_1, net748_0_0
    )
    net747_0_0 <= self.I20_out1[7]
    net747_1_1 <= self.I20_out1[6]
    net747_2_2 <= self.I20_out1[5]
    net747_3_3 <= self.I20_out1[4]
    net747_4_4 <= self.I20_out1[3]
    net747_5_5 <= self.I20_out1[2]
    net747_6_6 <= self.I20_out1[1]
    net747_7_7 <= self.I20_out1[0]
    net747 <= cat(
      net747_7_7, net747_6_6, net747_5_5, net747_4_4, net747_3_3, net747_2_2, net747_1_1, net747_0_0
    )
    net746_0_0 <= self.I20_out2[7]
    net746_1_1 <= self.I20_out2[6]
    net746_2_2 <= self.I20_out2[5]
    net746_3_3 <= self.I20_out2[4]
    net746_4_4 <= self.I20_out2[3]
    net746_5_5 <= self.I20_out2[2]
    net746_6_6 <= self.I20_out2[1]
    net746_7_7 <= self.I20_out2[0]
    net746 <= cat(
      net746_7_7, net746_6_6, net746_5_5, net746_4_4, net746_3_3, net746_2_2, net746_1_1, net746_0_0
    )
    net745_0_0 <= self.I20_out3[7]
    net745_1_1 <= self.I20_out3[6]
    net745_2_2 <= self.I20_out3[5]
    net745_3_3 <= self.I20_out3[4]
    net745_4_4 <= self.I20_out3[3]
    net745_5_5 <= self.I20_out3[2]
    net745_6_6 <= self.I20_out3[1]
    net745_7_7 <= self.I20_out3[0]
    net745 <= cat(
      net745_7_7, net745_6_6, net745_5_5, net745_4_4, net745_3_3, net745_2_2, net745_1_1, net745_0_0
    )
    net743_0_0 <= self.I20_out5[1]
    net743_1_1 <= self.I20_out5[0]
    net743 <= cat(net743_1_1, net743_0_0)
    net488 <= cat(self.I200_0__z, self.I200_1__z)
    ps_select_end <= cat(self.I204_1__z, self.I204_0__z)
    net492 <= cat(self.I208_0__z, self.I208_1__z)
    bypass_en_m <= cat(self.I210_1__z, self.I210_0__z)
    hiz_l0 <= cat(self.I224_1__z, self.I224_0__z)
    net579_0_0 <= self.I56_out18[1]
    net579_1_1 <= self.I56_out18[0]
    net579 <= cat(net579_1_1, net579_0_0)
    net581_0_0 <= self.I56_out16[1]
    net581_1_1 <= self.I56_out16[0]
    net581 <= cat(net581_1_1, net581_0_0)
    net582_0_0 <= self.I56_out15[1]
    net582_1_1 <= self.I56_out15[0]
    net582 <= cat(net582_1_1, net582_0_0)
    net583_0_0 <= self.I56_out13[1]
    net583_1_1 <= self.I56_out13[0]
    net583 <= cat(net583_1_1, net583_0_0)
    net588_0_0 <= self.I56_out8[1]
    net588_1_1 <= self.I56_out8[0]
    net588 <= cat(net588_1_1, net588_0_0)
    net587_0_0 <= self.I56_out9[1]
    net587_1_1 <= self.I56_out9[0]
    net587 <= cat(net587_1_1, net587_0_0)
    net586_0_0 <= self.I56_out10[1]
    net586_1_1 <= self.I56_out10[0]
    net586 <= cat(net586_1_1, net586_0_0)
    net585_0_0 <= self.I56_out11[1]
    net585_1_1 <= self.I56_out11[0]
    net585 <= cat(net585_1_1, net585_0_0)
    net584_0_0 <= self.I56_out12[1]
    net584_1_1 <= self.I56_out12[0]
    net584 <= cat(net584_1_1, net584_0_0)
    net596_0_0 <= self.I56_out0[7]
    net596_1_1 <= self.I56_out0[6]
    net596_2_2 <= self.I56_out0[5]
    net596_3_3 <= self.I56_out0[4]
    net596_4_4 <= self.I56_out0[3]
    net596_5_5 <= self.I56_out0[2]
    net596_6_6 <= self.I56_out0[1]
    net596_7_7 <= self.I56_out0[0]
    net596 <= cat(
      net596_7_7, net596_6_6, net596_5_5, net596_4_4, net596_3_3, net596_2_2, net596_1_1, net596_0_0
    )
    net595_0_0 <= self.I56_out1[7]
    net595_1_1 <= self.I56_out1[6]
    net595_2_2 <= self.I56_out1[5]
    net595_3_3 <= self.I56_out1[4]
    net595_4_4 <= self.I56_out1[3]
    net595_5_5 <= self.I56_out1[2]
    net595_6_6 <= self.I56_out1[1]
    net595_7_7 <= self.I56_out1[0]
    net595 <= cat(
      net595_7_7, net595_6_6, net595_5_5, net595_4_4, net595_3_3, net595_2_2, net595_1_1, net595_0_0
    )
    net594_0_0 <= self.I56_out2[7]
    net594_1_1 <= self.I56_out2[6]
    net594_2_2 <= self.I56_out2[5]
    net594_3_3 <= self.I56_out2[4]
    net594_4_4 <= self.I56_out2[3]
    net594_5_5 <= self.I56_out2[2]
    net594_6_6 <= self.I56_out2[1]
    net594_7_7 <= self.I56_out2[0]
    net594 <= cat(
      net594_7_7, net594_6_6, net594_5_5, net594_4_4, net594_3_3, net594_2_2, net594_1_1, net594_0_0
    )
    net593_0_0 <= self.I56_out3[7]
    net593_1_1 <= self.I56_out3[6]
    net593_2_2 <= self.I56_out3[5]
    net593_3_3 <= self.I56_out3[4]
    net593_4_4 <= self.I56_out3[3]
    net593_5_5 <= self.I56_out3[2]
    net593_6_6 <= self.I56_out3[1]
    net593_7_7 <= self.I56_out3[0]
    net593 <= cat(
      net593_7_7, net593_6_6, net593_5_5, net593_4_4, net593_3_3, net593_2_2, net593_1_1, net593_0_0
    )
    net591_0_0 <= self.I56_out5[1]
    net591_1_1 <= self.I56_out5[0]
    net591 <= cat(net591_1_1, net591_0_0)
  end
end

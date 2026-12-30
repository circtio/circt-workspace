# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_jbusl.v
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

# design/sys/iop/pads/pad_jbusl/rtl/pad_jbusl.v:22 (fixed configuration)
class PadJbusl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_jbusl"
  end

  input :phase_10ps
  output :physical_clock_disagree
  input :jbi_io_j_ad_en_chunk56
  input :jbi_io_config_dtl_chunk0
  input :dtl_l_vref_in
  output :dtl_l_vref_out
  output :dtl_l_vref_oe
  output :dtl_l_vref_invalid
  output :bscan_hiz_l_out
  output :bscan_mode_ctl_out
  output :bscan_update_dr_out
  input :bscan_hiz_l_in
  output :serial_out, width: 71
  input :pad_jbusl_se
  input :jbus_arst_l
  input :jbus_adbginit_l
  input :jbi_io_config_dtl, width: 2
  input :jbus_gclk
  input :jbus_grst_l
  input :clk_jbusl_cken
  input :jbus_gdbginit_l
  input :bscan_update_dr_in
  input :pad_jbusl_si
  input :serial_in, width: 71
  output :bscan_shift_dr_out
  output :bscan_clock_dr_out
  input :bscan_mode_ctl_in
  input :bscan_clock_dr_in
  input :bypass_enable
  input :ps_select
  output :bypass_enable_out
  output :ps_select_out
  input :j_ad_in, width: 71
  output :j_ad_out, width: 71
  output :j_ad_oe, width: 71
  output :j_ad_invalid, width: 71
  input :jbi_io_j_ad, width: 71
  output :pad_jbusl_bso
  output :io_jbi_j_ad, width: 71
  input :jbusr_jbusl_cbd, width: 8
  input :bscan_shift_dr_in
  input :jbi_io_j_ad_en, width: 2
  input :pad_jbusl_bsi
  input :por_l
  input :rst_io_l
  input :rst_val_up
  output :pad_jbusl_so
  input :rst_val_dn
  input :vddo
  input :jbusr_jbusl_cbu, width: 8
  input :sel_bypass

  wire :j_ad, width: 71
  wire :dtl_l_vref
  wire :vdd
  wire :vss
  wire :net497, width: 2
  wire :net493, width: 2
  wire :net453, width: 2
  wire :net416, width: 2
  wire :net422, width: 2
  wire :clock_dr_end, width: 2
  wire :net467, width: 8
  wire :cbd3, width: 8
  wire :net465, width: 8
  wire :net427, width: 8
  wire :rstl2, width: 2
  wire :net428, width: 8
  wire :net466, width: 8
  wire :net464, width: 8
  wire :net429, width: 8
  wire :net667, width: 2
  wire :net463, width: 2
  wire :shift_dr_end, width: 2
  wire :net426, width: 8
  wire :mid2, width: 8
  wire :net379, width: 2
  wire :hiz_l_end, width: 2
  wire :mid0, width: 8
  wire :mid5, width: 2
  wire :mid1, width: 8
  wire :net375, width: 2
  wire :scan, width: 5
  wire :mid9, width: 2
  wire :net273, width: 2
  wire :mid3, width: 8
  wire :cbu3, width: 8
  wire :mid15, width: 2
  wire :net682, width: 8
  wire :net287, width: 2
  wire :net389, width: 8
  wire :net500, width: 2
  wire :mid19, width: 2
  wire :net388, width: 8
  wire :net385, width: 2
  wire :net505, width: 8
  wire :net487, width: 2
  wire :net283, width: 2
  wire :net391, width: 8
  wire :mode_ctl_end, width: 2
  wire :net503, width: 8
  wire :net684, width: 8
  wire :net685, width: 8
  wire :mid11, width: 2
  wire :net390, width: 8
  wire :net683, width: 8
  wire :net450, width: 2
  wire :net412, width: 2
  wire :net458, width: 2
  wire :rstl4, width: 2
  wire :net454, width: 2
  wire :net460, width: 2
  wire :bypass_en, width: 2
  wire :rstl0, width: 2
  wire :bscan, width: 5
  wire :net664, width: 2
  wire :net670, width: 2
  wire :mid7, width: 2
  wire :net376, width: 2
  wire :bypass_en_end, width: 2
  wire :net382, width: 2
  wire :net576, width: 2
  wire :net678, width: 2
  wire :net501, width: 2
  wire :mid16, width: 2
  wire :net674, width: 2
  wire :net386, width: 2
  wire :net488, width: 2
  wire :mid12, width: 2
  wire :net490, width: 2
  wire :net498, width: 2
  wire :rstl3, width: 2
  wire :net417, width: 2
  wire :net413, width: 2
  wire :net494, width: 2
  wire :net0234, width: 2
  wire :update_dr_end, width: 2
  wire :net423, width: 2
  wire :mid6, width: 2
  wire :net451, width: 2
  wire :net459, width: 2
  wire :net455, width: 2
  wire :net461, width: 2
  wire :net269, width: 2
  wire :rstl1, width: 2
  wire :net669, width: 2
  wire :net271, width: 2
  wire :net671, width: 2
  wire :mid4, width: 2
  wire :net275, width: 2
  wire :net377, width: 2
  wire :net281, width: 2
  wire :net373, width: 2
  wire :net675, width: 2
  wire :mid13, width: 2
  wire :mid17, width: 2
  wire :net285, width: 2
  wire :net387, width: 2
  wire :net489, width: 2
  wire :net383, width: 2
  wire :net491, width: 2
  wire :net499, width: 2
  wire :net418, width: 2
  wire :net414, width: 2
  wire :net420, width: 2
  wire :net424, width: 2
  wire :ps_sel, width: 2
  wire :ps_sel_end, width: 2
  wire :net0494, width: 2
  wire :se_buf_end, width: 2
  wire :net452, width: 2
  wire :net0503, width: 2
  wire :net456, width: 2
  wire :net462, width: 2
  wire :net378, width: 2
  wire :net374, width: 2
  wire :net380, width: 2
  wire :mid18, width: 2
  wire :net384, width: 2
  wire :net492, width: 2
  wire :net411, width: 2
  wire :net415, width: 2
  wire :net496, width: 2
  wire :net421, width: 2
  wire :net425, width: 2
  wire :net449, width: 2
  wire :clk
  wire :pad_jbusl_headel_si
  wire :pad_jbusl_headel_so
  wire :dbginit_l
  wire :reset_l
  wire :net241
  wire :net0236
  wire :net0237
  wire :net0239
  wire :net0242
  wire :net656
  wire :net0682
  wire :I57_out18, width: 2
  wire :I57_in7, width: 2
  wire :I57_in0, width: 8
  wire :I57_out16, width: 2
  wire :I57_in2, width: 8
  wire :I57_in6, width: 2
  wire :I57_out19, width: 2
  wire :I57_in8, width: 2
  wire :I57_in9, width: 2
  wire :I57_out15, width: 2
  wire :I57_out17, width: 2
  wire :I57_in4, width: 2
  wire :I57_in5, width: 2
  wire :I57_out13, width: 2
  wire :I57_in11, width: 2
  wire :I57_in12, width: 2
  wire :I57_in13, width: 2
  wire :I57_in19, width: 2
  wire :I57_in18, width: 2
  wire :I57_in17, width: 2
  wire :I57_in16, width: 2
  wire :I57_in15, width: 2
  wire :I57_out6, width: 2
  wire :I57_out7, width: 2
  wire :I57_out8, width: 2
  wire :I57_out9, width: 2
  wire :I57_out10, width: 2
  wire :I57_out11, width: 2
  wire :I57_out12, width: 2
  wire :I57_out0, width: 8
  wire :I57_out1, width: 8
  wire :I57_out2, width: 8
  wire :I57_out3, width: 8
  wire :I57_out4, width: 2
  wire :I57_out5, width: 2
  wire :I58_out18, width: 2
  wire :I58_in7, width: 2
  wire :I58_in0, width: 8
  wire :I58_out16, width: 2
  wire :I58_in3, width: 8
  wire :I58_in2, width: 8
  wire :I58_in6, width: 2
  wire :I58_out19, width: 2
  wire :I58_in8, width: 2
  wire :I58_in9, width: 2
  wire :I58_out15, width: 2
  wire :I58_out17, width: 2
  wire :I58_in1, width: 8
  wire :I58_in4, width: 2
  wire :I58_in5, width: 2
  wire :I58_out13, width: 2
  wire :I58_in10, width: 2
  wire :I58_in11, width: 2
  wire :I58_in12, width: 2
  wire :I58_in13, width: 2
  wire :I58_in19, width: 2
  wire :I58_in18, width: 2
  wire :I58_in17, width: 2
  wire :I58_in16, width: 2
  wire :I58_in15, width: 2
  wire :I58_out6, width: 2
  wire :I58_out7, width: 2
  wire :I58_out8, width: 2
  wire :I58_out9, width: 2
  wire :I58_out10, width: 2
  wire :I58_out11, width: 2
  wire :I58_out12, width: 2
  wire :I58_out0, width: 8
  wire :I58_out1, width: 8
  wire :I58_out2, width: 8
  wire :I58_out3, width: 8
  wire :I58_out4, width: 2
  wire :I58_out5, width: 2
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
  wire :I61_rst_val_dn_buf, width: 2
  wire :I61_down_25_buf, width: 2
  wire :I61_data, width: 12
  wire :I61_rst_val_up_buf, width: 2
  wire :I61_sel_bypass_buf, width: 2
  wire :I61_cbu0, width: 8
  wire :I61_cbd0, width: 8
  wire :I61_rst_io_l_buf, width: 2
  wire :I63_ps_select_buf, width: 2
  wire :I63_bypass_en_buf, width: 2
  wire :I63_serial_out, width: 12
  wire :I63_serial_in, width: 12
  wire :I63_bso
  wire :I63_to_core, width: 12
  wire :I63_so
  wire :I63_pad_in, width: 12
  wire :I63_pad_out, width: 12
  wire :I63_pad_oe, width: 12
  wire :I63_pad_invalid, width: 12
  wire :I63_por_l_buf, width: 2
  wire :I63_oe_buf, width: 2
  wire :I63_update_dr_buf, width: 2
  wire :I63_cbu1, width: 8
  wire :I63_cbd1, width: 8
  wire :I63_up_open_buf, width: 2
  wire :I63_bsr_si
  wire :I63_mode_ctl_buf, width: 2
  wire :I63_se_buf, width: 2
  wire :I63_shift_dr_buf, width: 2
  wire :I63_hiz_l_buf, width: 2
  wire :I63_si
  wire :I63_rst_val_dn_buf, width: 2
  wire :I63_down_25_buf, width: 2
  wire :I63_data, width: 12
  wire :I63_clock_dr_buf, width: 2
  wire :I63_rst_val_up_buf, width: 2
  wire :I63_sel_bypass_buf, width: 2
  wire :I63_cbu0, width: 8
  wire :I63_cbd0, width: 8
  wire :I63_rst_io_l_buf, width: 2
  wire :I113_0__z
  wire :I113_0__a
  wire :I138_a
  wire :I69_out18, width: 2
  wire :I69_in7, width: 2
  wire :I69_out16, width: 2
  wire :I69_in6, width: 2
  wire :I69_out19, width: 2
  wire :I69_in8, width: 2
  wire :I69_in9, width: 2
  wire :I69_out15, width: 2
  wire :I69_out17, width: 2
  wire :I69_in4, width: 2
  wire :I69_in5, width: 2
  wire :I69_out13, width: 2
  wire :I69_in10, width: 2
  wire :I69_in11, width: 2
  wire :I69_in12, width: 2
  wire :I69_in13, width: 2
  wire :I69_in19, width: 2
  wire :I69_in18, width: 2
  wire :I69_in17, width: 2
  wire :I69_in16, width: 2
  wire :I69_in15, width: 2
  wire :I69_out6, width: 2
  wire :I69_out7, width: 2
  wire :I69_out8, width: 2
  wire :I69_out9, width: 2
  wire :I69_out10, width: 2
  wire :I69_out11, width: 2
  wire :I69_out12, width: 2
  wire :I69_out0, width: 8
  wire :I69_out1, width: 8
  wire :I69_out2, width: 8
  wire :I69_out3, width: 8
  wire :I69_out4, width: 2
  wire :I69_out5, width: 2
  wire :I100_1__z
  wire :I70_out18, width: 2
  wire :I70_out16, width: 2
  wire :I70_out19, width: 2
  wire :I70_in8, width: 2
  wire :I70_out15, width: 2
  wire :I70_out17, width: 2
  wire :I70_out13, width: 2
  wire :I70_out6, width: 2
  wire :I70_out7, width: 2
  wire :I70_out8, width: 2
  wire :I70_out9, width: 2
  wire :I70_out10, width: 2
  wire :I70_out11, width: 2
  wire :I70_out12, width: 2
  wire :I70_out0, width: 8
  wire :I70_out1, width: 8
  wire :I70_out2, width: 8
  wire :I70_out3, width: 8
  wire :I70_out4, width: 2
  wire :I70_out5, width: 2
  wire :I104_1__z
  wire :I104_1__a
  wire :I108_1__z
  wire :I108_1__a
  wire :I110_1__z
  wire :I110_1__a
  wire :I114_1__z
  wire :I114_1__a
  wire :I100_0__z
  wire :I104_0__z
  wire :I104_0__a
  wire :I108_0__z
  wire :I108_0__a
  wire :I148_1__z
  wire :I110_0__z
  wire :I110_0__a
  wire :I114_0__z
  wire :I114_0__a
  wire :I88_a
  wire :I105_1__z
  wire :I105_1__a
  wire :I109_1__z
  wire :I109_1__a
  wire :I91_a
  wire :I148_0__z
  wire :I111_1__z
  wire :I111_1__a
  wire :I93_a
  wire :I95_a
  wire :I97_a
  wire :I105_0__z
  wire :I105_0__a
  wire :I109_0__z
  wire :I109_0__a
  wire :I149_1__z
  wire :I111_0__z
  wire :I111_0__a
  wire :I151_1__z
  wire :I106_1__z
  wire :I106_1__a
  wire :I149_0__z
  wire :I112_1__z
  wire :I112_1__a
  wire :I151_0__z
  wire :I38_serial_in, width: 11
  wire :I38_serial_out, width: 11
  wire :I38_serial_out11
  wire :I38_ps_select_buf, width: 2
  wire :I38_bypass_en_buf, width: 2
  wire :I38_oe_buf, width: 2
  wire :I38_cbu0, width: 8
  wire :I38_cbd0, width: 8
  wire :I38_si
  wire :I38_bsr_si
  wire :I38_data, width: 11
  wire :I38_pad_in, width: 11
  wire :I38_pad_out, width: 11
  wire :I38_pad_oe, width: 11
  wire :I38_pad_invalid, width: 11
  wire :I38_to_core, width: 11
  wire :I38_bso
  wire :I38_so
  wire :I38_rst_val_dn_buf, width: 2
  wire :I38_hiz_l_buf, width: 2
  wire :I38_down_25_buf, width: 2
  wire :I38_up_open_buf, width: 2
  wire :I38_se_buf, width: 2
  wire :I38_rst_val_up_buf, width: 2
  wire :I38_clock_dr_buf, width: 2
  wire :I38_sel_bypass_buf, width: 2
  wire :I38_mode_ctl_buf, width: 2
  wire :I38_rst_io_l_buf, width: 2
  wire :I38_shift_dr_buf, width: 2
  wire :I38_por_l_buf, width: 2
  wire :I38_update_dr_buf, width: 2
  wire :I39_ps_select_buf, width: 2
  wire :I39_bypass_en_buf, width: 2
  wire :I39_serial_out, width: 12
  wire :I39_serial_in, width: 12
  wire :I39_to_core, width: 12
  wire :I39_pad_in, width: 12
  wire :I39_pad_out, width: 12
  wire :I39_pad_oe, width: 12
  wire :I39_pad_invalid, width: 12
  wire :I39_por_l_buf, width: 2
  wire :I39_oe_buf, width: 2
  wire :I39_update_dr_buf, width: 2
  wire :I39_cbu1, width: 8
  wire :I39_cbd1, width: 8
  wire :I39_up_open_buf, width: 2
  wire :I39_bsr_si
  wire :I39_mode_ctl_buf, width: 2
  wire :I39_se_buf, width: 2
  wire :I39_shift_dr_buf, width: 2
  wire :I39_hiz_l_buf, width: 2
  wire :I39_si
  wire :I39_rst_val_dn_buf, width: 2
  wire :I39_down_25_buf, width: 2
  wire :I39_data, width: 12
  wire :I39_clock_dr_buf, width: 2
  wire :I39_rst_val_up_buf, width: 2
  wire :I39_sel_bypass_buf, width: 2
  wire :I39_cbu0, width: 8
  wire :I39_cbd0, width: 8
  wire :I39_rst_io_l_buf, width: 2
  wire :I106_0__z
  wire :I106_0__a
  wire :I115_a
  wire :I112_0__z
  wire :I112_0__a
  wire :I117_a
  wire :I51_out18, width: 2
  wire :I51_in7, width: 2
  wire :I51_in0, width: 8
  wire :I51_out16, width: 2
  wire :I51_in3, width: 8
  wire :I51_in2, width: 8
  wire :I51_in6, width: 2
  wire :I51_out19, width: 2
  wire :I51_in8, width: 2
  wire :I51_in9, width: 2
  wire :I51_out15, width: 2
  wire :I51_out17, width: 2
  wire :I51_in1, width: 8
  wire :I51_in4, width: 2
  wire :I51_in5, width: 2
  wire :I51_out13, width: 2
  wire :I51_in11, width: 2
  wire :I51_in12, width: 2
  wire :I51_in13, width: 2
  wire :I51_in19, width: 2
  wire :I51_in18, width: 2
  wire :I51_in17, width: 2
  wire :I51_in16, width: 2
  wire :I51_in15, width: 2
  wire :I51_out6, width: 2
  wire :I51_out7, width: 2
  wire :I51_out8, width: 2
  wire :I51_out9, width: 2
  wire :I51_out10, width: 2
  wire :I51_out11, width: 2
  wire :I51_out12, width: 2
  wire :I51_out0, width: 8
  wire :I51_out1, width: 8
  wire :I51_out2, width: 8
  wire :I51_out3, width: 8
  wire :I51_out4, width: 2
  wire :I51_out5, width: 2
  wire :I52_ps_select_buf, width: 2
  wire :I52_bypass_en_buf, width: 2
  wire :I52_serial_out, width: 12
  wire :I52_serial_in, width: 12
  wire :I52_bso
  wire :I52_to_core, width: 12
  wire :I52_so
  wire :I52_pad_in, width: 12
  wire :I52_pad_out, width: 12
  wire :I52_pad_oe, width: 12
  wire :I52_pad_invalid, width: 12
  wire :I52_por_l_buf, width: 2
  wire :I52_oe_buf, width: 2
  wire :I52_update_dr_buf, width: 2
  wire :I52_cbu1, width: 8
  wire :I52_cbd1, width: 8
  wire :I52_up_open_buf, width: 2
  wire :I52_bsr_si
  wire :I52_mode_ctl_buf, width: 2
  wire :I52_se_buf, width: 2
  wire :I52_shift_dr_buf, width: 2
  wire :I52_hiz_l_buf, width: 2
  wire :I52_si
  wire :I52_rst_val_dn_buf, width: 2
  wire :I52_down_25_buf, width: 2
  wire :I52_data, width: 12
  wire :I52_clock_dr_buf, width: 2
  wire :I52_rst_val_up_buf, width: 2
  wire :I52_sel_bypass_buf, width: 2
  wire :I52_cbu0, width: 8
  wire :I52_cbd0, width: 8
  wire :I52_rst_io_l_buf, width: 2
  wire :I53_out18, width: 2
  wire :I53_in7, width: 2
  wire :I53_in0, width: 8
  wire :I53_out16, width: 2
  wire :I53_in3, width: 8
  wire :I53_in2, width: 8
  wire :I53_in6, width: 2
  wire :I53_out19, width: 2
  wire :I53_in8, width: 2
  wire :I53_in9, width: 2
  wire :I53_out15, width: 2
  wire :I53_out17, width: 2
  wire :I53_in1, width: 8
  wire :I53_in4, width: 2
  wire :I53_in5, width: 2
  wire :I53_out13, width: 2
  wire :I53_in11, width: 2
  wire :I53_in12, width: 2
  wire :I53_in13, width: 2
  wire :I53_in19, width: 2
  wire :I53_in18, width: 2
  wire :I53_in17, width: 2
  wire :I53_in16, width: 2
  wire :I53_in15, width: 2
  wire :I53_out6, width: 2
  wire :I53_out7, width: 2
  wire :I53_out8, width: 2
  wire :I53_out9, width: 2
  wire :I53_out10, width: 2
  wire :I53_out11, width: 2
  wire :I53_out12, width: 2
  wire :I53_out0, width: 8
  wire :I53_out1, width: 8
  wire :I53_out2, width: 8
  wire :I53_out3, width: 8
  wire :I53_out4, width: 2
  wire :I53_out5, width: 2
  wire :I113_1__z
  wire :I113_1__a
  wire :I55_serial_out, width: 12
  wire :I55_serial_in, width: 12
  wire :I55_bso
  wire :I55_to_core, width: 12
  wire :I55_so
  wire :I55_pad_in, width: 12
  wire :I55_pad_out, width: 12
  wire :I55_pad_oe, width: 12
  wire :I55_pad_invalid, width: 12
  wire :I55_oe_buf, width: 2
  wire :I55_bsr_si
  wire :I55_si
  wire :I55_data, width: 12
  wire :net412_0_0
  wire :net412_1_1
  wire :net414_0_0
  wire :net414_1_1
  wire :net411_0_0
  wire :net411_1_1
  wire :net415_0_0
  wire :net415_1_1
  wire :net413_0_0
  wire :net413_1_1
  wire :net416_0_0
  wire :net416_1_1
  wire :net423_0_0
  wire :net423_1_1
  wire :net422_0_0
  wire :net422_1_1
  wire :net421_0_0
  wire :net421_1_1
  wire :net420_0_0
  wire :net420_1_1
  wire :net418_0_0
  wire :net418_1_1
  wire :net417_0_0
  wire :net417_1_1
  wire :net429_0_0
  wire :net429_1_1
  wire :net429_2_2
  wire :net429_3_3
  wire :net429_4_4
  wire :net429_5_5
  wire :net429_6_6
  wire :net429_7_7
  wire :net428_0_0
  wire :net428_1_1
  wire :net428_2_2
  wire :net428_3_3
  wire :net428_4_4
  wire :net428_5_5
  wire :net428_6_6
  wire :net428_7_7
  wire :net427_0_0
  wire :net427_1_1
  wire :net427_2_2
  wire :net427_3_3
  wire :net427_4_4
  wire :net427_5_5
  wire :net427_6_6
  wire :net427_7_7
  wire :net426_0_0
  wire :net426_1_1
  wire :net426_2_2
  wire :net426_3_3
  wire :net426_4_4
  wire :net426_5_5
  wire :net426_6_6
  wire :net426_7_7
  wire :net425_0_0
  wire :net425_1_1
  wire :net424_0_0
  wire :net424_1_1
  wire :net664_0_0
  wire :net664_1_1
  wire :net667_0_0
  wire :net667_1_1
  wire :net669_0_0
  wire :net669_1_1
  wire :net675_0_0
  wire :net675_1_1
  wire :net674_0_0
  wire :net674_1_1
  wire :net671_0_0
  wire :net671_1_1
  wire :net670_0_0
  wire :net670_1_1
  wire :net685_0_0
  wire :net685_1_1
  wire :net685_2_2
  wire :net685_3_3
  wire :net685_4_4
  wire :net685_5_5
  wire :net685_6_6
  wire :net685_7_7
  wire :net684_0_0
  wire :net684_1_1
  wire :net684_2_2
  wire :net684_3_3
  wire :net684_4_4
  wire :net684_5_5
  wire :net684_6_6
  wire :net684_7_7
  wire :net683_0_0
  wire :net683_1_1
  wire :net683_2_2
  wire :net683_3_3
  wire :net683_4_4
  wire :net683_5_5
  wire :net683_6_6
  wire :net683_7_7
  wire :net682_0_0
  wire :net682_1_1
  wire :net682_2_2
  wire :net682_3_3
  wire :net682_4_4
  wire :net682_5_5
  wire :net682_6_6
  wire :net682_7_7
  wire :net678_0_0
  wire :net678_1_1
  wire :net374_0_0
  wire :net374_1_1
  wire :net376_0_0
  wire :net376_1_1
  wire :net373_0_0
  wire :net373_1_1
  wire :net377_0_0
  wire :net377_1_1
  wire :net375_0_0
  wire :net375_1_1
  wire :net378_0_0
  wire :net378_1_1
  wire :net385_0_0
  wire :net385_1_1
  wire :net384_0_0
  wire :net384_1_1
  wire :net383_0_0
  wire :net383_1_1
  wire :net382_0_0
  wire :net382_1_1
  wire :net271_0_0
  wire :net271_1_1
  wire :net380_0_0
  wire :net380_1_1
  wire :net379_0_0
  wire :net379_1_1
  wire :net391_0_0
  wire :net391_1_1
  wire :net391_2_2
  wire :net391_3_3
  wire :net391_4_4
  wire :net391_5_5
  wire :net391_6_6
  wire :net391_7_7
  wire :net390_0_0
  wire :net390_1_1
  wire :net390_2_2
  wire :net390_3_3
  wire :net390_4_4
  wire :net390_5_5
  wire :net390_6_6
  wire :net390_7_7
  wire :net389_0_0
  wire :net389_1_1
  wire :net389_2_2
  wire :net389_3_3
  wire :net389_4_4
  wire :net389_5_5
  wire :net389_6_6
  wire :net389_7_7
  wire :net388_0_0
  wire :net388_1_1
  wire :net388_2_2
  wire :net388_3_3
  wire :net388_4_4
  wire :net388_5_5
  wire :net388_6_6
  wire :net388_7_7
  wire :net387_0_0
  wire :net387_1_1
  wire :net386_0_0
  wire :net386_1_1
  wire :net488_0_0
  wire :net488_1_1
  wire :net490_0_0
  wire :net490_1_1
  wire :net487_0_0
  wire :net487_1_1
  wire :net491_0_0
  wire :net491_1_1
  wire :net489_0_0
  wire :net489_1_1
  wire :net492_0_0
  wire :net492_1_1
  wire :net499_0_0
  wire :net499_1_1
  wire :net498_0_0
  wire :net498_1_1
  wire :net497_0_0
  wire :net497_1_1
  wire :net496_0_0
  wire :net496_1_1
  wire :net494_0_0
  wire :net494_1_1
  wire :net493_0_0
  wire :net493_1_1
  wire :net505_0_0
  wire :net505_1_1
  wire :net505_2_2
  wire :net505_3_3
  wire :net505_4_4
  wire :net505_5_5
  wire :net505_6_6
  wire :net505_7_7
  wire :net503_0_0
  wire :net503_1_1
  wire :net503_2_2
  wire :net503_3_3
  wire :net503_4_4
  wire :net503_5_5
  wire :net503_6_6
  wire :net503_7_7
  wire :net501_0_0
  wire :net501_1_1
  wire :net500_0_0
  wire :net500_1_1
  wire :net450_0_0
  wire :net450_1_1
  wire :net452_0_0
  wire :net452_1_1
  wire :net449_0_0
  wire :net449_1_1
  wire :net453_0_0
  wire :net453_1_1
  wire :net451_0_0
  wire :net451_1_1
  wire :net454_0_0
  wire :net454_1_1
  wire :net461_0_0
  wire :net461_1_1
  wire :net460_0_0
  wire :net460_1_1
  wire :net459_0_0
  wire :net459_1_1
  wire :net458_0_0
  wire :net458_1_1
  wire :net456_0_0
  wire :net456_1_1
  wire :net455_0_0
  wire :net455_1_1
  wire :net467_0_0
  wire :net467_1_1
  wire :net467_2_2
  wire :net467_3_3
  wire :net467_4_4
  wire :net467_5_5
  wire :net467_6_6
  wire :net467_7_7
  wire :net466_0_0
  wire :net466_1_1
  wire :net466_2_2
  wire :net466_3_3
  wire :net466_4_4
  wire :net466_5_5
  wire :net466_6_6
  wire :net466_7_7
  wire :net465_0_0
  wire :net465_1_1
  wire :net465_2_2
  wire :net465_3_3
  wire :net465_4_4
  wire :net465_5_5
  wire :net465_6_6
  wire :net465_7_7
  wire :net464_0_0
  wire :net464_1_1
  wire :net464_2_2
  wire :net464_3_3
  wire :net464_4_4
  wire :net464_5_5
  wire :net464_6_6
  wire :net464_7_7
  wire :net463_0_0
  wire :net463_1_1
  wire :net462_0_0
  wire :net462_1_1
  wire :net576_0_0
  wire :net576_1_1

  instance :I57, BwIoDtlRpt
  port [:I57, :out18] => :I57_out18
  port :I57_in7 => [:I57, :in7]
  port :I57_in0 => [:I57, :in0]
  port [:I57, :out16] => :I57_out16
  port :cbu3 => [:I57, :in3]
  port :I57_in2 => [:I57, :in2]
  port :I57_in6 => [:I57, :in6]
  port [:I57, :out19] => :I57_out19
  port :I57_in8 => [:I57, :in8]
  port :I57_in9 => [:I57, :in9]
  port [:I57, :out15] => :I57_out15
  port [:I57, :out17] => :I57_out17
  port :cbd3 => [:I57, :in1]
  port :I57_in4 => [:I57, :in4]
  port :I57_in5 => [:I57, :in5]
  port [:I57, :out13] => :I57_out13
  port :rstl0 => [:I57, :in10]
  port :I57_in11 => [:I57, :in11]
  port :I57_in12 => [:I57, :in12]
  port :I57_in13 => [:I57, :in13]
  port :I57_in19 => [:I57, :in19]
  port :I57_in18 => [:I57, :in18]
  port :I57_in17 => [:I57, :in17]
  port :I57_in16 => [:I57, :in16]
  port :I57_in15 => [:I57, :in15]
  port [:I57, :out6] => :I57_out6
  port [:I57, :out7] => :I57_out7
  port [:I57, :out8] => :I57_out8
  port [:I57, :out9] => :I57_out9
  port [:I57, :out10] => :I57_out10
  port [:I57, :out11] => :I57_out11
  port [:I57, :out12] => :I57_out12
  port [:I57, :out0] => :I57_out0
  port [:I57, :out1] => :I57_out1
  port [:I57, :out2] => :I57_out2
  port [:I57, :out3] => :I57_out3
  port [:I57, :out4] => :I57_out4
  port [:I57, :out5] => :I57_out5

  instance :I58, BwIoDtlRpt
  port [:I58, :out18] => :I58_out18
  port :I58_in7 => [:I58, :in7]
  port :I58_in0 => [:I58, :in0]
  port [:I58, :out16] => :I58_out16
  port :I58_in3 => [:I58, :in3]
  port :I58_in2 => [:I58, :in2]
  port :I58_in6 => [:I58, :in6]
  port [:I58, :out19] => :I58_out19
  port :I58_in8 => [:I58, :in8]
  port :I58_in9 => [:I58, :in9]
  port [:I58, :out15] => :I58_out15
  port [:I58, :out17] => :I58_out17
  port :I58_in1 => [:I58, :in1]
  port :I58_in4 => [:I58, :in4]
  port :I58_in5 => [:I58, :in5]
  port [:I58, :out13] => :I58_out13
  port :I58_in10 => [:I58, :in10]
  port :I58_in11 => [:I58, :in11]
  port :I58_in12 => [:I58, :in12]
  port :I58_in13 => [:I58, :in13]
  port :I58_in19 => [:I58, :in19]
  port :I58_in18 => [:I58, :in18]
  port :I58_in17 => [:I58, :in17]
  port :I58_in16 => [:I58, :in16]
  port :I58_in15 => [:I58, :in15]
  port [:I58, :out6] => :I58_out6
  port [:I58, :out7] => :I58_out7
  port [:I58, :out8] => :I58_out8
  port [:I58, :out9] => :I58_out9
  port [:I58, :out10] => :I58_out10
  port [:I58, :out11] => :I58_out11
  port [:I58, :out12] => :I58_out12
  port [:I58, :out0] => :I58_out0
  port [:I58, :out1] => :I58_out1
  port [:I58, :out2] => :I58_out2
  port [:I58, :out3] => :I58_out3
  port [:I58, :out4] => :I58_out4
  port [:I58, :out5] => :I58_out5

  instance :I61, BwIoDtlPadx12
  port :ps_sel_end => [:I61, :ps_select_buf]
  port :bypass_en_end => [:I61, :bypass_en_buf]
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
  port :update_dr_end => [:I61, :update_dr_buf]
  port :I61_cbu1 => [:I61, :cbu1]
  port :I61_cbd1 => [:I61, :cbd1]
  port :I61_up_open_buf => [:I61, :up_open_buf]
  port :pad_jbusl_bsi => [:I61, :bsr_si]
  port :mode_ctl_end => [:I61, :mode_ctl_buf]
  port :se_buf_end => [:I61, :se_buf]
  port :shift_dr_end => [:I61, :shift_dr_buf]
  port :hiz_l_end => [:I61, :hiz_l_buf]
  port :pad_jbusl_headel_so => [:I61, :si]
  port :I61_rst_val_dn_buf => [:I61, :rst_val_dn_buf]
  port :I61_down_25_buf => [:I61, :down_25_buf]
  port :clk => [:I61, :clk]
  port :I61_data => [:I61, :data]
  port :clock_dr_end => [:I61, :clock_dr_buf]
  port :I61_rst_val_up_buf => [:I61, :rst_val_up_buf]
  port :I61_sel_bypass_buf => [:I61, :sel_bypass_buf]
  port :vddo => [:I61, :vddo]
  port :I61_cbu0 => [:I61, :cbu0]
  port :I61_cbd0 => [:I61, :cbd0]
  port :dtl_l_vref => [:I61, :sun_ref]
  port :I61_rst_io_l_buf => [:I61, :rst_io_l_buf]

  instance :I63, BwIoDtlPadx12
  port :I63_ps_select_buf => [:I63, :ps_select_buf]
  port :I63_bypass_en_buf => [:I63, :bypass_en_buf]
  port [:I63, :serial_out] => :I63_serial_out
  port :I63_serial_in => [:I63, :serial_in]
  port [:I63, :bso] => :I63_bso
  port [:I63, :to_core] => :I63_to_core
  port [:I63, :so] => :I63_so
  port :I63_pad_in => [:I63, :pad_in]
  port [:I63, :pad_out] => :I63_pad_out
  port [:I63, :pad_oe] => :I63_pad_oe
  port [:I63, :pad_invalid] => :I63_pad_invalid
  port :I63_por_l_buf => [:I63, :por_l_buf]
  port :I63_oe_buf => [:I63, :oe_buf]
  port :rstl0 => [:I63, :reset_l_buf]
  port :I63_update_dr_buf => [:I63, :update_dr_buf]
  port :I63_cbu1 => [:I63, :cbu1]
  port :I63_cbd1 => [:I63, :cbd1]
  port :I63_up_open_buf => [:I63, :up_open_buf]
  port :I63_bsr_si => [:I63, :bsr_si]
  port :I63_mode_ctl_buf => [:I63, :mode_ctl_buf]
  port :I63_se_buf => [:I63, :se_buf]
  port :I63_shift_dr_buf => [:I63, :shift_dr_buf]
  port :I63_hiz_l_buf => [:I63, :hiz_l_buf]
  port :I63_si => [:I63, :si]
  port :I63_rst_val_dn_buf => [:I63, :rst_val_dn_buf]
  port :I63_down_25_buf => [:I63, :down_25_buf]
  port :clk => [:I63, :clk]
  port :I63_data => [:I63, :data]
  port :I63_clock_dr_buf => [:I63, :clock_dr_buf]
  port :I63_rst_val_up_buf => [:I63, :rst_val_up_buf]
  port :I63_sel_bypass_buf => [:I63, :sel_bypass_buf]
  port :vddo => [:I63, :vddo]
  port :I63_cbu0 => [:I63, :cbu0]
  port :I63_cbd0 => [:I63, :cbd0]
  port :dtl_l_vref => [:I63, :sun_ref]
  port :I63_rst_io_l_buf => [:I63, :rst_io_l_buf]

  instance :I113_0_, BwU1Buf15x
  port [:I113_0_, :z] => :I113_0__z
  port :I113_0__a => [:I113_0_, :a]

  instance :I138, BwU1Buf10x
  port [:I138, :z] => :net241
  port :I138_a => [:I138, :a]

  instance :I69, BwIoDtlRpt
  port [:I69, :out18] => :I69_out18
  port :I69_in7 => [:I69, :in7]
  port :jbusr_jbusl_cbd => [:I69, :in0]
  port [:I69, :out16] => :I69_out16
  port :jbusr_jbusl_cbu => [:I69, :in3]
  port :jbusr_jbusl_cbu => [:I69, :in2]
  port :I69_in6 => [:I69, :in6]
  port [:I69, :out19] => :I69_out19
  port :I69_in8 => [:I69, :in8]
  port :I69_in9 => [:I69, :in9]
  port [:I69, :out15] => :I69_out15
  port [:I69, :out17] => :I69_out17
  port :jbusr_jbusl_cbd => [:I69, :in1]
  port :I69_in4 => [:I69, :in4]
  port :I69_in5 => [:I69, :in5]
  port [:I69, :out13] => :I69_out13
  port :I69_in10 => [:I69, :in10]
  port :I69_in11 => [:I69, :in11]
  port :I69_in12 => [:I69, :in12]
  port :I69_in13 => [:I69, :in13]
  port :I69_in19 => [:I69, :in19]
  port :I69_in18 => [:I69, :in18]
  port :I69_in17 => [:I69, :in17]
  port :I69_in16 => [:I69, :in16]
  port :I69_in15 => [:I69, :in15]
  port [:I69, :out6] => :I69_out6
  port [:I69, :out7] => :I69_out7
  port [:I69, :out8] => :I69_out8
  port [:I69, :out9] => :I69_out9
  port [:I69, :out10] => :I69_out10
  port [:I69, :out11] => :I69_out11
  port [:I69, :out12] => :I69_out12
  port [:I69, :out0] => :I69_out0
  port [:I69, :out1] => :I69_out1
  port [:I69, :out2] => :I69_out2
  port [:I69, :out3] => :I69_out3
  port [:I69, :out4] => :I69_out4
  port [:I69, :out5] => :I69_out5

  instance :I100_1_, BwU1Buf15x
  port [:I100_1_, :z] => :I100_1__z
  port :ps_select => [:I100_1_, :a]

  instance :I140, BwIoDtlDrv
  port [:I140, :pad_out] => :dtl_l_vref_out
  port [:I140, :pad_oe] => :dtl_l_vref_oe
  port [:I140, :pad_invalid] => :dtl_l_vref_invalid
  port :vddo => [:I140, :vddo]
  port :cbu3 => [:I140, :cbu]
  port :cbd3 => [:I140, :cbd]
  port :vss => [:I140, :sel_data_n]
  port :vss => [:I140, :pad_up]
  port :vdd => [:I140, :pad_dn_l]
  port :vdd => [:I140, :pad_dn25_l]
  port :vss => [:I140, :por]
  port :vss => [:I140, :bsr_up]
  port :vdd => [:I140, :bsr_dn_l]
  port :vdd => [:I140, :bsr_dn25_l]

  instance :I70, BwIoDtlRpt
  port [:I70, :out18] => :I70_out18
  port :mid7 => [:I70, :in7]
  port :mid0 => [:I70, :in0]
  port [:I70, :out16] => :I70_out16
  port :mid3 => [:I70, :in3]
  port :mid2 => [:I70, :in2]
  port :mid6 => [:I70, :in6]
  port [:I70, :out19] => :I70_out19
  port :I70_in8 => [:I70, :in8]
  port :mid9 => [:I70, :in9]
  port [:I70, :out15] => :I70_out15
  port [:I70, :out17] => :I70_out17
  port :mid1 => [:I70, :in1]
  port :mid4 => [:I70, :in4]
  port :mid5 => [:I70, :in5]
  port [:I70, :out13] => :I70_out13
  port :rstl1 => [:I70, :in10]
  port :mid11 => [:I70, :in11]
  port :mid12 => [:I70, :in12]
  port :mid13 => [:I70, :in13]
  port :mid19 => [:I70, :in19]
  port :mid18 => [:I70, :in18]
  port :mid17 => [:I70, :in17]
  port :mid16 => [:I70, :in16]
  port :mid15 => [:I70, :in15]
  port [:I70, :out6] => :I70_out6
  port [:I70, :out7] => :I70_out7
  port [:I70, :out8] => :I70_out8
  port [:I70, :out9] => :I70_out9
  port [:I70, :out10] => :I70_out10
  port [:I70, :out11] => :I70_out11
  port [:I70, :out12] => :I70_out12
  port [:I70, :out0] => :I70_out0
  port [:I70, :out1] => :I70_out1
  port [:I70, :out2] => :I70_out2
  port [:I70, :out3] => :I70_out3
  port [:I70, :out4] => :I70_out4
  port [:I70, :out5] => :I70_out5

  instance :I104_1_, BwU1Buf15x
  port [:I104_1_, :z] => :I104_1__z
  port :I104_1__a => [:I104_1_, :a]

  instance :I108_1_, BwU1Buf15x
  port [:I108_1_, :z] => :I108_1__z
  port :I108_1__a => [:I108_1_, :a]

  instance :I110_1_, BwU1Buf15x
  port [:I110_1_, :z] => :I110_1__z
  port :I110_1__a => [:I110_1_, :a]

  instance :I144, BwU1Buf30x
  port [:I144, :z] => :pad_jbusl_bso
  port :net0239 => [:I144, :a]

  instance :I114_1_, BwU1Buf15x
  port [:I114_1_, :z] => :I114_1__z
  port :I114_1__a => [:I114_1_, :a]

  instance :I147, BwU1Buf15x
  port [:I147, :z] => :pad_jbusl_headel_si
  port :pad_jbusl_si => [:I147, :a]

  instance :I100_0_, BwU1Buf15x
  port [:I100_0_, :z] => :I100_0__z
  port :ps_select => [:I100_0_, :a]

  instance :I150, BwU1Buf20x
  port [:I150, :z] => :pad_jbusl_headel_so
  port :net0237 => [:I150, :a]

  instance :I104_0_, BwU1Buf15x
  port [:I104_0_, :z] => :I104_0__z
  port :I104_0__a => [:I104_0_, :a]

  instance :I80, BwClkClJbuslJbus
  port :phase_10ps => [:I80, :phase_10ps]
  port [:I80, :physical_clock_disagree] => :physical_clock_disagree
  port [:I80, :cluster_grst_l] => :reset_l
  port [:I80, :so] => :net0237
  port [:I80, :dbginit_l] => :dbginit_l
  port :pad_jbusl_headel_si => [:I80, :si]
  port :net241 => [:I80, :se]
  port :jbus_adbginit_l => [:I80, :adbginit_l]
  port :jbus_gdbginit_l => [:I80, :gdbginit_l]
  port :jbus_arst_l => [:I80, :arst_l]
  port :jbus_grst_l => [:I80, :grst_l]
  port :clk_jbusl_cken => [:I80, :cluster_cken]
  port :jbus_gclk => [:I80, :gclk]
  port [:I80, :rclk] => :clk

  instance :I108_0_, BwU1Buf15x
  port [:I108_0_, :z] => :I108_0__z
  port :I108_0__a => [:I108_0_, :a]

  instance :I148_1_, BwU1Buf10x
  port [:I148_1_, :z] => :I148_1__z
  port :jbi_io_j_ad_en_chunk56 => [:I148_1_, :a]

  instance :I152, BwU1Scanl2x
  port [:I152, :so] => :net0242
  port :net0682 => [:I152, :sd]
  port :net0236 => [:I152, :ck]

  instance :I153, BwU1Scanl2x
  port [:I153, :so] => :net0239
  port :net656 => [:I153, :sd]
  port :bscan_clock_dr_in => [:I153, :ck]

  instance :I110_0_, BwU1Buf15x
  port [:I110_0_, :z] => :I110_0__z
  port :I110_0__a => [:I110_0_, :a]

  instance :I154, BwU1Ckbuf1p5x
  port [:I154, :clk] => :net0236
  port :clk => [:I154, :rclk]

  instance :I114_0_, BwU1Buf15x
  port [:I114_0_, :z] => :I114_0__z
  port :I114_0__a => [:I114_0_, :a]

  instance :I155, BwU1Buf30x
  port [:I155, :z] => :pad_jbusl_so
  port :net0242 => [:I155, :a]

  instance :I88, BwU1Buf15x
  port [:I88, :z] => :bscan_hiz_l_out
  port :I88_a => [:I88, :a]

  instance :I105_1_, BwU1Buf15x
  port [:I105_1_, :z] => :I105_1__z
  port :I105_1__a => [:I105_1_, :a]

  instance :I109_1_, BwU1Buf15x
  port [:I109_1_, :z] => :I109_1__z
  port :I109_1__a => [:I109_1_, :a]

  instance :I91, BwU1Buf15x
  port [:I91, :z] => :bscan_mode_ctl_out
  port :I91_a => [:I91, :a]

  instance :I148_0_, BwU1Buf10x
  port [:I148_0_, :z] => :I148_0__z
  port :jbi_io_j_ad_en_chunk56 => [:I148_0_, :a]

  instance :I111_1_, BwU1Buf15x
  port [:I111_1_, :z] => :I111_1__z
  port :I111_1__a => [:I111_1_, :a]

  instance :I93, BwU1Buf15x
  port [:I93, :z] => :bscan_update_dr_out
  port :I93_a => [:I93, :a]

  instance :I95, BwU1Buf15x
  port [:I95, :z] => :bscan_clock_dr_out
  port :I95_a => [:I95, :a]

  instance :I97, BwU1Buf15x
  port [:I97, :z] => :bscan_shift_dr_out
  port :I97_a => [:I97, :a]

  instance :I105_0_, BwU1Buf15x
  port [:I105_0_, :z] => :I105_0__z
  port :I105_0__a => [:I105_0_, :a]

  instance :I109_0_, BwU1Buf15x
  port [:I109_0_, :z] => :I109_0__z
  port :I109_0__a => [:I109_0_, :a]

  instance :I149_1_, BwU1Buf10x
  port [:I149_1_, :z] => :I149_1__z
  port :jbi_io_config_dtl_chunk0 => [:I149_1_, :a]

  instance :I111_0_, BwU1Buf15x
  port [:I111_0_, :z] => :I111_0__z
  port :I111_0__a => [:I111_0_, :a]

  instance :I151_1_, BwU1Buf20x
  port [:I151_1_, :z] => :I151_1__z
  port :reset_l => [:I151_1_, :a]

  instance :I106_1_, BwU1Buf15x
  port [:I106_1_, :z] => :I106_1__z
  port :I106_1__a => [:I106_1_, :a]

  instance :I149_0_, BwU1Buf10x
  port [:I149_0_, :z] => :I149_0__z
  port :jbi_io_config_dtl_chunk0 => [:I149_0_, :a]

  instance :I112_1_, BwU1Buf15x
  port [:I112_1_, :z] => :I112_1__z
  port :I112_1__a => [:I112_1_, :a]

  instance :I151_0_, BwU1Buf20x
  port [:I151_0_, :z] => :I151_0__z
  port :reset_l => [:I151_0_, :a]

  instance :I156_2_, BwZckgatedcapH
  port :net0236 => [:I156_2_, :ld]

  instance :I38, BwIoDtlPadx11
  port :I38_serial_in => [:I38, :serial_in]
  port [:I38, :serial_out] => :I38_serial_out
  port :I38_serial_out11 => [:I38, :serial_out11]
  port :I38_ps_select_buf => [:I38, :ps_select_buf]
  port :I38_bypass_en_buf => [:I38, :bypass_en_buf]
  port :I38_oe_buf => [:I38, :oe_buf]
  port :clk => [:I38, :clk]
  port :vddo => [:I38, :vddo]
  port :I38_cbu0 => [:I38, :cbu0]
  port :I38_cbd0 => [:I38, :cbd0]
  port :I38_si => [:I38, :si]
  port :I38_bsr_si => [:I38, :bsr_si]
  port :I38_data => [:I38, :data]
  port :cbd3 => [:I38, :cbd1]
  port :cbu3 => [:I38, :cbu1]
  port :I38_pad_in => [:I38, :pad_in]
  port [:I38, :pad_out] => :I38_pad_out
  port [:I38, :pad_oe] => :I38_pad_oe
  port [:I38, :pad_invalid] => :I38_pad_invalid
  port [:I38, :to_core] => :I38_to_core
  port [:I38, :bso] => :I38_bso
  port [:I38, :so] => :I38_so
  port :I38_rst_val_dn_buf => [:I38, :rst_val_dn_buf]
  port :I38_hiz_l_buf => [:I38, :hiz_l_buf]
  port :I38_down_25_buf => [:I38, :down_25_buf]
  port :I38_up_open_buf => [:I38, :up_open_buf]
  port :I38_se_buf => [:I38, :se_buf]
  port :I38_rst_val_up_buf => [:I38, :rst_val_up_buf]
  port :I38_clock_dr_buf => [:I38, :clock_dr_buf]
  port :I38_sel_bypass_buf => [:I38, :sel_bypass_buf]
  port :I38_mode_ctl_buf => [:I38, :mode_ctl_buf]
  port :rstl1 => [:I38, :reset_l_buf]
  port :I38_rst_io_l_buf => [:I38, :rst_io_l_buf]
  port :I38_shift_dr_buf => [:I38, :shift_dr_buf]
  port :I38_por_l_buf => [:I38, :por_l_buf]
  port :I38_update_dr_buf => [:I38, :update_dr_buf]
  port :dtl_l_vref => [:I38, :sun_ref]

  instance :I39, BwIoDtlPadx12
  port :I39_ps_select_buf => [:I39, :ps_select_buf]
  port :I39_bypass_en_buf => [:I39, :bypass_en_buf]
  port [:I39, :serial_out] => :I39_serial_out
  port :I39_serial_in => [:I39, :serial_in]
  port [:I39, :bso] => :net656
  port [:I39, :to_core] => :I39_to_core
  port [:I39, :so] => :net0682
  port :I39_pad_in => [:I39, :pad_in]
  port [:I39, :pad_out] => :I39_pad_out
  port [:I39, :pad_oe] => :I39_pad_oe
  port [:I39, :pad_invalid] => :I39_pad_invalid
  port :I39_por_l_buf => [:I39, :por_l_buf]
  port :I39_oe_buf => [:I39, :oe_buf]
  port :rstl4 => [:I39, :reset_l_buf]
  port :I39_update_dr_buf => [:I39, :update_dr_buf]
  port :I39_cbu1 => [:I39, :cbu1]
  port :I39_cbd1 => [:I39, :cbd1]
  port :I39_up_open_buf => [:I39, :up_open_buf]
  port :I39_bsr_si => [:I39, :bsr_si]
  port :I39_mode_ctl_buf => [:I39, :mode_ctl_buf]
  port :I39_se_buf => [:I39, :se_buf]
  port :I39_shift_dr_buf => [:I39, :shift_dr_buf]
  port :I39_hiz_l_buf => [:I39, :hiz_l_buf]
  port :I39_si => [:I39, :si]
  port :I39_rst_val_dn_buf => [:I39, :rst_val_dn_buf]
  port :I39_down_25_buf => [:I39, :down_25_buf]
  port :clk => [:I39, :clk]
  port :I39_data => [:I39, :data]
  port :I39_clock_dr_buf => [:I39, :clock_dr_buf]
  port :I39_rst_val_up_buf => [:I39, :rst_val_up_buf]
  port :I39_sel_bypass_buf => [:I39, :sel_bypass_buf]
  port :vddo => [:I39, :vddo]
  port :I39_cbu0 => [:I39, :cbu0]
  port :I39_cbd0 => [:I39, :cbd0]
  port :dtl_l_vref => [:I39, :sun_ref]
  port :I39_rst_io_l_buf => [:I39, :rst_io_l_buf]

  instance :I106_0_, BwU1Buf15x
  port [:I106_0_, :z] => :I106_0__z
  port :I106_0__a => [:I106_0_, :a]

  instance :I115, BwU1Buf15x
  port [:I115, :z] => :bypass_enable_out
  port :I115_a => [:I115, :a]

  instance :I112_0_, BwU1Buf15x
  port [:I112_0_, :z] => :I112_0__z
  port :I112_0__a => [:I112_0_, :a]

  instance :I156_1_, BwZckgatedcapH
  port :net0236 => [:I156_1_, :ld]

  instance :I117, BwU1Buf15x
  port [:I117, :z] => :ps_select_out
  port :I117_a => [:I117, :a]

  instance :I51, BwIoDtlRpt
  port [:I51, :out18] => :I51_out18
  port :I51_in7 => [:I51, :in7]
  port :I51_in0 => [:I51, :in0]
  port [:I51, :out16] => :I51_out16
  port :I51_in3 => [:I51, :in3]
  port :I51_in2 => [:I51, :in2]
  port :I51_in6 => [:I51, :in6]
  port [:I51, :out19] => :I51_out19
  port :I51_in8 => [:I51, :in8]
  port :I51_in9 => [:I51, :in9]
  port [:I51, :out15] => :I51_out15
  port [:I51, :out17] => :I51_out17
  port :I51_in1 => [:I51, :in1]
  port :I51_in4 => [:I51, :in4]
  port :I51_in5 => [:I51, :in5]
  port [:I51, :out13] => :I51_out13
  port :rstl3 => [:I51, :in10]
  port :I51_in11 => [:I51, :in11]
  port :I51_in12 => [:I51, :in12]
  port :I51_in13 => [:I51, :in13]
  port :I51_in19 => [:I51, :in19]
  port :I51_in18 => [:I51, :in18]
  port :I51_in17 => [:I51, :in17]
  port :I51_in16 => [:I51, :in16]
  port :I51_in15 => [:I51, :in15]
  port [:I51, :out6] => :I51_out6
  port [:I51, :out7] => :I51_out7
  port [:I51, :out8] => :I51_out8
  port [:I51, :out9] => :I51_out9
  port [:I51, :out10] => :I51_out10
  port [:I51, :out11] => :I51_out11
  port [:I51, :out12] => :I51_out12
  port [:I51, :out0] => :I51_out0
  port [:I51, :out1] => :I51_out1
  port [:I51, :out2] => :I51_out2
  port [:I51, :out3] => :I51_out3
  port [:I51, :out4] => :I51_out4
  port [:I51, :out5] => :I51_out5

  instance :I52, BwIoDtlPadx12
  port :I52_ps_select_buf => [:I52, :ps_select_buf]
  port :I52_bypass_en_buf => [:I52, :bypass_en_buf]
  port [:I52, :serial_out] => :I52_serial_out
  port :I52_serial_in => [:I52, :serial_in]
  port [:I52, :bso] => :I52_bso
  port [:I52, :to_core] => :I52_to_core
  port [:I52, :so] => :I52_so
  port :I52_pad_in => [:I52, :pad_in]
  port [:I52, :pad_out] => :I52_pad_out
  port [:I52, :pad_oe] => :I52_pad_oe
  port [:I52, :pad_invalid] => :I52_pad_invalid
  port :I52_por_l_buf => [:I52, :por_l_buf]
  port :I52_oe_buf => [:I52, :oe_buf]
  port :rstl3 => [:I52, :reset_l_buf]
  port :I52_update_dr_buf => [:I52, :update_dr_buf]
  port :I52_cbu1 => [:I52, :cbu1]
  port :I52_cbd1 => [:I52, :cbd1]
  port :I52_up_open_buf => [:I52, :up_open_buf]
  port :I52_bsr_si => [:I52, :bsr_si]
  port :I52_mode_ctl_buf => [:I52, :mode_ctl_buf]
  port :I52_se_buf => [:I52, :se_buf]
  port :I52_shift_dr_buf => [:I52, :shift_dr_buf]
  port :I52_hiz_l_buf => [:I52, :hiz_l_buf]
  port :I52_si => [:I52, :si]
  port :I52_rst_val_dn_buf => [:I52, :rst_val_dn_buf]
  port :I52_down_25_buf => [:I52, :down_25_buf]
  port :clk => [:I52, :clk]
  port :I52_data => [:I52, :data]
  port :I52_clock_dr_buf => [:I52, :clock_dr_buf]
  port :I52_rst_val_up_buf => [:I52, :rst_val_up_buf]
  port :I52_sel_bypass_buf => [:I52, :sel_bypass_buf]
  port :vddo => [:I52, :vddo]
  port :I52_cbu0 => [:I52, :cbu0]
  port :I52_cbd0 => [:I52, :cbd0]
  port :dtl_l_vref => [:I52, :sun_ref]
  port :I52_rst_io_l_buf => [:I52, :rst_io_l_buf]

  instance :I53, BwIoDtlRpt
  port [:I53, :out18] => :I53_out18
  port :I53_in7 => [:I53, :in7]
  port :I53_in0 => [:I53, :in0]
  port [:I53, :out16] => :I53_out16
  port :I53_in3 => [:I53, :in3]
  port :I53_in2 => [:I53, :in2]
  port :I53_in6 => [:I53, :in6]
  port [:I53, :out19] => :I53_out19
  port :I53_in8 => [:I53, :in8]
  port :I53_in9 => [:I53, :in9]
  port [:I53, :out15] => :I53_out15
  port [:I53, :out17] => :I53_out17
  port :I53_in1 => [:I53, :in1]
  port :I53_in4 => [:I53, :in4]
  port :I53_in5 => [:I53, :in5]
  port [:I53, :out13] => :I53_out13
  port :rstl2 => [:I53, :in10]
  port :I53_in11 => [:I53, :in11]
  port :I53_in12 => [:I53, :in12]
  port :I53_in13 => [:I53, :in13]
  port :I53_in19 => [:I53, :in19]
  port :I53_in18 => [:I53, :in18]
  port :I53_in17 => [:I53, :in17]
  port :I53_in16 => [:I53, :in16]
  port :I53_in15 => [:I53, :in15]
  port [:I53, :out6] => :I53_out6
  port [:I53, :out7] => :I53_out7
  port [:I53, :out8] => :I53_out8
  port [:I53, :out9] => :I53_out9
  port [:I53, :out10] => :I53_out10
  port [:I53, :out11] => :I53_out11
  port [:I53, :out12] => :I53_out12
  port [:I53, :out0] => :I53_out0
  port [:I53, :out1] => :I53_out1
  port [:I53, :out2] => :I53_out2
  port [:I53, :out3] => :I53_out3
  port [:I53, :out4] => :I53_out4
  port [:I53, :out5] => :I53_out5

  instance :I113_1_, BwU1Buf15x
  port [:I113_1_, :z] => :I113_1__z
  port :I113_1__a => [:I113_1_, :a]

  instance :I55, BwIoDtlPadx12
  port :ps_sel => [:I55, :ps_select_buf]
  port :bypass_en => [:I55, :bypass_en_buf]
  port [:I55, :serial_out] => :I55_serial_out
  port :I55_serial_in => [:I55, :serial_in]
  port [:I55, :bso] => :I55_bso
  port [:I55, :to_core] => :I55_to_core
  port [:I55, :so] => :I55_so
  port :I55_pad_in => [:I55, :pad_in]
  port [:I55, :pad_out] => :I55_pad_out
  port [:I55, :pad_oe] => :I55_pad_oe
  port [:I55, :pad_invalid] => :I55_pad_invalid
  port :mid9 => [:I55, :por_l_buf]
  port :I55_oe_buf => [:I55, :oe_buf]
  port :rstl2 => [:I55, :reset_l_buf]
  port :mid19 => [:I55, :update_dr_buf]
  port :mid3 => [:I55, :cbu1]
  port :mid1 => [:I55, :cbd1]
  port :mid18 => [:I55, :up_open_buf]
  port :I55_bsr_si => [:I55, :bsr_si]
  port :mid7 => [:I55, :mode_ctl_buf]
  port :mid15 => [:I55, :se_buf]
  port :mid17 => [:I55, :shift_dr_buf]
  port :mid6 => [:I55, :hiz_l_buf]
  port :I55_si => [:I55, :si]
  port :mid12 => [:I55, :rst_val_dn_buf]
  port :mid5 => [:I55, :down_25_buf]
  port :clk => [:I55, :clk]
  port :I55_data => [:I55, :data]
  port :mid4 => [:I55, :clock_dr_buf]
  port :mid13 => [:I55, :rst_val_up_buf]
  port :mid16 => [:I55, :sel_bypass_buf]
  port :vddo => [:I55, :vddo]
  port :mid2 => [:I55, :cbu0]
  port :mid0 => [:I55, :cbd0]
  port :dtl_l_vref => [:I55, :sun_ref]
  port :mid11 => [:I55, :rst_io_l_buf]

  instance :I156_0_, BwZckgatedcapH
  port :net0236 => [:I156_0_, :ld]

  behavior do
    j_ad <= j_ad_in
    dtl_l_vref <= dtl_l_vref_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I57_in7 <= cat(net498_0_0, net498_1_1)
    self.I57_in0 <= cat(
      net505_0_0, net505_1_1, net505_2_2, net505_3_3, net505_4_4, net505_5_5, net505_6_6, net505_7_7
    )
    self.I57_in2 <= cat(
      net503_0_0, net503_1_1, net503_2_2, net503_3_3, net503_4_4, net503_5_5, net503_6_6, net503_7_7
    )
    self.I57_in6 <= cat(net499_0_0, net499_1_1)
    self.I57_in8 <= cat(self.I148_1__z, self.I148_0__z)
    self.I57_in9 <= cat(net496_0_0, net496_1_1)
    self.I57_in4 <= cat(net501_0_0, net501_1_1)
    self.I57_in5 <= cat(net500_0_0, net500_1_1)
    self.I57_in11 <= cat(net494_0_0, net494_1_1)
    self.I57_in12 <= cat(net493_0_0, net493_1_1)
    self.I57_in13 <= cat(net492_0_0, net492_1_1)
    self.I57_in19 <= cat(net487_0_0, net487_1_1)
    self.I57_in18 <= cat(self.I149_1__z, self.I149_0__z)
    self.I57_in17 <= cat(net489_0_0, net489_1_1)
    self.I57_in16 <= cat(net490_0_0, net490_1_1)
    self.I57_in15 <= cat(net491_0_0, net491_1_1)
    rstl1 <= self.I57_out10
    self.I58_in7 <= cat(net422_0_0, net422_1_1)
    self.I58_in0 <= cat(
      net429_0_0, net429_1_1, net429_2_2, net429_3_3, net429_4_4, net429_5_5, net429_6_6, net429_7_7
    )
    self.I58_in3 <= cat(
      net426_0_0, net426_1_1, net426_2_2, net426_3_3, net426_4_4, net426_5_5, net426_6_6, net426_7_7
    )
    self.I58_in2 <= cat(
      net427_0_0, net427_1_1, net427_2_2, net427_3_3, net427_4_4, net427_5_5, net427_6_6, net427_7_7
    )
    self.I58_in6 <= cat(net423_0_0, net423_1_1)
    update_dr_end <= self.I58_out19
    self.I58_in8 <= cat(net421_0_0, net421_1_1)
    self.I58_in9 <= cat(net420_0_0, net420_1_1)
    se_buf_end <= self.I58_out15
    shift_dr_end <= self.I58_out17
    self.I58_in1 <= cat(
      net428_0_0, net428_1_1, net428_2_2, net428_3_3, net428_4_4, net428_5_5, net428_6_6, net428_7_7
    )
    self.I58_in4 <= cat(net425_0_0, net425_1_1)
    self.I58_in5 <= cat(net424_0_0, net424_1_1)
    self.I58_in10 <= cat(self.I151_1__z, self.I151_0__z)
    self.I58_in11 <= cat(net418_0_0, net418_1_1)
    self.I58_in12 <= cat(net417_0_0, net417_1_1)
    self.I58_in13 <= cat(net416_0_0, net416_1_1)
    self.I58_in19 <= cat(net411_0_0, net411_1_1)
    self.I58_in18 <= cat(net412_0_0, net412_1_1)
    self.I58_in17 <= cat(net413_0_0, net413_1_1)
    self.I58_in16 <= cat(net414_0_0, net414_1_1)
    self.I58_in15 <= cat(net415_0_0, net415_1_1)
    hiz_l_end <= self.I58_out6
    mode_ctl_end <= self.I58_out7
    rstl0 <= self.I58_out10
    clock_dr_end <= self.I58_out4
    self.I61_serial_in <= serial_in[70..59]
    self.I61_pad_in <= j_ad[70..59]
    self.I61_por_l_buf <= cat(net674_0_0, net674_1_1)
    self.I61_oe_buf <= cat(net675_0_0, net675_1_1)
    self.I61_reset_l_buf <= cat(self.I151_1__z, self.I151_0__z)
    self.I61_cbu1 <= cat(
      net682_0_0, net682_1_1, net682_2_2, net682_3_3, net682_4_4, net682_5_5, net682_6_6, net682_7_7
    )
    self.I61_cbd1 <= cat(
      net684_0_0, net684_1_1, net684_2_2, net684_3_3, net684_4_4, net684_5_5, net684_6_6, net684_7_7
    )
    self.I61_up_open_buf <= cat(net664_0_0, net664_1_1)
    self.I61_rst_val_dn_buf <= cat(net670_0_0, net670_1_1)
    self.I61_down_25_buf <= cat(net678_0_0, net678_1_1)
    self.I61_data <= jbi_io_j_ad[70..59]
    self.I61_rst_val_up_buf <= cat(net669_0_0, net669_1_1)
    self.I61_sel_bypass_buf <= cat(net667_0_0, net667_1_1)
    self.I61_cbu0 <= cat(
      net683_0_0, net683_1_1, net683_2_2, net683_3_3, net683_4_4, net683_5_5, net683_6_6, net683_7_7
    )
    self.I61_cbd0 <= cat(
      net685_0_0, net685_1_1, net685_2_2, net685_3_3, net685_4_4, net685_5_5, net685_6_6, net685_7_7
    )
    self.I61_rst_io_l_buf <= cat(net671_0_0, net671_1_1)
    self.I63_ps_select_buf <= cat(self.I112_1__z, self.I112_0__z)
    self.I63_bypass_en_buf <= cat(self.I111_1__z, self.I111_0__z)
    self.I63_serial_in <= serial_in[58..47]
    self.I63_pad_in <= j_ad[58..47]
    self.I63_por_l_buf <= cat(net420_0_0, net420_1_1)
    self.I63_oe_buf <= cat(net421_0_0, net421_1_1)
    self.I63_update_dr_buf <= cat(net411_0_0, net411_1_1)
    self.I63_cbu1 <= cat(
      net426_0_0, net426_1_1, net426_2_2, net426_3_3, net426_4_4, net426_5_5, net426_6_6, net426_7_7
    )
    self.I63_cbd1 <= cat(
      net428_0_0, net428_1_1, net428_2_2, net428_3_3, net428_4_4, net428_5_5, net428_6_6, net428_7_7
    )
    self.I63_up_open_buf <= cat(net412_0_0, net412_1_1)
    self.I63_bsr_si <= self.I61_bso
    self.I63_mode_ctl_buf <= cat(net422_0_0, net422_1_1)
    self.I63_se_buf <= cat(net415_0_0, net415_1_1)
    self.I63_shift_dr_buf <= cat(net413_0_0, net413_1_1)
    self.I63_hiz_l_buf <= cat(net423_0_0, net423_1_1)
    self.I63_si <= self.I61_so
    self.I63_rst_val_dn_buf <= cat(net417_0_0, net417_1_1)
    self.I63_down_25_buf <= cat(net424_0_0, net424_1_1)
    self.I63_data <= jbi_io_j_ad[58..47]
    self.I63_clock_dr_buf <= cat(net425_0_0, net425_1_1)
    self.I63_rst_val_up_buf <= cat(net416_0_0, net416_1_1)
    self.I63_sel_bypass_buf <= cat(net414_0_0, net414_1_1)
    self.I63_cbu0 <= cat(
      net427_0_0, net427_1_1, net427_2_2, net427_3_3, net427_4_4, net427_5_5, net427_6_6, net427_7_7
    )
    self.I63_cbd0 <= cat(
      net429_0_0, net429_1_1, net429_2_2, net429_3_3, net429_4_4, net429_5_5, net429_6_6, net429_7_7
    )
    self.I63_rst_io_l_buf <= cat(net418_0_0, net418_1_1)
    self.I113_0__a <= self.I111_0__z
    self.I138_a <= se_buf_end[0]
    self.I69_in7 <= bscan_mode_ctl_in.replicate(2)
    self.I69_in6 <= bscan_hiz_l_in.replicate(2)
    self.I69_in8 <= cat(jbi_io_j_ad_en[0], jbi_io_j_ad_en[0])
    self.I69_in9 <= por_l.replicate(2)
    self.I69_in4 <= bscan_clock_dr_in.replicate(2)
    self.I69_in5 <= cat(jbi_io_config_dtl[1], jbi_io_config_dtl[1])
    self.I69_in10 <= bypass_enable.replicate(2)
    self.I69_in11 <= rst_io_l.replicate(2)
    self.I69_in12 <= rst_val_dn.replicate(2)
    self.I69_in13 <= rst_val_up.replicate(2)
    self.I69_in19 <= bscan_update_dr_in.replicate(2)
    self.I69_in18 <= cat(jbi_io_config_dtl[0], jbi_io_config_dtl[0])
    self.I69_in17 <= bscan_shift_dr_in.replicate(2)
    self.I69_in16 <= sel_bypass.replicate(2)
    self.I69_in15 <= pad_jbusl_se.replicate(2)
    self.I70_in8 <= cat(jbi_io_j_ad_en[1], jbi_io_j_ad_en[1])
    rstl2 <= self.I70_out10
    cbd3 <= self.I70_out1
    cbu3 <= self.I70_out3
    self.I104_1__a <= self.I100_1__z
    self.I108_1__a <= self.I104_1__z
    self.I110_1__a <= self.I108_1__z
    self.I114_1__a <= self.I112_1__z
    self.I104_0__a <= self.I100_0__z
    self.I108_0__a <= self.I104_0__z
    self.I110_0__a <= self.I108_0__z
    self.I114_0__a <= self.I112_0__z
    self.I88_a <= hiz_l_end[0]
    self.I105_1__a <= net271_0_0
    self.I109_1__a <= self.I106_1__z
    self.I91_a <= mode_ctl_end[0]
    self.I111_1__a <= self.I109_1__z
    self.I93_a <= update_dr_end[0]
    self.I95_a <= clock_dr_end[0]
    self.I97_a <= shift_dr_end[0]
    self.I105_0__a <= net271_1_1
    self.I109_0__a <= self.I106_0__z
    self.I111_0__a <= self.I109_0__z
    self.I106_1__a <= self.I105_1__z
    self.I112_1__a <= self.I110_1__z
    self.I38_serial_in <= serial_in[46..36]
    self.I38_serial_out11 <= self.I63_serial_out[0]
    self.I38_ps_select_buf <= cat(self.I110_1__z, self.I110_0__z)
    self.I38_bypass_en_buf <= cat(self.I109_1__z, self.I109_0__z)
    self.I38_oe_buf <= cat(net497_0_0, net497_1_1)
    self.I38_cbu0 <= cat(
      net503_0_0, net503_1_1, net503_2_2, net503_3_3, net503_4_4, net503_5_5, net503_6_6, net503_7_7
    )
    self.I38_cbd0 <= cat(
      net505_0_0, net505_1_1, net505_2_2, net505_3_3, net505_4_4, net505_5_5, net505_6_6, net505_7_7
    )
    self.I38_si <= self.I63_so
    self.I38_bsr_si <= self.I63_bso
    self.I38_data <= jbi_io_j_ad[46..36]
    self.I38_pad_in <= j_ad[46..36]
    self.I38_rst_val_dn_buf <= cat(net493_0_0, net493_1_1)
    self.I38_hiz_l_buf <= cat(net499_0_0, net499_1_1)
    self.I38_down_25_buf <= cat(net500_0_0, net500_1_1)
    self.I38_up_open_buf <= cat(net488_0_0, net488_1_1)
    self.I38_se_buf <= cat(net491_0_0, net491_1_1)
    self.I38_rst_val_up_buf <= cat(net492_0_0, net492_1_1)
    self.I38_clock_dr_buf <= cat(net501_0_0, net501_1_1)
    self.I38_sel_bypass_buf <= cat(net490_0_0, net490_1_1)
    self.I38_mode_ctl_buf <= cat(net498_0_0, net498_1_1)
    self.I38_rst_io_l_buf <= cat(net494_0_0, net494_1_1)
    self.I38_shift_dr_buf <= cat(net489_0_0, net489_1_1)
    self.I38_por_l_buf <= cat(net496_0_0, net496_1_1)
    self.I38_update_dr_buf <= cat(net487_0_0, net487_1_1)
    self.I39_ps_select_buf <= cat(self.I100_1__z, self.I100_0__z)
    self.I39_bypass_en_buf <= cat(net271_0_0, net271_1_1)
    self.I39_serial_in <= serial_in[11..0]
    self.I39_pad_in <= j_ad[11..0]
    self.I39_por_l_buf <= cat(net382_0_0, net382_1_1)
    self.I39_oe_buf <= cat(net383_0_0, net383_1_1)
    self.I39_update_dr_buf <= cat(net373_0_0, net373_1_1)
    self.I39_cbu1 <= cat(
      net388_0_0, net388_1_1, net388_2_2, net388_3_3, net388_4_4, net388_5_5, net388_6_6, net388_7_7
    )
    self.I39_cbd1 <= cat(
      net390_0_0, net390_1_1, net390_2_2, net390_3_3, net390_4_4, net390_5_5, net390_6_6, net390_7_7
    )
    self.I39_up_open_buf <= cat(net374_0_0, net374_1_1)
    self.I39_bsr_si <= self.I52_bso
    self.I39_mode_ctl_buf <= cat(net384_0_0, net384_1_1)
    self.I39_se_buf <= cat(net377_0_0, net377_1_1)
    self.I39_shift_dr_buf <= cat(net375_0_0, net375_1_1)
    self.I39_hiz_l_buf <= cat(net385_0_0, net385_1_1)
    self.I39_si <= self.I52_so
    self.I39_rst_val_dn_buf <= cat(net379_0_0, net379_1_1)
    self.I39_down_25_buf <= cat(net386_0_0, net386_1_1)
    self.I39_data <= jbi_io_j_ad[11..0]
    self.I39_clock_dr_buf <= cat(net387_0_0, net387_1_1)
    self.I39_rst_val_up_buf <= cat(net378_0_0, net378_1_1)
    self.I39_sel_bypass_buf <= cat(net376_0_0, net376_1_1)
    self.I39_cbu0 <= cat(
      net389_0_0, net389_1_1, net389_2_2, net389_3_3, net389_4_4, net389_5_5, net389_6_6, net389_7_7
    )
    self.I39_cbd0 <= cat(
      net391_0_0, net391_1_1, net391_2_2, net391_3_3, net391_4_4, net391_5_5, net391_6_6, net391_7_7
    )
    self.I39_rst_io_l_buf <= cat(net380_0_0, net380_1_1)
    self.I106_0__a <= self.I105_0__z
    self.I115_a <= self.I113_0__z
    self.I112_0__a <= self.I110_0__z
    self.I117_a <= self.I114_0__z
    self.I51_in7 <= cat(net384_0_0, net384_1_1)
    self.I51_in0 <= cat(
      net391_0_0, net391_1_1, net391_2_2, net391_3_3, net391_4_4, net391_5_5, net391_6_6, net391_7_7
    )
    self.I51_in3 <= cat(
      net388_0_0, net388_1_1, net388_2_2, net388_3_3, net388_4_4, net388_5_5, net388_6_6, net388_7_7
    )
    self.I51_in2 <= cat(
      net389_0_0, net389_1_1, net389_2_2, net389_3_3, net389_4_4, net389_5_5, net389_6_6, net389_7_7
    )
    self.I51_in6 <= cat(net385_0_0, net385_1_1)
    self.I51_in8 <= cat(net383_0_0, net383_1_1)
    self.I51_in9 <= cat(net382_0_0, net382_1_1)
    self.I51_in1 <= cat(
      net390_0_0, net390_1_1, net390_2_2, net390_3_3, net390_4_4, net390_5_5, net390_6_6, net390_7_7
    )
    self.I51_in4 <= cat(net387_0_0, net387_1_1)
    self.I51_in5 <= cat(net386_0_0, net386_1_1)
    self.I51_in11 <= cat(net380_0_0, net380_1_1)
    self.I51_in12 <= cat(net379_0_0, net379_1_1)
    self.I51_in13 <= cat(net378_0_0, net378_1_1)
    self.I51_in19 <= cat(net373_0_0, net373_1_1)
    self.I51_in18 <= cat(net374_0_0, net374_1_1)
    self.I51_in17 <= cat(net375_0_0, net375_1_1)
    self.I51_in16 <= cat(net376_0_0, net376_1_1)
    self.I51_in15 <= cat(net377_0_0, net377_1_1)
    rstl4 <= self.I51_out10
    self.I52_ps_select_buf <= cat(self.I104_1__z, self.I104_0__z)
    self.I52_bypass_en_buf <= cat(self.I105_1__z, self.I105_0__z)
    self.I52_serial_in <= serial_in[23..12]
    self.I52_pad_in <= j_ad[23..12]
    self.I52_por_l_buf <= cat(net458_0_0, net458_1_1)
    self.I52_oe_buf <= cat(net459_0_0, net459_1_1)
    self.I52_update_dr_buf <= cat(net449_0_0, net449_1_1)
    self.I52_cbu1 <= cat(
      net464_0_0, net464_1_1, net464_2_2, net464_3_3, net464_4_4, net464_5_5, net464_6_6, net464_7_7
    )
    self.I52_cbd1 <= cat(
      net466_0_0, net466_1_1, net466_2_2, net466_3_3, net466_4_4, net466_5_5, net466_6_6, net466_7_7
    )
    self.I52_up_open_buf <= cat(net450_0_0, net450_1_1)
    self.I52_bsr_si <= self.I55_bso
    self.I52_mode_ctl_buf <= cat(net460_0_0, net460_1_1)
    self.I52_se_buf <= cat(net453_0_0, net453_1_1)
    self.I52_shift_dr_buf <= cat(net451_0_0, net451_1_1)
    self.I52_hiz_l_buf <= cat(net461_0_0, net461_1_1)
    self.I52_si <= self.I55_so
    self.I52_rst_val_dn_buf <= cat(net455_0_0, net455_1_1)
    self.I52_down_25_buf <= cat(net462_0_0, net462_1_1)
    self.I52_data <= jbi_io_j_ad[23..12]
    self.I52_clock_dr_buf <= cat(net463_0_0, net463_1_1)
    self.I52_rst_val_up_buf <= cat(net454_0_0, net454_1_1)
    self.I52_sel_bypass_buf <= cat(net452_0_0, net452_1_1)
    self.I52_cbu0 <= cat(
      net465_0_0, net465_1_1, net465_2_2, net465_3_3, net465_4_4, net465_5_5, net465_6_6, net465_7_7
    )
    self.I52_cbd0 <= cat(
      net467_0_0, net467_1_1, net467_2_2, net467_3_3, net467_4_4, net467_5_5, net467_6_6, net467_7_7
    )
    self.I52_rst_io_l_buf <= cat(net456_0_0, net456_1_1)
    mid18 <= self.I53_out18
    self.I53_in7 <= cat(net460_0_0, net460_1_1)
    self.I53_in0 <= cat(
      net467_0_0, net467_1_1, net467_2_2, net467_3_3, net467_4_4, net467_5_5, net467_6_6, net467_7_7
    )
    mid16 <= self.I53_out16
    self.I53_in3 <= cat(
      net464_0_0, net464_1_1, net464_2_2, net464_3_3, net464_4_4, net464_5_5, net464_6_6, net464_7_7
    )
    self.I53_in2 <= cat(
      net465_0_0, net465_1_1, net465_2_2, net465_3_3, net465_4_4, net465_5_5, net465_6_6, net465_7_7
    )
    self.I53_in6 <= cat(net461_0_0, net461_1_1)
    mid19 <= self.I53_out19
    self.I53_in8 <= cat(net459_0_0, net459_1_1)
    self.I53_in9 <= cat(net458_0_0, net458_1_1)
    mid15 <= self.I53_out15
    mid17 <= self.I53_out17
    self.I53_in1 <= cat(
      net466_0_0, net466_1_1, net466_2_2, net466_3_3, net466_4_4, net466_5_5, net466_6_6, net466_7_7
    )
    self.I53_in4 <= cat(net463_0_0, net463_1_1)
    self.I53_in5 <= cat(net462_0_0, net462_1_1)
    mid13 <= self.I53_out13
    self.I53_in11 <= cat(net456_0_0, net456_1_1)
    self.I53_in12 <= cat(net455_0_0, net455_1_1)
    self.I53_in13 <= cat(net454_0_0, net454_1_1)
    self.I53_in19 <= cat(net449_0_0, net449_1_1)
    self.I53_in18 <= cat(net450_0_0, net450_1_1)
    self.I53_in17 <= cat(net451_0_0, net451_1_1)
    self.I53_in16 <= cat(net452_0_0, net452_1_1)
    self.I53_in15 <= cat(net453_0_0, net453_1_1)
    mid6 <= self.I53_out6
    mid7 <= self.I53_out7
    mid9 <= self.I53_out9
    rstl3 <= self.I53_out10
    mid11 <= self.I53_out11
    mid12 <= self.I53_out12
    mid0 <= self.I53_out0
    mid1 <= self.I53_out1
    mid2 <= self.I53_out2
    mid3 <= self.I53_out3
    mid4 <= self.I53_out4
    mid5 <= self.I53_out5
    self.I113_1__a <= self.I111_1__z
    self.I55_serial_in <= serial_in[35..24]
    self.I55_pad_in <= j_ad[35..24]
    self.I55_oe_buf <= cat(net576_0_0, net576_1_1)
    self.I55_bsr_si <= self.I38_bso
    self.I55_si <= self.I38_so
    self.I55_data <= jbi_io_j_ad[35..24]
    net412_0_0 <= self.I57_out18[1]
    net412_1_1 <= self.I57_out18[0]
    net412 <= cat(net412_1_1, net412_0_0)
    net414_0_0 <= self.I57_out16[1]
    net414_1_1 <= self.I57_out16[0]
    net414 <= cat(net414_1_1, net414_0_0)
    net411_0_0 <= self.I57_out19[1]
    net411_1_1 <= self.I57_out19[0]
    net411 <= cat(net411_1_1, net411_0_0)
    net415_0_0 <= self.I57_out15[1]
    net415_1_1 <= self.I57_out15[0]
    net415 <= cat(net415_1_1, net415_0_0)
    net413_0_0 <= self.I57_out17[1]
    net413_1_1 <= self.I57_out17[0]
    net413 <= cat(net413_1_1, net413_0_0)
    net416_0_0 <= self.I57_out13[1]
    net416_1_1 <= self.I57_out13[0]
    net416 <= cat(net416_1_1, net416_0_0)
    net423_0_0 <= self.I57_out6[1]
    net423_1_1 <= self.I57_out6[0]
    net423 <= cat(net423_1_1, net423_0_0)
    net422_0_0 <= self.I57_out7[1]
    net422_1_1 <= self.I57_out7[0]
    net422 <= cat(net422_1_1, net422_0_0)
    net421_0_0 <= self.I57_out8[1]
    net421_1_1 <= self.I57_out8[0]
    net421 <= cat(net421_1_1, net421_0_0)
    net420_0_0 <= self.I57_out9[1]
    net420_1_1 <= self.I57_out9[0]
    net420 <= cat(net420_1_1, net420_0_0)
    net418_0_0 <= self.I57_out11[1]
    net418_1_1 <= self.I57_out11[0]
    net418 <= cat(net418_1_1, net418_0_0)
    net417_0_0 <= self.I57_out12[1]
    net417_1_1 <= self.I57_out12[0]
    net417 <= cat(net417_1_1, net417_0_0)
    net429_0_0 <= self.I57_out0[7]
    net429_1_1 <= self.I57_out0[6]
    net429_2_2 <= self.I57_out0[5]
    net429_3_3 <= self.I57_out0[4]
    net429_4_4 <= self.I57_out0[3]
    net429_5_5 <= self.I57_out0[2]
    net429_6_6 <= self.I57_out0[1]
    net429_7_7 <= self.I57_out0[0]
    net429 <= cat(
      net429_7_7, net429_6_6, net429_5_5, net429_4_4, net429_3_3, net429_2_2, net429_1_1, net429_0_0
    )
    net428_0_0 <= self.I57_out1[7]
    net428_1_1 <= self.I57_out1[6]
    net428_2_2 <= self.I57_out1[5]
    net428_3_3 <= self.I57_out1[4]
    net428_4_4 <= self.I57_out1[3]
    net428_5_5 <= self.I57_out1[2]
    net428_6_6 <= self.I57_out1[1]
    net428_7_7 <= self.I57_out1[0]
    net428 <= cat(
      net428_7_7, net428_6_6, net428_5_5, net428_4_4, net428_3_3, net428_2_2, net428_1_1, net428_0_0
    )
    net427_0_0 <= self.I57_out2[7]
    net427_1_1 <= self.I57_out2[6]
    net427_2_2 <= self.I57_out2[5]
    net427_3_3 <= self.I57_out2[4]
    net427_4_4 <= self.I57_out2[3]
    net427_5_5 <= self.I57_out2[2]
    net427_6_6 <= self.I57_out2[1]
    net427_7_7 <= self.I57_out2[0]
    net427 <= cat(
      net427_7_7, net427_6_6, net427_5_5, net427_4_4, net427_3_3, net427_2_2, net427_1_1, net427_0_0
    )
    net426_0_0 <= self.I57_out3[7]
    net426_1_1 <= self.I57_out3[6]
    net426_2_2 <= self.I57_out3[5]
    net426_3_3 <= self.I57_out3[4]
    net426_4_4 <= self.I57_out3[3]
    net426_5_5 <= self.I57_out3[2]
    net426_6_6 <= self.I57_out3[1]
    net426_7_7 <= self.I57_out3[0]
    net426 <= cat(
      net426_7_7, net426_6_6, net426_5_5, net426_4_4, net426_3_3, net426_2_2, net426_1_1, net426_0_0
    )
    net425_0_0 <= self.I57_out4[1]
    net425_1_1 <= self.I57_out4[0]
    net425 <= cat(net425_1_1, net425_0_0)
    net424_0_0 <= self.I57_out5[1]
    net424_1_1 <= self.I57_out5[0]
    net424 <= cat(net424_1_1, net424_0_0)
    net664_0_0 <= self.I58_out18[1]
    net664_1_1 <= self.I58_out18[0]
    net664 <= cat(net664_1_1, net664_0_0)
    net667_0_0 <= self.I58_out16[1]
    net667_1_1 <= self.I58_out16[0]
    net667 <= cat(net667_1_1, net667_0_0)
    net669_0_0 <= self.I58_out13[1]
    net669_1_1 <= self.I58_out13[0]
    net669 <= cat(net669_1_1, net669_0_0)
    net675_0_0 <= self.I58_out8[1]
    net675_1_1 <= self.I58_out8[0]
    net675 <= cat(net675_1_1, net675_0_0)
    net674_0_0 <= self.I58_out9[1]
    net674_1_1 <= self.I58_out9[0]
    net674 <= cat(net674_1_1, net674_0_0)
    net671_0_0 <= self.I58_out11[1]
    net671_1_1 <= self.I58_out11[0]
    net671 <= cat(net671_1_1, net671_0_0)
    net670_0_0 <= self.I58_out12[1]
    net670_1_1 <= self.I58_out12[0]
    net670 <= cat(net670_1_1, net670_0_0)
    net685_0_0 <= self.I58_out0[7]
    net685_1_1 <= self.I58_out0[6]
    net685_2_2 <= self.I58_out0[5]
    net685_3_3 <= self.I58_out0[4]
    net685_4_4 <= self.I58_out0[3]
    net685_5_5 <= self.I58_out0[2]
    net685_6_6 <= self.I58_out0[1]
    net685_7_7 <= self.I58_out0[0]
    net685 <= cat(
      net685_7_7, net685_6_6, net685_5_5, net685_4_4, net685_3_3, net685_2_2, net685_1_1, net685_0_0
    )
    net684_0_0 <= self.I58_out1[7]
    net684_1_1 <= self.I58_out1[6]
    net684_2_2 <= self.I58_out1[5]
    net684_3_3 <= self.I58_out1[4]
    net684_4_4 <= self.I58_out1[3]
    net684_5_5 <= self.I58_out1[2]
    net684_6_6 <= self.I58_out1[1]
    net684_7_7 <= self.I58_out1[0]
    net684 <= cat(
      net684_7_7, net684_6_6, net684_5_5, net684_4_4, net684_3_3, net684_2_2, net684_1_1, net684_0_0
    )
    net683_0_0 <= self.I58_out2[7]
    net683_1_1 <= self.I58_out2[6]
    net683_2_2 <= self.I58_out2[5]
    net683_3_3 <= self.I58_out2[4]
    net683_4_4 <= self.I58_out2[3]
    net683_5_5 <= self.I58_out2[2]
    net683_6_6 <= self.I58_out2[1]
    net683_7_7 <= self.I58_out2[0]
    net683 <= cat(
      net683_7_7, net683_6_6, net683_5_5, net683_4_4, net683_3_3, net683_2_2, net683_1_1, net683_0_0
    )
    net682_0_0 <= self.I58_out3[7]
    net682_1_1 <= self.I58_out3[6]
    net682_2_2 <= self.I58_out3[5]
    net682_3_3 <= self.I58_out3[4]
    net682_4_4 <= self.I58_out3[3]
    net682_5_5 <= self.I58_out3[2]
    net682_6_6 <= self.I58_out3[1]
    net682_7_7 <= self.I58_out3[0]
    net682 <= cat(
      net682_7_7, net682_6_6, net682_5_5, net682_4_4, net682_3_3, net682_2_2, net682_1_1, net682_0_0
    )
    net678_0_0 <= self.I58_out5[1]
    net678_1_1 <= self.I58_out5[0]
    net678 <= cat(net678_1_1, net678_0_0)
    serial_out <= cat(
      self.I61_serial_out, self.I63_serial_out, self.I38_serial_out, self.I55_serial_out,
      self.I52_serial_out, self.I39_serial_out
    )
    bscan <= cat(self.I61_bso, self.I63_bso, self.I38_bso, self.I55_bso, self.I52_bso)
    io_jbi_j_ad <= cat(
      self.I61_to_core, self.I63_to_core, self.I38_to_core, self.I55_to_core, self.I52_to_core,
      self.I39_to_core
    )
    scan <= cat(self.I61_so, self.I63_so, self.I38_so, self.I55_so, self.I52_so)
    j_ad_out <= cat(
      self.I61_pad_out, self.I63_pad_out, self.I38_pad_out, self.I55_pad_out, self.I52_pad_out,
      self.I39_pad_out
    )
    j_ad_oe <= cat(
      self.I61_pad_oe, self.I63_pad_oe, self.I38_pad_oe, self.I55_pad_oe, self.I52_pad_oe,
      self.I39_pad_oe
    )
    j_ad_invalid <= cat(
      self.I61_pad_invalid, self.I63_pad_invalid, self.I38_pad_invalid, self.I55_pad_invalid,
      self.I52_pad_invalid, self.I39_pad_invalid
    )
    bypass_en_end <= cat(self.I113_1__z, self.I113_0__z)
    net374_0_0 <= self.I69_out18[1]
    net374_1_1 <= self.I69_out18[0]
    net374 <= cat(net374_1_1, net374_0_0)
    net376_0_0 <= self.I69_out16[1]
    net376_1_1 <= self.I69_out16[0]
    net376 <= cat(net376_1_1, net376_0_0)
    net373_0_0 <= self.I69_out19[1]
    net373_1_1 <= self.I69_out19[0]
    net373 <= cat(net373_1_1, net373_0_0)
    net377_0_0 <= self.I69_out15[1]
    net377_1_1 <= self.I69_out15[0]
    net377 <= cat(net377_1_1, net377_0_0)
    net375_0_0 <= self.I69_out17[1]
    net375_1_1 <= self.I69_out17[0]
    net375 <= cat(net375_1_1, net375_0_0)
    net378_0_0 <= self.I69_out13[1]
    net378_1_1 <= self.I69_out13[0]
    net378 <= cat(net378_1_1, net378_0_0)
    net385_0_0 <= self.I69_out6[1]
    net385_1_1 <= self.I69_out6[0]
    net385 <= cat(net385_1_1, net385_0_0)
    net384_0_0 <= self.I69_out7[1]
    net384_1_1 <= self.I69_out7[0]
    net384 <= cat(net384_1_1, net384_0_0)
    net383_0_0 <= self.I69_out8[1]
    net383_1_1 <= self.I69_out8[0]
    net383 <= cat(net383_1_1, net383_0_0)
    net382_0_0 <= self.I69_out9[1]
    net382_1_1 <= self.I69_out9[0]
    net382 <= cat(net382_1_1, net382_0_0)
    net271_0_0 <= self.I69_out10[1]
    net271_1_1 <= self.I69_out10[0]
    net271 <= cat(net271_1_1, net271_0_0)
    net380_0_0 <= self.I69_out11[1]
    net380_1_1 <= self.I69_out11[0]
    net380 <= cat(net380_1_1, net380_0_0)
    net379_0_0 <= self.I69_out12[1]
    net379_1_1 <= self.I69_out12[0]
    net379 <= cat(net379_1_1, net379_0_0)
    net391_0_0 <= self.I69_out0[7]
    net391_1_1 <= self.I69_out0[6]
    net391_2_2 <= self.I69_out0[5]
    net391_3_3 <= self.I69_out0[4]
    net391_4_4 <= self.I69_out0[3]
    net391_5_5 <= self.I69_out0[2]
    net391_6_6 <= self.I69_out0[1]
    net391_7_7 <= self.I69_out0[0]
    net391 <= cat(
      net391_7_7, net391_6_6, net391_5_5, net391_4_4, net391_3_3, net391_2_2, net391_1_1, net391_0_0
    )
    net390_0_0 <= self.I69_out1[7]
    net390_1_1 <= self.I69_out1[6]
    net390_2_2 <= self.I69_out1[5]
    net390_3_3 <= self.I69_out1[4]
    net390_4_4 <= self.I69_out1[3]
    net390_5_5 <= self.I69_out1[2]
    net390_6_6 <= self.I69_out1[1]
    net390_7_7 <= self.I69_out1[0]
    net390 <= cat(
      net390_7_7, net390_6_6, net390_5_5, net390_4_4, net390_3_3, net390_2_2, net390_1_1, net390_0_0
    )
    net389_0_0 <= self.I69_out2[7]
    net389_1_1 <= self.I69_out2[6]
    net389_2_2 <= self.I69_out2[5]
    net389_3_3 <= self.I69_out2[4]
    net389_4_4 <= self.I69_out2[3]
    net389_5_5 <= self.I69_out2[2]
    net389_6_6 <= self.I69_out2[1]
    net389_7_7 <= self.I69_out2[0]
    net389 <= cat(
      net389_7_7, net389_6_6, net389_5_5, net389_4_4, net389_3_3, net389_2_2, net389_1_1, net389_0_0
    )
    net388_0_0 <= self.I69_out3[7]
    net388_1_1 <= self.I69_out3[6]
    net388_2_2 <= self.I69_out3[5]
    net388_3_3 <= self.I69_out3[4]
    net388_4_4 <= self.I69_out3[3]
    net388_5_5 <= self.I69_out3[2]
    net388_6_6 <= self.I69_out3[1]
    net388_7_7 <= self.I69_out3[0]
    net388 <= cat(
      net388_7_7, net388_6_6, net388_5_5, net388_4_4, net388_3_3, net388_2_2, net388_1_1, net388_0_0
    )
    net387_0_0 <= self.I69_out4[1]
    net387_1_1 <= self.I69_out4[0]
    net387 <= cat(net387_1_1, net387_0_0)
    net386_0_0 <= self.I69_out5[1]
    net386_1_1 <= self.I69_out5[0]
    net386 <= cat(net386_1_1, net386_0_0)
    net269 <= cat(self.I100_0__z, self.I100_1__z)
    net488_0_0 <= self.I70_out18[1]
    net488_1_1 <= self.I70_out18[0]
    net488 <= cat(net488_1_1, net488_0_0)
    net490_0_0 <= self.I70_out16[1]
    net490_1_1 <= self.I70_out16[0]
    net490 <= cat(net490_1_1, net490_0_0)
    net487_0_0 <= self.I70_out19[1]
    net487_1_1 <= self.I70_out19[0]
    net487 <= cat(net487_1_1, net487_0_0)
    net491_0_0 <= self.I70_out15[1]
    net491_1_1 <= self.I70_out15[0]
    net491 <= cat(net491_1_1, net491_0_0)
    net489_0_0 <= self.I70_out17[1]
    net489_1_1 <= self.I70_out17[0]
    net489 <= cat(net489_1_1, net489_0_0)
    net492_0_0 <= self.I70_out13[1]
    net492_1_1 <= self.I70_out13[0]
    net492 <= cat(net492_1_1, net492_0_0)
    net499_0_0 <= self.I70_out6[1]
    net499_1_1 <= self.I70_out6[0]
    net499 <= cat(net499_1_1, net499_0_0)
    net498_0_0 <= self.I70_out7[1]
    net498_1_1 <= self.I70_out7[0]
    net498 <= cat(net498_1_1, net498_0_0)
    net497_0_0 <= self.I70_out8[1]
    net497_1_1 <= self.I70_out8[0]
    net497 <= cat(net497_1_1, net497_0_0)
    net496_0_0 <= self.I70_out9[1]
    net496_1_1 <= self.I70_out9[0]
    net496 <= cat(net496_1_1, net496_0_0)
    net494_0_0 <= self.I70_out11[1]
    net494_1_1 <= self.I70_out11[0]
    net494 <= cat(net494_1_1, net494_0_0)
    net493_0_0 <= self.I70_out12[1]
    net493_1_1 <= self.I70_out12[0]
    net493 <= cat(net493_1_1, net493_0_0)
    net505_0_0 <= self.I70_out0[7]
    net505_1_1 <= self.I70_out0[6]
    net505_2_2 <= self.I70_out0[5]
    net505_3_3 <= self.I70_out0[4]
    net505_4_4 <= self.I70_out0[3]
    net505_5_5 <= self.I70_out0[2]
    net505_6_6 <= self.I70_out0[1]
    net505_7_7 <= self.I70_out0[0]
    net505 <= cat(
      net505_7_7, net505_6_6, net505_5_5, net505_4_4, net505_3_3, net505_2_2, net505_1_1, net505_0_0
    )
    net503_0_0 <= self.I70_out2[7]
    net503_1_1 <= self.I70_out2[6]
    net503_2_2 <= self.I70_out2[5]
    net503_3_3 <= self.I70_out2[4]
    net503_4_4 <= self.I70_out2[3]
    net503_5_5 <= self.I70_out2[2]
    net503_6_6 <= self.I70_out2[1]
    net503_7_7 <= self.I70_out2[0]
    net503 <= cat(
      net503_7_7, net503_6_6, net503_5_5, net503_4_4, net503_3_3, net503_2_2, net503_1_1, net503_0_0
    )
    net501_0_0 <= self.I70_out4[1]
    net501_1_1 <= self.I70_out4[0]
    net501 <= cat(net501_1_1, net501_0_0)
    net500_0_0 <= self.I70_out5[1]
    net500_1_1 <= self.I70_out5[0]
    net500 <= cat(net500_1_1, net500_0_0)
    net275 <= cat(self.I104_0__z, self.I104_1__z)
    ps_sel <= cat(self.I108_1__z, self.I108_0__z)
    net283 <= cat(self.I110_0__z, self.I110_1__z)
    ps_sel_end <= cat(self.I114_1__z, self.I114_0__z)
    net0503 <= cat(self.I148_0__z, self.I148_1__z)
    net273 <= cat(self.I105_0__z, self.I105_1__z)
    net281 <= cat(self.I109_0__z, self.I109_1__z)
    net285 <= cat(self.I111_0__z, self.I111_1__z)
    net0494 <= cat(self.I149_0__z, self.I149_1__z)
    net0234 <= cat(self.I151_0__z, self.I151_1__z)
    bypass_en <= cat(self.I106_1__z, self.I106_0__z)
    net287 <= cat(self.I112_0__z, self.I112_1__z)
    net450_0_0 <= self.I51_out18[1]
    net450_1_1 <= self.I51_out18[0]
    net450 <= cat(net450_1_1, net450_0_0)
    net452_0_0 <= self.I51_out16[1]
    net452_1_1 <= self.I51_out16[0]
    net452 <= cat(net452_1_1, net452_0_0)
    net449_0_0 <= self.I51_out19[1]
    net449_1_1 <= self.I51_out19[0]
    net449 <= cat(net449_1_1, net449_0_0)
    net453_0_0 <= self.I51_out15[1]
    net453_1_1 <= self.I51_out15[0]
    net453 <= cat(net453_1_1, net453_0_0)
    net451_0_0 <= self.I51_out17[1]
    net451_1_1 <= self.I51_out17[0]
    net451 <= cat(net451_1_1, net451_0_0)
    net454_0_0 <= self.I51_out13[1]
    net454_1_1 <= self.I51_out13[0]
    net454 <= cat(net454_1_1, net454_0_0)
    net461_0_0 <= self.I51_out6[1]
    net461_1_1 <= self.I51_out6[0]
    net461 <= cat(net461_1_1, net461_0_0)
    net460_0_0 <= self.I51_out7[1]
    net460_1_1 <= self.I51_out7[0]
    net460 <= cat(net460_1_1, net460_0_0)
    net459_0_0 <= self.I51_out8[1]
    net459_1_1 <= self.I51_out8[0]
    net459 <= cat(net459_1_1, net459_0_0)
    net458_0_0 <= self.I51_out9[1]
    net458_1_1 <= self.I51_out9[0]
    net458 <= cat(net458_1_1, net458_0_0)
    net456_0_0 <= self.I51_out11[1]
    net456_1_1 <= self.I51_out11[0]
    net456 <= cat(net456_1_1, net456_0_0)
    net455_0_0 <= self.I51_out12[1]
    net455_1_1 <= self.I51_out12[0]
    net455 <= cat(net455_1_1, net455_0_0)
    net467_0_0 <= self.I51_out0[7]
    net467_1_1 <= self.I51_out0[6]
    net467_2_2 <= self.I51_out0[5]
    net467_3_3 <= self.I51_out0[4]
    net467_4_4 <= self.I51_out0[3]
    net467_5_5 <= self.I51_out0[2]
    net467_6_6 <= self.I51_out0[1]
    net467_7_7 <= self.I51_out0[0]
    net467 <= cat(
      net467_7_7, net467_6_6, net467_5_5, net467_4_4, net467_3_3, net467_2_2, net467_1_1, net467_0_0
    )
    net466_0_0 <= self.I51_out1[7]
    net466_1_1 <= self.I51_out1[6]
    net466_2_2 <= self.I51_out1[5]
    net466_3_3 <= self.I51_out1[4]
    net466_4_4 <= self.I51_out1[3]
    net466_5_5 <= self.I51_out1[2]
    net466_6_6 <= self.I51_out1[1]
    net466_7_7 <= self.I51_out1[0]
    net466 <= cat(
      net466_7_7, net466_6_6, net466_5_5, net466_4_4, net466_3_3, net466_2_2, net466_1_1, net466_0_0
    )
    net465_0_0 <= self.I51_out2[7]
    net465_1_1 <= self.I51_out2[6]
    net465_2_2 <= self.I51_out2[5]
    net465_3_3 <= self.I51_out2[4]
    net465_4_4 <= self.I51_out2[3]
    net465_5_5 <= self.I51_out2[2]
    net465_6_6 <= self.I51_out2[1]
    net465_7_7 <= self.I51_out2[0]
    net465 <= cat(
      net465_7_7, net465_6_6, net465_5_5, net465_4_4, net465_3_3, net465_2_2, net465_1_1, net465_0_0
    )
    net464_0_0 <= self.I51_out3[7]
    net464_1_1 <= self.I51_out3[6]
    net464_2_2 <= self.I51_out3[5]
    net464_3_3 <= self.I51_out3[4]
    net464_4_4 <= self.I51_out3[3]
    net464_5_5 <= self.I51_out3[2]
    net464_6_6 <= self.I51_out3[1]
    net464_7_7 <= self.I51_out3[0]
    net464 <= cat(
      net464_7_7, net464_6_6, net464_5_5, net464_4_4, net464_3_3, net464_2_2, net464_1_1, net464_0_0
    )
    net463_0_0 <= self.I51_out4[1]
    net463_1_1 <= self.I51_out4[0]
    net463 <= cat(net463_1_1, net463_0_0)
    net462_0_0 <= self.I51_out5[1]
    net462_1_1 <= self.I51_out5[0]
    net462 <= cat(net462_1_1, net462_0_0)
    net576_0_0 <= self.I53_out8[1]
    net576_1_1 <= self.I53_out8[0]
    net576 <= cat(net576_1_1, net576_0_0)
  end
end

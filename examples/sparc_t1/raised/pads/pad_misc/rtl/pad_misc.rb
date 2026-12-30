# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_misc.v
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

# design/sys/iop/pads/pad_misc/rtl/pad_misc.v:22 (fixed configuration)
class PadMisc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_misc"
  end

  input :phase_10ps
  input :io_tdo_en
  input :bscan_hiz_l_in
  input :bscan_update_dr_in
  input :tdi_in
  output :tdi_out
  output :tdi_oe
  output :tdi_invalid
  input :spare_misc_pad_in, width: 3
  output :spare_misc_pad_out, width: 3
  output :spare_misc_pad_oe, width: 3
  output :spare_misc_pad_invalid, width: 3
  output :spare_misc_pad_to_core, width: 3
  input :spare_misc_pindata
  input :spare_misc_pin_in
  output :spare_misc_pin_out
  output :spare_misc_pin_oe
  output :spare_misc_pin_invalid
  input :burnin_in
  output :burnin_out
  output :burnin_oe
  output :burnin_invalid
  output :io_burnin
  input :spare_misc_paddata, width: 3
  input :spare_misc_padoe, width: 3
  input :vreg_selbg_l_in
  output :vreg_selbg_l_out
  output :vreg_selbg_l_oe
  output :vreg_selbg_l_invalid
  output :io_pmi
  input :tck2_in
  output :tck2_out
  output :tck2_oe
  output :tck2_invalid
  input :pad_misc_bsi
  input :pad_misc_se
  input :pad_misc_si
  output :pad_misc_so
  input :bscan_clock_dr_in
  input :ssi_miso_in
  output :ssi_miso_out
  output :ssi_miso_oe
  output :ssi_miso_invalid
  input :ssi_mosi_in
  output :ssi_mosi_out
  output :ssi_mosi_oe
  output :ssi_mosi_invalid
  input :temp_trig_in
  output :temp_trig_out
  output :temp_trig_oe
  output :temp_trig_invalid
  input :jbus_arst_l
  input :jbus_adbginit_l
  input :ext_int_l_in
  output :ext_int_l_out
  output :ext_int_l_oe
  output :ext_int_l_invalid
  input :vdd_sense
  input :jbus_gdbginit_l
  output :bscan_shift_dr_out
  output :bscan_update_dr_out
  output :bscan_clock_dr_out
  output :bscan_mode_ctl_out
  input :pmi_in
  output :pmi_out
  output :pmi_oe
  output :pmi_invalid
  output :io_ext_int_l
  input :pll_char_in_in
  output :pll_char_in_out
  output :pll_char_in_oe
  output :pll_char_in_invalid
  input :jbus_grst_l
  input :jbus_gclk
  input :vss_sense
  input :clk_stretch_in
  output :clk_stretch_out
  output :clk_stretch_oe
  output :clk_stretch_invalid
  input :pwron_rst_l_in
  output :pwron_rst_l_out
  output :pwron_rst_l_oe
  output :pwron_rst_l_invalid
  input :test_mode_in
  output :test_mode_out
  output :test_mode_oe
  output :test_mode_invalid
  input :vddo
  output :io_trigin
  input :pmo_in
  output :pmo_out
  output :pmo_oe
  output :pmo_invalid
  input :pgrm_en_in
  output :pgrm_en_out
  output :pgrm_en_oe
  output :pgrm_en_invalid
  output :io_test_mode
  input :clk_misc_cken
  input :hstl_vref_in
  output :hstl_vref_out
  output :hstl_vref_oe
  output :hstl_vref_invalid
  input :tms_in
  output :tms_out
  output :tms_oe
  output :tms_invalid
  input :pcm_misc_oe
  output :io_pwron_rst_l
  output :io_tms
  input :io_pmo
  output :io_pgrm_en
  output :io_pll_char_in
  input :io_tdo
  input :jbi_io_ssi_sck
  input :jbi_io_ssi_mosi
  output :io_trst_l
  output :io_tck
  output :io_tdi
  output :io_temp_trig
  output :spare_misc_pin_to_core
  output :io_jbi_ssi_miso
  input :tck_in
  output :tck_out
  output :tck_oe
  output :tck_invalid
  input :tdo_in
  output :tdo_out
  output :tdo_oe
  output :tdo_invalid
  input :trst_l_in
  output :trst_l_out
  output :trst_l_oe
  output :trst_l_invalid
  input :ssi_sck_in
  output :ssi_sck_out
  output :ssi_sck_oe
  output :ssi_sck_invalid
  input :bscan_mode_ctl_in
  input :bscan_shift_dr_in
  output :bscan_hiz_l_out
  output :pad_misc_bso
  output :io_tck2
  input :spare_misc_pinoe
  output :io_vreg_selbg_l
  output :io_clk_stretch
  input :trigin_in
  output :trigin_out
  output :trigin_oe
  output :trigin_invalid

  wire :spare_misc_pad, width: 3
  wire :tdi
  wire :spare_misc_pin
  wire :burnin
  wire :vreg_selbg_l
  wire :tck2
  wire :ssi_miso
  wire :ssi_mosi
  wire :temp_trig
  wire :ext_int_l
  wire :pmi
  wire :pll_char_in
  wire :clk_stretch
  wire :pwron_rst_l
  wire :test_mode
  wire :pmo
  wire :pgrm_en
  wire :hstl_vref
  wire :tms
  wire :tck
  wire :tdo
  wire :trst_l
  wire :ssi_sck
  wire :trigin
  wire :vdd
  wire :vss
  wire :net282
  wire :net300
  wire :net283
  wire :net301
  wire :net284
  wire :net302
  wire :net285
  wire :net286
  wire :net287
  wire :net288
  wire :net305
  wire :chunk1_so
  wire :chunk5_so
  wire :net296
  wire :net297
  wire :net412
  wire :net298
  wire :net413
  wire :net299
  wire :chunk2_bso
  wire :net0251
  wire :chunk1_bso
  wire :net0254
  wire :net324
  wire :net0257
  wire :net325
  wire :net326
  wire :net327
  wire :net328
  wire :net329
  wire :reset_l
  wire :net330
  wire :net338
  wire :net339
  wire :net340
  wire :net341
  wire :net342
  wire :net343
  wire :net344
  wire :net346
  wire :chunk3_bso
  wire :rclk
  wire :misc_si_1
  wire :misc_si_2
  wire :header_si
  wire :chunk2_so
  wire :net273
  wire :hstl_vref_dummy_cbu, width: 8
  wire :hstl_vref_dummy_cbd, width: 8
  wire :chunk1_obsel, width: 2
  wire :chunk2_obsel, width: 2
  wire :chunk3_spare_misc_pad_in
  wire :chunk3_spare_misc_pad_out
  wire :chunk3_spare_misc_pad_oe
  wire :chunk3_spare_misc_pad_invalid
  wire :chunk3_spare_misc_paddata
  wire :chunk3_spare_misc_pad_to_core
  wire :chunk3_obsel, width: 2
  wire :chunk3_spare_misc_padoe
  wire :chunk5_spare_misc_pad_in, width: 2
  wire :chunk5_spare_misc_pad_out, width: 2
  wire :chunk5_spare_misc_pad_oe, width: 2
  wire :chunk5_spare_misc_pad_invalid, width: 2
  wire :chunk5_spare_misc_paddata, width: 2
  wire :chunk5_obsel, width: 2
  wire :chunk5_spare_misc_padoe, width: 2
  wire :chunk5_spare_misc_pad_to_core, width: 2

  instance :I141, BwU1Minbuf4x
  port [:I141, :z] => :header_si
  port :misc_si_2 => [:I141, :a]

  instance :pad_misc_header, BwClkClMiscJbus
  port :phase_10ps => [:pad_misc_header, :phase_10ps]
  port [:pad_misc_header, :so] => :misc_si_1
  port [:pad_misc_header, :rclk] => :rclk
  port [:pad_misc_header, :dbginit_l] => :net273
  port [:pad_misc_header, :cluster_grst_l] => :reset_l
  port :pad_misc_si => [:pad_misc_header, :si]
  port :pad_misc_se => [:pad_misc_header, :se]
  port :jbus_grst_l => [:pad_misc_header, :grst_l]
  port :jbus_gdbginit_l => [:pad_misc_header, :gdbginit_l]
  port :jbus_gclk => [:pad_misc_header, :gclk]
  port :clk_misc_cken => [:pad_misc_header, :cluster_cken]
  port :jbus_arst_l => [:pad_misc_header, :arst_l]
  port :jbus_adbginit_l => [:pad_misc_header, :adbginit_l]

  instance :so_ckbuf, BwU1Ckbuf1p5x
  port [:so_ckbuf, :clk] => :net0251
  port :rclk => [:so_ckbuf, :rclk]

  instance :lockup_bso, BwU1Scanl2x
  port [:lockup_bso, :so] => :net0254
  port :chunk1_bso => [:lockup_bso, :sd]
  port :net341 => [:lockup_bso, :ck]

  instance :si_minbuf1, BwU1Minbuf1x
  port [:si_minbuf1, :z] => :misc_si_2
  port :misc_si_1 => [:si_minbuf1, :a]

  instance :rpt0, BwIoMiscRpt
  port :bscan_mode_ctl_in => [:rpt0, :in2]
  port [:rpt0, :out2] => :net343
  port [:rpt0, :out3] => :net342
  port [:rpt0, :out4] => :net341
  port [:rpt0, :out5] => :net340
  port [:rpt0, :out6] => :net339
  port [:rpt0, :out7] => :net338
  port :bscan_shift_dr_in => [:rpt0, :in3]
  port :bscan_clock_dr_in => [:rpt0, :in4]
  port :bscan_update_dr_in => [:rpt0, :in5]
  port :reset_l => [:rpt0, :in6]
  port :pad_misc_se => [:rpt0, :in7]
  port :bscan_hiz_l_in => [:rpt0, :in1]
  port [:rpt0, :out1] => :net344

  instance :rpt1, BwIoMiscRpt
  port :net343 => [:rpt1, :in2]
  port [:rpt1, :out2] => :net329
  port [:rpt1, :out3] => :net328
  port [:rpt1, :out4] => :net327
  port [:rpt1, :out5] => :net326
  port [:rpt1, :out6] => :net325
  port [:rpt1, :out7] => :net324
  port :net342 => [:rpt1, :in3]
  port :net341 => [:rpt1, :in4]
  port :net340 => [:rpt1, :in5]
  port :net339 => [:rpt1, :in6]
  port :net338 => [:rpt1, :in7]
  port :net344 => [:rpt1, :in1]
  port [:rpt1, :out1] => :net330

  instance :rpt2, BwIoMiscRpt
  port :net329 => [:rpt2, :in2]
  port [:rpt2, :out2] => :net287
  port [:rpt2, :out3] => :net286
  port [:rpt2, :out4] => :net285
  port [:rpt2, :out5] => :net284
  port [:rpt2, :out6] => :net283
  port [:rpt2, :out7] => :net282
  port :net328 => [:rpt2, :in3]
  port :net327 => [:rpt2, :in4]
  port :net326 => [:rpt2, :in5]
  port :net325 => [:rpt2, :in6]
  port :net324 => [:rpt2, :in7]
  port :net330 => [:rpt2, :in1]
  port [:rpt2, :out1] => :net288

  instance :rpt3, BwIoMiscRpt
  port :net287 => [:rpt3, :in2]
  port [:rpt3, :out2] => :net301
  port [:rpt3, :out3] => :net300
  port [:rpt3, :out4] => :net299
  port [:rpt3, :out5] => :net298
  port [:rpt3, :out6] => :net297
  port [:rpt3, :out7] => :net296
  port :net286 => [:rpt3, :in3]
  port :net285 => [:rpt3, :in4]
  port :net284 => [:rpt3, :in5]
  port :net283 => [:rpt3, :in6]
  port :net282 => [:rpt3, :in7]
  port :net288 => [:rpt3, :in1]
  port [:rpt3, :out1] => :net302

  instance :rpt4, BwIoMiscRpt
  port :net301 => [:rpt4, :in2]
  port [:rpt4, :out2] => :bscan_mode_ctl_out
  port [:rpt4, :out3] => :bscan_shift_dr_out
  port [:rpt4, :out4] => :bscan_clock_dr_out
  port [:rpt4, :out5] => :bscan_update_dr_out
  port [:rpt4, :out6] => :net346
  port [:rpt4, :out7] => :net305
  port :net300 => [:rpt4, :in3]
  port :net299 => [:rpt4, :in4]
  port :net298 => [:rpt4, :in5]
  port :vss => [:rpt4, :in6]
  port :vss => [:rpt4, :in7]
  port :net302 => [:rpt4, :in1]
  port [:rpt4, :out1] => :bscan_hiz_l_out

  instance :so_buf, BwU1Buf20x
  port [:so_buf, :z] => :pad_misc_so
  port :net0257 => [:so_buf, :a]

  instance :lockup_so, BwU1Scanl2x
  port [:lockup_so, :so] => :net0257
  port :chunk5_so => [:lockup_so, :sd]
  port :net0251 => [:lockup_so, :ck]

  instance :hstl_vref_dummy, BwIoHstlDrv
  port [:hstl_vref_dummy, :pad_out] => :hstl_vref_out
  port [:hstl_vref_dummy, :pad_oe] => :hstl_vref_oe
  port [:hstl_vref_dummy, :pad_invalid] => :hstl_vref_invalid
  port :vss => [:hstl_vref_dummy, :sel_data_n]
  port :vss => [:hstl_vref_dummy, :pad_up]
  port :vdd => [:hstl_vref_dummy, :pad_dn_l]
  port :vss => [:hstl_vref_dummy, :por]
  port :vss => [:hstl_vref_dummy, :bsr_up]
  port :vdd => [:hstl_vref_dummy, :bsr_dn_l]
  port :hstl_vref_dummy_cbu => [:hstl_vref_dummy, :cbu]
  port :hstl_vref_dummy_cbd => [:hstl_vref_dummy, :cbd]
  port :vddo => [:hstl_vref_dummy, :vddo]

  instance :chunk1, BwIoMiscChunk1
  port [:chunk1, :io_ext_int_l] => :io_ext_int_l
  port :spare_misc_pinoe => [:chunk1, :spare_misc_pinoe]
  port :vss => [:chunk1, :sel_bypass]
  port :vss_sense => [:chunk1, :vss_sense]
  port :vdd_sense => [:chunk1, :vdd_sense]
  port :test_mode => [:chunk1, :test_mode_in]
  port [:chunk1, :test_mode_out] => :test_mode_out
  port [:chunk1, :test_mode_oe] => :test_mode_oe
  port [:chunk1, :test_mode_invalid] => :test_mode_invalid
  port :ext_int_l => [:chunk1, :ext_int_l_in]
  port [:chunk1, :ext_int_l_out] => :ext_int_l_out
  port [:chunk1, :ext_int_l_oe] => :ext_int_l_oe
  port [:chunk1, :ext_int_l_invalid] => :ext_int_l_invalid
  port :temp_trig => [:chunk1, :temp_trig_in]
  port [:chunk1, :temp_trig_out] => :temp_trig_out
  port [:chunk1, :temp_trig_oe] => :temp_trig_oe
  port [:chunk1, :temp_trig_invalid] => :temp_trig_invalid
  port :spare_misc_pindata => [:chunk1, :spare_misc_pindata]
  port :vss => [:chunk1, :ckd]
  port :hstl_vref => [:chunk1, :vref]
  port :vddo => [:chunk1, :vddo]
  port :clk_stretch => [:chunk1, :clk_stretch_in]
  port [:chunk1, :clk_stretch_out] => :clk_stretch_out
  port [:chunk1, :clk_stretch_oe] => :clk_stretch_oe
  port [:chunk1, :clk_stretch_invalid] => :clk_stretch_invalid
  port :net344 => [:chunk1, :hiz_l]
  port :vdd => [:chunk1, :rst_val_dn]
  port :vdd => [:chunk1, :rst_val_up]
  port :net339 => [:chunk1, :reset_l]
  port :net343 => [:chunk1, :mode_ctl]
  port :net340 => [:chunk1, :update_dr]
  port [:chunk1, :io_test_mode] => :io_test_mode
  port :net342 => [:chunk1, :shift_dr]
  port :net341 => [:chunk1, :clock_dr]
  port [:chunk1, :io_clk_stretch] => :io_clk_stretch
  port :vdd => [:chunk1, :por_l]
  port :vdd => [:chunk1, :rst_io_l]
  port :chunk2_bso => [:chunk1, :bsi]
  port :net338 => [:chunk1, :se]
  port :header_si => [:chunk1, :si]
  port [:chunk1, :so] => :chunk1_so
  port [:chunk1, :bso] => :chunk1_bso
  port :rclk => [:chunk1, :clk]
  port [:chunk1, :io_pgrm_en] => :io_pgrm_en
  port [:chunk1, :io_burnin] => :io_burnin
  port :burnin => [:chunk1, :burnin_in]
  port [:chunk1, :burnin_out] => :burnin_out
  port [:chunk1, :burnin_oe] => :burnin_oe
  port [:chunk1, :burnin_invalid] => :burnin_invalid
  port :chunk1_obsel => [:chunk1, :obsel]
  port :pgrm_en => [:chunk1, :pgrm_en_in]
  port [:chunk1, :pgrm_en_out] => :pgrm_en_out
  port [:chunk1, :pgrm_en_oe] => :pgrm_en_oe
  port [:chunk1, :pgrm_en_invalid] => :pgrm_en_invalid
  port [:chunk1, :io_temp_trig] => :io_temp_trig
  port :pwron_rst_l => [:chunk1, :pwron_rst_l_in]
  port [:chunk1, :pwron_rst_l_out] => :pwron_rst_l_out
  port [:chunk1, :pwron_rst_l_oe] => :pwron_rst_l_oe
  port [:chunk1, :pwron_rst_l_invalid] => :pwron_rst_l_invalid
  port [:chunk1, :io_pwron_rst_l] => :io_pwron_rst_l
  port :spare_misc_pin => [:chunk1, :spare_misc_pin_in]
  port [:chunk1, :spare_misc_pin_out] => :spare_misc_pin_out
  port [:chunk1, :spare_misc_pin_oe] => :spare_misc_pin_oe
  port [:chunk1, :spare_misc_pin_invalid] => :spare_misc_pin_invalid
  port [:chunk1, :spare_misc_pin_to_core] => :spare_misc_pin_to_core

  instance :chunk2, BwIoMiscChunk2
  port [:chunk2, :io_pll_char_in] => :io_pll_char_in
  port :vss => [:chunk2, :sel_bypass]
  port :tck2 => [:chunk2, :tck2_in]
  port [:chunk2, :tck2_out] => :tck2_out
  port [:chunk2, :tck2_oe] => :tck2_oe
  port [:chunk2, :tck2_invalid] => :tck2_invalid
  port [:chunk2, :io_tck2] => :io_tck2
  port :pll_char_in => [:chunk2, :pll_char_in_in]
  port [:chunk2, :pll_char_in_out] => :pll_char_in_out
  port [:chunk2, :pll_char_in_oe] => :pll_char_in_oe
  port [:chunk2, :pll_char_in_invalid] => :pll_char_in_invalid
  port :ssi_mosi => [:chunk2, :ssi_mosi_in]
  port [:chunk2, :ssi_mosi_out] => :ssi_mosi_out
  port [:chunk2, :ssi_mosi_oe] => :ssi_mosi_oe
  port [:chunk2, :ssi_mosi_invalid] => :ssi_mosi_invalid
  port :jbi_io_ssi_mosi => [:chunk2, :jbi_io_ssi_mosi]
  port :ssi_miso => [:chunk2, :ssi_miso_in]
  port [:chunk2, :ssi_miso_out] => :ssi_miso_out
  port [:chunk2, :ssi_miso_oe] => :ssi_miso_oe
  port [:chunk2, :ssi_miso_invalid] => :ssi_miso_invalid
  port [:chunk2, :io_jbi_ssi_miso] => :io_jbi_ssi_miso
  port :chunk2_obsel => [:chunk2, :obsel]
  port :vddo => [:chunk2, :vddo]
  port :hstl_vref => [:chunk2, :vref]
  port :vss => [:chunk2, :ckd]
  port [:chunk2, :so] => :chunk2_so
  port [:chunk2, :bso] => :chunk2_bso
  port :vdd => [:chunk2, :rst_val_up]
  port :vdd => [:chunk2, :rst_val_dn]
  port :net325 => [:chunk2, :reset_l]
  port :chunk1_so => [:chunk2, :si]
  port :net324 => [:chunk2, :se]
  port :chunk3_bso => [:chunk2, :bsi]
  port :vdd => [:chunk2, :rst_io_l]
  port :net330 => [:chunk2, :hiz_l]
  port :net328 => [:chunk2, :shift_dr]
  port :net326 => [:chunk2, :update_dr]
  port :net327 => [:chunk2, :clock_dr]
  port :net329 => [:chunk2, :mode_ctl]
  port :rclk => [:chunk2, :clk]
  port :vdd => [:chunk2, :por_l]

  instance :chunk3, BwIoMiscChunk3
  port :chunk3_spare_misc_pad_in => [:chunk3, :spare_misc_pad_in]
  port [:chunk3, :spare_misc_pad_out] => :chunk3_spare_misc_pad_out
  port [:chunk3, :spare_misc_pad_oe] => :chunk3_spare_misc_pad_oe
  port [:chunk3, :spare_misc_pad_invalid] => :chunk3_spare_misc_pad_invalid
  port :ssi_sck => [:chunk3, :ssi_sck_in]
  port [:chunk3, :ssi_sck_out] => :ssi_sck_out
  port [:chunk3, :ssi_sck_oe] => :ssi_sck_oe
  port [:chunk3, :ssi_sck_invalid] => :ssi_sck_invalid
  port :jbi_io_ssi_sck => [:chunk3, :jbi_io_ssi_sck]
  port :chunk3_spare_misc_paddata => [:chunk3, :spare_misc_paddata]
  port [:chunk3, :spare_misc_pad_to_core] => :chunk3_spare_misc_pad_to_core
  port :trigin => [:chunk3, :trigin_in]
  port [:chunk3, :trigin_out] => :trigin_out
  port [:chunk3, :trigin_oe] => :trigin_oe
  port [:chunk3, :trigin_invalid] => :trigin_invalid
  port [:chunk3, :io_trigin] => :io_trigin
  port [:chunk3, :io_tms] => :io_tms
  port [:chunk3, :io_vreg_selbg_l] => :io_vreg_selbg_l
  port :rclk => [:chunk3, :clk]
  port :vss => [:chunk3, :ckd]
  port :hstl_vref => [:chunk3, :vref]
  port :vddo => [:chunk3, :vddo]
  port :vdd => [:chunk3, :rst_val_up]
  port :tms => [:chunk3, :tms_in]
  port [:chunk3, :tms_out] => :tms_out
  port [:chunk3, :tms_oe] => :tms_oe
  port [:chunk3, :tms_invalid] => :tms_invalid
  port :chunk3_obsel => [:chunk3, :obsel]
  port :vss => [:chunk3, :sel_bypass]
  port :net287 => [:chunk3, :mode_ctl]
  port :vdd => [:chunk3, :rst_val_dn]
  port :net412 => [:chunk3, :bsi]
  port :net285 => [:chunk3, :clock_dr]
  port :net286 => [:chunk3, :shift_dr]
  port :net288 => [:chunk3, :hiz_l]
  port :net284 => [:chunk3, :update_dr]
  port :vdd => [:chunk3, :rst_io_l]
  port :vdd => [:chunk3, :por_l]
  port :net282 => [:chunk3, :se]
  port :chunk2_so => [:chunk3, :si]
  port :net283 => [:chunk3, :reset_l]
  port [:chunk3, :so] => :net413
  port [:chunk3, :bso] => :chunk3_bso
  port :hstl_vref => [:chunk3, :hstl_vref]
  port :vreg_selbg_l => [:chunk3, :vreg_selbg_l_in]
  port [:chunk3, :vreg_selbg_l_out] => :vreg_selbg_l_out
  port [:chunk3, :vreg_selbg_l_oe] => :vreg_selbg_l_oe
  port [:chunk3, :vreg_selbg_l_invalid] => :vreg_selbg_l_invalid
  port :chunk3_spare_misc_padoe => [:chunk3, :spare_misc_padoe]

  instance :bso_buf, BwU1Buf30x
  port [:bso_buf, :z] => :pad_misc_bso
  port :net0254 => [:bso_buf, :a]

  instance :chunk5, BwIoMiscChunk5
  port :rclk => [:chunk5, :clk]
  port :vss => [:chunk5, :sel_bypass]
  port :chunk5_spare_misc_pad_in => [:chunk5, :spare_misc_pad_in]
  port [:chunk5, :spare_misc_pad_out] => :chunk5_spare_misc_pad_out
  port [:chunk5, :spare_misc_pad_oe] => :chunk5_spare_misc_pad_oe
  port [:chunk5, :spare_misc_pad_invalid] => :chunk5_spare_misc_pad_invalid
  port :chunk5_spare_misc_paddata => [:chunk5, :spare_misc_paddata]
  port :chunk5_obsel => [:chunk5, :obsel]
  port :io_tdo_en => [:chunk5, :io_tdo_en]
  port :vss => [:chunk5, :ckd]
  port :hstl_vref => [:chunk5, :vref]
  port :vddo => [:chunk5, :vddo]
  port :io_tdo => [:chunk5, :io_tdo]
  port :vdd => [:chunk5, :rst_val_up]
  port [:chunk5, :io_tdi] => :io_tdi
  port :net301 => [:chunk5, :mode_ctl]
  port :vdd => [:chunk5, :rst_val_dn]
  port [:chunk5, :io_trst_l] => :io_trst_l
  port :pad_misc_bsi => [:chunk5, :bsi]
  port [:chunk5, :io_tck] => :io_tck
  port :net299 => [:chunk5, :clock_dr]
  port :tck => [:chunk5, :tck_in]
  port [:chunk5, :tck_out] => :tck_out
  port [:chunk5, :tck_oe] => :tck_oe
  port [:chunk5, :tck_invalid] => :tck_invalid
  port :net300 => [:chunk5, :shift_dr]
  port :trst_l => [:chunk5, :trst_l_in]
  port [:chunk5, :trst_l_out] => :trst_l_out
  port [:chunk5, :trst_l_oe] => :trst_l_oe
  port [:chunk5, :trst_l_invalid] => :trst_l_invalid
  port :net302 => [:chunk5, :hiz_l]
  port :tdi => [:chunk5, :tdi_in]
  port [:chunk5, :tdi_out] => :tdi_out
  port [:chunk5, :tdi_oe] => :tdi_oe
  port [:chunk5, :tdi_invalid] => :tdi_invalid
  port :net298 => [:chunk5, :update_dr]
  port :vdd => [:chunk5, :rst_io_l]
  port :vdd => [:chunk5, :por_l]
  port :tdo => [:chunk5, :tdo_in]
  port [:chunk5, :tdo_out] => :tdo_out
  port [:chunk5, :tdo_oe] => :tdo_oe
  port [:chunk5, :tdo_invalid] => :tdo_invalid
  port :net296 => [:chunk5, :se]
  port :net413 => [:chunk5, :si]
  port :net297 => [:chunk5, :reset_l]
  port [:chunk5, :so] => :chunk5_so
  port [:chunk5, :bso] => :net412
  port :chunk5_spare_misc_padoe => [:chunk5, :spare_misc_padoe]
  port [:chunk5, :spare_misc_pad_to_core] => :chunk5_spare_misc_pad_to_core

  instance :chunk6, BwIoMiscChunk6
  port [:chunk6, :io_pmi] => :io_pmi
  port :pcm_misc_oe => [:chunk6, :pcm_misc_oe]
  port :vddo => [:chunk6, :vddo]
  port :pmo => [:chunk6, :pmo_in]
  port [:chunk6, :pmo_out] => :pmo_out
  port [:chunk6, :pmo_oe] => :pmo_oe
  port [:chunk6, :pmo_invalid] => :pmo_invalid
  port :io_pmo => [:chunk6, :io_pmo]
  port :vdd => [:chunk6, :por_l]
  port :pmi => [:chunk6, :pmi_in]
  port [:chunk6, :pmi_out] => :pmi_out
  port [:chunk6, :pmi_oe] => :pmi_oe
  port [:chunk6, :pmi_invalid] => :pmi_invalid

  behavior do
    spare_misc_pad <= spare_misc_pad_in
    tdi <= tdi_in
    spare_misc_pin <= spare_misc_pin_in
    burnin <= burnin_in
    vreg_selbg_l <= vreg_selbg_l_in
    tck2 <= tck2_in
    ssi_miso <= ssi_miso_in
    ssi_mosi <= ssi_mosi_in
    temp_trig <= temp_trig_in
    ext_int_l <= ext_int_l_in
    pmi <= pmi_in
    pll_char_in <= pll_char_in_in
    clk_stretch <= clk_stretch_in
    pwron_rst_l <= pwron_rst_l_in
    test_mode <= test_mode_in
    pmo <= pmo_in
    pgrm_en <= pgrm_en_in
    hstl_vref <= hstl_vref_in
    tms <= tms_in
    tck <= tck_in
    tdo <= tdo_in
    trst_l <= trst_l_in
    ssi_sck <= ssi_sck_in
    trigin <= trigin_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    hstl_vref_dummy_cbu <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
    hstl_vref_dummy_cbd <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
    chunk1_obsel <= cat(vss, vss)
    chunk2_obsel <= cat(vss, vss)
    chunk3_spare_misc_pad_in <= spare_misc_pad[0]
    chunk3_spare_misc_paddata <= spare_misc_paddata[0]
    chunk3_obsel <= cat(vss, vss)
    chunk3_spare_misc_padoe <= spare_misc_padoe[0]
    chunk5_spare_misc_pad_in <= spare_misc_pad[2..1]
    chunk5_spare_misc_paddata <= spare_misc_paddata[2..1]
    chunk5_obsel <= cat(vss, vss)
    chunk5_spare_misc_padoe <= spare_misc_padoe[2..1]
    spare_misc_pad_out <= cat(chunk5_spare_misc_pad_out, chunk3_spare_misc_pad_out)
    spare_misc_pad_oe <= cat(chunk5_spare_misc_pad_oe, chunk3_spare_misc_pad_oe)
    spare_misc_pad_invalid <= cat(chunk5_spare_misc_pad_invalid, chunk3_spare_misc_pad_invalid)
    spare_misc_pad_to_core <= cat(chunk5_spare_misc_pad_to_core, chunk3_spare_misc_pad_to_core)
  end
end

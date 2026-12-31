# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_lut.v:2 (fixed configuration)
class NvNvdlaCdpDpLut < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_lut"
  end

  input :nvdla_core_clk
  input :nvdla_core_clk_orig
  input :nvdla_core_rstn
  input :dp2lut_X_entry_0, width: 10
  input :dp2lut_Xinfo_0, width: 18
  input :dp2lut_Y_entry_0, width: 10
  input :dp2lut_Yinfo_0, width: 18
  input :dp2lut_pvld
  input :lut2intp_prdy
  input :reg2dp_lut_access_type
  input :reg2dp_lut_addr, width: 10
  input :reg2dp_lut_data, width: 16
  input :reg2dp_lut_data_trigger
  input :reg2dp_lut_hybrid_priority
  input :reg2dp_lut_oflow_priority
  input :reg2dp_lut_table_id
  input :reg2dp_lut_uflow_priority
  output :dp2lut_prdy
  output :dp2reg_lut_data, width: 16
  output :lut2intp_X_data_00, width: 32
  output :lut2intp_X_data_00_17b, width: 17
  output :lut2intp_X_data_01, width: 32
  output :lut2intp_X_info_0, width: 20
  output :lut2intp_X_sel
  output :lut2intp_Y_sel
  output :lut2intp_pvld

  wire :density_out, width: 16
  wire :density_reg0, width: 16
  wire :density_reg1, width: 16
  wire :density_reg2, width: 16
  wire :density_reg3, width: 16
  wire :density_reg4, width: 16
  wire :density_reg5, width: 16
  wire :density_reg6, width: 16
  wire :density_reg7, width: 16
  wire :density_reg8, width: 16
  wire :density_reg9, width: 16
  wire :density_reg10, width: 16
  wire :density_reg11, width: 16
  wire :density_reg12, width: 16
  wire :density_reg13, width: 16
  wire :density_reg14, width: 16
  wire :density_reg15, width: 16
  wire :density_reg16, width: 16
  wire :density_reg17, width: 16
  wire :density_reg18, width: 16
  wire :density_reg19, width: 16
  wire :density_reg20, width: 16
  wire :density_reg21, width: 16
  wire :density_reg22, width: 16
  wire :density_reg23, width: 16
  wire :density_reg24, width: 16
  wire :density_reg25, width: 16
  wire :density_reg26, width: 16
  wire :density_reg27, width: 16
  wire :density_reg28, width: 16
  wire :density_reg29, width: 16
  wire :density_reg30, width: 16
  wire :density_reg31, width: 16
  wire :density_reg32, width: 16
  wire :density_reg33, width: 16
  wire :density_reg34, width: 16
  wire :density_reg35, width: 16
  wire :density_reg36, width: 16
  wire :density_reg37, width: 16
  wire :density_reg38, width: 16
  wire :density_reg39, width: 16
  wire :density_reg40, width: 16
  wire :density_reg41, width: 16
  wire :density_reg42, width: 16
  wire :density_reg43, width: 16
  wire :density_reg44, width: 16
  wire :density_reg45, width: 16
  wire :density_reg46, width: 16
  wire :density_reg47, width: 16
  wire :density_reg48, width: 16
  wire :density_reg49, width: 16
  wire :density_reg50, width: 16
  wire :density_reg51, width: 16
  wire :density_reg52, width: 16
  wire :density_reg53, width: 16
  wire :density_reg54, width: 16
  wire :density_reg55, width: 16
  wire :density_reg56, width: 16
  wire :density_reg57, width: 16
  wire :density_reg58, width: 16
  wire :density_reg59, width: 16
  wire :density_reg60, width: 16
  wire :density_reg61, width: 16
  wire :density_reg62, width: 16
  wire :density_reg63, width: 16
  wire :density_reg64, width: 16
  wire :density_reg65, width: 16
  wire :density_reg66, width: 16
  wire :density_reg67, width: 16
  wire :density_reg68, width: 16
  wire :density_reg69, width: 16
  wire :density_reg70, width: 16
  wire :density_reg71, width: 16
  wire :density_reg72, width: 16
  wire :density_reg73, width: 16
  wire :density_reg74, width: 16
  wire :density_reg75, width: 16
  wire :density_reg76, width: 16
  wire :density_reg77, width: 16
  wire :density_reg78, width: 16
  wire :density_reg79, width: 16
  wire :density_reg80, width: 16
  wire :density_reg81, width: 16
  wire :density_reg82, width: 16
  wire :density_reg83, width: 16
  wire :density_reg84, width: 16
  wire :density_reg85, width: 16
  wire :density_reg86, width: 16
  wire :density_reg87, width: 16
  wire :density_reg88, width: 16
  wire :density_reg89, width: 16
  wire :density_reg90, width: 16
  wire :density_reg91, width: 16
  wire :density_reg92, width: 16
  wire :density_reg93, width: 16
  wire :density_reg94, width: 16
  wire :density_reg95, width: 16
  wire :density_reg96, width: 16
  wire :density_reg97, width: 16
  wire :density_reg98, width: 16
  wire :density_reg99, width: 16
  wire :density_reg100, width: 16
  wire :density_reg101, width: 16
  wire :density_reg102, width: 16
  wire :density_reg103, width: 16
  wire :density_reg104, width: 16
  wire :density_reg105, width: 16
  wire :density_reg106, width: 16
  wire :density_reg107, width: 16
  wire :density_reg108, width: 16
  wire :density_reg109, width: 16
  wire :density_reg110, width: 16
  wire :density_reg111, width: 16
  wire :density_reg112, width: 16
  wire :density_reg113, width: 16
  wire :density_reg114, width: 16
  wire :density_reg115, width: 16
  wire :density_reg116, width: 16
  wire :density_reg117, width: 16
  wire :density_reg118, width: 16
  wire :density_reg119, width: 16
  wire :density_reg120, width: 16
  wire :density_reg121, width: 16
  wire :density_reg122, width: 16
  wire :density_reg123, width: 16
  wire :density_reg124, width: 16
  wire :density_reg125, width: 16
  wire :density_reg126, width: 16
  wire :density_reg127, width: 16
  wire :density_reg128, width: 16
  wire :density_reg129, width: 16
  wire :density_reg130, width: 16
  wire :density_reg131, width: 16
  wire :density_reg132, width: 16
  wire :density_reg133, width: 16
  wire :density_reg134, width: 16
  wire :density_reg135, width: 16
  wire :density_reg136, width: 16
  wire :density_reg137, width: 16
  wire :density_reg138, width: 16
  wire :density_reg139, width: 16
  wire :density_reg140, width: 16
  wire :density_reg141, width: 16
  wire :density_reg142, width: 16
  wire :density_reg143, width: 16
  wire :density_reg144, width: 16
  wire :density_reg145, width: 16
  wire :density_reg146, width: 16
  wire :density_reg147, width: 16
  wire :density_reg148, width: 16
  wire :density_reg149, width: 16
  wire :density_reg150, width: 16
  wire :density_reg151, width: 16
  wire :density_reg152, width: 16
  wire :density_reg153, width: 16
  wire :density_reg154, width: 16
  wire :density_reg155, width: 16
  wire :density_reg156, width: 16
  wire :density_reg157, width: 16
  wire :density_reg158, width: 16
  wire :density_reg159, width: 16
  wire :density_reg160, width: 16
  wire :density_reg161, width: 16
  wire :density_reg162, width: 16
  wire :density_reg163, width: 16
  wire :density_reg164, width: 16
  wire :density_reg165, width: 16
  wire :density_reg166, width: 16
  wire :density_reg167, width: 16
  wire :density_reg168, width: 16
  wire :density_reg169, width: 16
  wire :density_reg170, width: 16
  wire :density_reg171, width: 16
  wire :density_reg172, width: 16
  wire :density_reg173, width: 16
  wire :density_reg174, width: 16
  wire :density_reg175, width: 16
  wire :density_reg176, width: 16
  wire :density_reg177, width: 16
  wire :density_reg178, width: 16
  wire :density_reg179, width: 16
  wire :density_reg180, width: 16
  wire :density_reg181, width: 16
  wire :density_reg182, width: 16
  wire :density_reg183, width: 16
  wire :density_reg184, width: 16
  wire :density_reg185, width: 16
  wire :density_reg186, width: 16
  wire :density_reg187, width: 16
  wire :density_reg188, width: 16
  wire :density_reg189, width: 16
  wire :density_reg190, width: 16
  wire :density_reg191, width: 16
  wire :density_reg192, width: 16
  wire :density_reg193, width: 16
  wire :density_reg194, width: 16
  wire :density_reg195, width: 16
  wire :density_reg196, width: 16
  wire :density_reg197, width: 16
  wire :density_reg198, width: 16
  wire :density_reg199, width: 16
  wire :density_reg200, width: 16
  wire :density_reg201, width: 16
  wire :density_reg202, width: 16
  wire :density_reg203, width: 16
  wire :density_reg204, width: 16
  wire :density_reg205, width: 16
  wire :density_reg206, width: 16
  wire :density_reg207, width: 16
  wire :density_reg208, width: 16
  wire :density_reg209, width: 16
  wire :density_reg210, width: 16
  wire :density_reg211, width: 16
  wire :density_reg212, width: 16
  wire :density_reg213, width: 16
  wire :density_reg214, width: 16
  wire :density_reg215, width: 16
  wire :density_reg216, width: 16
  wire :density_reg217, width: 16
  wire :density_reg218, width: 16
  wire :density_reg219, width: 16
  wire :density_reg220, width: 16
  wire :density_reg221, width: 16
  wire :density_reg222, width: 16
  wire :density_reg223, width: 16
  wire :density_reg224, width: 16
  wire :density_reg225, width: 16
  wire :density_reg226, width: 16
  wire :density_reg227, width: 16
  wire :density_reg228, width: 16
  wire :density_reg229, width: 16
  wire :density_reg230, width: 16
  wire :density_reg231, width: 16
  wire :density_reg232, width: 16
  wire :density_reg233, width: 16
  wire :density_reg234, width: 16
  wire :density_reg235, width: 16
  wire :density_reg236, width: 16
  wire :density_reg237, width: 16
  wire :density_reg238, width: 16
  wire :density_reg239, width: 16
  wire :density_reg240, width: 16
  wire :density_reg241, width: 16
  wire :density_reg242, width: 16
  wire :density_reg243, width: 16
  wire :density_reg244, width: 16
  wire :density_reg245, width: 16
  wire :density_reg246, width: 16
  wire :density_reg247, width: 16
  wire :density_reg248, width: 16
  wire :density_reg249, width: 16
  wire :density_reg250, width: 16
  wire :density_reg251, width: 16
  wire :density_reg252, width: 16
  wire :density_reg253, width: 16
  wire :density_reg254, width: 16
  wire :density_reg255, width: 16
  wire :density_reg256, width: 16
  wire :lutX_sel
  wire :lutY_sel
  wire :lut_X_data_00, width: 16
  wire :lut_X_data_01, width: 16
  wire :lut_X_info_0, width: 18
  wire :lut_Y_data_00, width: 16
  wire :lut_Y_data_01, width: 16
  wire :lut_Y_info_0, width: 18
  wire :lut_X_sel
  wire :lut_Y_sel
  wire :raw_out, width: 16
  wire :raw_reg0, width: 16
  wire :raw_reg1, width: 16
  wire :raw_reg2, width: 16
  wire :raw_reg3, width: 16
  wire :raw_reg4, width: 16
  wire :raw_reg5, width: 16
  wire :raw_reg6, width: 16
  wire :raw_reg7, width: 16
  wire :raw_reg8, width: 16
  wire :raw_reg9, width: 16
  wire :raw_reg10, width: 16
  wire :raw_reg11, width: 16
  wire :raw_reg12, width: 16
  wire :raw_reg13, width: 16
  wire :raw_reg14, width: 16
  wire :raw_reg15, width: 16
  wire :raw_reg16, width: 16
  wire :raw_reg17, width: 16
  wire :raw_reg18, width: 16
  wire :raw_reg19, width: 16
  wire :raw_reg20, width: 16
  wire :raw_reg21, width: 16
  wire :raw_reg22, width: 16
  wire :raw_reg23, width: 16
  wire :raw_reg24, width: 16
  wire :raw_reg25, width: 16
  wire :raw_reg26, width: 16
  wire :raw_reg27, width: 16
  wire :raw_reg28, width: 16
  wire :raw_reg29, width: 16
  wire :raw_reg30, width: 16
  wire :raw_reg31, width: 16
  wire :raw_reg32, width: 16
  wire :raw_reg33, width: 16
  wire :raw_reg34, width: 16
  wire :raw_reg35, width: 16
  wire :raw_reg36, width: 16
  wire :raw_reg37, width: 16
  wire :raw_reg38, width: 16
  wire :raw_reg39, width: 16
  wire :raw_reg40, width: 16
  wire :raw_reg41, width: 16
  wire :raw_reg42, width: 16
  wire :raw_reg43, width: 16
  wire :raw_reg44, width: 16
  wire :raw_reg45, width: 16
  wire :raw_reg46, width: 16
  wire :raw_reg47, width: 16
  wire :raw_reg48, width: 16
  wire :raw_reg49, width: 16
  wire :raw_reg50, width: 16
  wire :raw_reg51, width: 16
  wire :raw_reg52, width: 16
  wire :raw_reg53, width: 16
  wire :raw_reg54, width: 16
  wire :raw_reg55, width: 16
  wire :raw_reg56, width: 16
  wire :raw_reg57, width: 16
  wire :raw_reg58, width: 16
  wire :raw_reg59, width: 16
  wire :raw_reg60, width: 16
  wire :raw_reg61, width: 16
  wire :raw_reg62, width: 16
  wire :raw_reg63, width: 16
  wire :raw_reg64, width: 16
  wire :both_hybrid_sel
  wire :both_of_sel
  wire :both_uf_sel
  wire :dp2lut_prdy_f
  wire :load_din
  wire :lutX_data_00, width: 16
  wire :lutX_data_01, width: 16
  wire :lutX_info_0, width: 16
  wire :lut_X_dat_00, width: 32
  wire :lut_X_dat_00_fp17, width: 17
  wire :lut_X_dat_01, width: 32
  wire :lut_wr_en
  wire :raw_select

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg0: 0 } do
    raw_reg0 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(0, width: 32)), reg2dp_lut_data, raw_reg0), raw_reg0)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg1: 0 } do
    raw_reg1 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(1, width: 32)), reg2dp_lut_data, raw_reg1), raw_reg1)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg2: 0 } do
    raw_reg2 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(2, width: 32)), reg2dp_lut_data, raw_reg2), raw_reg2)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg3: 0 } do
    raw_reg3 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(3, width: 32)), reg2dp_lut_data, raw_reg3), raw_reg3)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg4: 0 } do
    raw_reg4 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(4, width: 32)), reg2dp_lut_data, raw_reg4), raw_reg4)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg5: 0 } do
    raw_reg5 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(5, width: 32)), reg2dp_lut_data, raw_reg5), raw_reg5)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg6: 0 } do
    raw_reg6 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(6, width: 32)), reg2dp_lut_data, raw_reg6), raw_reg6)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg7: 0 } do
    raw_reg7 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(7, width: 32)), reg2dp_lut_data, raw_reg7), raw_reg7)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg8: 0 } do
    raw_reg8 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(8, width: 32)), reg2dp_lut_data, raw_reg8), raw_reg8)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg9: 0 } do
    raw_reg9 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(9, width: 32)), reg2dp_lut_data, raw_reg9), raw_reg9)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg10: 0 } do
    raw_reg10 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(10, width: 32)), reg2dp_lut_data, raw_reg10), raw_reg10)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg11: 0 } do
    raw_reg11 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(11, width: 32)), reg2dp_lut_data, raw_reg11), raw_reg11)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg12: 0 } do
    raw_reg12 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(12, width: 32)), reg2dp_lut_data, raw_reg12), raw_reg12)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg13: 0 } do
    raw_reg13 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(13, width: 32)), reg2dp_lut_data, raw_reg13), raw_reg13)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg14: 0 } do
    raw_reg14 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(14, width: 32)), reg2dp_lut_data, raw_reg14), raw_reg14)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg15: 0 } do
    raw_reg15 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(15, width: 32)), reg2dp_lut_data, raw_reg15), raw_reg15)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg16: 0 } do
    raw_reg16 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(16, width: 32)), reg2dp_lut_data, raw_reg16), raw_reg16)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg17: 0 } do
    raw_reg17 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(17, width: 32)), reg2dp_lut_data, raw_reg17), raw_reg17)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg18: 0 } do
    raw_reg18 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(18, width: 32)), reg2dp_lut_data, raw_reg18), raw_reg18)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg19: 0 } do
    raw_reg19 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(19, width: 32)), reg2dp_lut_data, raw_reg19), raw_reg19)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg20: 0 } do
    raw_reg20 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(20, width: 32)), reg2dp_lut_data, raw_reg20), raw_reg20)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg21: 0 } do
    raw_reg21 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(21, width: 32)), reg2dp_lut_data, raw_reg21), raw_reg21)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg22: 0 } do
    raw_reg22 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(22, width: 32)), reg2dp_lut_data, raw_reg22), raw_reg22)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg23: 0 } do
    raw_reg23 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(23, width: 32)), reg2dp_lut_data, raw_reg23), raw_reg23)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg24: 0 } do
    raw_reg24 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(24, width: 32)), reg2dp_lut_data, raw_reg24), raw_reg24)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg25: 0 } do
    raw_reg25 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(25, width: 32)), reg2dp_lut_data, raw_reg25), raw_reg25)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg26: 0 } do
    raw_reg26 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(26, width: 32)), reg2dp_lut_data, raw_reg26), raw_reg26)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg27: 0 } do
    raw_reg27 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(27, width: 32)), reg2dp_lut_data, raw_reg27), raw_reg27)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg28: 0 } do
    raw_reg28 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(28, width: 32)), reg2dp_lut_data, raw_reg28), raw_reg28)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg29: 0 } do
    raw_reg29 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(29, width: 32)), reg2dp_lut_data, raw_reg29), raw_reg29)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg30: 0 } do
    raw_reg30 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(30, width: 32)), reg2dp_lut_data, raw_reg30), raw_reg30)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg31: 0 } do
    raw_reg31 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(31, width: 32)), reg2dp_lut_data, raw_reg31), raw_reg31)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg32: 0 } do
    raw_reg32 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(32, width: 32)), reg2dp_lut_data, raw_reg32), raw_reg32)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg33: 0 } do
    raw_reg33 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(33, width: 32)), reg2dp_lut_data, raw_reg33), raw_reg33)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg34: 0 } do
    raw_reg34 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(34, width: 32)), reg2dp_lut_data, raw_reg34), raw_reg34)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg35: 0 } do
    raw_reg35 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(35, width: 32)), reg2dp_lut_data, raw_reg35), raw_reg35)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg36: 0 } do
    raw_reg36 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(36, width: 32)), reg2dp_lut_data, raw_reg36), raw_reg36)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg37: 0 } do
    raw_reg37 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(37, width: 32)), reg2dp_lut_data, raw_reg37), raw_reg37)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg38: 0 } do
    raw_reg38 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(38, width: 32)), reg2dp_lut_data, raw_reg38), raw_reg38)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg39: 0 } do
    raw_reg39 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(39, width: 32)), reg2dp_lut_data, raw_reg39), raw_reg39)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg40: 0 } do
    raw_reg40 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(40, width: 32)), reg2dp_lut_data, raw_reg40), raw_reg40)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg41: 0 } do
    raw_reg41 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(41, width: 32)), reg2dp_lut_data, raw_reg41), raw_reg41)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg42: 0 } do
    raw_reg42 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(42, width: 32)), reg2dp_lut_data, raw_reg42), raw_reg42)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg43: 0 } do
    raw_reg43 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(43, width: 32)), reg2dp_lut_data, raw_reg43), raw_reg43)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg44: 0 } do
    raw_reg44 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(44, width: 32)), reg2dp_lut_data, raw_reg44), raw_reg44)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg45: 0 } do
    raw_reg45 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(45, width: 32)), reg2dp_lut_data, raw_reg45), raw_reg45)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg46: 0 } do
    raw_reg46 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(46, width: 32)), reg2dp_lut_data, raw_reg46), raw_reg46)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg47: 0 } do
    raw_reg47 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(47, width: 32)), reg2dp_lut_data, raw_reg47), raw_reg47)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg48: 0 } do
    raw_reg48 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(48, width: 32)), reg2dp_lut_data, raw_reg48), raw_reg48)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg49: 0 } do
    raw_reg49 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(49, width: 32)), reg2dp_lut_data, raw_reg49), raw_reg49)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg50: 0 } do
    raw_reg50 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(50, width: 32)), reg2dp_lut_data, raw_reg50), raw_reg50)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg51: 0 } do
    raw_reg51 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(51, width: 32)), reg2dp_lut_data, raw_reg51), raw_reg51)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg52: 0 } do
    raw_reg52 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(52, width: 32)), reg2dp_lut_data, raw_reg52), raw_reg52)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg53: 0 } do
    raw_reg53 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(53, width: 32)), reg2dp_lut_data, raw_reg53), raw_reg53)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg54: 0 } do
    raw_reg54 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(54, width: 32)), reg2dp_lut_data, raw_reg54), raw_reg54)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg55: 0 } do
    raw_reg55 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(55, width: 32)), reg2dp_lut_data, raw_reg55), raw_reg55)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg56: 0 } do
    raw_reg56 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(56, width: 32)), reg2dp_lut_data, raw_reg56), raw_reg56)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg57: 0 } do
    raw_reg57 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(57, width: 32)), reg2dp_lut_data, raw_reg57), raw_reg57)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg58: 0 } do
    raw_reg58 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(58, width: 32)), reg2dp_lut_data, raw_reg58), raw_reg58)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg59: 0 } do
    raw_reg59 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(59, width: 32)), reg2dp_lut_data, raw_reg59), raw_reg59)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg60: 0 } do
    raw_reg60 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(60, width: 32)), reg2dp_lut_data, raw_reg60), raw_reg60)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg61: 0 } do
    raw_reg61 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(61, width: 32)), reg2dp_lut_data, raw_reg61), raw_reg61)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg62: 0 } do
    raw_reg62 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(62, width: 32)), reg2dp_lut_data, raw_reg62), raw_reg62)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg63: 0 } do
    raw_reg63 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(63, width: 32)), reg2dp_lut_data, raw_reg63), raw_reg63)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_reg64: 0 } do
    raw_reg64 <= mux((lut_wr_en & raw_select), mux((reg2dp_lut_addr.resize(32) == lit(64, width: 32)), reg2dp_lut_data, raw_reg64), raw_reg64)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg0: 0 } do
    density_reg0 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(0, width: 32)), reg2dp_lut_data, density_reg0), density_reg0)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg1: 0 } do
    density_reg1 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(1, width: 32)), reg2dp_lut_data, density_reg1), density_reg1)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg2: 0 } do
    density_reg2 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(2, width: 32)), reg2dp_lut_data, density_reg2), density_reg2)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg3: 0 } do
    density_reg3 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(3, width: 32)), reg2dp_lut_data, density_reg3), density_reg3)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg4: 0 } do
    density_reg4 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(4, width: 32)), reg2dp_lut_data, density_reg4), density_reg4)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg5: 0 } do
    density_reg5 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(5, width: 32)), reg2dp_lut_data, density_reg5), density_reg5)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg6: 0 } do
    density_reg6 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(6, width: 32)), reg2dp_lut_data, density_reg6), density_reg6)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg7: 0 } do
    density_reg7 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(7, width: 32)), reg2dp_lut_data, density_reg7), density_reg7)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg8: 0 } do
    density_reg8 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(8, width: 32)), reg2dp_lut_data, density_reg8), density_reg8)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg9: 0 } do
    density_reg9 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(9, width: 32)), reg2dp_lut_data, density_reg9), density_reg9)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg10: 0 } do
    density_reg10 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(10, width: 32)), reg2dp_lut_data, density_reg10), density_reg10)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg11: 0 } do
    density_reg11 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(11, width: 32)), reg2dp_lut_data, density_reg11), density_reg11)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg12: 0 } do
    density_reg12 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(12, width: 32)), reg2dp_lut_data, density_reg12), density_reg12)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg13: 0 } do
    density_reg13 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(13, width: 32)), reg2dp_lut_data, density_reg13), density_reg13)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg14: 0 } do
    density_reg14 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(14, width: 32)), reg2dp_lut_data, density_reg14), density_reg14)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg15: 0 } do
    density_reg15 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(15, width: 32)), reg2dp_lut_data, density_reg15), density_reg15)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg16: 0 } do
    density_reg16 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(16, width: 32)), reg2dp_lut_data, density_reg16), density_reg16)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg17: 0 } do
    density_reg17 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(17, width: 32)), reg2dp_lut_data, density_reg17), density_reg17)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg18: 0 } do
    density_reg18 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(18, width: 32)), reg2dp_lut_data, density_reg18), density_reg18)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg19: 0 } do
    density_reg19 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(19, width: 32)), reg2dp_lut_data, density_reg19), density_reg19)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg20: 0 } do
    density_reg20 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(20, width: 32)), reg2dp_lut_data, density_reg20), density_reg20)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg21: 0 } do
    density_reg21 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(21, width: 32)), reg2dp_lut_data, density_reg21), density_reg21)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg22: 0 } do
    density_reg22 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(22, width: 32)), reg2dp_lut_data, density_reg22), density_reg22)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg23: 0 } do
    density_reg23 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(23, width: 32)), reg2dp_lut_data, density_reg23), density_reg23)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg24: 0 } do
    density_reg24 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(24, width: 32)), reg2dp_lut_data, density_reg24), density_reg24)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg25: 0 } do
    density_reg25 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(25, width: 32)), reg2dp_lut_data, density_reg25), density_reg25)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg26: 0 } do
    density_reg26 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(26, width: 32)), reg2dp_lut_data, density_reg26), density_reg26)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg27: 0 } do
    density_reg27 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(27, width: 32)), reg2dp_lut_data, density_reg27), density_reg27)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg28: 0 } do
    density_reg28 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(28, width: 32)), reg2dp_lut_data, density_reg28), density_reg28)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg29: 0 } do
    density_reg29 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(29, width: 32)), reg2dp_lut_data, density_reg29), density_reg29)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg30: 0 } do
    density_reg30 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(30, width: 32)), reg2dp_lut_data, density_reg30), density_reg30)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg31: 0 } do
    density_reg31 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(31, width: 32)), reg2dp_lut_data, density_reg31), density_reg31)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg32: 0 } do
    density_reg32 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(32, width: 32)), reg2dp_lut_data, density_reg32), density_reg32)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg33: 0 } do
    density_reg33 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(33, width: 32)), reg2dp_lut_data, density_reg33), density_reg33)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg34: 0 } do
    density_reg34 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(34, width: 32)), reg2dp_lut_data, density_reg34), density_reg34)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg35: 0 } do
    density_reg35 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(35, width: 32)), reg2dp_lut_data, density_reg35), density_reg35)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg36: 0 } do
    density_reg36 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(36, width: 32)), reg2dp_lut_data, density_reg36), density_reg36)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg37: 0 } do
    density_reg37 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(37, width: 32)), reg2dp_lut_data, density_reg37), density_reg37)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg38: 0 } do
    density_reg38 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(38, width: 32)), reg2dp_lut_data, density_reg38), density_reg38)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg39: 0 } do
    density_reg39 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(39, width: 32)), reg2dp_lut_data, density_reg39), density_reg39)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg40: 0 } do
    density_reg40 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(40, width: 32)), reg2dp_lut_data, density_reg40), density_reg40)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg41: 0 } do
    density_reg41 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(41, width: 32)), reg2dp_lut_data, density_reg41), density_reg41)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg42: 0 } do
    density_reg42 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(42, width: 32)), reg2dp_lut_data, density_reg42), density_reg42)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg43: 0 } do
    density_reg43 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(43, width: 32)), reg2dp_lut_data, density_reg43), density_reg43)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg44: 0 } do
    density_reg44 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(44, width: 32)), reg2dp_lut_data, density_reg44), density_reg44)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg45: 0 } do
    density_reg45 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(45, width: 32)), reg2dp_lut_data, density_reg45), density_reg45)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg46: 0 } do
    density_reg46 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(46, width: 32)), reg2dp_lut_data, density_reg46), density_reg46)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg47: 0 } do
    density_reg47 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(47, width: 32)), reg2dp_lut_data, density_reg47), density_reg47)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg48: 0 } do
    density_reg48 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(48, width: 32)), reg2dp_lut_data, density_reg48), density_reg48)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg49: 0 } do
    density_reg49 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(49, width: 32)), reg2dp_lut_data, density_reg49), density_reg49)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg50: 0 } do
    density_reg50 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(50, width: 32)), reg2dp_lut_data, density_reg50), density_reg50)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg51: 0 } do
    density_reg51 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(51, width: 32)), reg2dp_lut_data, density_reg51), density_reg51)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg52: 0 } do
    density_reg52 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(52, width: 32)), reg2dp_lut_data, density_reg52), density_reg52)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg53: 0 } do
    density_reg53 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(53, width: 32)), reg2dp_lut_data, density_reg53), density_reg53)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg54: 0 } do
    density_reg54 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(54, width: 32)), reg2dp_lut_data, density_reg54), density_reg54)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg55: 0 } do
    density_reg55 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(55, width: 32)), reg2dp_lut_data, density_reg55), density_reg55)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg56: 0 } do
    density_reg56 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(56, width: 32)), reg2dp_lut_data, density_reg56), density_reg56)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg57: 0 } do
    density_reg57 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(57, width: 32)), reg2dp_lut_data, density_reg57), density_reg57)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg58: 0 } do
    density_reg58 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(58, width: 32)), reg2dp_lut_data, density_reg58), density_reg58)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg59: 0 } do
    density_reg59 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(59, width: 32)), reg2dp_lut_data, density_reg59), density_reg59)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg60: 0 } do
    density_reg60 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(60, width: 32)), reg2dp_lut_data, density_reg60), density_reg60)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg61: 0 } do
    density_reg61 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(61, width: 32)), reg2dp_lut_data, density_reg61), density_reg61)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg62: 0 } do
    density_reg62 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(62, width: 32)), reg2dp_lut_data, density_reg62), density_reg62)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg63: 0 } do
    density_reg63 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(63, width: 32)), reg2dp_lut_data, density_reg63), density_reg63)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg64: 0 } do
    density_reg64 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(64, width: 32)), reg2dp_lut_data, density_reg64), density_reg64)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg65: 0 } do
    density_reg65 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(65, width: 32)), reg2dp_lut_data, density_reg65), density_reg65)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg66: 0 } do
    density_reg66 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(66, width: 32)), reg2dp_lut_data, density_reg66), density_reg66)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg67: 0 } do
    density_reg67 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(67, width: 32)), reg2dp_lut_data, density_reg67), density_reg67)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg68: 0 } do
    density_reg68 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(68, width: 32)), reg2dp_lut_data, density_reg68), density_reg68)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg69: 0 } do
    density_reg69 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(69, width: 32)), reg2dp_lut_data, density_reg69), density_reg69)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg70: 0 } do
    density_reg70 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(70, width: 32)), reg2dp_lut_data, density_reg70), density_reg70)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg71: 0 } do
    density_reg71 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(71, width: 32)), reg2dp_lut_data, density_reg71), density_reg71)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg72: 0 } do
    density_reg72 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(72, width: 32)), reg2dp_lut_data, density_reg72), density_reg72)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg73: 0 } do
    density_reg73 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(73, width: 32)), reg2dp_lut_data, density_reg73), density_reg73)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg74: 0 } do
    density_reg74 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(74, width: 32)), reg2dp_lut_data, density_reg74), density_reg74)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg75: 0 } do
    density_reg75 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(75, width: 32)), reg2dp_lut_data, density_reg75), density_reg75)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg76: 0 } do
    density_reg76 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(76, width: 32)), reg2dp_lut_data, density_reg76), density_reg76)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg77: 0 } do
    density_reg77 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(77, width: 32)), reg2dp_lut_data, density_reg77), density_reg77)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg78: 0 } do
    density_reg78 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(78, width: 32)), reg2dp_lut_data, density_reg78), density_reg78)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg79: 0 } do
    density_reg79 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(79, width: 32)), reg2dp_lut_data, density_reg79), density_reg79)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg80: 0 } do
    density_reg80 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(80, width: 32)), reg2dp_lut_data, density_reg80), density_reg80)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg81: 0 } do
    density_reg81 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(81, width: 32)), reg2dp_lut_data, density_reg81), density_reg81)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg82: 0 } do
    density_reg82 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(82, width: 32)), reg2dp_lut_data, density_reg82), density_reg82)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg83: 0 } do
    density_reg83 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(83, width: 32)), reg2dp_lut_data, density_reg83), density_reg83)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg84: 0 } do
    density_reg84 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(84, width: 32)), reg2dp_lut_data, density_reg84), density_reg84)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg85: 0 } do
    density_reg85 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(85, width: 32)), reg2dp_lut_data, density_reg85), density_reg85)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg86: 0 } do
    density_reg86 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(86, width: 32)), reg2dp_lut_data, density_reg86), density_reg86)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg87: 0 } do
    density_reg87 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(87, width: 32)), reg2dp_lut_data, density_reg87), density_reg87)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg88: 0 } do
    density_reg88 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(88, width: 32)), reg2dp_lut_data, density_reg88), density_reg88)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg89: 0 } do
    density_reg89 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(89, width: 32)), reg2dp_lut_data, density_reg89), density_reg89)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg90: 0 } do
    density_reg90 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(90, width: 32)), reg2dp_lut_data, density_reg90), density_reg90)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg91: 0 } do
    density_reg91 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(91, width: 32)), reg2dp_lut_data, density_reg91), density_reg91)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg92: 0 } do
    density_reg92 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(92, width: 32)), reg2dp_lut_data, density_reg92), density_reg92)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg93: 0 } do
    density_reg93 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(93, width: 32)), reg2dp_lut_data, density_reg93), density_reg93)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg94: 0 } do
    density_reg94 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(94, width: 32)), reg2dp_lut_data, density_reg94), density_reg94)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg95: 0 } do
    density_reg95 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(95, width: 32)), reg2dp_lut_data, density_reg95), density_reg95)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg96: 0 } do
    density_reg96 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(96, width: 32)), reg2dp_lut_data, density_reg96), density_reg96)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg97: 0 } do
    density_reg97 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(97, width: 32)), reg2dp_lut_data, density_reg97), density_reg97)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg98: 0 } do
    density_reg98 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(98, width: 32)), reg2dp_lut_data, density_reg98), density_reg98)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg99: 0 } do
    density_reg99 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(99, width: 32)), reg2dp_lut_data, density_reg99), density_reg99)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg100: 0 } do
    density_reg100 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(100, width: 32)), reg2dp_lut_data, density_reg100), density_reg100)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg101: 0 } do
    density_reg101 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(101, width: 32)), reg2dp_lut_data, density_reg101), density_reg101)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg102: 0 } do
    density_reg102 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(102, width: 32)), reg2dp_lut_data, density_reg102), density_reg102)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg103: 0 } do
    density_reg103 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(103, width: 32)), reg2dp_lut_data, density_reg103), density_reg103)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg104: 0 } do
    density_reg104 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(104, width: 32)), reg2dp_lut_data, density_reg104), density_reg104)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg105: 0 } do
    density_reg105 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(105, width: 32)), reg2dp_lut_data, density_reg105), density_reg105)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg106: 0 } do
    density_reg106 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(106, width: 32)), reg2dp_lut_data, density_reg106), density_reg106)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg107: 0 } do
    density_reg107 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(107, width: 32)), reg2dp_lut_data, density_reg107), density_reg107)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg108: 0 } do
    density_reg108 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(108, width: 32)), reg2dp_lut_data, density_reg108), density_reg108)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg109: 0 } do
    density_reg109 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(109, width: 32)), reg2dp_lut_data, density_reg109), density_reg109)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg110: 0 } do
    density_reg110 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(110, width: 32)), reg2dp_lut_data, density_reg110), density_reg110)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg111: 0 } do
    density_reg111 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(111, width: 32)), reg2dp_lut_data, density_reg111), density_reg111)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg112: 0 } do
    density_reg112 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(112, width: 32)), reg2dp_lut_data, density_reg112), density_reg112)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg113: 0 } do
    density_reg113 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(113, width: 32)), reg2dp_lut_data, density_reg113), density_reg113)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg114: 0 } do
    density_reg114 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(114, width: 32)), reg2dp_lut_data, density_reg114), density_reg114)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg115: 0 } do
    density_reg115 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(115, width: 32)), reg2dp_lut_data, density_reg115), density_reg115)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg116: 0 } do
    density_reg116 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(116, width: 32)), reg2dp_lut_data, density_reg116), density_reg116)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg117: 0 } do
    density_reg117 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(117, width: 32)), reg2dp_lut_data, density_reg117), density_reg117)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg118: 0 } do
    density_reg118 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(118, width: 32)), reg2dp_lut_data, density_reg118), density_reg118)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg119: 0 } do
    density_reg119 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(119, width: 32)), reg2dp_lut_data, density_reg119), density_reg119)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg120: 0 } do
    density_reg120 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(120, width: 32)), reg2dp_lut_data, density_reg120), density_reg120)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg121: 0 } do
    density_reg121 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(121, width: 32)), reg2dp_lut_data, density_reg121), density_reg121)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg122: 0 } do
    density_reg122 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(122, width: 32)), reg2dp_lut_data, density_reg122), density_reg122)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg123: 0 } do
    density_reg123 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(123, width: 32)), reg2dp_lut_data, density_reg123), density_reg123)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg124: 0 } do
    density_reg124 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(124, width: 32)), reg2dp_lut_data, density_reg124), density_reg124)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg125: 0 } do
    density_reg125 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(125, width: 32)), reg2dp_lut_data, density_reg125), density_reg125)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg126: 0 } do
    density_reg126 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(126, width: 32)), reg2dp_lut_data, density_reg126), density_reg126)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg127: 0 } do
    density_reg127 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(127, width: 32)), reg2dp_lut_data, density_reg127), density_reg127)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg128: 0 } do
    density_reg128 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(128, width: 32)), reg2dp_lut_data, density_reg128), density_reg128)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg129: 0 } do
    density_reg129 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(129, width: 32)), reg2dp_lut_data, density_reg129), density_reg129)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg130: 0 } do
    density_reg130 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(130, width: 32)), reg2dp_lut_data, density_reg130), density_reg130)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg131: 0 } do
    density_reg131 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(131, width: 32)), reg2dp_lut_data, density_reg131), density_reg131)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg132: 0 } do
    density_reg132 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(132, width: 32)), reg2dp_lut_data, density_reg132), density_reg132)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg133: 0 } do
    density_reg133 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(133, width: 32)), reg2dp_lut_data, density_reg133), density_reg133)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg134: 0 } do
    density_reg134 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(134, width: 32)), reg2dp_lut_data, density_reg134), density_reg134)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg135: 0 } do
    density_reg135 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(135, width: 32)), reg2dp_lut_data, density_reg135), density_reg135)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg136: 0 } do
    density_reg136 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(136, width: 32)), reg2dp_lut_data, density_reg136), density_reg136)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg137: 0 } do
    density_reg137 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(137, width: 32)), reg2dp_lut_data, density_reg137), density_reg137)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg138: 0 } do
    density_reg138 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(138, width: 32)), reg2dp_lut_data, density_reg138), density_reg138)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg139: 0 } do
    density_reg139 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(139, width: 32)), reg2dp_lut_data, density_reg139), density_reg139)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg140: 0 } do
    density_reg140 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(140, width: 32)), reg2dp_lut_data, density_reg140), density_reg140)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg141: 0 } do
    density_reg141 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(141, width: 32)), reg2dp_lut_data, density_reg141), density_reg141)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg142: 0 } do
    density_reg142 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(142, width: 32)), reg2dp_lut_data, density_reg142), density_reg142)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg143: 0 } do
    density_reg143 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(143, width: 32)), reg2dp_lut_data, density_reg143), density_reg143)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg144: 0 } do
    density_reg144 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(144, width: 32)), reg2dp_lut_data, density_reg144), density_reg144)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg145: 0 } do
    density_reg145 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(145, width: 32)), reg2dp_lut_data, density_reg145), density_reg145)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg146: 0 } do
    density_reg146 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(146, width: 32)), reg2dp_lut_data, density_reg146), density_reg146)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg147: 0 } do
    density_reg147 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(147, width: 32)), reg2dp_lut_data, density_reg147), density_reg147)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg148: 0 } do
    density_reg148 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(148, width: 32)), reg2dp_lut_data, density_reg148), density_reg148)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg149: 0 } do
    density_reg149 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(149, width: 32)), reg2dp_lut_data, density_reg149), density_reg149)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg150: 0 } do
    density_reg150 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(150, width: 32)), reg2dp_lut_data, density_reg150), density_reg150)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg151: 0 } do
    density_reg151 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(151, width: 32)), reg2dp_lut_data, density_reg151), density_reg151)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg152: 0 } do
    density_reg152 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(152, width: 32)), reg2dp_lut_data, density_reg152), density_reg152)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg153: 0 } do
    density_reg153 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(153, width: 32)), reg2dp_lut_data, density_reg153), density_reg153)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg154: 0 } do
    density_reg154 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(154, width: 32)), reg2dp_lut_data, density_reg154), density_reg154)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg155: 0 } do
    density_reg155 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(155, width: 32)), reg2dp_lut_data, density_reg155), density_reg155)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg156: 0 } do
    density_reg156 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(156, width: 32)), reg2dp_lut_data, density_reg156), density_reg156)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg157: 0 } do
    density_reg157 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(157, width: 32)), reg2dp_lut_data, density_reg157), density_reg157)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg158: 0 } do
    density_reg158 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(158, width: 32)), reg2dp_lut_data, density_reg158), density_reg158)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg159: 0 } do
    density_reg159 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(159, width: 32)), reg2dp_lut_data, density_reg159), density_reg159)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg160: 0 } do
    density_reg160 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(160, width: 32)), reg2dp_lut_data, density_reg160), density_reg160)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg161: 0 } do
    density_reg161 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(161, width: 32)), reg2dp_lut_data, density_reg161), density_reg161)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg162: 0 } do
    density_reg162 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(162, width: 32)), reg2dp_lut_data, density_reg162), density_reg162)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg163: 0 } do
    density_reg163 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(163, width: 32)), reg2dp_lut_data, density_reg163), density_reg163)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg164: 0 } do
    density_reg164 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(164, width: 32)), reg2dp_lut_data, density_reg164), density_reg164)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg165: 0 } do
    density_reg165 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(165, width: 32)), reg2dp_lut_data, density_reg165), density_reg165)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg166: 0 } do
    density_reg166 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(166, width: 32)), reg2dp_lut_data, density_reg166), density_reg166)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg167: 0 } do
    density_reg167 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(167, width: 32)), reg2dp_lut_data, density_reg167), density_reg167)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg168: 0 } do
    density_reg168 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(168, width: 32)), reg2dp_lut_data, density_reg168), density_reg168)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg169: 0 } do
    density_reg169 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(169, width: 32)), reg2dp_lut_data, density_reg169), density_reg169)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg170: 0 } do
    density_reg170 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(170, width: 32)), reg2dp_lut_data, density_reg170), density_reg170)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg171: 0 } do
    density_reg171 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(171, width: 32)), reg2dp_lut_data, density_reg171), density_reg171)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg172: 0 } do
    density_reg172 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(172, width: 32)), reg2dp_lut_data, density_reg172), density_reg172)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg173: 0 } do
    density_reg173 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(173, width: 32)), reg2dp_lut_data, density_reg173), density_reg173)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg174: 0 } do
    density_reg174 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(174, width: 32)), reg2dp_lut_data, density_reg174), density_reg174)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg175: 0 } do
    density_reg175 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(175, width: 32)), reg2dp_lut_data, density_reg175), density_reg175)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg176: 0 } do
    density_reg176 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(176, width: 32)), reg2dp_lut_data, density_reg176), density_reg176)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg177: 0 } do
    density_reg177 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(177, width: 32)), reg2dp_lut_data, density_reg177), density_reg177)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg178: 0 } do
    density_reg178 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(178, width: 32)), reg2dp_lut_data, density_reg178), density_reg178)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg179: 0 } do
    density_reg179 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(179, width: 32)), reg2dp_lut_data, density_reg179), density_reg179)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg180: 0 } do
    density_reg180 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(180, width: 32)), reg2dp_lut_data, density_reg180), density_reg180)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg181: 0 } do
    density_reg181 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(181, width: 32)), reg2dp_lut_data, density_reg181), density_reg181)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg182: 0 } do
    density_reg182 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(182, width: 32)), reg2dp_lut_data, density_reg182), density_reg182)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg183: 0 } do
    density_reg183 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(183, width: 32)), reg2dp_lut_data, density_reg183), density_reg183)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg184: 0 } do
    density_reg184 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(184, width: 32)), reg2dp_lut_data, density_reg184), density_reg184)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg185: 0 } do
    density_reg185 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(185, width: 32)), reg2dp_lut_data, density_reg185), density_reg185)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg186: 0 } do
    density_reg186 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(186, width: 32)), reg2dp_lut_data, density_reg186), density_reg186)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg187: 0 } do
    density_reg187 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(187, width: 32)), reg2dp_lut_data, density_reg187), density_reg187)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg188: 0 } do
    density_reg188 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(188, width: 32)), reg2dp_lut_data, density_reg188), density_reg188)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg189: 0 } do
    density_reg189 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(189, width: 32)), reg2dp_lut_data, density_reg189), density_reg189)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg190: 0 } do
    density_reg190 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(190, width: 32)), reg2dp_lut_data, density_reg190), density_reg190)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg191: 0 } do
    density_reg191 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(191, width: 32)), reg2dp_lut_data, density_reg191), density_reg191)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg192: 0 } do
    density_reg192 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(192, width: 32)), reg2dp_lut_data, density_reg192), density_reg192)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg193: 0 } do
    density_reg193 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(193, width: 32)), reg2dp_lut_data, density_reg193), density_reg193)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg194: 0 } do
    density_reg194 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(194, width: 32)), reg2dp_lut_data, density_reg194), density_reg194)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg195: 0 } do
    density_reg195 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(195, width: 32)), reg2dp_lut_data, density_reg195), density_reg195)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg196: 0 } do
    density_reg196 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(196, width: 32)), reg2dp_lut_data, density_reg196), density_reg196)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg197: 0 } do
    density_reg197 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(197, width: 32)), reg2dp_lut_data, density_reg197), density_reg197)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg198: 0 } do
    density_reg198 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(198, width: 32)), reg2dp_lut_data, density_reg198), density_reg198)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg199: 0 } do
    density_reg199 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(199, width: 32)), reg2dp_lut_data, density_reg199), density_reg199)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg200: 0 } do
    density_reg200 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(200, width: 32)), reg2dp_lut_data, density_reg200), density_reg200)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg201: 0 } do
    density_reg201 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(201, width: 32)), reg2dp_lut_data, density_reg201), density_reg201)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg202: 0 } do
    density_reg202 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(202, width: 32)), reg2dp_lut_data, density_reg202), density_reg202)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg203: 0 } do
    density_reg203 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(203, width: 32)), reg2dp_lut_data, density_reg203), density_reg203)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg204: 0 } do
    density_reg204 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(204, width: 32)), reg2dp_lut_data, density_reg204), density_reg204)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg205: 0 } do
    density_reg205 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(205, width: 32)), reg2dp_lut_data, density_reg205), density_reg205)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg206: 0 } do
    density_reg206 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(206, width: 32)), reg2dp_lut_data, density_reg206), density_reg206)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg207: 0 } do
    density_reg207 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(207, width: 32)), reg2dp_lut_data, density_reg207), density_reg207)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg208: 0 } do
    density_reg208 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(208, width: 32)), reg2dp_lut_data, density_reg208), density_reg208)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg209: 0 } do
    density_reg209 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(209, width: 32)), reg2dp_lut_data, density_reg209), density_reg209)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg210: 0 } do
    density_reg210 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(210, width: 32)), reg2dp_lut_data, density_reg210), density_reg210)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg211: 0 } do
    density_reg211 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(211, width: 32)), reg2dp_lut_data, density_reg211), density_reg211)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg212: 0 } do
    density_reg212 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(212, width: 32)), reg2dp_lut_data, density_reg212), density_reg212)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg213: 0 } do
    density_reg213 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(213, width: 32)), reg2dp_lut_data, density_reg213), density_reg213)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg214: 0 } do
    density_reg214 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(214, width: 32)), reg2dp_lut_data, density_reg214), density_reg214)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg215: 0 } do
    density_reg215 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(215, width: 32)), reg2dp_lut_data, density_reg215), density_reg215)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg216: 0 } do
    density_reg216 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(216, width: 32)), reg2dp_lut_data, density_reg216), density_reg216)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg217: 0 } do
    density_reg217 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(217, width: 32)), reg2dp_lut_data, density_reg217), density_reg217)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg218: 0 } do
    density_reg218 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(218, width: 32)), reg2dp_lut_data, density_reg218), density_reg218)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg219: 0 } do
    density_reg219 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(219, width: 32)), reg2dp_lut_data, density_reg219), density_reg219)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg220: 0 } do
    density_reg220 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(220, width: 32)), reg2dp_lut_data, density_reg220), density_reg220)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg221: 0 } do
    density_reg221 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(221, width: 32)), reg2dp_lut_data, density_reg221), density_reg221)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg222: 0 } do
    density_reg222 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(222, width: 32)), reg2dp_lut_data, density_reg222), density_reg222)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg223: 0 } do
    density_reg223 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(223, width: 32)), reg2dp_lut_data, density_reg223), density_reg223)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg224: 0 } do
    density_reg224 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(224, width: 32)), reg2dp_lut_data, density_reg224), density_reg224)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg225: 0 } do
    density_reg225 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(225, width: 32)), reg2dp_lut_data, density_reg225), density_reg225)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg226: 0 } do
    density_reg226 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(226, width: 32)), reg2dp_lut_data, density_reg226), density_reg226)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg227: 0 } do
    density_reg227 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(227, width: 32)), reg2dp_lut_data, density_reg227), density_reg227)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg228: 0 } do
    density_reg228 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(228, width: 32)), reg2dp_lut_data, density_reg228), density_reg228)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg229: 0 } do
    density_reg229 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(229, width: 32)), reg2dp_lut_data, density_reg229), density_reg229)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg230: 0 } do
    density_reg230 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(230, width: 32)), reg2dp_lut_data, density_reg230), density_reg230)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg231: 0 } do
    density_reg231 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(231, width: 32)), reg2dp_lut_data, density_reg231), density_reg231)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg232: 0 } do
    density_reg232 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(232, width: 32)), reg2dp_lut_data, density_reg232), density_reg232)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg233: 0 } do
    density_reg233 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(233, width: 32)), reg2dp_lut_data, density_reg233), density_reg233)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg234: 0 } do
    density_reg234 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(234, width: 32)), reg2dp_lut_data, density_reg234), density_reg234)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg235: 0 } do
    density_reg235 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(235, width: 32)), reg2dp_lut_data, density_reg235), density_reg235)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg236: 0 } do
    density_reg236 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(236, width: 32)), reg2dp_lut_data, density_reg236), density_reg236)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg237: 0 } do
    density_reg237 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(237, width: 32)), reg2dp_lut_data, density_reg237), density_reg237)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg238: 0 } do
    density_reg238 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(238, width: 32)), reg2dp_lut_data, density_reg238), density_reg238)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg239: 0 } do
    density_reg239 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(239, width: 32)), reg2dp_lut_data, density_reg239), density_reg239)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg240: 0 } do
    density_reg240 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(240, width: 32)), reg2dp_lut_data, density_reg240), density_reg240)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg241: 0 } do
    density_reg241 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(241, width: 32)), reg2dp_lut_data, density_reg241), density_reg241)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg242: 0 } do
    density_reg242 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(242, width: 32)), reg2dp_lut_data, density_reg242), density_reg242)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg243: 0 } do
    density_reg243 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(243, width: 32)), reg2dp_lut_data, density_reg243), density_reg243)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg244: 0 } do
    density_reg244 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(244, width: 32)), reg2dp_lut_data, density_reg244), density_reg244)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg245: 0 } do
    density_reg245 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(245, width: 32)), reg2dp_lut_data, density_reg245), density_reg245)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg246: 0 } do
    density_reg246 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(246, width: 32)), reg2dp_lut_data, density_reg246), density_reg246)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg247: 0 } do
    density_reg247 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(247, width: 32)), reg2dp_lut_data, density_reg247), density_reg247)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg248: 0 } do
    density_reg248 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(248, width: 32)), reg2dp_lut_data, density_reg248), density_reg248)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg249: 0 } do
    density_reg249 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(249, width: 32)), reg2dp_lut_data, density_reg249), density_reg249)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg250: 0 } do
    density_reg250 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(250, width: 32)), reg2dp_lut_data, density_reg250), density_reg250)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg251: 0 } do
    density_reg251 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(251, width: 32)), reg2dp_lut_data, density_reg251), density_reg251)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg252: 0 } do
    density_reg252 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(252, width: 32)), reg2dp_lut_data, density_reg252), density_reg252)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg253: 0 } do
    density_reg253 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(253, width: 32)), reg2dp_lut_data, density_reg253), density_reg253)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg254: 0 } do
    density_reg254 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(254, width: 32)), reg2dp_lut_data, density_reg254), density_reg254)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg255: 0 } do
    density_reg255 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(255, width: 32)), reg2dp_lut_data, density_reg255), density_reg255)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_reg256: 0 } do
    density_reg256 <= mux((lut_wr_en & (~raw_select)), mux((reg2dp_lut_addr.resize(32) == lit(0x100, width: 32)), reg2dp_lut_data, density_reg256), density_reg256)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { raw_out: 0 } do
    raw_out <= case_expr(reg2dp_lut_addr.resize(32), {
      0 => raw_reg0,
      1 => raw_reg1,
      2 => raw_reg2,
      3 => raw_reg3,
      4 => raw_reg4,
      5 => raw_reg5,
      6 => raw_reg6,
      7 => raw_reg7,
      8 => raw_reg8,
      9 => raw_reg9,
      10 => raw_reg10,
      11 => raw_reg11,
      12 => raw_reg12,
      13 => raw_reg13,
      14 => raw_reg14,
      15 => raw_reg15,
      16 => raw_reg16,
      17 => raw_reg17,
      18 => raw_reg18,
      19 => raw_reg19,
      20 => raw_reg20,
      21 => raw_reg21,
      22 => raw_reg22,
      23 => raw_reg23,
      24 => raw_reg24,
      25 => raw_reg25,
      26 => raw_reg26,
      27 => raw_reg27,
      28 => raw_reg28,
      29 => raw_reg29,
      30 => raw_reg30,
      31 => raw_reg31,
      32 => raw_reg32,
      33 => raw_reg33,
      34 => raw_reg34,
      35 => raw_reg35,
      36 => raw_reg36,
      37 => raw_reg37,
      38 => raw_reg38,
      39 => raw_reg39,
      40 => raw_reg40,
      41 => raw_reg41,
      42 => raw_reg42,
      43 => raw_reg43,
      44 => raw_reg44,
      45 => raw_reg45,
      46 => raw_reg46,
      47 => raw_reg47,
      48 => raw_reg48,
      49 => raw_reg49,
      50 => raw_reg50,
      51 => raw_reg51,
      52 => raw_reg52,
      53 => raw_reg53,
      54 => raw_reg54,
      55 => raw_reg55,
      56 => raw_reg56,
      57 => raw_reg57,
      58 => raw_reg58,
      59 => raw_reg59,
      60 => raw_reg60,
      61 => raw_reg61,
      62 => raw_reg62,
      63 => raw_reg63,
      64 => raw_reg64
    }, default: raw_reg0, width: 16)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { density_out: 0 } do
    density_out <= case_expr(reg2dp_lut_addr.resize(32), {
      0 => density_reg0,
      1 => density_reg1,
      2 => density_reg2,
      3 => density_reg3,
      4 => density_reg4,
      5 => density_reg5,
      6 => density_reg6,
      7 => density_reg7,
      8 => density_reg8,
      9 => density_reg9,
      10 => density_reg10,
      11 => density_reg11,
      12 => density_reg12,
      13 => density_reg13,
      14 => density_reg14,
      15 => density_reg15,
      16 => density_reg16,
      17 => density_reg17,
      18 => density_reg18,
      19 => density_reg19,
      20 => density_reg20,
      21 => density_reg21,
      22 => density_reg22,
      23 => density_reg23,
      24 => density_reg24,
      25 => density_reg25,
      26 => density_reg26,
      27 => density_reg27,
      28 => density_reg28,
      29 => density_reg29,
      30 => density_reg30,
      31 => density_reg31,
      32 => density_reg32,
      33 => density_reg33,
      34 => density_reg34,
      35 => density_reg35,
      36 => density_reg36,
      37 => density_reg37,
      38 => density_reg38,
      39 => density_reg39,
      40 => density_reg40,
      41 => density_reg41,
      42 => density_reg42,
      43 => density_reg43,
      44 => density_reg44,
      45 => density_reg45,
      46 => density_reg46,
      47 => density_reg47,
      48 => density_reg48,
      49 => density_reg49,
      50 => density_reg50,
      51 => density_reg51,
      52 => density_reg52,
      53 => density_reg53,
      54 => density_reg54,
      55 => density_reg55,
      56 => density_reg56,
      57 => density_reg57,
      58 => density_reg58,
      59 => density_reg59,
      60 => density_reg60,
      61 => density_reg61,
      62 => density_reg62,
      63 => density_reg63,
      64 => density_reg64,
      65 => density_reg65,
      66 => density_reg66,
      67 => density_reg67,
      68 => density_reg68,
      69 => density_reg69,
      70 => density_reg70,
      71 => density_reg71,
      72 => density_reg72,
      73 => density_reg73,
      74 => density_reg74,
      75 => density_reg75,
      76 => density_reg76,
      77 => density_reg77,
      78 => density_reg78,
      79 => density_reg79,
      80 => density_reg80,
      81 => density_reg81,
      82 => density_reg82,
      83 => density_reg83,
      84 => density_reg84,
      85 => density_reg85,
      86 => density_reg86,
      87 => density_reg87,
      88 => density_reg88,
      89 => density_reg89,
      90 => density_reg90,
      91 => density_reg91,
      92 => density_reg92,
      93 => density_reg93,
      94 => density_reg94,
      95 => density_reg95,
      96 => density_reg96,
      97 => density_reg97,
      98 => density_reg98,
      99 => density_reg99,
      100 => density_reg100,
      101 => density_reg101,
      102 => density_reg102,
      103 => density_reg103,
      104 => density_reg104,
      105 => density_reg105,
      106 => density_reg106,
      107 => density_reg107,
      108 => density_reg108,
      109 => density_reg109,
      110 => density_reg110,
      111 => density_reg111,
      112 => density_reg112,
      113 => density_reg113,
      114 => density_reg114,
      115 => density_reg115,
      116 => density_reg116,
      117 => density_reg117,
      118 => density_reg118,
      119 => density_reg119,
      120 => density_reg120,
      121 => density_reg121,
      122 => density_reg122,
      123 => density_reg123,
      124 => density_reg124,
      125 => density_reg125,
      126 => density_reg126,
      127 => density_reg127,
      128 => density_reg128,
      129 => density_reg129,
      130 => density_reg130,
      131 => density_reg131,
      132 => density_reg132,
      133 => density_reg133,
      134 => density_reg134,
      135 => density_reg135,
      136 => density_reg136,
      137 => density_reg137,
      138 => density_reg138,
      139 => density_reg139,
      140 => density_reg140,
      141 => density_reg141,
      142 => density_reg142,
      143 => density_reg143,
      144 => density_reg144,
      145 => density_reg145,
      146 => density_reg146,
      147 => density_reg147,
      148 => density_reg148,
      149 => density_reg149,
      150 => density_reg150,
      151 => density_reg151,
      152 => density_reg152,
      153 => density_reg153,
      154 => density_reg154,
      155 => density_reg155,
      156 => density_reg156,
      157 => density_reg157,
      158 => density_reg158,
      159 => density_reg159,
      160 => density_reg160,
      161 => density_reg161,
      162 => density_reg162,
      163 => density_reg163,
      164 => density_reg164,
      165 => density_reg165,
      166 => density_reg166,
      167 => density_reg167,
      168 => density_reg168,
      169 => density_reg169,
      170 => density_reg170,
      171 => density_reg171,
      172 => density_reg172,
      173 => density_reg173,
      174 => density_reg174,
      175 => density_reg175,
      176 => density_reg176,
      177 => density_reg177,
      178 => density_reg178,
      179 => density_reg179,
      180 => density_reg180,
      181 => density_reg181,
      182 => density_reg182,
      183 => density_reg183,
      184 => density_reg184,
      185 => density_reg185,
      186 => density_reg186,
      187 => density_reg187,
      188 => density_reg188,
      189 => density_reg189,
      190 => density_reg190,
      191 => density_reg191,
      192 => density_reg192,
      193 => density_reg193,
      194 => density_reg194,
      195 => density_reg195,
      196 => density_reg196,
      197 => density_reg197,
      198 => density_reg198,
      199 => density_reg199,
      200 => density_reg200,
      201 => density_reg201,
      202 => density_reg202,
      203 => density_reg203,
      204 => density_reg204,
      205 => density_reg205,
      206 => density_reg206,
      207 => density_reg207,
      208 => density_reg208,
      209 => density_reg209,
      210 => density_reg210,
      211 => density_reg211,
      212 => density_reg212,
      213 => density_reg213,
      214 => density_reg214,
      215 => density_reg215,
      216 => density_reg216,
      217 => density_reg217,
      218 => density_reg218,
      219 => density_reg219,
      220 => density_reg220,
      221 => density_reg221,
      222 => density_reg222,
      223 => density_reg223,
      224 => density_reg224,
      225 => density_reg225,
      226 => density_reg226,
      227 => density_reg227,
      228 => density_reg228,
      229 => density_reg229,
      230 => density_reg230,
      231 => density_reg231,
      232 => density_reg232,
      233 => density_reg233,
      234 => density_reg234,
      235 => density_reg235,
      236 => density_reg236,
      237 => density_reg237,
      238 => density_reg238,
      239 => density_reg239,
      240 => density_reg240,
      241 => density_reg241,
      242 => density_reg242,
      243 => density_reg243,
      244 => density_reg244,
      245 => density_reg245,
      246 => density_reg246,
      247 => density_reg247,
      248 => density_reg248,
      249 => density_reg249,
      250 => density_reg250,
      251 => density_reg251,
      252 => density_reg252,
      253 => density_reg253,
      254 => density_reg254,
      255 => density_reg255,
      0x100 => density_reg256
    }, default: density_reg0, width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_X_data_00: 0, lut_X_data_01: 0 } do
    _lut_x_data_00_1 = case_expr(dp2lut_X_entry_0.resize(32), {
      0 => raw_reg0,
      1 => raw_reg1,
      2 => raw_reg2,
      3 => raw_reg3,
      4 => raw_reg4,
      5 => raw_reg5,
      6 => raw_reg6,
      7 => raw_reg7,
      8 => raw_reg8,
      9 => raw_reg9,
      10 => raw_reg10,
      11 => raw_reg11,
      12 => raw_reg12,
      13 => raw_reg13,
      14 => raw_reg14,
      15 => raw_reg15,
      16 => raw_reg16,
      17 => raw_reg17,
      18 => raw_reg18,
      19 => raw_reg19,
      20 => raw_reg20,
      21 => raw_reg21,
      22 => raw_reg22,
      23 => raw_reg23,
      24 => raw_reg24,
      25 => raw_reg25,
      26 => raw_reg26,
      27 => raw_reg27,
      28 => raw_reg28,
      29 => raw_reg29,
      30 => raw_reg30,
      31 => raw_reg31,
      32 => raw_reg32,
      33 => raw_reg33,
      34 => raw_reg34,
      35 => raw_reg35,
      36 => raw_reg36,
      37 => raw_reg37,
      38 => raw_reg38,
      39 => raw_reg39,
      40 => raw_reg40,
      41 => raw_reg41,
      42 => raw_reg42,
      43 => raw_reg43,
      44 => raw_reg44,
      45 => raw_reg45,
      46 => raw_reg46,
      47 => raw_reg47,
      48 => raw_reg48,
      49 => raw_reg49,
      50 => raw_reg50,
      51 => raw_reg51,
      52 => raw_reg52,
      53 => raw_reg53,
      54 => raw_reg54,
      55 => raw_reg55,
      56 => raw_reg56,
      57 => raw_reg57,
      58 => raw_reg58,
      59 => raw_reg59,
      60 => raw_reg60,
      61 => raw_reg61,
      62 => raw_reg62,
      63 => raw_reg63,
      64 => raw_reg64
    }, default: raw_reg0, width: 16)
    lut_X_data_00 <= mux((load_din & lut_X_sel), mux(dp2lut_Xinfo_0[16], raw_reg0, mux(dp2lut_Xinfo_0[17], raw_reg64, _lut_x_data_00_1)), lut_X_data_00)
    _lut_x_data_01_2 = case_expr(dp2lut_X_entry_0.resize(32), {
      0 => raw_reg1,
      1 => raw_reg2,
      2 => raw_reg3,
      3 => raw_reg4,
      4 => raw_reg5,
      5 => raw_reg6,
      6 => raw_reg7,
      7 => raw_reg8,
      8 => raw_reg9,
      9 => raw_reg10,
      10 => raw_reg11,
      11 => raw_reg12,
      12 => raw_reg13,
      13 => raw_reg14,
      14 => raw_reg15,
      15 => raw_reg16,
      16 => raw_reg17,
      17 => raw_reg18,
      18 => raw_reg19,
      19 => raw_reg20,
      20 => raw_reg21,
      21 => raw_reg22,
      22 => raw_reg23,
      23 => raw_reg24,
      24 => raw_reg25,
      25 => raw_reg26,
      26 => raw_reg27,
      27 => raw_reg28,
      28 => raw_reg29,
      29 => raw_reg30,
      30 => raw_reg31,
      31 => raw_reg32,
      32 => raw_reg33,
      33 => raw_reg34,
      34 => raw_reg35,
      35 => raw_reg36,
      36 => raw_reg37,
      37 => raw_reg38,
      38 => raw_reg39,
      39 => raw_reg40,
      40 => raw_reg41,
      41 => raw_reg42,
      42 => raw_reg43,
      43 => raw_reg44,
      44 => raw_reg45,
      45 => raw_reg46,
      46 => raw_reg47,
      47 => raw_reg48,
      48 => raw_reg49,
      49 => raw_reg50,
      50 => raw_reg51,
      51 => raw_reg52,
      52 => raw_reg53,
      53 => raw_reg54,
      54 => raw_reg55,
      55 => raw_reg56,
      56 => raw_reg57,
      57 => raw_reg58,
      58 => raw_reg59,
      59 => raw_reg60,
      60 => raw_reg61,
      61 => raw_reg62,
      62 => raw_reg63,
      63 => raw_reg64,
      64 => raw_reg64
    }, default: raw_reg0, width: 16)
    lut_X_data_01 <= mux((load_din & lut_X_sel), mux(dp2lut_Xinfo_0[16], raw_reg0, mux(dp2lut_Xinfo_0[17], raw_reg64, _lut_x_data_01_2)), lut_X_data_01)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_Y_data_00: 0, lut_Y_data_01: 0 } do
    _lut_y_data_00_3 = case_expr(dp2lut_Y_entry_0.resize(32), {
      0 => density_reg0,
      1 => density_reg1,
      2 => density_reg2,
      3 => density_reg3,
      4 => density_reg4,
      5 => density_reg5,
      6 => density_reg6,
      7 => density_reg7,
      8 => density_reg8,
      9 => density_reg9,
      10 => density_reg10,
      11 => density_reg11,
      12 => density_reg12,
      13 => density_reg13,
      14 => density_reg14,
      15 => density_reg15,
      16 => density_reg16,
      17 => density_reg17,
      18 => density_reg18,
      19 => density_reg19,
      20 => density_reg20,
      21 => density_reg21,
      22 => density_reg22,
      23 => density_reg23,
      24 => density_reg24,
      25 => density_reg25,
      26 => density_reg26,
      27 => density_reg27,
      28 => density_reg28,
      29 => density_reg29,
      30 => density_reg30,
      31 => density_reg31,
      32 => density_reg32,
      33 => density_reg33,
      34 => density_reg34,
      35 => density_reg35,
      36 => density_reg36,
      37 => density_reg37,
      38 => density_reg38,
      39 => density_reg39,
      40 => density_reg40,
      41 => density_reg41,
      42 => density_reg42,
      43 => density_reg43,
      44 => density_reg44,
      45 => density_reg45,
      46 => density_reg46,
      47 => density_reg47,
      48 => density_reg48,
      49 => density_reg49,
      50 => density_reg50,
      51 => density_reg51,
      52 => density_reg52,
      53 => density_reg53,
      54 => density_reg54,
      55 => density_reg55,
      56 => density_reg56,
      57 => density_reg57,
      58 => density_reg58,
      59 => density_reg59,
      60 => density_reg60,
      61 => density_reg61,
      62 => density_reg62,
      63 => density_reg63,
      64 => density_reg64,
      65 => density_reg65,
      66 => density_reg66,
      67 => density_reg67,
      68 => density_reg68,
      69 => density_reg69,
      70 => density_reg70,
      71 => density_reg71,
      72 => density_reg72,
      73 => density_reg73,
      74 => density_reg74,
      75 => density_reg75,
      76 => density_reg76,
      77 => density_reg77,
      78 => density_reg78,
      79 => density_reg79,
      80 => density_reg80,
      81 => density_reg81,
      82 => density_reg82,
      83 => density_reg83,
      84 => density_reg84,
      85 => density_reg85,
      86 => density_reg86,
      87 => density_reg87,
      88 => density_reg88,
      89 => density_reg89,
      90 => density_reg90,
      91 => density_reg91,
      92 => density_reg92,
      93 => density_reg93,
      94 => density_reg94,
      95 => density_reg95,
      96 => density_reg96,
      97 => density_reg97,
      98 => density_reg98,
      99 => density_reg99,
      100 => density_reg100,
      101 => density_reg101,
      102 => density_reg102,
      103 => density_reg103,
      104 => density_reg104,
      105 => density_reg105,
      106 => density_reg106,
      107 => density_reg107,
      108 => density_reg108,
      109 => density_reg109,
      110 => density_reg110,
      111 => density_reg111,
      112 => density_reg112,
      113 => density_reg113,
      114 => density_reg114,
      115 => density_reg115,
      116 => density_reg116,
      117 => density_reg117,
      118 => density_reg118,
      119 => density_reg119,
      120 => density_reg120,
      121 => density_reg121,
      122 => density_reg122,
      123 => density_reg123,
      124 => density_reg124,
      125 => density_reg125,
      126 => density_reg126,
      127 => density_reg127,
      128 => density_reg128,
      129 => density_reg129,
      130 => density_reg130,
      131 => density_reg131,
      132 => density_reg132,
      133 => density_reg133,
      134 => density_reg134,
      135 => density_reg135,
      136 => density_reg136,
      137 => density_reg137,
      138 => density_reg138,
      139 => density_reg139,
      140 => density_reg140,
      141 => density_reg141,
      142 => density_reg142,
      143 => density_reg143,
      144 => density_reg144,
      145 => density_reg145,
      146 => density_reg146,
      147 => density_reg147,
      148 => density_reg148,
      149 => density_reg149,
      150 => density_reg150,
      151 => density_reg151,
      152 => density_reg152,
      153 => density_reg153,
      154 => density_reg154,
      155 => density_reg155,
      156 => density_reg156,
      157 => density_reg157,
      158 => density_reg158,
      159 => density_reg159,
      160 => density_reg160,
      161 => density_reg161,
      162 => density_reg162,
      163 => density_reg163,
      164 => density_reg164,
      165 => density_reg165,
      166 => density_reg166,
      167 => density_reg167,
      168 => density_reg168,
      169 => density_reg169,
      170 => density_reg170,
      171 => density_reg171,
      172 => density_reg172,
      173 => density_reg173,
      174 => density_reg174,
      175 => density_reg175,
      176 => density_reg176,
      177 => density_reg177,
      178 => density_reg178,
      179 => density_reg179,
      180 => density_reg180,
      181 => density_reg181,
      182 => density_reg182,
      183 => density_reg183,
      184 => density_reg184,
      185 => density_reg185,
      186 => density_reg186,
      187 => density_reg187,
      188 => density_reg188,
      189 => density_reg189,
      190 => density_reg190,
      191 => density_reg191,
      192 => density_reg192,
      193 => density_reg193,
      194 => density_reg194,
      195 => density_reg195,
      196 => density_reg196,
      197 => density_reg197,
      198 => density_reg198,
      199 => density_reg199,
      200 => density_reg200,
      201 => density_reg201,
      202 => density_reg202,
      203 => density_reg203,
      204 => density_reg204,
      205 => density_reg205,
      206 => density_reg206,
      207 => density_reg207,
      208 => density_reg208,
      209 => density_reg209,
      210 => density_reg210,
      211 => density_reg211,
      212 => density_reg212,
      213 => density_reg213,
      214 => density_reg214,
      215 => density_reg215,
      216 => density_reg216,
      217 => density_reg217,
      218 => density_reg218,
      219 => density_reg219,
      220 => density_reg220,
      221 => density_reg221,
      222 => density_reg222,
      223 => density_reg223,
      224 => density_reg224,
      225 => density_reg225,
      226 => density_reg226,
      227 => density_reg227,
      228 => density_reg228,
      229 => density_reg229,
      230 => density_reg230,
      231 => density_reg231,
      232 => density_reg232,
      233 => density_reg233,
      234 => density_reg234,
      235 => density_reg235,
      236 => density_reg236,
      237 => density_reg237,
      238 => density_reg238,
      239 => density_reg239,
      240 => density_reg240,
      241 => density_reg241,
      242 => density_reg242,
      243 => density_reg243,
      244 => density_reg244,
      245 => density_reg245,
      246 => density_reg246,
      247 => density_reg247,
      248 => density_reg248,
      249 => density_reg249,
      250 => density_reg250,
      251 => density_reg251,
      252 => density_reg252,
      253 => density_reg253,
      254 => density_reg254,
      255 => density_reg255,
      0x100 => density_reg256
    }, default: density_reg0, width: 16)
    _lut_y_data_00_4 = mux(dp2lut_Yinfo_0[16], density_reg0, mux(dp2lut_Yinfo_0[17], density_reg256, _lut_y_data_00_3))
    lut_Y_data_00 <= mux((load_din & lut_Y_sel), _lut_y_data_00_4, lut_Y_data_00)
    _lut_y_data_01_5 = case_expr(dp2lut_Y_entry_0.resize(32), {
      0 => density_reg1,
      1 => density_reg2,
      2 => density_reg3,
      3 => density_reg4,
      4 => density_reg5,
      5 => density_reg6,
      6 => density_reg7,
      7 => density_reg8,
      8 => density_reg9,
      9 => density_reg10,
      10 => density_reg11,
      11 => density_reg12,
      12 => density_reg13,
      13 => density_reg14,
      14 => density_reg15,
      15 => density_reg16,
      16 => density_reg17,
      17 => density_reg18,
      18 => density_reg19,
      19 => density_reg20,
      20 => density_reg21,
      21 => density_reg22,
      22 => density_reg23,
      23 => density_reg24,
      24 => density_reg25,
      25 => density_reg26,
      26 => density_reg27,
      27 => density_reg28,
      28 => density_reg29,
      29 => density_reg30,
      30 => density_reg31,
      31 => density_reg32,
      32 => density_reg33,
      33 => density_reg34,
      34 => density_reg35,
      35 => density_reg36,
      36 => density_reg37,
      37 => density_reg38,
      38 => density_reg39,
      39 => density_reg40,
      40 => density_reg41,
      41 => density_reg42,
      42 => density_reg43,
      43 => density_reg44,
      44 => density_reg45,
      45 => density_reg46,
      46 => density_reg47,
      47 => density_reg48,
      48 => density_reg49,
      49 => density_reg50,
      50 => density_reg51,
      51 => density_reg52,
      52 => density_reg53,
      53 => density_reg54,
      54 => density_reg55,
      55 => density_reg56,
      56 => density_reg57,
      57 => density_reg58,
      58 => density_reg59,
      59 => density_reg60,
      60 => density_reg61,
      61 => density_reg62,
      62 => density_reg63,
      63 => density_reg64,
      64 => density_reg65,
      65 => density_reg66,
      66 => density_reg67,
      67 => density_reg68,
      68 => density_reg69,
      69 => density_reg70,
      70 => density_reg71,
      71 => density_reg72,
      72 => density_reg73,
      73 => density_reg74,
      74 => density_reg75,
      75 => density_reg76,
      76 => density_reg77,
      77 => density_reg78,
      78 => density_reg79,
      79 => density_reg80,
      80 => density_reg81,
      81 => density_reg82,
      82 => density_reg83,
      83 => density_reg84,
      84 => density_reg85,
      85 => density_reg86,
      86 => density_reg87,
      87 => density_reg88,
      88 => density_reg89,
      89 => density_reg90,
      90 => density_reg91,
      91 => density_reg92,
      92 => density_reg93,
      93 => density_reg94,
      94 => density_reg95,
      95 => density_reg96,
      96 => density_reg97,
      97 => density_reg98,
      98 => density_reg99,
      99 => density_reg100,
      100 => density_reg101,
      101 => density_reg102,
      102 => density_reg103,
      103 => density_reg104,
      104 => density_reg105,
      105 => density_reg106,
      106 => density_reg107,
      107 => density_reg108,
      108 => density_reg109,
      109 => density_reg110,
      110 => density_reg111,
      111 => density_reg112,
      112 => density_reg113,
      113 => density_reg114,
      114 => density_reg115,
      115 => density_reg116,
      116 => density_reg117,
      117 => density_reg118,
      118 => density_reg119,
      119 => density_reg120,
      120 => density_reg121,
      121 => density_reg122,
      122 => density_reg123,
      123 => density_reg124,
      124 => density_reg125,
      125 => density_reg126,
      126 => density_reg127,
      127 => density_reg128,
      128 => density_reg129,
      129 => density_reg130,
      130 => density_reg131,
      131 => density_reg132,
      132 => density_reg133,
      133 => density_reg134,
      134 => density_reg135,
      135 => density_reg136,
      136 => density_reg137,
      137 => density_reg138,
      138 => density_reg139,
      139 => density_reg140,
      140 => density_reg141,
      141 => density_reg142,
      142 => density_reg143,
      143 => density_reg144,
      144 => density_reg145,
      145 => density_reg146,
      146 => density_reg147,
      147 => density_reg148,
      148 => density_reg149,
      149 => density_reg150,
      150 => density_reg151,
      151 => density_reg152,
      152 => density_reg153,
      153 => density_reg154,
      154 => density_reg155,
      155 => density_reg156,
      156 => density_reg157,
      157 => density_reg158,
      158 => density_reg159,
      159 => density_reg160,
      160 => density_reg161,
      161 => density_reg162,
      162 => density_reg163,
      163 => density_reg164,
      164 => density_reg165,
      165 => density_reg166,
      166 => density_reg167,
      167 => density_reg168,
      168 => density_reg169,
      169 => density_reg170,
      170 => density_reg171,
      171 => density_reg172,
      172 => density_reg173,
      173 => density_reg174,
      174 => density_reg175,
      175 => density_reg176,
      176 => density_reg177,
      177 => density_reg178,
      178 => density_reg179,
      179 => density_reg180,
      180 => density_reg181,
      181 => density_reg182,
      182 => density_reg183,
      183 => density_reg184,
      184 => density_reg185,
      185 => density_reg186,
      186 => density_reg187,
      187 => density_reg188,
      188 => density_reg189,
      189 => density_reg190,
      190 => density_reg191,
      191 => density_reg192,
      192 => density_reg193,
      193 => density_reg194,
      194 => density_reg195,
      195 => density_reg196,
      196 => density_reg197,
      197 => density_reg198,
      198 => density_reg199,
      199 => density_reg200,
      200 => density_reg201,
      201 => density_reg202,
      202 => density_reg203,
      203 => density_reg204,
      204 => density_reg205,
      205 => density_reg206,
      206 => density_reg207,
      207 => density_reg208,
      208 => density_reg209,
      209 => density_reg210,
      210 => density_reg211,
      211 => density_reg212,
      212 => density_reg213,
      213 => density_reg214,
      214 => density_reg215,
      215 => density_reg216,
      216 => density_reg217,
      217 => density_reg218,
      218 => density_reg219,
      219 => density_reg220,
      220 => density_reg221,
      221 => density_reg222,
      222 => density_reg223,
      223 => density_reg224,
      224 => density_reg225,
      225 => density_reg226,
      226 => density_reg227,
      227 => density_reg228,
      228 => density_reg229,
      229 => density_reg230,
      230 => density_reg231,
      231 => density_reg232,
      232 => density_reg233,
      233 => density_reg234,
      234 => density_reg235,
      235 => density_reg236,
      236 => density_reg237,
      237 => density_reg238,
      238 => density_reg239,
      239 => density_reg240,
      240 => density_reg241,
      241 => density_reg242,
      242 => density_reg243,
      243 => density_reg244,
      244 => density_reg245,
      245 => density_reg246,
      246 => density_reg247,
      247 => density_reg248,
      248 => density_reg249,
      249 => density_reg250,
      250 => density_reg251,
      251 => density_reg252,
      252 => density_reg253,
      253 => density_reg254,
      254 => density_reg255,
      255 => density_reg256,
      0x100 => density_reg256
    }, default: density_reg0, width: 16)
    _lut_y_data_01_6 = mux(dp2lut_Yinfo_0[16], density_reg0, mux(dp2lut_Yinfo_0[17], density_reg256, _lut_y_data_01_5))
    lut_Y_data_01 <= mux((load_din & lut_Y_sel), _lut_y_data_01_6, lut_Y_data_01)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_X_info_0: 0 } do
    lut_X_info_0 <= mux(load_din, dp2lut_Xinfo_0, lut_X_info_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lutX_sel: 0 } do
    lutX_sel <= mux(load_din, lut_X_sel, lutX_sel)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_Y_info_0: 0 } do
    lut_Y_info_0 <= mux(load_din, dp2lut_Yinfo_0, lut_Y_info_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lutY_sel: 0 } do
    lutY_sel <= mux(load_din, lut_Y_sel, lutY_sel)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut2intp_pvld: 0 } do
    lut2intp_pvld <= mux(dp2lut_pvld, lit(1, width: 1), mux(lut2intp_prdy, lit(0, width: 1), lut2intp_pvld))
  end

  behavior do
    lut_wr_en <= ((reg2dp_lut_access_type == lit(1, width: 1)) & reg2dp_lut_data_trigger)
    raw_select <= (reg2dp_lut_table_id == lit(0, width: 1))
    dp2reg_lut_data <= mux(raw_select, raw_out, density_out)
    load_din <= (dp2lut_pvld & dp2lut_prdy_f)
    dp2lut_prdy_f <= ((~lut2intp_pvld) | lut2intp_prdy)
    dp2lut_prdy <= dp2lut_prdy_f
    both_hybrid_sel <= (reg2dp_lut_hybrid_priority == lit(1, width: 1))
    both_of_sel <= (reg2dp_lut_oflow_priority == lit(1, width: 1))
    both_uf_sel <= (reg2dp_lut_uflow_priority == lit(1, width: 1))
    _lut_x_sel_7 = ((cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(0, width: 4)) | (cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(6, width: 4)))
    _lut_x_sel_8 = ((cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(1, width: 4)) | (cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(2, width: 4)))
    _lut_x_sel_9 = ((cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(4, width: 4)) | (cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(8, width: 4)))
    _lut_x_sel_10 = case_expr(cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]), {
      5 => (~both_uf_sel),
      10 => (~both_of_sel)
    }, default: lit(0, width: 1), width: 1)
    lut_X_sel <= mux((_lut_x_sel_7 | (cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(9, width: 4))), (~both_hybrid_sel), mux(_lut_x_sel_8, lit(1, width: 1), mux(_lut_x_sel_9, lit(0, width: 1), _lut_x_sel_10)))
    _lut_y_sel_11 = case_expr(cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]), {
      5 => both_uf_sel,
      10 => both_of_sel
    }, default: lit(0, width: 1), width: 1)
    lut_Y_sel <= mux((_lut_x_sel_7 | (cat(dp2lut_Xinfo_0[17..16], dp2lut_Yinfo_0[17..16]) == lit(9, width: 4))), both_hybrid_sel, mux(_lut_x_sel_8, lit(0, width: 1), mux(_lut_x_sel_9, lit(1, width: 1), _lut_y_sel_11)))
    lutX_data_00 <= mux(lutX_sel, lut_X_data_00, mux(lutY_sel, lut_Y_data_00, lit(0, width: 16)))
    lutX_data_01 <= mux(lutX_sel, lut_X_data_01, mux(lutY_sel, lut_Y_data_01, lit(0, width: 16)))
    lutX_info_0 <= mux(lutX_sel, lut_X_info_0[15..0], mux(lutY_sel, lut_Y_info_0[15..0], lit(0, width: 16)))
    lut2intp_X_data_00 <= cat(lutX_data_00[15].replicate(16), lutX_data_00)
    lut2intp_X_data_01 <= cat(lutX_data_01[15].replicate(16), lutX_data_01)
    lut2intp_X_data_00_17b <= cat(lutX_data_00[15], lutX_data_00)
    lut2intp_X_info_0 <= cat(lut_Y_info_0[17..16], lut_X_info_0[17..16], lutX_info_0)
    lut2intp_X_sel <= lutX_sel
    lut2intp_Y_sel <= lutY_sel
  end
end

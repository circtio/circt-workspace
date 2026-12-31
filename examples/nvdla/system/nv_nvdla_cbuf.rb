# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cbuf/NV_NVDLA_cbuf.v:5 (fixed configuration)
class NvNvdlaCbuf < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_cbuf"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdma2buf_wr_addr0, width: 14
  input :cdma2buf_wr_data0, width: 64
  input :cdma2buf_wr_en0
  input :cdma2buf_wr_sel0
  input :cdma2buf_wr_addr1, width: 14
  input :cdma2buf_wr_data1, width: 64
  input :cdma2buf_wr_en1
  input :cdma2buf_wr_sel1
  input :pwrbus_ram_pd, width: 32
  input :sc2buf_dat_rd_addr, width: 14
  input :sc2buf_dat_rd_en
  input :sc2buf_dat_rd_shift, width: 7
  input :sc2buf_dat_rd_next1_en
  input :sc2buf_dat_rd_next1_addr, width: 14
  output :sc2buf_dat_rd_data, width: 64
  output :sc2buf_dat_rd_valid
  input :sc2buf_wt_rd_addr, width: 14
  input :sc2buf_wt_rd_en
  output :sc2buf_wt_rd_data, width: 64
  output :sc2buf_wt_rd_valid

  wire :bank0_ram0_wr0_en_d0
  wire :bank0_ram0_wr1_en_d0
  wire :bank0_ram1_wr0_en_d0
  wire :bank0_ram1_wr1_en_d0
  wire :bank1_ram0_wr0_en_d0
  wire :bank1_ram0_wr1_en_d0
  wire :bank1_ram1_wr0_en_d0
  wire :bank1_ram1_wr1_en_d0
  wire :bank2_ram0_wr0_en_d0
  wire :bank2_ram0_wr1_en_d0
  wire :bank2_ram1_wr0_en_d0
  wire :bank2_ram1_wr1_en_d0
  wire :bank3_ram0_wr0_en_d0
  wire :bank3_ram0_wr1_en_d0
  wire :bank3_ram1_wr0_en_d0
  wire :bank3_ram1_wr1_en_d0
  wire :bank4_ram0_wr0_en_d0
  wire :bank4_ram0_wr1_en_d0
  wire :bank4_ram1_wr0_en_d0
  wire :bank4_ram1_wr1_en_d0
  wire :bank5_ram0_wr0_en_d0
  wire :bank5_ram0_wr1_en_d0
  wire :bank5_ram1_wr0_en_d0
  wire :bank5_ram1_wr1_en_d0
  wire :bank6_ram0_wr0_en_d0
  wire :bank6_ram0_wr1_en_d0
  wire :bank6_ram1_wr0_en_d0
  wire :bank6_ram1_wr1_en_d0
  wire :bank7_ram0_wr0_en_d0
  wire :bank7_ram0_wr1_en_d0
  wire :bank7_ram1_wr0_en_d0
  wire :bank7_ram1_wr1_en_d0
  wire :bank8_ram0_wr0_en_d0
  wire :bank8_ram0_wr1_en_d0
  wire :bank8_ram1_wr0_en_d0
  wire :bank8_ram1_wr1_en_d0
  wire :bank9_ram0_wr0_en_d0
  wire :bank9_ram0_wr1_en_d0
  wire :bank9_ram1_wr0_en_d0
  wire :bank9_ram1_wr1_en_d0
  wire :bank10_ram0_wr0_en_d0
  wire :bank10_ram0_wr1_en_d0
  wire :bank10_ram1_wr0_en_d0
  wire :bank10_ram1_wr1_en_d0
  wire :bank11_ram0_wr0_en_d0
  wire :bank11_ram0_wr1_en_d0
  wire :bank11_ram1_wr0_en_d0
  wire :bank11_ram1_wr1_en_d0
  wire :bank12_ram0_wr0_en_d0
  wire :bank12_ram0_wr1_en_d0
  wire :bank12_ram1_wr0_en_d0
  wire :bank12_ram1_wr1_en_d0
  wire :bank13_ram0_wr0_en_d0
  wire :bank13_ram0_wr1_en_d0
  wire :bank13_ram1_wr0_en_d0
  wire :bank13_ram1_wr1_en_d0
  wire :bank14_ram0_wr0_en_d0
  wire :bank14_ram0_wr1_en_d0
  wire :bank14_ram1_wr0_en_d0
  wire :bank14_ram1_wr1_en_d0
  wire :bank15_ram0_wr0_en_d0
  wire :bank15_ram0_wr1_en_d0
  wire :bank15_ram1_wr0_en_d0
  wire :bank15_ram1_wr1_en_d0
  wire :bank16_ram0_wr0_en_d0
  wire :bank16_ram0_wr1_en_d0
  wire :bank16_ram1_wr0_en_d0
  wire :bank16_ram1_wr1_en_d0
  wire :bank17_ram0_wr0_en_d0
  wire :bank17_ram0_wr1_en_d0
  wire :bank17_ram1_wr0_en_d0
  wire :bank17_ram1_wr1_en_d0
  wire :bank18_ram0_wr0_en_d0
  wire :bank18_ram0_wr1_en_d0
  wire :bank18_ram1_wr0_en_d0
  wire :bank18_ram1_wr1_en_d0
  wire :bank19_ram0_wr0_en_d0
  wire :bank19_ram0_wr1_en_d0
  wire :bank19_ram1_wr0_en_d0
  wire :bank19_ram1_wr1_en_d0
  wire :bank20_ram0_wr0_en_d0
  wire :bank20_ram0_wr1_en_d0
  wire :bank20_ram1_wr0_en_d0
  wire :bank20_ram1_wr1_en_d0
  wire :bank21_ram0_wr0_en_d0
  wire :bank21_ram0_wr1_en_d0
  wire :bank21_ram1_wr0_en_d0
  wire :bank21_ram1_wr1_en_d0
  wire :bank22_ram0_wr0_en_d0
  wire :bank22_ram0_wr1_en_d0
  wire :bank22_ram1_wr0_en_d0
  wire :bank22_ram1_wr1_en_d0
  wire :bank23_ram0_wr0_en_d0
  wire :bank23_ram0_wr1_en_d0
  wire :bank23_ram1_wr0_en_d0
  wire :bank23_ram1_wr1_en_d0
  wire :bank24_ram0_wr0_en_d0
  wire :bank24_ram0_wr1_en_d0
  wire :bank24_ram1_wr0_en_d0
  wire :bank24_ram1_wr1_en_d0
  wire :bank25_ram0_wr0_en_d0
  wire :bank25_ram0_wr1_en_d0
  wire :bank25_ram1_wr0_en_d0
  wire :bank25_ram1_wr1_en_d0
  wire :bank26_ram0_wr0_en_d0
  wire :bank26_ram0_wr1_en_d0
  wire :bank26_ram1_wr0_en_d0
  wire :bank26_ram1_wr1_en_d0
  wire :bank27_ram0_wr0_en_d0
  wire :bank27_ram0_wr1_en_d0
  wire :bank27_ram1_wr0_en_d0
  wire :bank27_ram1_wr1_en_d0
  wire :bank28_ram0_wr0_en_d0
  wire :bank28_ram0_wr1_en_d0
  wire :bank28_ram1_wr0_en_d0
  wire :bank28_ram1_wr1_en_d0
  wire :bank29_ram0_wr0_en_d0
  wire :bank29_ram0_wr1_en_d0
  wire :bank29_ram1_wr0_en_d0
  wire :bank29_ram1_wr1_en_d0
  wire :bank30_ram0_wr0_en_d0
  wire :bank30_ram0_wr1_en_d0
  wire :bank30_ram1_wr0_en_d0
  wire :bank30_ram1_wr1_en_d0
  wire :bank31_ram0_wr0_en_d0
  wire :bank31_ram0_wr1_en_d0
  wire :bank31_ram1_wr0_en_d0
  wire :bank31_ram1_wr1_en_d0
  wire :bank0_ram0_wr_en_d0
  wire :bank0_ram0_wr_en_d1
  wire :bank0_ram1_wr_en_d0
  wire :bank0_ram1_wr_en_d1
  wire :bank1_ram0_wr_en_d0
  wire :bank1_ram0_wr_en_d1
  wire :bank1_ram1_wr_en_d0
  wire :bank1_ram1_wr_en_d1
  wire :bank2_ram0_wr_en_d0
  wire :bank2_ram0_wr_en_d1
  wire :bank2_ram1_wr_en_d0
  wire :bank2_ram1_wr_en_d1
  wire :bank3_ram0_wr_en_d0
  wire :bank3_ram0_wr_en_d1
  wire :bank3_ram1_wr_en_d0
  wire :bank3_ram1_wr_en_d1
  wire :bank4_ram0_wr_en_d0
  wire :bank4_ram0_wr_en_d1
  wire :bank4_ram1_wr_en_d0
  wire :bank4_ram1_wr_en_d1
  wire :bank5_ram0_wr_en_d0
  wire :bank5_ram0_wr_en_d1
  wire :bank5_ram1_wr_en_d0
  wire :bank5_ram1_wr_en_d1
  wire :bank6_ram0_wr_en_d0
  wire :bank6_ram0_wr_en_d1
  wire :bank6_ram1_wr_en_d0
  wire :bank6_ram1_wr_en_d1
  wire :bank7_ram0_wr_en_d0
  wire :bank7_ram0_wr_en_d1
  wire :bank7_ram1_wr_en_d0
  wire :bank7_ram1_wr_en_d1
  wire :bank8_ram0_wr_en_d0
  wire :bank8_ram0_wr_en_d1
  wire :bank8_ram1_wr_en_d0
  wire :bank8_ram1_wr_en_d1
  wire :bank9_ram0_wr_en_d0
  wire :bank9_ram0_wr_en_d1
  wire :bank9_ram1_wr_en_d0
  wire :bank9_ram1_wr_en_d1
  wire :bank10_ram0_wr_en_d0
  wire :bank10_ram0_wr_en_d1
  wire :bank10_ram1_wr_en_d0
  wire :bank10_ram1_wr_en_d1
  wire :bank11_ram0_wr_en_d0
  wire :bank11_ram0_wr_en_d1
  wire :bank11_ram1_wr_en_d0
  wire :bank11_ram1_wr_en_d1
  wire :bank12_ram0_wr_en_d0
  wire :bank12_ram0_wr_en_d1
  wire :bank12_ram1_wr_en_d0
  wire :bank12_ram1_wr_en_d1
  wire :bank13_ram0_wr_en_d0
  wire :bank13_ram0_wr_en_d1
  wire :bank13_ram1_wr_en_d0
  wire :bank13_ram1_wr_en_d1
  wire :bank14_ram0_wr_en_d0
  wire :bank14_ram0_wr_en_d1
  wire :bank14_ram1_wr_en_d0
  wire :bank14_ram1_wr_en_d1
  wire :bank15_ram0_wr_en_d0
  wire :bank15_ram0_wr_en_d1
  wire :bank15_ram1_wr_en_d0
  wire :bank15_ram1_wr_en_d1
  wire :bank16_ram0_wr_en_d0
  wire :bank16_ram0_wr_en_d1
  wire :bank16_ram1_wr_en_d0
  wire :bank16_ram1_wr_en_d1
  wire :bank17_ram0_wr_en_d0
  wire :bank17_ram0_wr_en_d1
  wire :bank17_ram1_wr_en_d0
  wire :bank17_ram1_wr_en_d1
  wire :bank18_ram0_wr_en_d0
  wire :bank18_ram0_wr_en_d1
  wire :bank18_ram1_wr_en_d0
  wire :bank18_ram1_wr_en_d1
  wire :bank19_ram0_wr_en_d0
  wire :bank19_ram0_wr_en_d1
  wire :bank19_ram1_wr_en_d0
  wire :bank19_ram1_wr_en_d1
  wire :bank20_ram0_wr_en_d0
  wire :bank20_ram0_wr_en_d1
  wire :bank20_ram1_wr_en_d0
  wire :bank20_ram1_wr_en_d1
  wire :bank21_ram0_wr_en_d0
  wire :bank21_ram0_wr_en_d1
  wire :bank21_ram1_wr_en_d0
  wire :bank21_ram1_wr_en_d1
  wire :bank22_ram0_wr_en_d0
  wire :bank22_ram0_wr_en_d1
  wire :bank22_ram1_wr_en_d0
  wire :bank22_ram1_wr_en_d1
  wire :bank23_ram0_wr_en_d0
  wire :bank23_ram0_wr_en_d1
  wire :bank23_ram1_wr_en_d0
  wire :bank23_ram1_wr_en_d1
  wire :bank24_ram0_wr_en_d0
  wire :bank24_ram0_wr_en_d1
  wire :bank24_ram1_wr_en_d0
  wire :bank24_ram1_wr_en_d1
  wire :bank25_ram0_wr_en_d0
  wire :bank25_ram0_wr_en_d1
  wire :bank25_ram1_wr_en_d0
  wire :bank25_ram1_wr_en_d1
  wire :bank26_ram0_wr_en_d0
  wire :bank26_ram0_wr_en_d1
  wire :bank26_ram1_wr_en_d0
  wire :bank26_ram1_wr_en_d1
  wire :bank27_ram0_wr_en_d0
  wire :bank27_ram0_wr_en_d1
  wire :bank27_ram1_wr_en_d0
  wire :bank27_ram1_wr_en_d1
  wire :bank28_ram0_wr_en_d0
  wire :bank28_ram0_wr_en_d1
  wire :bank28_ram1_wr_en_d0
  wire :bank28_ram1_wr_en_d1
  wire :bank29_ram0_wr_en_d0
  wire :bank29_ram0_wr_en_d1
  wire :bank29_ram1_wr_en_d0
  wire :bank29_ram1_wr_en_d1
  wire :bank30_ram0_wr_en_d0
  wire :bank30_ram0_wr_en_d1
  wire :bank30_ram1_wr_en_d0
  wire :bank30_ram1_wr_en_d1
  wire :bank31_ram0_wr_en_d0
  wire :bank31_ram0_wr_en_d1
  wire :bank31_ram1_wr_en_d0
  wire :bank31_ram1_wr_en_d1
  wire :cdma2buf_wr_addr0_d1, width: 14
  wire :cdma2buf_wr_data0_d1, width: 64
  wire :cdma2buf_wr_addr1_d1, width: 14
  wire :cdma2buf_wr_data1_d1, width: 64
  wire :bank0_wr0_en_d0
  wire :bank0_wr0_en_d1
  wire :bank1_wr0_en_d0
  wire :bank1_wr0_en_d1
  wire :bank2_wr0_en_d0
  wire :bank2_wr0_en_d1
  wire :bank3_wr0_en_d0
  wire :bank3_wr0_en_d1
  wire :bank4_wr0_en_d0
  wire :bank4_wr0_en_d1
  wire :bank5_wr0_en_d0
  wire :bank5_wr0_en_d1
  wire :bank6_wr0_en_d0
  wire :bank6_wr0_en_d1
  wire :bank7_wr0_en_d0
  wire :bank7_wr0_en_d1
  wire :bank8_wr0_en_d0
  wire :bank8_wr0_en_d1
  wire :bank9_wr0_en_d0
  wire :bank9_wr0_en_d1
  wire :bank10_wr0_en_d0
  wire :bank10_wr0_en_d1
  wire :bank11_wr0_en_d0
  wire :bank11_wr0_en_d1
  wire :bank12_wr0_en_d0
  wire :bank12_wr0_en_d1
  wire :bank13_wr0_en_d0
  wire :bank13_wr0_en_d1
  wire :bank14_wr0_en_d0
  wire :bank14_wr0_en_d1
  wire :bank15_wr0_en_d0
  wire :bank15_wr0_en_d1
  wire :bank16_wr0_en_d0
  wire :bank16_wr0_en_d1
  wire :bank17_wr0_en_d0
  wire :bank17_wr0_en_d1
  wire :bank18_wr0_en_d0
  wire :bank18_wr0_en_d1
  wire :bank19_wr0_en_d0
  wire :bank19_wr0_en_d1
  wire :bank20_wr0_en_d0
  wire :bank20_wr0_en_d1
  wire :bank21_wr0_en_d0
  wire :bank21_wr0_en_d1
  wire :bank22_wr0_en_d0
  wire :bank22_wr0_en_d1
  wire :bank23_wr0_en_d0
  wire :bank23_wr0_en_d1
  wire :bank24_wr0_en_d0
  wire :bank24_wr0_en_d1
  wire :bank25_wr0_en_d0
  wire :bank25_wr0_en_d1
  wire :bank26_wr0_en_d0
  wire :bank26_wr0_en_d1
  wire :bank27_wr0_en_d0
  wire :bank27_wr0_en_d1
  wire :bank28_wr0_en_d0
  wire :bank28_wr0_en_d1
  wire :bank29_wr0_en_d0
  wire :bank29_wr0_en_d1
  wire :bank30_wr0_en_d0
  wire :bank30_wr0_en_d1
  wire :bank31_wr0_en_d0
  wire :bank31_wr0_en_d1
  wire :bank0_wr1_en_d0
  wire :bank0_wr1_en_d1
  wire :bank1_wr1_en_d0
  wire :bank1_wr1_en_d1
  wire :bank2_wr1_en_d0
  wire :bank2_wr1_en_d1
  wire :bank3_wr1_en_d0
  wire :bank3_wr1_en_d1
  wire :bank4_wr1_en_d0
  wire :bank4_wr1_en_d1
  wire :bank5_wr1_en_d0
  wire :bank5_wr1_en_d1
  wire :bank6_wr1_en_d0
  wire :bank6_wr1_en_d1
  wire :bank7_wr1_en_d0
  wire :bank7_wr1_en_d1
  wire :bank8_wr1_en_d0
  wire :bank8_wr1_en_d1
  wire :bank9_wr1_en_d0
  wire :bank9_wr1_en_d1
  wire :bank10_wr1_en_d0
  wire :bank10_wr1_en_d1
  wire :bank11_wr1_en_d0
  wire :bank11_wr1_en_d1
  wire :bank12_wr1_en_d0
  wire :bank12_wr1_en_d1
  wire :bank13_wr1_en_d0
  wire :bank13_wr1_en_d1
  wire :bank14_wr1_en_d0
  wire :bank14_wr1_en_d1
  wire :bank15_wr1_en_d0
  wire :bank15_wr1_en_d1
  wire :bank16_wr1_en_d0
  wire :bank16_wr1_en_d1
  wire :bank17_wr1_en_d0
  wire :bank17_wr1_en_d1
  wire :bank18_wr1_en_d0
  wire :bank18_wr1_en_d1
  wire :bank19_wr1_en_d0
  wire :bank19_wr1_en_d1
  wire :bank20_wr1_en_d0
  wire :bank20_wr1_en_d1
  wire :bank21_wr1_en_d0
  wire :bank21_wr1_en_d1
  wire :bank22_wr1_en_d0
  wire :bank22_wr1_en_d1
  wire :bank23_wr1_en_d0
  wire :bank23_wr1_en_d1
  wire :bank24_wr1_en_d0
  wire :bank24_wr1_en_d1
  wire :bank25_wr1_en_d0
  wire :bank25_wr1_en_d1
  wire :bank26_wr1_en_d0
  wire :bank26_wr1_en_d1
  wire :bank27_wr1_en_d0
  wire :bank27_wr1_en_d1
  wire :bank28_wr1_en_d0
  wire :bank28_wr1_en_d1
  wire :bank29_wr1_en_d0
  wire :bank29_wr1_en_d1
  wire :bank30_wr1_en_d0
  wire :bank30_wr1_en_d1
  wire :bank31_wr1_en_d0
  wire :bank31_wr1_en_d1
  wire :bank0_wr_addr_d1, width: 14
  wire :bank0_wr_data_d1, width: 64
  wire :bank1_wr_addr_d1, width: 14
  wire :bank1_wr_data_d1, width: 64
  wire :bank2_wr_addr_d1, width: 14
  wire :bank2_wr_data_d1, width: 64
  wire :bank3_wr_addr_d1, width: 14
  wire :bank3_wr_data_d1, width: 64
  wire :bank4_wr_addr_d1, width: 14
  wire :bank4_wr_data_d1, width: 64
  wire :bank5_wr_addr_d1, width: 14
  wire :bank5_wr_data_d1, width: 64
  wire :bank6_wr_addr_d1, width: 14
  wire :bank6_wr_data_d1, width: 64
  wire :bank7_wr_addr_d1, width: 14
  wire :bank7_wr_data_d1, width: 64
  wire :bank8_wr_addr_d1, width: 14
  wire :bank8_wr_data_d1, width: 64
  wire :bank9_wr_addr_d1, width: 14
  wire :bank9_wr_data_d1, width: 64
  wire :bank10_wr_addr_d1, width: 14
  wire :bank10_wr_data_d1, width: 64
  wire :bank11_wr_addr_d1, width: 14
  wire :bank11_wr_data_d1, width: 64
  wire :bank12_wr_addr_d1, width: 14
  wire :bank12_wr_data_d1, width: 64
  wire :bank13_wr_addr_d1, width: 14
  wire :bank13_wr_data_d1, width: 64
  wire :bank14_wr_addr_d1, width: 14
  wire :bank14_wr_data_d1, width: 64
  wire :bank15_wr_addr_d1, width: 14
  wire :bank15_wr_data_d1, width: 64
  wire :bank16_wr_addr_d1, width: 14
  wire :bank16_wr_data_d1, width: 64
  wire :bank17_wr_addr_d1, width: 14
  wire :bank17_wr_data_d1, width: 64
  wire :bank18_wr_addr_d1, width: 14
  wire :bank18_wr_data_d1, width: 64
  wire :bank19_wr_addr_d1, width: 14
  wire :bank19_wr_data_d1, width: 64
  wire :bank20_wr_addr_d1, width: 14
  wire :bank20_wr_data_d1, width: 64
  wire :bank21_wr_addr_d1, width: 14
  wire :bank21_wr_data_d1, width: 64
  wire :bank22_wr_addr_d1, width: 14
  wire :bank22_wr_data_d1, width: 64
  wire :bank23_wr_addr_d1, width: 14
  wire :bank23_wr_data_d1, width: 64
  wire :bank24_wr_addr_d1, width: 14
  wire :bank24_wr_data_d1, width: 64
  wire :bank25_wr_addr_d1, width: 14
  wire :bank25_wr_data_d1, width: 64
  wire :bank26_wr_addr_d1, width: 14
  wire :bank26_wr_data_d1, width: 64
  wire :bank27_wr_addr_d1, width: 14
  wire :bank27_wr_data_d1, width: 64
  wire :bank28_wr_addr_d1, width: 14
  wire :bank28_wr_data_d1, width: 64
  wire :bank29_wr_addr_d1, width: 14
  wire :bank29_wr_data_d1, width: 64
  wire :bank30_wr_addr_d1, width: 14
  wire :bank30_wr_data_d1, width: 64
  wire :bank31_wr_addr_d1, width: 14
  wire :bank31_wr_data_d1, width: 64
  wire :bank0_ram0_wr_addr_d1, width: 8
  wire :bank0_ram0_wr_data_d1, width: 64
  wire :bank0_ram1_wr_addr_d1, width: 8
  wire :bank0_ram1_wr_data_d1, width: 64
  wire :bank1_ram0_wr_addr_d1, width: 8
  wire :bank1_ram0_wr_data_d1, width: 64
  wire :bank1_ram1_wr_addr_d1, width: 8
  wire :bank1_ram1_wr_data_d1, width: 64
  wire :bank2_ram0_wr_addr_d1, width: 8
  wire :bank2_ram0_wr_data_d1, width: 64
  wire :bank2_ram1_wr_addr_d1, width: 8
  wire :bank2_ram1_wr_data_d1, width: 64
  wire :bank3_ram0_wr_addr_d1, width: 8
  wire :bank3_ram0_wr_data_d1, width: 64
  wire :bank3_ram1_wr_addr_d1, width: 8
  wire :bank3_ram1_wr_data_d1, width: 64
  wire :bank4_ram0_wr_addr_d1, width: 8
  wire :bank4_ram0_wr_data_d1, width: 64
  wire :bank4_ram1_wr_addr_d1, width: 8
  wire :bank4_ram1_wr_data_d1, width: 64
  wire :bank5_ram0_wr_addr_d1, width: 8
  wire :bank5_ram0_wr_data_d1, width: 64
  wire :bank5_ram1_wr_addr_d1, width: 8
  wire :bank5_ram1_wr_data_d1, width: 64
  wire :bank6_ram0_wr_addr_d1, width: 8
  wire :bank6_ram0_wr_data_d1, width: 64
  wire :bank6_ram1_wr_addr_d1, width: 8
  wire :bank6_ram1_wr_data_d1, width: 64
  wire :bank7_ram0_wr_addr_d1, width: 8
  wire :bank7_ram0_wr_data_d1, width: 64
  wire :bank7_ram1_wr_addr_d1, width: 8
  wire :bank7_ram1_wr_data_d1, width: 64
  wire :bank8_ram0_wr_addr_d1, width: 8
  wire :bank8_ram0_wr_data_d1, width: 64
  wire :bank8_ram1_wr_addr_d1, width: 8
  wire :bank8_ram1_wr_data_d1, width: 64
  wire :bank9_ram0_wr_addr_d1, width: 8
  wire :bank9_ram0_wr_data_d1, width: 64
  wire :bank9_ram1_wr_addr_d1, width: 8
  wire :bank9_ram1_wr_data_d1, width: 64
  wire :bank10_ram0_wr_addr_d1, width: 8
  wire :bank10_ram0_wr_data_d1, width: 64
  wire :bank10_ram1_wr_addr_d1, width: 8
  wire :bank10_ram1_wr_data_d1, width: 64
  wire :bank11_ram0_wr_addr_d1, width: 8
  wire :bank11_ram0_wr_data_d1, width: 64
  wire :bank11_ram1_wr_addr_d1, width: 8
  wire :bank11_ram1_wr_data_d1, width: 64
  wire :bank12_ram0_wr_addr_d1, width: 8
  wire :bank12_ram0_wr_data_d1, width: 64
  wire :bank12_ram1_wr_addr_d1, width: 8
  wire :bank12_ram1_wr_data_d1, width: 64
  wire :bank13_ram0_wr_addr_d1, width: 8
  wire :bank13_ram0_wr_data_d1, width: 64
  wire :bank13_ram1_wr_addr_d1, width: 8
  wire :bank13_ram1_wr_data_d1, width: 64
  wire :bank14_ram0_wr_addr_d1, width: 8
  wire :bank14_ram0_wr_data_d1, width: 64
  wire :bank14_ram1_wr_addr_d1, width: 8
  wire :bank14_ram1_wr_data_d1, width: 64
  wire :bank15_ram0_wr_addr_d1, width: 8
  wire :bank15_ram0_wr_data_d1, width: 64
  wire :bank15_ram1_wr_addr_d1, width: 8
  wire :bank15_ram1_wr_data_d1, width: 64
  wire :bank16_ram0_wr_addr_d1, width: 8
  wire :bank16_ram0_wr_data_d1, width: 64
  wire :bank16_ram1_wr_addr_d1, width: 8
  wire :bank16_ram1_wr_data_d1, width: 64
  wire :bank17_ram0_wr_addr_d1, width: 8
  wire :bank17_ram0_wr_data_d1, width: 64
  wire :bank17_ram1_wr_addr_d1, width: 8
  wire :bank17_ram1_wr_data_d1, width: 64
  wire :bank18_ram0_wr_addr_d1, width: 8
  wire :bank18_ram0_wr_data_d1, width: 64
  wire :bank18_ram1_wr_addr_d1, width: 8
  wire :bank18_ram1_wr_data_d1, width: 64
  wire :bank19_ram0_wr_addr_d1, width: 8
  wire :bank19_ram0_wr_data_d1, width: 64
  wire :bank19_ram1_wr_addr_d1, width: 8
  wire :bank19_ram1_wr_data_d1, width: 64
  wire :bank20_ram0_wr_addr_d1, width: 8
  wire :bank20_ram0_wr_data_d1, width: 64
  wire :bank20_ram1_wr_addr_d1, width: 8
  wire :bank20_ram1_wr_data_d1, width: 64
  wire :bank21_ram0_wr_addr_d1, width: 8
  wire :bank21_ram0_wr_data_d1, width: 64
  wire :bank21_ram1_wr_addr_d1, width: 8
  wire :bank21_ram1_wr_data_d1, width: 64
  wire :bank22_ram0_wr_addr_d1, width: 8
  wire :bank22_ram0_wr_data_d1, width: 64
  wire :bank22_ram1_wr_addr_d1, width: 8
  wire :bank22_ram1_wr_data_d1, width: 64
  wire :bank23_ram0_wr_addr_d1, width: 8
  wire :bank23_ram0_wr_data_d1, width: 64
  wire :bank23_ram1_wr_addr_d1, width: 8
  wire :bank23_ram1_wr_data_d1, width: 64
  wire :bank24_ram0_wr_addr_d1, width: 8
  wire :bank24_ram0_wr_data_d1, width: 64
  wire :bank24_ram1_wr_addr_d1, width: 8
  wire :bank24_ram1_wr_data_d1, width: 64
  wire :bank25_ram0_wr_addr_d1, width: 8
  wire :bank25_ram0_wr_data_d1, width: 64
  wire :bank25_ram1_wr_addr_d1, width: 8
  wire :bank25_ram1_wr_data_d1, width: 64
  wire :bank26_ram0_wr_addr_d1, width: 8
  wire :bank26_ram0_wr_data_d1, width: 64
  wire :bank26_ram1_wr_addr_d1, width: 8
  wire :bank26_ram1_wr_data_d1, width: 64
  wire :bank27_ram0_wr_addr_d1, width: 8
  wire :bank27_ram0_wr_data_d1, width: 64
  wire :bank27_ram1_wr_addr_d1, width: 8
  wire :bank27_ram1_wr_data_d1, width: 64
  wire :bank28_ram0_wr_addr_d1, width: 8
  wire :bank28_ram0_wr_data_d1, width: 64
  wire :bank28_ram1_wr_addr_d1, width: 8
  wire :bank28_ram1_wr_data_d1, width: 64
  wire :bank29_ram0_wr_addr_d1, width: 8
  wire :bank29_ram0_wr_data_d1, width: 64
  wire :bank29_ram1_wr_addr_d1, width: 8
  wire :bank29_ram1_wr_data_d1, width: 64
  wire :bank30_ram0_wr_addr_d1, width: 8
  wire :bank30_ram0_wr_data_d1, width: 64
  wire :bank30_ram1_wr_addr_d1, width: 8
  wire :bank30_ram1_wr_data_d1, width: 64
  wire :bank31_ram0_wr_addr_d1, width: 8
  wire :bank31_ram0_wr_data_d1, width: 64
  wire :bank31_ram1_wr_addr_d1, width: 8
  wire :bank31_ram1_wr_data_d1, width: 64
  wire :bank0_ram0_wr_en_d2
  wire :bank0_ram0_wr_addr_d2, width: 8
  wire :bank0_ram0_wr_data_d2, width: 64
  wire :bank0_ram1_wr_en_d2
  wire :bank0_ram1_wr_addr_d2, width: 8
  wire :bank0_ram1_wr_data_d2, width: 64
  wire :bank1_ram0_wr_en_d2
  wire :bank1_ram0_wr_addr_d2, width: 8
  wire :bank1_ram0_wr_data_d2, width: 64
  wire :bank1_ram1_wr_en_d2
  wire :bank1_ram1_wr_addr_d2, width: 8
  wire :bank1_ram1_wr_data_d2, width: 64
  wire :bank2_ram0_wr_en_d2
  wire :bank2_ram0_wr_addr_d2, width: 8
  wire :bank2_ram0_wr_data_d2, width: 64
  wire :bank2_ram1_wr_en_d2
  wire :bank2_ram1_wr_addr_d2, width: 8
  wire :bank2_ram1_wr_data_d2, width: 64
  wire :bank3_ram0_wr_en_d2
  wire :bank3_ram0_wr_addr_d2, width: 8
  wire :bank3_ram0_wr_data_d2, width: 64
  wire :bank3_ram1_wr_en_d2
  wire :bank3_ram1_wr_addr_d2, width: 8
  wire :bank3_ram1_wr_data_d2, width: 64
  wire :bank4_ram0_wr_en_d2
  wire :bank4_ram0_wr_addr_d2, width: 8
  wire :bank4_ram0_wr_data_d2, width: 64
  wire :bank4_ram1_wr_en_d2
  wire :bank4_ram1_wr_addr_d2, width: 8
  wire :bank4_ram1_wr_data_d2, width: 64
  wire :bank5_ram0_wr_en_d2
  wire :bank5_ram0_wr_addr_d2, width: 8
  wire :bank5_ram0_wr_data_d2, width: 64
  wire :bank5_ram1_wr_en_d2
  wire :bank5_ram1_wr_addr_d2, width: 8
  wire :bank5_ram1_wr_data_d2, width: 64
  wire :bank6_ram0_wr_en_d2
  wire :bank6_ram0_wr_addr_d2, width: 8
  wire :bank6_ram0_wr_data_d2, width: 64
  wire :bank6_ram1_wr_en_d2
  wire :bank6_ram1_wr_addr_d2, width: 8
  wire :bank6_ram1_wr_data_d2, width: 64
  wire :bank7_ram0_wr_en_d2
  wire :bank7_ram0_wr_addr_d2, width: 8
  wire :bank7_ram0_wr_data_d2, width: 64
  wire :bank7_ram1_wr_en_d2
  wire :bank7_ram1_wr_addr_d2, width: 8
  wire :bank7_ram1_wr_data_d2, width: 64
  wire :bank8_ram0_wr_en_d2
  wire :bank8_ram0_wr_addr_d2, width: 8
  wire :bank8_ram0_wr_data_d2, width: 64
  wire :bank8_ram1_wr_en_d2
  wire :bank8_ram1_wr_addr_d2, width: 8
  wire :bank8_ram1_wr_data_d2, width: 64
  wire :bank9_ram0_wr_en_d2
  wire :bank9_ram0_wr_addr_d2, width: 8
  wire :bank9_ram0_wr_data_d2, width: 64
  wire :bank9_ram1_wr_en_d2
  wire :bank9_ram1_wr_addr_d2, width: 8
  wire :bank9_ram1_wr_data_d2, width: 64
  wire :bank10_ram0_wr_en_d2
  wire :bank10_ram0_wr_addr_d2, width: 8
  wire :bank10_ram0_wr_data_d2, width: 64
  wire :bank10_ram1_wr_en_d2
  wire :bank10_ram1_wr_addr_d2, width: 8
  wire :bank10_ram1_wr_data_d2, width: 64
  wire :bank11_ram0_wr_en_d2
  wire :bank11_ram0_wr_addr_d2, width: 8
  wire :bank11_ram0_wr_data_d2, width: 64
  wire :bank11_ram1_wr_en_d2
  wire :bank11_ram1_wr_addr_d2, width: 8
  wire :bank11_ram1_wr_data_d2, width: 64
  wire :bank12_ram0_wr_en_d2
  wire :bank12_ram0_wr_addr_d2, width: 8
  wire :bank12_ram0_wr_data_d2, width: 64
  wire :bank12_ram1_wr_en_d2
  wire :bank12_ram1_wr_addr_d2, width: 8
  wire :bank12_ram1_wr_data_d2, width: 64
  wire :bank13_ram0_wr_en_d2
  wire :bank13_ram0_wr_addr_d2, width: 8
  wire :bank13_ram0_wr_data_d2, width: 64
  wire :bank13_ram1_wr_en_d2
  wire :bank13_ram1_wr_addr_d2, width: 8
  wire :bank13_ram1_wr_data_d2, width: 64
  wire :bank14_ram0_wr_en_d2
  wire :bank14_ram0_wr_addr_d2, width: 8
  wire :bank14_ram0_wr_data_d2, width: 64
  wire :bank14_ram1_wr_en_d2
  wire :bank14_ram1_wr_addr_d2, width: 8
  wire :bank14_ram1_wr_data_d2, width: 64
  wire :bank15_ram0_wr_en_d2
  wire :bank15_ram0_wr_addr_d2, width: 8
  wire :bank15_ram0_wr_data_d2, width: 64
  wire :bank15_ram1_wr_en_d2
  wire :bank15_ram1_wr_addr_d2, width: 8
  wire :bank15_ram1_wr_data_d2, width: 64
  wire :bank16_ram0_wr_en_d2
  wire :bank16_ram0_wr_addr_d2, width: 8
  wire :bank16_ram0_wr_data_d2, width: 64
  wire :bank16_ram1_wr_en_d2
  wire :bank16_ram1_wr_addr_d2, width: 8
  wire :bank16_ram1_wr_data_d2, width: 64
  wire :bank17_ram0_wr_en_d2
  wire :bank17_ram0_wr_addr_d2, width: 8
  wire :bank17_ram0_wr_data_d2, width: 64
  wire :bank17_ram1_wr_en_d2
  wire :bank17_ram1_wr_addr_d2, width: 8
  wire :bank17_ram1_wr_data_d2, width: 64
  wire :bank18_ram0_wr_en_d2
  wire :bank18_ram0_wr_addr_d2, width: 8
  wire :bank18_ram0_wr_data_d2, width: 64
  wire :bank18_ram1_wr_en_d2
  wire :bank18_ram1_wr_addr_d2, width: 8
  wire :bank18_ram1_wr_data_d2, width: 64
  wire :bank19_ram0_wr_en_d2
  wire :bank19_ram0_wr_addr_d2, width: 8
  wire :bank19_ram0_wr_data_d2, width: 64
  wire :bank19_ram1_wr_en_d2
  wire :bank19_ram1_wr_addr_d2, width: 8
  wire :bank19_ram1_wr_data_d2, width: 64
  wire :bank20_ram0_wr_en_d2
  wire :bank20_ram0_wr_addr_d2, width: 8
  wire :bank20_ram0_wr_data_d2, width: 64
  wire :bank20_ram1_wr_en_d2
  wire :bank20_ram1_wr_addr_d2, width: 8
  wire :bank20_ram1_wr_data_d2, width: 64
  wire :bank21_ram0_wr_en_d2
  wire :bank21_ram0_wr_addr_d2, width: 8
  wire :bank21_ram0_wr_data_d2, width: 64
  wire :bank21_ram1_wr_en_d2
  wire :bank21_ram1_wr_addr_d2, width: 8
  wire :bank21_ram1_wr_data_d2, width: 64
  wire :bank22_ram0_wr_en_d2
  wire :bank22_ram0_wr_addr_d2, width: 8
  wire :bank22_ram0_wr_data_d2, width: 64
  wire :bank22_ram1_wr_en_d2
  wire :bank22_ram1_wr_addr_d2, width: 8
  wire :bank22_ram1_wr_data_d2, width: 64
  wire :bank23_ram0_wr_en_d2
  wire :bank23_ram0_wr_addr_d2, width: 8
  wire :bank23_ram0_wr_data_d2, width: 64
  wire :bank23_ram1_wr_en_d2
  wire :bank23_ram1_wr_addr_d2, width: 8
  wire :bank23_ram1_wr_data_d2, width: 64
  wire :bank24_ram0_wr_en_d2
  wire :bank24_ram0_wr_addr_d2, width: 8
  wire :bank24_ram0_wr_data_d2, width: 64
  wire :bank24_ram1_wr_en_d2
  wire :bank24_ram1_wr_addr_d2, width: 8
  wire :bank24_ram1_wr_data_d2, width: 64
  wire :bank25_ram0_wr_en_d2
  wire :bank25_ram0_wr_addr_d2, width: 8
  wire :bank25_ram0_wr_data_d2, width: 64
  wire :bank25_ram1_wr_en_d2
  wire :bank25_ram1_wr_addr_d2, width: 8
  wire :bank25_ram1_wr_data_d2, width: 64
  wire :bank26_ram0_wr_en_d2
  wire :bank26_ram0_wr_addr_d2, width: 8
  wire :bank26_ram0_wr_data_d2, width: 64
  wire :bank26_ram1_wr_en_d2
  wire :bank26_ram1_wr_addr_d2, width: 8
  wire :bank26_ram1_wr_data_d2, width: 64
  wire :bank27_ram0_wr_en_d2
  wire :bank27_ram0_wr_addr_d2, width: 8
  wire :bank27_ram0_wr_data_d2, width: 64
  wire :bank27_ram1_wr_en_d2
  wire :bank27_ram1_wr_addr_d2, width: 8
  wire :bank27_ram1_wr_data_d2, width: 64
  wire :bank28_ram0_wr_en_d2
  wire :bank28_ram0_wr_addr_d2, width: 8
  wire :bank28_ram0_wr_data_d2, width: 64
  wire :bank28_ram1_wr_en_d2
  wire :bank28_ram1_wr_addr_d2, width: 8
  wire :bank28_ram1_wr_data_d2, width: 64
  wire :bank29_ram0_wr_en_d2
  wire :bank29_ram0_wr_addr_d2, width: 8
  wire :bank29_ram0_wr_data_d2, width: 64
  wire :bank29_ram1_wr_en_d2
  wire :bank29_ram1_wr_addr_d2, width: 8
  wire :bank29_ram1_wr_data_d2, width: 64
  wire :bank30_ram0_wr_en_d2
  wire :bank30_ram0_wr_addr_d2, width: 8
  wire :bank30_ram0_wr_data_d2, width: 64
  wire :bank30_ram1_wr_en_d2
  wire :bank30_ram1_wr_addr_d2, width: 8
  wire :bank30_ram1_wr_data_d2, width: 64
  wire :bank31_ram0_wr_en_d2
  wire :bank31_ram0_wr_addr_d2, width: 8
  wire :bank31_ram0_wr_data_d2, width: 64
  wire :bank31_ram1_wr_en_d2
  wire :bank31_ram1_wr_addr_d2, width: 8
  wire :bank31_ram1_wr_data_d2, width: 64
  wire :sc2buf_dat_rd_en0
  wire :sc2buf_dat_rd_en1
  wire :sc2buf_dat_rd_addr0, width: 14
  wire :sc2buf_dat_rd_addr1, width: 14
  wire :bank0_ram0_data_rd0_en
  wire :bank0_ram0_data_rd1_en
  wire :bank0_ram1_data_rd0_en
  wire :bank0_ram1_data_rd1_en
  wire :bank1_ram0_data_rd0_en
  wire :bank1_ram0_data_rd1_en
  wire :bank1_ram1_data_rd0_en
  wire :bank1_ram1_data_rd1_en
  wire :bank2_ram0_data_rd0_en
  wire :bank2_ram0_data_rd1_en
  wire :bank2_ram1_data_rd0_en
  wire :bank2_ram1_data_rd1_en
  wire :bank3_ram0_data_rd0_en
  wire :bank3_ram0_data_rd1_en
  wire :bank3_ram1_data_rd0_en
  wire :bank3_ram1_data_rd1_en
  wire :bank4_ram0_data_rd0_en
  wire :bank4_ram0_data_rd1_en
  wire :bank4_ram1_data_rd0_en
  wire :bank4_ram1_data_rd1_en
  wire :bank5_ram0_data_rd0_en
  wire :bank5_ram0_data_rd1_en
  wire :bank5_ram1_data_rd0_en
  wire :bank5_ram1_data_rd1_en
  wire :bank6_ram0_data_rd0_en
  wire :bank6_ram0_data_rd1_en
  wire :bank6_ram1_data_rd0_en
  wire :bank6_ram1_data_rd1_en
  wire :bank7_ram0_data_rd0_en
  wire :bank7_ram0_data_rd1_en
  wire :bank7_ram1_data_rd0_en
  wire :bank7_ram1_data_rd1_en
  wire :bank8_ram0_data_rd0_en
  wire :bank8_ram0_data_rd1_en
  wire :bank8_ram1_data_rd0_en
  wire :bank8_ram1_data_rd1_en
  wire :bank9_ram0_data_rd0_en
  wire :bank9_ram0_data_rd1_en
  wire :bank9_ram1_data_rd0_en
  wire :bank9_ram1_data_rd1_en
  wire :bank10_ram0_data_rd0_en
  wire :bank10_ram0_data_rd1_en
  wire :bank10_ram1_data_rd0_en
  wire :bank10_ram1_data_rd1_en
  wire :bank11_ram0_data_rd0_en
  wire :bank11_ram0_data_rd1_en
  wire :bank11_ram1_data_rd0_en
  wire :bank11_ram1_data_rd1_en
  wire :bank12_ram0_data_rd0_en
  wire :bank12_ram0_data_rd1_en
  wire :bank12_ram1_data_rd0_en
  wire :bank12_ram1_data_rd1_en
  wire :bank13_ram0_data_rd0_en
  wire :bank13_ram0_data_rd1_en
  wire :bank13_ram1_data_rd0_en
  wire :bank13_ram1_data_rd1_en
  wire :bank14_ram0_data_rd0_en
  wire :bank14_ram0_data_rd1_en
  wire :bank14_ram1_data_rd0_en
  wire :bank14_ram1_data_rd1_en
  wire :bank15_ram0_data_rd0_en
  wire :bank15_ram0_data_rd1_en
  wire :bank15_ram1_data_rd0_en
  wire :bank15_ram1_data_rd1_en
  wire :bank16_ram0_data_rd0_en
  wire :bank16_ram0_data_rd1_en
  wire :bank16_ram1_data_rd0_en
  wire :bank16_ram1_data_rd1_en
  wire :bank17_ram0_data_rd0_en
  wire :bank17_ram0_data_rd1_en
  wire :bank17_ram1_data_rd0_en
  wire :bank17_ram1_data_rd1_en
  wire :bank18_ram0_data_rd0_en
  wire :bank18_ram0_data_rd1_en
  wire :bank18_ram1_data_rd0_en
  wire :bank18_ram1_data_rd1_en
  wire :bank19_ram0_data_rd0_en
  wire :bank19_ram0_data_rd1_en
  wire :bank19_ram1_data_rd0_en
  wire :bank19_ram1_data_rd1_en
  wire :bank20_ram0_data_rd0_en
  wire :bank20_ram0_data_rd1_en
  wire :bank20_ram1_data_rd0_en
  wire :bank20_ram1_data_rd1_en
  wire :bank21_ram0_data_rd0_en
  wire :bank21_ram0_data_rd1_en
  wire :bank21_ram1_data_rd0_en
  wire :bank21_ram1_data_rd1_en
  wire :bank22_ram0_data_rd0_en
  wire :bank22_ram0_data_rd1_en
  wire :bank22_ram1_data_rd0_en
  wire :bank22_ram1_data_rd1_en
  wire :bank23_ram0_data_rd0_en
  wire :bank23_ram0_data_rd1_en
  wire :bank23_ram1_data_rd0_en
  wire :bank23_ram1_data_rd1_en
  wire :bank24_ram0_data_rd0_en
  wire :bank24_ram0_data_rd1_en
  wire :bank24_ram1_data_rd0_en
  wire :bank24_ram1_data_rd1_en
  wire :bank25_ram0_data_rd0_en
  wire :bank25_ram0_data_rd1_en
  wire :bank25_ram1_data_rd0_en
  wire :bank25_ram1_data_rd1_en
  wire :bank26_ram0_data_rd0_en
  wire :bank26_ram0_data_rd1_en
  wire :bank26_ram1_data_rd0_en
  wire :bank26_ram1_data_rd1_en
  wire :bank27_ram0_data_rd0_en
  wire :bank27_ram0_data_rd1_en
  wire :bank27_ram1_data_rd0_en
  wire :bank27_ram1_data_rd1_en
  wire :bank28_ram0_data_rd0_en
  wire :bank28_ram0_data_rd1_en
  wire :bank28_ram1_data_rd0_en
  wire :bank28_ram1_data_rd1_en
  wire :bank29_ram0_data_rd0_en
  wire :bank29_ram0_data_rd1_en
  wire :bank29_ram1_data_rd0_en
  wire :bank29_ram1_data_rd1_en
  wire :bank30_ram0_data_rd0_en
  wire :bank30_ram0_data_rd1_en
  wire :bank30_ram1_data_rd0_en
  wire :bank30_ram1_data_rd1_en
  wire :bank31_ram0_data_rd0_en
  wire :bank31_ram0_data_rd1_en
  wire :bank31_ram1_data_rd0_en
  wire :bank31_ram1_data_rd1_en
  wire :bank0_ram0_data_rd0_addr, width: 8
  wire :bank0_ram0_data_rd1_addr, width: 8
  wire :bank0_ram1_data_rd0_addr, width: 8
  wire :bank0_ram1_data_rd1_addr, width: 8
  wire :bank1_ram0_data_rd0_addr, width: 8
  wire :bank1_ram0_data_rd1_addr, width: 8
  wire :bank1_ram1_data_rd0_addr, width: 8
  wire :bank1_ram1_data_rd1_addr, width: 8
  wire :bank2_ram0_data_rd0_addr, width: 8
  wire :bank2_ram0_data_rd1_addr, width: 8
  wire :bank2_ram1_data_rd0_addr, width: 8
  wire :bank2_ram1_data_rd1_addr, width: 8
  wire :bank3_ram0_data_rd0_addr, width: 8
  wire :bank3_ram0_data_rd1_addr, width: 8
  wire :bank3_ram1_data_rd0_addr, width: 8
  wire :bank3_ram1_data_rd1_addr, width: 8
  wire :bank4_ram0_data_rd0_addr, width: 8
  wire :bank4_ram0_data_rd1_addr, width: 8
  wire :bank4_ram1_data_rd0_addr, width: 8
  wire :bank4_ram1_data_rd1_addr, width: 8
  wire :bank5_ram0_data_rd0_addr, width: 8
  wire :bank5_ram0_data_rd1_addr, width: 8
  wire :bank5_ram1_data_rd0_addr, width: 8
  wire :bank5_ram1_data_rd1_addr, width: 8
  wire :bank6_ram0_data_rd0_addr, width: 8
  wire :bank6_ram0_data_rd1_addr, width: 8
  wire :bank6_ram1_data_rd0_addr, width: 8
  wire :bank6_ram1_data_rd1_addr, width: 8
  wire :bank7_ram0_data_rd0_addr, width: 8
  wire :bank7_ram0_data_rd1_addr, width: 8
  wire :bank7_ram1_data_rd0_addr, width: 8
  wire :bank7_ram1_data_rd1_addr, width: 8
  wire :bank8_ram0_data_rd0_addr, width: 8
  wire :bank8_ram0_data_rd1_addr, width: 8
  wire :bank8_ram1_data_rd0_addr, width: 8
  wire :bank8_ram1_data_rd1_addr, width: 8
  wire :bank9_ram0_data_rd0_addr, width: 8
  wire :bank9_ram0_data_rd1_addr, width: 8
  wire :bank9_ram1_data_rd0_addr, width: 8
  wire :bank9_ram1_data_rd1_addr, width: 8
  wire :bank10_ram0_data_rd0_addr, width: 8
  wire :bank10_ram0_data_rd1_addr, width: 8
  wire :bank10_ram1_data_rd0_addr, width: 8
  wire :bank10_ram1_data_rd1_addr, width: 8
  wire :bank11_ram0_data_rd0_addr, width: 8
  wire :bank11_ram0_data_rd1_addr, width: 8
  wire :bank11_ram1_data_rd0_addr, width: 8
  wire :bank11_ram1_data_rd1_addr, width: 8
  wire :bank12_ram0_data_rd0_addr, width: 8
  wire :bank12_ram0_data_rd1_addr, width: 8
  wire :bank12_ram1_data_rd0_addr, width: 8
  wire :bank12_ram1_data_rd1_addr, width: 8
  wire :bank13_ram0_data_rd0_addr, width: 8
  wire :bank13_ram0_data_rd1_addr, width: 8
  wire :bank13_ram1_data_rd0_addr, width: 8
  wire :bank13_ram1_data_rd1_addr, width: 8
  wire :bank14_ram0_data_rd0_addr, width: 8
  wire :bank14_ram0_data_rd1_addr, width: 8
  wire :bank14_ram1_data_rd0_addr, width: 8
  wire :bank14_ram1_data_rd1_addr, width: 8
  wire :bank15_ram0_data_rd0_addr, width: 8
  wire :bank15_ram0_data_rd1_addr, width: 8
  wire :bank15_ram1_data_rd0_addr, width: 8
  wire :bank15_ram1_data_rd1_addr, width: 8
  wire :bank16_ram0_data_rd0_addr, width: 8
  wire :bank16_ram0_data_rd1_addr, width: 8
  wire :bank16_ram1_data_rd0_addr, width: 8
  wire :bank16_ram1_data_rd1_addr, width: 8
  wire :bank17_ram0_data_rd0_addr, width: 8
  wire :bank17_ram0_data_rd1_addr, width: 8
  wire :bank17_ram1_data_rd0_addr, width: 8
  wire :bank17_ram1_data_rd1_addr, width: 8
  wire :bank18_ram0_data_rd0_addr, width: 8
  wire :bank18_ram0_data_rd1_addr, width: 8
  wire :bank18_ram1_data_rd0_addr, width: 8
  wire :bank18_ram1_data_rd1_addr, width: 8
  wire :bank19_ram0_data_rd0_addr, width: 8
  wire :bank19_ram0_data_rd1_addr, width: 8
  wire :bank19_ram1_data_rd0_addr, width: 8
  wire :bank19_ram1_data_rd1_addr, width: 8
  wire :bank20_ram0_data_rd0_addr, width: 8
  wire :bank20_ram0_data_rd1_addr, width: 8
  wire :bank20_ram1_data_rd0_addr, width: 8
  wire :bank20_ram1_data_rd1_addr, width: 8
  wire :bank21_ram0_data_rd0_addr, width: 8
  wire :bank21_ram0_data_rd1_addr, width: 8
  wire :bank21_ram1_data_rd0_addr, width: 8
  wire :bank21_ram1_data_rd1_addr, width: 8
  wire :bank22_ram0_data_rd0_addr, width: 8
  wire :bank22_ram0_data_rd1_addr, width: 8
  wire :bank22_ram1_data_rd0_addr, width: 8
  wire :bank22_ram1_data_rd1_addr, width: 8
  wire :bank23_ram0_data_rd0_addr, width: 8
  wire :bank23_ram0_data_rd1_addr, width: 8
  wire :bank23_ram1_data_rd0_addr, width: 8
  wire :bank23_ram1_data_rd1_addr, width: 8
  wire :bank24_ram0_data_rd0_addr, width: 8
  wire :bank24_ram0_data_rd1_addr, width: 8
  wire :bank24_ram1_data_rd0_addr, width: 8
  wire :bank24_ram1_data_rd1_addr, width: 8
  wire :bank25_ram0_data_rd0_addr, width: 8
  wire :bank25_ram0_data_rd1_addr, width: 8
  wire :bank25_ram1_data_rd0_addr, width: 8
  wire :bank25_ram1_data_rd1_addr, width: 8
  wire :bank26_ram0_data_rd0_addr, width: 8
  wire :bank26_ram0_data_rd1_addr, width: 8
  wire :bank26_ram1_data_rd0_addr, width: 8
  wire :bank26_ram1_data_rd1_addr, width: 8
  wire :bank27_ram0_data_rd0_addr, width: 8
  wire :bank27_ram0_data_rd1_addr, width: 8
  wire :bank27_ram1_data_rd0_addr, width: 8
  wire :bank27_ram1_data_rd1_addr, width: 8
  wire :bank28_ram0_data_rd0_addr, width: 8
  wire :bank28_ram0_data_rd1_addr, width: 8
  wire :bank28_ram1_data_rd0_addr, width: 8
  wire :bank28_ram1_data_rd1_addr, width: 8
  wire :bank29_ram0_data_rd0_addr, width: 8
  wire :bank29_ram0_data_rd1_addr, width: 8
  wire :bank29_ram1_data_rd0_addr, width: 8
  wire :bank29_ram1_data_rd1_addr, width: 8
  wire :bank30_ram0_data_rd0_addr, width: 8
  wire :bank30_ram0_data_rd1_addr, width: 8
  wire :bank30_ram1_data_rd0_addr, width: 8
  wire :bank30_ram1_data_rd1_addr, width: 8
  wire :bank31_ram0_data_rd0_addr, width: 8
  wire :bank31_ram0_data_rd1_addr, width: 8
  wire :bank31_ram1_data_rd0_addr, width: 8
  wire :bank31_ram1_data_rd1_addr, width: 8
  wire :bank0_ram0_data_rd0_en_d1
  wire :bank0_ram0_data_rd0_en_d2
  wire :bank0_ram0_data_rd1_en_d1
  wire :bank0_ram0_data_rd1_en_d2
  wire :bank0_ram1_data_rd0_en_d1
  wire :bank0_ram1_data_rd0_en_d2
  wire :bank0_ram1_data_rd1_en_d1
  wire :bank0_ram1_data_rd1_en_d2
  wire :bank1_ram0_data_rd0_en_d1
  wire :bank1_ram0_data_rd0_en_d2
  wire :bank1_ram0_data_rd1_en_d1
  wire :bank1_ram0_data_rd1_en_d2
  wire :bank1_ram1_data_rd0_en_d1
  wire :bank1_ram1_data_rd0_en_d2
  wire :bank1_ram1_data_rd1_en_d1
  wire :bank1_ram1_data_rd1_en_d2
  wire :bank2_ram0_data_rd0_en_d1
  wire :bank2_ram0_data_rd0_en_d2
  wire :bank2_ram0_data_rd1_en_d1
  wire :bank2_ram0_data_rd1_en_d2
  wire :bank2_ram1_data_rd0_en_d1
  wire :bank2_ram1_data_rd0_en_d2
  wire :bank2_ram1_data_rd1_en_d1
  wire :bank2_ram1_data_rd1_en_d2
  wire :bank3_ram0_data_rd0_en_d1
  wire :bank3_ram0_data_rd0_en_d2
  wire :bank3_ram0_data_rd1_en_d1
  wire :bank3_ram0_data_rd1_en_d2
  wire :bank3_ram1_data_rd0_en_d1
  wire :bank3_ram1_data_rd0_en_d2
  wire :bank3_ram1_data_rd1_en_d1
  wire :bank3_ram1_data_rd1_en_d2
  wire :bank4_ram0_data_rd0_en_d1
  wire :bank4_ram0_data_rd0_en_d2
  wire :bank4_ram0_data_rd1_en_d1
  wire :bank4_ram0_data_rd1_en_d2
  wire :bank4_ram1_data_rd0_en_d1
  wire :bank4_ram1_data_rd0_en_d2
  wire :bank4_ram1_data_rd1_en_d1
  wire :bank4_ram1_data_rd1_en_d2
  wire :bank5_ram0_data_rd0_en_d1
  wire :bank5_ram0_data_rd0_en_d2
  wire :bank5_ram0_data_rd1_en_d1
  wire :bank5_ram0_data_rd1_en_d2
  wire :bank5_ram1_data_rd0_en_d1
  wire :bank5_ram1_data_rd0_en_d2
  wire :bank5_ram1_data_rd1_en_d1
  wire :bank5_ram1_data_rd1_en_d2
  wire :bank6_ram0_data_rd0_en_d1
  wire :bank6_ram0_data_rd0_en_d2
  wire :bank6_ram0_data_rd1_en_d1
  wire :bank6_ram0_data_rd1_en_d2
  wire :bank6_ram1_data_rd0_en_d1
  wire :bank6_ram1_data_rd0_en_d2
  wire :bank6_ram1_data_rd1_en_d1
  wire :bank6_ram1_data_rd1_en_d2
  wire :bank7_ram0_data_rd0_en_d1
  wire :bank7_ram0_data_rd0_en_d2
  wire :bank7_ram0_data_rd1_en_d1
  wire :bank7_ram0_data_rd1_en_d2
  wire :bank7_ram1_data_rd0_en_d1
  wire :bank7_ram1_data_rd0_en_d2
  wire :bank7_ram1_data_rd1_en_d1
  wire :bank7_ram1_data_rd1_en_d2
  wire :bank8_ram0_data_rd0_en_d1
  wire :bank8_ram0_data_rd0_en_d2
  wire :bank8_ram0_data_rd1_en_d1
  wire :bank8_ram0_data_rd1_en_d2
  wire :bank8_ram1_data_rd0_en_d1
  wire :bank8_ram1_data_rd0_en_d2
  wire :bank8_ram1_data_rd1_en_d1
  wire :bank8_ram1_data_rd1_en_d2
  wire :bank9_ram0_data_rd0_en_d1
  wire :bank9_ram0_data_rd0_en_d2
  wire :bank9_ram0_data_rd1_en_d1
  wire :bank9_ram0_data_rd1_en_d2
  wire :bank9_ram1_data_rd0_en_d1
  wire :bank9_ram1_data_rd0_en_d2
  wire :bank9_ram1_data_rd1_en_d1
  wire :bank9_ram1_data_rd1_en_d2
  wire :bank10_ram0_data_rd0_en_d1
  wire :bank10_ram0_data_rd0_en_d2
  wire :bank10_ram0_data_rd1_en_d1
  wire :bank10_ram0_data_rd1_en_d2
  wire :bank10_ram1_data_rd0_en_d1
  wire :bank10_ram1_data_rd0_en_d2
  wire :bank10_ram1_data_rd1_en_d1
  wire :bank10_ram1_data_rd1_en_d2
  wire :bank11_ram0_data_rd0_en_d1
  wire :bank11_ram0_data_rd0_en_d2
  wire :bank11_ram0_data_rd1_en_d1
  wire :bank11_ram0_data_rd1_en_d2
  wire :bank11_ram1_data_rd0_en_d1
  wire :bank11_ram1_data_rd0_en_d2
  wire :bank11_ram1_data_rd1_en_d1
  wire :bank11_ram1_data_rd1_en_d2
  wire :bank12_ram0_data_rd0_en_d1
  wire :bank12_ram0_data_rd0_en_d2
  wire :bank12_ram0_data_rd1_en_d1
  wire :bank12_ram0_data_rd1_en_d2
  wire :bank12_ram1_data_rd0_en_d1
  wire :bank12_ram1_data_rd0_en_d2
  wire :bank12_ram1_data_rd1_en_d1
  wire :bank12_ram1_data_rd1_en_d2
  wire :bank13_ram0_data_rd0_en_d1
  wire :bank13_ram0_data_rd0_en_d2
  wire :bank13_ram0_data_rd1_en_d1
  wire :bank13_ram0_data_rd1_en_d2
  wire :bank13_ram1_data_rd0_en_d1
  wire :bank13_ram1_data_rd0_en_d2
  wire :bank13_ram1_data_rd1_en_d1
  wire :bank13_ram1_data_rd1_en_d2
  wire :bank14_ram0_data_rd0_en_d1
  wire :bank14_ram0_data_rd0_en_d2
  wire :bank14_ram0_data_rd1_en_d1
  wire :bank14_ram0_data_rd1_en_d2
  wire :bank14_ram1_data_rd0_en_d1
  wire :bank14_ram1_data_rd0_en_d2
  wire :bank14_ram1_data_rd1_en_d1
  wire :bank14_ram1_data_rd1_en_d2
  wire :bank15_ram0_data_rd0_en_d1
  wire :bank15_ram0_data_rd0_en_d2
  wire :bank15_ram0_data_rd1_en_d1
  wire :bank15_ram0_data_rd1_en_d2
  wire :bank15_ram1_data_rd0_en_d1
  wire :bank15_ram1_data_rd0_en_d2
  wire :bank15_ram1_data_rd1_en_d1
  wire :bank15_ram1_data_rd1_en_d2
  wire :bank16_ram0_data_rd0_en_d1
  wire :bank16_ram0_data_rd0_en_d2
  wire :bank16_ram0_data_rd1_en_d1
  wire :bank16_ram0_data_rd1_en_d2
  wire :bank16_ram1_data_rd0_en_d1
  wire :bank16_ram1_data_rd0_en_d2
  wire :bank16_ram1_data_rd1_en_d1
  wire :bank16_ram1_data_rd1_en_d2
  wire :bank17_ram0_data_rd0_en_d1
  wire :bank17_ram0_data_rd0_en_d2
  wire :bank17_ram0_data_rd1_en_d1
  wire :bank17_ram0_data_rd1_en_d2
  wire :bank17_ram1_data_rd0_en_d1
  wire :bank17_ram1_data_rd0_en_d2
  wire :bank17_ram1_data_rd1_en_d1
  wire :bank17_ram1_data_rd1_en_d2
  wire :bank18_ram0_data_rd0_en_d1
  wire :bank18_ram0_data_rd0_en_d2
  wire :bank18_ram0_data_rd1_en_d1
  wire :bank18_ram0_data_rd1_en_d2
  wire :bank18_ram1_data_rd0_en_d1
  wire :bank18_ram1_data_rd0_en_d2
  wire :bank18_ram1_data_rd1_en_d1
  wire :bank18_ram1_data_rd1_en_d2
  wire :bank19_ram0_data_rd0_en_d1
  wire :bank19_ram0_data_rd0_en_d2
  wire :bank19_ram0_data_rd1_en_d1
  wire :bank19_ram0_data_rd1_en_d2
  wire :bank19_ram1_data_rd0_en_d1
  wire :bank19_ram1_data_rd0_en_d2
  wire :bank19_ram1_data_rd1_en_d1
  wire :bank19_ram1_data_rd1_en_d2
  wire :bank20_ram0_data_rd0_en_d1
  wire :bank20_ram0_data_rd0_en_d2
  wire :bank20_ram0_data_rd1_en_d1
  wire :bank20_ram0_data_rd1_en_d2
  wire :bank20_ram1_data_rd0_en_d1
  wire :bank20_ram1_data_rd0_en_d2
  wire :bank20_ram1_data_rd1_en_d1
  wire :bank20_ram1_data_rd1_en_d2
  wire :bank21_ram0_data_rd0_en_d1
  wire :bank21_ram0_data_rd0_en_d2
  wire :bank21_ram0_data_rd1_en_d1
  wire :bank21_ram0_data_rd1_en_d2
  wire :bank21_ram1_data_rd0_en_d1
  wire :bank21_ram1_data_rd0_en_d2
  wire :bank21_ram1_data_rd1_en_d1
  wire :bank21_ram1_data_rd1_en_d2
  wire :bank22_ram0_data_rd0_en_d1
  wire :bank22_ram0_data_rd0_en_d2
  wire :bank22_ram0_data_rd1_en_d1
  wire :bank22_ram0_data_rd1_en_d2
  wire :bank22_ram1_data_rd0_en_d1
  wire :bank22_ram1_data_rd0_en_d2
  wire :bank22_ram1_data_rd1_en_d1
  wire :bank22_ram1_data_rd1_en_d2
  wire :bank23_ram0_data_rd0_en_d1
  wire :bank23_ram0_data_rd0_en_d2
  wire :bank23_ram0_data_rd1_en_d1
  wire :bank23_ram0_data_rd1_en_d2
  wire :bank23_ram1_data_rd0_en_d1
  wire :bank23_ram1_data_rd0_en_d2
  wire :bank23_ram1_data_rd1_en_d1
  wire :bank23_ram1_data_rd1_en_d2
  wire :bank24_ram0_data_rd0_en_d1
  wire :bank24_ram0_data_rd0_en_d2
  wire :bank24_ram0_data_rd1_en_d1
  wire :bank24_ram0_data_rd1_en_d2
  wire :bank24_ram1_data_rd0_en_d1
  wire :bank24_ram1_data_rd0_en_d2
  wire :bank24_ram1_data_rd1_en_d1
  wire :bank24_ram1_data_rd1_en_d2
  wire :bank25_ram0_data_rd0_en_d1
  wire :bank25_ram0_data_rd0_en_d2
  wire :bank25_ram0_data_rd1_en_d1
  wire :bank25_ram0_data_rd1_en_d2
  wire :bank25_ram1_data_rd0_en_d1
  wire :bank25_ram1_data_rd0_en_d2
  wire :bank25_ram1_data_rd1_en_d1
  wire :bank25_ram1_data_rd1_en_d2
  wire :bank26_ram0_data_rd0_en_d1
  wire :bank26_ram0_data_rd0_en_d2
  wire :bank26_ram0_data_rd1_en_d1
  wire :bank26_ram0_data_rd1_en_d2
  wire :bank26_ram1_data_rd0_en_d1
  wire :bank26_ram1_data_rd0_en_d2
  wire :bank26_ram1_data_rd1_en_d1
  wire :bank26_ram1_data_rd1_en_d2
  wire :bank27_ram0_data_rd0_en_d1
  wire :bank27_ram0_data_rd0_en_d2
  wire :bank27_ram0_data_rd1_en_d1
  wire :bank27_ram0_data_rd1_en_d2
  wire :bank27_ram1_data_rd0_en_d1
  wire :bank27_ram1_data_rd0_en_d2
  wire :bank27_ram1_data_rd1_en_d1
  wire :bank27_ram1_data_rd1_en_d2
  wire :bank28_ram0_data_rd0_en_d1
  wire :bank28_ram0_data_rd0_en_d2
  wire :bank28_ram0_data_rd1_en_d1
  wire :bank28_ram0_data_rd1_en_d2
  wire :bank28_ram1_data_rd0_en_d1
  wire :bank28_ram1_data_rd0_en_d2
  wire :bank28_ram1_data_rd1_en_d1
  wire :bank28_ram1_data_rd1_en_d2
  wire :bank29_ram0_data_rd0_en_d1
  wire :bank29_ram0_data_rd0_en_d2
  wire :bank29_ram0_data_rd1_en_d1
  wire :bank29_ram0_data_rd1_en_d2
  wire :bank29_ram1_data_rd0_en_d1
  wire :bank29_ram1_data_rd0_en_d2
  wire :bank29_ram1_data_rd1_en_d1
  wire :bank29_ram1_data_rd1_en_d2
  wire :bank30_ram0_data_rd0_en_d1
  wire :bank30_ram0_data_rd0_en_d2
  wire :bank30_ram0_data_rd1_en_d1
  wire :bank30_ram0_data_rd1_en_d2
  wire :bank30_ram1_data_rd0_en_d1
  wire :bank30_ram1_data_rd0_en_d2
  wire :bank30_ram1_data_rd1_en_d1
  wire :bank30_ram1_data_rd1_en_d2
  wire :bank31_ram0_data_rd0_en_d1
  wire :bank31_ram0_data_rd0_en_d2
  wire :bank31_ram0_data_rd1_en_d1
  wire :bank31_ram0_data_rd1_en_d2
  wire :bank31_ram1_data_rd0_en_d1
  wire :bank31_ram1_data_rd0_en_d2
  wire :bank31_ram1_data_rd1_en_d1
  wire :bank31_ram1_data_rd1_en_d2
  wire :bank0_ram0_data_rd0_valid
  wire :bank0_ram0_data_rd1_valid
  wire :bank0_ram1_data_rd0_valid
  wire :bank0_ram1_data_rd1_valid
  wire :bank1_ram0_data_rd0_valid
  wire :bank1_ram0_data_rd1_valid
  wire :bank1_ram1_data_rd0_valid
  wire :bank1_ram1_data_rd1_valid
  wire :bank2_ram0_data_rd0_valid
  wire :bank2_ram0_data_rd1_valid
  wire :bank2_ram1_data_rd0_valid
  wire :bank2_ram1_data_rd1_valid
  wire :bank3_ram0_data_rd0_valid
  wire :bank3_ram0_data_rd1_valid
  wire :bank3_ram1_data_rd0_valid
  wire :bank3_ram1_data_rd1_valid
  wire :bank4_ram0_data_rd0_valid
  wire :bank4_ram0_data_rd1_valid
  wire :bank4_ram1_data_rd0_valid
  wire :bank4_ram1_data_rd1_valid
  wire :bank5_ram0_data_rd0_valid
  wire :bank5_ram0_data_rd1_valid
  wire :bank5_ram1_data_rd0_valid
  wire :bank5_ram1_data_rd1_valid
  wire :bank6_ram0_data_rd0_valid
  wire :bank6_ram0_data_rd1_valid
  wire :bank6_ram1_data_rd0_valid
  wire :bank6_ram1_data_rd1_valid
  wire :bank7_ram0_data_rd0_valid
  wire :bank7_ram0_data_rd1_valid
  wire :bank7_ram1_data_rd0_valid
  wire :bank7_ram1_data_rd1_valid
  wire :bank8_ram0_data_rd0_valid
  wire :bank8_ram0_data_rd1_valid
  wire :bank8_ram1_data_rd0_valid
  wire :bank8_ram1_data_rd1_valid
  wire :bank9_ram0_data_rd0_valid
  wire :bank9_ram0_data_rd1_valid
  wire :bank9_ram1_data_rd0_valid
  wire :bank9_ram1_data_rd1_valid
  wire :bank10_ram0_data_rd0_valid
  wire :bank10_ram0_data_rd1_valid
  wire :bank10_ram1_data_rd0_valid
  wire :bank10_ram1_data_rd1_valid
  wire :bank11_ram0_data_rd0_valid
  wire :bank11_ram0_data_rd1_valid
  wire :bank11_ram1_data_rd0_valid
  wire :bank11_ram1_data_rd1_valid
  wire :bank12_ram0_data_rd0_valid
  wire :bank12_ram0_data_rd1_valid
  wire :bank12_ram1_data_rd0_valid
  wire :bank12_ram1_data_rd1_valid
  wire :bank13_ram0_data_rd0_valid
  wire :bank13_ram0_data_rd1_valid
  wire :bank13_ram1_data_rd0_valid
  wire :bank13_ram1_data_rd1_valid
  wire :bank14_ram0_data_rd0_valid
  wire :bank14_ram0_data_rd1_valid
  wire :bank14_ram1_data_rd0_valid
  wire :bank14_ram1_data_rd1_valid
  wire :bank15_ram0_data_rd0_valid
  wire :bank15_ram0_data_rd1_valid
  wire :bank15_ram1_data_rd0_valid
  wire :bank15_ram1_data_rd1_valid
  wire :bank16_ram0_data_rd0_valid
  wire :bank16_ram0_data_rd1_valid
  wire :bank16_ram1_data_rd0_valid
  wire :bank16_ram1_data_rd1_valid
  wire :bank17_ram0_data_rd0_valid
  wire :bank17_ram0_data_rd1_valid
  wire :bank17_ram1_data_rd0_valid
  wire :bank17_ram1_data_rd1_valid
  wire :bank18_ram0_data_rd0_valid
  wire :bank18_ram0_data_rd1_valid
  wire :bank18_ram1_data_rd0_valid
  wire :bank18_ram1_data_rd1_valid
  wire :bank19_ram0_data_rd0_valid
  wire :bank19_ram0_data_rd1_valid
  wire :bank19_ram1_data_rd0_valid
  wire :bank19_ram1_data_rd1_valid
  wire :bank20_ram0_data_rd0_valid
  wire :bank20_ram0_data_rd1_valid
  wire :bank20_ram1_data_rd0_valid
  wire :bank20_ram1_data_rd1_valid
  wire :bank21_ram0_data_rd0_valid
  wire :bank21_ram0_data_rd1_valid
  wire :bank21_ram1_data_rd0_valid
  wire :bank21_ram1_data_rd1_valid
  wire :bank22_ram0_data_rd0_valid
  wire :bank22_ram0_data_rd1_valid
  wire :bank22_ram1_data_rd0_valid
  wire :bank22_ram1_data_rd1_valid
  wire :bank23_ram0_data_rd0_valid
  wire :bank23_ram0_data_rd1_valid
  wire :bank23_ram1_data_rd0_valid
  wire :bank23_ram1_data_rd1_valid
  wire :bank24_ram0_data_rd0_valid
  wire :bank24_ram0_data_rd1_valid
  wire :bank24_ram1_data_rd0_valid
  wire :bank24_ram1_data_rd1_valid
  wire :bank25_ram0_data_rd0_valid
  wire :bank25_ram0_data_rd1_valid
  wire :bank25_ram1_data_rd0_valid
  wire :bank25_ram1_data_rd1_valid
  wire :bank26_ram0_data_rd0_valid
  wire :bank26_ram0_data_rd1_valid
  wire :bank26_ram1_data_rd0_valid
  wire :bank26_ram1_data_rd1_valid
  wire :bank27_ram0_data_rd0_valid
  wire :bank27_ram0_data_rd1_valid
  wire :bank27_ram1_data_rd0_valid
  wire :bank27_ram1_data_rd1_valid
  wire :bank28_ram0_data_rd0_valid
  wire :bank28_ram0_data_rd1_valid
  wire :bank28_ram1_data_rd0_valid
  wire :bank28_ram1_data_rd1_valid
  wire :bank29_ram0_data_rd0_valid
  wire :bank29_ram0_data_rd1_valid
  wire :bank29_ram1_data_rd0_valid
  wire :bank29_ram1_data_rd1_valid
  wire :bank30_ram0_data_rd0_valid
  wire :bank30_ram0_data_rd1_valid
  wire :bank30_ram1_data_rd0_valid
  wire :bank30_ram1_data_rd1_valid
  wire :bank31_ram0_data_rd0_valid
  wire :bank31_ram0_data_rd1_valid
  wire :bank31_ram1_data_rd0_valid
  wire :bank31_ram1_data_rd1_valid
  wire :sc2buf_dat_rd_valid0
  wire :sc2buf_dat_rd_valid1
  wire :sc2buf_dat_rd_valid_w
  wire :sc2buf_dat_rd_valid_w_d1
  wire :sc2buf_dat_rd_valid_w_d2
  wire :sc2buf_dat_rd_valid_w_d3
  wire :sc2buf_dat_rd_valid_w_d4
  wire :bank0_ram0_rd_data, width: 64
  wire :bank0_ram1_rd_data, width: 64
  wire :bank1_ram0_rd_data, width: 64
  wire :bank1_ram1_rd_data, width: 64
  wire :bank2_ram0_rd_data, width: 64
  wire :bank2_ram1_rd_data, width: 64
  wire :bank3_ram0_rd_data, width: 64
  wire :bank3_ram1_rd_data, width: 64
  wire :bank4_ram0_rd_data, width: 64
  wire :bank4_ram1_rd_data, width: 64
  wire :bank5_ram0_rd_data, width: 64
  wire :bank5_ram1_rd_data, width: 64
  wire :bank6_ram0_rd_data, width: 64
  wire :bank6_ram1_rd_data, width: 64
  wire :bank7_ram0_rd_data, width: 64
  wire :bank7_ram1_rd_data, width: 64
  wire :bank8_ram0_rd_data, width: 64
  wire :bank8_ram1_rd_data, width: 64
  wire :bank9_ram0_rd_data, width: 64
  wire :bank9_ram1_rd_data, width: 64
  wire :bank10_ram0_rd_data, width: 64
  wire :bank10_ram1_rd_data, width: 64
  wire :bank11_ram0_rd_data, width: 64
  wire :bank11_ram1_rd_data, width: 64
  wire :bank12_ram0_rd_data, width: 64
  wire :bank12_ram1_rd_data, width: 64
  wire :bank13_ram0_rd_data, width: 64
  wire :bank13_ram1_rd_data, width: 64
  wire :bank14_ram0_rd_data, width: 64
  wire :bank14_ram1_rd_data, width: 64
  wire :bank15_ram0_rd_data, width: 64
  wire :bank15_ram1_rd_data, width: 64
  wire :bank16_ram0_rd_data, width: 64
  wire :bank16_ram1_rd_data, width: 64
  wire :bank17_ram0_rd_data, width: 64
  wire :bank17_ram1_rd_data, width: 64
  wire :bank18_ram0_rd_data, width: 64
  wire :bank18_ram1_rd_data, width: 64
  wire :bank19_ram0_rd_data, width: 64
  wire :bank19_ram1_rd_data, width: 64
  wire :bank20_ram0_rd_data, width: 64
  wire :bank20_ram1_rd_data, width: 64
  wire :bank21_ram0_rd_data, width: 64
  wire :bank21_ram1_rd_data, width: 64
  wire :bank22_ram0_rd_data, width: 64
  wire :bank22_ram1_rd_data, width: 64
  wire :bank23_ram0_rd_data, width: 64
  wire :bank23_ram1_rd_data, width: 64
  wire :bank24_ram0_rd_data, width: 64
  wire :bank24_ram1_rd_data, width: 64
  wire :bank25_ram0_rd_data, width: 64
  wire :bank25_ram1_rd_data, width: 64
  wire :bank26_ram0_rd_data, width: 64
  wire :bank26_ram1_rd_data, width: 64
  wire :bank27_ram0_rd_data, width: 64
  wire :bank27_ram1_rd_data, width: 64
  wire :bank28_ram0_rd_data, width: 64
  wire :bank28_ram1_rd_data, width: 64
  wire :bank29_ram0_rd_data, width: 64
  wire :bank29_ram1_rd_data, width: 64
  wire :bank30_ram0_rd_data, width: 64
  wire :bank30_ram1_rd_data, width: 64
  wire :bank31_ram0_rd_data, width: 64
  wire :bank31_ram1_rd_data, width: 64
  wire :bank0_data_rd0_data, width: 64
  wire :bank0_data_rd1_data, width: 64
  wire :bank1_data_rd0_data, width: 64
  wire :bank1_data_rd1_data, width: 64
  wire :bank2_data_rd0_data, width: 64
  wire :bank2_data_rd1_data, width: 64
  wire :bank3_data_rd0_data, width: 64
  wire :bank3_data_rd1_data, width: 64
  wire :bank4_data_rd0_data, width: 64
  wire :bank4_data_rd1_data, width: 64
  wire :bank5_data_rd0_data, width: 64
  wire :bank5_data_rd1_data, width: 64
  wire :bank6_data_rd0_data, width: 64
  wire :bank6_data_rd1_data, width: 64
  wire :bank7_data_rd0_data, width: 64
  wire :bank7_data_rd1_data, width: 64
  wire :bank8_data_rd0_data, width: 64
  wire :bank8_data_rd1_data, width: 64
  wire :bank9_data_rd0_data, width: 64
  wire :bank9_data_rd1_data, width: 64
  wire :bank10_data_rd0_data, width: 64
  wire :bank10_data_rd1_data, width: 64
  wire :bank11_data_rd0_data, width: 64
  wire :bank11_data_rd1_data, width: 64
  wire :bank12_data_rd0_data, width: 64
  wire :bank12_data_rd1_data, width: 64
  wire :bank13_data_rd0_data, width: 64
  wire :bank13_data_rd1_data, width: 64
  wire :bank14_data_rd0_data, width: 64
  wire :bank14_data_rd1_data, width: 64
  wire :bank15_data_rd0_data, width: 64
  wire :bank15_data_rd1_data, width: 64
  wire :bank16_data_rd0_data, width: 64
  wire :bank16_data_rd1_data, width: 64
  wire :bank17_data_rd0_data, width: 64
  wire :bank17_data_rd1_data, width: 64
  wire :bank18_data_rd0_data, width: 64
  wire :bank18_data_rd1_data, width: 64
  wire :bank19_data_rd0_data, width: 64
  wire :bank19_data_rd1_data, width: 64
  wire :bank20_data_rd0_data, width: 64
  wire :bank20_data_rd1_data, width: 64
  wire :bank21_data_rd0_data, width: 64
  wire :bank21_data_rd1_data, width: 64
  wire :bank22_data_rd0_data, width: 64
  wire :bank22_data_rd1_data, width: 64
  wire :bank23_data_rd0_data, width: 64
  wire :bank23_data_rd1_data, width: 64
  wire :bank24_data_rd0_data, width: 64
  wire :bank24_data_rd1_data, width: 64
  wire :bank25_data_rd0_data, width: 64
  wire :bank25_data_rd1_data, width: 64
  wire :bank26_data_rd0_data, width: 64
  wire :bank26_data_rd1_data, width: 64
  wire :bank27_data_rd0_data, width: 64
  wire :bank27_data_rd1_data, width: 64
  wire :bank28_data_rd0_data, width: 64
  wire :bank28_data_rd1_data, width: 64
  wire :bank29_data_rd0_data, width: 64
  wire :bank29_data_rd1_data, width: 64
  wire :bank30_data_rd0_data, width: 64
  wire :bank30_data_rd1_data, width: 64
  wire :bank31_data_rd0_data, width: 64
  wire :bank31_data_rd1_data, width: 64
  wire :sc2buf_dat_rd_shift_d1, width: 7
  wire :sc2buf_dat_rd_shift_d2, width: 7
  wire :sc2buf_dat_rd_shift_d3, width: 7
  wire :sc2buf_dat_rd_shift_d4, width: 7
  wire :sc2buf_dat_rd_shift_d5, width: 7
  wire :sc2buf_dat_rd_shift_5T, width: 7
  wire :l1group0_data_rd0_data, width: 64
  wire :l1group0_data_rd1_data, width: 64
  wire :l1group1_data_rd0_data, width: 64
  wire :l1group1_data_rd1_data, width: 64
  wire :l1group2_data_rd0_data, width: 64
  wire :l1group2_data_rd1_data, width: 64
  wire :l1group3_data_rd0_data, width: 64
  wire :l1group3_data_rd1_data, width: 64
  wire :l1group4_data_rd0_data, width: 64
  wire :l1group4_data_rd1_data, width: 64
  wire :l1group5_data_rd0_data, width: 64
  wire :l1group5_data_rd1_data, width: 64
  wire :l1group6_data_rd0_data, width: 64
  wire :l1group6_data_rd1_data, width: 64
  wire :l1group7_data_rd0_data, width: 64
  wire :l1group7_data_rd1_data, width: 64
  wire :l1group8_data_rd0_data, width: 64
  wire :l1group8_data_rd1_data, width: 64
  wire :l1group9_data_rd0_data, width: 64
  wire :l1group9_data_rd1_data, width: 64
  wire :l1group10_data_rd0_data, width: 64
  wire :l1group10_data_rd1_data, width: 64
  wire :l1group11_data_rd0_data, width: 64
  wire :l1group11_data_rd1_data, width: 64
  wire :l1group12_data_rd0_data, width: 64
  wire :l1group12_data_rd1_data, width: 64
  wire :l1group13_data_rd0_data, width: 64
  wire :l1group13_data_rd1_data, width: 64
  wire :l1group14_data_rd0_data, width: 64
  wire :l1group14_data_rd1_data, width: 64
  wire :l1group15_data_rd0_data, width: 64
  wire :l1group15_data_rd1_data, width: 64
  wire :l1group16_data_rd0_data, width: 64
  wire :l1group16_data_rd1_data, width: 64
  wire :l1group17_data_rd0_data, width: 64
  wire :l1group17_data_rd1_data, width: 64
  wire :l1group18_data_rd0_data, width: 64
  wire :l1group18_data_rd1_data, width: 64
  wire :l1group19_data_rd0_data, width: 64
  wire :l1group19_data_rd1_data, width: 64
  wire :l1group20_data_rd0_data, width: 64
  wire :l1group20_data_rd1_data, width: 64
  wire :l1group21_data_rd0_data, width: 64
  wire :l1group21_data_rd1_data, width: 64
  wire :l1group22_data_rd0_data, width: 64
  wire :l1group22_data_rd1_data, width: 64
  wire :l1group23_data_rd0_data, width: 64
  wire :l1group23_data_rd1_data, width: 64
  wire :l1group24_data_rd0_data, width: 64
  wire :l1group24_data_rd1_data, width: 64
  wire :l1group25_data_rd0_data, width: 64
  wire :l1group25_data_rd1_data, width: 64
  wire :l1group26_data_rd0_data, width: 64
  wire :l1group26_data_rd1_data, width: 64
  wire :l1group27_data_rd0_data, width: 64
  wire :l1group27_data_rd1_data, width: 64
  wire :l1group28_data_rd0_data, width: 64
  wire :l1group28_data_rd1_data, width: 64
  wire :l1group29_data_rd0_data, width: 64
  wire :l1group29_data_rd1_data, width: 64
  wire :l1group30_data_rd0_data, width: 64
  wire :l1group30_data_rd1_data, width: 64
  wire :l1group31_data_rd0_data, width: 64
  wire :l1group31_data_rd1_data, width: 64
  wire :l2group0_data_rd0_data_w, width: 64
  wire :l2group0_data_rd1_data_w, width: 64
  wire :l2group0_data_rd0_data, width: 64
  wire :l2group0_data_rd1_data, width: 64
  wire :l2group1_data_rd0_data_w, width: 64
  wire :l2group1_data_rd1_data_w, width: 64
  wire :l2group1_data_rd0_data, width: 64
  wire :l2group1_data_rd1_data, width: 64
  wire :l2group2_data_rd0_data_w, width: 64
  wire :l2group2_data_rd1_data_w, width: 64
  wire :l2group2_data_rd0_data, width: 64
  wire :l2group2_data_rd1_data, width: 64
  wire :l2group3_data_rd0_data_w, width: 64
  wire :l2group3_data_rd1_data_w, width: 64
  wire :l2group3_data_rd0_data, width: 64
  wire :l2group3_data_rd1_data, width: 64
  wire :l2group4_data_rd0_data_w, width: 64
  wire :l2group4_data_rd1_data_w, width: 64
  wire :l2group4_data_rd0_data, width: 64
  wire :l2group4_data_rd1_data, width: 64
  wire :l2group5_data_rd0_data_w, width: 64
  wire :l2group5_data_rd1_data_w, width: 64
  wire :l2group5_data_rd0_data, width: 64
  wire :l2group5_data_rd1_data, width: 64
  wire :l2group6_data_rd0_data_w, width: 64
  wire :l2group6_data_rd1_data_w, width: 64
  wire :l2group6_data_rd0_data, width: 64
  wire :l2group6_data_rd1_data, width: 64
  wire :l2group7_data_rd0_data_w, width: 64
  wire :l2group7_data_rd1_data_w, width: 64
  wire :l2group7_data_rd0_data, width: 64
  wire :l2group7_data_rd1_data, width: 64
  wire :l3group0_data_rd0_data_w, width: 64
  wire :l3group0_data_rd1_data_w, width: 64
  wire :l3group0_data_rd0_data, width: 64
  wire :l3group0_data_rd1_data, width: 64
  wire :l3group1_data_rd0_data_w, width: 64
  wire :l3group1_data_rd1_data_w, width: 64
  wire :l3group1_data_rd0_data, width: 64
  wire :l3group1_data_rd1_data, width: 64
  wire :l4group_data_rd0_data, width: 64
  wire :l4group_data_rd1_data, width: 64
  wire :l4group_data_rd_data_w, width: 128
  wire :l4group_data_rd_data, width: 64
  wire :bank0_ram0_wt_rd_en
  wire :bank0_ram1_wt_rd_en
  wire :bank1_ram0_wt_rd_en
  wire :bank1_ram1_wt_rd_en
  wire :bank2_ram0_wt_rd_en
  wire :bank2_ram1_wt_rd_en
  wire :bank3_ram0_wt_rd_en
  wire :bank3_ram1_wt_rd_en
  wire :bank4_ram0_wt_rd_en
  wire :bank4_ram1_wt_rd_en
  wire :bank5_ram0_wt_rd_en
  wire :bank5_ram1_wt_rd_en
  wire :bank6_ram0_wt_rd_en
  wire :bank6_ram1_wt_rd_en
  wire :bank7_ram0_wt_rd_en
  wire :bank7_ram1_wt_rd_en
  wire :bank8_ram0_wt_rd_en
  wire :bank8_ram1_wt_rd_en
  wire :bank9_ram0_wt_rd_en
  wire :bank9_ram1_wt_rd_en
  wire :bank10_ram0_wt_rd_en
  wire :bank10_ram1_wt_rd_en
  wire :bank11_ram0_wt_rd_en
  wire :bank11_ram1_wt_rd_en
  wire :bank12_ram0_wt_rd_en
  wire :bank12_ram1_wt_rd_en
  wire :bank13_ram0_wt_rd_en
  wire :bank13_ram1_wt_rd_en
  wire :bank14_ram0_wt_rd_en
  wire :bank14_ram1_wt_rd_en
  wire :bank15_ram0_wt_rd_en
  wire :bank15_ram1_wt_rd_en
  wire :bank16_ram0_wt_rd_en
  wire :bank16_ram1_wt_rd_en
  wire :bank17_ram0_wt_rd_en
  wire :bank17_ram1_wt_rd_en
  wire :bank18_ram0_wt_rd_en
  wire :bank18_ram1_wt_rd_en
  wire :bank19_ram0_wt_rd_en
  wire :bank19_ram1_wt_rd_en
  wire :bank20_ram0_wt_rd_en
  wire :bank20_ram1_wt_rd_en
  wire :bank21_ram0_wt_rd_en
  wire :bank21_ram1_wt_rd_en
  wire :bank22_ram0_wt_rd_en
  wire :bank22_ram1_wt_rd_en
  wire :bank23_ram0_wt_rd_en
  wire :bank23_ram1_wt_rd_en
  wire :bank24_ram0_wt_rd_en
  wire :bank24_ram1_wt_rd_en
  wire :bank25_ram0_wt_rd_en
  wire :bank25_ram1_wt_rd_en
  wire :bank26_ram0_wt_rd_en
  wire :bank26_ram1_wt_rd_en
  wire :bank27_ram0_wt_rd_en
  wire :bank27_ram1_wt_rd_en
  wire :bank28_ram0_wt_rd_en
  wire :bank28_ram1_wt_rd_en
  wire :bank29_ram0_wt_rd_en
  wire :bank29_ram1_wt_rd_en
  wire :bank30_ram0_wt_rd_en
  wire :bank30_ram1_wt_rd_en
  wire :bank31_ram0_wt_rd_en
  wire :bank31_ram1_wt_rd_en
  wire :bank0_ram0_wt_rd_addr, width: 8
  wire :bank0_ram1_wt_rd_addr, width: 8
  wire :bank1_ram0_wt_rd_addr, width: 8
  wire :bank1_ram1_wt_rd_addr, width: 8
  wire :bank2_ram0_wt_rd_addr, width: 8
  wire :bank2_ram1_wt_rd_addr, width: 8
  wire :bank3_ram0_wt_rd_addr, width: 8
  wire :bank3_ram1_wt_rd_addr, width: 8
  wire :bank4_ram0_wt_rd_addr, width: 8
  wire :bank4_ram1_wt_rd_addr, width: 8
  wire :bank5_ram0_wt_rd_addr, width: 8
  wire :bank5_ram1_wt_rd_addr, width: 8
  wire :bank6_ram0_wt_rd_addr, width: 8
  wire :bank6_ram1_wt_rd_addr, width: 8
  wire :bank7_ram0_wt_rd_addr, width: 8
  wire :bank7_ram1_wt_rd_addr, width: 8
  wire :bank8_ram0_wt_rd_addr, width: 8
  wire :bank8_ram1_wt_rd_addr, width: 8
  wire :bank9_ram0_wt_rd_addr, width: 8
  wire :bank9_ram1_wt_rd_addr, width: 8
  wire :bank10_ram0_wt_rd_addr, width: 8
  wire :bank10_ram1_wt_rd_addr, width: 8
  wire :bank11_ram0_wt_rd_addr, width: 8
  wire :bank11_ram1_wt_rd_addr, width: 8
  wire :bank12_ram0_wt_rd_addr, width: 8
  wire :bank12_ram1_wt_rd_addr, width: 8
  wire :bank13_ram0_wt_rd_addr, width: 8
  wire :bank13_ram1_wt_rd_addr, width: 8
  wire :bank14_ram0_wt_rd_addr, width: 8
  wire :bank14_ram1_wt_rd_addr, width: 8
  wire :bank15_ram0_wt_rd_addr, width: 8
  wire :bank15_ram1_wt_rd_addr, width: 8
  wire :bank16_ram0_wt_rd_addr, width: 8
  wire :bank16_ram1_wt_rd_addr, width: 8
  wire :bank17_ram0_wt_rd_addr, width: 8
  wire :bank17_ram1_wt_rd_addr, width: 8
  wire :bank18_ram0_wt_rd_addr, width: 8
  wire :bank18_ram1_wt_rd_addr, width: 8
  wire :bank19_ram0_wt_rd_addr, width: 8
  wire :bank19_ram1_wt_rd_addr, width: 8
  wire :bank20_ram0_wt_rd_addr, width: 8
  wire :bank20_ram1_wt_rd_addr, width: 8
  wire :bank21_ram0_wt_rd_addr, width: 8
  wire :bank21_ram1_wt_rd_addr, width: 8
  wire :bank22_ram0_wt_rd_addr, width: 8
  wire :bank22_ram1_wt_rd_addr, width: 8
  wire :bank23_ram0_wt_rd_addr, width: 8
  wire :bank23_ram1_wt_rd_addr, width: 8
  wire :bank24_ram0_wt_rd_addr, width: 8
  wire :bank24_ram1_wt_rd_addr, width: 8
  wire :bank25_ram0_wt_rd_addr, width: 8
  wire :bank25_ram1_wt_rd_addr, width: 8
  wire :bank26_ram0_wt_rd_addr, width: 8
  wire :bank26_ram1_wt_rd_addr, width: 8
  wire :bank27_ram0_wt_rd_addr, width: 8
  wire :bank27_ram1_wt_rd_addr, width: 8
  wire :bank28_ram0_wt_rd_addr, width: 8
  wire :bank28_ram1_wt_rd_addr, width: 8
  wire :bank29_ram0_wt_rd_addr, width: 8
  wire :bank29_ram1_wt_rd_addr, width: 8
  wire :bank30_ram0_wt_rd_addr, width: 8
  wire :bank30_ram1_wt_rd_addr, width: 8
  wire :bank31_ram0_wt_rd_addr, width: 8
  wire :bank31_ram1_wt_rd_addr, width: 8
  wire :bank0_ram0_wt_rd_en_d1
  wire :bank0_ram0_wt_rd_en_d2
  wire :bank0_ram1_wt_rd_en_d1
  wire :bank0_ram1_wt_rd_en_d2
  wire :bank1_ram0_wt_rd_en_d1
  wire :bank1_ram0_wt_rd_en_d2
  wire :bank1_ram1_wt_rd_en_d1
  wire :bank1_ram1_wt_rd_en_d2
  wire :bank2_ram0_wt_rd_en_d1
  wire :bank2_ram0_wt_rd_en_d2
  wire :bank2_ram1_wt_rd_en_d1
  wire :bank2_ram1_wt_rd_en_d2
  wire :bank3_ram0_wt_rd_en_d1
  wire :bank3_ram0_wt_rd_en_d2
  wire :bank3_ram1_wt_rd_en_d1
  wire :bank3_ram1_wt_rd_en_d2
  wire :bank4_ram0_wt_rd_en_d1
  wire :bank4_ram0_wt_rd_en_d2
  wire :bank4_ram1_wt_rd_en_d1
  wire :bank4_ram1_wt_rd_en_d2
  wire :bank5_ram0_wt_rd_en_d1
  wire :bank5_ram0_wt_rd_en_d2
  wire :bank5_ram1_wt_rd_en_d1
  wire :bank5_ram1_wt_rd_en_d2
  wire :bank6_ram0_wt_rd_en_d1
  wire :bank6_ram0_wt_rd_en_d2
  wire :bank6_ram1_wt_rd_en_d1
  wire :bank6_ram1_wt_rd_en_d2
  wire :bank7_ram0_wt_rd_en_d1
  wire :bank7_ram0_wt_rd_en_d2
  wire :bank7_ram1_wt_rd_en_d1
  wire :bank7_ram1_wt_rd_en_d2
  wire :bank8_ram0_wt_rd_en_d1
  wire :bank8_ram0_wt_rd_en_d2
  wire :bank8_ram1_wt_rd_en_d1
  wire :bank8_ram1_wt_rd_en_d2
  wire :bank9_ram0_wt_rd_en_d1
  wire :bank9_ram0_wt_rd_en_d2
  wire :bank9_ram1_wt_rd_en_d1
  wire :bank9_ram1_wt_rd_en_d2
  wire :bank10_ram0_wt_rd_en_d1
  wire :bank10_ram0_wt_rd_en_d2
  wire :bank10_ram1_wt_rd_en_d1
  wire :bank10_ram1_wt_rd_en_d2
  wire :bank11_ram0_wt_rd_en_d1
  wire :bank11_ram0_wt_rd_en_d2
  wire :bank11_ram1_wt_rd_en_d1
  wire :bank11_ram1_wt_rd_en_d2
  wire :bank12_ram0_wt_rd_en_d1
  wire :bank12_ram0_wt_rd_en_d2
  wire :bank12_ram1_wt_rd_en_d1
  wire :bank12_ram1_wt_rd_en_d2
  wire :bank13_ram0_wt_rd_en_d1
  wire :bank13_ram0_wt_rd_en_d2
  wire :bank13_ram1_wt_rd_en_d1
  wire :bank13_ram1_wt_rd_en_d2
  wire :bank14_ram0_wt_rd_en_d1
  wire :bank14_ram0_wt_rd_en_d2
  wire :bank14_ram1_wt_rd_en_d1
  wire :bank14_ram1_wt_rd_en_d2
  wire :bank15_ram0_wt_rd_en_d1
  wire :bank15_ram0_wt_rd_en_d2
  wire :bank15_ram1_wt_rd_en_d1
  wire :bank15_ram1_wt_rd_en_d2
  wire :bank16_ram0_wt_rd_en_d1
  wire :bank16_ram0_wt_rd_en_d2
  wire :bank16_ram1_wt_rd_en_d1
  wire :bank16_ram1_wt_rd_en_d2
  wire :bank17_ram0_wt_rd_en_d1
  wire :bank17_ram0_wt_rd_en_d2
  wire :bank17_ram1_wt_rd_en_d1
  wire :bank17_ram1_wt_rd_en_d2
  wire :bank18_ram0_wt_rd_en_d1
  wire :bank18_ram0_wt_rd_en_d2
  wire :bank18_ram1_wt_rd_en_d1
  wire :bank18_ram1_wt_rd_en_d2
  wire :bank19_ram0_wt_rd_en_d1
  wire :bank19_ram0_wt_rd_en_d2
  wire :bank19_ram1_wt_rd_en_d1
  wire :bank19_ram1_wt_rd_en_d2
  wire :bank20_ram0_wt_rd_en_d1
  wire :bank20_ram0_wt_rd_en_d2
  wire :bank20_ram1_wt_rd_en_d1
  wire :bank20_ram1_wt_rd_en_d2
  wire :bank21_ram0_wt_rd_en_d1
  wire :bank21_ram0_wt_rd_en_d2
  wire :bank21_ram1_wt_rd_en_d1
  wire :bank21_ram1_wt_rd_en_d2
  wire :bank22_ram0_wt_rd_en_d1
  wire :bank22_ram0_wt_rd_en_d2
  wire :bank22_ram1_wt_rd_en_d1
  wire :bank22_ram1_wt_rd_en_d2
  wire :bank23_ram0_wt_rd_en_d1
  wire :bank23_ram0_wt_rd_en_d2
  wire :bank23_ram1_wt_rd_en_d1
  wire :bank23_ram1_wt_rd_en_d2
  wire :bank24_ram0_wt_rd_en_d1
  wire :bank24_ram0_wt_rd_en_d2
  wire :bank24_ram1_wt_rd_en_d1
  wire :bank24_ram1_wt_rd_en_d2
  wire :bank25_ram0_wt_rd_en_d1
  wire :bank25_ram0_wt_rd_en_d2
  wire :bank25_ram1_wt_rd_en_d1
  wire :bank25_ram1_wt_rd_en_d2
  wire :bank26_ram0_wt_rd_en_d1
  wire :bank26_ram0_wt_rd_en_d2
  wire :bank26_ram1_wt_rd_en_d1
  wire :bank26_ram1_wt_rd_en_d2
  wire :bank27_ram0_wt_rd_en_d1
  wire :bank27_ram0_wt_rd_en_d2
  wire :bank27_ram1_wt_rd_en_d1
  wire :bank27_ram1_wt_rd_en_d2
  wire :bank28_ram0_wt_rd_en_d1
  wire :bank28_ram0_wt_rd_en_d2
  wire :bank28_ram1_wt_rd_en_d1
  wire :bank28_ram1_wt_rd_en_d2
  wire :bank29_ram0_wt_rd_en_d1
  wire :bank29_ram0_wt_rd_en_d2
  wire :bank29_ram1_wt_rd_en_d1
  wire :bank29_ram1_wt_rd_en_d2
  wire :bank30_ram0_wt_rd_en_d1
  wire :bank30_ram0_wt_rd_en_d2
  wire :bank30_ram1_wt_rd_en_d1
  wire :bank30_ram1_wt_rd_en_d2
  wire :bank31_ram0_wt_rd_en_d1
  wire :bank31_ram0_wt_rd_en_d2
  wire :bank31_ram1_wt_rd_en_d1
  wire :bank31_ram1_wt_rd_en_d2
  wire :bank0_ram0_wt_rd_valid
  wire :bank0_ram1_wt_rd_valid
  wire :bank1_ram0_wt_rd_valid
  wire :bank1_ram1_wt_rd_valid
  wire :bank2_ram0_wt_rd_valid
  wire :bank2_ram1_wt_rd_valid
  wire :bank3_ram0_wt_rd_valid
  wire :bank3_ram1_wt_rd_valid
  wire :bank4_ram0_wt_rd_valid
  wire :bank4_ram1_wt_rd_valid
  wire :bank5_ram0_wt_rd_valid
  wire :bank5_ram1_wt_rd_valid
  wire :bank6_ram0_wt_rd_valid
  wire :bank6_ram1_wt_rd_valid
  wire :bank7_ram0_wt_rd_valid
  wire :bank7_ram1_wt_rd_valid
  wire :bank8_ram0_wt_rd_valid
  wire :bank8_ram1_wt_rd_valid
  wire :bank9_ram0_wt_rd_valid
  wire :bank9_ram1_wt_rd_valid
  wire :bank10_ram0_wt_rd_valid
  wire :bank10_ram1_wt_rd_valid
  wire :bank11_ram0_wt_rd_valid
  wire :bank11_ram1_wt_rd_valid
  wire :bank12_ram0_wt_rd_valid
  wire :bank12_ram1_wt_rd_valid
  wire :bank13_ram0_wt_rd_valid
  wire :bank13_ram1_wt_rd_valid
  wire :bank14_ram0_wt_rd_valid
  wire :bank14_ram1_wt_rd_valid
  wire :bank15_ram0_wt_rd_valid
  wire :bank15_ram1_wt_rd_valid
  wire :bank16_ram0_wt_rd_valid
  wire :bank16_ram1_wt_rd_valid
  wire :bank17_ram0_wt_rd_valid
  wire :bank17_ram1_wt_rd_valid
  wire :bank18_ram0_wt_rd_valid
  wire :bank18_ram1_wt_rd_valid
  wire :bank19_ram0_wt_rd_valid
  wire :bank19_ram1_wt_rd_valid
  wire :bank20_ram0_wt_rd_valid
  wire :bank20_ram1_wt_rd_valid
  wire :bank21_ram0_wt_rd_valid
  wire :bank21_ram1_wt_rd_valid
  wire :bank22_ram0_wt_rd_valid
  wire :bank22_ram1_wt_rd_valid
  wire :bank23_ram0_wt_rd_valid
  wire :bank23_ram1_wt_rd_valid
  wire :bank24_ram0_wt_rd_valid
  wire :bank24_ram1_wt_rd_valid
  wire :bank25_ram0_wt_rd_valid
  wire :bank25_ram1_wt_rd_valid
  wire :bank26_ram0_wt_rd_valid
  wire :bank26_ram1_wt_rd_valid
  wire :bank27_ram0_wt_rd_valid
  wire :bank27_ram1_wt_rd_valid
  wire :bank28_ram0_wt_rd_valid
  wire :bank28_ram1_wt_rd_valid
  wire :bank29_ram0_wt_rd_valid
  wire :bank29_ram1_wt_rd_valid
  wire :bank30_ram0_wt_rd_valid
  wire :bank30_ram1_wt_rd_valid
  wire :bank31_ram0_wt_rd_valid
  wire :bank31_ram1_wt_rd_valid
  wire :sc2buf_wt_rd_valid_w
  wire :sc2buf_wt_rd_valid_w_d1
  wire :sc2buf_wt_rd_valid_w_d2
  wire :sc2buf_wt_rd_valid_w_d3
  wire :sc2buf_wt_rd_valid_w_d4
  wire :bank0_wt_rd_data, width: 64
  wire :bank1_wt_rd_data, width: 64
  wire :bank2_wt_rd_data, width: 64
  wire :bank3_wt_rd_data, width: 64
  wire :bank4_wt_rd_data, width: 64
  wire :bank5_wt_rd_data, width: 64
  wire :bank6_wt_rd_data, width: 64
  wire :bank7_wt_rd_data, width: 64
  wire :bank8_wt_rd_data, width: 64
  wire :bank9_wt_rd_data, width: 64
  wire :bank10_wt_rd_data, width: 64
  wire :bank11_wt_rd_data, width: 64
  wire :bank12_wt_rd_data, width: 64
  wire :bank13_wt_rd_data, width: 64
  wire :bank14_wt_rd_data, width: 64
  wire :bank15_wt_rd_data, width: 64
  wire :bank16_wt_rd_data, width: 64
  wire :bank17_wt_rd_data, width: 64
  wire :bank18_wt_rd_data, width: 64
  wire :bank19_wt_rd_data, width: 64
  wire :bank20_wt_rd_data, width: 64
  wire :bank21_wt_rd_data, width: 64
  wire :bank22_wt_rd_data, width: 64
  wire :bank23_wt_rd_data, width: 64
  wire :bank24_wt_rd_data, width: 64
  wire :bank25_wt_rd_data, width: 64
  wire :bank26_wt_rd_data, width: 64
  wire :bank27_wt_rd_data, width: 64
  wire :bank28_wt_rd_data, width: 64
  wire :bank29_wt_rd_data, width: 64
  wire :bank30_wt_rd_data, width: 64
  wire :bank31_wt_rd_data, width: 64
  wire :l1group0_wt_rd_data, width: 64
  wire :l1group1_wt_rd_data, width: 64
  wire :l1group2_wt_rd_data, width: 64
  wire :l1group3_wt_rd_data, width: 64
  wire :l1group4_wt_rd_data, width: 64
  wire :l1group5_wt_rd_data, width: 64
  wire :l1group6_wt_rd_data, width: 64
  wire :l1group7_wt_rd_data, width: 64
  wire :l1group8_wt_rd_data, width: 64
  wire :l1group9_wt_rd_data, width: 64
  wire :l1group10_wt_rd_data, width: 64
  wire :l1group11_wt_rd_data, width: 64
  wire :l1group12_wt_rd_data, width: 64
  wire :l1group13_wt_rd_data, width: 64
  wire :l1group14_wt_rd_data, width: 64
  wire :l1group15_wt_rd_data, width: 64
  wire :l1group16_wt_rd_data, width: 64
  wire :l1group17_wt_rd_data, width: 64
  wire :l1group18_wt_rd_data, width: 64
  wire :l1group19_wt_rd_data, width: 64
  wire :l1group20_wt_rd_data, width: 64
  wire :l1group21_wt_rd_data, width: 64
  wire :l1group22_wt_rd_data, width: 64
  wire :l1group23_wt_rd_data, width: 64
  wire :l1group24_wt_rd_data, width: 64
  wire :l1group25_wt_rd_data, width: 64
  wire :l1group26_wt_rd_data, width: 64
  wire :l1group27_wt_rd_data, width: 64
  wire :l1group28_wt_rd_data, width: 64
  wire :l1group29_wt_rd_data, width: 64
  wire :l1group30_wt_rd_data, width: 64
  wire :l1group31_wt_rd_data, width: 64
  wire :l2group0_wt_rd_data_w, width: 64
  wire :l2group0_wt_rd_data, width: 64
  wire :l2group1_wt_rd_data_w, width: 64
  wire :l2group1_wt_rd_data, width: 64
  wire :l2group2_wt_rd_data_w, width: 64
  wire :l2group2_wt_rd_data, width: 64
  wire :l2group3_wt_rd_data_w, width: 64
  wire :l2group3_wt_rd_data, width: 64
  wire :l2group4_wt_rd_data_w, width: 64
  wire :l2group4_wt_rd_data, width: 64
  wire :l2group5_wt_rd_data_w, width: 64
  wire :l2group5_wt_rd_data, width: 64
  wire :l2group6_wt_rd_data_w, width: 64
  wire :l2group6_wt_rd_data, width: 64
  wire :l2group7_wt_rd_data_w, width: 64
  wire :l2group7_wt_rd_data, width: 64
  wire :l3group0_wt_rd_data_w, width: 64
  wire :l3group0_wt_rd_data, width: 64
  wire :l3group1_wt_rd_data_w, width: 64
  wire :l3group1_wt_rd_data, width: 64
  wire :l4group_wt_rd_data_w, width: 64
  wire :l4group_wt_rd_data, width: 64
  wire :bank0_ram0_rd_en
  wire :bank0_ram1_rd_en
  wire :bank1_ram0_rd_en
  wire :bank1_ram1_rd_en
  wire :bank2_ram0_rd_en
  wire :bank2_ram1_rd_en
  wire :bank3_ram0_rd_en
  wire :bank3_ram1_rd_en
  wire :bank4_ram0_rd_en
  wire :bank4_ram1_rd_en
  wire :bank5_ram0_rd_en
  wire :bank5_ram1_rd_en
  wire :bank6_ram0_rd_en
  wire :bank6_ram1_rd_en
  wire :bank7_ram0_rd_en
  wire :bank7_ram1_rd_en
  wire :bank8_ram0_rd_en
  wire :bank8_ram1_rd_en
  wire :bank9_ram0_rd_en
  wire :bank9_ram1_rd_en
  wire :bank10_ram0_rd_en
  wire :bank10_ram1_rd_en
  wire :bank11_ram0_rd_en
  wire :bank11_ram1_rd_en
  wire :bank12_ram0_rd_en
  wire :bank12_ram1_rd_en
  wire :bank13_ram0_rd_en
  wire :bank13_ram1_rd_en
  wire :bank14_ram0_rd_en
  wire :bank14_ram1_rd_en
  wire :bank15_ram0_rd_en
  wire :bank15_ram1_rd_en
  wire :bank16_ram0_rd_en
  wire :bank16_ram1_rd_en
  wire :bank17_ram0_rd_en
  wire :bank17_ram1_rd_en
  wire :bank18_ram0_rd_en
  wire :bank18_ram1_rd_en
  wire :bank19_ram0_rd_en
  wire :bank19_ram1_rd_en
  wire :bank20_ram0_rd_en
  wire :bank20_ram1_rd_en
  wire :bank21_ram0_rd_en
  wire :bank21_ram1_rd_en
  wire :bank22_ram0_rd_en
  wire :bank22_ram1_rd_en
  wire :bank23_ram0_rd_en
  wire :bank23_ram1_rd_en
  wire :bank24_ram0_rd_en
  wire :bank24_ram1_rd_en
  wire :bank25_ram0_rd_en
  wire :bank25_ram1_rd_en
  wire :bank26_ram0_rd_en
  wire :bank26_ram1_rd_en
  wire :bank27_ram0_rd_en
  wire :bank27_ram1_rd_en
  wire :bank28_ram0_rd_en
  wire :bank28_ram1_rd_en
  wire :bank29_ram0_rd_en
  wire :bank29_ram1_rd_en
  wire :bank30_ram0_rd_en
  wire :bank30_ram1_rd_en
  wire :bank31_ram0_rd_en
  wire :bank31_ram1_rd_en
  wire :bank0_ram0_rd_addr, width: 8
  wire :bank0_ram1_rd_addr, width: 8
  wire :bank1_ram0_rd_addr, width: 8
  wire :bank1_ram1_rd_addr, width: 8
  wire :bank2_ram0_rd_addr, width: 8
  wire :bank2_ram1_rd_addr, width: 8
  wire :bank3_ram0_rd_addr, width: 8
  wire :bank3_ram1_rd_addr, width: 8
  wire :bank4_ram0_rd_addr, width: 8
  wire :bank4_ram1_rd_addr, width: 8
  wire :bank5_ram0_rd_addr, width: 8
  wire :bank5_ram1_rd_addr, width: 8
  wire :bank6_ram0_rd_addr, width: 8
  wire :bank6_ram1_rd_addr, width: 8
  wire :bank7_ram0_rd_addr, width: 8
  wire :bank7_ram1_rd_addr, width: 8
  wire :bank8_ram0_rd_addr, width: 8
  wire :bank8_ram1_rd_addr, width: 8
  wire :bank9_ram0_rd_addr, width: 8
  wire :bank9_ram1_rd_addr, width: 8
  wire :bank10_ram0_rd_addr, width: 8
  wire :bank10_ram1_rd_addr, width: 8
  wire :bank11_ram0_rd_addr, width: 8
  wire :bank11_ram1_rd_addr, width: 8
  wire :bank12_ram0_rd_addr, width: 8
  wire :bank12_ram1_rd_addr, width: 8
  wire :bank13_ram0_rd_addr, width: 8
  wire :bank13_ram1_rd_addr, width: 8
  wire :bank14_ram0_rd_addr, width: 8
  wire :bank14_ram1_rd_addr, width: 8
  wire :bank15_ram0_rd_addr, width: 8
  wire :bank15_ram1_rd_addr, width: 8
  wire :bank16_ram0_rd_addr, width: 8
  wire :bank16_ram1_rd_addr, width: 8
  wire :bank17_ram0_rd_addr, width: 8
  wire :bank17_ram1_rd_addr, width: 8
  wire :bank18_ram0_rd_addr, width: 8
  wire :bank18_ram1_rd_addr, width: 8
  wire :bank19_ram0_rd_addr, width: 8
  wire :bank19_ram1_rd_addr, width: 8
  wire :bank20_ram0_rd_addr, width: 8
  wire :bank20_ram1_rd_addr, width: 8
  wire :bank21_ram0_rd_addr, width: 8
  wire :bank21_ram1_rd_addr, width: 8
  wire :bank22_ram0_rd_addr, width: 8
  wire :bank22_ram1_rd_addr, width: 8
  wire :bank23_ram0_rd_addr, width: 8
  wire :bank23_ram1_rd_addr, width: 8
  wire :bank24_ram0_rd_addr, width: 8
  wire :bank24_ram1_rd_addr, width: 8
  wire :bank25_ram0_rd_addr, width: 8
  wire :bank25_ram1_rd_addr, width: 8
  wire :bank26_ram0_rd_addr, width: 8
  wire :bank26_ram1_rd_addr, width: 8
  wire :bank27_ram0_rd_addr, width: 8
  wire :bank27_ram1_rd_addr, width: 8
  wire :bank28_ram0_rd_addr, width: 8
  wire :bank28_ram1_rd_addr, width: 8
  wire :bank29_ram0_rd_addr, width: 8
  wire :bank29_ram1_rd_addr, width: 8
  wire :bank30_ram0_rd_addr, width: 8
  wire :bank30_ram1_rd_addr, width: 8
  wire :bank31_ram0_rd_addr, width: 8
  wire :bank31_ram1_rd_addr, width: 8
  wire :bank0_ram0_rd_en_d1
  wire :bank0_ram0_rd_addr_d1, width: 8
  wire :bank0_ram1_rd_en_d1
  wire :bank0_ram1_rd_addr_d1, width: 8
  wire :bank1_ram0_rd_en_d1
  wire :bank1_ram0_rd_addr_d1, width: 8
  wire :bank1_ram1_rd_en_d1
  wire :bank1_ram1_rd_addr_d1, width: 8
  wire :bank2_ram0_rd_en_d1
  wire :bank2_ram0_rd_addr_d1, width: 8
  wire :bank2_ram1_rd_en_d1
  wire :bank2_ram1_rd_addr_d1, width: 8
  wire :bank3_ram0_rd_en_d1
  wire :bank3_ram0_rd_addr_d1, width: 8
  wire :bank3_ram1_rd_en_d1
  wire :bank3_ram1_rd_addr_d1, width: 8
  wire :bank4_ram0_rd_en_d1
  wire :bank4_ram0_rd_addr_d1, width: 8
  wire :bank4_ram1_rd_en_d1
  wire :bank4_ram1_rd_addr_d1, width: 8
  wire :bank5_ram0_rd_en_d1
  wire :bank5_ram0_rd_addr_d1, width: 8
  wire :bank5_ram1_rd_en_d1
  wire :bank5_ram1_rd_addr_d1, width: 8
  wire :bank6_ram0_rd_en_d1
  wire :bank6_ram0_rd_addr_d1, width: 8
  wire :bank6_ram1_rd_en_d1
  wire :bank6_ram1_rd_addr_d1, width: 8
  wire :bank7_ram0_rd_en_d1
  wire :bank7_ram0_rd_addr_d1, width: 8
  wire :bank7_ram1_rd_en_d1
  wire :bank7_ram1_rd_addr_d1, width: 8
  wire :bank8_ram0_rd_en_d1
  wire :bank8_ram0_rd_addr_d1, width: 8
  wire :bank8_ram1_rd_en_d1
  wire :bank8_ram1_rd_addr_d1, width: 8
  wire :bank9_ram0_rd_en_d1
  wire :bank9_ram0_rd_addr_d1, width: 8
  wire :bank9_ram1_rd_en_d1
  wire :bank9_ram1_rd_addr_d1, width: 8
  wire :bank10_ram0_rd_en_d1
  wire :bank10_ram0_rd_addr_d1, width: 8
  wire :bank10_ram1_rd_en_d1
  wire :bank10_ram1_rd_addr_d1, width: 8
  wire :bank11_ram0_rd_en_d1
  wire :bank11_ram0_rd_addr_d1, width: 8
  wire :bank11_ram1_rd_en_d1
  wire :bank11_ram1_rd_addr_d1, width: 8
  wire :bank12_ram0_rd_en_d1
  wire :bank12_ram0_rd_addr_d1, width: 8
  wire :bank12_ram1_rd_en_d1
  wire :bank12_ram1_rd_addr_d1, width: 8
  wire :bank13_ram0_rd_en_d1
  wire :bank13_ram0_rd_addr_d1, width: 8
  wire :bank13_ram1_rd_en_d1
  wire :bank13_ram1_rd_addr_d1, width: 8
  wire :bank14_ram0_rd_en_d1
  wire :bank14_ram0_rd_addr_d1, width: 8
  wire :bank14_ram1_rd_en_d1
  wire :bank14_ram1_rd_addr_d1, width: 8
  wire :bank15_ram0_rd_en_d1
  wire :bank15_ram0_rd_addr_d1, width: 8
  wire :bank15_ram1_rd_en_d1
  wire :bank15_ram1_rd_addr_d1, width: 8
  wire :bank16_ram0_rd_en_d1
  wire :bank16_ram0_rd_addr_d1, width: 8
  wire :bank16_ram1_rd_en_d1
  wire :bank16_ram1_rd_addr_d1, width: 8
  wire :bank17_ram0_rd_en_d1
  wire :bank17_ram0_rd_addr_d1, width: 8
  wire :bank17_ram1_rd_en_d1
  wire :bank17_ram1_rd_addr_d1, width: 8
  wire :bank18_ram0_rd_en_d1
  wire :bank18_ram0_rd_addr_d1, width: 8
  wire :bank18_ram1_rd_en_d1
  wire :bank18_ram1_rd_addr_d1, width: 8
  wire :bank19_ram0_rd_en_d1
  wire :bank19_ram0_rd_addr_d1, width: 8
  wire :bank19_ram1_rd_en_d1
  wire :bank19_ram1_rd_addr_d1, width: 8
  wire :bank20_ram0_rd_en_d1
  wire :bank20_ram0_rd_addr_d1, width: 8
  wire :bank20_ram1_rd_en_d1
  wire :bank20_ram1_rd_addr_d1, width: 8
  wire :bank21_ram0_rd_en_d1
  wire :bank21_ram0_rd_addr_d1, width: 8
  wire :bank21_ram1_rd_en_d1
  wire :bank21_ram1_rd_addr_d1, width: 8
  wire :bank22_ram0_rd_en_d1
  wire :bank22_ram0_rd_addr_d1, width: 8
  wire :bank22_ram1_rd_en_d1
  wire :bank22_ram1_rd_addr_d1, width: 8
  wire :bank23_ram0_rd_en_d1
  wire :bank23_ram0_rd_addr_d1, width: 8
  wire :bank23_ram1_rd_en_d1
  wire :bank23_ram1_rd_addr_d1, width: 8
  wire :bank24_ram0_rd_en_d1
  wire :bank24_ram0_rd_addr_d1, width: 8
  wire :bank24_ram1_rd_en_d1
  wire :bank24_ram1_rd_addr_d1, width: 8
  wire :bank25_ram0_rd_en_d1
  wire :bank25_ram0_rd_addr_d1, width: 8
  wire :bank25_ram1_rd_en_d1
  wire :bank25_ram1_rd_addr_d1, width: 8
  wire :bank26_ram0_rd_en_d1
  wire :bank26_ram0_rd_addr_d1, width: 8
  wire :bank26_ram1_rd_en_d1
  wire :bank26_ram1_rd_addr_d1, width: 8
  wire :bank27_ram0_rd_en_d1
  wire :bank27_ram0_rd_addr_d1, width: 8
  wire :bank27_ram1_rd_en_d1
  wire :bank27_ram1_rd_addr_d1, width: 8
  wire :bank28_ram0_rd_en_d1
  wire :bank28_ram0_rd_addr_d1, width: 8
  wire :bank28_ram1_rd_en_d1
  wire :bank28_ram1_rd_addr_d1, width: 8
  wire :bank29_ram0_rd_en_d1
  wire :bank29_ram0_rd_addr_d1, width: 8
  wire :bank29_ram1_rd_en_d1
  wire :bank29_ram1_rd_addr_d1, width: 8
  wire :bank30_ram0_rd_en_d1
  wire :bank30_ram0_rd_addr_d1, width: 8
  wire :bank30_ram1_rd_en_d1
  wire :bank30_ram1_rd_addr_d1, width: 8
  wire :bank31_ram0_rd_en_d1
  wire :bank31_ram0_rd_addr_d1, width: 8
  wire :bank31_ram1_rd_en_d1
  wire :bank31_ram1_rd_addr_d1, width: 8

  instance :u_cbuf_ram_bank0_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank0_ram0, :clk]
  port :bank0_ram0_rd_addr_d1 => [:u_cbuf_ram_bank0_ram0, :ra]
  port :bank0_ram0_rd_en_d1 => [:u_cbuf_ram_bank0_ram0, :re]
  port [:u_cbuf_ram_bank0_ram0, :dout] => :bank0_ram0_rd_data
  port :bank0_ram0_wr_addr_d2 => [:u_cbuf_ram_bank0_ram0, :wa]
  port :bank0_ram0_wr_en_d2 => [:u_cbuf_ram_bank0_ram0, :we]
  port :bank0_ram0_wr_data_d2 => [:u_cbuf_ram_bank0_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank0_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank0_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank0_ram1, :clk]
  port :bank0_ram1_rd_addr_d1 => [:u_cbuf_ram_bank0_ram1, :ra]
  port :bank0_ram1_rd_en_d1 => [:u_cbuf_ram_bank0_ram1, :re]
  port [:u_cbuf_ram_bank0_ram1, :dout] => :bank0_ram1_rd_data
  port :bank0_ram1_wr_addr_d2 => [:u_cbuf_ram_bank0_ram1, :wa]
  port :bank0_ram1_wr_en_d2 => [:u_cbuf_ram_bank0_ram1, :we]
  port :bank0_ram1_wr_data_d2 => [:u_cbuf_ram_bank0_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank0_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank1_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank1_ram0, :clk]
  port :bank1_ram0_rd_addr_d1 => [:u_cbuf_ram_bank1_ram0, :ra]
  port :bank1_ram0_rd_en_d1 => [:u_cbuf_ram_bank1_ram0, :re]
  port [:u_cbuf_ram_bank1_ram0, :dout] => :bank1_ram0_rd_data
  port :bank1_ram0_wr_addr_d2 => [:u_cbuf_ram_bank1_ram0, :wa]
  port :bank1_ram0_wr_en_d2 => [:u_cbuf_ram_bank1_ram0, :we]
  port :bank1_ram0_wr_data_d2 => [:u_cbuf_ram_bank1_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank1_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank1_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank1_ram1, :clk]
  port :bank1_ram1_rd_addr_d1 => [:u_cbuf_ram_bank1_ram1, :ra]
  port :bank1_ram1_rd_en_d1 => [:u_cbuf_ram_bank1_ram1, :re]
  port [:u_cbuf_ram_bank1_ram1, :dout] => :bank1_ram1_rd_data
  port :bank1_ram1_wr_addr_d2 => [:u_cbuf_ram_bank1_ram1, :wa]
  port :bank1_ram1_wr_en_d2 => [:u_cbuf_ram_bank1_ram1, :we]
  port :bank1_ram1_wr_data_d2 => [:u_cbuf_ram_bank1_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank1_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank2_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank2_ram0, :clk]
  port :bank2_ram0_rd_addr_d1 => [:u_cbuf_ram_bank2_ram0, :ra]
  port :bank2_ram0_rd_en_d1 => [:u_cbuf_ram_bank2_ram0, :re]
  port [:u_cbuf_ram_bank2_ram0, :dout] => :bank2_ram0_rd_data
  port :bank2_ram0_wr_addr_d2 => [:u_cbuf_ram_bank2_ram0, :wa]
  port :bank2_ram0_wr_en_d2 => [:u_cbuf_ram_bank2_ram0, :we]
  port :bank2_ram0_wr_data_d2 => [:u_cbuf_ram_bank2_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank2_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank2_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank2_ram1, :clk]
  port :bank2_ram1_rd_addr_d1 => [:u_cbuf_ram_bank2_ram1, :ra]
  port :bank2_ram1_rd_en_d1 => [:u_cbuf_ram_bank2_ram1, :re]
  port [:u_cbuf_ram_bank2_ram1, :dout] => :bank2_ram1_rd_data
  port :bank2_ram1_wr_addr_d2 => [:u_cbuf_ram_bank2_ram1, :wa]
  port :bank2_ram1_wr_en_d2 => [:u_cbuf_ram_bank2_ram1, :we]
  port :bank2_ram1_wr_data_d2 => [:u_cbuf_ram_bank2_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank2_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank3_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank3_ram0, :clk]
  port :bank3_ram0_rd_addr_d1 => [:u_cbuf_ram_bank3_ram0, :ra]
  port :bank3_ram0_rd_en_d1 => [:u_cbuf_ram_bank3_ram0, :re]
  port [:u_cbuf_ram_bank3_ram0, :dout] => :bank3_ram0_rd_data
  port :bank3_ram0_wr_addr_d2 => [:u_cbuf_ram_bank3_ram0, :wa]
  port :bank3_ram0_wr_en_d2 => [:u_cbuf_ram_bank3_ram0, :we]
  port :bank3_ram0_wr_data_d2 => [:u_cbuf_ram_bank3_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank3_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank3_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank3_ram1, :clk]
  port :bank3_ram1_rd_addr_d1 => [:u_cbuf_ram_bank3_ram1, :ra]
  port :bank3_ram1_rd_en_d1 => [:u_cbuf_ram_bank3_ram1, :re]
  port [:u_cbuf_ram_bank3_ram1, :dout] => :bank3_ram1_rd_data
  port :bank3_ram1_wr_addr_d2 => [:u_cbuf_ram_bank3_ram1, :wa]
  port :bank3_ram1_wr_en_d2 => [:u_cbuf_ram_bank3_ram1, :we]
  port :bank3_ram1_wr_data_d2 => [:u_cbuf_ram_bank3_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank3_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank4_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank4_ram0, :clk]
  port :bank4_ram0_rd_addr_d1 => [:u_cbuf_ram_bank4_ram0, :ra]
  port :bank4_ram0_rd_en_d1 => [:u_cbuf_ram_bank4_ram0, :re]
  port [:u_cbuf_ram_bank4_ram0, :dout] => :bank4_ram0_rd_data
  port :bank4_ram0_wr_addr_d2 => [:u_cbuf_ram_bank4_ram0, :wa]
  port :bank4_ram0_wr_en_d2 => [:u_cbuf_ram_bank4_ram0, :we]
  port :bank4_ram0_wr_data_d2 => [:u_cbuf_ram_bank4_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank4_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank4_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank4_ram1, :clk]
  port :bank4_ram1_rd_addr_d1 => [:u_cbuf_ram_bank4_ram1, :ra]
  port :bank4_ram1_rd_en_d1 => [:u_cbuf_ram_bank4_ram1, :re]
  port [:u_cbuf_ram_bank4_ram1, :dout] => :bank4_ram1_rd_data
  port :bank4_ram1_wr_addr_d2 => [:u_cbuf_ram_bank4_ram1, :wa]
  port :bank4_ram1_wr_en_d2 => [:u_cbuf_ram_bank4_ram1, :we]
  port :bank4_ram1_wr_data_d2 => [:u_cbuf_ram_bank4_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank4_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank5_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank5_ram0, :clk]
  port :bank5_ram0_rd_addr_d1 => [:u_cbuf_ram_bank5_ram0, :ra]
  port :bank5_ram0_rd_en_d1 => [:u_cbuf_ram_bank5_ram0, :re]
  port [:u_cbuf_ram_bank5_ram0, :dout] => :bank5_ram0_rd_data
  port :bank5_ram0_wr_addr_d2 => [:u_cbuf_ram_bank5_ram0, :wa]
  port :bank5_ram0_wr_en_d2 => [:u_cbuf_ram_bank5_ram0, :we]
  port :bank5_ram0_wr_data_d2 => [:u_cbuf_ram_bank5_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank5_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank5_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank5_ram1, :clk]
  port :bank5_ram1_rd_addr_d1 => [:u_cbuf_ram_bank5_ram1, :ra]
  port :bank5_ram1_rd_en_d1 => [:u_cbuf_ram_bank5_ram1, :re]
  port [:u_cbuf_ram_bank5_ram1, :dout] => :bank5_ram1_rd_data
  port :bank5_ram1_wr_addr_d2 => [:u_cbuf_ram_bank5_ram1, :wa]
  port :bank5_ram1_wr_en_d2 => [:u_cbuf_ram_bank5_ram1, :we]
  port :bank5_ram1_wr_data_d2 => [:u_cbuf_ram_bank5_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank5_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank6_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank6_ram0, :clk]
  port :bank6_ram0_rd_addr_d1 => [:u_cbuf_ram_bank6_ram0, :ra]
  port :bank6_ram0_rd_en_d1 => [:u_cbuf_ram_bank6_ram0, :re]
  port [:u_cbuf_ram_bank6_ram0, :dout] => :bank6_ram0_rd_data
  port :bank6_ram0_wr_addr_d2 => [:u_cbuf_ram_bank6_ram0, :wa]
  port :bank6_ram0_wr_en_d2 => [:u_cbuf_ram_bank6_ram0, :we]
  port :bank6_ram0_wr_data_d2 => [:u_cbuf_ram_bank6_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank6_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank6_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank6_ram1, :clk]
  port :bank6_ram1_rd_addr_d1 => [:u_cbuf_ram_bank6_ram1, :ra]
  port :bank6_ram1_rd_en_d1 => [:u_cbuf_ram_bank6_ram1, :re]
  port [:u_cbuf_ram_bank6_ram1, :dout] => :bank6_ram1_rd_data
  port :bank6_ram1_wr_addr_d2 => [:u_cbuf_ram_bank6_ram1, :wa]
  port :bank6_ram1_wr_en_d2 => [:u_cbuf_ram_bank6_ram1, :we]
  port :bank6_ram1_wr_data_d2 => [:u_cbuf_ram_bank6_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank6_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank7_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank7_ram0, :clk]
  port :bank7_ram0_rd_addr_d1 => [:u_cbuf_ram_bank7_ram0, :ra]
  port :bank7_ram0_rd_en_d1 => [:u_cbuf_ram_bank7_ram0, :re]
  port [:u_cbuf_ram_bank7_ram0, :dout] => :bank7_ram0_rd_data
  port :bank7_ram0_wr_addr_d2 => [:u_cbuf_ram_bank7_ram0, :wa]
  port :bank7_ram0_wr_en_d2 => [:u_cbuf_ram_bank7_ram0, :we]
  port :bank7_ram0_wr_data_d2 => [:u_cbuf_ram_bank7_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank7_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank7_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank7_ram1, :clk]
  port :bank7_ram1_rd_addr_d1 => [:u_cbuf_ram_bank7_ram1, :ra]
  port :bank7_ram1_rd_en_d1 => [:u_cbuf_ram_bank7_ram1, :re]
  port [:u_cbuf_ram_bank7_ram1, :dout] => :bank7_ram1_rd_data
  port :bank7_ram1_wr_addr_d2 => [:u_cbuf_ram_bank7_ram1, :wa]
  port :bank7_ram1_wr_en_d2 => [:u_cbuf_ram_bank7_ram1, :we]
  port :bank7_ram1_wr_data_d2 => [:u_cbuf_ram_bank7_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank7_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank8_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank8_ram0, :clk]
  port :bank8_ram0_rd_addr_d1 => [:u_cbuf_ram_bank8_ram0, :ra]
  port :bank8_ram0_rd_en_d1 => [:u_cbuf_ram_bank8_ram0, :re]
  port [:u_cbuf_ram_bank8_ram0, :dout] => :bank8_ram0_rd_data
  port :bank8_ram0_wr_addr_d2 => [:u_cbuf_ram_bank8_ram0, :wa]
  port :bank8_ram0_wr_en_d2 => [:u_cbuf_ram_bank8_ram0, :we]
  port :bank8_ram0_wr_data_d2 => [:u_cbuf_ram_bank8_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank8_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank8_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank8_ram1, :clk]
  port :bank8_ram1_rd_addr_d1 => [:u_cbuf_ram_bank8_ram1, :ra]
  port :bank8_ram1_rd_en_d1 => [:u_cbuf_ram_bank8_ram1, :re]
  port [:u_cbuf_ram_bank8_ram1, :dout] => :bank8_ram1_rd_data
  port :bank8_ram1_wr_addr_d2 => [:u_cbuf_ram_bank8_ram1, :wa]
  port :bank8_ram1_wr_en_d2 => [:u_cbuf_ram_bank8_ram1, :we]
  port :bank8_ram1_wr_data_d2 => [:u_cbuf_ram_bank8_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank8_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank9_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank9_ram0, :clk]
  port :bank9_ram0_rd_addr_d1 => [:u_cbuf_ram_bank9_ram0, :ra]
  port :bank9_ram0_rd_en_d1 => [:u_cbuf_ram_bank9_ram0, :re]
  port [:u_cbuf_ram_bank9_ram0, :dout] => :bank9_ram0_rd_data
  port :bank9_ram0_wr_addr_d2 => [:u_cbuf_ram_bank9_ram0, :wa]
  port :bank9_ram0_wr_en_d2 => [:u_cbuf_ram_bank9_ram0, :we]
  port :bank9_ram0_wr_data_d2 => [:u_cbuf_ram_bank9_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank9_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank9_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank9_ram1, :clk]
  port :bank9_ram1_rd_addr_d1 => [:u_cbuf_ram_bank9_ram1, :ra]
  port :bank9_ram1_rd_en_d1 => [:u_cbuf_ram_bank9_ram1, :re]
  port [:u_cbuf_ram_bank9_ram1, :dout] => :bank9_ram1_rd_data
  port :bank9_ram1_wr_addr_d2 => [:u_cbuf_ram_bank9_ram1, :wa]
  port :bank9_ram1_wr_en_d2 => [:u_cbuf_ram_bank9_ram1, :we]
  port :bank9_ram1_wr_data_d2 => [:u_cbuf_ram_bank9_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank9_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank10_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank10_ram0, :clk]
  port :bank10_ram0_rd_addr_d1 => [:u_cbuf_ram_bank10_ram0, :ra]
  port :bank10_ram0_rd_en_d1 => [:u_cbuf_ram_bank10_ram0, :re]
  port [:u_cbuf_ram_bank10_ram0, :dout] => :bank10_ram0_rd_data
  port :bank10_ram0_wr_addr_d2 => [:u_cbuf_ram_bank10_ram0, :wa]
  port :bank10_ram0_wr_en_d2 => [:u_cbuf_ram_bank10_ram0, :we]
  port :bank10_ram0_wr_data_d2 => [:u_cbuf_ram_bank10_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank10_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank10_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank10_ram1, :clk]
  port :bank10_ram1_rd_addr_d1 => [:u_cbuf_ram_bank10_ram1, :ra]
  port :bank10_ram1_rd_en_d1 => [:u_cbuf_ram_bank10_ram1, :re]
  port [:u_cbuf_ram_bank10_ram1, :dout] => :bank10_ram1_rd_data
  port :bank10_ram1_wr_addr_d2 => [:u_cbuf_ram_bank10_ram1, :wa]
  port :bank10_ram1_wr_en_d2 => [:u_cbuf_ram_bank10_ram1, :we]
  port :bank10_ram1_wr_data_d2 => [:u_cbuf_ram_bank10_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank10_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank11_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank11_ram0, :clk]
  port :bank11_ram0_rd_addr_d1 => [:u_cbuf_ram_bank11_ram0, :ra]
  port :bank11_ram0_rd_en_d1 => [:u_cbuf_ram_bank11_ram0, :re]
  port [:u_cbuf_ram_bank11_ram0, :dout] => :bank11_ram0_rd_data
  port :bank11_ram0_wr_addr_d2 => [:u_cbuf_ram_bank11_ram0, :wa]
  port :bank11_ram0_wr_en_d2 => [:u_cbuf_ram_bank11_ram0, :we]
  port :bank11_ram0_wr_data_d2 => [:u_cbuf_ram_bank11_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank11_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank11_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank11_ram1, :clk]
  port :bank11_ram1_rd_addr_d1 => [:u_cbuf_ram_bank11_ram1, :ra]
  port :bank11_ram1_rd_en_d1 => [:u_cbuf_ram_bank11_ram1, :re]
  port [:u_cbuf_ram_bank11_ram1, :dout] => :bank11_ram1_rd_data
  port :bank11_ram1_wr_addr_d2 => [:u_cbuf_ram_bank11_ram1, :wa]
  port :bank11_ram1_wr_en_d2 => [:u_cbuf_ram_bank11_ram1, :we]
  port :bank11_ram1_wr_data_d2 => [:u_cbuf_ram_bank11_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank11_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank12_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank12_ram0, :clk]
  port :bank12_ram0_rd_addr_d1 => [:u_cbuf_ram_bank12_ram0, :ra]
  port :bank12_ram0_rd_en_d1 => [:u_cbuf_ram_bank12_ram0, :re]
  port [:u_cbuf_ram_bank12_ram0, :dout] => :bank12_ram0_rd_data
  port :bank12_ram0_wr_addr_d2 => [:u_cbuf_ram_bank12_ram0, :wa]
  port :bank12_ram0_wr_en_d2 => [:u_cbuf_ram_bank12_ram0, :we]
  port :bank12_ram0_wr_data_d2 => [:u_cbuf_ram_bank12_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank12_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank12_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank12_ram1, :clk]
  port :bank12_ram1_rd_addr_d1 => [:u_cbuf_ram_bank12_ram1, :ra]
  port :bank12_ram1_rd_en_d1 => [:u_cbuf_ram_bank12_ram1, :re]
  port [:u_cbuf_ram_bank12_ram1, :dout] => :bank12_ram1_rd_data
  port :bank12_ram1_wr_addr_d2 => [:u_cbuf_ram_bank12_ram1, :wa]
  port :bank12_ram1_wr_en_d2 => [:u_cbuf_ram_bank12_ram1, :we]
  port :bank12_ram1_wr_data_d2 => [:u_cbuf_ram_bank12_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank12_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank13_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank13_ram0, :clk]
  port :bank13_ram0_rd_addr_d1 => [:u_cbuf_ram_bank13_ram0, :ra]
  port :bank13_ram0_rd_en_d1 => [:u_cbuf_ram_bank13_ram0, :re]
  port [:u_cbuf_ram_bank13_ram0, :dout] => :bank13_ram0_rd_data
  port :bank13_ram0_wr_addr_d2 => [:u_cbuf_ram_bank13_ram0, :wa]
  port :bank13_ram0_wr_en_d2 => [:u_cbuf_ram_bank13_ram0, :we]
  port :bank13_ram0_wr_data_d2 => [:u_cbuf_ram_bank13_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank13_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank13_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank13_ram1, :clk]
  port :bank13_ram1_rd_addr_d1 => [:u_cbuf_ram_bank13_ram1, :ra]
  port :bank13_ram1_rd_en_d1 => [:u_cbuf_ram_bank13_ram1, :re]
  port [:u_cbuf_ram_bank13_ram1, :dout] => :bank13_ram1_rd_data
  port :bank13_ram1_wr_addr_d2 => [:u_cbuf_ram_bank13_ram1, :wa]
  port :bank13_ram1_wr_en_d2 => [:u_cbuf_ram_bank13_ram1, :we]
  port :bank13_ram1_wr_data_d2 => [:u_cbuf_ram_bank13_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank13_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank14_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank14_ram0, :clk]
  port :bank14_ram0_rd_addr_d1 => [:u_cbuf_ram_bank14_ram0, :ra]
  port :bank14_ram0_rd_en_d1 => [:u_cbuf_ram_bank14_ram0, :re]
  port [:u_cbuf_ram_bank14_ram0, :dout] => :bank14_ram0_rd_data
  port :bank14_ram0_wr_addr_d2 => [:u_cbuf_ram_bank14_ram0, :wa]
  port :bank14_ram0_wr_en_d2 => [:u_cbuf_ram_bank14_ram0, :we]
  port :bank14_ram0_wr_data_d2 => [:u_cbuf_ram_bank14_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank14_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank14_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank14_ram1, :clk]
  port :bank14_ram1_rd_addr_d1 => [:u_cbuf_ram_bank14_ram1, :ra]
  port :bank14_ram1_rd_en_d1 => [:u_cbuf_ram_bank14_ram1, :re]
  port [:u_cbuf_ram_bank14_ram1, :dout] => :bank14_ram1_rd_data
  port :bank14_ram1_wr_addr_d2 => [:u_cbuf_ram_bank14_ram1, :wa]
  port :bank14_ram1_wr_en_d2 => [:u_cbuf_ram_bank14_ram1, :we]
  port :bank14_ram1_wr_data_d2 => [:u_cbuf_ram_bank14_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank14_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank15_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank15_ram0, :clk]
  port :bank15_ram0_rd_addr_d1 => [:u_cbuf_ram_bank15_ram0, :ra]
  port :bank15_ram0_rd_en_d1 => [:u_cbuf_ram_bank15_ram0, :re]
  port [:u_cbuf_ram_bank15_ram0, :dout] => :bank15_ram0_rd_data
  port :bank15_ram0_wr_addr_d2 => [:u_cbuf_ram_bank15_ram0, :wa]
  port :bank15_ram0_wr_en_d2 => [:u_cbuf_ram_bank15_ram0, :we]
  port :bank15_ram0_wr_data_d2 => [:u_cbuf_ram_bank15_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank15_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank15_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank15_ram1, :clk]
  port :bank15_ram1_rd_addr_d1 => [:u_cbuf_ram_bank15_ram1, :ra]
  port :bank15_ram1_rd_en_d1 => [:u_cbuf_ram_bank15_ram1, :re]
  port [:u_cbuf_ram_bank15_ram1, :dout] => :bank15_ram1_rd_data
  port :bank15_ram1_wr_addr_d2 => [:u_cbuf_ram_bank15_ram1, :wa]
  port :bank15_ram1_wr_en_d2 => [:u_cbuf_ram_bank15_ram1, :we]
  port :bank15_ram1_wr_data_d2 => [:u_cbuf_ram_bank15_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank15_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank16_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank16_ram0, :clk]
  port :bank16_ram0_rd_addr_d1 => [:u_cbuf_ram_bank16_ram0, :ra]
  port :bank16_ram0_rd_en_d1 => [:u_cbuf_ram_bank16_ram0, :re]
  port [:u_cbuf_ram_bank16_ram0, :dout] => :bank16_ram0_rd_data
  port :bank16_ram0_wr_addr_d2 => [:u_cbuf_ram_bank16_ram0, :wa]
  port :bank16_ram0_wr_en_d2 => [:u_cbuf_ram_bank16_ram0, :we]
  port :bank16_ram0_wr_data_d2 => [:u_cbuf_ram_bank16_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank16_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank16_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank16_ram1, :clk]
  port :bank16_ram1_rd_addr_d1 => [:u_cbuf_ram_bank16_ram1, :ra]
  port :bank16_ram1_rd_en_d1 => [:u_cbuf_ram_bank16_ram1, :re]
  port [:u_cbuf_ram_bank16_ram1, :dout] => :bank16_ram1_rd_data
  port :bank16_ram1_wr_addr_d2 => [:u_cbuf_ram_bank16_ram1, :wa]
  port :bank16_ram1_wr_en_d2 => [:u_cbuf_ram_bank16_ram1, :we]
  port :bank16_ram1_wr_data_d2 => [:u_cbuf_ram_bank16_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank16_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank17_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank17_ram0, :clk]
  port :bank17_ram0_rd_addr_d1 => [:u_cbuf_ram_bank17_ram0, :ra]
  port :bank17_ram0_rd_en_d1 => [:u_cbuf_ram_bank17_ram0, :re]
  port [:u_cbuf_ram_bank17_ram0, :dout] => :bank17_ram0_rd_data
  port :bank17_ram0_wr_addr_d2 => [:u_cbuf_ram_bank17_ram0, :wa]
  port :bank17_ram0_wr_en_d2 => [:u_cbuf_ram_bank17_ram0, :we]
  port :bank17_ram0_wr_data_d2 => [:u_cbuf_ram_bank17_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank17_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank17_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank17_ram1, :clk]
  port :bank17_ram1_rd_addr_d1 => [:u_cbuf_ram_bank17_ram1, :ra]
  port :bank17_ram1_rd_en_d1 => [:u_cbuf_ram_bank17_ram1, :re]
  port [:u_cbuf_ram_bank17_ram1, :dout] => :bank17_ram1_rd_data
  port :bank17_ram1_wr_addr_d2 => [:u_cbuf_ram_bank17_ram1, :wa]
  port :bank17_ram1_wr_en_d2 => [:u_cbuf_ram_bank17_ram1, :we]
  port :bank17_ram1_wr_data_d2 => [:u_cbuf_ram_bank17_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank17_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank18_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank18_ram0, :clk]
  port :bank18_ram0_rd_addr_d1 => [:u_cbuf_ram_bank18_ram0, :ra]
  port :bank18_ram0_rd_en_d1 => [:u_cbuf_ram_bank18_ram0, :re]
  port [:u_cbuf_ram_bank18_ram0, :dout] => :bank18_ram0_rd_data
  port :bank18_ram0_wr_addr_d2 => [:u_cbuf_ram_bank18_ram0, :wa]
  port :bank18_ram0_wr_en_d2 => [:u_cbuf_ram_bank18_ram0, :we]
  port :bank18_ram0_wr_data_d2 => [:u_cbuf_ram_bank18_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank18_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank18_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank18_ram1, :clk]
  port :bank18_ram1_rd_addr_d1 => [:u_cbuf_ram_bank18_ram1, :ra]
  port :bank18_ram1_rd_en_d1 => [:u_cbuf_ram_bank18_ram1, :re]
  port [:u_cbuf_ram_bank18_ram1, :dout] => :bank18_ram1_rd_data
  port :bank18_ram1_wr_addr_d2 => [:u_cbuf_ram_bank18_ram1, :wa]
  port :bank18_ram1_wr_en_d2 => [:u_cbuf_ram_bank18_ram1, :we]
  port :bank18_ram1_wr_data_d2 => [:u_cbuf_ram_bank18_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank18_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank19_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank19_ram0, :clk]
  port :bank19_ram0_rd_addr_d1 => [:u_cbuf_ram_bank19_ram0, :ra]
  port :bank19_ram0_rd_en_d1 => [:u_cbuf_ram_bank19_ram0, :re]
  port [:u_cbuf_ram_bank19_ram0, :dout] => :bank19_ram0_rd_data
  port :bank19_ram0_wr_addr_d2 => [:u_cbuf_ram_bank19_ram0, :wa]
  port :bank19_ram0_wr_en_d2 => [:u_cbuf_ram_bank19_ram0, :we]
  port :bank19_ram0_wr_data_d2 => [:u_cbuf_ram_bank19_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank19_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank19_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank19_ram1, :clk]
  port :bank19_ram1_rd_addr_d1 => [:u_cbuf_ram_bank19_ram1, :ra]
  port :bank19_ram1_rd_en_d1 => [:u_cbuf_ram_bank19_ram1, :re]
  port [:u_cbuf_ram_bank19_ram1, :dout] => :bank19_ram1_rd_data
  port :bank19_ram1_wr_addr_d2 => [:u_cbuf_ram_bank19_ram1, :wa]
  port :bank19_ram1_wr_en_d2 => [:u_cbuf_ram_bank19_ram1, :we]
  port :bank19_ram1_wr_data_d2 => [:u_cbuf_ram_bank19_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank19_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank20_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank20_ram0, :clk]
  port :bank20_ram0_rd_addr_d1 => [:u_cbuf_ram_bank20_ram0, :ra]
  port :bank20_ram0_rd_en_d1 => [:u_cbuf_ram_bank20_ram0, :re]
  port [:u_cbuf_ram_bank20_ram0, :dout] => :bank20_ram0_rd_data
  port :bank20_ram0_wr_addr_d2 => [:u_cbuf_ram_bank20_ram0, :wa]
  port :bank20_ram0_wr_en_d2 => [:u_cbuf_ram_bank20_ram0, :we]
  port :bank20_ram0_wr_data_d2 => [:u_cbuf_ram_bank20_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank20_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank20_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank20_ram1, :clk]
  port :bank20_ram1_rd_addr_d1 => [:u_cbuf_ram_bank20_ram1, :ra]
  port :bank20_ram1_rd_en_d1 => [:u_cbuf_ram_bank20_ram1, :re]
  port [:u_cbuf_ram_bank20_ram1, :dout] => :bank20_ram1_rd_data
  port :bank20_ram1_wr_addr_d2 => [:u_cbuf_ram_bank20_ram1, :wa]
  port :bank20_ram1_wr_en_d2 => [:u_cbuf_ram_bank20_ram1, :we]
  port :bank20_ram1_wr_data_d2 => [:u_cbuf_ram_bank20_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank20_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank21_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank21_ram0, :clk]
  port :bank21_ram0_rd_addr_d1 => [:u_cbuf_ram_bank21_ram0, :ra]
  port :bank21_ram0_rd_en_d1 => [:u_cbuf_ram_bank21_ram0, :re]
  port [:u_cbuf_ram_bank21_ram0, :dout] => :bank21_ram0_rd_data
  port :bank21_ram0_wr_addr_d2 => [:u_cbuf_ram_bank21_ram0, :wa]
  port :bank21_ram0_wr_en_d2 => [:u_cbuf_ram_bank21_ram0, :we]
  port :bank21_ram0_wr_data_d2 => [:u_cbuf_ram_bank21_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank21_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank21_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank21_ram1, :clk]
  port :bank21_ram1_rd_addr_d1 => [:u_cbuf_ram_bank21_ram1, :ra]
  port :bank21_ram1_rd_en_d1 => [:u_cbuf_ram_bank21_ram1, :re]
  port [:u_cbuf_ram_bank21_ram1, :dout] => :bank21_ram1_rd_data
  port :bank21_ram1_wr_addr_d2 => [:u_cbuf_ram_bank21_ram1, :wa]
  port :bank21_ram1_wr_en_d2 => [:u_cbuf_ram_bank21_ram1, :we]
  port :bank21_ram1_wr_data_d2 => [:u_cbuf_ram_bank21_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank21_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank22_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank22_ram0, :clk]
  port :bank22_ram0_rd_addr_d1 => [:u_cbuf_ram_bank22_ram0, :ra]
  port :bank22_ram0_rd_en_d1 => [:u_cbuf_ram_bank22_ram0, :re]
  port [:u_cbuf_ram_bank22_ram0, :dout] => :bank22_ram0_rd_data
  port :bank22_ram0_wr_addr_d2 => [:u_cbuf_ram_bank22_ram0, :wa]
  port :bank22_ram0_wr_en_d2 => [:u_cbuf_ram_bank22_ram0, :we]
  port :bank22_ram0_wr_data_d2 => [:u_cbuf_ram_bank22_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank22_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank22_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank22_ram1, :clk]
  port :bank22_ram1_rd_addr_d1 => [:u_cbuf_ram_bank22_ram1, :ra]
  port :bank22_ram1_rd_en_d1 => [:u_cbuf_ram_bank22_ram1, :re]
  port [:u_cbuf_ram_bank22_ram1, :dout] => :bank22_ram1_rd_data
  port :bank22_ram1_wr_addr_d2 => [:u_cbuf_ram_bank22_ram1, :wa]
  port :bank22_ram1_wr_en_d2 => [:u_cbuf_ram_bank22_ram1, :we]
  port :bank22_ram1_wr_data_d2 => [:u_cbuf_ram_bank22_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank22_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank23_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank23_ram0, :clk]
  port :bank23_ram0_rd_addr_d1 => [:u_cbuf_ram_bank23_ram0, :ra]
  port :bank23_ram0_rd_en_d1 => [:u_cbuf_ram_bank23_ram0, :re]
  port [:u_cbuf_ram_bank23_ram0, :dout] => :bank23_ram0_rd_data
  port :bank23_ram0_wr_addr_d2 => [:u_cbuf_ram_bank23_ram0, :wa]
  port :bank23_ram0_wr_en_d2 => [:u_cbuf_ram_bank23_ram0, :we]
  port :bank23_ram0_wr_data_d2 => [:u_cbuf_ram_bank23_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank23_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank23_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank23_ram1, :clk]
  port :bank23_ram1_rd_addr_d1 => [:u_cbuf_ram_bank23_ram1, :ra]
  port :bank23_ram1_rd_en_d1 => [:u_cbuf_ram_bank23_ram1, :re]
  port [:u_cbuf_ram_bank23_ram1, :dout] => :bank23_ram1_rd_data
  port :bank23_ram1_wr_addr_d2 => [:u_cbuf_ram_bank23_ram1, :wa]
  port :bank23_ram1_wr_en_d2 => [:u_cbuf_ram_bank23_ram1, :we]
  port :bank23_ram1_wr_data_d2 => [:u_cbuf_ram_bank23_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank23_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank24_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank24_ram0, :clk]
  port :bank24_ram0_rd_addr_d1 => [:u_cbuf_ram_bank24_ram0, :ra]
  port :bank24_ram0_rd_en_d1 => [:u_cbuf_ram_bank24_ram0, :re]
  port [:u_cbuf_ram_bank24_ram0, :dout] => :bank24_ram0_rd_data
  port :bank24_ram0_wr_addr_d2 => [:u_cbuf_ram_bank24_ram0, :wa]
  port :bank24_ram0_wr_en_d2 => [:u_cbuf_ram_bank24_ram0, :we]
  port :bank24_ram0_wr_data_d2 => [:u_cbuf_ram_bank24_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank24_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank24_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank24_ram1, :clk]
  port :bank24_ram1_rd_addr_d1 => [:u_cbuf_ram_bank24_ram1, :ra]
  port :bank24_ram1_rd_en_d1 => [:u_cbuf_ram_bank24_ram1, :re]
  port [:u_cbuf_ram_bank24_ram1, :dout] => :bank24_ram1_rd_data
  port :bank24_ram1_wr_addr_d2 => [:u_cbuf_ram_bank24_ram1, :wa]
  port :bank24_ram1_wr_en_d2 => [:u_cbuf_ram_bank24_ram1, :we]
  port :bank24_ram1_wr_data_d2 => [:u_cbuf_ram_bank24_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank24_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank25_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank25_ram0, :clk]
  port :bank25_ram0_rd_addr_d1 => [:u_cbuf_ram_bank25_ram0, :ra]
  port :bank25_ram0_rd_en_d1 => [:u_cbuf_ram_bank25_ram0, :re]
  port [:u_cbuf_ram_bank25_ram0, :dout] => :bank25_ram0_rd_data
  port :bank25_ram0_wr_addr_d2 => [:u_cbuf_ram_bank25_ram0, :wa]
  port :bank25_ram0_wr_en_d2 => [:u_cbuf_ram_bank25_ram0, :we]
  port :bank25_ram0_wr_data_d2 => [:u_cbuf_ram_bank25_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank25_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank25_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank25_ram1, :clk]
  port :bank25_ram1_rd_addr_d1 => [:u_cbuf_ram_bank25_ram1, :ra]
  port :bank25_ram1_rd_en_d1 => [:u_cbuf_ram_bank25_ram1, :re]
  port [:u_cbuf_ram_bank25_ram1, :dout] => :bank25_ram1_rd_data
  port :bank25_ram1_wr_addr_d2 => [:u_cbuf_ram_bank25_ram1, :wa]
  port :bank25_ram1_wr_en_d2 => [:u_cbuf_ram_bank25_ram1, :we]
  port :bank25_ram1_wr_data_d2 => [:u_cbuf_ram_bank25_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank25_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank26_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank26_ram0, :clk]
  port :bank26_ram0_rd_addr_d1 => [:u_cbuf_ram_bank26_ram0, :ra]
  port :bank26_ram0_rd_en_d1 => [:u_cbuf_ram_bank26_ram0, :re]
  port [:u_cbuf_ram_bank26_ram0, :dout] => :bank26_ram0_rd_data
  port :bank26_ram0_wr_addr_d2 => [:u_cbuf_ram_bank26_ram0, :wa]
  port :bank26_ram0_wr_en_d2 => [:u_cbuf_ram_bank26_ram0, :we]
  port :bank26_ram0_wr_data_d2 => [:u_cbuf_ram_bank26_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank26_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank26_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank26_ram1, :clk]
  port :bank26_ram1_rd_addr_d1 => [:u_cbuf_ram_bank26_ram1, :ra]
  port :bank26_ram1_rd_en_d1 => [:u_cbuf_ram_bank26_ram1, :re]
  port [:u_cbuf_ram_bank26_ram1, :dout] => :bank26_ram1_rd_data
  port :bank26_ram1_wr_addr_d2 => [:u_cbuf_ram_bank26_ram1, :wa]
  port :bank26_ram1_wr_en_d2 => [:u_cbuf_ram_bank26_ram1, :we]
  port :bank26_ram1_wr_data_d2 => [:u_cbuf_ram_bank26_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank26_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank27_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank27_ram0, :clk]
  port :bank27_ram0_rd_addr_d1 => [:u_cbuf_ram_bank27_ram0, :ra]
  port :bank27_ram0_rd_en_d1 => [:u_cbuf_ram_bank27_ram0, :re]
  port [:u_cbuf_ram_bank27_ram0, :dout] => :bank27_ram0_rd_data
  port :bank27_ram0_wr_addr_d2 => [:u_cbuf_ram_bank27_ram0, :wa]
  port :bank27_ram0_wr_en_d2 => [:u_cbuf_ram_bank27_ram0, :we]
  port :bank27_ram0_wr_data_d2 => [:u_cbuf_ram_bank27_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank27_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank27_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank27_ram1, :clk]
  port :bank27_ram1_rd_addr_d1 => [:u_cbuf_ram_bank27_ram1, :ra]
  port :bank27_ram1_rd_en_d1 => [:u_cbuf_ram_bank27_ram1, :re]
  port [:u_cbuf_ram_bank27_ram1, :dout] => :bank27_ram1_rd_data
  port :bank27_ram1_wr_addr_d2 => [:u_cbuf_ram_bank27_ram1, :wa]
  port :bank27_ram1_wr_en_d2 => [:u_cbuf_ram_bank27_ram1, :we]
  port :bank27_ram1_wr_data_d2 => [:u_cbuf_ram_bank27_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank27_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank28_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank28_ram0, :clk]
  port :bank28_ram0_rd_addr_d1 => [:u_cbuf_ram_bank28_ram0, :ra]
  port :bank28_ram0_rd_en_d1 => [:u_cbuf_ram_bank28_ram0, :re]
  port [:u_cbuf_ram_bank28_ram0, :dout] => :bank28_ram0_rd_data
  port :bank28_ram0_wr_addr_d2 => [:u_cbuf_ram_bank28_ram0, :wa]
  port :bank28_ram0_wr_en_d2 => [:u_cbuf_ram_bank28_ram0, :we]
  port :bank28_ram0_wr_data_d2 => [:u_cbuf_ram_bank28_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank28_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank28_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank28_ram1, :clk]
  port :bank28_ram1_rd_addr_d1 => [:u_cbuf_ram_bank28_ram1, :ra]
  port :bank28_ram1_rd_en_d1 => [:u_cbuf_ram_bank28_ram1, :re]
  port [:u_cbuf_ram_bank28_ram1, :dout] => :bank28_ram1_rd_data
  port :bank28_ram1_wr_addr_d2 => [:u_cbuf_ram_bank28_ram1, :wa]
  port :bank28_ram1_wr_en_d2 => [:u_cbuf_ram_bank28_ram1, :we]
  port :bank28_ram1_wr_data_d2 => [:u_cbuf_ram_bank28_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank28_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank29_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank29_ram0, :clk]
  port :bank29_ram0_rd_addr_d1 => [:u_cbuf_ram_bank29_ram0, :ra]
  port :bank29_ram0_rd_en_d1 => [:u_cbuf_ram_bank29_ram0, :re]
  port [:u_cbuf_ram_bank29_ram0, :dout] => :bank29_ram0_rd_data
  port :bank29_ram0_wr_addr_d2 => [:u_cbuf_ram_bank29_ram0, :wa]
  port :bank29_ram0_wr_en_d2 => [:u_cbuf_ram_bank29_ram0, :we]
  port :bank29_ram0_wr_data_d2 => [:u_cbuf_ram_bank29_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank29_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank29_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank29_ram1, :clk]
  port :bank29_ram1_rd_addr_d1 => [:u_cbuf_ram_bank29_ram1, :ra]
  port :bank29_ram1_rd_en_d1 => [:u_cbuf_ram_bank29_ram1, :re]
  port [:u_cbuf_ram_bank29_ram1, :dout] => :bank29_ram1_rd_data
  port :bank29_ram1_wr_addr_d2 => [:u_cbuf_ram_bank29_ram1, :wa]
  port :bank29_ram1_wr_en_d2 => [:u_cbuf_ram_bank29_ram1, :we]
  port :bank29_ram1_wr_data_d2 => [:u_cbuf_ram_bank29_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank29_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank30_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank30_ram0, :clk]
  port :bank30_ram0_rd_addr_d1 => [:u_cbuf_ram_bank30_ram0, :ra]
  port :bank30_ram0_rd_en_d1 => [:u_cbuf_ram_bank30_ram0, :re]
  port [:u_cbuf_ram_bank30_ram0, :dout] => :bank30_ram0_rd_data
  port :bank30_ram0_wr_addr_d2 => [:u_cbuf_ram_bank30_ram0, :wa]
  port :bank30_ram0_wr_en_d2 => [:u_cbuf_ram_bank30_ram0, :we]
  port :bank30_ram0_wr_data_d2 => [:u_cbuf_ram_bank30_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank30_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank30_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank30_ram1, :clk]
  port :bank30_ram1_rd_addr_d1 => [:u_cbuf_ram_bank30_ram1, :ra]
  port :bank30_ram1_rd_en_d1 => [:u_cbuf_ram_bank30_ram1, :re]
  port [:u_cbuf_ram_bank30_ram1, :dout] => :bank30_ram1_rd_data
  port :bank30_ram1_wr_addr_d2 => [:u_cbuf_ram_bank30_ram1, :wa]
  port :bank30_ram1_wr_en_d2 => [:u_cbuf_ram_bank30_ram1, :we]
  port :bank30_ram1_wr_data_d2 => [:u_cbuf_ram_bank30_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank30_ram1, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank31_ram0, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank31_ram0, :clk]
  port :bank31_ram0_rd_addr_d1 => [:u_cbuf_ram_bank31_ram0, :ra]
  port :bank31_ram0_rd_en_d1 => [:u_cbuf_ram_bank31_ram0, :re]
  port [:u_cbuf_ram_bank31_ram0, :dout] => :bank31_ram0_rd_data
  port :bank31_ram0_wr_addr_d2 => [:u_cbuf_ram_bank31_ram0, :wa]
  port :bank31_ram0_wr_en_d2 => [:u_cbuf_ram_bank31_ram0, :we]
  port :bank31_ram0_wr_data_d2 => [:u_cbuf_ram_bank31_ram0, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank31_ram0, :pwrbus_ram_pd]

  instance :u_cbuf_ram_bank31_ram1, NvRamRws256x64
  port :nvdla_core_clk => [:u_cbuf_ram_bank31_ram1, :clk]
  port :bank31_ram1_rd_addr_d1 => [:u_cbuf_ram_bank31_ram1, :ra]
  port :bank31_ram1_rd_en_d1 => [:u_cbuf_ram_bank31_ram1, :re]
  port [:u_cbuf_ram_bank31_ram1, :dout] => :bank31_ram1_rd_data
  port :bank31_ram1_wr_addr_d2 => [:u_cbuf_ram_bank31_ram1, :wa]
  port :bank31_ram1_wr_en_d2 => [:u_cbuf_ram_bank31_ram1, :we]
  port :bank31_ram1_wr_data_d2 => [:u_cbuf_ram_bank31_ram1, :di]
  port :pwrbus_ram_pd => [:u_cbuf_ram_bank31_ram1, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_wr_en_d1: 0 } do
    bank0_ram0_wr_en_d1 <= bank0_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_wr_en_d1: 0 } do
    bank0_ram1_wr_en_d1 <= bank0_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_wr_en_d1: 0 } do
    bank1_ram0_wr_en_d1 <= bank1_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_wr_en_d1: 0 } do
    bank1_ram1_wr_en_d1 <= bank1_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_wr_en_d1: 0 } do
    bank2_ram0_wr_en_d1 <= bank2_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_wr_en_d1: 0 } do
    bank2_ram1_wr_en_d1 <= bank2_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_wr_en_d1: 0 } do
    bank3_ram0_wr_en_d1 <= bank3_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_wr_en_d1: 0 } do
    bank3_ram1_wr_en_d1 <= bank3_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_wr_en_d1: 0 } do
    bank4_ram0_wr_en_d1 <= bank4_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_wr_en_d1: 0 } do
    bank4_ram1_wr_en_d1 <= bank4_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_wr_en_d1: 0 } do
    bank5_ram0_wr_en_d1 <= bank5_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_wr_en_d1: 0 } do
    bank5_ram1_wr_en_d1 <= bank5_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_wr_en_d1: 0 } do
    bank6_ram0_wr_en_d1 <= bank6_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_wr_en_d1: 0 } do
    bank6_ram1_wr_en_d1 <= bank6_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_wr_en_d1: 0 } do
    bank7_ram0_wr_en_d1 <= bank7_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_wr_en_d1: 0 } do
    bank7_ram1_wr_en_d1 <= bank7_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_wr_en_d1: 0 } do
    bank8_ram0_wr_en_d1 <= bank8_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_wr_en_d1: 0 } do
    bank8_ram1_wr_en_d1 <= bank8_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_wr_en_d1: 0 } do
    bank9_ram0_wr_en_d1 <= bank9_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_wr_en_d1: 0 } do
    bank9_ram1_wr_en_d1 <= bank9_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_wr_en_d1: 0 } do
    bank10_ram0_wr_en_d1 <= bank10_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_wr_en_d1: 0 } do
    bank10_ram1_wr_en_d1 <= bank10_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_wr_en_d1: 0 } do
    bank11_ram0_wr_en_d1 <= bank11_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_wr_en_d1: 0 } do
    bank11_ram1_wr_en_d1 <= bank11_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_wr_en_d1: 0 } do
    bank12_ram0_wr_en_d1 <= bank12_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_wr_en_d1: 0 } do
    bank12_ram1_wr_en_d1 <= bank12_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_wr_en_d1: 0 } do
    bank13_ram0_wr_en_d1 <= bank13_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_wr_en_d1: 0 } do
    bank13_ram1_wr_en_d1 <= bank13_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_wr_en_d1: 0 } do
    bank14_ram0_wr_en_d1 <= bank14_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_wr_en_d1: 0 } do
    bank14_ram1_wr_en_d1 <= bank14_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_wr_en_d1: 0 } do
    bank15_ram0_wr_en_d1 <= bank15_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_wr_en_d1: 0 } do
    bank15_ram1_wr_en_d1 <= bank15_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_wr_en_d1: 0 } do
    bank16_ram0_wr_en_d1 <= bank16_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_wr_en_d1: 0 } do
    bank16_ram1_wr_en_d1 <= bank16_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_wr_en_d1: 0 } do
    bank17_ram0_wr_en_d1 <= bank17_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_wr_en_d1: 0 } do
    bank17_ram1_wr_en_d1 <= bank17_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_wr_en_d1: 0 } do
    bank18_ram0_wr_en_d1 <= bank18_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_wr_en_d1: 0 } do
    bank18_ram1_wr_en_d1 <= bank18_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_wr_en_d1: 0 } do
    bank19_ram0_wr_en_d1 <= bank19_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_wr_en_d1: 0 } do
    bank19_ram1_wr_en_d1 <= bank19_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_wr_en_d1: 0 } do
    bank20_ram0_wr_en_d1 <= bank20_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_wr_en_d1: 0 } do
    bank20_ram1_wr_en_d1 <= bank20_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_wr_en_d1: 0 } do
    bank21_ram0_wr_en_d1 <= bank21_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_wr_en_d1: 0 } do
    bank21_ram1_wr_en_d1 <= bank21_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_wr_en_d1: 0 } do
    bank22_ram0_wr_en_d1 <= bank22_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_wr_en_d1: 0 } do
    bank22_ram1_wr_en_d1 <= bank22_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_wr_en_d1: 0 } do
    bank23_ram0_wr_en_d1 <= bank23_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_wr_en_d1: 0 } do
    bank23_ram1_wr_en_d1 <= bank23_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_wr_en_d1: 0 } do
    bank24_ram0_wr_en_d1 <= bank24_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_wr_en_d1: 0 } do
    bank24_ram1_wr_en_d1 <= bank24_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_wr_en_d1: 0 } do
    bank25_ram0_wr_en_d1 <= bank25_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_wr_en_d1: 0 } do
    bank25_ram1_wr_en_d1 <= bank25_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_wr_en_d1: 0 } do
    bank26_ram0_wr_en_d1 <= bank26_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_wr_en_d1: 0 } do
    bank26_ram1_wr_en_d1 <= bank26_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_wr_en_d1: 0 } do
    bank27_ram0_wr_en_d1 <= bank27_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_wr_en_d1: 0 } do
    bank27_ram1_wr_en_d1 <= bank27_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_wr_en_d1: 0 } do
    bank28_ram0_wr_en_d1 <= bank28_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_wr_en_d1: 0 } do
    bank28_ram1_wr_en_d1 <= bank28_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_wr_en_d1: 0 } do
    bank29_ram0_wr_en_d1 <= bank29_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_wr_en_d1: 0 } do
    bank29_ram1_wr_en_d1 <= bank29_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_wr_en_d1: 0 } do
    bank30_ram0_wr_en_d1 <= bank30_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_wr_en_d1: 0 } do
    bank30_ram1_wr_en_d1 <= bank30_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_wr_en_d1: 0 } do
    bank31_ram0_wr_en_d1 <= bank31_ram0_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_wr_en_d1: 0 } do
    bank31_ram1_wr_en_d1 <= bank31_ram1_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2buf_wr_addr0_d1: 0 } do
    cdma2buf_wr_addr0_d1 <= cdma2buf_wr_addr0
  end

  sequential clock: :nvdla_core_clk do
    cdma2buf_wr_data0_d1 <= cdma2buf_wr_data0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2buf_wr_addr1_d1: 0 } do
    cdma2buf_wr_addr1_d1 <= cdma2buf_wr_addr1
  end

  sequential clock: :nvdla_core_clk do
    cdma2buf_wr_data1_d1 <= cdma2buf_wr_data1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_wr0_en_d1: 0 } do
    bank0_wr0_en_d1 <= bank0_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_wr0_en_d1: 0 } do
    bank1_wr0_en_d1 <= bank1_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_wr0_en_d1: 0 } do
    bank2_wr0_en_d1 <= bank2_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_wr0_en_d1: 0 } do
    bank3_wr0_en_d1 <= bank3_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_wr0_en_d1: 0 } do
    bank4_wr0_en_d1 <= bank4_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_wr0_en_d1: 0 } do
    bank5_wr0_en_d1 <= bank5_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_wr0_en_d1: 0 } do
    bank6_wr0_en_d1 <= bank6_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_wr0_en_d1: 0 } do
    bank7_wr0_en_d1 <= bank7_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_wr0_en_d1: 0 } do
    bank8_wr0_en_d1 <= bank8_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_wr0_en_d1: 0 } do
    bank9_wr0_en_d1 <= bank9_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_wr0_en_d1: 0 } do
    bank10_wr0_en_d1 <= bank10_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_wr0_en_d1: 0 } do
    bank11_wr0_en_d1 <= bank11_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_wr0_en_d1: 0 } do
    bank12_wr0_en_d1 <= bank12_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_wr0_en_d1: 0 } do
    bank13_wr0_en_d1 <= bank13_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_wr0_en_d1: 0 } do
    bank14_wr0_en_d1 <= bank14_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_wr0_en_d1: 0 } do
    bank15_wr0_en_d1 <= bank15_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_wr0_en_d1: 0 } do
    bank16_wr0_en_d1 <= bank16_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_wr0_en_d1: 0 } do
    bank17_wr0_en_d1 <= bank17_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_wr0_en_d1: 0 } do
    bank18_wr0_en_d1 <= bank18_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_wr0_en_d1: 0 } do
    bank19_wr0_en_d1 <= bank19_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_wr0_en_d1: 0 } do
    bank20_wr0_en_d1 <= bank20_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_wr0_en_d1: 0 } do
    bank21_wr0_en_d1 <= bank21_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_wr0_en_d1: 0 } do
    bank22_wr0_en_d1 <= bank22_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_wr0_en_d1: 0 } do
    bank23_wr0_en_d1 <= bank23_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_wr0_en_d1: 0 } do
    bank24_wr0_en_d1 <= bank24_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_wr0_en_d1: 0 } do
    bank25_wr0_en_d1 <= bank25_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_wr0_en_d1: 0 } do
    bank26_wr0_en_d1 <= bank26_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_wr0_en_d1: 0 } do
    bank27_wr0_en_d1 <= bank27_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_wr0_en_d1: 0 } do
    bank28_wr0_en_d1 <= bank28_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_wr0_en_d1: 0 } do
    bank29_wr0_en_d1 <= bank29_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_wr0_en_d1: 0 } do
    bank30_wr0_en_d1 <= bank30_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_wr0_en_d1: 0 } do
    bank31_wr0_en_d1 <= bank31_wr0_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_wr1_en_d1: 0 } do
    bank0_wr1_en_d1 <= bank0_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_wr1_en_d1: 0 } do
    bank1_wr1_en_d1 <= bank1_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_wr1_en_d1: 0 } do
    bank2_wr1_en_d1 <= bank2_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_wr1_en_d1: 0 } do
    bank3_wr1_en_d1 <= bank3_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_wr1_en_d1: 0 } do
    bank4_wr1_en_d1 <= bank4_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_wr1_en_d1: 0 } do
    bank5_wr1_en_d1 <= bank5_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_wr1_en_d1: 0 } do
    bank6_wr1_en_d1 <= bank6_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_wr1_en_d1: 0 } do
    bank7_wr1_en_d1 <= bank7_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_wr1_en_d1: 0 } do
    bank8_wr1_en_d1 <= bank8_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_wr1_en_d1: 0 } do
    bank9_wr1_en_d1 <= bank9_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_wr1_en_d1: 0 } do
    bank10_wr1_en_d1 <= bank10_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_wr1_en_d1: 0 } do
    bank11_wr1_en_d1 <= bank11_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_wr1_en_d1: 0 } do
    bank12_wr1_en_d1 <= bank12_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_wr1_en_d1: 0 } do
    bank13_wr1_en_d1 <= bank13_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_wr1_en_d1: 0 } do
    bank14_wr1_en_d1 <= bank14_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_wr1_en_d1: 0 } do
    bank15_wr1_en_d1 <= bank15_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_wr1_en_d1: 0 } do
    bank16_wr1_en_d1 <= bank16_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_wr1_en_d1: 0 } do
    bank17_wr1_en_d1 <= bank17_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_wr1_en_d1: 0 } do
    bank18_wr1_en_d1 <= bank18_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_wr1_en_d1: 0 } do
    bank19_wr1_en_d1 <= bank19_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_wr1_en_d1: 0 } do
    bank20_wr1_en_d1 <= bank20_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_wr1_en_d1: 0 } do
    bank21_wr1_en_d1 <= bank21_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_wr1_en_d1: 0 } do
    bank22_wr1_en_d1 <= bank22_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_wr1_en_d1: 0 } do
    bank23_wr1_en_d1 <= bank23_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_wr1_en_d1: 0 } do
    bank24_wr1_en_d1 <= bank24_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_wr1_en_d1: 0 } do
    bank25_wr1_en_d1 <= bank25_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_wr1_en_d1: 0 } do
    bank26_wr1_en_d1 <= bank26_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_wr1_en_d1: 0 } do
    bank27_wr1_en_d1 <= bank27_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_wr1_en_d1: 0 } do
    bank28_wr1_en_d1 <= bank28_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_wr1_en_d1: 0 } do
    bank29_wr1_en_d1 <= bank29_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_wr1_en_d1: 0 } do
    bank30_wr1_en_d1 <= bank30_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_wr1_en_d1: 0 } do
    bank31_wr1_en_d1 <= bank31_wr1_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_wr_en_d2: 0 } do
    bank0_ram0_wr_en_d2 <= bank0_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_wr_addr_d2: 0 } do
    bank0_ram0_wr_addr_d2 <= bank0_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank0_ram0_wr_data_d2 <= bank0_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_wr_en_d2: 0 } do
    bank0_ram1_wr_en_d2 <= bank0_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_wr_addr_d2: 0 } do
    bank0_ram1_wr_addr_d2 <= bank0_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank0_ram1_wr_data_d2 <= bank0_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_wr_en_d2: 0 } do
    bank1_ram0_wr_en_d2 <= bank1_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_wr_addr_d2: 0 } do
    bank1_ram0_wr_addr_d2 <= bank1_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank1_ram0_wr_data_d2 <= bank1_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_wr_en_d2: 0 } do
    bank1_ram1_wr_en_d2 <= bank1_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_wr_addr_d2: 0 } do
    bank1_ram1_wr_addr_d2 <= bank1_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank1_ram1_wr_data_d2 <= bank1_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_wr_en_d2: 0 } do
    bank2_ram0_wr_en_d2 <= bank2_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_wr_addr_d2: 0 } do
    bank2_ram0_wr_addr_d2 <= bank2_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank2_ram0_wr_data_d2 <= bank2_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_wr_en_d2: 0 } do
    bank2_ram1_wr_en_d2 <= bank2_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_wr_addr_d2: 0 } do
    bank2_ram1_wr_addr_d2 <= bank2_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank2_ram1_wr_data_d2 <= bank2_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_wr_en_d2: 0 } do
    bank3_ram0_wr_en_d2 <= bank3_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_wr_addr_d2: 0 } do
    bank3_ram0_wr_addr_d2 <= bank3_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank3_ram0_wr_data_d2 <= bank3_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_wr_en_d2: 0 } do
    bank3_ram1_wr_en_d2 <= bank3_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_wr_addr_d2: 0 } do
    bank3_ram1_wr_addr_d2 <= bank3_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank3_ram1_wr_data_d2 <= bank3_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_wr_en_d2: 0 } do
    bank4_ram0_wr_en_d2 <= bank4_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_wr_addr_d2: 0 } do
    bank4_ram0_wr_addr_d2 <= bank4_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank4_ram0_wr_data_d2 <= bank4_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_wr_en_d2: 0 } do
    bank4_ram1_wr_en_d2 <= bank4_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_wr_addr_d2: 0 } do
    bank4_ram1_wr_addr_d2 <= bank4_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank4_ram1_wr_data_d2 <= bank4_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_wr_en_d2: 0 } do
    bank5_ram0_wr_en_d2 <= bank5_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_wr_addr_d2: 0 } do
    bank5_ram0_wr_addr_d2 <= bank5_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank5_ram0_wr_data_d2 <= bank5_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_wr_en_d2: 0 } do
    bank5_ram1_wr_en_d2 <= bank5_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_wr_addr_d2: 0 } do
    bank5_ram1_wr_addr_d2 <= bank5_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank5_ram1_wr_data_d2 <= bank5_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_wr_en_d2: 0 } do
    bank6_ram0_wr_en_d2 <= bank6_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_wr_addr_d2: 0 } do
    bank6_ram0_wr_addr_d2 <= bank6_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank6_ram0_wr_data_d2 <= bank6_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_wr_en_d2: 0 } do
    bank6_ram1_wr_en_d2 <= bank6_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_wr_addr_d2: 0 } do
    bank6_ram1_wr_addr_d2 <= bank6_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank6_ram1_wr_data_d2 <= bank6_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_wr_en_d2: 0 } do
    bank7_ram0_wr_en_d2 <= bank7_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_wr_addr_d2: 0 } do
    bank7_ram0_wr_addr_d2 <= bank7_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank7_ram0_wr_data_d2 <= bank7_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_wr_en_d2: 0 } do
    bank7_ram1_wr_en_d2 <= bank7_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_wr_addr_d2: 0 } do
    bank7_ram1_wr_addr_d2 <= bank7_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank7_ram1_wr_data_d2 <= bank7_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_wr_en_d2: 0 } do
    bank8_ram0_wr_en_d2 <= bank8_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_wr_addr_d2: 0 } do
    bank8_ram0_wr_addr_d2 <= bank8_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank8_ram0_wr_data_d2 <= bank8_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_wr_en_d2: 0 } do
    bank8_ram1_wr_en_d2 <= bank8_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_wr_addr_d2: 0 } do
    bank8_ram1_wr_addr_d2 <= bank8_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank8_ram1_wr_data_d2 <= bank8_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_wr_en_d2: 0 } do
    bank9_ram0_wr_en_d2 <= bank9_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_wr_addr_d2: 0 } do
    bank9_ram0_wr_addr_d2 <= bank9_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank9_ram0_wr_data_d2 <= bank9_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_wr_en_d2: 0 } do
    bank9_ram1_wr_en_d2 <= bank9_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_wr_addr_d2: 0 } do
    bank9_ram1_wr_addr_d2 <= bank9_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank9_ram1_wr_data_d2 <= bank9_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_wr_en_d2: 0 } do
    bank10_ram0_wr_en_d2 <= bank10_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_wr_addr_d2: 0 } do
    bank10_ram0_wr_addr_d2 <= bank10_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank10_ram0_wr_data_d2 <= bank10_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_wr_en_d2: 0 } do
    bank10_ram1_wr_en_d2 <= bank10_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_wr_addr_d2: 0 } do
    bank10_ram1_wr_addr_d2 <= bank10_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank10_ram1_wr_data_d2 <= bank10_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_wr_en_d2: 0 } do
    bank11_ram0_wr_en_d2 <= bank11_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_wr_addr_d2: 0 } do
    bank11_ram0_wr_addr_d2 <= bank11_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank11_ram0_wr_data_d2 <= bank11_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_wr_en_d2: 0 } do
    bank11_ram1_wr_en_d2 <= bank11_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_wr_addr_d2: 0 } do
    bank11_ram1_wr_addr_d2 <= bank11_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank11_ram1_wr_data_d2 <= bank11_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_wr_en_d2: 0 } do
    bank12_ram0_wr_en_d2 <= bank12_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_wr_addr_d2: 0 } do
    bank12_ram0_wr_addr_d2 <= bank12_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank12_ram0_wr_data_d2 <= bank12_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_wr_en_d2: 0 } do
    bank12_ram1_wr_en_d2 <= bank12_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_wr_addr_d2: 0 } do
    bank12_ram1_wr_addr_d2 <= bank12_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank12_ram1_wr_data_d2 <= bank12_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_wr_en_d2: 0 } do
    bank13_ram0_wr_en_d2 <= bank13_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_wr_addr_d2: 0 } do
    bank13_ram0_wr_addr_d2 <= bank13_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank13_ram0_wr_data_d2 <= bank13_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_wr_en_d2: 0 } do
    bank13_ram1_wr_en_d2 <= bank13_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_wr_addr_d2: 0 } do
    bank13_ram1_wr_addr_d2 <= bank13_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank13_ram1_wr_data_d2 <= bank13_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_wr_en_d2: 0 } do
    bank14_ram0_wr_en_d2 <= bank14_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_wr_addr_d2: 0 } do
    bank14_ram0_wr_addr_d2 <= bank14_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank14_ram0_wr_data_d2 <= bank14_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_wr_en_d2: 0 } do
    bank14_ram1_wr_en_d2 <= bank14_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_wr_addr_d2: 0 } do
    bank14_ram1_wr_addr_d2 <= bank14_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank14_ram1_wr_data_d2 <= bank14_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_wr_en_d2: 0 } do
    bank15_ram0_wr_en_d2 <= bank15_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_wr_addr_d2: 0 } do
    bank15_ram0_wr_addr_d2 <= bank15_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank15_ram0_wr_data_d2 <= bank15_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_wr_en_d2: 0 } do
    bank15_ram1_wr_en_d2 <= bank15_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_wr_addr_d2: 0 } do
    bank15_ram1_wr_addr_d2 <= bank15_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank15_ram1_wr_data_d2 <= bank15_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_wr_en_d2: 0 } do
    bank16_ram0_wr_en_d2 <= bank16_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_wr_addr_d2: 0 } do
    bank16_ram0_wr_addr_d2 <= bank16_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank16_ram0_wr_data_d2 <= bank16_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_wr_en_d2: 0 } do
    bank16_ram1_wr_en_d2 <= bank16_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_wr_addr_d2: 0 } do
    bank16_ram1_wr_addr_d2 <= bank16_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank16_ram1_wr_data_d2 <= bank16_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_wr_en_d2: 0 } do
    bank17_ram0_wr_en_d2 <= bank17_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_wr_addr_d2: 0 } do
    bank17_ram0_wr_addr_d2 <= bank17_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank17_ram0_wr_data_d2 <= bank17_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_wr_en_d2: 0 } do
    bank17_ram1_wr_en_d2 <= bank17_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_wr_addr_d2: 0 } do
    bank17_ram1_wr_addr_d2 <= bank17_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank17_ram1_wr_data_d2 <= bank17_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_wr_en_d2: 0 } do
    bank18_ram0_wr_en_d2 <= bank18_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_wr_addr_d2: 0 } do
    bank18_ram0_wr_addr_d2 <= bank18_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank18_ram0_wr_data_d2 <= bank18_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_wr_en_d2: 0 } do
    bank18_ram1_wr_en_d2 <= bank18_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_wr_addr_d2: 0 } do
    bank18_ram1_wr_addr_d2 <= bank18_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank18_ram1_wr_data_d2 <= bank18_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_wr_en_d2: 0 } do
    bank19_ram0_wr_en_d2 <= bank19_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_wr_addr_d2: 0 } do
    bank19_ram0_wr_addr_d2 <= bank19_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank19_ram0_wr_data_d2 <= bank19_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_wr_en_d2: 0 } do
    bank19_ram1_wr_en_d2 <= bank19_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_wr_addr_d2: 0 } do
    bank19_ram1_wr_addr_d2 <= bank19_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank19_ram1_wr_data_d2 <= bank19_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_wr_en_d2: 0 } do
    bank20_ram0_wr_en_d2 <= bank20_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_wr_addr_d2: 0 } do
    bank20_ram0_wr_addr_d2 <= bank20_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank20_ram0_wr_data_d2 <= bank20_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_wr_en_d2: 0 } do
    bank20_ram1_wr_en_d2 <= bank20_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_wr_addr_d2: 0 } do
    bank20_ram1_wr_addr_d2 <= bank20_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank20_ram1_wr_data_d2 <= bank20_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_wr_en_d2: 0 } do
    bank21_ram0_wr_en_d2 <= bank21_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_wr_addr_d2: 0 } do
    bank21_ram0_wr_addr_d2 <= bank21_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank21_ram0_wr_data_d2 <= bank21_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_wr_en_d2: 0 } do
    bank21_ram1_wr_en_d2 <= bank21_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_wr_addr_d2: 0 } do
    bank21_ram1_wr_addr_d2 <= bank21_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank21_ram1_wr_data_d2 <= bank21_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_wr_en_d2: 0 } do
    bank22_ram0_wr_en_d2 <= bank22_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_wr_addr_d2: 0 } do
    bank22_ram0_wr_addr_d2 <= bank22_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank22_ram0_wr_data_d2 <= bank22_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_wr_en_d2: 0 } do
    bank22_ram1_wr_en_d2 <= bank22_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_wr_addr_d2: 0 } do
    bank22_ram1_wr_addr_d2 <= bank22_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank22_ram1_wr_data_d2 <= bank22_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_wr_en_d2: 0 } do
    bank23_ram0_wr_en_d2 <= bank23_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_wr_addr_d2: 0 } do
    bank23_ram0_wr_addr_d2 <= bank23_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank23_ram0_wr_data_d2 <= bank23_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_wr_en_d2: 0 } do
    bank23_ram1_wr_en_d2 <= bank23_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_wr_addr_d2: 0 } do
    bank23_ram1_wr_addr_d2 <= bank23_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank23_ram1_wr_data_d2 <= bank23_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_wr_en_d2: 0 } do
    bank24_ram0_wr_en_d2 <= bank24_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_wr_addr_d2: 0 } do
    bank24_ram0_wr_addr_d2 <= bank24_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank24_ram0_wr_data_d2 <= bank24_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_wr_en_d2: 0 } do
    bank24_ram1_wr_en_d2 <= bank24_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_wr_addr_d2: 0 } do
    bank24_ram1_wr_addr_d2 <= bank24_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank24_ram1_wr_data_d2 <= bank24_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_wr_en_d2: 0 } do
    bank25_ram0_wr_en_d2 <= bank25_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_wr_addr_d2: 0 } do
    bank25_ram0_wr_addr_d2 <= bank25_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank25_ram0_wr_data_d2 <= bank25_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_wr_en_d2: 0 } do
    bank25_ram1_wr_en_d2 <= bank25_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_wr_addr_d2: 0 } do
    bank25_ram1_wr_addr_d2 <= bank25_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank25_ram1_wr_data_d2 <= bank25_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_wr_en_d2: 0 } do
    bank26_ram0_wr_en_d2 <= bank26_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_wr_addr_d2: 0 } do
    bank26_ram0_wr_addr_d2 <= bank26_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank26_ram0_wr_data_d2 <= bank26_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_wr_en_d2: 0 } do
    bank26_ram1_wr_en_d2 <= bank26_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_wr_addr_d2: 0 } do
    bank26_ram1_wr_addr_d2 <= bank26_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank26_ram1_wr_data_d2 <= bank26_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_wr_en_d2: 0 } do
    bank27_ram0_wr_en_d2 <= bank27_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_wr_addr_d2: 0 } do
    bank27_ram0_wr_addr_d2 <= bank27_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank27_ram0_wr_data_d2 <= bank27_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_wr_en_d2: 0 } do
    bank27_ram1_wr_en_d2 <= bank27_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_wr_addr_d2: 0 } do
    bank27_ram1_wr_addr_d2 <= bank27_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank27_ram1_wr_data_d2 <= bank27_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_wr_en_d2: 0 } do
    bank28_ram0_wr_en_d2 <= bank28_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_wr_addr_d2: 0 } do
    bank28_ram0_wr_addr_d2 <= bank28_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank28_ram0_wr_data_d2 <= bank28_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_wr_en_d2: 0 } do
    bank28_ram1_wr_en_d2 <= bank28_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_wr_addr_d2: 0 } do
    bank28_ram1_wr_addr_d2 <= bank28_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank28_ram1_wr_data_d2 <= bank28_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_wr_en_d2: 0 } do
    bank29_ram0_wr_en_d2 <= bank29_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_wr_addr_d2: 0 } do
    bank29_ram0_wr_addr_d2 <= bank29_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank29_ram0_wr_data_d2 <= bank29_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_wr_en_d2: 0 } do
    bank29_ram1_wr_en_d2 <= bank29_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_wr_addr_d2: 0 } do
    bank29_ram1_wr_addr_d2 <= bank29_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank29_ram1_wr_data_d2 <= bank29_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_wr_en_d2: 0 } do
    bank30_ram0_wr_en_d2 <= bank30_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_wr_addr_d2: 0 } do
    bank30_ram0_wr_addr_d2 <= bank30_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank30_ram0_wr_data_d2 <= bank30_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_wr_en_d2: 0 } do
    bank30_ram1_wr_en_d2 <= bank30_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_wr_addr_d2: 0 } do
    bank30_ram1_wr_addr_d2 <= bank30_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank30_ram1_wr_data_d2 <= bank30_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_wr_en_d2: 0 } do
    bank31_ram0_wr_en_d2 <= bank31_ram0_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_wr_addr_d2: 0 } do
    bank31_ram0_wr_addr_d2 <= bank31_ram0_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank31_ram0_wr_data_d2 <= bank31_ram0_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_wr_en_d2: 0 } do
    bank31_ram1_wr_en_d2 <= bank31_ram1_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_wr_addr_d2: 0 } do
    bank31_ram1_wr_addr_d2 <= bank31_ram1_wr_addr_d1
  end

  sequential clock: :nvdla_core_clk do
    bank31_ram1_wr_data_d2 <= bank31_ram1_wr_data_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_data_rd0_en_d1: 0 } do
    bank0_ram0_data_rd0_en_d1 <= bank0_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_data_rd0_en_d2: 0 } do
    bank0_ram0_data_rd0_en_d2 <= bank0_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_data_rd1_en_d1: 0 } do
    bank0_ram0_data_rd1_en_d1 <= bank0_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_data_rd1_en_d2: 0 } do
    bank0_ram0_data_rd1_en_d2 <= bank0_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_data_rd0_en_d1: 0 } do
    bank0_ram1_data_rd0_en_d1 <= bank0_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_data_rd0_en_d2: 0 } do
    bank0_ram1_data_rd0_en_d2 <= bank0_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_data_rd1_en_d1: 0 } do
    bank0_ram1_data_rd1_en_d1 <= bank0_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_data_rd1_en_d2: 0 } do
    bank0_ram1_data_rd1_en_d2 <= bank0_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_data_rd0_en_d1: 0 } do
    bank1_ram0_data_rd0_en_d1 <= bank1_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_data_rd0_en_d2: 0 } do
    bank1_ram0_data_rd0_en_d2 <= bank1_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_data_rd1_en_d1: 0 } do
    bank1_ram0_data_rd1_en_d1 <= bank1_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_data_rd1_en_d2: 0 } do
    bank1_ram0_data_rd1_en_d2 <= bank1_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_data_rd0_en_d1: 0 } do
    bank1_ram1_data_rd0_en_d1 <= bank1_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_data_rd0_en_d2: 0 } do
    bank1_ram1_data_rd0_en_d2 <= bank1_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_data_rd1_en_d1: 0 } do
    bank1_ram1_data_rd1_en_d1 <= bank1_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_data_rd1_en_d2: 0 } do
    bank1_ram1_data_rd1_en_d2 <= bank1_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_data_rd0_en_d1: 0 } do
    bank2_ram0_data_rd0_en_d1 <= bank2_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_data_rd0_en_d2: 0 } do
    bank2_ram0_data_rd0_en_d2 <= bank2_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_data_rd1_en_d1: 0 } do
    bank2_ram0_data_rd1_en_d1 <= bank2_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_data_rd1_en_d2: 0 } do
    bank2_ram0_data_rd1_en_d2 <= bank2_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_data_rd0_en_d1: 0 } do
    bank2_ram1_data_rd0_en_d1 <= bank2_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_data_rd0_en_d2: 0 } do
    bank2_ram1_data_rd0_en_d2 <= bank2_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_data_rd1_en_d1: 0 } do
    bank2_ram1_data_rd1_en_d1 <= bank2_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_data_rd1_en_d2: 0 } do
    bank2_ram1_data_rd1_en_d2 <= bank2_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_data_rd0_en_d1: 0 } do
    bank3_ram0_data_rd0_en_d1 <= bank3_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_data_rd0_en_d2: 0 } do
    bank3_ram0_data_rd0_en_d2 <= bank3_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_data_rd1_en_d1: 0 } do
    bank3_ram0_data_rd1_en_d1 <= bank3_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_data_rd1_en_d2: 0 } do
    bank3_ram0_data_rd1_en_d2 <= bank3_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_data_rd0_en_d1: 0 } do
    bank3_ram1_data_rd0_en_d1 <= bank3_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_data_rd0_en_d2: 0 } do
    bank3_ram1_data_rd0_en_d2 <= bank3_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_data_rd1_en_d1: 0 } do
    bank3_ram1_data_rd1_en_d1 <= bank3_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_data_rd1_en_d2: 0 } do
    bank3_ram1_data_rd1_en_d2 <= bank3_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_data_rd0_en_d1: 0 } do
    bank4_ram0_data_rd0_en_d1 <= bank4_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_data_rd0_en_d2: 0 } do
    bank4_ram0_data_rd0_en_d2 <= bank4_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_data_rd1_en_d1: 0 } do
    bank4_ram0_data_rd1_en_d1 <= bank4_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_data_rd1_en_d2: 0 } do
    bank4_ram0_data_rd1_en_d2 <= bank4_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_data_rd0_en_d1: 0 } do
    bank4_ram1_data_rd0_en_d1 <= bank4_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_data_rd0_en_d2: 0 } do
    bank4_ram1_data_rd0_en_d2 <= bank4_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_data_rd1_en_d1: 0 } do
    bank4_ram1_data_rd1_en_d1 <= bank4_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_data_rd1_en_d2: 0 } do
    bank4_ram1_data_rd1_en_d2 <= bank4_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_data_rd0_en_d1: 0 } do
    bank5_ram0_data_rd0_en_d1 <= bank5_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_data_rd0_en_d2: 0 } do
    bank5_ram0_data_rd0_en_d2 <= bank5_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_data_rd1_en_d1: 0 } do
    bank5_ram0_data_rd1_en_d1 <= bank5_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_data_rd1_en_d2: 0 } do
    bank5_ram0_data_rd1_en_d2 <= bank5_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_data_rd0_en_d1: 0 } do
    bank5_ram1_data_rd0_en_d1 <= bank5_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_data_rd0_en_d2: 0 } do
    bank5_ram1_data_rd0_en_d2 <= bank5_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_data_rd1_en_d1: 0 } do
    bank5_ram1_data_rd1_en_d1 <= bank5_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_data_rd1_en_d2: 0 } do
    bank5_ram1_data_rd1_en_d2 <= bank5_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_data_rd0_en_d1: 0 } do
    bank6_ram0_data_rd0_en_d1 <= bank6_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_data_rd0_en_d2: 0 } do
    bank6_ram0_data_rd0_en_d2 <= bank6_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_data_rd1_en_d1: 0 } do
    bank6_ram0_data_rd1_en_d1 <= bank6_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_data_rd1_en_d2: 0 } do
    bank6_ram0_data_rd1_en_d2 <= bank6_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_data_rd0_en_d1: 0 } do
    bank6_ram1_data_rd0_en_d1 <= bank6_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_data_rd0_en_d2: 0 } do
    bank6_ram1_data_rd0_en_d2 <= bank6_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_data_rd1_en_d1: 0 } do
    bank6_ram1_data_rd1_en_d1 <= bank6_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_data_rd1_en_d2: 0 } do
    bank6_ram1_data_rd1_en_d2 <= bank6_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_data_rd0_en_d1: 0 } do
    bank7_ram0_data_rd0_en_d1 <= bank7_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_data_rd0_en_d2: 0 } do
    bank7_ram0_data_rd0_en_d2 <= bank7_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_data_rd1_en_d1: 0 } do
    bank7_ram0_data_rd1_en_d1 <= bank7_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_data_rd1_en_d2: 0 } do
    bank7_ram0_data_rd1_en_d2 <= bank7_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_data_rd0_en_d1: 0 } do
    bank7_ram1_data_rd0_en_d1 <= bank7_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_data_rd0_en_d2: 0 } do
    bank7_ram1_data_rd0_en_d2 <= bank7_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_data_rd1_en_d1: 0 } do
    bank7_ram1_data_rd1_en_d1 <= bank7_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_data_rd1_en_d2: 0 } do
    bank7_ram1_data_rd1_en_d2 <= bank7_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_data_rd0_en_d1: 0 } do
    bank8_ram0_data_rd0_en_d1 <= bank8_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_data_rd0_en_d2: 0 } do
    bank8_ram0_data_rd0_en_d2 <= bank8_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_data_rd1_en_d1: 0 } do
    bank8_ram0_data_rd1_en_d1 <= bank8_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_data_rd1_en_d2: 0 } do
    bank8_ram0_data_rd1_en_d2 <= bank8_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_data_rd0_en_d1: 0 } do
    bank8_ram1_data_rd0_en_d1 <= bank8_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_data_rd0_en_d2: 0 } do
    bank8_ram1_data_rd0_en_d2 <= bank8_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_data_rd1_en_d1: 0 } do
    bank8_ram1_data_rd1_en_d1 <= bank8_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_data_rd1_en_d2: 0 } do
    bank8_ram1_data_rd1_en_d2 <= bank8_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_data_rd0_en_d1: 0 } do
    bank9_ram0_data_rd0_en_d1 <= bank9_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_data_rd0_en_d2: 0 } do
    bank9_ram0_data_rd0_en_d2 <= bank9_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_data_rd1_en_d1: 0 } do
    bank9_ram0_data_rd1_en_d1 <= bank9_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_data_rd1_en_d2: 0 } do
    bank9_ram0_data_rd1_en_d2 <= bank9_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_data_rd0_en_d1: 0 } do
    bank9_ram1_data_rd0_en_d1 <= bank9_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_data_rd0_en_d2: 0 } do
    bank9_ram1_data_rd0_en_d2 <= bank9_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_data_rd1_en_d1: 0 } do
    bank9_ram1_data_rd1_en_d1 <= bank9_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_data_rd1_en_d2: 0 } do
    bank9_ram1_data_rd1_en_d2 <= bank9_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_data_rd0_en_d1: 0 } do
    bank10_ram0_data_rd0_en_d1 <= bank10_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_data_rd0_en_d2: 0 } do
    bank10_ram0_data_rd0_en_d2 <= bank10_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_data_rd1_en_d1: 0 } do
    bank10_ram0_data_rd1_en_d1 <= bank10_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_data_rd1_en_d2: 0 } do
    bank10_ram0_data_rd1_en_d2 <= bank10_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_data_rd0_en_d1: 0 } do
    bank10_ram1_data_rd0_en_d1 <= bank10_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_data_rd0_en_d2: 0 } do
    bank10_ram1_data_rd0_en_d2 <= bank10_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_data_rd1_en_d1: 0 } do
    bank10_ram1_data_rd1_en_d1 <= bank10_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_data_rd1_en_d2: 0 } do
    bank10_ram1_data_rd1_en_d2 <= bank10_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_data_rd0_en_d1: 0 } do
    bank11_ram0_data_rd0_en_d1 <= bank11_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_data_rd0_en_d2: 0 } do
    bank11_ram0_data_rd0_en_d2 <= bank11_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_data_rd1_en_d1: 0 } do
    bank11_ram0_data_rd1_en_d1 <= bank11_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_data_rd1_en_d2: 0 } do
    bank11_ram0_data_rd1_en_d2 <= bank11_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_data_rd0_en_d1: 0 } do
    bank11_ram1_data_rd0_en_d1 <= bank11_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_data_rd0_en_d2: 0 } do
    bank11_ram1_data_rd0_en_d2 <= bank11_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_data_rd1_en_d1: 0 } do
    bank11_ram1_data_rd1_en_d1 <= bank11_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_data_rd1_en_d2: 0 } do
    bank11_ram1_data_rd1_en_d2 <= bank11_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_data_rd0_en_d1: 0 } do
    bank12_ram0_data_rd0_en_d1 <= bank12_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_data_rd0_en_d2: 0 } do
    bank12_ram0_data_rd0_en_d2 <= bank12_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_data_rd1_en_d1: 0 } do
    bank12_ram0_data_rd1_en_d1 <= bank12_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_data_rd1_en_d2: 0 } do
    bank12_ram0_data_rd1_en_d2 <= bank12_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_data_rd0_en_d1: 0 } do
    bank12_ram1_data_rd0_en_d1 <= bank12_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_data_rd0_en_d2: 0 } do
    bank12_ram1_data_rd0_en_d2 <= bank12_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_data_rd1_en_d1: 0 } do
    bank12_ram1_data_rd1_en_d1 <= bank12_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_data_rd1_en_d2: 0 } do
    bank12_ram1_data_rd1_en_d2 <= bank12_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_data_rd0_en_d1: 0 } do
    bank13_ram0_data_rd0_en_d1 <= bank13_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_data_rd0_en_d2: 0 } do
    bank13_ram0_data_rd0_en_d2 <= bank13_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_data_rd1_en_d1: 0 } do
    bank13_ram0_data_rd1_en_d1 <= bank13_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_data_rd1_en_d2: 0 } do
    bank13_ram0_data_rd1_en_d2 <= bank13_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_data_rd0_en_d1: 0 } do
    bank13_ram1_data_rd0_en_d1 <= bank13_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_data_rd0_en_d2: 0 } do
    bank13_ram1_data_rd0_en_d2 <= bank13_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_data_rd1_en_d1: 0 } do
    bank13_ram1_data_rd1_en_d1 <= bank13_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_data_rd1_en_d2: 0 } do
    bank13_ram1_data_rd1_en_d2 <= bank13_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_data_rd0_en_d1: 0 } do
    bank14_ram0_data_rd0_en_d1 <= bank14_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_data_rd0_en_d2: 0 } do
    bank14_ram0_data_rd0_en_d2 <= bank14_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_data_rd1_en_d1: 0 } do
    bank14_ram0_data_rd1_en_d1 <= bank14_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_data_rd1_en_d2: 0 } do
    bank14_ram0_data_rd1_en_d2 <= bank14_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_data_rd0_en_d1: 0 } do
    bank14_ram1_data_rd0_en_d1 <= bank14_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_data_rd0_en_d2: 0 } do
    bank14_ram1_data_rd0_en_d2 <= bank14_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_data_rd1_en_d1: 0 } do
    bank14_ram1_data_rd1_en_d1 <= bank14_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_data_rd1_en_d2: 0 } do
    bank14_ram1_data_rd1_en_d2 <= bank14_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_data_rd0_en_d1: 0 } do
    bank15_ram0_data_rd0_en_d1 <= bank15_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_data_rd0_en_d2: 0 } do
    bank15_ram0_data_rd0_en_d2 <= bank15_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_data_rd1_en_d1: 0 } do
    bank15_ram0_data_rd1_en_d1 <= bank15_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_data_rd1_en_d2: 0 } do
    bank15_ram0_data_rd1_en_d2 <= bank15_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_data_rd0_en_d1: 0 } do
    bank15_ram1_data_rd0_en_d1 <= bank15_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_data_rd0_en_d2: 0 } do
    bank15_ram1_data_rd0_en_d2 <= bank15_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_data_rd1_en_d1: 0 } do
    bank15_ram1_data_rd1_en_d1 <= bank15_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_data_rd1_en_d2: 0 } do
    bank15_ram1_data_rd1_en_d2 <= bank15_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_data_rd0_en_d1: 0 } do
    bank16_ram0_data_rd0_en_d1 <= bank16_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_data_rd0_en_d2: 0 } do
    bank16_ram0_data_rd0_en_d2 <= bank16_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_data_rd1_en_d1: 0 } do
    bank16_ram0_data_rd1_en_d1 <= bank16_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_data_rd1_en_d2: 0 } do
    bank16_ram0_data_rd1_en_d2 <= bank16_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_data_rd0_en_d1: 0 } do
    bank16_ram1_data_rd0_en_d1 <= bank16_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_data_rd0_en_d2: 0 } do
    bank16_ram1_data_rd0_en_d2 <= bank16_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_data_rd1_en_d1: 0 } do
    bank16_ram1_data_rd1_en_d1 <= bank16_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_data_rd1_en_d2: 0 } do
    bank16_ram1_data_rd1_en_d2 <= bank16_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_data_rd0_en_d1: 0 } do
    bank17_ram0_data_rd0_en_d1 <= bank17_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_data_rd0_en_d2: 0 } do
    bank17_ram0_data_rd0_en_d2 <= bank17_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_data_rd1_en_d1: 0 } do
    bank17_ram0_data_rd1_en_d1 <= bank17_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_data_rd1_en_d2: 0 } do
    bank17_ram0_data_rd1_en_d2 <= bank17_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_data_rd0_en_d1: 0 } do
    bank17_ram1_data_rd0_en_d1 <= bank17_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_data_rd0_en_d2: 0 } do
    bank17_ram1_data_rd0_en_d2 <= bank17_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_data_rd1_en_d1: 0 } do
    bank17_ram1_data_rd1_en_d1 <= bank17_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_data_rd1_en_d2: 0 } do
    bank17_ram1_data_rd1_en_d2 <= bank17_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_data_rd0_en_d1: 0 } do
    bank18_ram0_data_rd0_en_d1 <= bank18_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_data_rd0_en_d2: 0 } do
    bank18_ram0_data_rd0_en_d2 <= bank18_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_data_rd1_en_d1: 0 } do
    bank18_ram0_data_rd1_en_d1 <= bank18_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_data_rd1_en_d2: 0 } do
    bank18_ram0_data_rd1_en_d2 <= bank18_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_data_rd0_en_d1: 0 } do
    bank18_ram1_data_rd0_en_d1 <= bank18_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_data_rd0_en_d2: 0 } do
    bank18_ram1_data_rd0_en_d2 <= bank18_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_data_rd1_en_d1: 0 } do
    bank18_ram1_data_rd1_en_d1 <= bank18_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_data_rd1_en_d2: 0 } do
    bank18_ram1_data_rd1_en_d2 <= bank18_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_data_rd0_en_d1: 0 } do
    bank19_ram0_data_rd0_en_d1 <= bank19_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_data_rd0_en_d2: 0 } do
    bank19_ram0_data_rd0_en_d2 <= bank19_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_data_rd1_en_d1: 0 } do
    bank19_ram0_data_rd1_en_d1 <= bank19_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_data_rd1_en_d2: 0 } do
    bank19_ram0_data_rd1_en_d2 <= bank19_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_data_rd0_en_d1: 0 } do
    bank19_ram1_data_rd0_en_d1 <= bank19_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_data_rd0_en_d2: 0 } do
    bank19_ram1_data_rd0_en_d2 <= bank19_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_data_rd1_en_d1: 0 } do
    bank19_ram1_data_rd1_en_d1 <= bank19_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_data_rd1_en_d2: 0 } do
    bank19_ram1_data_rd1_en_d2 <= bank19_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_data_rd0_en_d1: 0 } do
    bank20_ram0_data_rd0_en_d1 <= bank20_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_data_rd0_en_d2: 0 } do
    bank20_ram0_data_rd0_en_d2 <= bank20_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_data_rd1_en_d1: 0 } do
    bank20_ram0_data_rd1_en_d1 <= bank20_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_data_rd1_en_d2: 0 } do
    bank20_ram0_data_rd1_en_d2 <= bank20_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_data_rd0_en_d1: 0 } do
    bank20_ram1_data_rd0_en_d1 <= bank20_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_data_rd0_en_d2: 0 } do
    bank20_ram1_data_rd0_en_d2 <= bank20_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_data_rd1_en_d1: 0 } do
    bank20_ram1_data_rd1_en_d1 <= bank20_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_data_rd1_en_d2: 0 } do
    bank20_ram1_data_rd1_en_d2 <= bank20_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_data_rd0_en_d1: 0 } do
    bank21_ram0_data_rd0_en_d1 <= bank21_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_data_rd0_en_d2: 0 } do
    bank21_ram0_data_rd0_en_d2 <= bank21_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_data_rd1_en_d1: 0 } do
    bank21_ram0_data_rd1_en_d1 <= bank21_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_data_rd1_en_d2: 0 } do
    bank21_ram0_data_rd1_en_d2 <= bank21_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_data_rd0_en_d1: 0 } do
    bank21_ram1_data_rd0_en_d1 <= bank21_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_data_rd0_en_d2: 0 } do
    bank21_ram1_data_rd0_en_d2 <= bank21_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_data_rd1_en_d1: 0 } do
    bank21_ram1_data_rd1_en_d1 <= bank21_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_data_rd1_en_d2: 0 } do
    bank21_ram1_data_rd1_en_d2 <= bank21_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_data_rd0_en_d1: 0 } do
    bank22_ram0_data_rd0_en_d1 <= bank22_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_data_rd0_en_d2: 0 } do
    bank22_ram0_data_rd0_en_d2 <= bank22_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_data_rd1_en_d1: 0 } do
    bank22_ram0_data_rd1_en_d1 <= bank22_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_data_rd1_en_d2: 0 } do
    bank22_ram0_data_rd1_en_d2 <= bank22_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_data_rd0_en_d1: 0 } do
    bank22_ram1_data_rd0_en_d1 <= bank22_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_data_rd0_en_d2: 0 } do
    bank22_ram1_data_rd0_en_d2 <= bank22_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_data_rd1_en_d1: 0 } do
    bank22_ram1_data_rd1_en_d1 <= bank22_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_data_rd1_en_d2: 0 } do
    bank22_ram1_data_rd1_en_d2 <= bank22_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_data_rd0_en_d1: 0 } do
    bank23_ram0_data_rd0_en_d1 <= bank23_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_data_rd0_en_d2: 0 } do
    bank23_ram0_data_rd0_en_d2 <= bank23_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_data_rd1_en_d1: 0 } do
    bank23_ram0_data_rd1_en_d1 <= bank23_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_data_rd1_en_d2: 0 } do
    bank23_ram0_data_rd1_en_d2 <= bank23_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_data_rd0_en_d1: 0 } do
    bank23_ram1_data_rd0_en_d1 <= bank23_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_data_rd0_en_d2: 0 } do
    bank23_ram1_data_rd0_en_d2 <= bank23_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_data_rd1_en_d1: 0 } do
    bank23_ram1_data_rd1_en_d1 <= bank23_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_data_rd1_en_d2: 0 } do
    bank23_ram1_data_rd1_en_d2 <= bank23_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_data_rd0_en_d1: 0 } do
    bank24_ram0_data_rd0_en_d1 <= bank24_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_data_rd0_en_d2: 0 } do
    bank24_ram0_data_rd0_en_d2 <= bank24_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_data_rd1_en_d1: 0 } do
    bank24_ram0_data_rd1_en_d1 <= bank24_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_data_rd1_en_d2: 0 } do
    bank24_ram0_data_rd1_en_d2 <= bank24_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_data_rd0_en_d1: 0 } do
    bank24_ram1_data_rd0_en_d1 <= bank24_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_data_rd0_en_d2: 0 } do
    bank24_ram1_data_rd0_en_d2 <= bank24_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_data_rd1_en_d1: 0 } do
    bank24_ram1_data_rd1_en_d1 <= bank24_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_data_rd1_en_d2: 0 } do
    bank24_ram1_data_rd1_en_d2 <= bank24_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_data_rd0_en_d1: 0 } do
    bank25_ram0_data_rd0_en_d1 <= bank25_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_data_rd0_en_d2: 0 } do
    bank25_ram0_data_rd0_en_d2 <= bank25_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_data_rd1_en_d1: 0 } do
    bank25_ram0_data_rd1_en_d1 <= bank25_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_data_rd1_en_d2: 0 } do
    bank25_ram0_data_rd1_en_d2 <= bank25_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_data_rd0_en_d1: 0 } do
    bank25_ram1_data_rd0_en_d1 <= bank25_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_data_rd0_en_d2: 0 } do
    bank25_ram1_data_rd0_en_d2 <= bank25_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_data_rd1_en_d1: 0 } do
    bank25_ram1_data_rd1_en_d1 <= bank25_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_data_rd1_en_d2: 0 } do
    bank25_ram1_data_rd1_en_d2 <= bank25_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_data_rd0_en_d1: 0 } do
    bank26_ram0_data_rd0_en_d1 <= bank26_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_data_rd0_en_d2: 0 } do
    bank26_ram0_data_rd0_en_d2 <= bank26_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_data_rd1_en_d1: 0 } do
    bank26_ram0_data_rd1_en_d1 <= bank26_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_data_rd1_en_d2: 0 } do
    bank26_ram0_data_rd1_en_d2 <= bank26_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_data_rd0_en_d1: 0 } do
    bank26_ram1_data_rd0_en_d1 <= bank26_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_data_rd0_en_d2: 0 } do
    bank26_ram1_data_rd0_en_d2 <= bank26_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_data_rd1_en_d1: 0 } do
    bank26_ram1_data_rd1_en_d1 <= bank26_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_data_rd1_en_d2: 0 } do
    bank26_ram1_data_rd1_en_d2 <= bank26_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_data_rd0_en_d1: 0 } do
    bank27_ram0_data_rd0_en_d1 <= bank27_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_data_rd0_en_d2: 0 } do
    bank27_ram0_data_rd0_en_d2 <= bank27_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_data_rd1_en_d1: 0 } do
    bank27_ram0_data_rd1_en_d1 <= bank27_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_data_rd1_en_d2: 0 } do
    bank27_ram0_data_rd1_en_d2 <= bank27_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_data_rd0_en_d1: 0 } do
    bank27_ram1_data_rd0_en_d1 <= bank27_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_data_rd0_en_d2: 0 } do
    bank27_ram1_data_rd0_en_d2 <= bank27_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_data_rd1_en_d1: 0 } do
    bank27_ram1_data_rd1_en_d1 <= bank27_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_data_rd1_en_d2: 0 } do
    bank27_ram1_data_rd1_en_d2 <= bank27_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_data_rd0_en_d1: 0 } do
    bank28_ram0_data_rd0_en_d1 <= bank28_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_data_rd0_en_d2: 0 } do
    bank28_ram0_data_rd0_en_d2 <= bank28_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_data_rd1_en_d1: 0 } do
    bank28_ram0_data_rd1_en_d1 <= bank28_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_data_rd1_en_d2: 0 } do
    bank28_ram0_data_rd1_en_d2 <= bank28_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_data_rd0_en_d1: 0 } do
    bank28_ram1_data_rd0_en_d1 <= bank28_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_data_rd0_en_d2: 0 } do
    bank28_ram1_data_rd0_en_d2 <= bank28_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_data_rd1_en_d1: 0 } do
    bank28_ram1_data_rd1_en_d1 <= bank28_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_data_rd1_en_d2: 0 } do
    bank28_ram1_data_rd1_en_d2 <= bank28_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_data_rd0_en_d1: 0 } do
    bank29_ram0_data_rd0_en_d1 <= bank29_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_data_rd0_en_d2: 0 } do
    bank29_ram0_data_rd0_en_d2 <= bank29_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_data_rd1_en_d1: 0 } do
    bank29_ram0_data_rd1_en_d1 <= bank29_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_data_rd1_en_d2: 0 } do
    bank29_ram0_data_rd1_en_d2 <= bank29_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_data_rd0_en_d1: 0 } do
    bank29_ram1_data_rd0_en_d1 <= bank29_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_data_rd0_en_d2: 0 } do
    bank29_ram1_data_rd0_en_d2 <= bank29_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_data_rd1_en_d1: 0 } do
    bank29_ram1_data_rd1_en_d1 <= bank29_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_data_rd1_en_d2: 0 } do
    bank29_ram1_data_rd1_en_d2 <= bank29_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_data_rd0_en_d1: 0 } do
    bank30_ram0_data_rd0_en_d1 <= bank30_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_data_rd0_en_d2: 0 } do
    bank30_ram0_data_rd0_en_d2 <= bank30_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_data_rd1_en_d1: 0 } do
    bank30_ram0_data_rd1_en_d1 <= bank30_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_data_rd1_en_d2: 0 } do
    bank30_ram0_data_rd1_en_d2 <= bank30_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_data_rd0_en_d1: 0 } do
    bank30_ram1_data_rd0_en_d1 <= bank30_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_data_rd0_en_d2: 0 } do
    bank30_ram1_data_rd0_en_d2 <= bank30_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_data_rd1_en_d1: 0 } do
    bank30_ram1_data_rd1_en_d1 <= bank30_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_data_rd1_en_d2: 0 } do
    bank30_ram1_data_rd1_en_d2 <= bank30_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_data_rd0_en_d1: 0 } do
    bank31_ram0_data_rd0_en_d1 <= bank31_ram0_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_data_rd0_en_d2: 0 } do
    bank31_ram0_data_rd0_en_d2 <= bank31_ram0_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_data_rd1_en_d1: 0 } do
    bank31_ram0_data_rd1_en_d1 <= bank31_ram0_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_data_rd1_en_d2: 0 } do
    bank31_ram0_data_rd1_en_d2 <= bank31_ram0_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_data_rd0_en_d1: 0 } do
    bank31_ram1_data_rd0_en_d1 <= bank31_ram1_data_rd0_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_data_rd0_en_d2: 0 } do
    bank31_ram1_data_rd0_en_d2 <= bank31_ram1_data_rd0_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_data_rd1_en_d1: 0 } do
    bank31_ram1_data_rd1_en_d1 <= bank31_ram1_data_rd1_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_data_rd1_en_d2: 0 } do
    bank31_ram1_data_rd1_en_d2 <= bank31_ram1_data_rd1_en_d1
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_valid_w_d1 <= sc2buf_dat_rd_valid_w
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_valid_w_d2 <= sc2buf_dat_rd_valid_w_d1
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_valid_w_d3 <= sc2buf_dat_rd_valid_w_d2
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_valid_w_d4 <= sc2buf_dat_rd_valid_w_d3
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_shift_d1 <= sc2buf_dat_rd_shift
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_shift_d2 <= sc2buf_dat_rd_shift_d1
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_shift_d3 <= sc2buf_dat_rd_shift_d2
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_shift_d4 <= sc2buf_dat_rd_shift_d3
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_dat_rd_shift_d5 <= sc2buf_dat_rd_shift_d4
  end

  sequential clock: :nvdla_core_clk do
    l1group0_data_rd0_data <= bank0_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group0_data_rd1_data <= bank0_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group1_data_rd0_data <= bank1_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group1_data_rd1_data <= bank1_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group2_data_rd0_data <= bank2_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group2_data_rd1_data <= bank2_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group3_data_rd0_data <= bank3_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group3_data_rd1_data <= bank3_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group4_data_rd0_data <= bank4_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group4_data_rd1_data <= bank4_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group5_data_rd0_data <= bank5_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group5_data_rd1_data <= bank5_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group6_data_rd0_data <= bank6_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group6_data_rd1_data <= bank6_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group7_data_rd0_data <= bank7_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group7_data_rd1_data <= bank7_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group8_data_rd0_data <= bank8_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group8_data_rd1_data <= bank8_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group9_data_rd0_data <= bank9_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group9_data_rd1_data <= bank9_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group10_data_rd0_data <= bank10_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group10_data_rd1_data <= bank10_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group11_data_rd0_data <= bank11_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group11_data_rd1_data <= bank11_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group12_data_rd0_data <= bank12_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group12_data_rd1_data <= bank12_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group13_data_rd0_data <= bank13_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group13_data_rd1_data <= bank13_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group14_data_rd0_data <= bank14_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group14_data_rd1_data <= bank14_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group15_data_rd0_data <= bank15_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group15_data_rd1_data <= bank15_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group16_data_rd0_data <= bank16_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group16_data_rd1_data <= bank16_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group17_data_rd0_data <= bank17_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group17_data_rd1_data <= bank17_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group18_data_rd0_data <= bank18_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group18_data_rd1_data <= bank18_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group19_data_rd0_data <= bank19_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group19_data_rd1_data <= bank19_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group20_data_rd0_data <= bank20_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group20_data_rd1_data <= bank20_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group21_data_rd0_data <= bank21_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group21_data_rd1_data <= bank21_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group22_data_rd0_data <= bank22_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group22_data_rd1_data <= bank22_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group23_data_rd0_data <= bank23_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group23_data_rd1_data <= bank23_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group24_data_rd0_data <= bank24_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group24_data_rd1_data <= bank24_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group25_data_rd0_data <= bank25_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group25_data_rd1_data <= bank25_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group26_data_rd0_data <= bank26_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group26_data_rd1_data <= bank26_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group27_data_rd0_data <= bank27_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group27_data_rd1_data <= bank27_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group28_data_rd0_data <= bank28_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group28_data_rd1_data <= bank28_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group29_data_rd0_data <= bank29_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group29_data_rd1_data <= bank29_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group30_data_rd0_data <= bank30_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group30_data_rd1_data <= bank30_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l1group31_data_rd0_data <= bank31_data_rd0_data
  end

  sequential clock: :nvdla_core_clk do
    l1group31_data_rd1_data <= bank31_data_rd1_data
  end

  sequential clock: :nvdla_core_clk do
    l2group0_data_rd0_data <= l2group0_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group0_data_rd1_data <= l2group0_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group1_data_rd0_data <= l2group1_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group1_data_rd1_data <= l2group1_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group2_data_rd0_data <= l2group2_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group2_data_rd1_data <= l2group2_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group3_data_rd0_data <= l2group3_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group3_data_rd1_data <= l2group3_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group4_data_rd0_data <= l2group4_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group4_data_rd1_data <= l2group4_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group5_data_rd0_data <= l2group5_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group5_data_rd1_data <= l2group5_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group6_data_rd0_data <= l2group6_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group6_data_rd1_data <= l2group6_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group7_data_rd0_data <= l2group7_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group7_data_rd1_data <= l2group7_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group0_data_rd0_data <= l3group0_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group0_data_rd1_data <= l3group0_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group1_data_rd0_data <= l3group1_data_rd0_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group1_data_rd1_data <= l3group1_data_rd1_data_w
  end

  sequential clock: :nvdla_core_clk do
    l4group_data_rd_data <= l4group_data_rd_data_w[63..0]
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_wt_rd_en_d1: 0 } do
    bank0_ram0_wt_rd_en_d1 <= bank0_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_wt_rd_en_d2: 0 } do
    bank0_ram0_wt_rd_en_d2 <= bank0_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_wt_rd_en_d1: 0 } do
    bank0_ram1_wt_rd_en_d1 <= bank0_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_wt_rd_en_d2: 0 } do
    bank0_ram1_wt_rd_en_d2 <= bank0_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_wt_rd_en_d1: 0 } do
    bank1_ram0_wt_rd_en_d1 <= bank1_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_wt_rd_en_d2: 0 } do
    bank1_ram0_wt_rd_en_d2 <= bank1_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_wt_rd_en_d1: 0 } do
    bank1_ram1_wt_rd_en_d1 <= bank1_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_wt_rd_en_d2: 0 } do
    bank1_ram1_wt_rd_en_d2 <= bank1_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_wt_rd_en_d1: 0 } do
    bank2_ram0_wt_rd_en_d1 <= bank2_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_wt_rd_en_d2: 0 } do
    bank2_ram0_wt_rd_en_d2 <= bank2_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_wt_rd_en_d1: 0 } do
    bank2_ram1_wt_rd_en_d1 <= bank2_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_wt_rd_en_d2: 0 } do
    bank2_ram1_wt_rd_en_d2 <= bank2_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_wt_rd_en_d1: 0 } do
    bank3_ram0_wt_rd_en_d1 <= bank3_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_wt_rd_en_d2: 0 } do
    bank3_ram0_wt_rd_en_d2 <= bank3_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_wt_rd_en_d1: 0 } do
    bank3_ram1_wt_rd_en_d1 <= bank3_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_wt_rd_en_d2: 0 } do
    bank3_ram1_wt_rd_en_d2 <= bank3_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_wt_rd_en_d1: 0 } do
    bank4_ram0_wt_rd_en_d1 <= bank4_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_wt_rd_en_d2: 0 } do
    bank4_ram0_wt_rd_en_d2 <= bank4_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_wt_rd_en_d1: 0 } do
    bank4_ram1_wt_rd_en_d1 <= bank4_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_wt_rd_en_d2: 0 } do
    bank4_ram1_wt_rd_en_d2 <= bank4_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_wt_rd_en_d1: 0 } do
    bank5_ram0_wt_rd_en_d1 <= bank5_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_wt_rd_en_d2: 0 } do
    bank5_ram0_wt_rd_en_d2 <= bank5_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_wt_rd_en_d1: 0 } do
    bank5_ram1_wt_rd_en_d1 <= bank5_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_wt_rd_en_d2: 0 } do
    bank5_ram1_wt_rd_en_d2 <= bank5_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_wt_rd_en_d1: 0 } do
    bank6_ram0_wt_rd_en_d1 <= bank6_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_wt_rd_en_d2: 0 } do
    bank6_ram0_wt_rd_en_d2 <= bank6_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_wt_rd_en_d1: 0 } do
    bank6_ram1_wt_rd_en_d1 <= bank6_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_wt_rd_en_d2: 0 } do
    bank6_ram1_wt_rd_en_d2 <= bank6_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_wt_rd_en_d1: 0 } do
    bank7_ram0_wt_rd_en_d1 <= bank7_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_wt_rd_en_d2: 0 } do
    bank7_ram0_wt_rd_en_d2 <= bank7_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_wt_rd_en_d1: 0 } do
    bank7_ram1_wt_rd_en_d1 <= bank7_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_wt_rd_en_d2: 0 } do
    bank7_ram1_wt_rd_en_d2 <= bank7_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_wt_rd_en_d1: 0 } do
    bank8_ram0_wt_rd_en_d1 <= bank8_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_wt_rd_en_d2: 0 } do
    bank8_ram0_wt_rd_en_d2 <= bank8_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_wt_rd_en_d1: 0 } do
    bank8_ram1_wt_rd_en_d1 <= bank8_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_wt_rd_en_d2: 0 } do
    bank8_ram1_wt_rd_en_d2 <= bank8_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_wt_rd_en_d1: 0 } do
    bank9_ram0_wt_rd_en_d1 <= bank9_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_wt_rd_en_d2: 0 } do
    bank9_ram0_wt_rd_en_d2 <= bank9_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_wt_rd_en_d1: 0 } do
    bank9_ram1_wt_rd_en_d1 <= bank9_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_wt_rd_en_d2: 0 } do
    bank9_ram1_wt_rd_en_d2 <= bank9_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_wt_rd_en_d1: 0 } do
    bank10_ram0_wt_rd_en_d1 <= bank10_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_wt_rd_en_d2: 0 } do
    bank10_ram0_wt_rd_en_d2 <= bank10_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_wt_rd_en_d1: 0 } do
    bank10_ram1_wt_rd_en_d1 <= bank10_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_wt_rd_en_d2: 0 } do
    bank10_ram1_wt_rd_en_d2 <= bank10_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_wt_rd_en_d1: 0 } do
    bank11_ram0_wt_rd_en_d1 <= bank11_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_wt_rd_en_d2: 0 } do
    bank11_ram0_wt_rd_en_d2 <= bank11_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_wt_rd_en_d1: 0 } do
    bank11_ram1_wt_rd_en_d1 <= bank11_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_wt_rd_en_d2: 0 } do
    bank11_ram1_wt_rd_en_d2 <= bank11_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_wt_rd_en_d1: 0 } do
    bank12_ram0_wt_rd_en_d1 <= bank12_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_wt_rd_en_d2: 0 } do
    bank12_ram0_wt_rd_en_d2 <= bank12_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_wt_rd_en_d1: 0 } do
    bank12_ram1_wt_rd_en_d1 <= bank12_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_wt_rd_en_d2: 0 } do
    bank12_ram1_wt_rd_en_d2 <= bank12_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_wt_rd_en_d1: 0 } do
    bank13_ram0_wt_rd_en_d1 <= bank13_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_wt_rd_en_d2: 0 } do
    bank13_ram0_wt_rd_en_d2 <= bank13_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_wt_rd_en_d1: 0 } do
    bank13_ram1_wt_rd_en_d1 <= bank13_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_wt_rd_en_d2: 0 } do
    bank13_ram1_wt_rd_en_d2 <= bank13_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_wt_rd_en_d1: 0 } do
    bank14_ram0_wt_rd_en_d1 <= bank14_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_wt_rd_en_d2: 0 } do
    bank14_ram0_wt_rd_en_d2 <= bank14_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_wt_rd_en_d1: 0 } do
    bank14_ram1_wt_rd_en_d1 <= bank14_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_wt_rd_en_d2: 0 } do
    bank14_ram1_wt_rd_en_d2 <= bank14_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_wt_rd_en_d1: 0 } do
    bank15_ram0_wt_rd_en_d1 <= bank15_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_wt_rd_en_d2: 0 } do
    bank15_ram0_wt_rd_en_d2 <= bank15_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_wt_rd_en_d1: 0 } do
    bank15_ram1_wt_rd_en_d1 <= bank15_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_wt_rd_en_d2: 0 } do
    bank15_ram1_wt_rd_en_d2 <= bank15_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_wt_rd_en_d1: 0 } do
    bank16_ram0_wt_rd_en_d1 <= bank16_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_wt_rd_en_d2: 0 } do
    bank16_ram0_wt_rd_en_d2 <= bank16_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_wt_rd_en_d1: 0 } do
    bank16_ram1_wt_rd_en_d1 <= bank16_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_wt_rd_en_d2: 0 } do
    bank16_ram1_wt_rd_en_d2 <= bank16_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_wt_rd_en_d1: 0 } do
    bank17_ram0_wt_rd_en_d1 <= bank17_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_wt_rd_en_d2: 0 } do
    bank17_ram0_wt_rd_en_d2 <= bank17_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_wt_rd_en_d1: 0 } do
    bank17_ram1_wt_rd_en_d1 <= bank17_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_wt_rd_en_d2: 0 } do
    bank17_ram1_wt_rd_en_d2 <= bank17_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_wt_rd_en_d1: 0 } do
    bank18_ram0_wt_rd_en_d1 <= bank18_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_wt_rd_en_d2: 0 } do
    bank18_ram0_wt_rd_en_d2 <= bank18_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_wt_rd_en_d1: 0 } do
    bank18_ram1_wt_rd_en_d1 <= bank18_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_wt_rd_en_d2: 0 } do
    bank18_ram1_wt_rd_en_d2 <= bank18_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_wt_rd_en_d1: 0 } do
    bank19_ram0_wt_rd_en_d1 <= bank19_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_wt_rd_en_d2: 0 } do
    bank19_ram0_wt_rd_en_d2 <= bank19_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_wt_rd_en_d1: 0 } do
    bank19_ram1_wt_rd_en_d1 <= bank19_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_wt_rd_en_d2: 0 } do
    bank19_ram1_wt_rd_en_d2 <= bank19_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_wt_rd_en_d1: 0 } do
    bank20_ram0_wt_rd_en_d1 <= bank20_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_wt_rd_en_d2: 0 } do
    bank20_ram0_wt_rd_en_d2 <= bank20_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_wt_rd_en_d1: 0 } do
    bank20_ram1_wt_rd_en_d1 <= bank20_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_wt_rd_en_d2: 0 } do
    bank20_ram1_wt_rd_en_d2 <= bank20_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_wt_rd_en_d1: 0 } do
    bank21_ram0_wt_rd_en_d1 <= bank21_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_wt_rd_en_d2: 0 } do
    bank21_ram0_wt_rd_en_d2 <= bank21_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_wt_rd_en_d1: 0 } do
    bank21_ram1_wt_rd_en_d1 <= bank21_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_wt_rd_en_d2: 0 } do
    bank21_ram1_wt_rd_en_d2 <= bank21_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_wt_rd_en_d1: 0 } do
    bank22_ram0_wt_rd_en_d1 <= bank22_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_wt_rd_en_d2: 0 } do
    bank22_ram0_wt_rd_en_d2 <= bank22_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_wt_rd_en_d1: 0 } do
    bank22_ram1_wt_rd_en_d1 <= bank22_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_wt_rd_en_d2: 0 } do
    bank22_ram1_wt_rd_en_d2 <= bank22_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_wt_rd_en_d1: 0 } do
    bank23_ram0_wt_rd_en_d1 <= bank23_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_wt_rd_en_d2: 0 } do
    bank23_ram0_wt_rd_en_d2 <= bank23_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_wt_rd_en_d1: 0 } do
    bank23_ram1_wt_rd_en_d1 <= bank23_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_wt_rd_en_d2: 0 } do
    bank23_ram1_wt_rd_en_d2 <= bank23_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_wt_rd_en_d1: 0 } do
    bank24_ram0_wt_rd_en_d1 <= bank24_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_wt_rd_en_d2: 0 } do
    bank24_ram0_wt_rd_en_d2 <= bank24_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_wt_rd_en_d1: 0 } do
    bank24_ram1_wt_rd_en_d1 <= bank24_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_wt_rd_en_d2: 0 } do
    bank24_ram1_wt_rd_en_d2 <= bank24_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_wt_rd_en_d1: 0 } do
    bank25_ram0_wt_rd_en_d1 <= bank25_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_wt_rd_en_d2: 0 } do
    bank25_ram0_wt_rd_en_d2 <= bank25_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_wt_rd_en_d1: 0 } do
    bank25_ram1_wt_rd_en_d1 <= bank25_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_wt_rd_en_d2: 0 } do
    bank25_ram1_wt_rd_en_d2 <= bank25_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_wt_rd_en_d1: 0 } do
    bank26_ram0_wt_rd_en_d1 <= bank26_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_wt_rd_en_d2: 0 } do
    bank26_ram0_wt_rd_en_d2 <= bank26_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_wt_rd_en_d1: 0 } do
    bank26_ram1_wt_rd_en_d1 <= bank26_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_wt_rd_en_d2: 0 } do
    bank26_ram1_wt_rd_en_d2 <= bank26_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_wt_rd_en_d1: 0 } do
    bank27_ram0_wt_rd_en_d1 <= bank27_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_wt_rd_en_d2: 0 } do
    bank27_ram0_wt_rd_en_d2 <= bank27_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_wt_rd_en_d1: 0 } do
    bank27_ram1_wt_rd_en_d1 <= bank27_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_wt_rd_en_d2: 0 } do
    bank27_ram1_wt_rd_en_d2 <= bank27_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_wt_rd_en_d1: 0 } do
    bank28_ram0_wt_rd_en_d1 <= bank28_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_wt_rd_en_d2: 0 } do
    bank28_ram0_wt_rd_en_d2 <= bank28_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_wt_rd_en_d1: 0 } do
    bank28_ram1_wt_rd_en_d1 <= bank28_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_wt_rd_en_d2: 0 } do
    bank28_ram1_wt_rd_en_d2 <= bank28_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_wt_rd_en_d1: 0 } do
    bank29_ram0_wt_rd_en_d1 <= bank29_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_wt_rd_en_d2: 0 } do
    bank29_ram0_wt_rd_en_d2 <= bank29_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_wt_rd_en_d1: 0 } do
    bank29_ram1_wt_rd_en_d1 <= bank29_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_wt_rd_en_d2: 0 } do
    bank29_ram1_wt_rd_en_d2 <= bank29_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_wt_rd_en_d1: 0 } do
    bank30_ram0_wt_rd_en_d1 <= bank30_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_wt_rd_en_d2: 0 } do
    bank30_ram0_wt_rd_en_d2 <= bank30_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_wt_rd_en_d1: 0 } do
    bank30_ram1_wt_rd_en_d1 <= bank30_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_wt_rd_en_d2: 0 } do
    bank30_ram1_wt_rd_en_d2 <= bank30_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_wt_rd_en_d1: 0 } do
    bank31_ram0_wt_rd_en_d1 <= bank31_ram0_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_wt_rd_en_d2: 0 } do
    bank31_ram0_wt_rd_en_d2 <= bank31_ram0_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_wt_rd_en_d1: 0 } do
    bank31_ram1_wt_rd_en_d1 <= bank31_ram1_wt_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_wt_rd_en_d2: 0 } do
    bank31_ram1_wt_rd_en_d2 <= bank31_ram1_wt_rd_en_d1
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_wt_rd_valid_w_d1 <= sc2buf_wt_rd_valid_w
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_wt_rd_valid_w_d2 <= sc2buf_wt_rd_valid_w_d1
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_wt_rd_valid_w_d3 <= sc2buf_wt_rd_valid_w_d2
  end

  sequential clock: :nvdla_core_clk do
    sc2buf_wt_rd_valid_w_d4 <= sc2buf_wt_rd_valid_w_d3
  end

  sequential clock: :nvdla_core_clk do
    l1group0_wt_rd_data <= bank0_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group1_wt_rd_data <= bank1_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group2_wt_rd_data <= bank2_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group3_wt_rd_data <= bank3_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group4_wt_rd_data <= bank4_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group5_wt_rd_data <= bank5_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group6_wt_rd_data <= bank6_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group7_wt_rd_data <= bank7_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group8_wt_rd_data <= bank8_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group9_wt_rd_data <= bank9_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group10_wt_rd_data <= bank10_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group11_wt_rd_data <= bank11_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group12_wt_rd_data <= bank12_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group13_wt_rd_data <= bank13_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group14_wt_rd_data <= bank14_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group15_wt_rd_data <= bank15_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group16_wt_rd_data <= bank16_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group17_wt_rd_data <= bank17_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group18_wt_rd_data <= bank18_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group19_wt_rd_data <= bank19_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group20_wt_rd_data <= bank20_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group21_wt_rd_data <= bank21_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group22_wt_rd_data <= bank22_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group23_wt_rd_data <= bank23_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group24_wt_rd_data <= bank24_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group25_wt_rd_data <= bank25_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group26_wt_rd_data <= bank26_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group27_wt_rd_data <= bank27_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group28_wt_rd_data <= bank28_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group29_wt_rd_data <= bank29_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group30_wt_rd_data <= bank30_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l1group31_wt_rd_data <= bank31_wt_rd_data
  end

  sequential clock: :nvdla_core_clk do
    l2group0_wt_rd_data <= l2group0_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group1_wt_rd_data <= l2group1_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group2_wt_rd_data <= l2group2_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group3_wt_rd_data <= l2group3_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group4_wt_rd_data <= l2group4_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group5_wt_rd_data <= l2group5_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group6_wt_rd_data <= l2group6_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l2group7_wt_rd_data <= l2group7_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group0_wt_rd_data <= l3group0_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l3group1_wt_rd_data <= l3group1_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk do
    l4group_wt_rd_data <= l4group_wt_rd_data_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_rd_en_d1: 0 } do
    bank0_ram0_rd_en_d1 <= bank0_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram0_rd_addr_d1: 0 } do
    bank0_ram0_rd_addr_d1 <= bank0_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_rd_en_d1: 0 } do
    bank0_ram1_rd_en_d1 <= bank0_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank0_ram1_rd_addr_d1: 0 } do
    bank0_ram1_rd_addr_d1 <= bank0_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_rd_en_d1: 0 } do
    bank1_ram0_rd_en_d1 <= bank1_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram0_rd_addr_d1: 0 } do
    bank1_ram0_rd_addr_d1 <= bank1_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_rd_en_d1: 0 } do
    bank1_ram1_rd_en_d1 <= bank1_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank1_ram1_rd_addr_d1: 0 } do
    bank1_ram1_rd_addr_d1 <= bank1_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_rd_en_d1: 0 } do
    bank2_ram0_rd_en_d1 <= bank2_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram0_rd_addr_d1: 0 } do
    bank2_ram0_rd_addr_d1 <= bank2_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_rd_en_d1: 0 } do
    bank2_ram1_rd_en_d1 <= bank2_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank2_ram1_rd_addr_d1: 0 } do
    bank2_ram1_rd_addr_d1 <= bank2_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_rd_en_d1: 0 } do
    bank3_ram0_rd_en_d1 <= bank3_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram0_rd_addr_d1: 0 } do
    bank3_ram0_rd_addr_d1 <= bank3_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_rd_en_d1: 0 } do
    bank3_ram1_rd_en_d1 <= bank3_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank3_ram1_rd_addr_d1: 0 } do
    bank3_ram1_rd_addr_d1 <= bank3_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_rd_en_d1: 0 } do
    bank4_ram0_rd_en_d1 <= bank4_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram0_rd_addr_d1: 0 } do
    bank4_ram0_rd_addr_d1 <= bank4_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_rd_en_d1: 0 } do
    bank4_ram1_rd_en_d1 <= bank4_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank4_ram1_rd_addr_d1: 0 } do
    bank4_ram1_rd_addr_d1 <= bank4_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_rd_en_d1: 0 } do
    bank5_ram0_rd_en_d1 <= bank5_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram0_rd_addr_d1: 0 } do
    bank5_ram0_rd_addr_d1 <= bank5_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_rd_en_d1: 0 } do
    bank5_ram1_rd_en_d1 <= bank5_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank5_ram1_rd_addr_d1: 0 } do
    bank5_ram1_rd_addr_d1 <= bank5_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_rd_en_d1: 0 } do
    bank6_ram0_rd_en_d1 <= bank6_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram0_rd_addr_d1: 0 } do
    bank6_ram0_rd_addr_d1 <= bank6_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_rd_en_d1: 0 } do
    bank6_ram1_rd_en_d1 <= bank6_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank6_ram1_rd_addr_d1: 0 } do
    bank6_ram1_rd_addr_d1 <= bank6_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_rd_en_d1: 0 } do
    bank7_ram0_rd_en_d1 <= bank7_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram0_rd_addr_d1: 0 } do
    bank7_ram0_rd_addr_d1 <= bank7_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_rd_en_d1: 0 } do
    bank7_ram1_rd_en_d1 <= bank7_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank7_ram1_rd_addr_d1: 0 } do
    bank7_ram1_rd_addr_d1 <= bank7_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_rd_en_d1: 0 } do
    bank8_ram0_rd_en_d1 <= bank8_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram0_rd_addr_d1: 0 } do
    bank8_ram0_rd_addr_d1 <= bank8_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_rd_en_d1: 0 } do
    bank8_ram1_rd_en_d1 <= bank8_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank8_ram1_rd_addr_d1: 0 } do
    bank8_ram1_rd_addr_d1 <= bank8_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_rd_en_d1: 0 } do
    bank9_ram0_rd_en_d1 <= bank9_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram0_rd_addr_d1: 0 } do
    bank9_ram0_rd_addr_d1 <= bank9_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_rd_en_d1: 0 } do
    bank9_ram1_rd_en_d1 <= bank9_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank9_ram1_rd_addr_d1: 0 } do
    bank9_ram1_rd_addr_d1 <= bank9_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_rd_en_d1: 0 } do
    bank10_ram0_rd_en_d1 <= bank10_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram0_rd_addr_d1: 0 } do
    bank10_ram0_rd_addr_d1 <= bank10_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_rd_en_d1: 0 } do
    bank10_ram1_rd_en_d1 <= bank10_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank10_ram1_rd_addr_d1: 0 } do
    bank10_ram1_rd_addr_d1 <= bank10_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_rd_en_d1: 0 } do
    bank11_ram0_rd_en_d1 <= bank11_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram0_rd_addr_d1: 0 } do
    bank11_ram0_rd_addr_d1 <= bank11_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_rd_en_d1: 0 } do
    bank11_ram1_rd_en_d1 <= bank11_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank11_ram1_rd_addr_d1: 0 } do
    bank11_ram1_rd_addr_d1 <= bank11_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_rd_en_d1: 0 } do
    bank12_ram0_rd_en_d1 <= bank12_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram0_rd_addr_d1: 0 } do
    bank12_ram0_rd_addr_d1 <= bank12_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_rd_en_d1: 0 } do
    bank12_ram1_rd_en_d1 <= bank12_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank12_ram1_rd_addr_d1: 0 } do
    bank12_ram1_rd_addr_d1 <= bank12_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_rd_en_d1: 0 } do
    bank13_ram0_rd_en_d1 <= bank13_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram0_rd_addr_d1: 0 } do
    bank13_ram0_rd_addr_d1 <= bank13_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_rd_en_d1: 0 } do
    bank13_ram1_rd_en_d1 <= bank13_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank13_ram1_rd_addr_d1: 0 } do
    bank13_ram1_rd_addr_d1 <= bank13_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_rd_en_d1: 0 } do
    bank14_ram0_rd_en_d1 <= bank14_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram0_rd_addr_d1: 0 } do
    bank14_ram0_rd_addr_d1 <= bank14_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_rd_en_d1: 0 } do
    bank14_ram1_rd_en_d1 <= bank14_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank14_ram1_rd_addr_d1: 0 } do
    bank14_ram1_rd_addr_d1 <= bank14_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_rd_en_d1: 0 } do
    bank15_ram0_rd_en_d1 <= bank15_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram0_rd_addr_d1: 0 } do
    bank15_ram0_rd_addr_d1 <= bank15_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_rd_en_d1: 0 } do
    bank15_ram1_rd_en_d1 <= bank15_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank15_ram1_rd_addr_d1: 0 } do
    bank15_ram1_rd_addr_d1 <= bank15_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_rd_en_d1: 0 } do
    bank16_ram0_rd_en_d1 <= bank16_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram0_rd_addr_d1: 0 } do
    bank16_ram0_rd_addr_d1 <= bank16_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_rd_en_d1: 0 } do
    bank16_ram1_rd_en_d1 <= bank16_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank16_ram1_rd_addr_d1: 0 } do
    bank16_ram1_rd_addr_d1 <= bank16_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_rd_en_d1: 0 } do
    bank17_ram0_rd_en_d1 <= bank17_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram0_rd_addr_d1: 0 } do
    bank17_ram0_rd_addr_d1 <= bank17_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_rd_en_d1: 0 } do
    bank17_ram1_rd_en_d1 <= bank17_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank17_ram1_rd_addr_d1: 0 } do
    bank17_ram1_rd_addr_d1 <= bank17_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_rd_en_d1: 0 } do
    bank18_ram0_rd_en_d1 <= bank18_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram0_rd_addr_d1: 0 } do
    bank18_ram0_rd_addr_d1 <= bank18_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_rd_en_d1: 0 } do
    bank18_ram1_rd_en_d1 <= bank18_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank18_ram1_rd_addr_d1: 0 } do
    bank18_ram1_rd_addr_d1 <= bank18_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_rd_en_d1: 0 } do
    bank19_ram0_rd_en_d1 <= bank19_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram0_rd_addr_d1: 0 } do
    bank19_ram0_rd_addr_d1 <= bank19_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_rd_en_d1: 0 } do
    bank19_ram1_rd_en_d1 <= bank19_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank19_ram1_rd_addr_d1: 0 } do
    bank19_ram1_rd_addr_d1 <= bank19_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_rd_en_d1: 0 } do
    bank20_ram0_rd_en_d1 <= bank20_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram0_rd_addr_d1: 0 } do
    bank20_ram0_rd_addr_d1 <= bank20_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_rd_en_d1: 0 } do
    bank20_ram1_rd_en_d1 <= bank20_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank20_ram1_rd_addr_d1: 0 } do
    bank20_ram1_rd_addr_d1 <= bank20_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_rd_en_d1: 0 } do
    bank21_ram0_rd_en_d1 <= bank21_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram0_rd_addr_d1: 0 } do
    bank21_ram0_rd_addr_d1 <= bank21_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_rd_en_d1: 0 } do
    bank21_ram1_rd_en_d1 <= bank21_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank21_ram1_rd_addr_d1: 0 } do
    bank21_ram1_rd_addr_d1 <= bank21_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_rd_en_d1: 0 } do
    bank22_ram0_rd_en_d1 <= bank22_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram0_rd_addr_d1: 0 } do
    bank22_ram0_rd_addr_d1 <= bank22_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_rd_en_d1: 0 } do
    bank22_ram1_rd_en_d1 <= bank22_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank22_ram1_rd_addr_d1: 0 } do
    bank22_ram1_rd_addr_d1 <= bank22_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_rd_en_d1: 0 } do
    bank23_ram0_rd_en_d1 <= bank23_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram0_rd_addr_d1: 0 } do
    bank23_ram0_rd_addr_d1 <= bank23_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_rd_en_d1: 0 } do
    bank23_ram1_rd_en_d1 <= bank23_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank23_ram1_rd_addr_d1: 0 } do
    bank23_ram1_rd_addr_d1 <= bank23_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_rd_en_d1: 0 } do
    bank24_ram0_rd_en_d1 <= bank24_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram0_rd_addr_d1: 0 } do
    bank24_ram0_rd_addr_d1 <= bank24_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_rd_en_d1: 0 } do
    bank24_ram1_rd_en_d1 <= bank24_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank24_ram1_rd_addr_d1: 0 } do
    bank24_ram1_rd_addr_d1 <= bank24_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_rd_en_d1: 0 } do
    bank25_ram0_rd_en_d1 <= bank25_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram0_rd_addr_d1: 0 } do
    bank25_ram0_rd_addr_d1 <= bank25_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_rd_en_d1: 0 } do
    bank25_ram1_rd_en_d1 <= bank25_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank25_ram1_rd_addr_d1: 0 } do
    bank25_ram1_rd_addr_d1 <= bank25_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_rd_en_d1: 0 } do
    bank26_ram0_rd_en_d1 <= bank26_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram0_rd_addr_d1: 0 } do
    bank26_ram0_rd_addr_d1 <= bank26_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_rd_en_d1: 0 } do
    bank26_ram1_rd_en_d1 <= bank26_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank26_ram1_rd_addr_d1: 0 } do
    bank26_ram1_rd_addr_d1 <= bank26_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_rd_en_d1: 0 } do
    bank27_ram0_rd_en_d1 <= bank27_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram0_rd_addr_d1: 0 } do
    bank27_ram0_rd_addr_d1 <= bank27_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_rd_en_d1: 0 } do
    bank27_ram1_rd_en_d1 <= bank27_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank27_ram1_rd_addr_d1: 0 } do
    bank27_ram1_rd_addr_d1 <= bank27_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_rd_en_d1: 0 } do
    bank28_ram0_rd_en_d1 <= bank28_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram0_rd_addr_d1: 0 } do
    bank28_ram0_rd_addr_d1 <= bank28_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_rd_en_d1: 0 } do
    bank28_ram1_rd_en_d1 <= bank28_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank28_ram1_rd_addr_d1: 0 } do
    bank28_ram1_rd_addr_d1 <= bank28_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_rd_en_d1: 0 } do
    bank29_ram0_rd_en_d1 <= bank29_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram0_rd_addr_d1: 0 } do
    bank29_ram0_rd_addr_d1 <= bank29_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_rd_en_d1: 0 } do
    bank29_ram1_rd_en_d1 <= bank29_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank29_ram1_rd_addr_d1: 0 } do
    bank29_ram1_rd_addr_d1 <= bank29_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_rd_en_d1: 0 } do
    bank30_ram0_rd_en_d1 <= bank30_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram0_rd_addr_d1: 0 } do
    bank30_ram0_rd_addr_d1 <= bank30_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_rd_en_d1: 0 } do
    bank30_ram1_rd_en_d1 <= bank30_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank30_ram1_rd_addr_d1: 0 } do
    bank30_ram1_rd_addr_d1 <= bank30_ram1_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_rd_en_d1: 0 } do
    bank31_ram0_rd_en_d1 <= bank31_ram0_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram0_rd_addr_d1: 0 } do
    bank31_ram0_rd_addr_d1 <= bank31_ram0_rd_addr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_rd_en_d1: 0 } do
    bank31_ram1_rd_en_d1 <= bank31_ram1_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bank31_ram1_rd_addr_d1: 0 } do
    bank31_ram1_rd_addr_d1 <= bank31_ram1_rd_addr
  end

  behavior do
    bank0_ram0_wr_addr_d1 <= bank0_wr_addr_d1[8..1]
    bank0_ram0_wr_data_d1 <= bank0_wr_data_d1
    bank0_ram1_wr_addr_d1 <= bank0_wr_addr_d1[8..1]
    bank0_ram1_wr_data_d1 <= bank0_wr_data_d1
    bank1_ram0_wr_addr_d1 <= bank1_wr_addr_d1[8..1]
    bank1_ram0_wr_data_d1 <= bank1_wr_data_d1
    bank1_ram1_wr_addr_d1 <= bank1_wr_addr_d1[8..1]
    bank1_ram1_wr_data_d1 <= bank1_wr_data_d1
    bank2_ram0_wr_addr_d1 <= bank2_wr_addr_d1[8..1]
    bank2_ram0_wr_data_d1 <= bank2_wr_data_d1
    bank2_ram1_wr_addr_d1 <= bank2_wr_addr_d1[8..1]
    bank2_ram1_wr_data_d1 <= bank2_wr_data_d1
    bank3_ram0_wr_addr_d1 <= bank3_wr_addr_d1[8..1]
    bank3_ram0_wr_data_d1 <= bank3_wr_data_d1
    bank3_ram1_wr_addr_d1 <= bank3_wr_addr_d1[8..1]
    bank3_ram1_wr_data_d1 <= bank3_wr_data_d1
    bank4_ram0_wr_addr_d1 <= bank4_wr_addr_d1[8..1]
    bank4_ram0_wr_data_d1 <= bank4_wr_data_d1
    bank4_ram1_wr_addr_d1 <= bank4_wr_addr_d1[8..1]
    bank4_ram1_wr_data_d1 <= bank4_wr_data_d1
    bank5_ram0_wr_addr_d1 <= bank5_wr_addr_d1[8..1]
    bank5_ram0_wr_data_d1 <= bank5_wr_data_d1
    bank5_ram1_wr_addr_d1 <= bank5_wr_addr_d1[8..1]
    bank5_ram1_wr_data_d1 <= bank5_wr_data_d1
    bank6_ram0_wr_addr_d1 <= bank6_wr_addr_d1[8..1]
    bank6_ram0_wr_data_d1 <= bank6_wr_data_d1
    bank6_ram1_wr_addr_d1 <= bank6_wr_addr_d1[8..1]
    bank6_ram1_wr_data_d1 <= bank6_wr_data_d1
    bank7_ram0_wr_addr_d1 <= bank7_wr_addr_d1[8..1]
    bank7_ram0_wr_data_d1 <= bank7_wr_data_d1
    bank7_ram1_wr_addr_d1 <= bank7_wr_addr_d1[8..1]
    bank7_ram1_wr_data_d1 <= bank7_wr_data_d1
    bank8_ram0_wr_addr_d1 <= bank8_wr_addr_d1[8..1]
    bank8_ram0_wr_data_d1 <= bank8_wr_data_d1
    bank8_ram1_wr_addr_d1 <= bank8_wr_addr_d1[8..1]
    bank8_ram1_wr_data_d1 <= bank8_wr_data_d1
    bank9_ram0_wr_addr_d1 <= bank9_wr_addr_d1[8..1]
    bank9_ram0_wr_data_d1 <= bank9_wr_data_d1
    bank9_ram1_wr_addr_d1 <= bank9_wr_addr_d1[8..1]
    bank9_ram1_wr_data_d1 <= bank9_wr_data_d1
    bank10_ram0_wr_addr_d1 <= bank10_wr_addr_d1[8..1]
    bank10_ram0_wr_data_d1 <= bank10_wr_data_d1
    bank10_ram1_wr_addr_d1 <= bank10_wr_addr_d1[8..1]
    bank10_ram1_wr_data_d1 <= bank10_wr_data_d1
    bank11_ram0_wr_addr_d1 <= bank11_wr_addr_d1[8..1]
    bank11_ram0_wr_data_d1 <= bank11_wr_data_d1
    bank11_ram1_wr_addr_d1 <= bank11_wr_addr_d1[8..1]
    bank11_ram1_wr_data_d1 <= bank11_wr_data_d1
    bank12_ram0_wr_addr_d1 <= bank12_wr_addr_d1[8..1]
    bank12_ram0_wr_data_d1 <= bank12_wr_data_d1
    bank12_ram1_wr_addr_d1 <= bank12_wr_addr_d1[8..1]
    bank12_ram1_wr_data_d1 <= bank12_wr_data_d1
    bank13_ram0_wr_addr_d1 <= bank13_wr_addr_d1[8..1]
    bank13_ram0_wr_data_d1 <= bank13_wr_data_d1
    bank13_ram1_wr_addr_d1 <= bank13_wr_addr_d1[8..1]
    bank13_ram1_wr_data_d1 <= bank13_wr_data_d1
    bank14_ram0_wr_addr_d1 <= bank14_wr_addr_d1[8..1]
    bank14_ram0_wr_data_d1 <= bank14_wr_data_d1
    bank14_ram1_wr_addr_d1 <= bank14_wr_addr_d1[8..1]
    bank14_ram1_wr_data_d1 <= bank14_wr_data_d1
    bank15_ram0_wr_addr_d1 <= bank15_wr_addr_d1[8..1]
    bank15_ram0_wr_data_d1 <= bank15_wr_data_d1
    bank15_ram1_wr_addr_d1 <= bank15_wr_addr_d1[8..1]
    bank15_ram1_wr_data_d1 <= bank15_wr_data_d1
    bank16_ram0_wr_addr_d1 <= bank16_wr_addr_d1[8..1]
    bank16_ram0_wr_data_d1 <= bank16_wr_data_d1
    bank16_ram1_wr_addr_d1 <= bank16_wr_addr_d1[8..1]
    bank16_ram1_wr_data_d1 <= bank16_wr_data_d1
    bank17_ram0_wr_addr_d1 <= bank17_wr_addr_d1[8..1]
    bank17_ram0_wr_data_d1 <= bank17_wr_data_d1
    bank17_ram1_wr_addr_d1 <= bank17_wr_addr_d1[8..1]
    bank17_ram1_wr_data_d1 <= bank17_wr_data_d1
    bank18_ram0_wr_addr_d1 <= bank18_wr_addr_d1[8..1]
    bank18_ram0_wr_data_d1 <= bank18_wr_data_d1
    bank18_ram1_wr_addr_d1 <= bank18_wr_addr_d1[8..1]
    bank18_ram1_wr_data_d1 <= bank18_wr_data_d1
    bank19_ram0_wr_addr_d1 <= bank19_wr_addr_d1[8..1]
    bank19_ram0_wr_data_d1 <= bank19_wr_data_d1
    bank19_ram1_wr_addr_d1 <= bank19_wr_addr_d1[8..1]
    bank19_ram1_wr_data_d1 <= bank19_wr_data_d1
    bank20_ram0_wr_addr_d1 <= bank20_wr_addr_d1[8..1]
    bank20_ram0_wr_data_d1 <= bank20_wr_data_d1
    bank20_ram1_wr_addr_d1 <= bank20_wr_addr_d1[8..1]
    bank20_ram1_wr_data_d1 <= bank20_wr_data_d1
    bank21_ram0_wr_addr_d1 <= bank21_wr_addr_d1[8..1]
    bank21_ram0_wr_data_d1 <= bank21_wr_data_d1
    bank21_ram1_wr_addr_d1 <= bank21_wr_addr_d1[8..1]
    bank21_ram1_wr_data_d1 <= bank21_wr_data_d1
    bank22_ram0_wr_addr_d1 <= bank22_wr_addr_d1[8..1]
    bank22_ram0_wr_data_d1 <= bank22_wr_data_d1
    bank22_ram1_wr_addr_d1 <= bank22_wr_addr_d1[8..1]
    bank22_ram1_wr_data_d1 <= bank22_wr_data_d1
    bank23_ram0_wr_addr_d1 <= bank23_wr_addr_d1[8..1]
    bank23_ram0_wr_data_d1 <= bank23_wr_data_d1
    bank23_ram1_wr_addr_d1 <= bank23_wr_addr_d1[8..1]
    bank23_ram1_wr_data_d1 <= bank23_wr_data_d1
    bank24_ram0_wr_addr_d1 <= bank24_wr_addr_d1[8..1]
    bank24_ram0_wr_data_d1 <= bank24_wr_data_d1
    bank24_ram1_wr_addr_d1 <= bank24_wr_addr_d1[8..1]
    bank24_ram1_wr_data_d1 <= bank24_wr_data_d1
    bank25_ram0_wr_addr_d1 <= bank25_wr_addr_d1[8..1]
    bank25_ram0_wr_data_d1 <= bank25_wr_data_d1
    bank25_ram1_wr_addr_d1 <= bank25_wr_addr_d1[8..1]
    bank25_ram1_wr_data_d1 <= bank25_wr_data_d1
    bank26_ram0_wr_addr_d1 <= bank26_wr_addr_d1[8..1]
    bank26_ram0_wr_data_d1 <= bank26_wr_data_d1
    bank26_ram1_wr_addr_d1 <= bank26_wr_addr_d1[8..1]
    bank26_ram1_wr_data_d1 <= bank26_wr_data_d1
    bank27_ram0_wr_addr_d1 <= bank27_wr_addr_d1[8..1]
    bank27_ram0_wr_data_d1 <= bank27_wr_data_d1
    bank27_ram1_wr_addr_d1 <= bank27_wr_addr_d1[8..1]
    bank27_ram1_wr_data_d1 <= bank27_wr_data_d1
    bank28_ram0_wr_addr_d1 <= bank28_wr_addr_d1[8..1]
    bank28_ram0_wr_data_d1 <= bank28_wr_data_d1
    bank28_ram1_wr_addr_d1 <= bank28_wr_addr_d1[8..1]
    bank28_ram1_wr_data_d1 <= bank28_wr_data_d1
    bank29_ram0_wr_addr_d1 <= bank29_wr_addr_d1[8..1]
    bank29_ram0_wr_data_d1 <= bank29_wr_data_d1
    bank29_ram1_wr_addr_d1 <= bank29_wr_addr_d1[8..1]
    bank29_ram1_wr_data_d1 <= bank29_wr_data_d1
    bank30_ram0_wr_addr_d1 <= bank30_wr_addr_d1[8..1]
    bank30_ram0_wr_data_d1 <= bank30_wr_data_d1
    bank30_ram1_wr_addr_d1 <= bank30_wr_addr_d1[8..1]
    bank30_ram1_wr_data_d1 <= bank30_wr_data_d1
    bank31_ram0_wr_addr_d1 <= bank31_wr_addr_d1[8..1]
    bank31_ram0_wr_data_d1 <= bank31_wr_data_d1
    bank31_ram1_wr_addr_d1 <= bank31_wr_addr_d1[8..1]
    bank31_ram1_wr_data_d1 <= bank31_wr_data_d1
    sc2buf_dat_rd_addr0 <= sc2buf_dat_rd_addr
    sc2buf_dat_rd_addr1 <= sc2buf_dat_rd_next1_addr
    sc2buf_dat_rd_data <= l4group_data_rd_data
    sc2buf_wt_rd_data <= l4group_wt_rd_data
    _bank0_ram0_rd_addr_1 = ((bank0_ram0_data_rd0_en.replicate(8) & bank0_ram0_data_rd0_addr) | (bank0_ram0_data_rd1_en.replicate(8) & bank0_ram0_data_rd1_addr))
    bank0_ram0_rd_addr <= (_bank0_ram0_rd_addr_1 | (bank0_ram0_wt_rd_en.replicate(8) & bank0_ram0_wt_rd_addr))
    _bank0_ram1_rd_addr_2 = ((bank0_ram1_data_rd0_en.replicate(8) & bank0_ram1_data_rd0_addr) | (bank0_ram1_data_rd1_en.replicate(8) & bank0_ram1_data_rd1_addr))
    bank0_ram1_rd_addr <= (_bank0_ram1_rd_addr_2 | (bank0_ram1_wt_rd_en.replicate(8) & bank0_ram1_wt_rd_addr))
    _bank1_ram0_rd_addr_3 = ((bank1_ram0_data_rd0_en.replicate(8) & bank1_ram0_data_rd0_addr) | (bank1_ram0_data_rd1_en.replicate(8) & bank1_ram0_data_rd1_addr))
    bank1_ram0_rd_addr <= (_bank1_ram0_rd_addr_3 | (bank1_ram0_wt_rd_en.replicate(8) & bank1_ram0_wt_rd_addr))
    _bank1_ram1_rd_addr_4 = ((bank1_ram1_data_rd0_en.replicate(8) & bank1_ram1_data_rd0_addr) | (bank1_ram1_data_rd1_en.replicate(8) & bank1_ram1_data_rd1_addr))
    bank1_ram1_rd_addr <= (_bank1_ram1_rd_addr_4 | (bank1_ram1_wt_rd_en.replicate(8) & bank1_ram1_wt_rd_addr))
    _bank2_ram0_rd_addr_5 = ((bank2_ram0_data_rd0_en.replicate(8) & bank2_ram0_data_rd0_addr) | (bank2_ram0_data_rd1_en.replicate(8) & bank2_ram0_data_rd1_addr))
    bank2_ram0_rd_addr <= (_bank2_ram0_rd_addr_5 | (bank2_ram0_wt_rd_en.replicate(8) & bank2_ram0_wt_rd_addr))
    _bank2_ram1_rd_addr_6 = ((bank2_ram1_data_rd0_en.replicate(8) & bank2_ram1_data_rd0_addr) | (bank2_ram1_data_rd1_en.replicate(8) & bank2_ram1_data_rd1_addr))
    bank2_ram1_rd_addr <= (_bank2_ram1_rd_addr_6 | (bank2_ram1_wt_rd_en.replicate(8) & bank2_ram1_wt_rd_addr))
    _bank3_ram0_rd_addr_7 = ((bank3_ram0_data_rd0_en.replicate(8) & bank3_ram0_data_rd0_addr) | (bank3_ram0_data_rd1_en.replicate(8) & bank3_ram0_data_rd1_addr))
    bank3_ram0_rd_addr <= (_bank3_ram0_rd_addr_7 | (bank3_ram0_wt_rd_en.replicate(8) & bank3_ram0_wt_rd_addr))
    _bank3_ram1_rd_addr_8 = ((bank3_ram1_data_rd0_en.replicate(8) & bank3_ram1_data_rd0_addr) | (bank3_ram1_data_rd1_en.replicate(8) & bank3_ram1_data_rd1_addr))
    bank3_ram1_rd_addr <= (_bank3_ram1_rd_addr_8 | (bank3_ram1_wt_rd_en.replicate(8) & bank3_ram1_wt_rd_addr))
    _bank4_ram0_rd_addr_9 = ((bank4_ram0_data_rd0_en.replicate(8) & bank4_ram0_data_rd0_addr) | (bank4_ram0_data_rd1_en.replicate(8) & bank4_ram0_data_rd1_addr))
    bank4_ram0_rd_addr <= (_bank4_ram0_rd_addr_9 | (bank4_ram0_wt_rd_en.replicate(8) & bank4_ram0_wt_rd_addr))
    _bank4_ram1_rd_addr_10 = ((bank4_ram1_data_rd0_en.replicate(8) & bank4_ram1_data_rd0_addr) | (bank4_ram1_data_rd1_en.replicate(8) & bank4_ram1_data_rd1_addr))
    bank4_ram1_rd_addr <= (_bank4_ram1_rd_addr_10 | (bank4_ram1_wt_rd_en.replicate(8) & bank4_ram1_wt_rd_addr))
    _bank5_ram0_rd_addr_11 = ((bank5_ram0_data_rd0_en.replicate(8) & bank5_ram0_data_rd0_addr) | (bank5_ram0_data_rd1_en.replicate(8) & bank5_ram0_data_rd1_addr))
    bank5_ram0_rd_addr <= (_bank5_ram0_rd_addr_11 | (bank5_ram0_wt_rd_en.replicate(8) & bank5_ram0_wt_rd_addr))
    _bank5_ram1_rd_addr_12 = ((bank5_ram1_data_rd0_en.replicate(8) & bank5_ram1_data_rd0_addr) | (bank5_ram1_data_rd1_en.replicate(8) & bank5_ram1_data_rd1_addr))
    bank5_ram1_rd_addr <= (_bank5_ram1_rd_addr_12 | (bank5_ram1_wt_rd_en.replicate(8) & bank5_ram1_wt_rd_addr))
    _bank6_ram0_rd_addr_13 = ((bank6_ram0_data_rd0_en.replicate(8) & bank6_ram0_data_rd0_addr) | (bank6_ram0_data_rd1_en.replicate(8) & bank6_ram0_data_rd1_addr))
    bank6_ram0_rd_addr <= (_bank6_ram0_rd_addr_13 | (bank6_ram0_wt_rd_en.replicate(8) & bank6_ram0_wt_rd_addr))
    _bank6_ram1_rd_addr_14 = ((bank6_ram1_data_rd0_en.replicate(8) & bank6_ram1_data_rd0_addr) | (bank6_ram1_data_rd1_en.replicate(8) & bank6_ram1_data_rd1_addr))
    bank6_ram1_rd_addr <= (_bank6_ram1_rd_addr_14 | (bank6_ram1_wt_rd_en.replicate(8) & bank6_ram1_wt_rd_addr))
    _bank7_ram0_rd_addr_15 = ((bank7_ram0_data_rd0_en.replicate(8) & bank7_ram0_data_rd0_addr) | (bank7_ram0_data_rd1_en.replicate(8) & bank7_ram0_data_rd1_addr))
    bank7_ram0_rd_addr <= (_bank7_ram0_rd_addr_15 | (bank7_ram0_wt_rd_en.replicate(8) & bank7_ram0_wt_rd_addr))
    _bank7_ram1_rd_addr_16 = ((bank7_ram1_data_rd0_en.replicate(8) & bank7_ram1_data_rd0_addr) | (bank7_ram1_data_rd1_en.replicate(8) & bank7_ram1_data_rd1_addr))
    bank7_ram1_rd_addr <= (_bank7_ram1_rd_addr_16 | (bank7_ram1_wt_rd_en.replicate(8) & bank7_ram1_wt_rd_addr))
    _bank8_ram0_rd_addr_17 = ((bank8_ram0_data_rd0_en.replicate(8) & bank8_ram0_data_rd0_addr) | (bank8_ram0_data_rd1_en.replicate(8) & bank8_ram0_data_rd1_addr))
    bank8_ram0_rd_addr <= (_bank8_ram0_rd_addr_17 | (bank8_ram0_wt_rd_en.replicate(8) & bank8_ram0_wt_rd_addr))
    _bank8_ram1_rd_addr_18 = ((bank8_ram1_data_rd0_en.replicate(8) & bank8_ram1_data_rd0_addr) | (bank8_ram1_data_rd1_en.replicate(8) & bank8_ram1_data_rd1_addr))
    bank8_ram1_rd_addr <= (_bank8_ram1_rd_addr_18 | (bank8_ram1_wt_rd_en.replicate(8) & bank8_ram1_wt_rd_addr))
    _bank9_ram0_rd_addr_19 = ((bank9_ram0_data_rd0_en.replicate(8) & bank9_ram0_data_rd0_addr) | (bank9_ram0_data_rd1_en.replicate(8) & bank9_ram0_data_rd1_addr))
    bank9_ram0_rd_addr <= (_bank9_ram0_rd_addr_19 | (bank9_ram0_wt_rd_en.replicate(8) & bank9_ram0_wt_rd_addr))
    _bank9_ram1_rd_addr_20 = ((bank9_ram1_data_rd0_en.replicate(8) & bank9_ram1_data_rd0_addr) | (bank9_ram1_data_rd1_en.replicate(8) & bank9_ram1_data_rd1_addr))
    bank9_ram1_rd_addr <= (_bank9_ram1_rd_addr_20 | (bank9_ram1_wt_rd_en.replicate(8) & bank9_ram1_wt_rd_addr))
    _bank10_ram0_rd_addr_21 = ((bank10_ram0_data_rd0_en.replicate(8) & bank10_ram0_data_rd0_addr) | (bank10_ram0_data_rd1_en.replicate(8) & bank10_ram0_data_rd1_addr))
    bank10_ram0_rd_addr <= (_bank10_ram0_rd_addr_21 | (bank10_ram0_wt_rd_en.replicate(8) & bank10_ram0_wt_rd_addr))
    _bank10_ram1_rd_addr_22 = ((bank10_ram1_data_rd0_en.replicate(8) & bank10_ram1_data_rd0_addr) | (bank10_ram1_data_rd1_en.replicate(8) & bank10_ram1_data_rd1_addr))
    bank10_ram1_rd_addr <= (_bank10_ram1_rd_addr_22 | (bank10_ram1_wt_rd_en.replicate(8) & bank10_ram1_wt_rd_addr))
    _bank11_ram0_rd_addr_23 = ((bank11_ram0_data_rd0_en.replicate(8) & bank11_ram0_data_rd0_addr) | (bank11_ram0_data_rd1_en.replicate(8) & bank11_ram0_data_rd1_addr))
    bank11_ram0_rd_addr <= (_bank11_ram0_rd_addr_23 | (bank11_ram0_wt_rd_en.replicate(8) & bank11_ram0_wt_rd_addr))
    _bank11_ram1_rd_addr_24 = ((bank11_ram1_data_rd0_en.replicate(8) & bank11_ram1_data_rd0_addr) | (bank11_ram1_data_rd1_en.replicate(8) & bank11_ram1_data_rd1_addr))
    bank11_ram1_rd_addr <= (_bank11_ram1_rd_addr_24 | (bank11_ram1_wt_rd_en.replicate(8) & bank11_ram1_wt_rd_addr))
    _bank12_ram0_rd_addr_25 = ((bank12_ram0_data_rd0_en.replicate(8) & bank12_ram0_data_rd0_addr) | (bank12_ram0_data_rd1_en.replicate(8) & bank12_ram0_data_rd1_addr))
    bank12_ram0_rd_addr <= (_bank12_ram0_rd_addr_25 | (bank12_ram0_wt_rd_en.replicate(8) & bank12_ram0_wt_rd_addr))
    _bank12_ram1_rd_addr_26 = ((bank12_ram1_data_rd0_en.replicate(8) & bank12_ram1_data_rd0_addr) | (bank12_ram1_data_rd1_en.replicate(8) & bank12_ram1_data_rd1_addr))
    bank12_ram1_rd_addr <= (_bank12_ram1_rd_addr_26 | (bank12_ram1_wt_rd_en.replicate(8) & bank12_ram1_wt_rd_addr))
    _bank13_ram0_rd_addr_27 = ((bank13_ram0_data_rd0_en.replicate(8) & bank13_ram0_data_rd0_addr) | (bank13_ram0_data_rd1_en.replicate(8) & bank13_ram0_data_rd1_addr))
    bank13_ram0_rd_addr <= (_bank13_ram0_rd_addr_27 | (bank13_ram0_wt_rd_en.replicate(8) & bank13_ram0_wt_rd_addr))
    _bank13_ram1_rd_addr_28 = ((bank13_ram1_data_rd0_en.replicate(8) & bank13_ram1_data_rd0_addr) | (bank13_ram1_data_rd1_en.replicate(8) & bank13_ram1_data_rd1_addr))
    bank13_ram1_rd_addr <= (_bank13_ram1_rd_addr_28 | (bank13_ram1_wt_rd_en.replicate(8) & bank13_ram1_wt_rd_addr))
    _bank14_ram0_rd_addr_29 = ((bank14_ram0_data_rd0_en.replicate(8) & bank14_ram0_data_rd0_addr) | (bank14_ram0_data_rd1_en.replicate(8) & bank14_ram0_data_rd1_addr))
    bank14_ram0_rd_addr <= (_bank14_ram0_rd_addr_29 | (bank14_ram0_wt_rd_en.replicate(8) & bank14_ram0_wt_rd_addr))
    _bank14_ram1_rd_addr_30 = ((bank14_ram1_data_rd0_en.replicate(8) & bank14_ram1_data_rd0_addr) | (bank14_ram1_data_rd1_en.replicate(8) & bank14_ram1_data_rd1_addr))
    bank14_ram1_rd_addr <= (_bank14_ram1_rd_addr_30 | (bank14_ram1_wt_rd_en.replicate(8) & bank14_ram1_wt_rd_addr))
    _bank15_ram0_rd_addr_31 = ((bank15_ram0_data_rd0_en.replicate(8) & bank15_ram0_data_rd0_addr) | (bank15_ram0_data_rd1_en.replicate(8) & bank15_ram0_data_rd1_addr))
    bank15_ram0_rd_addr <= (_bank15_ram0_rd_addr_31 | (bank15_ram0_wt_rd_en.replicate(8) & bank15_ram0_wt_rd_addr))
    _bank15_ram1_rd_addr_32 = ((bank15_ram1_data_rd0_en.replicate(8) & bank15_ram1_data_rd0_addr) | (bank15_ram1_data_rd1_en.replicate(8) & bank15_ram1_data_rd1_addr))
    bank15_ram1_rd_addr <= (_bank15_ram1_rd_addr_32 | (bank15_ram1_wt_rd_en.replicate(8) & bank15_ram1_wt_rd_addr))
    _bank16_ram0_rd_addr_33 = ((bank16_ram0_data_rd0_en.replicate(8) & bank16_ram0_data_rd0_addr) | (bank16_ram0_data_rd1_en.replicate(8) & bank16_ram0_data_rd1_addr))
    bank16_ram0_rd_addr <= (_bank16_ram0_rd_addr_33 | (bank16_ram0_wt_rd_en.replicate(8) & bank16_ram0_wt_rd_addr))
    _bank16_ram1_rd_addr_34 = ((bank16_ram1_data_rd0_en.replicate(8) & bank16_ram1_data_rd0_addr) | (bank16_ram1_data_rd1_en.replicate(8) & bank16_ram1_data_rd1_addr))
    bank16_ram1_rd_addr <= (_bank16_ram1_rd_addr_34 | (bank16_ram1_wt_rd_en.replicate(8) & bank16_ram1_wt_rd_addr))
    _bank17_ram0_rd_addr_35 = ((bank17_ram0_data_rd0_en.replicate(8) & bank17_ram0_data_rd0_addr) | (bank17_ram0_data_rd1_en.replicate(8) & bank17_ram0_data_rd1_addr))
    bank17_ram0_rd_addr <= (_bank17_ram0_rd_addr_35 | (bank17_ram0_wt_rd_en.replicate(8) & bank17_ram0_wt_rd_addr))
    _bank17_ram1_rd_addr_36 = ((bank17_ram1_data_rd0_en.replicate(8) & bank17_ram1_data_rd0_addr) | (bank17_ram1_data_rd1_en.replicate(8) & bank17_ram1_data_rd1_addr))
    bank17_ram1_rd_addr <= (_bank17_ram1_rd_addr_36 | (bank17_ram1_wt_rd_en.replicate(8) & bank17_ram1_wt_rd_addr))
    _bank18_ram0_rd_addr_37 = ((bank18_ram0_data_rd0_en.replicate(8) & bank18_ram0_data_rd0_addr) | (bank18_ram0_data_rd1_en.replicate(8) & bank18_ram0_data_rd1_addr))
    bank18_ram0_rd_addr <= (_bank18_ram0_rd_addr_37 | (bank18_ram0_wt_rd_en.replicate(8) & bank18_ram0_wt_rd_addr))
    _bank18_ram1_rd_addr_38 = ((bank18_ram1_data_rd0_en.replicate(8) & bank18_ram1_data_rd0_addr) | (bank18_ram1_data_rd1_en.replicate(8) & bank18_ram1_data_rd1_addr))
    bank18_ram1_rd_addr <= (_bank18_ram1_rd_addr_38 | (bank18_ram1_wt_rd_en.replicate(8) & bank18_ram1_wt_rd_addr))
    _bank19_ram0_rd_addr_39 = ((bank19_ram0_data_rd0_en.replicate(8) & bank19_ram0_data_rd0_addr) | (bank19_ram0_data_rd1_en.replicate(8) & bank19_ram0_data_rd1_addr))
    bank19_ram0_rd_addr <= (_bank19_ram0_rd_addr_39 | (bank19_ram0_wt_rd_en.replicate(8) & bank19_ram0_wt_rd_addr))
    _bank19_ram1_rd_addr_40 = ((bank19_ram1_data_rd0_en.replicate(8) & bank19_ram1_data_rd0_addr) | (bank19_ram1_data_rd1_en.replicate(8) & bank19_ram1_data_rd1_addr))
    bank19_ram1_rd_addr <= (_bank19_ram1_rd_addr_40 | (bank19_ram1_wt_rd_en.replicate(8) & bank19_ram1_wt_rd_addr))
    _bank20_ram0_rd_addr_41 = ((bank20_ram0_data_rd0_en.replicate(8) & bank20_ram0_data_rd0_addr) | (bank20_ram0_data_rd1_en.replicate(8) & bank20_ram0_data_rd1_addr))
    bank20_ram0_rd_addr <= (_bank20_ram0_rd_addr_41 | (bank20_ram0_wt_rd_en.replicate(8) & bank20_ram0_wt_rd_addr))
    _bank20_ram1_rd_addr_42 = ((bank20_ram1_data_rd0_en.replicate(8) & bank20_ram1_data_rd0_addr) | (bank20_ram1_data_rd1_en.replicate(8) & bank20_ram1_data_rd1_addr))
    bank20_ram1_rd_addr <= (_bank20_ram1_rd_addr_42 | (bank20_ram1_wt_rd_en.replicate(8) & bank20_ram1_wt_rd_addr))
    _bank21_ram0_rd_addr_43 = ((bank21_ram0_data_rd0_en.replicate(8) & bank21_ram0_data_rd0_addr) | (bank21_ram0_data_rd1_en.replicate(8) & bank21_ram0_data_rd1_addr))
    bank21_ram0_rd_addr <= (_bank21_ram0_rd_addr_43 | (bank21_ram0_wt_rd_en.replicate(8) & bank21_ram0_wt_rd_addr))
    _bank21_ram1_rd_addr_44 = ((bank21_ram1_data_rd0_en.replicate(8) & bank21_ram1_data_rd0_addr) | (bank21_ram1_data_rd1_en.replicate(8) & bank21_ram1_data_rd1_addr))
    bank21_ram1_rd_addr <= (_bank21_ram1_rd_addr_44 | (bank21_ram1_wt_rd_en.replicate(8) & bank21_ram1_wt_rd_addr))
    _bank22_ram0_rd_addr_45 = ((bank22_ram0_data_rd0_en.replicate(8) & bank22_ram0_data_rd0_addr) | (bank22_ram0_data_rd1_en.replicate(8) & bank22_ram0_data_rd1_addr))
    bank22_ram0_rd_addr <= (_bank22_ram0_rd_addr_45 | (bank22_ram0_wt_rd_en.replicate(8) & bank22_ram0_wt_rd_addr))
    _bank22_ram1_rd_addr_46 = ((bank22_ram1_data_rd0_en.replicate(8) & bank22_ram1_data_rd0_addr) | (bank22_ram1_data_rd1_en.replicate(8) & bank22_ram1_data_rd1_addr))
    bank22_ram1_rd_addr <= (_bank22_ram1_rd_addr_46 | (bank22_ram1_wt_rd_en.replicate(8) & bank22_ram1_wt_rd_addr))
    _bank23_ram0_rd_addr_47 = ((bank23_ram0_data_rd0_en.replicate(8) & bank23_ram0_data_rd0_addr) | (bank23_ram0_data_rd1_en.replicate(8) & bank23_ram0_data_rd1_addr))
    bank23_ram0_rd_addr <= (_bank23_ram0_rd_addr_47 | (bank23_ram0_wt_rd_en.replicate(8) & bank23_ram0_wt_rd_addr))
    _bank23_ram1_rd_addr_48 = ((bank23_ram1_data_rd0_en.replicate(8) & bank23_ram1_data_rd0_addr) | (bank23_ram1_data_rd1_en.replicate(8) & bank23_ram1_data_rd1_addr))
    bank23_ram1_rd_addr <= (_bank23_ram1_rd_addr_48 | (bank23_ram1_wt_rd_en.replicate(8) & bank23_ram1_wt_rd_addr))
    _bank24_ram0_rd_addr_49 = ((bank24_ram0_data_rd0_en.replicate(8) & bank24_ram0_data_rd0_addr) | (bank24_ram0_data_rd1_en.replicate(8) & bank24_ram0_data_rd1_addr))
    bank24_ram0_rd_addr <= (_bank24_ram0_rd_addr_49 | (bank24_ram0_wt_rd_en.replicate(8) & bank24_ram0_wt_rd_addr))
    _bank24_ram1_rd_addr_50 = ((bank24_ram1_data_rd0_en.replicate(8) & bank24_ram1_data_rd0_addr) | (bank24_ram1_data_rd1_en.replicate(8) & bank24_ram1_data_rd1_addr))
    bank24_ram1_rd_addr <= (_bank24_ram1_rd_addr_50 | (bank24_ram1_wt_rd_en.replicate(8) & bank24_ram1_wt_rd_addr))
    _bank25_ram0_rd_addr_51 = ((bank25_ram0_data_rd0_en.replicate(8) & bank25_ram0_data_rd0_addr) | (bank25_ram0_data_rd1_en.replicate(8) & bank25_ram0_data_rd1_addr))
    bank25_ram0_rd_addr <= (_bank25_ram0_rd_addr_51 | (bank25_ram0_wt_rd_en.replicate(8) & bank25_ram0_wt_rd_addr))
    _bank25_ram1_rd_addr_52 = ((bank25_ram1_data_rd0_en.replicate(8) & bank25_ram1_data_rd0_addr) | (bank25_ram1_data_rd1_en.replicate(8) & bank25_ram1_data_rd1_addr))
    bank25_ram1_rd_addr <= (_bank25_ram1_rd_addr_52 | (bank25_ram1_wt_rd_en.replicate(8) & bank25_ram1_wt_rd_addr))
    _bank26_ram0_rd_addr_53 = ((bank26_ram0_data_rd0_en.replicate(8) & bank26_ram0_data_rd0_addr) | (bank26_ram0_data_rd1_en.replicate(8) & bank26_ram0_data_rd1_addr))
    bank26_ram0_rd_addr <= (_bank26_ram0_rd_addr_53 | (bank26_ram0_wt_rd_en.replicate(8) & bank26_ram0_wt_rd_addr))
    _bank26_ram1_rd_addr_54 = ((bank26_ram1_data_rd0_en.replicate(8) & bank26_ram1_data_rd0_addr) | (bank26_ram1_data_rd1_en.replicate(8) & bank26_ram1_data_rd1_addr))
    bank26_ram1_rd_addr <= (_bank26_ram1_rd_addr_54 | (bank26_ram1_wt_rd_en.replicate(8) & bank26_ram1_wt_rd_addr))
    _bank27_ram0_rd_addr_55 = ((bank27_ram0_data_rd0_en.replicate(8) & bank27_ram0_data_rd0_addr) | (bank27_ram0_data_rd1_en.replicate(8) & bank27_ram0_data_rd1_addr))
    bank27_ram0_rd_addr <= (_bank27_ram0_rd_addr_55 | (bank27_ram0_wt_rd_en.replicate(8) & bank27_ram0_wt_rd_addr))
    _bank27_ram1_rd_addr_56 = ((bank27_ram1_data_rd0_en.replicate(8) & bank27_ram1_data_rd0_addr) | (bank27_ram1_data_rd1_en.replicate(8) & bank27_ram1_data_rd1_addr))
    bank27_ram1_rd_addr <= (_bank27_ram1_rd_addr_56 | (bank27_ram1_wt_rd_en.replicate(8) & bank27_ram1_wt_rd_addr))
    _bank28_ram0_rd_addr_57 = ((bank28_ram0_data_rd0_en.replicate(8) & bank28_ram0_data_rd0_addr) | (bank28_ram0_data_rd1_en.replicate(8) & bank28_ram0_data_rd1_addr))
    bank28_ram0_rd_addr <= (_bank28_ram0_rd_addr_57 | (bank28_ram0_wt_rd_en.replicate(8) & bank28_ram0_wt_rd_addr))
    _bank28_ram1_rd_addr_58 = ((bank28_ram1_data_rd0_en.replicate(8) & bank28_ram1_data_rd0_addr) | (bank28_ram1_data_rd1_en.replicate(8) & bank28_ram1_data_rd1_addr))
    bank28_ram1_rd_addr <= (_bank28_ram1_rd_addr_58 | (bank28_ram1_wt_rd_en.replicate(8) & bank28_ram1_wt_rd_addr))
    _bank29_ram0_rd_addr_59 = ((bank29_ram0_data_rd0_en.replicate(8) & bank29_ram0_data_rd0_addr) | (bank29_ram0_data_rd1_en.replicate(8) & bank29_ram0_data_rd1_addr))
    bank29_ram0_rd_addr <= (_bank29_ram0_rd_addr_59 | (bank29_ram0_wt_rd_en.replicate(8) & bank29_ram0_wt_rd_addr))
    _bank29_ram1_rd_addr_60 = ((bank29_ram1_data_rd0_en.replicate(8) & bank29_ram1_data_rd0_addr) | (bank29_ram1_data_rd1_en.replicate(8) & bank29_ram1_data_rd1_addr))
    bank29_ram1_rd_addr <= (_bank29_ram1_rd_addr_60 | (bank29_ram1_wt_rd_en.replicate(8) & bank29_ram1_wt_rd_addr))
    _bank30_ram0_rd_addr_61 = ((bank30_ram0_data_rd0_en.replicate(8) & bank30_ram0_data_rd0_addr) | (bank30_ram0_data_rd1_en.replicate(8) & bank30_ram0_data_rd1_addr))
    bank30_ram0_rd_addr <= (_bank30_ram0_rd_addr_61 | (bank30_ram0_wt_rd_en.replicate(8) & bank30_ram0_wt_rd_addr))
    _bank30_ram1_rd_addr_62 = ((bank30_ram1_data_rd0_en.replicate(8) & bank30_ram1_data_rd0_addr) | (bank30_ram1_data_rd1_en.replicate(8) & bank30_ram1_data_rd1_addr))
    bank30_ram1_rd_addr <= (_bank30_ram1_rd_addr_62 | (bank30_ram1_wt_rd_en.replicate(8) & bank30_ram1_wt_rd_addr))
    _bank31_ram0_rd_addr_63 = ((bank31_ram0_data_rd0_en.replicate(8) & bank31_ram0_data_rd0_addr) | (bank31_ram0_data_rd1_en.replicate(8) & bank31_ram0_data_rd1_addr))
    bank31_ram0_rd_addr <= (_bank31_ram0_rd_addr_63 | (bank31_ram0_wt_rd_en.replicate(8) & bank31_ram0_wt_rd_addr))
    _bank31_ram1_rd_addr_64 = ((bank31_ram1_data_rd0_en.replicate(8) & bank31_ram1_data_rd0_addr) | (bank31_ram1_data_rd1_en.replicate(8) & bank31_ram1_data_rd1_addr))
    bank31_ram1_rd_addr <= (_bank31_ram1_rd_addr_64 | (bank31_ram1_wt_rd_en.replicate(8) & bank31_ram1_wt_rd_addr))
    bank0_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(0, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank0_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(0, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank0_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(0, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank0_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(0, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank1_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(1, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank1_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(1, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank1_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(1, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank1_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(1, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank2_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(2, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank2_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(2, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank2_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(2, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank2_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(2, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank3_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(3, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank3_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(3, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank3_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(3, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank3_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(3, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank4_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(4, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank4_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(4, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank4_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(4, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank4_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(4, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank5_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(5, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank5_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(5, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank5_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(5, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank5_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(5, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank6_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(6, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank6_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(6, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank6_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(6, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank6_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(6, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank7_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(7, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank7_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(7, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank7_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(7, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank7_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(7, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank8_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(8, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank8_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(8, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank8_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(8, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank8_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(8, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank9_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(9, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank9_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(9, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank9_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(9, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank9_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(9, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank10_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(10, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank10_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(10, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank10_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(10, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank10_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(10, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank11_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(11, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank11_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(11, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank11_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(11, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank11_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(11, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank12_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(12, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank12_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(12, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank12_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(12, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank12_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(12, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank13_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(13, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank13_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(13, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank13_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(13, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank13_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(13, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank14_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(14, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank14_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(14, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank14_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(14, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank14_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(14, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank15_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(15, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank15_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(15, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank15_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(15, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank15_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(15, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank16_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(16, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank16_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(16, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank16_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(16, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank16_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(16, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank17_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(17, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank17_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(17, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank17_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(17, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank17_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(17, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank18_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(18, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank18_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(18, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank18_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(18, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank18_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(18, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank19_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(19, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank19_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(19, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank19_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(19, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank19_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(19, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank20_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(20, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank20_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(20, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank20_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(20, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank20_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(20, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank21_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(21, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank21_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(21, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank21_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(21, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank21_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(21, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank22_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(22, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank22_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(22, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank22_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(22, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank22_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(22, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank23_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(23, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank23_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(23, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank23_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(23, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank23_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(23, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank24_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(24, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank24_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(24, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank24_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(24, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank24_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(24, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank25_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(25, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank25_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(25, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank25_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(25, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank25_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(25, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank26_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(26, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank26_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(26, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank26_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(26, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank26_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(26, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank27_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(27, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank27_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(27, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank27_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(27, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank27_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(27, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank28_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(28, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank28_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(28, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank28_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(28, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank28_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(28, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank29_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(29, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank29_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(29, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank29_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(29, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank29_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(29, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank30_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(30, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank30_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(30, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank30_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(30, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank30_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(30, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank31_ram0_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(31, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(0, width: 32)))
    bank31_ram0_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(31, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(0, width: 32)))
    bank31_ram1_wr0_en_d0 <= ((cdma2buf_wr_en0 & (cdma2buf_wr_addr0[13..9].resize(32) == lit(31, width: 32))) & (cdma2buf_wr_addr0[0].resize(32) == lit(1, width: 32)))
    bank31_ram1_wr1_en_d0 <= ((cdma2buf_wr_en1 & (cdma2buf_wr_addr1[13..9].resize(32) == lit(31, width: 32))) & (cdma2buf_wr_addr1[0].resize(32) == lit(1, width: 32)))
    bank0_ram0_wr_en_d0 <= (bank0_ram0_wr0_en_d0 | bank0_ram0_wr1_en_d0)
    bank0_ram1_wr_en_d0 <= (bank0_ram1_wr0_en_d0 | bank0_ram1_wr1_en_d0)
    bank1_ram0_wr_en_d0 <= (bank1_ram0_wr0_en_d0 | bank1_ram0_wr1_en_d0)
    bank1_ram1_wr_en_d0 <= (bank1_ram1_wr0_en_d0 | bank1_ram1_wr1_en_d0)
    bank2_ram0_wr_en_d0 <= (bank2_ram0_wr0_en_d0 | bank2_ram0_wr1_en_d0)
    bank2_ram1_wr_en_d0 <= (bank2_ram1_wr0_en_d0 | bank2_ram1_wr1_en_d0)
    bank3_ram0_wr_en_d0 <= (bank3_ram0_wr0_en_d0 | bank3_ram0_wr1_en_d0)
    bank3_ram1_wr_en_d0 <= (bank3_ram1_wr0_en_d0 | bank3_ram1_wr1_en_d0)
    bank4_ram0_wr_en_d0 <= (bank4_ram0_wr0_en_d0 | bank4_ram0_wr1_en_d0)
    bank4_ram1_wr_en_d0 <= (bank4_ram1_wr0_en_d0 | bank4_ram1_wr1_en_d0)
    bank5_ram0_wr_en_d0 <= (bank5_ram0_wr0_en_d0 | bank5_ram0_wr1_en_d0)
    bank5_ram1_wr_en_d0 <= (bank5_ram1_wr0_en_d0 | bank5_ram1_wr1_en_d0)
    bank6_ram0_wr_en_d0 <= (bank6_ram0_wr0_en_d0 | bank6_ram0_wr1_en_d0)
    bank6_ram1_wr_en_d0 <= (bank6_ram1_wr0_en_d0 | bank6_ram1_wr1_en_d0)
    bank7_ram0_wr_en_d0 <= (bank7_ram0_wr0_en_d0 | bank7_ram0_wr1_en_d0)
    bank7_ram1_wr_en_d0 <= (bank7_ram1_wr0_en_d0 | bank7_ram1_wr1_en_d0)
    bank8_ram0_wr_en_d0 <= (bank8_ram0_wr0_en_d0 | bank8_ram0_wr1_en_d0)
    bank8_ram1_wr_en_d0 <= (bank8_ram1_wr0_en_d0 | bank8_ram1_wr1_en_d0)
    bank9_ram0_wr_en_d0 <= (bank9_ram0_wr0_en_d0 | bank9_ram0_wr1_en_d0)
    bank9_ram1_wr_en_d0 <= (bank9_ram1_wr0_en_d0 | bank9_ram1_wr1_en_d0)
    bank10_ram0_wr_en_d0 <= (bank10_ram0_wr0_en_d0 | bank10_ram0_wr1_en_d0)
    bank10_ram1_wr_en_d0 <= (bank10_ram1_wr0_en_d0 | bank10_ram1_wr1_en_d0)
    bank11_ram0_wr_en_d0 <= (bank11_ram0_wr0_en_d0 | bank11_ram0_wr1_en_d0)
    bank11_ram1_wr_en_d0 <= (bank11_ram1_wr0_en_d0 | bank11_ram1_wr1_en_d0)
    bank12_ram0_wr_en_d0 <= (bank12_ram0_wr0_en_d0 | bank12_ram0_wr1_en_d0)
    bank12_ram1_wr_en_d0 <= (bank12_ram1_wr0_en_d0 | bank12_ram1_wr1_en_d0)
    bank13_ram0_wr_en_d0 <= (bank13_ram0_wr0_en_d0 | bank13_ram0_wr1_en_d0)
    bank13_ram1_wr_en_d0 <= (bank13_ram1_wr0_en_d0 | bank13_ram1_wr1_en_d0)
    bank14_ram0_wr_en_d0 <= (bank14_ram0_wr0_en_d0 | bank14_ram0_wr1_en_d0)
    bank14_ram1_wr_en_d0 <= (bank14_ram1_wr0_en_d0 | bank14_ram1_wr1_en_d0)
    bank15_ram0_wr_en_d0 <= (bank15_ram0_wr0_en_d0 | bank15_ram0_wr1_en_d0)
    bank15_ram1_wr_en_d0 <= (bank15_ram1_wr0_en_d0 | bank15_ram1_wr1_en_d0)
    bank16_ram0_wr_en_d0 <= (bank16_ram0_wr0_en_d0 | bank16_ram0_wr1_en_d0)
    bank16_ram1_wr_en_d0 <= (bank16_ram1_wr0_en_d0 | bank16_ram1_wr1_en_d0)
    bank17_ram0_wr_en_d0 <= (bank17_ram0_wr0_en_d0 | bank17_ram0_wr1_en_d0)
    bank17_ram1_wr_en_d0 <= (bank17_ram1_wr0_en_d0 | bank17_ram1_wr1_en_d0)
    bank18_ram0_wr_en_d0 <= (bank18_ram0_wr0_en_d0 | bank18_ram0_wr1_en_d0)
    bank18_ram1_wr_en_d0 <= (bank18_ram1_wr0_en_d0 | bank18_ram1_wr1_en_d0)
    bank19_ram0_wr_en_d0 <= (bank19_ram0_wr0_en_d0 | bank19_ram0_wr1_en_d0)
    bank19_ram1_wr_en_d0 <= (bank19_ram1_wr0_en_d0 | bank19_ram1_wr1_en_d0)
    bank20_ram0_wr_en_d0 <= (bank20_ram0_wr0_en_d0 | bank20_ram0_wr1_en_d0)
    bank20_ram1_wr_en_d0 <= (bank20_ram1_wr0_en_d0 | bank20_ram1_wr1_en_d0)
    bank21_ram0_wr_en_d0 <= (bank21_ram0_wr0_en_d0 | bank21_ram0_wr1_en_d0)
    bank21_ram1_wr_en_d0 <= (bank21_ram1_wr0_en_d0 | bank21_ram1_wr1_en_d0)
    bank22_ram0_wr_en_d0 <= (bank22_ram0_wr0_en_d0 | bank22_ram0_wr1_en_d0)
    bank22_ram1_wr_en_d0 <= (bank22_ram1_wr0_en_d0 | bank22_ram1_wr1_en_d0)
    bank23_ram0_wr_en_d0 <= (bank23_ram0_wr0_en_d0 | bank23_ram0_wr1_en_d0)
    bank23_ram1_wr_en_d0 <= (bank23_ram1_wr0_en_d0 | bank23_ram1_wr1_en_d0)
    bank24_ram0_wr_en_d0 <= (bank24_ram0_wr0_en_d0 | bank24_ram0_wr1_en_d0)
    bank24_ram1_wr_en_d0 <= (bank24_ram1_wr0_en_d0 | bank24_ram1_wr1_en_d0)
    bank25_ram0_wr_en_d0 <= (bank25_ram0_wr0_en_d0 | bank25_ram0_wr1_en_d0)
    bank25_ram1_wr_en_d0 <= (bank25_ram1_wr0_en_d0 | bank25_ram1_wr1_en_d0)
    bank26_ram0_wr_en_d0 <= (bank26_ram0_wr0_en_d0 | bank26_ram0_wr1_en_d0)
    bank26_ram1_wr_en_d0 <= (bank26_ram1_wr0_en_d0 | bank26_ram1_wr1_en_d0)
    bank27_ram0_wr_en_d0 <= (bank27_ram0_wr0_en_d0 | bank27_ram0_wr1_en_d0)
    bank27_ram1_wr_en_d0 <= (bank27_ram1_wr0_en_d0 | bank27_ram1_wr1_en_d0)
    bank28_ram0_wr_en_d0 <= (bank28_ram0_wr0_en_d0 | bank28_ram0_wr1_en_d0)
    bank28_ram1_wr_en_d0 <= (bank28_ram1_wr0_en_d0 | bank28_ram1_wr1_en_d0)
    bank29_ram0_wr_en_d0 <= (bank29_ram0_wr0_en_d0 | bank29_ram0_wr1_en_d0)
    bank29_ram1_wr_en_d0 <= (bank29_ram1_wr0_en_d0 | bank29_ram1_wr1_en_d0)
    bank30_ram0_wr_en_d0 <= (bank30_ram0_wr0_en_d0 | bank30_ram0_wr1_en_d0)
    bank30_ram1_wr_en_d0 <= (bank30_ram1_wr0_en_d0 | bank30_ram1_wr1_en_d0)
    bank31_ram0_wr_en_d0 <= (bank31_ram0_wr0_en_d0 | bank31_ram0_wr1_en_d0)
    bank31_ram1_wr_en_d0 <= (bank31_ram1_wr0_en_d0 | bank31_ram1_wr1_en_d0)
    bank0_wr0_en_d0 <= (bank0_ram0_wr0_en_d0 | bank0_ram1_wr0_en_d0)
    bank1_wr0_en_d0 <= (bank1_ram0_wr0_en_d0 | bank1_ram1_wr0_en_d0)
    bank2_wr0_en_d0 <= (bank2_ram0_wr0_en_d0 | bank2_ram1_wr0_en_d0)
    bank3_wr0_en_d0 <= (bank3_ram0_wr0_en_d0 | bank3_ram1_wr0_en_d0)
    bank4_wr0_en_d0 <= (bank4_ram0_wr0_en_d0 | bank4_ram1_wr0_en_d0)
    bank5_wr0_en_d0 <= (bank5_ram0_wr0_en_d0 | bank5_ram1_wr0_en_d0)
    bank6_wr0_en_d0 <= (bank6_ram0_wr0_en_d0 | bank6_ram1_wr0_en_d0)
    bank7_wr0_en_d0 <= (bank7_ram0_wr0_en_d0 | bank7_ram1_wr0_en_d0)
    bank8_wr0_en_d0 <= (bank8_ram0_wr0_en_d0 | bank8_ram1_wr0_en_d0)
    bank9_wr0_en_d0 <= (bank9_ram0_wr0_en_d0 | bank9_ram1_wr0_en_d0)
    bank10_wr0_en_d0 <= (bank10_ram0_wr0_en_d0 | bank10_ram1_wr0_en_d0)
    bank11_wr0_en_d0 <= (bank11_ram0_wr0_en_d0 | bank11_ram1_wr0_en_d0)
    bank12_wr0_en_d0 <= (bank12_ram0_wr0_en_d0 | bank12_ram1_wr0_en_d0)
    bank13_wr0_en_d0 <= (bank13_ram0_wr0_en_d0 | bank13_ram1_wr0_en_d0)
    bank14_wr0_en_d0 <= (bank14_ram0_wr0_en_d0 | bank14_ram1_wr0_en_d0)
    bank15_wr0_en_d0 <= (bank15_ram0_wr0_en_d0 | bank15_ram1_wr0_en_d0)
    bank16_wr0_en_d0 <= (bank16_ram0_wr0_en_d0 | bank16_ram1_wr0_en_d0)
    bank17_wr0_en_d0 <= (bank17_ram0_wr0_en_d0 | bank17_ram1_wr0_en_d0)
    bank18_wr0_en_d0 <= (bank18_ram0_wr0_en_d0 | bank18_ram1_wr0_en_d0)
    bank19_wr0_en_d0 <= (bank19_ram0_wr0_en_d0 | bank19_ram1_wr0_en_d0)
    bank20_wr0_en_d0 <= (bank20_ram0_wr0_en_d0 | bank20_ram1_wr0_en_d0)
    bank21_wr0_en_d0 <= (bank21_ram0_wr0_en_d0 | bank21_ram1_wr0_en_d0)
    bank22_wr0_en_d0 <= (bank22_ram0_wr0_en_d0 | bank22_ram1_wr0_en_d0)
    bank23_wr0_en_d0 <= (bank23_ram0_wr0_en_d0 | bank23_ram1_wr0_en_d0)
    bank24_wr0_en_d0 <= (bank24_ram0_wr0_en_d0 | bank24_ram1_wr0_en_d0)
    bank25_wr0_en_d0 <= (bank25_ram0_wr0_en_d0 | bank25_ram1_wr0_en_d0)
    bank26_wr0_en_d0 <= (bank26_ram0_wr0_en_d0 | bank26_ram1_wr0_en_d0)
    bank27_wr0_en_d0 <= (bank27_ram0_wr0_en_d0 | bank27_ram1_wr0_en_d0)
    bank28_wr0_en_d0 <= (bank28_ram0_wr0_en_d0 | bank28_ram1_wr0_en_d0)
    bank29_wr0_en_d0 <= (bank29_ram0_wr0_en_d0 | bank29_ram1_wr0_en_d0)
    bank30_wr0_en_d0 <= (bank30_ram0_wr0_en_d0 | bank30_ram1_wr0_en_d0)
    bank31_wr0_en_d0 <= (bank31_ram0_wr0_en_d0 | bank31_ram1_wr0_en_d0)
    bank0_wr1_en_d0 <= (bank0_ram0_wr1_en_d0 | bank0_ram1_wr1_en_d0)
    bank1_wr1_en_d0 <= (bank1_ram0_wr1_en_d0 | bank1_ram1_wr1_en_d0)
    bank2_wr1_en_d0 <= (bank2_ram0_wr1_en_d0 | bank2_ram1_wr1_en_d0)
    bank3_wr1_en_d0 <= (bank3_ram0_wr1_en_d0 | bank3_ram1_wr1_en_d0)
    bank4_wr1_en_d0 <= (bank4_ram0_wr1_en_d0 | bank4_ram1_wr1_en_d0)
    bank5_wr1_en_d0 <= (bank5_ram0_wr1_en_d0 | bank5_ram1_wr1_en_d0)
    bank6_wr1_en_d0 <= (bank6_ram0_wr1_en_d0 | bank6_ram1_wr1_en_d0)
    bank7_wr1_en_d0 <= (bank7_ram0_wr1_en_d0 | bank7_ram1_wr1_en_d0)
    bank8_wr1_en_d0 <= (bank8_ram0_wr1_en_d0 | bank8_ram1_wr1_en_d0)
    bank9_wr1_en_d0 <= (bank9_ram0_wr1_en_d0 | bank9_ram1_wr1_en_d0)
    bank10_wr1_en_d0 <= (bank10_ram0_wr1_en_d0 | bank10_ram1_wr1_en_d0)
    bank11_wr1_en_d0 <= (bank11_ram0_wr1_en_d0 | bank11_ram1_wr1_en_d0)
    bank12_wr1_en_d0 <= (bank12_ram0_wr1_en_d0 | bank12_ram1_wr1_en_d0)
    bank13_wr1_en_d0 <= (bank13_ram0_wr1_en_d0 | bank13_ram1_wr1_en_d0)
    bank14_wr1_en_d0 <= (bank14_ram0_wr1_en_d0 | bank14_ram1_wr1_en_d0)
    bank15_wr1_en_d0 <= (bank15_ram0_wr1_en_d0 | bank15_ram1_wr1_en_d0)
    bank16_wr1_en_d0 <= (bank16_ram0_wr1_en_d0 | bank16_ram1_wr1_en_d0)
    bank17_wr1_en_d0 <= (bank17_ram0_wr1_en_d0 | bank17_ram1_wr1_en_d0)
    bank18_wr1_en_d0 <= (bank18_ram0_wr1_en_d0 | bank18_ram1_wr1_en_d0)
    bank19_wr1_en_d0 <= (bank19_ram0_wr1_en_d0 | bank19_ram1_wr1_en_d0)
    bank20_wr1_en_d0 <= (bank20_ram0_wr1_en_d0 | bank20_ram1_wr1_en_d0)
    bank21_wr1_en_d0 <= (bank21_ram0_wr1_en_d0 | bank21_ram1_wr1_en_d0)
    bank22_wr1_en_d0 <= (bank22_ram0_wr1_en_d0 | bank22_ram1_wr1_en_d0)
    bank23_wr1_en_d0 <= (bank23_ram0_wr1_en_d0 | bank23_ram1_wr1_en_d0)
    bank24_wr1_en_d0 <= (bank24_ram0_wr1_en_d0 | bank24_ram1_wr1_en_d0)
    bank25_wr1_en_d0 <= (bank25_ram0_wr1_en_d0 | bank25_ram1_wr1_en_d0)
    bank26_wr1_en_d0 <= (bank26_ram0_wr1_en_d0 | bank26_ram1_wr1_en_d0)
    bank27_wr1_en_d0 <= (bank27_ram0_wr1_en_d0 | bank27_ram1_wr1_en_d0)
    bank28_wr1_en_d0 <= (bank28_ram0_wr1_en_d0 | bank28_ram1_wr1_en_d0)
    bank29_wr1_en_d0 <= (bank29_ram0_wr1_en_d0 | bank29_ram1_wr1_en_d0)
    bank30_wr1_en_d0 <= (bank30_ram0_wr1_en_d0 | bank30_ram1_wr1_en_d0)
    bank31_wr1_en_d0 <= (bank31_ram0_wr1_en_d0 | bank31_ram1_wr1_en_d0)
    _bank0_wr_addr_d1_65 = ((bank0_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank0_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank0_wr_addr_d1 <= (_bank0_wr_addr_d1_65 | lit(0, width: 14))
    _bank0_wr_data_d1_66 = ((bank0_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank0_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank0_wr_data_d1 <= (_bank0_wr_data_d1_66 | lit(0, width: 64))
    _bank1_wr_addr_d1_67 = ((bank1_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank1_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank1_wr_addr_d1 <= (_bank1_wr_addr_d1_67 | lit(0, width: 14))
    _bank1_wr_data_d1_68 = ((bank1_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank1_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank1_wr_data_d1 <= (_bank1_wr_data_d1_68 | lit(0, width: 64))
    _bank2_wr_addr_d1_69 = ((bank2_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank2_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank2_wr_addr_d1 <= (_bank2_wr_addr_d1_69 | lit(0, width: 14))
    _bank2_wr_data_d1_70 = ((bank2_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank2_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank2_wr_data_d1 <= (_bank2_wr_data_d1_70 | lit(0, width: 64))
    _bank3_wr_addr_d1_71 = ((bank3_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank3_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank3_wr_addr_d1 <= (_bank3_wr_addr_d1_71 | lit(0, width: 14))
    _bank3_wr_data_d1_72 = ((bank3_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank3_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank3_wr_data_d1 <= (_bank3_wr_data_d1_72 | lit(0, width: 64))
    _bank4_wr_addr_d1_73 = ((bank4_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank4_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank4_wr_addr_d1 <= (_bank4_wr_addr_d1_73 | lit(0, width: 14))
    _bank4_wr_data_d1_74 = ((bank4_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank4_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank4_wr_data_d1 <= (_bank4_wr_data_d1_74 | lit(0, width: 64))
    _bank5_wr_addr_d1_75 = ((bank5_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank5_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank5_wr_addr_d1 <= (_bank5_wr_addr_d1_75 | lit(0, width: 14))
    _bank5_wr_data_d1_76 = ((bank5_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank5_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank5_wr_data_d1 <= (_bank5_wr_data_d1_76 | lit(0, width: 64))
    _bank6_wr_addr_d1_77 = ((bank6_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank6_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank6_wr_addr_d1 <= (_bank6_wr_addr_d1_77 | lit(0, width: 14))
    _bank6_wr_data_d1_78 = ((bank6_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank6_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank6_wr_data_d1 <= (_bank6_wr_data_d1_78 | lit(0, width: 64))
    _bank7_wr_addr_d1_79 = ((bank7_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank7_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank7_wr_addr_d1 <= (_bank7_wr_addr_d1_79 | lit(0, width: 14))
    _bank7_wr_data_d1_80 = ((bank7_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank7_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank7_wr_data_d1 <= (_bank7_wr_data_d1_80 | lit(0, width: 64))
    _bank8_wr_addr_d1_81 = ((bank8_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank8_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank8_wr_addr_d1 <= (_bank8_wr_addr_d1_81 | lit(0, width: 14))
    _bank8_wr_data_d1_82 = ((bank8_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank8_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank8_wr_data_d1 <= (_bank8_wr_data_d1_82 | lit(0, width: 64))
    _bank9_wr_addr_d1_83 = ((bank9_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank9_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank9_wr_addr_d1 <= (_bank9_wr_addr_d1_83 | lit(0, width: 14))
    _bank9_wr_data_d1_84 = ((bank9_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank9_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank9_wr_data_d1 <= (_bank9_wr_data_d1_84 | lit(0, width: 64))
    _bank10_wr_addr_d1_85 = ((bank10_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank10_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank10_wr_addr_d1 <= (_bank10_wr_addr_d1_85 | lit(0, width: 14))
    _bank10_wr_data_d1_86 = ((bank10_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank10_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank10_wr_data_d1 <= (_bank10_wr_data_d1_86 | lit(0, width: 64))
    _bank11_wr_addr_d1_87 = ((bank11_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank11_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank11_wr_addr_d1 <= (_bank11_wr_addr_d1_87 | lit(0, width: 14))
    _bank11_wr_data_d1_88 = ((bank11_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank11_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank11_wr_data_d1 <= (_bank11_wr_data_d1_88 | lit(0, width: 64))
    _bank12_wr_addr_d1_89 = ((bank12_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank12_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank12_wr_addr_d1 <= (_bank12_wr_addr_d1_89 | lit(0, width: 14))
    _bank12_wr_data_d1_90 = ((bank12_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank12_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank12_wr_data_d1 <= (_bank12_wr_data_d1_90 | lit(0, width: 64))
    _bank13_wr_addr_d1_91 = ((bank13_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank13_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank13_wr_addr_d1 <= (_bank13_wr_addr_d1_91 | lit(0, width: 14))
    _bank13_wr_data_d1_92 = ((bank13_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank13_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank13_wr_data_d1 <= (_bank13_wr_data_d1_92 | lit(0, width: 64))
    _bank14_wr_addr_d1_93 = ((bank14_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank14_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank14_wr_addr_d1 <= (_bank14_wr_addr_d1_93 | lit(0, width: 14))
    _bank14_wr_data_d1_94 = ((bank14_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank14_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank14_wr_data_d1 <= (_bank14_wr_data_d1_94 | lit(0, width: 64))
    _bank15_wr_addr_d1_95 = ((bank15_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank15_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank15_wr_addr_d1 <= (_bank15_wr_addr_d1_95 | lit(0, width: 14))
    _bank15_wr_data_d1_96 = ((bank15_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank15_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank15_wr_data_d1 <= (_bank15_wr_data_d1_96 | lit(0, width: 64))
    _bank16_wr_addr_d1_97 = ((bank16_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank16_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank16_wr_addr_d1 <= (_bank16_wr_addr_d1_97 | lit(0, width: 14))
    _bank16_wr_data_d1_98 = ((bank16_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank16_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank16_wr_data_d1 <= (_bank16_wr_data_d1_98 | lit(0, width: 64))
    _bank17_wr_addr_d1_99 = ((bank17_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank17_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank17_wr_addr_d1 <= (_bank17_wr_addr_d1_99 | lit(0, width: 14))
    _bank17_wr_data_d1_100 = ((bank17_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank17_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank17_wr_data_d1 <= (_bank17_wr_data_d1_100 | lit(0, width: 64))
    _bank18_wr_addr_d1_101 = ((bank18_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank18_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank18_wr_addr_d1 <= (_bank18_wr_addr_d1_101 | lit(0, width: 14))
    _bank18_wr_data_d1_102 = ((bank18_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank18_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank18_wr_data_d1 <= (_bank18_wr_data_d1_102 | lit(0, width: 64))
    _bank19_wr_addr_d1_103 = ((bank19_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank19_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank19_wr_addr_d1 <= (_bank19_wr_addr_d1_103 | lit(0, width: 14))
    _bank19_wr_data_d1_104 = ((bank19_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank19_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank19_wr_data_d1 <= (_bank19_wr_data_d1_104 | lit(0, width: 64))
    _bank20_wr_addr_d1_105 = ((bank20_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank20_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank20_wr_addr_d1 <= (_bank20_wr_addr_d1_105 | lit(0, width: 14))
    _bank20_wr_data_d1_106 = ((bank20_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank20_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank20_wr_data_d1 <= (_bank20_wr_data_d1_106 | lit(0, width: 64))
    _bank21_wr_addr_d1_107 = ((bank21_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank21_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank21_wr_addr_d1 <= (_bank21_wr_addr_d1_107 | lit(0, width: 14))
    _bank21_wr_data_d1_108 = ((bank21_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank21_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank21_wr_data_d1 <= (_bank21_wr_data_d1_108 | lit(0, width: 64))
    _bank22_wr_addr_d1_109 = ((bank22_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank22_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank22_wr_addr_d1 <= (_bank22_wr_addr_d1_109 | lit(0, width: 14))
    _bank22_wr_data_d1_110 = ((bank22_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank22_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank22_wr_data_d1 <= (_bank22_wr_data_d1_110 | lit(0, width: 64))
    _bank23_wr_addr_d1_111 = ((bank23_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank23_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank23_wr_addr_d1 <= (_bank23_wr_addr_d1_111 | lit(0, width: 14))
    _bank23_wr_data_d1_112 = ((bank23_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank23_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank23_wr_data_d1 <= (_bank23_wr_data_d1_112 | lit(0, width: 64))
    _bank24_wr_addr_d1_113 = ((bank24_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank24_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank24_wr_addr_d1 <= (_bank24_wr_addr_d1_113 | lit(0, width: 14))
    _bank24_wr_data_d1_114 = ((bank24_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank24_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank24_wr_data_d1 <= (_bank24_wr_data_d1_114 | lit(0, width: 64))
    _bank25_wr_addr_d1_115 = ((bank25_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank25_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank25_wr_addr_d1 <= (_bank25_wr_addr_d1_115 | lit(0, width: 14))
    _bank25_wr_data_d1_116 = ((bank25_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank25_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank25_wr_data_d1 <= (_bank25_wr_data_d1_116 | lit(0, width: 64))
    _bank26_wr_addr_d1_117 = ((bank26_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank26_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank26_wr_addr_d1 <= (_bank26_wr_addr_d1_117 | lit(0, width: 14))
    _bank26_wr_data_d1_118 = ((bank26_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank26_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank26_wr_data_d1 <= (_bank26_wr_data_d1_118 | lit(0, width: 64))
    _bank27_wr_addr_d1_119 = ((bank27_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank27_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank27_wr_addr_d1 <= (_bank27_wr_addr_d1_119 | lit(0, width: 14))
    _bank27_wr_data_d1_120 = ((bank27_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank27_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank27_wr_data_d1 <= (_bank27_wr_data_d1_120 | lit(0, width: 64))
    _bank28_wr_addr_d1_121 = ((bank28_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank28_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank28_wr_addr_d1 <= (_bank28_wr_addr_d1_121 | lit(0, width: 14))
    _bank28_wr_data_d1_122 = ((bank28_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank28_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank28_wr_data_d1 <= (_bank28_wr_data_d1_122 | lit(0, width: 64))
    _bank29_wr_addr_d1_123 = ((bank29_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank29_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank29_wr_addr_d1 <= (_bank29_wr_addr_d1_123 | lit(0, width: 14))
    _bank29_wr_data_d1_124 = ((bank29_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank29_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank29_wr_data_d1 <= (_bank29_wr_data_d1_124 | lit(0, width: 64))
    _bank30_wr_addr_d1_125 = ((bank30_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank30_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank30_wr_addr_d1 <= (_bank30_wr_addr_d1_125 | lit(0, width: 14))
    _bank30_wr_data_d1_126 = ((bank30_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank30_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank30_wr_data_d1 <= (_bank30_wr_data_d1_126 | lit(0, width: 64))
    _bank31_wr_addr_d1_127 = ((bank31_wr0_en_d1.replicate(14) & cdma2buf_wr_addr0_d1) | (bank31_wr1_en_d1.replicate(14) & cdma2buf_wr_addr1_d1))
    bank31_wr_addr_d1 <= (_bank31_wr_addr_d1_127 | lit(0, width: 14))
    _bank31_wr_data_d1_128 = ((bank31_wr0_en_d1.replicate(64) & cdma2buf_wr_data0_d1) | (bank31_wr1_en_d1.replicate(64) & cdma2buf_wr_data1_d1))
    bank31_wr_data_d1 <= (_bank31_wr_data_d1_128 | lit(0, width: 64))
    sc2buf_dat_rd_en0 <= sc2buf_dat_rd_en
    sc2buf_dat_rd_en1 <= (sc2buf_dat_rd_en & sc2buf_dat_rd_next1_en)
    bank0_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank0_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank0_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank0_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank1_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank1_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank1_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank1_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank2_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank2_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank2_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank2_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank3_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank3_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank3_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank3_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank4_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank4_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank4_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank4_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank5_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank5_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank5_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank5_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank6_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank6_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank6_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank6_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank7_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank7_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank7_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank7_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank8_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank8_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank8_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank8_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank9_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank9_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank9_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank9_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank10_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank10_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank10_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank10_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank11_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank11_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank11_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank11_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank12_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank12_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank12_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank12_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank13_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank13_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank13_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank13_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank14_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank14_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank14_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank14_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank15_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank15_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank15_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank15_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank16_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank16_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank16_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank16_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank17_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank17_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank17_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank17_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank18_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank18_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank18_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank18_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank19_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank19_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank19_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank19_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank20_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank20_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank20_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank20_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank21_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank21_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank21_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank21_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank22_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank22_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank22_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank22_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank23_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank23_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank23_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank23_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank24_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank24_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank24_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank24_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank25_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank25_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank25_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank25_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank26_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank26_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank26_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank26_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank27_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank27_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank27_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank27_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank28_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank28_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank28_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank28_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank29_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank29_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank29_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank29_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank30_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank30_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank30_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank30_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank31_ram0_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(0, width: 32)))
    bank31_ram0_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(0, width: 32)))
    bank31_ram1_data_rd0_en <= ((sc2buf_dat_rd_en0 & (sc2buf_dat_rd_addr0[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_dat_rd_addr0[0].resize(32) == lit(1, width: 32)))
    bank31_ram1_data_rd1_en <= ((sc2buf_dat_rd_en1 & (sc2buf_dat_rd_addr1[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_dat_rd_addr1[0].resize(32) == lit(1, width: 32)))
    bank0_ram0_data_rd0_addr <= (bank0_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank0_ram0_data_rd1_addr <= (bank0_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank0_ram1_data_rd0_addr <= (bank0_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank0_ram1_data_rd1_addr <= (bank0_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank1_ram0_data_rd0_addr <= (bank1_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank1_ram0_data_rd1_addr <= (bank1_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank1_ram1_data_rd0_addr <= (bank1_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank1_ram1_data_rd1_addr <= (bank1_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank2_ram0_data_rd0_addr <= (bank2_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank2_ram0_data_rd1_addr <= (bank2_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank2_ram1_data_rd0_addr <= (bank2_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank2_ram1_data_rd1_addr <= (bank2_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank3_ram0_data_rd0_addr <= (bank3_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank3_ram0_data_rd1_addr <= (bank3_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank3_ram1_data_rd0_addr <= (bank3_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank3_ram1_data_rd1_addr <= (bank3_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank4_ram0_data_rd0_addr <= (bank4_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank4_ram0_data_rd1_addr <= (bank4_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank4_ram1_data_rd0_addr <= (bank4_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank4_ram1_data_rd1_addr <= (bank4_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank5_ram0_data_rd0_addr <= (bank5_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank5_ram0_data_rd1_addr <= (bank5_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank5_ram1_data_rd0_addr <= (bank5_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank5_ram1_data_rd1_addr <= (bank5_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank6_ram0_data_rd0_addr <= (bank6_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank6_ram0_data_rd1_addr <= (bank6_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank6_ram1_data_rd0_addr <= (bank6_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank6_ram1_data_rd1_addr <= (bank6_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank7_ram0_data_rd0_addr <= (bank7_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank7_ram0_data_rd1_addr <= (bank7_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank7_ram1_data_rd0_addr <= (bank7_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank7_ram1_data_rd1_addr <= (bank7_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank8_ram0_data_rd0_addr <= (bank8_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank8_ram0_data_rd1_addr <= (bank8_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank8_ram1_data_rd0_addr <= (bank8_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank8_ram1_data_rd1_addr <= (bank8_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank9_ram0_data_rd0_addr <= (bank9_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank9_ram0_data_rd1_addr <= (bank9_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank9_ram1_data_rd0_addr <= (bank9_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank9_ram1_data_rd1_addr <= (bank9_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank10_ram0_data_rd0_addr <= (bank10_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank10_ram0_data_rd1_addr <= (bank10_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank10_ram1_data_rd0_addr <= (bank10_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank10_ram1_data_rd1_addr <= (bank10_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank11_ram0_data_rd0_addr <= (bank11_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank11_ram0_data_rd1_addr <= (bank11_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank11_ram1_data_rd0_addr <= (bank11_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank11_ram1_data_rd1_addr <= (bank11_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank12_ram0_data_rd0_addr <= (bank12_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank12_ram0_data_rd1_addr <= (bank12_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank12_ram1_data_rd0_addr <= (bank12_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank12_ram1_data_rd1_addr <= (bank12_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank13_ram0_data_rd0_addr <= (bank13_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank13_ram0_data_rd1_addr <= (bank13_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank13_ram1_data_rd0_addr <= (bank13_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank13_ram1_data_rd1_addr <= (bank13_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank14_ram0_data_rd0_addr <= (bank14_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank14_ram0_data_rd1_addr <= (bank14_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank14_ram1_data_rd0_addr <= (bank14_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank14_ram1_data_rd1_addr <= (bank14_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank15_ram0_data_rd0_addr <= (bank15_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank15_ram0_data_rd1_addr <= (bank15_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank15_ram1_data_rd0_addr <= (bank15_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank15_ram1_data_rd1_addr <= (bank15_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank16_ram0_data_rd0_addr <= (bank16_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank16_ram0_data_rd1_addr <= (bank16_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank16_ram1_data_rd0_addr <= (bank16_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank16_ram1_data_rd1_addr <= (bank16_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank17_ram0_data_rd0_addr <= (bank17_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank17_ram0_data_rd1_addr <= (bank17_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank17_ram1_data_rd0_addr <= (bank17_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank17_ram1_data_rd1_addr <= (bank17_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank18_ram0_data_rd0_addr <= (bank18_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank18_ram0_data_rd1_addr <= (bank18_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank18_ram1_data_rd0_addr <= (bank18_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank18_ram1_data_rd1_addr <= (bank18_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank19_ram0_data_rd0_addr <= (bank19_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank19_ram0_data_rd1_addr <= (bank19_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank19_ram1_data_rd0_addr <= (bank19_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank19_ram1_data_rd1_addr <= (bank19_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank20_ram0_data_rd0_addr <= (bank20_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank20_ram0_data_rd1_addr <= (bank20_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank20_ram1_data_rd0_addr <= (bank20_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank20_ram1_data_rd1_addr <= (bank20_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank21_ram0_data_rd0_addr <= (bank21_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank21_ram0_data_rd1_addr <= (bank21_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank21_ram1_data_rd0_addr <= (bank21_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank21_ram1_data_rd1_addr <= (bank21_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank22_ram0_data_rd0_addr <= (bank22_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank22_ram0_data_rd1_addr <= (bank22_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank22_ram1_data_rd0_addr <= (bank22_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank22_ram1_data_rd1_addr <= (bank22_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank23_ram0_data_rd0_addr <= (bank23_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank23_ram0_data_rd1_addr <= (bank23_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank23_ram1_data_rd0_addr <= (bank23_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank23_ram1_data_rd1_addr <= (bank23_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank24_ram0_data_rd0_addr <= (bank24_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank24_ram0_data_rd1_addr <= (bank24_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank24_ram1_data_rd0_addr <= (bank24_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank24_ram1_data_rd1_addr <= (bank24_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank25_ram0_data_rd0_addr <= (bank25_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank25_ram0_data_rd1_addr <= (bank25_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank25_ram1_data_rd0_addr <= (bank25_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank25_ram1_data_rd1_addr <= (bank25_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank26_ram0_data_rd0_addr <= (bank26_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank26_ram0_data_rd1_addr <= (bank26_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank26_ram1_data_rd0_addr <= (bank26_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank26_ram1_data_rd1_addr <= (bank26_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank27_ram0_data_rd0_addr <= (bank27_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank27_ram0_data_rd1_addr <= (bank27_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank27_ram1_data_rd0_addr <= (bank27_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank27_ram1_data_rd1_addr <= (bank27_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank28_ram0_data_rd0_addr <= (bank28_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank28_ram0_data_rd1_addr <= (bank28_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank28_ram1_data_rd0_addr <= (bank28_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank28_ram1_data_rd1_addr <= (bank28_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank29_ram0_data_rd0_addr <= (bank29_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank29_ram0_data_rd1_addr <= (bank29_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank29_ram1_data_rd0_addr <= (bank29_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank29_ram1_data_rd1_addr <= (bank29_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank30_ram0_data_rd0_addr <= (bank30_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank30_ram0_data_rd1_addr <= (bank30_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank30_ram1_data_rd0_addr <= (bank30_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank30_ram1_data_rd1_addr <= (bank30_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank31_ram0_data_rd0_addr <= (bank31_ram0_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank31_ram0_data_rd1_addr <= (bank31_ram0_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank31_ram1_data_rd0_addr <= (bank31_ram1_data_rd0_en.replicate(8) & sc2buf_dat_rd_addr0[8..1])
    bank31_ram1_data_rd1_addr <= (bank31_ram1_data_rd1_en.replicate(8) & sc2buf_dat_rd_addr1[8..1])
    bank0_ram0_data_rd0_valid <= bank0_ram0_data_rd0_en_d2
    bank0_ram0_data_rd1_valid <= bank0_ram0_data_rd1_en_d2
    bank0_ram1_data_rd0_valid <= bank0_ram1_data_rd0_en_d2
    bank0_ram1_data_rd1_valid <= bank0_ram1_data_rd1_en_d2
    bank1_ram0_data_rd0_valid <= bank1_ram0_data_rd0_en_d2
    bank1_ram0_data_rd1_valid <= bank1_ram0_data_rd1_en_d2
    bank1_ram1_data_rd0_valid <= bank1_ram1_data_rd0_en_d2
    bank1_ram1_data_rd1_valid <= bank1_ram1_data_rd1_en_d2
    bank2_ram0_data_rd0_valid <= bank2_ram0_data_rd0_en_d2
    bank2_ram0_data_rd1_valid <= bank2_ram0_data_rd1_en_d2
    bank2_ram1_data_rd0_valid <= bank2_ram1_data_rd0_en_d2
    bank2_ram1_data_rd1_valid <= bank2_ram1_data_rd1_en_d2
    bank3_ram0_data_rd0_valid <= bank3_ram0_data_rd0_en_d2
    bank3_ram0_data_rd1_valid <= bank3_ram0_data_rd1_en_d2
    bank3_ram1_data_rd0_valid <= bank3_ram1_data_rd0_en_d2
    bank3_ram1_data_rd1_valid <= bank3_ram1_data_rd1_en_d2
    bank4_ram0_data_rd0_valid <= bank4_ram0_data_rd0_en_d2
    bank4_ram0_data_rd1_valid <= bank4_ram0_data_rd1_en_d2
    bank4_ram1_data_rd0_valid <= bank4_ram1_data_rd0_en_d2
    bank4_ram1_data_rd1_valid <= bank4_ram1_data_rd1_en_d2
    bank5_ram0_data_rd0_valid <= bank5_ram0_data_rd0_en_d2
    bank5_ram0_data_rd1_valid <= bank5_ram0_data_rd1_en_d2
    bank5_ram1_data_rd0_valid <= bank5_ram1_data_rd0_en_d2
    bank5_ram1_data_rd1_valid <= bank5_ram1_data_rd1_en_d2
    bank6_ram0_data_rd0_valid <= bank6_ram0_data_rd0_en_d2
    bank6_ram0_data_rd1_valid <= bank6_ram0_data_rd1_en_d2
    bank6_ram1_data_rd0_valid <= bank6_ram1_data_rd0_en_d2
    bank6_ram1_data_rd1_valid <= bank6_ram1_data_rd1_en_d2
    bank7_ram0_data_rd0_valid <= bank7_ram0_data_rd0_en_d2
    bank7_ram0_data_rd1_valid <= bank7_ram0_data_rd1_en_d2
    bank7_ram1_data_rd0_valid <= bank7_ram1_data_rd0_en_d2
    bank7_ram1_data_rd1_valid <= bank7_ram1_data_rd1_en_d2
    bank8_ram0_data_rd0_valid <= bank8_ram0_data_rd0_en_d2
    bank8_ram0_data_rd1_valid <= bank8_ram0_data_rd1_en_d2
    bank8_ram1_data_rd0_valid <= bank8_ram1_data_rd0_en_d2
    bank8_ram1_data_rd1_valid <= bank8_ram1_data_rd1_en_d2
    bank9_ram0_data_rd0_valid <= bank9_ram0_data_rd0_en_d2
    bank9_ram0_data_rd1_valid <= bank9_ram0_data_rd1_en_d2
    bank9_ram1_data_rd0_valid <= bank9_ram1_data_rd0_en_d2
    bank9_ram1_data_rd1_valid <= bank9_ram1_data_rd1_en_d2
    bank10_ram0_data_rd0_valid <= bank10_ram0_data_rd0_en_d2
    bank10_ram0_data_rd1_valid <= bank10_ram0_data_rd1_en_d2
    bank10_ram1_data_rd0_valid <= bank10_ram1_data_rd0_en_d2
    bank10_ram1_data_rd1_valid <= bank10_ram1_data_rd1_en_d2
    bank11_ram0_data_rd0_valid <= bank11_ram0_data_rd0_en_d2
    bank11_ram0_data_rd1_valid <= bank11_ram0_data_rd1_en_d2
    bank11_ram1_data_rd0_valid <= bank11_ram1_data_rd0_en_d2
    bank11_ram1_data_rd1_valid <= bank11_ram1_data_rd1_en_d2
    bank12_ram0_data_rd0_valid <= bank12_ram0_data_rd0_en_d2
    bank12_ram0_data_rd1_valid <= bank12_ram0_data_rd1_en_d2
    bank12_ram1_data_rd0_valid <= bank12_ram1_data_rd0_en_d2
    bank12_ram1_data_rd1_valid <= bank12_ram1_data_rd1_en_d2
    bank13_ram0_data_rd0_valid <= bank13_ram0_data_rd0_en_d2
    bank13_ram0_data_rd1_valid <= bank13_ram0_data_rd1_en_d2
    bank13_ram1_data_rd0_valid <= bank13_ram1_data_rd0_en_d2
    bank13_ram1_data_rd1_valid <= bank13_ram1_data_rd1_en_d2
    bank14_ram0_data_rd0_valid <= bank14_ram0_data_rd0_en_d2
    bank14_ram0_data_rd1_valid <= bank14_ram0_data_rd1_en_d2
    bank14_ram1_data_rd0_valid <= bank14_ram1_data_rd0_en_d2
    bank14_ram1_data_rd1_valid <= bank14_ram1_data_rd1_en_d2
    bank15_ram0_data_rd0_valid <= bank15_ram0_data_rd0_en_d2
    bank15_ram0_data_rd1_valid <= bank15_ram0_data_rd1_en_d2
    bank15_ram1_data_rd0_valid <= bank15_ram1_data_rd0_en_d2
    bank15_ram1_data_rd1_valid <= bank15_ram1_data_rd1_en_d2
    bank16_ram0_data_rd0_valid <= bank16_ram0_data_rd0_en_d2
    bank16_ram0_data_rd1_valid <= bank16_ram0_data_rd1_en_d2
    bank16_ram1_data_rd0_valid <= bank16_ram1_data_rd0_en_d2
    bank16_ram1_data_rd1_valid <= bank16_ram1_data_rd1_en_d2
    bank17_ram0_data_rd0_valid <= bank17_ram0_data_rd0_en_d2
    bank17_ram0_data_rd1_valid <= bank17_ram0_data_rd1_en_d2
    bank17_ram1_data_rd0_valid <= bank17_ram1_data_rd0_en_d2
    bank17_ram1_data_rd1_valid <= bank17_ram1_data_rd1_en_d2
    bank18_ram0_data_rd0_valid <= bank18_ram0_data_rd0_en_d2
    bank18_ram0_data_rd1_valid <= bank18_ram0_data_rd1_en_d2
    bank18_ram1_data_rd0_valid <= bank18_ram1_data_rd0_en_d2
    bank18_ram1_data_rd1_valid <= bank18_ram1_data_rd1_en_d2
    bank19_ram0_data_rd0_valid <= bank19_ram0_data_rd0_en_d2
    bank19_ram0_data_rd1_valid <= bank19_ram0_data_rd1_en_d2
    bank19_ram1_data_rd0_valid <= bank19_ram1_data_rd0_en_d2
    bank19_ram1_data_rd1_valid <= bank19_ram1_data_rd1_en_d2
    bank20_ram0_data_rd0_valid <= bank20_ram0_data_rd0_en_d2
    bank20_ram0_data_rd1_valid <= bank20_ram0_data_rd1_en_d2
    bank20_ram1_data_rd0_valid <= bank20_ram1_data_rd0_en_d2
    bank20_ram1_data_rd1_valid <= bank20_ram1_data_rd1_en_d2
    bank21_ram0_data_rd0_valid <= bank21_ram0_data_rd0_en_d2
    bank21_ram0_data_rd1_valid <= bank21_ram0_data_rd1_en_d2
    bank21_ram1_data_rd0_valid <= bank21_ram1_data_rd0_en_d2
    bank21_ram1_data_rd1_valid <= bank21_ram1_data_rd1_en_d2
    bank22_ram0_data_rd0_valid <= bank22_ram0_data_rd0_en_d2
    bank22_ram0_data_rd1_valid <= bank22_ram0_data_rd1_en_d2
    bank22_ram1_data_rd0_valid <= bank22_ram1_data_rd0_en_d2
    bank22_ram1_data_rd1_valid <= bank22_ram1_data_rd1_en_d2
    bank23_ram0_data_rd0_valid <= bank23_ram0_data_rd0_en_d2
    bank23_ram0_data_rd1_valid <= bank23_ram0_data_rd1_en_d2
    bank23_ram1_data_rd0_valid <= bank23_ram1_data_rd0_en_d2
    bank23_ram1_data_rd1_valid <= bank23_ram1_data_rd1_en_d2
    bank24_ram0_data_rd0_valid <= bank24_ram0_data_rd0_en_d2
    bank24_ram0_data_rd1_valid <= bank24_ram0_data_rd1_en_d2
    bank24_ram1_data_rd0_valid <= bank24_ram1_data_rd0_en_d2
    bank24_ram1_data_rd1_valid <= bank24_ram1_data_rd1_en_d2
    bank25_ram0_data_rd0_valid <= bank25_ram0_data_rd0_en_d2
    bank25_ram0_data_rd1_valid <= bank25_ram0_data_rd1_en_d2
    bank25_ram1_data_rd0_valid <= bank25_ram1_data_rd0_en_d2
    bank25_ram1_data_rd1_valid <= bank25_ram1_data_rd1_en_d2
    bank26_ram0_data_rd0_valid <= bank26_ram0_data_rd0_en_d2
    bank26_ram0_data_rd1_valid <= bank26_ram0_data_rd1_en_d2
    bank26_ram1_data_rd0_valid <= bank26_ram1_data_rd0_en_d2
    bank26_ram1_data_rd1_valid <= bank26_ram1_data_rd1_en_d2
    bank27_ram0_data_rd0_valid <= bank27_ram0_data_rd0_en_d2
    bank27_ram0_data_rd1_valid <= bank27_ram0_data_rd1_en_d2
    bank27_ram1_data_rd0_valid <= bank27_ram1_data_rd0_en_d2
    bank27_ram1_data_rd1_valid <= bank27_ram1_data_rd1_en_d2
    bank28_ram0_data_rd0_valid <= bank28_ram0_data_rd0_en_d2
    bank28_ram0_data_rd1_valid <= bank28_ram0_data_rd1_en_d2
    bank28_ram1_data_rd0_valid <= bank28_ram1_data_rd0_en_d2
    bank28_ram1_data_rd1_valid <= bank28_ram1_data_rd1_en_d2
    bank29_ram0_data_rd0_valid <= bank29_ram0_data_rd0_en_d2
    bank29_ram0_data_rd1_valid <= bank29_ram0_data_rd1_en_d2
    bank29_ram1_data_rd0_valid <= bank29_ram1_data_rd0_en_d2
    bank29_ram1_data_rd1_valid <= bank29_ram1_data_rd1_en_d2
    bank30_ram0_data_rd0_valid <= bank30_ram0_data_rd0_en_d2
    bank30_ram0_data_rd1_valid <= bank30_ram0_data_rd1_en_d2
    bank30_ram1_data_rd0_valid <= bank30_ram1_data_rd0_en_d2
    bank30_ram1_data_rd1_valid <= bank30_ram1_data_rd1_en_d2
    bank31_ram0_data_rd0_valid <= bank31_ram0_data_rd0_en_d2
    bank31_ram0_data_rd1_valid <= bank31_ram0_data_rd1_en_d2
    bank31_ram1_data_rd0_valid <= bank31_ram1_data_rd0_en_d2
    bank31_ram1_data_rd1_valid <= bank31_ram1_data_rd1_en_d2
    _sc2buf_dat_rd_valid0_129 = (((bank0_ram0_data_rd0_valid | bank0_ram1_data_rd0_valid) | bank1_ram0_data_rd0_valid) | bank1_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_130 = (((_sc2buf_dat_rd_valid0_129 | bank2_ram0_data_rd0_valid) | bank2_ram1_data_rd0_valid) | bank3_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_131 = (((_sc2buf_dat_rd_valid0_130 | bank3_ram1_data_rd0_valid) | bank4_ram0_data_rd0_valid) | bank4_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_132 = (((_sc2buf_dat_rd_valid0_131 | bank5_ram0_data_rd0_valid) | bank5_ram1_data_rd0_valid) | bank6_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_133 = (((_sc2buf_dat_rd_valid0_132 | bank6_ram1_data_rd0_valid) | bank7_ram0_data_rd0_valid) | bank7_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_134 = (((_sc2buf_dat_rd_valid0_133 | bank8_ram0_data_rd0_valid) | bank8_ram1_data_rd0_valid) | bank9_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_135 = (((_sc2buf_dat_rd_valid0_134 | bank9_ram1_data_rd0_valid) | bank10_ram0_data_rd0_valid) | bank10_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_136 = (((_sc2buf_dat_rd_valid0_135 | bank11_ram0_data_rd0_valid) | bank11_ram1_data_rd0_valid) | bank12_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_137 = (((_sc2buf_dat_rd_valid0_136 | bank12_ram1_data_rd0_valid) | bank13_ram0_data_rd0_valid) | bank13_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_138 = (((_sc2buf_dat_rd_valid0_137 | bank14_ram0_data_rd0_valid) | bank14_ram1_data_rd0_valid) | bank15_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_139 = (((_sc2buf_dat_rd_valid0_138 | bank15_ram1_data_rd0_valid) | bank16_ram0_data_rd0_valid) | bank16_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_140 = (((_sc2buf_dat_rd_valid0_139 | bank17_ram0_data_rd0_valid) | bank17_ram1_data_rd0_valid) | bank18_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_141 = (((_sc2buf_dat_rd_valid0_140 | bank18_ram1_data_rd0_valid) | bank19_ram0_data_rd0_valid) | bank19_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_142 = (((_sc2buf_dat_rd_valid0_141 | bank20_ram0_data_rd0_valid) | bank20_ram1_data_rd0_valid) | bank21_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_143 = (((_sc2buf_dat_rd_valid0_142 | bank21_ram1_data_rd0_valid) | bank22_ram0_data_rd0_valid) | bank22_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_144 = (((_sc2buf_dat_rd_valid0_143 | bank23_ram0_data_rd0_valid) | bank23_ram1_data_rd0_valid) | bank24_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_145 = (((_sc2buf_dat_rd_valid0_144 | bank24_ram1_data_rd0_valid) | bank25_ram0_data_rd0_valid) | bank25_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_146 = (((_sc2buf_dat_rd_valid0_145 | bank26_ram0_data_rd0_valid) | bank26_ram1_data_rd0_valid) | bank27_ram0_data_rd0_valid)
    _sc2buf_dat_rd_valid0_147 = (((_sc2buf_dat_rd_valid0_146 | bank27_ram1_data_rd0_valid) | bank28_ram0_data_rd0_valid) | bank28_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid0_148 = (((_sc2buf_dat_rd_valid0_147 | bank29_ram0_data_rd0_valid) | bank29_ram1_data_rd0_valid) | bank30_ram0_data_rd0_valid)
    sc2buf_dat_rd_valid0 <= (((_sc2buf_dat_rd_valid0_148 | bank30_ram1_data_rd0_valid) | bank31_ram0_data_rd0_valid) | bank31_ram1_data_rd0_valid)
    _sc2buf_dat_rd_valid1_149 = (((bank0_ram0_data_rd1_valid | bank0_ram1_data_rd1_valid) | bank1_ram0_data_rd1_valid) | bank1_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_150 = (((_sc2buf_dat_rd_valid1_149 | bank2_ram0_data_rd1_valid) | bank2_ram1_data_rd1_valid) | bank3_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_151 = (((_sc2buf_dat_rd_valid1_150 | bank3_ram1_data_rd1_valid) | bank4_ram0_data_rd1_valid) | bank4_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_152 = (((_sc2buf_dat_rd_valid1_151 | bank5_ram0_data_rd1_valid) | bank5_ram1_data_rd1_valid) | bank6_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_153 = (((_sc2buf_dat_rd_valid1_152 | bank6_ram1_data_rd1_valid) | bank7_ram0_data_rd1_valid) | bank7_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_154 = (((_sc2buf_dat_rd_valid1_153 | bank8_ram0_data_rd1_valid) | bank8_ram1_data_rd1_valid) | bank9_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_155 = (((_sc2buf_dat_rd_valid1_154 | bank9_ram1_data_rd1_valid) | bank10_ram0_data_rd1_valid) | bank10_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_156 = (((_sc2buf_dat_rd_valid1_155 | bank11_ram0_data_rd1_valid) | bank11_ram1_data_rd1_valid) | bank12_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_157 = (((_sc2buf_dat_rd_valid1_156 | bank12_ram1_data_rd1_valid) | bank13_ram0_data_rd1_valid) | bank13_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_158 = (((_sc2buf_dat_rd_valid1_157 | bank14_ram0_data_rd1_valid) | bank14_ram1_data_rd1_valid) | bank15_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_159 = (((_sc2buf_dat_rd_valid1_158 | bank15_ram1_data_rd1_valid) | bank16_ram0_data_rd1_valid) | bank16_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_160 = (((_sc2buf_dat_rd_valid1_159 | bank17_ram0_data_rd1_valid) | bank17_ram1_data_rd1_valid) | bank18_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_161 = (((_sc2buf_dat_rd_valid1_160 | bank18_ram1_data_rd1_valid) | bank19_ram0_data_rd1_valid) | bank19_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_162 = (((_sc2buf_dat_rd_valid1_161 | bank20_ram0_data_rd1_valid) | bank20_ram1_data_rd1_valid) | bank21_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_163 = (((_sc2buf_dat_rd_valid1_162 | bank21_ram1_data_rd1_valid) | bank22_ram0_data_rd1_valid) | bank22_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_164 = (((_sc2buf_dat_rd_valid1_163 | bank23_ram0_data_rd1_valid) | bank23_ram1_data_rd1_valid) | bank24_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_165 = (((_sc2buf_dat_rd_valid1_164 | bank24_ram1_data_rd1_valid) | bank25_ram0_data_rd1_valid) | bank25_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_166 = (((_sc2buf_dat_rd_valid1_165 | bank26_ram0_data_rd1_valid) | bank26_ram1_data_rd1_valid) | bank27_ram0_data_rd1_valid)
    _sc2buf_dat_rd_valid1_167 = (((_sc2buf_dat_rd_valid1_166 | bank27_ram1_data_rd1_valid) | bank28_ram0_data_rd1_valid) | bank28_ram1_data_rd1_valid)
    _sc2buf_dat_rd_valid1_168 = (((_sc2buf_dat_rd_valid1_167 | bank29_ram0_data_rd1_valid) | bank29_ram1_data_rd1_valid) | bank30_ram0_data_rd1_valid)
    sc2buf_dat_rd_valid1 <= (((_sc2buf_dat_rd_valid1_168 | bank30_ram1_data_rd1_valid) | bank31_ram0_data_rd1_valid) | bank31_ram1_data_rd1_valid)
    sc2buf_dat_rd_valid_w <= (sc2buf_dat_rd_valid0 | sc2buf_dat_rd_valid1)
    sc2buf_dat_rd_valid <= sc2buf_dat_rd_valid_w_d4
    bank0_data_rd0_data <= ((bank0_ram1_rd_data & bank0_ram1_data_rd0_valid.replicate(64)) | (bank0_ram0_rd_data & bank0_ram0_data_rd0_valid.replicate(64)))
    bank0_data_rd1_data <= ((bank0_ram1_rd_data & bank0_ram1_data_rd1_valid.replicate(64)) | (bank0_ram0_rd_data & bank0_ram0_data_rd1_valid.replicate(64)))
    bank1_data_rd0_data <= ((bank1_ram1_rd_data & bank1_ram1_data_rd0_valid.replicate(64)) | (bank1_ram0_rd_data & bank1_ram0_data_rd0_valid.replicate(64)))
    bank1_data_rd1_data <= ((bank1_ram1_rd_data & bank1_ram1_data_rd1_valid.replicate(64)) | (bank1_ram0_rd_data & bank1_ram0_data_rd1_valid.replicate(64)))
    bank2_data_rd0_data <= ((bank2_ram1_rd_data & bank2_ram1_data_rd0_valid.replicate(64)) | (bank2_ram0_rd_data & bank2_ram0_data_rd0_valid.replicate(64)))
    bank2_data_rd1_data <= ((bank2_ram1_rd_data & bank2_ram1_data_rd1_valid.replicate(64)) | (bank2_ram0_rd_data & bank2_ram0_data_rd1_valid.replicate(64)))
    bank3_data_rd0_data <= ((bank3_ram1_rd_data & bank3_ram1_data_rd0_valid.replicate(64)) | (bank3_ram0_rd_data & bank3_ram0_data_rd0_valid.replicate(64)))
    bank3_data_rd1_data <= ((bank3_ram1_rd_data & bank3_ram1_data_rd1_valid.replicate(64)) | (bank3_ram0_rd_data & bank3_ram0_data_rd1_valid.replicate(64)))
    bank4_data_rd0_data <= ((bank4_ram1_rd_data & bank4_ram1_data_rd0_valid.replicate(64)) | (bank4_ram0_rd_data & bank4_ram0_data_rd0_valid.replicate(64)))
    bank4_data_rd1_data <= ((bank4_ram1_rd_data & bank4_ram1_data_rd1_valid.replicate(64)) | (bank4_ram0_rd_data & bank4_ram0_data_rd1_valid.replicate(64)))
    bank5_data_rd0_data <= ((bank5_ram1_rd_data & bank5_ram1_data_rd0_valid.replicate(64)) | (bank5_ram0_rd_data & bank5_ram0_data_rd0_valid.replicate(64)))
    bank5_data_rd1_data <= ((bank5_ram1_rd_data & bank5_ram1_data_rd1_valid.replicate(64)) | (bank5_ram0_rd_data & bank5_ram0_data_rd1_valid.replicate(64)))
    bank6_data_rd0_data <= ((bank6_ram1_rd_data & bank6_ram1_data_rd0_valid.replicate(64)) | (bank6_ram0_rd_data & bank6_ram0_data_rd0_valid.replicate(64)))
    bank6_data_rd1_data <= ((bank6_ram1_rd_data & bank6_ram1_data_rd1_valid.replicate(64)) | (bank6_ram0_rd_data & bank6_ram0_data_rd1_valid.replicate(64)))
    bank7_data_rd0_data <= ((bank7_ram1_rd_data & bank7_ram1_data_rd0_valid.replicate(64)) | (bank7_ram0_rd_data & bank7_ram0_data_rd0_valid.replicate(64)))
    bank7_data_rd1_data <= ((bank7_ram1_rd_data & bank7_ram1_data_rd1_valid.replicate(64)) | (bank7_ram0_rd_data & bank7_ram0_data_rd1_valid.replicate(64)))
    bank8_data_rd0_data <= ((bank8_ram1_rd_data & bank8_ram1_data_rd0_valid.replicate(64)) | (bank8_ram0_rd_data & bank8_ram0_data_rd0_valid.replicate(64)))
    bank8_data_rd1_data <= ((bank8_ram1_rd_data & bank8_ram1_data_rd1_valid.replicate(64)) | (bank8_ram0_rd_data & bank8_ram0_data_rd1_valid.replicate(64)))
    bank9_data_rd0_data <= ((bank9_ram1_rd_data & bank9_ram1_data_rd0_valid.replicate(64)) | (bank9_ram0_rd_data & bank9_ram0_data_rd0_valid.replicate(64)))
    bank9_data_rd1_data <= ((bank9_ram1_rd_data & bank9_ram1_data_rd1_valid.replicate(64)) | (bank9_ram0_rd_data & bank9_ram0_data_rd1_valid.replicate(64)))
    bank10_data_rd0_data <= ((bank10_ram1_rd_data & bank10_ram1_data_rd0_valid.replicate(64)) | (bank10_ram0_rd_data & bank10_ram0_data_rd0_valid.replicate(64)))
    bank10_data_rd1_data <= ((bank10_ram1_rd_data & bank10_ram1_data_rd1_valid.replicate(64)) | (bank10_ram0_rd_data & bank10_ram0_data_rd1_valid.replicate(64)))
    bank11_data_rd0_data <= ((bank11_ram1_rd_data & bank11_ram1_data_rd0_valid.replicate(64)) | (bank11_ram0_rd_data & bank11_ram0_data_rd0_valid.replicate(64)))
    bank11_data_rd1_data <= ((bank11_ram1_rd_data & bank11_ram1_data_rd1_valid.replicate(64)) | (bank11_ram0_rd_data & bank11_ram0_data_rd1_valid.replicate(64)))
    bank12_data_rd0_data <= ((bank12_ram1_rd_data & bank12_ram1_data_rd0_valid.replicate(64)) | (bank12_ram0_rd_data & bank12_ram0_data_rd0_valid.replicate(64)))
    bank12_data_rd1_data <= ((bank12_ram1_rd_data & bank12_ram1_data_rd1_valid.replicate(64)) | (bank12_ram0_rd_data & bank12_ram0_data_rd1_valid.replicate(64)))
    bank13_data_rd0_data <= ((bank13_ram1_rd_data & bank13_ram1_data_rd0_valid.replicate(64)) | (bank13_ram0_rd_data & bank13_ram0_data_rd0_valid.replicate(64)))
    bank13_data_rd1_data <= ((bank13_ram1_rd_data & bank13_ram1_data_rd1_valid.replicate(64)) | (bank13_ram0_rd_data & bank13_ram0_data_rd1_valid.replicate(64)))
    bank14_data_rd0_data <= ((bank14_ram1_rd_data & bank14_ram1_data_rd0_valid.replicate(64)) | (bank14_ram0_rd_data & bank14_ram0_data_rd0_valid.replicate(64)))
    bank14_data_rd1_data <= ((bank14_ram1_rd_data & bank14_ram1_data_rd1_valid.replicate(64)) | (bank14_ram0_rd_data & bank14_ram0_data_rd1_valid.replicate(64)))
    bank15_data_rd0_data <= ((bank15_ram1_rd_data & bank15_ram1_data_rd0_valid.replicate(64)) | (bank15_ram0_rd_data & bank15_ram0_data_rd0_valid.replicate(64)))
    bank15_data_rd1_data <= ((bank15_ram1_rd_data & bank15_ram1_data_rd1_valid.replicate(64)) | (bank15_ram0_rd_data & bank15_ram0_data_rd1_valid.replicate(64)))
    bank16_data_rd0_data <= ((bank16_ram1_rd_data & bank16_ram1_data_rd0_valid.replicate(64)) | (bank16_ram0_rd_data & bank16_ram0_data_rd0_valid.replicate(64)))
    bank16_data_rd1_data <= ((bank16_ram1_rd_data & bank16_ram1_data_rd1_valid.replicate(64)) | (bank16_ram0_rd_data & bank16_ram0_data_rd1_valid.replicate(64)))
    bank17_data_rd0_data <= ((bank17_ram1_rd_data & bank17_ram1_data_rd0_valid.replicate(64)) | (bank17_ram0_rd_data & bank17_ram0_data_rd0_valid.replicate(64)))
    bank17_data_rd1_data <= ((bank17_ram1_rd_data & bank17_ram1_data_rd1_valid.replicate(64)) | (bank17_ram0_rd_data & bank17_ram0_data_rd1_valid.replicate(64)))
    bank18_data_rd0_data <= ((bank18_ram1_rd_data & bank18_ram1_data_rd0_valid.replicate(64)) | (bank18_ram0_rd_data & bank18_ram0_data_rd0_valid.replicate(64)))
    bank18_data_rd1_data <= ((bank18_ram1_rd_data & bank18_ram1_data_rd1_valid.replicate(64)) | (bank18_ram0_rd_data & bank18_ram0_data_rd1_valid.replicate(64)))
    bank19_data_rd0_data <= ((bank19_ram1_rd_data & bank19_ram1_data_rd0_valid.replicate(64)) | (bank19_ram0_rd_data & bank19_ram0_data_rd0_valid.replicate(64)))
    bank19_data_rd1_data <= ((bank19_ram1_rd_data & bank19_ram1_data_rd1_valid.replicate(64)) | (bank19_ram0_rd_data & bank19_ram0_data_rd1_valid.replicate(64)))
    bank20_data_rd0_data <= ((bank20_ram1_rd_data & bank20_ram1_data_rd0_valid.replicate(64)) | (bank20_ram0_rd_data & bank20_ram0_data_rd0_valid.replicate(64)))
    bank20_data_rd1_data <= ((bank20_ram1_rd_data & bank20_ram1_data_rd1_valid.replicate(64)) | (bank20_ram0_rd_data & bank20_ram0_data_rd1_valid.replicate(64)))
    bank21_data_rd0_data <= ((bank21_ram1_rd_data & bank21_ram1_data_rd0_valid.replicate(64)) | (bank21_ram0_rd_data & bank21_ram0_data_rd0_valid.replicate(64)))
    bank21_data_rd1_data <= ((bank21_ram1_rd_data & bank21_ram1_data_rd1_valid.replicate(64)) | (bank21_ram0_rd_data & bank21_ram0_data_rd1_valid.replicate(64)))
    bank22_data_rd0_data <= ((bank22_ram1_rd_data & bank22_ram1_data_rd0_valid.replicate(64)) | (bank22_ram0_rd_data & bank22_ram0_data_rd0_valid.replicate(64)))
    bank22_data_rd1_data <= ((bank22_ram1_rd_data & bank22_ram1_data_rd1_valid.replicate(64)) | (bank22_ram0_rd_data & bank22_ram0_data_rd1_valid.replicate(64)))
    bank23_data_rd0_data <= ((bank23_ram1_rd_data & bank23_ram1_data_rd0_valid.replicate(64)) | (bank23_ram0_rd_data & bank23_ram0_data_rd0_valid.replicate(64)))
    bank23_data_rd1_data <= ((bank23_ram1_rd_data & bank23_ram1_data_rd1_valid.replicate(64)) | (bank23_ram0_rd_data & bank23_ram0_data_rd1_valid.replicate(64)))
    bank24_data_rd0_data <= ((bank24_ram1_rd_data & bank24_ram1_data_rd0_valid.replicate(64)) | (bank24_ram0_rd_data & bank24_ram0_data_rd0_valid.replicate(64)))
    bank24_data_rd1_data <= ((bank24_ram1_rd_data & bank24_ram1_data_rd1_valid.replicate(64)) | (bank24_ram0_rd_data & bank24_ram0_data_rd1_valid.replicate(64)))
    bank25_data_rd0_data <= ((bank25_ram1_rd_data & bank25_ram1_data_rd0_valid.replicate(64)) | (bank25_ram0_rd_data & bank25_ram0_data_rd0_valid.replicate(64)))
    bank25_data_rd1_data <= ((bank25_ram1_rd_data & bank25_ram1_data_rd1_valid.replicate(64)) | (bank25_ram0_rd_data & bank25_ram0_data_rd1_valid.replicate(64)))
    bank26_data_rd0_data <= ((bank26_ram1_rd_data & bank26_ram1_data_rd0_valid.replicate(64)) | (bank26_ram0_rd_data & bank26_ram0_data_rd0_valid.replicate(64)))
    bank26_data_rd1_data <= ((bank26_ram1_rd_data & bank26_ram1_data_rd1_valid.replicate(64)) | (bank26_ram0_rd_data & bank26_ram0_data_rd1_valid.replicate(64)))
    bank27_data_rd0_data <= ((bank27_ram1_rd_data & bank27_ram1_data_rd0_valid.replicate(64)) | (bank27_ram0_rd_data & bank27_ram0_data_rd0_valid.replicate(64)))
    bank27_data_rd1_data <= ((bank27_ram1_rd_data & bank27_ram1_data_rd1_valid.replicate(64)) | (bank27_ram0_rd_data & bank27_ram0_data_rd1_valid.replicate(64)))
    bank28_data_rd0_data <= ((bank28_ram1_rd_data & bank28_ram1_data_rd0_valid.replicate(64)) | (bank28_ram0_rd_data & bank28_ram0_data_rd0_valid.replicate(64)))
    bank28_data_rd1_data <= ((bank28_ram1_rd_data & bank28_ram1_data_rd1_valid.replicate(64)) | (bank28_ram0_rd_data & bank28_ram0_data_rd1_valid.replicate(64)))
    bank29_data_rd0_data <= ((bank29_ram1_rd_data & bank29_ram1_data_rd0_valid.replicate(64)) | (bank29_ram0_rd_data & bank29_ram0_data_rd0_valid.replicate(64)))
    bank29_data_rd1_data <= ((bank29_ram1_rd_data & bank29_ram1_data_rd1_valid.replicate(64)) | (bank29_ram0_rd_data & bank29_ram0_data_rd1_valid.replicate(64)))
    bank30_data_rd0_data <= ((bank30_ram1_rd_data & bank30_ram1_data_rd0_valid.replicate(64)) | (bank30_ram0_rd_data & bank30_ram0_data_rd0_valid.replicate(64)))
    bank30_data_rd1_data <= ((bank30_ram1_rd_data & bank30_ram1_data_rd1_valid.replicate(64)) | (bank30_ram0_rd_data & bank30_ram0_data_rd1_valid.replicate(64)))
    bank31_data_rd0_data <= ((bank31_ram1_rd_data & bank31_ram1_data_rd0_valid.replicate(64)) | (bank31_ram0_rd_data & bank31_ram0_data_rd0_valid.replicate(64)))
    bank31_data_rd1_data <= ((bank31_ram1_rd_data & bank31_ram1_data_rd1_valid.replicate(64)) | (bank31_ram0_rd_data & bank31_ram0_data_rd1_valid.replicate(64)))
    sc2buf_dat_rd_shift_5T <= sc2buf_dat_rd_shift_d5
    l2group0_data_rd0_data_w <= (((l1group0_data_rd0_data | l1group1_data_rd0_data) | l1group2_data_rd0_data) | l1group3_data_rd0_data)
    l2group0_data_rd1_data_w <= (((l1group0_data_rd1_data | l1group1_data_rd1_data) | l1group2_data_rd1_data) | l1group3_data_rd1_data)
    l2group1_data_rd0_data_w <= (((l1group4_data_rd0_data | l1group5_data_rd0_data) | l1group6_data_rd0_data) | l1group7_data_rd0_data)
    l2group1_data_rd1_data_w <= (((l1group4_data_rd1_data | l1group5_data_rd1_data) | l1group6_data_rd1_data) | l1group7_data_rd1_data)
    l2group2_data_rd0_data_w <= (((l1group8_data_rd0_data | l1group9_data_rd0_data) | l1group10_data_rd0_data) | l1group11_data_rd0_data)
    l2group2_data_rd1_data_w <= (((l1group8_data_rd1_data | l1group9_data_rd1_data) | l1group10_data_rd1_data) | l1group11_data_rd1_data)
    l2group3_data_rd0_data_w <= (((l1group12_data_rd0_data | l1group13_data_rd0_data) | l1group14_data_rd0_data) | l1group15_data_rd0_data)
    l2group3_data_rd1_data_w <= (((l1group12_data_rd1_data | l1group13_data_rd1_data) | l1group14_data_rd1_data) | l1group15_data_rd1_data)
    l2group4_data_rd0_data_w <= (((l1group16_data_rd0_data | l1group17_data_rd0_data) | l1group18_data_rd0_data) | l1group19_data_rd0_data)
    l2group4_data_rd1_data_w <= (((l1group16_data_rd1_data | l1group17_data_rd1_data) | l1group18_data_rd1_data) | l1group19_data_rd1_data)
    l2group5_data_rd0_data_w <= (((l1group20_data_rd0_data | l1group21_data_rd0_data) | l1group22_data_rd0_data) | l1group23_data_rd0_data)
    l2group5_data_rd1_data_w <= (((l1group20_data_rd1_data | l1group21_data_rd1_data) | l1group22_data_rd1_data) | l1group23_data_rd1_data)
    l2group6_data_rd0_data_w <= (((l1group24_data_rd0_data | l1group25_data_rd0_data) | l1group26_data_rd0_data) | l1group27_data_rd0_data)
    l2group6_data_rd1_data_w <= (((l1group24_data_rd1_data | l1group25_data_rd1_data) | l1group26_data_rd1_data) | l1group27_data_rd1_data)
    l2group7_data_rd0_data_w <= (((l1group28_data_rd0_data | l1group29_data_rd0_data) | l1group30_data_rd0_data) | l1group31_data_rd0_data)
    l2group7_data_rd1_data_w <= (((l1group28_data_rd1_data | l1group29_data_rd1_data) | l1group30_data_rd1_data) | l1group31_data_rd1_data)
    l3group0_data_rd0_data_w <= (((l2group0_data_rd0_data | l2group1_data_rd0_data) | l2group2_data_rd0_data) | l2group3_data_rd0_data)
    l3group0_data_rd1_data_w <= (((l2group0_data_rd1_data | l2group1_data_rd1_data) | l2group2_data_rd1_data) | l2group3_data_rd1_data)
    l3group1_data_rd0_data_w <= (((l2group4_data_rd0_data | l2group5_data_rd0_data) | l2group6_data_rd0_data) | l2group7_data_rd0_data)
    l3group1_data_rd1_data_w <= (((l2group4_data_rd1_data | l2group5_data_rd1_data) | l2group6_data_rd1_data) | l2group7_data_rd1_data)
    l4group_data_rd0_data <= (l3group0_data_rd0_data | l3group1_data_rd0_data)
    l4group_data_rd1_data <= (l3group0_data_rd1_data | l3group1_data_rd1_data)
    l4group_data_rd_data_w <= (cat(l4group_data_rd1_data, l4group_data_rd0_data) >> cat(sc2buf_dat_rd_shift_5T, lit(0, width: 3)))
    bank0_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank0_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(0, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank1_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank1_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(1, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank2_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank2_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(2, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank3_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank3_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(3, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank4_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank4_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(4, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank5_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank5_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(5, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank6_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank6_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(6, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank7_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank7_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(7, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank8_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank8_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(8, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank9_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank9_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(9, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank10_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank10_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(10, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank11_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank11_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(11, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank12_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank12_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(12, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank13_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank13_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(13, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank14_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank14_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(14, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank15_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank15_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(15, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank16_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank16_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(16, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank17_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank17_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(17, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank18_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank18_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(18, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank19_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank19_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(19, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank20_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank20_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(20, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank21_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank21_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(21, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank22_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank22_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(22, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank23_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank23_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(23, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank24_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank24_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(24, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank25_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank25_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(25, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank26_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank26_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(26, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank27_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank27_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(27, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank28_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank28_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(28, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank29_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank29_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(29, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank30_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank30_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(30, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank31_ram0_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(0, width: 32)))
    bank31_ram1_wt_rd_en <= ((sc2buf_wt_rd_en & (sc2buf_wt_rd_addr[13..9].resize(32) == lit(31, width: 32))) & (sc2buf_wt_rd_addr[0].resize(32) == lit(1, width: 32)))
    bank0_ram0_wt_rd_addr <= (bank0_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank0_ram1_wt_rd_addr <= (bank0_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank1_ram0_wt_rd_addr <= (bank1_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank1_ram1_wt_rd_addr <= (bank1_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank2_ram0_wt_rd_addr <= (bank2_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank2_ram1_wt_rd_addr <= (bank2_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank3_ram0_wt_rd_addr <= (bank3_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank3_ram1_wt_rd_addr <= (bank3_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank4_ram0_wt_rd_addr <= (bank4_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank4_ram1_wt_rd_addr <= (bank4_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank5_ram0_wt_rd_addr <= (bank5_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank5_ram1_wt_rd_addr <= (bank5_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank6_ram0_wt_rd_addr <= (bank6_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank6_ram1_wt_rd_addr <= (bank6_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank7_ram0_wt_rd_addr <= (bank7_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank7_ram1_wt_rd_addr <= (bank7_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank8_ram0_wt_rd_addr <= (bank8_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank8_ram1_wt_rd_addr <= (bank8_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank9_ram0_wt_rd_addr <= (bank9_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank9_ram1_wt_rd_addr <= (bank9_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank10_ram0_wt_rd_addr <= (bank10_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank10_ram1_wt_rd_addr <= (bank10_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank11_ram0_wt_rd_addr <= (bank11_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank11_ram1_wt_rd_addr <= (bank11_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank12_ram0_wt_rd_addr <= (bank12_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank12_ram1_wt_rd_addr <= (bank12_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank13_ram0_wt_rd_addr <= (bank13_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank13_ram1_wt_rd_addr <= (bank13_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank14_ram0_wt_rd_addr <= (bank14_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank14_ram1_wt_rd_addr <= (bank14_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank15_ram0_wt_rd_addr <= (bank15_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank15_ram1_wt_rd_addr <= (bank15_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank16_ram0_wt_rd_addr <= (bank16_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank16_ram1_wt_rd_addr <= (bank16_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank17_ram0_wt_rd_addr <= (bank17_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank17_ram1_wt_rd_addr <= (bank17_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank18_ram0_wt_rd_addr <= (bank18_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank18_ram1_wt_rd_addr <= (bank18_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank19_ram0_wt_rd_addr <= (bank19_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank19_ram1_wt_rd_addr <= (bank19_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank20_ram0_wt_rd_addr <= (bank20_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank20_ram1_wt_rd_addr <= (bank20_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank21_ram0_wt_rd_addr <= (bank21_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank21_ram1_wt_rd_addr <= (bank21_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank22_ram0_wt_rd_addr <= (bank22_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank22_ram1_wt_rd_addr <= (bank22_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank23_ram0_wt_rd_addr <= (bank23_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank23_ram1_wt_rd_addr <= (bank23_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank24_ram0_wt_rd_addr <= (bank24_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank24_ram1_wt_rd_addr <= (bank24_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank25_ram0_wt_rd_addr <= (bank25_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank25_ram1_wt_rd_addr <= (bank25_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank26_ram0_wt_rd_addr <= (bank26_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank26_ram1_wt_rd_addr <= (bank26_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank27_ram0_wt_rd_addr <= (bank27_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank27_ram1_wt_rd_addr <= (bank27_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank28_ram0_wt_rd_addr <= (bank28_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank28_ram1_wt_rd_addr <= (bank28_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank29_ram0_wt_rd_addr <= (bank29_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank29_ram1_wt_rd_addr <= (bank29_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank30_ram0_wt_rd_addr <= (bank30_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank30_ram1_wt_rd_addr <= (bank30_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank31_ram0_wt_rd_addr <= (bank31_ram0_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank31_ram1_wt_rd_addr <= (bank31_ram1_wt_rd_en.replicate(8) & sc2buf_wt_rd_addr[8..1])
    bank0_ram0_wt_rd_valid <= bank0_ram0_wt_rd_en_d2
    bank0_ram1_wt_rd_valid <= bank0_ram1_wt_rd_en_d2
    bank1_ram0_wt_rd_valid <= bank1_ram0_wt_rd_en_d2
    bank1_ram1_wt_rd_valid <= bank1_ram1_wt_rd_en_d2
    bank2_ram0_wt_rd_valid <= bank2_ram0_wt_rd_en_d2
    bank2_ram1_wt_rd_valid <= bank2_ram1_wt_rd_en_d2
    bank3_ram0_wt_rd_valid <= bank3_ram0_wt_rd_en_d2
    bank3_ram1_wt_rd_valid <= bank3_ram1_wt_rd_en_d2
    bank4_ram0_wt_rd_valid <= bank4_ram0_wt_rd_en_d2
    bank4_ram1_wt_rd_valid <= bank4_ram1_wt_rd_en_d2
    bank5_ram0_wt_rd_valid <= bank5_ram0_wt_rd_en_d2
    bank5_ram1_wt_rd_valid <= bank5_ram1_wt_rd_en_d2
    bank6_ram0_wt_rd_valid <= bank6_ram0_wt_rd_en_d2
    bank6_ram1_wt_rd_valid <= bank6_ram1_wt_rd_en_d2
    bank7_ram0_wt_rd_valid <= bank7_ram0_wt_rd_en_d2
    bank7_ram1_wt_rd_valid <= bank7_ram1_wt_rd_en_d2
    bank8_ram0_wt_rd_valid <= bank8_ram0_wt_rd_en_d2
    bank8_ram1_wt_rd_valid <= bank8_ram1_wt_rd_en_d2
    bank9_ram0_wt_rd_valid <= bank9_ram0_wt_rd_en_d2
    bank9_ram1_wt_rd_valid <= bank9_ram1_wt_rd_en_d2
    bank10_ram0_wt_rd_valid <= bank10_ram0_wt_rd_en_d2
    bank10_ram1_wt_rd_valid <= bank10_ram1_wt_rd_en_d2
    bank11_ram0_wt_rd_valid <= bank11_ram0_wt_rd_en_d2
    bank11_ram1_wt_rd_valid <= bank11_ram1_wt_rd_en_d2
    bank12_ram0_wt_rd_valid <= bank12_ram0_wt_rd_en_d2
    bank12_ram1_wt_rd_valid <= bank12_ram1_wt_rd_en_d2
    bank13_ram0_wt_rd_valid <= bank13_ram0_wt_rd_en_d2
    bank13_ram1_wt_rd_valid <= bank13_ram1_wt_rd_en_d2
    bank14_ram0_wt_rd_valid <= bank14_ram0_wt_rd_en_d2
    bank14_ram1_wt_rd_valid <= bank14_ram1_wt_rd_en_d2
    bank15_ram0_wt_rd_valid <= bank15_ram0_wt_rd_en_d2
    bank15_ram1_wt_rd_valid <= bank15_ram1_wt_rd_en_d2
    bank16_ram0_wt_rd_valid <= bank16_ram0_wt_rd_en_d2
    bank16_ram1_wt_rd_valid <= bank16_ram1_wt_rd_en_d2
    bank17_ram0_wt_rd_valid <= bank17_ram0_wt_rd_en_d2
    bank17_ram1_wt_rd_valid <= bank17_ram1_wt_rd_en_d2
    bank18_ram0_wt_rd_valid <= bank18_ram0_wt_rd_en_d2
    bank18_ram1_wt_rd_valid <= bank18_ram1_wt_rd_en_d2
    bank19_ram0_wt_rd_valid <= bank19_ram0_wt_rd_en_d2
    bank19_ram1_wt_rd_valid <= bank19_ram1_wt_rd_en_d2
    bank20_ram0_wt_rd_valid <= bank20_ram0_wt_rd_en_d2
    bank20_ram1_wt_rd_valid <= bank20_ram1_wt_rd_en_d2
    bank21_ram0_wt_rd_valid <= bank21_ram0_wt_rd_en_d2
    bank21_ram1_wt_rd_valid <= bank21_ram1_wt_rd_en_d2
    bank22_ram0_wt_rd_valid <= bank22_ram0_wt_rd_en_d2
    bank22_ram1_wt_rd_valid <= bank22_ram1_wt_rd_en_d2
    bank23_ram0_wt_rd_valid <= bank23_ram0_wt_rd_en_d2
    bank23_ram1_wt_rd_valid <= bank23_ram1_wt_rd_en_d2
    bank24_ram0_wt_rd_valid <= bank24_ram0_wt_rd_en_d2
    bank24_ram1_wt_rd_valid <= bank24_ram1_wt_rd_en_d2
    bank25_ram0_wt_rd_valid <= bank25_ram0_wt_rd_en_d2
    bank25_ram1_wt_rd_valid <= bank25_ram1_wt_rd_en_d2
    bank26_ram0_wt_rd_valid <= bank26_ram0_wt_rd_en_d2
    bank26_ram1_wt_rd_valid <= bank26_ram1_wt_rd_en_d2
    bank27_ram0_wt_rd_valid <= bank27_ram0_wt_rd_en_d2
    bank27_ram1_wt_rd_valid <= bank27_ram1_wt_rd_en_d2
    bank28_ram0_wt_rd_valid <= bank28_ram0_wt_rd_en_d2
    bank28_ram1_wt_rd_valid <= bank28_ram1_wt_rd_en_d2
    bank29_ram0_wt_rd_valid <= bank29_ram0_wt_rd_en_d2
    bank29_ram1_wt_rd_valid <= bank29_ram1_wt_rd_en_d2
    bank30_ram0_wt_rd_valid <= bank30_ram0_wt_rd_en_d2
    bank30_ram1_wt_rd_valid <= bank30_ram1_wt_rd_en_d2
    bank31_ram0_wt_rd_valid <= bank31_ram0_wt_rd_en_d2
    bank31_ram1_wt_rd_valid <= bank31_ram1_wt_rd_en_d2
    _sc2buf_wt_rd_valid_w_169 = (((bank0_ram0_wt_rd_valid | bank0_ram1_wt_rd_valid) | bank1_ram0_wt_rd_valid) | bank1_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_170 = (((_sc2buf_wt_rd_valid_w_169 | bank2_ram0_wt_rd_valid) | bank2_ram1_wt_rd_valid) | bank3_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_171 = (((_sc2buf_wt_rd_valid_w_170 | bank3_ram1_wt_rd_valid) | bank4_ram0_wt_rd_valid) | bank4_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_172 = (((_sc2buf_wt_rd_valid_w_171 | bank5_ram0_wt_rd_valid) | bank5_ram1_wt_rd_valid) | bank6_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_173 = (((_sc2buf_wt_rd_valid_w_172 | bank6_ram1_wt_rd_valid) | bank7_ram0_wt_rd_valid) | bank7_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_174 = (((_sc2buf_wt_rd_valid_w_173 | bank8_ram0_wt_rd_valid) | bank8_ram1_wt_rd_valid) | bank9_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_175 = (((_sc2buf_wt_rd_valid_w_174 | bank9_ram1_wt_rd_valid) | bank10_ram0_wt_rd_valid) | bank10_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_176 = (((_sc2buf_wt_rd_valid_w_175 | bank11_ram0_wt_rd_valid) | bank11_ram1_wt_rd_valid) | bank12_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_177 = (((_sc2buf_wt_rd_valid_w_176 | bank12_ram1_wt_rd_valid) | bank13_ram0_wt_rd_valid) | bank13_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_178 = (((_sc2buf_wt_rd_valid_w_177 | bank14_ram0_wt_rd_valid) | bank14_ram1_wt_rd_valid) | bank15_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_179 = (((_sc2buf_wt_rd_valid_w_178 | bank15_ram1_wt_rd_valid) | bank16_ram0_wt_rd_valid) | bank16_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_180 = (((_sc2buf_wt_rd_valid_w_179 | bank17_ram0_wt_rd_valid) | bank17_ram1_wt_rd_valid) | bank18_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_181 = (((_sc2buf_wt_rd_valid_w_180 | bank18_ram1_wt_rd_valid) | bank19_ram0_wt_rd_valid) | bank19_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_182 = (((_sc2buf_wt_rd_valid_w_181 | bank20_ram0_wt_rd_valid) | bank20_ram1_wt_rd_valid) | bank21_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_183 = (((_sc2buf_wt_rd_valid_w_182 | bank21_ram1_wt_rd_valid) | bank22_ram0_wt_rd_valid) | bank22_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_184 = (((_sc2buf_wt_rd_valid_w_183 | bank23_ram0_wt_rd_valid) | bank23_ram1_wt_rd_valid) | bank24_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_185 = (((_sc2buf_wt_rd_valid_w_184 | bank24_ram1_wt_rd_valid) | bank25_ram0_wt_rd_valid) | bank25_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_186 = (((_sc2buf_wt_rd_valid_w_185 | bank26_ram0_wt_rd_valid) | bank26_ram1_wt_rd_valid) | bank27_ram0_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_187 = (((_sc2buf_wt_rd_valid_w_186 | bank27_ram1_wt_rd_valid) | bank28_ram0_wt_rd_valid) | bank28_ram1_wt_rd_valid)
    _sc2buf_wt_rd_valid_w_188 = (((_sc2buf_wt_rd_valid_w_187 | bank29_ram0_wt_rd_valid) | bank29_ram1_wt_rd_valid) | bank30_ram0_wt_rd_valid)
    sc2buf_wt_rd_valid_w <= (((_sc2buf_wt_rd_valid_w_188 | bank30_ram1_wt_rd_valid) | bank31_ram0_wt_rd_valid) | bank31_ram1_wt_rd_valid)
    sc2buf_wt_rd_valid <= sc2buf_wt_rd_valid_w_d4
    bank0_wt_rd_data <= ((bank0_ram1_rd_data & bank0_ram1_wt_rd_valid.replicate(64)) | (bank0_ram0_rd_data & bank0_ram0_wt_rd_valid.replicate(64)))
    bank1_wt_rd_data <= ((bank1_ram1_rd_data & bank1_ram1_wt_rd_valid.replicate(64)) | (bank1_ram0_rd_data & bank1_ram0_wt_rd_valid.replicate(64)))
    bank2_wt_rd_data <= ((bank2_ram1_rd_data & bank2_ram1_wt_rd_valid.replicate(64)) | (bank2_ram0_rd_data & bank2_ram0_wt_rd_valid.replicate(64)))
    bank3_wt_rd_data <= ((bank3_ram1_rd_data & bank3_ram1_wt_rd_valid.replicate(64)) | (bank3_ram0_rd_data & bank3_ram0_wt_rd_valid.replicate(64)))
    bank4_wt_rd_data <= ((bank4_ram1_rd_data & bank4_ram1_wt_rd_valid.replicate(64)) | (bank4_ram0_rd_data & bank4_ram0_wt_rd_valid.replicate(64)))
    bank5_wt_rd_data <= ((bank5_ram1_rd_data & bank5_ram1_wt_rd_valid.replicate(64)) | (bank5_ram0_rd_data & bank5_ram0_wt_rd_valid.replicate(64)))
    bank6_wt_rd_data <= ((bank6_ram1_rd_data & bank6_ram1_wt_rd_valid.replicate(64)) | (bank6_ram0_rd_data & bank6_ram0_wt_rd_valid.replicate(64)))
    bank7_wt_rd_data <= ((bank7_ram1_rd_data & bank7_ram1_wt_rd_valid.replicate(64)) | (bank7_ram0_rd_data & bank7_ram0_wt_rd_valid.replicate(64)))
    bank8_wt_rd_data <= ((bank8_ram1_rd_data & bank8_ram1_wt_rd_valid.replicate(64)) | (bank8_ram0_rd_data & bank8_ram0_wt_rd_valid.replicate(64)))
    bank9_wt_rd_data <= ((bank9_ram1_rd_data & bank9_ram1_wt_rd_valid.replicate(64)) | (bank9_ram0_rd_data & bank9_ram0_wt_rd_valid.replicate(64)))
    bank10_wt_rd_data <= ((bank10_ram1_rd_data & bank10_ram1_wt_rd_valid.replicate(64)) | (bank10_ram0_rd_data & bank10_ram0_wt_rd_valid.replicate(64)))
    bank11_wt_rd_data <= ((bank11_ram1_rd_data & bank11_ram1_wt_rd_valid.replicate(64)) | (bank11_ram0_rd_data & bank11_ram0_wt_rd_valid.replicate(64)))
    bank12_wt_rd_data <= ((bank12_ram1_rd_data & bank12_ram1_wt_rd_valid.replicate(64)) | (bank12_ram0_rd_data & bank12_ram0_wt_rd_valid.replicate(64)))
    bank13_wt_rd_data <= ((bank13_ram1_rd_data & bank13_ram1_wt_rd_valid.replicate(64)) | (bank13_ram0_rd_data & bank13_ram0_wt_rd_valid.replicate(64)))
    bank14_wt_rd_data <= ((bank14_ram1_rd_data & bank14_ram1_wt_rd_valid.replicate(64)) | (bank14_ram0_rd_data & bank14_ram0_wt_rd_valid.replicate(64)))
    bank15_wt_rd_data <= ((bank15_ram1_rd_data & bank15_ram1_wt_rd_valid.replicate(64)) | (bank15_ram0_rd_data & bank15_ram0_wt_rd_valid.replicate(64)))
    bank16_wt_rd_data <= ((bank16_ram1_rd_data & bank16_ram1_wt_rd_valid.replicate(64)) | (bank16_ram0_rd_data & bank16_ram0_wt_rd_valid.replicate(64)))
    bank17_wt_rd_data <= ((bank17_ram1_rd_data & bank17_ram1_wt_rd_valid.replicate(64)) | (bank17_ram0_rd_data & bank17_ram0_wt_rd_valid.replicate(64)))
    bank18_wt_rd_data <= ((bank18_ram1_rd_data & bank18_ram1_wt_rd_valid.replicate(64)) | (bank18_ram0_rd_data & bank18_ram0_wt_rd_valid.replicate(64)))
    bank19_wt_rd_data <= ((bank19_ram1_rd_data & bank19_ram1_wt_rd_valid.replicate(64)) | (bank19_ram0_rd_data & bank19_ram0_wt_rd_valid.replicate(64)))
    bank20_wt_rd_data <= ((bank20_ram1_rd_data & bank20_ram1_wt_rd_valid.replicate(64)) | (bank20_ram0_rd_data & bank20_ram0_wt_rd_valid.replicate(64)))
    bank21_wt_rd_data <= ((bank21_ram1_rd_data & bank21_ram1_wt_rd_valid.replicate(64)) | (bank21_ram0_rd_data & bank21_ram0_wt_rd_valid.replicate(64)))
    bank22_wt_rd_data <= ((bank22_ram1_rd_data & bank22_ram1_wt_rd_valid.replicate(64)) | (bank22_ram0_rd_data & bank22_ram0_wt_rd_valid.replicate(64)))
    bank23_wt_rd_data <= ((bank23_ram1_rd_data & bank23_ram1_wt_rd_valid.replicate(64)) | (bank23_ram0_rd_data & bank23_ram0_wt_rd_valid.replicate(64)))
    bank24_wt_rd_data <= ((bank24_ram1_rd_data & bank24_ram1_wt_rd_valid.replicate(64)) | (bank24_ram0_rd_data & bank24_ram0_wt_rd_valid.replicate(64)))
    bank25_wt_rd_data <= ((bank25_ram1_rd_data & bank25_ram1_wt_rd_valid.replicate(64)) | (bank25_ram0_rd_data & bank25_ram0_wt_rd_valid.replicate(64)))
    bank26_wt_rd_data <= ((bank26_ram1_rd_data & bank26_ram1_wt_rd_valid.replicate(64)) | (bank26_ram0_rd_data & bank26_ram0_wt_rd_valid.replicate(64)))
    bank27_wt_rd_data <= ((bank27_ram1_rd_data & bank27_ram1_wt_rd_valid.replicate(64)) | (bank27_ram0_rd_data & bank27_ram0_wt_rd_valid.replicate(64)))
    bank28_wt_rd_data <= ((bank28_ram1_rd_data & bank28_ram1_wt_rd_valid.replicate(64)) | (bank28_ram0_rd_data & bank28_ram0_wt_rd_valid.replicate(64)))
    bank29_wt_rd_data <= ((bank29_ram1_rd_data & bank29_ram1_wt_rd_valid.replicate(64)) | (bank29_ram0_rd_data & bank29_ram0_wt_rd_valid.replicate(64)))
    bank30_wt_rd_data <= ((bank30_ram1_rd_data & bank30_ram1_wt_rd_valid.replicate(64)) | (bank30_ram0_rd_data & bank30_ram0_wt_rd_valid.replicate(64)))
    bank31_wt_rd_data <= ((bank31_ram1_rd_data & bank31_ram1_wt_rd_valid.replicate(64)) | (bank31_ram0_rd_data & bank31_ram0_wt_rd_valid.replicate(64)))
    l2group0_wt_rd_data_w <= (((l1group0_wt_rd_data | l1group1_wt_rd_data) | l1group2_wt_rd_data) | l1group3_wt_rd_data)
    l2group1_wt_rd_data_w <= (((l1group4_wt_rd_data | l1group5_wt_rd_data) | l1group6_wt_rd_data) | l1group7_wt_rd_data)
    l2group2_wt_rd_data_w <= (((l1group8_wt_rd_data | l1group9_wt_rd_data) | l1group10_wt_rd_data) | l1group11_wt_rd_data)
    l2group3_wt_rd_data_w <= (((l1group12_wt_rd_data | l1group13_wt_rd_data) | l1group14_wt_rd_data) | l1group15_wt_rd_data)
    l2group4_wt_rd_data_w <= (((l1group16_wt_rd_data | l1group17_wt_rd_data) | l1group18_wt_rd_data) | l1group19_wt_rd_data)
    l2group5_wt_rd_data_w <= (((l1group20_wt_rd_data | l1group21_wt_rd_data) | l1group22_wt_rd_data) | l1group23_wt_rd_data)
    l2group6_wt_rd_data_w <= (((l1group24_wt_rd_data | l1group25_wt_rd_data) | l1group26_wt_rd_data) | l1group27_wt_rd_data)
    l2group7_wt_rd_data_w <= (((l1group28_wt_rd_data | l1group29_wt_rd_data) | l1group30_wt_rd_data) | l1group31_wt_rd_data)
    l3group0_wt_rd_data_w <= (((l2group0_wt_rd_data | l2group1_wt_rd_data) | l2group2_wt_rd_data) | l2group3_wt_rd_data)
    l3group1_wt_rd_data_w <= (((l2group4_wt_rd_data | l2group5_wt_rd_data) | l2group6_wt_rd_data) | l2group7_wt_rd_data)
    l4group_wt_rd_data_w <= (l3group0_wt_rd_data | l3group1_wt_rd_data)
    bank0_ram0_rd_en <= ((bank0_ram0_data_rd0_en | bank0_ram0_data_rd1_en) | bank0_ram0_wt_rd_en)
    bank0_ram1_rd_en <= ((bank0_ram1_data_rd0_en | bank0_ram1_data_rd1_en) | bank0_ram1_wt_rd_en)
    bank1_ram0_rd_en <= ((bank1_ram0_data_rd0_en | bank1_ram0_data_rd1_en) | bank1_ram0_wt_rd_en)
    bank1_ram1_rd_en <= ((bank1_ram1_data_rd0_en | bank1_ram1_data_rd1_en) | bank1_ram1_wt_rd_en)
    bank2_ram0_rd_en <= ((bank2_ram0_data_rd0_en | bank2_ram0_data_rd1_en) | bank2_ram0_wt_rd_en)
    bank2_ram1_rd_en <= ((bank2_ram1_data_rd0_en | bank2_ram1_data_rd1_en) | bank2_ram1_wt_rd_en)
    bank3_ram0_rd_en <= ((bank3_ram0_data_rd0_en | bank3_ram0_data_rd1_en) | bank3_ram0_wt_rd_en)
    bank3_ram1_rd_en <= ((bank3_ram1_data_rd0_en | bank3_ram1_data_rd1_en) | bank3_ram1_wt_rd_en)
    bank4_ram0_rd_en <= ((bank4_ram0_data_rd0_en | bank4_ram0_data_rd1_en) | bank4_ram0_wt_rd_en)
    bank4_ram1_rd_en <= ((bank4_ram1_data_rd0_en | bank4_ram1_data_rd1_en) | bank4_ram1_wt_rd_en)
    bank5_ram0_rd_en <= ((bank5_ram0_data_rd0_en | bank5_ram0_data_rd1_en) | bank5_ram0_wt_rd_en)
    bank5_ram1_rd_en <= ((bank5_ram1_data_rd0_en | bank5_ram1_data_rd1_en) | bank5_ram1_wt_rd_en)
    bank6_ram0_rd_en <= ((bank6_ram0_data_rd0_en | bank6_ram0_data_rd1_en) | bank6_ram0_wt_rd_en)
    bank6_ram1_rd_en <= ((bank6_ram1_data_rd0_en | bank6_ram1_data_rd1_en) | bank6_ram1_wt_rd_en)
    bank7_ram0_rd_en <= ((bank7_ram0_data_rd0_en | bank7_ram0_data_rd1_en) | bank7_ram0_wt_rd_en)
    bank7_ram1_rd_en <= ((bank7_ram1_data_rd0_en | bank7_ram1_data_rd1_en) | bank7_ram1_wt_rd_en)
    bank8_ram0_rd_en <= ((bank8_ram0_data_rd0_en | bank8_ram0_data_rd1_en) | bank8_ram0_wt_rd_en)
    bank8_ram1_rd_en <= ((bank8_ram1_data_rd0_en | bank8_ram1_data_rd1_en) | bank8_ram1_wt_rd_en)
    bank9_ram0_rd_en <= ((bank9_ram0_data_rd0_en | bank9_ram0_data_rd1_en) | bank9_ram0_wt_rd_en)
    bank9_ram1_rd_en <= ((bank9_ram1_data_rd0_en | bank9_ram1_data_rd1_en) | bank9_ram1_wt_rd_en)
    bank10_ram0_rd_en <= ((bank10_ram0_data_rd0_en | bank10_ram0_data_rd1_en) | bank10_ram0_wt_rd_en)
    bank10_ram1_rd_en <= ((bank10_ram1_data_rd0_en | bank10_ram1_data_rd1_en) | bank10_ram1_wt_rd_en)
    bank11_ram0_rd_en <= ((bank11_ram0_data_rd0_en | bank11_ram0_data_rd1_en) | bank11_ram0_wt_rd_en)
    bank11_ram1_rd_en <= ((bank11_ram1_data_rd0_en | bank11_ram1_data_rd1_en) | bank11_ram1_wt_rd_en)
    bank12_ram0_rd_en <= ((bank12_ram0_data_rd0_en | bank12_ram0_data_rd1_en) | bank12_ram0_wt_rd_en)
    bank12_ram1_rd_en <= ((bank12_ram1_data_rd0_en | bank12_ram1_data_rd1_en) | bank12_ram1_wt_rd_en)
    bank13_ram0_rd_en <= ((bank13_ram0_data_rd0_en | bank13_ram0_data_rd1_en) | bank13_ram0_wt_rd_en)
    bank13_ram1_rd_en <= ((bank13_ram1_data_rd0_en | bank13_ram1_data_rd1_en) | bank13_ram1_wt_rd_en)
    bank14_ram0_rd_en <= ((bank14_ram0_data_rd0_en | bank14_ram0_data_rd1_en) | bank14_ram0_wt_rd_en)
    bank14_ram1_rd_en <= ((bank14_ram1_data_rd0_en | bank14_ram1_data_rd1_en) | bank14_ram1_wt_rd_en)
    bank15_ram0_rd_en <= ((bank15_ram0_data_rd0_en | bank15_ram0_data_rd1_en) | bank15_ram0_wt_rd_en)
    bank15_ram1_rd_en <= ((bank15_ram1_data_rd0_en | bank15_ram1_data_rd1_en) | bank15_ram1_wt_rd_en)
    bank16_ram0_rd_en <= ((bank16_ram0_data_rd0_en | bank16_ram0_data_rd1_en) | bank16_ram0_wt_rd_en)
    bank16_ram1_rd_en <= ((bank16_ram1_data_rd0_en | bank16_ram1_data_rd1_en) | bank16_ram1_wt_rd_en)
    bank17_ram0_rd_en <= ((bank17_ram0_data_rd0_en | bank17_ram0_data_rd1_en) | bank17_ram0_wt_rd_en)
    bank17_ram1_rd_en <= ((bank17_ram1_data_rd0_en | bank17_ram1_data_rd1_en) | bank17_ram1_wt_rd_en)
    bank18_ram0_rd_en <= ((bank18_ram0_data_rd0_en | bank18_ram0_data_rd1_en) | bank18_ram0_wt_rd_en)
    bank18_ram1_rd_en <= ((bank18_ram1_data_rd0_en | bank18_ram1_data_rd1_en) | bank18_ram1_wt_rd_en)
    bank19_ram0_rd_en <= ((bank19_ram0_data_rd0_en | bank19_ram0_data_rd1_en) | bank19_ram0_wt_rd_en)
    bank19_ram1_rd_en <= ((bank19_ram1_data_rd0_en | bank19_ram1_data_rd1_en) | bank19_ram1_wt_rd_en)
    bank20_ram0_rd_en <= ((bank20_ram0_data_rd0_en | bank20_ram0_data_rd1_en) | bank20_ram0_wt_rd_en)
    bank20_ram1_rd_en <= ((bank20_ram1_data_rd0_en | bank20_ram1_data_rd1_en) | bank20_ram1_wt_rd_en)
    bank21_ram0_rd_en <= ((bank21_ram0_data_rd0_en | bank21_ram0_data_rd1_en) | bank21_ram0_wt_rd_en)
    bank21_ram1_rd_en <= ((bank21_ram1_data_rd0_en | bank21_ram1_data_rd1_en) | bank21_ram1_wt_rd_en)
    bank22_ram0_rd_en <= ((bank22_ram0_data_rd0_en | bank22_ram0_data_rd1_en) | bank22_ram0_wt_rd_en)
    bank22_ram1_rd_en <= ((bank22_ram1_data_rd0_en | bank22_ram1_data_rd1_en) | bank22_ram1_wt_rd_en)
    bank23_ram0_rd_en <= ((bank23_ram0_data_rd0_en | bank23_ram0_data_rd1_en) | bank23_ram0_wt_rd_en)
    bank23_ram1_rd_en <= ((bank23_ram1_data_rd0_en | bank23_ram1_data_rd1_en) | bank23_ram1_wt_rd_en)
    bank24_ram0_rd_en <= ((bank24_ram0_data_rd0_en | bank24_ram0_data_rd1_en) | bank24_ram0_wt_rd_en)
    bank24_ram1_rd_en <= ((bank24_ram1_data_rd0_en | bank24_ram1_data_rd1_en) | bank24_ram1_wt_rd_en)
    bank25_ram0_rd_en <= ((bank25_ram0_data_rd0_en | bank25_ram0_data_rd1_en) | bank25_ram0_wt_rd_en)
    bank25_ram1_rd_en <= ((bank25_ram1_data_rd0_en | bank25_ram1_data_rd1_en) | bank25_ram1_wt_rd_en)
    bank26_ram0_rd_en <= ((bank26_ram0_data_rd0_en | bank26_ram0_data_rd1_en) | bank26_ram0_wt_rd_en)
    bank26_ram1_rd_en <= ((bank26_ram1_data_rd0_en | bank26_ram1_data_rd1_en) | bank26_ram1_wt_rd_en)
    bank27_ram0_rd_en <= ((bank27_ram0_data_rd0_en | bank27_ram0_data_rd1_en) | bank27_ram0_wt_rd_en)
    bank27_ram1_rd_en <= ((bank27_ram1_data_rd0_en | bank27_ram1_data_rd1_en) | bank27_ram1_wt_rd_en)
    bank28_ram0_rd_en <= ((bank28_ram0_data_rd0_en | bank28_ram0_data_rd1_en) | bank28_ram0_wt_rd_en)
    bank28_ram1_rd_en <= ((bank28_ram1_data_rd0_en | bank28_ram1_data_rd1_en) | bank28_ram1_wt_rd_en)
    bank29_ram0_rd_en <= ((bank29_ram0_data_rd0_en | bank29_ram0_data_rd1_en) | bank29_ram0_wt_rd_en)
    bank29_ram1_rd_en <= ((bank29_ram1_data_rd0_en | bank29_ram1_data_rd1_en) | bank29_ram1_wt_rd_en)
    bank30_ram0_rd_en <= ((bank30_ram0_data_rd0_en | bank30_ram0_data_rd1_en) | bank30_ram0_wt_rd_en)
    bank30_ram1_rd_en <= ((bank30_ram1_data_rd0_en | bank30_ram1_data_rd1_en) | bank30_ram1_wt_rd_en)
    bank31_ram0_rd_en <= ((bank31_ram0_data_rd0_en | bank31_ram0_data_rd1_en) | bank31_ram0_wt_rd_en)
    bank31_ram1_rd_en <= ((bank31_ram1_data_rd0_en | bank31_ram1_data_rd1_en) | bank31_ram1_wt_rd_en)
  end
end

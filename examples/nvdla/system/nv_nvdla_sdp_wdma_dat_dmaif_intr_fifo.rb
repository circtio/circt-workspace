# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_intr.v:160 (fixed configuration)
class NvNvdlaSdpWdmaDatDmaifIntrFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :intr_fifo_wr_pvld
  input :intr_fifo_wr_pd
  input :intr_fifo_rd_prdy
  output :intr_fifo_rd_pvld
  output :intr_fifo_rd_pd
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :intr_fifo_rd_pd_p
  wire :intr_fifo_rd_prdy_d
  wire :intr_fifo_rd_prdy_d_o
  wire :intr_fifo_rd_pvld_int
  wire :intr_fifo_rd_pvld_p
  wire :intr_fifo_rd_pvld_int_o
  wire :intr_fifo_rd_pvld_o
  wire :rd_popping
  wire :intr_fifo_rd_pd_o
  wire :rd_req_next_o
  wire :intr_fifo_rd_pvld_int_d
  wire :rd_req_next
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_0_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_1_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_2_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_3_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_4_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_5_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_6_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_7_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_8_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_9_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_10_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_11_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_12_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_13_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_14_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_15_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_16_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_17_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_18_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_19_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_20_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_21_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_22_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_23_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_24_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_25_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_26_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_27_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_28_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_29_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_30_A
  wire :UJ_BBOX2UNIT_UNUSED_pwrbus_31_A

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_0, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_0_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_0, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_1, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_1_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_1, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_2, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_2_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_2, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_3, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_3_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_3, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_4, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_4_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_4, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_5, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_5_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_5, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_6, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_6_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_6, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_7, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_7_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_7, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_8, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_8_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_8, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_9, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_9_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_9, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_10, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_10_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_10, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_11, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_11_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_11, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_12, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_12_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_12, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_13, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_13_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_13, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_14, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_14_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_14, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_15, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_15_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_15, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_16, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_16_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_16, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_17, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_17_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_17, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_18, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_18_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_18, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_19, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_19_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_19, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_20, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_20_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_20, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_21, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_21_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_21, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_22, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_22_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_22, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_23, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_23_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_23, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_24, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_24_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_24, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_25, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_25_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_25, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_26, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_26_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_26, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_27, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_27_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_27, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_28, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_28_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_28, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_29, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_29_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_29, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_30, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_30_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_30, :A]

  instance :UJ_BBOX2UNIT_UNUSED_pwrbus_31, NvBlkboxSink
  port :UJ_BBOX2UNIT_UNUSED_pwrbus_31_A => [:UJ_BBOX2UNIT_UNUSED_pwrbus_31, :A]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intr_fifo_rd_prdy_d: 1 } do
    intr_fifo_rd_prdy_d <= intr_fifo_rd_prdy
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intr_fifo_rd_pvld_int_o: 0 } do
    intr_fifo_rd_pvld_int_o <= rd_req_next_o
  end

  sequential clock: :nvdla_core_clk_mgated do
    _intr_fifo_rd_pd_o_1 = mux((~((intr_fifo_rd_pvld_int & rd_req_next_o) & rd_popping)), intr_fifo_rd_pd_o, lit(0, width: 1))
    intr_fifo_rd_pd_o <= mux(((intr_fifo_rd_pvld_int & rd_req_next_o) & rd_popping), intr_fifo_rd_pd_p, _intr_fifo_rd_pd_o_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intr_fifo_rd_pvld_int: 0, intr_fifo_rd_pvld_int_d: 0 } do
    intr_fifo_rd_pvld_int <= mux(((~intr_fifo_rd_pvld_int) | intr_fifo_rd_prdy), rd_req_next, mux((~((~intr_fifo_rd_pvld_int) | intr_fifo_rd_prdy)), intr_fifo_rd_pvld_int, lit(0, width: 1)))
    intr_fifo_rd_pvld_int_d <= intr_fifo_rd_pvld_int
  end

  sequential clock: :nvdla_core_clk do
    _intr_fifo_rd_pd_2 = case_expr((~intr_fifo_rd_prdy_d_o), {
      0 => intr_fifo_rd_pd_p,
      1 => intr_fifo_rd_pd_o
    }, default: lit(0, width: 1), width: 1)
    _intr_fifo_rd_pd_3 = mux((~(rd_req_next & ((~intr_fifo_rd_pvld_int) | intr_fifo_rd_prdy))), intr_fifo_rd_pd, lit(0, width: 1))
    intr_fifo_rd_pd <= mux((rd_req_next & ((~intr_fifo_rd_pvld_int) | intr_fifo_rd_prdy)), _intr_fifo_rd_pd_2, _intr_fifo_rd_pd_3)
  end

  behavior do
    intr_fifo_rd_pd_p <= intr_fifo_wr_pd
    intr_fifo_rd_pvld <= intr_fifo_rd_pvld_int
    intr_fifo_rd_pvld_p <= intr_fifo_wr_pvld
    intr_fifo_rd_pvld_o <= intr_fifo_rd_pvld_int_o
    rd_popping <= (intr_fifo_rd_pvld_p & (~(intr_fifo_rd_pvld_int_o & (~intr_fifo_rd_prdy_d_o))))
    rd_req_next_o <= (intr_fifo_rd_pvld_p | (intr_fifo_rd_pvld_int_o & (~intr_fifo_rd_prdy_d_o)))
    intr_fifo_rd_prdy_d_o <= (~((intr_fifo_rd_pvld_o & intr_fifo_rd_pvld_int_d) & (~intr_fifo_rd_prdy_d)))
    rd_req_next <= mux((~intr_fifo_rd_prdy_d_o), intr_fifo_rd_pvld_o, intr_fifo_rd_pvld_p)
    nvdla_core_clk_mgated_enable <= ((intr_fifo_wr_pvld | (intr_fifo_rd_pvld_int & intr_fifo_rd_prdy_d)) | (intr_fifo_rd_pvld_int_o & intr_fifo_rd_prdy_d_o))
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_0_A <= pwrbus_ram_pd[0]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_1_A <= pwrbus_ram_pd[1]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_2_A <= pwrbus_ram_pd[2]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_3_A <= pwrbus_ram_pd[3]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_4_A <= pwrbus_ram_pd[4]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_5_A <= pwrbus_ram_pd[5]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_6_A <= pwrbus_ram_pd[6]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_7_A <= pwrbus_ram_pd[7]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_8_A <= pwrbus_ram_pd[8]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_9_A <= pwrbus_ram_pd[9]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_10_A <= pwrbus_ram_pd[10]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_11_A <= pwrbus_ram_pd[11]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_12_A <= pwrbus_ram_pd[12]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_13_A <= pwrbus_ram_pd[13]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_14_A <= pwrbus_ram_pd[14]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_15_A <= pwrbus_ram_pd[15]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_16_A <= pwrbus_ram_pd[16]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_17_A <= pwrbus_ram_pd[17]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_18_A <= pwrbus_ram_pd[18]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_19_A <= pwrbus_ram_pd[19]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_20_A <= pwrbus_ram_pd[20]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_21_A <= pwrbus_ram_pd[21]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_22_A <= pwrbus_ram_pd[22]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_23_A <= pwrbus_ram_pd[23]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_24_A <= pwrbus_ram_pd[24]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_25_A <= pwrbus_ram_pd[25]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_26_A <= pwrbus_ram_pd[26]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_27_A <= pwrbus_ram_pd[27]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_28_A <= pwrbus_ram_pd[28]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_29_A <= pwrbus_ram_pd[29]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_30_A <= pwrbus_ram_pd[30]
    self.UJ_BBOX2UNIT_UNUSED_pwrbus_31_A <= pwrbus_ram_pd[31]
  end
end

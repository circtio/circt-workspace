# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_falcon2csb_fifo.v:331 (fixed configuration)
class NvNvdlaCsbMasterFalcon2csbFifoFlopramRwa4x50 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_falcon2csb_fifo_flopram_rwa_4x50"
  end

  input :clk
  input :clk_mgated
  input :pwrbus_ram_pd, width: 32
  input :di, width: 50
  input :iwe
  input :we
  input :wa, width: 2
  input :ra, width: 2
  output :dout, width: 50

  wire :di_d, width: 50
  wire :ram_ff0, width: 50
  wire :ram_ff1, width: 50
  wire :ram_ff2, width: 50
  wire :ram_ff3, width: 50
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

  sequential clock: :clk do
    di_d <= mux(iwe, di, di_d)
  end

  sequential clock: :clk_mgated do
    ram_ff0 <= mux((we & (wa == lit(0, width: 2))), di_d, ram_ff0)
    ram_ff1 <= mux((we & (wa == lit(1, width: 2))), di_d, ram_ff1)
    ram_ff2 <= mux((we & (wa == lit(2, width: 2))), di_d, ram_ff2)
    ram_ff3 <= mux((we & (wa == lit(3, width: 2))), di_d, ram_ff3)
  end

  behavior do
    dout <= case_expr(ra, {
      0 => ram_ff0,
      1 => ram_ff1,
      2 => ram_ff2,
      3 => ram_ff3
    }, default: lit(0, width: 50), width: 50)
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

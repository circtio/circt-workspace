# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_PDP_WDMA_DAT_fifo.v:1279 (fixed configuration)
class NvNvdlaPdpWdmaDatFifo32x8FlopramRwsa32x8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_WDMA_DAT_fifo_32x8_flopram_rwsa_32x8"
  end

  input :clk
  input :pwrbus_ram_pd, width: 32
  input :di, width: 8
  input :we
  input :wa, width: 5
  input :ra, width: 6
  output :dout, width: 8

  wire :ram_ff0, width: 8
  wire :ram_ff1, width: 8
  wire :ram_ff2, width: 8
  wire :ram_ff3, width: 8
  wire :ram_ff4, width: 8
  wire :ram_ff5, width: 8
  wire :ram_ff6, width: 8
  wire :ram_ff7, width: 8
  wire :ram_ff8, width: 8
  wire :ram_ff9, width: 8
  wire :ram_ff10, width: 8
  wire :ram_ff11, width: 8
  wire :ram_ff12, width: 8
  wire :ram_ff13, width: 8
  wire :ram_ff14, width: 8
  wire :ram_ff15, width: 8
  wire :ram_ff16, width: 8
  wire :ram_ff17, width: 8
  wire :ram_ff18, width: 8
  wire :ram_ff19, width: 8
  wire :ram_ff20, width: 8
  wire :ram_ff21, width: 8
  wire :ram_ff22, width: 8
  wire :ram_ff23, width: 8
  wire :ram_ff24, width: 8
  wire :ram_ff25, width: 8
  wire :ram_ff26, width: 8
  wire :ram_ff27, width: 8
  wire :ram_ff28, width: 8
  wire :ram_ff29, width: 8
  wire :ram_ff30, width: 8
  wire :ram_ff31, width: 8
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
    ram_ff0 <= mux((we & (wa == lit(0, width: 5))), di, ram_ff0)
    ram_ff1 <= mux((we & (wa == lit(1, width: 5))), di, ram_ff1)
    ram_ff2 <= mux((we & (wa == lit(2, width: 5))), di, ram_ff2)
    ram_ff3 <= mux((we & (wa == lit(3, width: 5))), di, ram_ff3)
    ram_ff4 <= mux((we & (wa == lit(4, width: 5))), di, ram_ff4)
    ram_ff5 <= mux((we & (wa == lit(5, width: 5))), di, ram_ff5)
    ram_ff6 <= mux((we & (wa == lit(6, width: 5))), di, ram_ff6)
    ram_ff7 <= mux((we & (wa == lit(7, width: 5))), di, ram_ff7)
    ram_ff8 <= mux((we & (wa == lit(8, width: 5))), di, ram_ff8)
    ram_ff9 <= mux((we & (wa == lit(9, width: 5))), di, ram_ff9)
    ram_ff10 <= mux((we & (wa == lit(10, width: 5))), di, ram_ff10)
    ram_ff11 <= mux((we & (wa == lit(11, width: 5))), di, ram_ff11)
    ram_ff12 <= mux((we & (wa == lit(12, width: 5))), di, ram_ff12)
    ram_ff13 <= mux((we & (wa == lit(13, width: 5))), di, ram_ff13)
    ram_ff14 <= mux((we & (wa == lit(14, width: 5))), di, ram_ff14)
    ram_ff15 <= mux((we & (wa == lit(15, width: 5))), di, ram_ff15)
    ram_ff16 <= mux((we & (wa == lit(16, width: 5))), di, ram_ff16)
    ram_ff17 <= mux((we & (wa == lit(17, width: 5))), di, ram_ff17)
    ram_ff18 <= mux((we & (wa == lit(18, width: 5))), di, ram_ff18)
    ram_ff19 <= mux((we & (wa == lit(19, width: 5))), di, ram_ff19)
    ram_ff20 <= mux((we & (wa == lit(20, width: 5))), di, ram_ff20)
    ram_ff21 <= mux((we & (wa == lit(21, width: 5))), di, ram_ff21)
    ram_ff22 <= mux((we & (wa == lit(22, width: 5))), di, ram_ff22)
    ram_ff23 <= mux((we & (wa == lit(23, width: 5))), di, ram_ff23)
    ram_ff24 <= mux((we & (wa == lit(24, width: 5))), di, ram_ff24)
    ram_ff25 <= mux((we & (wa == lit(25, width: 5))), di, ram_ff25)
    ram_ff26 <= mux((we & (wa == lit(26, width: 5))), di, ram_ff26)
    ram_ff27 <= mux((we & (wa == lit(27, width: 5))), di, ram_ff27)
    ram_ff28 <= mux((we & (wa == lit(28, width: 5))), di, ram_ff28)
    ram_ff29 <= mux((we & (wa == lit(29, width: 5))), di, ram_ff29)
    ram_ff30 <= mux((we & (wa == lit(30, width: 5))), di, ram_ff30)
    ram_ff31 <= mux((we & (wa == lit(31, width: 5))), di, ram_ff31)
  end

  behavior do
    dout <= case_expr(ra, {
      0 => ram_ff0,
      1 => ram_ff1,
      2 => ram_ff2,
      3 => ram_ff3,
      4 => ram_ff4,
      5 => ram_ff5,
      6 => ram_ff6,
      7 => ram_ff7,
      8 => ram_ff8,
      9 => ram_ff9,
      10 => ram_ff10,
      11 => ram_ff11,
      12 => ram_ff12,
      13 => ram_ff13,
      14 => ram_ff14,
      15 => ram_ff15,
      16 => ram_ff16,
      17 => ram_ff17,
      18 => ram_ff18,
      19 => ram_ff19,
      20 => ram_ff20,
      21 => ram_ff21,
      22 => ram_ff22,
      23 => ram_ff23,
      24 => ram_ff24,
      25 => ram_ff25,
      26 => ram_ff26,
      27 => ram_ff27,
      28 => ram_ff28,
      29 => ram_ff29,
      30 => ram_ff30,
      31 => ram_ff31,
      32 => di
    }, default: lit(0, width: 8), width: 8)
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

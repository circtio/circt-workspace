# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_sg2pack_fifo.v:183 (fixed configuration)
class NvNvdlaCdmaImgSg2packFifoFlopramRwsa128x11 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_sg2pack_fifo_flopram_rwsa_128x11"
  end

  input :clk
  input :clk_mgated
  input :pwrbus_ram_pd, width: 32
  input :di, width: 11
  input :iwe
  input :we
  input :wa, width: 7
  input :ra, width: 8
  output :dout, width: 11

  wire :di_d, width: 11
  wire :ram_ff0, width: 11
  wire :ram_ff1, width: 11
  wire :ram_ff2, width: 11
  wire :ram_ff3, width: 11
  wire :ram_ff4, width: 11
  wire :ram_ff5, width: 11
  wire :ram_ff6, width: 11
  wire :ram_ff7, width: 11
  wire :ram_ff8, width: 11
  wire :ram_ff9, width: 11
  wire :ram_ff10, width: 11
  wire :ram_ff11, width: 11
  wire :ram_ff12, width: 11
  wire :ram_ff13, width: 11
  wire :ram_ff14, width: 11
  wire :ram_ff15, width: 11
  wire :ram_ff16, width: 11
  wire :ram_ff17, width: 11
  wire :ram_ff18, width: 11
  wire :ram_ff19, width: 11
  wire :ram_ff20, width: 11
  wire :ram_ff21, width: 11
  wire :ram_ff22, width: 11
  wire :ram_ff23, width: 11
  wire :ram_ff24, width: 11
  wire :ram_ff25, width: 11
  wire :ram_ff26, width: 11
  wire :ram_ff27, width: 11
  wire :ram_ff28, width: 11
  wire :ram_ff29, width: 11
  wire :ram_ff30, width: 11
  wire :ram_ff31, width: 11
  wire :ram_ff32, width: 11
  wire :ram_ff33, width: 11
  wire :ram_ff34, width: 11
  wire :ram_ff35, width: 11
  wire :ram_ff36, width: 11
  wire :ram_ff37, width: 11
  wire :ram_ff38, width: 11
  wire :ram_ff39, width: 11
  wire :ram_ff40, width: 11
  wire :ram_ff41, width: 11
  wire :ram_ff42, width: 11
  wire :ram_ff43, width: 11
  wire :ram_ff44, width: 11
  wire :ram_ff45, width: 11
  wire :ram_ff46, width: 11
  wire :ram_ff47, width: 11
  wire :ram_ff48, width: 11
  wire :ram_ff49, width: 11
  wire :ram_ff50, width: 11
  wire :ram_ff51, width: 11
  wire :ram_ff52, width: 11
  wire :ram_ff53, width: 11
  wire :ram_ff54, width: 11
  wire :ram_ff55, width: 11
  wire :ram_ff56, width: 11
  wire :ram_ff57, width: 11
  wire :ram_ff58, width: 11
  wire :ram_ff59, width: 11
  wire :ram_ff60, width: 11
  wire :ram_ff61, width: 11
  wire :ram_ff62, width: 11
  wire :ram_ff63, width: 11
  wire :ram_ff64, width: 11
  wire :ram_ff65, width: 11
  wire :ram_ff66, width: 11
  wire :ram_ff67, width: 11
  wire :ram_ff68, width: 11
  wire :ram_ff69, width: 11
  wire :ram_ff70, width: 11
  wire :ram_ff71, width: 11
  wire :ram_ff72, width: 11
  wire :ram_ff73, width: 11
  wire :ram_ff74, width: 11
  wire :ram_ff75, width: 11
  wire :ram_ff76, width: 11
  wire :ram_ff77, width: 11
  wire :ram_ff78, width: 11
  wire :ram_ff79, width: 11
  wire :ram_ff80, width: 11
  wire :ram_ff81, width: 11
  wire :ram_ff82, width: 11
  wire :ram_ff83, width: 11
  wire :ram_ff84, width: 11
  wire :ram_ff85, width: 11
  wire :ram_ff86, width: 11
  wire :ram_ff87, width: 11
  wire :ram_ff88, width: 11
  wire :ram_ff89, width: 11
  wire :ram_ff90, width: 11
  wire :ram_ff91, width: 11
  wire :ram_ff92, width: 11
  wire :ram_ff93, width: 11
  wire :ram_ff94, width: 11
  wire :ram_ff95, width: 11
  wire :ram_ff96, width: 11
  wire :ram_ff97, width: 11
  wire :ram_ff98, width: 11
  wire :ram_ff99, width: 11
  wire :ram_ff100, width: 11
  wire :ram_ff101, width: 11
  wire :ram_ff102, width: 11
  wire :ram_ff103, width: 11
  wire :ram_ff104, width: 11
  wire :ram_ff105, width: 11
  wire :ram_ff106, width: 11
  wire :ram_ff107, width: 11
  wire :ram_ff108, width: 11
  wire :ram_ff109, width: 11
  wire :ram_ff110, width: 11
  wire :ram_ff111, width: 11
  wire :ram_ff112, width: 11
  wire :ram_ff113, width: 11
  wire :ram_ff114, width: 11
  wire :ram_ff115, width: 11
  wire :ram_ff116, width: 11
  wire :ram_ff117, width: 11
  wire :ram_ff118, width: 11
  wire :ram_ff119, width: 11
  wire :ram_ff120, width: 11
  wire :ram_ff121, width: 11
  wire :ram_ff122, width: 11
  wire :ram_ff123, width: 11
  wire :ram_ff124, width: 11
  wire :ram_ff125, width: 11
  wire :ram_ff126, width: 11
  wire :ram_ff127, width: 11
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
    ram_ff0 <= mux((we & (wa == lit(0, width: 7))), di_d, ram_ff0)
    ram_ff1 <= mux((we & (wa == lit(1, width: 7))), di_d, ram_ff1)
    ram_ff2 <= mux((we & (wa == lit(2, width: 7))), di_d, ram_ff2)
    ram_ff3 <= mux((we & (wa == lit(3, width: 7))), di_d, ram_ff3)
    ram_ff4 <= mux((we & (wa == lit(4, width: 7))), di_d, ram_ff4)
    ram_ff5 <= mux((we & (wa == lit(5, width: 7))), di_d, ram_ff5)
    ram_ff6 <= mux((we & (wa == lit(6, width: 7))), di_d, ram_ff6)
    ram_ff7 <= mux((we & (wa == lit(7, width: 7))), di_d, ram_ff7)
    ram_ff8 <= mux((we & (wa == lit(8, width: 7))), di_d, ram_ff8)
    ram_ff9 <= mux((we & (wa == lit(9, width: 7))), di_d, ram_ff9)
    ram_ff10 <= mux((we & (wa == lit(10, width: 7))), di_d, ram_ff10)
    ram_ff11 <= mux((we & (wa == lit(11, width: 7))), di_d, ram_ff11)
    ram_ff12 <= mux((we & (wa == lit(12, width: 7))), di_d, ram_ff12)
    ram_ff13 <= mux((we & (wa == lit(13, width: 7))), di_d, ram_ff13)
    ram_ff14 <= mux((we & (wa == lit(14, width: 7))), di_d, ram_ff14)
    ram_ff15 <= mux((we & (wa == lit(15, width: 7))), di_d, ram_ff15)
    ram_ff16 <= mux((we & (wa == lit(16, width: 7))), di_d, ram_ff16)
    ram_ff17 <= mux((we & (wa == lit(17, width: 7))), di_d, ram_ff17)
    ram_ff18 <= mux((we & (wa == lit(18, width: 7))), di_d, ram_ff18)
    ram_ff19 <= mux((we & (wa == lit(19, width: 7))), di_d, ram_ff19)
    ram_ff20 <= mux((we & (wa == lit(20, width: 7))), di_d, ram_ff20)
    ram_ff21 <= mux((we & (wa == lit(21, width: 7))), di_d, ram_ff21)
    ram_ff22 <= mux((we & (wa == lit(22, width: 7))), di_d, ram_ff22)
    ram_ff23 <= mux((we & (wa == lit(23, width: 7))), di_d, ram_ff23)
    ram_ff24 <= mux((we & (wa == lit(24, width: 7))), di_d, ram_ff24)
    ram_ff25 <= mux((we & (wa == lit(25, width: 7))), di_d, ram_ff25)
    ram_ff26 <= mux((we & (wa == lit(26, width: 7))), di_d, ram_ff26)
    ram_ff27 <= mux((we & (wa == lit(27, width: 7))), di_d, ram_ff27)
    ram_ff28 <= mux((we & (wa == lit(28, width: 7))), di_d, ram_ff28)
    ram_ff29 <= mux((we & (wa == lit(29, width: 7))), di_d, ram_ff29)
    ram_ff30 <= mux((we & (wa == lit(30, width: 7))), di_d, ram_ff30)
    ram_ff31 <= mux((we & (wa == lit(31, width: 7))), di_d, ram_ff31)
    ram_ff32 <= mux((we & (wa == lit(32, width: 7))), di_d, ram_ff32)
    ram_ff33 <= mux((we & (wa == lit(33, width: 7))), di_d, ram_ff33)
    ram_ff34 <= mux((we & (wa == lit(34, width: 7))), di_d, ram_ff34)
    ram_ff35 <= mux((we & (wa == lit(35, width: 7))), di_d, ram_ff35)
    ram_ff36 <= mux((we & (wa == lit(36, width: 7))), di_d, ram_ff36)
    ram_ff37 <= mux((we & (wa == lit(37, width: 7))), di_d, ram_ff37)
    ram_ff38 <= mux((we & (wa == lit(38, width: 7))), di_d, ram_ff38)
    ram_ff39 <= mux((we & (wa == lit(39, width: 7))), di_d, ram_ff39)
    ram_ff40 <= mux((we & (wa == lit(40, width: 7))), di_d, ram_ff40)
    ram_ff41 <= mux((we & (wa == lit(41, width: 7))), di_d, ram_ff41)
    ram_ff42 <= mux((we & (wa == lit(42, width: 7))), di_d, ram_ff42)
    ram_ff43 <= mux((we & (wa == lit(43, width: 7))), di_d, ram_ff43)
    ram_ff44 <= mux((we & (wa == lit(44, width: 7))), di_d, ram_ff44)
    ram_ff45 <= mux((we & (wa == lit(45, width: 7))), di_d, ram_ff45)
    ram_ff46 <= mux((we & (wa == lit(46, width: 7))), di_d, ram_ff46)
    ram_ff47 <= mux((we & (wa == lit(47, width: 7))), di_d, ram_ff47)
    ram_ff48 <= mux((we & (wa == lit(48, width: 7))), di_d, ram_ff48)
    ram_ff49 <= mux((we & (wa == lit(49, width: 7))), di_d, ram_ff49)
    ram_ff50 <= mux((we & (wa == lit(50, width: 7))), di_d, ram_ff50)
    ram_ff51 <= mux((we & (wa == lit(51, width: 7))), di_d, ram_ff51)
    ram_ff52 <= mux((we & (wa == lit(52, width: 7))), di_d, ram_ff52)
    ram_ff53 <= mux((we & (wa == lit(53, width: 7))), di_d, ram_ff53)
    ram_ff54 <= mux((we & (wa == lit(54, width: 7))), di_d, ram_ff54)
    ram_ff55 <= mux((we & (wa == lit(55, width: 7))), di_d, ram_ff55)
    ram_ff56 <= mux((we & (wa == lit(56, width: 7))), di_d, ram_ff56)
    ram_ff57 <= mux((we & (wa == lit(57, width: 7))), di_d, ram_ff57)
    ram_ff58 <= mux((we & (wa == lit(58, width: 7))), di_d, ram_ff58)
    ram_ff59 <= mux((we & (wa == lit(59, width: 7))), di_d, ram_ff59)
    ram_ff60 <= mux((we & (wa == lit(60, width: 7))), di_d, ram_ff60)
    ram_ff61 <= mux((we & (wa == lit(61, width: 7))), di_d, ram_ff61)
    ram_ff62 <= mux((we & (wa == lit(62, width: 7))), di_d, ram_ff62)
    ram_ff63 <= mux((we & (wa == lit(63, width: 7))), di_d, ram_ff63)
    ram_ff64 <= mux((we & (wa == lit(64, width: 7))), di_d, ram_ff64)
    ram_ff65 <= mux((we & (wa == lit(65, width: 7))), di_d, ram_ff65)
    ram_ff66 <= mux((we & (wa == lit(66, width: 7))), di_d, ram_ff66)
    ram_ff67 <= mux((we & (wa == lit(67, width: 7))), di_d, ram_ff67)
    ram_ff68 <= mux((we & (wa == lit(68, width: 7))), di_d, ram_ff68)
    ram_ff69 <= mux((we & (wa == lit(69, width: 7))), di_d, ram_ff69)
    ram_ff70 <= mux((we & (wa == lit(70, width: 7))), di_d, ram_ff70)
    ram_ff71 <= mux((we & (wa == lit(71, width: 7))), di_d, ram_ff71)
    ram_ff72 <= mux((we & (wa == lit(72, width: 7))), di_d, ram_ff72)
    ram_ff73 <= mux((we & (wa == lit(73, width: 7))), di_d, ram_ff73)
    ram_ff74 <= mux((we & (wa == lit(74, width: 7))), di_d, ram_ff74)
    ram_ff75 <= mux((we & (wa == lit(75, width: 7))), di_d, ram_ff75)
    ram_ff76 <= mux((we & (wa == lit(76, width: 7))), di_d, ram_ff76)
    ram_ff77 <= mux((we & (wa == lit(77, width: 7))), di_d, ram_ff77)
    ram_ff78 <= mux((we & (wa == lit(78, width: 7))), di_d, ram_ff78)
    ram_ff79 <= mux((we & (wa == lit(79, width: 7))), di_d, ram_ff79)
    ram_ff80 <= mux((we & (wa == lit(80, width: 7))), di_d, ram_ff80)
    ram_ff81 <= mux((we & (wa == lit(81, width: 7))), di_d, ram_ff81)
    ram_ff82 <= mux((we & (wa == lit(82, width: 7))), di_d, ram_ff82)
    ram_ff83 <= mux((we & (wa == lit(83, width: 7))), di_d, ram_ff83)
    ram_ff84 <= mux((we & (wa == lit(84, width: 7))), di_d, ram_ff84)
    ram_ff85 <= mux((we & (wa == lit(85, width: 7))), di_d, ram_ff85)
    ram_ff86 <= mux((we & (wa == lit(86, width: 7))), di_d, ram_ff86)
    ram_ff87 <= mux((we & (wa == lit(87, width: 7))), di_d, ram_ff87)
    ram_ff88 <= mux((we & (wa == lit(88, width: 7))), di_d, ram_ff88)
    ram_ff89 <= mux((we & (wa == lit(89, width: 7))), di_d, ram_ff89)
    ram_ff90 <= mux((we & (wa == lit(90, width: 7))), di_d, ram_ff90)
    ram_ff91 <= mux((we & (wa == lit(91, width: 7))), di_d, ram_ff91)
    ram_ff92 <= mux((we & (wa == lit(92, width: 7))), di_d, ram_ff92)
    ram_ff93 <= mux((we & (wa == lit(93, width: 7))), di_d, ram_ff93)
    ram_ff94 <= mux((we & (wa == lit(94, width: 7))), di_d, ram_ff94)
    ram_ff95 <= mux((we & (wa == lit(95, width: 7))), di_d, ram_ff95)
    ram_ff96 <= mux((we & (wa == lit(96, width: 7))), di_d, ram_ff96)
    ram_ff97 <= mux((we & (wa == lit(97, width: 7))), di_d, ram_ff97)
    ram_ff98 <= mux((we & (wa == lit(98, width: 7))), di_d, ram_ff98)
    ram_ff99 <= mux((we & (wa == lit(99, width: 7))), di_d, ram_ff99)
    ram_ff100 <= mux((we & (wa == lit(100, width: 7))), di_d, ram_ff100)
    ram_ff101 <= mux((we & (wa == lit(101, width: 7))), di_d, ram_ff101)
    ram_ff102 <= mux((we & (wa == lit(102, width: 7))), di_d, ram_ff102)
    ram_ff103 <= mux((we & (wa == lit(103, width: 7))), di_d, ram_ff103)
    ram_ff104 <= mux((we & (wa == lit(104, width: 7))), di_d, ram_ff104)
    ram_ff105 <= mux((we & (wa == lit(105, width: 7))), di_d, ram_ff105)
    ram_ff106 <= mux((we & (wa == lit(106, width: 7))), di_d, ram_ff106)
    ram_ff107 <= mux((we & (wa == lit(107, width: 7))), di_d, ram_ff107)
    ram_ff108 <= mux((we & (wa == lit(108, width: 7))), di_d, ram_ff108)
    ram_ff109 <= mux((we & (wa == lit(109, width: 7))), di_d, ram_ff109)
    ram_ff110 <= mux((we & (wa == lit(110, width: 7))), di_d, ram_ff110)
    ram_ff111 <= mux((we & (wa == lit(111, width: 7))), di_d, ram_ff111)
    ram_ff112 <= mux((we & (wa == lit(112, width: 7))), di_d, ram_ff112)
    ram_ff113 <= mux((we & (wa == lit(113, width: 7))), di_d, ram_ff113)
    ram_ff114 <= mux((we & (wa == lit(114, width: 7))), di_d, ram_ff114)
    ram_ff115 <= mux((we & (wa == lit(115, width: 7))), di_d, ram_ff115)
    ram_ff116 <= mux((we & (wa == lit(116, width: 7))), di_d, ram_ff116)
    ram_ff117 <= mux((we & (wa == lit(117, width: 7))), di_d, ram_ff117)
    ram_ff118 <= mux((we & (wa == lit(118, width: 7))), di_d, ram_ff118)
    ram_ff119 <= mux((we & (wa == lit(119, width: 7))), di_d, ram_ff119)
    ram_ff120 <= mux((we & (wa == lit(120, width: 7))), di_d, ram_ff120)
    ram_ff121 <= mux((we & (wa == lit(121, width: 7))), di_d, ram_ff121)
    ram_ff122 <= mux((we & (wa == lit(122, width: 7))), di_d, ram_ff122)
    ram_ff123 <= mux((we & (wa == lit(123, width: 7))), di_d, ram_ff123)
    ram_ff124 <= mux((we & (wa == lit(124, width: 7))), di_d, ram_ff124)
    ram_ff125 <= mux((we & (wa == lit(125, width: 7))), di_d, ram_ff125)
    ram_ff126 <= mux((we & (wa == lit(126, width: 7))), di_d, ram_ff126)
    ram_ff127 <= mux((we & (wa == lit(127, width: 7))), di_d, ram_ff127)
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
      32 => ram_ff32,
      33 => ram_ff33,
      34 => ram_ff34,
      35 => ram_ff35,
      36 => ram_ff36,
      37 => ram_ff37,
      38 => ram_ff38,
      39 => ram_ff39,
      40 => ram_ff40,
      41 => ram_ff41,
      42 => ram_ff42,
      43 => ram_ff43,
      44 => ram_ff44,
      45 => ram_ff45,
      46 => ram_ff46,
      47 => ram_ff47,
      48 => ram_ff48,
      49 => ram_ff49,
      50 => ram_ff50,
      51 => ram_ff51,
      52 => ram_ff52,
      53 => ram_ff53,
      54 => ram_ff54,
      55 => ram_ff55,
      56 => ram_ff56,
      57 => ram_ff57,
      58 => ram_ff58,
      59 => ram_ff59,
      60 => ram_ff60,
      61 => ram_ff61,
      62 => ram_ff62,
      63 => ram_ff63,
      64 => ram_ff64,
      65 => ram_ff65,
      66 => ram_ff66,
      67 => ram_ff67,
      68 => ram_ff68,
      69 => ram_ff69,
      70 => ram_ff70,
      71 => ram_ff71,
      72 => ram_ff72,
      73 => ram_ff73,
      74 => ram_ff74,
      75 => ram_ff75,
      76 => ram_ff76,
      77 => ram_ff77,
      78 => ram_ff78,
      79 => ram_ff79,
      80 => ram_ff80,
      81 => ram_ff81,
      82 => ram_ff82,
      83 => ram_ff83,
      84 => ram_ff84,
      85 => ram_ff85,
      86 => ram_ff86,
      87 => ram_ff87,
      88 => ram_ff88,
      89 => ram_ff89,
      90 => ram_ff90,
      91 => ram_ff91,
      92 => ram_ff92,
      93 => ram_ff93,
      94 => ram_ff94,
      95 => ram_ff95,
      96 => ram_ff96,
      97 => ram_ff97,
      98 => ram_ff98,
      99 => ram_ff99,
      100 => ram_ff100,
      101 => ram_ff101,
      102 => ram_ff102,
      103 => ram_ff103,
      104 => ram_ff104,
      105 => ram_ff105,
      106 => ram_ff106,
      107 => ram_ff107,
      108 => ram_ff108,
      109 => ram_ff109,
      110 => ram_ff110,
      111 => ram_ff111,
      112 => ram_ff112,
      113 => ram_ff113,
      114 => ram_ff114,
      115 => ram_ff115,
      116 => ram_ff116,
      117 => ram_ff117,
      118 => ram_ff118,
      119 => ram_ff119,
      120 => ram_ff120,
      121 => ram_ff121,
      122 => ram_ff122,
      123 => ram_ff123,
      124 => ram_ff124,
      125 => ram_ff125,
      126 => ram_ff126,
      127 => ram_ff127,
      128 => di_d
    }, default: lit(0, width: 11), width: 11)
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

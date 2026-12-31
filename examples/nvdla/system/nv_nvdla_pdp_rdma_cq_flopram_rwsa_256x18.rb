# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_RDMA_cq.v:172 (fixed configuration)
class NvNvdlaPdpRdmaCqFlopramRwsa256x18 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_cq_flopram_rwsa_256x18"
  end

  input :clk
  input :pwrbus_ram_pd, width: 32
  input :di, width: 18
  input :we
  input :wa, width: 8
  input :ra, width: 8
  output :dout, width: 18

  wire :ram_ff0, width: 18
  wire :ram_ff1, width: 18
  wire :ram_ff2, width: 18
  wire :ram_ff3, width: 18
  wire :ram_ff4, width: 18
  wire :ram_ff5, width: 18
  wire :ram_ff6, width: 18
  wire :ram_ff7, width: 18
  wire :ram_ff8, width: 18
  wire :ram_ff9, width: 18
  wire :ram_ff10, width: 18
  wire :ram_ff11, width: 18
  wire :ram_ff12, width: 18
  wire :ram_ff13, width: 18
  wire :ram_ff14, width: 18
  wire :ram_ff15, width: 18
  wire :ram_ff16, width: 18
  wire :ram_ff17, width: 18
  wire :ram_ff18, width: 18
  wire :ram_ff19, width: 18
  wire :ram_ff20, width: 18
  wire :ram_ff21, width: 18
  wire :ram_ff22, width: 18
  wire :ram_ff23, width: 18
  wire :ram_ff24, width: 18
  wire :ram_ff25, width: 18
  wire :ram_ff26, width: 18
  wire :ram_ff27, width: 18
  wire :ram_ff28, width: 18
  wire :ram_ff29, width: 18
  wire :ram_ff30, width: 18
  wire :ram_ff31, width: 18
  wire :ram_ff32, width: 18
  wire :ram_ff33, width: 18
  wire :ram_ff34, width: 18
  wire :ram_ff35, width: 18
  wire :ram_ff36, width: 18
  wire :ram_ff37, width: 18
  wire :ram_ff38, width: 18
  wire :ram_ff39, width: 18
  wire :ram_ff40, width: 18
  wire :ram_ff41, width: 18
  wire :ram_ff42, width: 18
  wire :ram_ff43, width: 18
  wire :ram_ff44, width: 18
  wire :ram_ff45, width: 18
  wire :ram_ff46, width: 18
  wire :ram_ff47, width: 18
  wire :ram_ff48, width: 18
  wire :ram_ff49, width: 18
  wire :ram_ff50, width: 18
  wire :ram_ff51, width: 18
  wire :ram_ff52, width: 18
  wire :ram_ff53, width: 18
  wire :ram_ff54, width: 18
  wire :ram_ff55, width: 18
  wire :ram_ff56, width: 18
  wire :ram_ff57, width: 18
  wire :ram_ff58, width: 18
  wire :ram_ff59, width: 18
  wire :ram_ff60, width: 18
  wire :ram_ff61, width: 18
  wire :ram_ff62, width: 18
  wire :ram_ff63, width: 18
  wire :ram_ff64, width: 18
  wire :ram_ff65, width: 18
  wire :ram_ff66, width: 18
  wire :ram_ff67, width: 18
  wire :ram_ff68, width: 18
  wire :ram_ff69, width: 18
  wire :ram_ff70, width: 18
  wire :ram_ff71, width: 18
  wire :ram_ff72, width: 18
  wire :ram_ff73, width: 18
  wire :ram_ff74, width: 18
  wire :ram_ff75, width: 18
  wire :ram_ff76, width: 18
  wire :ram_ff77, width: 18
  wire :ram_ff78, width: 18
  wire :ram_ff79, width: 18
  wire :ram_ff80, width: 18
  wire :ram_ff81, width: 18
  wire :ram_ff82, width: 18
  wire :ram_ff83, width: 18
  wire :ram_ff84, width: 18
  wire :ram_ff85, width: 18
  wire :ram_ff86, width: 18
  wire :ram_ff87, width: 18
  wire :ram_ff88, width: 18
  wire :ram_ff89, width: 18
  wire :ram_ff90, width: 18
  wire :ram_ff91, width: 18
  wire :ram_ff92, width: 18
  wire :ram_ff93, width: 18
  wire :ram_ff94, width: 18
  wire :ram_ff95, width: 18
  wire :ram_ff96, width: 18
  wire :ram_ff97, width: 18
  wire :ram_ff98, width: 18
  wire :ram_ff99, width: 18
  wire :ram_ff100, width: 18
  wire :ram_ff101, width: 18
  wire :ram_ff102, width: 18
  wire :ram_ff103, width: 18
  wire :ram_ff104, width: 18
  wire :ram_ff105, width: 18
  wire :ram_ff106, width: 18
  wire :ram_ff107, width: 18
  wire :ram_ff108, width: 18
  wire :ram_ff109, width: 18
  wire :ram_ff110, width: 18
  wire :ram_ff111, width: 18
  wire :ram_ff112, width: 18
  wire :ram_ff113, width: 18
  wire :ram_ff114, width: 18
  wire :ram_ff115, width: 18
  wire :ram_ff116, width: 18
  wire :ram_ff117, width: 18
  wire :ram_ff118, width: 18
  wire :ram_ff119, width: 18
  wire :ram_ff120, width: 18
  wire :ram_ff121, width: 18
  wire :ram_ff122, width: 18
  wire :ram_ff123, width: 18
  wire :ram_ff124, width: 18
  wire :ram_ff125, width: 18
  wire :ram_ff126, width: 18
  wire :ram_ff127, width: 18
  wire :ram_ff128, width: 18
  wire :ram_ff129, width: 18
  wire :ram_ff130, width: 18
  wire :ram_ff131, width: 18
  wire :ram_ff132, width: 18
  wire :ram_ff133, width: 18
  wire :ram_ff134, width: 18
  wire :ram_ff135, width: 18
  wire :ram_ff136, width: 18
  wire :ram_ff137, width: 18
  wire :ram_ff138, width: 18
  wire :ram_ff139, width: 18
  wire :ram_ff140, width: 18
  wire :ram_ff141, width: 18
  wire :ram_ff142, width: 18
  wire :ram_ff143, width: 18
  wire :ram_ff144, width: 18
  wire :ram_ff145, width: 18
  wire :ram_ff146, width: 18
  wire :ram_ff147, width: 18
  wire :ram_ff148, width: 18
  wire :ram_ff149, width: 18
  wire :ram_ff150, width: 18
  wire :ram_ff151, width: 18
  wire :ram_ff152, width: 18
  wire :ram_ff153, width: 18
  wire :ram_ff154, width: 18
  wire :ram_ff155, width: 18
  wire :ram_ff156, width: 18
  wire :ram_ff157, width: 18
  wire :ram_ff158, width: 18
  wire :ram_ff159, width: 18
  wire :ram_ff160, width: 18
  wire :ram_ff161, width: 18
  wire :ram_ff162, width: 18
  wire :ram_ff163, width: 18
  wire :ram_ff164, width: 18
  wire :ram_ff165, width: 18
  wire :ram_ff166, width: 18
  wire :ram_ff167, width: 18
  wire :ram_ff168, width: 18
  wire :ram_ff169, width: 18
  wire :ram_ff170, width: 18
  wire :ram_ff171, width: 18
  wire :ram_ff172, width: 18
  wire :ram_ff173, width: 18
  wire :ram_ff174, width: 18
  wire :ram_ff175, width: 18
  wire :ram_ff176, width: 18
  wire :ram_ff177, width: 18
  wire :ram_ff178, width: 18
  wire :ram_ff179, width: 18
  wire :ram_ff180, width: 18
  wire :ram_ff181, width: 18
  wire :ram_ff182, width: 18
  wire :ram_ff183, width: 18
  wire :ram_ff184, width: 18
  wire :ram_ff185, width: 18
  wire :ram_ff186, width: 18
  wire :ram_ff187, width: 18
  wire :ram_ff188, width: 18
  wire :ram_ff189, width: 18
  wire :ram_ff190, width: 18
  wire :ram_ff191, width: 18
  wire :ram_ff192, width: 18
  wire :ram_ff193, width: 18
  wire :ram_ff194, width: 18
  wire :ram_ff195, width: 18
  wire :ram_ff196, width: 18
  wire :ram_ff197, width: 18
  wire :ram_ff198, width: 18
  wire :ram_ff199, width: 18
  wire :ram_ff200, width: 18
  wire :ram_ff201, width: 18
  wire :ram_ff202, width: 18
  wire :ram_ff203, width: 18
  wire :ram_ff204, width: 18
  wire :ram_ff205, width: 18
  wire :ram_ff206, width: 18
  wire :ram_ff207, width: 18
  wire :ram_ff208, width: 18
  wire :ram_ff209, width: 18
  wire :ram_ff210, width: 18
  wire :ram_ff211, width: 18
  wire :ram_ff212, width: 18
  wire :ram_ff213, width: 18
  wire :ram_ff214, width: 18
  wire :ram_ff215, width: 18
  wire :ram_ff216, width: 18
  wire :ram_ff217, width: 18
  wire :ram_ff218, width: 18
  wire :ram_ff219, width: 18
  wire :ram_ff220, width: 18
  wire :ram_ff221, width: 18
  wire :ram_ff222, width: 18
  wire :ram_ff223, width: 18
  wire :ram_ff224, width: 18
  wire :ram_ff225, width: 18
  wire :ram_ff226, width: 18
  wire :ram_ff227, width: 18
  wire :ram_ff228, width: 18
  wire :ram_ff229, width: 18
  wire :ram_ff230, width: 18
  wire :ram_ff231, width: 18
  wire :ram_ff232, width: 18
  wire :ram_ff233, width: 18
  wire :ram_ff234, width: 18
  wire :ram_ff235, width: 18
  wire :ram_ff236, width: 18
  wire :ram_ff237, width: 18
  wire :ram_ff238, width: 18
  wire :ram_ff239, width: 18
  wire :ram_ff240, width: 18
  wire :ram_ff241, width: 18
  wire :ram_ff242, width: 18
  wire :ram_ff243, width: 18
  wire :ram_ff244, width: 18
  wire :ram_ff245, width: 18
  wire :ram_ff246, width: 18
  wire :ram_ff247, width: 18
  wire :ram_ff248, width: 18
  wire :ram_ff249, width: 18
  wire :ram_ff250, width: 18
  wire :ram_ff251, width: 18
  wire :ram_ff252, width: 18
  wire :ram_ff253, width: 18
  wire :ram_ff254, width: 18
  wire :ram_ff255, width: 18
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
    ram_ff0 <= mux((we & (wa == lit(0, width: 8))), di, ram_ff0)
    ram_ff1 <= mux((we & (wa == lit(1, width: 8))), di, ram_ff1)
    ram_ff2 <= mux((we & (wa == lit(2, width: 8))), di, ram_ff2)
    ram_ff3 <= mux((we & (wa == lit(3, width: 8))), di, ram_ff3)
    ram_ff4 <= mux((we & (wa == lit(4, width: 8))), di, ram_ff4)
    ram_ff5 <= mux((we & (wa == lit(5, width: 8))), di, ram_ff5)
    ram_ff6 <= mux((we & (wa == lit(6, width: 8))), di, ram_ff6)
    ram_ff7 <= mux((we & (wa == lit(7, width: 8))), di, ram_ff7)
    ram_ff8 <= mux((we & (wa == lit(8, width: 8))), di, ram_ff8)
    ram_ff9 <= mux((we & (wa == lit(9, width: 8))), di, ram_ff9)
    ram_ff10 <= mux((we & (wa == lit(10, width: 8))), di, ram_ff10)
    ram_ff11 <= mux((we & (wa == lit(11, width: 8))), di, ram_ff11)
    ram_ff12 <= mux((we & (wa == lit(12, width: 8))), di, ram_ff12)
    ram_ff13 <= mux((we & (wa == lit(13, width: 8))), di, ram_ff13)
    ram_ff14 <= mux((we & (wa == lit(14, width: 8))), di, ram_ff14)
    ram_ff15 <= mux((we & (wa == lit(15, width: 8))), di, ram_ff15)
    ram_ff16 <= mux((we & (wa == lit(16, width: 8))), di, ram_ff16)
    ram_ff17 <= mux((we & (wa == lit(17, width: 8))), di, ram_ff17)
    ram_ff18 <= mux((we & (wa == lit(18, width: 8))), di, ram_ff18)
    ram_ff19 <= mux((we & (wa == lit(19, width: 8))), di, ram_ff19)
    ram_ff20 <= mux((we & (wa == lit(20, width: 8))), di, ram_ff20)
    ram_ff21 <= mux((we & (wa == lit(21, width: 8))), di, ram_ff21)
    ram_ff22 <= mux((we & (wa == lit(22, width: 8))), di, ram_ff22)
    ram_ff23 <= mux((we & (wa == lit(23, width: 8))), di, ram_ff23)
    ram_ff24 <= mux((we & (wa == lit(24, width: 8))), di, ram_ff24)
    ram_ff25 <= mux((we & (wa == lit(25, width: 8))), di, ram_ff25)
    ram_ff26 <= mux((we & (wa == lit(26, width: 8))), di, ram_ff26)
    ram_ff27 <= mux((we & (wa == lit(27, width: 8))), di, ram_ff27)
    ram_ff28 <= mux((we & (wa == lit(28, width: 8))), di, ram_ff28)
    ram_ff29 <= mux((we & (wa == lit(29, width: 8))), di, ram_ff29)
    ram_ff30 <= mux((we & (wa == lit(30, width: 8))), di, ram_ff30)
    ram_ff31 <= mux((we & (wa == lit(31, width: 8))), di, ram_ff31)
    ram_ff32 <= mux((we & (wa == lit(32, width: 8))), di, ram_ff32)
    ram_ff33 <= mux((we & (wa == lit(33, width: 8))), di, ram_ff33)
    ram_ff34 <= mux((we & (wa == lit(34, width: 8))), di, ram_ff34)
    ram_ff35 <= mux((we & (wa == lit(35, width: 8))), di, ram_ff35)
    ram_ff36 <= mux((we & (wa == lit(36, width: 8))), di, ram_ff36)
    ram_ff37 <= mux((we & (wa == lit(37, width: 8))), di, ram_ff37)
    ram_ff38 <= mux((we & (wa == lit(38, width: 8))), di, ram_ff38)
    ram_ff39 <= mux((we & (wa == lit(39, width: 8))), di, ram_ff39)
    ram_ff40 <= mux((we & (wa == lit(40, width: 8))), di, ram_ff40)
    ram_ff41 <= mux((we & (wa == lit(41, width: 8))), di, ram_ff41)
    ram_ff42 <= mux((we & (wa == lit(42, width: 8))), di, ram_ff42)
    ram_ff43 <= mux((we & (wa == lit(43, width: 8))), di, ram_ff43)
    ram_ff44 <= mux((we & (wa == lit(44, width: 8))), di, ram_ff44)
    ram_ff45 <= mux((we & (wa == lit(45, width: 8))), di, ram_ff45)
    ram_ff46 <= mux((we & (wa == lit(46, width: 8))), di, ram_ff46)
    ram_ff47 <= mux((we & (wa == lit(47, width: 8))), di, ram_ff47)
    ram_ff48 <= mux((we & (wa == lit(48, width: 8))), di, ram_ff48)
    ram_ff49 <= mux((we & (wa == lit(49, width: 8))), di, ram_ff49)
    ram_ff50 <= mux((we & (wa == lit(50, width: 8))), di, ram_ff50)
    ram_ff51 <= mux((we & (wa == lit(51, width: 8))), di, ram_ff51)
    ram_ff52 <= mux((we & (wa == lit(52, width: 8))), di, ram_ff52)
    ram_ff53 <= mux((we & (wa == lit(53, width: 8))), di, ram_ff53)
    ram_ff54 <= mux((we & (wa == lit(54, width: 8))), di, ram_ff54)
    ram_ff55 <= mux((we & (wa == lit(55, width: 8))), di, ram_ff55)
    ram_ff56 <= mux((we & (wa == lit(56, width: 8))), di, ram_ff56)
    ram_ff57 <= mux((we & (wa == lit(57, width: 8))), di, ram_ff57)
    ram_ff58 <= mux((we & (wa == lit(58, width: 8))), di, ram_ff58)
    ram_ff59 <= mux((we & (wa == lit(59, width: 8))), di, ram_ff59)
    ram_ff60 <= mux((we & (wa == lit(60, width: 8))), di, ram_ff60)
    ram_ff61 <= mux((we & (wa == lit(61, width: 8))), di, ram_ff61)
    ram_ff62 <= mux((we & (wa == lit(62, width: 8))), di, ram_ff62)
    ram_ff63 <= mux((we & (wa == lit(63, width: 8))), di, ram_ff63)
    ram_ff64 <= mux((we & (wa == lit(64, width: 8))), di, ram_ff64)
    ram_ff65 <= mux((we & (wa == lit(65, width: 8))), di, ram_ff65)
    ram_ff66 <= mux((we & (wa == lit(66, width: 8))), di, ram_ff66)
    ram_ff67 <= mux((we & (wa == lit(67, width: 8))), di, ram_ff67)
    ram_ff68 <= mux((we & (wa == lit(68, width: 8))), di, ram_ff68)
    ram_ff69 <= mux((we & (wa == lit(69, width: 8))), di, ram_ff69)
    ram_ff70 <= mux((we & (wa == lit(70, width: 8))), di, ram_ff70)
    ram_ff71 <= mux((we & (wa == lit(71, width: 8))), di, ram_ff71)
    ram_ff72 <= mux((we & (wa == lit(72, width: 8))), di, ram_ff72)
    ram_ff73 <= mux((we & (wa == lit(73, width: 8))), di, ram_ff73)
    ram_ff74 <= mux((we & (wa == lit(74, width: 8))), di, ram_ff74)
    ram_ff75 <= mux((we & (wa == lit(75, width: 8))), di, ram_ff75)
    ram_ff76 <= mux((we & (wa == lit(76, width: 8))), di, ram_ff76)
    ram_ff77 <= mux((we & (wa == lit(77, width: 8))), di, ram_ff77)
    ram_ff78 <= mux((we & (wa == lit(78, width: 8))), di, ram_ff78)
    ram_ff79 <= mux((we & (wa == lit(79, width: 8))), di, ram_ff79)
    ram_ff80 <= mux((we & (wa == lit(80, width: 8))), di, ram_ff80)
    ram_ff81 <= mux((we & (wa == lit(81, width: 8))), di, ram_ff81)
    ram_ff82 <= mux((we & (wa == lit(82, width: 8))), di, ram_ff82)
    ram_ff83 <= mux((we & (wa == lit(83, width: 8))), di, ram_ff83)
    ram_ff84 <= mux((we & (wa == lit(84, width: 8))), di, ram_ff84)
    ram_ff85 <= mux((we & (wa == lit(85, width: 8))), di, ram_ff85)
    ram_ff86 <= mux((we & (wa == lit(86, width: 8))), di, ram_ff86)
    ram_ff87 <= mux((we & (wa == lit(87, width: 8))), di, ram_ff87)
    ram_ff88 <= mux((we & (wa == lit(88, width: 8))), di, ram_ff88)
    ram_ff89 <= mux((we & (wa == lit(89, width: 8))), di, ram_ff89)
    ram_ff90 <= mux((we & (wa == lit(90, width: 8))), di, ram_ff90)
    ram_ff91 <= mux((we & (wa == lit(91, width: 8))), di, ram_ff91)
    ram_ff92 <= mux((we & (wa == lit(92, width: 8))), di, ram_ff92)
    ram_ff93 <= mux((we & (wa == lit(93, width: 8))), di, ram_ff93)
    ram_ff94 <= mux((we & (wa == lit(94, width: 8))), di, ram_ff94)
    ram_ff95 <= mux((we & (wa == lit(95, width: 8))), di, ram_ff95)
    ram_ff96 <= mux((we & (wa == lit(96, width: 8))), di, ram_ff96)
    ram_ff97 <= mux((we & (wa == lit(97, width: 8))), di, ram_ff97)
    ram_ff98 <= mux((we & (wa == lit(98, width: 8))), di, ram_ff98)
    ram_ff99 <= mux((we & (wa == lit(99, width: 8))), di, ram_ff99)
    ram_ff100 <= mux((we & (wa == lit(100, width: 8))), di, ram_ff100)
    ram_ff101 <= mux((we & (wa == lit(101, width: 8))), di, ram_ff101)
    ram_ff102 <= mux((we & (wa == lit(102, width: 8))), di, ram_ff102)
    ram_ff103 <= mux((we & (wa == lit(103, width: 8))), di, ram_ff103)
    ram_ff104 <= mux((we & (wa == lit(104, width: 8))), di, ram_ff104)
    ram_ff105 <= mux((we & (wa == lit(105, width: 8))), di, ram_ff105)
    ram_ff106 <= mux((we & (wa == lit(106, width: 8))), di, ram_ff106)
    ram_ff107 <= mux((we & (wa == lit(107, width: 8))), di, ram_ff107)
    ram_ff108 <= mux((we & (wa == lit(108, width: 8))), di, ram_ff108)
    ram_ff109 <= mux((we & (wa == lit(109, width: 8))), di, ram_ff109)
    ram_ff110 <= mux((we & (wa == lit(110, width: 8))), di, ram_ff110)
    ram_ff111 <= mux((we & (wa == lit(111, width: 8))), di, ram_ff111)
    ram_ff112 <= mux((we & (wa == lit(112, width: 8))), di, ram_ff112)
    ram_ff113 <= mux((we & (wa == lit(113, width: 8))), di, ram_ff113)
    ram_ff114 <= mux((we & (wa == lit(114, width: 8))), di, ram_ff114)
    ram_ff115 <= mux((we & (wa == lit(115, width: 8))), di, ram_ff115)
    ram_ff116 <= mux((we & (wa == lit(116, width: 8))), di, ram_ff116)
    ram_ff117 <= mux((we & (wa == lit(117, width: 8))), di, ram_ff117)
    ram_ff118 <= mux((we & (wa == lit(118, width: 8))), di, ram_ff118)
    ram_ff119 <= mux((we & (wa == lit(119, width: 8))), di, ram_ff119)
    ram_ff120 <= mux((we & (wa == lit(120, width: 8))), di, ram_ff120)
    ram_ff121 <= mux((we & (wa == lit(121, width: 8))), di, ram_ff121)
    ram_ff122 <= mux((we & (wa == lit(122, width: 8))), di, ram_ff122)
    ram_ff123 <= mux((we & (wa == lit(123, width: 8))), di, ram_ff123)
    ram_ff124 <= mux((we & (wa == lit(124, width: 8))), di, ram_ff124)
    ram_ff125 <= mux((we & (wa == lit(125, width: 8))), di, ram_ff125)
    ram_ff126 <= mux((we & (wa == lit(126, width: 8))), di, ram_ff126)
    ram_ff127 <= mux((we & (wa == lit(127, width: 8))), di, ram_ff127)
    ram_ff128 <= mux((we & (wa == lit(128, width: 8))), di, ram_ff128)
    ram_ff129 <= mux((we & (wa == lit(129, width: 8))), di, ram_ff129)
    ram_ff130 <= mux((we & (wa == lit(130, width: 8))), di, ram_ff130)
    ram_ff131 <= mux((we & (wa == lit(131, width: 8))), di, ram_ff131)
    ram_ff132 <= mux((we & (wa == lit(132, width: 8))), di, ram_ff132)
    ram_ff133 <= mux((we & (wa == lit(133, width: 8))), di, ram_ff133)
    ram_ff134 <= mux((we & (wa == lit(134, width: 8))), di, ram_ff134)
    ram_ff135 <= mux((we & (wa == lit(135, width: 8))), di, ram_ff135)
    ram_ff136 <= mux((we & (wa == lit(136, width: 8))), di, ram_ff136)
    ram_ff137 <= mux((we & (wa == lit(137, width: 8))), di, ram_ff137)
    ram_ff138 <= mux((we & (wa == lit(138, width: 8))), di, ram_ff138)
    ram_ff139 <= mux((we & (wa == lit(139, width: 8))), di, ram_ff139)
    ram_ff140 <= mux((we & (wa == lit(140, width: 8))), di, ram_ff140)
    ram_ff141 <= mux((we & (wa == lit(141, width: 8))), di, ram_ff141)
    ram_ff142 <= mux((we & (wa == lit(142, width: 8))), di, ram_ff142)
    ram_ff143 <= mux((we & (wa == lit(143, width: 8))), di, ram_ff143)
    ram_ff144 <= mux((we & (wa == lit(144, width: 8))), di, ram_ff144)
    ram_ff145 <= mux((we & (wa == lit(145, width: 8))), di, ram_ff145)
    ram_ff146 <= mux((we & (wa == lit(146, width: 8))), di, ram_ff146)
    ram_ff147 <= mux((we & (wa == lit(147, width: 8))), di, ram_ff147)
    ram_ff148 <= mux((we & (wa == lit(148, width: 8))), di, ram_ff148)
    ram_ff149 <= mux((we & (wa == lit(149, width: 8))), di, ram_ff149)
    ram_ff150 <= mux((we & (wa == lit(150, width: 8))), di, ram_ff150)
    ram_ff151 <= mux((we & (wa == lit(151, width: 8))), di, ram_ff151)
    ram_ff152 <= mux((we & (wa == lit(152, width: 8))), di, ram_ff152)
    ram_ff153 <= mux((we & (wa == lit(153, width: 8))), di, ram_ff153)
    ram_ff154 <= mux((we & (wa == lit(154, width: 8))), di, ram_ff154)
    ram_ff155 <= mux((we & (wa == lit(155, width: 8))), di, ram_ff155)
    ram_ff156 <= mux((we & (wa == lit(156, width: 8))), di, ram_ff156)
    ram_ff157 <= mux((we & (wa == lit(157, width: 8))), di, ram_ff157)
    ram_ff158 <= mux((we & (wa == lit(158, width: 8))), di, ram_ff158)
    ram_ff159 <= mux((we & (wa == lit(159, width: 8))), di, ram_ff159)
    ram_ff160 <= mux((we & (wa == lit(160, width: 8))), di, ram_ff160)
    ram_ff161 <= mux((we & (wa == lit(161, width: 8))), di, ram_ff161)
    ram_ff162 <= mux((we & (wa == lit(162, width: 8))), di, ram_ff162)
    ram_ff163 <= mux((we & (wa == lit(163, width: 8))), di, ram_ff163)
    ram_ff164 <= mux((we & (wa == lit(164, width: 8))), di, ram_ff164)
    ram_ff165 <= mux((we & (wa == lit(165, width: 8))), di, ram_ff165)
    ram_ff166 <= mux((we & (wa == lit(166, width: 8))), di, ram_ff166)
    ram_ff167 <= mux((we & (wa == lit(167, width: 8))), di, ram_ff167)
    ram_ff168 <= mux((we & (wa == lit(168, width: 8))), di, ram_ff168)
    ram_ff169 <= mux((we & (wa == lit(169, width: 8))), di, ram_ff169)
    ram_ff170 <= mux((we & (wa == lit(170, width: 8))), di, ram_ff170)
    ram_ff171 <= mux((we & (wa == lit(171, width: 8))), di, ram_ff171)
    ram_ff172 <= mux((we & (wa == lit(172, width: 8))), di, ram_ff172)
    ram_ff173 <= mux((we & (wa == lit(173, width: 8))), di, ram_ff173)
    ram_ff174 <= mux((we & (wa == lit(174, width: 8))), di, ram_ff174)
    ram_ff175 <= mux((we & (wa == lit(175, width: 8))), di, ram_ff175)
    ram_ff176 <= mux((we & (wa == lit(176, width: 8))), di, ram_ff176)
    ram_ff177 <= mux((we & (wa == lit(177, width: 8))), di, ram_ff177)
    ram_ff178 <= mux((we & (wa == lit(178, width: 8))), di, ram_ff178)
    ram_ff179 <= mux((we & (wa == lit(179, width: 8))), di, ram_ff179)
    ram_ff180 <= mux((we & (wa == lit(180, width: 8))), di, ram_ff180)
    ram_ff181 <= mux((we & (wa == lit(181, width: 8))), di, ram_ff181)
    ram_ff182 <= mux((we & (wa == lit(182, width: 8))), di, ram_ff182)
    ram_ff183 <= mux((we & (wa == lit(183, width: 8))), di, ram_ff183)
    ram_ff184 <= mux((we & (wa == lit(184, width: 8))), di, ram_ff184)
    ram_ff185 <= mux((we & (wa == lit(185, width: 8))), di, ram_ff185)
    ram_ff186 <= mux((we & (wa == lit(186, width: 8))), di, ram_ff186)
    ram_ff187 <= mux((we & (wa == lit(187, width: 8))), di, ram_ff187)
    ram_ff188 <= mux((we & (wa == lit(188, width: 8))), di, ram_ff188)
    ram_ff189 <= mux((we & (wa == lit(189, width: 8))), di, ram_ff189)
    ram_ff190 <= mux((we & (wa == lit(190, width: 8))), di, ram_ff190)
    ram_ff191 <= mux((we & (wa == lit(191, width: 8))), di, ram_ff191)
    ram_ff192 <= mux((we & (wa == lit(192, width: 8))), di, ram_ff192)
    ram_ff193 <= mux((we & (wa == lit(193, width: 8))), di, ram_ff193)
    ram_ff194 <= mux((we & (wa == lit(194, width: 8))), di, ram_ff194)
    ram_ff195 <= mux((we & (wa == lit(195, width: 8))), di, ram_ff195)
    ram_ff196 <= mux((we & (wa == lit(196, width: 8))), di, ram_ff196)
    ram_ff197 <= mux((we & (wa == lit(197, width: 8))), di, ram_ff197)
    ram_ff198 <= mux((we & (wa == lit(198, width: 8))), di, ram_ff198)
    ram_ff199 <= mux((we & (wa == lit(199, width: 8))), di, ram_ff199)
    ram_ff200 <= mux((we & (wa == lit(200, width: 8))), di, ram_ff200)
    ram_ff201 <= mux((we & (wa == lit(201, width: 8))), di, ram_ff201)
    ram_ff202 <= mux((we & (wa == lit(202, width: 8))), di, ram_ff202)
    ram_ff203 <= mux((we & (wa == lit(203, width: 8))), di, ram_ff203)
    ram_ff204 <= mux((we & (wa == lit(204, width: 8))), di, ram_ff204)
    ram_ff205 <= mux((we & (wa == lit(205, width: 8))), di, ram_ff205)
    ram_ff206 <= mux((we & (wa == lit(206, width: 8))), di, ram_ff206)
    ram_ff207 <= mux((we & (wa == lit(207, width: 8))), di, ram_ff207)
    ram_ff208 <= mux((we & (wa == lit(208, width: 8))), di, ram_ff208)
    ram_ff209 <= mux((we & (wa == lit(209, width: 8))), di, ram_ff209)
    ram_ff210 <= mux((we & (wa == lit(210, width: 8))), di, ram_ff210)
    ram_ff211 <= mux((we & (wa == lit(211, width: 8))), di, ram_ff211)
    ram_ff212 <= mux((we & (wa == lit(212, width: 8))), di, ram_ff212)
    ram_ff213 <= mux((we & (wa == lit(213, width: 8))), di, ram_ff213)
    ram_ff214 <= mux((we & (wa == lit(214, width: 8))), di, ram_ff214)
    ram_ff215 <= mux((we & (wa == lit(215, width: 8))), di, ram_ff215)
    ram_ff216 <= mux((we & (wa == lit(216, width: 8))), di, ram_ff216)
    ram_ff217 <= mux((we & (wa == lit(217, width: 8))), di, ram_ff217)
    ram_ff218 <= mux((we & (wa == lit(218, width: 8))), di, ram_ff218)
    ram_ff219 <= mux((we & (wa == lit(219, width: 8))), di, ram_ff219)
    ram_ff220 <= mux((we & (wa == lit(220, width: 8))), di, ram_ff220)
    ram_ff221 <= mux((we & (wa == lit(221, width: 8))), di, ram_ff221)
    ram_ff222 <= mux((we & (wa == lit(222, width: 8))), di, ram_ff222)
    ram_ff223 <= mux((we & (wa == lit(223, width: 8))), di, ram_ff223)
    ram_ff224 <= mux((we & (wa == lit(224, width: 8))), di, ram_ff224)
    ram_ff225 <= mux((we & (wa == lit(225, width: 8))), di, ram_ff225)
    ram_ff226 <= mux((we & (wa == lit(226, width: 8))), di, ram_ff226)
    ram_ff227 <= mux((we & (wa == lit(227, width: 8))), di, ram_ff227)
    ram_ff228 <= mux((we & (wa == lit(228, width: 8))), di, ram_ff228)
    ram_ff229 <= mux((we & (wa == lit(229, width: 8))), di, ram_ff229)
    ram_ff230 <= mux((we & (wa == lit(230, width: 8))), di, ram_ff230)
    ram_ff231 <= mux((we & (wa == lit(231, width: 8))), di, ram_ff231)
    ram_ff232 <= mux((we & (wa == lit(232, width: 8))), di, ram_ff232)
    ram_ff233 <= mux((we & (wa == lit(233, width: 8))), di, ram_ff233)
    ram_ff234 <= mux((we & (wa == lit(234, width: 8))), di, ram_ff234)
    ram_ff235 <= mux((we & (wa == lit(235, width: 8))), di, ram_ff235)
    ram_ff236 <= mux((we & (wa == lit(236, width: 8))), di, ram_ff236)
    ram_ff237 <= mux((we & (wa == lit(237, width: 8))), di, ram_ff237)
    ram_ff238 <= mux((we & (wa == lit(238, width: 8))), di, ram_ff238)
    ram_ff239 <= mux((we & (wa == lit(239, width: 8))), di, ram_ff239)
    ram_ff240 <= mux((we & (wa == lit(240, width: 8))), di, ram_ff240)
    ram_ff241 <= mux((we & (wa == lit(241, width: 8))), di, ram_ff241)
    ram_ff242 <= mux((we & (wa == lit(242, width: 8))), di, ram_ff242)
    ram_ff243 <= mux((we & (wa == lit(243, width: 8))), di, ram_ff243)
    ram_ff244 <= mux((we & (wa == lit(244, width: 8))), di, ram_ff244)
    ram_ff245 <= mux((we & (wa == lit(245, width: 8))), di, ram_ff245)
    ram_ff246 <= mux((we & (wa == lit(246, width: 8))), di, ram_ff246)
    ram_ff247 <= mux((we & (wa == lit(247, width: 8))), di, ram_ff247)
    ram_ff248 <= mux((we & (wa == lit(248, width: 8))), di, ram_ff248)
    ram_ff249 <= mux((we & (wa == lit(249, width: 8))), di, ram_ff249)
    ram_ff250 <= mux((we & (wa == lit(250, width: 8))), di, ram_ff250)
    ram_ff251 <= mux((we & (wa == lit(251, width: 8))), di, ram_ff251)
    ram_ff252 <= mux((we & (wa == lit(252, width: 8))), di, ram_ff252)
    ram_ff253 <= mux((we & (wa == lit(253, width: 8))), di, ram_ff253)
    ram_ff254 <= mux((we & (wa == lit(254, width: 8))), di, ram_ff254)
    ram_ff255 <= mux((we & (wa == lit(255, width: 8))), di, ram_ff255)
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
      128 => ram_ff128,
      129 => ram_ff129,
      130 => ram_ff130,
      131 => ram_ff131,
      132 => ram_ff132,
      133 => ram_ff133,
      134 => ram_ff134,
      135 => ram_ff135,
      136 => ram_ff136,
      137 => ram_ff137,
      138 => ram_ff138,
      139 => ram_ff139,
      140 => ram_ff140,
      141 => ram_ff141,
      142 => ram_ff142,
      143 => ram_ff143,
      144 => ram_ff144,
      145 => ram_ff145,
      146 => ram_ff146,
      147 => ram_ff147,
      148 => ram_ff148,
      149 => ram_ff149,
      150 => ram_ff150,
      151 => ram_ff151,
      152 => ram_ff152,
      153 => ram_ff153,
      154 => ram_ff154,
      155 => ram_ff155,
      156 => ram_ff156,
      157 => ram_ff157,
      158 => ram_ff158,
      159 => ram_ff159,
      160 => ram_ff160,
      161 => ram_ff161,
      162 => ram_ff162,
      163 => ram_ff163,
      164 => ram_ff164,
      165 => ram_ff165,
      166 => ram_ff166,
      167 => ram_ff167,
      168 => ram_ff168,
      169 => ram_ff169,
      170 => ram_ff170,
      171 => ram_ff171,
      172 => ram_ff172,
      173 => ram_ff173,
      174 => ram_ff174,
      175 => ram_ff175,
      176 => ram_ff176,
      177 => ram_ff177,
      178 => ram_ff178,
      179 => ram_ff179,
      180 => ram_ff180,
      181 => ram_ff181,
      182 => ram_ff182,
      183 => ram_ff183,
      184 => ram_ff184,
      185 => ram_ff185,
      186 => ram_ff186,
      187 => ram_ff187,
      188 => ram_ff188,
      189 => ram_ff189,
      190 => ram_ff190,
      191 => ram_ff191,
      192 => ram_ff192,
      193 => ram_ff193,
      194 => ram_ff194,
      195 => ram_ff195,
      196 => ram_ff196,
      197 => ram_ff197,
      198 => ram_ff198,
      199 => ram_ff199,
      200 => ram_ff200,
      201 => ram_ff201,
      202 => ram_ff202,
      203 => ram_ff203,
      204 => ram_ff204,
      205 => ram_ff205,
      206 => ram_ff206,
      207 => ram_ff207,
      208 => ram_ff208,
      209 => ram_ff209,
      210 => ram_ff210,
      211 => ram_ff211,
      212 => ram_ff212,
      213 => ram_ff213,
      214 => ram_ff214,
      215 => ram_ff215,
      216 => ram_ff216,
      217 => ram_ff217,
      218 => ram_ff218,
      219 => ram_ff219,
      220 => ram_ff220,
      221 => ram_ff221,
      222 => ram_ff222,
      223 => ram_ff223,
      224 => ram_ff224,
      225 => ram_ff225,
      226 => ram_ff226,
      227 => ram_ff227,
      228 => ram_ff228,
      229 => ram_ff229,
      230 => ram_ff230,
      231 => ram_ff231,
      232 => ram_ff232,
      233 => ram_ff233,
      234 => ram_ff234,
      235 => ram_ff235,
      236 => ram_ff236,
      237 => ram_ff237,
      238 => ram_ff238,
      239 => ram_ff239,
      240 => ram_ff240,
      241 => ram_ff241,
      242 => ram_ff242,
      243 => ram_ff243,
      244 => ram_ff244,
      245 => ram_ff245,
      246 => ram_ff246,
      247 => ram_ff247,
      248 => ram_ff248,
      249 => ram_ff249,
      250 => ram_ff250,
      251 => ram_ff251,
      252 => ram_ff252,
      253 => ram_ff253,
      254 => ram_ff254,
      255 => ram_ff255
    }, default: lit(0, width: 18), width: 18)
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
